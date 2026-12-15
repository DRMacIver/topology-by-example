/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Spaces.UltrafilterCofinite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A cofinite core and an isolated ultrafilter copy

The isolated copy is dense. At each core point its traces alone determine
the size of the local base, since the core has countable character.
This persists after adjoining a cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UltrafilterCofinite

/-- Singletons from the indicated sequence form a countable π-base. -/
theorem piWeight_le_of_sequence {X : Type} [TopologicalSpace X] (ι : ℕ → X)
    (ho : ∀ n, IsOpen ({ι n} : Set X))
    (hd : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n, ι n ∈ U) :
    piWeight X ≤ ℵ₀ := by
  refine (piWeight_le_iff le_rfl).mpr
    ⟨range (fun n ↦ ({ι n} : Set X)), ⟨?_, ?_⟩, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, singleton_nonempty _⟩
  intro U hu hn
  obtain ⟨n, hm⟩ := hd _ hu hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

private def basic (S A : Set ℕ) := core '' S ∪ isolated '' A

private theorem basic_core (S A : Set ℕ) : core ⁻¹' basic S A = S := by
  ext n
  simp [basic]

private theorem basic_isolated (S A : Set ℕ) : isolated ⁻¹' basic S A = A := by
  ext n
  simp [basic]

private theorem basic_open {S A : Set ℕ} (hs : S ∈ cofinite) (ha : A ∈ hyperfilter ℕ) :
    IsOpen (basic S A) := by
  intro n _
  rw [basic_core, basic_isolated]
  exact ⟨hs, ha⟩

private theorem isolated_open (n : ℕ) : IsOpen ({isolated n} : Set UltrafilterCofinite) :=
  fun _ h ↦ by simp at h

private theorem isolated_mem (U : Set UltrafilterCofinite) (ho : IsOpen U)
    (hn : U.Nonempty) : ∃ n, isolated n ∈ U := by
  obtain ⟨n | n, hm⟩ := hn
  · exact Ultrafilter.nonempty_of_mem (ho n hm).2
  exact ⟨n, hm⟩

theorem ultraCofinite_piWeight : piWeight UltrafilterCofinite ≤ ℵ₀ :=
  piWeight_le_of_sequence isolated isolated_open isolated_mem

theorem ultraCofinite_character : character UltrafilterCofinite = hyperCharacter := by
  refine le_antisymm ?_ (ultraCharacter_le_character_of_trace (hyperfilter ℕ) isolated (core 0)
    (fun _ ho hx ↦ (ho 0 hx).2) ?_)
  · rw [character_le_iff aleph0_le_hyperCharacter]
    rintro (n | n)
    · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff (hyperfilter ℕ)).mp
        (le_refl hyperCharacter)
      let S := fun F : Finset ℕ ↦ insert n (↑F : Set ℕ)ᶜ
      let V := fun p : Finset ℕ × B ↦ basic (S p.1) p.2.val
      refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
      · rintro _ ⟨⟨F, b⟩, rfl⟩
        exact ⟨basic_open (mem_of_superset F.finite_toSet.compl_mem_cofinite
          (subset_insert _ _)) (hb _ b.property), Or.inl (mem_image_of_mem _ (mem_insert _ _))⟩
      · intro U ho hx
        obtain ⟨hu, hv⟩ := ho n hx
        obtain ⟨b, hB, hsub⟩ := hs _ hv
        let F := (mem_cofinite.mp hu).toFinset
        refine ⟨_, mem_range_self (F, (⟨b, hB⟩ : B)),
          union_subset (image_subset_iff.mpr (insert_subset hx ?_))
            (image_subset_iff.mpr hsub)⟩
        simp [F]
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_hyperCharacter) hc).trans_eq
        (mul_eq_self aleph0_le_hyperCharacter)
    exact ⟨{{isolated n}}, by simpa using isolated_open n,
      fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
        aleph0_le_hyperCharacter⟩
  intro A hA
  exact ⟨_, basic_open univ_mem hA, Or.inl (mem_image_of_mem _ (mem_univ _)),
    (basic_isolated _ _).subset⟩

open CofinitePoint

theorem extraUltraCofinite_character :
    character (CofinitePoint UltrafilterCofinite) = hyperCharacter := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  have : T1Space (CofinitePoint UltrafilterCofinite) := t1Space_iff.mpr inferInstance
  refine le_antisymm ?_ (ultraCofinite_character.ge.trans
    ((character_homeomorph he.isEmbedding.toHomeomorph).trans_le (character_subtype_le _)))
  rw [character_le_iff aleph0_le_hyperCharacter]
  rintro (_ | x)
  · exact local_base_of_cofinite aleph0_le_hyperCharacter fun _ ho hx ↦ ho.2 hx
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff aleph0_le_hyperCharacter).mp
    ultraCofinite_character.le x
  refine ⟨Set.image base '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨he.isOpenMap _ (hb _ hv).1, mem_image_of_mem _ (hb _ hv).2⟩
  intro U ho hx
  obtain ⟨V, hv, hsub⟩ := hs _ ho.1 hx
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hsub⟩

theorem extraUltraCofinite_piWeight : piWeight (CofinitePoint UltrafilterCofinite) ≤ ℵ₀ := by
  have he := (CofinitePoint.openEmbedding (X := UltrafilterCofinite))
  apply piWeight_le_of_sequence (base ∘ isolated)
  · intro n
    simpa using he.isOpenMap _ (isolated_open n)
  intro U ho hn
  obtain ⟨_ | x, hx⟩ := hn
  · by_contra! h
    have hi : Function.Injective (base ∘ isolated) := by
      intro i j hij
      simpa using hij
    exact infinite_range_of_injective hi ((ho.2 hx).subset (by
      rintro _ ⟨i, rfl⟩
      exact h i))
  exact isolated_mem _ ho.1 ⟨x, hx⟩

assert_standard_axioms extraUltraCofinite_character
assert_standard_axioms extraUltraCofinite_piWeight

end TopologyByExample.Cardinals.Standard
