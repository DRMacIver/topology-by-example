/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.Theorems.Consolidated.DimensionGap
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DimensionGap/Strata.lean
section _Consolidated_001

/-!
# Bounding the large inductive dimension by a finite decomposition

Every subspace of a countable power of a discrete space has large inductive
dimension at most zero. For a metrizable space covered by finitely many
such pieces, a separating neighborhood can be chosen with frontier missing
the first piece. Induction gives a finite bound on the large inductive dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

open PiNat in
/-- The cylinders about a closed set that fit inside a prescribed open
neighborhood have clopen union, since two intersecting cylinders are nested. -/
theorem ind_zero_of_embedding {X D : Type} [TopologicalSpace X] [TopologicalSpace D]
    [DiscreteTopology D] {f : X → ℕ → D} (hf : IsEmbedding f) : LargeInductiveDimLe 0 X := by
  let B (x : X) (n : ℕ) := f ⁻¹' cylinder (f x) n
  have ho (x : X) (n : ℕ) : IsOpen (B x n) :=
    (isOpen_cylinder (fun _ ↦ D) (f x) n).preimage hf.continuous
  have hs (x : X) (n : ℕ) : x ∈ B x n := self_mem_cylinder _ _
  have hb {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) : ∃ n, B x n ⊆ U := by
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
    obtain ⟨_, ⟨y, n, rfl⟩, hy, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ D).exists_subset_of_mem_open (mem_preimage.mp hx) hV
    rw [← mem_cylinder_iff_eq.mp hy] at hsub
    exact ⟨n, preimage_mono hsub⟩
  have nested {x y z : X} {m n : ℕ} (h : m ≤ n) (hx : z ∈ B x m) (hy : z ∈ B y n) :
      y ∈ B x m := by
    intro i hi
    exact (hy i (hi.trans_le h)).symm.trans (hx i hi)
  intro F U hF hU hFU
  let V : Set X := {x | ∃ y ∈ F, ∃ n, B y n ⊆ U ∧ x ∈ B y n}
  have hFV : F ⊆ V := by
    intro y hy
    obtain ⟨n, hn⟩ := hb hU (hFU hy)
    exact ⟨y, hy, n, hn, hs y n⟩
  have hV : IsOpen V := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro x ⟨y, hy, n, hn, hx⟩
    exact ⟨B y n, fun _ hz ↦ ⟨y, hy, n, hn, hz⟩, ho y n, hx⟩
  have hc : IsOpen Vᶜ := by
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨m, hm⟩ := hb hF.isOpen_compl (show x ∈ Fᶜ from fun h ↦ hx (hFV h))
    refine ⟨B x m, ?_, ho x m, hs x m⟩
    rintro z hz ⟨y, hy, n, hn, hz'⟩
    rcases le_total m n with h | h
    · exact hm (nested h hz hz') hy
    · exact hx ⟨y, hy, n, hn, nested h hz' hz⟩
  refine ⟨V, hV, hFV, ?_, (show IsClopen V from ⟨isOpen_compl_iff.mp hc, hV⟩).frontier_eq⟩
  rintro x ⟨y, _, n, hn, hx⟩
  exact hn hx

private theorem avoid_piece {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    (S : Set X) (hS : LargeInductiveDimLe 0 S)
    {F U : Set X} (hF : IsClosed F) (hU : IsOpen U) (hFU : F ⊆ U) :
    ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ Disjoint (frontier V) S := by
  obtain ⟨W, hW, hFW, hWU⟩ := normal_exists_closure_subset hF hU hFU
  obtain ⟨C, hC, hWC, hCU, hfr⟩ := hS
    (Subtype.val ⁻¹' closure W) (Subtype.val ⁻¹' U)
    (isClosed_closure.preimage continuous_subtypeVal)
    (hU.preimage continuous_subtypeVal) (preimage_mono hWU)
  have hCc := (isClopen_of_frontier_eq_empty hC hfr).isClosed
  -- The two sides are relatively closed in S, so they have disjoint open
  -- neighborhoods in the ambient completely normal space.
  have hsep : SeparatedNhds (Subtype.val '' C : Set X) (Subtype.val '' Cᶜ) := by
    apply separatedNhds_iff_disjoint.mpr
    apply completely_normal
    · apply disjoint_left.mpr
      rintro _ hx ⟨x, hx', rfl⟩
      exact hx' (hCc.closure_subset (closure_subtype.mpr hx))
    · apply disjoint_right.mpr
      rintro _ hx ⟨x, hx', rfl⟩
      exact hC.isClosed_compl.closure_subset (closure_subtype.mpr hx) hx'
  obtain ⟨A, B, hA, hB, hCA, hCB, hd⟩ := hsep
  let V := W ∪ (A ∩ U)
  have hV : IsOpen V := hW.union (hA.inter hU)
  refine ⟨V, hV, hFW.trans subset_union_left,
    union_subset (subset_closure.trans hWU) inter_subset_right, disjoint_left.mpr ?_⟩
  intro x hx hxS
  let y : S := ⟨x, hxS⟩
  by_cases hy : y ∈ C
  · exact hx.2 (hV.interior_eq.symm ▸
      (show x ∈ V from Or.inr ⟨hCA ⟨y, hy, rfl⟩, hCU hy⟩))
  · have hxB : x ∈ B ∩ (closure W)ᶜ := ⟨hCB ⟨y, hy, rfl⟩, fun hw ↦ hy (hWC hw)⟩
    obtain ⟨z, ⟨hzB, hzW⟩, hzV⟩ := mem_closure_iff.mp hx.1 _
      (hB.inter isClosed_closure.isOpen_compl) hxB
    exact disjoint_left.mp hd (hzV.resolve_left fun hz ↦ hzW (subset_closure hz)).1 hzB

/-- A cover of a metrizable space by `n + 1` hereditarily strongly
zero-dimensional pieces yields `Ind ≤ n`. -/
theorem ind_of_fin_cover {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    {n : ℕ} (S : Fin n → Set X) (hcov : ∀ x, ∃ i, x ∈ S i)
    (hdim : ∀ i (T : Set X), T ⊆ S i → LargeInductiveDimLe 0 T) :
    LargeInductiveDimLe (n - 1) X := by
  induction n generalizing X with
  | zero =>
    have : IsEmpty X := ⟨fun x ↦ (hcov x).elim fun i _ ↦ Fin.elim0 i⟩
    exact largeInductiveDimLe_of_isEmpty _ X
  | succ n ih =>
    cases n with
    | zero =>
      have h : (univ : Set X) ⊆ S 0 := by
        intro x _
        obtain ⟨i, hi⟩ := hcov x
        exact Fin.eq_zero i ▸ hi
      exact largeInductiveDimLe_of_homeomorph (Homeomorph.Set.univ X) (hdim 0 univ h)
    | succ n =>
      intro F U hF hU hFU
      obtain ⟨V, hV, hFV, hVU, hd⟩ := avoid_piece (S 0) (hdim 0 _ Subset.rfl) hF hU hFU
      refine ⟨V, hV, hFV, hVU, ih (X := frontier V)
        (fun i ↦ Subtype.val ⁻¹' S i.succ) ?_ ?_⟩
      · intro x
        obtain ⟨i, hi⟩ := hcov x.val
        cases i using Fin.cases with
        | zero => exact (disjoint_left.mp hd x.property hi).elim
        | succ i => exact ⟨i, hi⟩
      · intro i T hT
        apply (largeInductiveDimLe_subspace_iff (frontier V) T).mpr
        apply hdim i.succ
        rintro _ ⟨x, hx, rfl⟩
        exact hT hx

/-- An upper bound on large inductive dimension from a cover by coded spaces. -/
theorem CodedCover.ind_le {X : Type} [TopologicalSpace X] [MetrizableSpace X] {m : ℕ}
    (h : CodedCover X m) : LargeInductiveDimLe (m - 1) X := by
  obtain ⟨S, hcov, hcode⟩ := h
  refine ind_of_fin_cover S hcov fun i T hT ↦ ?_
  obtain ⟨D, _, _, f, hf⟩ := hcode i
  exact ind_zero_of_embedding (hf.comp (IsEmbedding.inclusion hT))

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_001

-- Source: DimensionGap/Comparison.lean
section _Consolidated_002

/-!
# Bounding covering dimension by large inductive dimension

In a normal space, a bound on large inductive dimension gives the same bound
on covering dimension. Shrink the members of a finite open cover in turn.
At each step only the frontier of the chosen neighborhood needs a refinement
of lower order.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.DimensionGap

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- An open shrinking covering the subset and having multiplicity at most `n`
throughout the ambient space. -/
private def AdmitsShrinking (Z : Set X) (n : ℕ) : Prop :=
  ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) → Z ⊆ ⋃ i, U i →
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ Z ⊆ ⋃ i, V i ∧
      ∀ x : X, {i | x ∈ V i}.ncard ≤ n

private theorem admitsShrinking_of_closed [NormalSpace X] {Z : Set X} (hz : IsClosed Z)
    (hd : CoveringDimLe n Z) : AdmitsShrinking Z (n + 1) := by
  let : NormalSpace Z := hz.isClosedEmbedding_subtypeVal.normalSpace
  intro m U ho hc
  let W (i : Fin m) := (Subtype.val : Z → X) ⁻¹' U i
  have hw : ⋃ i, W i = univ := by
    unfold W
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun z ↦ hc z.property
  obtain ⟨R, hRo, hRW, hRc, hRm⟩ := coveringDimLe_shrink_of_coveringDimLe hd m W
    (fun i ↦ (ho i).preimage continuous_subtypeVal) hw
  obtain ⟨L, hLc, hL, hLR⟩ :=
    exists_iUnion_eq_closed_subset hRo (fun _ ↦ Set.toFinite _) hRc
  let A (i : Fin m) := Subtype.val '' L i
  have hA (i : Fin m) : IsClosed (A i) := hz.isClosedMap_subtypeVal _ (hL i)
  have hAU (i : Fin m) : A i ⊆ U i := image_subset_iff.mpr ((hLR i).trans (hRW i))
  have hAm (x : X) : {i | x ∈ A i}.ncard ≤ n + 1 := by
    by_cases hx : x ∈ Z
    · refine le_trans (ncard_le_ncard ?_) (hRm ⟨x, hx⟩)
      rintro i ⟨z, hz', rfl⟩
      exact hLR i hz'
    · have he : {i | x ∈ A i} = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro i ⟨z, _, rfl⟩
        exact hx z.property
      simp [he]
  obtain ⟨V, hVo, hAV, hVU, hVm⟩ := exists_open_swelling_order A U hA ho hAU hAm
  refine ⟨V, hVo, fun i ↦ subset_closure.trans (hVU i), ?_, fun x ↦ ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hLc.ge (mem_univ (⟨x, hx⟩ : Z)))
    exact mem_iUnion.mpr ⟨i, hAV i ⟨_, hi, rfl⟩⟩
  · exact le_trans (ncard_le_ncard fun i hi ↦ subset_closure (s := V i) hi) (hVm x)

/-- Shrink an open cover so that the multiplicity bound holds on a designated member.
Use the smaller cover of its frontier to bridge the gap to the exterior. -/
private theorem shrink_one
    (hfront : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ AdmitsShrinking (frontier V) n)
    {m : ℕ} (U : Fin m → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (a : Fin m) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧ (⋃ i, W i = univ) ∧
      ∀ x ∈ W a, {i | x ∈ W i}.ncard ≤ n + 1 := by
  let R (i : Fin m) := if i = a then (∅ : Set X) else U i
  have hR (i : Fin m) : IsOpen (R i) := by
    by_cases hi : i = a <;> simp [R, hi, ho i]
  have hRa : R a = ∅ := ite_eq_left rfl
  have hF : (⋃ i, R i)ᶜ ⊆ U a := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ x))
    by_cases hia : i = a
    · exact hia ▸ hi
    · exact absurd (mem_iUnion.mpr ⟨i, by simpa [R, hia] using hi⟩) hx
  obtain ⟨V, hVo, hFV, hVU, hv⟩ := hfront _ _ (isOpen_iUnion hR).isClosed_compl (ho a) hF
  have hVR : Vᶜ ⊆ ⋃ i, R i := fun _ hx ↦ by_contra fun h ↦ hx (hFV h)
  obtain ⟨T, hTo, hTR, hTc, hTm⟩ :=
    hv m R hR (by rw [hVo.frontier_eq]; exact fun _ hx ↦ hVR hx.2)
  let W (i : Fin m) := if i = a then V else (U i \ closure V) ∪ T i
  have hWa : W a = V := ite_eq_left rfl
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hi : i = a
    · rwa [hi, hWa]
    · simp only [W, ite_eq_right hi]
      exact ((ho i).sdiff isClosed_closure).union (hTo i)
  · by_cases hi : i = a
    · rwa [hi, hWa]
    · simp only [W, ite_eq_right hi]
      exact union_subset sdiff_subset (by simpa [R, hi] using hTR i)
  · by_cases hx : x ∈ V
    · exact mem_iUnion.mpr ⟨a, hWa.symm ▸ hx⟩
    by_cases hxc : x ∈ closure V
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hTc (by rw [hVo.frontier_eq]; exact ⟨hxc, hx⟩))
      have hia : i ≠ a := fun he ↦ (hRa ▸ (he ▸ hTR i hi) : x ∈ (∅ : Set X))
      exact mem_iUnion.mpr ⟨i, by simp only [W, ite_eq_right hia]; exact Or.inr hi⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hVR hx)
      have hia : i ≠ a := fun he ↦ (hRa ▸ (he ▸ hi) : x ∈ (∅ : Set X))
      refine mem_iUnion.mpr ⟨i, ?_⟩
      simp only [W, ite_eq_right hia]
      exact Or.inl ⟨by simpa [R, hia] using hi, hxc⟩
  · rw [hWa] at hx
    refine le_trans (ncard_le_ncard ?_)
      ((ncard_insert_le a _).trans (Nat.succ_le_succ (hTm x)))
    intro i hi
    by_cases hia : i = a
    · exact Or.inl hia
    · simp only [mem_ofPred_eq, W, ite_eq_right hia] at hi
      exact Or.inr (hi.resolve_left fun h ↦ h.2 (subset_closure hx))

