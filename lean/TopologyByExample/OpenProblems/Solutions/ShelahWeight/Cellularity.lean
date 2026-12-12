/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Joins
public import Mathlib.SetTheory.Cardinal.Regular

/-! # The Erdős–Tarski theorem on singular cellularity

If every antichain of nonzero elements in a complete Boolean algebra has
size below an infinite singular cardinal, their sizes have a uniform bound
strictly below that cardinal.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

private theorem singular_scales (s : Cardinal.{0}) (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) :
    ∃ r : s.ord.cof.ord.ToType → Cardinal.{0}, (∀ i, r i < s) ∧
      ∀ d < s, ∃ i, d < r i := by
  classical
  let K := s.ord.ToType
  let J := s.ord.cof.ord.ToType
  obtain ⟨S,hco,hcard⟩ := Order.exists_cof_eq K
  have hJS : #J = #S := by simpa [K,J] using hcard.symm
  let e := (Cardinal.eq.mp hJS).some
  let r (i : J) := #(Iic (e i).val)
  have hlt (i : J) : r i < s := by
    have hh : #(Iio (e i).val) < s := by simpa [K] using mk_Iio_lt (e i).val (by simp [K])
    change #(Iic (e i).val) < s
    rw [← Iio_union_right]
    exact (mk_union_le ..).trans_lt (add_lt_of_lt hω hh (by
      simpa using (natCast_lt_aleph0 (n := 1)).trans_le hω))
  refine ⟨r,hlt,?_⟩
  intro d hd
  by_contra! hall
  have hu : (Set.univ : Set K) = ⋃ i : J, Iic (e i).val := by
    symm
    apply Set.eq_univ_of_forall
    intro x
    obtain ⟨y,hy,hxy⟩ := hco x
    exact mem_iUnion.mpr ⟨e.symm ⟨y,hy⟩, by simpa using hxy⟩
  have hbad : #(Set.univ : Set K) < s := by
    rw [hu]
    apply mk_iUnion_le_sum_mk.trans_lt
    exact (sum_le_sum _ (fun _ : J => d) hall).trans_lt
      (by rw [sum_const']; exact mul_lt_of_lt hω (by simpa [J] using hs) hd)
  simp [K] at hbad

private def Below {B : Type} [CompleteBooleanAlgebra B] (b : B) (U : Set B) : Prop :=
  U.Pairwise Disjoint ∧ ∀ x ∈ U, x ≠ ⊥ ∧ x ≤ b

private theorem union_below {B I : Type} [CompleteBooleanAlgebra B] (b : I → B)
    (hb : Pairwise (fun i j => Disjoint (b i) (b j))) (U : I → Set B)
    (hU : ∀ i, Below (b i) (U i)) : Below ⊤ (⋃ i, U i) := by
  constructor
  · intro x hx y hy hne
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨j,hj⟩ := mem_iUnion.mp hy
    by_cases he : i = j
    · subst j; exact (hU i).1 hi hj hne
    · exact (hb he).mono ((hU i).2 _ hi).2 ((hU j).2 _ hj).2
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact ⟨((hU i).2 _ hi).1,le_top⟩

private theorem uniform_below {B P : Type} [CompleteBooleanAlgebra B] (s : Cardinal.{0})
    (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) (b : P → B)
    (hd : Pairwise (fun p q => Disjoint (b p) (b q)))
    (cc : ∀ U : Set B, Below ⊤ U → #U < s)
    (small : ∀ p, ∃ t < s, ∀ U, Below (b p) U → #U ≤ t) :
    ∃ d < s, ∀ p U, Below (b p) U → #U ≤ d := by
  classical
  let J := s.ord.cof.ord.ToType
  obtain ⟨r,hr,unbd⟩ := singular_scales s hω hs
  choose t ht htU using small
  by_contra! h
  let R := {v : P × Set B // Below (b v.1) v.2}
  have next (i : J) (old : ∀ j, j < i → R) :
      ∃ a : R, r i < #a.val.2 ∧ ∀ j (hj : j < i), t (old j hj).val.1 < #a.val.2 := by
    let v (j : Iio i) := t (old j j.property).val.1
    have hv : (⨆ j, v j) < s := Cardinal.iSup_lt_of_lt_cof_ord
      (by simpa [J] using mk_Iio_lt i (by simp [J])) (fun j => ht _)
    obtain ⟨p,U,hu,hsz⟩ := h _ (max_lt (hr i) hv)
    exact ⟨⟨⟨p,U⟩,hu⟩,(le_max_left ..).trans_lt hsz,fun j hj =>
      (le_ciSup (bddAbove_of_small (s := range v)) ⟨j,hj⟩).trans_lt
        ((le_max_right ..).trans_lt hsz)⟩
  let A (i : J) : R := wellFounded_lt.fix (C := fun _ : J => R)
    (fun j prev => (next j prev).choose) i
  have spec (i : J) : r i < #(A i).val.2 ∧ ∀ j < i, t (A j).val.1 < #(A i).val.2 := by
    have eqn : A i = (next i (fun j _ => A j)).choose := WellFounded.fix_eq ..
    exact eqn ▸ (next i (fun j _ => A j)).choose_spec
  have inj : Injective (fun i => (A i).val.1) := by
    have hm : StrictMono (fun i => t (A i).val.1) := fun i j hij =>
      ((spec j).2 i hij).trans_le (htU _ _ (A j).property)
    exact fun _ _ he => hm.injective (congrArg t he)
  let U (i : J) := (A i).val.2
  have hu := union_below (fun i => b (A i).val.1)
    (fun _ _ hne => hd (inj.ne hne)) U fun i => (A i).property
  obtain ⟨i,hi⟩ := unbd _ (cc _ hu)
  exact hi.not_ge ((spec i).1.le.trans (mk_le_mk_of_subset (subset_iUnion U i)))

private theorem cover_bound {B P : Type} [CompleteBooleanAlgebra B] (b : P → B)
    (hcov : sSup (range b) = ⊤) (d : Cardinal)
    (hu : ∀ p U, Below (b p) U → #U ≤ d) (A : Set B) (hA : Below ⊤ A) :
    #A ≤ #P * d := by
  classical
  have pick (a : A) : ∃ p, a.val ⊓ b p ≠ ⊥ := by
    by_contra! h
    have he : Disjoint a.val (sSup (range b)) := disjoint_sSup_iff.mpr (by
      rintro _ ⟨p,rfl⟩; exact disjoint_iff.mpr (h p))
    exact (hA.2 _ a.property).1 (by simpa [hcov] using he)
  choose p hp using pick
  let U (i : P) := {a : A | p a = i}
  have hB (i : P) : #(U i) ≤ d := by
    let f (a : U i) := a.val.val ⊓ b i
    have hn (a : U i) : f a ≠ ⊥ := by
      have he : p a.val = i := a.property
      simpa [f,he] using hp a.val
    have hd {a c : U i} (he : a ≠ c) : Disjoint (f a) (f c) :=
      (hA.1 a.val.property c.val.property (fun eq => he (Subtype.ext (Subtype.ext eq)))).mono
        inf_le_left inf_le_left
    have hinj : Injective f := by
      intro a c e
      by_contra ne
      have hh := hd ne
      rw [← e] at hh
      exact hn a (disjoint_self.mp hh)
    have hv : Below (b i) (range f) := by
      constructor
      · rintro _ ⟨a,rfl⟩ _ ⟨c,rfl⟩ e
        exact hd fun h => e (congrArg f h)
      · rintro _ ⟨a,rfl⟩
        exact ⟨hn a,inf_le_right⟩
    exact (mk_range_eq f hinj).ge.trans (hu i _ hv)
  have hh : (Set.univ : Set A) = ⋃ i, U i := by
    symm; exact Set.eq_univ_of_forall fun a => mem_iUnion.mpr ⟨p a,rfl⟩
  calc
    #A = #(⋃ i, U i) := by rw [← hh,mk_univ]
    _ ≤ _ := mk_iUnion_le_sum_mk
    _ ≤ sum (fun _ : P => d) := sum_le_sum _ _ hB
    _ = _ := sum_const' _ _

/-- Erdős–Tarski's singular cellularity theorem for complete Boolean algebras. -/
theorem singular_cellularity_bound {B : Type} [CompleteBooleanAlgebra B]
    (s : Cardinal.{0}) (hs : s.IsSingular)
    (hcc : ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U < s) :
    ∃ d < s, ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U ≤ d := by
  classical
  have cc (U : Set B) (h : Below ⊤ U) : #U < s :=
    hcc _ h.1 fun x hx => (h.2 x hx).1
  let small (x : B) := ∃ t < s, ∀ U, Below x U → #U ≤ t
  have mono {x y : B} (h : x ≤ y) : small y → small x := by
    rintro ⟨t,ht,hu⟩
    exact ⟨t,ht,fun U hh => hu U ⟨hh.1,fun z hz => ⟨(hh.2 z hz).1,((hh.2 z hz).2).trans h⟩⟩⟩
  let S := {x : B | small x}
  have dense : sSup S = ⊤ := by
    by_contra hh
    let q := (sSup S)ᶜ
    have hq : q ≠ ⊥ := by simpa [q] using hh
    have rich {x : B} (hx : x ≤ q) (hn : x ≠ ⊥) (t : Cardinal) (ht : t < s) :
        ∃ U, Below x U ∧ t < #U := by
      by_contra! hnU
      have hxs : x ∈ S := ⟨t,ht,hnU⟩
      exact hn (disjoint_self.mp (disjoint_compl_right.mono (le_sSup hxs) hx))
    let J := s.ord.cof.ord.ToType
    obtain ⟨r,hr,unbd⟩ := singular_scales s hs.aleph0_le hs.cof_ord_lt
    obtain ⟨V,hV,hsize⟩ := rich le_rfl hq s.ord.cof hs.cof_ord_lt
    obtain ⟨e⟩ := (le_def J V).mp (by simpa [J] using hsize.le)
    let b (j : J) := (e j).val
    have hd : Pairwise (fun i j => Disjoint (b i) (b j)) :=
      fun i j h => hV.1 (e i).property (e j).property
        (fun hh => h (e.injective (Subtype.ext hh)))
    choose U hU hcard using fun j => rich ((hV.2 _ (e j).property).2)
      ((hV.2 _ (e j).property).1) (r j) (hr j)
    have hu := union_below b hd U hU
    obtain ⟨j,hj⟩ := unbd _ (cc _ hu)
    exact hj.not_ge ((hcard j).le.trans (mk_le_mk_of_subset (subset_iUnion U j)))
  obtain ⟨D,hD,hb,hcov⟩ := disjoint_refinement_sup S
  have hd : Pairwise (fun i j : D => Disjoint i.val j.val) :=
    fun i j hij => hD i.property j.property (Subtype.coe_ne_coe.mpr hij)
  obtain ⟨d,hd',hdu⟩ := uniform_below s hs.aleph0_le hs.cof_ord_lt (fun i : D => i.val)
    hd cc fun p => by
      obtain ⟨b,h,hh⟩ := (hb _ p.property).2
      exact mono hh h
  refine ⟨#D * d,mul_lt_of_lt hs.aleph0_le (hcc _ hD fun x hx => (hb x hx).1) hd',?_⟩
  intro U hU hn
  apply cover_bound (fun i : D => i.val) _ d hdu _ ⟨hU,fun x hx => ⟨hn x hx,le_top⟩⟩
  simpa using hcov.trans dense

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
