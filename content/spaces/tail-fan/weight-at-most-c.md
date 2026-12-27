---
value: false
status: lean
lean: TopologyByExample.TailFan.not_weightAtMostContinuum
lean_proof: TopologyByExample.TailFan.not_weightAtMostContinuum (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose
---
## Proof

Let $R$ be the space formed by the leaves and nodes of one row, and let
$L\subseteq R$ be its set of leaves. The neighbourhoods of a node do not
depend on the row, so the tail fan is the
[fan $F(R,L)$](../../theorems/level-fan-weight.md) with the rows as
levels. The leaves are isolated, so $L$ is discrete, and
$|L|=\mathfrak c$. By the
[lower bound for the weight of a fan over a discrete subspace](../../theorems/level-fan-weight.md),
every base has more than $\mathfrak c$ members. $\blacksquare$
