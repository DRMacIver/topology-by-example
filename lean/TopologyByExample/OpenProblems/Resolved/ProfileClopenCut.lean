/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Tactic

/-!
# Clopen sets from locally constant approximations

Use a decreasing sequence of identity neighbourhoods. Locally constant
samples which eventually approximate a map to within the corresponding
neighbourhood allow one to make a clopen cut around its identity fiber.
At every stage, expand the open set whenever the next sample is close
enough to its boundary.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover

open TopologicalSpace
open scoped Pointwise

variable {G X : Type} [Group G] [TopologicalSpace G]

/-- Symmetric open neighbourhoods decreasing with room for eight factors. -/
public structure Scale (G : Type) [Group G] [TopologicalSpace G] where
  /-- The sequence of neighbourhoods. -/
  V : ℕ → Set G
  /-- Each member is open. -/
  opened : ∀ n, IsOpen (V n)
  /-- Each member contains the identity. -/
  center : ∀ n, 1 ∈ V n
  /-- Each member is symmetric. -/
  symm : ∀ n, ∀ x ∈ V n, x⁻¹ ∈ V n
  /-- The next member has eighth power contained in the preceding one. -/
  step : ∀ n, V (n + 1) ^ 8 ⊆ V n

namespace Scale

variable (v : Scale G)

/-- Two errors at the next level combine into an error at this level. -/
public lemma pair (n : ℕ) : v.V (n + 1) * v.V (n + 1) ⊆ v.V n := by
  rw [← sq]
  exact (pow_subset_pow_right (v.center _) (by decide : 2 ≤ 8)).trans (v.step n)

/-- The neighbourhoods decrease. -/
public lemma decreasing : Antitone v.V :=
  antitone_nat_of_succ_le fun n ↦ (subset_mul_left _ (v.center _)).trans (v.pair n)

variable [IsTopologicalGroup G]

private lemma shrink {U : Set G} (h : U ∈ 𝓝 1) :
    ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧ V ^ 8 ⊆ U := by
  obtain ⟨A, ha, ha₁, ha₂⟩ := exists_open_nhds_one_mul_subset h
  obtain ⟨B, hb, hb₁, hb₂⟩ := exists_open_nhds_one_mul_subset (ha.mem_nhds ha₁)
  obtain ⟨C, hc, hc₁, hc₂⟩ := exists_open_nhds_one_mul_subset (hb.mem_nhds hb₁)
  refine ⟨C ∩ C⁻¹, hc.inter hc.inv, ⟨hc₁, mem_inv.mpr (by simpa using hc₁)⟩,
    fun x hx ↦ ⟨mem_inv.mp hx.2, mem_inv.mpr (by rw [inv_inv]; exact hx.1)⟩, ?_⟩
  refine (pow_subset_pow inter_subset_left hc₁ le_rfl).trans ?_
  rw [show 8 = 2 * 2 * 2 from rfl, pow_mul, pow_mul, sq, sq, sq]
  exact (mul_subset_mul ((mul_subset_mul hc₂ hc₂).trans hb₂)
    ((mul_subset_mul hc₂ hc₂).trans hb₂)).trans ha₂

