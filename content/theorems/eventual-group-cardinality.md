---
name: Cardinality of the group of eventually constant sequences
kind: general
concerns:
  properties: [admits-topological-group-structure]
status: lean
lean: TopologyByExample.FrechetJoin.mk_sequences
---
## Statement

For an infinite abelian group $L$, the
[group $E(L)$ of eventually constant sequences](eventual-sequence-coarse.md)
has size $|L|$.

## Proof

Record the eventual value $\ell$ and the finitely supported function
$n\mapsto s_n-\ell$. This determines the pair $(\ell,s)$. There are
at most $|L|$ such records by finite support, and each $\ell$ occurs
as the eventual value of the constant sequence. $\blacksquare$
