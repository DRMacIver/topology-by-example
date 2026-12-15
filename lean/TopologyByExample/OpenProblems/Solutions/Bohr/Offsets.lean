/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Levels
public import TopologyByExample.OpenProblems.Solutions.Bohr.Connected
public import TopologyByExample.OpenProblems.Solutions.Bohr.Waves
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Simultaneous choice of offsets

We use finite counting in place of the independence argument in Section 6.3
of *A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor). Replacing a
single offset in one prefix leaves every other centre in a connected
family unchanged. Counting these replacements one at a time bounds the
number of assignments making an entire family bad. A union bound over
walk supports and levels gives one good assignment for all levels.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Finset Function
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

section Slots

variable {n : ℕ} {V : Fin n → Type}
  {Y : Fin n → Type} [∀ i, Fintype (Y i)]

private abbrev State {n : ℕ} (V : Fin n → Type) := (i : Fin n) → V i
private abbrev Omega {n : ℕ} (V Y : Fin n → Type) := (i : Fin n) → State V → Y i

omit [∀ i, Fintype (Y i)] in
private def replaceSlot (ω : Omega V Y) (i : Fin n) (x : State V) (b : Y i) : Omega V Y :=
  by classical exact update ω i (update (ω i) x b)

omit [∀ i, Fintype (Y i)] in
private theorem replaceSlot_other (ω : Omega V Y) (i : Fin n) (x : State V) (b : Y i)
    (j : Fin n) (y : State V) (hn : x ≠ y) :
    replaceSlot ω i x b j y = ω j y := by
  classical
  by_cases h : j = i
  · subst j; simp [replaceSlot,Ne.symm hn]
  simp [replaceSlot,h]

private theorem resample (E : Finset (Omega V Y)) (i : Fin n) (x : State V)
    (hs : ∀ ω ∈ E, ∀ b, replaceSlot ω i x b ∈ E) (U : Finset (Y i))
    [DecidableEq (Y i)] :
    (E.filter fun ω => ω i x ∈ U).card * Fintype.card (Y i) ≤ E.card * U.card := by
  classical
  let D := E.filter fun ω => ω i x ∈ U
  let f : (↥D × Y i) → ↥E × ↥U := fun p =>
    (⟨replaceSlot p.1.val i x p.2, hs _ (mem_filter.mp p.1.property).1 _⟩,
     ⟨p.1.val i x,(mem_filter.mp p.1.property).2⟩)
  have hi : Injective f := by
    rintro ⟨⟨ω,hω⟩,b⟩ ⟨⟨τ,hτ⟩,c⟩ e
    obtain ⟨h1,h2⟩ := Prod.mk.inj e
    have h3 : replaceSlot ω i x b = replaceSlot τ i x c := congrArg Subtype.val h1
    have h4 : ω i x = τ i x := congrArg Subtype.val h2
    have he : b = c := by simpa [replaceSlot] using congrFun (congrFun h3 i) x
    have hωτ : ω = τ := by
      funext j y
      have hy := congrFun (congrFun h3 j) y
      by_cases h : j = i
      · subst j
        by_cases hh : y = x
        · subst y; exact h4
        simpa [replaceSlot,hh] using hy
      simpa [replaceSlot,h] using hy
    subst c
    subst τ
    rfl
  simpa only [Fintype.card_prod,Fintype.card_coe] using Fintype.card_le_of_injective f hi

end Slots

section Project

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]
  {B : ∀ i, Finset (V i)} {x y : State V} {a b r : ℕ}

private def key (i : Fin n) (x : State V) : State V :=
  fun j => if j.val < i.val + 1 then x j else 0

private theorem fixed_outside (j : Fin n) (hj : j.val < a ∨ b ≤ j.val)
    (h : Reach (IntervalEdge B a b) r x y) : x j = y j := by
  have he (u v : State V) (huv : IntervalEdge B a b u v) : u j = v j := by
    obtain ⟨i,h1,h2,s,_,rfl⟩ := huv
    have hne : j ≠ i := by omega
    simp [hne]
  induction r generalizing y with
  | zero => exact congrFun (show x=y from h) j
  | succ r ih =>
    obtain ⟨z,hz,hzy⟩ := h
    refine (ih hz).trans ?_
    rcases hzy with rfl|hy|hy
    · rfl
    · exact he _ _ hy
    exact (he _ _ hy).symm