/-- A scale below a given neighbourhood. -/
public lemma exists_below {U : Set G} (hu : U ∈ 𝓝 1) : ∃ w : Scale G, w.V 0 ^ 5 ⊆ U := by
  let T := {V : Set G // IsOpen V ∧ 1 ∈ V ∧ ∀ x ∈ V, x⁻¹ ∈ V}
  have pick (V : T) : ∃ W : T, W.val ^ 8 ⊆ V.val := by
    obtain ⟨W, h, h₁, hs, hh⟩ := shrink (V.property.1.mem_nhds V.property.2.1)
    exact ⟨⟨W, h, h₁, hs⟩, hh⟩
  choose f hf using pick
  obtain ⟨V, h, h₁, hs, hh⟩ := shrink hu
  let s (n : ℕ) := f^[n] (⟨V, h, h₁, hs⟩ : T)
  have step (n : ℕ) : (s (n + 1)).val ^ 8 ⊆ (s n).val := by
    simp only [s, iterate_succ_apply']
    exact hf _
  exact ⟨⟨fun n ↦ (s n).val, fun n ↦ (s n).property.1, fun n ↦ (s n).property.2.1,
    fun n ↦ (s n).property.2.2, step⟩,
    (pow_subset_pow_right h₁ (by decide : 5 ≤ 8)).trans hh⟩

variable (u : ℕ → X → G)

open scoped Classical in
private noncomputable def stage (x : X) : ℕ → Set G
  | 0 => v.V 0
  | n + 1 => if u n x ∈ stage x n * v.V n ^ 2 then stage x n * v.V n ^ 3 else stage x n

private lemma stage_open (x : X) (n : ℕ) : IsOpen (v.stage u x n) := by
  induction n with
  | zero => exact v.opened 0
  | succ n ih => rw [stage]; split; exacts [ih.mul_right, ih]

omit [IsTopologicalGroup G] in
private lemma stage_small (x : X) (n : ℕ) :
    v.stage u x (n + 1) ⊆ v.stage u x n * v.V n ^ 3 := by
  rw [stage]
  split
  · exact Subset.rfl
  exact subset_mul_left _ (one_mem_pow (v.center _))

omit [IsTopologicalGroup G] in
private lemma stage_increasing (x : X) : Monotone (v.stage u x) := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  rw [stage]
  split
  · exact subset_mul_left _ (one_mem_pow (v.center _))
  exact Subset.rfl

omit [IsTopologicalGroup G] in
private lemma stage_decreasing (x : X) :
    Antitone (fun n ↦ v.stage u x n * v.V n ^ 4) := by
  refine antitone_nat_of_succ_le fun n ↦ ?_
  have h : v.V (n + 1) ^ 4 ⊆ v.V n :=
    (pow_subset_pow_right (v.center _) (by decide : 4 ≤ 8)).trans (v.step n)
  exact (mul_subset_mul (v.stage_small u x n) h).trans (by rw [mul_assoc, ← pow_succ])

omit [IsTopologicalGroup G] in
private lemma stage_upper (x : X) (m n : ℕ) :
    v.stage u x m ⊆ v.stage u x n * v.V n ^ 4 := by
  refine (v.stage_increasing u x (le_max_left m n)).trans ?_
  exact (subset_mul_left _ (one_mem_pow (v.center _))).trans
    (v.stage_decreasing u x (le_max_right m n))

variable [TopologicalSpace X]

omit [IsTopologicalGroup G] in
private lemma stage_local (hu : ∀ n x, ∀ᶠ y in 𝓝 x, u n y = u n x) (x : X) (n : ℕ) :
    ∀ᶠ y in 𝓝 x, v.stage u y n = v.stage u x n := by
  induction n with
  | zero => exact Eventually.of_forall fun _ ↦ rfl
  | succ n ih =>
    filter_upwards [hu n x, ih] with y hy he
    rw [stage, stage, hy, he]

/-- Locally constant approximations eventually accurate at the prescribed
scales give a clopen set between the identity fiber and a neighbourhood of it. -/
public lemma clopen_cut {f : X → G} (hf : Continuous f)
    (hu : ∀ n x, ∀ᶠ y in 𝓝 x, u n y = u n x)
    (hc : ∀ x, ∀ᶠ n in atTop, (f x)⁻¹ * u n x ∈ v.V n) :
    ∃ C : Set X, IsClopen C ∧ f ⁻¹' {1} ⊆ C ∧ C ⊆ f ⁻¹' (v.V 0 ^ 5) := by
  let C := {x | ∃ n, f x ∈ v.stage u x n}
  have ho : IsOpen C := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨n, hn⟩
    filter_upwards [v.stage_local u hu x n, (v.stage_open u x n).preimage hf |>.mem_nhds hn]
      with y he hy
    exact ⟨n, by rwa [he]⟩
  have hn : IsOpen Cᶜ := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨n, h⟩ := (hc x).exists
    have hs : u n x ∉ v.stage u x n * v.V n ^ 2 := by
      intro h'
      apply hx
      refine ⟨n + 1, ?_⟩
      rw [stage, ite_eq_left h', pow_succ, ← mul_assoc]
      simpa [mul_inv_rev] using mul_mem_mul h' (v.symm n _ h)
    have hm : f x ∉ v.stage u x n * v.V n := by
      intro h'
      apply hs
      rw [sq, ← mul_assoc]
      simpa using mul_mem_mul h' h
    have hnh : ∀ᶠ y in 𝓝 x, (f y)⁻¹ * f x ∈ v.V (n + 1) :=
      (hf.inv.mul continuous_const).continuousAt.preimage_mem_nhds
        ((v.opened _).mem_nhds (by simpa using v.center (n + 1)))
    filter_upwards [v.stage_local u hu x (n + 1), hnh] with y he hy
    rintro ⟨m, hm'⟩
    have hl := v.stage_upper u y m (n + 1) hm'
    rw [he, stage, ite_eq_right hs] at hl
    apply hm
    have hj := mul_mem_mul hl hy
    rw [mul_assoc, ← pow_succ, mul_inv_cancel_left] at hj
    exact mul_subset_mul_left
      ((pow_subset_pow_right (v.center _) (by decide : 5 ≤ 8)).trans (v.step n)) hj
  refine ⟨C, ⟨isOpen_compl_iff.mp hn, ho⟩, fun x hx ↦ ⟨0, ?_⟩, ?_⟩
  · change f x = 1 at hx
    rw [stage, hx]
    exact v.center _
  rintro x ⟨m, h⟩
  have h' := v.stage_upper u x m 0 h
  rwa [stage, ← pow_succ'] at h'

end Scale

end TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover
