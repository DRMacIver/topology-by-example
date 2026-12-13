/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Comparisons.Cozero
import all TopologyByExample.OpenProblems.Solutions.DimensionSum.CountableSum
import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Comparing small inductive dimension with covering dimension

In a regular Lindelöf space, refine an open cover by countably many neighborhoods with
low-dimensional frontiers. Removing the closures of all earlier neighborhoods gives a
disjoint open family. The uncovered set lies in the union of the frontiers, so the
countable closed sum theorem bounds its dimension. A refinement near this remainder,
joined to the disjoint family, has the required multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace

open TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X] {k n : ℕ}

private theorem remainder [LindelofSpace X] [Nonempty X] (U : Fin k → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (P : Set X → Prop)
    (hb : ∀ (x : X) (O : Set X), IsOpen O → x ∈ O →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ O ∧ P (frontier V)) :
    ∃ (D : Fin k → Set X) (B : ℕ → Set X),
      (∀ i, IsOpen (D i) ∧ D i ⊆ U i) ∧
      (∀ x, {i | x ∈ D i}.ncard ≤ 1) ∧
      (⋃ i, D i)ᶜ ⊆ ⋃ j, B j ∧ ∀ j, IsClosed (B j) ∧ P (B j) := by
  classical
  choose a ha using fun x : X => mem_iUnion.mp (show x ∈ ⋃ i, U i from hc ▸ mem_univ x)
  choose V hV hxV hsV hPV using fun x => hb x (U (a x)) (ho (a x)) (ha x)
  obtain ⟨s, hs, hsub⟩ := isLindelof_univ.elim_countable_subcover V hV
    (fun x _ => mem_iUnion.mpr ⟨x, hxV x⟩)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀, hy₀, _⟩ := mem_iUnion₂.mp (hsub (mem_univ x₀))
  obtain ⟨e, he⟩ := hs.exists_eq_range ⟨y₀, hy₀⟩
  let W j := V (e j)
  have hW (j : ℕ) : IsOpen (W j) := hV _
  have hcover (x : X) : ∃ j, x ∈ W j := by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
    obtain ⟨j, rfl⟩ := show y ∈ range e from he ▸ hy
    exact ⟨j, hxy⟩
  let R (j : ℕ) := W j \ ⋃ l ∈ Iio j, closure (W l)
  let D (i : Fin k) := ⋃ j, ⋃ (_ : a (e j) = i), R j
  refine ⟨D, fun j => frontier (W j), fun i => ⟨?_, ?_⟩, fun x => ?_, ?_,
    fun j => ⟨isClosed_frontier, hPV _⟩⟩
  · exact isOpen_iUnion fun j => isOpen_iUnion fun _ =>
      (hW j).sdiff ((finite_Iio j).isClosed_biUnion fun _ _ => isClosed_closure)
  · intro x hx
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hx
    exact hsV _ hj.1
  · refine ncard_le_one_iff_subsingleton.mpr ?_
    intro i hi t ht
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hi
    obtain ⟨l, rfl, hl⟩ := mem_iUnion₂.mp ht
    rcases lt_trichotomy j l with h | h | h
    · exact (hl.2 (mem_iUnion₂.mpr ⟨j, h, subset_closure hj.1⟩)).elim
    · rw [h]
    · exact (hj.2 (mem_iUnion₂.mpr ⟨l, h, subset_closure hl.1⟩)).elim
  · intro x hx
    let j := Nat.find (hcover x)
    have hj : x ∈ W j := Nat.find_spec (hcover x)
    have hmiss : x ∈ ⋃ l ∈ Iio j, closure (W l) := by
      by_contra h
      exact hx (mem_iUnion.mpr ⟨a (e j), mem_iUnion₂.mpr ⟨j, rfl, hj, h⟩⟩)
    obtain ⟨l, hl, hcl⟩ := mem_iUnion₂.mp hmiss
    refine mem_iUnion.mpr ⟨l, ?_⟩
    rw [(hW l).frontier_eq]
    exact ⟨hcl, Nat.find_min (hcover x) hl⟩

private theorem remainder_dim [NormalSpace X] (F : Set X) (hF : IsClosed F)
    (B : ℕ → Set X) (hs : F ⊆ ⋃ j, B j)
    (hb : ∀ j, IsClosed (B j) ∧ CoveringDimLe n (B j)) : CoveringDimLe n F := by
  have : NormalSpace F := hF.isClosedEmbedding_subtypeVal.normalSpace
  let K (j : ℕ) : Set F := Subtype.val ⁻¹' B j
  refine DimensionSum.coveringDimLe_of_closed_cover K
    (fun j => (hb j).1.preimage continuous_subtypeVal) ?_ (fun j => ?_)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hs x.property)
    exact mem_iUnion.mpr ⟨j, hj⟩
  · let E : Set (B j) := Subtype.val ⁻¹' F
    let e : E ≃ₜ K j :=
      { toFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
        invFun := fun y => ⟨⟨y.val.val, y.property⟩, y.val.property⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    exact coveringDimLe_of_homeomorph e (coveringDimLe_subspace_of_isClosed
      (hb j).2 (hF.preimage continuous_subtypeVal))

private theorem add_remainder [NormalSpace X] (U D : Fin k → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hd : ∀ i, IsOpen (D i) ∧ D i ⊆ U i)
    (hd₁ : ∀ x, {i | x ∈ D i}.ncard ≤ 1)
    (hF : CoveringDimLe n ((⋃ i, D i)ᶜ : Set X)) :
    ∃ V : Fin k → Set X, (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = univ) ∧ ∀ x, {j | x ∈ V j}.ncard ≤ n + 1 + 1 := by
  let F := (⋃ i, D i)ᶜ
  have hcl : IsClosed F := (isOpen_iUnion fun i => (hd i).1).isClosed_compl
  obtain ⟨W, _, hw, hs, horder⟩ := DimensionSum.shrinkAlong U ho hc F hcl hF
  let C i := F ∩ closure (W i)
  have hbound (x : X) : {i | x ∈ C i}.ncard ≤ n + 1 := by
    by_cases hx : x ∈ F
    · exact (ncard_le_ncard (s := {i | x ∈ C i}) (t := {i | x ∈ closure (W i)})
        fun _ h => h.2).trans (horder x hx)
    · simp [C, hx]
  obtain ⟨V, hv, hcv, hsub, hV⟩ := DimensionSum.expand C U
    (fun _ => hcl.inter isClosed_closure) (fun i => inter_subset_right.trans (hs i)) ho hbound
  refine ⟨fun i => V i ∪ D i, fun i => ⟨(hv i).union (hd i).1, i,
    union_subset (hsub i) (hd i).2⟩, eq_univ_of_forall fun x => ?_, fun x => ?_⟩
  · by_cases hx : x ∈ ⋃ i, D i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inr hi⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, Or.inl (hcv i ⟨hx, subset_closure hi⟩)⟩
  · exact (ncard_union_le {i | x ∈ V i} {i | x ∈ D i}).trans (Nat.add_le_add (hV x) (hd₁ x))

/-- In a regular Lindelöf Hausdorff space a bound on the small inductive dimension
also bounds the covering dimension. -/
public theorem dim_of_small [T2Space X] [RegularSpace X] [LindelofSpace X] {n : ℕ}
    (h : SmallInductiveDimLe n X) : CoveringDimLe n X := by
  induction n generalizing X with
  | zero =>
    intro k U ho hc
    cases isEmpty_or_nonempty X with
    | inl hempty => exact ⟨k, U, fun i => ⟨ho i, i, Subset.rfl⟩, hc, hempty.elim⟩
    | inr hne =>
      obtain ⟨D, B, hd, hbound, hmiss, hb⟩ :=
        remainder U ho hc (fun s => s = ∅) (by simpa only [SmallInductiveDimLe] using h)
      have he : ⋃ i, B i = ∅ := iUnion_eq_empty.mpr fun i => (hb i).2
      refine ⟨k, D, fun i => ⟨(hd i).1, i, (hd i).2⟩, ?_, hbound⟩
      simpa only [he, union_empty] using compl_subset_iff_union.mp hmiss
  | succ n ih =>
    intro k U ho hc
    cases isEmpty_or_nonempty X with
    | inl hempty => exact ⟨k, U, fun i => ⟨ho i, i, Subset.rfl⟩, hc, hempty.elim⟩
    | inr hne =>
      obtain ⟨D, B, hd, hbound, hmiss, hb⟩ := remainder U ho hc
        (fun s => SmallInductiveDimLe n s) (by simpa only [SmallInductiveDimLe] using h)
      have hcl := (isOpen_iUnion fun i => (hd i).1).isClosed_compl
      have hdim := remainder_dim (n := n) _ hcl B hmiss fun j => by
        have : LindelofSpace (B j) := isLindelof_iff_lindelofSpace.mp (hb j).1.isLindelof
        exact ⟨(hb j).1, ih (hb j).2⟩
      exact ⟨k, add_remainder U D ho hc hd hbound hdim⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
