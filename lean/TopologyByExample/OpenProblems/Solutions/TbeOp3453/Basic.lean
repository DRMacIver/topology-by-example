/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.LambdaSet
public import Mathlib.Data.List.GetD

/-!
# Boxes and prefix moves in the space of sequences of binary sequences

We work in `Z = ℕ → ℕ → Bool`, a countable power of the Cantor cube; a point is a sequence of rows,
each row a binary sequence. The set `U n x` of points agreeing with `x` on the first `n` entries of
each of the first `n` rows is clopen, and these sets form a neighbourhood basis at `x`; every
continuous Boolean function on `Z` is determined at a uniform depth.

A *box* `box qs`, for a finite list `qs` of finite binary words, is the set of points whose `i`-th
row begins with the `i`-th word. The *move* `move qs ps` replaces, in every row, the prefix given
by `qs` with the prefix given by `ps`; it maps `box qs` onto `box ps`, with inverse `move ps qs`,
and it changes each row only within its tail-equivalence class. Any box can be cut into as many
boxes as a given nonempty disjoint family of boxes, and every nonempty clopen set is a finite
disjoint union of boxes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

/-- Sequences of binary sequences. -/
abbrev Z := ℕ → ℕ → Bool

/-! ### Uniform neighbourhoods -/

/-- The points agreeing with `x` on the first `n` entries of each of the first `n` rows. -/
def U (n : ℕ) (x : Z) : Set Z := {y | ∀ i < n, ∀ j < n, y i j = x i j}

theorem mem_U_self (n : ℕ) (x : Z) : x ∈ U n x := fun _ _ _ _ ↦ rfl

theorem mem_U_comm {n : ℕ} {x y : Z} : y ∈ U n x ↔ x ∈ U n y :=
  ⟨fun h i hi j hj ↦ (h i hi j hj).symm, fun h i hi j hj ↦ (h i hi j hj).symm⟩

theorem mem_U_trans {n : ℕ} {x y z : Z} (h₁ : y ∈ U n x) (h₂ : z ∈ U n y) : z ∈ U n x :=
  fun i hi j hj ↦ (h₂ i hi j hj).trans (h₁ i hi j hj)

theorem U_mono {m n : ℕ} (h : m ≤ n) (x : Z) : U n x ⊆ U m x :=
  fun _ hy i hi j hj ↦ hy i (lt_of_lt_of_le hi h) j (lt_of_lt_of_le hj h)

theorem U_eq_of_mem {n : ℕ} {x y : Z} (h : y ∈ U n x) : U n y = U n x :=
  Set.ext fun _ ↦ ⟨fun hz ↦ mem_U_trans h hz, fun hz ↦ mem_U_trans (mem_U_comm.1 h) hz⟩

theorem isClopen_U (n : ℕ) (x : Z) : IsClopen (U n x) := by
  have hc : Continuous fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2 :=
    continuous_pi fun p ↦ (continuous_apply (p.2 : ℕ)).comp (continuous_apply (p.1 : ℕ))
  have : U n x = (fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2) ⁻¹'
      {fun p : Fin n × Fin n ↦ x p.1 p.2} := by
    ext y
    simp only [U, Set.mem_ofPred_eq, mem_preimage, mem_singleton_iff, funext_iff, Prod.forall]
    exact ⟨fun h a b ↦ h a a.isLt b b.isLt, fun h i hi j hj ↦ h ⟨i, hi⟩ ⟨j, hj⟩⟩
  rw [this]
  exact (isClopen_discrete _).preimage hc

theorem isOpen_U (n : ℕ) (x : Z) : IsOpen (U n x) := (isClopen_U n x).isOpen

/-- An element of a finite set of naturals is below its supremum plus one. -/
theorem lt_finset_sup_succ {I : Finset ℕ} {a : ℕ} (ha : a ∈ I) : a < I.sup id + 1 :=
  Nat.lt_succ_of_le (I.le_sup (f := id) ha)

