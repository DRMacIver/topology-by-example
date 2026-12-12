---
name: '$\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$'
aliases: ['sigma-product of Cantor cube of weight $2^{\mathfrak{c}}$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: 'the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$'
---
## Definition

The subspace of the Cantor cube $\{0, 1\}^{\mathcal{P}(\mathbb{R})}$ consisting of all functions $x : \mathcal{P}(\mathbb{R}) \to \{0, 1\}$ with only finitely many coordinates equal to $1$, endowed with the subspace product topology.

## Description

This space is Hausdorff, completely regular, satisfies the countable chain condition, and is Fréchet–Urysohn (hence radial and of countable tightness), yet both its cardinality and its weight are at least $2^{\mathfrak{c}} > \mathfrak{c}$.
