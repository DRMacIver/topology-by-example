---
name: Prescribing pseudonormality when introducing a cut point
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-cut-point, has-closed-point,
    collectionwise-hausdorff, pseudonormal, normal, extremally-disconnected, dim-at-most-one,
    ultraconnected, countably-compact, lindelof, locally-finite, locally-countable]
status: lean
lean: TopologyByExample.Branches.product_choice
---
## Statement

Let $W=F\times Y$ where $F$ is connected finite T₀ of size at least
two and $Y$ is infinite Artinian T₀ without closed points. In the
order $x\le y$ given by $y\in\overline{\{x\}}$, suppose $Y$ starts
with a chain of $|F|+2$ points below all remaining points.

There exists an Artinian T₀ space $E$ of the same cardinality as $W$
agreeing with it on the [invariants of branch attachments](artinian-branches.md).
It has a [cut point](../properties/has-cut-point.md) and no
[closed point](../properties/has-closed-point.md). It is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
neither [normal](../properties/normal.md) nor
[extremally disconnected](../properties/extremally-disconnected.md).
It has [dimension at most one](../properties/dim-at-most-one.md) if and
only if $W$ does and $Y$ is [ultraconnected](../properties/ultraconnected.md).

We can choose $E$ to be [pseudonormal](../properties/pseudonormal.md)
if every nonempty closed subset of $Y$ is uncountable. We can choose
it to fail pseudonormality if $W$ is not countably compact.

## Proof

Apply the [construction with branches over closed vertical lines](artinian-product-cut-without-closed.md).
For the branch space $T$ we use the
[lower set topology on an ordinal](ordinal-lower-topology-sizes-and-covers.md)
without a last point.

* To obtain failure of pseudonormality take $T=\omega$. This countable
  space is locally finite and Lindelöf. By hypothesis there is no
  countable compactness requirement to meet.
* For pseudonormality the hypothesis on closed subsets implies that
  $Y$, and hence $W$, is uncountable. In particular $W$ cannot be
  locally finite. Otherwise it would be
  [countable-dimensional](locally-finite-implies-countable-dimensional.md)
  and therefore a countable union of zero-dimensional subspaces. These
  would be Hausdorff by the T₀ property and
  [finite by Artinianity](artinian-t1-implies-finite.md).
  If $W$ is not Lindelöf, use $T=\omega_1$, which is locally countable
  and [countably compact](hereditarily-connected-not-lindelof-implies-countably-compact.md).
  Every nonempty closed subset is a final segment of uncountable size.
* If pseudonormality is required and $W$ is Lindelöf, it cannot be
  [locally countable](locally-countable-lindelof-implies-countable.md).
  It cannot be countably compact either, since then it would be
  [compact](lindelof-countably-compact-implies-compact.md) and would
  have a [closed point](compact-t0-nonempty-implies-has-closed-point.md).
  Use $T=\omega_1\cdot\omega$, a
  [countable sum of copies of the first uncountable ordinal](ordinal-lower-countable-sum.md).
  This space has size $\aleph_1$, is Lindelöf and has only uncountable
  nonempty closed subsets.

In each case $T$ has size at most $|W|$ and satisfies the required
local and covering conditions. The pseudonormality test for the
branch construction now gives the chosen conclusion.
