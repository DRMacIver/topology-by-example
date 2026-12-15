---
name: A space that is semilocally contractible has open path components
kind: implication
hypotheses:
- semilocally-contractible
conclusion: open-path-components
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_4
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md), then $X$ [has open path components](../properties/open-path-components.md).

## Proof

For each $x\in X$ choose a neighbourhood $U$ of $x$ and a homotopy in
$X$ from the inclusion of $U$ to a constant map with value $p$. For each
$y\in U$ the homotopy gives a path from $y$ to $p$. Following the path
from $x$ to $p$ and then the reverse of the path from $y$ to $p$ joins
$x$ to $y$. Thus each path component contains a neighbourhood of each
of its points and is open. $\blacksquare$
