---
name: A finite homotopy model retaining pointed contractions and covering dimension
kind: general
concerns:
  properties: [artinian, finite, t0, connected, path-connected, simply-connected, aspherical,
    weakly-contractible, abelian-fundamental-group, finite-fundamental-group,
    finitely-generated-fundamental-group, torsion-free-fundamental-group, acyclic,
    rationally-acyclic, torsion-free-homology, trivial-first-homology, finitely-generated-homology,
    euler-characteristic-zero, fixed-point-property, dim-at-most-one, h-space, contractible,
    pointed-contractions]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_homotopy_agreement
---
## Statement

Let $X$ be an [Artinian space](../properties/artinian.md). Any finite
subset of its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
$Q$ is contained in a finite subspace $S$ of $Q$ with the following
properties.

* There is a retraction from $X$ onto $S$ which is a homotopy
  equivalence. In particular $X$ and $S$ agree on
  [contractibility](../properties/contractible.md) and the
  [algebraic properties](artinian-finite-algebraic-retract.md).
* They agree on the existence of an [H-space structure](../properties/h-space.md)
  and on the existence of
  [pointed contractions at every point](../properties/pointed-contractions.md).
* They have the same covering dimension.
* If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
  so does $S$.

## Proof

The quotient $Q$ is [Artinian](kolmogorov-quotient-artinian.md).
If some point of $Q$ fails to admit a contraction fixing that point,
add one such point to the prescribed finite subset $D$. Choose a
[finite homotopy model](artinian-t0-finite-homotopy-model.md)
$r:Q\to S$ relative to the enlarged $D$.

Pointed contractions at all points of $Q$ restrict to $S$ by following
each homotopy with $r$. Conversely, a contraction of $S$ fixing a
marked point lifts to one of $Q$ fixing it. First deform the identity
to $r$ relative to $D$, then perform the contraction on $S$. Thus
the chosen obstruction, if present, persists in $S$. The
[quotient comparison](kolmogorov-quotient-pointed-contractions.md)
gives agreement with $X$ as well.

Compose $r$ with the quotient map. Any section of that quotient
map is continuous, and its composite with the quotient map on
$X$ moves each point only to an indistinguishable one. This
composite is homotopic to the identity by switching between
the two maps at a single time. Thus the composite retraction
$X\to S$ is a homotopy equivalence, with section given by
restricting the chosen section to $S$. This proves the claim
about [homotopy units](artinian-h-space-homotopy-invariant.md).

The preimage of each principal open in $S$ is ultraconnected
in $Q$ and hence also after pulling back to $X$, since two
points with a common specialisation in $Q$ have representatives
with a common specialisation in $X$. The dimension, algebraic
and fixed-point arguments for a
[finite algebraic retract](artinian-finite-algebraic-retract.md)
therefore apply. $\blacksquare$
