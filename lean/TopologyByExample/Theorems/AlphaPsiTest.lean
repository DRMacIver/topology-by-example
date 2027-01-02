/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPsi
public import TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing the α-hierarchy on compactified Ψ-spaces

A maximal almost disjoint family of sets missing neighbourhoods codes
the convergence problem at any point of a countably infinite space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Psi

variable {X : Type*} [TopologicalSpace X] {k l : Kind}

open Orthogonal

/-- Code convergence while retaining prescribed almost disjoint tests.
Each prescribed member must miss some neighbourhood of the limit. -/
theorem encode_extending (x : X) (e : ℕ ≃ X) {B : Set (Set ℕ)}
    (hb : IsAlmostDisjointFamily B) (hm : ∀ b ∈ B, ∃ U ∈ 𝓝 x, ∀ n ∈ b, e n ∉ U) :
    ∃ A : Set (Set ℕ), B ⊆ A ∧ IsAlmostDisjointFamily A ∧
      ∀ S : Set X, Converges x S ↔ Avoids A (e ⁻¹' S) := by
  let misses (a : Set ℕ) := ∃ U ∈ 𝓝 x, ∀ n ∈ a, e n ∉ U
  let good (A : Set (Set ℕ)) := IsAlmostDisjointFamily A ∧ ∀ a ∈ A, misses a
  obtain ⟨A, hba, ha, hm⟩ := zorn_subset_nonempty {A | good A} (by
    intro c hc ht _
    have h {B} (hb : B ∈ c) : good B := hc hb
    refine ⟨⋃₀ c, ⟨⟨?_, ?_⟩, ?_⟩, fun _ hb ↦ subset_sUnion_of_mem hb⟩
    · rintro a ⟨B, hb, ha⟩
      exact (h hb).1.infinite_members a ha
    · rintro a ⟨B, hb, ha⟩ b ⟨C, hc', hb'⟩ hne
      rcases ht.total hb hc' with hbc | hcb
      · exact (h hc').1.finite_inter (hbc ha) hb' hne
      exact (h hb).1.finite_inter ha (hcb hb') hne
    rintro a ⟨B, hb, ha⟩
    exact (h hb).2 a ha) B ⟨hb, hm⟩
  have hA : good A := ha
  refine ⟨A, hba, hA.1, fun S ↦ ⟨?_, ?_⟩⟩
  · intro h a ha
    obtain ⟨U, hu, hn⟩ := hA.2 a ha
    exact ((h U hu).preimage e.injective.injOn).subset fun n h' ↦ ⟨h'.1, hn n h'.2⟩
  intro hs U hu
  let a := e ⁻¹' (S \ U)
  have he : e '' a = S \ U := image_preimage_eq _ e.surjective
  rw [← he]
  apply Set.Finite.image
  by_contra hn
  have hf (b) (hb : b ∈ A) : (a ∩ b).Finite :=
    (hs b hb).subset fun n h ↦ ⟨h.1.1, h.2⟩
  have hi : good (insert a A) := by
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rintro b (rfl | hb)
      · exact hn
      exact hA.1.infinite_members b hb
    · rintro b (rfl | hb) c (rfl | hc) hne
      · exact (hne rfl).elim
      · exact hf c hc
      · rw [inter_comm]
        exact hf b hb
      exact hA.1.finite_inter hb hc hne
    rintro b (rfl | hb)
    · exact ⟨U, hu, fun _ h ↦ h.2⟩
    exact hA.2 b hb
  have hm' : a ∈ A := hm hi (subset_insert _ _) (mem_insert _ _)
  exact hn (by simpa only [inter_self] using hf a hm')

/-- Code the failure of convergence by an almost disjoint family of tests. -/
theorem encode (x : X) (e : ℕ ≃ X) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧
      ∀ S : Set X, Converges x S ↔ Avoids A (e ⁻¹' S) := by
  obtain ⟨A, -, h⟩ := encode_extending x e (B := ∅)
    ⟨fun _ ↦ nofun, fun _ ↦ nofun⟩ (fun _ ↦ nofun)
  exact ⟨A, h⟩

/-- The five choices on a compactified Ψ-space agree simultaneously
with the five local choices at a prescribed point. -/
theorem represent [Countable X] [Infinite X] (x : X) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧
      ∀ m, Space m (OnePoint (PsiSpace A)) ↔ Selects m x := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ X) := nonempty_equiv_of_countable
  obtain ⟨A, ha, hh⟩ := encode x e
  refine ⟨A, ha, fun m ↦ ?_⟩
  rw [space_iff_selects ha (converges_iff A)]
  exact (@selects_iff _ _ _ (topology A) m x 0 e e.injective
    (fun S ↦ (hh S).trans (converges_iff A _).symm)).symm

/-- To test an implication between any two members of the hierarchy it
suffices to consider one-point compactifications of Ψ-spaces on the integers. -/
theorem test_iff :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
      (∀ A : Set (Set ℕ), IsAlmostDisjointFamily A →
        Space k (OnePoint (PsiSpace A)) → Space l (OnePoint (PsiSpace A))) := by
  refine ⟨fun h _ _ ↦ h _, fun h ↦ frechet_test_iff.mpr ?_⟩
  intro Y _ _ _ _ hp
  constructor
  intro y s hs hd
  have : Infinite (s 0) := (hs 0).2.1.to_subtype
  have : Infinite Y := Infinite.of_injective (Subtype.val : s 0 → Y) Subtype.val_injective
  obtain ⟨A, ha, he⟩ := represent y
  exact ((he l).mp (h A ha ((he k).mpr (hp.out y)))) s hs hd

end TopologyByExample.Alpha.Psi
