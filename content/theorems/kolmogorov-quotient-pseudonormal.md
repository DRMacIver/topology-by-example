---
name: Pseudonormality of a space and its Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.pseudonormal, arg1.pseudonormal]
  - [~arg1.pseudonormal, ~arg1.countable-homeomorphism-group, result.pseudonormal]
  - [~arg1.pseudonormal, ~arg1.abelian-homeomorphism-group, result.pseudonormal]
  - [~arg1.pseudonormal, ~arg1.torsion-homeomorphism-group, result.pseudonormal]
  - [~arg1.pseudonormal, ~arg1.locally-countable, result.pseudonormal]
  - [~arg1.pseudonormal, ~arg1.has-countable-dispersion-set, result.pseudonormal]
  - [~arg1.pseudonormal, arg1.has-nontrivial-convergent-sequence, result.pseudonormal]
status: lean
lean: TopologyByExample.KolmogorovQuotient.pseudonormal_clauses
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[pseudonormal](../properties/pseudonormal.md), so is $X$. The converse
holds under any one of the following hypotheses.

* The homeomorphism group of $X$ is
  [countable](../properties/countable-homeomorphism-group.md),
  [abelian](../properties/abelian-homeomorphism-group.md) or
  [torsion](../properties/torsion-homeomorphism-group.md).
* $X$ is [locally countable](../properties/locally-countable.md).
* $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
* $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Write $q:X\to X_0$ for the quotient map. Disjoint closed sets of $X$
have disjoint closed images, since each is a union of fibres. If one
is countable, so is its image. When $X_0$ is pseudonormal we can therefore
separate the images by disjoint open neighbourhoods, then pull those
neighbourhoods back to $X$.

For the converse it suffices to show that the
[fibres of $q$ are countable](kolmogorov-quotient-pseudonormal-countable-fibres.md).
Fix a fibre $F$. Its points belong to exactly the same open sets.

* Every permutation of $F$ extends by the identity to a homeomorphism
  of $X$. Fixing $x\in F$, every point of $F$ can be the image of $x$,
  so a countable group forces $F$ to be countable. An abelian group
  forces $|F|\le 2$ because three distinct points would support two
  noncommuting transpositions. A torsion group forces $F$ to be finite,
  since on an infinite $F$ we could shift a copy of $\mathbb Z$ by
  one and fix all remaining points.
* Under local countability, a countable neighbourhood of any point
  of $F$ contains all of $F$.
* For a countable dispersion set $D$, at most one point of $F$ lies
  outside $D$. Any two such points would form a connected pair in
  the totally disconnected subspace $X\setminus D$.
* If $F$ were infinite, an injective sequence in $F$ would converge
  to each of its points.

Thus each hypothesis gives the required countability. $\blacksquare$
