---
name: Strongly locally homogeneous $T_D$ spaces are $T_1$
kind: implication
hypotheses: [strongly-locally-homogeneous, t-d]
conclusion: t1
status: lean
lean: TopologyByExample.StrongLocalCones.t1_of_td
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_D$](../properties/t-d.md) space is [$T_1$](../properties/t1.md).

## Proof

Suppose $x\in\overline{\{z\}}$. By $T_D$, write $\{x\}=U\cap F$
with $U$ open and $F$ closed. Choose a basic open neighbourhood
$V\subseteq U$ of $x$ on which homeomorphisms fixing the complement
act transitively. Then $z\in V$. Choose such a homeomorphism $h$
taking $z$ to $x$. It maps $V$ to itself, so $h(x)\in U$. Also
$h(x)\in\overline{\{h(z)\}}=\overline{\{x\}}\subseteq F$.
Thus $h(x)=x=h(z)$, giving $x=z$. $\blacksquare$
