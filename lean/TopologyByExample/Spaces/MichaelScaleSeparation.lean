/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleProfiles
public import TopologyByExample.Spaces.MichaelProfiles
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.SparseTwin042

/-!
# Separation and cellularity in Michael scale powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification ScaleSets
open OpenProblems.Solutions.ClopenTranslationSwap

namespace Scale

variable (s : Scale) (I : Type)

theorem nontrivial : Nontrivial s.Space := by
  by_contra hn
  have : Subsingleton s.Space := not_nontrivial_iff_subsingleton.mp hn
  exact s.not_countable inferInstance

theorem zero_dimensional : ZeroDimensionalSpace (s.Power I) := by
  have : ZeroDimensionalSpace (ℕ → Bool) := zeroDimensionalSpace_pi
  have : ZeroDimensionalSpace s.Space := MichaelModification.zero_dimensional
  exact zeroDimensionalSpace_pi

theorem submetrizable [Countable I] : SubmetrizableSpace (s.Power I) := by
  let f : s.Power I → I → ℕ → Bool := fun z i ↦ out (z i)
  exact RealExtension.submetrizableSpace_of_continuous_injective (f := f)
    (continuous_pi fun i ↦ continuous_out.comp (continuous_apply i))
    (fun _ _ h ↦ funext fun i ↦ injective_out (congrFun h i))

theorem has_isolated [Finite I] : HasIsolatedPoint (s.Power I) := by
  have hi : (isolated finiteSupport s.family.codes).Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun he ↦ uncountable_isolated countable_finiteSupport
      s.codes_large (by rw [he]; exact countable_empty)
  obtain ⟨p, hp⟩ := hi
  refine ⟨fun _ ↦ p, ?_⟩
  have he : {fun _ : I ↦ p} = ⋂ i : I, (fun z : s.Power I ↦ z i) ⁻¹' {p} := by
    ext z
    simp only [mem_iInter, mem_preimage, mem_singleton_iff, funext_iff]
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦ (open_singleton hp).preimage (continuous_apply i)

theorem perfect [Infinite I] : PerfectSpace (s.Power I) := by
  have := s.nontrivial
  exact perfectSpace_pi_of_infinite

variable [Nonempty I]

theorem power_nontrivial : Nontrivial (s.Power I) := by
  have := s.nontrivial
  infer_instance

theorem not_ccc :
    ¬(∀ S : Set (Set (s.Power I)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hc
  have hx := ccc_of_continuous_surjective (continuous_apply (Classical.arbitrary I))
    (fun p ↦ ⟨fun _ ↦ p, rfl⟩) hc
  exact uncountable_isolated countable_finiteSupport s.codes_large
    ((DispersionIsolated.countable_of_ccc hx).mono fun _ hp ↦ open_singleton hp)

end Scale

end TopologyByExample.MichaelScale
