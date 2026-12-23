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

An acyclic space cannot be distinguished from a point by integral singular homology. Every [weakly contractible](../theorems/weakly-contractible-implies-acyclic.md) space is acyclic, and in particular every [contractible](contractible.md) one. For [simply connected](simply-connected.md) spaces the converse holds up to weak contractibility: a [simply connected acyclic space is aspherical](../theorems/acyclic-simply-connected-implies-aspherical.md), so all of its homotopy groups vanish. Without simple connectedness it fails: the [Higman ray](../spaces/higman-ray/index.md) is acyclic but not simply connected.
