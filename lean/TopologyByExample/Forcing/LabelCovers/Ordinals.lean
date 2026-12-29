/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Properties
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Spaces.OmegaOne

/-!
# Ordinal indices in the universe of all sets

Use the small type of countable ordinals to index points of compact
spaces. The same coding works for cofinal subsets and finite tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

/-- All sets in the ambient universe. -/
abbrev ambient := (Set.univ : Set ZFSet.{0})

/-- The countable ordinals as a set. -/
abbrev W := aleph1In ambient

/-- The standard coding of countable ordinals. -/
abbrev ords : UniverseCode OmegaOne W := UniverseCode.ord aleph1In_univ

/-- Code of a countable ordinal. -/
abbrev idx (i : OmegaOne) := ords.enc i

theorem lt_iff {i j : OmegaOne} : idx i ∈ idx j ↔ i < j :=
  toZFSetOrderIso_mem_iff

theorem finite_indices {s : Set OmegaOne} :
    ords.subsetCode s ∈ finSubsetsIn ambient W ↔ s.Finite := by
  have he : {x | x ∈ ords.subsetCode s} = ords.enc '' s := Set.ext fun _ ↦ ords.mem_subsetCode
  constructor
  · intro h
    have h' := ((mem_finSubsetsIn (mem_univ W)).mp h).2.2.finite
    rw [he] at h'
    exact (finite_image_iff ords.inj.injOn).mp h'
  · intro h
    exact (mem_finSubsetsIn (mem_univ W)).mpr ⟨mem_univ _, ords.subsetCode_subset s,
      isFiniteIn_of_finite (mem_univ _) (he.symm ▸ h.image ords.enc)⟩

theorem unbounded {J : ZFSet.{0}} (hs : J ⊆ W) (hu : IsCofinalAleph1In ambient J) :
    ¬(ords.preim J).Countable := by
  intro hc
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨y, hy, hby⟩ := hu (idx b) (ords.mem b)
  obtain ⟨i, rfl⟩ := (ords.mem_iff _).mp (hs hy)
  exact (lt_iff.mp hby).not_ge (hb (show i ∈ ords.preim J from hy))

theorem cofinal {s : Set OmegaOne} (hu : ¬s.Countable) :
    IsCofinalAleph1In ambient (ords.subsetCode s) := by
  intro a ha
  obtain ⟨i, rfl⟩ := (ords.mem_iff _).mp ha
  by_contra! hn
  exact hu ((OmegaOne.countable_Iic i).mono fun j hj ↦
    le_of_not_gt fun h ↦ hn (idx j) (ords.enc_mem.mpr hj) (lt_iff.mpr h))

/-- Enumerate a finite set of ordinals when its length is given. -/
theorem listings (k : ℕ) :
    ∃ f : ZFSet.{0} → Fin k → OmegaOne, ∀ s, s ⊆ W → HasBijectionIn ambient (zfNat k) s →
      (∀ j, idx (f s j) ∈ s) ∧ (∀ i : OmegaOne, idx i ∈ s → ∃ j, f s j = i) := by
  have aux (s : ZFSet.{0}) (hs : s ⊆ W) (hn : HasBijectionIn ambient (zfNat k) s) :
      ∃ g : Fin k → OmegaOne, (∀ j, idx (g j) ∈ s) ∧ (∀ i, idx i ∈ s → ∃ j, g j = i) := by
    obtain ⟨f, -, ⟨hf, -⟩, -, ho⟩ := hn
    have hm (j : Fin k) := apply_mem_codomain hf (zfNat_mem_iff.mpr j.isLt)
    choose g hg using fun j : Fin k ↦ (ords.mem_iff _).mp (hs (hm j))
    refine ⟨g, fun j ↦ by rw [idx, hg j]; exact hm j, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, hji⟩ := ho _ hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
    exact ⟨⟨j, zfNat_mem_iff.mp hj⟩,
      ords.inj ((hg _).trans (apply_eq_of_mem (isFunction_of_isFunc hf) hji))⟩
  choose! f hf using aux
  exact ⟨f, hf⟩

end TopologyByExample.Forcing.LabelCovers
