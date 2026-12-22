---
name: Two-sided chain of finite rationally acyclic spaces with nonzero first homology
family: bead-chains
hypothesis: [rational, nonzero]
witness:
  X: TopologyByExample.FinitePoset.HomologyCert.Examples.ProjectivePlane.code.Space
  p: '(⟨0, by decide⟩ : TopologyByExample.FinitePoset.HomologyCert.Examples.ProjectivePlane.code.Space)'
witness_proofs:
  rational: TopologyByExample.FinitePoset.HomologyCert.Examples.projectivePlane_rationallyAcyclic
  nonzero: TopologyByExample.FinitePoset.HomologyCert.Examples.projectivePlane_not_trivialFirstHomology
order: 1
example: the 31-point face space of the projective plane marked at vertex zero
example_name: the two-sided chain of face spaces of the projective plane
construction: base
forms:
  subject: a chain of finite rationally acyclic spaces with nonzero first homology
---
## Definition

Take the [two-sided chain](../../families/bead-chains/index.md) of a
finite rationally acyclic space with nonzero first integral homology.
For example, use the [face space of the six-vertex projective plane](../projective-plane-face-order/index.md)
marked at vertex $0$.

## Description

The chain is [rationally acyclic](../../families/bead-chains/values/rationally-acyclic.md)
and has [infinitely generated integral homology](../../families/bead-chains/values/finitely-generated-homology.md).
