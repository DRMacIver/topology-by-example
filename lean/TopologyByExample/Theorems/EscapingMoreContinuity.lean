/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff

/-!
# Changing a map on two convergent sequences

A map supported on the two sequences stays continuous if their
terms are isolated and their limits do not change.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

theorem sequence_control {x p : Y} {U : Set Y} {a : ℕ → Y} {f : Y → Y}
    (ho : ∀ n, IsOpen {a n}) (hx : ¬ IsOpen {x}) (hu : U ∈ 𝓝 x)
    (ha : Tendsto a atTop (𝓝 p)) (hf : Tendsto (f ∘ a) atTop (𝓝 p)) :
    ∃ V ∈ 𝓝 x, ∀ n, a n ∈ V → f (a n) ∈ U := by
  by_cases hp : x = p
  · subst p
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hf.eventually hu)
    let S := a '' Iio N
    have hs : S.Finite := (finite_Iio N).image a
    have hn : x ∉ S := by
      rintro ⟨n, _, rfl⟩
      exact hx (ho n)
    exact ⟨Sᶜ, hs.isClosed.isOpen_compl.mem_nhds hn, fun n h ↦
      hN n (le_of_not_gt fun he ↦ h ⟨n, he, rfl⟩)⟩
  have hn : x ∉ insert p (range a) := by
    rintro (rfl | ⟨n, rfl⟩)
    · exact hp rfl
    exact hx (ho n)
  exact ⟨_, ha.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hn, fun n h ↦
    (h (mem_insert_of_mem _ (mem_range_self n))).elim⟩

theorem continuous_on_sequences {p q : Y} {a b : ℕ → Y} {f : Y → Y}
    (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (oa : ∀ n, IsOpen {a n}) (ob : ∀ n, IsOpen {b n})
    (fa : Tendsto (f ∘ a) atTop (𝓝 p)) (fb : Tendsto (f ∘ b) atTop (𝓝 q))
    (fix : ∀ y, y ∉ range a → y ∉ range b → f y = y) : Continuous f := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : IsOpen {x}
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure x).mp hx]
    exact tendsto_pure_nhds f x
  intro U hu
  rw [fix x (by rintro ⟨n, rfl⟩; exact hx (oa n))
    (by rintro ⟨n, rfl⟩; exact hx (ob n))] at hu
  obtain ⟨V, hv, he⟩ := sequence_control oa hx hu ha fa
  obtain ⟨W, hw, hg⟩ := sequence_control ob hx hu hb fb
  change f ⁻¹' U ∈ 𝓝 x
  refine mem_of_superset (inter_mem hu (inter_mem hv hw)) fun y hy ↦ ?_
  change f y ∈ U
  by_cases h : y ∈ range a
  · obtain ⟨n, rfl⟩ := h
    exact he n hy.2.1
  by_cases g : y ∈ range b
  · obtain ⟨n, rfl⟩ := g
    exact hg n hy.2.2
  exact (fix y h g).symm ▸ hy.1

end TopologyByExample.IsolatedSequences
