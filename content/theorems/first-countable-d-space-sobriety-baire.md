---
name: Testing sobriety on irreducible closed subspaces
kind: general
concerns:
  properties: [first-countable, d-space, sober, baire]
status: lean
lean: TopologyByExample.soberSpace_iff_baireSpace_of_irreducible_closed
---
## Statement

A [first-countable](../properties/first-countable.md)
[$d$-space](../properties/d-space.md) is [sober](../properties/sober.md)
if and only if every irreducible closed subspace is
[Baire](../properties/baire.md).

## Proof

If $A$ is the closure of a point $p$, every nonempty open subset of
$A$ contains $p$. Thus every countable intersection of dense open
subsets of $A$ contains $p$ and is dense.

Conversely, let $A$ be a nonempty irreducible closed set. Suppose
$A$ is Baire. Given $x,y\in A$, take countable open neighbourhood
bases at both points. Each of these neighbourhoods meets $A$ in a
dense relatively open set by irreducibility. Their common intersection
in $A$ is therefore nonempty. Any point in it is above both $x$ and
$y$ in the [specialisation order](../glossary/specialisation-preorder.md).

Thus $A$ is directed. By the $d$-space property it has a supremum
$p\in\overline A=A$. Now $A=\mathord{\downarrow}p=\overline{\{p\}}$.
The generic point is unique since a $d$-space is $T_0$. $\blacksquare$
