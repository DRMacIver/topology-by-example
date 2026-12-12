/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Conditions

/-!
# A positive set that is both meagre and null

In the spirit of Rosłanowski and Shelah, *Norms on possibilities II*, Claim 3.2.2,
repeat one block length often enough to make the total cost of allowed words
arbitrarily small. Use disjoint coordinates at successive lengths. The finite
covers are padded with a geometric tail to give the precise sum in TBE-OP-0284.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- The cylinder-cover condition used in the question. -/
def Cheap (A : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ (F : ℕ → Finset ℕ) (c : ℕ → X),
    A ⊆ ⋃ n, {x : X | ∀ i ∈ F n, x i = c n i} ∧
    ∃ S : ℝ, HasSum (fun n ↦ (2 : ℝ)⁻¹ ^ (F n).card) S ∧ S < ε

/-- Pad a finite cover of cost less than half the budget by a geometric tail. -/
private theorem padded {A : Set X} {ε : ℝ} (hε : 0 < ε)
    {I : Type} [Fintype I] (s : Finset ℕ) (v : I → X)
    (hcov : ∀ x ∈ A, ∃ i, ∀ k ∈ s, x k = v i k)
    (hcost : (Fintype.card I : ℝ) * (2 : ℝ)⁻¹ ^ s.card < ε / 2) :
    ∃ (F : ℕ → Finset ℕ) (c : ℕ → X),
      A ⊆ ⋃ n, {x : X | ∀ i ∈ F n, x i = c n i} ∧
      ∃ S : ℝ, HasSum (fun n ↦ (2 : ℝ)⁻¹ ^ (F n).card) S ∧ S < ε := by
  classical
  let r := (2 : ℝ)⁻¹
  obtain ⟨L, hL⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by positivity)
    (show r < 1 by norm_num [r])
  let K := Fintype.card I
  let F (n : ℕ) := if n < K then s else Finset.range (L + (n - K))
  let c (n : ℕ) := if hn : n < K then v ((Fintype.equivFin I).symm ⟨n, hn⟩)
    else fun _ ↦ false
  refine ⟨F, c, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi⟩ := hcov x hx
    let m := Fintype.equivFin I i
    refine mem_iUnion.2 ⟨m.val, ?_⟩
    have hm : m.val < K := m.isLt
    change ∀ k ∈ F m.val, x k = c m.val k
    simp only [F, c, ite_eq_left hm, dite_eq_left hm, Fin.eta]
    simpa [m] using hi
  · let f (n : ℕ) := r ^ (F n).card
    have hsum : HasSum (fun n ↦ f (n + K)) (r ^ L * (1 - r)⁻¹) := by
      refine ((hasSum_geometric_of_lt_one (show 0 ≤ r by norm_num [r])
        (show r < 1 by norm_num [r])).mul_left (r ^ L)).congr_fun ?_
      intro n
      simp [f, F, pow_add]
    have hhead : ∑ i ∈ Finset.range K, f i = (K : ℝ) * r ^ s.card := by
      calc
        _ = ∑ _ ∈ Finset.range K, r ^ s.card :=
          Finset.sum_congr rfl fun i hi ↦ by simp [f, F, Finset.mem_range.1 hi]
        _ = _ := by simp
    refine ⟨_, (hasSum_nat_add_iff (f := f) K).1 hsum, ?_⟩
    have htail : r ^ L * (1 - r)⁻¹ < ε / 2 := by
      rw [show (1 - r)⁻¹ = 2 by norm_num [r]]
      linarith
    rw [hhead]
    exact (add_lt_add htail hcost).trans_eq (add_halves ε)

