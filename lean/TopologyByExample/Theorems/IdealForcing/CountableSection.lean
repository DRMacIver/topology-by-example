/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.JoinRepresentation

/-!
# Counting the points in Borel sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing.Representation

/-- The Borel hull ideal testing countability of all sections over S. -/
abbrev countableSections (S : Set (ℕ → ℕ)) :
    Set (Set ((ℕ → ℕ) × (ℕ → Bool))) :=
  restricted (vertical {A : Set (ℕ → Bool) | A.Countable}) S

namespace CountableSection

variable {S : Set (ℕ → ℕ)}

/-- Every section over S of a small set is countable. -/
theorem small_section {B : Set ((ℕ → ℕ) × (ℕ → Bool))} (hb : B ∈ countableSections S)
    {x : ℕ → ℕ} (hx : x ∈ S) :
    ((Prod.mk x) ⁻¹' B).Countable := by
  obtain ⟨A, _, ha, h⟩ := hb
  exact Set.Countable.mono (preimage_mono ha) (h x hx)

/-- A positive Borel set must have an uncountable section over S. -/
theorem positive_section {B : Set ((ℕ → ℕ) × (ℕ → Bool))} (hb : IsBorelSet B)
    (hp : B ∉ countableSections S) :
    ∃ x ∈ S, ¬((Prod.mk x) ⁻¹' B).Countable := by
  by_contra! h
  exact hp ⟨B, hb, Subset.rfl, h⟩

/-- An injective Cantor parametrisation in a single tested fibre suffices
for positivity. -/
theorem positive_range {x : ℕ → ℕ} (hx : x ∈ S) {g : (ℕ → Bool) → (ℕ → Bool)}
    (hg : Injective g) : range (Prod.mk x ∘ g) ∉ countableSections S := by
  intro h
  apply not_countable_cantor_range hg
  refine (small_section h hx).mono ?_
  rintro _ ⟨y, rfl⟩
  exact ⟨y, rfl⟩

/-- Every singleton is small, even above a tested point. -/
theorem singleton_mem (S : Set (ℕ → ℕ)) (z : (ℕ → ℕ) × (ℕ → Bool)) :
    {z} ∈ countableSections S := by
  refine ⟨{z}, borel_iff.mpr (measurableSet_singleton _), Subset.rfl, fun x _ ↦ ?_⟩
  exact (countable_singleton z.2).mono fun _ h ↦ congrArg Prod.snd h

end CountableSection

end TopologyByExample.IdealForcing.Representation