private theorem distinct_keys {k i j : Fin n} {z w : State V} (hne : x ≠ y)
    (hxy : Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) r x y)
    (hi : k.val ≤ i.val + 1) (hj : k.val ≤ j.val + 1)
    (hz : Reach (IntervalEdge B k.val (i.val + 1)) n x z)
    (hw : Reach (IntervalEdge B k.val (j.val + 1)) n y w) : key i z ≠ key j w := by
  intro e
  apply hne
  funext l
  by_cases hl : l.val < k.val
  · rw [fixed_outside l (.inl hl) hz, fixed_outside l (.inl hl) hw]
    have e₁ : l.val < i.val + 1 := by omega
    have e₂ : l.val < j.val + 1 := by omega
    simpa [key,e₁,e₂] using congrFun e l
  clear e hz hw hne
  induction r generalizing y with
  | zero => exact congrFun (show x=y from hxy) l
  | succ r ih =>
    obtain ⟨u,hu,huy⟩ := hxy
    refine (ih hu).trans ?_
    rcases huy with rfl|h|h
    · rfl
    · exact fixed_outside l (.inr (le_of_not_gt hl)) h
    exact (fixed_outside l (.inr (le_of_not_gt hl)) h).symm

end Project


private theorem union_bound {α β : Type} [DecidableEq α]
    (I : Finset β) (U : β → Finset α) (C : Finset α) (m P : ℕ)
    (hC : C ⊆ I.biUnion U)
    (h : ∀ i ∈ I, I.card * m * (U i).card ≤ P) :
    m * C.card ≤ P := by
  by_cases hI : I.Nonempty
  swap
  · simp [not_nonempty_iff_eq_empty.mp hI] at hC
    simp [hC]
  apply Nat.le_of_mul_le_mul_left _ (card_pos.mpr hI)
  rw [← mul_assoc]
  refine (Nat.mul_le_mul_left _ ((card_le_card hC).trans card_biUnion_le)).trans ?_
  rw [mul_sum]
  exact (sum_le_sum h).trans_eq (by rw [sum_const,smul_eq_mul])


section Centers


variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)] [∀ i, Fintype (V i)]
  {Y : Fin n → Type} [∀ i, Fintype (Y i)]
  (B : ∀ i, Finset (V i)) (f : ∀ i, State V → Y i → ℝ) (R : ℝ)

private def evalAt (ω : Omega V Y) (i : Fin n) (x : State V) :=
  f i x (ω i (key i x))

private def allCenters (k : Fin n) (U : Finset (State V)) : Finset (Omega V Y) :=
  by classical exact univ.filter fun ω => ∀ x ∈ U, Center B (evalAt f ω) R k x

omit [∀ i, Fintype (V i)] [∀ i, Fintype (Y i)] in
private theorem preserve {k : Fin n} {x y z : State V} {r : ℕ} {i : Fin n}
    (hne : x ≠ y) (hxy : Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) r x y)
    (hi : k.val ≤ i.val + 1) (hz : Reach (IntervalEdge B k.val (i.val + 1)) n x z)
    (ω : Omega V Y) (hω : Center B (evalAt f ω) R k y) (b : Y i) :
    Center B (evalAt f (replaceSlot ω i (key i z) b)) R k y := by
  obtain ⟨j,hj,w,hw,he⟩ := hω
  refine ⟨j,hj,w,hw,?_⟩
  rw [evalAt,replaceSlot_other _ _ _ _ _ _ (distinct_keys hne hxy hi hj hz hw)]
  exact he


open scoped Classical in
private theorem one_center [∀ i, Nonempty (Y i)] (k : Fin n) (x : State V) (U : Finset (State V))
    (hne : x ∉ U) (hr : ∀ y ∈ U, ∃ t, Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) t x y)
    (P : ℕ) (hsmall : ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * P) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    P * (allCenters B f R k (insert x U)).card ≤ (allCenters B f R k U).card := by
  classical
  let E := allCenters B f R k U
  let Z (i : Fin n) := univ.filter fun z => Reach (IntervalEdge B k.val (i.val + 1)) n x z
  let C (i : Fin n) (z : State V) := univ.filter fun b => |f i z b| < (n : ℝ) * R
  let A (i : Fin n) (z : State V) := E.filter fun ω => ω i (key i z) ∈ C i z
  let I := univ.filter fun i : Fin n => k.val ≤ i.val + 1
  apply union_bound I (fun i => (Z i).biUnion (A i))
  · intro ω hω
    obtain ⟨i,hi,z,hz,hv⟩ := (mem_filter.mp hω).2 x (mem_insert_self _ _)
    have hE : ω ∈ E := mem_filter.mpr
      ⟨mem_univ _,fun y hy => (mem_filter.mp hω).2 y (mem_insert_of_mem hy)⟩
    exact mem_biUnion.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩, mem_biUnion.mpr
      ⟨z,mem_filter.mpr ⟨mem_univ _,hz⟩,mem_filter.mpr ⟨hE,mem_filter.mpr ⟨mem_univ _,hv⟩⟩⟩⟩
  intro i hi
  apply union_bound (Z i) (A i) _ _ _ (by exact fun _ h => h)
  intro z hz
  have hpreserve (ω : Omega V Y) (hω : ω ∈ E) (b : Y i) :
      replaceSlot ω i (key i z) b ∈ E := by
    refine mem_filter.mpr ⟨mem_univ _, fun y hy => ?_⟩
    obtain ⟨r,rh⟩ := hr y hy
    exact preserve B f R (fun e : x = y => hne (e.symm ▸ hy)) rh
      (mem_filter.mp hi).2 (mem_filter.mp hz).2 ω ((mem_filter.mp hω).2 y hy) b
  have hI : I.card ≤ n := (card_filter_le _ _).trans (by simp)
  have hc : (Z i).card * (I.card * P) * (C i z).card ≤ Fintype.card (Y i) := by
    refine (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hI))).trans ?_
    simpa only [Z,C,Nat.card_eq_fintype_card, Fintype.card_subtype] using
      hsmall i (mem_filter.mp hi).2 z
  have hs := resample E i (key i z) hpreserve (C i z)
  apply Nat.le_of_mul_le_mul_right _ (Fintype.card_pos (α := Y i))
  calc
    _ = ((Z i).card * (I.card * P)) * ((A i z).card * Fintype.card (Y i)) := mul_assoc _ _ _
    _ ≤ ((Z i).card * (I.card * P)) * (E.card * (C i z).card) := Nat.mul_le_mul_left _ hs
    _ = E.card * ((Z i).card * (I.card * P) * (C i z).card) := by ring
    _ ≤ E.card * Fintype.card (Y i) := Nat.mul_le_mul_left _ hc


