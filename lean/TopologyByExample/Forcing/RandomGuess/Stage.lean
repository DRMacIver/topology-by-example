/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Choice
public import TopologyByExample.Forcing.RandomGuess.Recursion
public import TopologyByExample.Forcing.StringMeasure.Points
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# One stage in the construction of the ground set

A stage is given by a set `G` of natural numbers, whose rows code countably many sets, and it
consists of two points `y` and `x` and a set `S` of strings of finite weight. The point `y` passes
all rows of finite weight, the set `S` contains infinitely many terms of each sequence of small sets
given by a row and the point `y`, and `x` passes `S` and all sets of finite weight given by the
rows. The relation between the data and the stage is arithmetical, and stages exist.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α : Type*} [Primcodable α]

open Classical in
/-- The point with the given set of ones. -/
def pt (Y : Set ℕ) (i : ℕ) : Bool := decide (i ∈ Y)

/-- The strings whose codes belong to the set. -/
def strings (S : Set ℕ) : Set Str := {s | encode s ∈ S}

/-- The string is an initial segment of the point with the set of ones `Y`. -/
def Pre (Y : Set ℕ) (c : Str) : Prop := ∀ i : ℕ, i < c.length → (c[i]? = some true ↔ i ∈ Y)

/-- The strings which are assigned by the relation coded by `T` to an initial segment of the
point. -/
def value (T : Set ℕ) (y : ℕ → Bool) : Set Str := {s | ∃ k, encode (seg y k, s) ∈ T}

/-- The strings which are assigned to an initial segment of the string `c`. -/
def valueAt (T : Set ℕ) (c : Str) : Set Str := {s | ∃ c' : Str, c' <+: c ∧ encode (c', s) ∈ T}

/-- A point is determined by the set of places where its value is `true`. -/
theorem pt_ones (y : ℕ → Bool) : pt {i | y i = true} = y := by
  funext i
  simp [pt]

/-- The strings `c` with `Pre Y c` are the initial segments of the point of `Y`. -/
theorem pre_iff {Y : Set ℕ} {c : Str} : Pre Y c ↔ c = seg (pt Y) c.length := by
  constructor
  · refine fun h ↦ List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < c.length
    · have := h i hi
      rw [List.getElem?_eq_getElem hi] at this ⊢
      simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some, pt]
      cases hc : c[i] <;> simp_all
    · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hi)]
  · intro h i hi
    rw [h]
    simp [seg, List.getElem?_range hi, pt]

/-- Passing a set in terms of the set of ones. -/
theorem passes_iff {Y : Set ℕ} {T : Set Str} :
    Passes (pt Y) T ↔ ∃ n : ℕ, ∀ s : Str, Pre Y s → n ≤ s.length → ¬ s ∈ T := by
  refine exists_congr fun n ↦ ⟨fun h s hs hn ↦ pre_iff.mp hs ▸ h _ hn, fun h k hk ↦ ?_⟩
  exact h _ (pre_iff.mpr (by simp)) (by simpa using hk)

/-- Membership in the value at a point, in terms of its initial segments. -/
theorem mem_value {T Y : Set ℕ} {s : Str} :
    s ∈ value T (pt Y) ↔ ∃ c : Str, Pre Y c ∧ encode (c, s) ∈ T :=
  ⟨fun ⟨k, h⟩ ↦ ⟨_, pre_iff.mpr (by simp), h⟩, fun ⟨c, hc, h⟩ ↦ ⟨c.length, pre_iff.mp hc ▸ h⟩⟩

/-- If all finite approximations are light, then so is the value at each point. -/
theorem weight_value_le {T : Set ℕ} {n : ℕ} (h : ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ n)
    (y : ℕ → Bool) : weight (value T y) ≤ 2⁻¹ ^ n := by
  rw [← le_iff]
  intro L m hL hm
  have key : ∃ k, ∀ s ∈ L, s ∈ valueAt T (seg y k) := by
    have hL' : ∀ s ∈ L, s ∈ value T y := fun s hs ↦ (hm s hs).1
    clear hL hm
    induction L with
    | nil => exact ⟨0, by simp⟩
    | cons s L ih =>
      obtain ⟨k, hk⟩ := ih fun t ht ↦ hL' t (List.mem_cons_of_mem _ ht)
      obtain ⟨l, hl⟩ := hL' s (List.mem_cons_self ..)
      refine ⟨max k l, fun t ht ↦ ?_⟩
      rcases List.mem_cons.mp ht with rfl | ht
      · exact ⟨_, seg_prefix y (le_max_right _ _), hl⟩
      · obtain ⟨c, hc, h⟩ := hk t ht
        exact ⟨c, hc.trans (seg_prefix y (le_max_left _ _)), h⟩
  obtain ⟨k, hk⟩ := key
  exact le_iff.mpr (h (seg y k)) L m hL fun s hs ↦ ⟨hk s hs, (hm s hs).2⟩

