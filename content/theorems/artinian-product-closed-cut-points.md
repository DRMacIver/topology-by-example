---
name: Controlling closed points and cut points in an Artinian extension of a product
kind: general
concerns:
  properties: [artinian, t0, finite, has-cut-point, has-closed-point, collectionwise-hausdorff,
    pseudonormal, normal, extremally-disconnected, discrete, dim-at-most-one, ultraconnected, coherent, compact, countably-compact,
    lindelof, locally-finite, locally-countable, fixed-point-property, contractible, h-space,
    pointed-contractions, homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ChainAttachment.product_extension
---
## Statement

Let $W=F\times Y$ with $F$ finite T₀ of size at least two and $Y$
infinite Artinian T₀. Suppose $Y$ begins with an initial chain of
$|F|+2$ points below all remaining points in the order
$x\le y$ given by $y\in\overline{\{x\}}$.

There exists an Artinian T₀ space $E$ of the same cardinality as
$W$, agreeing with $W$ on the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md).
In particular the two spaces are homotopy equivalent and have
isomorphic homeomorphism groups. The space $E$ has a
[closed point](../properties/has-closed-point.md).

* If $Y$ has a closed point, $E$ and $W$ agree on
  [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md),
  [pseudonormality](../properties/pseudonormal.md),
  [normality](../properties/normal.md) and
  [dimension at most one](../properties/dim-at-most-one.md).
  The space $E$ is never [extremally disconnected](../properties/extremally-disconnected.md).
  If $W$ is connected, $E$ has a [cut point](../properties/has-cut-point.md).
* If $Y$ has no closed point, $E$ is collectionwise Hausdorff and
  is neither pseudonormal nor normal. It is extremally disconnected
  exactly when $F$ is [discrete](../properties/discrete.md).
  It has dimension at most one exactly
  when $W$ does and $Y$ is [ultraconnected](../properties/ultraconnected.md).
  If $W$ is connected, we can choose whether $E$ has a cut point.

When $W$ is connected, the cut points of $E$ are exactly its closed
points if $Y$ has a closed point. Otherwise every cut point of $E$
is isolated and nonclosed. If $Y$ is collectionwise Hausdorff,
every point of $E$ is [controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The [predecessor](artinian-predecessor-cut-tests.md) and
[terminal chain](artinian-terminal-cut-tests.md) tests give these
last assertions for the two constructions below.

The product is [Artinian](product-artinian.md) and T₀.
If $Y$ has a closed point, then so does $W$, since a nonempty finite
T₀ space has a closed point. Use all closed points of $W$ as marks.
They form an invariant antichain and are finite in number, since
they form a T₁ Artinian subspace. Adjoin a
[single predecessor](chain-attachment-closed-predecessors.md) to
each. Every isolated point of $W$ has second coordinate the first
point of the initial chain and specialises to the point with second
coordinate the next one. That point is still nonclosed, since the
chain has a third point. The predecessor construction therefore
preserves $W$ under every homeomorphism. Normality passes to the
closed subspace $W$. Conversely, the retraction maps each closed
set into its trace on $W$, so disjoint closed sets have disjoint
images and disjoint open neighbourhoods of those images pull back.

In any of these attachments, extremal disconnectedness would make
every mark isolated in $W$. Indeed, the first point of a chain is
isolated and its closure contains the mark. If that closure is open,
every old point generalising the mark also belongs to this closure,
hence specialises from the mark. The T₀ property forces equality.
Thus the first case rules out extremal disconnectedness, since the
closed marks are not isolated.

If $Y$ has no closed point, neither does $W$. Write $b$ for the
least point of $Y$, and mark $(x,b)$ for each closed point $x$ of
$F$. Every homeomorphism of $W$
[permutes the vertical lines](product-initial-chain-vertical-lines.md)
by a homeomorphism of $F$. The marks, being the least points on the
closed lines, are permuted as well. They have disjoint closures,
namely those lines.

Attach [chains with closed ends](chain-attachment-closed-ends.md).
For a cut point when $W$ is connected, take $m=0$ and $n=1$.
To avoid cut points take $m=1$ and $n=2$, using the fact that
[the product has no cut point](product-has-cut-point-subsingleton-factor.md).
In either case the marks satisfy the hypotheses for the
[shared invariants](artinian-chain-attachment-invariants.md).

Here extremal disconnectedness forces $F$ to be discrete. Indeed, if
each mark is isolated in $W$, every closed point of $F$ is isolated.
Every point of $F$ specialises to a closed point, and hence must
equal it. Conversely, for discrete $F$ the projection to $F$
extended by sending each chain to the first coordinate of its mark
has clopen fibres. The first point of the corresponding chain is
generic in each fibre. The closure of an open set is the union of
the fibres it meets, so it is open.

If $Y$ is ultraconnected the [dimension test](chain-attachment-dimension.md)
applies. Otherwise take two disjoint nonempty closed sets on one
marked line. They remain closed in $E$ and, together with the new
closed end on its chain, give three pairwise disjoint closed sets
meeting the closure of the first point of that chain. This
[forces dimension at least two](dimension-closed-point-closure-bound.md).
