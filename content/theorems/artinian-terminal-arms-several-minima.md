---
name: Closed points and optional cuts over a product with several minima
kind: general
concerns:
  properties: [finite, artinian, t0, connected, has-closed-point, has-isolated-point,
    has-cut-point, homeomorphism-fixed-point-property, ultraconnected, collectionwise-hausdorff,
    pseudonormal, normal, extremally-disconnected, dim-at-most-one, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MultiMarks.terminal_extension
---
## Statement

Let $F$ be a nonempty finite T₀ space and $Y$ an infinite
[ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) T₀ space without closed points.
Suppose $Y$ admits a fixed-point-free homeomorphism and has
[initial chains of length $|F|+2$ at every minimum](product-parallel-initial-chains.md).
Put $W=F\times Y$.

There is an Artinian T₀ space $E$ of the same cardinality as $W$,
agreeing with it on the [invariants of chain attachments](artinian-chain-attachment-invariants.md)
and on [dimension at most one](../properties/dim-at-most-one.md).
The space $E$ has a closed point and is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
It fails to be pseudonormal, normal or extremally disconnected.

If $W$ is connected we may choose whether $E$ has a
[cut point](../properties/has-cut-point.md). All cut points are
isolated and nonclosed. Every point of $E$ is
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

*The marks.* Order points by $x\le y$ if $y\in\overline{\{x\}}$.
Mark every $(c,b)$ with $c$ a closed point of $F$ and $b$ a minimal
point of $Y$. There is a [closed point of $F$](compact-t0-nonempty-implies-has-closed-point.md).
The minimal points of $Y$ are isolated and form a nonempty finite
antichain by the [well-quasi-order property](artinian-well-quasi-order.md).
There are at least two, since the fixed-point-free homeomorphism
must move each of them.

The marks form an antichain. They are invariant as a set, since
homeomorphisms [permute the vertical lines](product-parallel-initial-chains.md),
induce a homeomorphism of $F$ by restriction to a horizontal section
and projection, and act between corresponding lines by homeomorphisms
of $Y$.

*Attachment.* The product has no closed points and
[has no cut points when both factors are nontrivial](product-has-cut-point-subsingleton-factor.md).
For singleton $F$ the absence of cuts follows from
[ultraconnectedness](ultraconnected-has-cut-point-implies-has-closed-point.md).
Attach [chains with closed ends](chain-attachment-closed-ends.md)
at the marks. Take $(m,n)=(0,1)$ to give a cut in the connected
case and $(m,n)=(1,2)$ to exclude cuts. This gives the asserted
closed points and separation properties except for extremal
disconnectedness. The old subspace is invariant, so the shared
[attachment invariants](artinian-chain-attachment-invariants.md)
apply. The [vertical line argument](artinian-attachments-vertical-dimension.md)
gives the dimension assertion.

The first points of two chains with the same $c$ are isolated.
They have a common specialisation since their marks do, by
ultraconnectedness of $Y$. Thus the closure of either singleton
cannot be open, since it would then contain the other isolated
point. Deleting an old point in the connected case leaves the
old subspace connected, and each chain still meets it by
specialisation to some surviving point above its mark.
Deleting a later point of a chain leaves the links through its
first point intact. Hence only the isolated nonclosed first points
can be cuts.

*Control.* For a minimum $b$ of $Y$, take the last point of its
initial chain. This point is neither isolated nor closed and has
$b$ as its unique minimal predecessor. Hence fixing it forces $b$
to be fixed. Every other point of $Y$ controls itself. For each
$(x,y)$ take $(x,z)$ with $z$ controlling $y$. The permutation
of vertical lines shows that fixing $(x,z)$ fixes $(x,y)$.
The point $(x,z)$ is neither isolated nor closed, as restriction
to its vertical line would give the same property for $z$. It
retains these two negative properties after attachment by
restriction to the old subspace.
Finally, each chain point has the
[stabiliser of its mark](chain-attachment-actions.md).
