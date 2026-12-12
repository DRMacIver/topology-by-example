/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.CharP.Two
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.BigOperators

/-!
# A coloring lemma for Boolean groups

We assign a parity to each face of the cube spanned by a list of group elements.
The parity on a face is obtained from its boundary by selecting the side of the
smaller color. Summing over translated faces then gives a telescoping identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0463

variable {G : Type} [CommGroup G] {n d : ℕ} (a : Fin n → G) (c : G → Fin d)

private theorem hasColor (I : Finset (Fin n)) (x : G) :
    ∃ k : ℕ, ∃ J ⊆ I, (c (x * ∏ j ∈ J, a j)).val = k :=
  ⟨_, ∅, empty_subset _, rfl⟩

private noncomputable def least (I : Finset (Fin n)) (x : G) : ℕ := by
  classical
  exact Nat.find (hasColor a c I x)

private theorem least_spec (I : Finset (Fin n)) (x : G) :
    ∃ J ⊆ I, (c (x * ∏ j ∈ J, a j)).val = least a c I x := by
  classical
  exact Nat.find_spec (hasColor a c I x)

private theorem least_le {I J : Finset (Fin n)} (x : G) (h : J ⊆ I) :
    least a c I x ≤ (c (x * ∏ j ∈ J, a j)).val := by
  classical
  exact Nat.find_min' (hasColor a c I x) ⟨J, h, rfl⟩

private theorem antitone_least {I J : Finset (Fin n)} (h : J ⊆ I) (x : G) :
    least a c I x ≤ least a c J x := by
  obtain ⟨K, hK, he⟩ := least_spec a c J x
  rw [← he]
  exact least_le a c x (hK.trans h)

private theorem least_lt (I : Finset (Fin n)) (x : G) : least a c I x < d := by
  obtain ⟨J, _, he⟩ := least_spec a c I x
  rw [← he]
  exact Fin.isLt _

variable (hG : ∀ x : G, x * x = 1)
include hG

private theorem repeat_mul (x y : G) : x * y * y = x := by
  rw [mul_assoc, hG, mul_one]

private theorem least_mul {I : Finset (Fin n)} {i : Fin n} (hi : i ∈ I) (x : G) :
    least a c I (x * a i) = least a c I x := by
  have h (y : G) : least a c I y ≤ least a c I (y * a i) := by
    obtain ⟨J, hJ, he⟩ := least_spec a c I (y * a i)
    rw [← he, mul_assoc]
    by_cases hj : i ∈ J
    · have hp : a i * (∏ j ∈ J, a j) = ∏ j ∈ J.erase i, a j := by
        rw [mul_comm, ← prod_erase_mul J a hj, repeat_mul hG]
      rw [hp]
      exact least_le a c y ((erase_subset _ _).trans hJ)
    · rw [← prod_insert hj]
      exact least_le a c y (insert_subset hi hJ)
  exact le_antisymm (by simpa only [repeat_mul hG] using h (x * a i)) (h x)

private theorem combine {I J K : Finset (Fin n)} (hj : J ⊆ I) (hk : K ⊆ I) :
    ∃ L ⊆ I, (∏ j ∈ J, a j) * ∏ j ∈ K, a j = ∏ j ∈ L, a j := by
  have h : J ∩ K ⊆ J ∪ K := inter_subset_left.trans subset_union_left
  refine ⟨(J ∪ K) \ (J ∩ K), sdiff_subset.trans (union_subset hj hk), ?_⟩
  rw [← prod_union_inter, ← prod_sdiff (f := a) h, repeat_mul hG]

omit hG in
private def boundary (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n)) (x : G) :
    ZMod 2 := ∑ i ∈ I, (f (I.erase i) x + f (I.erase i) (x * a i))

omit hG in
private def value (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n)) (x : G) :
    ZMod 2 := if I = ∅ then 1 else boundary a f I x

omit hG in
private noncomputable def parity (g : G) (I : Finset (Fin n)) (x : G) : ZMod 2 :=
  if least a c I x < least a c I (x * g) then
    if I = ∅ then 1 else
      ∑ i ∈ I.attach, (parity g (I.erase i.val) x + parity g (I.erase i.val) (x * a i.val))
  else 0
