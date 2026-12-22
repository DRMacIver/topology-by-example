---
name: Giving a rigid product exactly two closed points
kind: general
concerns:
  properties: [artinian, t0, rigid, has-closed-point, has-cut-point, has-generic-point,
    collectionwise-hausdorff, pseudonormal, extremally-disconnected, dim-at-most-one,
    ultraconnected]
status: lean
lean: TopologyByExample.ChainAttachment.single_fork
---
## Statement

Let $F$ be a nonempty finite [T₀ space](../properties/t0.md)
and $Y$ an infinite [Artinian](../properties/artinian.md) T₀ space
with a [generic point](../properties/has-generic-point.md) and no
closed point. Suppose $X=F\times Y$ is [rigid](../properties/rigid.md)
without [cut points](../properties/has-cut-point.md), and that $Y$
is [ultraconnected](../properties/ultraconnected.md) if $X$ has
[dimension at most one](../properties/dim-at-most-one.md).

For each $m=0,1$ there is an extension $E$ with all the
[shared invariants of a finite chain attachment](artinian-chain-attachment-invariants.md)
to $X$, including rigidity. Exactly two points of $E$ are closed,
and they have a common generisation. The space fails
[collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md),
[pseudonormality](../properties/pseudonormal.md) and
[extremal disconnectedness](../properties/extremally-disconnected.md).
It has dimension at most one exactly when $X$ does.

The extension has a cut point exactly when $X$ is connected and
$m=0$. In this case there is an isolated nonclosed cut point.

## Proof

Let $b$ be the generic point of $Y$ and let $c$ be any closed
point of $F$. The product has no closed points. By rigidity, its
single mark $(c,b)$ is invariant. Make the
[two-stage chain attachment](artinian-two-stage-chain-attachments.md)
there. This gives the shared invariants and two closed tips.
The [cut positions](artinian-two-stage-chain-cuts.md) give the
claimed alternatives for connected $X$. Disconnectedness persists
when $X$ is disconnected.

The two tips form a closed discrete pair with no disjoint
neighbourhoods, since the initial point of the second chain
belongs to both neighbourhoods. This rules out both collectionwise
Hausdorffness and pseudonormality. The closure of the initial point
of the second chain meets the first chain in its last two points,
which do not form an open set in that chain. Thus extremal
disconnectedness fails.

The space $X$ is a closed retract of $E$, so dimension bounds
pass to $X$ by pulling back covers and restricting refinements.
Conversely, if $X$ has dimension at most one, the closure of the
first mark is $\{c\}\times Y$, which is ultraconnected. The closure
of the second mark in the first extension is a two-point chain,
again ultraconnected. Apply the
[dimension theorem for chain attachments](chain-attachment-dimension.md)
twice. $\blacksquare$
