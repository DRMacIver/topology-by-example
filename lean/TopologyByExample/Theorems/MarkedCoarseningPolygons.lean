/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Circle
import TopologyByExample.Theorems.CountableDeletionTransfer
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Logic.Equiv.Fin.Rotate

/-!
# Regular polygons on disjoint circles

Mark each circle at a finite subgroup, allowing also the empty marking.
Two constructions give maps without fixed points. Derange the singly
marked circles and rotate the others, or move each circle to a different
marked circle using a finite covering in the circle coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Topology

namespace TopologyByExample.MarkedCoarsening

variable {ι : Type*}

/-- One finite subgroup, or the empty set. -/
def IsPolygon (S : Set Circle) : Prop :=
  S = ∅ ∨ ∃ H : Subgroup Circle, Finite H ∧ (H : Set Circle) = S

/-- A family of markings on disjoint circles. -/
def marks (A : ι → Set Circle) : Set (ι × Circle) := {p | p.2 ∈ A p.1}

namespace IsPolygon

variable {S : Set Circle}

/-- A polygon consists of finitely many marks. -/
theorem finite (hs : IsPolygon S) : S.Finite := by
  rcases hs with rfl | ⟨H, h, rfl⟩
  · exact finite_empty
  · exact h

/-- Every nonempty polygon contains the identity. -/
theorem one_mem (hs : IsPolygon S) (hn : S.Nonempty) : 1 ∈ S := by
  rcases hs with rfl | ⟨H, _, rfl⟩
  · exact (not_nonempty_empty hn).elim
  exact H.one_mem

/-- Except at a single mark some nontrivial rotation preserves the polygon. -/
theorem rotation (hs : IsPolygon S) :
    ∃ r : Circle, (∀ z, r * z ∈ S ↔ z ∈ S) ∧ (r = 1 → S = {1}) := by
  rcases hs with rfl | ⟨H, _, rfl⟩
  · exact ⟨-1, fun _ ↦ Iff.rfl, fun h ↦ (Circle.one_ne_neg_one h.symm).elim⟩
  by_cases h : ∃ z ∈ H, z ≠ 1
  · obtain ⟨z, hz, hn⟩ := h
    refine ⟨z, fun w ↦ ⟨fun hw ↦ ?_, H.mul_mem hz⟩, fun he ↦ (hn he).elim⟩
    simpa using H.mul_mem (H.inv_mem hz) hw
  push Not at h
  exact ⟨1, fun _ ↦ by rw [one_mul], fun _ ↦
    subset_antisymm (fun z hz ↦ h z hz) (singleton_subset_iff.mpr H.one_mem)⟩

