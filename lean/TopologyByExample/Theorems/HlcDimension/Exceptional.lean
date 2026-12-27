/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Bump
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic.TypeStar

/-!
# Relative clopen neighborhoods after countably many exceptions

Use Lindelöf selection on each rational superlevel set. The union of
the countably many frontiers is a sufficient exceptional set. Given a
real-valued height function, any level avoiding the image of this set
inherits a supply of relative clopen neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

variable [SecondCountableTopology X] {f : X → ℝ}

/-- Every point of a strict superlevel set has a relative clopen neighborhood
inside that superlevel set. -/
def Clean (f : X → ℝ) (F : Set X) : Prop :=
  ∀ x ∈ F, ∀ r : ℝ, r < f x → ∃ U : Set X, IsClopen (Subtype.val ⁻¹' U : Set F) ∧
    x ∈ U ∧ ∀ y ∈ U, r < f y

private theorem exception_at (hf : Controlled f) (r : ℝ) :
    ∃ D : Set X, D.Countable ∧ ∀ x, r < f x →
      ∃ U : Set X, IsOpen U ∧ frontier U ⊆ D ∧ x ∈ U ∧ ∀ y ∈ U, r < f y := by
  let S := {U : Set X | OpenSide U ∧ ∀ y ∈ U, r < f y}
  obtain ⟨T, hts, ht, he⟩ := isOpen_biUnion_countable S id fun _ h ↦ h.1.1
  refine ⟨⋃ U ∈ T, frontier U, ht.biUnion (fun U hu ↦ (hts hu).1.2), fun x hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hrv⟩ := hf x r hx
  have hin : x ∈ ⋃ U ∈ T, id U := by
    rw [he]
    exact mem_iUnion₂.mpr ⟨V, ⟨hv, hrv⟩, hxv⟩
  obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp hin
  exact ⟨U, (hts hu).1.1, subset_iUnion₂_of_subset U hu Subset.rfl, hxu, (hts hu).2⟩

omit [SecondCountableTopology X] in
private theorem relative_clopen {U F : Set X} (hu : IsOpen U) (h : Disjoint F (frontier U)) :
    IsClopen (Subtype.val ⁻¹' U : Set F) := by
  have he : (Subtype.val ⁻¹' U : Set F) = Subtype.val ⁻¹' closure U := by
    ext y
    refine ⟨fun hy ↦ subset_closure hy, fun hy ↦ ?_⟩
    by_contra hn
    change y.val ∉ U at hn
    exact disjoint_left.mp h y.property ⟨hy, fun hm ↦ hn (interior_subset hm)⟩
  exact ⟨he.symm ▸ isClosed_closure.preimage continuous_subtypeVal,
    hu.preimage continuous_subtypeVal⟩

/-- Countably many exceptional points suffice for any controlled function. -/
theorem Controlled.exception (hf : Controlled f) :
    ∃ D : Set X, D.Countable ∧ ∀ F : Set X, Disjoint F D → Clean f F := by
  choose D hd hp using fun q : ℚ ↦ exception_at hf q
  refine ⟨⋃ q, D q, countable_iUnion hd, fun _ h x _ r hr ↦ ?_⟩
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hr
  obtain ⟨U, hu, hs, hx, hl⟩ := hp q x hq'
  exact ⟨U, relative_clopen hu (h.mono_right (hs.trans (subset_iUnion D q))), hx,
    fun y hy ↦ hq.trans (hl y hy)⟩

/-- Select a level of g avoiding the exceptional values for all members
of a countable family of controlled functions. -/
theorem clean_level {ι : Type*} [Countable ι] {u : ι → X → ℝ}
    (hu : ∀ i, Controlled (u i)) (g : X → ℝ) :
    ∃ r : ℝ, 1 / 2 < r ∧ r < 1 ∧
      ∀ F : Set X, (∀ x ∈ F, g x = r) → ∀ i, Clean (u i) F := by
  choose D hd hc using fun i ↦ (hu i).exception
  obtain ⟨r, hr, hr₀, hr₁⟩ := (((countable_iUnion hd).image g).dense_compl
    (𝕜 := ℝ)).exists_between (one_half_lt_one : (1 / 2 : ℝ) < 1)
  refine ⟨r, hr₀, hr₁, fun F hf i ↦ hc i F ?_⟩
  exact disjoint_left.mpr fun x hx hd' ↦ hr ⟨x, mem_iUnion.mpr ⟨i, hd'⟩, hf x hx⟩

end TopologyByExample.HlcDimension
