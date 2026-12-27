---
name: Constant choices of compatible indices on compact spaces
kind: general
concerns:
  properties: [compact]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_compact
---
## Statement

Every [compact](../properties/compact.md) space $X$
[admits compatible indices](weak-dimension-compatible-indices.md).

## Proof

Given the increasing open covers $(E_{ij})_j$, for each $i$ choose
$k(i)$ such that $E_{i,k(i)}=X$. Such a member exists by compactness.
Starting with $s_0=0$, put
$$
s_{n+1}=\max\{s_n+1,k(s_n)\}.
$$
Take $u_i$ constantly one for $i$ in the range of this sequence and
constantly zero otherwise. Each point sees value one arbitrarily late.
If $s_m<s_n$ then $s_n\ge s_{m+1}\ge k(s_m)$, so $E_{s_m,s_n}=X$.
$\blacksquare$
