/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Remainders of dense discrete sets and character one

The countable discrete space is H-Lindelöf. Preserving the raw character in a
Hausdorff extension forces every point of the extension to remain isolated.
This argument uses the character without a lower bound of ℵ₀.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CharacterOne

open QagtPartQ2

private theorem countable_discrete : IsHLindelof ℕ := by
  refine ⟨inferInstance, ?_⟩
  intro U _ hu
  have h (x : ℕ) : ∃ V ∈ U, x ∈ V := mem_sUnion.mp (hu.symm ▸ mem_univ x)
  choose V hv hx using h
  refine ⟨range V, ∅, range_subset_iff.mpr hv, countable_range V, by simp, ?_⟩
  exact eq_univ_of_forall fun x ↦ Or.inl (mem_sUnion.mpr ⟨V x, mem_range_self x, hx x⟩)

private theorem character_nat : topCharacter ℕ ≤ 1 := by
  refine ciSup_le fun x ↦ csInf_le' ⟨{{x}}, ?_, ?_, mk_singleton _⟩
  · rintro _ rfl
    exact ⟨isOpen_discrete _, rfl⟩
  · exact fun _ _ hx ↦ ⟨{x}, rfl, singleton_subset_iff.mpr hx⟩

private theorem isolated {X : Type} [TopologicalSpace X] [T1Space X]
    (h : topCharacter X ≤ 1) (x : X) : IsOpen ({x} : Set X) := by
  have hle : topCharacterAt X x ≤ 1 := (le_ciSup bddAbove_of_small x).trans h
  have hne : {κ : Cardinal.{0} | ∃ B : Set (Set X), (∀ U ∈ B, IsOpen U ∧ x ∈ U) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ V ∈ B, V ⊆ U) ∧ #B = κ}.Nonempty :=
    ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ hu ↦ hu, fun U ho hx ↦ ⟨U, ⟨ho, hx⟩, Subset.rfl⟩, rfl⟩
  obtain ⟨B, ho, hb, hc⟩ := csInf_mem hne
  have hu : B.Subsingleton := mk_le_one_iff_set_subsingleton.mp (hc.le.trans hle)
  obtain ⟨V, hv, _⟩ := hb _ isOpen_univ (mem_univ x)
  have he : V = {x} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr (ho _ hv).2)
    intro y hy
    by_contra hne
    obtain ⟨W, hw, hsub⟩ := hb _ (isOpen_compl_singleton (x := y)) (Ne.symm hne)
    exact hsub ((hu hv hw) ▸ hy) rfl
  exact he ▸ (ho _ hv).1

/-- TBE-OP-2958 fails when the size of a local base can be one. -/
public theorem disproved : ¬ BellaHLindelofRemainderOfDiscreteSameCardAndChar := by
  intro h
  obtain ⟨Y, t, e, hy, _, hd, _, _, hc⟩ := h ℕ inferInstance countable_discrete
  have : T2Space Y := hy.1
  have ho := isolated (hc.le.trans character_nat) (e 0)
  obtain ⟨x, hx, hne⟩ := hd.inter_open_nonempty _ ho (singleton_nonempty _)
  exact hne ⟨0, Eq.symm hx⟩

end TopologyByExample.OpenProblems.Resolved.CharacterOne
