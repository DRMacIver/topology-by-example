---
name: 'Hereditarily realcompact spaces of pointwise countable type have $\alpha_3$'
kind: implication
hypotheses: [hereditarily-realcompact, pointwise-countable-type]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_realcompact_type
lean_proof: "@TopologyByExample.Alpha.three_of_realcompact_type X t h1 h2"
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let an ultrafilter $p$ converge to $x$. If $\{x\}\in p$, this closed
set isolates $x$. Otherwise the restriction to $X\setminus\{x\}$ has
no limit there, since $X$ is Hausdorff. By the
[realcompact puncture argument](realcompact-puncture-ultrafilter-base.md)
there is a continuous function $f:X\setminus\{x\}\to\mathbb R$
such that the open sets $\{y:|f(y)|<n\}$ all lie outside $p$.
Their closed complements in $X$ belong to $p$ and intersect in
$\{x\}$.

The [closed member criterion](pointwise-countable-type-closed-filter-members.md)
now gives decreasing sets in $p$ refining the neighbourhoods of $x$.
This holds even without countable support, so the
[ultrafilter test for $\alpha_3$](alpha-3-countable-ultrafilter-test.md)
applies. $\blacksquare$
