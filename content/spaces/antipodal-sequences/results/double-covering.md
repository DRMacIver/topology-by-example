---
name: The sign quotient is a double covering
status: lean
lean: TopologyByExample.AntipodalSequences.quotient_covering
order: 2
---
## Statement

The projection $q\colon E\to X$ from the
[nonzero real sequences](../../punctured-real-power/index.md) to the
[antipodal quotient](../index.md) is a covering map with two sheets.
Its fibres are the orbits of the sign action of $\mathbb Z/2\mathbb Z$.

## Proof

Negation is a homeomorphism of $E$. For every open $U\subseteq E$ the
[description of the fibres](fibres.md) gives
$q^{-1}(q(U))=U\cup(-U)$, which is open. Thus the quotient map is open.

Given $x\in E$, choose $n$ with $x_n\ne 0$. The open neighbourhood
$U=\{v\in E:v_n x_n>0\}$ of $x$ is disjoint from $-U$.
The two open sets $U$ and $-U$ therefore map bijectively onto $q(U)$.
Both restrictions are homeomorphisms by openness, so $q(U)$ is
evenly covered. $\blacksquare$
