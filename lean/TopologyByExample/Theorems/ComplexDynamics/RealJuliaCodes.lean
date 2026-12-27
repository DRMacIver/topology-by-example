/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaCoding
import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticStability
import TopologyByExample.Theorems.OrbitPredecessors

/-!
# One-to-one and two-to-one sign coding on the real ray

Before the endpoint the code is a homeomorphism. At the endpoint
each point has a unique code except for those eventually landing on
zero. Those points have exactly two codes, differing only at the
visit to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {b : Iic (-2 : ℝ)} {s t : ℕ → Bool}

private theorem sign_eq_zero {u v : Bool} {x : ℝ} (h : u ≠ v)
    (hu : 0 ≤ branchSign u * x) (hv : 0 ≤ branchSign v * x) : x = 0 := by
  cases u <;> cases v <;> simp [branchSign] at * <;> linarith

/-- Two codes of the same point can differ exactly at the visits to
the critical point. -/
theorem realJuliaPoint_eq_iff :
    realJuliaPoint b s = realJuliaPoint b t ↔
      ∀ i, s i ≠ t i → (quadraticMap b.val)^[i] (realJuliaPoint b s) = 0 := by
  obtain ⟨hz, hs⟩ := realJuliaPoint_spec b s
  constructor
  · intro he i hi
    have ht := (realJuliaPoint_spec b t).2 i
    rw [← he] at ht
    have hr := sign_eq_zero hi (hs i) ht
    have hj := (iterate_quadraticMap_mem_juliaSet_iff (c := b.val) i).mpr
      (realJuliaPoint_mem_juliaSet b s)
    have hf := juliaSet_subset_filledJuliaSet _ hj
    exact Complex.ext hr (filledJuliaSet_subset_realJuliaBand b.property hf).1
  · intro h
    refine eq_realJuliaPoint b t hz (fun i ↦ ?_)
    by_cases he : s i = t i
    · rw [← he]
      exact hs i
    · simp [h i he]

/-- Away from the endpoint there is no sign ambiguity. -/
theorem injective_realJuliaPoint (hb : b.val < -2) : Injective (realJuliaPoint b) := by
  intro s t he
  funext i
  by_contra hn
  have hj := (iterate_quadraticMap_mem_juliaSet_iff (c := b.val) i).mpr
    (realJuliaPoint_mem_juliaSet b s)
  rw [realJuliaPoint_eq_iff.mp he i hn] at hj
  exact hb.not_ge (ofReal_mem_mandelbrotSet_iff.mp (juliaSet_subset_filledJuliaSet _ hj)).1

/-- On the open part of the negative ray, the same sign coding
provides homeomorphisms onto all the Julia sets. -/
theorem exists_homeomorph_realJuliaPoint (hb : b.val < -2) :
    ∃ e : (ℕ → Bool) ≃ₜ juliaSet b.val, ∀ s, (e s).val = realJuliaPoint b s := by
  let f (s : ℕ → Bool) : juliaSet b.val := ⟨_, realJuliaPoint_mem_juliaSet b s⟩
  have hc : Continuous f :=
    (continuous_realJuliaPoint.comp (continuous_const.prodMk continuous_id)).subtype_mk _
  have hi : Injective f := fun _ _ he ↦ injective_realJuliaPoint hb (congrArg Subtype.val he)
  have hs : Surjective f := by
    intro z
    obtain ⟨s, h⟩ := (show z.val ∈ range (realJuliaPoint b) by
      rw [range_realJuliaPoint]; exact z.property)
    exact ⟨s, Subtype.ext h⟩
  exact ⟨(Equiv.ofBijective f ⟨hi, hs⟩).toHomeomorphOfContinuousClosed
    hc hc.isClosedMap, fun _ ↦ rfl⟩

/-- The critical point is nonperiodic on the entire closed ray. -/
theorem zero_notMem_periodicPts_of_le_neg_two (b : Iic (-2 : ℝ)) :
    0 ∉ periodicPts (quadraticMap b.val) := by
  rintro ⟨n, hn, h⟩
  have hm := mem_interior_mandelbrotSet_of_periodic hn h
  have he := le_antisymm b.property (ofReal_mem_mandelbrotSet_iff.mp (interior_subset hm)).1
  rw [he, Complex.ofReal_neg, Complex.ofReal_ofNat] at hm
  exact real_endpoints_mem_frontier_mandelbrotSet.1.2 hm

/-- Every code has at most one different code giving the same point.
A second one exists exactly at a preimage of the critical point. -/
theorem existsUnique_other_realJuliaCode_iff (b : Iic (-2 : ℝ)) (s : ℕ → Bool) :
    (∃! t, s ≠ t ∧ realJuliaPoint b s = realJuliaPoint b t) ↔
      ∃ i, (quadraticMap b.val)^[i] (realJuliaPoint b s) = 0 := by
  constructor
  · rintro ⟨t, ⟨hne, he⟩, -⟩
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    exact ⟨i, realJuliaPoint_eq_iff.mp he i hi⟩
  · rintro ⟨i, hi⟩
    let t (j : ℕ) := if j = i then !(s i) else s j
    have hti : s i ≠ t i := by simp [t]
    have hst : realJuliaPoint b s = realJuliaPoint b t := by
      apply realJuliaPoint_eq_iff.mpr
      intro j hj
      have he : j = i := Classical.byContradiction fun hn ↦ hj (by simp [t, hn])
      exact he.symm ▸ hi
    refine ⟨t, ⟨fun he ↦ hti (congrFun he i), hst⟩, fun u hu ↦ ?_⟩
    have h (j) (hj : s j ≠ u j) : j = i :=
      eq_of_iterate_eq_nonperiodic (zero_notMem_periodicPts_of_le_neg_two b)
        (realJuliaPoint_eq_iff.mp hu.2 j hj) hi
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hu.1
    have hi' : s i ≠ u i := by rwa [h j hj] at hj
    funext k
    by_cases hk : k = i
    · subst k
      cases hs : s i <;> cases hu' : u i <;> simp_all [t]
    · have he : s k = u k := Classical.byContradiction fun hn ↦ hk (h k hn)
      simp [t, hk, he]

end TopologyByExample
