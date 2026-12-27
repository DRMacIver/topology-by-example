/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermLarge
public import TopologyByExample.Spaces.PointwisePermCovered
public import TopologyByExample.Spaces.PointwisePermEscape
public import TopologyByExample.Spaces.PointwisePermCategory

/-!
# Identifications of algebraic topologies

Put the comparisons of the conjugation, Zariski and Markov
topologies together and record their consequences for the
finitary subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open GroupTopologies Cardinal

namespace Data

variable (d : Data)

theorem zariski :
    d.long < d.short ∧ d.long = zariskiTopology d.Space ∧
    zariskiTopology d.Space = markovTopology d.Space ∧
    markovTopology d.Space = (inferInstance : TopologicalSpace d.Space) :=
  ⟨d.short_strict, d.long_eq.trans d.zariski_eq.symm, d.zariski_eq.trans d.markov_eq.symm,
    d.markov_eq⟩

theorem short_support :
    @T1Space d.Space d.short ∧ ∀ n,
      IsClosed[d.short] (d.level n) ∧ @IsDiscrete d.Space d.short (d.exactLevel n) :=
  ⟨d.short_t1, d.short_levels⟩

theorem centralizer_bounds :
    (d.Full → (@DiscreteTopology d.Space d.centralizerTopology ↔ #d.I ≤ 𝔠)) ∧
    (d.Full → #d.I ≤ 𝔠 → ∃ s t : d.Space, d.Rigid {s, t}) ∧
    (d.ContainsCountable → 𝔠 < #d.I → ¬ @DiscreteTopology d.Space d.centralizerTopology) ∧
    (d.Finitary → ¬ @DiscreteTopology d.Space d.centralizerTopology) ∧
    (d.Supported → ¬ Countable d.I → ¬ @DiscreteTopology d.Space d.centralizerTopology) :=
  ⟨d.centralizer_full, d.rigid_pair, d.centralizer_large, d.centralizer_finitary,
    d.centralizer_supported⟩

theorem isomorphism {a b : Data} (e : a.Space ≃* b.Space) :
    Continuous e ∧ Continuous e.symm ∧ e ⁻¹' b.finitePart = a.finitePart :=
  ⟨b.automatic e, a.automatic e.symm, finitePart_preimage e⟩

theorem category :
    Dense d.finitePart ∧ IsMeagre d.finitePart ∧
    d.finitePart = ⋃ n, d.exactLevel n ∧
    (∀ n, IsDiscrete (d.exactLevel n)) ∧ ∀ n, IsNowhereDense (d.level n) :=
  ⟨d.dense_finite, d.finitePart_meagre, d.finitePart_eq, fun n ↦ (d.levels n).2,
    d.level_nowhere⟩

end Data

end TopologyByExample.PointwisePerm
