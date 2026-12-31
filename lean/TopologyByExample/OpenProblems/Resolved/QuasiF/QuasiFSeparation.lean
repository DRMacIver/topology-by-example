/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SourceVariants

/-!
# Separation by regular zero sets

A quasi-F-space separates regular zero sets with disjoint interiors. To see this,
divide one of the two nonnegative defining functions by their sum on the dense
cozero set where the denominator does not vanish, and then extend this function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.QuasiFLift

open SourceVariants

variable {X : Type} [TopologicalSpace X]

/-- A regular zero set is closed. -/
theorem closed_rz {A : Set X} (ha : A ∈ regularZeroSets X) : IsClosed A := by
  obtain ⟨_, _, rfl⟩ := ha
  exact isClosed_closure

/-- A regular zero set is regular closed. -/
theorem regular_rz {A : Set X} (ha : A ∈ regularZeroSets X) : A ⊆ closure (interior A) := by
  obtain ⟨_, _, rfl⟩ := ha
  exact closure_mono (interior_maximal subset_closure isOpen_interior)

/-- Regular zero sets form a neighborhood base in a completely regular space. -/
theorem rz_basis [CompletelyRegularSpace X] {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ A ∈ regularZeroSets X, x ∈ interior A ∧ A ⊆ U := by
  obtain ⟨f, hf, hfx, hc⟩ := CompletelyRegularSpace.completely_regular_isOpen x U ho hx
  let V : Set X := {z | (f z : ℝ) ≤ 1 / 2}
  have h : Continuous (fun z ↦ (f z : ℝ)) := continuous_subtypeVal.comp hf
  have hv : IsZeroSet V := by
    refine ⟨⟨fun z ↦ max ((f z : ℝ) - 1 / 2) 0,
      (h.sub continuous_const).max continuous_const⟩, ?_⟩
    ext z
    change (f z : ℝ) ≤ 1 / 2 ↔ max ((f z : ℝ) - 1 / 2) 0 = 0
    exact ⟨fun hz ↦ max_eq_right (sub_nonpos.mpr hz),
      fun hz ↦ sub_nonpos.mp (le_max_left _ _ |>.trans_eq hz)⟩
  have hx' : x ∈ interior V := by
    refine interior_maximal (t := {z | (f z : ℝ) < 1 / 2})
      (show _ ⊆ V from fun z hz ↦ (show (f z : ℝ) < 1 / 2 from hz).le)
      (isOpen_lt h continuous_const) ?_
    simp [hfx]
  refine ⟨closure (interior V), ⟨V, hv, rfl⟩,
    interior_maximal subset_closure isOpen_interior hx', fun z hz ↦ ?_⟩
  have hle : (f z : ℝ) ≤ 1 / 2 :=
    closure_minimal interior_subset (isClosed_le h continuous_const) hz
  by_contra hn
  norm_num [hc hn] at hle

private theorem on_closure {V D : Set X} (ho : IsOpen V) (hd : Dense D)
    {f : C(X, ℝ)} {r : ℝ} (he : ∀ x ∈ V, x ∈ D → f x = r) :
    ∀ x ∈ closure V, f x = r := by
  have hs : V ⊆ {x | f x = r} := by
    intro x hx
    rw [← (isClosed_eq f.continuous continuous_const).closure_eq]
    refine mem_closure_iff.mpr fun W hw hw' ↦ ?_
    obtain ⟨y, hy'', hy, hy'⟩ := hd.exists_mem_open (hw.inter ho) ⟨x, hw', hx⟩
    exact ⟨y, hy, he y hy' hy''⟩
  exact fun _ hx ↦ closure_minimal hs (isClosed_eq f.continuous continuous_const) hx

/-- The separation property of quasi-F-spaces for regular zero sets. -/
theorem separate (hq : ∀ V : Set X, IsCozeroSet V → Dense V → IsCStarEmbedded V)
    {A B : Set X} (ha : A ∈ regularZeroSets X) (hb : B ∈ regularZeroSets X)
    (hd : Disjoint (interior A) (interior B)) : Disjoint A B := by
  obtain ⟨U, ⟨a, rfl⟩, rfl⟩ := ha
  obtain ⟨V, ⟨b, rfl⟩, rfl⟩ := hb
  let d : C(X, ℝ) :=
    ⟨fun x ↦ |a x| + |b x|, a.continuous.abs.add b.continuous.abs⟩
  let D : Set X := {x | d x ≠ 0}
  have dense : Dense D := by
    have he : D = ({x | a x = 0} ∩ {x | b x = 0})ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_inter_iff, mem_ofPred_eq, D, ne_eq]
      exact not_congr ((add_eq_zero_iff_of_nonneg (abs_nonneg _) (abs_nonneg _)).trans
        (and_congr abs_eq_zero abs_eq_zero))
    rw [he, ← interior_eq_empty_iff_dense_compl, interior_inter]
    exact disjoint_iff_inter_eq_empty.mp
      (hd.mono (interior_maximal subset_closure isOpen_interior)
        (interior_maximal subset_closure isOpen_interior))
  let q : C(D, ℝ) := ⟨fun x ↦ |a x| / d x,
    (a.continuous.abs.comp continuous_subtypeVal).div
      (d.continuous.comp continuous_subtypeVal) fun x ↦ x.prop⟩
  have hbq (x : D) : |q x| ≤ 1 := by
    have hp : 0 < d x := lt_of_le_of_ne (add_nonneg (abs_nonneg _) (abs_nonneg _)) x.prop.symm
    change abs (|a x| / d x) ≤ 1
    rw [abs_of_nonneg (div_nonneg (abs_nonneg _) hp.le), div_le_iff₀ hp, one_mul]
    exact le_add_of_nonneg_right (abs_nonneg _)
  obtain ⟨g, hg⟩ := hq D ⟨d, rfl⟩ dense q ⟨1, hbq⟩
  apply Set.disjoint_left.mpr
  intro x hx hy
  have hz : g x = 0 := by
    refine on_closure isOpen_interior dense (fun y h h' ↦ ?_) x hx
    have e : a y = 0 := interior_subset h
    rw [hg ⟨y, h'⟩]
    change |a y| / d y = 0
    simp [e]
  have ho : g x = 1 := by
    refine on_closure isOpen_interior dense (fun y h h' ↦ ?_) x hy
    have e : b y = 0 := interior_subset h
    have eq : d y = |a y| := by simp [d, e]
    rw [hg ⟨y, h'⟩]
    change |a y| / d y = 1
    rw [← eq]
    exact div_self h'
  exact zero_ne_one (hz.symm.trans ho)

end TopologyByExample.OpenProblems.Resolved.QuasiFLift