/-- A positive power sends the entire polygon to the identity. -/
theorem power (hs : IsPolygon S) : ∃ n : ℕ, 0 < n ∧ ∀ z ∈ S, z ^ n = 1 := by
  rcases hs with rfl | ⟨H, h, rfl⟩
  · exact ⟨1, by decide, fun _ hz ↦ hz.elim⟩
  exact ⟨Nat.card H, Nat.card_pos, fun z hz ↦
    congrArg (fun w : H ↦ (w : Circle)) (pow_card_eq_one' (x := (⟨z, hz⟩ : H)))⟩

end IsPolygon

/-- Finitely many polygons give a finite set of marks. -/
theorem finite_marks [Finite ι] {A : ι → Set Circle} (ha : ∀ i, IsPolygon (A i)) :
    (marks A).Finite := by
  exact (finite_iUnion fun i ↦ (ha i).finite.image (Prod.mk i)).subset
    fun p hp ↦ mem_iUnion.mpr ⟨p.1, p.2, hp, rfl⟩

/-- Every positive power on the circle has finite fibres. -/
theorem finite_power_fibre {n : ℕ} (hn : 0 < n) (w : Circle) :
    {z : Circle | z ^ n = w}.Finite := by
  classical
  have h := (Polynomial.nthRootsFinset n (w : ℂ)).finite_toSet
  refine (h.preimage Circle.coe_injective.injOn).subset fun z hz ↦ ?_
  exact (Polynomial.mem_nthRootsFinset hn _).mpr (congrArg (fun y : Circle ↦ (y : ℂ)) hz)

private theorem permute_single (P : ι → Prop) [Finite ι] (hn : ¬ ∃! i, P i) :
    ∃ e : Equiv.Perm ι, (∀ i, e i = i ↔ ¬ P i) ∧ ∀ i, P (e i) ↔ P i := by
  classical
  by_cases h : ∃ i, P i
  · obtain ⟨a, ha⟩ := h
    obtain ⟨b, hb, hne⟩ : ∃ b, P b ∧ b ≠ a := by
      by_contra! ht
      exact hn ⟨a, ha, ht⟩
    let S := {i // P i}
    let := Fintype.ofFinite S
    let e := Fintype.equivFin S
    have hc : 1 < Fintype.card S := Fintype.one_lt_card_iff.mpr
      ⟨⟨b, hb⟩, ⟨a, ha⟩, fun he ↦ hne (congrArg Subtype.val he)⟩
    let σ := e.trans ((finRotate _).trans e.symm)
    have hm (i : S) : σ i ≠ i := by
      intro hi
      have he : finRotate _ (e i) = e i := e.symm_apply_eq.mp hi
      have : NeZero (Fintype.card S) := ⟨by omega⟩
      rw [finRotate_apply] at he
      have h0 : (1 : Fin (Fintype.card S)) = 0 := add_left_cancel (he.trans (add_zero _).symm)
      have hv := congrArg Fin.val h0
      simp [Nat.mod_eq_of_lt hc] at hv
    let τ := Equiv.refl {i // ¬ P i}
    refine ⟨Equiv.Perm.subtypeCongr σ τ, fun i ↦ ?_, fun i ↦ ?_⟩
    · by_cases hi : P i
      · rw [Equiv.Perm.subtypeCongr.left_apply _ _ hi]
        exact ⟨fun he ↦ (hm ⟨i, hi⟩ (Subtype.ext he)).elim, fun h ↦ (h hi).elim⟩
      rw [Equiv.Perm.subtypeCongr.right_apply _ _ hi]
      exact iff_of_true rfl hi
    by_cases hi : P i
    · rw [Equiv.Perm.subtypeCongr.left_apply _ _ hi]
      exact iff_of_true (σ ⟨i, hi⟩).property hi
    rw [Equiv.Perm.subtypeCongr.right_apply _ _ hi]
    exact Iff.rfl
  exact ⟨Equiv.refl _, fun i ↦ iff_of_true rfl (fun hi ↦ h ⟨i, hi⟩), fun _ ↦ Iff.rfl⟩

variable [TopologicalSpace ι]

/-- Every nonempty open set on disjoint circles is uncountable. -/
theorem large_circles (U : Set (ι × Circle)) (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable := by
  obtain ⟨⟨i, z⟩, hz⟩ := hn
  intro hc
  exact CountableDeletionTransfer.notCountableOfPreconnected Circle.one_ne_neg_one
    (ho.preimage (continuous_const.prodMk continuous_id : Continuous (Prod.mk i))) ⟨z, hz⟩
    (hc.preimage (fun _ _ h ↦ congrArg Prod.snd h))

variable [DiscreteTopology ι]

/-- A continuous map on a circle cannot split it across two summands. -/
theorem component {f : ι × Circle → ι × Circle} (hf : Continuous f) (i : ι) (z w : Circle) :
    (f (i, z)).1 = (f (i, w)).1 := by
  have hc : Continuous (fun u : Circle ↦ (f (i, u)).1) :=
    (hf.comp (continuous_const.prodMk continuous_id)).fst
  exact (isPreconnected_range hc).subsingleton (mem_range_self z) (mem_range_self w)

variable [Finite ι] {A : ι → Set Circle}

/-- In the absence of a unique singly marked circle, a permutation of the
summands followed by rotations preserves all marks and moves every point. -/
theorem exists_derangement (ha : ∀ i, IsPolygon (A i)) (hn : ¬ ∃! i, A i = {1}) :
    ∃ e : ι × Circle ≃ₜ ι × Circle, (∀ p, e p ∈ marks A ↔ p ∈ marks A) ∧ ∀ p, e p ≠ p := by
  choose r hr hne using fun i ↦ (ha i).rotation
  obtain ⟨σ, hσ, hs⟩ := permute_single (fun i ↦ A i = {1}) hn
  let e : ι × Circle ≃ₜ ι × Circle :=
    { toFun p := (σ p.1, r p.1 * p.2)
      invFun q := (σ.symm q.1, (r (σ.symm q.1))⁻¹ * q.2)
      left_inv := by rintro ⟨i, z⟩; simp
      right_inv := by rintro ⟨i, z⟩; simp
      continuous_toFun := continuous_prod_of_discrete_left.mpr fun i ↦ by
        change Continuous (fun z : Circle ↦ (σ i, r i * z))
        fun_prop
      continuous_invFun := continuous_prod_of_discrete_left.mpr fun i ↦ by
        change Continuous (fun z : Circle ↦ (σ.symm i, (r (σ.symm i))⁻¹ * z))
        fun_prop }
  refine ⟨e, fun ⟨i, z⟩ ↦ ?_, fun ⟨i, z⟩ h ↦ ?_⟩
  · have he : A (σ i) = A i := by
      by_cases hi : A i = {1}
      · exact ((hs i).mpr hi).trans hi.symm
      rw [(hσ i).mpr hi]
    change r i * z ∈ A (σ i) ↔ z ∈ A i
    rw [he]
    exact hr i z
  have h1 : σ i = i := congrArg Prod.fst h
  have h2 : r i * z = z := congrArg Prod.snd h
  exact (hσ i).mp h1 (hne i (mul_right_cancel (h2.trans (one_mul _).symm)))

/-- With two marked circles every summand can move to a different marked
summand by a finite-to-one map taking marks to marks. -/
theorem exists_moving_map (ha : ∀ i, IsPolygon (A i)) {i j : ι}
    (hi : (A i).Nonempty) (hj : (A j).Nonempty) (hne : i ≠ j) :
    ∃ f : ι × Circle → ι × Circle, Continuous f ∧ MapsTo f (marks A) (marks A) ∧
      (∀ y, (f ⁻¹' {y}).Finite) ∧ ∀ x, f x ≠ x := by
  classical
  choose n hn hp using fun k ↦ (ha k).power
  let t (k : ι) := if k = i then j else i
  let f (p : ι × Circle) := (t p.1, p.2 ^ n p.1)
  refine ⟨f, ?_, ?_, ?_, ?_⟩
  · refine continuous_prod_of_discrete_left.mpr fun k ↦ ?_
    change Continuous (fun z : Circle ↦ (t k, z ^ n k))
    fun_prop
  · intro p h
    change p.2 ^ n p.1 ∈ A (t p.1)
    rw [hp _ _ h]
    dsimp [t]
    split
    · exact (ha j).one_mem hj
    · exact (ha i).one_mem hi
  · intro y
    refine (finite_iUnion fun k ↦ (finite_power_fibre (hn k) y.2).image (Prod.mk k)).subset ?_
    exact fun p h ↦ mem_iUnion.mpr ⟨p.1, p.2, congrArg Prod.snd h, rfl⟩
  · intro p he
    have ht : t p.1 = p.1 := congrArg Prod.fst he
    dsimp [t] at ht
    split at ht <;> grind

end TopologyByExample.MarkedCoarsening
