---
name: 'Compact weakly first countable $\alpha_{2}$ space failing $\alpha_{1.5}$ with a focal point'
family: focal-psi-spaces
requires: [ch]
hypothesis: []
order: 2
witness:
  A: TopologyByExample.Alpha.RootedPsi.second
example: 'an almost disjoint family representing the corner of the matrix with the ultrafilter test within rows and the finiteness test on exceptional indices'
example_name: 'the focal extension representing the corner of the matrix with the ultrafilter test within rows and the finiteness test on exceptional indices'
construction: base
lean:
  module: TopologyByExample.Spaces.RootedPsi
forms:
  subject: 'the focal extension representing the corner of the matrix with the ultrafilter test within rows and the finiteness test on exceptional indices'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take the [matrix with the ultrafilter test within rows and the finiteness test on exceptional indices](../matrix-alpha-2/index.md).
Identify its countably infinite underlying set with $\mathbb N$ and
choose a maximal almost disjoint family among the infinite sets
converging to its corner. Form the corresponding
[Ψ-space with two additional points](../../families/focal-psi-spaces/index.md).

## Description

This space has [$\alpha_{2}$](alpha-2.md) and
[fails $\alpha_{1.5}$](alpha-1-5.md). It has
[weak first countability](../../families/focal-psi-spaces/values/weakly-first-countable.md)
and the [Fréchet–Urysohn property](../../families/focal-psi-spaces/values/frechet-urysohn.md)
along with [coherence](../../families/focal-psi-spaces/values/coherent.md)
and a [focal point](../../families/focal-psi-spaces/values/has-focal-point.md).
