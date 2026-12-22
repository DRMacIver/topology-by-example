---
name: Preserving a distinguished closed point when making the closed points cuts
kind: general
concerns:
  properties: [artinian, finite, t0, connected, has-closed-point, has-cut-point,
    extremally-disconnected, normal, pseudonormal, collectionwise-hausdorff, dim-at-most-one]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.Distinguished.predecessors
---
## Statement

Let $X=F\times Y$ be connected with $F$ finite T₀ of size at least
two and $Y$ infinite [Artinian](../properties/artinian.md) T₀.
Assume $Y$ begins with an initial chain of $|F|+2$ points below all
remaining points in the order $x\le y$ given by
$y\in\overline{\{x\}}$.

If $X$ has a [distinguished closed point](artinian-distinguished-quotient.md),
there is an extension with a distinguished closed point in which
the cut points are precisely the closed points. The extension fails
[extremal disconnectedness](../properties/extremally-disconnected.md)
and agrees with $X$ on normality, pseudonormality, collectionwise
Hausdorffness, dimension at most one and the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md).

## Proof

Use the [product construction](artinian-product-closed-cut-points.md)
that places one predecessor immediately below each closed point.
The hypotheses ensure the existence of a closed point of $Y$, by
taking a coordinate section through a closed point of $X$. This is
the case of the construction that retains all the separation and
dimension tests listed above. The
[cut point test](artinian-predecessor-cut-tests.md) shows that exactly
the closed points are cuts.

The closed points remain the same. Every new point specialises to
just one closed point, so it cannot be a common generisation of
two distinct closed points. The distinguished closed point of $X$
therefore still has the required property. $\blacksquare$
