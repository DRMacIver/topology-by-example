---
name: Topologies prescribed by ultrafilters on points of lower rank are scattered
kind: general
concerns: {properties: [scattered]}
status: lean
lean: TopologyByExample.SpreadClosure.Ultra.scattered
---
## Statement

Assign an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$\mathcal U_x$ on $X$ to each point $x$ of $X$, declaring
$V$ open if $V\in\mathcal U_x$ for every $x\in V$. Suppose a
function $r$ from $X$ to a preordered set without infinite strictly
decreasing sequences satisfies
$$\{x\}\cup\{y:r(y)<r(x)\}\in\mathcal U_x$$
for every $x$. Then $X$ is [scattered](../properties/scattered.md).

## Proof

The displayed set is open. For any of its points it contains the
corresponding displayed set for that point. Given a nonempty
subspace, take a point $x$ such that no point of the subspace has
rank below $r(x)$. Its displayed neighbourhood isolates it in the
subspace. $\blacksquare$
