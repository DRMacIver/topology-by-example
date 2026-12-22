---
name: Two Artinian arms above a finite space with a generic point
kind: general
concerns:
  properties: [artinian, t0, rigid, has-generic-point, has-cut-point,
    has-closed-point, normal, pseudonormal, collectionwise-hausdorff,
    dim-at-most-one, ultraconnected, locally-finite, locally-countable, compact,
    countably-compact, lindelof, coherent, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, finite-homeomorphism-group, abelian-homeomorphism-group,
    torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.GenericRoot.properties
---
## Statement

Let $U$ and $V$ be nonempty [Artinian](../properties/artinian.md)
T₀ spaces with infinite disjoint sum $T=U\sqcup V$. Let $Z$ be
a finite [rigid](../properties/rigid.md) T₀ space with a
[generic point](../properties/has-generic-point.md), for example
a chain of one or two points with the lower topology. Form the
[ordinal sum](artinian-ordinal-sum-properties.md) $E=Z+T$.

The space $E$ is Artinian and T₀, with a generic point and with
$|E|=|T|$. It agrees with $T$ on local finiteness, local countability,
compactness, countable compactness, the Lindelöf property,
[coherence](../properties/coherent.md) and existence of a closed point.

* It has a [cut point](../properties/has-cut-point.md) exactly when
  $Z$ is a singleton. Every cut point is isolated and nonclosed.
* It fails normality. It is [pseudonormal](../properties/pseudonormal.md)
  exactly when every nonempty closed subset of either arm is
  uncountable. It is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  exactly when $T$ has at most one closed point.
* It has [dimension at most one](../properties/dim-at-most-one.md)
  exactly when both arms are [ultraconnected](../properties/ultraconnected.md).

Restriction identifies the homeomorphism group of $E$ with that of
$T$. Every homeomorphism fixes $Z$ pointwise. All point stabilisers
are nontrivial in $E$ exactly when they are in $T$.

Suppose moreover that for every closed point $t$ of $T$ there is a
nonclosed point $a$ of $T$ whose stabiliser fixes $t$. Then for each
point of $E$ there is a point of $E$, neither isolated nor closed,
whose stabiliser fixes the given point.

## Proof

The disjoint sum is Artinian since descending sequences of open sets
stabilise on each arm. The same argument works for $E$. The T₀
condition is preserved since $Z$ is open, and the generic point of
$Z$ belongs to every nonempty open subset of $E$. The cardinality
is unchanged. A neighbourhood in $T$ becomes one in $E$ on adding
the finite set $Z$, giving the local bounds in both directions.
The covering properties pass to the closed subspace $T$, and a
family of open sets covering $T$ already covers $E$. The closed
points are unchanged. Coherence follows in both directions from
the [ordinal sum criterion](ordinal-sum-coherence.md).

A subspace containing a point of $Z$ and a point of $T$ is connected.
Indeed, every remaining point of $Z$ specialises to every remaining
point of $T$. The only deletion that can break this condition is
removing a sole lower point, which leaves the disjoint sum of the
two arms. Such a lower point has open singleton and dense closure.

The arms are disjoint closed sets whose neighbourhoods must meet
in $Z$. The same applies to a nonempty closed subset of one arm
and the other arm. Conversely every nonempty closed subset of $E$
meets at least one arm in a nonempty closed subset. This proves
the pseudonormality test. Two closed points would form a closed
discrete pair with no disjoint neighbourhoods. If there is at most
one, every closed discrete subset has at most one point.

Two ultraconnected arms [suffice](artinian-split-end-dimension.md)
for the dimension bound. If either arm has disjoint nonempty closed
subsets, these and the other arm give three disjoint closed sets
meeting the closure of a single point, contrary to the
[closed set bound](dimension-closed-point-closure-bound.md).

The [ordinal sum action](artinian-ordinal-sum-actions.md) and
rigidity of $Z$ give the group and stabiliser assertions. Each
nonclosed point of $T$ is neither isolated nor closed in $E$.
At least one exists, since the closed points form a finite
antichain by the [well-quasi-order property](artinian-well-quasi-order.md).
Its stabiliser fixes every point of $Z$. Each nonclosed upper
point has its own stabiliser, and for the closed points use the
hypothesis. $\blacksquare$
