/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Bouquets of circles and their universal covers

Core construction of `Bouquet ι` (`⋁_{i : ι} S¹`), free group algebra helpers, the
Cayley tree universal cover `CayleyTree ι → Bouquet ι`, and the fundamental group
isomorphism `π₁(Bouquet ι) ≃* FreeGroup ι`, split out of `Spaces.CWWedgeBase` so
downstream modules that only need `Bouquet` do not wait on homology or Polish-space
landmarks.

This file was refactored by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric CategoryTheory
open scoped unitInterval

universe u

namespace TopologyByExample

/-! ### Part 1: Free group algebra helpers -/

section FreeGroupHelpers

/-- Reversing multiplication via inversion gives `Gᵐᵒᵖ ≃* G` for any group `G`. -/
def mulOppositeInvEquiv (G : Type*) [Group G] : Gᵐᵒᵖ ≃* G where
  toFun g := g.unop⁻¹
  invFun g := MulOpposite.op g⁻¹
  left_inv g := by simp only [inv_inv, MulOpposite.op_unop]
  right_inv g := by simp only [MulOpposite.op_inv, MulOpposite.unop_inv, MulOpposite.unop_op,
      inv_inv]
  map_mul' a b := by simp only [MulOpposite.unop_mul, mul_inv_rev]

/-- A reduced word predicate: no two adjacent letters are mutual inverses. -/
private def IsReducedWord {ι : Type*} : List (ι × Bool) → Prop
  | [] => True
  | [_] => True
  | (a, b) :: (c, d) :: tl => ¬(a = c ∧ b = !d) ∧ IsReducedWord ((c, d) :: tl)

