---
name: Homology of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~arg1.finitely-generated-homology, result.finitely-generated-homology]
  - [~result.acyclic, arg1.acyclic]
  - [~arg1.acyclic, result.acyclic]
  - [~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.ChainExtension.euler_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.trivialFirstHomology_iff.mp,
  TopologyByExample.ChainExtension.trivialFirstHomology_iff.mpr,
  TopologyByExample.ChainExtension.torsionFreeHomology_iff.mp,
  TopologyByExample.ChainExtension.torsionFreeHomology_iff.mpr,
  TopologyByExample.ChainExtension.finitelyGeneratedHomology_iff.mp,
  TopologyByExample.ChainExtension.finitelyGeneratedHomology_iff.mpr,
  TopologyByExample.ChainExtension.acyclic_iff.mp,
  TopologyByExample.ChainExtension.acyclic_iff.mpr,
  TopologyByExample.ChainExtension.rationallyAcyclic_iff.mp,
  TopologyByExample.ChainExtension.rationallyAcyclic_iff.mpr,
  TopologyByExample.ChainExtension.euler_iff.mp,
  TopologyByExample.ChainExtension.euler_iff.mpr⟩
---
## Statement

The [chain extension](../operators/chain-extension.md) of $X$ has each of
the following properties if and only if $X$ does.

* [Trivial first homology](../properties/trivial-first-homology.md),
  [torsion-free homology](../properties/torsion-free-homology.md) or
  [finitely generated total homology](../properties/finitely-generated-homology.md).
* Being [acyclic](../properties/acyclic.md) or
  [rationally acyclic](../properties/rationally-acyclic.md).
* [Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

The collapse of the chains is a
[homotopy equivalence](chain-extension-homotopy.md). It therefore induces
isomorphisms on integral and rational homology in every degree.
$\blacksquare$
