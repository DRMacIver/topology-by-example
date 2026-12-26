/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.Restriction
public import TopologyByExample.Theorems.Banach.Hyperplane.EntryHull

/-!
# Trapping the range of a continuous selection in a single code

Choose countably many labels supporting each slice of a continuous
function, then close under the choices associated to finite initial
codes. First pass to the limiting code at the dense set of parameters
with finitely many active positions. Continuity along its slice gives
the same conclusion everywhere on it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane

open BanachCK
open scoped ZeroAtInfty

universe u v w z

variable {I K : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace K] {A : Assignment I} (d : Obstruction K)

/-- The vectors supported on a prescribed family of coordinates. -/
def supported (s : Set I) : Set C₀(I, ℝ) := {v | support v ⊆ s}

omit [DiscreteTopology I] in
theorem mem_supported_iff {s : Set I} {v : C₀(I, ℝ)} :
    v ∈ supported s ↔ ∀ i, i ∉ s → v i = 0 := by
  exact ⟨fun h i hi ↦ by_contra fun he ↦ hi (h he), fun h i hi ↦
    by_contra fun he ↦ hi (h i he)⟩

omit [DiscreteTopology I] in
theorem isClosed_supported (s : Set I) : IsClosed (supported s) := by
  have he : supported s = ⋂ i, ⋂ _ : i ∉ s, {v : C₀(I, ℝ) | C0.eval i v = 0} := by
    ext v
    simp only [mem_supported_iff, mem_iInter, mem_ofPred_eq]
    rfl
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (C0.eval i).continuous continuous_const

/-- A separable set of vectors in c₀ uses only countably many coordinates. -/
theorem exists_countable_support [SeparableSpace K] {f : K → C₀(I, ℝ)} (hf : Continuous f) :
    ∃ s : Set I, s.Countable ∧ ∀ t, f t ∈ supported s := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense K
  let s := ⋃ t ∈ D, support (f t)
  refine ⟨s, hc.biUnion (fun _ _ ↦ c0_countable_support _), fun t ↦ ?_⟩
  have hs : D ⊆ f ⁻¹' supported s := fun t ht i hi ↦ mem_iUnion₂.mpr ⟨t, ht, hi⟩
  exact closure_minimal hs ((isClosed_supported s).preimage hf) (hd t)

variable [SeparableSpace K] [Infinite I]

/-- Some code captures every coordinate used by the function on its own slice. -/
theorem exists_support_code {f : Domain A d.bounds → C₀(I, ℝ)} (hf : Continuous f) :
    ∃ m : Codes A, ∀ t, f ⟨m, t⟩ ∈ supported (range (labels m)) := by
  choose s hs h using fun m : Codes A ↦
    exists_countable_support (hf.comp (Domain.continuous_fixed_code m))
  obtain ⟨m, hm⟩ := A.exists_approximated_code s hs
  let S := supported (range (labels m))
  have hc : IsClosed S := isClosed_supported _
  refine ⟨m, fun t ↦ ?_⟩
  refine closure_minimal ?_ (hc.preimage (hf.comp (Domain.continuous_fixed_code m))) (d.bounded t)
  rintro u ⟨n, hn⟩
  refine closure_minimal ?_ (hc.preimage (hf.comp (Domain.continuous_fixed_param u n hn))) hm
  exact fun c hc ↦ (show support (f ⟨c, u⟩) ⊆ s c from h c u).trans hc

/-- No continuous selection in the moving kernels can avoid the origin. -/
theorem exists_zero_of_base {f : Domain A d.bounds → C₀(I, ℝ)} (hf : Continuous f)
    (h : ∀ x, base d x (f x) = 0) : ∃ x, f x = 0 := by
  obtain ⟨m, hm⟩ := exists_support_code d hf
  let L := c0Restrict (coordinates m)
  obtain ⟨t, ht⟩ := d.vanish (fun t ↦ L (f ⟨m, t⟩))
    (L.continuous.comp (hf.comp (Domain.continuous_fixed_code m))) (fun t ↦ h ⟨m, t⟩)
  refine ⟨⟨m, t⟩, ZeroAtInftyContinuousMap.ext fun i ↦ ?_⟩
  by_cases hi : i ∈ range (labels m)
  · obtain ⟨j, rfl⟩ := hi
    exact DFunLike.congr_fun ht j
  exact mem_supported_iff.mp (hm t) i hi

end TopologyByExample.Banach.Hyperplane
