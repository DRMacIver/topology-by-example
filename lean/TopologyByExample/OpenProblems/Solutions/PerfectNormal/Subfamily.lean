/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Refinement

/-!
# Countable subcovers of open unions in perfectly normal compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Compactness gives a finite subcover of each closed piece of the open union. -/
theorem compact_subfamily (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (ha : A ∈ M) (hao : A ⊆ T) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C := by
  apply countable_subfamily hx hb ha hao
  intro V hv hcov
  have hvt := trans ht hv
  have hsub : insert V A ⊆ T := fun _ hu ↦ (ZFSet.mem_insert_iff.mp hu).elim
    (fun h ↦ h ▸ hv) (fun h ↦ hao h)
  have hc : Covers X (insert V A) := by
    intro x hxx
    by_cases hxv : x ∈ V
    · exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inl rfl), hxv⟩
    obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))
    exact ⟨U, ZFSet.mem_insert_iff.mpr (Or.inr hu), hxu⟩
  obtain ⟨F, hf, hfs, hfc, n, hn, hi⟩ := hk _ (insert_mem hvt ha) ⟨hsub, hc⟩
  have hfm := inter_mem hf ha
  refine ⟨F ∩ A, hfm, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hfm hf (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      (isCountableIn_of_hasInjectionIn hf (trans omega_mem hn) hi
        (isCountableIn_of_mem_aleph1In (omega_subset_alephNatIn 1 hn))), ?_⟩
  intro x hxv
  obtain ⟨hxx, hnv⟩ := ZFSet.mem_sdiff.mp hxv
  obtain ⟨U, hu, hxu⟩ := hfc x hxx
  have hua := (ZFSet.mem_insert_iff.mp (hfs hu)).resolve_left (fun h ↦ hnv (h ▸ hxu))
  exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_inter.mpr ⟨hu, hua⟩, hxu⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
