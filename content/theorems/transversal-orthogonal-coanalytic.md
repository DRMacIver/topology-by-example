---
name: 'The orthogonal of an analytic family is coanalytic'
kind: general
concerns:
  properties: [polish]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.analytic_compl_orth
---
## Statement

Let $D$ be countable and identify its subsets with their
characteristic functions in $2^D$ with the product topology.
If $\mathcal I\subseteq 2^D$ is
[analytic](../glossary/analytic-and-projective-sets.md), then its
[orthogonal](transversal-orthogonal-ideal.md)
$$
 \mathcal I^\perp
 =\{B\subseteq D:A\cap B\text{ is finite for every }A\in\mathcal I\}
$$
is coanalytic.

## Proof

When $\mathcal I$ is empty its orthogonal is all of $2^D$.
Otherwise choose a continuous map $a\mapsto A_a$ from
[Baire space](../spaces/baire-space/index.md) $P=\mathbb N^{\mathbb N}$
onto $\mathcal I$. For each finite $H\subseteq D$, the set
$$
 T_H=\{(B,a)\in 2^D\times P:
         \text{some }d\in D\setminus H\text{ belongs to }B\cap A_a\}
$$
is open. Indeed each fixed $d$ gives two clopen coordinate tests,
and we take the union of their intersections over $d\notin H$.

There are only countably many finite $H$. Thus
$\bigcap_H T_H$ is a
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md) in
the [Polish](../properties/polish.md) space $2^D\times P$.
Membership means exactly that $B\cap A_a$ is infinite. Projecting
onto $2^D$ gives the complement of $\mathcal I^\perp$, which is
therefore analytic. $\blacksquare$
