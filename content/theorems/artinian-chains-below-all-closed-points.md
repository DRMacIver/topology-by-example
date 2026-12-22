---
name: Making every closed point a cut point with finite chains
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-closed-point, has-cut-point,
    collectionwise-hausdorff, pseudonormal, normal, completely-normal, extremally-disconnected, dim-at-most-one,
    locally-countable, locally-finite, countably-compact, compact, lindelof, coherent,
    fixed-point-property, homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ChainAttachment.all_closed_cuts
---
## Statement

Let $X$ be an infinite [connected](../properties/connected.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md) space
with a [closed point](../properties/has-closed-point.md).

There is an Artinian T₀ space $E$ with the same cardinality and the same
[chain attachment invariants](artinian-chain-attachment-invariants.md)
as $X$. In particular it is connected, is homotopy equivalent to $X$
and has isomorphic homeomorphism group. It has a closed point and
every closed point of $E$ is a [cut point](../properties/has-cut-point.md).
The space $E$ fails to be
[extremally disconnected](../properties/extremally-disconnected.md)
and agrees with $X$ on [normality](../properties/normal.md),
[complete normality](../properties/completely-normal.md),
[pseudonormality](../properties/pseudonormal.md),
[collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md)
and [dimension at most one](../properties/dim-at-most-one.md).

If every point of $X$ is [controlled](commuting-marked-indiscrete-fibres.md),
the same holds in $E$. Any space with a closed point and Kolmogorov
quotient homeomorphic to $E$ has a cut point. A
[closed triple](closed-triple-embedding.md) in $X$ remains one in $E$.

## Proof

Write $x\leq y$ for $y\in\overline{\{x\}}$. Attach a chain of $L$
new points below each closed point $x$ of $X$, comparable to no old
point except $x$. The closed points are an invariant antichain and
there are only finitely many. Choose $L\geq 1$ so that no isolated
point of $X$ has closure of size $L+1$. This is possible because
[only finitely many points are isolated](infinite-marked-indiscrete-fibres.md).
The [old space is closed](closed-triple-attachment.md), so any
closed triple is preserved.

The first point of a new chain is isolated and its closure consists
of the chain and its mark, of size $L+1$. The old subspace is closed,
so the closure of any old point is unchanged. Moreover any old point
isolated in the extension was already isolated. The first points of
the new chains can thus be recognised intrinsically, and the new
points are precisely the nonclosed points in their closures.
Every homeomorphism preserves $X$, so the shared attachment invariants
apply. The action on any position of a chain is that on its mark.
A controlling point for a mark therefore controls its entire chain,
and a point neither isolated nor closed in $X$ retains both properties
by restriction to the old subspace.

The closed points are exactly those of $X$. Deleting one separates
its chain from all remaining points. In any space with Kolmogorov
quotient $E$, a closed point lies alone in its fibre over such a cut
point. Its deletion disconnects the space by the
[punctured quotient argument](indiscrete-fibres-closed-cuts.md).

The closure of the first point of a new chain meets $X$ in just its
mark. If this closure were open, that mark would be isolated in $X$,
contrary to connectedness. This rules out extremal disconnectedness.

Complete normality is preserved by the
[criterion for predecessor chains](artinian-predecessor-chains-complete-normality.md).
For the other separation and dimension comparisons use the retraction that
sends each chain to its mark. Every closed set maps into its trace on
$X$, and every open set containing a mark contains its whole chain.
Thus separations of disjoint closed sets pull back from $X$, including
when one set is countable. Each closed discrete set consists of closed
points, so disjoint neighbourhoods for such sets pull back as well.
An open refinement on $X$ pulls back to an open refinement of the
same order on $E$. The reverse implications follow by restriction to
the closed subspace $X$. $\blacksquare$
