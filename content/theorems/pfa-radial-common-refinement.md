---
name: 'Common refinements of $k$-covers in radial $\alpha_4$ spaces under PFA'
kind: general
concerns:
  properties: [radial, alpha-4, k-menger]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.common_refinement
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
In a [radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space every sequence of
$k$-covers has a common countable $k$-cover refinement.

## Proof

Let the covers be $\mathcal U_n$. Consider all open sets lying
in a member of $\mathcal U_n$ for each $n$. No such open set is
the whole space, since members of $\mathcal U_0$ are proper.

Given a compact $K$, take a
[compact enlargement](pfa-radial-compact-enlargements.md) $L$
such that every $G_\delta$ containing $L$ is a neighbourhood of $K$.
Choose $U_n\in\mathcal U_n$ containing $L$. Then
$\operatorname{int}\bigcap_n U_n$ contains $K$ and belongs to the
family in question. Thus this family is a $k$-cover, so it has a
[countable $k$-subcover](k-menger-implies-k-lindelof.md). $\blacksquare$
