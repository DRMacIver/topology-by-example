---
name: 'Dyadic $\ell^2$-group $\sqcup$ free ultrafilter topology on $\mathbb{N}$'
aliases: []
construction:
  operator: sum
  args: [dyadic-l2-group, free-ultrafilter-topology]
forms:
  subject: 'the sum of the dyadic ℓ²-group and the free ultrafilter topology'
---
## Definition

Let $X$ be [the dyadic $\ell^2$-group](../dyadic-l2-group/index.md) and let $Y$ be [the free ultrafilter topology](../free-ultrafilter-topology/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $Y$ [has an element of infinite order](../free-ultrafilter-topology/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