private lemma isReducedWord_of_reduce_eq {ι : Type*} [DecidableEq ι]
    {L : List (ι × Bool)} (h : FreeGroup.reduce L = L) : IsReducedWord L := by
  induction L with
  | nil => trivial
  | cons p tl ih =>
    cases tl with
    | nil => trivial
    | cons q tl' =>
      rcases p with ⟨a, b⟩
      rcases q with ⟨c, d⟩
      refine ⟨?_, ?_⟩
      · rintro ⟨rfl, rfl⟩
        have h' : FreeGroup.reduce ((a, !d) :: (a, d) :: tl') =
            [] ++ (a, !d) :: (a, !(!d)) :: tl' := by
          rw [Bool.not_not, List.nil_append]; exact h
        exact FreeGroup.reduce.not h'
      · apply ih
        by_contra hne
        have hstep : ∃ L', FreeGroup.Red.Step ((c, d) :: tl') L' := by
          rcases Relation.ReflTransGen.cases_head (FreeGroup.reduce.red (L := (c, d) :: tl')) with
            heq | ⟨L', h1, _⟩
          · exact (hne heq.symm).elim
          · exact ⟨L', h1⟩
        obtain ⟨L', hL'⟩ := hstep
        have hstep2 : FreeGroup.Red.Step ((a, b) :: (c, d) :: tl') ((a, b) :: L') :=
          FreeGroup.Red.Step.cons hL'
        have hred2 : FreeGroup.Red (FreeGroup.reduce ((a, b) :: (c, d) :: tl')) ((a, b) :: L') := by
          rw [h]; exact hstep2.to_red
        have heq := FreeGroup.reduce.min hred2
        have hlen := hL'.length
        have hlen2 := congrArg List.length (h.symm.trans heq)
        simp only [List.length_cons] at hlen hlen2
        omega

private lemma not_step_of_isReducedWord {ι : Type*} {L L' : List (ι × Bool)}
    (h : IsReducedWord L) : ¬FreeGroup.Red.Step L L' := by
  induction L generalizing L' with
  | nil => exact FreeGroup.Red.not_step_nil
  | cons p tl ih =>
    cases tl with
    | nil => exact FreeGroup.Red.not_step_singleton
    | cons q tl' =>
      rcases p with ⟨a, b⟩
      rcases q with ⟨c, d⟩
      intro hstep
      rw [FreeGroup.Red.Step.cons_left_iff] at hstep
      rcases hstep with ⟨M, hM, _⟩ | heq
      · exact ih h.2 hM
      · injection heq with hpq _
        rcases Prod.mk.inj hpq with ⟨rfl, rfl⟩
        exact h.1 ⟨rfl, (Bool.not_not b).symm⟩

private lemma reduce_eq_of_isReducedWord {ι : Type*} [DecidableEq ι]
    {L : List (ι × Bool)} (h : IsReducedWord L) : FreeGroup.reduce L = L := by
  rcases Relation.ReflTransGen.cases_head (FreeGroup.reduce.red (L := L)) with heq | ⟨L', h1, _⟩
  · exact heq.symm
  · exact (not_step_of_isReducedWord h h1).elim

private lemma isReducedWord_append {ι : Type*} {L₁ L₂ : List (ι × Bool)}
    (h1 : IsReducedWord L₁) (h2 : IsReducedWord L₂)
    (hmid : ∀ (p q : ι × Bool), L₁.getLast? = some p → L₂.head? = some q →
      ¬(p.1 = q.1 ∧ p.2 = !q.2)) : IsReducedWord (L₁ ++ L₂) := by
  induction L₁ with
  | nil => simpa only [List.nil_append] using h2
  | cons p tl ih =>
    cases tl with
    | nil =>
      cases L₂ with
      | nil => trivial
      | cons q tl₂ =>
        rcases p with ⟨a, b⟩
        rcases q with ⟨c, d⟩
        exact ⟨hmid (a, b) (c, d) rfl rfl, h2⟩
    | cons r tl' =>
      rcases p with ⟨a, b⟩
      rcases r with ⟨c, d⟩
      refine ⟨h1.1, ih h1.2 fun p' q' hp' hq' ↦ hmid p' q' ?_ hq'⟩
      simpa only [List.getLast?_cons_cons] using hp'

private lemma isReducedWord_append_left {ι : Type*} {L₁ L₂ : List (ι × Bool)}
    (h : IsReducedWord (L₁ ++ L₂)) : IsReducedWord L₁ := by
  induction L₁ with
  | nil => trivial
  | cons p tl ih =>
    cases tl with
    | nil => trivial
    | cons q tl' =>
      rcases p with ⟨a, b⟩
      rcases q with ⟨c, d⟩
      exact ⟨h.1, ih h.2⟩

private lemma isReducedWord_append_right {ι : Type*} {L₁ L₂ : List (ι × Bool)}
    (h : IsReducedWord (L₁ ++ L₂)) : IsReducedWord L₂ := by
  induction L₁ with
  | nil => simpa only [List.nil_append] using h
  | cons p tl ih =>
    cases tl with
    | nil =>
      cases L₂ with
      | nil => trivial
      | cons q tl₂ => exact h.2
    | cons q tl' => exact ih h.2

private lemma isReducedWord_replicate_flatten {ι : Type*} {w : List (ι × Bool)}
    (hw : IsReducedWord w)
    (hcyc : ∀ (p q : ι × Bool), w.getLast? = some p → w.head? = some q →
      ¬(p.1 = q.1 ∧ p.2 = !q.2)) :
    ∀ n : ℕ, IsReducedWord (List.replicate n w).flatten
  | 0 => trivial
  | n + 1 => by
    rw [List.replicate_succ, List.flatten_cons]
    refine isReducedWord_append hw (isReducedWord_replicate_flatten hw hcyc n) ?_
    intro p q hp hq
    cases n with
    | zero => simp only [List.replicate_zero, List.flatten_nil, List.head?_nil, reduceCtorEq] at hq
    | succ m =>
      rw [List.replicate_succ, List.flatten_cons] at hq
      cases hw' : w with
      | nil => rw [hw'] at hp; simp only [List.getLast?_nil, reduceCtorEq] at hp
      | cons hd tl =>
        rw [hw', List.cons_append] at hq
        exact hcyc p q hp (by simpa only [hw', List.head?_cons, Option.some.injEq] using hq)

/-- Every free group `FreeGroup ι` is torsion-free. -/
theorem freeGroup_torsionFree {ι : Type*} (g : FreeGroup ι) (n : ℕ) (hn : n ≠ 0)
    (hgn : g ^ n = 1) : g = 1 := by
  classical
  suffices ∀ k : ℕ, ∀ x : FreeGroup ι, x.toWord.length ≤ k → x ^ n = 1 → x = 1 from
    this g.toWord.length g le_rfl hgn
  intro k
  induction k with
  | zero =>
    intro x hlen _
    have h0 : x.toWord = [] := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero hlen)
    exact FreeGroup.toWord_eq_nil_iff.mp h0
  | succ k ih =>
    intro x hlen hxn
    by_cases hx1 : x = 1
    · exact hx1
    · have hwne : x.toWord ≠ [] := mt FreeGroup.toWord_eq_nil_iff.mp hx1
      have hwred : IsReducedWord x.toWord := isReducedWord_of_reduce_eq (FreeGroup.reduce_toWord x)
      cases hcons : x.toWord with
      | nil => exact (hwne hcons).elim
      | cons hd tl =>
        cases hrev : tl.reverse with
        | nil =>
          have htl : tl = [] := List.reverse_eq_nil_iff.mp hrev
          subst htl
          have hcyc : ∀ p q : ι × Bool, x.toWord.getLast? = some p → x.toWord.head? = some q →
              ¬(p.1 = q.1 ∧ p.2 = !q.2) := by
            intro p q hp hq
            rw [hcons] at hp hq
            simp only [List.getLast?_singleton, List.head?_cons, Option.some.injEq] at hp hq
            subst hp; subst hq
            rintro ⟨_, hnot⟩
            cases hd.2 <;> simp at hnot
          have hflat := reduce_eq_of_isReducedWord (isReducedWord_replicate_flatten hwred hcyc n)
          have hpow := FreeGroup.toWord_pow x n
          rw [hxn, FreeGroup.toWord_one, hflat] at hpow
          cases n with
          | zero => exact (hn rfl).elim
          | succ m =>
            rw [List.replicate_succ, List.flatten_cons, hcons] at hpow
            simp only [List.flatten_replicate_singleton, List.cons_append, List.nil_append,
                List.nil_eq, reduceCtorEq] at hpow
        | cons last rmid =>
          have htl_eq : tl = rmid.reverse ++ [last] := by
            have := congrArg List.reverse hrev
            simpa only [List.reverse_reverse, List.reverse_cons] using this
          by_cases hmatch : last.1 = hd.1 ∧ last.2 = !hd.2
          · let m : List (ι × Bool) := rmid.reverse
            have hw_eq : x.toWord = [hd] ++ m ++ [last] := by
              rw [hcons, htl_eq]; simp only [List.cons_append, List.nil_append, m]
            let a : FreeGroup ι := FreeGroup.mk [hd]
            let y : FreeGroup ι := FreeGroup.mk m
            have hlast_eq : FreeGroup.mk [last] = a⁻¹ := by
              have hinv : FreeGroup.mk [hd] * FreeGroup.mk [last] = 1 := by
                change FreeGroup.mk ([hd] ++ [last]) = FreeGroup.mk []
                rw [List.singleton_append]
                apply FreeGroup.Red.exact.mpr
                refine ⟨[], ?_, FreeGroup.Red.refl⟩
                have : last = (hd.1, !hd.2) := Prod.ext hmatch.1 hmatch.2
                rw [this]
                exact FreeGroup.Red.Step.cons_not.to_red
              exact eq_inv_of_mul_eq_one_right hinv
            have hx_conj : x = a * y * a⁻¹ := by
              rw [← FreeGroup.mk_toWord (x := x), hw_eq]
              rw [← FreeGroup.mul_mk, ← FreeGroup.mul_mk, hlast_eq]
            have hyn : y ^ n = 1 := by
              have hpow : x ^ n = a * y ^ n * a⁻¹ := by
                rw [hx_conj, conj_pow]
              rw [hxn] at hpow
              have h1 : a * y ^ n = a := by
                have := congrArg (· * a) hpow.symm
                simpa only [mul_eq_left, mul_assoc, inv_mul_cancel, mul_one, one_mul] using this
              exact mul_left_cancel (h1.trans (mul_one a).symm)
            have hmred : IsReducedWord m := by
              have h1 : IsReducedWord ([hd] ++ m) :=
                isReducedWord_append_left (L₂ := [last]) (by simpa [hw_eq] using hwred)
              exact isReducedWord_append_right h1
            have hy_word : y.toWord = m := reduce_eq_of_isReducedWord hmred
            have hylen : y.toWord.length ≤ k := by
              rw [hy_word]
              have hwl : x.toWord.length = m.length + 2 := by
                rw [hw_eq]; simp
              omega
            have hy1 : y = 1 := ih y hylen hyn
            have hm_nil : m = [] := by
              rw [← hy_word, hy1, FreeGroup.toWord_one]
            rw [hm_nil, List.append_nil] at hw_eq
            have hbad : IsReducedWord [hd, last] := by
              have hw2 : x.toWord = [hd, last] := hw_eq
              rwa [hw2] at hwred
            rcases hd with ⟨a', b'⟩
            rcases last with ⟨c', d'⟩
            have hbd : b' = !d' := by
              have : d' = !b' := hmatch.2
              rw [this, Bool.not_not]
            exact (hbad.1 ⟨hmatch.1.symm, hbd⟩).elim
          · have hcyc : ∀ p q : ι × Bool, x.toWord.getLast? = some p → x.toWord.head? = some q →
                ¬(p.1 = q.1 ∧ p.2 = !q.2) := by
              intro p q hp hq
              have hp' : p = last := by
                rw [hcons, htl_eq, ← List.cons_append, List.getLast?_append_of_ne_nil _ (by simp)]
                  at hp
                simpa only [List.getLast?_singleton, Option.some.injEq] using hp.symm
              have hq' : q = hd := by
                rw [hcons] at hq
                simpa only [List.head?_cons, Option.some.injEq] using hq.symm
              rw [hp', hq']
              exact hmatch
            have hflat := reduce_eq_of_isReducedWord (isReducedWord_replicate_flatten hwred hcyc n)
            have hpow := FreeGroup.toWord_pow x n
            rw [hxn, FreeGroup.toWord_one, hflat] at hpow
            cases n with
            | zero => exact (hn rfl).elim
            | succ m =>
              rw [List.replicate_succ, List.flatten_cons, hcons] at hpow
              simp only [List.cons_append, List.nil_eq, reduceCtorEq] at hpow

/-- Every free group on at least two generators is non-abelian. -/
theorem freeGroup_not_abelian {ι : Type*} [Nontrivial ι] :
    ∃ a b : FreeGroup ι, a * b ≠ b * a := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  refine ⟨FreeGroup.of i, FreeGroup.of j, fun h ↦ ?_⟩
  have hw := congrArg FreeGroup.toWord h
  have h1 : (FreeGroup.of i * FreeGroup.of j).toWord = [(i, true), (j, true)] := by
    rw [FreeGroup.toWord_mul, FreeGroup.toWord_of, FreeGroup.toWord_of]
    simp only [FreeGroup.reduce, List.cons_append, List.nil_append, Bool.not_true,
        Bool.true_eq_false, and_false, ↓reduceIte]
  have h2 : (FreeGroup.of j * FreeGroup.of i).toWord = [(j, true), (i, true)] := by
    rw [FreeGroup.toWord_mul, FreeGroup.toWord_of, FreeGroup.toWord_of]
    simp only [FreeGroup.reduce, List.cons_append, List.nil_append, Bool.not_true,
        Bool.true_eq_false, and_false, ↓reduceIte]
  rw [h1, h2] at hw
  exact hij (congrArg Prod.fst (List.cons.inj hw).1)

/-- A free group on a finite generating set is finitely generated. -/
theorem freeGroup_fg_of_finite {ι : Type*} [Finite ι] : Group.FG (FreeGroup ι) := by
  classical
  rw [Group.fg_iff]
  refine ⟨range FreeGroup.of, ?_, finite_range FreeGroup.of⟩
  rw [eq_top_iff]
  intro g _
  have hgen : ∀ x : FreeGroup ι, x ∈ Subgroup.closure (range FreeGroup.of) := fun x ↦ by
    induction x using FreeGroup.induction_on with
    | one => exact Subgroup.one_mem _
    | of i => exact Subgroup.subset_closure ⟨i, rfl⟩
    | inv_of i => exact Subgroup.inv_mem _ (Subgroup.subset_closure ⟨i, rfl⟩)
    | mul a b ha hb => exact Subgroup.mul_mem _ ha hb
  exact hgen g

/-- A free group on an infinite generating set is not finitely generated. -/
theorem freeGroup_not_fg_of_infinite {ι : Type*} [Infinite ι] : ¬Group.FG (FreeGroup ι) := by
  classical
  intro hfg
  rw [Group.fg_iff] at hfg
  obtain ⟨S, hSgen, hSfin⟩ := hfg
  let used : Set ι := ⋃ g ∈ S, (g.toWord.map Prod.fst).toFinset
  have hused_fin : used.Finite :=
    hSfin.biUnion fun g _ ↦ Finset.finite_toSet _
  obtain ⟨i₀, hi₀⟩ := hused_fin.exists_notMem
  let φ : FreeGroup ι →* Multiplicative ℤ :=
    FreeGroup.lift fun i ↦ if i = i₀ then Multiplicative.ofAdd (1 : ℤ) else 1
  have hSker : S ⊆ (φ.ker : Set (FreeGroup ι)) := by
    intro g hg
    change φ g = 1
    rw [← FreeGroup.mk_toWord (x := g)]
    have hnot : ∀ p ∈ g.toWord, p.1 ≠ i₀ := by
      intro p hp heq
      apply hi₀
      refine mem_biUnion hg ?_
      rw [Finset.mem_coe, List.mem_toFinset, List.mem_map]
      exact ⟨p, hp, heq⟩
    generalize g.toWord = L at hnot ⊢
    induction L with
    | nil =>
      change φ 1 = 1
      exact map_one φ
    | cons p tl ih =>
      have hmk : FreeGroup.mk (p :: tl) = FreeGroup.mk [p] * FreeGroup.mk tl := rfl
      rw [hmk, map_mul, ih (fun q hq ↦ hnot q (List.mem_cons_of_mem p hq)), mul_one]
      have hpne : p.1 ≠ i₀ := hnot p List.mem_cons_self
      rcases p with ⟨j, b⟩
      cases b
      · have hmk' : FreeGroup.mk [(j, false)] = (FreeGroup.of j)⁻¹ := rfl
        rw [hmk', map_inv]
        simp only [FreeGroup.lift_apply_of, hpne, ↓reduceIte, inv_one, φ]
      · have hmk' : FreeGroup.mk [(j, true)] = FreeGroup.of j := rfl
        rw [hmk']
        simp only [FreeGroup.lift_apply_of, hpne, ↓reduceIte, φ]
  have htop : φ.ker = ⊤ := eq_top_iff.mpr (hSgen ▸ (Subgroup.closure_le φ.ker).mpr hSker)
  have h1 : φ (FreeGroup.of i₀) = 1 := by
    change FreeGroup.of i₀ ∈ φ.ker
    rw [htop]; trivial
  have hne : φ (FreeGroup.of i₀) = Multiplicative.ofAdd (1 : ℤ) := by simp only [
      FreeGroup.lift_apply_of, ↓reduceIte, φ]
  rw [hne] at h1
  exact one_ne_zero (congrArg (fun z : Multiplicative ℤ ↦ Multiplicative.toAdd z) h1)

/-- The abelianization of `FreeGroup ι` is isomorphic to `Multiplicative (ι →₀ ℤ)`. -/
def freeGroupAbelianizationEquiv (ι : Type*) :
    Group.Abelianization (FreeGroup ι) ≃* Multiplicative (ι →₀ ℤ) := by
  let toFun : Group.Abelianization (FreeGroup ι) →* Multiplicative (ι →₀ ℤ) :=
    Group.Abelianization.lift
      (FreeGroup.lift fun i ↦ Multiplicative.ofAdd (Finsupp.single i (1 : ℤ)))
  let invAdd : (ι →₀ ℤ) →+ Additive (Group.Abelianization (FreeGroup ι)) :=
    Finsupp.liftAddHom fun i ↦
      zmultiplesHom (Additive (Group.Abelianization (FreeGroup ι)))
        (Additive.ofMul (Group.Abelianization.of (FreeGroup.of i)))
  let invFun : Multiplicative (ι →₀ ℤ) →* Group.Abelianization (FreeGroup ι) :=
    { toFun := fun x ↦ Additive.toMul (invAdd (Multiplicative.toAdd x))
      map_one' := by simp only [toAdd_one, map_zero, toMul_zero]
      map_mul' := fun a b ↦ by simp only [toAdd_mul, map_add, toMul_add] }
  refine
    { toFun := toFun
      invFun := invFun
      map_mul' := toFun.map_mul
      left_inv := fun x ↦ by
        obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of (FreeGroup ι) x
        induction g using FreeGroup.induction_on with
        | one => simp [toFun, invFun]
        | of i =>
          have ht : toFun (Group.Abelianization.of (FreeGroup.of i)) =
              Multiplicative.ofAdd (Finsupp.single i (1 : ℤ)) := by simp only [
                  Group.Abelianization.lift_apply_of, FreeGroup.lift_apply_of, toFun]
          rw [ht]
          simp only [Finsupp.liftAddHom_apply, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd,
              zmultiplesHom_apply, zero_smul, Finsupp.sum_single_index, one_smul, toMul_ofMul,
              invFun, invAdd]
        | inv_of i =>
          have h1 : Group.Abelianization.of (FreeGroup.of i)⁻¹ =
              (Group.Abelianization.of (FreeGroup.of i))⁻¹ := map_inv _ _
          have h2 : invFun (toFun (Group.Abelianization.of (FreeGroup.of i))) =
              Group.Abelianization.of (FreeGroup.of i) := by
            have ht : toFun (Group.Abelianization.of (FreeGroup.of i)) =
                Multiplicative.ofAdd (Finsupp.single i (1 : ℤ)) := by simp only [
                    Group.Abelianization.lift_apply_of, FreeGroup.lift_apply_of, toFun]
            rw [ht]
            simp only [Finsupp.liftAddHom_apply, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd,
                zmultiplesHom_apply, zero_smul, Finsupp.sum_single_index, one_smul, toMul_ofMul,
                invFun, invAdd]
          rw [h1, map_inv, map_inv, h2]
        | mul a b iha ihb =>
          have h1 : Group.Abelianization.of (a * b) =
              Group.Abelianization.of a * Group.Abelianization.of b := map_mul _ _ _
          rw [h1, map_mul, map_mul, iha, ihb]
      right_inv := fun x ↦ by
        suffices h : ∀ f : ι →₀ ℤ,
            Multiplicative.toAdd (toFun (invFun (Multiplicative.ofAdd f))) = f by
          exact congrArg Multiplicative.ofAdd (h (Multiplicative.toAdd x))
        intro f
        induction f using Finsupp.induction_linear with
        | zero => simp [invFun]
        | add f₁ f₂ ih₁ ih₂ =>
          have h1 : Multiplicative.ofAdd (f₁ + f₂) =
              Multiplicative.ofAdd f₁ * Multiplicative.ofAdd f₂ := rfl
          rw [h1, map_mul, map_mul]
          change Multiplicative.toAdd (toFun (invFun (Multiplicative.ofAdd f₁))) +
            Multiplicative.toAdd (toFun (invFun (Multiplicative.ofAdd f₂))) = f₁ + f₂
          rw [ih₁, ih₂]
        | single i n =>
          have h1 : invFun (Multiplicative.ofAdd (Finsupp.single i n)) =
              (Group.Abelianization.of (FreeGroup.of i)) ^ n := by
            change Additive.toMul (invAdd (Finsupp.single i n)) = _
            simp only [Finsupp.liftAddHom_apply, zmultiplesHom_apply, zero_smul,
                Finsupp.sum_single_index, toMul_zsmul, toMul_ofMul, invAdd]
          rw [h1, map_zpow]
          have h2 : toFun (Group.Abelianization.of (FreeGroup.of i)) =
              Multiplicative.ofAdd (Finsupp.single i (1 : ℤ)) := by simp only [
                  Group.Abelianization.lift_apply_of, FreeGroup.lift_apply_of, toFun]
          rw [h2]
          change n • Finsupp.single i (1 : ℤ) = Finsupp.single i n
          simp only [Finsupp.smul_single, Int.zsmul_eq_mul, mul_one] }

/-- Multiplying a free-group element on the right by a generator either appends `(i, true)` or
cancels a trailing `(i, false)`. -/
private lemma freeGroup_mul_of_toWord {ι : Type*} [DecidableEq ι] (g : FreeGroup ι) (i : ι) :
    (g * FreeGroup.of i).toWord = g.toWord ++ [(i, true)] ∨
      g.toWord = (g * FreeGroup.of i).toWord ++ [(i, false)] := by
  have hred : IsReducedWord g.toWord := isReducedWord_of_reduce_eq (FreeGroup.reduce_toWord g)
  cases hrev : g.toWord.reverse with
  | nil =>
    have hnil : g.toWord = [] := List.reverse_eq_nil_iff.mp hrev
    have hg1 : g = 1 := FreeGroup.toWord_eq_nil_iff.mp hnil
    left; simp only [hg1, one_mul, FreeGroup.toWord_of, FreeGroup.toWord_one, List.nil_append]
  | cons last rinit =>
    have hw : g.toWord = rinit.reverse ++ [last] := by
      have := congrArg List.reverse hrev
      simpa only [List.reverse_reverse, List.reverse_cons] using this
    by_cases hlast : last = (i, false)
    · right
      have hstep : FreeGroup.Red.Step (g.toWord ++ [(i, true)]) rinit.reverse := by
        rw [hw, hlast, List.append_assoc]
        simpa using (FreeGroup.Red.Step.not (L₁ := rinit.reverse) (L₂ := []) (x := i) (b := false))
      have hinit_red : IsReducedWord rinit.reverse :=
        isReducedWord_append_left (L₂ := [last]) (hw ▸ hred)
      have hword : (g * FreeGroup.of i).toWord = rinit.reverse := by
        rw [FreeGroup.toWord_mul, FreeGroup.toWord_of,
          FreeGroup.reduce.Step.eq hstep, reduce_eq_of_isReducedWord hinit_red]
      rw [hword, hw, hlast]
    · left
      have hmid : ∀ p q : ι × Bool, g.toWord.getLast? = some p →
          [(i, true)].head? = some q → ¬(p.1 = q.1 ∧ p.2 = !q.2) := by
        intro p q hp hq
        have hp' : p = last := by rw [hw] at hp; simpa only [List.getLast?_append,
            List.getLast?_singleton, List.getLast?_reverse, Option.some_or,
            Option.some.injEq] using hp.symm
        have hq' : q = (i, true) := by simpa only [List.head?_cons, Option.some.injEq] using hq.symm
        rw [hp', hq']
        rintro ⟨h1, h2⟩
        exact hlast (Prod.ext h1 (by simpa only [Bool.not_true] using h2))
      have happ_red : IsReducedWord (g.toWord ++ [(i, true)]) :=
        isReducedWord_append hred trivial hmid
      rw [FreeGroup.toWord_mul, FreeGroup.toWord_of, reduce_eq_of_isReducedWord happ_red]

end FreeGroupHelpers

/-! ### Part 2: `Bouquet ι` — CW-wedge of circles `⋁_{i : ι} S¹` -/

/-- The CW-bouquet (wedge) of circles indexed by `ι`: `center` is the central wedge point and
`pt i r` (`r ∈ (0, 1)`) is the interior point at parameter `r` on petal `i`. -/
inductive Bouquet (ι : Type*) : Type _
  | center : Bouquet ι
  | pt (i : ι) (r : Set.Ioo (0 : ℝ) 1) : Bouquet ι

/-- The figure-eight space `S¹ ∨ S¹ = Bouquet Bool`. -/
abbrev FigureEight : Type := Bouquet Bool

/-- The uncountable CW-bouquet of circles `⋁_{α : ω₁} S¹ = Bouquet OmegaOne`. -/
abbrev UncountableBouquet : Type := Bouquet OmegaOne

namespace Bouquet

variable {ι : Type*}

/-- The characteristic petal map `I → Bouquet ι` sending `0, 1 ↦ center` and `t ∈ (0, 1)` to
`pt i t`. -/
def petal (i : ι) (t : I) : Bouquet ι :=
  if h : 0 < t.val ∧ t.val < 1 then pt i ⟨t.val, h.1, h.2⟩ else center

/-- Petal map sends `0` to `center`. -/
lemma petal_zero (i : ι) : petal i 0 = center := by
  simp only [petal, Icc.coe_zero, lt_self_iff_false, zero_lt_one, and_true, ↓reduceDIte]

/-- Petal map sends `1` to `center`. -/
lemma petal_one (i : ι) : petal i 1 = center := by
  simp only [petal, Icc.coe_one, zero_lt_one, lt_self_iff_false, and_false, ↓reduceDIte]

/-- Petal map on the open unit interval `(0, 1)`. -/
lemma petal_of_mem_Ioo (i : ι) {t : I} (h0 : 0 < t.val) (h1 : t.val < 1) :
    petal i t = pt i ⟨t.val, h0, h1⟩ := by
  unfold petal; exact dite_eq_left ⟨h0, h1⟩

/-- Petal map sends endpoints outside `(0, 1)` to `center`. -/
lemma petal_of_not_mem_Ioo (i : ι) {t : I} (h : ¬(0 < t.val ∧ t.val < 1)) :
    petal i t = center := by
  unfold petal; exact dite_eq_right h

/-- The midpoint `pt i (1/2)` of petal `i`. -/
def midpoint (i : ι) : Bouquet ι := pt i ⟨1 / 2, by norm_num, by norm_num⟩

/-- Petal map sends `1/2` to `midpoint i`. -/
lemma petal_half (i : ι) : petal i ⟨1 / 2, by norm_num, by norm_num⟩ = midpoint i := by
  have h0 : (0 : ℝ) < 1 / 2 := by norm_num
  have h1 : (1 / 2 : ℝ) < 1 := by norm_num
  exact petal_of_mem_Ioo i h0 h1

/-- The CW (weak) topology on `Bouquet ι` coinduced by all petal maps `petal i : I → Bouquet ι`. -/
instance instTopologicalSpace : TopologicalSpace (Bouquet ι) :=
  ⨆ i : ι, TopologicalSpace.coinduced (petal i) inferInstance

/-- A set in `Bouquet ι` is open iff its preimage under every `petal i` is open in `I`. -/
lemma isOpen_iff (U : Set (Bouquet ι)) :
    IsOpen U ↔ ∀ i : ι, IsOpen (petal i ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

/-- A set in `Bouquet ι` is closed iff its preimage under every `petal i` is closed in `I`. -/
lemma isClosed_iff (F : Set (Bouquet ι)) :
    IsClosed F ↔ ∀ i : ι, IsClosed (petal i ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each petal characteristic map `petal i : I → Bouquet ι` is continuous. -/
lemma continuous_petal (i : ι) : Continuous (petal i) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff U).mp hU i

/-- A map out of `Bouquet ι` is continuous iff its composition with every `petal i` is continuous.
-/
lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : Bouquet ι → Z) :
    Continuous f ↔ ∀ i : ι, Continuous (f ∘ petal i) := by
  constructor
  · intro hf i; exact hf.comp (continuous_petal i)
  · intro hf
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    intro i
    exact (hf i).isOpen_preimage U hU

/-- The open petal `{pt i r | r ∈ (0, 1)}`. -/
def openPetal (i : ι) : Set (Bouquet ι) := {x | ∃ r, x = pt i r}

/-- Each open petal `openPetal i` is open in `Bouquet ι`. -/
lemma isOpen_openPetal (i : ι) : IsOpen (openPetal i) := by
  classical
  rw [isOpen_iff]
  intro j
  by_cases hj : j = i
  · subst hj
    have heq : petal j ⁻¹' openPetal j = {t : I | 0 < t.val ∧ t.val < 1} := by
      ext t
      simp only [mem_preimage, openPetal, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hr⟩
        by_contra hnot
        rw [petal_of_not_mem_Ioo j hnot] at hr
        exact nomatch hr
      · rintro ⟨h0, h1⟩
        exact ⟨⟨t.val, h0, h1⟩, petal_of_mem_Ioo j h0 h1⟩
    rw [heq]
    exact (isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)
  · have heq : petal j ⁻¹' openPetal i = ∅ := by
      ext t
      simp only [mem_preimage, openPetal, mem_ofPred_eq, mem_empty_iff_false, iff_false,
        not_exists]
      intro r hr
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo j ht.1 ht.2] at hr
        exact hj (pt.injEq .. |>.mp hr).1
      · rw [petal_of_not_mem_Ioo j ht] at hr
        exact nomatch hr
    rw [heq]
    exact isOpen_empty

/-- Star neighbourhood around `center` with per-petal radii `δ : ι → ℝ`. -/
def starNbhd (δ : ι → ℝ) : Set (Bouquet ι) :=
  {x | match x with
    | center => True
    | pt i r => r.val < δ i ∨ 1 - δ i < r.val}

/-- Every star neighbourhood with strictly positive radii is open in `Bouquet ι`. -/
lemma isOpen_starNbhd {δ : ι → ℝ} (hδ : ∀ i, 0 < δ i) : IsOpen (starNbhd δ) := by
  rw [isOpen_iff]
  intro i
  have heq : petal i ⁻¹' starNbhd δ = {t : I | t.val < δ i ∨ 1 - δ i < t.val} := by
    ext t
    simp only [mem_preimage, starNbhd, mem_ofPred_eq]
    by_cases ht : 0 < t.val ∧ t.val < 1
    · simp only [petal, ht, and_self, ↓reduceDIte]
    · simp only [petal, ht, ↓reduceDIte, true_iff]
      rcases eq_or_lt_of_le t.property.1 with h0 | h0
      · left; linarith [hδ i]
      · right
        have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun hlt ↦ ht ⟨h0, hlt⟩)
        linarith [hδ i]
  rw [heq]
  exact (isOpen_Iio.preimage continuous_subtypeVal).union
    (isOpen_Ioi.preimage continuous_subtypeVal)

/-- Every open neighbourhood of `center` in `Bouquet ι` contains a `starNbhd δ`. -/
lemma exists_starNbhd_subset {U : Set (Bouquet ι)} (hUo : IsOpen U) (hc : center ∈ U) :
    ∃ δ : ι → ℝ, (∀ i, 0 < δ i) ∧ starNbhd δ ⊆ U := by
  have h1 : ∀ i : ι, ∃ d : ℝ, 0 < d ∧
      ∀ t : I, (t.val < d ∨ 1 - d < t.val) → petal i t ∈ U := fun i ↦ by
    have hopen : IsOpen (petal i ⁻¹' U) := (isOpen_iff U).mp hUo i
    have h0 : (0 : I) ∈ petal i ⁻¹' U := by simpa only [mem_preimage, petal_zero] using hc
    have h1 : (1 : I) ∈ petal i ⁻¹' U := by simpa only [mem_preimage, petal_one] using hc
    obtain ⟨d₀, hd₀pos, hball₀⟩ := Metric.isOpen_iff.mp hopen 0 h0
    obtain ⟨d₁, hd₁pos, hball₁⟩ := Metric.isOpen_iff.mp hopen 1 h1
    refine ⟨min d₀ d₁, lt_min hd₀pos hd₁pos, fun t ht ↦ ?_⟩
    rcases ht with hlt | hgt
    · apply hball₀
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      change |t.val - 0| < d₀
      rw [sub_zero, abs_of_nonneg t.property.1]
      exact lt_of_lt_of_le hlt (min_le_left _ _)
    · apply hball₁
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      change |t.val - 1| < d₁
      rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr t.property.2)]
      have : 1 - t.val < min d₀ d₁ := by linarith
      exact lt_of_lt_of_le this (min_le_right _ _)
  choose δ hδpos hδsub using h1
  refine ⟨δ, hδpos, fun x hx ↦ ?_⟩
  cases x with
  | center => exact hc
  | pt i r =>
    have hsp : petal i ⟨r.val, r.property.1.le, r.property.2.le⟩ = pt i r :=
      petal_of_mem_Ioo i r.property.1 r.property.2
    rw [← hsp]
    exact hδsub i _ hx

/-- Retraction of `Bouquet ι` onto `Circle` along petal `i₀`, collapsing all other petals to `1`. -/
def retractCircle (i₀ : ι) : Bouquet ι → Circle
  | center => 1
  | pt i r =>
    letI := Classical.decEq ι
    if i = i₀ then Circle.exp (2 * Real.pi * r.val) else 1

/-- `retractCircle i₀` maps petal `i₀` via `t ↦ exp(2πt)`. -/
lemma retractCircle_petal_self (i₀ : ι) (t : I) :
    retractCircle i₀ (petal i₀ t) = Circle.exp (2 * Real.pi * t.val) := by
  classical
  by_cases ht : 0 < t.val ∧ t.val < 1
  · simp only [retractCircle, petal, ht, and_self, ↓reduceDIte, ↓reduceIte]
  · simp only [petal, ht, ↓reduceDIte, retractCircle]
    rcases eq_or_lt_of_le t.property.1 with h0 | h0
    · rw [← h0, mul_zero, Circle.exp_zero]
    · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun hlt ↦ ht ⟨h0, hlt⟩)
      rw [h1, mul_one]
      have hper : Circle.exp (0 + 2 * Real.pi) = Circle.exp 0 := Circle.periodic_exp 0
      rw [zero_add, Circle.exp_zero] at hper
      exact hper.symm

/-- `retractCircle i₀` collapses every other petal `i ≠ i₀` to `1 : Circle`. -/
lemma retractCircle_petal_ne {i₀ i : ι} (h : i ≠ i₀) (t : I) :
    retractCircle i₀ (petal i t) = 1 := by
  classical
  by_cases ht : 0 < t.val ∧ t.val < 1
  · rw [petal_of_mem_Ioo i ht.1 ht.2]; simp only [retractCircle, h, ↓reduceIte]
  · rw [petal_of_not_mem_Ioo i ht]; rfl

/-- `retractCircle i₀ : Bouquet ι → Circle` is continuous. -/
lemma continuous_retractCircle (i₀ : ι) : Continuous (retractCircle i₀) := by
  classical
  rw [continuous_iff]
  intro i
  by_cases hi : i = i₀
  · subst hi
    have hfun : retractCircle i ∘ petal i = fun t : I ↦ Circle.exp (2 * Real.pi * t.val) :=
      funext (retractCircle_petal_self i)
    rw [hfun]
    fun_prop
  · have hfun : retractCircle i₀ ∘ petal i = fun _ ↦ 1 := funext (retractCircle_petal_ne hi)
    rw [hfun]
    exact continuous_const

lemma circle_exp_two_pi_ne_one {r : ℝ} (h0 : 0 < r) (h1 : r < 1) :
    Circle.exp (2 * Real.pi * r) ≠ 1 := by
  intro heq
  rw [← Circle.exp_zero, Circle.exp_eq_exp] at heq
  obtain ⟨m, hm⟩ := heq
  rw [zero_add] at hm
  have hpi : (0 : ℝ) < 2 * Real.pi := by positivity
  have hrm : r = (m : ℝ) := by
    have : 2 * Real.pi * r = 2 * Real.pi * (m : ℝ) := by linarith
    exact mul_left_cancel₀ hpi.ne' this
  rw [hrm] at h0 h1
  have hm0 : (0 : ℤ) < m := Int.cast_pos.mp h0
  have hm1 : m < (1 : ℤ) := Int.cast_lt.mp (by simpa only [Int.cast_one] using h1)
  omega

lemma circle_exp_two_pi_injOn :
    InjOn (fun r : ℝ ↦ Circle.exp (2 * Real.pi * r)) (Ioo 0 1) := by
  intro r₁ hr₁ r₂ hr₂ heq
  rw [Circle.exp_eq_exp] at heq
  obtain ⟨m, hm⟩ := heq
  have hpi : (0 : ℝ) < 2 * Real.pi := by positivity
  have hdiff : r₁ - r₂ = (m : ℝ) := by
    have : 2 * Real.pi * (r₁ - r₂) = 2 * Real.pi * (m : ℝ) := by linarith
    exact mul_left_cancel₀ hpi.ne' this
  have hlt1 : (m : ℝ) < 1 := by linarith [hr₁.2, hr₂.1]
  have hgt : (-1 : ℝ) < (m : ℝ) := by linarith [hr₁.1, hr₂.2]
  have hm1 : m < 1 := Int.cast_lt.mp (by simpa only [Int.cast_one] using hlt1)
  have hm2 : -1 < m := Int.cast_lt.mp (by simpa using hgt)
  have hm0 : m = 0 := by omega
  subst hm0
  simp only [Int.cast_zero] at hdiff
  linarith

/-- The quotient map `I → Circle` sending `t ↦ Circle.exp (2πt)`. -/
def unitToCircle (t : I) : Circle := Circle.exp (2 * Real.pi * t.val)

/-- `unitToCircle : I → Circle` is continuous. -/
lemma continuous_unitToCircle : Continuous unitToCircle := by
  unfold unitToCircle; fun_prop

/-- `unitToCircle : I → Circle` is surjective. -/
lemma surjective_unitToCircle : Surjective unitToCircle := by
  intro z
  let θ : ℝ := Complex.arg z
  have hlo : -Real.pi < θ := Complex.neg_pi_lt_arg z
  have hhi : θ ≤ Real.pi := Complex.arg_le_pi z
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  by_cases hθ : 0 ≤ θ
  · let t : I := ⟨θ / (2 * Real.pi), div_nonneg hθ (by positivity),
      (div_le_one (by positivity)).mpr (by linarith)⟩
    refine ⟨t, ?_⟩
    simp only [unitToCircle, t]
    have hmul : 2 * Real.pi * (θ / (2 * Real.pi)) = θ := mul_div_cancel₀ θ (by positivity)
    rw [hmul]
    exact Circle.exp_arg z
  · let t : I := ⟨(θ + 2 * Real.pi) / (2 * Real.pi),
      div_nonneg (by linarith) (by positivity),
      (div_le_one (by positivity)).mpr (by linarith)⟩
    refine ⟨t, ?_⟩
    simp only [unitToCircle, t]
    have hmul : 2 * Real.pi * ((θ + 2 * Real.pi) / (2 * Real.pi)) = θ + 2 * Real.pi :=
      mul_div_cancel₀ _ (by positivity)
    rw [hmul, Circle.periodic_exp θ]
    exact Circle.exp_arg z

/-- `unitToCircle : I → Circle` is a quotient map. -/
lemma isQuotientMap_unitToCircle : IsQuotientMap unitToCircle :=
  continuous_unitToCircle.isClosedMap.isQuotientMap continuous_unitToCircle surjective_unitToCircle

/-- Two points of `I` have the same image under `unitToCircle` iff they are equal or `{0, 1}`. -/
lemma unitToCircle_eq_iff {t₁ t₂ : I} :
    unitToCircle t₁ = unitToCircle t₂ ↔
      t₁ = t₂ ∨ (t₁ = 0 ∧ t₂ = 1) ∨ (t₁ = 1 ∧ t₂ = 0) := by
  constructor
  · intro heq
    rw [unitToCircle, unitToCircle, Circle.exp_eq_exp] at heq
    obtain ⟨m, hm⟩ := heq
    have hpi : (0 : ℝ) < 2 * Real.pi := by positivity
    have hdiff : t₁.val - t₂.val = (m : ℝ) := by
      have : 2 * Real.pi * (t₁.val - t₂.val) = 2 * Real.pi * (m : ℝ) := by linarith
      exact mul_left_cancel₀ hpi.ne' this
    have hle1 : (m : ℝ) ≤ 1 := by linarith [t₁.property.2, t₂.property.1]
    have hge : (-1 : ℝ) ≤ (m : ℝ) := by linarith [t₁.property.1, t₂.property.2]
    have hm1 : m ≤ 1 := Int.cast_le.mp (by simpa only [Int.cast_one] using hle1)
    have hm2 : -1 ≤ m := Int.cast_le.mp (by simpa using hge)
    have hcases : m = -1 ∨ m = 0 ∨ m = 1 := by omega
    rcases hcases with rfl | rfl | rfl
    · right; left
      simp only [Int.cast_neg, Int.cast_one] at hdiff
      refine ⟨Subtype.ext ?_, Subtype.ext ?_⟩
      · change t₁.val = 0; linarith [t₁.property.1, t₂.property.2]
      · change t₂.val = 1; linarith [t₁.property.1, t₂.property.2]
    · left
      simp only [Int.cast_zero] at hdiff
      exact Subtype.ext (by linarith)
    · right; right
      simp only [Int.cast_one] at hdiff
      refine ⟨Subtype.ext ?_, Subtype.ext ?_⟩
      · change t₁.val = 1; linarith [t₁.property.2, t₂.property.1]
      · change t₂.val = 0; linarith [t₁.property.2, t₂.property.1]
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · simp only [unitToCircle, Icc.coe_zero, mul_zero, Circle.exp_zero, Icc.coe_one, mul_one,
        Circle.exp_two_pi]
    · simp only [unitToCircle, Icc.coe_one, mul_one, Circle.exp_two_pi, Icc.coe_zero, mul_zero,
        Circle.exp_zero]

/-- Inclusion of `Circle` onto petal `i₀` of `Bouquet ι`, sending `1 ↦ center`. -/
def petalCircle (i₀ : ι) (z : Circle) : Bouquet ι :=
  petal i₀ (surjInv surjective_unitToCircle z)

/-- `petalCircle i₀ ∘ unitToCircle = petal i₀`. -/
lemma petalCircle_unitToCircle (i₀ : ι) (t : I) :
    petalCircle i₀ (unitToCircle t) = petal i₀ t := by
  have heq : unitToCircle (surjInv surjective_unitToCircle (unitToCircle t)) = unitToCircle t :=
    surjInv_eq surjective_unitToCircle (unitToCircle t)
  rcases unitToCircle_eq_iff.mp heq with h | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · simp only [petalCircle, h]
  · dsimp only [petalCircle]; rw [h1, h2, petal_zero, petal_one]
  · dsimp only [petalCircle]; rw [h1, h2, petal_zero, petal_one]

/-- `petalCircle i₀ : Circle → Bouquet ι` is continuous. -/
lemma continuous_petalCircle (i₀ : ι) : Continuous (petalCircle i₀) := by
  rw [isQuotientMap_unitToCircle.continuous_iff]
  have hfun : petalCircle i₀ ∘ unitToCircle = petal i₀ := funext (petalCircle_unitToCircle i₀)
  rw [hfun]
  exact continuous_petal i₀

/-- `retractCircle i₀` is a left inverse to `petalCircle i₀`. -/
lemma retractCircle_petalCircle_self (i₀ : ι) (z : Circle) :
    retractCircle i₀ (petalCircle i₀ z) = z := by
  obtain ⟨t, rfl⟩ := surjective_unitToCircle z
  rw [petalCircle_unitToCircle, retractCircle_petal_self]
  rfl

/-- `retractCircle i₀` collapses every other petal `petalCircle i` (`i ≠ i₀`) to `1`. -/
lemma retractCircle_petalCircle_ne {i₀ i : ι} (h : i ≠ i₀) (z : Circle) :
    retractCircle i₀ (petalCircle i z) = 1 := by
  obtain ⟨t, rfl⟩ := surjective_unitToCircle z
  rw [petalCircle_unitToCircle, retractCircle_petal_ne h]

/-- `Bouquet ι` is Hausdorff: separated by `retractCircle i`. -/
instance instT2Space : T2Space (Bouquet ι) := by
  classical
  refine T2Space.of_injective_continuous (f := fun x : Bouquet ι ↦ fun i : ι ↦ retractCircle i x)
    ?_ (continuous_pi continuous_retractCircle)
  intro x y hxy
  cases x with
  | center =>
    cases y with
    | center => rfl
    | pt j r =>
      have := congrFun hxy j
      simp only [retractCircle, ↓reduceIte] at this
      exact (circle_exp_two_pi_ne_one r.property.1 r.property.2 this.symm).elim
  | pt i r =>
    cases y with
    | center =>
      have := congrFun hxy i
      simp only [retractCircle, ↓reduceIte] at this
      exact (circle_exp_two_pi_ne_one r.property.1 r.property.2 this).elim
    | pt j s =>
      by_cases hij : i = j
      · subst hij
        have := congrFun hxy i
        simp only [retractCircle, ↓reduceIte] at this
        have hr : r.val = s.val := circle_exp_two_pi_injOn r.property s.property this
        exact congrArg (pt i) (Subtype.ext hr)
      · have := congrFun hxy i
        simp only [retractCircle, ↓reduceIte, Ne.symm hij] at this
        exact (circle_exp_two_pi_ne_one r.property.1 r.property.2 this).elim

/-- `Bouquet ι` is nonempty. -/
instance instNonempty : Nonempty (Bouquet ι) := ⟨center⟩

/-- `Bouquet ι` is nontrivial whenever `ι` is nonempty. -/
theorem nontrivial [Nonempty ι] : Nontrivial (Bouquet ι) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨⟨center, midpoint i, by simp [midpoint]⟩⟩

/-- `Bouquet ι` is path-connected. -/
instance instPathConnectedSpace : PathConnectedSpace (Bouquet ι) := by
  refine ⟨⟨center⟩, fun x y ↦ ?_⟩
  have hjoin : ∀ z : Bouquet ι, Joined center z := fun z ↦ by
    cases z with
    | center => exact Joined.refl center
    | pt i r =>
      refine ⟨{
        toFun := fun s ↦ petal i ⟨s.val * r.val,
          mul_nonneg s.property.1 r.property.1.le,
          (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2.le⟩
        continuous_toFun := (continuous_petal i).comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := by
          have h0 : (⟨((0 : I) : ℝ) * r.val,
              mul_nonneg (0 : I).property.1 r.property.1.le,
              (mul_le_of_le_one_left r.property.1.le (0 : I).property.2).trans
                r.property.2.le⟩ : I) = 0 := Subtype.ext (zero_mul _)
          change petal i _ = center
          rw [h0, petal_zero]
        target' := by
          have h1 : (⟨((1 : I) : ℝ) * r.val,
              mul_nonneg (1 : I).property.1 r.property.1.le,
              (mul_le_of_le_one_left r.property.1.le (1 : I).property.2).trans
                r.property.2.le⟩ : I) = ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
            Subtype.ext (one_mul _)
          change petal i _ = pt i r
          rw [h1, petal_of_mem_Ioo i r.property.1 r.property.2]
      }⟩
  exact (hjoin x).symm.trans (hjoin y)

/-- `Bouquet ι` is compact whenever `ι` is finite. -/
theorem compactSpace [Finite ι] : CompactSpace (Bouquet ι) := by
  rw [← isCompact_univ_iff]
  have huniv : (Set.univ : Set (Bouquet ι)) = {center} ∪ ⋃ i : ι, range (petal i) := by
    ext x
    simp only [mem_univ, mem_union, mem_singleton_iff, mem_iUnion, mem_range, true_iff]
    cases x with
    | center => exact Or.inl rfl
    | pt i r =>
      right
      exact ⟨i, ⟨r.val, r.property.1.le, r.property.2.le⟩,
        petal_of_mem_Ioo i r.property.1 r.property.2⟩
  rw [huniv]
  exact isCompact_singleton.union (isCompact_iUnion fun i ↦ isCompact_range (continuous_petal i))

/-- `Bouquet ι` is locally compact whenever `ι` is finite. -/
theorem locallyCompactSpace [Finite ι] : LocallyCompactSpace (Bouquet ι) := by
  have := compactSpace (ι := ι)
  infer_instance

/-- 0-cell characteristic map for `Bouquet ι` (`center`). -/
private def bouquetCWMap0 : PartialEquiv (Fin 0 → ℝ) (Bouquet ι) where
  toFun := fun _ ↦ center
  invFun := fun _ ↦ Fin.elim0
  source := Metric.ball 0 1
  target := {center}
  map_source' := fun _ _ ↦ rfl
  map_target' := fun _ _ ↦ by
    rw [Metric.mem_ball, dist_zero_right]
    have : Fin.elim0 = (0 : Fin 0 → ℝ) := Subsingleton.elim _ _
    rw [this, norm_zero]; exact zero_lt_one
  left_inv' := fun _ _ ↦ by ext i; exact i.elim0
  right_inv' := fun _ hx ↦ hx.symm

/-- 1-cell characteristic map for petal `i` of `Bouquet ι`. -/
private def bouquetCWMap1 [DecidableEq ι] (i : ι) : PartialEquiv (Fin 1 → ℝ) (Bouquet ι) where
  toFun := fun v ↦ petal i (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
  invFun := fun x ↦ match x with
    | center => fun _ ↦ 0
    | pt j r => if j = i then fun _ ↦ 2 * r.val - 1 else fun _ ↦ 0
  source := Metric.ball 0 1
  target := openPetal i
  map_source' := fun v hv ↦ by
    have hv0 : |v 0| < 1 := by
      have := Metric.mem_ball.mp hv
      rw [dist_zero_right] at this
      exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
    rcases abs_lt.mp hv0 with ⟨h1, h2⟩
    have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    have h0 : 0 < (v 0 + 1) / 2 := by linarith
    have hlt1 : (v 0 + 1) / 2 < 1 := by linarith
    refine ⟨⟨(v 0 + 1) / 2, h0, hlt1⟩, ?_⟩
    simp only [Set.projIcc_of_mem zero_le_one hmem]
    exact petal_of_mem_Ioo i h0 hlt1
  map_target' := fun x ⟨r, hxr⟩ ↦ by
    rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _
    rw [hxr]
    simp only [↓reduceIte]
    exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
  left_inv' := fun v hv ↦ by
    ext j
    have hj : j = 0 := Subsingleton.elim j 0
    subst hj
    have hv0 : |v 0| < 1 := by
      have := Metric.mem_ball.mp hv
      rw [dist_zero_right] at this
      exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
    rcases abs_lt.mp hv0 with ⟨h1, h2⟩
    have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    have h0 : 0 < (v 0 + 1) / 2 := by linarith
    have hlt1 : (v 0 + 1) / 2 < 1 := by linarith
    have hto : petal i (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2)) =
        pt i ⟨(v 0 + 1) / 2, h0, hlt1⟩ := by
      simp only [Set.projIcc_of_mem zero_le_one hmem]
      exact petal_of_mem_Ioo i h0 hlt1
    rw [hto]
    simp only [↓reduceIte]
    ring
  right_inv' := fun x ⟨r, hxr⟩ ↦ by
    rw [hxr]
    simp only [↓reduceIte]
    have heq : ((2 * r.val - 1) + 1) / 2 = r.val := by ring
    have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2.le⟩
    rw [heq, Set.projIcc_of_mem zero_le_one hmem]
    exact petal_of_mem_Ioo i r.property.1 r.property.2

/-- `Bouquet ι` is a CW-complex with one 0-cell `{center}` and `ι`-many 1-cells `openPetal i`. -/
theorem cwComplexSpace : CWComplexSpace (Bouquet ι) := by
  classical
  refine ⟨inferInstance, ⟨?_⟩⟩
  let Cell : ℕ → Type _
    | 0 => PUnit
    | 1 => ι
    | _ + 2 => PEmpty
  let map0 : PUnit → PartialEquiv (Fin 0 → ℝ) (Bouquet ι) := fun _ ↦ bouquetCWMap0
  let map1 : ι → PartialEquiv (Fin 1 → ℝ) (Bouquet ι) := bouquetCWMap1
  let to1 (i : ι) (v : Fin 1 → ℝ) : Bouquet ι := (map1 i) v
  let inv1 (i : ι) (x : Bouquet ι) : Fin 1 → ℝ := (map1 i).symm x
  let mapCell : (n : ℕ) → Cell n → PartialEquiv (Fin n → ℝ) (Bouquet ι)
    | 0 => map0
    | 1 => map1
    | _ + 2 => fun c ↦ c.elim
  have hclosed1 : ∀ i : ι, map1 i '' Metric.closedBall 0 1 = range (petal i) := fun i ↦ by
    ext x
    constructor
    · rintro ⟨v, _, rfl⟩; exact ⟨_, rfl⟩
    · rintro ⟨t, rfl⟩
      refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
      · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
        intro _
        exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
      · change petal i (Set.projIcc (0 : ℝ) 1 zero_le_one (((2 * t.val - 1) + 1) / 2)) = petal i t
        have heq : ((2 * t.val - 1) + 1) / 2 = t.val := by ring
        simp only [heq, Set.projIcc_of_mem zero_le_one t.property]
  exact Topology.CWComplex.mk
    (cell := Cell)
    (map := mapCell)
    (source_eq := fun n c ↦ by cases n with
      | zero => rfl
      | succ n => cases n with | zero => rfl | succ n => exact c.elim)
    (continuousOn := fun n c ↦ by cases n with
      | zero => exact continuousOn_const
      | succ n => cases n with
        | zero =>
          exact ((continuous_petal c).comp (continuous_projIcc.comp
            (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
        | succ n => exact c.elim)
    (continuousOn_symm := fun n c ↦ by cases n with
      | zero => exact continuousOn_const
      | succ n => cases n with
        | zero =>
          change ContinuousOn (inv1 c) (openPetal c)
          rw [continuousOn_open_iff (isOpen_openPetal c)]
          intro W hWo
          rw [isOpen_iff]
          intro j
          by_cases hj : j = c
          · subst hj
            have heq : petal j ⁻¹' (openPetal j ∩ inv1 j ⁻¹' W) =
                {t : I | 0 < t.val ∧ t.val < 1} ∩
                  (fun t : I ↦ (fun _ : Fin 1 ↦ 2 * t.val - 1)) ⁻¹' W := by
              ext t
              simp only [mem_preimage, mem_inter_iff, openPetal, mem_ofPred_eq]
              constructor
              · rintro ⟨⟨r, hr⟩, hW⟩
                by_cases ht : 0 < t.val ∧ t.val < 1
                · rw [petal_of_mem_Ioo j ht.1 ht.2] at hW
                  exact ⟨ht, by simpa [inv1, map1, bouquetCWMap1] using hW⟩
                · rw [petal_of_not_mem_Ioo j ht] at hr
                  exact nomatch hr
              · rintro ⟨⟨h0, h1⟩, hW⟩
                rw [petal_of_mem_Ioo j h0 h1]
                exact ⟨⟨⟨t.val, h0, h1⟩, rfl⟩, by simpa [inv1, map1, bouquetCWMap1] using hW⟩
            rw [heq]
            exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
              (isOpen_Iio.preimage continuous_subtypeVal)).inter
              (hWo.preimage (continuous_pi fun _ ↦
                (continuous_const.mul continuous_subtypeVal).sub continuous_const))
          · have heq : petal j ⁻¹' (openPetal c ∩ inv1 c ⁻¹' W) = ∅ := by
              ext t
              simp only [mem_preimage, mem_inter_iff, openPetal, mem_ofPred_eq,
                mem_empty_iff_false, iff_false]
              rintro ⟨⟨r, hr⟩, _⟩
              by_cases ht : 0 < t.val ∧ t.val < 1
              · rw [petal_of_mem_Ioo j ht.1 ht.2] at hr
                exact hj (pt.injEq .. |>.mp hr).1
              · rw [petal_of_not_mem_Ioo j ht] at hr
                exact nomatch hr
            rw [heq]
            exact isOpen_empty
        | succ n => exact c.elim)
    (pairwiseDisjoint' := by
      rintro ⟨n₁, c₁⟩ _ ⟨n₂, c₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
      cases n₁ with
      | zero =>
        cases n₂ with
        | zero => exact hne (by cases c₁; cases c₂; rfl)
        | succ n₂ =>
          cases n₂ with
          | zero =>
            obtain ⟨r, hr⟩ := (map1 c₂).map_source hv₂
            have hEq : map1 c₂ v₂ = center := hx₂
            rw [hr] at hEq
            exact nomatch hEq
          | succ _ => exact c₂.elim
      | succ n₁ =>
        cases n₁ with
        | zero =>
          obtain ⟨r₁, hr₁⟩ := (map1 c₁).map_source hv₁
          cases n₂ with
          | zero =>
            have hEq : center = map1 c₁ v₁ := hx₂
            rw [hr₁] at hEq
            exact nomatch hEq
          | succ n₂ =>
            cases n₂ with
            | zero =>
              obtain ⟨r₂, hr₂⟩ := (map1 c₂).map_source hv₂
              have hEq : map1 c₂ v₂ = map1 c₁ v₁ := hx₂
              rw [hr₁, hr₂] at hEq
              simp only [pt.injEq] at hEq
              exact hne (by rw [hEq.1])
            | succ _ => exact c₂.elim
        | succ _ => exact c₁.elim)
    (mapsTo' := fun n c ↦ by
      cases n with
      | zero =>
        refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
        have hnorm : ‖v‖ = 1 := by rw [Metric.mem_sphere, dist_zero_right] at hv; exact hv
        have h0 : ‖v‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
            Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
        linarith
      | succ n =>
        cases n with
        | zero =>
          let J : (m : ℕ) → Finset (Cell m)
            | 0 => {PUnit.unit}
            | _ + 1 => ∅
          refine ⟨J, fun v hv ↦ ?_⟩
          have hnorm : ‖v‖ = 1 := by rw [Metric.mem_sphere, dist_zero_right] at hv; exact hv
          have hv0 : |v 0| = 1 := by
            have hu : (Finset.univ : Finset (Fin 1)) = {0} := rfl
            have : ‖v‖ = |v 0| := by
              rw [Pi.norm_def, hu, Finset.sup_singleton]; simp only [Fin.isValue, coe_nnNorm,
                  Real.norm_eq_abs]
            rw [← this, hnorm]
          refine Set.mem_iUnion₂.mpr ⟨0, zero_lt_one, Set.mem_iUnion₂.mpr ⟨PUnit.unit, by simp [J],
            Fin.elim0, by
              rw [Metric.mem_closedBall, dist_zero_right]
              have : Fin.elim0 = (0 : Fin 0 → ℝ) := Subsingleton.elim _ _
              rw [this, norm_zero]; exact zero_le_one, ?_⟩⟩
          change center = petal c (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
          rcases (abs_eq zero_le_one).mp hv0 with hpos | hneg
          · have h1 : (v 0 + 1) / 2 = 1 := by linarith
            rw [h1, Set.projIcc_right zero_le_one]; exact (petal_one c).symm
          · have h0 : (v 0 + 1) / 2 = 0 := by linarith
            rw [h0, Set.projIcc_left zero_le_one]; exact (petal_zero c).symm
        | succ _ => exact c.elim)
    (closed' := fun A _ hA ↦ by
      rw [isClosed_iff]
      intro i
      have h1 : IsClosed (A ∩ range (petal i)) := by rw [← hclosed1 i]; exact hA 1 i
      have heq : petal i ⁻¹' A = petal i ⁻¹' (A ∩ range (petal i)) := by ext t; simp only [
          mem_preimage, preimage_inter, preimage_range, subset_univ, inf_of_le_left]
      rw [heq]
      exact h1.preimage (continuous_petal i))
    (union' := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      cases x with
      | center =>
        refine ⟨0, PUnit.unit, Fin.elim0, ?_, rfl⟩
        rw [Metric.mem_closedBall, dist_zero_right]
        have : Fin.elim0 = (0 : Fin 0 → ℝ) := Subsingleton.elim _ _
        rw [this, norm_zero]; exact zero_le_one
      | pt i r =>
        refine ⟨1, i, fun _ ↦ 2 * r.val - 1, ?_, ?_⟩
        · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
          intro _
          exact abs_le.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
        · change petal i (Set.projIcc (0 : ℝ) 1 zero_le_one (((2 * r.val - 1) + 1) / 2)) = pt i r
          have heq : ((2 * r.val - 1) + 1) / 2 = r.val := by ring
          have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2.le⟩
          rw [heq, Set.projIcc_of_mem zero_le_one hmem]
          exact petal_of_mem_Ioo i (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
            r.property.1 r.property.2)


/-- Every compact subset of `Bouquet ι` meets only finitely many open petals. -/
theorem isCompact_finite_petals {K : Set (Bouquet ι)} (hK : IsCompact K) :
    {i : ι | ∃ r : Ioo (0 : ℝ) 1, pt i r ∈ K}.Finite := by
  classical
  let S : Set ι := {i : ι | ∃ r : Ioo (0 : ℝ) 1, pt i r ∈ K}
  choose rf hrf using fun i : S ↦ i.property
  let D : Set (Bouquet ι) := range fun i : S ↦ pt i.val (rf i)
  have hD_closed : ∀ T : Set (Bouquet ι), T ⊆ D → IsClosed T := fun T hT ↦ by
    rw [isClosed_iff]
    intro i
    have hsub : (petal i ⁻¹' T).Subsingleton := fun t₁ ht₁ t₂ ht₂ ↦ by
      obtain ⟨j₁, hj₁⟩ := hT ht₁
      obtain ⟨j₂, hj₂⟩ := hT ht₂
      have h1 : 0 < t₁.val ∧ t₁.val < 1 := by
        by_contra h
        rw [petal_of_not_mem_Ioo i h] at hj₁
        exact nomatch hj₁
      have h2 : 0 < t₂.val ∧ t₂.val < 1 := by
        by_contra h
        rw [petal_of_not_mem_Ioo i h] at hj₂
        exact nomatch hj₂
      rw [petal_of_mem_Ioo i h1.1 h1.2] at hj₁
      rw [petal_of_mem_Ioo i h2.1 h2.2] at hj₂
      simp only [pt.injEq] at hj₁ hj₂
      have hji : j₁ = j₂ := Subtype.ext (hj₁.1.trans hj₂.1.symm)
      subst hji
      exact Subtype.ext (congrArg (fun r : Ioo (0 : ℝ) 1 ↦ r.val) (hj₁.2.symm.trans hj₂.2))
    exact hsub.finite.isClosed
  have hD_cmp : IsCompact D := hK.of_isClosed_subset (hD_closed D subset_rfl)
    (range_subset_iff.mpr hrf)
  have hcov : D ⊆ ⋃ i : S, (D \ {pt i.val (rf i)})ᶜ := fun y hy ↦ by
    obtain ⟨i, rfl⟩ := hy
    exact mem_iUnion.mpr ⟨i, fun h ↦ h.2 rfl⟩
  obtain ⟨F, hF⟩ := hD_cmp.elim_finite_subcover (fun i : S ↦ (D \ {pt i.val (rf i)})ᶜ)
    (fun i ↦ (hD_closed _ sdiff_subset).isOpen_compl) hcov
  have hS_eq : (Set.univ : Set S) ⊆ (F : Set S) := fun i _ ↦ by
    have hmem := hF (mem_range_self i)
    simp only [mem_iUnion] at hmem
    obtain ⟨j, hjF, hnot⟩ := hmem
    have heq : pt i.val (rf i) = pt j.val (rf j) := by
      by_contra hne; exact hnot ⟨mem_range_self i, hne⟩
    simp only [pt.injEq] at heq
    have hij : i = j := Subtype.ext heq.1
    exact hij ▸ hjF
  have hfinS : (Set.univ : Set S).Finite := F.finite_toSet.subset hS_eq
  have : Finite S := Set.finite_univ_iff.mp hfinS
  exact Set.toFinite S

/-- When `ι` is infinite, `Bouquet ι` is not locally compact. -/
theorem not_locallyCompactSpace [Infinite ι] : ¬LocallyCompactSpace (Bouquet ι) := by
  intro _
  obtain ⟨K, hKcmp, hKmem⟩ := exists_compact_mem_nhds (center : Bouquet ι)
  obtain ⟨U, hUK, hUo, hcU⟩ := _root_.mem_nhds_iff.mp hKmem
  obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset hUo hcU
  obtain ⟨i, hi⟩ := (isCompact_finite_petals hKcmp).exists_notMem
  apply hi
  let r : Ioo (0 : ℝ) 1 :=
    ⟨min (δ i / 2) (1 / 2), lt_min (half_pos (hδpos i)) (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num)⟩
  refine ⟨r, hUK (hδsub (Or.inl ?_))⟩
  exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i))

/-- When `ι` is infinite, `Bouquet ι` is not compact. -/
theorem not_compactSpace [Infinite ι] : ¬CompactSpace (Bouquet ι) := fun _ ↦
  not_locallyCompactSpace (ι := ι) inferInstance

/-- `Bouquet ι` is separable whenever `ι` is countable. -/
theorem separableSpace [Countable ι] : SeparableSpace (Bouquet ι) := by
  by_cases hemp : IsEmpty ι
  · refine ⟨{center}, countable_singleton _, ?_⟩
    rw [dense_iff_inter_open]
    intro U _ ⟨x, hx⟩
    cases x with
    | center => exact ⟨center, hx, rfl⟩
    | pt i _ => exact (hemp.false i).elim
  · rw [not_isEmpty_iff] at hemp
    obtain ⟨i₀⟩ := hemp
    let f : ι × {q : ℚ // (0 : ℝ) ≤ q ∧ (q : ℝ) ≤ 1} → Bouquet ι :=
      fun p ↦ petal p.1 ⟨(p.2.val : ℝ), p.2.property.1, p.2.property.2⟩
    refine ⟨range f, countable_range f, ?_⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hx⟩
    cases x with
    | center =>
      refine ⟨f (i₀, ⟨0, by norm_num, by norm_num⟩), ?_, ⟨_, rfl⟩⟩
      simpa only [Rat.cast_zero, Icc.mk_zero, petal_zero, f] using hx
    | pt i r =>
      have hopen : IsOpen (petal i ⁻¹' U) := (isOpen_iff U).mp hUo i
      let rI : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have hmem : rI ∈ petal i ⁻¹' U := by
        have hpeq : petal i rI = pt i r := petal_of_mem_Ioo i (t := rI) r.property.1 r.property.2
        rwa [mem_preimage, hpeq]
      obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hopen rI hmem
      have hlo : max (0 : ℝ) (r.val - ε / 2) < r.val := max_lt r.property.1 (by linarith)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlo
      have hq0 : (0 : ℝ) ≤ q := le_trans (le_max_left _ _) hq1.le
      have hq_le1 : (q : ℝ) ≤ 1 := hq2.le.trans r.property.2.le
      refine ⟨f (i, ⟨q, hq0, hq_le1⟩), hball ?_, ⟨_, rfl⟩⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have h1 : r.val - ε / 2 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
      exact abs_lt.mpr ⟨by linarith, by linarith⟩

/-- `UncountableBouquet` is not separable: it has `ω₁` pairwise disjoint nonempty open petals. -/
theorem not_separableSpace_uncountableBouquet : ¬SeparableSpace UncountableBouquet := by
  intro ⟨D, hDcnt, hDdense⟩
  have hpick : ∀ α : OmegaOne, ∃ x ∈ D, ∃ r : Ioo (0 : ℝ) 1, x = pt α r := fun α ↦ by
    have hne : (openPetal α).Nonempty := ⟨midpoint α, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩
    obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty _ (isOpen_openPetal α) hne
    exact ⟨x, hxD, hxU⟩
  choose g hgD hgU using hpick
  have hinj : Injective g := fun α β h ↦ by
    obtain ⟨r₁, hr₁⟩ := hgU α
    obtain ⟨r₂, hr₂⟩ := hgU β
    have hpt : pt α r₁ = pt β r₂ := hr₁.symm.trans (h.trans hr₂)
    exact (pt.injEq .. |>.mp hpt).1
  have hcnt : Countable OmegaOne := by
    have : Countable D := hDcnt.to_subtype
    exact Function.Injective.countable (f := fun α ↦ (⟨g α, hgD α⟩ : D))
      fun α β h ↦ hinj (congrArg Subtype.val h)
  exact not_countable_iff.mpr OmegaOne.instUncountable hcnt

end Bouquet

/-! ### Part 3: Universal cover `CayleyTree ι → Bouquet ι` -/

/-- The Cayley tree of `FreeGroup ι`: vertices are elements `g : FreeGroup ι`, and open edges are
indexed by `(g, i)` joining `g` to `g * FreeGroup.of i`. -/
inductive CayleyTree (ι : Type*) : Type _
  | vertex (g : FreeGroup ι) : CayleyTree ι
  | edgePt (g : FreeGroup ι) (i : ι) (r : Set.Ioo (0 : ℝ) 1) : CayleyTree ι

namespace CayleyTree

variable {ι : Type*}

/-- Characteristic map of the edge `(g, i)` from vertex `g` (`t = 0`) to `g * FreeGroup.of i`
(`t = 1`). -/
def edge (g : FreeGroup ι) (i : ι) (t : I) : CayleyTree ι :=
  if h0 : t.val = 0 then vertex g
  else if h1 : t.val = 1 then vertex (g * FreeGroup.of i)
  else edgePt g i ⟨t.val, lt_of_le_of_ne t.property.1 (Ne.symm h0),
    lt_of_le_of_ne t.property.2 h1⟩

/-- Edge `edge g i` starts at `vertex g`. -/
lemma edge_zero (g : FreeGroup ι) (i : ι) : edge g i 0 = vertex g := by
  simp only [edge, Icc.coe_zero, ↓reduceDIte]

/-- Edge `edge g i` ends at `vertex (g * FreeGroup.of i)`. -/
lemma edge_one (g : FreeGroup ι) (i : ι) : edge g i 1 = vertex (g * FreeGroup.of i) := by
  simp only [edge, Icc.coe_one, one_ne_zero, ↓reduceDIte]

/-- Edge `edge g i` on the open interval `(0, 1)`. -/
lemma edge_of_mem_Ioo (g : FreeGroup ι) (i : ι) {t : I} (h0 : 0 < t.val) (h1 : t.val < 1) :
    edge g i t = edgePt g i ⟨t.val, h0, h1⟩ := by
  simp only [edge, h0.ne', ↓reduceDIte, h1.ne]

/-- The CW (weak) topology on `CayleyTree ι` coinduced by all edge maps `edge g i`. -/
instance instTopologicalSpace : TopologicalSpace (CayleyTree ι) :=
  ⨆ p : FreeGroup ι × ι, TopologicalSpace.coinduced (edge p.1 p.2) inferInstance

/-- A set in `CayleyTree ι` is open iff its preimage under every `edge g i` is open in `I`. -/
lemma isOpen_iff (U : Set (CayleyTree ι)) :
    IsOpen U ↔ ∀ (g : FreeGroup ι) (i : ι), IsOpen (edge g i ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced, Prod.forall]

/-- Every edge characteristic map `edge g i : I → CayleyTree ι` is continuous. -/
lemma continuous_edge (g : FreeGroup ι) (i : ι) : Continuous (edge g i) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff U).mp hU g i

/-- A map out of `CayleyTree ι` is continuous iff its composition with every `edge g i` is
continuous. -/
lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : CayleyTree ι → Z) :
    Continuous f ↔ ∀ (g : FreeGroup ι) (i : ι), Continuous (f ∘ edge g i) := by
  constructor
  · intro hf g i; exact hf.comp (continuous_edge g i)
  · intro hf
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    intro g i
    exact (hf g i).isOpen_preimage U hU

/-- Left deck-transformation action of `FreeGroup ι` on `CayleyTree ι`. -/
instance instMulAction : MulAction (FreeGroup ι) (CayleyTree ι) where
  smul h
    | vertex g => vertex (h * g)
    | edgePt g i r => edgePt (h * g) i r
  one_smul x := by
    cases x <;> simp [HSMul.hSMul, SMul.smul]
  mul_smul h₁ h₂ x := by
    cases x <;> simp [HSMul.hSMul, SMul.smul, mul_assoc]

/-- Deck action on a vertex of `CayleyTree ι`. -/
lemma smul_vertex (h g : FreeGroup ι) : h • vertex g = vertex (h * g) := rfl

/-- Deck action on an interior edge point of `CayleyTree ι`. -/
lemma smul_edgePt (h g : FreeGroup ι) (i : ι) (r : Ioo (0 : ℝ) 1) :
    h • edgePt g i r = edgePt (h * g) i r := rfl

/-- Deck action maps `edge g i` to `edge (h * g) i`. -/
lemma smul_edge (h g : FreeGroup ι) (i : ι) (t : I) :
    h • edge g i t = edge (h * g) i t := by
  by_cases h0 : t.val = 0
  · simp only [edge, h0, ↓reduceDIte, smul_vertex]
  · by_cases h1 : t.val = 1
    · simp only [edge, h1, one_ne_zero, ↓reduceDIte, smul_vertex, mul_assoc]
    · simp only [edge, h0, ↓reduceDIte, h1, smul_edgePt]

/-- Each deck transformation of `CayleyTree ι` is continuous. -/
instance instContinuousConstSMul : ContinuousConstSMul (FreeGroup ι) (CayleyTree ι) := by
  refine ⟨fun h ↦ ?_⟩
  rw [continuous_iff]
  intro g i
  have hfun : (fun x : CayleyTree ι ↦ h • x) ∘ edge g i = edge (h * g) i :=
    funext (smul_edge h g i)
  rw [hfun]
  exact continuous_edge (h * g) i

/-- The covering projection `CayleyTree ι → Bouquet ι`. -/
def proj : CayleyTree ι → Bouquet ι
  | vertex _ => Bouquet.center
  | edgePt _ i r => Bouquet.pt i r

/-- `proj` maps `edge g i` to `Bouquet.petal i`. -/
lemma proj_edge (g : FreeGroup ι) (i : ι) (t : I) :
    proj (edge g i t) = Bouquet.petal i t := by
  by_cases h0 : t.val = 0
  · have ht : t = 0 := Subtype.ext h0
    subst ht; simp only [proj, edge_zero, Bouquet.petal_zero]
  · by_cases h1 : t.val = 1
    · have ht : t = 1 := Subtype.ext h1
      subst ht; simp only [proj, edge_one, Bouquet.petal_one]
    · have ht0 : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm h0)
      have ht1 : t.val < 1 := lt_of_le_of_ne t.property.2 h1
      simp only [proj, edge_of_mem_Ioo g i ht0 ht1, Bouquet.petal_of_mem_Ioo i ht0 ht1]

private lemma freeGroup_of_ne_one (i : ι) : FreeGroup.of i ≠ 1 := by
  classical
  intro h
  have := congrArg FreeGroup.toWord h
  simp only [FreeGroup.toWord_of, FreeGroup.toWord_one, List.cons_ne_self] at this

/-- Open neighbourhood of a vertex `g` in `CayleyTree ι` whose `FreeGroup ι`-translates are
pairwise disjoint. -/
private def vertexStar (g : FreeGroup ι) : Set (CayleyTree ι) :=
  {x | x = vertex g ∨
    (∃ (i : ι) (r : Ioo (0 : ℝ) 1), r.val < 1 / 3 ∧ x = edgePt g i r) ∨
    (∃ (i : ι) (r : Ioo (0 : ℝ) 1), 2 / 3 < r.val ∧
      x = edgePt (g * (FreeGroup.of i)⁻¹) i r)}

private lemma isOpen_vertexStar (g : FreeGroup ι) : IsOpen (vertexStar g) := by
  classical
  rw [isOpen_iff]
  intro g' i
  by_cases h1 : g' = g
  · subst h1
    have hne1 : g' * FreeGroup.of i ≠ g' := fun h ↦
      freeGroup_of_ne_one i (mul_left_cancel (h.trans (mul_one g').symm))
    have hne2 : g' ≠ g' * (FreeGroup.of i)⁻¹ := fun h ↦
      freeGroup_of_ne_one i (inv_eq_one.mp (mul_left_cancel (h.symm.trans (mul_one g').symm)))
    have heq : edge g' i ⁻¹' vertexStar g' = {t : I | t.val < 1 / 3} := by
      ext t
      simp only [mem_preimage, vertexStar, mem_ofPred_eq]
      constructor
      · intro ht
        by_cases h0 : t.val = 0
        · linarith
        · by_cases ht1 : t.val = 1
          · simp only [edge, ht1, one_ne_zero, ↓reduceDIte, vertex.injEq, hne1, one_div,
              reduceCtorEq, and_false, exists_false, or_self] at ht
          · simp only [edge, h0, ht1, ↓reduceDIte, reduceCtorEq, edgePt.injEq, false_or] at ht
            rcases ht with ⟨j, r, hr, _, rfl, hr_eq⟩ | ⟨j, r, _, hgg, rfl, _⟩
            · have : t.val = r.val := congrArg Subtype.val hr_eq
              linarith
            · exact (hne2 hgg).elim
      · intro hlt
        by_cases h0 : t.val = 0
        · left; simp only [edge, h0, ↓reduceDIte]
        · right; left
          have ht0 : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm h0)
          have ht1 : t.val < 1 := by linarith
          exact ⟨i, ⟨t.val, ht0, ht1⟩, hlt, edge_of_mem_Ioo g' i ht0 ht1⟩
    rw [heq]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · by_cases h2 : g' = g * (FreeGroup.of i)⁻¹
    · subst h2
      have heq : edge (g * (FreeGroup.of i)⁻¹) i ⁻¹' vertexStar g = {t : I | 2 / 3 < t.val} := by
        ext t
        simp only [mem_preimage, vertexStar, mem_ofPred_eq]
        constructor
        · intro ht
          by_cases h0 : t.val = 0
          · simp only [edge, h0, ↓reduceDIte, vertex.injEq, h1, one_div, reduceCtorEq, and_false,
              exists_false, or_self] at ht
          · by_cases ht1 : t.val = 1
            · linarith
            · simp only [edge, h0, ht1, ↓reduceDIte, reduceCtorEq, edgePt.injEq, false_or] at ht
              rcases ht with ⟨j, r, _, hgg, _, _⟩ | ⟨j, r, hr, _, _, hr_eq⟩
              · exact (h1 hgg).elim
              · have : t.val = r.val := congrArg Subtype.val hr_eq
                linarith
        · intro hgt
          by_cases ht1 : t.val = 1
          · left
            have : t = 1 := Subtype.ext ht1
            subst this; simp only [edge_one, inv_mul_cancel_right]
          · right; right
            have ht0 : 0 < t.val := by linarith
            have ht1' : t.val < 1 := lt_of_le_of_ne t.property.2 ht1
            exact ⟨i, ⟨t.val, ht0, ht1'⟩, hgt,
              edge_of_mem_Ioo (g * (FreeGroup.of i)⁻¹) i ht0 ht1'⟩
      rw [heq]
      exact isOpen_Ioi.preimage continuous_subtypeVal
    · have hne1 : g' * FreeGroup.of i ≠ g := fun h ↦ h2 (eq_mul_inv_of_mul_eq h)
      have heq : edge g' i ⁻¹' vertexStar g = ∅ := by
        ext t
        simp only [mem_preimage, vertexStar, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        by_cases h0 : t.val = 0
        · simp only [edge, h0, ↓reduceDIte, vertex.injEq, h1, one_div, reduceCtorEq, and_false,
            exists_false, or_self, not_false_eq_true]
        · by_cases ht1 : t.val = 1
          · simp only [edge, ht1, one_ne_zero, ↓reduceDIte, vertex.injEq, hne1, one_div,
              reduceCtorEq, and_false, exists_false, or_self, not_false_eq_true]
          · rintro (hc | ⟨j, r, _, heq⟩ | ⟨j, r, _, heq⟩)
            · simp only [edge, h0, ↓reduceDIte, ht1, reduceCtorEq] at hc
            · simp only [edge, h0, ht1, ↓reduceDIte, edgePt.injEq] at heq
              exact h1 heq.1
            · simp only [edge, h0, ht1, ↓reduceDIte, edgePt.injEq] at heq
              rcases heq with ⟨hgg, rfl, _⟩
              exact h2 hgg
      rw [heq]
      exact isOpen_empty

/-- `proj : CayleyTree ι → Bouquet ι` is a quotient covering map with deck group `FreeGroup ι`. -/
theorem isQuotientCoveringMap_proj : IsQuotientCoveringMap (proj (ι := ι)) (FreeGroup ι) := by
  classical
  refine
    { surjective := fun x ↦ by
        cases x with
        | center => exact ⟨vertex 1, rfl⟩
        | pt i r => exact ⟨edgePt 1 i r, rfl⟩
      eq_coinduced := by
        apply TopologicalSpace.ext
        funext U
        exact propext <| by
          rw [isOpen_coinduced, Bouquet.isOpen_iff, isOpen_iff]
          have hcomp : ∀ (g : FreeGroup ι) (i : ι),
              edge g i ⁻¹' (proj ⁻¹' U) = Bouquet.petal i ⁻¹' U := fun g i ↦ by
            ext t; simp only [mem_preimage, proj_edge]
          simp only [hcomp]
          exact ⟨fun h _ i ↦ h i, fun h i ↦ h 1 i⟩
      continuous_const_smul := instContinuousConstSMul.continuous_const_smul
      apply_eq_iff_mem_orbit := fun {e₁ e₂} ↦ by
        cases e₁ with
        | vertex g₁ =>
          cases e₂ with
          | vertex g₂ =>
            refine ⟨fun _ ↦ ⟨g₁ * g₂⁻¹, ?_⟩, fun _ ↦ rfl⟩
            simp only [smul_vertex, inv_mul_cancel_right]
          | edgePt g₂ i₂ r₂ =>
            constructor
            · intro h; cases h
            · rintro ⟨h, hh⟩; simp only [smul_edgePt, reduceCtorEq] at hh
        | edgePt g₁ i₁ r₁ =>
          cases e₂ with
          | vertex g₂ =>
            constructor
            · intro h; cases h
            · rintro ⟨h, hh⟩; simp only [smul_vertex, reduceCtorEq] at hh
          | edgePt g₂ i₂ r₂ =>
            constructor
            · intro h
              simp only [proj, Bouquet.pt.injEq] at h
              rcases h with ⟨rfl, rfl⟩
              exact ⟨g₁ * g₂⁻¹, by simp only [smul_edgePt, inv_mul_cancel_right]⟩
            · rintro ⟨h, hh⟩
              simp only [smul_edgePt, edgePt.injEq] at hh
              rcases hh with ⟨_, rfl, rfl⟩
              rfl
      disjoint := fun e ↦ by
        cases e with
        | edgePt g i r =>
          let U : Set (CayleyTree ι) := {x | ∃ s : Ioo (0 : ℝ) 1, x = edgePt g i s}
          have hUo : IsOpen U := by
            rw [isOpen_iff]
            intro g' i'
            by_cases hgi : g' = g ∧ i' = i
            · rcases hgi with ⟨rfl, rfl⟩
              have heq : edge g' i' ⁻¹' U = {t : I | 0 < t.val ∧ t.val < 1} := by
                ext t
                simp only [mem_preimage, U, mem_ofPred_eq]
                constructor
                · rintro ⟨s, hs⟩
                  by_contra hnot
                  by_cases h0 : t.val = 0
                  · simp only [edge, h0, ↓reduceDIte, reduceCtorEq] at hs
                  · by_cases h1 : t.val = 1
                    · simp only [edge, h1, one_ne_zero, ↓reduceDIte, reduceCtorEq] at hs
                    · exact hnot ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0),
                        lt_of_le_of_ne t.property.2 h1⟩
                · rintro ⟨h0, h1⟩
                  exact ⟨⟨t.val, h0, h1⟩, edge_of_mem_Ioo g' i' h0 h1⟩
              rw [heq]
              exact (isOpen_Ioi.preimage continuous_subtypeVal).inter
                (isOpen_Iio.preimage continuous_subtypeVal)
            · have heq : edge g' i' ⁻¹' U = ∅ := by
                ext t
                simp only [mem_preimage, U, mem_ofPred_eq, mem_empty_iff_false, iff_false,
                  not_exists]
                intro s hs
                by_cases h0 : t.val = 0
                · simp only [edge, h0, ↓reduceDIte, reduceCtorEq] at hs
                · by_cases h1 : t.val = 1
                  · simp only [edge, h1, one_ne_zero, ↓reduceDIte, reduceCtorEq] at hs
                  · simp only [edge, h0, h1, ↓reduceDIte, edgePt.injEq] at hs
                    exact hgi ⟨hs.1, hs.2.1⟩
              rw [heq]
              exact isOpen_empty
          refine ⟨U, hUo.mem_nhds ⟨r, rfl⟩, fun h hne ↦ ?_⟩
          obtain ⟨_, ⟨_, ⟨s₁, rfl⟩, rfl⟩, ⟨s₂, hs₂⟩⟩ := hne
          simp only [smul_edgePt, edgePt.injEq] at hs₂
          exact mul_right_cancel (hs₂.1.trans (one_mul g).symm)
        | vertex g =>
          refine ⟨vertexStar g, (isOpen_vertexStar g).mem_nhds (Or.inl rfl), fun h hne ↦ ?_⟩
          obtain ⟨_, ⟨x, hxU, rfl⟩, hhxU⟩ := hne
          rcases hxU with rfl | ⟨i, r, hr, rfl⟩ | ⟨i, r, hr, rfl⟩
          · rcases hhxU with hEq | ⟨_, _, _, hEq⟩ | ⟨_, _, _, hEq⟩
            · simp only [smul_vertex, vertex.injEq] at hEq
              exact mul_right_cancel (hEq.trans (one_mul g).symm)
            · simp only [smul_vertex, reduceCtorEq] at hEq
            · simp only [smul_vertex, reduceCtorEq] at hEq
          · rcases hhxU with hEq | ⟨j, s, _, hEq⟩ | ⟨j, s, hs, hEq⟩
            · simp only [smul_edgePt, reduceCtorEq] at hEq
            · simp only [smul_edgePt, edgePt.injEq] at hEq
              exact mul_right_cancel (hEq.1.trans (one_mul g).symm)
            · simp only [smul_edgePt, edgePt.injEq] at hEq
              rcases hEq with ⟨_, rfl, rfl⟩
              linarith
          · rcases hhxU with hEq | ⟨j, s, hs, hEq⟩ | ⟨j, s, _, hEq⟩
            · simp only [smul_edgePt, reduceCtorEq] at hEq
            · simp only [smul_edgePt, edgePt.injEq] at hEq
              rcases hEq with ⟨_, rfl, rfl⟩
              linarith
            · simp only [smul_edgePt, edgePt.injEq] at hEq
              rcases hEq with ⟨hmul, rfl, _⟩
              exact mul_right_cancel (hmul.trans (one_mul _).symm) }

/-- Oriented single-edge step in `CayleyTree ι` corresponding to a signed letter `(i, b)`. -/
private def stepEdge (g : FreeGroup ι) (l : ι × Bool) (t : I) : CayleyTree ι :=
  if l.2 then edge g l.1 t else edge (g * (FreeGroup.of l.1)⁻¹) l.1 (σ t)

private lemma continuous_stepEdge (g : FreeGroup ι) (l : ι × Bool) :
    Continuous (stepEdge g l) := by
  unfold stepEdge
  split_ifs
  · exact continuous_edge g l.1
  · exact (continuous_edge _ _).comp unitInterval.continuous_symm

private lemma stepEdge_zero (g : FreeGroup ι) (l : ι × Bool) :
    stepEdge g l 0 = vertex g := by
  rcases l with ⟨i, b⟩
  cases b
  · simp only [stepEdge, Bool.false_eq_true, ↓reduceIte, unitInterval.symm_zero, edge_one,
      inv_mul_cancel_right]
  · simp only [stepEdge, ↓reduceIte, edge_zero]

private lemma stepEdge_one (g : FreeGroup ι) (l : ι × Bool) :
    stepEdge g l 1 = vertex (g * FreeGroup.mk [l]) := by
  rcases l with ⟨i, b⟩
  cases b
  · have hmk : FreeGroup.mk [(i, false)] = (FreeGroup.of i)⁻¹ := rfl
    rw [hmk]
    simp only [stepEdge, Bool.false_eq_true, ↓reduceIte, unitInterval.symm_one, edge_zero]
  · have hmk : FreeGroup.mk [(i, true)] = FreeGroup.of i := rfl
    rw [hmk]
    simp only [stepEdge, ↓reduceIte, edge_one]

/-- Piecewise-linear geodesic path in `CayleyTree ι` starting at vertex `g` and following the
letters of `w` at unit speed, clamped outside `[0, w.length]`. -/
private def wordPath (g : FreeGroup ι) : List (ι × Bool) → ℝ → CayleyTree ι
  | [], _ => vertex g
  | l :: w, u =>
    if u ≤ 1 then stepEdge g l (Set.projIcc 0 1 zero_le_one u)
    else wordPath (g * FreeGroup.mk [l]) w (u - 1)

private lemma wordPath_of_nonpos (g : FreeGroup ι) (w : List (ι × Bool)) {u : ℝ} (hu : u ≤ 0) :
    wordPath g w u = vertex g := by
  cases w with
  | nil => rfl
  | cons l tl =>
    have hu1 : u ≤ 1 := by linarith
    have h0 : Set.projIcc (0 : ℝ) 1 zero_le_one u = 0 := Set.projIcc_of_le_left zero_le_one hu
    simp only [wordPath, hu1, ↓reduceIte, h0, stepEdge_zero]

private lemma wordPath_of_ge_length (g : FreeGroup ι) (w : List (ι × Bool)) {u : ℝ}
    (hu : (w.length : ℝ) ≤ u) :
    wordPath g w u = vertex (g * FreeGroup.mk w) := by
  induction w generalizing g u with
  | nil =>
    have h1 : FreeGroup.mk ([] : List (ι × Bool)) = 1 := rfl
    simp only [wordPath, h1, mul_one]
  | cons l tl ih =>
    simp only [List.length_cons, Nat.cast_add, Nat.cast_one] at hu
    by_cases hu1 : u ≤ 1
    · have htl0 : tl.length = 0 := Nat.cast_nonpos.mp (by linarith : (tl.length : ℝ) ≤ 0)
      have htl : tl = [] := List.eq_nil_of_length_eq_zero htl0
      subst htl
      have heq1 : u = 1 := by simp at hu; linarith
      subst heq1
      simp only [wordPath, Std.le_refl, ↓reduceIte, projIcc_right, Icc.mk_one, stepEdge_one]
    · simp only [wordPath, hu1, ↓reduceIte]
      rw [ih (g * FreeGroup.mk [l]) (by linarith)]
      have hmk : FreeGroup.mk (l :: tl) = FreeGroup.mk [l] * FreeGroup.mk tl := rfl
      rw [hmk, mul_assoc]

private lemma continuous_wordPath (g : FreeGroup ι) (w : List (ι × Bool)) :
    Continuous (wordPath g w) := by
  induction w generalizing g with
  | nil => exact continuous_const
  | cons l tl ih =>
    change Continuous fun u : ℝ ↦
      if u ≤ 1 then stepEdge g l (Set.projIcc 0 1 zero_le_one u)
      else wordPath (g * FreeGroup.mk [l]) tl (u - 1)
    refine Continuous.if_le ((continuous_stepEdge g l).comp continuous_projIcc)
      ((ih (g * FreeGroup.mk [l])).comp (continuous_id.sub continuous_const))
      continuous_id continuous_const fun u hu ↦ ?_
    have h1 : Set.projIcc (0 : ℝ) 1 zero_le_one 1 = 1 := Set.projIcc_right zero_le_one
    rw [hu, sub_self, h1, stepEdge_one, wordPath_of_nonpos _ _ le_rfl]

private lemma wordPath_append (g : FreeGroup ι) (w₁ w₂ : List (ι × Bool)) (u : ℝ) :
    wordPath g (w₁ ++ w₂) u =
      if u ≤ w₁.length then wordPath g w₁ u
      else wordPath (g * FreeGroup.mk w₁) w₂ (u - w₁.length) := by
  induction w₁ generalizing g u with
  | nil =>
    simp only [List.nil_append, List.length_nil, Nat.cast_zero, sub_zero]
    split_ifs with hu
    · rw [wordPath_of_nonpos _ _ hu]; rfl
    · have h1 : FreeGroup.mk ([] : List (ι × Bool)) = 1 := rfl
      rw [h1, mul_one]
  | cons l tl ih =>
    simp only [List.cons_append, List.length_cons, Nat.cast_add, Nat.cast_one]
    by_cases hu1 : u ≤ 1
    · have hle : u ≤ (tl.length : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) tl.length]
      simp only [wordPath, hu1, ↓reduceIte, hle]
    · simp only [wordPath, hu1, ↓reduceIte]
      rw [ih (g * FreeGroup.mk [l]) (u - 1)]
      have hiff : u - 1 ≤ (tl.length : ℝ) ↔ u ≤ (tl.length : ℝ) + 1 := by
        constructor <;> intro h <;> linarith
      by_cases h : u ≤ (tl.length : ℝ) + 1
      · simp only [hiff.mpr h, ↓reduceIte, h]
      · have h' : ¬(u - 1 ≤ (tl.length : ℝ)) := mt hiff.mp h
        simp only [h, h', ↓reduceIte]
        have hmk : FreeGroup.mk (l :: tl) = FreeGroup.mk [l] * FreeGroup.mk tl := rfl
        rw [hmk, mul_assoc, sub_sub, add_comm]

/-- Helper: continuity of a function `I × (Σ a, X) → Z` follows from continuity on each summand
`I × X`. -/
lemma continuous_prod_sigma {α X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] {f : Y × (Σ _ : α, X) → Z}
    (hf : ∀ a : α, Continuous fun p : Y × X ↦ f (p.1, ⟨a, p.2⟩)) : Continuous f := by
  let e : Y × (Σ _ : α, X) ≃ₜ (Σ _ : α, Y × X) :=
    { toFun := fun p ↦ ⟨p.2.1, (p.1, p.2.2)⟩
      invFun := fun q ↦ (q.2.1, ⟨q.1, q.2.2⟩)
      left_inv := fun ⟨_, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨_, ⟨_, _⟩⟩ ↦ rfl
      continuous_toFun := by
        rw [continuous_iff_continuousAt]
        rintro ⟨y₀, ⟨a₀, x₀⟩⟩
        rw [ContinuousAt, tendsto_def]
        intro U hU
        obtain ⟨W, hWU, hWo, hmem⟩ := mem_nhds_iff.mp hU
        have hWa : IsOpen (Sigma.mk a₀ ⁻¹' W) := isOpen_sigma_iff.mp hWo a₀
        rw [isOpen_prod_iff] at hWa
        obtain ⟨A, B, hAo, hBo, hy₀A, hx₀B, hAB⟩ := hWa y₀ x₀ hmem
        have hBo' : IsOpen (Sigma.mk (β := fun _ : α ↦ X) a₀ '' B) := by
          rw [isOpen_sigma_iff]
          intro a
          by_cases ha : a = a₀
          · subst ha
            have : Sigma.mk (β := fun _ : α ↦ X) a ⁻¹'
                (Sigma.mk (β := fun _ : α ↦ X) a '' B) = B := by ext; simp only [mem_preimage,
                    mem_image, Sigma.mk.injEq, heq_eq_eq, true_and, exists_eq_right]
            rw [this]; exact hBo
          · have : Sigma.mk (β := fun _ : α ↦ X) a ⁻¹'
                (Sigma.mk (β := fun _ : α ↦ X) a₀ '' B) = ∅ := by
              ext; simp only [mem_preimage, mem_image, Sigma.mk.injEq, Ne.symm ha, heq_eq_eq,
                  false_and, and_false, exists_false, mem_empty_iff_false]
            rw [this]; exact isOpen_empty
        refine Filter.mem_of_superset
          (prod_mem_nhds (hAo.mem_nhds hy₀A) (hBo'.mem_nhds ⟨x₀, hx₀B, rfl⟩)) ?_
        rintro ⟨y, ⟨a, x⟩⟩ ⟨hyA, ⟨x', hx'B, heq⟩⟩
        cases heq
        exact hWU (hAB ⟨hyA, hx'B⟩)
      continuous_invFun := continuous_sigma fun a ↦
        continuous_fst.prodMk (continuous_sigmaMk.comp continuous_snd) }
  have hcomp : Continuous (f ∘ e.symm) := continuous_sigma hf
  exact hcomp.comp e.continuous

/-- `CayleyTree ι` is contractible (radial contraction along reduced-word geodesics to `1`). -/
theorem contractibleSpace : ContractibleSpace (CayleyTree ι) := by
  classical
  by_cases hemp : IsEmpty ι
  · have : Subsingleton (CayleyTree ι) := ⟨fun a b ↦ by
      cases a with
      | vertex g₁ =>
        cases b with
        | vertex g₂ =>
          have h1 : g₁ = 1 := by
            rw [← FreeGroup.toWord_eq_nil_iff]
            cases hw : g₁.toWord with
            | nil => rfl
            | cons p _ => exact (hemp.false p.1).elim
          have h2 : g₂ = 1 := by
            rw [← FreeGroup.toWord_eq_nil_iff]
            cases hw : g₂.toWord with
            | nil => rfl
            | cons p _ => exact (hemp.false p.1).elim
          rw [h1, h2]
        | edgePt _ i _ => exact (hemp.false i).elim
      | edgePt _ i _ => exact (hemp.false i).elim⟩
    have : Nonempty (CayleyTree ι) := ⟨vertex 1⟩
    exact CWComplexes.nonempty_subsingleton_contractible
  · rw [not_isEmpty_iff] at hemp
    obtain ⟨i₀⟩ := hemp
    let q : (Σ _ : FreeGroup ι × ι, I) → CayleyTree ι := fun ⟨⟨g, i⟩, t⟩ ↦ edge g i t
    have hq : IsQuotientMap q :=
      { surjective := fun x ↦ by
          cases x with
          | vertex g => exact ⟨⟨⟨g, i₀⟩, 0⟩, edge_zero g i₀⟩
          | edgePt g i r =>
            exact ⟨⟨⟨g, i⟩, ⟨r.val, r.property.1.le, r.property.2.le⟩⟩,
              edge_of_mem_Ioo g i r.property.1 r.property.2⟩
        eq_coinduced := by
          apply TopologicalSpace.ext
          funext U
          exact propext <| by
            rw [isOpen_coinduced, isOpen_sigma_iff, isOpen_iff]
            exact ⟨fun h p ↦ h p.1 p.2, fun h g i ↦ h (g, i)⟩ }
    let Hfun : I × CayleyTree ι → CayleyTree ι := fun ⟨s, x⟩ ↦
      match x with
      | vertex g => wordPath 1 g.toWord (s.val * g.toWord.length)
      | edgePt g i r =>
        if (g * FreeGroup.of i).toWord = g.toWord ++ [(i, true)] then
          wordPath 1 (g * FreeGroup.of i).toWord (s.val * (g.toWord.length + r.val))
        else
          wordPath 1 g.toWord (s.val * ((g * FreeGroup.of i).toWord.length + (1 - r.val)))
    have hH_edge : ∀ (g : FreeGroup ι) (i : ι) (s t : I),
        Hfun (s, edge g i t) =
          if (g * FreeGroup.of i).toWord = g.toWord ++ [(i, true)] then
            wordPath 1 (g * FreeGroup.of i).toWord (s.val * (g.toWord.length + t.val))
          else
            wordPath 1 g.toWord (s.val * ((g * FreeGroup.of i).toWord.length + (1 - t.val))) := by
      intro g i s t
      rcases freeGroup_mul_of_toWord g i with hpos | hneg
      · simp only [hpos, ↓reduceIte]
        by_cases h0 : t.val = 0
        · simp only [edge, h0, ↓reduceDIte, Hfun, add_zero]
          have hle : s.val * (g.toWord.length : ℝ) ≤ g.toWord.length :=
            mul_le_of_le_one_left (Nat.cast_nonneg _) s.property.2
          rw [wordPath_append, ite_eq_left hle]
        · by_cases h1 : t.val = 1
          · have ht1 : t = 1 := Subtype.ext h1
            subst ht1
            rw [edge_one]
            change wordPath 1 (g * FreeGroup.of i).toWord
                (s.val * ((g * FreeGroup.of i).toWord.length : ℝ)) = _
            have hlen : ((g * FreeGroup.of i).toWord.length : ℝ) = (g.toWord.length : ℝ) + 1 := by
              rw [hpos]; simp only [List.length_append, List.length_cons, List.length_nil,
                  zero_add, Nat.cast_add, Nat.cast_one]
            rw [hpos] at hlen ⊢
            rw [hlen]; rfl
          · simp only [edge, h0, ↓reduceDIte, h1, hpos, ↓reduceIte, Hfun]
      · have hnot : (g * FreeGroup.of i).toWord ≠ g.toWord ++ [(i, true)] := fun heq ↦ by
          have h1 := congrArg List.length hneg
          have h2 := congrArg List.length heq
          simp only [List.length_append, List.length_singleton] at h1 h2
          omega
        simp only [hnot, ↓reduceIte]
        by_cases h0 : t.val = 0
        · simp only [edge, h0, ↓reduceDIte, Hfun, sub_zero]
          have hlen : (g.toWord.length : ℝ) = ((g * FreeGroup.of i).toWord.length : ℝ) + 1 := by
            rw [hneg]; simp only [List.length_append, List.length_cons, List.length_nil, zero_add,
                Nat.cast_add, Nat.cast_one]
          rw [← hlen]
        · by_cases h1 : t.val = 1
          · have ht1 : t = 1 := Subtype.ext h1
            subst ht1
            rw [edge_one]
            simp only [Hfun, Set.Icc.coe_one, sub_self, add_zero]
            have hle : s.val * ((g * FreeGroup.of i).toWord.length : ℝ) ≤
                (g * FreeGroup.of i).toWord.length :=
              mul_le_of_le_one_left (Nat.cast_nonneg _) s.property.2
            conv_rhs => rw [hneg]
            rw [wordPath_append, ite_eq_left hle]
          · simp only [edge, h0, ↓reduceDIte, h1, hnot, ↓reduceIte, Hfun]
    have hH_cont : Continuous Hfun := by
      refine hq.continuous_lift_prod_right (continuous_prod_sigma fun ⟨g, i⟩ ↦ ?_)
      have hfun : (fun p : I × I ↦ Hfun (p.1, q ⟨(g, i), p.2⟩)) = fun p : I × I ↦
          if (g * FreeGroup.of i).toWord = g.toWord ++ [(i, true)] then
            wordPath 1 (g * FreeGroup.of i).toWord (p.1.val * (g.toWord.length + p.2.val))
          else
            wordPath 1 g.toWord
              (p.1.val * ((g * FreeGroup.of i).toWord.length + (1 - p.2.val))) :=
        funext fun p ↦ hH_edge g i p.1 p.2
      rw [hfun]
      split_ifs
      · exact (continuous_wordPath 1 _).comp
          ((continuous_subtypeVal.comp continuous_fst).mul
            (continuous_const.add (continuous_subtypeVal.comp continuous_snd)))
      · exact (continuous_wordPath 1 _).comp
          ((continuous_subtypeVal.comp continuous_fst).mul
            (continuous_const.add (continuous_const.sub
              (continuous_subtypeVal.comp continuous_snd))))
    refine ⟨⟨{
      toFun := ContinuousMap.const _ ()
      invFun := ContinuousMap.const _ (vertex 1)
      left_inv := ⟨{
        toContinuousMap := ⟨Hfun, hH_cont⟩
        map_zero_left := fun x ↦ by
          cases x with
          | vertex g =>
            change wordPath 1 g.toWord ((0 : ℝ) * g.toWord.length) = vertex 1
            rw [zero_mul]
            exact wordPath_of_nonpos 1 _ le_rfl
          | edgePt g i r =>
            change (if _ then wordPath 1 _ ((0 : ℝ) * _) else wordPath 1 _ ((0 : ℝ) * _)) = vertex 1
            split_ifs <;> rw [zero_mul] <;> exact wordPath_of_nonpos 1 _ le_rfl
        map_one_left := fun x ↦ by
          cases x with
          | vertex g =>
            change wordPath 1 g.toWord ((1 : ℝ) * g.toWord.length) = vertex g
            rw [one_mul, wordPath_of_ge_length 1 _ le_rfl, one_mul, FreeGroup.mk_toWord]
          | edgePt g i r =>
            have hsp : edge g i ⟨r.val, r.property.1.le, r.property.2.le⟩ = edgePt g i r :=
              edge_of_mem_Ioo g i r.property.1 r.property.2
            rw [← hsp, hH_edge g i 1]
            rcases freeGroup_mul_of_toWord g i with hpos | hneg
            · simp only [hpos, ↓reduceIte, Set.Icc.coe_one, one_mul]
              rw [wordPath_append]
              have hnot : ¬((g.toWord.length : ℝ) + r.val ≤ g.toWord.length) := by
                linarith [r.property.1]
              simp only [hnot, ↓reduceIte, add_sub_cancel_left, one_mul, FreeGroup.mk_toWord]
              have hle1 : r.val ≤ 1 := r.property.2.le
              simp only [wordPath, hle1, ↓reduceIte, Set.projIcc_of_mem zero_le_one
                ⟨r.property.1.le, r.property.2.le⟩, stepEdge, ↓reduceIte]
              rfl
            · have hnot : (g * FreeGroup.of i).toWord ≠ g.toWord ++ [(i, true)] := fun heq ↦ by
                have h1 := congrArg List.length hneg
                have h2 := congrArg List.length heq
                simp only [List.length_append, List.length_singleton] at h1 h2
                omega
              simp only [hnot, ↓reduceIte, Set.Icc.coe_one, one_mul]
              conv_lhs => rw [hneg]
              rw [wordPath_append]
              have hnot2 : ¬(((g * FreeGroup.of i).toWord.length : ℝ) + (1 - r.val) ≤
                  (g * FreeGroup.of i).toWord.length) := by linarith [r.property.2]
              simp only [hnot2, ↓reduceIte, add_sub_cancel_left, one_mul, FreeGroup.mk_toWord]
              have hle1 : 1 - r.val ≤ 1 := by linarith [r.property.1]
              have hmem : 1 - r.val ∈ Icc (0 : ℝ) 1 := ⟨by linarith [r.property.2], hle1⟩
              simp only [wordPath, hle1, ↓reduceIte, Set.projIcc_of_mem zero_le_one hmem, stepEdge,
                Bool.false_eq_true, ↓reduceIte]
              have hsimp : g * FreeGroup.of i * (FreeGroup.of i)⁻¹ = g := by simp only [
                  mul_inv_cancel_right]
              have hsig : σ (⟨1 - r.val, hmem⟩ : I) =
                  ⟨r.val, r.property.1.le, r.property.2.le⟩ := by
                ext; simp only [unitInterval.coe_symm_eq, sub_sub_cancel]
              rw [hsimp, hsig]
              rfl
      }⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

end CayleyTree

namespace Bouquet

variable {ι : Type*}

/-- `Bouquet ι` is aspherical (`π_n = 0` for all `n ≥ 2`), as covered by the contractible
`CayleyTree ι`. -/
theorem asphericalSpace : AsphericalSpace (Bouquet ι) := by
  have : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  have : AsphericalSpace (CayleyTree ι) := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    CayleyTree.isQuotientCoveringMap_proj.isCoveringMap
    CayleyTree.isQuotientCoveringMap_proj.surjective

/-- The fundamental group of `Bouquet ι` at `center` is isomorphic to `FreeGroup ι`. -/
def fundamentalGroupMulEquiv : FundamentalGroup (Bouquet ι) center ≃* FreeGroup ι :=
  haveI : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  haveI : SimplyConnectedSpace (CayleyTree ι) := CWComplexes.contractible_simplyConnected
  (CayleyTree.isQuotientCoveringMap_proj.fundamentalGroupEquiv
    (x := center) ⟨CayleyTree.vertex 1, rfl⟩).trans (mulOppositeInvEquiv (FreeGroup ι))

/-- The fundamental group of `Bouquet ι` at any basepoint `x` is isomorphic to `FreeGroup ι`. -/
def fundamentalGroupMulEquivAt (x : Bouquet ι) :
    FundamentalGroup (Bouquet ι) x ≃* FreeGroup ι :=
  (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x center).trans fundamentalGroupMulEquiv

/-- `Bouquet ι` has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace (Bouquet ι) := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let φ := fundamentalGroupMulEquivAt x
  apply φ.injective
  rw [map_one]
  refine freeGroup_torsionFree (φ g) n hn ?_
  rw [← map_pow, hgn, map_one]

/-- When `ι` has at least two elements, `Bouquet ι` has non-abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace [Nontrivial ι] :
    ¬AbelianFundamentalGroupSpace (Bouquet ι) := by
  intro hab
  obtain ⟨a, b, hne⟩ := freeGroup_not_abelian (ι := ι)
  let φ := fundamentalGroupMulEquiv (ι := ι)
  have h := congrArg φ (hab.out center (φ.symm a) (φ.symm b))
  simp only [map_mul, MulEquiv.apply_symm_apply] at h
  exact hne h

/-- When `ι` has at least two elements, `Bouquet ι` does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure [Nontrivial ι] : ¬AdmitsHSpaceStructure (Bouquet ι) := fun _ ↦
  not_abelianFundamentalGroupSpace (ι := ι)
    CWComplexes.pathConnected_admitsHSpaceStructure_abelianFundamentalGroup

/-- When `ι` is nonempty, `Bouquet ι` does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace [Nonempty ι] :
    ¬FiniteFundamentalGroupSpace (Bouquet ι) := by
  classical
  intro hfin
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have : Finite (FundamentalGroup (Bouquet ι) center) := hfin.out center
  have : Finite (FreeGroup ι) := Finite.of_equiv _ fundamentalGroupMulEquiv.toEquiv
  have hinj : Injective (fun n : ℕ ↦ (FreeGroup.of i₀) ^ n) := fun m n h ↦ by
    have := congrArg (fun g : FreeGroup ι ↦ g.toWord.length) h
    simp only [FreeGroup.toWord_of_pow, List.length_replicate] at this
    exact this
  have : Infinite (FreeGroup ι) := Infinite.of_injective _ hinj
  exact not_finite (FreeGroup ι)

/-- When `ι` is nonempty, `Bouquet ι` is not simply connected. -/
theorem not_simplyConnectedSpace [Nonempty ι] : ¬SimplyConnectedSpace (Bouquet ι) := fun _ ↦
  not_finiteFundamentalGroupSpace (ι := ι) CWComplexes.simplyConnected_finiteFundamentalGroup

/-- When `ι` is nonempty, `Bouquet ι` is not contractible. -/
theorem not_contractibleSpace [Nonempty ι] : ¬ContractibleSpace (Bouquet ι) := fun _ ↦
  not_simplyConnectedSpace (ι := ι) CWComplexes.contractible_simplyConnected

/-- When `ι` is finite, `Bouquet ι` has finitely generated fundamental group. -/
theorem finitelyGeneratedFundamentalGroupSpace [Finite ι] :
    FinitelyGeneratedFundamentalGroupSpace (Bouquet ι) := by
  refine ⟨fun x ↦ ?_⟩
  have : Group.FG (FreeGroup ι) := freeGroup_fg_of_finite
  exact Group.fg_of_surjective (f := (fundamentalGroupMulEquivAt x).symm.toMonoidHom)
    (fundamentalGroupMulEquivAt x).symm.surjective

/-- When `ι` is infinite, `Bouquet ι` does not have finitely generated fundamental group. -/
theorem not_finitelyGeneratedFundamentalGroupSpace [Infinite ι] :
    ¬FinitelyGeneratedFundamentalGroupSpace (Bouquet ι) := by
  intro hfg
  have : Group.FG (FundamentalGroup (Bouquet ι) center) := hfg.out center
  exact freeGroup_not_fg_of_infinite (ι := ι)
    (Group.fg_of_surjective (f := fundamentalGroupMulEquiv.toMonoidHom)
      fundamentalGroupMulEquiv.surjective)

end Bouquet


namespace CWComplexes

/-- Reindexing a `Bouquet` along an equivalence `ι ≃ ι'` yields a homeomorphism. -/
def bouquetCongr {ι : Type*} {ι' : Type*} (e : ι ≃ ι') : Bouquet ι ≃ₜ Bouquet ι' where
  toFun
    | Bouquet.center => Bouquet.center
    | Bouquet.pt i r => Bouquet.pt (e i) r
  invFun
    | Bouquet.center => Bouquet.center
    | Bouquet.pt j r => Bouquet.pt (e.symm j) r
  left_inv x := by cases x <;> simp
  right_inv y := by cases y <;> simp
  continuous_toFun := by
    rw [Bouquet.continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match Bouquet.petal i t with
        | Bouquet.center => Bouquet.center
        | Bouquet.pt k r => Bouquet.pt (e k) r) = Bouquet.petal (e i) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [Bouquet.petal_of_mem_Ioo i ht.1 ht.2, Bouquet.petal_of_mem_Ioo (e i) ht.1 ht.2]
      · rw [Bouquet.petal_of_not_mem_Ioo i ht, Bouquet.petal_of_not_mem_Ioo (e i) ht]
    change Continuous (fun t : I ↦ match Bouquet.petal i t with
        | Bouquet.center => Bouquet.center
        | Bouquet.pt k r => Bouquet.pt (e k) r)
    rw [hfun]
    exact Bouquet.continuous_petal (e i)
  continuous_invFun := by
    rw [Bouquet.continuous_iff]
    intro j
    have hfun : (fun t : I ↦ match Bouquet.petal j t with
        | Bouquet.center => Bouquet.center
        | Bouquet.pt k r => Bouquet.pt (e.symm k) r) = Bouquet.petal (e.symm j) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [Bouquet.petal_of_mem_Ioo j ht.1 ht.2, Bouquet.petal_of_mem_Ioo (e.symm j) ht.1 ht.2]
      · rw [Bouquet.petal_of_not_mem_Ioo j ht, Bouquet.petal_of_not_mem_Ioo (e.symm j) ht]
    change Continuous (fun t : I ↦ match Bouquet.petal j t with
        | Bouquet.center => Bouquet.center
        | Bouquet.pt k r => Bouquet.pt (e.symm k) r)
    rw [hfun]
    exact Bouquet.continuous_petal (e.symm j)

end CWComplexes

end TopologyByExample
