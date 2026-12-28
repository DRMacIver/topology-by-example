/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Blocks
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma

/-!
# Locally constant choices for successive covers of a C-space

The disjoint refinements in property C give locally constant choices
of labels. Shrinking their unions gives continuous time parameters
supported where these choices are valid. Each point sees time one at
least once, and only finitely many levels act near it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {X ι : Type*} [TopologicalSpace X]

private theorem exists_locally_constant_labels (d : X → ι)
    {U : ι → Set X} {V : Set (Set X)}
    (hr : ∀ A ∈ V, IsOpen A ∧ ∃ B ∈ range U, A ⊆ B) (hd : V.PairwiseDisjoint id) :
    ∃ a : X → ι, ∀ x ∈ ⋃₀ V, x ∈ U (a x) ∧ ∀ᶠ y in 𝓝 x, a y = a x := by
  classical
  obtain ⟨i, hi⟩ : ∃ i : V → ι, ∀ A : V, A.val ⊆ U (i A) := by
    apply Classical.axiomOfChoice (r := fun (A : V) (i : ι) ↦ A.val ⊆ U i)
    intro A
    obtain ⟨_, ⟨i, rfl⟩, hA⟩ := (hr _ A.property).2
    exact ⟨i, hA⟩
  choose A hA hx using fun x (h : x ∈ ⋃₀ V) ↦ mem_sUnion.mp h
  let a (x : X) := if h : x ∈ ⋃₀ V then i ⟨A x h, hA x h⟩ else d x
  have he (B : V) {x : X} (h : x ∈ B.val) : a x = i B := by
    have hu : x ∈ ⋃₀ V := mem_sUnion.mpr ⟨B, B.property, h⟩
    change (if h : x ∈ ⋃₀ V then _ else _) = _
    rw [dite_eq_left hu]
    apply congrArg i
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd (hA x hu) B.property hn) (hx x hu) h
  refine ⟨a, fun x h ↦ ?_⟩
  obtain ⟨B, hb, hx⟩ := mem_sUnion.mp h
  rw [he ⟨B, hb⟩ hx]
  exact ⟨hi ⟨B, hb⟩ hx, ((hr _ hb).1.eventually_mem hx).mono fun _ hy ↦ he ⟨B, hb⟩ hy⟩

variable [ParacompactSpace X] [T2Space X]

/-- On a paracompact Hausdorff C-space, choose a time for each level
and a locally constant label in the corresponding cover wherever
that time is not locally zero. -/
theorem HasHaverPropertyC.exists_times (hc : HasHaverPropertyC X) (d : X → ι)
    (U : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (U n i)) (hcov : ∀ n, ⋃ i, U n i = univ) :
    ∃ (b : ℕ → X → ℝ) (a : ℕ → X → ι),
      (∀ n, Continuous (b n)) ∧ (∀ n x, b n x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x, ∃ n, b n x = 1) ∧
      (∀ x, ∃ m, ∀ᶠ y in 𝓝 x, ∀ n ≥ m, b n y = 0) ∧
      ∀ n x, (∀ᶠ y in 𝓝 x, b n y = 0) ∨ (x ∈ U n (a n x) ∧ ∀ᶠ y in 𝓝 x, a n y = a n x) := by
  obtain ⟨V, hv, hV⟩ := hc (fun n ↦ range (U n)) fun n ↦
    ⟨by rintro _ ⟨i, rfl⟩; exact ho n i, by rw [sUnion_range, hcov n]⟩
  choose a ha using fun n ↦ exists_locally_constant_labels d (hv n).1 (hv n).2
  obtain ⟨W, hw, hW, hfin, hsub⟩ := precise_refinement (fun n ↦ ⋃₀ V n)
    (fun n ↦ isOpen_sUnion fun A h ↦ ((hv n).1 A h).1) hV
  obtain ⟨R, hR, hr, hrw⟩ := exists_iUnion_eq_closure_subset hw hfin.point_finite hW
  obtain ⟨D, hD, hd, hdr⟩ := exists_iUnion_eq_closed_subset hr
    ((hfin.subset fun i ↦ subset_closure.trans (hrw i)).point_finite) hR
  choose b hb0 hb1 hb using fun n ↦ exists_continuous_zero_one_of_isClosed
    (hr n).isClosed_compl (hd n) (disjoint_compl_left.mono_right (hdr n))
  refine ⟨fun n ↦ b n, a, fun n ↦ (b n).continuous, hb, fun x ↦ ?_, fun x ↦ ?_, fun n x ↦ ?_⟩
  · obtain ⟨n, hx⟩ := iUnion_eq_univ_iff.mp hD x
    exact ⟨n, hb1 n hx⟩
  · obtain ⟨T, ht, hT⟩ := hfin x
    obtain ⟨m, hm⟩ := hT.bddAbove
    refine ⟨m + 1, ?_⟩
    filter_upwards [ht] with y hy n hn
    exact hb0 n fun h ↦ (hm (show n ∈ {i | (W i ∩ T).Nonempty} from
      ⟨y, hrw n (subset_closure h), hy⟩)).not_gt hn
  · by_cases h : x ∈ closure (R n)
    · exact Or.inr (ha n x (hsub n (hrw n h)))
    · exact Or.inl ((isClosed_closure.isOpen_compl.eventually_mem h).mono
        fun _ hy ↦ hb0 n fun hz ↦ hy (subset_closure hz))

end TopologyByExample.Banach
