{smcl}
{* *! version 1.5.0  10jul2026}{...}
{vieweralsosee "reghdfe" "help reghdfe"}{...}
{vieweralsosee "ppmlhdfe" "help ppmlhdfe"}{...}
{viewerjumpto "Syntax" "stack_balanced##syntax"}{...}
{viewerjumpto "Description" "stack_balanced##description"}{...}
{viewerjumpto "Options" "stack_balanced##options"}{...}
{viewerjumpto "Examples" "stack_balanced##examples"}{...}
{viewerjumpto "Stored results" "stack_balanced##results"}{...}
{title:Title}

{p2colset 5 27 29 2}{...}
{p2col:{bf:stack_balanced} {hline 2}}Stacked difference-in-differences estimation{p_end}
{p2colreset}{...}

{marker syntax}{...}
{title:Syntax}

{p 8 17 2}
{cmd:stack_balanced} [{depvar} {indepvars}] [{it:weight}] {ifin} {cmd:,}
{opt tr:eatment(varname)} {opt gr:oup(varname)} [{it:options}]

{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt:{opt tr:eatment(varname)}}0/1 treatment indicator; required unless {opt nobuild}{p_end}
{synopt:{opt gr:oup(varname)}}panel unit identifier; required unless {opt nobuild}{p_end}
{synopt:{opt w:indow(numlist)}}event window, e.g. {cmd:window(-3 3)}{p_end}
{synopt:{opt nevertreat}}restrict controls to never-treated units{p_end}
{synopt:{opt bal:anced}}require every unit to appear in both the pre- and post-event period of its cohort stack{p_end}
{synopt:{opt poisson}}estimate with {cmd:ppmlhdfe} instead of {cmd:reghdfe}{p_end}
{synopt:{opt nobuild}}skip stacking; data are already stacked{p_end}
{synopt:{opt noreg:ress}}build the stacked data without estimating{p_end}
{synopt:{opt clear}}replace data in memory with the stacked dataset{p_end}
{synopt:{opt saving(filename)}}save the stacked dataset to disk{p_end}
{synopt:{opt nolog}}suppress the cohort-by-cohort build log{p_end}
{synopt:{opt absorb(varlist)}}additional fixed effects, each interacted with {cmd:_cohort}{p_end}
{synopt:{opt sw}}weight by inverse stack-membership frequency{p_end}
{synoptline}
{p2colreset}{...}
{pstd}
{it:indepvars} may contain factor variables; see {help fvvarlist}.{p_end}
{pstd}
{opt aw}, {opt fw}, {opt pw}, and {opt iw} are allowed and may not be combined with {opt sw}; see {help weight}.{p_end}
{pstd}
Data must be {helpb xtset} before calling {cmd:stack_balanced} (unless {opt nobuild} is specified).{p_end}

{marker description}{...}
{title:Description}

{pstd}
{cmd:stack_balanced} implements stacked difference-in-differences estimation
for staggered treatment-adoption designs, which avoids the negative-weighting
problems that can arise in standard two-way fixed effects regressions when
treatment timing varies across units.

{pstd}
For each treatment cohort (the calendar period in which a group first becomes
treated), the command builds a cohort-specific stack containing that cohort's
newly treated units together with a set of valid controls, then appends the
stacks together and estimates a regression with cohort fixed effects (and any
additional fixed effects requested via {opt absorb()}, each interacted with
cohort).

{pstd}
Specifying {opt balanced} adds one further requirement: every unit retained in
a cohort's stack -- whether it is that cohort's own treated group or a control
-- must have at least one observation strictly before the event and at least
one observation at or after the event, {it:among the observations that survive
all of the command's other filtering steps}. Units that fail this requirement
are dropped from that cohort's stack; this can cause a cohort to be entirely
omitted if, for example, it has no remaining controls afterward. If
{opt balanced} is not specified, the command's behavior is unchanged from
versions without the option.

{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt treatment(varname)} specifies the 0/1 (missing allowed) treatment
indicator. Required unless {opt nobuild} is specified.

{phang}
{opt group(varname)} specifies the panel unit identifier. Required unless
{opt nobuild} is specified.

{phang}
{opt window(numlist)} specifies the event window as {it:pre} {it:post}: e.g.
{cmd:window(-3 3)} keeps the 3 periods before the event and 3 periods at/after
it. {it:pre} must be less than or equal to 0 and {it:post} must be at least 1.
If omitted, all available periods are kept.

{phang}
{opt nevertreat} restricts the control pool in each cohort's stack to units
that are never treated anywhere in the sample, rather than simply not-yet-treated
at the time of the event.

{phang}
{opt balanced} requires every unit in a cohort's stack to be observed at
least once pre-event and at least once post-event; see {it:Description} above.

{phang}
{opt poisson} estimates with {cmd:ppmlhdfe} instead of the default {cmd:reghdfe}.

{phang}
{opt nobuild} skips the stacking step and estimates directly on data that are
already stacked (must already contain a variable named {cmd:_cohort}).

{phang}
{opt noregress} builds the stacked dataset without running a regression.

{phang}
{opt clear} replaces the data in memory with the stacked dataset.

{phang}
{opt saving(filename)} saves the stacked dataset to disk.

{phang}
{opt nolog} suppresses the cohort-by-cohort build log.

{phang}
{opt absorb(varlist)} specifies additional fixed effects to absorb; each is
interacted with {cmd:_cohort}. If omitted, only {cmd:_cohort} is absorbed.

{phang}
{opt sw} weights each observation by the inverse of the number of cohort
stacks in which it appears.

{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. xtset id year}{p_end}

{pstd}Stack and estimate in one step{p_end}
{phang2}{cmd:. stack_balanced y x1 x2, treatment(d) group(id) window(-3 3)}{p_end}

{pstd}Same, requiring a balanced panel within each cohort stack{p_end}
{phang2}{cmd:. stack_balanced y x1 x2, treatment(d) group(id) window(-3 3) balanced}{p_end}

{pstd}Build the (balanced) stacked dataset only, and keep it in memory{p_end}
{phang2}{cmd:. stack_balanced, treatment(d) group(id) window(-3 3) balanced noregress clear}{p_end}

{pstd}Visually inspect the stacked data{p_end}
{phang2}{cmd:. table (id) (year) (_cohort), nototal statistic(firstnm d)}{p_end}

{marker results}{...}
{title:Stored results}

{pstd}
{cmd:stack_balanced} stores the following in {cmd:r()}:

{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(treatment)}}name of the treatment variable{p_end}
{synopt:{cmd:r(group)}}name of the group variable{p_end}
{synopt:{cmd:r(window)}}the {opt window()} argument, if specified{p_end}
{synopt:{cmd:r(balanced)}}{cmd:balanced} if specified, empty otherwise{p_end}
{synopt:{cmd:r(regline)}}the {cmd:e(cmdline)} from the estimation command{p_end}
{synopt:{cmd:r(cmdline)}}the full {cmd:stack_balanced} command line{p_end}

{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(N_original)}}number of observations before stacking{p_end}
{synopt:{cmd:r(N_stacked)}}number of observations added by stacking{p_end}

{title:Author}

{pstd}[Your Name]{break}
[your_email@example.com]{p_end}
