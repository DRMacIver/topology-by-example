---
name: A space that has a KC square is $k_1$-Hausdorff
kind: implication
hypotheses:
- kc-square
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.r7_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r7_2 _ _ inferInstance hn)
---
## Statement

If a space $X$ [has a KC square](../properties/kc-square.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

Let $K\subseteq X$ be compact. Its image under $x\mapsto(x,x)$
is compact, hence closed in $X\times X$. In particular the diagonal is
closed in $K\times K$. For distinct $x,y\in K$ there is therefore a
basic open rectangle around $(x,y)$ missing the diagonal. Its two
factors are disjoint open neighbourhoods of $x$ and $y$ in $K$, so
$K$ is Hausdorff. $\blacksquare$
