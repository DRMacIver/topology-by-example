/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Topology.Piecewise
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DowTwo.lean
section _Consolidated_001

/-!
# The obstruction to a winning dense-selection strategy on a countable space

After any finite history, the range of possible replies by TWO contains a
nonempty open set. Otherwise ONE can offer its dense complement. Keep one
history for each attainable finite sequence of replies. The resulting open
sets must form a countable π-base if TWO wins.

This is the countable-space case of Scheepers' criterion for TWO. The
finite history argument concerns only legal dense offers.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open Opit2Ch01To17

variable {X : Type} [TopologicalSpace X]

private abbrev Offer (X : Type) [TopologicalSpace X] := {A : Set X // Dense A}

private def answer (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X)
    {n : ℕ} (p : Fin n → Offer X) (D : Offer X) : X :=
  τ n (fun i ↦ (Fin.snoc (α := fun _ ↦ Offer X) p D i).val)

-- Store one legal history for each attainable string of replies.
private noncomputable def offers [Nonempty (Offer X)]
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X) :
    (n : ℕ) → (Fin n → X) → Fin n → Offer X
  | 0, _ => Fin.elim0
  | n + 1, h =>
    let p := offers τ n (fun i ↦ h i.castSucc)
    Fin.snoc p (Function.invFun (answer τ p) (h (Fin.last n)))

private def follow (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i ↦ follow m i.val)
termination_by n
decreasing_by exact i.isLt

/-- A countable space of uncountable π-weight admits no winning strategy for TWO. -/
public theorem no_two (X : Type) [TopologicalSpace X] [Countable X]
    (h : ℵ₀ < topPiWeight X) : ¬ TwoWinsG1 {D : Set X | Dense D} {D : Set X | Dense D} := by
  classical
  rintro ⟨τ, hτ⟩
  let : Nonempty (Offer X) := ⟨⟨univ, dense_univ⟩⟩
  have legal (n : ℕ) (p : Fin (n + 1) → Offer X) :
      τ n (fun i ↦ (p i).val) ∈ (p (Fin.last n)).val := by
    let d (k : ℕ) : Offer X := if h : k < n + 1 then p ⟨k, h⟩ else ⟨univ, dense_univ⟩
    have hd (i : Fin (n + 1)) : d i.val = p i := by simp only [d, dite_eq_left i.isLt]
    have he : (fun i : Fin (n + 1) ↦ (d i.val).val) = fun i ↦ (p i).val :=
      funext fun i ↦ congrArg Subtype.val (hd i)
    have ht := (hτ (fun k ↦ (d k).val) (fun k ↦ (d k).property)).1 n
    change τ n (fun i ↦ (d i.val).val) ∈ (d n).val at ht
    rw [he, show d n = p (Fin.last n) from hd (Fin.last n)] at ht
    exact ht
  have nonempty {n : ℕ} (p : Fin n → Offer X) : (interior (range (answer τ p))).Nonempty := by
    by_contra hn
    have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp hn)
    let D : Offer X := ⟨_, hc⟩
    let q : Fin (n + 1) → Offer X := Fin.snoc p D
    have hq : q (Fin.last n) = D := Fin.snoc_last _ _
    have ht := legal n q
    rw [hq] at ht
    exact ht (mem_range_self D)
  let P := range (fun s : Σ n : ℕ, Fin n → X ↦ interior (range (answer τ (offers τ s.1 s.2))))
  have hP : ∀ W ∈ P, IsOpen W ∧ W.Nonempty := by
    rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_interior, nonempty _⟩
  apply h.not_ge
  refine le_trans (b := #P) (csInf_le' ⟨P, hP, ?_, rfl⟩) (countable_range _).le_aleph0
  intro V ho hv
  by_contra hmiss
  have pick (n : ℕ) (s : Fin n → X) : ∃ x ∈ range (answer τ (offers τ n s)), x ∉ V := by
    have hns : ¬ interior (range (answer τ (offers τ n s))) ⊆ V :=
      fun hs ↦ hmiss ⟨_, ⟨⟨n, s⟩, rfl⟩, hs⟩
    obtain ⟨x, hx, hxV⟩ := Set.not_subset.mp hns
    exact ⟨x, interior_subset hx, hxV⟩
  let m (n : ℕ) (s : Fin n → X) := (pick n s).choose
  let x := follow m
  let p (n : ℕ) := offers τ n (fun i ↦ x i.val)
  have hx (n : ℕ) : x n ∈ range (answer τ (p n)) ∧ x n ∉ V := by
    have he : x n = m n (fun i ↦ x i.val) := by
      unfold x
      rw [follow]
    rw [he]
    exact (pick n (fun i ↦ x i.val)).choose_spec
  let A (n : ℕ) := Function.invFun (answer τ (p n)) (x n)
  have step (n : ℕ) : p (n + 1) = Fin.snoc (p n) (A n) := by
    unfold p
    rw [offers]
    rfl
  have hp (n : ℕ) : p n = fun i ↦ A i.val := by
    induction n with
    | zero => exact funext fun i ↦ Fin.elim0 i
    | succ n ih =>
      rw [step, ih]
      exact Fin.snoc_init_self (fun i : Fin (n + 1) ↦ A i.val)
  have he : (fun n ↦ τ n (fun i : Fin (n + 1) ↦ (A i.val).val)) = x := by
    funext n
    have eq : answer τ (p n) (A n) = x n :=
      Function.invFun_eq (f := answer τ (p n)) (b := x n) (hx n).1
    unfold answer at eq
    rw [← step n, hp] at eq
    exact eq
  have hd : Dense (range (fun n ↦ τ n (fun i : Fin (n + 1) ↦ (A i.val).val))) :=
    (hτ (fun n ↦ (A n).val) (fun n ↦ (A n).property)).2
  rw [he] at hd
  obtain ⟨_, hV, n, rfl⟩ := hd.inter_open_nonempty V ho hv
  exact (hx n).2 hV

end TopologyByExample.OpenProblems.Solutions.DowGame

end _Consolidated_001

-- Source: TbeOp1611.lean
section _Consolidated_002

/-!
# TBE-OP-1611: No coarsest Hausdorff topology making a given weak selection continuous

We disprove `Opit2Ch01To17.GutevNoguraCoarsestTopologyForWeakSelection`
(Gutev–Nogura, Open Problems in Topology II, Ch. 17, Question 7, p. 164): there exist an infinite
Hausdorff space `(X, t)` and a continuous weak selection `f : X × X → X` admitting no coarsest
Hausdorff topology `t*` making `f` continuous.

## Counterexample

Take `X = {a, b} ⊔ {c n | n : ℕ} ⊔ {d n | n : ℕ}` with the discrete topology `t = ⊥`, and define
`f(x, y) = if R x y then x else y` from the strict tournament `R` where `a` beats everything else,
everything else beats `b`, `c n` decreases (`R (c n) (c k) ↔ k < n`), `d m` increases
(`R (d k) (d m) ↔ k < m`), and between `c` and `d` there is a diagonal twist:
`R (c n) (d m) ↔ n ≠ m` and `R (d m) (c n) ↔ m = n`.

Both Hausdorff topologies `t₁` (`c n → a`, all other points isolated) and `t₂` (`d m → b`, all
other points isolated) make `f` continuous. Any Hausdorff topology `t*` coarser than both `t₁` and
`t₂` forces `c n → a` and `d n → b` in `t*`, contradicting `t*`-continuity of `f` at `(a, b)`
since `f(c n, d n) = d n` while `f(a, b) = a`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1611

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology Filter

/-- Countably infinite ground set `{a, b} ⊔ {c n} ⊔ {d n}` for the counterexample. -/
inductive Pt : Type
  | a
  | b
  | c (n : ℕ)
  | d (n : ℕ)
  deriving DecidableEq

instance : Infinite Pt :=
  Infinite.of_injective Pt.c fun _ _ h ↦ Pt.c.inj h

/-- Strict tournament relation with a diagonal twist between `c n` and `d m`. -/
def rel : Pt → Pt → Bool
  | .a, .a => false
  | .a, _ => true
  | .b, _ => false
  | .c _, .a => false
  | .c _, .b => true
  | .c n, .c k => decide (k < n)
  | .c n, .d m => decide (n ≠ m)
  | .d _, .a => false
  | .d _, .b => true
  | .d m, .c n => decide (m = n)
  | .d k, .d m => decide (k < m)

/-- The symmetric weak selection induced by `rel`. -/
def sel (p : Pt × Pt) : Pt :=
  if rel p.1 p.2 then p.1 else p.2

lemma sel_comm (x y : Pt) : sel (x, y) = sel (y, x) := by
  cases x <;> cases y <;> simp only [sel, rel, Bool.false_eq_true, ↓reduceIte,
    decide_eq_true_eq]
  · rename_i n k
    split_ifs <;> try rfl
    · omega
    · congr 1; omega
  · rename_i n m
    split_ifs <;> simp_all [eq_comm]
  · rename_i m n
    split_ifs <;> simp_all [eq_comm]
  · rename_i k m
    split_ifs <;> try rfl
    · omega
    · congr 1; omega

lemma sel_mem (x y : Pt) : sel (x, y) = x ∨ sel (x, y) = y := by
  unfold sel
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Hausdorff topology `t₁` on `Pt` in which `c n → a` and every point `≠ a` is isolated. -/
@[instance_reducible]
def t1 : TopologicalSpace Pt where
  IsOpen U := Pt.a ∈ U → {n : ℕ | Pt.c n ∉ U}.Finite
  isOpen_univ _ := by simp only [mem_univ, not_true_eq_false, ofPred_false, finite_empty]
  isOpen_inter U V hU hV hmem := by
    have hsub : {n : ℕ | Pt.c n ∉ U ∩ V} ⊆ {n : ℕ | Pt.c n ∉ U} ∪ {n : ℕ | Pt.c n ∉ V} := by
      intro n hn
      by_cases h1 : Pt.c n ∈ U
      · exact Or.inr fun h2 ↦ hn ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hU hmem.1).union (hV hmem.2)).subset hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp hmem
    refine (hS U hUS haU).subset fun n hn hU ↦ hn (mem_sUnion.mpr ⟨U, hUS, hU⟩)

lemma isOpen_t1_singleton_of_ne_a {x : Pt} (hx : x ≠ Pt.a) : @IsOpen Pt t1 {x} :=
  fun ha ↦ False.elim (hx (mem_singleton_iff.mp ha).symm)

lemma isOpen_t1_tail (N : ℕ) : @IsOpen Pt t1 ({Pt.a} ∪ {x : Pt | ∃ n, N < n ∧ x = Pt.c n}) := by
  intro _
  refine (finite_le_nat N).subset fun n hn ↦ ?_
  by_contra hgt
  exact hn (Or.inr ⟨n, not_le.mp hgt, rfl⟩)

lemma t1_sep_a {y : Pt} (hy : y ≠ Pt.a) :
    ∃ U V : Set Pt, @IsOpen Pt t1 U ∧ @IsOpen Pt t1 V ∧ Pt.a ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | a => exact False.elim (hy rfl)
  | b =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, 0 < n ∧ z = Pt.c n}, {Pt.b},
      isOpen_t1_tail 0, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, _, rfl⟩) hz <;> cases hz
  | c k =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, k < n ∧ z = Pt.c n}, {Pt.c k},
      isOpen_t1_tail k, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, hn, rfl⟩) hz
    · cases hz
    · exact Nat.ne_of_gt hn (Pt.c.inj (mem_singleton_iff.mp hz))
  | d m =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, 0 < n ∧ z = Pt.c n}, {Pt.d m},
      isOpen_t1_tail 0, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, _, rfl⟩) hz <;> cases hz

lemma t2Space_t1 : @T2Space Pt t1 := by
  let : TopologicalSpace Pt := t1
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x = Pt.a
  · subst hx; exact t1_sep_a hxy.symm
  · by_cases hy : y = Pt.a
    · subst hy
      obtain ⟨U, V, hUo, hVo, haU, hxV, hdisj⟩ := t1_sep_a hx
      exact ⟨V, U, hVo, hUo, hxV, haU, hdisj.symm⟩
    · exact ⟨{x}, {y}, isOpen_t1_singleton_of_ne_a hx, isOpen_t1_singleton_of_ne_a hy,
        rfl, rfl, disjoint_singleton.mpr hxy⟩

/-- Helper for `t₁`-continuity at `(a, y)` when `y ≠ a`. -/
lemma continuousAt_t1_a_left {y : Pt} (hy : y ≠ Pt.a) :
    @ContinuousAt (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t1 t1) t1 sel (Pt.a, y) := by
  let : TopologicalSpace Pt := t1
  have hfa : sel (Pt.a, y) = Pt.a := by cases y <;> simp [sel, rel] at *
  rw [continuousAt_def, hfa]
  intro U hU
  obtain ⟨W, hWsub, hWo, haW⟩ := mem_nhds_iff.mp hU
  let k : ℕ := match y with
    | .a => 0
    | .b => 0
    | .c n => n
    | .d m => m
  let T : Set Pt := {Pt.a} ∪ {z : Pt | ∃ n, k < n ∧ z = Pt.c n}
  have hVo : IsOpen (W ∩ T) := hWo.inter (isOpen_t1_tail k)
  have hmem : (Pt.a, y) ∈ (W ∩ T) ×ˢ ({y} : Set Pt) := ⟨⟨haW, Or.inl rfl⟩, rfl⟩
  refine mem_of_superset ((hVo.prod (isOpen_t1_singleton_of_ne_a hy)).mem_nhds hmem) ?_
  rintro ⟨u, v⟩ ⟨⟨huW, huT⟩, hv⟩
  change v = y at hv
  subst hv
  change sel (u, v) ∈ U
  rcases huT with rfl | ⟨n, hn, rfl⟩
  · exact hWsub (hfa.symm ▸ huW)
  · have hsel : sel (Pt.c n, v) = Pt.c n := by
      cases v with
      | a => exact False.elim (hy rfl)
      | b => rfl
      | c j => simp [sel, rel, k] at hn ⊢; omega
      | d m => simp [sel, rel, k] at hn ⊢; omega
    exact hWsub (hsel.symm ▸ huW)

lemma continuous_t1_sel :
    @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t1 t1) t1 sel := by
  let : TopologicalSpace Pt := t1
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  by_cases hx : x = Pt.a
  · subst hx
    by_cases hy : y = Pt.a
    · subst hy
      rw [continuousAt_def]
      intro U hU
      have hfa : sel (Pt.a, Pt.a) = Pt.a := rfl
      rw [hfa] at hU
      obtain ⟨W, hWsub, hWo, haW⟩ := mem_nhds_iff.mp hU
      refine mem_of_superset ((hWo.prod hWo).mem_nhds ⟨haW, haW⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change sel (u, v) ∈ U
      rcases sel_mem u v with h | h
      · rw [h]; exact hWsub hu
      · rw [h]; exact hWsub hv
    · exact continuousAt_t1_a_left hy
  · by_cases hy : y = Pt.a
    · subst hy
      have hswap : sel = sel ∘ Prod.swap := by
        funext ⟨u, v⟩; exact sel_comm u v
      rw [hswap]
      exact ContinuousAt.comp (g := sel) (f := Prod.swap)
        (continuousAt_t1_a_left hx) continuous_swap.continuousAt
    · rw [continuousAt_def]
      intro U hU
      have ho : IsOpen ({x} ×ˢ {y} : Set (Pt × Pt)) :=
        (isOpen_t1_singleton_of_ne_a hx).prod (isOpen_t1_singleton_of_ne_a hy)
      refine mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change u = x at hu
      change v = y at hv
      subst hu; subst hv
      change sel (u, v) ∈ U
      exact mem_of_mem_nhds hU

/-- Hausdorff topology `t₂` on `Pt` in which `d m → b` and every point `≠ b` is isolated. -/
@[instance_reducible]
def t2 : TopologicalSpace Pt where
  IsOpen V := Pt.b ∈ V → {m : ℕ | Pt.d m ∉ V}.Finite
  isOpen_univ _ := by simp only [mem_univ, not_true_eq_false, ofPred_false, finite_empty]
  isOpen_inter U V hU hV hmem := by
    have hsub : {m : ℕ | Pt.d m ∉ U ∩ V} ⊆ {m : ℕ | Pt.d m ∉ U} ∪ {m : ℕ | Pt.d m ∉ V} := by
      intro m hm
      by_cases h1 : Pt.d m ∈ U
      · exact Or.inr fun h2 ↦ hm ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hU hmem.1).union (hV hmem.2)).subset hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hbU⟩ := mem_sUnion.mp hmem
    refine (hS U hUS hbU).subset fun m hm hU ↦ hm (mem_sUnion.mpr ⟨U, hUS, hU⟩)

lemma isOpen_t2_singleton_of_ne_b {x : Pt} (hx : x ≠ Pt.b) : @IsOpen Pt t2 {x} :=
  fun hb ↦ False.elim (hx (mem_singleton_iff.mp hb).symm)

lemma isOpen_t2_tail (N : ℕ) : @IsOpen Pt t2 ({Pt.b} ∪ {x : Pt | ∃ m, N < m ∧ x = Pt.d m}) := by
  intro _
  refine (finite_le_nat N).subset fun m hm ↦ ?_
  by_contra hgt
  exact hm (Or.inr ⟨m, not_le.mp hgt, rfl⟩)

lemma t2_sep_b {y : Pt} (hy : y ≠ Pt.b) :
    ∃ U V : Set Pt, @IsOpen Pt t2 U ∧ @IsOpen Pt t2 V ∧ Pt.b ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | b => exact False.elim (hy rfl)
  | a =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, 0 < m ∧ z = Pt.d m}, {Pt.a},
      isOpen_t2_tail 0, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, _, rfl⟩) hz <;> cases hz
  | c n =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, 0 < m ∧ z = Pt.d m}, {Pt.c n},
      isOpen_t2_tail 0, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, _, rfl⟩) hz <;> cases hz
  | d k =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, k < m ∧ z = Pt.d m}, {Pt.d k},
      isOpen_t2_tail k, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, hm, rfl⟩) hz
    · cases hz
    · exact Nat.ne_of_gt hm (Pt.d.inj (mem_singleton_iff.mp hz))

lemma t2Space_t2 : @T2Space Pt t2 := by
  let : TopologicalSpace Pt := t2
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x = Pt.b
  · subst hx; exact t2_sep_b hxy.symm
  · by_cases hy : y = Pt.b
    · subst hy
      obtain ⟨U, V, hUo, hVo, hbU, hxV, hdisj⟩ := t2_sep_b hx
      exact ⟨V, U, hVo, hUo, hxV, hbU, hdisj.symm⟩
    · exact ⟨{x}, {y}, isOpen_t2_singleton_of_ne_b hx, isOpen_t2_singleton_of_ne_b hy,
        rfl, rfl, disjoint_singleton.mpr hxy⟩

/-- Helper for `t₂`-continuity at `(x, b)` when `x ≠ b`. -/
lemma continuousAt_t2_b_right {x : Pt} (hx : x ≠ Pt.b) :
    @ContinuousAt (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t2 t2) t2 sel (x, Pt.b) := by
  let : TopologicalSpace Pt := t2
  have hfx : sel (x, Pt.b) = x := by cases x <;> simp [sel, rel] at *
  rw [continuousAt_def, hfx]
  intro U hU
  have hxU : x ∈ U := mem_of_mem_nhds hU
  let k : ℕ := match x with
    | .a => 0
    | .b => 0
    | .c n => n
    | .d j => j
  let T : Set Pt := {Pt.b} ∪ {z : Pt | ∃ m, k < m ∧ z = Pt.d m}
  have ho : IsOpen (({x} : Set Pt) ×ˢ T) :=
    (isOpen_t2_singleton_of_ne_b hx).prod (isOpen_t2_tail k)
  refine mem_of_superset (ho.mem_nhds ⟨rfl, Or.inl rfl⟩) ?_
  rintro ⟨u, v⟩ ⟨hu, hvT⟩
  change u = x at hu
  subst hu
  change sel (u, v) ∈ U
  rcases hvT with rfl | ⟨m, hm, rfl⟩
  · exact hfx.symm ▸ hxU
  · have hsel : sel (u, Pt.d m) = u := by
      cases u with
      | a => rfl
      | b => exact False.elim (hx rfl)
      | c n => simp [sel, rel, k] at hm ⊢; omega
      | d j => simp [sel, rel, k] at hm ⊢; omega
    exact hsel.symm ▸ hxU

lemma continuous_t2_sel :
    @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t2 t2) t2 sel := by
  let : TopologicalSpace Pt := t2
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  by_cases hy : y = Pt.b
  · subst hy
    by_cases hx : x = Pt.b
    · subst hx
      rw [continuousAt_def]
      intro U hU
      have hfb : sel (Pt.b, Pt.b) = Pt.b := rfl
      rw [hfb] at hU
      obtain ⟨W, hWsub, hWo, hbW⟩ := mem_nhds_iff.mp hU
      refine mem_of_superset ((hWo.prod hWo).mem_nhds ⟨hbW, hbW⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change sel (u, v) ∈ U
      rcases sel_mem u v with h | h
      · rw [h]; exact hWsub hu
      · rw [h]; exact hWsub hv
    · exact continuousAt_t2_b_right hx
  · by_cases hx : x = Pt.b
    · subst hx
      have hswap : sel = sel ∘ Prod.swap := by
        funext ⟨u, v⟩; exact sel_comm u v
      rw [hswap]
      exact ContinuousAt.comp (g := sel) (f := Prod.swap)
        (continuousAt_t2_b_right hy) continuous_swap.continuousAt
    · rw [continuousAt_def]
      intro U hU
      have ho : IsOpen ({x} ×ˢ {y} : Set (Pt × Pt)) :=
        (isOpen_t2_singleton_of_ne_b hx).prod (isOpen_t2_singleton_of_ne_b hy)
      refine mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change u = x at hu
      change v = y at hv
      subst hu; subst hv
      change sel (u, v) ∈ U
      exact mem_of_mem_nhds hU

/-- **TBE-OP-1611** is false: `(Pt, ⊥, sel)` admits no coarsest Hausdorff topology making `sel`
continuous. -/
theorem disproved : ¬ Opit2Ch01To17.GutevNoguraCoarsestTopologyForWeakSelection := by
  intro h
  have hdisc_t2 : @T2Space Pt ⊥ := by
    let : TopologicalSpace Pt := ⊥
    have : DiscreteTopology Pt := ⟨rfl⟩
    infer_instance
  have hdisc_cont :
      @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt ⊥ ⊥) ⊥ sel := by
    let : TopologicalSpace Pt := ⊥
    have : DiscreteTopology Pt := ⟨rfl⟩
    exact continuous_of_discreteTopology
  obtain ⟨tStar, htStar_t2, _, htStar_cont, htStar_max⟩ :=
    h Pt ⊥ sel inferInstance hdisc_t2 hdisc_cont sel_comm sel_mem
  have hle1 : t1 ≤ tStar := htStar_max t1 t2Space_t1 continuous_t1_sel
  have hle2 : t2 ≤ tStar := htStar_max t2 t2Space_t2 continuous_t2_sel
  let : TopologicalSpace Pt := tStar
  have : T2Space Pt := htStar_t2
  obtain ⟨U₀, V₀, hU₀o, hV₀o, haU₀, hbV₀, hdisj⟩ :=
    t2_separation (show Pt.a ≠ Pt.b by rintro ⟨⟩)
  have hpre : IsOpen (sel ⁻¹' U₀) := hU₀o.preimage htStar_cont
  have hab_mem : (Pt.a, Pt.b) ∈ sel ⁻¹' U₀ := by simpa only [mem_preimage, sel, rel,
      ↓reduceIte] using haU₀
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUVsub⟩ := isOpen_prod_iff.mp hpre Pt.a Pt.b hab_mem
  have hU_t1 : @IsOpen Pt t1 U := hle1 U hUo
  have hV'_t2 : @IsOpen Pt t2 (V ∩ V₀) := hle2 (V ∩ V₀) (hVo.inter hV₀o)
  have hfin1 : {n : ℕ | Pt.c n ∉ U}.Finite := hU_t1 haU
  have hfin2 : {m : ℕ | Pt.d m ∉ V ∩ V₀}.Finite := hV'_t2 ⟨hbV, hbV₀⟩
  obtain ⟨N₁, hN₁⟩ := hfin1.bddAbove
  obtain ⟨N₂, hN₂⟩ := hfin2.bddAbove
  let n := max N₁ N₂ + 1
  have hcnU : Pt.c n ∈ U := by
    by_contra hnot
    have hle : n ≤ N₁ := hN₁ hnot
    omega
  have hdnV : Pt.d n ∈ V ∩ V₀ := by
    by_contra hnot
    have hle : n ≤ N₂ := hN₂ hnot
    omega
  have hsel_mem : sel (Pt.c n, Pt.d n) ∈ U₀ := hUVsub ⟨hcnU, hdnV.1⟩
  have hsel_eq : sel (Pt.c n, Pt.d n) = Pt.d n := by simp only [sel, rel, ne_eq, not_true_eq_false,
      decide_false, Bool.false_eq_true, ↓reduceIte]
  rw [hsel_eq] at hsel_mem
  exact Set.disjoint_left.mp hdisj hsel_mem hdnV.2

end TopologyByExample.OpenProblems.Solutions.TbeOp1611

end
end _Consolidated_002

-- Source: TbeOp1815.lean
section _Consolidated_003

/-!
# Resolution of TBE-OP-1815

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal Topology Filter TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1815

abbrev I := unitInterval

instance : Fact ((0:ℝ) ≤ 1) := ⟨zero_le_one⟩

abbrev X : Type := Lex (ℕ → I)

instance : TopologicalSpace X := Preorder.topology X
instance : OrderTopology X := ⟨rfl⟩

theorem lt_iff {x y : X} : x < y ↔ ∃ i, (∀ j < i, x j = y j) ∧ x i < y i := Iff.rfl

/-- The point `(s 0, …, s (n-1), c, t 0, t 1, …)`. -/
def pref (s : ℕ → I) (n : ℕ) (c : I) (t : ℕ → I) : X :=
  toLex fun i => if i < n then s i else if i = n then c else t (i - n - 1)

variable {s : ℕ → I} {n i : ℕ} {c : I} {t : ℕ → I}

theorem pref_lt_apply (h : i < n) : pref s n c t i = s i := by simp only [pref, Pi.toLex_apply, h,
    ↓reduceIte]
theorem pref_n : pref s n c t n = c := by simp only [pref, Pi.toLex_apply, lt_self_iff_false,
    ↓reduceIte]
