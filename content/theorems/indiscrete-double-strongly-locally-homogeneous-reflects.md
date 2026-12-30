---
name: The indiscrete double reflects strong local homogeneity
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.strongly-locally-homogeneous, arg1.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_of_finite_prod
lean_proof: "fun h ↦ let _ := h; TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_of_finite_prod (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$
is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
so is $X$.

## Proof

Write $p$ for the projection onto $X$. The indistinguishability classes in
the double have the form $C\times I_2$ with $C$ an indistinguishability
class in $X$. A homeomorphism $h$ of the double permutes these classes.
If it takes $C\times I_2$ to $D\times I_2$, then $|C|=|D|$ by cancellation
of a finite nonzero cardinal factor. Choose a bijection $C\to D$ for
each class. Together these give a homeomorphism $g$ of $X$, since open
sets in the double are precisely the inverse images of open sets under
$p$ and $gp$ agrees with $ph$ up to indistinguishability.

Let $x\in W$ with $W$ open in $X$. Over $x$ choose an open neighbourhood
$p^{-1}(V)$ inside $p^{-1}(W)$ on which homeomorphisms fixing its
complement act transitively. For $a,b\in V$, take such a homeomorphism
sending a point over $a$ to a point over $b$. The induced permutation
of classes fixes every class outside $V$ and carries the class of $a$
to that of $b$. Choose the bijections outside $V$ to be identities and
the one on the class of $a$ to send $a$ to $b$. $\blacksquare$
