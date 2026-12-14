/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Graph

/-!
# TBE-OP-6221: the triple hypergraph of generators

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

variable {A : Type} [AddCommGroup A]

namespace LGraph

variable (L : LGraph A)

/-- `X ∩ Y ⊆ Z` for the kernels. -/
def Sub (X Y Z : ℕ ⊕ ℕ) : Prop := ∀ v : ℕ → A, L.ell X v = 0 → L.ell Y v = 0 → L.ell Z v = 0

/-- `{X, Y, Z} = {H_i, H_j, K_k}` for an edge `k` joining `i` and `j`. -/
def IsTriple (X Y Z : ℕ ⊕ ℕ) : Prop :=
  ∃ k i j, L.edge k = (i, j) ∧ ({X, Y, Z} : Set (ℕ ⊕ ℕ)) = {.inl i, .inl j, .inr k}

/-- `m` is a vertex on which the functional of `X` depends. -/
def Mem (m : ℕ) : ℕ ⊕ ℕ → Prop
  | .inl i => m = i
  | .inr k => m = (L.edge k).1 ∨ m = (L.edge k).2

@[simp] theorem mem_inl {m i : ℕ} : L.Mem m (.inl i) ↔ m = i := Iff.rfl

@[simp] theorem mem_inr {m k : ℕ} :
    L.Mem m (.inr k) ↔ m = (L.edge k).1 ∨ m = (L.edge k).2 := Iff.rfl

theorem ell_single_of_not_mem {m : ℕ} {X : ℕ ⊕ ℕ} (h : ¬ L.Mem m X) (c : A) :
    L.ell X (Pi.single m c) = 0 := by
  rcases X with i | k
  · simp only [mem_inl] at h
    simp [Ne.symm h]
  · simp only [mem_inr, not_or] at h
    simp [Ne.symm h.1, Ne.symm h.2]

theorem eq_zero_of_ell_single {m : ℕ} {X : ℕ ⊕ ℕ} (h : L.Mem m X) {c : A}
    (hc : L.ell X (Pi.single m c) = 0) : c = 0 := by
  have hne := L.ne
  rcases X with i | k
  · simp only [mem_inl] at h
    subst h
    simpa using hc
  · simp only [mem_inr] at h
    rcases h with rfl | rfl
    · simpa [Pi.single_apply, Ne.symm (hne k)] using hc
    · simpa [Pi.single_apply, hne k] using hc

theorem exists_ell_single {m : ℕ} {X : ℕ ⊕ ℕ} (h : L.Mem m X) (t : A) :
    ∃ d : A, L.ell X (Pi.single m d) = t := by
  have hne := L.ne
  rcases X with i | k
  · simp only [mem_inl] at h
    subst h
    exact ⟨t, by simp⟩
  · simp only [mem_inr] at h
    rcases h with rfl | rfl
    · exact ⟨t, by simp [Ne.symm (hne k)]⟩
    · exact ⟨(L.lab k).symm t, by simp [hne k]⟩

theorem Sub.swap {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) : L.Sub Y X Z :=
  fun v h1 h2 => h v h2 h1

theorem mem_of_sub_of_mem_right [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) {m : ℕ}
    (hm : L.Mem m Z) : L.Mem m X ∨ L.Mem m Y := by
  by_contra hc
  push Not at hc
  obtain ⟨c, hc0⟩ := exists_ne (0 : A)
  exact hc0 (L.eq_zero_of_ell_single hm
    (h _ (L.ell_single_of_not_mem hc.1 c) (L.ell_single_of_not_mem hc.2 c)))

theorem mem_of_sub_of_mem_left [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) (hYZ : Y ≠ Z)
    {m : ℕ} (hm : L.Mem m X) : L.Mem m Y ∨ L.Mem m Z := by
  by_contra hc
  push Not at hc
  obtain ⟨c, hc0⟩ := exists_ne (0 : A)
  obtain ⟨w, hw⟩ := L.joint Y Z hYZ (0, c)
  simp only [Prod.mk.injEq] at hw
  obtain ⟨d, hd⟩ := L.exists_ell_single hm (-L.ell X w)
  have := h (w + Pi.single m d) (by rw [map_add, hd, add_neg_cancel])
    (by rw [map_add, hw.1, L.ell_single_of_not_mem hc.1, add_zero])
  rw [map_add, hw.2, L.ell_single_of_not_mem hc.2, add_zero] at this
  exact hc0 this

