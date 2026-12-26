/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Erdos

/-!
# Capturing at countable cofinality without square

Label each row injectively in κ. Colour increasing pairs using any countable
cofinal family of bounds for these labels. The Erdős–Rado theorem gives the
matrix conclusion above the continuum.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


variable {κ : Cardinal.{0}}

/-- A countable family of columns suffices at countable cofinality if we
only need to capture large traces. -/
theorem capture_continuum (hk : ℵ₀ ≤ κ) (hc : κ.ord.cof = ℵ₀) :
    ∃ M : Next κ → Set (Set (Next κ)), Capturing κ M 𝔠 := by
  obtain ⟨e, he⟩ := label_initial hk
  obtain ⟨L, hl, hL⟩ := exists_cof_eq κ.ord.ToType
  have hl' := hL.trans ((Ordinal.cof_toType _).trans hc)
  have := (le_aleph0_iff_set_countable.mp hl'.le).to_subtype
  have hcol (x a : Next κ) : ∃ n : L, e a x ≤ n.val := by
    obtain ⟨n, hn, h⟩ := hl (e a x)
    exact ⟨⟨n, hn⟩, h⟩
  choose c hcolour using hcol
  let D (a : Next κ) (n : L) := {x ∈ Iio a | e a x ≤ n.val}
  refine ⟨fun a ↦ range (D a), fun _ ↦ mk_range_le.trans (hl'.trans_le hk), ?_, ?_⟩
  · rintro a _ ⟨n, rfl⟩
    exact ⟨fun _ h ↦ h.1, label_small hk (he a) n.val⟩
  intro B hB
  obtain ⟨H, hhb, hh, n, hn⟩ := erdos_rado c hB
  obtain ⟨A, hah, ha, hi⟩ := first_uncountable hh
  refine ⟨A, hah.trans hhb, ha, fun t ht hct ↦ ?_⟩
  obtain ⟨a, haa, hta⟩ := bounded_in ha hi ht hct
  refine ⟨a, hi a haa, D a n, mem_range_self _, fun x hx ↦ ⟨hta x hx, ?_⟩⟩
  rw [← hn x (hah (ht hx)) a (hah haa) (hta x hx)]
  exact hcolour x a

/-- A singular cardinal above ℵ₁ is above the continuum when 𝔠 = ℵ₂. -/
theorem continuum_lt_singular (hc : continuum.{0} = ℵ_ 2) (hk : ℵ₁ < κ)
    (hs : κ.IsSingular) : 𝔠 < κ := by
  have h : Order.succ (ℵ₁ : Cardinal.{0}) ≤ κ := succ_le_of_lt hk
  have hr := isRegular_succ (aleph0_lt_aleph_one.le : ℵ₀ ≤ (ℵ₁ : Cardinal.{0}))
  rw [succ_aleph, one_add_one_eq_two] at h hr
  rw [hc]
  exact h.lt_of_ne fun he ↦ hs.not_isRegular (he ▸ hr)

end TopologyByExample.TightReflection
