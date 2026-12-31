---
name: 'Finitely many nonconstant self-maps of a free ultrafilter closed extension fix a common large set'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [fixed-point-property, totally-disconnected]
status: lean
lean: TopologyByExample.CantorUltrafilter.finite_fixed
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and a free ultrafilter on $\mathbb N$.
If $R$ is [totally disconnected](../properties/totally-disconnected.md),
any finite family of nonconstant continuous self-maps of $E$ fixes
a common large subset of $\mathbb N$ pointwise.

## Proof

Two nonempty open sets have large traces and hence meet. Thus $E$ is
connected and the image of each map is connected. Each image meets
$\mathbb N$, since it has more than one point and $R$ is totally
disconnected.

Suppose the trace $A$ of an image on $\mathbb N$ were small.
For $n\in A$ the open set $(\mathbb N\setminus A)\cup\{n\}$
would isolate $n$ in the image. The singleton is closed in $E$
by freeness, contradicting connectedness of the image.

The [large image theorem](ultrafilter-extension-large-image.md)
now gives a large set of fixed points for each map. Take their
finite intersection. $\blacksquare$
