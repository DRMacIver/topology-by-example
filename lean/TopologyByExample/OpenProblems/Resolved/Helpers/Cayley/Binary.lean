/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Fintype
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Tree

/-!
# A rigid Cayley graph on a Boolean group

The generators are the basis vectors and the sums indexed by tree edges.
Common-neighbour counts force any automorphism fixing zero to fix the basis
vectors. We also use these counts for the product with the symmetric group.

The graph and its common-neighbour counts are adapted from Evgenii Pavlov's
`HomeomorphismProfilesPart03` and `HomeomorphismProfilesPart04`, and the proofs of rigidity
and connectedness from `HomeomorphismProfilesPart03`. Both files were written by
Antigravity (Google's Gemini 4 Neon) working under their direction. The arguments for
translation were replaced by a shared lemma when the copies were merged.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

/-- The countable direct sum of groups of order two. -/
public abbrev Z2A : Type := ℕ →₀ ZMod 2
/-- The Boolean group in multiplicative notation. -/
public abbrev Z2G : Type := Multiplicative Z2A

/-- A basis vector of the Boolean group. -/
@[expose] public def z2e (n : ℕ) : Z2A := Finsupp.single n (1 : ZMod 2)

/-- Every vector is its own additive inverse. -/
public theorem z2_add_self (v : Z2A) : v + v = 0 := by
  ext n; simp only [Finsupp.add_apply, Finsupp.zero_apply]
  have : ∀ a : ZMod 2, a + a = 0 := by decide
  exact this (v n)

/-- Subtraction coincides with addition in characteristic two. -/
public theorem z2_sub_eq_add (u v : Z2A) : u - v = u + v := by
  ext n; simp only [Finsupp.sub_apply, Finsupp.add_apply]
  have : ∀ a b : ZMod 2, a - b = a + b := by decide
  exact this (u n) (v n)

/-- Negation fixes every vector. -/
public theorem z2_neg_eq_self (v : Z2A) : -v = v := by
  ext n; simp only [Finsupp.neg_apply]
  have : ∀ a : ZMod 2, -a = a := by decide
  exact this (v n)

/-- Basis vectors are nonzero. -/
public theorem z2e_ne_zero (n : ℕ) : z2e n ≠ 0 := by
  intro h
  have := congrArg (fun v : Z2A ↦ v n) h
  simp only [z2e, Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at this

/-- The index of a basis vector is unique. -/
public theorem z2e_inj {i j : ℕ} (h : z2e i = z2e j) : i = j := by
  by_contra hne
  have := congrArg (fun v : Z2A ↦ v i) h
  simp only [z2e, Finsupp.single_eq_same, single_ne (Ne.symm hne), one_ne_zero] at this

/-- The sum of two distinct basis vectors is nonzero. -/
public theorem z2_pair_ne_zero {i j : ℕ} (hij : i ≠ j) : z2e i + z2e j ≠ 0 := by
  intro h
  have := congrArg (fun v : Z2A ↦ v i) h
  simp only [z2e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same, single_ne hij.symm,
      add_zero, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at this

/-- The sum of two distinct basis vectors is not a basis vector. -/
public theorem z2_pair_ne_single {i j k : ℕ} (hij : i ≠ j) : z2e i + z2e j ≠ z2e k := by
  intro h
  by_cases hik : i = k
  · subst hik
    have := congrArg (fun v : Z2A ↦ v j) h
    simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same, zero_add,
        one_ne_zero] at this
  · have := congrArg (fun v : Z2A ↦ v i) h
    simp [z2e, Finsupp.single_eq_same, single_ne hij.symm,
      single_ne (Ne.symm hik)] at this

/-- The sum of two distinct basis vectors determines the unordered pair. -/
public theorem z2_pair_eq_pair {i j a b : ℕ} (hij : i ≠ j) (hab : a ≠ b)
    (h : z2e i + z2e j = z2e a + z2e b) : (i = a ∧ j = b) ∨ (i = b ∧ j = a) := by
  have hi : (z2e a + z2e b) i = 1 := by
    rw [← h]; simp only [z2e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
        single_ne hij.symm, add_zero]
  have hj : (z2e a + z2e b) j = 1 := by
    rw [← h]; simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same,
        zero_add]
  by_cases hia : i = a
  · subst hia
    by_cases hjb : j = b
    · exact Or.inl ⟨rfl, hjb⟩
    · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne hij, single_ne (Ne.symm hjb),
        add_zero, zero_ne_one] at hj
  · by_cases hib : i = b
    · subst hib
      by_cases hja : j = a
      · exact Or.inr ⟨rfl, hja⟩
      · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hja), single_ne hij,
          add_zero, zero_ne_one] at hj
    · simp only [z2e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hia),
        single_ne (Ne.symm hib), add_zero, zero_ne_one] at hi

