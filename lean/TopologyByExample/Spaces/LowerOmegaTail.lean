/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Theorems.GenericPoints

/-!
# A countable reverse sequence below the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LowerOmegaTail

noncomputable section

open Cardinal Ordinal

/-- The countable ordinals with the lower-set topology. -/
abbrev Tail := LowerOrdinal.{0} (Ordinal.omega 1)

/-- The lower-set topology on the order sum ω* + ω₁. -/
def Space := ℕᵒᵈ ⊕ₗ Tail

instance : LinearOrder Space := inferInstanceAs (LinearOrder (ℕᵒᵈ ⊕ₗ Tail))
instance : TopologicalSpace Space := Topology.lowerSet _
instance : Topology.IsLowerSet Space := ⟨rfl⟩

/-- The points of the reverse sequence. -/
def left (n : ℕᵒᵈ) : Space := toLex (Sum.inl n)
/-- The points of the copy of the countable ordinals. -/
def right (a : Tail) : Space := toLex (Sum.inr a)

private theorem cases_point (x : Space) :
    (∃ n, x = left n) ∨ ∃ a, x = right a := by
  rcases toLex.surjective (show ℕᵒᵈ ⊕ₗ Tail from x) with ⟨n | a, rfl⟩
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨a, rfl⟩

instance : Nonempty Space := ⟨left 0⟩

theorem hereditary : HereditarilyConnectedSpace Space := OrdinalLower.hereditarilyConnected

theorem t0 : T0Space Space := by
  refine ⟨fun _ _ h ↦ le_antisymm ?_ ?_⟩
  · exact Topology.IsLowerSet.specializes_iff_le.mp h.specializes
  · exact Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes

private theorem below (x : Space) : ∃ n, left n < x := by
  rcases cases_point x with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · obtain ⟨m, hm⟩ := exists_lt n
    exact ⟨m, Sum.Lex.inl_lt_inl_iff.mpr hm⟩
  · exact ⟨0, Sum.Lex.inl_lt_inr _ _⟩

theorem separable : SeparableSpace Space := by
  refine ⟨range left, countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro u hu ⟨x, hx⟩
  obtain ⟨n, hn⟩ := below x
  exact ⟨_, Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hu hn.le hx, mem_range_self n⟩

theorem no_generic : ¬HasGenericPoint Space := by
  rintro ⟨p, hp⟩
  obtain ⟨n, hn⟩ := below p
  exact hn.not_ge (Topology.IsLowerSet.specializes_iff_le.mp (hp (left n)))

theorem uncountable : ¬Countable Space := by
  intro h
  have hi : Function.Injective right := toLex.injective.comp Sum.inr_injective
  have hle := (mk_le_of_injective hi).trans mk_le_aleph0
  rw [show Tail = LowerOrdinal (Ordinal.omega 1) from rfl, LowerOrdinal.cardinality,
    card_omega] at hle
  exact aleph0_lt_aleph_one.not_ge hle

theorem local_countability : LocallyCountableSpace Space := by
  refine ⟨fun x ↦ ⟨Iic x, ?_, ?_⟩⟩
  · rw [Topology.IsLowerSet.nhds_eq_principal_Iic]
    exact mem_principal.mpr subset_rfl
  rcases cases_point x with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · refine (countable_range left).mono fun y hy ↦ ?_
    rcases cases_point y with ⟨m, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨m, rfl⟩
    · exact ((Sum.Lex.inl_lt_inr n b).not_ge hy).elim
  · obtain ⟨U, hu, hU⟩ := ((LowerOrdinal.locallyCountable_iff (Ordinal.omega 1)).mpr le_rfl).out a
    rw [Topology.IsLowerSet.nhds_eq_principal_Iic, mem_principal] at hu
    refine ((countable_range left).union (hU.image right)).mono fun y hy ↦ ?_
    rcases cases_point y with ⟨m, rfl⟩ | ⟨b, rfl⟩
    · exact Or.inl ⟨m, rfl⟩
    · exact Or.inr ⟨b, hu (Sum.Lex.inr_le_inr_iff.mp hy), rfl⟩

end

end TopologyByExample.LowerOmegaTail
