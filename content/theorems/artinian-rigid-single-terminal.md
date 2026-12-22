---
name: Giving a rigid product a unique closed point
kind: general
concerns:
  properties: [artinian, has-cut-point, t0, rigid, has-closed-point, has-generic-point, collectionwise-hausdorff,
    pseudonormal, extremally-disconnected, dim-at-most-one, ultraconnected]
status: lean
lean: TopologyByExample.ChainAttachment.single_terminal
---
## Statement

Let $F$ be a finite nondiscrete [T₀ space](../properties/t0.md)
and $Y$ an infinite [Artinian](../properties/artinian.md) T₀ space
with a [generic point](../properties/has-generic-point.md) and no
closed point. Suppose $X=F\times Y$ is [rigid](../properties/rigid.md)
without [cut points](../properties/has-cut-point.md) and that $Y$ is [ultraconnected](../properties/ultraconnected.md)
if $X$ has [dimension at most one](../properties/dim-at-most-one.md).

For each $m=0,1$ there is an extension $E$ with all the
[shared invariants of a finite chain attachment](artinian-chain-attachment-invariants.md)
to $X$, including rigidity. It has exactly one closed point, is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and is neither [pseudonormal](../properties/pseudonormal.md) nor
[extremally disconnected](../properties/extremally-disconnected.md).
It has dimension at most one exactly when $X$ does.
It has a cut point exactly when $X$ is connected and $m=0$.
In this case some cut point is isolated and nonclosed.

## Proof

Some closed point $c$ of $F$ is nonisolated. Otherwise every point
would equal its closed specialisation, since each such specialisation
would be isolated. Let $b$ be the generic point of $Y$. Make a
[single chain attachment](artinian-chain-attachments.md) at
$(c,b)$ with the prescribed $m$ and $n=2$.

The original product has no closed point. Hence the new end is the
only closed point and the
[closed end theorem](chain-attachment-closed-ends.md) gives collectionwise
Hausdorffness, failure of pseudonormality and invariance of $X$.
The same theorem gives the cut point alternatives when $X$ is
connected, with the first point of the new chain giving the
isolated nonclosed cut for $m=0$. If $X$ is disconnected, so is $E$.
Rigidity makes the mark invariant, giving the shared invariants.
The first new point is isolated. Its closure meets $X$ in
$\{c\}\times Y$, which is not open since its inverse image under
$x\mapsto(x,b)$ is $\{c\}$. Thus extremal disconnectedness fails.

A dimension bound on $E$ passes to $X$ by restriction of refinements
of covers pulled back along the retraction. If $X$ has dimension at
most one, the closure of the mark is $\{c\}\times Y$, which is
ultraconnected. Apply the
[dimension theorem for chain attachments](chain-attachment-dimension.md).
$\blacksquare$