/-! ### Uniform definability -/

/-- The bound for the weight is arithmetical, uniformly. -/
theorem uar_le {F : Set ℕ → Set ℕ → α → Set Str}
    (hF : UAr V fun G U (p : α × Str) ↦ p.2 ∈ F G U p.1) :
    UAr V fun G U (p : α × ℕ) ↦ Le (F G U p.1) p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → α × Str → Prop, UAr V Q ∧
      ∀ G U a s, s ∈ F G U a ↔ Q G U (a, s) := ⟨_, hF, fun _ _ _ _ ↦ Iff.rfl⟩
  have hn : UAr V fun _ _ (L : List Str) ↦ L.Nodup := by
    have : UAr V fun _ _ (L : List Str) ↦
        ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by uarith
    exact this.of_iff fun _ _ L ↦ List.nodup_iff_getElem?_ne_getElem?.symm
  simp only [Le, h]
  uarith [hQ, hn, primrec_cost, Primrec.nat_mul, primrec_two_pow]

/-- Having finite weight is arithmetical, uniformly. -/
theorem uar_small {F : Set ℕ → Set ℕ → α → Set Str}
    (hF : UAr V fun G U (p : α × Str) ↦ p.2 ∈ F G U p.1) :
    UAr V fun G U a ↦ weight (F G U a) ≠ ∞ := by
  have h1 : UAr V fun G U (p : (α × ℕ) × Str) ↦ p.2 ∈ tail (F G U p.1.1) p.1.2 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → α × Str → Prop, UAr V Q ∧
        ∀ G U a s, s ∈ F G U a ↔ Q G U (a, s) := ⟨_, hF, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [tail, Set.mem_ofPred_eq, h]
    uarith [hQ]
  have h2 := uar_le (F := fun G U (q : α × ℕ) ↦ tail (F G U q.1) q.2) h1
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → (α × ℕ) × ℕ → Prop, UAr V Q ∧
      ∀ G U a n m, Le (tail (F G U a) n) m ↔ Q G U ((a, n), m) := ⟨_, h2, fun _ _ _ _ _ ↦ Iff.rfl⟩
  simp only [small_iff, h]
  uarith [hQ]

/-! ### Stages -/

/-- The first point of a stage. -/
def ptY (U : Set ℕ) : ℕ → Bool := pt (row U 0)

/-- The set of strings of a stage. -/
def setS (U : Set ℕ) : Set Str := strings (row U 1)

/-- The second point of a stage. -/
def ptX (U : Set ℕ) : ℕ → Bool := pt (row U 2)

/-- The sets which the second point should pass: the rows, the sets of earlier stages, the initial
segments of the points of earlier stages, and the set of the stage itself. -/
def targets (G S : Set ℕ) (j : ℕ) : Set Str := {s |
  (j.unpair.1 = 0 ∧ encode s ∈ row G j.unpair.2) ∨
  (j.unpair.1 = 1 ∧ encode s ∈ row (row G j.unpair.2) 1) ∨
  (j.unpair.1 = 2 ∧ Pre (row (row G j.unpair.2) 2) s) ∨ (j.unpair.1 = 3 ∧ encode s ∈ S)}

/-- The set `U` codes a stage for the data coded by `G`. -/
structure IsStage (G U : Set ℕ) : Prop where
  passY : ∀ n : ℕ, weight (strings (row G n)) ≠ ∞ → Passes (ptY U) (strings (row G n))
  small : weight (setS U) ≠ ∞
  catch_ : ∀ i : ℕ, weight (value (row (row G i.unpair.1) i) (ptY U)) ≤ 2⁻¹ ^ i →
    value (row (row G i.unpair.1) i) (ptY U) ⊆ setS U
  passX : ∀ j : ℕ, weight (targets G (row U 1) j) ≠ ∞ → Passes (ptX U) (targets G (row U 1) j)

