/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Pseudointersection
public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Cohen.Profiles
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# Martin's axiom for centred posets in three models

The values of `𝔰 = ℵ₁`, `𝔭 = 𝔠` and the two forms of Martin's axiom in three countable transitive
models: a model of CH, a model of GCH extended by `ℵ₂` Cohen reals, and a model of Martin's axiom
for `ℵ₁` dense sets with `𝔠 = ℵ₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Values in three models -/

section

/-- Some countable transitive model satisfies `𝔰 = ℵ₁`, `𝔭 = 𝔠`, `MA(σ-centred)` and `¬ MA(ℵ₁)`. The
proof takes a model of CH. -/
theorem exists_ctm_ch_centredMartin :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, hCH, _⟩ := exists_ctm_constructible_profile.{u}
  exact ⟨M,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- Some countable transitive model satisfies `𝔰 = ℵ₁`, `¬ (𝔭 = 𝔠)`, `¬ MA(σ-centred)` and
`¬ MA(ℵ₁)`. The proof adds `ℵ₂` Cohen reals to a model of GCH. -/
theorem exists_ctm_cohen_centredMartin :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨_, _, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn (M₀.extend poset hG).carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  exact ⟨M₀.extend poset hG, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1⟩

/-- Some countable transitive model satisfies `¬ (𝔰 = ℵ₁)`, `𝔭 = 𝔠`, `MA(σ-centred)` and `MA(ℵ₁)`.
The proof takes a model of `MA(ℵ₁)` with `𝔠 = ℵ₂`. -/
theorem exists_ctm_martin_centredMartin :
    ∃ M : CTM.{u},
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hC2, _, _, _, _, _, _, _, _, _, _, hMA⟩ := exists_ctm_ma_aleph1_profile.{u}
  have hMAS := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  exact ⟨M,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMAS,
    hMAS, hMA⟩

end

end TopologyByExample.Forcing