theorem pref_gt (h : n < i) : pref s n c t i = t (i - n - 1) := by
  simp only [pref, Pi.toLex_apply, not_lt.2 h.le, ↓reduceIte, h.ne']

theorem lt_pref {a : X} (hs : ∀ i < n, s i = a i) (hc : a n < c) : a < pref s n c t :=
  lt_iff.2 ⟨n, fun i hi => by rw [pref_lt_apply hi, hs i hi], by rw [pref_n]; exact hc⟩

theorem pref_lt {b : X} (hs : ∀ i < n, s i = b i) (hc : c < b n) : pref s n c t < b :=
  lt_iff.2 ⟨n, fun i hi => by rw [pref_lt_apply hi, hs i hi], by rw [pref_n]; exact hc⟩

instance : Nontrivial X := ⟨⟨toLex (fun _ => 0), toLex (fun _ => 1), fun h => by
  have := congrArg (fun z : X => (z 0 : ℝ)) h
  simp only [Pi.toLex_apply, Icc.coe_zero, Icc.coe_one, zero_ne_one] at this⟩⟩

theorem exists_Ioo_subset {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ a b, a < b ∧ Ioo a b ⊆ U := by
  by_cases h : x = ⊤
  · subst h
    have hlt : (⊥ : X) < ⊤ := bot_lt_top
    obtain ⟨l, hl, hsub⟩ :=
      (mem_nhdsLE_iff_exists_Ioc_subset' hlt).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx))
    exact ⟨l, ⊤, hl, Ioo_subset_Ioc_self.trans hsub⟩
  · have hlt : x < ⊤ := lt_top_iff_ne_top.2 h
    obtain ⟨u, hu, hsub⟩ :=
      (mem_nhdsGE_iff_exists_Ico_subset' hlt).1 (mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hx))
    exact ⟨x, u, hu, Ioo_subset_Ico_self.trans hsub⟩

theorem crowded : IsCrowded X := by
  intro x hx
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset hx (mem_singleton x)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, had, hdc⟩ := exists_between hac
  have h1 := hsub ⟨hac, hcb⟩
  have h2 := hsub ⟨had, hdc.trans hcb⟩
  rw [mem_singleton_iff] at h1 h2
  exact lt_irrefl _ (h1 ▸ h2 ▸ hdc)

/-! ### A countable dense subset of the unit interval -/

noncomputable def Dset : Set I := (TopologicalSpace.exists_countable_dense I).choose
theorem Dset_countable : Dset.Countable := (TopologicalSpace.exists_countable_dense I).choose_spec.1
theorem Dset_dense : Dense Dset := (TopologicalSpace.exists_countable_dense I).choose_spec.2

instance : Countable Dset := Dset_countable.to_subtype

/-! ### First countability -/

instance nhdsGE_cg (x : X) : (𝓝[≥] x).IsCountablyGenerated := by
  by_cases h : x = ⊤
  · subst h; rw [Ici_top, nhdsWithin_singleton]; infer_instance
  · have hlt : x < ⊤ := lt_top_iff_ne_top.2 h
    have hb' : (𝓝[≥] x).HasBasis (fun k : ℕ × Dset => x < pref x k.1 k.2 0)
        (fun k => Ico x (pref x k.1 k.2 0)) := by
      refine (nhdsGE_basis_of_exists_gt ⟨⊤, hlt⟩).to_hasBasis (fun u hu => ?_)
        (fun k hk => ⟨_, hk, subset_rfl⟩)
      obtain ⟨j, hj, hju⟩ := lt_iff.1 hu
      obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hju
      exact ⟨(j, ⟨q, hq⟩), lt_pref (fun i _ => rfl) hqI.1,
        Ico_subset_Ico_right (pref_lt (fun i hi => hj i hi) hqI.2).le⟩
    exact hb'.isCountablyGenerated

instance nhdsLE_cg (x : X) : (𝓝[≤] x).IsCountablyGenerated := by
  by_cases h : x = ⊥
  · subst h; rw [Iic_bot, nhdsWithin_singleton]; infer_instance
  · have hlt : ⊥ < x := bot_lt_iff_ne_bot.2 h
    have hb' : (𝓝[≤] x).HasBasis (fun k : ℕ × Dset => pref x k.1 k.2 1 < x)
        (fun k => Ioc (pref x k.1 k.2 1) x) := by
      refine (nhdsLE_basis_of_exists_lt ⟨⊥, hlt⟩).to_hasBasis (fun u hu => ?_)
        (fun k hk => ⟨_, hk, subset_rfl⟩)
      obtain ⟨j, hj, hju⟩ := lt_iff.1 hu
      obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hju
      exact ⟨(j, ⟨q, hq⟩), pref_lt (fun i _ => rfl) hqI.2,
        Ioc_subset_Ioc_left (lt_pref (fun i hi => (hj i hi).symm) hqI.1).le⟩
    exact hb'.isCountablyGenerated

instance : FirstCountableTopology X :=
  ⟨fun x => by rw [← nhdsLE_sup_nhdsGE]; infer_instance⟩

/-! ### Cells -/

abbrev V : Type := ℕ → (Dsetᶜ : Set I)

abbrev K : Type := {k : ℕ × (ℕ → I) × Dset // ∀ i, k.1 ≤ i → k.2.1 i = 0}

def p (k : K) (v : V) : X := pref k.val.2.1 k.val.1 k.val.2.2 (fun i => (v i : I))

theorem p_inj {k k' : K} {v v' : V} (h : p k v = p k' v') : k = k' ∧ v = v' := by
  obtain ⟨⟨n, s, q⟩, hk⟩ := k
  obtain ⟨⟨n', s', q'⟩, hk'⟩ := k'
  have key : ∀ i, pref s n q (fun i => (v i : I)) i = pref s' n' q' (fun i => (v' i : I)) i :=
    fun i => congrArg (fun z : X => z i) h
  have hn : n = n' := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have := key n'
      rw [pref_gt hlt, pref_n] at this
      exact (v (n' - n - 1)).property (this ▸ q'.property)
    · have := key n
      rw [pref_gt hlt, pref_n] at this
      exact (v' (n - n' - 1)).property (this ▸ q.property)
  subst hn
  have hs : s = s' := funext fun i => by
    rcases lt_or_ge i n with hi | hi
    · have := key i; rwa [pref_lt_apply hi, pref_lt_apply hi] at this
    · exact (hk i hi).trans (hk' i hi).symm
  have hq : q = q' := Subtype.ext (by have := key n; rwa [pref_n, pref_n] at this)
  have hv : v = v' := funext fun m => Subtype.ext (by
    have := key (n + 1 + m)
    rwa [pref_gt (by omega), pref_gt (by omega), show n + 1 + m - n - 1 = m by omega] at this)
  subst hs hq hv
  exact ⟨rfl, rfl⟩

theorem cell {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : ∃ k : K, ∀ v, p k v ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset hU hx
  obtain ⟨j, hj, hjl⟩ := lt_iff.1 hab
  obtain ⟨q, hq, hqI⟩ := Dset_dense.exists_between hjl
  refine ⟨⟨(j, fun i => if i < j then a i else 0, ⟨q, hq⟩), fun i hi => by simp [not_lt.2 hi]⟩,
    fun v => hsub ⟨lt_pref (fun i hi => by simp only [hi, ↓reduceIte]) hqI.1,
      pref_lt (fun i hi => by simp only [hi, ↓reduceIte, hj i hi]) hqI.2⟩⟩

/-! ### Small sets are nowhere dense -/

theorem nowhereDense_of_lt (A : Set X) (hA : #A < 𝔠) : IsNowhereDense A := by
  by_contra hne
  rw [IsNowhereDense, ← ne_eq, ne_empty_iff_nonempty] at hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, hsub⟩ := exists_Ioo_subset isOpen_interior hx
  obtain ⟨j, hj, hjl⟩ := lt_iff.1 hab
  have hmeet : ∀ c : Ioo (a j) (b j), ∃ y ∈ A,
      pref (ofLex a) j c (fun _ => 0) < y ∧ y < pref (ofLex a) j c (fun _ => 1) := by
    intro c
    have hlohi : pref (ofLex a) j c (fun _ => 0) < pref (ofLex a) j c (fun _ => 1) := by
      refine lt_iff.2 ⟨j + 1, fun i hi => ?_, ?_⟩
      · rcases lt_or_eq_of_le (Nat.lt_succ_iff.1 hi) with h | h
        · rw [pref_lt_apply h, pref_lt_apply h]
        · subst h; rw [pref_n, pref_n]
      · rw [pref_gt (by omega), pref_gt (by omega)]
        exact Subtype.mk_lt_mk.2 zero_lt_one
    obtain ⟨m, hm1, hm2⟩ := exists_between hlohi
    have hm : m ∈ closure A := interior_subset (hsub
      ⟨(lt_pref (fun _ _ => rfl) c.property.1).trans hm1,
        hm2.trans (pref_lt (fun i hi => hj i hi) c.property.2)⟩)
    obtain ⟨y, ⟨hy1, hy2⟩, hyA⟩ := mem_closure_iff.1 hm (Ioo _ _) isOpen_Ioo ⟨hm1, hm2⟩
    exact ⟨y, hyA, hy1, hy2⟩
  choose g hgA hg1 hg2 using hmeet
  have hmono : StrictMono g := by
    intro c c' hcc'
    have : pref (ofLex a) j c (fun _ => 1) < pref (ofLex a) j c' (fun _ => 0) :=
      lt_iff.2 ⟨j, fun i hi => by rw [pref_lt_apply hi, pref_lt_apply hi], by
        rw [pref_n, pref_n]; exact hcc'⟩
    exact (hg2 c).trans (this.trans (hg1 c'))
  have h1 : #(Ioo (a j) (b j)) ≤ #A :=
    mk_le_of_injective (f := fun c => (⟨g c, hgA c⟩ : A))
      (fun c c' h => hmono.injective (congrArg Subtype.val h))
  have hr : ((a j : I) : ℝ) < (b j : I) := hjl
  have h2 : 𝔠 ≤ #(Ioo (a j) (b j)) := by
    rw [← mk_Ioo_real hr]
    refine mk_le_of_injective (f := fun r : Ioo ((a j : I) : ℝ) (b j : I) =>
      (⟨⟨r.val, (a j).property.1.trans r.property.1.le, r.property.2.le.trans (b j).property.2⟩,
        show ((a j : I) : ℝ) < r.val from r.property.1,
        show r.val < ((b j : I) : ℝ) from r.property.2⟩ :
        Ioo (a j) (b j))) ?_
    intro r r' h
    exact Subtype.ext (congrArg (fun z : Ioo (a j) (b j) => ((z : I) : ℝ)) h)
  exact absurd (h2.trans h1) (not_le.2 hA)

/-! ### Cardinalities -/

theorem mk_I : #I = 𝔠 := mk_Icc_real zero_lt_one

theorem mk_T : #(Dsetᶜ : Set I) = 𝔠 := by
  have : Infinite I := infinite_iff.2 (mk_I ▸ aleph0_le_continuum)
  rw [mk_compl_of_infinite _ ?_, mk_I]
  rw [mk_I]
  exact (le_aleph0_iff_set_countable.2 Dset_countable).trans_lt aleph0_lt_continuum

theorem mk_arrow_nat {Y : Type} (h : #Y = 𝔠) : #(ℕ → Y) = 𝔠 := by
  rw [← power_def, h, mk_nat, continuum_power_aleph0]

theorem mk_X : #X = 𝔠 := mk_arrow_nat mk_I

theorem mk_V : #V = 𝔠 := mk_arrow_nat mk_T

/-! ### Many almost-everywhere-different functions -/

theorem exists_family (W : Type) [Infinite W] : ∃ F : Set (W → W), #W < #F ∧
    F.Pairwise (fun f g => #{w // f w = g w} < #W) := by
  classical
  obtain ⟨r, hr1, hr2⟩ := exists_rel_mk_fibers_lt W
  let S : Set (Set (W → W)) := {F | F.Pairwise (fun f g => #{w // f w = g w} < #W)}
  obtain ⟨M, hM⟩ := zorn_subset S (by
    intro c hcS hc
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    intro f hf g hg hfg
    obtain ⟨s, hs, hfs⟩ := hf
    obtain ⟨t, ht, hgt⟩ := hg
    rcases hc.total hs ht with h | h
    · exact hcS ht (h hfs) hgt hfg
    · exact hcS hs hfs (h hgt) hfg)
  refine ⟨M, ?_, hM.prop⟩
  by_contra hle
  push Not at hle
  obtain ⟨i⟩ : Nonempty (M ↪ W) := hle
  let h : W → (W → W) := fun w => if hw : ∃ m : M, i m = w then hw.choose.val else id
  have hrange : ∀ m ∈ M, ∃ w, h w = m := fun m hm => ⟨i ⟨m, hm⟩, by
    have hw : ∃ m' : M, i m' = i ⟨m, hm⟩ := ⟨_, rfl⟩
    simp only [h, dite_eq_left hw]
    exact congrArg Subtype.val (i.injective hw.choose_spec)⟩
  have hsmall : ∀ w : W, ((fun η => h η w) '' {η | r η w})ᶜ.Nonempty := by
    intro w
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have : #W ≤ #{η // r η w} := by
      rw [← mk_univ, ← hemp]; exact mk_image_le
    exact (hr2 w).not_ge this
  choose f0 hf0 using hsmall
  have hagree : ∀ η, #{w // f0 w = h η w} < #W := by
    intro η
    refine lt_of_le_of_lt ?_ (hr1 η)
    refine mk_le_of_injective
      (f := fun w => (⟨w.val, fun hr => hf0 w.val ⟨η, hr, w.property.symm⟩⟩ :
      {y // ¬ r η y})) ?_
    intro a b hab
    exact Subtype.ext (Subtype.mk.inj hab)
  have hnotin : f0 ∉ M := by
    intro hf
    obtain ⟨w, hw⟩ := hrange f0 hf
    have := hagree w
    rw [hw] at this
    have e : #{x // f0 x = f0 x} = #W := mk_congr (Equiv.subtypeUnivEquiv (fun x => rfl))
    exact this.ne e
  have hS : insert f0 M ∈ S := by
    refine hM.prop.insert fun g hg _ => ?_
    obtain ⟨w, rfl⟩ := hrange g hg
    refine ⟨hagree w, ?_⟩
    rw [mk_congr (Equiv.subtypeEquivRight (fun x => eq_comm) :
      {x // h w x = f0 x} ≃ {x // f0 x = h w x})]
    exact hagree w
  have := hM.eq_of_subset hS (subset_insert _ _)
  exact hnotin (by rw [this]; exact mem_insert _ _)

/-! ### Extraresolvability -/

theorem extra : IsExtraresolvable X := by
  have : Infinite V := infinite_iff.2 (mk_V ▸ aleph0_le_continuum)
  obtain ⟨F, hF, hpw⟩ := exists_family V
  have hT : (Dsetᶜ : Set I).Nonempty := by
    rw [← Set.nonempty_coe_sort, ← mk_ne_zero_iff, mk_T]; exact continuum_ne_zero
  obtain ⟨t0, ht0⟩ := hT
  let v0 : V := fun _ => ⟨t0, ht0⟩
  have hK : #K ≤ #V := by
    rw [mk_V, ← mk_X]
    exact mk_le_of_injective (f := fun k : K => p k v0) (fun k k' h => (p_inj h).1)
  obtain ⟨d⟩ : Nonempty (K ↪ V) := hK
  refine ⟨F, fun f => range (fun k : K => p k (f.val (d k))), ?_, ?_, univ, isOpen_univ,
    univ_nonempty, ?_⟩
  · intro f
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨k, hk⟩ := cell hU hne
    exact ⟨_, hk _, k, rfl⟩
  · intro f g hfg
    apply nowhereDense_of_lt
    have hsub : range (fun k : K => p k (f.val (d k))) ∩ range (fun k : K => p k (g.val (d k))) ⊆
        (fun k : K => p k (f.val (d k))) '' {k | f.val (d k) = g.val (d k)} := by
      rintro x ⟨⟨k, rfl⟩, ⟨k', hk'⟩⟩
      obtain ⟨hkk, hv⟩ := p_inj hk'
      subst hkk
      exact ⟨k', hv.symm, rfl⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_image_le.trans_lt ?_)
    rw [← mk_V]
    refine lt_of_le_of_lt ?_ (hpw f.property g.property (fun h => hfg (Subtype.ext h)))
    exact mk_le_of_injective (f := fun k : {k | f.val (d k) = g.val (d k)} =>
      (⟨d k.val, k.property⟩ : {w // f.val w = g.val w})) (fun a b h => Subtype.ext (d.injective
        (congrArg Subtype.val h)))
  · rw [mk_univ, mk_X, ← mk_V]; exact hF

/-- Verified resolution of TBE-OP-1815. -/
public theorem proved : AlasCompactFirstCountableExtraresolvableZfc :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, crowded, extra⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1815

end _Consolidated_003

-- Source: TbeOp1816.lean
section _Consolidated_004

/-!
# TBE-OP-1816: a countably metacompact weakly `θ`-refinable Tychonoff non-D-space under CH

Arhangel'skii's question (*Open Problems in Topology II*, Ch. 13, Question 4) asks whether every
countably metacompact weakly `θ`-refinable Tychonoff space is a D-space
(`ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace`). Every Lindelöf space is weakly
`θ`-refinable (a countable subcover, enumerated one set per level, is a weak `θ`-refinement), and
a regular Lindelöf space is paracompact, hence countably metacompact. Under CH, Tsaban's space
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026) is a regular
Lindelöf Tychonoff space that is not a D-space, so the answer is consistently negative (CH is
consistent with ZFC: `Forcing.chIndependentOfZFC`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1816

open Opit2Ch01To17 Forcing

/-- Every Lindelöf space is weakly `θ`-refinable. -/
theorem isWeaklyThetaRefinable_of_lindelofSpace (X : Type*) [TopologicalSpace X]
    [LindelofSpace X] : IsWeaklyThetaRefinable X := by
  intro 𝒰 h𝒰o h𝒰
  obtain ⟨𝒱, h𝒱, hcov⟩ := LindelofSpace.exists_seq_subsingleton_subcover 𝒰 h𝒰o h𝒰
  refine ⟨𝒱, fun n V hV => ⟨h𝒰o V ((h𝒱 n).1 hV), V, (h𝒱 n).1 hV, subset_rfl⟩, hcov,
    fun x => ?_⟩
  obtain ⟨n, V, hV, hxV⟩ := by simpa only [mem_iUnion, mem_sUnion] using (hcov.ge (mem_univ x))
  exact ⟨n, ⟨V, hV, hxV⟩, (h𝒱 n).2.finite.subset (sep_subset _ _)⟩

/-- Under CH, `ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace` (`TBE-OP-1816`)
fails: Tsaban's space is a countably metacompact weakly `θ`-refinable Tychonoff space that is not
a D-space. -/
theorem not_arhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  intro h
  exact TsabanSpace.not_vanDouwenDSpace hCH
    (h TsabanSpace inferInstance inferInstance
      (isWeaklyThetaRefinable_of_lindelofSpace TsabanSpace))

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis of the refutation above. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp1816

end
end _Consolidated_004

-- Source: TbeOp1824.lean
section _Consolidated_005

/-!
# Alexandroff duplicates of LΣ(≤ ω)-spaces

This formalizes Theorem 3.1 of F. Casarrubias Segura, O. Okunev and C.G. Paniagua Ramírez,
*Some results on LΣ(κ)-spaces*, Comment. Math. Univ. Carolin. 49 (2008), 667–675.
Give each point a distinct label in a second-countable metric space. For each old compact
fiber and label, the new fiber contains the inner copy of the old fiber together with at
most one outer point of that label. The compact tube lemma gives upper semicontinuity.
The original indexing space can be non-T₀, since indistinguishable indices have equal fibers.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DoubleLSigma

section

variable {X M : Type} [TopologicalSpace X] [T2Space X]
  [TopologicalSpace M] [SecondCountableTopology M] (p : M → Set X)

open Cardinal
open scoped Cardinal

/-- Separate distinct compact fibers before counting points in the union. -/
theorem labels (hcov : ⋃ z, p z = Set.univ)
    (hc : ∀ z, IsCompact (p z) ∧ SecondCountableTopology (p z))
    (hu : ∀ U : Set X, IsOpen U → IsOpen {z : M | p z ⊆ U}) : Nonempty (X ↪ ℝ × ℝ) := by
  classical
  let R := range p
  let rep (r : R) : M := r.property.choose
  have hrep (r : R) : p (rep r) = r.val := r.property.choose_spec
  let k (r : R) := SeparationQuotient.mk (rep r)
  have hk : Injective k := by
    intro r s heq
    have hm := inseparable_iff_forall_isOpen.mp (SeparationQuotient.mk_eq_mk.mp heq)
    apply Subtype.ext
    ext x
    have he := hm _ (hu ({x}ᶜ) isOpen_compl_singleton)
    change p (rep r) ⊆ {x}ᶜ ↔ p (rep s) ⊆ {x}ᶜ at he
    simpa only [hrep, subset_compl_singleton_iff, Decidable.not_not] using not_congr he
  let : SecondCountableTopology (SeparationQuotient M) :=
    SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology
  have hr : #R ≤ #ℝ := (mk_le_of_injective hk).trans (mk_real ▸
    (cardinal_mk_le_continuum_of_secondCountable_t0 (X := SeparationQuotient M)))
  let l : R ↪ ℝ := (Classical.choice (show Nonempty (R ↪ ℝ) from hr))
  have hcard (r : R) : #r.val ≤ #ℝ := by
    have : SecondCountableTopology r.val := hrep r ▸ (hc _).2
    rw [mk_real]
    exact cardinal_mk_le_continuum_of_secondCountable_t0
  let j (r : R) : r.val ↪ ℝ := Classical.choice (show Nonempty (r.val ↪ ℝ) from hcard r)
  choose z hz using fun x : X ↦ mem_iUnion.mp (hcov ▸ mem_univ x)
  let t (x : X) : R := ⟨p (z x), mem_range_self _⟩
  let w (x : X) : t x |>.val := ⟨x, hz x⟩
  refine ⟨⟨fun x ↦ (l (t x), j (t x) (w x)), ?_⟩⟩
  intro x y h
  have ht : t x = t y := l.injective (congrArg Prod.fst h)
  have hj := congrArg Prod.snd h
  change j (t x) (w x) = j (t y) (w y) at hj
  have h_aux {r s : R} (eq : r = s) (u : r.val) (v : s.val) (h : j r u = j s v) :
      u.val = v.val := by
    subst s
    exact congrArg Subtype.val ((j r).injective h)
  exact h_aux ht _ _ hj

end

section

open AlexandroffDuplicate
variable {X : Type} [TopologicalSpace X] [T2Space X] {L : Type} [TopologicalSpace L] [T1Space L]

/-- The two presentations of the duplicate topology agree. -/
theorem doubleTopology :
    Opit2Ch01To17.alexandroffDoubleTopology X =
      AlexandroffDuplicate.instTopologicalSpace (Y := X) := by
  apply le_antisymm
  · apply le_generateFrom
    rintro S ((⟨U, hU, rfl⟩ | ⟨x, rfl⟩) | ⟨x, rfl⟩)
    · apply isOpen_generateFrom_of_mem
      refine Or.inr ⟨U, ∅, hU, ?_⟩
      ext p; simp only [mem_preimage, Bool.univ_eq, Finset.coe_empty, image_empty, sdiff_empty,
          mem_prod, mem_insert_iff, mem_singleton_iff, Bool.eq_false_or_eq_true_self, and_true]
    · exact isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)
    · apply isOpen_generateFrom_of_mem
      refine Or.inr ⟨univ, {x}, isOpen_univ, ?_⟩
      ext p; simp only [mem_compl_iff, mem_singleton_iff, Bool.univ_eq, Finset.coe_singleton,
          image_singleton, Set.mem_sdiff, mem_prod, mem_univ, mem_insert_iff,
          Bool.eq_false_or_eq_true_self, and_self, true_and]
  · apply le_generateFrom
    rintro S (⟨x, rfl⟩ | ⟨U, F, hU, rfl⟩)
    · exact isOpen_singleton_outer x
    · rw [show U ×ˢ (univ : Set Bool) = fst ⁻¹' U from by
        ext p
        change ((p.1 ∈ U ∧ True) ↔ p.1 ∈ U)
        simp only [and_true]]
      exact (isOpen_fst_preimage hU).sdiff ((F.finite_toSet.image
        (outer : X → AlexandroffDuplicate X)).isClosed)

def fiber (s : Set X) (j : X → L) (t : L) : Set (AlexandroffDuplicate X) :=
  inner '' s ∪ outer '' {x ∈ s | j x = t}

omit [TopologicalSpace L] [T1Space L] in
theorem fiber_props {s : Set X} (hs : IsCompact s) [SecondCountableTopology s]
    (j : X ↪ L) (t : L) :
    IsCompact (fiber s j t) ∧ SecondCountableTopology (fiber s j t) := by
  let A := {x ∈ s | j x = t}
  have : Subsingleton A :=
    ⟨fun x y ↦ Subtype.ext (j.injective (x.property.2.trans y.property.2.symm))⟩
  let g : s ⊕ A → AlexandroffDuplicate X := Sum.elim (inner ∘ Subtype.val) (outer ∘ Subtype.val)
  have hg : Continuous g := continuous_sum_dom.mpr
    ⟨continuous_inner.comp continuous_subtypeVal, continuous_of_discreteTopology⟩
  have hi : Injective g := by
    rintro (x | x) (y | y) eq
    · exact congrArg Sum.inl (Subtype.ext (inner_inj.mp eq))
    · exact (inner_ne_outer _ _ eq).elim
    · exact (outer_ne_inner _ _ eq).elim
    · exact congrArg Sum.inr (Subsingleton.elim _ _)
  have hr : range g = fiber s j t := by
    ext p
    constructor
    · rintro ⟨x | x, rfl⟩
      · exact Or.inl ⟨_, x.property, rfl⟩
      · exact Or.inr ⟨_, x.property, rfl⟩
    · rintro (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
      · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  have : CompactSpace s := isCompact_iff_compactSpace.mp hs
  rw [← hr]
  exact ⟨isCompact_range hg,
    (hg.isClosedEmbedding hi).isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology⟩

def allowed (U : Set (AlexandroffDuplicate X)) (j : X → L) :=
  {p : X × L | inner p.1 ∈ U ∧ (j p.1 = p.2 → outer p.1 ∈ U)}

/-- Upper semicontinuity of the map assigning the inner point together with its
outer copy when the label agrees. -/
theorem open_allowed {U : Set (AlexandroffDuplicate X)} (hU : IsOpen U) (j : X → L) :
    IsOpen (allowed U j) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨x,t⟩ h
  obtain ⟨W, hW, hsub⟩ := mem_nhds_inner_iff.mp (hU.mem_nhds h.1)
  let T : Set L := if outer x ∈ U then univ else {j x}ᶜ
  have hT : T ∈ 𝓝 t := by
    dsimp only [T]
    split
    · exact Filter.univ_mem
    · exact isOpen_compl_singleton.mem_nhds (fun eq ↦ ‹outer x ∉ U› (h.2 eq.symm))
  filter_upwards [prod_mem_nhds hW hT] with p hp
  refine ⟨hsub _ hp.1 (inner_ne_outer _ _), fun hpt ↦ ?_⟩
  by_cases hx : p.1 = x
  · by_contra hn
    have hb : outer x ∉ U := hx ▸ hn
    have ht' : p.2 ≠ j x := by simpa [T, hb] using hp.2
    exact ht' (hpt.symm.trans (congrArg j hx))
  · exact hsub _ hp.1 (fun eq ↦ hx (outer_inj.mp eq))

end

section

open AlexandroffDuplicate

theorem proved : Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega := by
  intro X _ hX h
  classical
  obtain ⟨M, tM, hM, p, hcov, hc, hu⟩ := h
  obtain ⟨j⟩ := labels p hcov hc hu
  rw [doubleTopology]
  let q (v : M × (ℝ × ℝ)) := fiber (p v.1) j v.2
  refine ⟨M × (ℝ × ℝ), inferInstance, inferInstance, q, ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro d
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hcov ▸ mem_univ (fst d))
    refine mem_iUnion.mpr ⟨(m, j (fst d)), ?_⟩
    induction d using AlexandroffDuplicate.induction with
    | inner x => exact Or.inl ⟨_, hm, rfl⟩
    | outer x => exact Or.inr ⟨_, ⟨hm, rfl⟩, rfl⟩
  · intro v
    let : SecondCountableTopology (p v.1) := (hc _).2
    exact fiber_props (hc _).1 j v.2
  · intro U hU
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨m,t⟩ ht
    have hsub : p m ×ˢ {t} ⊆ allowed U j := by
      rintro ⟨x, y⟩ ⟨hx, rfl : y = t⟩
      exact ⟨ht (Or.inl ⟨x, hx, rfl⟩), fun he ↦ ht (Or.inr ⟨x, ⟨hx, he⟩, rfl⟩)⟩
    obtain ⟨G, V, hG, hV, hm, htV, hp⟩ := generalized_tube_lemma (hc m).1
      isCompact_singleton (open_allowed hU j) hsub
    filter_upwards [prod_mem_nhds ((hu G hG).mem_nhds hm)
      (hV.mem_nhds (htV (mem_singleton t)))] with v hv
    rintro _ (⟨x, hx, rfl⟩ | ⟨x, ⟨hx, he⟩, rfl⟩)
    · exact (hp (show (x, v.2) ∈ G ×ˢ V from ⟨hv.1 hx, hv.2⟩)).1
    · exact (hp (show (x, v.2) ∈ G ×ˢ V from ⟨hv.1 hx, hv.2⟩)).2 he

end

end TopologyByExample.OpenProblems.Solutions.DoubleLSigma

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Alexandroff duplication preserves membership in LΣ(≤ ω). -/
theorem TbeOp1824.proved : Opit2Ch01To17.PaniaguaRamirezAlexandroffDoubleLSigmaOmega :=
  DoubleLSigma.proved

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_005

-- Source: TbeOp2230/Construction.lean
section _Consolidated_006

/-!
# A finite-valued upper semicontinuous image of an `LΣ(≤ ω)`-space outside `LΣ(≤ ω)`

Let `C = ℕ → Bool` be the Cantor space. For distinct `σ, b ∈ C` let `k` be the first index at
which they differ, and let `d σ b ∈ ℝ` be an upper approximation, computed from the digits of `σ`
after position `k`, of the real number `x ρ` coded by those digits (here `x` is an injective
Cantor function). The space `Ysp` consists of the points `(σ, ξ)` of `C × (C → ℝ → Bool)` such that
every `ξ b` is a cut of `ℝ` (an antitone `Bool`-valued function), and `ξ b` is the cut at `d σ b`
for every `b ≠ σ`; the cut `ξ σ` over the base point is arbitrary. Because `d σ b` depends only on
finitely many digits of `σ`, the space `Ysp` is closed, hence compact. The space `Xsp` is its image
under restriction of every cut to `ℚ`; two cuts of `ℝ` agreeing on `ℚ` differ in at most one point,
so the fibres of the restriction map have at most two points and give a finite-valued upper
semicontinuous map `Φ` from `Xsp` onto `Ysp`.

* `lSigma_X`: `Xsp` is an `LΣ(≤ ω)`-space, witnessed by the Cantor space and the map sending a base
  point to its fibre, which embeds in `ℚ → Bool`.
* `not_lSigma_Y`: `Ysp` is not an `LΣ(≤ ω)`-space. Given a witness `Ψ : M → Set Ysp` and a
  countable base of `M`, let `C V` be the closure of the union of the values of `Ψ` over a basic
  set `V`. By the Baire category theorem some base point `p` lies outside the frontiers of the
  projections of all the sets `C V`. Then whenever a point over `p` lies in `C V`, the point `p`
  is interior to the projection of `C V`, and the points over `tau p ρ k` (which agree with `p`
  below `k` and continue with `ρ`) converge, as `k → ∞`, to the point over `p` with the cut at
  `x ρ`; so `C V` contains all these points. They therefore lie in a single value `Ψ m`, where
  they form a copy of a Sorgenfrey-type uncountable family, which is not second-countable.

The structure (non-metrizable fibres of cuts glued to the base so that a closed set which is large
near a base point contains a whole uncountable family of the fibre, and a finite-to-one collapse
of the fibres to metrizable ones) follows the space of Example A of A. Avilés and M. Krupski,
"Some examples concerning `LΣ(≤ ω)` and metrizably fibered compacta" (arXiv:2307.05271), and its
proof that the space is not an `LΣ(≤ ω)`-space; the Cantor-space version, the quotient and the
argument that this answers Question 7.5 of Kubiś, Okunev and Szeptycki are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2230

open TopologyByExample.OpenProblems.Opit2Ch01To17

noncomputable section

/-- The Cantor space `ℕ → Bool`, the base of the construction. -/
abbrev Cantor : Type := ℕ → Bool

open Classical in
/-- The first index at which two points of the Cantor space differ (`0` if they are equal). -/
def firstDiff (σ b : Cantor) : ℕ :=
  if h : ∃ n, σ n ≠ b n then Nat.find h else 0

lemma firstDiff_spec {σ b : Cantor} (h : σ ≠ b) :
    σ (firstDiff σ b) ≠ b (firstDiff σ b) ∧ ∀ n < firstDiff σ b, σ n = b n := by
  have hex : ∃ n, σ n ≠ b n := by
    by_contra hc; push Not at hc; exact h (funext hc)
  classical
  have hfd : firstDiff σ b = Nat.find hex := by simp only [firstDiff, ne_eq, hex, ↓reduceDIte]
  rw [hfd]
  exact ⟨Nat.find_spec hex, fun n hn => not_not.1 (Nat.find_min hex hn)⟩

lemma firstDiff_eq_of {σ b : Cantor} {k : ℕ} (hk : σ k ≠ b k) (hlt : ∀ n < k, σ n = b n) :
    σ ≠ b ∧ firstDiff σ b = k := by
  have hne : σ ≠ b := fun h => hk (by rw [h])
  refine ⟨hne, ?_⟩
  obtain ⟨h1, h2⟩ := firstDiff_spec hne
  rcases lt_trichotomy (firstDiff σ b) k with h | h | h
  · exact absurd (hlt _ h) h1
  · exact h
  · exact absurd (h2 _ h) hk

/-- An injective map from the Cantor space to `ℝ`. -/
def x (ρ : Cantor) : ℝ := cantorFunction (1 / 3) ρ

lemma x_injective : Function.Injective x :=
  cantorFunction_injective (by norm_num) (by norm_num)

lemma continuous_x : Continuous x := by
  unfold x cantorFunction
  refine continuous_tsum (u := fun n => (1 / 3 : ℝ) ^ n) (fun n => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (fun n ρ => ?_)
  · unfold cantorFunctionAux
    exact (continuous_of_discreteTopology (f := fun b : Bool => cond b ((1 / 3 : ℝ) ^ n) 0)).comp
      (continuous_apply n)
  · unfold cantorFunctionAux
    cases ρ n <;> simp

/-- Truncation: keep the first `k` digits and continue with `true`. -/
def trunc (k : ℕ) (ρ : Cantor) : Cantor := fun n => if n < k then ρ n else true

/-- Upper approximations of `x ρ` depending only on the first `k` digits of `ρ`. -/
def approx (k : ℕ) (ρ : Cantor) : ℝ := x (trunc k ρ)

lemma x_le_approx (k : ℕ) (ρ : Cantor) : x ρ ≤ approx k ρ := by
  refine cantorFunction_le (by norm_num) (by norm_num) fun n hn => ?_
  simp only [trunc]
  split_ifs <;> simp_all

lemma tendsto_approx (ρ : Cantor) : Tendsto (fun k => approx k ρ) atTop (𝓝 (x ρ)) := by
  have : Tendsto (fun k => trunc k ρ) atTop (𝓝 ρ) := by
    refine tendsto_pi_nhds.2 fun n => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop n] with k hk
    simp only [trunc, hk, ↓reduceIte]
  exact (continuous_x.tendsto ρ).comp this

lemma approx_congr {k : ℕ} {ρ ρ' : Cantor} (h : ∀ n < k, ρ n = ρ' n) :
    approx k ρ = approx k ρ' := by
  unfold approx
  congr 1
  funext n
  simp only [trunc]
  split_ifs with hn
  · exact h n hn
  · rfl

/-- The digits of `σ` after position `k`. -/
def tail (k : ℕ) (σ : Cantor) : Cantor := fun n => σ (k + 1 + n)

/-- The cut position placed in the fibre over `b` by a point lying over `σ`. -/
def d (σ b : Cantor) : ℝ := approx (firstDiff σ b) (tail (firstDiff σ b) σ)

/-- The cut (an antitone `Bool`-valued function on `ℝ`) placed over `b` by a point over `σ`. -/
def view (σ b : Cantor) : ℝ → Bool := fun l => decide (l ≤ d σ b)

lemma view_antitone (σ b : Cantor) : Antitone (view σ b) := by
  intro l l' hll'
  by_cases h : l' ≤ d σ b
  · simp only [view, h, decide_true, hll'.trans h, Std.le_refl]
  · simp only [view, h, decide_false, Bool.false_le]

/-- `d σ b` depends only on finitely many digits of `σ`, as long as `σ ≠ b`. -/
lemma d_eq_of_agree {σ σ' b : Cantor} (hne : σ ≠ b)
    (h : ∀ n < 2 * firstDiff σ b + 1, σ' n = σ n) : σ' ≠ b ∧ d σ' b = d σ b := by
  obtain ⟨h1, h2⟩ := firstDiff_spec hne
  set k := firstDiff σ b with hk
  have hk' : σ' k ≠ b k := by rw [h k (by omega)]; exact h1
  obtain ⟨hne', hfd⟩ := firstDiff_eq_of hk' (fun n hn => by rw [h n (by omega)]; exact h2 n hn)
  refine ⟨hne', ?_⟩
  unfold d
  rw [hfd, ← hk]
  exact approx_congr fun n hn => h _ (by omega)

lemma view_eq_of_agree {σ σ' b : Cantor} (hne : σ ≠ b)
    (h : ∀ n < 2 * firstDiff σ b + 1, σ' n = σ n) : σ' ≠ b ∧ view σ' b = view σ b := by
  obtain ⟨h1, h2⟩ := d_eq_of_agree hne h
  exact ⟨h1, by unfold view; rw [h2]⟩

/-- The ambient compact space of the space `Ysp`. -/
abbrev Amb : Type := Cantor × (Cantor → ℝ → Bool)

/-- The points of `Ysp`: over the base point `y.1`, the fibre coordinate `y.2 (y.1)` is an
arbitrary cut of `ℝ`, and every other coordinate `y.2 b` is the prescribed cut `view y.1 b`. -/
def Yset : Set Amb :=
  {y | (∀ b, Antitone (y.2 b)) ∧ ∀ b, b ≠ y.1 → y.2 b = view y.1 b}

lemma eventually_eq_of_continuous {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    [DiscreteTopology β] {f : α → β} (hf : Continuous f) (a : α) :
    ∀ᶠ z in 𝓝 a, f z = f a := by
  have := hf.tendsto a
  rw [nhds_discrete β] at this
  exact tendsto_pure.1 this

lemma isClosed_Yset : IsClosed Yset := by
  have h1 : IsClosed {y : Amb | ∀ b, Antitone (y.2 b)} := by
    simp only [Antitone, ofPred_forall]
    refine isClosed_iInter fun b => isClosed_iInter fun l => isClosed_iInter fun l' =>
      isClosed_iInter fun _ => ?_
    have hc : Continuous fun y : Amb => (y.2 b l', y.2 b l) := by fun_prop
    exact (isClosed_discrete {q : Bool × Bool | q.1 ≤ q.2}).preimage hc
  have h2 : ∀ b, IsClosed {y : Amb | b ≠ y.1 → y.2 b = view y.1 b} := by
    intro b
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    simp only [mem_compl_iff, mem_ofPred_eq, not_imp] at hy
    obtain ⟨hb, hne⟩ := hy
    obtain ⟨l, hl⟩ := Function.ne_iff.1 hne
    have hev1 : ∀ᶠ z in 𝓝 y, ∀ n ∈ Finset.range (2 * firstDiff y.1 b + 1), z.1 n = y.1 n := by
      rw [Filter.eventually_all_finset]
      intro n _
      exact eventually_eq_of_continuous (f := fun z : Amb => z.1 n) (by fun_prop) y
    have hev2 := eventually_eq_of_continuous (f := fun z : Amb => z.2 b l) (by fun_prop) y
    filter_upwards [hev1, hev2] with z hz1 hz2
    obtain ⟨hzb, hzv⟩ := view_eq_of_agree (Ne.symm hb)
      (fun n hn => hz1 n (Finset.mem_range.2 hn))
    simp only [mem_compl_iff, mem_ofPred_eq, not_imp]
    refine ⟨Ne.symm hzb, fun heq => hl ?_⟩
    rw [← hzv, ← heq]
    exact hz2.symm
  have : Yset = {y : Amb | ∀ b, Antitone (y.2 b)} ∩
      ⋂ b, {y : Amb | b ≠ y.1 → y.2 b = view y.1 b} := by
    ext y; simp only [Yset, ne_eq, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [this]
  exact h1.inter (isClosed_iInter h2)

/-- The compact space `Ysp`, which is not an `LΣ(≤ ω)`-space. -/
abbrev Ysp : Type := ↥Yset

instance : CompactSpace Ysp := isCompact_iff_compactSpace.mp isClosed_Yset.isCompact

/-- The ambient compact space of the space `Xsp`. -/
abbrev Amb' : Type := Cantor × (Cantor → ℚ → Bool)

/-- Restriction of every cut to the rationals. -/
def R (y : Amb) : Amb' := (y.1, fun b q => y.2 b q)

lemma continuous_R : Continuous R := by
  unfold R; fun_prop

/-- The points of `Xsp`: the restrictions of the points of `Ysp`. -/
def Xset : Set Amb' := R '' Yset

/-- The compact space `Xsp`, an `LΣ(≤ ω)`-space. -/
abbrev Xsp : Type := ↥Xset

instance : CompactSpace Xsp :=
  isCompact_iff_compactSpace.mp (isClosed_Yset.isCompact.image continuous_R)

/-- The restriction map from `Ysp` onto `Xsp`. -/
def toX (y : Ysp) : Xsp := ⟨R y.val, mem_image_of_mem _ y.property⟩

lemma continuous_toX : Continuous toX :=
  (continuous_R.comp continuous_subtypeVal).subtype_mk _

/-- The finite-valued map from `Xsp` onto `Ysp`: the fibres of the restriction map. -/
def Φ (x : Xsp) : Set Ysp := {y | toX y = x}

lemma iUnion_Φ : ⋃ x, Φ x = Set.univ :=
  eq_univ_of_forall fun y => mem_iUnion.2 ⟨toX y, rfl⟩

lemma Φ_usc (U : Set Ysp) (hU : IsOpen U) : IsOpen {x : Xsp | Φ x ⊆ U} := by
  have : {x : Xsp | Φ x ⊆ U} = (toX '' Uᶜ)ᶜ := by
    ext x
    simp only [Φ, mem_ofPred_eq, subset_def, mem_compl_iff, mem_image, not_exists, not_and]
    exact ⟨fun h y hy hyx => hy (h y hyx), fun h y hyx => by_contra fun hy => h y hy hyx⟩
  rw [this]
  exact ((hU.isClosed_compl.isCompact).image continuous_toX).isClosed.isOpen_compl

/-- Two antitone `Bool`-valued functions on `ℝ` agreeing on `ℚ` differ in at most one point. -/
lemma cut_diff {c c' : ℝ → Bool} (hc : Antitone c) (hc' : Antitone c')
    (hq : ∀ q : ℚ, c q = c' q) {u v : ℝ} (hu : c u ≠ c' u) (hv : c v ≠ c' v) : u = v := by
  by_contra huv
  wlog h : u < v generalizing u v
  · exact this hv hu (Ne.symm huv) (lt_of_le_of_ne (not_lt.1 h) (Ne.symm huv))
  obtain ⟨q, huq, hqv⟩ := exists_rat_btwn h
  have a1 := hc huq.le
  have a2 := hc hqv.le
  have a3 := hc' huq.le
  have a4 := hc' hqv.le
  have a5 := hq q
  revert a1 a2 a3 a4 a5 hu hv
  cases c u <;> cases c' u <;> cases c v <;> cases c' v <;> cases c q <;> cases c' q <;> decide

/-- Three antitone `Bool`-valued functions on `ℝ` agreeing on `ℚ` are not pairwise distinct. -/
lemma cut_three {c₁ c₂ c₃ : ℝ → Bool} (h₁ : Antitone c₁) (h₂ : Antitone c₂) (h₃ : Antitone c₃)
    (h12 : ∀ q : ℚ, c₁ q = c₂ q) (h13 : ∀ q : ℚ, c₁ q = c₃ q) :
    c₁ = c₂ ∨ c₁ = c₃ ∨ c₂ = c₃ := by
  have h23 : ∀ q : ℚ, c₂ q = c₃ q := fun q => (h12 q).symm.trans (h13 q)
  by_contra hc
  push Not at hc
  obtain ⟨n12, n13, n23⟩ := hc
  obtain ⟨u, hu⟩ := Function.ne_iff.1 n12
  by_cases h3u : c₃ u = c₂ u
  · obtain ⟨w, hw⟩ := Function.ne_iff.1 n23
    have hwu : w ≠ u := fun h => hw (h ▸ h3u.symm)
    have e12 : c₁ w = c₂ w := by
      by_contra h; exact hwu (cut_diff h₁ h₂ h12 h hu)
    have e13 : c₁ w = c₃ w := by
      by_contra h
      have := cut_diff h₁ h₃ h13 h (show c₁ u ≠ c₃ u by rw [h3u]; exact hu)
      exact hwu this
    exact hw (e12.symm.trans e13)
  · have h3u' : c₃ u = c₁ u := by
      revert hu h3u; cases c₁ u <;> cases c₂ u <;> cases c₃ u <;> decide
    obtain ⟨v, hv⟩ := Function.ne_iff.1 n13
    have hvu : v ≠ u := fun h => hv (h ▸ h3u'.symm)
    have e12 : c₁ v = c₂ v := by
      by_contra h; exact hvu (cut_diff h₁ h₂ h12 h hu)
    have e23 : c₂ v = c₃ v := by
      by_contra h
      exact hvu (cut_diff h₂ h₃ h23 h (show c₂ u ≠ c₃ u by rw [h3u']; exact Ne.symm hu))
    exact hv (e12.trans e23)

lemma fst_eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') : y.val.1 = y'.val.1 := by
  have := congrArg (fun z : Xsp => z.val.1) h
  simpa only [toX, R] using this

lemma cut_eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') (b : Cantor) (q : ℚ) :
    y.val.2 b q = y'.val.2 b q := by
  have := congrArg (fun z : Xsp => z.val.2 b q) h
  simpa only [toX, R] using this

lemma eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') (hc : y.val.2 y.val.1 = y'.val.2 y.val.1) :
    y = y' := by
  have h1 := fst_eq_of_toX_eq h
  apply Subtype.ext
  refine Prod.ext h1 (funext fun b => ?_)
  by_cases hb : b = y.val.1
  · rw [hb]; exact hc
  · rw [y.property.2 b hb, y'.property.2 b (h1 ▸ hb), h1]

lemma Φ_finite (x : Xsp) : (Φ x).Finite := by
  by_contra hinf
  let f := Set.Infinite.natEmbedding _ hinf
  have hx : ∀ i, toX (f i).val = x := fun i => (f i).property
  set σ := (f 0).val.val.1
  have hσ : ∀ i, (f i).val.val.1 = σ := fun i => fst_eq_of_toX_eq ((hx i).trans (hx 0).symm)
  have hq : ∀ i j (q : ℚ), (f i).val.val.2 σ q = (f j).val.val.2 σ q :=
    fun i j q => cut_eq_of_toX_eq ((hx i).trans (hx j).symm) σ q
  have key : ∀ i j, (f i).val.val.2 σ = (f j).val.val.2 σ → i = j := by
    intro i j hij
    apply f.injective
    apply Subtype.ext
    exact eq_of_toX_eq ((hx i).trans (hx j).symm) (by rw [hσ i]; exact hij)
  rcases cut_three ((f 0).val.property.1 σ) ((f 1).val.property.1 σ) ((f 2).val.property.1 σ)
    (hq 0 1) (hq 0 2) with h | h | h
  · exact absurd (key 0 1 h) (by decide)
  · exact absurd (key 0 2 h) (by decide)
  · exact absurd (key 1 2 h) (by decide)

/-- `Xsp` is an `LΣ(≤ ω)`-space: its fibres over the Cantor space are metrizable. -/
theorem lSigma_X : IsLSigmaLeOmega Xsp := by
  refine ⟨Cantor, inferInstance, inferInstance, fun σ => {x : Xsp | x.val.1 = σ}, ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨x.val.1, rfl⟩
  · intro σ
    have hcont : Continuous fun x : Xsp => x.val.1 := by fun_prop
    refine ⟨(isClosed_eq hcont continuous_const).isCompact, ?_⟩
    -- the fibre embeds in `ℚ → Bool` via the coordinate over `σ`
    classical
    let F : {x : Xsp | x.val.1 = σ} → (ℚ → Bool) := fun x => x.val.val.2 σ
    let G : (ℚ → Bool) → Amb' := fun c => (σ, fun b => if b = σ then c else fun q => view σ b q)
    have hF : Continuous F := by fun_prop
    have hG : Continuous G := by
      refine continuous_const.prodMk (continuous_pi fun b => ?_)
      by_cases hb : b = σ
      · simp only [hb, ite_true]; exact continuous_id'
      · simp only [hb, ite_false]; exact continuous_const
    have hGF : G ∘ F = fun x => x.val.val := by
      funext ⟨⟨z, hz⟩, hzσ⟩
      obtain ⟨y, hy, rfl⟩ := hz
      simp only [mem_ofPred_eq] at hzσ
      simp only [Function.comp_apply, G, F, R] at hzσ ⊢
      refine Prod.ext hzσ.symm (funext fun b => ?_)
      by_cases hb : b = σ
      · simp only [hb, ↓reduceIte]
      · simp only [hb, ite_false]
        rw [hy.2 b (hzσ ▸ hb), hzσ]
    have hind : Topology.IsInducing F := by
      refine Topology.IsInducing.of_comp hF hG ?_
      rw [hGF]
      exact Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    exact hind.secondCountableTopology
  · intro W hW
    have hcont : Continuous fun x : Xsp => x.val.1 := by fun_prop
    have : {σ : Cantor | {x : Xsp | x.val.1 = σ} ⊆ W} = ((fun x : Xsp => x.val.1) '' Wᶜ)ᶜ := by
      ext σ
      simp only [mem_ofPred_eq, subset_def, mem_compl_iff, mem_image, not_exists, not_and]
      exact ⟨fun h x hx hxσ => hx (h x hxσ), fun h x hxσ => by_contra fun hx => h x hx hxσ⟩
    rw [this]
    exact ((hW.isClosed_compl.isCompact).image hcont).isClosed.isOpen_compl

/-- The point of the Cantor space agreeing with `p` below `k`, differing from it at `k`, and
continuing with `ρ`. -/
def tau (p ρ : Cantor) (k : ℕ) : Cantor :=
  fun n => if n < k then p n else if n = k then !p k else ρ (n - k - 1)

lemma tau_lt {p ρ : Cantor} {k n : ℕ} (h : n < k) : tau p ρ k n = p n := by simp only [tau, h,
    ↓reduceIte]

lemma firstDiff_tau (p ρ : Cantor) (k : ℕ) : tau p ρ k ≠ p ∧ firstDiff (tau p ρ k) p = k :=
  firstDiff_eq_of (by simp [tau]) (fun _ hn => tau_lt hn)

lemma tail_tau (p ρ : Cantor) (k : ℕ) : tail k (tau p ρ k) = ρ := by
  funext n
  have h1 : ¬ k + 1 + n < k := by omega
  have h2 : k + 1 + n ≠ k := by omega
  have h3 : k + 1 + n - k - 1 = n := by omega
  simp only [tail, tau, h1, h2, h3, ite_false]

lemma view_tau (p ρ : Cantor) (k : ℕ) :
    view (tau p ρ k) p = fun l => decide (l ≤ approx k ρ) := by
  funext l
  simp only [view, d, (firstDiff_tau p ρ k).2, tail_tau]

lemma tendsto_tau (p ρ : Cantor) : Tendsto (tau p ρ) atTop (𝓝 p) :=
  tendsto_pi_nhds.2 fun n => tendsto_const_nhds.congr' (by
    filter_upwards [eventually_gt_atTop n] with k hk
    exact (tau_lt hk).symm)

/-- The Cantor space is uncountable (Cantor's diagonal argument). -/
lemma not_countable_cantor : ¬ Countable Cantor := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨k, hk⟩ := hf fun n => !f n n
  have := congrFun hk k
  cases hfk : f k k <;> simp [hfk] at this

open Classical in
/-- The point over `p` whose cut over `p` is `l ↦ (l ≤ x ρ)`. -/
def yp (p ρ : Cantor) : Amb :=
  (p, fun b => if b = p then (fun l => decide (l ≤ x ρ)) else view p b)

/-- A closed subset of `Yset` whose projection to the base has `p` as an interior point
contains every point `yp p ρ`: the points over `tau p ρ k` converge to it. -/
lemma yp_mem {C : Set Amb} (hC : IsClosed C) (hCY : C ⊆ Yset) {p : Cantor}
    (hp : p ∈ interior (Prod.fst '' C)) (ρ : Cantor) : yp p ρ ∈ C := by
  classical
  have hev : ∀ᶠ k in atTop, tau p ρ k ∈ Prod.fst '' C :=
    (tendsto_tau p ρ).eventually (mem_interior_iff_mem_nhds.1 hp)
  let η : ℕ → Amb := fun k => if h : tau p ρ k ∈ Prod.fst '' C then h.choose else yp p ρ
  have hη : ∀ᶠ k in atTop, η k ∈ C ∧ (η k).1 = tau p ρ k := by
    filter_upwards [hev] with k hk
    simp only [η, hk, ↓reduceDIte]
    exact hk.choose_spec
  refine hC.mem_of_tendsto ?_ (hη.mono fun k hk => hk.1)
  have h1 : Tendsto (fun k => (η k).1) atTop (𝓝 p) :=
    (tendsto_tau p ρ).congr' (hη.mono fun k hk => hk.2.symm)
  have hpcase : ∀ l, Tendsto (fun k => (η k).2 p l) atTop (𝓝 ((yp p ρ).2 p l)) := by
    intro l
    refine tendsto_const_nhds.congr' ?_
    have hval : ∀ᶠ k in atTop, (η k).2 p l = decide (l ≤ approx k ρ) := by
      filter_upwards [hη] with k hk
      have hY := hCY hk.1
      rw [hY.2 p (by rw [hk.2]; exact (firstDiff_tau p ρ k).1.symm), hk.2, view_tau]
    by_cases hl : l ≤ x ρ
    · filter_upwards [hval] with k hk
      rw [hk]
      simp only [yp, ↓reduceIte, hl, decide_true, hl.trans (x_le_approx k ρ)]
    · have : ∀ᶠ k in atTop, approx k ρ < l :=
        (tendsto_approx ρ).eventually (gt_mem_nhds (not_le.1 hl))
      filter_upwards [hval, this] with k hk hk'
      rw [hk]
      simp only [yp, ↓reduceIte, hl, decide_false, false_eq_decide_iff, not_le, hk']
  have h2 : Tendsto (fun k => (η k).2) atTop (𝓝 (yp p ρ).2) := by
    refine tendsto_pi_nhds.2 fun b => tendsto_pi_nhds.2 fun l => ?_
    by_cases hb : b = p
    · rw [hb]; exact hpcase l
    refine tendsto_const_nhds.congr' ?_
    have hagree : ∀ᶠ k in atTop, ∀ n < 2 * firstDiff p b + 1, tau p ρ k n = p n := by
      filter_upwards [eventually_ge_atTop (2 * firstDiff p b + 1)] with k hk n hn
      exact tau_lt (by omega)
    filter_upwards [hη, hagree] with k hk hk'
    obtain ⟨hne, hv⟩ := view_eq_of_agree (Ne.symm hb) hk'
    have hY := hCY hk.1
    rw [hY.2 b (by rw [hk.2]; exact Ne.symm hne), hk.2, hv]
    simp only [yp, hb, ↓reduceIte]
  exact h1.prodMk_nhds h2

/-- `Ysp` is not an `LΣ(≤ ω)`-space. -/
theorem not_lSigma_Y : ¬ IsLSigmaLeOmega Ysp := by
  rintro ⟨M, _, _, Ψ, hcov, hval, husc⟩
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis M
  let C : Set M → Set Amb := fun V => closure (Subtype.val '' ⋃ m ∈ V, Ψ m)
  have hCY : ∀ V, C V ⊆ Yset := fun V =>
    closure_minimal (by rintro _ ⟨y, -, rfl⟩; exact y.property) isClosed_Yset
  have hAc : ∀ V, IsClosed (Prod.fst '' C V) := fun V =>
    (isClosed_closure.isCompact.image continuous_fst).isClosed
  -- a point lying in every `C V` with `m ∈ V` lies in `Ψ m`
  have claim1 : ∀ m z, (∀ V ∈ 𝔅, m ∈ V → z ∈ C V) → z ∈ Subtype.val '' Ψ m := by
    intro m z hz
    by_contra hzK
    have hK : IsCompact (Subtype.val '' Ψ m) := (hval m).1.image continuous_subtypeVal
    obtain ⟨W, U, hW, hU, hKW, hzU, hWU⟩ := SeparatedNhds.of_isCompact_isCompact hK
      isCompact_singleton (disjoint_singleton_right.2 hzK)
    have hO : IsOpen {m' : M | Ψ m' ⊆ Subtype.val ⁻¹' W} :=
      husc _ (hW.preimage continuous_subtypeVal)
    have hmO : m ∈ {m' : M | Ψ m' ⊆ Subtype.val ⁻¹' W} := fun y hy => hKW ⟨y, hy, rfl⟩
    obtain ⟨V, hV, hmV, hVO⟩ := h𝔅.exists_subset_of_mem_open hmO hO
    have : C V ⊆ Uᶜ := closure_minimal (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨m', hm', hy'⟩ := mem_iUnion₂.1 hy
      exact fun hyU => Set.disjoint_left.1 hWU (hVO hm' hy') hyU) hU.isClosed_compl
    exact this (hz V hV hmV) (hzU rfl)
  -- a base point outside the frontiers of all the projections
  have hdense : Dense (⋂ V ∈ 𝔅, (frontier (Prod.fst '' C V))ᶜ) :=
    dense_biInter_of_isOpen (fun V _ => isClosed_frontier.isOpen_compl) h𝔅c
      (fun V _ => interior_eq_empty_iff_dense_compl.1 (interior_frontier (hAc V)))
  obtain ⟨p, hp⟩ := hdense.nonempty
  rw [mem_iInter₂] at hp
  let y0 : Ysp := ⟨(p, fun b => view p b), fun b => view_antitone p b, fun _ _ => rfl⟩
  have hy0 : y0 ∈ ⋃ m, Ψ m := by rw [hcov]; exact mem_univ _
  obtain ⟨m, hm⟩ := mem_iUnion.1 hy0
  have hyp : ∀ ρ, yp p ρ ∈ Subtype.val '' Ψ m := fun ρ => claim1 m _ fun V hV hmV => by
    have h0 : y0.val ∈ C V := subset_closure ⟨y0, mem_iUnion₂.2 ⟨m, hmV, hm⟩, rfl⟩
    have hpA : p ∈ Prod.fst '' C V := ⟨_, h0, rfl⟩
    have hpi : p ∈ interior (Prod.fst '' C V) := by
      by_contra hni
      exact hp V hV ⟨subset_closure hpA, hni⟩
    exact yp_mem isClosed_closure (hCY V) hpi ρ
  -- the points `yp p ρ` form a Sorgenfrey-like uncountable family in `Ψ m`
  have : SecondCountableTopology (Ψ m) := (hval m).2
  obtain ⟨𝔆, h𝔆c, -, h𝔆⟩ := exists_countable_basis (Ψ m)
  have hz : ∀ ρ, ∃ s : Ψ m, s.val.val = yp p ρ := fun ρ => by
    obtain ⟨y, hy, hyv⟩ := hyp ρ
    exact ⟨⟨y, hy⟩, hyv⟩
  choose z hzv using hz
  let N : Cantor → Set (Ψ m) := fun ρ => {s | s.val.val.2 p (x ρ) = true}
  have hN : ∀ ρ, IsOpen (N ρ) := fun ρ =>
    (isOpen_discrete {true}).preimage (by fun_prop : Continuous fun s : Ψ m => s.val.val.2 p (x ρ))
  have hzN : ∀ ρ ρ', z ρ' ∈ N ρ ↔ x ρ ≤ x ρ' := by
    intro ρ ρ'
    simp only [mem_ofPred_eq, hzv, yp, ↓reduceIte, decide_eq_true_eq, N]
  have hB : ∀ ρ, ∃ B ∈ 𝔆, z ρ ∈ B ∧ B ⊆ N ρ := fun ρ =>
    h𝔆.exists_subset_of_mem_open ((hzN ρ ρ).2 le_rfl) (hN ρ)
  choose B hB𝔆 hzB hBN using hB
  have hinj : Function.Injective fun ρ => (⟨B ρ, hB𝔆 ρ⟩ : 𝔆) := by
    intro ρ ρ' h
    have h' : B ρ = B ρ' := congrArg Subtype.val h
    apply x_injective
    refine le_antisymm ((hzN ρ ρ').1 (hBN ρ ?_)) ((hzN ρ' ρ).1 (hBN ρ' ?_))
    · rw [h']; exact hzB ρ'
    · rw [← h']; exact hzB ρ
  have := h𝔆c.to_subtype
  exact not_countable_cantor hinj.countable

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2230

end
end _Consolidated_006

-- Source: TbeOp2235.lean
section _Consolidated_007

/-!
# TBE-OP-2235: points are `G_δ` in regular quotient compact images of locally compact metric spaces

We prove `Opit2Ch01To17.TanakaQuotientCompactImageLocCompactMetricPointsGDelta`. For a point `x`
with fibre `F`, take a compact `K` with `F` in its interior and open sets `W n` with intersection
`F`. The compact sets `f '' (K \ W n)` miss `x`; by regularity there are closed neighbourhoods
`V n` of `x` missing them, and `A = ⋂ n, interior (V n)` is a `G_δ` containing `x`. The preimage
of `closure A \ {x}` is `f ⁻¹' closure A \ interior K`, which is closed, so `closure A \ {x}` is
closed in the quotient and `{x} = A ∩ (closure A \ {x})ᶜ`.

The argument was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2235

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Opit2Ch01To17

/-- In a quotient the image point of a compact fiber is Gδ if that fiber has a compact
neighborhood in the metrizable domain and the target is regular Hausdorff. -/
theorem proved : TanakaQuotientCompactImageLocCompactMetricPointsGDelta := by
  classical
  rintro X top hreg h1 ⟨M, t, f, hloc, hmet, hq, hfib⟩ x
  let F := f ⁻¹' ({x} : Set X)
  have hf : IsClosed F := isClosed_singleton.preimage hq.continuous
  obtain ⟨K, hk, hFK⟩ := exists_compact_superset (hfib x)
  obtain ⟨W, hw, he⟩ := hf.isGδ.eq_iInter_nat
  let D (n : ℕ) := f '' (K \ W n)
  have hd (n : ℕ) : IsClosed (D n) := ((hk.diff (hw n)).image hq.continuous).isClosed
  have hx (n : ℕ) : x ∉ D n := by
    rintro ⟨z, ⟨_, hn⟩, hz⟩
    have h : z ∈ F := hz
    exact hn (mem_iInter.mp (he ▸ h) n)
  choose V hV hcl hsub using fun n ↦
    exists_mem_nhds_isClosed_subset ((hd n).isOpen_compl.mem_nhds (hx n))
  let A := ⋂ n, interior (V n)
  have ax : x ∈ A := mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr (hV n)
  have safe (n : ℕ) : closure A ⊆ (D n)ᶜ :=
    (closure_minimal ((iInter_subset (fun k ↦ interior (V k)) n).trans interior_subset)
      (hcl n)).trans (hsub n)
  have inside {z : M} (hz : z ∈ K) (ha : f z ∈ closure A) : f z = x := by
    change z ∈ F
    rw [he]
    exact mem_iInter.mpr fun n ↦ by
      by_contra h
      exact safe n ha ⟨z, ⟨hz, h⟩, rfl⟩
  have eq : f ⁻¹' (closure A \ {x}) = (f ⁻¹' closure A) \ interior K := by
    ext z
    constructor
    · rintro ⟨ha, hn⟩
      exact ⟨ha, fun h ↦ hn (inside (interior_subset h) ha)⟩
    · rintro ⟨ha, hk'⟩
      exact ⟨ha, fun h ↦ hk' (hFK h)⟩
  have hc : IsClosed (closure A \ {x}) := by
    apply hq.isCoinducing.isClosed_preimage.mp
    rw [eq]
    exact (isClosed_closure.preimage hq.continuous).sdiff isOpen_interior
  have singleton : A ∩ (closure A \ {x})ᶜ = {x} := by
    ext z
    constructor
    · rintro ⟨ha, hn⟩
      by_contra h
      exact hn ⟨subset_closure ha, h⟩
    · rintro rfl
      exact ⟨ax, fun h ↦ h.2 rfl⟩
  rw [← singleton]
  exact (IsGδ.iInter_of_isOpen (fun _ ↦ isOpen_interior)).inter hc.isOpen_compl.isGδ

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2235

end
end _Consolidated_007

-- Source: TbeOp2481.lean
section _Consolidated_008

/-!
# A non-zero-dimensional Hausdorff space with dense Vietoris selection values

Problem TBE-OP-2481 (V. Gutev and T. Nogura, *Selection problems for hyperspaces*, Open Problems
in Topology II, Question 11) asks for an infinite Hausdorff space `X` that is not
zero-dimensional although the points `s(X)`, for `s` a Vietoris continuous selection on the
nonempty closed sets, are dense in `X`. The irregular lattice of `Spaces.IrregularLattice` is such
a space. Order it one column at a time, each column with its isolated points first and its base
point last, and put the corner last. Every principal initial segment is clopen, which makes the
least-point selector continuous. Giving an isolated point priority on the clopen set of closed
sets containing it yields a continuous selector taking the whole space to that point, and the
isolated points are dense. The lattice has no clopen neighbourhood of the corner inside the
corner's basic neighbourhood, so it is not zero-dimensional.

The witness is Hausdorff but not regular; the question for regular spaces is not addressed
here. For the question as printed, with Hausdorff spaces, the answer is elementary.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2481

open IrregularLattice

private abbrev X := IrregularLattice
private abbrev Hyp := VietorisHyperspace X
private abbrev Ranks := WithTop (ℕ ×ₗ WithTop ℕ)

private def rank : X → Ranks
  | corner => ⊤
  | base i => ↑(toLex (i, (⊤ : WithTop ℕ)))
  | iso i k => ↑(toLex (i, (k : WithTop ℕ)))

private theorem rank_injective : Function.Injective rank := by
  rintro (_ | i | ⟨i, k⟩) (_ | j | ⟨j, l⟩) h <;> simp_all [rank]

private def segment (x : X) := {y | rank y ≤ rank x}

private theorem clopen_segment (x : X) : IsClopen (segment x) := by
  have hcols (n : ℕ) : IsClopen (⋃ j ∈ Finset.range n, baseNhd j 0) :=
    isClopen_biUnion_finset fun j _ ↦ ⟨isClosed_baseNhd j 0, isOpen_baseNhd j 0⟩
  cases x with
  | corner =>
    have : segment corner = univ := by ext; simp only [segment, rank, le_top, ofPred_true, mem_univ]
    exact this ▸ isClopen_univ
  | base i =>
    convert hcols (i + 1) using 1
    ext y
    cases y <;> simp [segment, rank, Prod.Lex.toLex_le_toLex] <;> omega
  | iso i k =>
    have hfin : IsClopen (⋃ j ∈ Finset.range (k + 1), ({iso i j} : Set X)) :=
      isClopen_biUnion_finset fun j _ ↦ ⟨isClosed_singleton_iso i j, isOpen_singleton_iso i j⟩
    convert (hcols i).union hfin using 1
    ext y
    cases y <;> simp [segment, rank, Prod.Lex.toLex_le_toLex]

private noncomputable def firstPoint (F : Hyp) : X :=
  (InvImage.wf rank wellFounded_lt).min F.val F.property.2

private theorem first_mem (F : Hyp) : firstPoint F ∈ F.val :=
  (InvImage.wf rank wellFounded_lt).min_mem F.val F.property.2

private theorem first_le (F : Hyp) (y : X) (hy : y ∈ F.val) : rank (firstPoint F) ≤ rank y :=
  le_of_not_gt ((InvImage.wf rank wellFounded_lt).not_lt_min F.val hy)

private theorem open_upper {U : Set X} (h : IsOpen U) :
    IsOpen {F : Hyp | F.val ⊆ U} := isOpen_generateFrom_of_mem (Or.inl ⟨U, h, rfl⟩)

private theorem open_hit {U : Set X} (h : IsOpen U) :
    IsOpen {F : Hyp | (F.val ∩ U).Nonempty} := isOpen_generateFrom_of_mem (Or.inr ⟨U, h, rfl⟩)

private theorem continuous_first : Continuous firstPoint := by
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  let x := firstPoint F
  let C := segment x
  have hc : IsClopen C := clopen_segment x
  have hx : x ∈ C := le_refl (rank x)
  have hsub : F.val ⊆ Cᶜ ∪ U := by
    intro y hy
    by_cases h : y ∈ C
    · have e : y = x := rank_injective (le_antisymm h (first_le F y hy))
      exact Or.inr (e ▸ hF)
    · exact Or.inl h
  have hnh := (open_upper (hc.1.isOpen_compl.union hU)).mem_nhds hsub
  have hhit := (open_hit hc.2).mem_nhds (show (F.val ∩ C).Nonempty from ⟨x, first_mem F, hx⟩)
  apply mem_of_superset (inter_mem hnh hhit)
  rintro G ⟨hG, y, hy, hyC⟩
  have hC : firstPoint G ∈ C := (first_le G y hy).trans hyC
  exact (hG (first_mem G)).resolve_left (fun h ↦ h hC)

private theorem clopen_contains_iso (i k : ℕ) :
    IsClopen {F : Hyp | iso i k ∈ F.val} := by
  have h₁ := open_hit (isOpen_singleton_iso i k)
  have h₂ := open_upper (isClosed_singleton_iso i k).isOpen_compl
  constructor
  · apply isOpen_compl_iff.mp
    convert h₂ using 1
    ext F
    simp only [mem_compl_iff, mem_ofPred_eq, subset_compl_singleton_iff]
  · convert h₁ using 1
    ext F
    simp only [mem_ofPred_eq, inter_singleton_nonempty]

private theorem attained_iso (i k : ℕ) :
    ∃ s : Hyp → X, Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = iso i k := by
  classical
  let D := {F : Hyp | iso i k ∈ F.val}
  let s := D.piecewise (fun _ ↦ iso i k) firstPoint
  refine ⟨s, continuous_piecewise ?_ continuousOn_const continuous_first.continuousOn, ?_,
    ⟨⟨corner, trivial⟩, by apply piecewise_eq_of_mem; exact mem_univ (iso i k)⟩⟩
  · rw [isClopen_iff_frontier_eq_empty.mp (clopen_contains_iso i k)]
    simp only [mem_empty_iff_false, IsEmpty.forall_iff, implies_true]
  · intro F
    by_cases h : iso i k ∈ F.val <;> simp [s, D, h, first_mem]

private theorem not_zero_dim : ¬ SmallInductiveDimLe 0 X := by
  intro hz
  obtain ⟨V, ho, hc, hs, hf⟩ := hz corner _ (isOpen_cornerNhd 0) corner_mem_cornerNhd
  obtain ⟨N, _, hN⟩ := hasBasis_nhds_corner.mem_iff.mp (ho.mem_nhds hc)
  have h := base_mem_interior_closure hN (le_refl N)
  rw [(isClopen_iff_frontier_eq_empty.mpr hf).isClosed.closure_eq, ho.interior_eq] at h
  exact base_notMem_cornerNhd (hs h)

/-- The irregular lattice has dense selection values and fails small inductive dimension zero. -/
theorem proved : Opit2Ch01To17.GutevNoguraNonZeroDimDenseSelectionValues := by
  let : Infinite X := Infinite.of_injective base (by intro i j; simp only [base.injEq, imp_self])
  refine ⟨X, inferInstance, inferInstance, inferInstance, not_zero_dim, ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨i, k, hik⟩ : ∃ i k, iso i k ∈ U := by
    cases x with
    | corner =>
      obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).1 hx |>.exists
      exact ⟨n, n, hn n n le_rfl le_rfl⟩
    | base i =>
      obtain ⟨k, hk⟩ := (isOpen_iff.mp hU).2 i hx |>.exists
      exact ⟨i, k, hk k le_rfl⟩
    | iso i k => exact ⟨i, k, hx⟩
  exact ⟨iso i k, hik, attained_iso i k⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2481

end
end _Consolidated_008

-- Source: TbeOp3117.lean
section _Consolidated_009

/-!
# TBE-OP-3117: Finite spaces need not have trivial `Z`-concordance

We disprove `Opit2Ch01To17.GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial`
(Georgiou–Iliadis–Mynard, Open Problems in Topology II, Ch. 3, Problem 9 (finite case), p. 18):
there exist a topological space `Y` and a finite space `Z` (`Fin 3` with the 3-point Alexandroff
chain topology) such that `isbellTopology Y Z ≠ greatestSplittingTopology Y Z`.

## Counterexample

- `Z := Fin 3` with the upper-set topology `chain3Top` (open sets `∅, {2}, {1, 2}, univ`).
- `Y₁ := ℕ → ℕ` (Baire space, product of discrete `ℕ`), `Y₂ := {U : Set Y₁ // IsOpen U}` with the
  Scott topology `scottTop`, and `Y := Y₁ ⊕ Y₂`.
- Define `𝒲 := {f ∈ C(Y, Z) | U(f) ∈ ℋ(f)}` where `U(f) = {y₁ | f (inl y₁) = 2} ∈ Y₂` and
  `ℋ(f) = {u : Y₂ | 1 ≤ f (inr u)} ∈ 𝒪(Y₂)`.
- `𝒲` is open in `greatestSplittingTopology Y Z` because `{(t, y₁) | g(t, inl y₁) = 2}` has
  slices captured by finite subcovers of the Scott-open set `B_{t₀}`.
- `𝒲` is not open in `isbellTopology Y Z`: any finite Isbell neighborhood of `f₀` (mapping `Y₁`
  to `2` and `ℋ₀ = {u | 0 ∈ u}` to `1`, rest `0`) yields Scott-open `𝒜 ⊆ Y₂` (`univ ∈ 𝒜`) and
  `ℬ ⊆ 𝒪(Y₂)` (`ℋ₀ ∈ ℬ`) with `u ∈ 𝒜 → ℋ ∈ ℬ → u ∈ ℋ`. Recursively choosing bounds `g : ℕ → ℕ`
  with `C_n = {s | ∀ j < n, s j ≤ g j} ∈ 𝒜` and covering `ℋ₀ = ⋃_k {u | 0 ∈ u ∧ z_k ∈ u}` (where
  `z_k(k) = g(k) + 1`, `0` elsewhere) extracts a finite subcover `⋃_{k ∈ K} ℒ_k ∈ ℬ`; choosing
  `n > max K` forces `C_n ∈ ℒ_k` for some `k ∈ K`, contradicting `z_k ∉ C_n`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3117

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology

/-- The 3-point Alexandroff chain topology on `Fin 3`: open sets are upward-closed subsets
(`∅`, `{2}`, `{1, 2}`, `univ`). -/
@[instance_reducible]
def chain3Top : TopologicalSpace (Fin 3) where
  IsOpen W := ∀ a b : Fin 3, a ∈ W → a ≤ b → b ∈ W
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter U V hU hV a b hab hle := ⟨hU a b hab.1 hle, hV a b hab.2 hle⟩
  isOpen_sUnion S hS a b ha hle := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp ha
    exact mem_sUnion.mpr ⟨U, hUS, hS U hUS a b haU hle⟩

lemma isOpen_chain3_eq2 : @IsOpen (Fin 3) chain3Top ({(2 : Fin 3)}) := by
  intro a b ha hle
  rw [mem_singleton_iff] at ha ⊢
  subst ha
  exact le_antisymm (by omega) hle

lemma isOpen_chain3_ge1 : @IsOpen (Fin 3) chain3Top {z : Fin 3 | (1 : Fin 3) ≤ z} :=
  fun _ _ ha hle ↦ le_trans ha hle

lemma chain3_open_cases {W : Set (Fin 3)} (hW : @IsOpen (Fin 3) chain3Top W) :
    W = ∅ ∨ W = {(2 : Fin 3)} ∨ W = {z : Fin 3 | (1 : Fin 3) ≤ z} ∨ W = univ := by
  by_cases h0 : (0 : Fin 3) ∈ W
  · right; right; right
    ext z; simp only [mem_univ, iff_true]
    exact hW 0 z h0 (Fin.zero_le z)
  · by_cases h1 : (1 : Fin 3) ∈ W
    · right; right; left
      ext z
      fin_cases z
      · exact iff_of_false h0 (by decide)
      · exact iff_of_true h1 (by decide)
      · exact iff_of_true (hW 1 2 h1 (by decide)) (by decide)
    · by_cases h2 : (2 : Fin 3) ∈ W
      · right; left
        ext z
        fin_cases z
        · exact iff_of_false h0 (by decide)
        · exact iff_of_false h1 (by decide)
        · exact iff_of_true h2 rfl
      · left
        ext z
        fin_cases z
        · exact iff_of_false h0 id
        · exact iff_of_false h1 id
        · exact iff_of_false h2 id

/-- The Baire space `ℕ → ℕ` (product topology of discrete `ℕ`). -/
abbrev BaireSpace := ℕ → ℕ

/-- The poset of open subsets of `BaireSpace`. -/
abbrev OpenBaire := {U : Set BaireSpace // IsOpen U}

/-- Union of a family of open subsets of `BaireSpace`, packaged as an `OpenBaire`. -/
def openBiUnion {ι : Type*} (S : Set ι) (f : ι → OpenBaire) : OpenBaire :=
  ⟨⋃ i ∈ S, (f i).val, isOpen_biUnion fun i _ ↦ (f i).property⟩

/-- The Scott topology on `OpenBaire`. -/
@[instance_reducible]
def scottTop : TopologicalSpace OpenBaire where
  IsOpen ℋ :=
    (∀ u ∈ ℋ, ∀ v : OpenBaire, u.val ⊆ v.val → v ∈ ℋ) ∧
    (∀ 𝒰 : Set OpenBaire, openBiUnion 𝒰 id ∈ ℋ →
      ∃ F : Finset OpenBaire, (∀ u ∈ F, u ∈ 𝒰) ∧ openBiUnion (F : Set OpenBaire) id ∈ ℋ)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨∅, by simp, trivial⟩⟩
  isOpen_inter ℋ₁ ℋ₂ h₁ h₂ := by
    refine ⟨fun u hu v huv ↦ ⟨h₁.1 u hu.1 v huv, h₂.1 u hu.2 v huv⟩, fun 𝒰 hU ↦ ?_⟩
    obtain ⟨F₁, hF₁sub, hF₁mem⟩ := h₁.2 𝒰 hU.1
    obtain ⟨F₂, hF₂sub, hF₂mem⟩ := h₂.2 𝒰 hU.2
    classical
    refine ⟨F₁ ∪ F₂, fun u hu ↦ ?_, ?_, ?_⟩
    · rcases Finset.mem_union.mp hu with h | h
      · exact hF₁sub u h
      · exact hF₂sub u h
    · refine h₁.1 _ hF₁mem _ ?_
      exact biUnion_subset_biUnion_left fun u hu ↦ Finset.mem_coe.mpr (Finset.mem_union_left F₂ hu)
    · refine h₂.1 _ hF₂mem _ ?_
      exact biUnion_subset_biUnion_left fun u hu ↦ Finset.mem_coe.mpr (Finset.mem_union_right F₁ hu)
  isOpen_sUnion S hS := by
    refine ⟨fun u hu v huv ↦ ?_, fun 𝒰 hU ↦ ?_⟩
    · obtain ⟨ℋ, hℋS, huℋ⟩ := mem_sUnion.mp hu
      exact mem_sUnion.mpr ⟨ℋ, hℋS, (hS ℋ hℋS).1 u huℋ v huv⟩
    · obtain ⟨ℋ, hℋS, hUℋ⟩ := mem_sUnion.mp hU
      obtain ⟨F, hFsub, hFmem⟩ := (hS ℋ hℋS).2 𝒰 hUℋ
      exact ⟨F, hFsub, mem_sUnion.mpr ⟨ℋ, hℋS, hFmem⟩⟩

/-- The counterexample domain `Y = BaireSpace ⊕ OpenBaire`. -/
abbrev SumY := BaireSpace ⊕ OpenBaire

/-- The disjoint union topology on `SumY`. -/
@[instance_reducible]
def sumYTop : TopologicalSpace SumY :=
  @instTopologicalSpaceSum BaireSpace OpenBaire inferInstance scottTop

/-- For `f ∈ C(SumY, Fin 3)`, the open subset `{y₁ | f (inl y₁) = 2}` of `BaireSpace`. -/
def leftOpen (f : @ContinuousMap SumY (Fin 3) sumYTop chain3Top) : OpenBaire :=
  ⟨{y₁ : BaireSpace | f (Sum.inl y₁) = 2}, by
    let : TopologicalSpace OpenBaire := scottTop
    let : TopologicalSpace SumY := sumYTop
    let : TopologicalSpace (Fin 3) := chain3Top
    have hc : Continuous (fun y₁ : BaireSpace ↦ f (Sum.inl y₁)) :=
      f.continuous.comp continuous_inl
    exact isOpen_chain3_eq2.preimage hc⟩

/-- The evaluation-membership set `𝒲 = {f ∈ C(SumY, Fin 3) | 1 ≤ f (inr (leftOpen f))}`. -/
def evalSet : Set (@ContinuousMap SumY (Fin 3) sumYTop chain3Top) :=
  {f | (1 : Fin 3) ≤ f (Sum.inr (leftOpen f))}

/-- Part 1: `evalSet` is open in `greatestSplittingTopology SumY (Fin 3)`. -/
lemma isOpen_greatestSplitting_evalSet :
    @IsOpen (@ContinuousMap SumY (Fin 3) sumYTop chain3Top)
      (@greatestSplittingTopology SumY (Fin 3) sumYTop chain3Top) evalSet := by
  let : TopologicalSpace OpenBaire := scottTop
  let tY : TopologicalSpace SumY := sumYTop
  let tZ : TopologicalSpace (Fin 3) := chain3Top
  let τW : TopologicalSpace (@ContinuousMap SumY (Fin 3) tY tZ) :=
    TopologicalSpace.generateFrom {evalSet}
  have hle : @greatestSplittingTopology SumY (Fin 3) tY tZ ≤ τW := by
    refine sInf_le ?_
    intro T tT g hg
    let : TopologicalSpace T := tT
    let : TopologicalSpace (@ContinuousMap SumY (Fin 3) tY tZ) := τW
    rw [continuous_generateFrom_iff]
    rintro S hS
    rw [mem_singleton_iff.mp hS]
    rw [isOpen_iff_forall_mem_open]
    intro t₀ ht₀
    let A : Set (T × BaireSpace) := {p | g (p.1, Sum.inl p.2) = 2}
    let B : Set (T × OpenBaire) := {p | (1 : Fin 3) ≤ g (p.1, Sum.inr p.2)}
    have hAo : IsOpen A :=
      isOpen_chain3_eq2.preimage
        (hg.comp (continuous_fst.prodMk (continuous_inl.comp continuous_snd)))
    have hBo : IsOpen B :=
      isOpen_chain3_ge1.preimage
        (hg.comp (continuous_fst.prodMk (continuous_inr.comp continuous_snd)))
    let Bt₀ : Set OpenBaire := {u | (t₀, u) ∈ B}
    have hBt₀_open : @IsOpen OpenBaire scottTop Bt₀ :=
      hBo.preimage (continuous_const.prodMk continuous_id)
    let At₀ : OpenBaire :=
      ⟨{y₁ : BaireSpace | (t₀, y₁) ∈ A}, hAo.preimage (continuous_const.prodMk continuous_id)⟩
    have hAt₀_mem : At₀ ∈ Bt₀ := ht₀
    let 𝒰 : Set OpenBaire := {u | ∃ N : Set T, IsOpen N ∧ t₀ ∈ N ∧ N ×ˢ u.val ⊆ A}
    have hunion : openBiUnion 𝒰 id = At₀ := by
      apply Subtype.ext
      ext y₁
      simp only [openBiUnion, id_eq, mem_iUnion, exists_prop]
      constructor
      · rintro ⟨u, ⟨N, _, ht₀N, hNA⟩, hy₁u⟩
        exact hNA ⟨ht₀N, hy₁u⟩
      · intro hy₁A
        obtain ⟨N, V, hNo, hVo, ht₀N, hy₁V, hNVsub⟩ := isOpen_prod_iff.mp hAo t₀ y₁ hy₁A
        exact ⟨⟨V, hVo⟩, ⟨N, hNo, ht₀N, hNVsub⟩, hy₁V⟩
    have hUmem : openBiUnion 𝒰 id ∈ Bt₀ := hunion.symm ▸ hAt₀_mem
    obtain ⟨F, hFsub, hFmem⟩ := hBt₀_open.2 𝒰 hUmem
    let uStar : OpenBaire := openBiUnion (F : Set OpenBaire) id
    have hchoose : ∀ u : OpenBaire, u ∈ F → ∃ N : Set T, IsOpen N ∧ t₀ ∈ N ∧ N ×ˢ u.val ⊆ A :=
      fun u hu ↦ hFsub u hu
    choose N hNo ht₀N hNA using hchoose
    let N₁ : Set T := ⋂ u ∈ F.attach, N u.val u.property
    have hN₁o : IsOpen N₁ := isOpen_biInter_finset fun u _ ↦ hNo u.val u.property
    have ht₀N₁ : t₀ ∈ N₁ := by
      simp only [N₁, mem_iInter]
      exact fun u _ ↦ ht₀N u.val u.property
    have hN₁A : N₁ ×ˢ uStar.val ⊆ A := by
      rintro ⟨t, y₁⟩ ⟨htN₁, hy₁⟩
      simp only [uStar, openBiUnion, id_eq, mem_iUnion, Finset.mem_coe] at hy₁
      obtain ⟨u, huF, hy₁u⟩ := hy₁
      have htNu : t ∈ N u huF := by
        simp only [N₁, mem_iInter] at htN₁
        exact htN₁ ⟨u, huF⟩ (Finset.mem_attach F ⟨u, huF⟩)
      exact hNA u huF ⟨htNu, hy₁u⟩
    obtain ⟨N₂, ℋ', hN₂o, hℋ'o, ht₀N₂, huStarℋ', hN₂B⟩ :=
      isOpen_prod_iff.mp hBo t₀ uStar hFmem
    refine ⟨N₁ ∩ N₂, ?_, hN₁o.inter hN₂o, ⟨ht₀N₁, ht₀N₂⟩⟩
    intro t ⟨htN₁, htN₂⟩
    let At : OpenBaire :=
      ⟨{y₁ : BaireSpace | (t, y₁) ∈ A}, hAo.preimage (continuous_const.prodMk continuous_id)⟩
    have hsub : uStar.val ⊆ At.val := fun y₁ hy₁ ↦ hN₁A ⟨htN₁, hy₁⟩
    have hAtℋ' : At ∈ ℋ' := hℋ'o.1 uStar huStarℋ' At hsub
    exact hN₂B (show (t, At) ∈ N₂ ×ˢ ℋ' from ⟨htN₂, hAtℋ'⟩)
  exact hle evalSet (TopologicalSpace.isOpen_generateFrom_of_mem (mem_singleton evalSet))

/-- Build a continuous map `SumY → Fin 3` from `u : OpenBaire` and Scott-open
`ℋ : Set OpenBaire`. -/
noncomputable def mkMap (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    @ContinuousMap SumY (Fin 3) sumYTop chain3Top := by
  classical
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  let : TopologicalSpace (Fin 3) := chain3Top
  let f : SumY → Fin 3 := fun y ↦ match y with
    | Sum.inl y₁ => if y₁ ∈ u.val then 2 else 1
    | Sum.inr v => if v ∈ ℋ then 1 else 0
  have hf : Continuous f := by
    rw [continuous_def]
    intro W hWo
    rcases chain3_open_cases hWo with rfl | rfl | rfl | rfl
    · exact isOpen_empty
    · have heq : f ⁻¹' ({(2 : Fin 3)}) = Sum.inl '' u.val := by
        ext y
        cases y with
        | inl y₁ =>
          by_cases h : y₁ ∈ u.val <;> simp [f, h]
        | inr v =>
          by_cases h : v ∈ ℋ <;> simp [f, h]
      rw [heq]
      exact isOpenMap_inl u.val u.property
    · have heq : f ⁻¹' {z : Fin 3 | (1 : Fin 3) ≤ z} =
          (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) := by
        ext y
        cases y with
        | inl y₁ =>
          by_cases h : y₁ ∈ u.val <;> simp [f, h]
        | inr v =>
          by_cases h : v ∈ ℋ <;> simp [f, h]
      rw [heq]
      exact (isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr ℋ hℋ)
    · exact isOpen_univ
  exact ⟨f, hf⟩

lemma mkMap_preimage_eq2 (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    {y : SumY | mkMap u ℋ hℋ y = 2} = Sum.inl '' u.val := by
  classical
  ext y
  cases y with
  | inl y₁ => by_cases h : y₁ ∈ u.val <;> simp [mkMap, h]
  | inr v => by_cases h : v ∈ ℋ <;> simp [mkMap, h]

lemma mkMap_preimage_ge1 (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    {y : SumY | (1 : Fin 3) ≤ mkMap u ℋ hℋ y} =
      (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) := by
  classical
  ext y
  cases y with
  | inl y₁ => by_cases h : y₁ ∈ u.val <;> simp [mkMap, h]
  | inr v => by_cases h : v ∈ ℋ <;> simp [mkMap, h]

lemma mkMap_mem_evalSet_iff (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    mkMap u ℋ hℋ ∈ evalSet ↔ u ∈ ℋ := by
  classical
  have hleft : leftOpen (mkMap u ℋ hℋ) = u := by
    apply Subtype.ext
    ext y₁
    by_cases h : y₁ ∈ u.val <;> simp [leftOpen, mkMap, h]
  change (1 : Fin 3) ≤ mkMap u ℋ hℋ (Sum.inr (leftOpen (mkMap u ℋ hℋ))) ↔ u ∈ ℋ
  rw [hleft]
  by_cases h : u ∈ ℋ <;> simp [mkMap, h]

/-- The open cylinder `{s : BaireSpace | ∀ j < n, s j ≤ g j}` packaged as an `OpenBaire`. -/
def cylOpen (n : ℕ) (g : ℕ → ℕ) : OpenBaire :=
  ⟨{s : BaireSpace | ∀ j < n, s j ≤ g j}, by
    have heq : {s : BaireSpace | ∀ j < n, s j ≤ g j} =
        ⋂ j ∈ (Finset.range n : Set ℕ), {s : BaireSpace | s j ≤ g j} := by
      ext s; simp only [mem_ofPred_eq, Finset.coe_range, mem_Iio, mem_iInter]
    rw [heq]
    refine isOpen_biInter_finset fun j _ ↦ ?_
    exact (isOpen_discrete {k : ℕ | k ≤ g j}).preimage (continuous_apply (A := fun _ ↦ ℕ) j)⟩

/-- From a Scott-open `𝒜 ⊆ OpenBaire` containing `univ`, recursively build `g : ℕ → ℕ` such that
`cylOpen n g ∈ 𝒜` for every `n : ℕ`. -/
lemma exists_bound_cylOpen {𝒜 : Set OpenBaire} (h𝒜 : @IsOpen OpenBaire scottTop 𝒜)
    (huniv : (⟨univ, isOpen_univ⟩ : OpenBaire) ∈ 𝒜) :
    ∃ g : ℕ → ℕ, ∀ n : ℕ, cylOpen n g ∈ 𝒜 := by
  have hstep : ∀ (n : ℕ) (f : ℕ → ℕ), cylOpen n f ∈ 𝒜 →
      ∃ m : ℕ, cylOpen (n + 1) (fun j ↦ if j = n then m else f j) ∈ 𝒜 := by
    intro n f hf
    let 𝒰 : Set OpenBaire :=
      range fun m : ℕ ↦ cylOpen (n + 1) (fun j ↦ if j = n then m else f j)
    have hunion : openBiUnion 𝒰 id = cylOpen n f := by
      apply Subtype.ext
      ext s
      simp only [openBiUnion, id_eq, mem_iUnion, exists_prop, 𝒰, mem_range]
      constructor
      · rintro ⟨_, ⟨m, rfl⟩, hs⟩
        intro j hj
        have hjm := hs j (Nat.lt_succ_of_lt hj)
        simpa only [ge_iff_le, Nat.ne_of_lt hj, ↓reduceIte] using hjm
      · intro hs
        refine ⟨_, ⟨s n, rfl⟩, fun j hj ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
        · simpa only [Nat.ne_of_lt hlt, ↓reduceIte] using hs j hlt
        · simp only [↓reduceIte, Std.le_refl]
    obtain ⟨F, hFsub, hFmem⟩ := h𝒜.2 𝒰 (hunion.symm ▸ hf)
    have hchoose : ∀ u : OpenBaire, u ∈ F →
        ∃ m : ℕ, cylOpen (n + 1) (fun j ↦ if j = n then m else f j) = u :=
      fun u hu ↦ hFsub u hu
    choose idx hidx using hchoose
    let M : ℕ := F.attach.sup fun u ↦ idx u.val u.property
    refine ⟨M, h𝒜.1 _ hFmem _ ?_⟩
    intro s hs
    simp only [openBiUnion, id_eq, mem_iUnion, Finset.mem_coe] at hs
    obtain ⟨u, huF, hsu⟩ := hs
    rw [← hidx u huF] at hsu
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
    · have h1 := hsu j hj
      simpa only [Nat.ne_of_lt hlt, ↓reduceIte, ge_iff_le] using h1
    · have h1 : s j ≤ idx u huF := by simpa only [↓reduceIte] using hsu j hj
      have h2 : idx u huF ≤ M := Finset.le_sup (f := fun x : {x // x ∈ F} ↦ idx x.val x.property)
        (Finset.mem_attach F ⟨u, huF⟩)
      simpa only [↓reduceIte, ge_iff_le] using le_trans h1 h2
  let State (n : ℕ) := {f : ℕ → ℕ // cylOpen n f ∈ 𝒜}
  let base : State 0 := ⟨fun _ ↦ 0, by
    have : cylOpen 0 (fun _ ↦ 0) = ⟨univ, isOpen_univ⟩ := by
      apply Subtype.ext; ext s; simp only [cylOpen, not_lt_zero, nonpos_iff_eq_zero,
          IsEmpty.forall_iff, implies_true, ofPred_true, mem_univ]
    rw [this]; exact huniv⟩
  let next : ∀ n : ℕ, State n → State (n + 1) := fun n st ↦
    let m := Classical.choose (hstep n st.val st.property)
    ⟨fun j ↦ if j = n then m else st.val j, Classical.choose_spec (hstep n st.val st.property)⟩
  let seq : ∀ n : ℕ, State n := fun n ↦ Nat.rec base next n
  have hagree : ∀ (n m j : ℕ), j < n → n ≤ m → (seq m).val j = (seq n).val j := by
    intro n m j hjn hnm
    induction hnm with
    | refl => rfl
    | @step k hnk ih =>
      have hne : j ≠ k := Nat.ne_of_lt (lt_of_lt_of_le hjn hnk)
      have hval : (seq (k + 1)).val j = (seq k).val j := by
        change (if j = k then _ else (seq k).val j) = (seq k).val j
        simp only [hne, ↓reduceIte]
      exact hval.trans ih
  refine ⟨fun j ↦ (seq (j + 1)).val j, fun n ↦ ?_⟩
  have heq : cylOpen n (fun j ↦ (seq (j + 1)).val j) = cylOpen n (seq n).val := by
    apply Subtype.ext
    ext s
    change (∀ j < n, s j ≤ (seq (j + 1)).val j) ↔ ∀ j < n, s j ≤ (seq n).val j
    constructor <;> intro hs j hj
    · rw [hagree (j + 1) n j (Nat.lt_succ_self j) hj]; exact hs j hj
    · rw [← hagree (j + 1) n j (Nat.lt_succ_self j) hj]; exact hs j hj
  rw [heq]
  exact (seq n).property

/-- Any point in an open set of `TopologicalSpace.generateFrom g` lies in a finite intersection
of subbasic sets from `g` contained in `U`. -/
lemma generateOpen_mem_fin_inter {α : Type*} {g : Set (Set α)} {U : Set α}
    (hU : TopologicalSpace.GenerateOpen g U) {x : α} (hx : x ∈ U) :
    ∃ 𝒯 : Set (Set α), 𝒯 ⊆ g ∧ 𝒯.Finite ∧ x ∈ ⋂₀ 𝒯 ∧ ⋂₀ 𝒯 ⊆ U := by
  induction hU with
  | basic s hs =>
    exact ⟨{s}, singleton_subset_iff.mpr hs, finite_singleton s, by simpa using hx, by simp⟩
  | univ => exact ⟨∅, empty_subset _, finite_empty, by simp, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨𝒯₁, h1sub, h1fin, hx1, h1s⟩ := ihs hx.1
    obtain ⟨𝒯₂, h2sub, h2fin, hx2, h2t⟩ := iht hx.2
    refine ⟨𝒯₁ ∪ 𝒯₂, union_subset h1sub h2sub, h1fin.union h2fin, ?_, ?_⟩
    · simp only [sInter_union, mem_inter_iff]; exact ⟨hx1, hx2⟩
    · simp only [sInter_union]; exact inter_subset_inter h1s h2t
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨𝒯, hsub, hfin, hx𝒯, h𝒯s⟩ := ih s hsS hxs
    exact ⟨𝒯, hsub, hfin, hx𝒯, h𝒯s.trans (subset_sUnion_of_mem hsS)⟩

/-- Principal Scott-open filter `{u : OpenBaire | x ∈ u.val}`. -/
lemma isOpen_scott_evalPoint (x : BaireSpace) :
    @IsOpen OpenBaire scottTop {u | x ∈ u.val} := by
  refine ⟨fun u hu v huv ↦ huv hu, fun 𝒰 hU ↦ ?_⟩
  simp only [openBiUnion, id_eq, mem_ofPred_eq, mem_iUnion] at hU
  obtain ⟨u, hu𝒰, hxu⟩ := hU
  exact ⟨{u}, fun v hv ↦ (Finset.mem_singleton.mp hv) ▸ hu𝒰,
    mem_iUnion₂.mpr ⟨u, Finset.mem_coe.mpr (Finset.mem_singleton_self u), hxu⟩⟩

/-- Scott-open set `{u : OpenBaire | x ∈ u.val ∧ y ∈ u.val}`. -/
lemma isOpen_scott_evalPair (x y : BaireSpace) :
    @IsOpen OpenBaire scottTop {u | x ∈ u.val ∧ y ∈ u.val} := by
  let : TopologicalSpace OpenBaire := scottTop
  exact (isOpen_scott_evalPoint x).inter (isOpen_scott_evalPoint y)

/-- Covering `{u | 0 ∈ u}` by `{u | 0 ∈ u ∧ z_k ∈ u}` where `z_k` is `g k + 1` at `k` and `0`
elsewhere. -/
lemma iUnion_evalPair_eq (g : ℕ → ℕ) :
    (⋃ k : ℕ, {u : OpenBaire | (fun _ ↦ 0) ∈ u.val ∧
      (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val}) =
    {u : OpenBaire | (fun _ ↦ 0) ∈ u.val} := by
  ext u
  simp only [mem_iUnion, mem_ofPred_eq]
  constructor
  · rintro ⟨_, hx₀, _⟩; exact hx₀
  · intro hx₀
    have hnhds : u.val ∈ 𝓝 (fun _ : ℕ ↦ (0 : ℕ)) := u.property.mem_nhds hx₀
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, hIsub⟩ := hnhds
    let k : ℕ := I.sup id + 1
    have hkI : k ∉ I := by
      intro hk
      have hle : k ≤ I.sup id := Finset.le_sup (f := id) hk
      omega
    refine ⟨k, hx₀, hIsub ?_⟩
    intro j hj
    have hjk : j ≠ k := fun heq ↦ hkI (heq ▸ hj)
    have hz0 : (if j = k then g k + 1 else 0) = (0 : ℕ) := by simp only [hjk, ↓reduceIte]
    dsimp only
    rw [hz0]
    exact mem_of_mem_nhds (ht j)

/-- Pulling back a Scott-open family `H` of open sets in `SumY` along `u ↦ Sum.inl '' u` gives a
Scott-open set in `OpenBaire`. -/
lemma isOpen_scott_inl_pullback (H : Set (Set SumY))
    (hHup : ∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY sumYTop V → U ⊆ V → V ∈ H)
    (hHscott : ∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY sumYTop U) → ⋃₀ 𝒰 ∈ H →
      ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H) :
    @IsOpen OpenBaire scottTop {u : OpenBaire | Sum.inl '' u.val ∈ H} := by
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  refine ⟨fun u hu v huv ↦ hHup _ hu _ (isOpenMap_inl v.val v.property) (image_mono huv),
    fun 𝒰 hU ↦ ?_⟩
  let 𝒱 : Set (Set SumY) := (fun u : OpenBaire ↦ Sum.inl '' u.val) '' 𝒰
  have h𝒱open : ∀ V ∈ 𝒱, IsOpen V := by
    rintro _ ⟨u, _, rfl⟩; exact isOpenMap_inl u.val u.property
  have h𝒱union : ⋃₀ 𝒱 = Sum.inl '' (openBiUnion 𝒰 id).val := by
    ext y
    constructor
    · rintro ⟨_, ⟨u, hu, rfl⟩, x, hx, rfl⟩
      exact ⟨x, mem_iUnion₂.mpr ⟨u, hu, hx⟩, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp hx
      exact ⟨Sum.inl '' u.val, ⟨u, hu, rfl⟩, x, hxu, rfl⟩
  obtain ⟨G, hGsub, hGmem⟩ := hHscott 𝒱 h𝒱open (h𝒱union.symm ▸ hU)
  have hch : ∀ V : Set SumY, V ∈ G → ∃ u ∈ 𝒰, Sum.inl '' u.val = V := fun V hV ↦ hGsub V hV
  choose pre hpre𝒰 hpreEq using hch
  classical
  let F : Finset OpenBaire := G.attach.image fun V ↦ pre V.val V.property
  refine ⟨F, ?_, ?_⟩
  · intro u hu
    obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hu
    exact hpre𝒰 V.val V.property
  · refine hHup _ hGmem _ (isOpenMap_inl _ (openBiUnion _ id).property) ?_
    intro y hy
    obtain ⟨V, hVG, hyV⟩ := mem_iUnion₂.mp hy
    rw [← hpreEq V hVG] at hyV
    obtain ⟨y₁, hy₁, rfl⟩ := hyV
    refine ⟨y₁, mem_iUnion₂.mpr ⟨pre V hVG, Finset.mem_coe.mpr ?_, hy₁⟩, rfl⟩
    exact Finset.mem_image.mpr ⟨⟨V, hVG⟩, Finset.mem_attach G ⟨V, hVG⟩, rfl⟩

/-- Extracting a finite subcover `K : Finset ℕ` of `{u | 0 ∈ u}` from a Scott-open family `H` on
`SumY` containing `(inl '' univ) ∪ (inr '' {u | 0 ∈ u})`. -/
lemma exists_finset_scott_inr_subcover (g : ℕ → ℕ) (H : Set (Set SumY))
    (hHup : ∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY sumYTop V → U ⊆ V → V ∈ H)
    (hHscott : ∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY sumYTop U) → ⋃₀ 𝒰 ∈ H →
      ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H)
    (hmem : (Sum.inl '' (univ : Set BaireSpace)) ∪
      (Sum.inr '' {u : OpenBaire | (fun _ ↦ 0) ∈ u.val}) ∈ H) :
    ∃ K : Finset ℕ,
      (Sum.inl '' (univ : Set BaireSpace)) ∪
        (Sum.inr '' (⋃ k ∈ K, {u : OpenBaire | (fun _ ↦ 0) ∈ u.val ∧
          (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val})) ∈ H := by
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  let ℒ : ℕ → Set OpenBaire := fun k ↦
    {u | (fun _ ↦ 0) ∈ u.val ∧ (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val}
  have hℒo : ∀ k : ℕ, IsOpen (ℒ k) := fun k ↦ isOpen_scott_evalPair _ _
  let 𝒱 : Set (Set SumY) :=
    insert (Sum.inl '' (univ : Set BaireSpace)) (range fun k : ℕ ↦ Sum.inr '' ℒ k)
  have h𝒱open : ∀ V ∈ 𝒱, IsOpen V := by
    rintro V (rfl | ⟨k, rfl⟩)
    · exact isOpenMap_inl univ isOpen_univ
    · exact isOpenMap_inr (ℒ k) (hℒo k)
  have h𝒱union : ⋃₀ 𝒱 = (Sum.inl '' (univ : Set BaireSpace)) ∪
      (Sum.inr '' {u : OpenBaire | (fun _ ↦ 0) ∈ u.val}) := by
    rw [← iUnion_evalPair_eq g]
    ext y
    cases y with
    | inl y₁ => simp [𝒱]
    | inr v => simp [𝒱, ℒ]
  obtain ⟨G, hGsub, hGmem⟩ := hHscott 𝒱 h𝒱open (h𝒱union.symm ▸ hmem)
  classical
  let G' : Finset (Set SumY) := G.filter fun V ↦ ∃ k : ℕ, Sum.inr '' ℒ k = V
  have hG' : ∀ V ∈ G', ∃ k : ℕ, Sum.inr '' ℒ k = V := fun V hV ↦ (Finset.mem_filter.mp hV).2
  let K : Finset ℕ := G'.attach.image fun V ↦ Classical.choose (hG' V.val V.property)
  refine ⟨K, hHup _ hGmem _ ?_ ?_⟩
  · exact (isOpenMap_inl univ isOpen_univ).union
      (isOpenMap_inr _ (isOpen_biUnion fun k _ ↦ hℒo k))
  · intro y hy
    obtain ⟨V, hVG, hyV⟩ := mem_iUnion₂.mp hy
    rcases hGsub V hVG with rfl | ⟨k, rfl⟩
    · exact Or.inl hyV
    · right
      obtain ⟨v, hv, rfl⟩ := hyV
      have hVG' : Sum.inr '' ℒ k ∈ G' := Finset.mem_filter.mpr ⟨hVG, ⟨k, rfl⟩⟩
      let k' := Classical.choose (hG' _ hVG')
      have hk'eq : Sum.inr '' ℒ k' = Sum.inr '' ℒ k := Classical.choose_spec (hG' _ hVG')
      have hvk' : v ∈ ℒ k' := by
        have hmem' : (Sum.inr v : SumY) ∈ Sum.inr '' ℒ k := ⟨v, hv, rfl⟩
        rw [← hk'eq] at hmem'
        obtain ⟨v', hv', heq⟩ := hmem'
        exact (Sum.inr.inj heq) ▸ hv'
      refine ⟨v, mem_iUnion₂.mpr ⟨k', ?_, hvk'⟩, rfl⟩
      exact Finset.mem_image.mpr ⟨⟨Sum.inr '' ℒ k, hVG'⟩, Finset.mem_attach G' _, rfl⟩

/-- Part 2: `evalSet` is NOT open in `isbellTopology SumY (Fin 3)`. -/
lemma not_isOpen_isbell_evalSet :
    ¬ @IsOpen (@ContinuousMap SumY (Fin 3) sumYTop chain3Top)
        (@isbellTopology SumY (Fin 3) sumYTop chain3Top) evalSet := by
  intro hOpen
  let : TopologicalSpace OpenBaire := scottTop
  let tY : TopologicalSpace SumY := sumYTop
  let tZ : TopologicalSpace (Fin 3) := chain3Top
  let x₀ : BaireSpace := fun _ ↦ 0
  let ℋ₀ : Set OpenBaire := {u | x₀ ∈ u.val}
  have hℋ₀_open : @IsOpen OpenBaire scottTop ℋ₀ := isOpen_scott_evalPoint x₀
  let uUniv : OpenBaire := ⟨univ, isOpen_univ⟩
  let f₀ := mkMap uUniv ℋ₀ hℋ₀_open
  have hf₀_mem : f₀ ∈ evalSet := (mkMap_mem_evalSet_iff uUniv ℋ₀ hℋ₀_open).mpr trivial
  obtain ⟨𝒯, h𝒯sub, h𝒯fin, hf₀𝒯, h𝒯eval⟩ := generateOpen_mem_fin_inter hOpen hf₀_mem
  have hgen : ∀ S ∈ 𝒯, ∃ (H : Set (Set SumY)) (W : Set (Fin 3)),
      (∀ U ∈ H, @IsOpen SumY tY U) ∧
      (∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY tY V → U ⊆ V → V ∈ H) ∧
      (∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY tY U) → ⋃₀ 𝒰 ∈ H →
        ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H) ∧
      @IsOpen (Fin 3) tZ W ∧ S = {f | {y : SumY | f y ∈ W} ∈ H} :=
    fun S hS ↦ h𝒯sub hS
  choose H W hHopen hHup hHscott hWopen hSeq using hgen
  let 𝒜 : Set OpenBaire :=
    ⋂ S ∈ h𝒯fin.toFinset.attach,
      if W S.val (h𝒯fin.mem_toFinset.mp S.property) = {(2 : Fin 3)} then
        {u : OpenBaire | Sum.inl '' u.val ∈ H S.val (h𝒯fin.mem_toFinset.mp S.property)}
      else univ
  have h𝒜_open : @IsOpen OpenBaire scottTop 𝒜 := by
    refine isOpen_biInter_finset fun S _ ↦ ?_
    by_cases hW2 : W S.val (h𝒯fin.mem_toFinset.mp S.property) = {(2 : Fin 3)}
    · simp only [hW2, ↓reduceIte]
      have hS := h𝒯fin.mem_toFinset.mp S.property
      exact isOpen_scott_inl_pullback (H S.val hS) (hHup S.val hS) (hHscott S.val hS)
    · simp only [hW2, ↓reduceIte]; exact isOpen_univ
  have huUniv_𝒜 : uUniv ∈ 𝒜 := by
    simp only [𝒜, mem_iInter]
    intro S _
    have hS := h𝒯fin.mem_toFinset.mp S.property
    by_cases hW2 : W S.val hS = {(2 : Fin 3)}
    · simp only [hW2, ↓reduceIte, mem_ofPred_eq]
      have hfS : f₀ ∈ S.val := hf₀𝒯 S.val hS
      rw [hSeq S.val hS, hW2] at hfS
      simpa [f₀, mkMap_preimage_eq2] using hfS
    · simp only [hW2, ↓reduceIte, mem_univ]
  let ℬ : Set (Set OpenBaire) :=
    {ℋ | @IsOpen OpenBaire scottTop ℋ ∧
      ∀ S : {S // S ∈ h𝒯fin.toFinset},
        W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} →
        (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) ∈
          H S.val (h𝒯fin.mem_toFinset.mp S.property)}
  have hℋ₀_ℬ : ℋ₀ ∈ ℬ := by
    refine ⟨hℋ₀_open, fun S hW1 ↦ ?_⟩
    have hS := h𝒯fin.mem_toFinset.mp S.property
    have hfS : f₀ ∈ S.val := hf₀𝒯 S.val hS
    rw [hSeq S.val hS, hW1] at hfS
    simpa [f₀, mkMap_preimage_ge1] using hfS
  have hkey : ∀ u ∈ 𝒜, ∀ ℋ ∈ ℬ, u ∈ ℋ := by
    intro u hu𝒜 ℋ ⟨hℋo, hℋmem⟩
    let f := mkMap u ℋ hℋo
    have hf𝒯 : f ∈ ⋂₀ 𝒯 := by
      intro S hS
      have hSmem : S ∈ h𝒯fin.toFinset := h𝒯fin.mem_toFinset.mpr hS
      rw [hSeq S hS]
      rcases chain3_open_cases (hWopen S hS) with hW0 | hW2 | hW1 | hWuniv
      · have hf₀S : f₀ ∈ S := hf₀𝒯 S hS
        rw [hSeq S hS, hW0] at hf₀S
        have hempty : (∅ : Set SumY) ∈ H S hS := by simpa using hf₀S
        simpa only [hW0, mem_empty_iff_false, ofPred_false, mem_ofPred_eq] using hempty
      · have hS𝒜 := mem_iInter₂.mp hu𝒜 ⟨S, hSmem⟩ (Finset.mem_attach _ _)
        simp only [hW2, ↓reduceIte, mem_ofPred_eq] at hS𝒜
        simpa [f, hW2, mkMap_preimage_eq2] using hS𝒜
      · have hSℬ := hℋmem ⟨S, hSmem⟩ hW1
        simpa [f, hW1, mkMap_preimage_ge1] using hSℬ
      · have hf₀S : f₀ ∈ S := hf₀𝒯 S hS
        rw [hSeq S hS, hWuniv] at hf₀S
        have hunivH : (univ : Set SumY) ∈ H S hS := by simpa only [mem_univ, ofPred_true,
            mem_ofPred_eq] using hf₀S
        simpa only [hWuniv, mem_univ, ofPred_true, mem_ofPred_eq] using hunivH
    exact (mkMap_mem_evalSet_iff u ℋ hℋo).mp (h𝒯eval hf𝒯)
  obtain ⟨g, hg𝒜⟩ := exists_bound_cylOpen h𝒜_open huUniv_𝒜
  let z : ℕ → BaireSpace := fun k j ↦ if j = k then g k + 1 else 0
  let ℒ : ℕ → Set OpenBaire := fun k ↦ {u | x₀ ∈ u.val ∧ z k ∈ u.val}
  have hfin_per_S : ∀ S : {S // S ∈ h𝒯fin.toFinset},
      W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} →
      ∃ K : Finset ℕ,
        (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' (⋃ k ∈ K, ℒ k)) ∈
          H S.val (h𝒯fin.mem_toFinset.mp S.property) := fun S hW1 ↦
    exists_finset_scott_inr_subcover g (H S.val (h𝒯fin.mem_toFinset.mp S.property))
      (hHup S.val _) (hHscott S.val _) (hℋ₀_ℬ.2 S hW1)
  classical
  let K : Finset ℕ := h𝒯fin.toFinset.attach.biUnion fun S ↦
    if hW1 : W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} then
      Classical.choose (hfin_per_S S hW1)
    else ∅
  let ℋStar : Set OpenBaire := ⋃ k ∈ K, ℒ k
  have hℋStar_open : @IsOpen OpenBaire scottTop ℋStar :=
    isOpen_biUnion fun k _ ↦ isOpen_scott_evalPair x₀ (z k)
  have hℋStar_ℬ : ℋStar ∈ ℬ := by
    refine ⟨hℋStar_open, fun S hW1 ↦ ?_⟩
    have hS := h𝒯fin.mem_toFinset.mp S.property
    let KS := Classical.choose (hfin_per_S S hW1)
    have hKS_mem := Classical.choose_spec (hfin_per_S S hW1)
    have hKS_sub : KS ⊆ K := by
      intro k hk
      refine Finset.mem_biUnion.mpr ⟨S, Finset.mem_attach _ S, ?_⟩
      simp only [hW1, ↓reduceDIte]
      exact hk
    refine hHup S.val hS _ hKS_mem _
      ((isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr ℋStar hℋStar_open)) ?_
    refine union_subset_union_right _ (image_mono ?_)
    exact biUnion_subset_biUnion_left fun k hk ↦ hKS_sub hk
  let n : ℕ := K.sup id + 1
  have hmem : cylOpen n g ∈ ℋStar := hkey (cylOpen n g) (hg𝒜 n) ℋStar hℋStar_ℬ
  obtain ⟨k, hkK, _, hzk⟩ := mem_iUnion₂.mp hmem
  have hkn : k < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkK)
  have hle : z k k ≤ g k := hzk k hkn
  simp only [z, ↓reduceIte] at hle
  omega

/-- The shared non-concordance result for `(SumY, Fin 3)`. -/
lemma not_isZConcordant_sumY_chain3 :
    ¬ @IsZConcordant SumY (Fin 3) sumYTop chain3Top := by
  intro heq
  exact not_isOpen_isbell_evalSet (heq.symm ▸ isOpen_greatestSplitting_evalSet)

/-- **TBE-OP-3117** is false: `Fin 3` with the 3-point Alexandroff chain topology is finite, yet
`SumY = (ℕ → ℕ) ⊕ (𝒪(ℕ → ℕ), Scott)` is not `Fin 3`-concordant. -/
theorem disproved : ¬ Opit2Ch01To17.GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial := by
  intro h
  exact not_isZConcordant_sumY_chain3 (@h SumY (Fin 3) sumYTop chain3Top inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3117

end
end _Consolidated_009

-- Source: TbeOp3325.lean
section _Consolidated_010

/-!
# TBE-OP-3325: Non-compact, non-(connected locally connected) space with all `τ_f = t`

We prove `Opit2Ch01To17.GutevNoguraNonCompactNonLocConnAllSelectionTopologiesCoincide`
(Gutev–Nogura, Open Problems in Topology II, Ch. 17, Question 8, p. 165): there exists an infinite
Hausdorff space `(X, t)` with a continuous weak selection that is neither compact nor (connected
and locally connected), yet `selectionTopology f = t` for every continuous weak selection `f` on
`X`.

## Witness

Take `X := Bool × ℝ` (two disjoint copies of the real line) with the standard product topology `t`.
- `X` is infinite, Hausdorff, non-compact (continuous surjection `Prod.snd` onto `ℝ`), disconnected
  (`{false} × ℝ` is proper nonempty clopen), and admits the continuous lexicographic-minimum weak
  selection.
- For any continuous weak selection `f : X × X → X`, the strict relation
  `P = {(p, q) | p ≠ q ∧ f(p, q) = p}` is open in `X × X`, giving `t ≤ selectionTopology f`.
- Connectedness of `{(r, s) ∈ ℝ² | r < s}` and `ℝ²` forces `f` to agree with `min` or `max` on
  each copy `{b} × ℝ` and to have a constant winner between `{false} × ℝ` and `{true} × ℝ`. Thus
  every basic open set `{b} × (u, v)` is the intersection of two subbasic `selectionTopology f`-open
  rays, giving `selectionTopology f ≤ t` and hence `selectionTopology f = t`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3325

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology Filter

/-- The witness space: two disjoint copies of the real line. -/
abbrev TwoLines := Bool × ℝ

/-- The lexicographic-minimum weak selection on `Bool × ℝ`. -/
def lexSel (p : TwoLines × TwoLines) : TwoLines :=
  if p.1.1 = p.2.1 then (p.1.1, min p.1.2 p.2.2)
  else if p.1.1 = false then p.1
  else p.2

lemma lexSel_comm (x y : TwoLines) : lexSel (x, y) = lexSel (y, x) := by
  rcases x with ⟨b₁, r₁⟩
  rcases y with ⟨b₂, r₂⟩
  cases b₁ <;> cases b₂ <;> simp [lexSel, min_comm]

lemma lexSel_mem (x y : TwoLines) : lexSel (x, y) = x ∨ lexSel (x, y) = y := by
  rcases x with ⟨b₁, r₁⟩
  rcases y with ⟨b₂, r₂⟩
  cases b₁ <;> cases b₂ <;> simp only [lexSel, ↓reduceIte, Bool.false_eq_true, Prod.mk.injEq,
    true_and]
  · exact min_choice r₁ r₂
  · exact Or.inl trivial
  · exact Or.inr (by simp only [Bool.true_eq_false, ↓reduceIte])
  · exact min_choice r₁ r₂

lemma continuous_lexSel : Continuous lexSel := by
  rw [continuous_iff_continuousAt]
  rintro ⟨⟨b₁, r₁⟩, ⟨b₂, r₂⟩⟩
  let S : Set (TwoLines × TwoLines) := {p | p.1.1 = b₁ ∧ p.2.1 = b₂}
  have hSo : IsOpen S :=
    (isOpen_discrete {b₁} |>.preimage (continuous_fst.comp continuous_fst)).inter
      (isOpen_discrete {b₂} |>.preimage (continuous_fst.comp continuous_snd))
  have hSmem : ((b₁, r₁), (b₂, r₂)) ∈ S := ⟨rfl, rfl⟩
  cases b₁ <;> cases b₂
  · refine ContinuousAt.congr (f := fun p : TwoLines × TwoLines ↦ (false, min p.1.2 p.2.2)) ?_ ?_
    · exact continuousAt_const.prodMk
        ((continuous_snd.comp continuous_fst).continuousAt.min
          (continuous_snd.comp continuous_snd).continuousAt)
    · refine mem_of_superset (hSo.mem_nhds hSmem) ?_
      rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
      change c₁ = false at h1; change c₂ = false at h2
      subst h1; subst h2; simp only [lexSel, mem_ofPred_eq, ↓reduceIte]
  · refine ContinuousAt.congr (f := Prod.fst) continuous_fst.continuousAt ?_
    refine mem_of_superset (hSo.mem_nhds hSmem) ?_
    rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
    change c₁ = false at h1; change c₂ = true at h2
    subst h1; subst h2; simp only [lexSel, mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte]
  · refine ContinuousAt.congr (f := Prod.snd) continuous_snd.continuousAt ?_
    refine mem_of_superset (hSo.mem_nhds hSmem) ?_
    rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
    change c₁ = true at h1; change c₂ = false at h2
    subst h1; subst h2; simp only [lexSel, mem_ofPred_eq, Bool.true_eq_false, ↓reduceIte]
  · refine ContinuousAt.congr (f := fun p : TwoLines × TwoLines ↦ (true, min p.1.2 p.2.2)) ?_ ?_
    · exact continuousAt_const.prodMk
        ((continuous_snd.comp continuous_fst).continuousAt.min
          (continuous_snd.comp continuous_snd).continuousAt)
    · refine mem_of_superset (hSo.mem_nhds hSmem) ?_
      rintro ⟨⟨c₁, x₁⟩, ⟨c₂, x₂⟩⟩ ⟨h1, h2⟩
      change c₁ = true at h1; change c₂ = true at h2
      subst h1; subst h2; simp only [lexSel, mem_ofPred_eq, ↓reduceIte]

lemma hasWeakSelection_twoLines : HasWeakSelection TwoLines :=
  ⟨lexSel, continuous_lexSel, lexSel_comm, lexSel_mem⟩

lemma not_compactSpace_twoLines : ¬ CompactSpace TwoLines := by
  intro hcomp
  have huniv : IsCompact (univ : Set ℝ) := by
    have himg : Prod.snd '' (univ : Set TwoLines) = (univ : Set ℝ) := by
      ext r; simp only [mem_image, mem_univ, true_and, iff_true]
      exact ⟨(false, r), rfl⟩
    rw [← himg]
    exact isCompact_univ.image continuous_snd
  exact NoncompactSpace.noncompact_univ huniv

lemma not_connectedSpace_twoLines : ¬ ConnectedSpace TwoLines := by
  intro hconn
  let A : Set TwoLines := {p | p.1 = false}
  have hAcl : IsClopen A := (isClopen_discrete {false}).preimage continuous_fst
  rcases isClopen_iff.mp hAcl with hempty | huniv
  · have hmem : (false, (0 : ℝ)) ∈ (∅ : Set TwoLines) := hempty ▸ rfl
    exact hmem
  · have hmem : (true, (0 : ℝ)) ∈ A := huniv.symm ▸ trivial
    exact Bool.noConfusion hmem

/-- For any continuous weak selection `f` on a Hausdorff space, the strict selection relation
`{(p, q) | p ≠ q ∧ f(p, q) = p}` is open in `X × X`. -/
lemma isOpen_strictSel {X : Type} [TopologicalSpace X] [T2Space X] (f : X × X → X)
    (hf : Continuous f) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    IsOpen {p : X × X | p.1 ≠ p.2 ∧ f p = p.1} := by
  rw [isOpen_prod_iff]
  rintro x y ⟨hne, hfx⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
  have hpre : IsOpen (f ⁻¹' U) := hUo.preimage hf
  have hxy : (x, y) ∈ f ⁻¹' U := by
    change f (x, y) ∈ U
    rw [hfx]
    exact hxU
  obtain ⟨U', V', hU'o, hV'o, hxU', hyV', hsub⟩ := isOpen_prod_iff.mp hpre x y hxy
  refine ⟨U ∩ U', V ∩ V', hUo.inter hU'o, hVo.inter hV'o, ⟨hxU, hxU'⟩, ⟨hyV, hyV'⟩, ?_⟩
  rintro ⟨u, v⟩ ⟨⟨huU, huU'⟩, ⟨hvV, hvV'⟩⟩
  have hne' : u ≠ v := fun heq ↦ Set.disjoint_left.mp hdisj huU (heq ▸ hvV)
  have hfU : f (u, v) ∈ U := hsub ⟨huU', hvV'⟩
  refine ⟨hne', ?_⟩
  rcases hmem u v with h | h
  · exact h
  · exact False.elim (Set.disjoint_left.mp hdisj (h ▸ hfU) hvV)

/-- On each copy `{b} × ℝ`, a continuous weak selection `f` agrees with either `<` or `>`. -/
lemma line_dichotomy (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y)
    (b : Bool) :
    (∀ r s : ℝ, r < s → f ((b, r), (b, s)) = (b, r)) ∨
    (∀ r s : ℝ, r < s → f ((b, r), (b, s)) = (b, s)) := by
  let P : Set (TwoLines × TwoLines) := {p | p.1 ≠ p.2 ∧ f p = p.1}
  have hPo : IsOpen P := isOpen_strictSel f hf hmem
  let g₁ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((b, p.1), (b, p.2))
  let g₂ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((b, p.2), (b, p.1))
  have hg₁ : Continuous g₁ :=
    (continuous_const.prodMk continuous_fst).prodMk (continuous_const.prodMk continuous_snd)
  have hg₂ : Continuous g₂ :=
    (continuous_const.prodMk continuous_snd).prodMk (continuous_const.prodMk continuous_fst)
  let U₁ : Set (ℝ × ℝ) := g₁ ⁻¹' P
  let U₂ : Set (ℝ × ℝ) := g₂ ⁻¹' P
  have hU₁ : IsOpen U₁ := hPo.preimage hg₁
  have hU₂ : IsOpen U₂ := hPo.preimage hg₂
  let D : Set (ℝ × ℝ) := {p | p.1 < p.2}
  have hDconv : Convex ℝ D := by
    intro p hp q hq a b ha hb hab
    change a * p.1 + b * q.1 < a * p.2 + b * q.2
    rcases eq_or_lt_of_le ha with rfl | hap
    · simp only [zero_mul, zero_add] at hab ⊢
      rw [hab, one_mul, one_mul]; exact hq
    · have h1 : a * p.1 < a * p.2 := mul_lt_mul_of_pos_left hp hap
      have h2 : b * q.1 ≤ b * q.2 := mul_le_mul_of_nonneg_left (le_of_lt hq) hb
      linarith
  have hDconn : IsPreconnected D := hDconv.isPreconnected
  have hcov : D ⊆ U₁ ∪ U₂ := by
    rintro ⟨r, s⟩ hrs
    have hne : (b, r) ≠ (b, s) := fun h ↦ ne_of_lt hrs (congrArg Prod.snd h)
    rcases hmem (b, r) (b, s) with h | h
    · exact Or.inl ⟨hne, h⟩
    · exact Or.inr ⟨hne.symm, (hcomm (b, s) (b, r)).trans h⟩
  have hdisj : Disjoint U₁ U₂ := by
    rw [Set.disjoint_left]
    rintro ⟨r, s⟩ ⟨hne, h1⟩ ⟨_, h2⟩
    exact hne (h1.symm.trans ((hcomm (b, r) (b, s)).trans h2))
  rcases hDconn.subset_or_subset hU₁ hU₂ hdisj hcov with hsub1 | hsub2
  · exact Or.inl fun r s hrs ↦ (hsub1 (a := (r, s)) hrs).2
  · exact Or.inr fun r s hrs ↦ (hcomm (b, r) (b, s)).trans (hsub2 (a := (r, s)) hrs).2

/-- Between `{false} × ℝ` and `{true} × ℝ`, one component beats the other uniformly. -/
lemma cross_dichotomy (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    (∀ r s : ℝ, f ((false, r), (true, s)) = (false, r)) ∨
    (∀ r s : ℝ, f ((false, r), (true, s)) = (true, s)) := by
  let P : Set (TwoLines × TwoLines) := {p | p.1 ≠ p.2 ∧ f p = p.1}
  have hPo : IsOpen P := isOpen_strictSel f hf hmem
  let g₁ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((false, p.1), (true, p.2))
  let g₂ : ℝ × ℝ → TwoLines × TwoLines := fun p ↦ ((true, p.2), (false, p.1))
  have hg₁ : Continuous g₁ :=
    (continuous_const.prodMk continuous_fst).prodMk (continuous_const.prodMk continuous_snd)
  have hg₂ : Continuous g₂ :=
    (continuous_const.prodMk continuous_snd).prodMk (continuous_const.prodMk continuous_fst)
  let U₁ : Set (ℝ × ℝ) := g₁ ⁻¹' P
  let U₂ : Set (ℝ × ℝ) := g₂ ⁻¹' P
  have hU₁ : IsOpen U₁ := hPo.preimage hg₁
  have hU₂ : IsOpen U₂ := hPo.preimage hg₂
  have hcov : (univ : Set (ℝ × ℝ)) ⊆ U₁ ∪ U₂ := by
    rintro ⟨r, s⟩ _
    have hne : (false, r) ≠ (true, s) := fun h ↦ Bool.false_ne_true (congrArg Prod.fst h)
    rcases hmem (false, r) (true, s) with h | h
    · exact Or.inl ⟨hne, h⟩
    · exact Or.inr ⟨hne.symm, (hcomm (true, s) (false, r)).trans h⟩
  have hdisj : Disjoint U₁ U₂ := by
    rw [Set.disjoint_left]
    rintro ⟨r, s⟩ ⟨hne, h1⟩ ⟨_, h2⟩
    exact hne (h1.symm.trans ((hcomm (false, r) (true, s)).trans h2))
  rcases isPreconnected_univ.subset_or_subset hU₁ hU₂ hdisj hcov with hsub1 | hsub2
  · exact Or.inl fun r s ↦ (hsub1 (mem_univ (r, s))).2
  · exact Or.inr fun r s ↦ (hcomm (false, r) (true, s)).trans (hsub2 (mem_univ (r, s))).2

/-- Every basic open rectangle `{b} × (u, v)` is open in `selectionTopology f`. -/
lemma isOpen_selTop_slice (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y)
    (b : Bool) (u v : ℝ) :
    @IsOpen TwoLines (selectionTopology f) ({p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v}) := by
  have hS1 : ∀ x : TwoLines,
      @IsOpen TwoLines (selectionTopology f) {y : TwoLines | y ≠ x ∧ f (y, x) = y} :=
    fun x ↦ TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)
  have hS2 : ∀ x : TwoLines,
      @IsOpen TwoLines (selectionTopology f) {y : TwoLines | y ≠ x ∧ f (x, y) = x} :=
    fun x ↦ TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨x, rfl⟩)
  have hcross :
      (∀ r s : ℝ, f ((b, r), (!b, s)) = (b, r)) ∨
      (∀ r s : ℝ, f ((b, r), (!b, s)) = (!b, s)) := by
    rcases cross_dichotomy f hf hcomm hmem with hc | hc
    · cases b
      · exact Or.inl hc
      · exact Or.inr fun r s ↦ (hcomm (true, r) (false, s)).trans (hc s r)
    · cases b
      · exact Or.inr hc
      · exact Or.inl fun r s ↦ (hcomm (true, r) (false, s)).trans (hc s r)
  rcases line_dichotomy f hf hcomm hmem b with hmin | hmax
  · have heq : {p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v} =
        {y : TwoLines | y ≠ (b, u) ∧ f ((b, u), y) = (b, u)} ∩
        {y : TwoLines | y ≠ (b, v) ∧ f (y, (b, v)) = y} := by
      ext ⟨c, r⟩
      simp only [mem_ofPred_eq, mem_inter_iff]
      constructor
      · rintro ⟨rfl, hur, hrv⟩
        refine ⟨⟨fun h ↦ ne_of_gt hur (congrArg Prod.snd h), hmin u r hur⟩,
          ⟨fun h ↦ ne_of_lt hrv (congrArg Prod.snd h), hmin r v hrv⟩⟩
      · rintro ⟨⟨hne1, hf1⟩, ⟨hne2, hf2⟩⟩
        by_cases hcb : c = b
        · subst hcb
          refine ⟨rfl, ?_, ?_⟩
          · rcases lt_trichotomy u r with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne1 rfl)
            · have h1 := (hcomm (c, u) (c, r)).trans (hmin r u hgt)
              exact False.elim (ne_of_lt hgt (congrArg Prod.snd (h1.symm.trans hf1)))
          · rcases lt_trichotomy r v with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne2 rfl)
            · have h2 := (hcomm (c, r) (c, v)).trans (hmin v r hgt)
              exact False.elim (ne_of_lt hgt (congrArg Prod.snd (h2.symm.trans hf2)))
        · have hce : c = !b := by cases b <;> cases c <;> first | rfl | exact False.elim (hcb rfl)
          subst hce
          rcases hcross with hb | hnb
          · have h2 := (hcomm (!b, r) (b, v)).trans (hb v r)
            have heq' := h2.symm.trans hf2
            exact False.elim (hcb (congrArg Prod.fst heq').symm)
          · have h1 := hnb u r
            have heq' := h1.symm.trans hf1
            exact False.elim (hcb (congrArg Prod.fst heq'))
    rw [heq]
    exact @IsOpen.inter TwoLines (selectionTopology f) _ _ (hS2 (b, u)) (hS1 (b, v))
  · have heq : {p : TwoLines | p.1 = b ∧ u < p.2 ∧ p.2 < v} =
        {y : TwoLines | y ≠ (b, v) ∧ f ((b, v), y) = (b, v)} ∩
        {y : TwoLines | y ≠ (b, u) ∧ f (y, (b, u)) = y} := by
      ext ⟨c, r⟩
      simp only [mem_ofPred_eq, mem_inter_iff]
      constructor
      · rintro ⟨rfl, hur, hrv⟩
        refine ⟨⟨fun h ↦ ne_of_lt hrv (congrArg Prod.snd h),
            (hcomm (c, v) (c, r)).trans (hmax r v hrv)⟩,
          ⟨fun h ↦ ne_of_gt hur (congrArg Prod.snd h),
            (hcomm (c, r) (c, u)).trans (hmax u r hur)⟩⟩
      · rintro ⟨⟨hne1, hf1⟩, ⟨hne2, hf2⟩⟩
        by_cases hcb : c = b
        · subst hcb
          refine ⟨rfl, ?_, ?_⟩
          · rcases lt_trichotomy u r with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne2 rfl)
            · have h2 := hmax r u hgt
              exact False.elim (ne_of_gt hgt (congrArg Prod.snd (h2.symm.trans hf2)))
          · rcases lt_trichotomy r v with hlt | rfl | hgt
            · exact hlt
            · exact False.elim (hne1 rfl)
            · have h1 := hmax v r hgt
              exact False.elim (ne_of_gt hgt (congrArg Prod.snd (h1.symm.trans hf1)))
        · have hce : c = !b := by cases b <;> cases c <;> first | rfl | exact False.elim (hcb rfl)
          subst hce
          rcases hcross with hb | hnb
          · have h2 := (hcomm (!b, r) (b, u)).trans (hb u r)
            have heq' := h2.symm.trans hf2
            exact False.elim (hcb (congrArg Prod.fst heq').symm)
          · have h1 := hnb v r
            have heq' := h1.symm.trans hf1
            exact False.elim (hcb (congrArg Prod.fst heq'))
    rw [heq]
    exact @IsOpen.inter TwoLines (selectionTopology f) _ _ (hS2 (b, v)) (hS1 (b, u))

lemma selectionTopology_eq (f : TwoLines × TwoLines → TwoLines) (hf : Continuous f)
    (hcomm : ∀ x y, f (x, y) = f (y, x)) (hmem : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    selectionTopology f = (inferInstance : TopologicalSpace TwoLines) := by
  apply le_antisymm
  · intro W hWo
    let : TopologicalSpace TwoLines := selectionTopology f
    rw [isOpen_iff_forall_mem_open]
    rintro ⟨b, r⟩ hbrW
    obtain ⟨U, V, _, hVo, hbU, hrV, hUVsub⟩ := isOpen_prod_iff.mp hWo b r hbrW
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hVo r hrV
    refine ⟨{p : TwoLines | p.1 = b ∧ r - ε < p.2 ∧ p.2 < r + ε}, ?_,
      isOpen_selTop_slice f hf hcomm hmem b (r - ε) (r + ε),
      ⟨rfl, by linarith, by linarith⟩⟩
    rintro ⟨c, s⟩ ⟨rfl, hs1, hs2⟩
    apply hUVsub ⟨hbU, hεsub ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · refine TopologicalSpace.le_generateFrom_iff_subset_isOpen.mpr ?_
    have hPo : IsOpen {p : TwoLines × TwoLines | p.1 ≠ p.2 ∧ f p = p.1} :=
      isOpen_strictSel f hf hmem
    rintro S (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · exact hPo.preimage (continuous_id.prodMk continuous_const)
    · have heq : {y : TwoLines | y ≠ x ∧ f (x, y) = x} =
          (fun y : TwoLines ↦ (x, y)) ⁻¹' {p : TwoLines × TwoLines | p.1 ≠ p.2 ∧ f p = p.1} := by
        ext y; simp only [ne_eq, ne_comm, mem_ofPred_eq, preimage_ofPred_eq]
      rw [heq]
      exact hPo.preimage (continuous_const.prodMk continuous_id)

/-- **TBE-OP-3325** is true: `Bool × ℝ` is an infinite Hausdorff space with a continuous weak
selection that is neither compact nor (connected and locally connected), yet `τ_f = t` for every
continuous weak selection `f`. -/
theorem proved : Opit2Ch01To17.GutevNoguraNonCompactNonLocConnAllSelectionTopologiesCoincide := by
  refine ⟨TwoLines, inferInstance, inferInstance, inferInstance, hasWeakSelection_twoLines,
    not_compactSpace_twoLines, fun h ↦ not_connectedSpace_twoLines h.1, ?_⟩
  exact fun f hf hcomm hmem ↦ selectionTopology_eq f hf hcomm hmem

end TopologyByExample.OpenProblems.Solutions.TbeOp3325

end
end _Consolidated_010

-- Source: TbeOp3468/GraphCover.lean
section _Consolidated_011

/-!
# Three-point covers of graphs in compactified discrete squares

A function graph on a set of size at most continuum has a second-countably parametrized
three-point cover after adjoining a point at infinity to each factor. Countable ordinal
initial segments decompose the whole square of a set of size ℵ₁ into countably many such
graphs and transposed graphs.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private structure Part (X : Type) [TopologicalSpace X] where
  M : Type
  t : TopologicalSpace M
  sc : @SecondCountableTopology M t
  val : M → Set X
  finite : ∀ m, (val m).Finite
  small : ∀ m, (val m).ncard ≤ 3
  usc : ∀ U, IsOpen U → @IsOpen M t {m | val m ⊆ U}

private def Part.map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (p : Part X) (f : X → Y) (hf : Continuous f) : Part Y where
  M := p.M
  t := p.t
  sc := p.sc
  val m := f '' p.val m
  finite m := (p.finite m).image _
  small m := (ncard_image_le (p.finite m)).trans (p.small m)
  usc U hU := by
    simpa only [image_subset_iff] using p.usc (f ⁻¹' U) (hU.preimage hf)

private theorem assemble {X ι : Type} [TopologicalSpace X] [Countable ι]
    (p : ι → Part X) (hc : ∀ x, ∃ i m, x ∈ (p i).val m) : IsLSigmaLeFin X 3 := by
  let T (i : ι) : TopologicalSpace (p i).M := (p i).t
  have hs (i : ι) : SecondCountableTopology (p i).M := (p i).sc
  let Φ (m : (Σ i, (p i).M)) := (p m.1).val m.2
  refine ⟨_, inferInstance, inferInstance, Φ, iUnion_eq_univ_iff.2 ?_,
    fun m => ⟨((p m.1).finite m.2).isCompact, (p m.1).finite m.2, (p m.1).small m.2⟩,
    fun U hU => isOpen_sigma_iff.2 (fun i => (p i).usc U hU)⟩
  intro x
  obtain ⟨i, m, hm⟩ := hc x
  exact ⟨⟨i, m⟩, hm⟩

private theorem avoids_exceptions {M α : Type} [TopologicalSpace M] {f : M → α}
    {code : α → ℝ} (hi : Injective code) (hc : Continuous (code ∘ f))
    {s : Set α} (hs : s ∈ cofinite) (m : M) :
    ∀ᶠ q in 𝓝 m, f q = f m ∨ f q ∈ s := by
  classical
  let S := sᶜ \ {f m}
  have hS := ((mem_cofinite.1 hs).subset (show S ⊆ sᶜ from sdiff_subset)).image code
  have hm : code (f m) ∈ (code '' S)ᶜ := by
    rintro ⟨a, ha, he⟩
    exact ha.2 (hi he)
  filter_upwards [hc.continuousAt.preimage_mem_nhds (hS.isClosed.isOpen_compl.mem_nhds hm)]
    with q hq
  by_contra! hn
  exact hq ⟨f q, ⟨hn.2, hn.1⟩, rfl⟩

private def triple {α X : Type} (e : α → X) (z : X) (g : α → α) (a : α) : Set (X × X) :=
  {(e a, e (g a)), (z, e (g a)), (z, z)}

private noncomputable def graphPart {α X : Type} [TopologicalSpace X] (e : α → X) (z : X)
    (hz : Tendsto e cofinite (𝓝 z)) (u : α ↪ ℝ) (g : α → α) : Part (X × X) := by
  classical
  let code (a : α) : ℝ × ℝ := (u a, u (g a))
  let t := TopologicalSpace.induced code inferInstance
  letI : TopologicalSpace α := t
  have hcode : Continuous code := continuous_induced_dom
  refine ⟨α, t, secondCountableTopology_induced _ _ _, triple e z g, ?_, ?_, ?_⟩
  · intro a
    unfold triple
    exact toFinite _
  · intro a
    unfold triple
    grw [ncard_insert_le, ncard_insert_le, ncard_singleton]
  intro U hU
  apply isOpen_iff_mem_nhds.2
  intro a ha
  change triple e z g a ⊆ U at ha
  have hzz := ha (show (z, z) ∈ triple e z g a from Or.inr (Or.inr rfl))
  have hzb := ha (show (z, e (g a)) ∈ triple e z g a from Or.inr (Or.inl rfl))
  obtain ⟨A, B, hA, hB, haA, hbB, hAB⟩ := isOpen_prod_iff.1 hU _ _ hzz
  obtain ⟨C, D, hC, _, haC, hbD, hCD⟩ := isOpen_prod_iff.1 hU _ _ hzb
  have h₁ := avoids_exceptions (f := id) u.injective (continuous_fst.comp hcode)
    (hz ((hA.inter hC).mem_nhds ⟨haA, haC⟩)) a
  have h₂ := avoids_exceptions (f := g) u.injective (continuous_snd.comp hcode)
    (hz (hB.mem_nhds hbB)) a
  filter_upwards [h₁, h₂] with q hq hq'
  change q = a ∨ e q ∈ A ∩ C at hq
  rcases hq with rfl | hq
  · exact ha
  · rcases hq' with h | h
    · rintro _ (rfl | rfl | rfl)
      · exact hCD ⟨hq.2, h ▸ hbD⟩
      · exact h ▸ hzb
      · exact hzz
    · rintro _ (rfl | rfl | rfl)
      · exact hAB ⟨hq.1, h⟩
      · exact hAB ⟨haA, h⟩
      · exact hzz

private theorem graph_enumeration {α : Type} (ha : #α = ℵ₁) :
    ∃ f : ℕ → α → α, ∀ a b : α, (∃ n, f n a = b) ∨ ∃ n, f n b = a := by
  classical
  have hw : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.1 (ha.trans hw.symm)
  let f : ℕ → α → α
    | 0, x => x
    | n + 1, x => e.symm (OmegaOne.enumIio (e x) n)
  refine ⟨f, fun a b => ?_⟩
  rcases lt_trichotomy (e a) (e b) with h | h | h
  · obtain ⟨n, hn⟩ := OmegaOne.exists_enumIio_eq h
    exact Or.inr ⟨n + 1, by simp only [hn, Equiv.symm_apply_apply, f]⟩
  · exact Or.inl ⟨0, e.injective h⟩
  · obtain ⟨n, hn⟩ := OmegaOne.exists_enumIio_eq h
    exact Or.inl ⟨n + 1, by simp only [hn, Equiv.symm_apply_apply, f]⟩

/-- Suppose the points of a space can be listed as ℵ₁ points converging along the
cofinite filter to a single point, together with that point and countably many others.
Then its square has finite-valued Lindelöf Σ degree at most three. -/
theorem square_cover_of_cofinite {X α : Type} [TopologicalSpace X] (ha : #α = ℵ₁)
    (e : α → X) (z : X) (hz : Tendsto e cofinite (𝓝 z)) (d : ℕ → X)
    (hd : ∀ x, x = z ∨ x ∈ range e ∨ x ∈ range d) : IsLSigmaLeFin (X × X) 3 := by
  classical
  obtain ⟨f, hf⟩ := graph_enumeration ha
  have hle : #α ≤ #ℝ := by simp only [ha, aleph_one_le_iff, aleph0_lt_mk]
  obtain ⟨u⟩ := (le_def _ _).1 hle
  have hne : Nonempty α := by
    by_contra! h
    have := mk_eq_zero_iff.2 h
    rw [ha] at this
    exact (aleph_pos 1).ne' this
  let g (n : Option ℕ) : X → X := n.elim id (fun k _ => d k)
  have hg (n) : Continuous (g n) := by
    cases n <;> first | exact continuous_id | exact continuous_const
  let swap (b : Bool) : X × X → X × X := if b then Prod.swap else id
  have hswap (b) : Continuous (swap b) := by
    cases b <;> first | exact continuous_id | exact continuous_swap
  let p (o : ℕ × Bool × Option ℕ × Option ℕ) : Part (X × X) :=
    (graphPart e z hz u (f o.1)).map (Prod.map (g o.2.2.1) (g o.2.2.2) ∘ swap o.2.1)
      (((hg _).prodMap (hg _)).comp (hswap _))
  apply assemble p
  rintro ⟨x, y⟩
  let D := insert z (range e)
  have cover (v : X) : ∃ i a, a ∈ D ∧ g i a = v := by
    rcases hd v with rfl | h | ⟨k, rfl⟩
    · exact ⟨none, v, Or.inl rfl, rfl⟩
    · exact ⟨none, v, Or.inr h, rfl⟩
    · exact ⟨some k, z, Or.inl rfl, rfl⟩
  obtain ⟨i, a, ha', rfl⟩ := cover x
  obtain ⟨j, b, hb', rfl⟩ := cover y
  have zip (a b : X) (ha' : a ∈ D) (hb' : b ∈ D) :
      ∃ n c t, (a, b) ∈ swap c '' triple e z (f n) t := by
    rcases ha' with rfl | ⟨a, rfl⟩ <;> rcases hb' with rfl | ⟨b, rfl⟩
    · exact ⟨0, false, hne.some, _, Or.inr (Or.inr rfl), rfl⟩
    · rcases hf b b with ⟨n, hn⟩ | ⟨n, hn⟩ <;>
        exact ⟨n, false, b, _, Or.inr (Or.inl rfl), by simp [swap, hn]⟩
    · rcases hf a a with ⟨n, hn⟩ | ⟨n, hn⟩ <;>
        exact ⟨n, true, a, _, Or.inr (Or.inl rfl), by simp [swap, hn]⟩
    · rcases hf a b with ⟨n, hn⟩ | ⟨n, hn⟩
      · exact ⟨n, false, a, _, Or.inl rfl, by simp [swap, hn]⟩
      · exact ⟨n, true, b, _, Or.inl rfl, by simp only [hn, ↓reduceIte, Prod.swap_prod_mk, swap]⟩
  obtain ⟨n, c, t, v, hv, he⟩ := zip a b ha' hb'
  exact ⟨(n, c, i, j), t, v, hv, congrArg (Prod.map (g i) (g j)) he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3468

end
end _Consolidated_011

-- Source: TbeOp3876.lean
section _Consolidated_012

/-!
# TBE-OP-3876: Alexandroff spaces containing the Sierpiński space and consonance

We prove `Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffSierpinskiConsonance`
(Georgiou–Iliadis–Mynard, *Open Problems in Topology II*, Ch. 3, Problem 8, Alexandroff case,
p. 16): if `Z` is an Alexandroff space containing a copy of the Sierpiński space `S` and `Y` is
`Z`-consonant, then `Y` is consonant.

## Proof

In fact, neither the Alexandroff nor the local-finiteness hypothesis on `Z` is needed; the
implication holds for any topological space `Z` admitting a topological embedding `e : S ↪ Z`:

1. For any inducing map `e : A → Z`, post-composition `Φ : C(Y, A) → C(Y, Z)`, `f ↦ e ∘ f`,
   pulls back both the compact-open subbase (`MapsTo (e ∘ f) K W ↔ MapsTo f K (e ⁻¹' W)`) and the
   Isbell subbase (`{y | e (f y) ∈ W} ∈ ℋ ↔ {y | f y ∈ e ⁻¹' W} ∈ ℋ`) onto the corresponding
   subbases on `C(Y, A)`. Hence `Z`-consonance of `Y` implies `A`-consonance of `Y`.
2. Taking `A` to be the Sierpiński space `S`, `Z`-consonance of `Y` implies `S`-consonance of `Y`.
3. `S`-consonance of `Y` implies `Z'`-consonance of `Y` for every topological space `Z'`:
   - Every compact-open subbasic set `{f | MapsTo f K W}` is Isbell-open via the Scott-open family
     `ℋ_K = {U | IsOpen U ∧ K ⊆ U}`.
   - Conversely, for any Scott-open `ℋ`, open `W ⊆ Z'`, and `f ∈ C(Y, Z')` with `f ⁻¹' W ∈ ℋ`,
     the continuous indicator `χ_f : Y → S` of `f ⁻¹' W` lies in the Isbell-open (hence
     compact-open) set `{φ : C(Y, S) | φ ⁻¹' {true} ∈ ℋ}`. Extracting a basic compact-open
     neighborhood `⋂ i, [K_i, O_i]` of `χ_f` and taking the compact union
     `K = ⋃ {K_i | O_i = {true}}` yields `f ∈ [K, W] ⊆ {g | g ⁻¹' W ∈ ℋ}`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3876

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Filter Topology

/-- The open sets of `sierpinskiTopology` on `Bool` are precisely `∅`, `{true}`, and `univ`. -/
lemma sierpinski_isOpen_iff (O : Set Bool) :
    @IsOpen Bool sierpinskiTopology O ↔ O = ∅ ∨ O = {true} ∨ O = univ := by
  constructor
  · intro hO
    induction hO with
    | basic s hs =>
      exact Or.inr (Or.inl hs)
    | univ =>
      exact Or.inr (Or.inr rfl)
    | inter s t _ _ ihs iht =>
      rcases ihs with rfl | rfl | rfl <;> rcases iht with rfl | rfl | rfl <;> simp
    | sUnion S _ ih =>
      by_cases huniv : (univ : Set Bool) ∈ S
      · right; right
        exact eq_univ_iff_forall.mpr fun b ↦ ⟨univ, huniv, trivial⟩
      · by_cases htrue : ({true} : Set Bool) ∈ S
        · right; left
          ext b
          constructor
          · rintro ⟨s, hsS, hbs⟩
            rcases ih s hsS with rfl | rfl | rfl
            · exact False.elim hbs
            · exact hbs
            · exact False.elim (huniv hsS)
          · intro hb
            exact ⟨{true}, htrue, hb⟩
        · left
          ext b
          simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro s hsS
          rcases ih s hsS with rfl | rfl | rfl
          · exact id
          · exact False.elim (htrue hsS)
          · exact False.elim (huniv hsS)
  · rintro (rfl | rfl | rfl)
    · exact @isOpen_empty Bool sierpinskiTopology
    · exact TopologicalSpace.isOpen_generateFrom_of_mem rfl
    · exact @isOpen_univ Bool sierpinskiTopology

/-- For an inducing map `e : A → Z`, post-composition induces the compact-open topology on
`C(Y, A)` from the compact-open topology on `C(Y, Z)`. -/
lemma compactOpen_eq_induced_postcomp
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) :
    (ContinuousMap.compactOpen : TopologicalSpace C(Y, A)) =
      TopologicalSpace.induced
        (fun f : C(Y, A) ↦ (⟨e, he.continuous⟩ : C(A, Z)).comp f)
        (ContinuousMap.compactOpen : TopologicalSpace C(Y, Z)) := by
  rw [ContinuousMap.compactOpen_eq, ContinuousMap.compactOpen_eq,
    induced_generateFrom_eq]
  congr 1
  ext S
  simp only [mem_image, mem_image2, mem_ofPred_eq]
  constructor
  · rintro ⟨K, hK, U, hU, rfl⟩
    obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.mp hU
    refine ⟨{g : C(Y, Z) | MapsTo g K W}, ⟨K, hK, W, hW, rfl⟩, ?_⟩
    ext f
    simp only [MapsTo, preimage_ofPred_eq, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        mem_ofPred_eq, mem_preimage]
  · rintro ⟨_, ⟨K, hK, W, hW, rfl⟩, rfl⟩
    refine ⟨K, hK, e ⁻¹' W, he.continuous.isOpen_preimage W hW, ?_⟩
    ext f
    simp only [MapsTo, mem_preimage, mem_ofPred_eq, preimage_ofPred_eq, ContinuousMap.comp_apply,
        ContinuousMap.coe_mk]

/-- For an inducing map `e : A → Z`, post-composition induces the Isbell topology on `C(Y, A)`
from the Isbell topology on `C(Y, Z)`. -/
lemma isbellTopology_eq_induced_postcomp
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) :
    isbellTopology Y A =
      TopologicalSpace.induced
        (fun f : C(Y, A) ↦ (⟨e, he.continuous⟩ : C(A, Z)).comp f)
        (isbellTopology Y Z) := by
  unfold isbellTopology
  rw [induced_generateFrom_eq]
  congr 1
  ext S
  simp only [mem_image, mem_ofPred_eq]
  constructor
  · rintro ⟨H, U, hH1, hH2, hH3, hU, rfl⟩
    obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.mp hU
    refine ⟨{g : C(Y, Z) | {y : Y | g y ∈ W} ∈ H},
      ⟨H, W, hH1, hH2, hH3, hW, rfl⟩, ?_⟩
    ext f
    rfl
  · rintro ⟨_, ⟨H, W, hH1, hH2, hH3, hW, rfl⟩, rfl⟩
    exact ⟨H, e ⁻¹' W, hH1, hH2, hH3, he.continuous.isOpen_preimage W hW, rfl⟩

/-- `Z`-consonance passes to every subspace (indeed every inducing preimage) of `Z`. -/
lemma isZConsonant_of_isInducing
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) (hZ : IsZConsonant Y Z) :
    IsZConsonant Y A := by
  unfold IsZConsonant at hZ ⊢
  rw [compactOpen_eq_induced_postcomp he, isbellTopology_eq_induced_postcomp he, hZ]

/-- The Isbell topology is always finer than (i.e. `≤` in Lean's topology order) the compact-open
topology. -/
lemma isbellTopology_le_compactOpen (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    isbellTopology Y Z ≤ ContinuousMap.compactOpen := by
  rw [ContinuousMap.compactOpen_eq]
  apply le_generateFrom
  rintro S ⟨K, hK, W, hW, rfl⟩
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  refine ⟨{U : Set Y | IsOpen U ∧ K ⊆ U}, W, ?_, ?_, ?_, hW, ?_⟩
  · exact fun _ h ↦ h.1
  · exact fun _ hU _ hV hUV ↦ ⟨hV, hU.2.trans hUV⟩
  · intro 𝒰 h𝒰o h𝒰mem
    have hKcov : K ⊆ ⋃ U ∈ 𝒰, U := by
      simpa only [sUnion_eq_biUnion] using h𝒰mem.2
    obtain ⟨t, ht𝒰, htfin, hKt⟩ := hK.elim_finite_subcover_image (fun U hU ↦ h𝒰o U hU) hKcov
    refine ⟨htfin.toFinset, fun U hU ↦ ht𝒰 (htfin.mem_toFinset.mp hU), ?_, ?_⟩
    · exact isOpen_biUnion fun U hU ↦ h𝒰o U (ht𝒰 (htfin.mem_toFinset.mp hU))
    · refine hKt.trans ?_
      exact biUnion_mono (fun U hU ↦ htfin.mem_toFinset.mpr hU) (fun _ _ ↦ subset_rfl)
  · ext f
    simp only [mem_ofPred_eq]
    constructor
    · intro hf
      exact ⟨f.continuous.isOpen_preimage W hW, fun y hy ↦ hf hy⟩
    · intro hf y hy
      exact hf.2 hy

/-- A space that is `S`-consonant (for the Sierpiński space `S`) is consonant. -/
lemma isConsonantSpace_of_sierpinski {Y : Type} [TopologicalSpace Y]
    (hS : @IsZConsonant Y Bool _ sierpinskiTopology) :
    IsConsonantSpace Y := by
  classical
  let _ : TopologicalSpace Bool := sierpinskiTopology
  intro Z _
  apply le_antisymm _ (isbellTopology_le_compactOpen Y Z)
  unfold isbellTopology
  apply le_generateFrom
  rintro S ⟨H, W, hH1, hH2, hH3, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro f hf
  let mkInd : C(Y, Z) → C(Y, Bool) := fun g ↦
    ⟨fun y ↦ decide (g y ∈ W), by
      rw [continuous_generateFrom_iff]
      rintro O rfl
      have hpre : (fun y : Y ↦ decide (g y ∈ W)) ⁻¹' {true} = g ⁻¹' W := by
        ext y
        simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq]
      rw [hpre]
      exact g.continuous.isOpen_preimage W hW⟩
  let SB : Set C(Y, Bool) := {φ : C(Y, Bool) | {y : Y | φ y ∈ ({true} : Set Bool)} ∈ H}
  have hSB_open_isbell : @IsOpen C(Y, Bool) (isbellTopology Y Bool) SB := by
    apply TopologicalSpace.isOpen_generateFrom_of_mem
    exact ⟨H, {true}, hH1, hH2, hH3,
      TopologicalSpace.isOpen_generateFrom_of_mem rfl, rfl⟩
  have hSB_open_co : @IsOpen C(Y, Bool) ContinuousMap.compactOpen SB := by
    rwa [hS]
  have hf_mem_SB : mkInd f ∈ SB := by
    have heq : {y : Y | mkInd f y ∈ ({true} : Set Bool)} = {y : Y | f y ∈ W} := by
      ext y
      simp only [ContinuousMap.coe_mk, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq, mkInd]
    change {y : Y | mkInd f y ∈ ({true} : Set Bool)} ∈ H
    rwa [heq]
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis
    (ContinuousMap.compactOpen_eq (X := Y) (Y := Bool))
  obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hfB, hBSB⟩ :=
    hbasis.isOpen_iff.mp hSB_open_co (mkInd f) hf_mem_SB
  have hchoose : ∀ A : F, ∃ (K : Set Y) (O : Set Bool),
      IsCompact K ∧ IsOpen O ∧ A.val = {φ : C(Y, Bool) | MapsTo φ K O} := by
    intro A
    obtain ⟨K, hK, O, hO, hA⟩ := hFsub A.property
    exact ⟨K, O, hK, hO, hA.symm⟩
  choose K_of O_of hK_of hO_of hA_of using hchoose
  have _ : Finite F := hFfin.to_subtype
  let _ : Fintype F := Fintype.ofFinite F
  let Ftrue : Finset F := Finset.univ.filter fun A : F ↦ O_of A = {true}
  let Ktot : Set Y := ⋃ A ∈ Ftrue, K_of A
  have hKtot_compact : IsCompact Ktot :=
    Ftrue.isCompact_biUnion fun A _ ↦ hK_of A
  refine ⟨{g : C(Y, Z) | MapsTo g Ktot W}, ?_,
    ContinuousMap.isOpen_setOfPred_mapsTo hKtot_compact hW, ?_⟩
  · intro g hg
    have hg_mem_B : mkInd g ∈ ⋂₀ F := by
      intro A hAF
      let A' : F := ⟨A, hAF⟩
      have hAeq : A = {φ : C(Y, Bool) | MapsTo φ (K_of A') (O_of A')} := hA_of A'
      rw [hAeq]
      rcases (sierpinski_isOpen_iff (O_of A')).mp (hO_of A') with hO | hO | hO
      · have hfA : mkInd f ∈ A := hfB A hAF
        rw [hAeq, hO] at hfA
        intro y hy
        exact False.elim (hfA hy)
      · rw [hO]
        intro y hy
        have hA'true : A' ∈ Ftrue := by simp only [Finset.mem_filter, Finset.mem_univ, hO,
            and_self, Ftrue]
        have hyKtot : y ∈ Ktot := mem_biUnion hA'true hy
        have hgyW : g y ∈ W := hg hyKtot
        simp only [ContinuousMap.coe_mk, hgyW, decide_true, mem_singleton_iff, mkInd]
      · rw [hO]
        exact mapsTo_univ _ _
    have hgSB : mkInd g ∈ SB := hBSB hg_mem_B
    have heq : {y : Y | mkInd g y ∈ ({true} : Set Bool)} = {y : Y | g y ∈ W} := by
      ext y
      simp only [ContinuousMap.coe_mk, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq, mkInd]
    change {y : Y | g y ∈ W} ∈ H
    rwa [← heq]
  · intro y hy
    obtain ⟨A, hAtrue, hyA⟩ := mem_iUnion₂.mp hy
    have hOeq : O_of A = {true} := (Finset.mem_filter.mp hAtrue).2
    have hfA : mkInd f ∈ A.val := hfB A.val A.property
    rw [hA_of A, hOeq] at hfA
    have hfy : mkInd f y ∈ ({true} : Set Bool) := hfA hyA
    simpa [mkInd] using hfy

/-- General theorem: if a topological space `Z` contains a copy of the Sierpiński space, then
every `Z`-consonant space `Y` is consonant. -/
theorem isConsonantSpace_of_sierpinski_embedding
    {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Bool → Z) (he : @IsEmbedding Bool Z sierpinskiTopology _ e)
    (hZ : IsZConsonant Y Z) :
    IsConsonantSpace Y := by
  let _ : TopologicalSpace Bool := sierpinskiTopology
  exact isConsonantSpace_of_sierpinski (isZConsonant_of_isInducing he.isInducing hZ)

/-- **TBE-OP-3876** holds: if `Z` is an Alexandroff space containing a copy of the Sierpiński
space, then `Z`-consonance of `Y` implies consonance of `Y`. -/
theorem proved : Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffSierpinskiConsonance := by
  intro Y Z _ _ _ ⟨e, he⟩ hZ
  exact isConsonantSpace_of_sierpinski_embedding e he hZ

end TopologyByExample.OpenProblems.Solutions.TbeOp3876

end
end _Consolidated_012

-- Source: TbeOp2230.lean
section _Consolidated_013

/-!
# TBE-OP-2230: finite-valued usc images of `LΣ(≤ ω)`-spaces

We prove `disproved : ¬ Opit2Ch01To17.OkunevLSigmaOmegaFiniteValuedUscImage`, a negative answer to
Question 7.5 of W. Kubiś, O. Okunev and P. J. Szeptycki, "On some classes of Lindelöf Σ-spaces",
Topology Appl. 153 (2006), recorded as Problem 13 of Okunev's chapter of *Open Problems in Topology
II*: the image of an `LΣ(≤ ω)`-space under a finite-valued upper semicontinuous map need not be an
`LΣ(≤ ω)`-space. The witness (`TbeOp2230.Construction`) is a pair of compact Hausdorff spaces
`Xsp`, `Ysp` with a map `Φ` from `Xsp` onto `Ysp` whose values have at most two points.

No published source recording this answer was found; the argument is the agents' own, adapting
the space of Example A of A. Avilés and M. Krupski (arXiv:2307.05271, a negative answer to the
neighbouring Question 7.6), and may well be known.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2230

open TopologyByExample.OpenProblems.Opit2Ch01To17

/-- The image of an `LΣ(≤ ω)`-space under a finite-valued upper semicontinuous map need not be an
`LΣ(≤ ω)`-space. -/
theorem disproved : ¬ OkunevLSigmaOmegaFiniteValuedUscImage := fun h =>
  not_lSigma_Y (h Xsp Ysp inferInstance inferInstance lSigma_X ⟨Φ, iUnion_Φ, Φ_finite, Φ_usc⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2230

end
end _Consolidated_013

-- Source: TbeOp2682.lean
section _Consolidated_014

/-!
# TBE-OP-2682: compact-metrizable-valued usc images of `LΣ(≤ ω)`-spaces

We prove `disproved : ¬ Opit2Ch01To17.OkunevLSigmaOmegaCompactMetricValuedUscImage`, a negative
answer to Problem 14 of Okunev's chapter of *Open Problems in Topology II* (the variant of Question
7.5 of Kubiś, Okunev and Szeptycki, Topology Appl. 153 (2006), for maps with compact metrizable
values). The witness of TBE-OP-2230 (`TbeOp2230.Construction`) serves: its map has values with at
most two points, which are compact and metrizable.

No published source recording this answer was found; the argument is the agents' own and may well
be known.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2682

open TopologyByExample.OpenProblems.Opit2Ch01To17 TopologyByExample.OpenProblems.Solutions.TbeOp2230

/-- The image of an `LΣ(≤ ω)`-space under a compact-metrizable-valued upper semicontinuous map need
not be an `LΣ(≤ ω)`-space. -/
theorem disproved : ¬ OkunevLSigmaOmegaCompactMetricValuedUscImage := by
  intro h
  refine not_lSigma_Y (h Xsp Ysp inferInstance inferInstance lSigma_X
    ⟨Φ, iUnion_Φ, fun x => ⟨(Φ_finite x).isCompact, ?_⟩, Φ_usc⟩)
  have := (Φ_finite x).to_subtype
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp2682

end
end _Consolidated_014

-- Source: TbeOp2893.lean
section _Consolidated_015

/-!
# Selections for `F_n(X)` and `[X]^{n+1}` give a selection for `F_{n+1}(X)`

We prove the problem `Opit2Ch01To17.GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne`
(Gutev–Nogura, *Open Problems in Topology II*, Chapter 17, Question 5): if a Hausdorff space `X`
has continuous Vietoris selections on the hyperspace `F_n(X)` of nonempty subsets with at most
`n` points and on the hyperspace `[X]^{n+1}` of subsets with exactly `n + 1` points, then it has
one on `F_{n+1}(X)`. This was proved by V. Gutev, *Selections and hyperspaces of finite sets*,
Topology Appl. 157 (2010), 83–89, for `n ≥ 2`. The argument below is written independently;
it works for every `n ≥ 1`, and the hypothesis that `X` is infinite is not used.

## Proof

Let `s` and `g` be the given selections. On sets with at most `n` points the new selection is
`s`. On an `(n + 1)`-point set `S` it is a point that is a *target of every contraction* of `S`
(see `TbeOp2893/Combinatorics.lean`): a contraction is a map sending `S` onto at most `n` points
compatibly with `s`, the way the points of `S` cluster near a set `T` with at most `n` points
whenever `S` is close to `T`. Such common targets exist (`exists_adm`); when every point of `S`
is one we take `g S`, and otherwise `s` of the set of common targets (`pick`).

Continuity at a set `T` with at most `n` points: choose disjoint open neighbourhoods of the points
of `T` on which `s` respects all subsets of `T`. Every `(n + 1)`-point set `S` close to `T` has
the map "which neighbourhood" as a contraction, and the chosen point lies in the neighbourhood
of `s T`. Continuity at an `(n + 1)`-point set `S`: the same neighbourhoods give a bijection
between `S` and any nearby `S'` which respects `s`, so the common targets correspond; continuity
of `g` handles the remaining case (`pick_map`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch01To17 (HasSymProdSelection HasExactNSelection
  ExactNSubsetSpace GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2893

variable {X : Type} [TopologicalSpace X]

/-- A Vietoris-open set containing a finite set `K` contains every closed set lying in the union
of suitable open neighbourhoods of the points of `K` and meeting each of them. -/
theorem vietoris_nhds_finset {𝒪 : Set (VietorisHyperspace X)} (h𝒪 : IsOpen 𝒪)
    {K : VietorisHyperspace X} (hK : K ∈ 𝒪) (A : Finset X) (hA : K.val = ↑A) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : VietorisHyperspace X, F.val ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, (F.val ∩ U a).Nonempty) → F ∈ 𝒪 := by
  classical
  have h : TopologicalSpace.GenerateOpen _ 𝒪 := h𝒪
  clear h𝒪
  revert hK
  induction h with
  | basic s hs =>
    intro hK
    rcases hs with ⟨V, hV, rfl⟩ | ⟨V, hV, rfl⟩
    · refine ⟨fun _ => V, fun a ha => ⟨hV, hK (by rw [hA]; exact ha)⟩, fun F hF _ => ?_⟩
      exact hF.trans (iUnion₂_subset fun _ _ => subset_rfl)
    · obtain ⟨k, hkK, hkV⟩ := hK
      have hkA : k ∈ A := by rw [hA] at hkK; exact hkK
      refine ⟨fun a => if a = k then V else univ, fun a _ => ?_, fun F _ hm => ?_⟩
      · by_cases hak : a = k
        · subst hak; simp only [↓reduceIte, hV, hkV, and_self]
        · simp only [hak, ↓reduceIte, isOpen_univ, mem_univ, and_self]
      · simpa only [mem_ofPred_eq, ↓reduceIte] using hm k hkA
  | univ => exact fun _ => ⟨fun _ => univ, by simp, fun F _ _ => mem_univ F⟩
  | inter s t _ _ ihs iht =>
    intro hK
    obtain ⟨U₁, hU₁, h₁⟩ := ihs hK.1
    obtain ⟨U₂, hU₂, h₂⟩ := iht hK.2
    refine ⟨fun a => U₁ a ∩ U₂ a, fun a ha => ⟨(hU₁ a ha).1.inter (hU₂ a ha).1,
      (hU₁ a ha).2, (hU₂ a ha).2⟩, fun F hF hm => ⟨?_, ?_⟩⟩
    · exact h₁ F (hF.trans (iUnion₂_mono fun _ _ => inter_subset_left))
        fun a ha => (hm a ha).mono (inter_subset_inter_right _ inter_subset_left)
    · exact h₂ F (hF.trans (iUnion₂_mono fun _ _ => inter_subset_right))
        fun a ha => (hm a ha).mono (inter_subset_inter_right _ inter_subset_right)
  | sUnion S _ ih =>
    intro hK
    obtain ⟨s, hs, hKs⟩ := mem_sUnion.1 hK
    obtain ⟨U, hU, h⟩ := ih s hs hKs
    exact ⟨U, hU, fun F hF hm => mem_sUnion.2 ⟨s, hs, h F hF hm⟩⟩

/-- The local form of continuity of a map on a subspace of the Vietoris hyperspace, at a finite
set. -/
theorem local_of_continuous {P : VietorisHyperspace X → Prop} {φ : {K // P K} → X}
    (hφ : Continuous φ) (K : {K // P K}) (A : Finset X) (hA : K.val.val = ↑A) {W : Set X}
    (hW : IsOpen W) (hK : φ K ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : {K // P K}, F.val.val ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, (F.val.val ∩ U a).Nonempty) → φ F ∈ W := by
  obtain ⟨𝒪, h𝒪, hpre⟩ := isOpen_induced_iff.1 (hW.preimage hφ)
  have hK𝒪 : K ∈ Subtype.val ⁻¹' 𝒪 := by rw [hpre]; exact hK
  obtain ⟨U, hU, h⟩ := vietoris_nhds_finset h𝒪 hK𝒪 A hA
  refine ⟨U, hU, fun F hF hm => ?_⟩
  have : F ∈ Subtype.val ⁻¹' 𝒪 := h F.val hF hm
  rw [hpre] at this
  exact this

section Finsets

variable [T2Space X] [Nonempty X] {n : ℕ}

/-- A nonempty finite set as a point of the hyperspace. -/
def vh (A : Finset X) (hA : A.Nonempty) : VietorisHyperspace X :=
  ⟨↑A, A.finite_toSet.isClosed, Finset.coe_nonempty.2 hA⟩

/-- The selection `s` on `F_n(X)`, read on finite sets. -/
def selF (s : SymmetricProductSpace X n → X) (A : Finset X) : X :=
  if h : A.Nonempty ∧ A.card ≤ n then
    s ⟨vh A h.1, A.finite_toSet, (Set.ncard_coe_finset A).le.trans h.2⟩
  else Classical.arbitrary X

/-- The selection `g` on `[X]^{n+1}`, read on finite sets. -/
def gF (g : ExactNSubsetSpace X (n + 1) → X) (A : Finset X) : X :=
  if h : A.Nonempty ∧ A.card = n + 1 then
    g ⟨vh A h.1, A.finite_toSet, (Set.ncard_coe_finset A).trans h.2⟩
  else Classical.arbitrary X

variable {s : SymmetricProductSpace X n → X} {g : ExactNSubsetSpace X (n + 1) → X}

theorem selF_mem (hsm : ∀ F, s F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hc : A.card ≤ n) : selF s A ∈ A := by
  unfold selF
  rw [dite_eq_left ⟨hA, hc⟩]
  have h := hsm ⟨vh A hA, A.finite_toSet, (Set.ncard_coe_finset A).le.trans hc⟩
  exact Finset.mem_coe.1 h

theorem gF_mem (hgm : ∀ F, g F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hc : A.card = n + 1) : gF g A ∈ A := by
  unfold gF
  rw [dite_eq_left ⟨hA, hc⟩]
  have h := hgm ⟨vh A hA, A.finite_toSet, (Set.ncard_coe_finset A).trans hc⟩
  exact Finset.mem_coe.1 h

/-- The local form of continuity of `s` at a finite set. -/
theorem selF_local (hs : Continuous s) {A : Finset X} (hA : A.Nonempty) (hc : A.card ≤ n)
    {W : Set X} (hW : IsOpen W) (hAW : selF s A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.Nonempty → F.card ≤ n → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → selF s F ∈ W := by
  unfold selF at hAW
  rw [dite_eq_left ⟨hA, hc⟩] at hAW
  obtain ⟨U, hU, h⟩ := local_of_continuous (P := fun K => K.val.Finite ∧ K.val.ncard ≤ n)
    (φ := s) hs _ A rfl hW hAW
  refine ⟨U, hU, fun F hF hFc hcov hm => ?_⟩
  unfold selF
  rw [dite_eq_left ⟨hF, hFc⟩]
  exact h _ hcov fun a ha => by
    obtain ⟨x, hx, hxU⟩ := hm a ha
    exact ⟨x, Finset.mem_coe.2 hx, hxU⟩

/-- The local form of continuity of `g` at a finite set. -/
theorem gF_local (hg : Continuous g) {A : Finset X} (hA : A.Nonempty) (hc : A.card = n + 1)
    {W : Set X} (hW : IsOpen W) (hAW : gF g A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.card = n + 1 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → gF g F ∈ W := by
  unfold gF at hAW
  rw [dite_eq_left ⟨hA, hc⟩] at hAW
  obtain ⟨U, hU, h⟩ := local_of_continuous (P := fun K => K.val.Finite ∧ K.val.ncard = n + 1)
    (φ := g) hg _ A rfl hW hAW
  refine ⟨U, hU, fun F hFc hcov hm => ?_⟩
  have hF : F.Nonempty := Finset.card_pos.1 (by omega)
  unfold gF
  rw [dite_eq_left ⟨hF, hFc⟩]
  exact h _ hcov fun a ha => by
    obtain ⟨x, hx, hxU⟩ := hm a ha
    exact ⟨x, Finset.mem_coe.2 hx, hxU⟩

variable [DecidableEq X]

/-- The new selection, on finite sets with at most `n + 1` points. -/
def Hfin (s : SymmetricProductSpace X n → X) (g : ExactNSubsetSpace X (n + 1) → X)
    (A : Finset X) : X :=
  if A.card ≤ n then selF s A else pick (selF s) n A (gF g A)

theorem Hfin_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (hgm : ∀ F, g F ∈ F.val.val)
    {A : Finset X} (hA : A.Nonempty) (hc : A.card ≤ n + 1) : Hfin s g A ∈ A := by
  unfold Hfin
  split_ifs with h
  · exact selF_mem hsm hA h
  · have hc' : A.card = n + 1 := by omega
    exact adm_subset _ _ _ (pick_mem_adm hn hc' (fun B _ hB hBc => selF_mem hsm hB hBc)
      (gF_mem hgm hA hc'))

/-- The local form of continuity of the new selection at a finite set. -/
theorem Hfin_local (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    (hg : Continuous g) (hgm : ∀ F, g F ∈ F.val.val) {A : Finset X} (hA : A.Nonempty)
    (hAc : A.card ≤ n + 1) {W : Set X} (hW : IsOpen W) (hAW : Hfin s g A ∈ W) :
    ∃ U : X → Set X, (∀ a ∈ A, IsOpen (U a) ∧ a ∈ U a) ∧
      ∀ F : Finset X, F.Nonempty → F.card ≤ n + 1 → ↑F ⊆ ⋃ a ∈ A, U a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ U a) → Hfin s g F ∈ W := by
  classical
  set HA := Hfin s g A with hHA_def
  have hHA : HA ∈ A := Hfin_mem hn hsm hgm hA hAc
  obtain ⟨D, hD, hDdisj⟩ := (A.finite_toSet).t2_separation
  -- shrink the neighbourhood of the chosen point into `W`
  set D' : X → Set X := fun a => if a = HA then D a ∩ W else D a with hD'_def
  have hD'o : ∀ a, IsOpen (D' a) := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact (hD a).2.inter hW
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).2
  have hD'm : ∀ a, a ∈ D' a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact ⟨(hD a).1, h ▸ hAW⟩
    · simp only [hD'_def, ite_eq_right h]; exact (hD a).1
  have hD'D : ∀ a, D' a ⊆ D a := fun a => by
    by_cases h : a = HA
    · simp only [hD'_def, ite_eq_left h]; exact inter_subset_left
    · simp only [hD'_def, ite_eq_right h]; exact subset_rfl
  have hD'W : D' HA ⊆ W := by simp only [hD'_def, ite_eq_left rfl]; exact inter_subset_right
  -- neighbourhoods from the continuity of `s` at the subsets of `A`
  choose! V hV using fun B (hB : B ⊆ A ∧ B.Nonempty ∧ B.card ≤ n) =>
    selF_local hs hB.2.1 hB.2.2 (hD'o (selF s B)) (hD'm (selF s B))
  -- neighbourhoods from the continuity of `g` at `A`
  obtain ⟨Vg, hVg, hVg'⟩ : ∃ Vg : X → Set X, (∀ a ∈ A, IsOpen (Vg a) ∧ a ∈ Vg a) ∧
      (A.card = n + 1 → ∀ F : Finset X, F.card = n + 1 → ↑F ⊆ ⋃ a ∈ A, Vg a →
        (∀ a ∈ A, ∃ x ∈ F, x ∈ Vg a) → gF g F ∈ D' (gF g A)) := by
    by_cases hA1 : A.card = n + 1
    · obtain ⟨U, hU, h⟩ := gF_local hg hA hA1 (hD'o (gF g A)) (hD'm (gF g A))
      exact ⟨U, hU, fun _ => h⟩
    · exact ⟨fun _ => univ, fun _ _ => ⟨isOpen_univ, mem_univ _⟩, fun h => absurd h hA1⟩
  set 𝔅 : X → Finset (Finset X) := fun a =>
    A.powerset.filter fun B => B.Nonempty ∧ B.card ≤ n ∧ a ∈ B with h𝔅
  have h𝔅mem : ∀ a B, B ∈ 𝔅 a ↔ (B ⊆ A ∧ B.Nonempty ∧ B.card ≤ n) ∧ a ∈ B := by
    intro a B
    simp only [h𝔅, Finset.mem_filter, Finset.mem_powerset]
    tauto
  set U : X → Set X := fun a => D' a ∩ Vg a ∩ ⋂ B ∈ 𝔅 a, V B a with hU_def
  have hUD : ∀ a, U a ⊆ D a := fun a =>
    inter_subset_left.trans (inter_subset_left.trans (hD'D a))
  have hUD' : ∀ a, U a ⊆ D' a := fun a => inter_subset_left.trans inter_subset_left
  have hUVg : ∀ a, U a ⊆ Vg a := fun a => inter_subset_left.trans inter_subset_right
  have hUV : ∀ a B, B ⊆ A → B.Nonempty → B.card ≤ n → a ∈ B → U a ⊆ V B a :=
    fun a B h1 h2 h3 h4 => inter_subset_right.trans
      (biInter_subset_of_mem ((h𝔅mem a B).2 ⟨⟨h1, h2, h3⟩, h4⟩))
  refine ⟨U, fun a ha => ⟨?_, ?_⟩, ?_⟩
  · refine ((hD'o a).inter (hVg a ha).1).inter (isOpen_biInter_finset fun B hB => ?_)
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).1
  · refine ⟨⟨hD'm a, (hVg a ha).2⟩, mem_iInter₂.2 fun B hB => ?_⟩
    obtain ⟨hB, haB⟩ := (h𝔅mem a B).1 hB
    exact ((hV B hB).1 a haB).2
  intro F hF hFc hcov hmeet
  -- the cluster map
  set ρ : X → X := fun x => if h : ∃ a ∈ A, x ∈ D a then h.choose else x with hρ_def
  have hρ : ∀ a ∈ A, ∀ x ∈ D a, ρ x = a := by
    intro a ha x hx
    have h : ∃ a ∈ A, x ∈ D a := ⟨a, ha, hx⟩
    simp only [hρ_def, dite_eq_left h]
    obtain ⟨hcA, hxc⟩ := h.choose_spec
    by_contra hne
    exact Set.disjoint_left.1 (hDdisj (Finset.mem_coe.2 hcA) (Finset.mem_coe.2 ha) hne) hxc hx
  have hρF : ∀ x ∈ F, ρ x ∈ A ∧ x ∈ U (ρ x) := by
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov (Finset.mem_coe.2 hx))
    rw [hρ a ha x (hUD a hxa)]
    exact ⟨ha, hxa⟩
  have himg : F.image ρ = A := by
    apply Finset.Subset.antisymm
    · intro v hv
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hv
      exact (hρF x hx).1
    · intro a ha
      obtain ⟨x, hx, hxU⟩ := hmeet a ha
      exact Finset.mem_image.2 ⟨x, hx, hρ a ha x (hUD a hxU)⟩
  have hsel : ∀ G ⊆ F, G.Nonempty → G.card ≤ n → selF s G ∈ G :=
    fun G _ hG hGc => selF_mem hsm hG hGc
  have hom : ∀ G ⊆ F, G.Nonempty → G.card ≤ n → ρ (selF s G) = selF s (G.image ρ) := by
    intro G hGF hG hGc
    set B := G.image ρ with hB_def
    have hBA : B ⊆ A := himg ▸ Finset.image_subset_image hGF
    have hBne : B.Nonempty := hG.image ρ
    have hBc : B.card ≤ n := Finset.card_image_le.trans hGc
    have hBmem : selF s B ∈ B := selF_mem hsm hBne hBc
    have hin : selF s G ∈ D' (selF s B) := by
      refine (hV B ⟨hBA, hBne, hBc⟩).2 G hG hGc ?_ ?_
      · intro x hx
        have hxF := hGF (Finset.mem_coe.1 hx)
        have hxB : ρ x ∈ B := Finset.mem_image_of_mem ρ (Finset.mem_coe.1 hx)
        exact mem_iUnion₂.2 ⟨ρ x, hxB,
          hUV (ρ x) B hBA hBne hBc hxB (hρF x hxF).2⟩
      · intro b hb
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hb
        exact ⟨x, hx, hUV (ρ x) B hBA hBne hBc hb (hρF x (hGF hx)).2⟩
    exact hρ _ (hBA hBmem) _ (hD'D _ hin)
  have hfin : ∀ z ∈ F, ρ z = HA → z ∈ W := by
    intro z hz h
    have := hUD' _ (hρF z hz).2
    rw [h] at this
    exact hD'W this
  have hFmem : Hfin s g F ∈ F := Hfin_mem hn hsm hgm hF hFc
  refine hfin _ hFmem ?_
  by_cases hAn : A.card ≤ n
  · have hHAeq : HA = selF s A := by simp only [hHA_def, Hfin, ite_eq_left hAn]
    rw [hHAeq]
    by_cases hFn : F.card ≤ n
    · simp only [Hfin, ite_eq_left hFn]
      rw [hom F subset_rfl hF hFn, himg]
    · have hF1 : F.card = n + 1 := by omega
      simp only [Hfin, ite_eq_right hFn]
      have hmem := pick_mem_adm hn hF1 hsel (gF_mem hgm hF hF1) (sel := selF s)
      have hcon : IsContraction (selF s) n F ρ := by
        refine ⟨by rw [himg]; exact hAn, ?_⟩
        intro G₁ h₁ G₂ h₂ hG₁ hG₂ hc₁ hc₂ hi
        rw [hom G₁ h₁ hG₁ hc₁, hom G₂ h₂ hG₂ hc₂, hi]
      obtain ⟨T, hTF, hTi, hTc⟩ := exists_transversal F ρ
      have hTc' : T.card ≤ n := hTc.trans (by rw [himg]; exact hAn)
      have hTne : T.Nonempty := nonempty_of_image_eq hF hTi
      rw [((mem_adm.1 hmem).2 ρ hcon).2 T hTF hTc' hTi, hom T hTF hTne hTc', hTi, himg]
  · have hA1 : A.card = n + 1 := by omega
    have hHAeq : HA = pick (selF s) n A (gF g A) := by simp only [hHA_def, Hfin, ite_eq_right hAn]
    rw [hHAeq]
    have hF1 : F.card = n + 1 := by
      have := Finset.card_image_le (s := F) (f := ρ)
      rw [himg] at this
      omega
    have hFn : ¬ F.card ≤ n := by omega
    simp only [Hfin, ite_eq_right hFn]
    have hinj : Set.InjOn ρ F := Finset.card_image_iff.1 (by rw [himg, hA1, hF1])
    rw [pick_map hn hF1 hinj himg hom hsel]
    congr 1
    have hgin : gF g F ∈ D' (gF g A) := by
      refine hVg' hA1 F hF1 ?_ ?_
      · intro x hx
        have hxF := Finset.mem_coe.1 hx
        exact mem_iUnion₂.2 ⟨ρ x, (hρF x hxF).1, hUVg _ (hρF x hxF).2⟩
      · intro a ha
        obtain ⟨x, hx, hxU⟩ := hmeet a ha
        exact ⟨x, hx, hUVg a hxU⟩
    exact hρ _ (gF_mem hgm hA hA1) _ (hD'D _ hgin)

end Finsets

section Selection

variable {n : ℕ}

/-- The finite set underlying a point of `F_{n+1}(X)`. -/
def toFin (K : SymmetricProductSpace X (n + 1)) : Finset X := K.prop.1.toFinset

theorem coe_toFin (K : SymmetricProductSpace X (n + 1)) : (↑(toFin K) : Set X) = K.val.val :=
  K.prop.1.coe_toFinset

theorem toFin_nonempty (K : SymmetricProductSpace X (n + 1)) : (toFin K).Nonempty :=
  K.prop.1.toFinset_nonempty.2 K.val.prop.2

theorem toFin_card (K : SymmetricProductSpace X (n + 1)) : (toFin K).card ≤ n + 1 := by
  have h := K.prop.2
  rw [Set.ncard_eq_toFinset_card _ K.prop.1] at h
  exact h

variable [T2Space X] [Nonempty X] [DecidableEq X]

/-- The new selection on `F_{n+1}(X)`. -/
def H (s : SymmetricProductSpace X n → X) (g : ExactNSubsetSpace X (n + 1) → X)
    (K : SymmetricProductSpace X (n + 1)) : X :=
  Hfin s g (toFin K)

variable {s : SymmetricProductSpace X n → X} {g : ExactNSubsetSpace X (n + 1) → X}

theorem H_mem (hn : 1 ≤ n) (hsm : ∀ F, s F ∈ F.val.val) (hgm : ∀ F, g F ∈ F.val.val)
    (K : SymmetricProductSpace X (n + 1)) : H s g K ∈ K.val.val := by
  rw [← coe_toFin]
  exact Finset.mem_coe.2 (Hfin_mem hn hsm hgm (toFin_nonempty K) (toFin_card K))

theorem continuous_H (hn : 1 ≤ n) (hs : Continuous s) (hsm : ∀ F, s F ∈ F.val.val)
    (hg : Continuous g) (hgm : ∀ F, g F ∈ F.val.val) : Continuous (H s g) := by
  classical
  refine continuous_iff_continuousAt.2 fun K => ?_
  rw [ContinuousAt, (nhds_basis_opens _).tendsto_right_iff]
  rintro W ⟨hKW, hW⟩
  obtain ⟨U, hU, h⟩ := Hfin_local hn hs hsm hg hgm (toFin_nonempty K) (toFin_card K) hW hKW
  set A := toFin K with hA_def
  set 𝒪 : Set (VietorisHyperspace X) :=
    {F | F.val ⊆ ⋃ a ∈ A, U a} ∩ ⋂ a ∈ A, {F | (F.val ∩ U a).Nonempty} with h𝒪_def
  have h𝒪 : IsOpen 𝒪 := by
    refine IsOpen.inter ?_ (isOpen_biInter_finset fun a ha => ?_)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem
        (Or.inl ⟨_, isOpen_biUnion fun a ha => (hU a ha).1, rfl⟩)
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨_, (hU a ha).1, rfl⟩)
  have hK𝒪 : K.val ∈ 𝒪 := by
    refine ⟨fun x hx => ?_, mem_iInter₂.2 fun a ha => ?_⟩
    · have hxA : x ∈ A := by rw [← Finset.mem_coe, hA_def, coe_toFin]; exact hx
      exact mem_iUnion₂.2 ⟨x, hxA, (hU x hxA).2⟩
    · have haK : a ∈ K.val.val := by rw [← coe_toFin, ← hA_def]; exact ha
      exact ⟨a, haK, (hU a ha).2⟩
  refine Filter.mem_of_superset ((h𝒪.preimage continuous_subtypeVal).mem_nhds hK𝒪) ?_
  intro F hF
  obtain ⟨hFcov, hFmeet⟩ := hF
  refine h (toFin F) (toFin_nonempty F) (toFin_card F) ?_ fun a ha => ?_
  · rw [coe_toFin]; exact hFcov
  · obtain ⟨x, hxF, hxU⟩ := mem_iInter₂.1 hFmeet a ha
    exact ⟨x, by rw [← Finset.mem_coe, coe_toFin]; exact hxF, hxU⟩

end Selection

/-- **Gutev–Nogura, Question 5, answered.** If an infinite Hausdorff space has continuous
selections on `F_n(X)` and on `[X]^{n+1}` for some `n ≥ 3`, then it has one on `F_{n+1}(X)`. -/
theorem proved : GutevNoguraFnAndExactNPlusOneSelectionImpliesFnPlusOne := by
  intro X _ n hinf hT2 hn ⟨s, hs, hsm⟩ ⟨g, hg, hgm⟩
  have : Nonempty X := hinf.nonempty
  classical
  exact ⟨H s g, continuous_H (by omega) hs hsm hg hgm, H_mem (by omega) hsm hgm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2893

end
end _Consolidated_015

-- Source: TbeOp3504.lean
section _Consolidated_016

/-!
# TBE-OP-3504: Alexandroff spaces need not have trivial `Z`-concordance

We disprove `Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffConcordanceTrivial`
(Georgiou–Iliadis–Mynard, Open Problems in Topology II, Ch. 3, Problem 9 (Alexandroff case),
p. 19) using the same counterexample `(SumY, Fin 3)` constructed in `TbeOp3117`: `Fin 3` with the
3-point upper-set topology `chain3Top` is Alexandroff (every `x : Fin 3` has smallest open
neighborhood `{y | x ≤ y}`), yet `SumY` is not `Fin 3`-concordant.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3504

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp3117

lemma isAlexandroffSpace_chain3 : @IsAlexandroffSpace (Fin 3) chain3Top := by
  intro x
  refine ⟨{y : Fin 3 | x ≤ y}, fun a b ha hle ↦ le_trans ha hle, Set.mem_ofPred_eq.mpr le_rfl, ?_⟩
  intro V hVo hxV y hxy
  exact hVo x y hxV hxy

/-- **TBE-OP-3504** is false: `(Fin 3, chain3Top)` is an Alexandroff space, yet `SumY` is not
`Fin 3`-concordant. -/
theorem disproved : ¬ Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffConcordanceTrivial := by
  intro h
  exact not_isZConcordant_sumY_chain3
    (@h SumY (Fin 3) sumYTop chain3Top isAlexandroffSpace_chain3)

end TopologyByExample.OpenProblems.Solutions.TbeOp3504

end
end _Consolidated_016

-- Source: TbeOp3468/Lower.lean
section _Consolidated_017

/-!
# The two-point obstruction

An uncountable family locally finite away from one distinguished point forces the
degree of the square to exceed two. A countable basis can account for only countably
many exceptional rows and entries in any fixed row.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private def smallUnion {α ι : Type} (F : ι → Set α) := ⋃ i, ⋃ (_ : (F i).Finite), F i

private theorem countable_smallUnion {α ι : Type} [Countable ι] (F : ι → Set α) :
    (smallUnion F).Countable :=
  countable_iUnion fun _ => countable_iUnion fun h => h.countable

private theorem subset_smallUnion {α ι : Type} (F : ι → Set α) {i : ι} (hf : (F i).Finite) :
    F i ⊆ smallUnion F := fun _ hx => mem_iUnion₂.2 ⟨i, hf, hx⟩

private theorem finite_trace_nhds {X α : Type} [TopologicalSpace X] (e : α → X) (z : X)
    (h : ∀ x ≠ z, ∃ U, IsOpen U ∧ x ∈ U ∧ (e ⁻¹' U).Finite) {F : Set X}
    (hf : F.Finite) (hz : z ∉ F) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ (e ⁻¹' U).Finite := by
  choose U ho hmem hfin using fun x : F => h x (fun he => hz (he ▸ x.property))
  refine ⟨⋃ i, U i, isOpen_iUnion ho, fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hmem _⟩, ?_⟩
  have := hf.to_subtype
  simpa only [preimage_iUnion] using finite_iUnion hfin

/-- If an uncountable family has locally finite traces away from a single point, and
that point can avoid each member, the square has no two-valued Lindelöf Σ cover. -/
theorem not_square_degree_two {X α : Type} [TopologicalSpace X] [Uncountable α]
    (e : α → X) (z : X) (hez : ∀ a, e a ≠ z)
    (hsmall : ∀ x ≠ z, ∃ U, IsOpen U ∧ x ∈ U ∧ (e ⁻¹' U).Finite)
    (havoid : ∀ a, ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ e a ∉ U) :
    ¬ IsLSigmaLeFin (X × X) 2 := by
  classical
  rintro ⟨M, tM, hM, Φ, hcov, hcard, hUsc⟩
  let B := countableBasis M
  let : Countable B := (countable_countableBasis M).to_subtype
  let N (b : B) := ⋃ m ∈ b.val, Φ m
  have net (m : M) (U : Set (X × X)) (hU : IsOpen U) (hm : Φ m ⊆ U) :
      ∃ b : B, Φ m ⊆ N b ∧ N b ⊆ U := by
    obtain ⟨b, hb, hmb, hs⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hm
      (hUsc U hU)
    exact ⟨⟨b, hb⟩, fun _ hp => mem_iUnion₂.2 ⟨m, hmb, hp⟩, iUnion₂_subset fun i hi => hs hi⟩
  let trace (q : X × X → X) (b : B) := e ⁻¹' (q '' N b)
  have force (q : X × X → X) (hq : Continuous q) (m : M) (a : α)
      (ha : a ∉ smallUnion (trace q)) (hm : e a ∈ q '' Φ m) : z ∈ q '' Φ m := by
    by_contra hn
    obtain ⟨U, hU, hFU, hf⟩ := finite_trace_nhds e z hsmall ((hcard m).2.1.image q) hn
    obtain ⟨b, hb, hb'⟩ := net m (q ⁻¹' U) (hU.preimage hq) (image_subset_iff.1 hFU)
    have ht : (trace q b).Finite :=
      hf.subset (preimage_mono (image_subset_iff.2 hb'))
    exact ha (subset_smallUnion _ ht (image_mono hb hm))
  have outside {S : Set α} (hs : S.Countable) : ∃ a, a ∉ S := by
    by_contra! h
    exact not_countable_univ (α := α) (eq_univ_of_forall h ▸ hs)
  obtain ⟨a, ha⟩ := outside (countable_smallUnion (trace Prod.fst))
  let row (b : B) := {c : α | (e a, e c) ∈ N b}
  obtain ⟨c, hc⟩ := outside (countable_smallUnion row)
  let p := (e a, e c)
  obtain ⟨m, hm⟩ := iUnion_eq_univ_iff.1 hcov p
  obtain ⟨v, hv, hvz⟩ := force Prod.fst continuous_fst m a ha ⟨p, hm, rfl⟩
  have hvp : p ≠ v := fun he => hez a ((congrArg Prod.fst he).trans hvz)
  have heq : {p, v} = Φ m := eq_of_subset_of_ncard_le (by
    rintro _ (rfl | rfl)
    · exact hm
    · exact hv)
    (by rw [ncard_pair hvp]; exact (hcard m).2.2) (hcard m).2.1
  obtain ⟨U, hU, hzU, haU⟩ := havoid a
  obtain ⟨V, hV, hcV, hfin⟩ := hsmall (e c) (hez c)
  let O := Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' V
  have hO : IsOpen O := (hU.preimage continuous_fst).union (hV.preimage continuous_snd)
  have hmO : Φ m ⊆ O := by
    rw [← heq]
    rintro _ (rfl | rfl)
    · exact Or.inr hcV
    · exact Or.inl (show _ ∈ U from hvz ▸ hzU)
  obtain ⟨b, hb, hb'⟩ := net m O hO hmO
  have hr : (row b).Finite := hfin.subset fun j hj => (hb' hj).resolve_left haU
  exact hc (subset_smallUnion row hr (hb hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp3468

end
end _Consolidated_017

-- Source: TbeOp4143.lean
section _Consolidated_018

/-!
# TBE-OP-4143: Locally finite spaces containing the Sierpiński space and consonance

We prove `Opit2Ch01To17.GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance`
(Georgiou–Iliadis–Mynard, *Open Problems in Topology II*, Ch. 3, Problem 8, locally finite case,
p. 16): if `Z` is a locally finite space containing a copy of the Sierpiński space and `Y` is
`Z`-consonant, then `Y` is consonant.

This follows directly from the general theorem
`TopologyByExample.OpenProblems.Solutions.TbeOp3876.isConsonantSpace_of_sierpinski_embedding`,
which requires only that `Z` contain a topological copy of the Sierpiński space.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4143

open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp3876

/-- **TBE-OP-4143** holds: if `Z` is a locally finite space containing a copy of the Sierpiński
space, then `Z`-consonance of `Y` implies consonance of `Y`. -/
theorem proved : Opit2Ch01To17.GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance := by
  intro Y Z _ _ _ ⟨e, he⟩ hZ
  exact isConsonantSpace_of_sierpinski_embedding e he hZ

end TopologyByExample.OpenProblems.Solutions.TbeOp4143

end
end _Consolidated_018

-- Source: TbeOp1756.lean
section _Consolidated_019

/-!
# Meagre-additive subsets of `[0, 1]` have meagre-additive binary expansions

Problem TBE-OP-1756 (Tsaban's survey in *Open Problems in Topology II*, Problem 12.6, category
part) asks: if `X ⊆ [0, 1]` is meagre-additive in `ℝ`, is the set of all binary expansions of
points of `X` meagre-additive in the Cantor group `({0, 1}^ℕ, xor)`? The answer is yes, by a
theorem of T. Weiss (*Bull. Pol. Acad. Sci. Math.* 57 (2009), 91–99, Theorem 10).

The proof follows Weiss's: rotate `X` so that a meagre `F_σ` hull avoids the dyadic rationals,
show that the expansions of the rotated set have meagre xor-sum with the basic meagre sets
`B e 0`, extract a combinatorial description of these expansions, and undo the rotation, which
costs one carry. Two departures: the gap estimate is stated with floors of reals rather than
with runs of digits, and the final step (Weiss's appeal to his Claim 2) is replaced by grouping
the blocks two at a time and placing the two possible words on the two halves.

## Main results

* `transfer`: the transfer theorem, for the set of all expansions of points of `X`.
* `proved`: the problem's statement.

Weiss's paper was read directly in writing this file. The statement of Tsaban's problem was
checked only through an OpenAI Codex literature search, and the two facts Weiss cites from
Bartoszyński and Judah's *Set Theory* were proved here without consulting that book.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-- Positions are partitioned into the blocks `[s n, s (n + 1))`. -/
lemma exists_blockIndex {s : ℕ → ℕ} (hs : StrictMono s) (h0 : s 0 = 0) :
    ∃ ι : ℕ → ℕ, ∀ i n, ι i = n ↔ s n ≤ i ∧ i < s (n + 1) := by
  classical
  have hex : ∀ i, ∃ n, i < s (n + 1) := fun i =>
    ⟨i, lt_of_lt_of_le (Nat.lt_succ_self i) (hs.id_le (i + 1))⟩
  refine ⟨fun i => Nat.find (hex i), fun i n => ?_⟩
  change Nat.find (hex i) = n ↔ _
  have hι : s (Nat.find (hex i)) ≤ i ∧ i < s (Nat.find (hex i) + 1) := by
    refine ⟨?_, Nat.find_spec (hex i)⟩
    rcases Nat.eq_zero_or_pos (Nat.find (hex i)) with h | h
    · rw [h, h0]; exact Nat.zero_le _
    · have := Nat.find_min (hex i) (show Nat.find (hex i) - 1 < Nat.find (hex i) by omega)
      rw [Nat.sub_add_cancel h] at this
      omega
  constructor
  · rintro rfl; exact hι
  · rintro ⟨h₁, h₂⟩
    obtain ⟨h₃, h₄⟩ := hι
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hs.monotone (show Nat.find (hex i) + 1 ≤ n by omega); omega
    · have := hs.monotone (show n + 1 ≤ Nat.find (hex i) by omega); omega

/-- Undoing the rotation by `t` costs at most one carry: the block of an expansion of `y` is
determined, up to one unit, by the block of the greedy expansion of the fractional part of
`y + t`. -/
lemma unrotate {x : ℕ → Bool} {y : ℝ} (hx : IsExp x y) (t : ℝ) (a len : ℕ) :
    ∃ ε : Bool, (blk x a len : ℤ) =
      ((blk (greedy (Int.fract (y + t))) a len : ℤ) - ⌊(2 : ℝ) ^ (a + len) * t⌋ - bit ε) %
        2 ^ len := by
  set b := a + len with hb
  set x' := greedy (Int.fract (y + t))
  set A : ℤ := (blk x 0 b : ℤ) with hA
  set A' : ℤ := (blk x' 0 b : ℤ) with hA'
  set F : ℤ := ⌊(2 : ℝ) ^ b * t⌋ with hF
  set N : ℤ := ⌊y + t⌋ with hN
  have hA'eq : A' = ⌊(2 : ℝ) ^ b * Int.fract (y + t)⌋ :=
    blk_greedy (Int.fract_nonneg _) (Int.fract_lt_one _) b
  have hfr : Int.fract (y + t) = y + t - N := (Int.self_sub_floor _).symm
  obtain ⟨hx1, hx2⟩ := hx b
  have hAr : ((blk x 0 b : ℕ) : ℝ) = (A : ℝ) := by simp only [hA, Int.cast_natCast]
  rw [hAr] at hx1 hx2
  have hF1 := Int.floor_le ((2 : ℝ) ^ b * t)
  have hF2 := Int.lt_floor_add_one ((2 : ℝ) ^ b * t)
  have hA'1 := Int.floor_le ((2 : ℝ) ^ b * Int.fract (y + t))
  have hA'2 := Int.lt_floor_add_one ((2 : ℝ) ^ b * Int.fract (y + t))
  rw [← hA'eq, hfr] at hA'1 hA'2
  rw [← hF] at hF1 hF2
  have hpow : ((2 ^ b : ℤ) : ℝ) = (2 : ℝ) ^ b := by push_cast; rfl
  have e1 : ((A' - A - F + 2 ^ b * N : ℤ) : ℝ) < 2 := by
    push_cast; nlinarith
  have e2 : (-1 : ℝ) < ((A' - A - F + 2 ^ b * N : ℤ) : ℝ) := by
    push_cast; nlinarith
  have i1 : A' - A - F + 2 ^ b * N < 2 := by exact_mod_cast e1
  have i2 : -1 < A' - A - F + 2 ^ b * N := by exact_mod_cast e2
  set δ := A' - A - F + 2 ^ b * N with hδ
  refine ⟨decide (δ = 1), ?_⟩
  have hbit : ((bit (decide (δ = 1)) : ℕ) : ℤ) = δ := by
    by_cases h : δ = 1
    · simp only [bit, h, decide_true, ↓reduceIte, Nat.cast_one]
    · simp only [bit, h, decide_false, Bool.false_eq_true, ↓reduceIte, CharP.cast_eq_zero]; omega
  rw [hbit]
  have hx_mod : (blk x a len : ℤ) = A % 2 ^ len := by
    rw [hA, blk_eq_mod]; push_cast; rfl
  have hx'_mod : (blk x' a len : ℤ) = A' % 2 ^ len := by
    rw [hA', blk_eq_mod]; push_cast; rfl
  rw [hx_mod, hx'_mod]
  have hsplit : A' % 2 ^ len - F - δ = A + 2 ^ len * (-(A' / 2 ^ len) - 2 ^ a * N) := by
    rw [Int.emod_def, hδ, hb, pow_add]
    ring
  rw [hsplit, Int.add_mul_emod_self_left]

/-- The singleton `{0}` is meagre in `ℝ`. -/
lemma isMeagre_zero : IsMeagre ({0} : Set ℝ) :=
  IsNowhereDense.isMeagre ((isClosed_singleton).isNowhereDense_iff.2 (interior_singleton 0))

/-- **Weiss's transfer theorem.** If `X ⊆ [0, 1]` is meagre-additive in `ℝ`, then the set of all
binary expansions of points of `X` is meagre-additive in the Cantor group. -/
theorem transfer {X : Set ℝ} (hX01 : X ⊆ Icc 0 1)
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M)) {M : Set (ℕ → Bool)}
    (hM : IsMeagre M) : IsMeagre (xorSet {x | ∃ r ∈ X, IsExp x r} M) := by
  classical
  obtain ⟨f, hf, hf0, z, hMz⟩ := exists_B_of_isMeagre hM
  set e : ℕ → ℕ := fun k => f (2 * k) with he_def
  have he : StrictMono e := hf.comp fun a b h => by omega
  have hXm : IsMeagre X := by
    have h := hadd {0} isMeagre_zero
    have : addSet X {0} = X := by ext y; simp only [addSet, mem_singleton_iff, exists_eq_left,
        add_zero, exists_eq_right', ofPred_mem_eq]
    rwa [this] at h
  obtain ⟨t, K, hK, hXK, hKd⟩ := exists_rotation hXm hX01
  obtain ⟨G, hG, h, hT⟩ :=
    exists_template he (isMeagre_xorSet_Yrot hadd hK hXK hKd he)
  obtain ⟨ι, hι⟩ := exists_blockIndex hf hf0
  -- lengths of the coarse blocks, the two candidate words, and the pattern
  let len : ℕ → ℕ := fun k => e (k + 1) - e k
  let ρ : ℕ → Bool → ℤ := fun k ε =>
    ((blk h (e k) (len k) : ℤ) - ⌊(2 : ℝ) ^ (e k + len k) * t⌋ - bit ε) % 2 ^ len k
  let cw : ℕ → Bool → ℕ → Bool := fun k ε =>
    if hc : ∃ v : ℕ → Bool, (blk v (e k) (len k) : ℤ) = ρ k ε then hc.choose else h
  let p : ℕ → Bool := fun i => cw (ι i / 2) (decide (ι i % 2 = 1)) i
  let q : ℕ → Bool := fun i => Bool.xor (p i) (z i)
  refine IsMeagre.mono ?_ (isMeagre_B (he.comp hG) q)
  rintro v ⟨x, ⟨y, hy, hxy⟩, μ, hμ, hv⟩
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hMz hμ)
  have hx' : greedy (Int.fract (y + t)) ∈ Yrot X t := by
    refine ⟨y, hy, ⌊y + t⌋, ?_⟩
    rw [Int.self_sub_floor]
    exact isExp_greedy (Int.fract_nonneg _) (Int.fract_lt_one _)
  obtain ⟨N₂, hN₂⟩ := eventually_atTop.1 (hT _ hx')
  refine eventually_atTop.2 ⟨max N₁ N₂, fun n hn => ?_⟩
  obtain ⟨k, hk₁, hk₂, hagree⟩ := hN₂ n (le_trans (le_max_right _ _) hn)
  have hek : e k < e (k + 1) := he (Nat.lt_succ_self k)
  have hlen : e k + len k = e (k + 1) := by simp only [len]; omega
  obtain ⟨ε, hε⟩ := unrotate hxy t (e k) (len k)
  have hblk' : blk (greedy (Int.fract (y + t))) (e k) (len k) = blk h (e k) (len k) :=
    blk_eq_iff.2 fun i hi => hagree _ (by omega) (by omega)
  rw [hblk'] at hε
  have hc : ∃ v : ℕ → Bool, (blk v (e k) (len k) : ℤ) = ρ k ε := ⟨x, hε⟩
  have hcw : cw k ε = hc.choose := by simp only [cw, hc, ↓reduceDIte]
  have hxcw : ∀ i, e k ≤ i → i < e (k + 1) → x i = cw k ε i := by
    have heq : blk x (e k) (len k) = blk (cw k ε) (e k) (len k) := by
      rw [hcw]
      have hρ : (blk x (e k) (len k) : ℤ) = ρ k ε := hε
      exact_mod_cast hρ.trans hc.choose_spec.symm
    intro i hi₁ hi₂
    have := blk_eq_iff.1 heq (i - e k) (by omega)
    rwa [show e k + (i - e k) = i by omega] at this
  -- the sub-block carrying the word `cw k ε`
  set j := 2 * k + bit ε with hj
  have hbitle := bit_le_one ε
  have hkn : n ≤ k := le_trans (hG.id_le n) hk₁
  have hmax := le_max_left N₁ N₂
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hN₁ j (by omega)
  have hιi : ι i = j := (hι i j).2 ⟨hi₁, hi₂⟩
  have hj2 : j / 2 = k := by omega
  have hjε : decide (j % 2 = 1) = ε := by
    cases ε <;> simp [hj, bit]
  have hpi : p i = cw k ε i := by
    simp only [p, hιi, hj2, hjε]
  have hfj₁ : e k ≤ f j := hf.monotone (by omega)
  have hfj₂ : f (j + 1) ≤ e (k + 1) := hf.monotone (by omega)
  refine ⟨i, le_trans (he.monotone hk₁) (le_trans hfj₁ hi₁),
    lt_of_lt_of_le (lt_of_lt_of_le hi₂ hfj₂) (he.monotone (by omega)), ?_⟩
  have hxi := hxcw i (le_trans hfj₁ hi₁) (lt_of_lt_of_le hi₂ hfj₂)
  simp only [q, hpi, ← hxi, hv i]
  cases x i <;> cases hμi : μ i <;> cases hzi : z i <;> simp_all

/-- TBE-OP-1756 holds: the binary expansions of a meagre-additive subset of `[0, 1]` form a
meagre-additive subset of the Cantor group. -/
theorem proved : OpenProblems.Opit2Ch01To17.TsabanMeagreAdditiveRealToCantor := by
  intro X hX01 hadd Xc M hM
  have hset : {x : ℕ → Bool | ∃ r ∈ X, OpenProblems.Opit2Ch01To17.IsBinaryExpansionOf x r} =
      {x | ∃ r ∈ X, IsExp x r} :=
    Set.ext fun x => exists_congr fun r => and_congr_right fun _ => (isExp_iff x r).symm
  have := transfer hX01 hadd hM
  rw [← hset] at this
  exact this

end TopologyByExample.OpenProblems.Solutions.TbeOp1756

end
end _Consolidated_019

-- Source: TbeOp3062.lean
section _Consolidated_020

/-!
# TBE-OP-3062: a Tychonoff star-Lindelöf `(a)`-space with extent `2^𝔠`

M. Bonanzinga and M. V. Matveev (*Open Problems in Topology II*, Ch. 2, Question 14) ask whether
the extent of every Tychonoff star-Lindelöf space with property `(a)` is at most `𝔠`. The answer
is no. Y.-K. Song (*Spaces with large extent and large star-Lindelöf number*, Houston J. Math.
29 (2003)) answered Matveev's question positively, as recorded by Song in *Spaces with large
relative extent*, Czechoslovak Math. J. 57 (2007), 387–394; Song's 2003 paper was not read, and
the space and proof below are the agents' own.

The space (`Space.lean`) is a variant of Matveev's space `(Dᵏ × ω) ∪ (Z × {ω})` (Matveev,
*How weak is weak extent?*, Topology Appl. 119 (2002), uses `κ + 1` levels; the form with `ω`
levels is the one described by Song in the 2007 paper), with `κ = 2^𝔠` and the Cantor cube
replaced by its Alexandroff duplicate, so that every dense set contains all the isolated points of
the levels. The use of the duplicate, and the arguments for property `(a)`, are the agents' own.
It is Tychonoff as a subspace of a compact Hausdorff space; for every open cover and dense set
`D` there is a countable closed discrete `E ⊆ D` whose star is the whole space
(`exists_closed_discrete_star`), which gives both star-Lindelöfness and property `(a)`; and the
top points form a closed discrete set of cardinality `2^𝔠 > 𝔠`. The step reaching the top points
uses a countable colouring of a finite set mapping, as in Matveev's use of Fodor's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Cardinal TopologyByExample.AlexandroffDuplicate OnePoint
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

/-- The space is star-Lindelöf. -/
theorem starLindelofSpace : StarLindelofSpace Space := by
  intro 𝒰 hU hcov
  obtain ⟨E, -, hE, -, -, hst⟩ := exists_closed_discrete_star 𝒰 hU hcov univ dense_univ
  exact ⟨E, hE, hst⟩

/-- The space has property `(a)`. -/
theorem hasPropertyA : HasPropertyA Space := by
  intro 𝒰 hU hcov D hD
  obtain ⟨E, hED, -, hcl, hdisc, hst⟩ := exists_closed_discrete_star 𝒰 hU hcov D hD
  exact ⟨E, hED, hcl, hdisc, hst⟩

/-- The set of top points. -/
def tops : Set Space := {p | p.val.2 = ∞}

/-- The top points form a closed set. -/
theorem isClosed_tops : IsClosed tops :=
  isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The top points are the points `topPt α`. -/
theorem tops_eq : tops = range topPt := by
  ext ⟨⟨l, k⟩, hp⟩
  constructor
  · intro h
    change k = ∞ at h
    subst h
    rcases hp with h | ⟨α, h⟩
    · exact (h rfl).elim
    · exact ⟨α, Subtype.ext (Prod.ext h.symm rfl)⟩
  · rintro ⟨α, h⟩
    rw [← h]
    rfl

/-- Distinct indices give distinct top points. -/
theorem topPt_injective : Function.Injective topPt := by
  intro α β h
  have := congrFun (congrArg (fun p : Space => fst p.val.1) h) α
  simpa only [topPt, fst_inner, z, decide_true, true_eq_decide_iff] using this

/-- The top points form a discrete set: `topPt α` is the only top point whose
first coordinate is `true` at `α`. -/
theorem isDiscrete_tops : IsDiscrete tops := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  rintro ⟨p, hp⟩
  obtain ⟨α, rfl⟩ := tops_eq ▸ hp
  have : ({⟨topPt α, hp⟩} : Set tops) =
      Subtype.val ⁻¹' {q : Space | fst q.val.1 α = true} := by
    ext ⟨q, hq⟩
    obtain ⟨β, rfl⟩ := tops_eq ▸ hq
    simp only [mem_singleton_iff, Subtype.mk.injEq, mem_preimage, mem_ofPred_eq]
    constructor
    · intro h; rw [h]; simp only [topPt, fst_inner, z, decide_true]
    · intro h
      have : α = β := by simpa only [topPt, fst_inner, z, eq_comm, true_eq_decide_iff] using h
      rw [this]
  rw [this]
  refine IsOpen.preimage continuous_subtypeVal ?_
  have hc : Continuous fun q : Space => fst q.val.1 α :=
    (continuous_apply α).comp (AlexandroffDuplicate.continuous_fst.comp
      (_root_.continuous_fst.comp continuous_subtypeVal))
  exact hc.isOpen_preimage {true} (isOpen_discrete _)

/-- The extent of the space exceeds `𝔠`: the top points form a closed discrete set of
cardinality `2^𝔠`. -/
theorem continuum_lt_topExtent : 𝔠 < topExtent Space := by
  have hmk : #tops = 2 ^ 𝔠 := by
    rw [tops_eq, mk_range_eq _ topPt_injective, Idx, mk_set, mk_real]
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ #D = κ} :=
    ⟨#Space, by rintro κ ⟨D, -, -, rfl⟩; exact mk_set_le D⟩
  calc 𝔠 < 2 ^ 𝔠 := cantor 𝔠
    _ = #tops := hmk.symm
    _ ≤ topExtent Space := le_csSup hbdd ⟨tops, isClosed_tops, isDiscrete_tops, rfl⟩

/-- There is a Tychonoff star-Lindelöf `(a)`-space with extent greater than `𝔠`. -/
theorem disproved : ¬ BonanzingaMatveevStarLindelofPropertyAExtentBound := fun h =>
  (h Space inferInstance starLindelofSpace hasPropertyA).not_gt continuum_lt_topExtent

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end
end _Consolidated_020