private theorem coveringDimLe_of_shrinkable_frontiers
    (hfront : ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
      ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧ AdmitsShrinking (frontier V) n) :
    CoveringDimLe n X := by
  intro m U ho hc
  have hstep (s : Finset (Fin m)) :
      ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧ (⋃ i, W i = univ) ∧
        ∀ i ∈ s, ∀ x ∈ W i, {j | x ∈ W j}.ncard ≤ n + 1 := by
    induction s using Finset.induction_on with
    | empty => exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, by simp⟩
    | insert a s _ ih =>
      obtain ⟨V, hv, hVU, hVc, hVm⟩ := ih
      obtain ⟨W, hw, hWV, hWc, hWa⟩ := shrink_one hfront V hv hVc a
      refine ⟨W, hw, fun i ↦ (hWV i).trans (hVU i), hWc, ?_⟩
      intro i hi x hx
      rcases Finset.mem_insert.mp hi with rfl | his
      · exact hWa x hx
      · exact le_trans (ncard_le_ncard fun j hj ↦ hWV j hj) (hVm i his x (hWV i hx))
  obtain ⟨W, hw, hWU, hWc, hWm⟩ := hstep Finset.univ
  refine ⟨m, W, fun i ↦ ⟨hw i, i, hWU i⟩, hWc, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hWc.ge (mem_univ x))
  exact hWm i (Finset.mem_univ i) x hi

