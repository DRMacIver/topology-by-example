---
name: A space that is $k_2$-Hausdorff and compactly generated has closed retracts
kind: implication
hypotheses:
- k2-hausdorff
- k2-space
conclusion: closed-retracts
status: lean
lean: TopologyByExample.ForbiddenTriples.f19_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f19_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is $k_2$-Hausdorff](../properties/k2-hausdorff.md) and [is compactly generated](../properties/k2-space.md), then $X$ [has closed retracts](../properties/closed-retracts.md).

## Proof

Let $A$ be a retract and $r : X\to X$ a continuous map into $A$
fixing $A$ pointwise. Then $A=\{x : r(x)=x\}$. For every continuous
$f : K\to X$ from a compact Hausdorff space $K$, the set $f^{-1}(A)$
is exactly the coincidence set of $f$ and $r\circ f$. It is closed
in $K$ by the $k_2$-Hausdorff property. The $k_2$-space property
therefore gives that $A$ is closed in $X$. $\blacksquare$
