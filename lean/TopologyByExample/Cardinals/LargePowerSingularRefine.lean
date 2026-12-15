/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Closing finite cylinders under witnesses for large covering degree

For a cover of a countable power, call a set bad if no small subfamily
covers it. Given a small collection of tests on the factor, a bad cylinder
has a point where every further refinement by these tests stays bad.
Adjoin the singleton tests at all coordinates of one such point for each
bad cylinder. Iterate countably often. Each finite cylinder over the
enlarged collection occurs at a finite stage. Its witness then uses only
points for which we have singleton tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.SingularTests

variable {X : Type} {κ : Cardinal.{0}}

/-- A subset which cannot be covered by at most κ members of U. -/
def Bad (κ : Cardinal.{0}) (U : Set (Set X)) (V : Set X) : Prop :=
  ¬ ∃ W ⊆ U, #W ≤ κ ∧ V ⊆ ⋃₀ W

private theorem avoid_good (hk : ℵ₀ ≤ κ) {U : Set (Set X)} {V : Set X}
    (hv : Bad κ U V) {B : Set (Set X)} (hb : #B ≤ κ) :
    ∃ x ∈ V, ∀ W ∈ B, x ∈ W → Bad κ U (V ∩ W) := by
  classical
  let G := {W ∈ B | ¬Bad κ U (V ∩ W)}
  have hg : #G ≤ κ := (mk_le_mk_of_subset (sep_subset _ _)).trans hb
  have sub (w : G) : ∃ F ⊆ U, #F ≤ κ ∧ V ∩ w.val ⊆ ⋃₀ F := not_not.mp w.property.2
  choose F hs hm hc using sub
  by_contra! h
  refine hv ⟨⋃ w, F w, iUnion_subset hs, (mk_iUnion_le _).trans
    ((mul_le_mul' hg (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  intro x hx
  obtain ⟨W, hw, hxw, he⟩ := h x hx
  obtain ⟨w, hwf, hxw'⟩ := mem_sUnion.mp (hc ⟨W, hw, he⟩ ⟨hx, hxw⟩)
  exact mem_sUnion.mpr ⟨w, mem_iUnion.mpr ⟨_, hwf⟩, hxw'⟩

/-- Restrict an initial block of coordinates independently. -/
def box {n : ℕ} (p : Fin n → Set X) : Set (ℕ → X) := {x | ∀ i, x i.val ∈ p i}

private def boxes (B : Set (Set X)) : Set (Set (ℕ → X)) :=
  {V | ∃ n : ℕ, ∃ p : Fin n → Set X, (∀ i, p i ∈ B) ∧ V = box p}

private theorem mk_boxes_le (hk : ℵ₀ ≤ κ) {B : Set (Set X)} (hb : #B ≤ κ) :
    #(boxes B) ≤ κ := by
  let g (p : Σ n : ℕ, Fin n → B) := box (fun i ↦ (p.2 i).val)
  have hs : boxes B ⊆ range g := by
    rintro _ ⟨n, p, hp, rfl⟩
    exact ⟨⟨n, fun i ↦ ⟨_, hp i⟩⟩, rfl⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' ?_)).trans_eq (mul_eq_self hk))
  intro n
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans (pow_le hk (lt_aleph0_of_finite _))

private theorem close_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    (g : Set (ℕ → X) → ℕ → X) :
    ∃ B : Set (Set X), T ⊆ B ∧ #B ≤ κ ∧
      ∀ V ∈ boxes B, ∀ j, {g V j} ∈ B := by
  let add (C : Set (Set X)) := C ∪ ⋃ v : boxes C, range (fun j ↦ ({g v.val j} : Set X))
  let F : ℕ → Set (Set X) := Nat.rec T (fun _ C ↦ add C)
  have hmono : Monotone F := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hm (n : ℕ) : #↥(F n) ≤ κ := by
    induction n with
    | zero => exact ht
    | succ n ih =>
      have h : #(⋃ v : boxes (F n), range (fun j ↦ ({g v.val j} : Set X))) ≤ κ :=
        (mk_iUnion_le _).trans ((mul_le_mul' (mk_boxes_le hk ih)
          (ciSup_le' fun _ ↦ mk_range_le.trans (mk_nat.le.trans hk))).trans_eq
            (mul_eq_self hk))
      exact (mk_union_le _ _).trans ((add_le_add ih h).trans_eq (add_eq_self hk))
  refine ⟨⋃ n, F n, subset_iUnion F 0, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.le.trans hk) (ciSup_le' hm)).trans_eq (mul_eq_self hk)), ?_⟩
  rintro _ ⟨n, p, hp, rfl⟩ j
  choose m h using fun i ↦ mem_iUnion.mp (hp i)
  obtain ⟨k, hk⟩ := (finite_range m).bddAbove
  have hbox : box p ∈ boxes (F k) :=
    ⟨n, p, fun i ↦ hmono (hk (mem_range_self i)) (h i), rfl⟩
  exact mem_iUnion.mpr ⟨k + 1, Or.inr
    (mem_iUnion.mpr ⟨⟨box p, hbox⟩, mem_range_self j⟩)⟩

/-- If a power has a large cover, select a point x such that each finite
test around it has a witness y whose coordinate singletons are available.
Every additional basic test at y still fails to give a small subcover. -/
theorem bad_boxes (hk : ℵ₀ ≤ κ) {T : Set (Set X)} (ht : #T ≤ κ)
    {U : Set (Set (ℕ → X))} (hu : Bad κ U univ) :
    ∃ (B : Set (Set X)) (x : ℕ → X), T ⊆ B ∧
      ∀ (n : ℕ) (p : Fin n → Set X), (∀ i, p i ∈ B) → x ∈ box p →
        ∃ y ∈ box p, (∀ j, {y j} ∈ B) ∧
          ∀ q : Fin n → Set X, (∀ i, q i ∈ T) → y ∈ box q →
            Bad κ U (box p ∩ box q) := by
  classical
  have htest := mk_boxes_le hk ht
  obtain ⟨w, _⟩ := avoid_good hk hu htest
  have witness (V : Set (ℕ → X)) : ∃ y, Bad κ U V →
      y ∈ V ∧ ∀ W ∈ boxes T, y ∈ W → Bad κ U (V ∩ W) := by
    by_cases hv : Bad κ U V
    · obtain ⟨y, hy⟩ := avoid_good hk hv htest
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨w, fun h ↦ (hv h).elim⟩
  choose g hg using witness
  obtain ⟨B, hs, hb, hcl⟩ := close_boxes hk ht g
  obtain ⟨x, _, hx⟩ := avoid_good hk hu (mk_boxes_le hk hb)
  refine ⟨B, x, hs, fun n p hp hxp ↦ ?_⟩
  have hv : box p ∈ boxes B := ⟨n, p, hp, rfl⟩
  have hbad : Bad κ U (box p) := by simpa only [univ_inter] using hx _ hv hxp
  obtain ⟨hy, hy'⟩ := hg _ hbad
  exact ⟨_, hy, hcl _ hv, fun q hq ↦ hy' _ ⟨n, q, hq, rfl⟩⟩

assert_standard_axioms bad_boxes

end TopologyByExample.Cardinals.SingularTests
