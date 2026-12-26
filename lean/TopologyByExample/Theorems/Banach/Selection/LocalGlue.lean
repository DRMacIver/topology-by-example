/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Local
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.ShrinkingLemma

/-!
# Gluing local selections around closed sets

A local selection on a subset means a continuous selection on an
open neighborhood. On normal spaces these glue across countable
closed covers. A countable point-finite open cover suffices as well,
by shrinking. The argument does not assume countable paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

variable {X E ι : Type*} [TopologicalSpace X] {s : Set X}

/-- A selection defined and continuous throughout some open neighborhood. -/
def HasLocalSelection [TopologicalSpace E] (F : X → Set E) (s : Set X) : Prop :=
  ∃ U : Set X, s ⊆ U ∧ SelectionDomain F U

variable [NormalSpace X]

/-- A countable open family with a closed shrinking covering `s`
admits a locally finite open refinement on the same index set covering `s`. -/
theorem exists_locallyFinite_of_countable_shrinking [Countable ι] (hs : IsClosed s)
    {U A : ι → Set X} (ho : ∀ i, IsOpen (U i)) (ha : ∀ i, IsClosed (A i))
    (hsub : ∀ i, A i ⊆ U i) (hc : s ⊆ ⋃ i, A i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      LocallyFinite V ∧ s ⊆ ⋃ i, V i := by
  classical
  obtain ⟨a, hi⟩ := Countable.exists_injective_nat ι
  choose W hw hAW hWU using fun i ↦ normal_exists_closure_subset (ha i) (ho i) (hsub i)
  obtain ⟨H, hop, hH, hcl⟩ := normal_exists_closure_subset hs (isOpen_iUnion hw)
    (hc.trans (iUnion_mono hAW))
  let J (i : ι) := a ⁻¹' Iio (a i)
  let V (i : ι) := (U i ∩ H) \ ⋃ j ∈ J i, closure (W j)
  have hj (i : ι) : (J i).Finite := (finite_Iio _).preimage hi.injOn
  refine ⟨V, fun i ↦ ((ho i).inter hop).sdiff
    ((hj i).isClosed_biUnion (fun _ _ ↦ isClosed_closure)),
    fun _ ↦ sdiff_subset.trans inter_subset_left, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ closure H
    · obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcl hx)
      refine ⟨W i, (hw i).mem_nhds hxi, ((finite_Iic (a i)).preimage hi.injOn).subset ?_⟩
      rintro j ⟨y, hy, hw'⟩
      change a j ≤ a i
      exact le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hw'⟩)
    · refine ⟨(closure H)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hx,
        finite_empty.subset ?_⟩
      rintro _ ⟨y, hy, hn⟩
      exact (hn (subset_closure hy.1.2)).elim
  · intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hx)
    have h : ∃ n : ℕ, ∃ i, a i = n ∧ x ∈ U i := ⟨a j, j, rfl, hsub j hj⟩
    obtain ⟨i, hi, hxi⟩ := Nat.find_spec h
    refine mem_iUnion.mpr ⟨i, ⟨hxi, hH hx⟩, ?_⟩
    intro hn
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hn
    exact (show a k < a i from hk).not_ge
      (hi.trans_le (Nat.find_min' h ⟨k, rfl, hWU k hxk⟩))

namespace HasLocalSelection

variable [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [ContinuousAdd E]
  [ContinuousSMul ℝ E] {F : X → Set E}

/-- Glue selections defined on a locally finite family of open sets
covering the closed set. -/
theorem of_locallyFinite (hs : IsClosed s) (hcv : ∀ x, Convex ℝ (F x))
    {U : ι → Set X} (hU : ∀ i, SelectionDomain F (U i)) (hf : LocallyFinite U)
    (hc : s ⊆ ⋃ i, U i) : HasLocalSelection F s := by
  have ho := fun i ↦ (hU i).1
  obtain ⟨W, hw, hW, hsub⟩ := normal_exists_closure_subset hs (isOpen_iUnion ho) hc
  choose f hcont hm using fun i ↦ (hU i).2
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite
    isClosed_closure U ho hf hsub
  refine ⟨W, hW, hw, fun x ↦ ∑ᶠ i, ρ i x • f i x,
    (hρ.continuous_finsum_smul ho hcont).continuousOn, fun x hx ↦ ?_⟩
  exact (hcv x).finsum_mem (fun i ↦ ρ.nonneg i x) (ρ.sum_eq_one (subset_closure hx))
    (fun i hi ↦ hm i x (hρ i (subset_tsupport _ hi)))

/-- A countable closed cover by pieces with local selections suffices. -/
theorem of_countable_closed [Countable ι] (hs : IsClosed s) (hcv : ∀ x, Convex ℝ (F x))
    {A : ι → Set X} (ha : ∀ i, IsClosed (A i)) (hA : ∀ i, HasLocalSelection F (A i))
    (hc : s ⊆ ⋃ i, A i) : HasLocalSelection F s := by
  choose U hu hU using hA
  obtain ⟨V, ho, hsub, hf, hcov⟩ := exists_locallyFinite_of_countable_shrinking hs
    (fun i ↦ (hU i).1) ha hu hc
  exact of_locallyFinite hs hcv (fun i ↦ (hU i).mono (ho i) (hsub i)) hf hcov

/-- Countably many point-finite open domains admit gluing by normality. -/
theorem of_countable_pointFinite [Countable ι] (hs : IsClosed s) (hcv : ∀ x, Convex ℝ (F x))
    {U : ι → Set X} (hU : ∀ i, SelectionDomain F (U i))
    (hf : ∀ x ∈ s, {i | x ∈ U i}.Finite) (hc : s ⊆ ⋃ i, U i) : HasLocalSelection F s := by
  obtain ⟨A, hcov, ha, hsub⟩ := exists_subset_iUnion_closed_subset hs (fun i ↦ (hU i).1) hf hc
  exact of_countable_closed hs hcv ha (fun i ↦ ⟨U i, hsub i, hU i⟩) hcov

/-- Glue two open selection domains across a closed subset of their union. -/
theorem of_union (hs : IsClosed s) (hcv : ∀ x, Convex ℝ (F x))
    {U V : Set X} (hu : SelectionDomain F U) (hv : SelectionDomain F V)
    (hc : s ⊆ U ∪ V) : HasLocalSelection F s := by
  let W (i : Bool) := if i then U else V
  refine of_locallyFinite (U := W) hs hcv (fun i ↦ ?_) (locallyFinite_of_finite _) ?_
  · cases i
    · exact hv
    · exact hu
  · intro x hx
    rcases hc hx with h | h
    · exact mem_iUnion.mpr ⟨true, h⟩
    · exact mem_iUnion.mpr ⟨false, h⟩

omit [NormalSpace X] [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E] in
/-- A local selection around the entire space is a global continuous selection. -/
theorem exists_continuous_selection (h : HasLocalSelection F univ) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ F x := by
  obtain ⟨U, hU, _, g, hg, hm⟩ := h
  exact ⟨g, continuousOn_univ.mp (hg.mono hU), fun x ↦ hm x (hU (mem_univ _))⟩

end HasLocalSelection

end TopologyByExample.Banach
