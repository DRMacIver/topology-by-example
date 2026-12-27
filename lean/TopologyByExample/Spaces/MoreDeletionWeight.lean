/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Weight after deleting countable sets

If the original points and the members of an original basis can each
be indexed by reals, so can the members of a basis of the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

private def codes (g : ℕ → Option X) : Set X := some ⁻¹' range g

omit [TopologicalSpace X] in
private theorem enumerate {C : Set X} (hc : C.Countable) : ∃ g, codes g = C := by
  rcases C.eq_empty_or_nonempty with he | hn
  · exact ⟨fun _ ↦ none, by ext x; simp [codes, he]⟩
  obtain ⟨f, hf⟩ := hc.exists_eq_range hn
  refine ⟨some ∘ f, ?_⟩
  rw [hf]
  ext x
  simp [codes, mem_range]

omit [TopologicalSpace X] in
private theorem count_codes (hc : #X ≤ 𝔠) : #(ℕ → Option X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_option]
  have h : #X + 1 ≤ 𝔠 :=
    add_le_of_le aleph0_le_continuum hc (one_le_aleph0.trans aleph0_le_continuum)
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

/-- Bounds on the old weight and cardinality bound the new weight. -/
theorem weight (hw : WeightAtMostContinuum X) (hc : #X ≤ 𝔠) :
    WeightAtMostContinuum (CountableDeletion X) := by
  obtain ⟨B, hb, hm⟩ := hw.out
  let d (p : B × (ℕ → Option X)) : Set (CountableDeletion X) :=
    out ⁻¹' p.1.val \ out ⁻¹' codes p.2
  refine ⟨range d, ?_, mk_range_le.trans ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨V, g⟩, rfl⟩
      have h : (codes g).Countable := (countable_range g).preimage (Option.some_injective _)
      exact ((hb.isOpen V.property).preimage continuousOut).sdiff
        (isClosedOfCountable (h.preimage bijective_out.1))
    intro x U hx ho
    obtain ⟨V, hv, hm, C, hc, ht⟩ := isOpenIff.mp ho x hx
    obtain ⟨W, hB, hw, hs⟩ := hb.exists_subset_of_mem_open hm hv
    obtain ⟨g, hg⟩ := enumerate (hc.mono (sdiff_subset (t := {out x})))
    refine ⟨_, mem_range_self ((⟨W, hB⟩ : B), g), ⟨hw, ?_⟩, fun y hy ↦ ?_⟩
    · change out x ∉ codes g
      simp [hg]
    by_cases he : y = x
    · exact he.symm ▸ hx
    refine ht y (hs hy.1) fun hn ↦ hy.2 ?_
    change out y ∈ codes g
    rw [hg]
    exact ⟨hn, fun h ↦ he (bijective_out.1 h)⟩
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum hm (count_codes hc)

theorem second_countable_weight [SecondCountableTopology X] [T0Space X] :
    WeightAtMostContinuum (CountableDeletion X) :=
  weight CompactHausdorff.secondCountable_weightAtMostContinuum
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

end TopologyByExample.CountableDeletion
