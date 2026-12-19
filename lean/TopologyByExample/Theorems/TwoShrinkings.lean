/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenExpansions
public import TopologyByExample.Theorems.DimensionSheets
import all TopologyByExample.Theorems.DimensionSheets
import Mathlib.Tactic.TypeStar

/-!
# Two shrinkings for neighbourhood assignments

Shrink a finite subfamily together with the complement of the closed
part singled out by the core. A second shrinking handles the rest of the
compact set. The overlap of the two shrinkings still has order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X]

private theorem avoid {ι : Type*} [SemilatticeSup ι] [OrderBot ι]
    {D : ι → Set X} (hd : Antitone D) {F : Set X} (hf : IsCompact F)
    (h : Disjoint F (Core D)) {m : ι} {B : Set X} (ho : IsOpen B) (hb : D m ⊆ B) :
    ∃ (n : ι) (E : Set X), IsOpen E ∧ D n ⊆ E ∧ E ⊆ B ∧ Disjoint E F := by
  have hex (x : F) : ∃ n, ∃ V : Set X, IsOpen V ∧ D n ⊆ V ∧ x.val ∉ closure V := by
    by_contra! hx
    exact disjoint_left.mp h x.property hx
  choose k V hv hV he using hex
  obtain ⟨s, hs⟩ := hf.elim_finite_subcover (fun x ↦ (closure (V x))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, he _⟩
  refine ⟨m ⊔ s.sup k, B ∩ ⋂ i ∈ s, V i,
    ho.inter (isOpen_biInter_finset fun i _ ↦ hv i), ?_, inter_subset_left, ?_⟩
  · intro x hx
    refine ⟨hb (hd le_sup_left hx), mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact hV i (hd ((Finset.le_sup hi).trans le_sup_right) hx)
  · refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx')
    exact hxi (subset_closure (mem_iInter₂.mp hx.2 i hi))

omit [TopologicalSpace X] in
private theorem at_most_one {m : ℕ} {W : Fin (m + 1) → Set X} {x : X}
    (hw : {i | x ∈ W i}.ncard ≤ 1 + 1) (hx : x ∈ W 0) :
    {i : Fin m | x ∈ W i.succ}.Subsingleton := by
  let A := {i : Fin m | x ∈ W i.succ}
  have hl : (insert (0 : Fin (m + 1)) (Fin.succ '' A)).ncard ≤ 1 + 1 := by
    refine le_trans (ncard_le_ncard ?_) hw
    exact insert_subset hx (image_subset_iff.mpr fun _ hi ↦ hi)
  rw [ncard_insert_of_notMem (by simp), ncard_image_of_injective A (Fin.succ_injective m)] at hl
  exact ncard_le_one_iff_subsingleton.mp (Nat.le_of_succ_le_succ hl)

omit [TopologicalSpace X] in
private theorem overlap {m n : ℕ} (W : Fin (m + 1) → Set X) (V : Fin (n + 1) → Set X)
    (hw : ∀ x, {i | x ∈ W i}.ncard ≤ 1 + 1) (hv : ∀ x, {i | x ∈ V i}.ncard ≤ 1 + 1)
    (hs : V 0 ⊆ W 0) (x : X) :
    {i | x ∈ Sum.elim (fun i : Fin n ↦ V i.succ)
      (fun j : Fin m ↦ V 0 ∩ W j.succ) i}.ncard ≤ 1 + 1 := by
  refine le_trans ?_ (hv x)
  apply ncard_le_ncard_of_injOn (Sum.elim Fin.succ (fun _ ↦ 0))
  · rintro (i | j) hi
    · exact hi
    · exact hi.1
  · rintro (i | j) hi (k | l) hk he
    · exact congrArg Sum.inl (Fin.succ_injective n he)
    · exact (Fin.succ_ne_zero i he).elim
    · exact (Fin.succ_ne_zero k he.symm).elim
    · exact congrArg Sum.inr (at_most_one (hw x) (hs hi.1) hi.2 hk.2)

/-- A bound on how far the closure of the compact part of the core extends gives
open refinements of neighbourhood assignments of order at most two everywhere. -/
theorem boundedRefinements [DimAtMostOneSpace X] {K : Set X} (hk : IsCompact K)
    (hb : ∀ D : Finset X → Set X, Antitone D → (∀ n, IsClosed (D n)) → (∀ x, ∃ n, x ∉ D n) →
      ∃ n, Disjoint (closure (K ∩ Core D)) (D n)) :
    CoverSheetColour.BoundedRefinements K 1 := by
  classical
  intro U ho hu
  let D (s : Finset X) := (⋃ x ∈ s, U x)ᶜ
  have hd : Antitone D := by
    intro s t h
    apply compl_subset_compl.mpr
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨y, h hy, hxy⟩
  have hc (s : Finset X) : IsClosed (D s) :=
    (isOpen_biUnion fun x (_ : x ∈ s) ↦ ho x).isClosed_compl
  have he (x : X) : ∃ s, x ∉ D s :=
    ⟨{x}, fun h ↦ h (mem_iUnion₂.mpr ⟨x, Finset.mem_singleton_self x, hu x⟩)⟩
  have shrink (s : Finset X) (E : Set X) (hE : IsOpen E) (hs : D s ⊆ E) :
      ∃ (n : ℕ) (T : Fin (n + 1) → Set X) (f : Fin n → X),
        (∀ i, IsOpen (T i)) ∧ T 0 ⊆ E ∧ D s ⊆ T 0 ∧
        (∀ i : Fin n, T i.succ ⊆ U (f i)) ∧ (∀ x, x ∈ T 0 ∨ ∃ i : Fin n, x ∈ T i.succ) ∧
        ∀ x, {i | x ∈ T i}.ncard ≤ 1 + 1 := by
    let n := Fintype.card s
    let e : Fin n ≃ s := (Fintype.equivFin _).symm
    let A : Fin (n + 1) → Set X := Fin.cons E (fun i ↦ U (e i))
    have ha : ∀ i, IsOpen (A i) := Fin.cases hE fun i ↦ ho (e i)
    have hall : (⋃ i, A i) = univ := by
      refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
      by_cases hx : x ∈ D s
      · exact ⟨0, hs hx⟩
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (notMem_compl_iff.mp hx)
      obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
      exact ⟨i.succ, show x ∈ U (e i) by rw [hi]; exact hxy⟩
    obtain ⟨T, ht, hta, hfull, hord⟩ := DimAtMostOneSpace.out _ A ha hall
    have hcov (x : X) : x ∈ T 0 ∨ ∃ i : Fin n, x ∈ T i.succ := by
      obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hfull x
      exact Fin.cases Or.inl (fun i hi ↦ Or.inr ⟨i, hi⟩) j hj
    refine ⟨n, T, fun i ↦ e i, ht, hta 0, ?_, fun i ↦ hta i.succ, hcov, hord⟩
    intro x hx
    refine (hcov x).resolve_right ?_
    rintro ⟨i, hi⟩
    exact hx (mem_iUnion₂.mpr ⟨e i, (e i).property, hta i.succ hi⟩)
  obtain ⟨s, h⟩ := hb D hd hc he
  obtain ⟨m, W, f, hw, hw₀, hwb, hw', hfull, hw₂⟩ :=
    shrink s _ isClosed_closure.isOpen_compl (disjoint_left.mp h.symm)
  let F := K ∩ (⋃ i : Fin m, W i.succ)ᶜ
  have hf : IsCompact F := hk.inter_right (isOpen_iUnion fun i : Fin m ↦ hw i.succ).isClosed_compl
  have hfc : Disjoint F (Core D) := by
    refine disjoint_left.mpr fun x hx hcx ↦ ?_
    exact hx.2 (mem_iUnion.mpr ((hfull x).resolve_left fun h ↦ hw₀ h
      (subset_closure ⟨hx.1, hcx⟩)))
  obtain ⟨t, E, hE, hde, hew, hef⟩ := avoid hd hf hfc (hw 0) hwb
  obtain ⟨n, V, g, hv, hv₀, -, hv', htotal, hv₂⟩ := shrink t _ hE hde
  let T : Fin n ⊕ Fin m → Set X :=
    Sum.elim (fun i ↦ V i.succ) (fun j ↦ V 0 ∩ W j.succ)
  let r : Fin n ⊕ Fin m → X := Sum.elim g f
  have ht : ∀ i, IsOpen (T i) := Sum.rec (fun i ↦ hv i.succ)
    (fun j ↦ (hv 0).inter (hw j.succ))
  have ht' : ∀ i, T i ⊆ U (r i) :=
    Sum.rec hv' (fun j ↦ inter_subset_right.trans (hw' j))
  let e := (Fintype.equivFin (Fin n ⊕ Fin m)).symm
  refine ⟨_, T ∘ e, r ∘ e, fun i ↦ ht (e i), fun i ↦ ht' (e i), ?_, ?_⟩
  · intro x hx
    suffices ∃ i, x ∈ T i by
      obtain ⟨i, hi⟩ := this
      exact ⟨e.symm i, by simp only [Function.comp_apply, e.apply_symm_apply]; exact hi⟩
    rcases htotal x with h | ⟨i, hi⟩
    · have hmem : x ∈ ⋃ i : Fin m, W i.succ :=
        by_contra fun h' ↦ disjoint_left.mp hef (hv₀ h) ⟨hx, h'⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
      exact ⟨.inr i, h, hi⟩
    · exact ⟨.inl i, hi⟩
  · intro x
    refine le_trans ?_ (overlap W V hw₂ hv₂ (hv₀.trans hew) x)
    exact ncard_le_ncard_of_injOn e (fun _ hi ↦ hi) e.injective.injOn

end TopologyByExample.TailDimension