/-- In normal spaces, covering dimension is bounded by large inductive dimension. -/
theorem coveringDimLe_of_largeInductiveDimLe [NormalSpace X]
    (hd : LargeInductiveDimLe n X) : CoveringDimLe n X := by
  induction n generalizing X with
  | zero =>
    apply coveringDimLe_of_shrinkable_frontiers
    intro F U hF hU hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hd F U hF hU hFU
    refine ⟨V, hVo, hFV, hVU, ?_⟩
    rw [hfr]
    intro m W _ _
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _, empty_subset _,
      fun _ ↦ by simp⟩
  | succ n ih =>
    apply coveringDimLe_of_shrinkable_frontiers
    intro F U hF hU hFU
    obtain ⟨V, hVo, hFV, hVU, hfr⟩ := hd F U hF hU hFU
    let : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    exact ⟨V, hVo, hFV, hVU, admitsShrinking_of_closed isClosed_frontier (ih hfr)⟩

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_002

-- Source: DimensionGap/Transfer.lean
section _Consolidated_003

/-!
# Lower bounds for covering dimension from sections in neighborhoods

If every open neighborhood of a subspace contains the image of a section
of a fixed projection, the covering dimension of the subspace bounds that
of the base from above. The section need not take values in the subspace.
Shrink a finite refinement on an ambient neighborhood, then remove the
closed set where the closures of the shrinking have too high multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