/-- **The relation is definable in the model.** -/
theorem definable_isStage : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ IsStage G U) := by
  have hpre (k : ℕ) : UAr V fun _ U (c : Str) ↦ Pre (row U k) c := by
    simp only [Pre, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  have hpre' : UAr V fun G _ (p : ℕ × Str) ↦ Pre (row (row G p.1) 2) p.2 := by
    simp only [Pre, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  have hrow : UAr V fun G _ (p : ℕ × Str) ↦ p.2 ∈ strings (row G p.1) := by
    simp only [strings, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  have hS : UAr V fun _ U (p : ℕ × Str) ↦ p.2 ∈ setS U := by
    simp only [setS, strings, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  have hval : UAr V fun G U (p : ℕ × Str) ↦
      p.2 ∈ value (row (row G p.1.unpair.1) p.1) (ptY U) := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
      ∀ G U s, Pre (row U 0) s ↔ Q G U s := ⟨_, hpre 0, fun _ _ _ ↦ Iff.rfl⟩
    refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦ ∃ c : Str, Q G U c ∧
      Nat.pair p.1.unpair.1 (Nat.pair p.1 (encode (c, p.2))) ∈ G) ?_ fun G U p ↦ by
        rw [ptY, mem_value]
        exact exists_congr fun c ↦ and_congr (h ..).symm Iff.rfl
    uarith [hQ, Primrec₂.natPair, Primrec.unpair]
  have htar : UAr V fun G U (p : ℕ × Str) ↦ p.2 ∈ targets G (row U 1) p.1 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Str → Prop, UAr V Q ∧
      ∀ G U n s, Pre (row (row G n) 2) s ↔ Q G U (n, s) := ⟨_, hpre', fun _ _ _ _ ↦ Iff.rfl⟩
    have (G U : Set ℕ) (n : ℕ) (s : Str) : Pre (row (row G n) 2) s ↔ Q G U (n, s) := h G U n s
    refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦
      (p.1.unpair.1 = 0 ∧ Nat.pair p.1.unpair.2 (encode p.2) ∈ G) ∨
      (p.1.unpair.1 = 1 ∧ Nat.pair p.1.unpair.2 (Nat.pair 1 (encode p.2)) ∈ G) ∨
      (p.1.unpair.1 = 2 ∧ Q G U (p.1.unpair.2, p.2)) ∨
      (p.1.unpair.1 = 3 ∧ Nat.pair 1 (encode p.2) ∈ U)) ?_ fun G U p ↦
        or_congr Iff.rfl (or_congr Iff.rfl (or_congr (and_congr Iff.rfl (h ..).symm) Iff.rfl))
    uarith [hQ, Primrec₂.natPair, Primrec.unpair]
  have hpass (k : ℕ) {F : Set ℕ → Set ℕ → ℕ → Set Str}
      (hF : UAr V fun G U (p : ℕ × Str) ↦ p.2 ∈ F G U p.1) :
      UAr V fun G U (n : ℕ) ↦ weight (F G U n) ≠ ∞ → Passes (pt (row U k)) (F G U n) := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
      ∀ G U s, Pre (row U k) s ↔ Q G U s := ⟨_, hpre k, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Str → Prop, UAr V Q ∧
      ∀ G U n s, s ∈ F G U n ↔ Q G U (n, s) := ⟨_, hF, fun _ _ _ _ ↦ Iff.rfl⟩
    refine UAr.imp (uar_small hF) (UAr.of_iff (R := fun G U (n : ℕ) ↦ ∃ m : ℕ, ∀ s : Str,
      Q G U s → m ≤ s.length → ¬ Q' G U (n, s)) ?_ fun G U n ↦ by
        simp only [passes_iff, h G U, h'])
    uarith [hQ, hQ']
  have h₁ := UAr.all (α := ℕ) (P := fun G U _ n ↦ weight (strings (row G n)) ≠ ∞ →
    Passes (ptY U) (strings (row G n))) ((hpass 0
      (F := fun G _ n ↦ strings (row G n)) hrow).comp (α := ℕ × ℕ) .snd)
  have h₂ := uar_small (F := fun _ U (_ : ℕ) ↦ setS U) hS
  have h₃ : UAr V fun G U (_ : ℕ) ↦ ∀ i : ℕ,
      weight (value (row (row G i.unpair.1) i) (ptY U)) ≤ 2⁻¹ ^ i →
        value (row (row G i.unpair.1) i) (ptY U) ⊆ setS U := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Str → Prop, UAr V Q ∧
      ∀ G U i s, s ∈ value (row (row G i.unpair.1) i) (ptY U) ↔ Q G U (i, s) :=
        ⟨_, hval, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ → Prop, UAr V Q ∧
      ∀ G U i n, Le (value (row (row G i.unpair.1) i) (ptY U)) n ↔ Q G U (i, n) :=
        ⟨_, uar_le (F := fun G U i ↦ value (row (row G i.unpair.1) i) (ptY U))
          hval, fun _ _ _ _ ↦ Iff.rfl⟩
    refine UAr.of_iff (R := fun G U (_ : ℕ) ↦ ∀ i : ℕ, Q' G U (i, i) → ∀ s : Str, Q G U (i, s) →
      Nat.pair 1 (encode s) ∈ U) ?_ fun G U _ ↦ by
        simp only [← h, ← h', le_iff]
        rfl
    uarith [hQ, hQ', Primrec₂.natPair]
  have h₄ := UAr.all (α := ℕ) (P := fun G U _ j ↦ weight (targets G (row U 1) j) ≠ ∞ →
    Passes (ptX U) (targets G (row U 1) j)) ((hpass 2
      (F := fun G U ↦ targets G (row U 1)) htar).comp (α := ℕ × ℕ) .snd)
  exact UAr.definable ((h₁.and (h₂.and (h₃.and h₄))).of_iff fun G U _ ↦
    ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩, fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩⟩)

/-- The strings with a given arithmetical property form a set in the model. -/
theorem image_mem {T : Set Str} (h : Ar (reals V) fun s ↦ s ∈ T) :
    {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ reals V := by
  have hA := arithClosed_reals (V := V)
  have : Ar (reals V) fun n : ℕ ↦ ∃ s : Str, encode s = n ∧ s ∈ T := by arith hA [h]
  unfold Ar at this
  simpa using this

/-- **There is a stage for all data in the model.** -/
theorem exists_isStage {G : Set ℕ} (hG : G ∈ reals V) : ∃ U ∈ reals V, IsStage G U := by
  have hA := arithClosed_reals (V := V)
  have hGA := ar_mem hG
  obtain ⟨y, hy, hyG⟩ := exists_passes hA (F := fun n ↦ strings (row G n)) (by
    simp only [strings, row, Set.mem_ofPred_eq]
    arith hA [hGA, Primrec₂.natPair])
  let Y : Set ℕ := {i | y i = true}
  have hYy : pt Y = y := pt_ones y
  let F (i : ℕ) : Set Str := value (row (row G i.unpair.1) i) y
  have hF : Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ F p.1 := by
    have : Ar (reals V) fun p : ℕ × Str ↦ ∃ c : Str, (∀ i : ℕ, i < c.length →
        (c[i]? = some true → y i = true) ∧ (y i = true → c[i]? = some true)) ∧
        Nat.pair p.1.unpair.1 (Nat.pair p.1 (encode (c, p.2))) ∈ G := by
      arith hA [hy, hGA, Primrec₂.natPair, Primrec.unpair]
    refine this.of_iff fun p ↦ ?_
    change _ ↔ p.2 ∈ value (row (row G p.1.unpair.1) p.1) y
    rw [← hYy, mem_value]
    exact exists_congr fun c ↦ and_congr (forall₂_congr fun i _ ↦ by
      rw [hYy]
      exact iff_def.symm) Iff.rfl
  let S : Set Str := {s | ∃ i : ℕ, Le (F i) i ∧ s ∈ F i}
  have hS : Ar (reals V) fun s ↦ s ∈ S := by
    have h := ar_le hA hF
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧ ∀ i s, s ∈ F i ↔ Q (i, s) :=
      ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q', hQ', h'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ i n, Le (F i) n ↔ Q (i, n) :=
      ⟨_, ar_le hA hF, fun _ _ ↦ Iff.rfl⟩
    simp only [S, Set.mem_ofPred_eq, h, h']
    arith hA [hQ, hQ']
  have hSw : weight S ≠ ∞ := by
    have h1 : S ⊆ ⋃ i, {s | Le (F i) i ∧ s ∈ F i} := fun s ⟨i, h⟩ ↦ Set.mem_iUnion.mpr ⟨i, h⟩
    refine ne_top_of_le_ne_top (b := ∑' i : ℕ, 2⁻¹ ^ i) (by
      rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
      simp) ((weight_mono h1).trans ((weight_iUnion_le _).trans (tsum_le_tsum fun i ↦ ?_)))
    by_cases h : Le (F i) i
    · have h2 : {s | Le (F i) i ∧ s ∈ F i} ⊆ F i := fun s h ↦ h.2
      exact (weight_mono h2).trans (le_iff.mp h)
    · have h2 : {s | Le (F i) i ∧ s ∈ F i} = ∅ := Set.eq_empty_of_forall_notMem fun s hs ↦ h hs.1
      simp only [h2]
      simp [weight]
  let S' : Set ℕ := {n | ∃ s : Str, encode s = n ∧ s ∈ S}
  have hS' : S' ∈ reals V := image_mem hS
  have hS'A := ar_mem hS'
  obtain ⟨x, hx, hxG⟩ := exists_passes hA (F := targets G S') (by
    have hp : Ar (reals V) fun p : ℕ × Str ↦ Pre (row (row G p.1) 2) p.2 := by
      have : Ar (reals V) fun p : ℕ × Str ↦ ∀ i : ℕ, i < p.2.length →
          (p.2[i]? = some true → Nat.pair p.1 (Nat.pair 2 i) ∈ G) ∧
          (Nat.pair p.1 (Nat.pair 2 i) ∈ G → p.2[i]? = some true) := by
        arith hA [hGA, Primrec₂.natPair]
      exact this.of_iff fun p ↦ forall₂_congr fun i _ ↦ iff_def.symm
    obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧
      ∀ i s, Pre (row (row G i) 2) s ↔ Q (i, s) := ⟨_, hp, fun _ _ ↦ Iff.rfl⟩
    simp only [targets, h]
    simp only [row, Set.mem_ofPred_eq]
    arith hA [hQ, hGA, hS'A, Primrec₂.natPair, Primrec.unpair])
  let U : Set ℕ := {n | (n.unpair.1 = 0 ∧ y n.unpair.2 = true) ∨
    (n.unpair.1 = 1 ∧ n.unpair.2 ∈ S') ∨ (n.unpair.1 = 2 ∧ x n.unpair.2 = true)}
  have hU : U ∈ reals V := by
    have : Ar (reals V) fun n : ℕ ↦ (n.unpair.1 = 0 ∧ y n.unpair.2 = true) ∨
        (n.unpair.1 = 1 ∧ n.unpair.2 ∈ S') ∨ (n.unpair.1 = 2 ∧ x n.unpair.2 = true) := by
      arith hA [hy, hx, hS'A, Primrec.unpair]
    unfold Ar at this
    simpa using this
  have h0 : ptY U = y := by
    refine Eq.trans ?_ hYy
    simp [ptY, row, U, Y]
  have h1 : row U 1 = S' := by simp [row, U]
  have h2 : ptX U = x := by
    refine Eq.trans ?_ (pt_ones x)
    simp [ptX, row, U]
  have hs : setS U = S := by
    ext s
    simp [setS, strings, h1, S']
  refine ⟨U, hU, ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [h0]; exact hyG
  · rw [hs]; exact hSw
  · rw [h0, hs]
    exact fun i hi s h ↦ ⟨i, le_iff.mpr hi, h⟩
  · rw [h1, h2]; exact hxG

/-- The compatibility of a string with a row is arithmetic. -/
theorem uar_pre (k : ℕ) :
    UAr V fun _ U (c : Str) ↦ Pre (row U k) c := by
  simp only [Pre, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

end TopologyByExample.Forcing.RandomGuess
