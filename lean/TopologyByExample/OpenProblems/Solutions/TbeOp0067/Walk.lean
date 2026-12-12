/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0067.Extension
public import TopologyByExample.Theorems.DowkerAlephTwo.Space

/-!
# The walk space when the continuum is at least aleph two

We use the library's construction of the Carvalho–Rodrigues Dowker space.
One side of each disjoint closed pair in its core is Lindelöf. Countably many
basic clopens covering this side and avoiding the other give a clopen separator.
Only sequences from a base of size at most aleph two are required.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker

open DowkerAlephTwo

private abbrev Index := Option (Pt × Omega2)

private def basic : Index → Set Pt
  | none => ∅
  | some (p, γ) => if γ < p.o then G p.o p.z γ else {p}

private theorem exists_basic {A B : Set Pt} (hB : IsClosed B) (hd : Disjoint A B)
    (p : Pt) : ∃ i, IsClopen (basic i) ∧ Disjoint (basic i) B ∧ (p ∈ A → p ∈ basic i) := by
  by_cases hp : p ∈ A
  · have hpB := disjoint_left.mp hd hp
    by_cases hE : p.o ∈ E
    · obtain ⟨γ, hγ, h⟩ := IsClosed.exists_avoid hB hpB hE
      refine ⟨some (p, γ), ?_⟩
      rw [basic, ite_eq_left hγ]
      refine ⟨⟨isClosed_G _ _ hγ, isOpen_G _ _ hγ⟩, disjoint_left.mpr ?_, fun _ ↦ Or.inl rfl⟩
      rintro ⟨ξ, k⟩ (he | ⟨h₁, h₂, hk⟩)
      · exact he.symm ▸ hpB
      · change k = _ at hk
        rw [hk]
        exact h ξ h₁ h₂
    · refine ⟨some (p, p.o), ?_⟩
      rw [basic, ite_eq_right (lt_irrefl _)]
      exact ⟨⟨isClosed_singleton, isOpen_singleton_of_not_mem hE⟩,
        disjoint_singleton_left.mpr hpB, fun _ ↦ rfl⟩
  · exact ⟨none, isClopen_empty, disjoint_bot_left, fun h ↦ (hp h).elim⟩

private theorem clopen_union (U : ℕ → Set Pt) (hU : ∀ n, IsClopen (U n)) :
    IsClopen (⋃ n, U n) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun n ↦ (hU n).isOpen⟩
  intro p hp hE
  choose γ hγ h using fun n ↦ IsClosed.exists_avoid (hU n).isClosed
    (show p ∉ U n from fun H ↦ hp (mem_iUnion.mpr ⟨n, H⟩)) hE
  obtain ⟨b, hb, hbγ⟩ := exists_bound_of_mem_E hE (countable_range γ)
    (forall_mem_range.mpr hγ)
  refine ⟨b, hb, fun ξ hξ hξp hmem ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
  exact h n ξ ((hbγ _ ⟨n, rfl⟩).trans hξ) hξp hn

private def separator (f : ℕ → Index) : Set core :=
  Subtype.val ⁻¹' ⋃ n, basic (f n)

private theorem bounded_separator {A B : Set core} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) (hb : ¬ Big (Subtype.val '' A)) :
    ∃ f, IsClopen (separator f) ∧ A ⊆ separator f ∧ Disjoint (separator f) B := by
  obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hb
  have hL := (isLindelof_le β).of_isClosed_subset (isClosed_image_core hA) hβ
  have hd' : Disjoint (Subtype.val '' A) (Subtype.val '' B) :=
    (disjoint_image_iff Subtype.val_injective).mpr hd
  choose i hi hiB hiA using exists_basic (isClosed_image_core hB) hd'
  have : Nonempty Pt := ⟨⟨β, 0⟩⟩
  obtain ⟨g, hg⟩ := hL.indexed_countable_subcover (fun p ↦ basic (i p))
    (fun p ↦ (hi p).isOpen) fun p hp ↦ mem_iUnion.mpr ⟨p, hiA p hp⟩
  exact ⟨i ∘ g, (clopen_union _ fun n ↦ hi (g n)).preimage continuous_subtypeVal,
    image_subset_iff.mp hg, disjoint_image_right.mp (disjoint_iUnion_left.mpr fun n ↦ hiB (g n))⟩

private theorem mk_sequences (h : ℵ_ 2 ≤ continuum.{0}) : #(ℕ → Index) ≤ 𝔠 := by
  have hI : #Index ≤ 𝔠 := by
    rw [show Index = Option (Pt × Omega2) by rfl, mk_option, mk_prod, lift_id, lift_id, mk_pt,
      mk_omega2, succ_aleph, one_add_one_eq_two]
    exact (add_le_add ((mul_le_mul' h h).trans_eq continuum_mul_self) le_rfl).trans_eq
      (Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum))
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0]
  exact (power_le_power_right hI).trans_eq continuum_power_aleph0

/-- If the continuum is at least aleph two, the walk core has a separable Dowker extension. -/
theorem of_aleph_two_le (h : ℵ_ 2 ≤ continuum.{0}) :
    OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  apply of_separators separator not_countablyParacompactSpace_core (mk_sequences h)
  intro A B hA hB hd
  by_cases ha : Big (Subtype.val '' A)
  · have hb : ¬ Big (Subtype.val '' B) :=
      core_spec (isClosed_image_core hA) (isClosed_image_core hB) (Subtype.coe_image_subset _ _)
        (Subtype.coe_image_subset _ _) ((disjoint_image_iff Subtype.val_injective).mpr hd) ha
    obtain ⟨f, hf, hs⟩ := bounded_separator hB hA hd.symm hb
    exact ⟨f, hf, Or.inr hs⟩
  · obtain ⟨f, hf, hs⟩ := bounded_separator hA hB hd ha
    exact ⟨f, hf, Or.inl hs⟩

end TopologyByExample.SeparableDowker
