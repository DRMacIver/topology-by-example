/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity

/-!
# Point-countable bases of compact spaces

In a point-countable family only countably many sets can be indispensable
in finite covers of a given subset. Compact T₁ spaces with point-countable
bases are therefore second countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*}

namespace BasisMultiplicity

/-- A member of a finite cover is indispensable if some point of the covered set
belongs to it and to no other member. -/
def Essential (B : Set (Set X)) (S : Set X) (n : ℕ) : Set (Set X) :=
  {U | ∃ F : Finset (Set X), F.card ≤ n ∧ (∀ V ∈ F, V ∈ B) ∧
    (∀ x ∈ S, ∃ V ∈ F, x ∈ V) ∧ U ∈ F ∧
      ∃ x ∈ S, ∀ V ∈ F, x ∈ V → V = U}

/-- The indispensable members of covers of bounded size form a countable family. -/
theorem countable_essential {B : Set (Set X)}
    (h : ∀ x : X, {U ∈ B | x ∈ U}.Countable) (S : Set X) (n : ℕ) :
    (Essential B S n).Countable := by
  classical
  induction n generalizing S with
  | zero =>
    refine (countable_empty : (∅ : Set (Set X)).Countable).mono ?_
    rintro U ⟨F, hf, _, _, hu, _⟩
    exact (Nat.not_lt_of_le hf (Finset.card_pos.mpr ⟨U, hu⟩)).elim
  | succ n ih =>
    rcases S.eq_empty_or_nonempty with hs | ⟨p, hp⟩
    · subst S
      simp [Essential]
    refine ((h p).union ((h p).biUnion fun V _ ↦ ih (S \ V))).mono ?_
    rintro U ⟨F, hf, hb, hc, hu, x, hx, hx'⟩
    obtain ⟨V, hv, hpv⟩ := hc p hp
    have hv' : V ∈ {W ∈ B | p ∈ W} := ⟨hb V hv, hpv⟩
    by_cases he : V = U
    · exact Or.inl (he ▸ hv')
    right
    refine mem_biUnion hv' ⟨F.erase V, ?_, ?_, ?_, Finset.mem_erase.mpr ⟨Ne.symm he, hu⟩,
      x, ⟨hx, fun h' ↦ he (hx' V hv h')⟩, ?_⟩
    · rw [Finset.card_erase_of_mem hv]
      exact Nat.sub_le_iff_le_add.mpr hf
    · exact fun W hw ↦ hb W (Finset.mem_of_mem_erase hw)
    · intro y hy
      obtain ⟨W, hw, hyw⟩ := hc y hy.1
      exact ⟨W, Finset.mem_erase.mpr ⟨fun e ↦ hy.2 (e ▸ hyw), hw⟩, hyw⟩
    · exact fun W hw ↦ hx' W (Finset.mem_of_mem_erase hw)

end BasisMultiplicity

open BasisMultiplicity

variable [TopologicalSpace X] [CompactSpace X] [T1Space X]

/-- A point-countable basis of a compact T₁ space is countable. -/
theorem countable_basis_of_compact {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (h : ∀ x : X, {U ∈ B | x ∈ U}.Countable) : B.Countable := by
  classical
  refine ((countable_iUnion (countable_essential h univ)).insert ∅).mono ?_
  intro U hu
  rcases U.eq_empty_or_nonempty with heu | ⟨p, hp⟩
  · exact Or.inl heu
  let C := {V ∈ B | p ∉ V}
  have hc : Uᶜ ⊆ ⋃ V : C, (V : Set X) := by
    intro x hx
    have hx' : x ∈ ({p} : Set X)ᶜ := fun e ↦ hx ((show x = p from e).symm ▸ hp)
    obtain ⟨V, hv, hxv, hv'⟩ := hb.mem_nhds_iff.mp (isOpen_compl_singleton.mem_nhds hx')
    exact mem_iUnion.mpr ⟨⟨V, hv, fun hpv ↦ hv' hpv rfl⟩, hxv⟩
  obtain ⟨F, hf⟩ := (hb.isOpen hu).isClosed_compl.isCompact.elim_finite_subcover
    (fun V : C ↦ (V : Set X)) (fun V ↦ hb.isOpen V.property.1) hc
  let G := insert U (F.image Subtype.val)
  right
  refine mem_iUnion.mpr ⟨G.card, G, le_rfl, ?_, ?_, Finset.mem_insert_self _ _, p,
    mem_univ _, ?_⟩
  · intro V hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact hu
    obtain ⟨W, _, rfl⟩ := Finset.mem_image.mp hv
    exact W.property.1
  · intro x _
    by_cases hx : x ∈ U
    · exact ⟨U, Finset.mem_insert_self _ _, hx⟩
    obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hf hx)
    exact ⟨V, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hv), hxv⟩
  · intro V hv hpv
    rcases Finset.mem_insert.mp hv with e | hv
    · exact e
    obtain ⟨W, _, rfl⟩ := Finset.mem_image.mp hv
    exact (W.property.2 hpv).elim

/-- A compact T₁ space with a point-countable basis is second countable. -/
theorem HasPointCountableBase.secondCountable_of_compact (h : HasPointCountableBase X) :
    SecondCountableTopology X := by
  obtain ⟨B, hb, hc⟩ := h
  exact hb.secondCountableTopology (countable_basis_of_compact hb hc)

end TopologyByExample
