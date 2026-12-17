---
name: Ultrafilter sequence space with rigid tree branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterSequenceRigid.Space
  module: TopologyByExample.Spaces.UltrafilterSequenceRigid
forms:
  subject: the ultrafilter sequence space with rigid tree branches
---
## Definition

Start from the [ultrafilter sequence space](../ultrafilter-sequence/index.md) on $[0, 1] \cup \{p\}$,
where $D \subseteq [0, 1]$ is countable and dense, each branch $x \in [0, 1] \setminus D$ carries
the ultrafilter image $\mathcal{F}_x$ of an approximating sequence $u_x : \mathbb{N} \to D$, and
neighbourhoods of $p$ omit countable Euclidean-closed subsets of $[0, 1]$. Replace each isolated
point $d \in D$ by a clopen copy of the [rigid tree layer](../rigid-tree-layer/index.md) $H$:
a set is open iff its intersection with each copy $\{d\} \times H$ is open in $H$, whenever it
contains $p$ it contains all full fibres outside a countable Euclidean-closed set $C \subseteq [0, 1]$,
and whenever it contains a branch $x \in [0, 1] \setminus D$ it contains full fibres over an
$\mathcal{F}_x$-large subset of $D$.

## Description

The natural projection onto the ultrafilter sequence space is continuous with countable clopen
fibres over $D$ and singleton fibres elsewhere. This preserves zero-dimensionality, Lindelöfness,
separability, countable tightness, anticompactness, cardinality $\mathfrak{c}$, and the failure of
complete normality (witnessed by the continuum-sized discrete set of branches). Because every
attached copy of the rigid tree layer is meagre and their countable union is dense and open, the
entire space is meagre.