/-- Every vertex on which one of `X`, `Y`, `Z` depends is one on which another depends. -/
def Cov (X Y Z : ℕ ⊕ ℕ) : Prop :=
  ∀ m, (L.Mem m X → L.Mem m Y ∨ L.Mem m Z) ∧ (L.Mem m Y → L.Mem m X ∨ L.Mem m Z) ∧
    (L.Mem m Z → L.Mem m X ∨ L.Mem m Y)

theorem cov_of_sub [Nontrivial A] {X Y Z : ℕ ⊕ ℕ} (h : L.Sub X Y Z) (hXZ : X ≠ Z)
    (hYZ : Y ≠ Z) : L.Cov X Y Z := fun _ =>
  ⟨L.mem_of_sub_of_mem_left h hYZ, L.mem_of_sub_of_mem_left h.swap hXZ,
    L.mem_of_sub_of_mem_right h⟩

theorem Cov.swap12 {X Y Z : ℕ ⊕ ℕ} (h : L.Cov X Y Z) : L.Cov Y X Z := by
  intro m; have := h m; tauto

theorem Cov.swap23 {X Y Z : ℕ ⊕ ℕ} (h : L.Cov X Y Z) : L.Cov X Z Y := by
  intro m; have := h m; tauto

theorem IsTriple.swap12 {X Y Z : ℕ ⊕ ℕ} (h : L.IsTriple X Y Z) : L.IsTriple Y X Z := by
  obtain ⟨k, i, j, he, hs⟩ := h
  exact ⟨k, i, j, he, by rw [← hs, Set.insert_comm]⟩

theorem IsTriple.swap23 {X Y Z : ℕ ⊕ ℕ} (h : L.IsTriple X Y Z) : L.IsTriple X Z Y := by
  obtain ⟨k, i, j, he, hs⟩ := h
  exact ⟨k, i, j, he, by rw [← hs, Set.pair_comm]⟩

theorem adj_of_mem {p q n : ℕ} (hpq : p ≠ q) (hp : L.Mem p (.inr n)) (hq : L.Mem q (.inr n)) :
    L.Adj p q := by
  simp only [mem_inr] at hp hq
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
  · exact absurd rfl hpq
  · exact ⟨n, Or.inl rfl⟩
  · exact ⟨n, Or.inr rfl⟩
  · exact absurd rfl hpq

theorem eq_of_mem_mem {k l : ℕ} (ha : L.Mem (L.edge k).1 (.inr l))
    (hb : L.Mem (L.edge k).2 (.inr l)) : k = l := by
  apply L.simple
  have h1 := L.ne k
  have h2 := L.ne l
  simp only [mem_inr] at ha hb
  ext x
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

theorem cov_hhh {i j n : ℕ} (h : L.Cov (.inl i) (.inl j) (.inl n)) (hin : i ≠ n)
    (hjn : j ≠ n) : False := by
  rcases (h n).2.2 rfl with h | h
  · exact hin (h : n = i).symm
  · exact hjn (h : n = j).symm

theorem isTriple_of_cov_hhk {i j k : ℕ} (h : L.Cov (.inl i) (.inl j) (.inr k)) :
    L.IsTriple (.inl i) (.inl j) (.inr k) := by
  have h1 : (L.edge k).1 = i ∨ (L.edge k).1 = j := (h _).2.2 (Or.inl rfl)
  have h2 : (L.edge k).2 = i ∨ (L.edge k).2 = j := (h _).2.2 (Or.inr rfl)
  have hne := L.ne k
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact absurd (h1.trans h2.symm) hne
  · exact ⟨k, i, j, Prod.ext h1 h2, rfl⟩
  · exact ⟨k, j, i, Prod.ext h1 h2, Set.insert_comm _ _ _⟩
  · exact absurd (h1.trans h2.symm) hne

theorem cov_hkk {i k l : ℕ} (h : L.Cov (.inl i) (.inr k) (.inr l)) (hkl : k ≠ l) : False := by
  have hi : i = (L.edge k).1 ∨ i = (L.edge k).2 ∨ i = (L.edge l).1 ∨ i = (L.edge l).2 := by
    have := (h i).1 rfl; simp only [mem_inr] at this; tauto
  have ha := (h (L.edge k).1).2.1 (Or.inl rfl)
  have hb := (h (L.edge k).2).2.1 (Or.inr rfl)
  have hc := (h (L.edge l).1).2.2 (Or.inl rfl)
  have hd := (h (L.edge l).2).2.2 (Or.inr rfl)
  simp only [mem_inl, mem_inr] at ha hb hc hd
  have h1 := L.ne k
  have h2 := L.ne l
  have key : ((L.edge k).1 = (L.edge l).1 ∨ (L.edge k).1 = (L.edge l).2) ∧
      ((L.edge k).2 = (L.edge l).1 ∨ (L.edge k).2 = (L.edge l).2) := by omega
  exact hkl (L.eq_of_mem_mem key.1 key.2)

