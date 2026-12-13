/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Circle maps on tree-like continua

Choose small local angles on a tree refinement of a finite cover. Starting at
one vertex, adjust the angles successively on new vertices. The edge count
ensures that the lifts agree on all overlaps when the process terminates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real Topology Filter Opit1GeneralContinuaAlgCp

namespace Tree

variable {X : Type} {m : ℕ} {U : Fin m → Set X}

/-- Connectivity of the nerve as given by the tree-like cover condition. -/
def Paths (U : Fin m → Set X) : Prop :=
  ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
    p 0 = a ∧ p (Fin.last l) = b ∧
    ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty

/-- Count each unordered edge once. -/
def edges (U : Fin m → Set X) :=
  {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}

theorem Paths.outside (hp : Paths U) (s : Set (Fin m))
    (hs : 0 < s.ncard) (hl : s.ncard < m) :
    ∃ a ∈ s, ∃ b ∉ s, (U a ∩ U b).Nonempty := by
  obtain ⟨i, hi⟩ := (ncard_pos (toFinite _)).mp hs
  obtain ⟨j, -, hj⟩ := exists_mem_notMem_of_ncard_lt_ncard
    (show s.ncard < (univ : Set (Fin m)).ncard by simpa using hl)
  obtain ⟨l, p, h₀, h₁, he⟩ := hp i j
  by_contra! hn
  have hall (r : Fin (l + 1)) : p r ∈ s := by
    induction r using Fin.induction with
    | zero => rwa [h₀]
    | succ r hr =>
      by_contra h
      exact (he r).ne_empty (hn _ hr _ h)
  exact hj (h₁ ▸ hall (Fin.last l))

/-- An edge where the local lifts have already been made compatible. -/
def Aligned (U : Fin m → Set X) (A : Fin m → X → ℝ) (s : Set (Fin m))
    (w : Fin m → ℝ) (e : Fin m × Fin m) : Prop :=
  e ∈ edges U ∧ e.1 ∈ s ∧ e.2 ∈ s ∧
    ∀ x ∈ U e.1 ∩ U e.2, A e.1 x + w e.1 = A e.2 x + w e.2

/-- Extend a connected subtree by one edge and shift the new lift. -/
theorem extend {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hd : ∀ i j, ∀ x ∈ U i ∩ U j, ∀ y ∈ U i ∩ U j,
      A i x - A j x = A i y - A j y)
    (hp : Paths U) (k : ℕ) (hk : k < m) :
    ∃ (s : Set (Fin m)) (E : Set (Fin m × Fin m)) (w : Fin m → ℝ),
      s.ncard = k + 1 ∧ E.ncard = k ∧ (∀ i, Circle.exp (w i) = 1) ∧
      ∀ e ∈ E, Aligned U A s w e := by
  induction k with
  | zero => exact ⟨{⟨0, hk⟩}, ∅, fun _ => 0, ncard_singleton _, ncard_empty _,
      fun _ => Circle.exp_zero, by simp⟩
  | succ k ih =>
    obtain ⟨s, E, w, hs, hE, hw, h⟩ := ih (by omega)
    obtain ⟨a, ha, b, hb, x, hxa, hxb⟩ := hp.outside s (by omega) (by omega)
    let v := update w b (A a x - A b x + w a)
    have prev (i) (hi : i ∈ s) : v i = w i :=
      update_of_ne (show i ≠ b by rintro rfl; exact hb hi) _ _
    have hnew : v b = A a x - A b x + w a := update_self _ _ _
    have agree (y) (hya : y ∈ U a) (hyb : y ∈ U b) : A a y + v a = A b y + v b := by
      rw [prev a ha, hnew, ← hd a b y ⟨hya, hyb⟩ x ⟨hxa, hxb⟩]
      ring
    have add : ∃ e ∉ E, Aligned U A (insert b s) v e := by
      rcases lt_or_gt_of_ne (show a ≠ b by rintro rfl; exact hb ha) with hab | hab
      · exact ⟨(a,b), fun h' => hb (h _ h').2.2.1, ⟨hab, x, hxa, hxb⟩,
          mem_insert_of_mem _ ha, mem_insert _ _, fun y hy => agree y hy.1 hy.2⟩
      · exact ⟨(b,a), fun h' => hb (h _ h').2.1, ⟨hab, x, hxb, hxa⟩,
          mem_insert _ _, mem_insert_of_mem _ ha, fun y hy => (agree y hy.2 hy.1).symm⟩
    obtain ⟨e, hn, he'⟩ := add
    refine ⟨insert b s, insert e E, v, ?_, ?_, ?_, ?_⟩
    · rw [ncard_insert_of_notMem hb, hs]
    · rw [ncard_insert_of_notMem hn, hE]
    · intro i
      by_cases hi : i = b
      · rw [hi, hnew, Circle.exp_add, Circle.exp_sub, he a x hxa, he b x hxb, hw]
        simp
      rw [show v i = w i from update_of_ne hi _ _, hw]
    · intro p h'
      rcases mem_insert_iff.mp h' with rfl | h'
      · exact he'
      obtain ⟨hp, hi, hj, hap⟩ := h p h'
      refine ⟨hp, mem_insert_of_mem _ hi, mem_insert_of_mem _ hj, ?_⟩
      rw [prev _ hi, prev _ hj]
      exact hap