/-- The nonzero words on a single block. -/
private abbrev Good (m : ℕ) := {w : Fin m → Bool // w ≠ fun _ ↦ false}

private theorem count_words (m k : ℕ) :
    Fintype.card (Fin k → Good m) = (2 ^ m - 1) ^ k := by
  classical
  have h : Fintype.card (Good m) = 2 ^ m - 1 := by
    rw [show Fintype.card (Good m) = _ from
      Fintype.card_subtype_compl (fun w : Fin m → Bool ↦ w = fun _ ↦ false)]
    rw [Fintype.card_subtype_eq, Fintype.card_fun, Fintype.card_fin, Fintype.card_bool]
  rw [Fintype.card_fun, h, Fintype.card_fin]

/-- One row of independent blocks has the product cost. -/
private theorem row {A : Set X} {m k : ℕ} (slot : Fin k × Fin m → ℕ)
    (hi : Function.Injective slot)
    (hrow : ∀ x ∈ A, ∀ i, ∃ j, x (slot (i, j)) ≠ false) :
    ∃ (s : Finset ℕ) (v : (Fin k → Good m) → X),
      (∀ x ∈ A, ∃ i, ∀ a ∈ s, x a = v i a) ∧
      (Fintype.card (Fin k → Good m) : ℝ) * (2 : ℝ)⁻¹ ^ s.card =
        (((2 : ℝ) ^ m - 1) / 2 ^ m) ^ k := by
  classical
  let s := Finset.univ.image slot
  let v (w : Fin k → Good m) :=
    Function.extend slot (fun a ↦ (w a.1).val a.2) (fun _ ↦ false)
  refine ⟨s, v, ?_, ?_⟩
  · intro x hx
    have hn (i : Fin k) : (fun j ↦ x (slot (i, j))) ≠ fun _ ↦ false := by
      obtain ⟨j, h⟩ := hrow x hx i
      exact fun e ↦ h (congrFun e j)
    refine ⟨fun i ↦ ⟨_, hn i⟩, ?_⟩
    intro a ha
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 ha
    simp [v, hi.extend_apply]
  · have hs : s.card = m * k := by
      simp [s, Finset.card_image_of_injective _ hi, Fintype.card_prod, Nat.mul_comm]
    rw [count_words, Nat.cast_pow, Nat.cast_sub Nat.one_le_two_pow, Nat.cast_one, Nat.cast_pow,
      Nat.cast_ofNat, hs, pow_mul, inv_pow, div_eq_mul_inv, mul_pow]

/-- An infinite supply of disjoint restrictions makes a pattern nowhere dense. -/
private theorem meagre (p : Pattern) [Infinite p.I] : IsMeagre p.body := by
  apply IsNowhereDense.isMeagre
  apply p.closed.isNowhereDense_iff.2
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hh := mem_interior_iff_mem_nhds.1 hx
  rw [nhds_pi, Filter.mem_pi'] at hh
  obtain ⟨s, t, ht, h⟩ := hh
  obtain ⟨i, hi⟩ := (p.touched s).exists_notMem
  have hd : Disjoint s (p.block i) := by
    by_contra hn
    exact hi hn
  let y : X := fun k ↦ if k ∈ p.block i then p.word i k else x k
  have hy : y ∈ p.body := by
    apply h
    intro k hk
    simpa [y, Finset.disjoint_left.1 hd hk] using mem_of_mem_nhds (ht k)
  obtain ⟨k, hk, hn⟩ := hy.2 i
  exact hn (by simp [y, hk])

/-- Choose a finite multiplicity of each block length so that its row alone
admits a cover of cost less than the corresponding geometric bound. -/
private theorem multiplicities :
    ∃ K : ℕ → ℕ, ∀ n, 0 < K n ∧
      (((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1)) ^ K n < (2 : ℝ)⁻¹ ^ (n + 1) := by
  have h (n : ℕ) : ∃ k : ℕ, 0 < k ∧
      (((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1)) ^ k < (2 : ℝ)⁻¹ ^ (n + 1) := by
    have hlt : ((2 : ℝ) ^ (n + 1) - 1) / 2 ^ (n + 1) < 1 :=
      (div_lt_one (by positivity)).2 (sub_lt_self _ zero_lt_one)
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one
      (show 0 < (2 : ℝ)⁻¹ ^ (n + 1) by positivity) hlt
    refine ⟨k, ?_, hk⟩
    by_contra! hzero
    rw [Nat.eq_zero_of_le_zero hzero, pow_zero] at hk
    exact (pow_lt_one₀ (by norm_num) (show (2 : ℝ)⁻¹ < 1 by norm_num)
      (Nat.succ_ne_zero n)).not_ge hk.le
  exact Classical.axiomOfChoice h

/-- A pattern positive in the constructed ideal and small in both classical ideals. -/
theorem witness : ∃ p : Pattern, IsMeagre p.body ∧ Cheap p.body := by
  classical
  obtain ⟨K, hk⟩ := multiplicities
  let I := Σ n, Fin (K n)
  let J := Σ i : I, Fin (i.1 + 1)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  let D (i : I) := Finset.univ.image fun j ↦ e ⟨i, j⟩
  have hcard (i : I) : (D i).card = i.1 + 1 := by
    have hinj : Function.Injective (fun j ↦ e ⟨i, j⟩) :=
      fun _ _ h ↦ eq_of_heq (Sigma.mk.inj_iff.1 (he h)).2
    simp [D, Finset.card_image_of_injective _ hinj]
  have hsep : Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
    intro i j hne
    apply Finset.disjoint_left.2
    intro a ha hb
    obtain ⟨u, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨v, -, hv⟩ := Finset.mem_image.1 hb
    exact hne (Sigma.mk.inj_iff.1 (he hv.symm)).1
  have hgrow (n : ℕ) : {i | (D i).card ≤ n}.Finite := by
    refine ((finite_Iio n).sigma (t := fun m ↦ (Set.univ : Set (Fin (K m))))
      (fun _ _ ↦ finite_univ)).subset ?_
    intro i hi
    change (D i).card ≤ n at hi
    rw [hcard] at hi
    exact ⟨Nat.lt_of_succ_le hi, mem_univ _⟩
  let p : Pattern :=
    { stem := ∅
      bits := fun _ ↦ false
      I := I
      block := D
      word := fun _ _ ↦ false
      pos := fun i ↦ Finset.card_pos.1 (by rw [hcard]; exact Nat.succ_pos _)
      sep := hsep
      free := fun _ ↦ by simp
      grow := hgrow }
  have : Infinite p.I := Infinite.of_injective
    (fun n : ℕ ↦ (⟨n, ⟨0, (hk n).1⟩⟩ : I)) (fun _ _ h ↦ congrArg Sigma.fst h)
  refine ⟨p, meagre p, ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 2 by positivity)
    (show (2 : ℝ)⁻¹ < 1 by norm_num)
  let slot (t : Fin (K n) × Fin (n + 1)) := e ⟨⟨n, t.1⟩, t.2⟩
  have hslot : Function.Injective slot := by
    rintro ⟨i, j⟩ ⟨a, b⟩ h
    have hh := he h
    have hia : i = a := eq_of_heq (Sigma.mk.inj_iff.1 (Sigma.mk.inj_iff.1 hh).1).2
    subst a
    exact Prod.ext rfl (eq_of_heq (Sigma.mk.inj_iff.1 hh).2)
  have hr (x : X) (hx : x ∈ p.body) (i : Fin (K n)) :
      ∃ j, x (slot (i, j)) ≠ false := by
    obtain ⟨k, h, hne⟩ := hx.2 ⟨n, i⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 h
    exact ⟨j, hne⟩
  obtain ⟨s, v, hcov, hcost⟩ := row slot hslot hr
  apply padded hε s v hcov
  rw [hcost]
  exact (hk n).2.trans_le ((pow_le_pow_of_le_one (by norm_num) (by norm_num)
    (Nat.le_succ n)).trans hn.le)

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
