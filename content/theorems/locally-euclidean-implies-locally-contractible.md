---
name: A space that is locally Euclidean is locally contractible
kind: implication
hypotheses:
- locally-euclidean
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.a11_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_3 _ _ h1 hn)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

Given $x\in U$ with $U$ open, restrict a Euclidean chart at $x$ to
the part of its domain in $U$. Its image is open in $\mathbb R^n$,
so it contains an open ball centred at the image of $x$. Straight-line
contraction to the centre stays inside the ball, including when $n=0$
and the ball is a singleton. The inverse chart carries this ball to
an open contractible neighbourhood of $x$ contained in $U$. $\blacksquare$