termination_by I.card
decreasing_by all_goals exact card_erase_lt_of_mem i.property

omit hG in
private theorem parity_eq (g : G) (I : Finset (Fin n)) (x : G) :
    parity a c g I x =
      if least a c I x < least a c I (x * g) then value a (parity a c g) I x else 0 := by
  rw [parity, value, boundary, ← sum_attach I]

private theorem parity_mul (g : G) (I : Finset (Fin n)) (x : G) {i : Fin n} (hi : i ∈ I) :
    parity a c g I (x * a i) = parity a c g I x := by
  induction I using Finset.strongInductionOn generalizing i x with
  | _ I ih =>
    rw [parity_eq, parity_eq a c g I x, mul_right_comm x (a i) g, least_mul a c hG hi,
      least_mul a c hG hi]
    congr 1
    rw [value, value, ite_eq_right (ne_empty_of_mem hi), ite_eq_right (ne_empty_of_mem hi)]
    apply sum_congr rfl
    intro j hj
    by_cases hij : i = j
    · subst j
      rw [repeat_mul hG, add_comm]
    · have h := ih _ (erase_ssubset hj) (i := i)
      have h' := mem_erase.mpr ⟨hij, hi⟩
      rw [h x h', mul_right_comm x (a i) (a j), h _ h']