/-- The sets `U n x` form a neighbourhood basis at `x`. -/
theorem exists_U_subset {O : Set Z} (hO : IsOpen O) {x : Z} (hx : x ∈ O) :
    ∃ n, U n x ⊆ O := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  have hrow : ∀ a ∈ I, ∃ m, ∀ y : ℕ → Bool, (∀ j < m, y j = x a j) → y ∈ u a := by
    intro a ha
    obtain ⟨J, v, hv, hsub'⟩ := isOpen_pi_iff.1 (hu a ha).1 (x a) (hu a ha).2
    refine ⟨J.sup id + 1, fun y hy ↦ hsub' fun b hb ↦ ?_⟩
    rw [hy b (lt_finset_sup_succ hb)]
    exact (hv b hb).2
  choose! m hm using hrow
  refine ⟨max (I.sup id + 1) (I.sup m), fun y hy ↦ hsub fun a ha ↦ hm a ha _ fun j hj ↦ ?_⟩
  exact hy a (lt_of_lt_of_le (lt_finset_sup_succ ha) (le_max_left _ _)) j
    (lt_of_lt_of_le hj ((I.le_sup ha).trans (le_max_right _ _)))

/-- A continuous Boolean function on `Z` is determined at a uniform depth. -/
theorem exists_depth (f : Z → Bool) (hf : Continuous f) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y = f x := by
  have hloc : ∀ x, ∃ n, U n x ⊆ f ⁻¹' {f x} := fun x ↦
    exists_U_subset ((isOpen_discrete _).preimage hf) rfl
  choose n hn using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ U (n x) x)
    (fun x ↦ isOpen_U _ _) fun x _ ↦ mem_iUnion.2 ⟨x, mem_U_self _ _⟩
  refine ⟨t.sup n, fun x y hy ↦ ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  have hle : n z ≤ t.sup n := t.le_sup hz
  have hyz : y ∈ U (n z) z := by
    rw [← U_eq_of_mem hxz]
    exact U_mono hle x hy
  exact (hn z hyz).trans (hn z hxz).symm

/-! ### Boxes and moves -/

