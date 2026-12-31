---
name: Ultrafilter closed extension of the Cantor set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorUltrafilter.Space
  module: TopologyByExample.Spaces.CantorUltrafilter
forms:
  subject: the ultrafilter closed extension of the Cantor set
---
## Definition

Fix a free [ultrafilter](../free-ultrafilter-topology/index.md)
$\mathcal U$ on $\mathbb N$ and call its members *large*.
Take the disjoint union of the underlying sets of the
[Cantor set](../cantor-set/index.md) $C=2^{\mathbb N}$ and $\mathbb N$.
The nonempty open subsets of $X=C\sqcup\mathbb N$ are the sets
$V\cup A$ with $V$ open in $C$ and $A$ large.

This is the [ultrafilter attachment](../../operators/ultrafilter-attachment.md)
with all of $C$ marked. The natural numbers form an open dense
subspace. The Cantor set is closed and retains its topology, since
each of its open sets $V$ is the trace of $V\cup\mathbb N$.
In the [ultrafilter-glued sum](../ultrafilter-cantor-sum/index.md)
on the same set, every subset of $\mathbb N$ is open.

## Description

The space is [hyperconnected](hyperconnected.md), hence
[extremally disconnected](../../theorems/hyperconnected-implies-extremally-disconnected.md).
It is [biconnected](biconnected.md), with a
[countable dispersion set](has-countable-dispersion-set.md) but
[no dispersion point](has-dispersion-point.md). It has
[continuum many points](cardinality-c.md) and a
[$G_\delta$-diagonal](gdelta-diagonal.md).

The space is [hemicompact](hemicompact.md), hence
[σ-compact](../../theorems/hemicompact-implies-sigma-compact.md), so
every open ω-cover has a
[groupable ω-subcover](../../theorems/sigma-compact-implies-omega-choose-groupable.md).
Its [KC square](kc-square.md) makes it
[KC](../../theorems/kc-square-implies-kc.md) and hence
[weak Hausdorff](../../theorems/kc-space-implies-weak-hausdorff.md).
The [Cantor copy](contains-cantor-set.md) therefore
[rules out Rothberger selection](../../theorems/weak-hausdorff-contains-cantor-set-not-rothberger.md).

The dense sets $\mathbb N$ and $\mathbb N\cup\{c\}$, for $c\in C$,
witness failure of [countable dense homogeneity](countable-dense-homogeneous.md).
Compare the [extension by a discrete space](../ultrafilter-discrete-extension/index.md).

Any finite family of nonconstant continuous self-maps
[fixes a common dense open set](../../theorems/ultrafilter-extension-common-fixed.md).
Even for commuting involutions, a [countable family](results/involutions.md)
can have no common fixed point.
