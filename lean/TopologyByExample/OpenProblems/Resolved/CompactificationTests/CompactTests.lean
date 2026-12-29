/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Finite tests for functions vanishing on a remainder

For a sequence of isolated points in a Hausdorff space, the functions
vanishing off that sequence form a closed subspace of the pointwise function
space. In any open set containing this subspace a finite test suffices for
interval-valued functions agreeing with some function supported on a given
finite segment of the sequence. The segment itself is allowed arbitrary
values, by compactness of a finite cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactificationTests

variable {K : Type} [TopologicalSpace K]

/-- Functions that vanish outside the given sequence. -/
def vanish (e : ℕ → K) : Set (CpSpace K) :=
  {f | ∀ x, x ∉ range e → f.val x = 0}

theorem closed_vanish (e : ℕ → K) : IsClosed (vanish e) := by
  have he : vanish e = ⋂ x ∈ (range e)ᶜ, {f : CpSpace K | f.val x = 0} := by
    ext f
    simp only [vanish, mem_ofPred_eq, mem_iInter, mem_compl_iff]
  rw [he]
  refine isClosed_biInter fun x _ ↦ isClosed_eq ?_ continuous_const
  exact (continuous_apply x).comp continuous_subtypeVal

omit [TopologicalSpace K] in
theorem finite_control {C U : Set (K → ℝ)}
    (hc : IsCompact C) (hu : IsOpen U) (hs : C ⊆ U) :
    ∃ F : Set K, F.Finite ∧ ∀ f ∈ C, ∀ g : K → ℝ, EqOn g f F → g ∈ U := by
  choose I W hw hW using fun f : C ↦ isOpen_pi_iff.mp hu f.val (hs f.property)
  let V (f : C) := (I f : Set K).pi (W f)
  have hv (f : C) : IsOpen (V f) :=
    isOpen_set_pi (I f).finite_toSet fun x hx ↦ (hw f x hx).1
  have hcov : C ⊆ ⋃ f, V f :=
    fun f hf ↦ mem_iUnion.mpr ⟨⟨f, hf⟩, fun x hx ↦ (hw ⟨f, hf⟩ x hx).2⟩
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover V hv hcov
  refine ⟨⋃ f ∈ s, (I f : Set K), s.finite_toSet.biUnion fun f _ ↦ (I f).finite_toSet,
    fun f hf g he ↦ ?_⟩
  obtain ⟨u, hu, hfu⟩ := mem_iUnion₂.mp (hs hf)
  refine hW u fun x hx ↦ ?_
  rw [he (mem_iUnion₂.mpr ⟨u, hu, hx⟩)]
  exact hfu x hx

theorem finite_test [T1Space K] {e : ℕ → K} (hi : ∀ n, IsOpen ({e n} : Set K))
    {U : Set (CpSpace K)} (ho : IsOpen U) (hs : vanish e ⊆ U) (m : ℕ) :
    ∃ F : Set K, F.Finite ∧ ∀ f : CpSpace K, (∀ x, f.val x ∈ Icc (0 : ℝ) 1) →
      (∀ x ∈ F, x ∉ e '' Iic m → f.val x = 0) → f ∈ U := by
  classical
  let A := e '' Iic m
  let V (x : K) := if x ∈ A then Icc (0 : ℝ) 1 else {0}
  have hc : IsCompact (univ.pi V) := isCompact_univ_pi fun x ↦ by
    unfold V
    split
    exacts [isCompact_Icc, isCompact_singleton]
  have he : IsInducing (Subtype.val : CpSpace K → K → ℝ) := ⟨rfl⟩
  obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp ho
  have hW : univ.pi V ⊆ W := by
    intro f hf
    have hz (x : K) (hx : x ∉ A) : f x = 0 := by
      simpa only [V, ite_eq_right hx, mem_singleton_iff] using hf x (mem_univ x)
    have hcont : Continuous f := by
      refine continuous_iff_continuousAt.mpr fun x ↦ ?_
      by_cases h : x ∈ A
      · obtain ⟨n, -, rfl⟩ := h
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [(hi n).mem_nhds (mem_singleton _)] with y hy
        exact congrArg f (mem_singleton_iff.mp hy).symm
      · have hcl : IsClosed A := ((finite_Iic m).image e).isClosed
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [hcl.isOpen_compl.mem_nhds h] with y hy
        exact (hz x h).trans (hz y hy).symm
    exact hs (show (⟨f, hcont⟩ : CpSpace K) ∈ vanish e from
      fun x hx ↦ hz x fun ha ↦ hx (image_subset_range _ _ ha))
  obtain ⟨F, hF, htest⟩ := finite_control hc hw hW
  refine ⟨F, hF, fun f hf hz ↦ htest (A.indicator f.val) ?_ f.val ?_⟩
  · intro x _
    by_cases hx : x ∈ A
    · simpa only [V, ite_eq_left hx, indicator_of_mem hx] using hf x
    · simp only [V, ite_eq_right hx, indicator_of_notMem hx, mem_singleton_iff]
  · intro x hx
    by_cases ha : x ∈ A
    · exact (indicator_of_mem ha _).symm
    · rw [indicator_of_notMem ha]
      exact hz x hx ha

end TopologyByExample.OpenProblems.Resolved.CompactificationTests
