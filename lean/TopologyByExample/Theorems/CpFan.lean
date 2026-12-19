/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable fan tightness

The size parameter distinguishes strong fan tightness (one point per row) from
ordinary fan tightness (finitely many points per row).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

variable {r : Size}

/-- Countable fan tightness, with the strong form given by the singleton selection rule. -/
class FanTightness (r : Size) (X : Type*) [TopologicalSpace X] : Prop where
  /-- Thin the rows while keeping the common closure point in the closure of the union. -/
  out : ∀ (x : X) (S : ℕ → Set X), (∀ n, x ∈ closure (S n)) →
    ∃ B : ℕ → Set X, (∀ n, B n ⊆ S n) ∧ (∀ n, r.allows (B n)) ∧ x ∈ closure (⋃ n, B n)

namespace CoverGames.Size

variable {α β : Type*}

/-- A singleton is allowed under either rule. -/
theorem allows_singleton (r : Size) (a : α) : r.allows {a} := by
  cases r with
  | one => exact ⟨a, rfl⟩
  | fin => exact finite_singleton _

/-- A selection can be mapped to a new type of labels. -/
theorem allows_image {s : Set α} (h : r.allows s) (f : α → β) : r.allows (f '' s) :=
  push_size f h

/-- The new label need only be defined on the selected elements. -/
theorem allows_range {s : Set α} (h : r.allows s) (f : s → β) : r.allows (range f) := by
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := h
    refine ⟨f ⟨a, rfl⟩, Subset.antisymm (range_subset_iff.mpr fun i ↦ ?_)
      (singleton_subset_iff.mpr (mem_range_self _))⟩
    exact congrArg f (Subtype.ext i.property)
  | fin =>
    have : Finite s := Set.Finite.to_subtype h
    exact finite_range f

end CoverGames.Size

namespace FanTightness

/-- Fan tightness passes to every subspace. -/
theorem of_isEmbedding {f : X → Y} (he : IsEmbedding f) (h : FanTightness r Y) :
    FanTightness r X := by
  constructor
  intro x S hS
  have hi (n : ℕ) : f x ∈ closure (f '' S n) := by
    simpa only [he.closure_eq_preimage_closure_image, mem_preimage] using hS n
  obtain ⟨B, hB, hr, hx⟩ := h.out (f x) _ hi
  choose g hg heq using fun n (y : B n) ↦ hB n y.property
  refine ⟨fun n ↦ range (g n), fun n ↦ range_subset_iff.mpr (hg n),
    fun n ↦ Size.allows_range (hr n) _, ?_⟩
  rw [he.closure_eq_preimage_closure_image, mem_preimage]
  refine closure_mono (fun y hy ↦ ?_) hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self ⟨y, hn⟩⟩, heq n ⟨y, hn⟩⟩

/-- Fan tightness is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : FanTightness r X ↔ FanTightness r Y :=
  ⟨of_isEmbedding e.symm.isEmbedding, of_isEmbedding e.isEmbedding⟩

/-- A countable neighbourhood basis gives strong fan tightness. -/
theorem of_firstCountable [FirstCountableTopology X] : FanTightness .one X := by
  constructor
  intro x S hS
  obtain ⟨U, hu, _⟩ := (𝓝 x).exists_antitone_basis
  choose f hf hg using fun n ↦ mem_closure_iff_nhds.mp (hS n) _ (hu.mem_of_mem (i := n) trivial)
  refine ⟨fun n ↦ {f n}, fun n ↦ singleton_subset_iff.mpr (hg n),
    fun n ↦ Size.allows_singleton _ _, mem_closure_iff_nhds.mpr fun V hv ↦ ?_⟩
  obtain ⟨n, _, hn⟩ := hu.mem_iff.mp hv
  exact ⟨f n, hn (hf n), mem_iUnion.mpr ⟨n, rfl⟩⟩

/-- Finite spaces have strong fan tightness. -/
theorem of_finite [Finite X] : FanTightness .one X := of_firstCountable

/-- Discrete spaces have strong fan tightness. -/
theorem of_discrete [DiscreteTopology X] : FanTightness .one X := of_firstCountable

/-- Strong fan tightness implies ordinary countable fan tightness. -/
theorem of_strong (h : FanTightness .one X) : FanTightness .fin X := by
  constructor
  intro x S hS
  obtain ⟨B, hb, hs, hx⟩ := h.out x S hS
  refine ⟨B, hb, fun n ↦ ?_, hx⟩
  obtain ⟨y, hy⟩ := hs n
  rw [hy]
  exact finite_singleton _

/-- Repeating a single row gives countable tightness. -/
theorem countablyTight (h : FanTightness .fin X) : CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨B, hb, hs, hy⟩ := h.out x (fun _ ↦ A) (fun _ ↦ hx)
  exact ⟨_, iUnion_subset hb, countable_iUnion (fun n ↦ Set.Finite.countable (hs n)), hy⟩

end FanTightness

end TopologyByExample
