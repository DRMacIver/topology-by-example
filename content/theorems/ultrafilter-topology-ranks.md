---
name: Well-founded ultrafilter supports give scatteredness
kind: general
concerns: {properties: [scattered]}
status: lean
lean: TopologyByExample.SpreadClosure.Ultra.scattered
---
## Statement

Assign an ultrafilter $\mathcal U_x$ to each point of $X$, declaring
$V$ open if $V\in\mathcal U_x$ for every $x\in V$. Suppose a rank
function $r$ into a well-founded order satisfies
$$\{x\}\cup\{y:r(y)<r(x)\}\in\mathcal U_x$$
for every $x$. Then $X$ is [scattered](../properties/scattered.md).

## Proof

The displayed set is open. For any of its points it contains the
corresponding displayed set for that point. Given a nonempty
subspace, take a point of minimal rank. Its displayed neighbourhood
isolates it in the subspace. $\blacksquare$
