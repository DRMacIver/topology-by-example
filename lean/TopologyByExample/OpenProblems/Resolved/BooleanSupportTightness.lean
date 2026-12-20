/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Tightness in a Boolean cube with small supports

For a point in the closure of a set, begin with its support. At each stage choose
approximations on all finite subsets of the coordinates already present and add
their supports. After countably many stages the selected points meet every
neighbourhood, since all coordinates outside the union vanish identically.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.BooleanSupportTightness

private theorem smallUnion {I J : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (hj : #J ≤ κ) (s : J → Set I) (hs : ∀ j, #(s j) ≤ κ) : #(⋃ j, s j) ≤ κ :=
  (mk_iUnion_le _).trans ((mul_le_mul' hj (ciSup_le' hs)).trans (mul_eq_self hk).le)

private theorem smallFinset {J : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (hj : #J ≤ κ) : #(Finset J) ≤ κ := by
  classical
  have hs : Function.Surjective (fun l : List J ↦ l.toFinset) :=
    fun s ↦ ⟨s.toList, Finset.toList_toFinset s⟩
  exact (mk_le_of_surjective hs).trans ((mk_list_le_max J).trans (max_le hk hj))

/-- An infinite bound on all support sizes bounds the tightness of a Boolean cube subspace. -/
public theorem bound {I : Type} (K : Set (I → Bool)) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (h : ∀ x ∈ K, #{i | x i = true} ≤ κ) : topTightness K ≤ κ := by
  classical
  apply csInf_le'
  intro A x hx
  have approx (F : Finset I) : ∃ y ∈ A, ∀ i ∈ F, (y : K).val i = x.val i := by
    let U := (F : Set I).pi fun i ↦ {x.val i}
    have ho : IsOpen U := isOpen_set_pi F.finite_toSet fun i _ ↦ isOpen_discrete _
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (ho.preimage continuous_subtypeVal)
      (show x.val ∈ U from fun i _ ↦ rfl)
    exact ⟨y, ha, fun i hi ↦ hy i hi⟩
  choose f ha hf using approx
  let supp (y : K) := {i | y.val i = true}
  let pick (D : Set I) (F : Finset D) := f (F.image Subtype.val)
  let S : ℕ → Set I := Nat.rec (motive := fun _ ↦ Set I) (supp x) fun _ D ↦
    D ∪ ⋃ F : Finset D, supp (pick D F)
  have hmono : Monotone S := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hS (n : ℕ) : #↥(S n) ≤ κ := by
    induction n with
    | zero => exact h x.val x.property
    | succ n ih =>
      refine (mk_union_le _ _).trans ((add_le_add ih ?_).trans (add_eq_self hk).le)
      exact smallUnion hk (smallFinset hk ih) _ fun F ↦ h _ (pick (S n) F).property
  let B := ⋃ n, range (pick (S n))
  refine ⟨B, iUnion_subset fun n ↦ range_subset_iff.mpr fun F ↦ ha _, ?_, ?_⟩
  · exact smallUnion hk (mk_nat.trans_le hk) _ fun n ↦
      mk_range_le.trans (smallFinset hk (hS n))
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x.val hu
  have eventual (i : I) : ∀ᶠ n in Filter.atTop, i ∈ ⋃ m, S m → i ∈ S n := by
    by_cases hi : i ∈ ⋃ m, S m
    · obtain ⟨m, hm⟩ := mem_iUnion.mp hi
      exact (Filter.eventually_ge_atTop m).mono fun n hn _ ↦ hmono hn hm
    exact Filter.Eventually.of_forall fun _ hi' ↦ (hi hi').elim
  have hstage : ∀ᶠ n : ℕ in Filter.atTop, ∀ i ∈ F, i ∈ ⋃ m, S m → i ∈ S n :=
    (Filter.eventually_all_finset F).mpr fun i _ ↦ eventual i
  obtain ⟨n, hn⟩ := hstage.exists
  let G : Finset ↥(S n) := F.subtype (fun i : I ↦ i ∈ S n)
  let y := pick (S n) G
  have hy : supp y ⊆ S (n + 1) := fun i hi ↦
    Or.inr (mem_iUnion.mpr ⟨G, hi⟩)
  refine ⟨y.val, hsub ?_, y, mem_iUnion.mpr ⟨n, mem_range_self G⟩, rfl⟩
  intro i hi
  suffices y.val i = x.val i by rw [this]; exact (hv i hi).2
  by_cases his : i ∈ ⋃ m, S m
  · exact hf _ _ (Finset.mem_image.mpr ⟨⟨i, hn i hi his⟩, Finset.mem_subtype.mpr hi, rfl⟩)
  have h₁ : y.val i ≠ true := fun he ↦ his (mem_iUnion.mpr ⟨n + 1, hy he⟩)
  have h₂ : x.val i ≠ true := fun he ↦ his (mem_iUnion.mpr ⟨0, he⟩)
  exact (Bool.not_eq_true _ |>.mp h₁).trans (Bool.not_eq_true _ |>.mp h₂).symm

end TopologyByExample.OpenProblems.Resolved.BooleanSupportTightness
