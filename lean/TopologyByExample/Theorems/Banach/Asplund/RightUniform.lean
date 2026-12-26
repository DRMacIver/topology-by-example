/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Separated
public import TopologyByExample.Theorems.Banach.Asplund.UniformSeparator
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Binary patterns in a nonprecompact group

If a group has an identity neighbourhood with no finite cover by left
translates, it admits a bounded right uniformly continuous function whose
right translates interpolate arbitrary finite binary patterns on a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped Pointwise Uniformity

namespace TopologyByExample.Banach

variable {G : Type*} [Group G]

/-- Given finite sets of indices, choose a separated sequence and separated
right translates of the associated finite configurations. -/
theorem exists_separated_grid {U : Set G} (hs : ∀ u ∈ U, u⁻¹ ∈ U)
    (h : ∀ L R : Finset G, ∃ x, ∀ l ∈ L, ∀ r ∈ R, l * x * r⁻¹ ∉ U)
    (F : ℕ → Finset ℕ) :
    ∃ a b : ℕ → G, ∀ n m, ∀ i ∈ F n, ∀ j ∈ F m,
      a i * b n * (a j * b m)⁻¹ ∈ U → i = j ∧ n = m := by
  classical
  obtain ⟨a, ha⟩ := exists_separated_translates hs h (fun _ ↦ {1})
  obtain ⟨b, hb⟩ := exists_separated_translates hs h (fun n ↦ (F n).image a)
  refine ⟨a, b, fun n m i hi j hj hxy ↦ ?_⟩
  obtain rfl := hb n m _ (Finset.mem_image_of_mem _ hi) _ (Finset.mem_image_of_mem _ hj) hxy
  refine ⟨ha i j 1 (by simp) 1 (by simp) ?_, rfl⟩
  simpa only [one_mul, mul_inv_rev, ← mul_assoc, mul_inv_cancel_right] using hxy

variable [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a nonprecompact group, right translates of a bounded right uniformly
continuous function can interpolate arbitrary finite binary patterns. -/
theorem exists_right_uniform_binary {V : Set G} (hV : V ∈ 𝓝 1)
    (hv : ∀ L : Finset G, ∃ g, ∀ l ∈ L, l * g ∉ V) :
    ∃ (f : G → ℝ) (a : ℕ → G),
      @UniformContinuous G ℝ (IsTopologicalGroup.rightUniformSpace G) _ f ∧
      (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧
      ∀ t : ℕ → ℝ, (∀ i, t i = 0 ∨ t i = 1) →
        ∀ F : Finset ℕ, ∃ b, ∀ i ∈ F, f (a i * b) = t i := by
  classical
  obtain ⟨U, hU, _, hsym, hmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV
  have hs (u : G) (hu : u ∈ U) : u⁻¹ ∈ U := by
    rw [← hsym]
    exact Set.inv_mem_inv.mpr hu
  have he := exists_outside_double_translates hv
    (fun u (hu : u ∈ U) v hv ↦ hmul (Set.mul_mem_mul hu (hs v hv)))
  obtain ⟨c, hc⟩ := exists_surjective_nat (Finset ℕ × Finset ℕ)
  obtain ⟨a, b, hab⟩ := exists_separated_grid hs he (fun n ↦ (c n).1)
  let S : Set G := {x | ∃ n i, i ∈ (c n).1 ∧ i ∉ (c n).2 ∧ a i * b n = x}
  have hS : S.Nonempty := by
    obtain ⟨n, hn⟩ := hc ({0}, ∅)
    exact ⟨_, n, 0, by simp [hn], by simp [hn], rfl⟩
  let u := IsTopologicalGroup.rightUniformSpace G
  let E : Set (G × G) := {p | p.2 * p.1⁻¹ ∈ U}
  have hE : E ∈ @uniformity G u := mem_comap.mpr ⟨U, hU, subset_rfl⟩
  obtain ⟨f, hf, hbound, h₀, h₁⟩ := @exists_uniform_separator G u E hE S hS
  refine ⟨f, a, hf, hbound, fun t ht F ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc (F, F.filter (fun i ↦ t i = 1))
  refine ⟨b n, fun i hi ↦ ?_⟩
  have hF : i ∈ (c n).1 := by rwa [hn]
  rcases ht i with h | h
  · rw [h]
    exact h₀ _ ⟨n, i, hF, by simp [hn, h], rfl⟩
  · rw [h]
    refine h₁ _ ?_
    rintro _ ⟨m, j, hj, hj', rfl⟩ hmem
    obtain ⟨rfl, rfl⟩ := hab n m i hF j hj hmem
    exact hj' (by simp [hn, hi, h])

end TopologyByExample.Banach
