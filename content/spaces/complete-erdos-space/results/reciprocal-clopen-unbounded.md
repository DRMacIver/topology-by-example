---
name: Unbounded clopen sets in the reciprocal presentation
status: lean
lean: TopologyByExample.CompleteErdos.exists_norm_gt_of_isClopen
---
## Statement

Every nonempty clopen subset of $E_c$ contains points of arbitrarily large norm.

## Proof

Let $U$ be such a set and $R\in\mathbb R$. Its image under the
[change of coordinates](dyadic-homeomorphism.md) is nonempty and clopen
in $E_d$. By [unboundedness in the dyadic presentation](clopen-unbounded.md)
there is an $x\in U$ with $\lVert h(x)\rVert_2>2R$. Since
$\lVert h(x)\rVert_2\le 2\lVert x\rVert_2$, we have
$\lVert x\rVert_2>R$. $\blacksquare$