private theorem multiplicity_open {Y : Type} [TopologicalSpace Y] {m : ℕ}
    (V : Fin m → Set Y) (k : ℕ) :
    IsOpen {y | {i | y ∈ closure (V i)}.ncard ≤ k} := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  let S := {i | y ∉ closure (V i)}
  refine ⟨⋂ i ∈ S, (closure (V i))ᶜ, ?_,
    (Set.toFinite S).isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl,
    mem_iInter₂.mpr fun _ hi ↦ hi⟩
  intro z hz
  refine le_trans (ncard_le_ncard ?_) hy
  intro i hi
  exact by_contra fun h ↦ mem_iInter₂.mp hz i h hi

/-- If every neighborhood of `M` contains a continuous section of `p`,
then any upper bound on the covering dimension of `M` holds on the base. -/
theorem coveringDimLe_of_sections {X E : Type} [TopologicalSpace X] [TopologicalSpace E]
    [MetrizableSpace E] {M : Set E} {p : E → X} (hp : Continuous p)
    (hs : ∀ F : Set E, IsClosed F → Disjoint F M →
      ∃ f : X → E, Continuous f ∧ (∀ x, p (f x) = x) ∧ ∀ x, f x ∉ F)
    {n : ℕ} (hd : CoveringDimLe n M) : CoveringDimLe n X := by
  intro k U ho hc
  let q : M → X := fun a ↦ p a.val
  have hq : Continuous q := hp.comp continuous_subtypeVal
  obtain ⟨m, V, hv, hcov, hmul⟩ := hd k (fun i ↦ q ⁻¹' U i)
    (fun i ↦ (ho i).preimage hq) (by rw [← preimage_iUnion, hc, preimage_univ])
  choose u hu using fun j ↦ (hv j).2
  choose W hw hW using fun j ↦ IsEmbedding.subtypeVal.toIsInducing.isOpen_iff.mp (hv j).1
  let A (j : Fin m) := W j ∩ p ⁻¹' U (u j)
  have hA (j : Fin m) : IsOpen (A j) := (hw j).inter ((ho _).preimage hp)
  let D := ⋃ j, A j
  have hoD : IsOpen D := isOpen_iUnion hA
  have hMD : M ⊆ D := by
    intro a ha
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.ge (mem_univ (⟨a, ha⟩ : M)))
    exact mem_iUnion.mpr ⟨j, (show (⟨a, ha⟩ : M) ∈ Subtype.val ⁻¹' W j by rwa [hW]), hu j hj⟩
  let A' (j : Fin m) := (Subtype.val : D → E) ⁻¹' A j
  have hAc : ⋃ j, A' j = univ := by
    unfold A'
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun a ↦ a.property
  obtain ⟨T, hTcov, hTo, hT⟩ := exists_iUnion_eq_closure_subset
    (u := A') (fun j ↦ (hA j).preimage continuous_subtypeVal) (fun _ ↦ Set.toFinite _) hAc
  let G := {y : D | {j | y ∈ closure (T j)}.ncard ≤ n + 1}
  have hGo : IsOpen (Subtype.val '' G : Set E) :=
    hoD.isOpenMap_subtypeVal _ (multiplicity_open T _)
  have hGM : M ⊆ Subtype.val '' G := by
    intro a ha
    refine ⟨⟨a, hMD ha⟩, le_trans (ncard_le_ncard ?_) (hmul ⟨a, ha⟩), rfl⟩
    intro j hj
    rw [mem_ofPred, ← hW j]
    exact (hT j hj).1
  obtain ⟨f, hf, hpf, hfg⟩ := hs _ hGo.isClosed_compl
    (disjoint_left.mpr fun _ h ha ↦ h (hGM ha))
  choose g hg he using fun x ↦ (not_not.mp (hfg x) : f x ∈ Subtype.val '' G)
  have hg' : Continuous g := IsEmbedding.subtypeVal.toIsInducing.continuous_iff.mpr
    (show Continuous (Subtype.val ∘ g) by rw [show Subtype.val ∘ g = f from funext he]; exact hf)
  refine ⟨m, fun j ↦ g ⁻¹' T j, fun j ↦ ⟨(hTo j).preimage hg', u j, ?_⟩, ?_, ?_⟩
  · intro x hx
    have ht : p (g x).val ∈ U (u j) := (hT j (subset_closure hx)).2
    rwa [he x, hpf x] at ht
  · rw [← preimage_iUnion, hTcov, preimage_univ]
  · intro x
    refine le_trans (ncard_le_ncard ?_) (show {j | g x ∈ closure (T j)}.ncard ≤ n + 1 from hg x)
    exact fun j h ↦ subset_closure (s := T j) h

/-- The unit cube of dimension `n + 1` has covering dimension greater than `n`. -/
theorem cube_not_le (n : ℕ) : ¬ CoveringDimLe n (Fin (n + 1) → unitInterval) :=
  fun h ↦ PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_003

-- Source: DimensionGap/ProductCube.lean
section _Consolidated_004

/-!
# Covering dimension of the product of two one-dimensional cubes

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.DimensionGap

/-- The product of two one-dimensional cubes has covering dimension at least two. -/
theorem square_not_le :
    ¬ CoveringDimLe 1 ((Fin 1 → unitInterval) × (Fin 1 → unitInterval)) := by
  let e := Homeomorph.funUnique (Fin 1) unitInterval
  intro h
  exact cube_not_le 1 (Solutions.TbeOp1242.coveringDimLe_of_homeomorph
    ((e.prodCongr e).trans Homeomorph.finTwoArrow.symm) h)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_004
