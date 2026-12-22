---
name: Two-stage attachments above a disconnected finite factor
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-closed-point, has-cut-point,
    has-generic-point, ultraconnected, collectionwise-hausdorff, pseudonormal, normal,
    extremally-disconnected, dim-at-most-one, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ForkArms.disconnected
---
## Statement

Let $F$ be a nonempty disconnected finite T₀ space. Let $Y$ be a
connected infinite [Artinian](../properties/artinian.md) T₀ space
without closed points and with
[initial chains of length $|F|+2$](product-parallel-initial-chains.md)
at every minimum. Put $W=F\times Y$.

Apply the [two-stage attachment](artinian-two-stage-chain-attachments.md)
with $m=0$ or $1$ at every pair $(c,b)$ with $c$ closed in $F$
and $b$ isolated in $Y$. The result $E$ is a disconnected Artinian
T₀ space of cardinality $|W|$, agreeing with $W$ on all the
[chain attachment invariants](artinian-chain-attachment-invariants.md).
In particular, it has the same homeomorphism fixed-point property
and isomorphic homeomorphism group. Every point of $E$ is
[controlled](commuting-marked-indiscrete-fibres.md).

The space $E$ has closed points and no cut point. It fails to be
collectionwise Hausdorff, pseudonormal, normal or extremally
disconnected. Every covering dimension bound on $E$ holds on $W$.

* If $Y$ is [ultraconnected](../properties/ultraconnected.md), then
  every positive integer dimension bound holds on $E$ exactly when
  it holds on $W$.
* If $Y$ has a [generic point](../properties/has-generic-point.md),
  then $E$ has [dimension at most one](../properties/dim-at-most-one.md)
  exactly when $W$ does and $Y$ is ultraconnected.

## Proof

The [product action](product-parallel-initial-chains.md) still
permutes the marks. As in the
[connected construction](artinian-product-two-stage-chains.md),
they form a nonempty finite antichain in a space without closed
points. The arguments for the shared invariants, control and
separation apply unchanged. The product is disconnected by projection
onto $F$, so $E$ is disconnected and hence has no cut point.
Dimension bounds restrict to the closed subspaces after either
stage. For ultraconnected $Y$ the
[vertical line argument](artinian-attachments-vertical-dimension.md)
and the disjoint marked closures in the second stage give the reverse
implication for positive bounds.

Suppose $Y$ has a generic point $b$ and there are points $y,z$ with
disjoint closures. Then $b$ is isolated, so for any closed point $c$
of $F$ there is a first arm at $(c,b)$. Its bottom point specialises
to its closed tip and to both $(c,y)$ and $(c,z)$. The tip and the
two vertical preimages $F\times\overline{\{y\}}$ and
$F\times\overline{\{z\}}$ are three disjoint closed sets. Thus the
cover by complements of pairwise unions of these sets admits no
open shrinking of multiplicity at most two. Each member must
continue to cover the third closed set, forcing all three to contain
the bottom point. Already the first stage therefore fails the
dimension bound. $\blacksquare$