theorem align {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hd : ∀ i j, ∀ x ∈ U i ∩ U j, ∀ y ∈ U i ∩ U j,
      A i x - A j x = A i y - A j y)
    (hm : 0 < m) (hp : Paths U) (ht : (edges U).ncard = m - 1) :
    ∃ w : Fin m → ℝ, (∀ i, Circle.exp (w i) = 1) ∧
      ∀ i j, ∀ x ∈ U i ∩ U j, A i x + w i = A j x + w j := by
  obtain ⟨s, E, w, -, hn, hw, h⟩ := extend A he hd hp (m - 1) (by omega)
  have eq : E = edges U :=
    eq_of_subset_of_ncard_le (fun e he => (h e he).1) (ht.trans hn.symm).le
  subst E
  refine ⟨w, hw, fun i j x hx => ?_⟩
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact (h (i,j) ⟨hij, x, hx⟩).2.2.2 x hx
  · rfl
  · have hx' : x ∈ U j ∩ U i := ⟨hx.2, hx.1⟩
    exact ((h (j,i) ⟨hij, x, hx'⟩).2.2.2 x hx').symm

theorem difference {f : X → Circle} (A : Fin m → X → ℝ)
    (he : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x)
    (hs : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, |A i x - A i y| < π / 2)
    (i j) (x) (hx : x ∈ U i ∩ U j) (y) (hy : y ∈ U i ∩ U j) :
    A i x - A j x = A i y - A j y := by
  let t := (A i x - A j x) - (A i y - A j y)
  have hi := abs_lt.mp (hs i _ hx.1 _ hy.1)
  have hj := abs_lt.mp (hs j _ hx.2 _ hy.2)
  have ht : -π < t ∧ t ≤ π := by
    unfold t
    constructor <;> linarith
  have hz : Circle.exp t = 1 := by
    simp only [t, Circle.exp_sub, he i _ hx.1, he j _ hx.2, he i _ hy.1, he j _ hy.2,
      div_self']
  have h0 : t = 0 := by
    rw [← Circle.arg_exp ht.1 ht.2, hz, Circle.coe_one, Complex.arg_one]
  exact sub_eq_zero.mp h0

variable [TopologicalSpace X]

theorem small {f : X → Circle} (hf : Continuous f) (x : X) :
    ∃ (W : Set X) (A : X → ℝ), IsOpen W ∧ x ∈ W ∧ (∀ y ∈ W, ContinuousAt A y) ∧
      (∀ y, Circle.exp (A y) = f y) ∧ ∀ y ∈ W, ∀ z ∈ W, |A y - A z| < π / 2 := by
  let g := fun y => f y / f x
  have hg : Continuous (fun y => (g y : ℂ)) :=
    continuous_subtypeVal.comp (hf.div' continuous_const)
  have hx : (g x : ℂ) = 1 := by simp [g]
  have hsl : (g x : ℂ) ∈ Complex.slitPlane := hx.symm ▸ Complex.one_mem_slitPlane
  let a := fun y => Complex.arg (g y)
  have hc : ContinuousAt a x :=
    (Complex.continuousAt_arg hsl).comp (f := fun y => (g y : ℂ)) hg.continuousAt
  have ha : |a x| < π / 4 := by simp [a, hx, Real.pi_pos]
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp (Filter.inter_mem
    (hg.continuousAt.preimage_mem_nhds (Complex.isOpen_slitPlane.mem_nhds hsl))
    (hc.abs.preimage_mem_nhds (isOpen_Iio.mem_nhds ha)))
  refine ⟨W, fun y => a y + Complex.arg (f x), ho, hw, ?_, ?_, ?_⟩
  · intro y hy
    exact ((Complex.continuousAt_arg (hW hy).1).comp (f := fun y => (g y : ℂ)) hg.continuousAt).add
      continuousAt_const
  · intro y
    rw [Circle.exp_add, show Circle.exp (a y) = g y from Circle.exp_arg _, Circle.exp_arg]
    exact div_mul_cancel _ _
  · intro y hy z hz
    have h₁ := abs_lt.mp (show |a y| < π / 4 from (hW hy).2)
    have h₂ := abs_lt.mp (show |a z| < π / 4 from (hW hz).2)
    exact abs_lt.mpr (by constructor <;> linarith)

end Tree

/-- A circle map on a tree-like continuum admits a real lift. -/
theorem tree_cover_lift (X : Type) [TopologicalSpace X] (ht : IsTreeLikeContinuum X)
    (f : X → Circle) (hf : Continuous f) :
    ∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  classical
  have : CompactSpace X := ht.1.1.2.1
  choose V a ho hv hc he hs using Tree.small hf
  obtain ⟨s, h⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun x _ => mem_iUnion.mpr ⟨x, hv x⟩)
  let e := (Fintype.equivFin ↥s).symm
  let W := fun i => V (e i).val
  have cover : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (h (mem_univ x))
    obtain ⟨i, hi⟩ := e.surjective ⟨z, hz⟩
    exact mem_iUnion.mpr ⟨i, by unfold W; rwa [hi]⟩
  obtain ⟨m, U, hm, hr, hu, -, hp, ht⟩ := ht.2 _ W (fun _ => ho _) cover
  choose r hr' using fun i => (hr i).2.2
  let A := fun i => a (e (r i)).val
  have hex : ∀ i, ∀ x ∈ U i, Circle.exp (A i x) = f x := fun _ x _ => he _ x
  have hd := Tree.difference A hex (fun i x hx y hy => hs _ x (hr' i hx) y (hr' i hy))
  obtain ⟨w, hw, ha⟩ := Tree.align A hex hd hm hp ht
  choose j hj using fun x => mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
  refine ⟨fun x => A (j x) x + w (j x), continuous_iff_continuousAt.mpr fun x => ?_, ?_⟩
  · have hA : ContinuousAt (A (j x)) x := hc _ x (hr' _ (hj x))
    apply (hA.add (continuousAt_const (y := w (j x)))).congr
    filter_upwards [(hr (j x)).1.mem_nhds (hj x)] with y hy
    exact ha _ _ y ⟨hy, hj y⟩
  · intro x
    rw [Circle.exp_add, hex _ _ (hj x), hw, mul_one]

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
