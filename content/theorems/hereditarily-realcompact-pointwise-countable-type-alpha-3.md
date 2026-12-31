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

Let an ultrafilter $p$ converge to $x$. If $\{x\}\in p$, the
constant sequence $B_j=\{x\}$ is as required in the
[ultrafilter test for $\alpha_3$](alpha-3-countable-ultrafilter-test.md).
Otherwise $p$ restricts to an ultrafilter $q$ on $Y=X\setminus\{x\}$
with no limit in $Y$, since $X$ is [Hausdorff](realcompact-implies-hausdorff.md).

Some continuous $f:Y\to\mathbb R$ is bounded on no member of $q$.
Otherwise the image of $q$ under each continuous real function on $Y$
would contain a compact interval and so converge. The image of $q$ under
the [evaluation embedding](realcompact-evaluation-criterion.md) would
then converge in $\mathbb R^{C(Y,\mathbb R)}$, necessarily to a point of
the closed image of $Y$, giving a limit of $q$ in $Y$.

The sets $\{y\in Y:|f(y)|<n\}$ are open in $X$ and lie outside $p$.
Their closed complements in $X$ belong to $p$ and intersect in
$\{x\}$.

The [closed member criterion](pointwise-countable-type-closed-filter-members.md)
now gives decreasing sets in $p$ refining the neighbourhoods of $x$.
So the ultrafilter test applies. $\blacksquare$
