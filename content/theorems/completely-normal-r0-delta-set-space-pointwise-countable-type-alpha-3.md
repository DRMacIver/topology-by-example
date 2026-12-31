---
name: 'Completely normal $R_0$ $\Delta$-spaces of pointwise countable type have $\alpha_3$'
kind: implication
hypotheses: [completely-normal, r0, delta-set-space, pointwise-countable-type]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_delta_type
lean_proof: "@TopologyByExample.Alpha.three_of_delta_type X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[$R_0$](../properties/r0.md)
[$\Delta$-space](../properties/delta-set-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

First suppose $X$ is $T_1$, hence Hausdorff. Use the
[countably supported ultrafilter test](alpha-3-countable-ultrafilter-test.md)
at $x$. If the ultrafilter $p$ contains $\{x\}$, the constant choice
$\{x\}$ suffices. Otherwise it restricts to a countably supported
ultrafilter on $Y=X\setminus\{x\}$ with no limit there, by uniqueness
of limits. The subspace $Y$ is normal and inherits the $\Delta$
property by restricting open expansions of decreasing sets to $Y$.

Take a [countable open cover](normal-delta-set-space-countable-ultrafilter-cover.md)
of $Y$ outside that ultrafilter. Since $Y$ is open, the complements
in $X$ of the covering sets are closed members of $p$ with
intersection $\{x\}$. They give the
[required decreasing sets](pointwise-countable-type-closed-filter-members.md).

In general the Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md)
and inherits [complete normality](kolmogorov-quotient-completely-normal.md),
[the $\Delta$ property](kolmogorov-quotient-delta-set-space.md) and
[pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
Apply the first case and [lift $\alpha_3$ back](kolmogorov-quotient-alpha-3.md).
$\blacksquare$