theorem cov_kkk_aux {k l n x : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (ha : L.Mem (L.edge k).1 (.inr l)) (hx : L.Mem x (.inr l)) (hxa : x ≠ (L.edge k).1) :
    False := by
  have hbl : ¬ L.Mem (L.edge k).2 (.inr l) := fun hb => hkl (L.eq_of_mem_mem ha hb)
  have hbn : L.Mem (L.edge k).2 (.inr n) := ((h _).1 (Or.inr rfl)).resolve_left hbl
  have hbx : (L.edge k).2 ≠ x := fun e => hbl (e ▸ hx)
  have hxn : L.Mem x (.inr n) := by
    refine ((h x).2.1 hx).resolve_left ?_
    simp only [mem_inr]
    omega
  exact L.trifree _ _ x (L.adj_of_mem (L.ne k) (Or.inl rfl) (Or.inr rfl))
    (L.adj_of_mem hbx hbn hxn) (L.adj_of_mem (Ne.symm hxa) ha hx)

theorem cov_kkk_aux' {k l n : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (ha : L.Mem (L.edge k).1 (.inr l)) : False := by
  have hl := L.ne l
  rcases ha' : ha with e | e
  · exact L.cov_kkk_aux h hkl ha (x := (L.edge l).2) (Or.inr rfl) (by rw [e]; exact Ne.symm hl)
  · exact L.cov_kkk_aux h hkl ha (x := (L.edge l).1) (Or.inl rfl) (by rw [e]; exact hl)

theorem cov_kkk {k l n : ℕ} (h : L.Cov (.inr k) (.inr l) (.inr n)) (hkl : k ≠ l)
    (hkn : k ≠ n) : False := by
  rcases (h _).1 (Or.inl rfl) with ha | ha
  · exact L.cov_kkk_aux' h hkl ha
  · exact L.cov_kkk_aux' h.swap23 hkn ha

theorem sub_of_isTriple {X Y Z : ℕ ⊕ ℕ} (hXY : X ≠ Y) (hXZ : X ≠ Z) (hYZ : Y ≠ Z)
    (h : L.IsTriple X Y Z) : L.Sub X Y Z := by
  obtain ⟨k, i, j, he, hs⟩ := h
  have hmem : ∀ W ∈ ({X, Y, Z} : Set (ℕ ⊕ ℕ)), W = .inl i ∨ W = .inl j ∨ W = .inr k := by
    intro W hW
    rw [hs] at hW
    simpa only [Set.mem_insert_iff, Set.mem_singleton_iff] using hW
  have hX := hmem X (by simp)
  have hY := hmem Y (by simp)
  have hZ := hmem Z (by simp)
  have hk : ∀ v : ℕ → A, L.ell (.inr k) v = v i + L.lab k (v j) := by
    intro v; simp [he]
  rcases hX with rfl | rfl | rfl <;> rcases hY with rfl | rfl | rfl <;>
    rcases hZ with rfl | rfl | rfl <;>
    first
    | exact absurd rfl ‹_›
    | (intro v h1 h2; simp only [hk, ell_inl] at h1 h2 ⊢; simp_all)

/-- Lemma 2.4: the triple hypergraph. (The statement does not need `[TopologicalSpace A]`.) -/
theorem sub_iff_isTriple [Nontrivial A] (X Y Z : ℕ ⊕ ℕ) (hXY : X ≠ Y) (hXZ : X ≠ Z)
    (hYZ : Y ≠ Z) : L.Sub X Y Z ↔ L.IsTriple X Y Z := by
  refine ⟨fun h => ?_, L.sub_of_isTriple hXY hXZ hYZ⟩
  have hc := L.cov_of_sub h hXZ hYZ
  rcases X with i | k <;> rcases Y with j | l <;> rcases Z with n | o <;>
    simp only [ne_eq, reduceCtorEq, not_false_eq_true, Sum.inl.injEq, Sum.inr.injEq]
      at hXY hXZ hYZ
  · exact (L.cov_hhh hc hXZ hYZ).elim
  · exact L.isTriple_of_cov_hhk hc
  · exact (L.isTriple_of_cov_hhk hc.swap23).swap23
  · exact (L.cov_hkk hc hYZ).elim
  · exact ((L.isTriple_of_cov_hhk hc.swap12.swap23).swap23).swap12
  · exact (L.cov_hkk hc.swap12 hXZ).elim
  · exact (L.cov_hkk hc.swap23.swap12 hXY).elim
  · exact (L.cov_kkk hc hXY hXZ).elim

end LGraph

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
