---
name: The countable modification of the finite-label topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpreadClosure.Tagged
  module: TopologyByExample.Spaces.SpreadClosure.CoverValues
forms:
  subject: the countable modification of the finite-label topology
---
## Definition

Start with the [rigid dense subspace of the absolute of Cantor space](../rigid-dense-cantor-absolute/index.md)
$X$ with its labelling $\ell$ by finite subsets of $\mathbb R$: every
infinite subset of $X$ has an accumulation point in $X$ with each label.
Order the finite subsets of $\mathbb R$ by inclusion.

First take the [layered topology](../../glossary/layered-topology.md)
on $X$. Its basic sets are the slices
$$V_{\ge p}=\{x\in V:p\subseteq\ell(x)\}$$
for $V$ open in the original subspace and $p$ a finite set of reals.
Then take the [countable modification](../../theorems/countable-modification-local-pi-bases.md).
Thus a set is closed in the final space if it contains the layered
closure of each of its countable subsets.

## Description

The refinements give [countable tightness](countable-tightness.md)
while preserving [rigidity](rigid.md). The disjoint countably closed
sets with a common adherent point in the original $X$ become
[obstructions to finite covering dimension](finite-dimensional.md).

The empty label gives [countable compactness](countably-compact.md),
and finite unions give the [countable chain condition](countable-chain-condition.md),
hence [weak Lindelöfness](../../properties/weakly-lindelof.md). There are
[continuum many disjoint dense $G_\delta$ sets](results/dense-tests.md),
so no point is isolated. Since the space is
[totally separated](totally-separated.md), no component is open.

The space has [no countable dense set](separable.md), so it is vacuously
[countable dense homogeneous](../../properties/countable-dense-homogeneous.md).