/-- The generators of the Cayley graph: the basis vectors and the sums along tree edges. -/
@[expose] public def z2IsGenA (v : Z2A) : Prop :=
  (∃ n : ℕ, v = z2e n) ∨ (∃ i j : ℕ, treeAdj i j ∧ v = z2e i + z2e j)

/-- A generator has support of size at most two. -/
public theorem z2IsGenA_support_le_two {v : Z2A} (hv : z2IsGenA v) : v.support.card ≤ 2 := by
  rcases hv with ⟨n, rfl⟩ | ⟨i, j, _, rfl⟩
  · exact (card_support_single_le n 1).trans (by omega)
  · calc
      (z2e i + z2e j).support.card ≤ (z2e i).support.card + (z2e j).support.card :=
        (Finset.card_le_card Finsupp.support_add).trans (Finset.card_union_le _ _)
      _ ≤ 1 + 1 := add_le_add (card_support_single_le i 1)
          (card_support_single_le j 1)
      _ = 2 := rfl

/-- Common neighbours of zero and a basis vector. -/
public theorem z2_cn_single (n : ℕ) :
    {u : Z2A | z2IsGenA u ∧ z2IsGenA (u + z2e n)} =
      ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A) := by
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_union,
    Finset.mem_image, mem_treeNbrs_iff]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨m, rfl⟩ | ⟨i, j, hij, rfl⟩
    · by_cases hmn : m = n
      · subst hmn; rw [z2_add_self] at hun
        rcases hun with ⟨k, hk⟩ | ⟨a, b, hab, hk⟩
        · exact (z2e_ne_zero k hk.symm).elim
        · exact (z2_pair_ne_zero (treeAdj_ne hab) hk.symm).elim
      · rcases hun with ⟨k, hk⟩ | ⟨a, b, hab, hk⟩
        · exact (z2_pair_ne_single hmn hk).elim
        · rcases z2_pair_eq_pair hmn (treeAdj_ne hab) hk with
            ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact Or.inl ⟨m, treeAdj_symm hab, rfl⟩
          · exact Or.inl ⟨m, hab, rfl⟩
    · have hij_ne : i ≠ j := treeAdj_ne hij
      by_cases hin : i = n
      · subst hin
        exact Or.inr ⟨j, hij, rfl⟩
      · by_cases hjn : j = n
        · subst hjn
          exact Or.inr ⟨i, treeAdj_symm hij, add_comm (z2e j) (z2e i)⟩
        · exfalso
          have hsupp : 3 ≤ (z2e i + z2e j + z2e n).support.card := by
            have hsub : ({i, j, n} : Finset ℕ) ⊆ (z2e i + z2e j + z2e n).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl <;>
                simp [z2e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne hij_ne.symm, single_ne hin,
                  single_ne (Ne.symm hin), single_ne hjn,
                  single_ne (Ne.symm hjn)]
            have hcard : ({i, j, n} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hjn]
              simp only [Finset.mem_insert, hij_ne, Finset.mem_singleton, hin, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
  · rintro (⟨m, hnm, rfl⟩ | ⟨m, hnm, rfl⟩)
    · exact ⟨Or.inl ⟨m, rfl⟩, Or.inr ⟨m, n, treeAdj_symm hnm, rfl⟩⟩
    · refine ⟨Or.inr ⟨n, m, hnm, rfl⟩, Or.inl ⟨m, ?_⟩⟩
      rw [add_right_comm, z2_add_self, zero_add]

/-- Zero and basis vector `n` have `10 * n + 20` common neighbours, so the count determines
`n`. -/
public theorem z2_cn_single_card (n : ℕ) :
    ((treeNbrs n).image z2e ∪ (treeNbrs n).image (fun m ↦ z2e n + z2e m) : Finset Z2A).card =
      10 * n + 20 := by
  have hdisj : Disjoint ((treeNbrs n).image z2e) ((treeNbrs n).image (fun m ↦ z2e n + z2e m)) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hv1
    obtain ⟨m, hm, heq⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    exact z2_pair_ne_single hnm heq
  have hinj1 : Injective z2e := fun _ _ h ↦ z2e_inj h
  have hinj2 : Injective (fun m ↦ z2e n + z2e m) := fun a b h ↦ z2e_inj (add_left_cancel h)
  rw [Finset.card_union_of_disjoint hdisj, Finset.card_image_of_injective _ hinj1,
    Finset.card_image_of_injective _ hinj2, card_treeNbrs]
  omega

/-- An edge sum and zero have exactly the two summands as common neighbours. -/
public theorem z2_cn_pair {i j : ℕ} (hij : treeAdj i j) :
    {u : Z2A | z2IsGenA u ∧ z2IsGenA (u + (z2e i + z2e j))} =
      ({z2e i, z2e j} : Finset Z2A) := by
  have hij_ne : i ≠ j := treeAdj_ne hij
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨k, rfl⟩ | ⟨a, b, hab, rfl⟩
    · by_cases hki : k = i
      · exact Or.inl (congrArg z2e hki)
      · by_cases hkj : k = j
        · exact Or.inr (congrArg z2e hkj)
        · exfalso
          have hsupp : 3 ≤ (z2e k + (z2e i + z2e j)).support.card := by
            have hsub : ({k, i, j} : Finset ℕ) ⊆ (z2e k + (z2e i + z2e j)).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl <;>
                simp [z2e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne hij_ne.symm, single_ne hki,
                  single_ne (Ne.symm hki), single_ne hkj,
                  single_ne (Ne.symm hkj)]
            have hcard : ({k, i, j} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hij_ne]
              simp only [Finset.mem_insert, hki, Finset.mem_singleton, hkj, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
    · exfalso
      have hab_ne : a ≠ b := treeAdj_ne hab
      have hcase : ∀ (x y : ℕ), treeAdj x y → (x = i ∧ y ≠ j) →
          ¬z2IsGenA (z2e x + z2e y + (z2e i + z2e j)) := by
        rintro x y hxy ⟨rfl, hyj⟩ hgen
        have heq : z2e x + z2e y + (z2e x + z2e j) = z2e y + z2e j := by
          rw [add_assoc, add_left_comm (z2e y) (z2e x), ← add_assoc, z2_add_self, zero_add]
        rw [heq] at hgen
        rcases hgen with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
        · exact z2_pair_ne_single hyj hk
        · rcases z2_pair_eq_pair hyj (treeAdj_ne hpq) hk with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact treeAdj_triangle_free (treeAdj_symm hxy) hij hpq
          · exact treeAdj_triangle_free (treeAdj_symm hxy) hij (treeAdj_symm hpq)
      by_cases hai : a = i
      · by_cases hbj : b = j
        · subst hai hbj
          rw [z2_add_self] at hun
          rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
          · exact z2e_ne_zero k hk.symm
          · exact z2_pair_ne_zero (treeAdj_ne hpq) hk.symm
        · exact hcase a b hab ⟨hai, hbj⟩ hun
      · by_cases hbi : b = i
        · by_cases haj : a = j
          · subst hbi haj
            rw [add_comm (z2e a) (z2e b), z2_add_self] at hun
            rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
            · exact z2e_ne_zero k hk.symm
            · exact z2_pair_ne_zero (treeAdj_ne hpq) hk.symm
          · rw [add_comm (z2e a) (z2e b)] at hun
            exact hcase b a (treeAdj_symm hab) ⟨hbi, haj⟩ hun
        · by_cases haj : a = j
          · rw [add_comm (z2e i) (z2e j)] at hun
            have hcase' : ∀ (x y : ℕ), treeAdj x y → (x = j ∧ y ≠ i) →
                ¬z2IsGenA (z2e x + z2e y + (z2e j + z2e i)) := by
              rintro x y hxy ⟨rfl, hyi⟩ hgen
              have heq : z2e x + z2e y + (z2e x + z2e i) = z2e y + z2e i := by
                rw [add_assoc, add_left_comm (z2e y) (z2e x), ← add_assoc, z2_add_self, zero_add]
              rw [heq] at hgen
              rcases hgen with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
              · exact z2_pair_ne_single hyi hk
              · rcases z2_pair_eq_pair hyi (treeAdj_ne hpq) hk with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact treeAdj_triangle_free (treeAdj_symm hxy) (treeAdj_symm hij) hpq
                · exact treeAdj_triangle_free (treeAdj_symm hxy) (treeAdj_symm hij)
                    (treeAdj_symm hpq)
            exact hcase' a b hab ⟨haj, hbi⟩ hun
          · by_cases hbj : b = j
            · rw [add_comm (z2e a) (z2e b), add_comm (z2e i) (z2e j)] at hun
              have heq : z2e b + z2e a + (z2e j + z2e i) = z2e a + z2e i := by
                rw [hbj, add_assoc, add_left_comm (z2e a) (z2e j), ← add_assoc, z2_add_self,
                  zero_add]
              rw [heq] at hun
              rcases hun with ⟨k, hk⟩ | ⟨p, q, hpq, hk⟩
              · exact z2_pair_ne_single hai hk
              · rcases z2_pair_eq_pair hai (treeAdj_ne hpq) hk with
                  ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
                · exact treeAdj_triangle_free (hbj ▸ hab) (treeAdj_symm hij) hpq
                · exact treeAdj_triangle_free (hbj ▸ hab) (treeAdj_symm hij) (treeAdj_symm hpq)
            · have hsupp : 3 ≤ (z2e a + z2e b + (z2e i + z2e j)).support.card := by
                have hsub : ({a, b, i} : Finset ℕ) ⊆ (z2e a + z2e b + (z2e i + z2e j)).support := by
                  intro x hx
                  rw [Finsupp.mem_support_iff]
                  simp only [Finset.mem_insert, Finset.mem_singleton] at hx
                  rcases hx with rfl | rfl | rfl <;>
                    simp [z2e, Finsupp.single_eq_same, single_ne hab_ne,
                      single_ne hab_ne.symm, single_ne hai,
                      single_ne (Ne.symm hai), single_ne hbi,
                      single_ne (Ne.symm hbi), single_ne (Ne.symm haj),
                      single_ne (Ne.symm hbj), single_ne hij_ne.symm]
                have hcard : ({a, b, i} : Finset ℕ).card = 3 := by
                  rw [Finset.card_insert_of_notMem, Finset.card_pair hbi]
                  simp only [Finset.mem_insert, hab_ne, Finset.mem_singleton, hai, or_self,
                      not_false_eq_true]
                exact hcard.symm.le.trans (Finset.card_le_card hsub)
              exact absurd (hsupp.trans (z2IsGenA_support_le_two hun)) (by omega)
  · rintro (rfl | rfl)
    · refine ⟨Or.inl ⟨i, rfl⟩, Or.inl ⟨j, ?_⟩⟩
      rw [← add_assoc, z2_add_self, zero_add]
    · refine ⟨Or.inl ⟨j, rfl⟩, Or.inl ⟨i, ?_⟩⟩
      rw [add_comm (z2e i) (z2e j), ← add_assoc, z2_add_self, zero_add]

private theorem z2_aut_fixes_e (f : Z2A ≃ Z2A)
    (hE : ∀ x y : Z2A, z2IsGenA (x + y) ↔ z2IsGenA (f x + f y))
    (h0 : f 0 = 0) (n : ℕ) : f (z2e n) = z2e n := by
  have hgen : z2IsGenA (f (z2e n)) := by
    have h1 : z2IsGenA (0 + z2e n) := by rw [zero_add]; exact Or.inl ⟨n, rfl⟩
    have := (hE 0 (z2e n)).mp h1
    simpa only [h0, zero_add] using this
  have hbij : Set.BijOn f {u : Z2A | z2IsGenA u ∧ z2IsGenA (u + z2e n)}
      {v : Z2A | z2IsGenA v ∧ z2IsGenA (v + f (z2e n))} := by
    refine ⟨fun u ⟨h1, h2⟩ ↦ ⟨by simpa [h0] using (hE 0 u).mp (by simpa using h1),
      (hE u (z2e n)).mp h2⟩, f.injective.injOn, fun v ⟨h1, h2⟩ ↦ ?_⟩
    refine ⟨f.symm v, ⟨?_, ?_⟩, f.apply_symm_apply v⟩
    · have := (hE 0 (f.symm v)).mpr (by simpa only [h0, Equiv.apply_symm_apply, zero_add] using h1)
      simpa only [zero_add] using this
    · exact (hE (f.symm v) (z2e n)).mpr (by simpa only [Equiv.apply_symm_apply] using h2)
  rcases hgen with ⟨m, hm⟩ | ⟨i, j, hij, hm⟩
  · rw [hm] at hbij ⊢
    rw [z2_cn_single n, z2_cn_single m] at hbij
    have hcard := Set.BijOn.ncard_eq hbij
    rw [Set.ncard_coe_finset, Set.ncard_coe_finset,
      z2_cn_single_card n, z2_cn_single_card m] at hcard
    have : n = m := by omega
    rw [this]
  · exfalso
    rw [hm, z2_cn_single n, z2_cn_pair hij] at hbij
    have hcard := Set.BijOn.ncard_eq hbij
    have hne : z2e i ≠ z2e j := fun h ↦ treeAdj_irrefl i (z2e_inj h ▸ hij)
    rw [Set.ncard_coe_finset, Set.ncard_coe_finset, z2_cn_single_card n,
      Finset.card_pair hne] at hcard
    omega

private theorem z2_aut_eq_refl (f : Z2G ≃ Z2G)
    (hE : ∀ x y : Z2G, z2IsGenA (Multiplicative.toAdd ((f x)⁻¹ * f y)) ↔
      z2IsGenA (Multiplicative.toAdd (x⁻¹ * y)))
    (h1 : f 1 = 1) : f = Equiv.refl Z2G := by
  let fA : Z2A ≃ Z2A :=
    (Multiplicative.ofAdd.trans f).trans Multiplicative.toAdd
  have hfA_E : ∀ x y : Z2A, z2IsGenA (x + y) ↔ z2IsGenA (fA x + fA y) := by
    intro x y
    have h := (hE (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)).symm
    have h1' : Multiplicative.toAdd ((Multiplicative.ofAdd x)⁻¹ * Multiplicative.ofAdd y) =
        x + y := by
      rw [toAdd_mul, toAdd_inv, toAdd_ofAdd, toAdd_ofAdd, neg_add_eq_sub, z2_sub_eq_add, add_comm]
    have h2' : Multiplicative.toAdd
        ((f (Multiplicative.ofAdd x))⁻¹ * f (Multiplicative.ofAdd y)) = fA x + fA y := by
      change -(fA x) + fA y = fA x + fA y
      rw [neg_add_eq_sub, z2_sub_eq_add, add_comm]
    rwa [h1', h2'] at h
  have hfA_0 : fA 0 = 0 := by
    change Multiplicative.toAdd (f 1) = 0; rw [h1]; rfl
  have hshift : ∀ (x : Z2A) (n : ℕ), fA (x + z2e n) = fA x + z2e n := by
    intro x n
    let gA : Z2A ≃ Z2A :=
      { toFun := fun u ↦ fA (x + u) + fA x
        invFun := fun v ↦ fA.symm (v + fA x) + x
        left_inv := fun u ↦ by
          dsimp only
          rw [add_assoc, z2_add_self, add_zero, fA.symm_apply_apply, add_comm,
            ← add_assoc, z2_add_self, zero_add]
        right_inv := fun v ↦ by
          dsimp only
          rw [add_comm (fA.symm _), ← add_assoc, z2_add_self, zero_add, fA.apply_symm_apply,
            add_assoc, z2_add_self, add_zero] }
    have hg0 : gA 0 = 0 := by simp only [Equiv.coe_fn_mk, add_zero, z2_add_self, gA]
    have hgE : ∀ u v : Z2A, z2IsGenA (u + v) ↔ z2IsGenA (gA u + gA v) := by
      intro u v
      have hsum : gA u + gA v = fA (x + u) + fA (x + v) := by
        change (fA (x + u) + fA x) + (fA (x + v) + fA x) = fA (x + u) + fA (x + v)
        rw [add_assoc, ← add_assoc (fA x) (fA (x + v)), add_comm (fA x) (fA (x + v)),
          add_assoc, z2_add_self, add_zero]
      have hsum2 : (x + u) + (x + v) = u + v := by
        rw [add_assoc, add_left_comm u x, ← add_assoc x, z2_add_self, zero_add]
      rw [hsum, ← hsum2]
      exact hfA_E (x + u) (x + v)
    have hgn := z2_aut_fixes_e gA hgE hg0 n
    change fA (x + z2e n) + fA x = z2e n at hgn
    calc
      fA (x + z2e n) = fA (x + z2e n) + fA x + fA x := by rw [add_assoc, z2_add_self, add_zero]
      _ = z2e n + fA x := by rw [hgn]
      _ = fA x + z2e n := add_comm _ _
  have hall : ∀ x : Z2A, fA x = x := by
    intro x
    induction x using Finsupp.induction with
    | zero => exact hfA_0
    | single_add n c v _ hc ih =>
      have hc1 : c = 1 := by
        fin_cases c
        · exact (hc rfl).elim
        · rfl
      subst hc1
      rw [add_comm, show Finsupp.single n (1 : ZMod 2) = z2e n from rfl, hshift v n, ih, add_comm]
  exact Equiv.ext fun x ↦ by
    have hx := hall (Multiplicative.toAdd x)
    exact Multiplicative.toAdd.injective (by simpa [fA] using hx)

/-- Central translations separating finite sets in the Boolean group. -/
public theorem z2_central :
    HasCentralTranslates (fun g : Z2G ↦ z2IsGenA (Multiplicative.toAdd g)) ∅ :=
  of_support_le_two fun _ h ↦ z2IsGenA_support_le_two h

/-- Neither a basis vector nor a sum along a tree edge is zero. -/
public theorem z2_zero_not_gen : ¬z2IsGenA 0 := by
  rintro (⟨n, h⟩ | ⟨i, j, hij, h⟩)
  · exact z2e_ne_zero n h.symm
  · exact z2_pair_ne_zero (treeAdj_ne hij) h.symm

/-- The Boolean graph is connected: every edge-invariant predicate is constant. -/
public theorem z2_connected (P : Z2G → Prop)
    (hP : ∀ x y : Z2G, z2IsGenA (Multiplicative.toAdd (x⁻¹ * y)) → (P x ↔ P y))
    (x y : Z2G) : P x ↔ P y := by
  have h0 : ∀ v : Z2A, P (Multiplicative.ofAdd v) ↔ P 1 := by
    intro v
    induction v using Finsupp.induction with
    | zero => rfl
    | single_add n c u _ hc ih =>
      have hc1 : c = 1 := by fin_cases c; exacts [(hc rfl).elim, rfl]
      subst hc1
      have he : z2IsGenA (Multiplicative.toAdd
          ((Multiplicative.ofAdd u)⁻¹ * Multiplicative.ofAdd (Finsupp.single n 1 + u))) := by
        left; refine ⟨n, ?_⟩
        simp only [ofAdd_add, inv_mul_cancel_comm_assoc, toAdd_ofAdd, z2e]
      exact (hP _ _ he).symm.trans ih
  exact (h0 x.toAdd).trans (h0 y.toAdd).symm

private def z2GraphData : RegularGraphData where
  G := Z2G
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstanceAs (Countable Z2A)
  instInf := inferInstance
  IsGen := fun g ↦ z2IsGenA (Multiplicative.toAdd g)
  one_not_gen := z2_zero_not_gen
  gen_inv := fun g hg ↦ by rwa [toAdd_inv, z2_neg_eq_self]
  gen_conj := fun g p ↦ by simp only [inv_mul_cancel_comm]
  connected := z2_connected
  Reserved := ∅
  one_not_reserved := Set.notMem_empty _
  avoid_pair := z2_central.avoid_pair
  avoid_pt := z2_central.avoid_pt
  KillIdx := Empty
  instCountKill := inferInstance
  Kills := fun i _ ↦ i.elim
  catch_all := fun f hE h1 hne ↦ (hne (z2_aut_eq_refl f hE h1)).elim
  kill_step := fun i _ _ ↦ i.elim

/-- The binary graph supplies an abelian group of exponent two. -/
public theorem exists_binary_graph :
    ∃ H : RegularGraphData, (∀ a b : H.G, a * b = b * a) ∧ ∀ g : H.G, g * g = 1 := by
  refine ⟨z2GraphData, fun a b ↦ mul_comm (G := Z2G) a b, ?_⟩
  intro g
  change Z2G at g
  change g * g = (1 : Z2G)
  apply Multiplicative.toAdd.injective
  rw [toAdd_mul, toAdd_one]
  exact z2_add_self _

end TopologyByExample.OpenProblems.Solutions.Cayley