omit hG in
private theorem boundary_boundary (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G) : boundary a (boundary a f) I x = 0 := by
  simp only [boundary, ← sum_add_distrib]
  let R := (I ×ˢ I).filter fun p => p.1 ≠ p.2
  have hr (p : Fin n × Fin n) : p ∈ R ↔ p.1 ∈ I ∧ p.2 ∈ I.erase p.1 := by
    simp only [R, mem_filter, mem_product, mem_erase]
    tauto
  rw [← sum_finset_product' R I (fun i => I.erase i) hr]
  refine sum_involution (fun p _ => p.swap) ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ _
    dsimp
    rw [erase_right_comm (a := j) (b := i), mul_right_comm x (a j) (a i)]
    have cancel (u v w z : ZMod 2) : u + v + (w + z) + (u + w + (v + z)) = 0 := by
      rw [add_add_add_comm u v w z, CharTwo.add_self_eq_zero]
    exact cancel _ _ _ _
  · rintro ⟨i, j⟩ h _
    exact fun e => (mem_filter.mp h).2 (congrArg Prod.snd e)
  · rintro ⟨i, j⟩ h
    obtain ⟨h', hne⟩ := mem_filter.mp h
    exact mem_filter.mpr ⟨mem_product.mpr (mem_product.mp h').symm, hne.symm⟩
  · intros
    rfl

omit hG in
private theorem boundary_value (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G) : boundary a (value a f) I x = 0 := by
  rw [← boundary_boundary a f I x]
  apply sum_congr rfl
  intro i _
  by_cases he : I.erase i = ∅
  · simp [he, value, boundary, CharTwo.add_self_eq_zero]
  · simp [value, he]

omit hG in
private theorem value_mul (g : G) (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G)
    (ih : ∀ J, J ⊂ I → ∀ y, f J y + f J (y * g) = value a f J y) :
    value a f I (x * g) = value a f I x := by
  by_cases he : I = ∅
  · simp only [value, ite_eq_left he]
  apply sub_eq_zero.mp
  rw [sub_eq_add_neg, CharTwo.neg_eq, add_comm, ← boundary_value a f I x]
  rw [value, value, ite_eq_right he, ite_eq_right he, boundary, boundary, ← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  rw [mul_right_comm x g (a i), add_add_add_comm, ih _ (erase_ssubset hi),
    ih _ (erase_ssubset hi)]

omit hG in
private theorem lower_face (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n))
    (x : G) (hn : I ≠ ∅) (hv : value a f I x ≠ 0) :
    ∃ i ∈ I, f (I.erase i) x ≠ 0 ∨ f (I.erase i) (x * a i) ≠ 0 := by
  rw [value, ite_eq_right hn, boundary] at hv
  obtain ⟨i, hi, h⟩ := exists_ne_zero_of_sum_ne_zero hv
  exact ⟨i, hi, or_iff_not_imp_left.mpr fun h₁ h₂ => h (by rw [not_not.mp h₁, h₂, zero_add])⟩

private theorem parity_spec (g : G)
    (h : ∀ I : Finset (Fin n), I.card ≤ d → ∀ x, least a c I x ≠ least a c I (x * g))
    (I : Finset (Fin n)) (x : G) :
    (parity a c g I x + parity a c g I (x * g) = value a (parity a c g) I x) ∧
    (parity a c g I x ≠ 0 → least a c I x + I.card < d) := by
  induction I using Finset.strongInductionOn generalizing x with
  | _ I ih =>
    have he := value_mul a g (parity a c g) I x (fun J hj y => (ih J hj y).1)
    have bound (y : G) (hy : value a (parity a c g) I y ≠ 0) (hn : I ≠ ∅) :
        least a c I y + I.card ≤ d := by
      obtain ⟨i, hi, hi'⟩ := lower_face a _ I y hn hy
      have step := card_erase_add_one hi
      rcases hi' with h₁ | h₂
      · have := (ih _ (erase_ssubset hi) y).2 h₁
        have := antitone_least a c (erase_subset i I) y
        omega
      · have := (ih _ (erase_ssubset hi) (y * a i)).2 h₂
        have hm := antitone_least a c (erase_subset i I) (y * a i)
        rw [least_mul a c hG hi] at hm
        omega
    rw [parity_eq, parity_eq a c g I (x * g), repeat_mul hG, he]
    by_cases hv : value a (parity a c g) I x = 0
    · simp [hv]
    have hd : I.card ≤ d := by
      by_cases hn : I = ∅
      · simp [hn]
      · exact le_trans (Nat.le_add_left _ _) (bound x hv hn)
    rcases lt_or_gt_of_ne (h I hd x) with hl | hl
    · rw [ite_eq_left hl, ite_eq_right (not_lt_of_ge hl.le), add_zero]
      refine ⟨rfl, fun _ => ?_⟩
      by_cases hn : I = ∅
      · simpa [hn] using least_lt a c I x
      · have hb := bound (x * g) (he.symm ▸ hv : value a (parity a c g) I (x * g) ≠ 0) hn
        omega
    · simp [hl, not_lt_of_ge hl.le]

omit hG in
private theorem path (I : Finset (Fin n)) :
    ∃ t : Fin n → G, ∀ F : G → ZMod 2,
      ∑ i ∈ I, (F (t i) + F (t i * a i)) = F 1 + F (∏ i ∈ I, a i) := by
  induction I using Finset.induction_on with
  | empty => exact ⟨fun _ => 1, fun F => by simp [CharTwo.add_self_eq_zero]⟩
  | @insert i I hi ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨Function.update t i (∏ j ∈ I, a j), fun F => ?_⟩
    rw [sum_insert hi, Function.update_self, prod_insert hi]
    have he (j) (hj : j ∈ I) : Function.update t i (∏ k ∈ I, a k) j = t j :=
      Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _
    rw [sum_congr (s₂ := I) (g := fun j => F (t j) + F (t j * a j)) rfl
      (fun j hj => by rw [he j hj]), ht, mul_comm _ (a i), add_comm, add_assoc, ← add_assoc
        (F (∏ j ∈ I, a j)), CharTwo.add_self_eq_zero, zero_add]

omit hG in
private theorem reindex (f : Finset (Fin n) → G → ZMod 2)
    (hf : ∀ I x i, i ∈ I → f I (x * a i) = f I x) (t : Fin n → G) :
    ∑ I, boundary a f I (∏ j ∈ I, t j) =
      ∑ L, ∑ i, (f L ((∏ j ∈ L, t j) * t i) + f L ((∏ j ∈ L, t j) * t i * a i)) := by
  let P (I : Finset (Fin n)) (i : Fin n) :=
    f (I.erase i) (∏ j ∈ I, t j) + f (I.erase i) ((∏ j ∈ I, t j) * a i)
  let Q (L : Finset (Fin n)) (i : Fin n) :=
    f L ((∏ j ∈ L, t j) * t i) + f L ((∏ j ∈ L, t j) * t i * a i)
  let R := (univ ×ˢ univ).filter fun p : Finset (Fin n) × Fin n => p.2 ∈ p.1
  have h (p : Finset (Fin n) × Fin n) : p ∈ R ↔ p.1 ∈ univ ∧ p.2 ∈ p.1 := by simp [R]
  let S := (univ ×ˢ univ).filter fun p : Finset (Fin n) × Fin n => p.2 ∉ p.1
  have k (p : Finset (Fin n) × Fin n) : p ∈ S ↔ p.1 ∈ univ ∧ p.2 ∈ univ \ p.1 := by
    simp [S]
  calc
    _ = ∑ p ∈ R, P p.1 p.2 := (sum_finset_product' R univ id h (f := P)).symm
    _ = ∑ p ∈ S, Q p.1 p.2 := by
      refine sum_bij' (fun p _ => (p.1.erase p.2, p.2))
        (fun p _ => (insert p.2 p.1, p.2)) ?_ ?_ ?_ ?_ ?_
      · simp [S]
      · simp [R]
      · rintro ⟨I, i⟩ hi
        simp only [insert_erase ((h _).mp hi).2]
      · rintro ⟨L, i⟩ hi
        simp only [erase_insert (mem_sdiff.mp ((k _).mp hi).2).2]
      · rintro ⟨I, i⟩ hi
        simp only [P, Q, prod_erase_mul I t ((h _).mp hi).2]
    _ = ∑ L, ∑ i ∈ univ \ L, Q L i :=
      sum_finset_product' S univ (fun L => univ \ L) k
    _ = _ := by
      apply sum_congr rfl
      intro L _
      apply sum_subset sdiff_subset
      intro i hi hni
      have hm : i ∈ L := by simpa [hi] using hni
      dsimp only [Q]
      rw [hf _ _ _ hm, CharTwo.add_self_eq_zero]

omit hG in
private theorem contradiction_of_parity (f : Finset (Fin n) → G → ZMod 2)
    (hf : ∀ I x i, i ∈ I → f I (x * a i) = f I x)
    (hg : ∀ I x, f I x + f I (x * ∏ j, a j) = value a f I x) : False := by
  obtain ⟨t, ht⟩ := path a univ
  have he : ∑ I, boundary a f I (∏ j ∈ I, t j) = ∑ I, value a f I (∏ j ∈ I, t j) := by
    rw [reindex a f hf t]
    apply sum_congr rfl
    intro L _
    have h := ht (fun z => f L ((∏ j ∈ L, t j) * z))
    simpa only [← mul_assoc, mul_one, hg] using h
  have hv (I : Finset (Fin n)) (x : G) :
      value a f I x = (if I = ∅ then 1 else 0) + boundary a f I x := by
    by_cases h : I = ∅ <;> simp [h, value, boundary]
  simp only [hv, sum_add_distrib, sum_ite_eq', mem_univ, ite_true] at he
  exact one_ne_zero (add_right_cancel ((zero_add _).trans he).symm)

omit hG in
/-- In a Boolean group, some two equally colored elements differ by the full product
of the given list times a subproduct of length at most the number of colors. -/
public theorem color {G : Type} [CommGroup G] (hG : ∀ x : G, x * x = 1)
    {n d : ℕ} (a : Fin n → G) (c : G → Fin d) :
    ∃ (x y : G) (J : Finset (Fin n)), c x = c y ∧ J.card ≤ d ∧
      y = x * (∏ j, a j) * ∏ j ∈ J, a j := by
  let g := ∏ i, a i
  by_contra hn
  have h (I : Finset (Fin n)) (hI : I.card ≤ d) (x : G) :
      least a c I x ≠ least a c I (x * g) := by
    intro he
    obtain ⟨J, hJ, hj⟩ := least_spec a c I x
    obtain ⟨K, hK, hk⟩ := least_spec a c I (x * g)
    obtain ⟨L, hL, hl⟩ := combine a hG hJ hK
    apply hn
    refine ⟨_, _, L, Fin.ext (hj.trans (he.trans hk.symm)), (card_le_card hL).trans hI, ?_⟩
    rw [← hl, mul_right_comm x _ g, ← mul_assoc, repeat_mul hG]
  exact contradiction_of_parity a (parity a c g)
    (fun I x _ hi => parity_mul a c hG g I x hi)
    (fun I x => (parity_spec a c hG g h I x).1)

end TopologyByExample.OpenProblems.Solutions.TbeOp0463
