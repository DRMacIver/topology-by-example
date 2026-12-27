/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Algebras of sets without finite nonempty members

Extend such a Boolean algebra by Zorn's lemma. A set can be adjoined
whenever both of its sides meet every old element either infinitely
often or not at all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CrowdedAlgebra

variable {X : Type*}

/-- A Boolean algebra of sets with no nonempty finite member. -/
structure Good (B : Set (Set X)) : Prop where
  /-- The whole space belongs. -/
  univ_mem : univ ∈ B
  /-- Complements belong. -/
  compl_mem : ∀ ⦃U⦄, U ∈ B → Uᶜ ∈ B
  /-- Binary intersections belong. -/
  inter_mem : ∀ ⦃U V⦄, U ∈ B → V ∈ B → U ∩ V ∈ B
  /-- Nonempty members are infinite. -/
  infinite : ∀ ⦃U⦄, U ∈ B → U.Nonempty → U.Infinite

/-- Every such algebra extends to a maximal one. -/
theorem exists_maximal {A : Set (Set X)} (ha : Good A) :
    ∃ B, A ⊆ B ∧ Maximal Good B := by
  have upper (c : Set (Set (Set X))) (hc : c ⊆ {B | Good B}) (hd : IsChain (· ⊆ ·) c)
      (hn : c.Nonempty) : ∃ B ∈ {B | Good B}, ∀ U ∈ c, U ⊆ B := by
    obtain ⟨B, hb⟩ := hn
    refine ⟨⋃₀ c, ⟨⟨B, hb, (hc hb).univ_mem⟩, ?_, ?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro U ⟨B, hb, hu⟩
      exact ⟨B, hb, (hc hb).compl_mem hu⟩
    · rintro U V ⟨B, hb, hu⟩ ⟨C, hc', hv⟩
      rcases hd.total hb hc' with h | h
      · exact ⟨C, hc', (hc hc').inter_mem (h hu) hv⟩
      exact ⟨B, hb, (hc hb).inter_mem hu (h hv)⟩
    · rintro U ⟨B, hb, hu⟩
      exact (hc hb).infinite hu
  exact zorn_subset_nonempty {B | Good B} upper A ha

/-- A partition preserving infinite nonempty traces belongs to a maximal algebra. -/
theorem mem_of_traces {B : Set (Set X)} (hb : Maximal Good B) {S : Set X}
    (hl : ∀ U ∈ B, (U ∩ S).Nonempty → (U ∩ S).Infinite)
    (hr : ∀ U ∈ B, (U ∩ Sᶜ).Nonempty → (U ∩ Sᶜ).Infinite) : S ∈ B := by
  let C := {W : Set X | ∃ U ∈ B, ∃ V ∈ B, W = (U ∩ S) ∪ (V ∩ Sᶜ)}
  have hsub : B ⊆ C := by
    intro U hu
    refine ⟨U, hu, U, hu, ?_⟩
    simp
  have hg : Good C := by
    refine ⟨hsub hb.1.univ_mem, ?_, ?_, ?_⟩
    · rintro _ ⟨U, hu, V, hv, rfl⟩
      refine ⟨Uᶜ, hb.1.compl_mem hu, Vᶜ, hb.1.compl_mem hv, ?_⟩
      ext x
      by_cases h : x ∈ S <;> simp [h]
    · rintro _ _ ⟨U, hu, V, hv, rfl⟩ ⟨A, ha, D, hd, rfl⟩
      refine ⟨U ∩ A, hb.1.inter_mem hu ha, V ∩ D, hb.1.inter_mem hv hd, ?_⟩
      ext x
      by_cases h : x ∈ S <;> simp [h]
    · rintro _ ⟨U, hu, V, hv, rfl⟩ ⟨x, h | h⟩
      · exact (hl U hu ⟨x, h⟩).mono subset_union_left
      exact (hr V hv ⟨x, h⟩).mono subset_union_right
  exact hb.2 hg hsub ⟨univ, hb.1.univ_mem, univᶜ, hb.1.compl_mem hb.1.univ_mem, by simp⟩

end TopologyByExample.CrowdedAlgebra