open scoped Classical in
private theorem many_centers [∀ i, Nonempty (Y i)] (k : Fin n) (U : Finset (State V))
    (hr : ∀ x ∈ U, ∀ y ∈ U, ∃ t, Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) t x y)
    (P : ℕ) (hsmall : ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * P) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    P ^ U.card * (allCenters B f R k U).card ≤ Fintype.card (Omega V Y) := by
  induction U using Finset.induction_on with
  | empty =>
    rw [card_empty,pow_zero,one_mul]
    exact card_le_univ _
  | @insert x U hne ih =>
    have h₁ := one_center B f R k x U hne
      (fun y hy => hr x (mem_insert_self _ _) y (mem_insert_of_mem hy)) P (hsmall x)
    have h₂ := ih fun y hy z hz => hr y (mem_insert_of_mem hy) z (mem_insert_of_mem hz)
    rw [card_insert_of_notMem hne,pow_succ,mul_assoc]
    exact (Nat.mul_le_mul_left _ h₁).trans h₂



open scoped Classical in
private theorem one_level [∀ i, Nonempty (Y i)] (k : Fin n) (D T : ℕ)
    (ht : 0 < T) (hd : 0 < D)
    (hb : ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D)
    (hsmall : ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * D ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    ∃ E : Finset (Omega V Y), 2 ^ T * E.card ≤ Fintype.card (State V) * Fintype.card (Omega V Y) ∧
      ∀ ω ∉ E, ∀ u, Nat.card {v // ∃ r, Reach (Aux B (evalAt f ω) R k) r u v} ≤ T := by
  let A := Reach (IntervalEdge B 0 k.val) (2 * n + 1)
  have hA (x : State V) : Nat.card {y // x = y ∨ A x y} ≤ D := by
    have he (y : State V) : x = y ∨ A x y ↔ A x y := by
      exact ⟨fun h => h.elim (fun e => e ▸ reach_self _ _ _) id, Or.inr⟩
    simp_rw [he]
    exact hb x
  obtain ⟨U,hU,hreach,himp⟩ := connected_sets A (fun _ _ h => Reach.symm h) hA ht
  let E := U.biUnion (allCenters B f R k)
  refine ⟨E,?_,?_⟩
  · have hcount (s : Finset (State V)) (hs : s ∈ U) :
        (2 * D ^ 2) ^ T * (allCenters B f R k s).card ≤ Fintype.card (Omega V Y) := by
      rw [← (hreach s hs).1]
      exact many_centers B f R k s (hreach s hs).2 _ hsmall
    have hsum := sum_le_sum hcount
    rw [← mul_sum, sum_const, smul_eq_mul] at hsum
    have he := ((Nat.mul_le_mul_left _ card_biUnion_le).trans hsum).trans
      (Nat.mul_le_mul_right _ hU)
    rw [mul_pow,← pow_mul,mul_right_comm,mul_right_comm _ (D^_)] at he
    exact Nat.le_of_mul_le_mul_right he (pow_pos hd _)
  intro ω hω
  apply himp (Center B (evalAt f ω) R k) _ (fun _ _ h => h)
  intro s hs h
  exact hω (mem_biUnion.mpr ⟨s,hs,mem_filter.mpr ⟨mem_univ _,h⟩⟩)

private theorem offsets [∀ i, Nonempty (Y i)] (D : Fin n → ℕ) (T : ℕ)
    (ht : 0 < T) (hd : ∀ k, 0 < D k) (hV : n * Fintype.card (State V) < 2 ^ T)
    (hb : ∀ k : Fin n, ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D k)
    (hsmall : ∀ k : Fin n, ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    ∃ ω : Omega V Y, ∀ k u,
      Nat.card {v // ∃ r, Reach (Aux B (evalAt f ω) R k) r u v} ≤ T := by
  classical
  choose E hE hω using fun k =>
    one_level B f R k (D k) T ht (hd k) (hb k) (hsmall k)
  by_contra! hc
  have hsub : univ ⊆ univ.biUnion E := by
    intro ω _
    obtain ⟨k,u,hu⟩ := hc ω
    exact mem_biUnion.mpr ⟨k,mem_univ _,Classical.byContradiction fun hn => hu.not_ge (hω k ω hn u)⟩
  have hsum := sum_le_sum (s := univ) (fun k _ => hE k)
  rw [← mul_sum,sum_const,card_univ,Fintype.card_fin,smul_eq_mul, ← mul_assoc] at hsum
  have hle := (Nat.mul_le_mul_left _ ((card_le_card hsub).trans card_biUnion_le)).trans hsum
  rw [card_univ] at hle
  exact hV.not_ge (Nat.le_of_mul_le_mul_right hle Fintype.card_pos)



/-- Simultaneous deterministic choice of offsets. For each axis, the phases must
almost all make a half turn under any later step. The other assumptions are bounds
on the vertex count, the balls of the prefix and intermediate graphs, and the number
of available phases. -/
public theorem choose_waves {L T : ℕ} (w D : Fin n → ℕ)
    (θ : ∀ i, ((j : Fin n) → V j) → Fin (2 * (w i) ^ 2) → UnitAddCircle)
    (ht : 0 < T) (hd : ∀ k, 0 < D k) (hw : ∀ i, 0 < w i)
    (hV : n * Fintype.card (((j : Fin n) → V j)) < 2 ^ T)
    (hb : ∀ k : Fin n, ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D k)
    (hsmall : ∀ k : Fin n, ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 →
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        (2 * (n * (2 * L + 2)) + 1) ≤ w i)
    (hθ : ∀ i : Fin n, ∀ x y, IntervalEdge B (i.val + 1) n x y →
      ∃ F : Finset (Fin (2 * (w i) ^ 2)), F.card ≤ L ∧ ∀ j ∉ F,
        4 * ‖θ i y j - θ i x j - halfTurn‖ ≤ 1 / ((2 * (w i) ^ 2 : ℕ) : ℝ)) :
    ∃ (F : Fin n → ((j : Fin n) → V j) → ℝ) (R : ℝ), 0 < R ∧
      (∀ i : Fin n, ∀ x y, IntervalEdge B (i.val + 1) n x y → |F i x + F i y| < R) ∧
      ∀ k u, Nat.card {v // ∃ r, Reach (Aux B F R k) r u v} ≤ T := by
  classical
  let Y (i : Fin n) := Fin (2 * (w i) ^ 2) → Coin
  let f (i : Fin n) (x : State V) (c : Y i) := waves (θ i x) c
  let R := ((2 * L + 2 : ℕ) : ℝ)
  let H := n * (2 * L + 2)
  have hs (k : Fin n) (x : State V) (i : Fin n) (hi : k.val ≤ i.val + 1) (z : State V) :
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i) := by
    have he : (n : ℝ) * R = (H : ℝ) := by simp [H,R]
    have hle :
        w i * Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ (2 * H + 1) * Fintype.card (Y i) := by
      rw [he,Nat.card_eq_fintype_card,Fintype.card_subtype]
      exact waves_small _ _ _
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2 * H + 1 by omega)
    rw [mul_right_comm, mul_comm (Fintype.card (Y i))]
    exact (Nat.mul_le_mul_right _ (hsmall k x i hi)).trans hle
  obtain ⟨ω,hω⟩ := offsets B f R D T ht hd hV hb hs
  refine ⟨evalAt f ω,R,by unfold R; positivity,?_,hω⟩
  intro i x y hxy
  obtain ⟨F,hF,hj⟩ := hθ i x y hxy
  have hk : key i x = key i y := by
    funext l
    unfold key
    split
    · next h =>
        exact fixed_outside l (.inl h)
          (show Reach (IntervalEdge B (i.val + 1) n) 1 x y from ⟨x,rfl,.inr (.inl hxy)⟩)
    rfl
  rw [evalAt,evalAt,hk]
  exact waves_flip (by have := hw i; positivity) _ _ _ F hF hj

end Centers
end
end TopologyByExample.OpenProblems.Solutions.Bohr
