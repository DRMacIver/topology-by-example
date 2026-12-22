---
name: Acyclic
aliases: [integrally acyclic, homologically trivial]
role: secondary
lean: TopologyByExample.AcyclicSpace X
lean_invariant: TopologyByExample.Homeomorph.acyclicSpace_iff
forms:
  adjective: acyclic
  predicate: is acyclic
  negation: is not acyclic
  plural: are acyclic
  plural_negation: are not acyclic
---
## Definition

A space $X$ is **acyclic** if its reduced integral singular homology vanishes in
every degree: equivalently, $X$ is nonempty and
[path connected](path-connected.md) (so $H_0(X; \mathbb{Z}) \cong \mathbb{Z}$)
and $H_n(X; \mathbb{Z}) = 0$ for all $n \ge 1$.

Every [contractible](contractible.md) space is acyclic, and every acyclic space
is [rationally acyclic](rationally-acyclic.md), has
[trivial first homology](trivial-first-homology.md), has
[torsion-free homology](torsion-free-homology.md), and has
[finitely generated total homology](finitely-generated-homology.md).

## Motivation

Acyclicity is the homological analogue of [contractibility](contractible.md): an acyclic space is indistinguishable from a point by integral singular homology. Because homology is coarser than homotopy, a space can be acyclic without being contractible or even [simply connected](simply-connected.md), as demonstrated by spaces with nontrivial perfect fundamental groups. Acyclicity is therefore a standard testbed for comparing homological triviality against stronger homotopy conditions such as [weak contractibility](weakly-contractible.md) and [asphericity](aspherical.md).
