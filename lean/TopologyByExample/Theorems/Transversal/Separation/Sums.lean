/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Columns
import Mathlib.Data.Set.Finite.Lattice

/-!
# Separating a direct sum from its orthogonal

The pieces excluded by a separator can be chosen separately on each
of the finitely many occupied columns of the orthogonal set. Finite
unions of the possible exclusions form a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type*} {X : ι → Type*} {I : ∀ i, Set (Set (X i))}

/-- Orthogonal pairs with bipolar first component remain countably
separated upon taking a countable direct sum of the first components. -/
theorem separated_directSum [Countable ι] (hi : ∀ i, Bipolar (I i))
    (hs : ∀ i, CountablySeparated (I i) (orth (I i))) :
    CountablySeparated (directSum I) (orth (directSum I)) := by
  unfold CountablySeparated at hs
  choose L hl hw using hs
  let G := ⋃ i, (fun W : Set (X i) ↦ Sigma.mk i '' Wᶜ) '' L i
  have hg : G.Countable := countable_iUnion fun i ↦ (hl i).image _
  refine ⟨(fun F ↦ (⋃₀ F)ᶜ) '' {F | F.Finite ∧ F ⊆ G},
    (countable_ofPred_finite_subset hg).image _, fun A ha B hb ↦ ?_⟩
  obtain ⟨hf, ho⟩ := (mem_orth_directSum_iff hi).mp hb
  choose W hm he hd using fun i ↦ hw i _ (ha i) _ (ho i)
  let E (i : ι) : Set (Σ j, X j) := Sigma.mk i '' (W i)ᶜ
  let K := Sigma.fst '' B
  have sub : E '' K ⊆ G := by
    rintro _ ⟨i, _, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ (hm i)⟩
  refine ⟨(⋃₀ (E '' K))ᶜ, ⟨E '' K, ⟨hf.image _, sub⟩, rfl⟩, ?_, ?_⟩
  · refine (hf.biUnion fun i _ ↦ (he i).image (Sigma.mk i)).subset ?_
    intro z hz
    obtain ⟨_, ⟨i, hi, rfl⟩, x, hx, rfl⟩ := mem_sUnion.mp
      (show z ∈ ⋃₀ (E '' K) from by_contra hz.2)
    exact mem_iUnion₂.mpr ⟨i, hi, x, ⟨hz.1, hx⟩, rfl⟩
  refine (hf.biUnion fun i _ ↦ (hd i).image (Sigma.mk i)).subset ?_
  rintro ⟨i, x⟩ hx
  have him : i ∈ K := mem_image_of_mem Sigma.fst hx.1
  refine mem_iUnion₂.mpr ⟨i, him, x, ⟨hx.1, ?_⟩, rfl⟩
  exact by_contra fun hn ↦ hx.2 (mem_sUnion.mpr ⟨E i, mem_image_of_mem _ him, x, hn, rfl⟩)

end TopologyByExample.Alpha.Transversal.Separation
