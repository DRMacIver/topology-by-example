---
name: Two-sided chain of finite acyclic spaces with nonabelian fundamental group
family: bead-chains
hypothesis: [acyclic, nonabelian]
witness:
  X: TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84Code.Space
  p: '(⟨0, by decide⟩ : TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84Code.Space)'
witness_proofs:
  acyclic: TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84_acyclic
  nonabelian: 'fun h ↦ Bool.false_ne_true (TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84_pi1Values.abelianFundamentalGroup.mp h)'
order: 2
example: the 84-point acyclic space with Higman fundamental group, marked at point zero
example_name: the two-sided chain of 84-point Higman spaces
construction: base
forms:
  subject: a chain of finite acyclic spaces with nonabelian fundamental group
---
## Definition

Take the [two-sided chain](../../families/bead-chains/index.md) of a
finite acyclic space with nonabelian fundamental group. For example,
use the [84-point space](../acyclic-higman-order/index.md) marked at
point $0$.

## Description

The chain is [acyclic](../../families/bead-chains/values/acyclic.md),
but its [fundamental group is not finitely generated](../../families/bead-chains/values/finitely-generated-fundamental-group.md).
