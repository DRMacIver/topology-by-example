/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBasic

/-!
# Countable samples without isolated codes

Every uncountable set of Cantor codes has a countable dense-in-itself
subset whose closure is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set Filter Topology TopologicalSpace PiNat TwinPatches

theorem core {A : Set Code} (ha : ¬A.Countable) :
    ∃ S ⊆ A, (A \ S).Countable ∧ ¬S.Countable ∧ ∀ a ∈ S, ∀ n, ¬(S ∩ cylinder a n).Countable := by
  let B := {U : Set Code | (∃ a : Code, ∃ n, U = cylinder a n) ∧ (A ∩ U).Countable}
  let T := ⋃ U ∈ B, A ∩ U
  have hc : B.Countable := cylinders_countable.mono fun _ h ↦ h.1
  have ht : T.Countable := hc.biUnion fun _ h ↦ h.2
  refine ⟨A \ T, sdiff_subset, ht.mono ?_, fun h ↦ ha ((h.union ht).mono ?_), ?_⟩
  · exact fun x hx ↦ Classical.byContradiction fun h ↦ hx.2 ⟨hx.1, h⟩
  · intro x hx
    by_cases h : x ∈ T
    · exact Or.inr h
    exact Or.inl ⟨hx, h⟩
  intro x hx n hn
  apply hx.2
  refine mem_iUnion₂.mpr ⟨_, ⟨⟨x, n, rfl⟩, (hn.union ht).mono ?_⟩, hx.1,
    self_mem_cylinder _ _⟩
  intro y hy
  by_cases h : y ∈ T
  · exact Or.inr h
  exact Or.inl ⟨⟨hy.1, h⟩, hy.2⟩

/-- A countable set with a large closure, with no isolated points. -/
def Sample (D : Set Code) : Prop :=
  D.Countable ∧ ¬(closure D).Countable ∧
    ∀ a ∈ D, ∀ k, ∃ b ∈ D, b ≠ a ∧ b ∈ cylinder a k

theorem sample_exists {A : Set Code} (ha : ¬A.Countable) : ∃ D ⊆ A, Sample D := by
  obtain ⟨S, hs, -, hu, hh⟩ := core ha
  have : Nonempty S := (ne_empty_iff_nonempty.mp
    (show S ≠ ∅ from fun h ↦ hu (h.symm ▸ countable_empty))).to_subtype
  obtain ⟨u, hd⟩ := exists_dense_seq S
  let D := range (fun n ↦ (u n).val)
  have hi : D ⊆ S := range_subset_iff.mpr fun n ↦ (u n).property
  have hc : S ⊆ closure D := fun x hx ↦
    map_mem_closure continuous_subtypeVal (hd (⟨x, hx⟩ : S))
      (by rintro _ ⟨i, rfl⟩; exact mem_range_self i)
  refine ⟨D, hi.trans hs, countable_range _, fun h ↦ hu (h.mono hc), ?_⟩
  intro a ha k
  have he : ¬S ∩ cylinder a k ⊆ ({a} : Set Code) :=
    fun h ↦ hh a (hi ha) k ((countable_singleton a).mono h)
  obtain ⟨x, hx, hx'⟩ := not_subset.mp he
  obtain ⟨b, ⟨hb, hb'⟩, hd⟩ := mem_closure_iff_nhds.mp (hc hx.1) _
    (((cyl_clopen a k).2.sdiff isClosed_singleton).mem_nhds ⟨hx.2, hx'⟩)
  exact ⟨b, hd, hb', hb⟩

end TopologyByExample.IncidentTwins