/-- Replace the first `m` entries of `x` by the word `p`. -/
def pre (p : List Bool) (m : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  fun j ↦ if j < p.length then p.getD j false else x (j - p.length + m)

/-- The `i`-th word of a list of words (empty beyond its length). -/
def row (qs : List (List Bool)) (i : ℕ) : List Bool := qs.getD i []

theorem row_eq_nil {qs : List (List Bool)} {i : ℕ} (h : qs.length ≤ i) : row qs i = [] := by
  simp [row, List.getD_eq_getElem?_getD, List.getElem?_eq_none h]

/-- The points whose `i`-th row begins with the `i`-th word of `qs`, for every `i`. -/
def box (qs : List (List Bool)) : Set Z :=
  {z | ∀ i j, j < (row qs i).length → z i j = (row qs i).getD j false}

/-- Replace, in every row, the prefix given by `qs` with the prefix given by `ps`. -/
def move (qs ps : List (List Bool)) (z : Z) : Z :=
  fun i ↦ pre (row ps i) (row qs i).length (z i)

theorem move_mem_box (qs ps : List (List Bool)) (z : Z) : move qs ps z ∈ box ps := by
  intro i j h
  simp [move, pre, h]

theorem move_move {qs ps : List (List Bool)} {z : Z} (hz : z ∈ box qs) :
    move ps qs (move qs ps z) = z := by
  funext i j
  simp only [move, pre]
  by_cases h : j < (row qs i).length
  · simp [h, hz i j h]
  · have h' : ¬ j - (row qs i).length + (row ps i).length < (row ps i).length := by omega
    simp only [h, h', ite_false]
    congr 1
    omega

theorem tailEq_move (qs ps : List (List Bool)) (z : Z) (i : ℕ) :
    TailEq (move qs ps z i) (z i) := by
  refine ⟨(row ps i).length, (row qs i).length, fun k ↦ ?_⟩
  have h : ¬ (row ps i).length + k < (row ps i).length := by omega
  simp only [move, pre, h, ite_false]
  congr 1
  omega

theorem continuous_move (qs ps : List (List Bool)) : Continuous (move qs ps) := by
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  simp only [move, pre]
  split_ifs
  · exact continuous_const
  · exact (continuous_apply _).comp (continuous_apply i)

theorem isOpen_box (qs : List (List Bool)) : IsOpen (box qs) := by
  have : box qs = ⋂ i : Fin qs.length, ⋂ j : Fin (row qs i).length,
      {z : Z | z i j = (row qs i).getD j false} := by
    ext z
    simp only [box, Set.mem_ofPred_eq, mem_iInter]
    constructor
    · intro h i j
      exact h i j j.isLt
    · intro h i j hj
      by_cases hi : i < qs.length
      · exact h ⟨i, hi⟩ ⟨j, hj⟩
      · rw [row_eq_nil (not_lt.1 hi)] at hj
        simp at hj
  rw [this]
  refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦ ?_
  change IsOpen ((fun z : Z ↦ z i j) ⁻¹' {(row qs i).getD j false})
  exact (isOpen_discrete _).preimage ((continuous_apply (j : ℕ)).comp (continuous_apply (i : ℕ)))

theorem box_nonempty (qs : List (List Bool)) : (box qs).Nonempty :=
  ⟨_, move_mem_box [] qs fun _ _ ↦ false⟩

/-! ### Uniform boxes -/

/-- The word list describing `U n x`. -/
def code (n : ℕ) (x : Z) : List (List Bool) := (List.range n).map fun i ↦ (List.range n).map (x i)

theorem row_code (n : ℕ) (x : Z) (i : ℕ) :
    row (code n x) i = if i < n then (List.range n).map (x i) else [] := by
  unfold row code
  by_cases hi : i < n
  · simp [hi, List.getD_eq_getElem?_getD]
  · simp [hi, List.getD_eq_getElem?_getD]

theorem box_code (n : ℕ) (x : Z) : box (code n x) = U n x := by
  ext z
  simp only [box, U, Set.mem_ofPred_eq, row_code]
  constructor
  · intro h i hi j hj
    have := h i j (by simp [hi, hj])
    simpa [hi, List.getD_eq_getElem?_getD, List.getElem?_range hj] using this
  · intro h i j hj
    by_cases hi : i < n
    · simp only [hi, ite_true, List.length_map, List.length_range] at hj ⊢
      simpa [List.getD_eq_getElem?_getD, List.getElem?_range hj] using h i hi j hj
    · simp [hi] at hj

theorem code_congr {n : ℕ} {x y : Z} (h : y ∈ U n x) : code n y = code n x := by
  refine List.map_congr_left fun i hi ↦ List.map_congr_left fun j hj ↦ ?_
  exact h i (List.mem_range.1 hi) j (List.mem_range.1 hj)

/-! ### Cutting boxes -/

/-- Lengthen the first word of `qs` by `v`. -/
def ext0 (qs : List (List Bool)) (v : List Bool) : List (List Bool) := (row qs 0 ++ v) :: qs.tail

theorem row_ext0_succ (qs : List (List Bool)) (v : List Bool) (i : ℕ) :
    row (ext0 qs v) (i + 1) = row qs (i + 1) := by
  cases qs <;> simp [row, ext0]

theorem mem_box_ext0 {qs : List (List Bool)} {b : Bool} {z : Z} :
    z ∈ box (ext0 qs [b]) ↔ z ∈ box qs ∧ z 0 (row qs 0).length = b := by
  have h0 : row (ext0 qs [b]) 0 = row qs 0 ++ [b] := by simp [row, ext0]
  constructor
  · intro h
    refine ⟨fun i j hj ↦ ?_, ?_⟩
    · cases i with
      | zero =>
        have := h 0 j (by rw [h0]; simp; omega)
        rw [this, h0, List.getD_append _ _ _ _ hj]
      | succ i =>
        have := h (i + 1) j (by rw [row_ext0_succ]; exact hj)
        rwa [row_ext0_succ] at this
    · have := h 0 (row qs 0).length (by rw [h0]; simp)
      rw [this, h0, List.getD_append_right _ _ _ _ le_rfl]
      simp
  · rintro ⟨h, hb⟩ i j hj
    cases i with
    | zero =>
      rw [h0] at hj ⊢
      by_cases hj' : j < (row qs 0).length
      · rw [List.getD_append _ _ _ _ hj', h 0 j hj']
      · have : j = (row qs 0).length := by simp at hj; omega
        subst this
        rw [List.getD_append_right _ _ _ _ le_rfl]
        simp [hb]
    | succ i =>
      rw [row_ext0_succ] at hj ⊢
      exact h (i + 1) j hj

theorem box_ext0_subset (qs : List (List Bool)) (b : Bool) : box (ext0 qs [b]) ⊆ box qs :=
  fun _ h ↦ (mem_box_ext0.1 h).1

theorem box_ext0_union (qs : List (List Bool)) :
    box (ext0 qs [false]) ∪ box (ext0 qs [true]) = box qs := by
  ext z
  simp only [mem_union, mem_box_ext0]
  cases z 0 (row qs 0).length <;> simp

theorem disjoint_box_ext0 (qs : List (List Bool)) :
    Disjoint (box (ext0 qs [false])) (box (ext0 qs [true])) := by
  refine disjoint_left.2 fun z h₁ h₂ ↦ ?_
  have := (mem_box_ext0.1 h₁).2.symm.trans (mem_box_ext0.1 h₂).2
  simp at this

/-- Two word lists with disjoint boxes. -/
def DisjBox (a b : List (List Bool)) : Prop := Disjoint (box a) (box b)

/-- A list of pairs of word lists whose first boxes are pairwise disjoint with union `V` and whose
second boxes are pairwise disjoint with union `W`. -/
structure Pieces (V W : Set Z) (l : List (List (List Bool) × List (List Bool))) : Prop where
  pw₁ : l.Pairwise fun p q ↦ DisjBox p.1 q.1
  pw₂ : l.Pairwise fun p q ↦ DisjBox p.2 q.2
  union₁ : ⋃ p ∈ l, box p.1 = V
  union₂ : ⋃ p ∈ l, box p.2 = W

/-- A box can be cut into pieces matching a nonempty pairwise disjoint list of boxes. -/
theorem exists_pieces_of_list (lw : List (List (List Bool))) (hne : lw ≠ [])
    (hpw : lw.Pairwise DisjBox) (qs : List (List Bool)) :
    ∃ l, Pieces (box qs) (⋃ d ∈ lw, box d) l := by
  induction lw generalizing qs with
  | nil => exact absurd rfl hne
  | cons d rest ih =>
    rcases rest with _ | ⟨d', rest'⟩
    · refine ⟨[(qs, d)], by simp, by simp, by simp, by simp⟩
    · obtain ⟨hd, hrest⟩ := List.pairwise_cons.1 hpw
      obtain ⟨l', hl'⟩ := ih (List.cons_ne_nil _ _) hrest (ext0 qs [true])
      refine ⟨(ext0 qs [false], d) :: l', ⟨?_, ?_, ?_, ?_⟩⟩
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₁⟩
        have hsub : box p.1 ⊆ box (ext0 qs [true]) := by
          rw [← hl'.union₁]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        exact (disjoint_box_ext0 qs).mono_right hsub
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₂⟩
        have hsub : box p.2 ⊆ ⋃ e ∈ d' :: rest', box e := by
          rw [← hl'.union₂]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        refine disjoint_left.2 fun z hz hz' ↦ ?_
        obtain ⟨e, he, hze⟩ := mem_iUnion₂.1 (hsub hz')
        exact disjoint_left.1 (hd e he) hz hze
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₁, box_ext0_union]
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₂]
        simp only [List.mem_cons, iUnion_iUnion_eq_or_left]

/-- Every nonempty clopen set is a finite pairwise disjoint union of boxes. -/
theorem exists_list_of_isClopen {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ lw : List (List (List Bool)), lw ≠ [] ∧ lw.Pairwise DisjBox ∧ ⋃ d ∈ lw, box d = W := by
  classical
  obtain ⟨N, hN⟩ := exists_depth W.boolIndicator ((continuous_boolIndicator_iff_isClopen W).2 hW)
  have hNW : ∀ x ∈ W, U N x ⊆ W := fun x hx y hy ↦ by
    have := hN x y hy
    simp only [boolIndicator, hx] at this
    by_contra h
    simp [h] at this
  let ext (t : Fin N → Fin N → Bool) : Z := fun i j ↦
    if h : i < N ∧ j < N then t ⟨i, h.1⟩ ⟨j, h.2⟩ else false
  have hS : (Set.range fun t ↦ code N (ext t)).Finite := Set.finite_range _
  have hcode : ∀ x, code N x ∈ Set.range fun t ↦ code N (ext t) := fun x ↦
    ⟨fun i j ↦ x i j, code_congr fun i hi j hj ↦ by simp [ext, hi, hj]⟩
  let lw := (hS.toFinset.filter fun c ↦ (box c ∩ W).Nonempty).toList
  have hmem : ∀ c, c ∈ lw ↔ ∃ x, c = code N x ∧ (U N x ∩ W).Nonempty := by
    intro c
    simp only [lw, Finset.mem_toList, Finset.mem_filter, Set.Finite.mem_toFinset]
    constructor
    · rintro ⟨⟨t, rfl⟩, hne⟩
      exact ⟨ext t, rfl, by rwa [← box_code]⟩
    · rintro ⟨x, rfl, hne⟩
      exact ⟨hcode x, by rwa [box_code]⟩
  have hsub : ∀ x, (U N x ∩ W).Nonempty → U N x ⊆ W := by
    rintro x ⟨y, hy, hyW⟩
    rw [← U_eq_of_mem hy]
    exact hNW y hyW
  refine ⟨lw, ?_, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hne
    intro h
    have := (hmem (code N x)).2 ⟨x, rfl, x, mem_U_self _ _, hx⟩
    simp [h] at this
  · refine List.Nodup.pairwise_of_forall_ne (Finset.nodup_toList _) fun a ha b hb hab ↦ ?_
    obtain ⟨x, rfl, -⟩ := (hmem a).1 ha
    obtain ⟨y, rfl, -⟩ := (hmem b).1 hb
    refine disjoint_left.2 fun z hzx hzy ↦ hab ?_
    rw [box_code] at hzx hzy
    exact (code_congr (mem_U_trans hzx (mem_U_comm.1 hzy))).symm
  · ext z
    simp only [mem_iUnion, exists_prop]
    constructor
    · rintro ⟨c, hc, hz⟩
      obtain ⟨x, rfl, hne'⟩ := (hmem c).1 hc
      rw [box_code] at hz
      exact hsub x hne' hz
    · intro hz
      refine ⟨code N z, (hmem _).2 ⟨z, rfl, z, mem_U_self _ _, hz⟩, ?_⟩
      rw [box_code]
      exact mem_U_self _ _

/-- A box and a nonempty clopen set can be cut into matching finite families of boxes. -/
theorem exists_pieces (qs : List (List Bool)) {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ l, Pieces (box qs) W l := by
  obtain ⟨lw, hlw, hpw, hU⟩ := exists_list_of_isClopen hW hne
  rw [← hU]
  exact exists_pieces_of_list lw hlw hpw qs

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
