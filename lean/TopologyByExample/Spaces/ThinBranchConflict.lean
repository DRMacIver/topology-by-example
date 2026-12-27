/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchRepresentatives
public import TopologyByExample.Spaces.ThinBranchDegree

/-!
# Bounding incompatible families by removal of a common branch

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)} {κ : Cardinal.{0}}

omit [Nonempty I] in
theorem Bound.captured (h : Bound B κ) (hk : ℵ₁ ≤ κ) {f : Set I → Set I}
    (hf : ∀ S : Set I, S.Countable → (f S).Countable) :
    #(confined B (⋃ a : OmegaOne, stage f a)) ≤ κ := by
  have ht : #(⋃ a : OmegaOne, confined B (before f a)) ≤ κ :=
    (mk_iUnion_le _).trans (mul_le_of_le (aleph0_lt_aleph_one.le.trans hk)
      (omega_card.le.trans hk) (ciSup_le' fun a ↦ h _ (earlier f hf a)))
  apply (mk_le_mk_of_subset _).trans ht
  intro x hx
  have : Countable (range x) := (countable_range _).to_subtype
  obtain ⟨a, ha⟩ := stage_capture hx.2 bound_countable
  exact mem_iUnion.mpr ⟨a, hx.1, ha⟩

theorem Bound.conflict (h : Bound B κ) (hk : ℵ₁ ≤ κ) (n : ℕ)
    {J : Type} (x : J → List (Row (chains B))) (hx : ∀ i, (x i).length ≤ n)
    (L : J → Set I) (hc : ∀ i, (L i).Countable) (hd : Conflict (add ∘ x) L) :
    #J ≤ κ := by
  have hi := aleph0_lt_aleph_one.le.trans hk
  induction n generalizing J with
  | zero =>
    have : Subsingleton J := by
      constructor
      intro i j
      apply hd i j
      simp only [Function.comp_apply, List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero (hx i)),
        List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero (hx j))]
      exact Agree.refl
    exact mk_le_aleph0.trans hi
  | succ n ih =>
    obtain ⟨f, hf, hs⟩ := hd.representatives hc
    let M := ⋃ a : OmegaOne, stage f a
    let A (a : confined B M) := {i : J | ∃ ys : List (Row (chains B)),
      ys.length ≤ n ∧ add (x i) = path a.val ∆ add ys}
    have ha (a : confined B M) : #(A a) ≤ κ := by
      choose y hy he using fun i : A a ↦ i.property
      refine ih y hy (fun i ↦ L i.val) (fun i ↦ hc _) ?_
      intro i j hag
      apply Subtype.ext
      apply hd
      intro t ht
      simp only [Function.comp_apply, he i, he j, mem_symmDiff]
      rw [show t ∈ add (y i) ↔ t ∈ add (y j) from hag t ht]
    have hu : #(⋃ a, A a) ≤ κ := (mk_iUnion_le _).trans
      (mul_le_of_le hi (h.captured hk hf) (ciSup_le' ha))
    rw [← mk_univ]
    apply le_trans _ ((mk_union_le _ _).trans
      ((add_le_add (hs.trans hk) hu).trans_eq (add_eq_self hi)))
    apply mk_le_mk_of_subset
    intro i _
    by_cases ht : (add (x i) ∩ over M).Finite
    · exact Or.inl ht
    obtain ⟨a, ha, ys, hl, he⟩ := remainder _ ht
    exact Or.inr (mem_iUnion.mpr
      ⟨⟨a, ha⟩, ys, Nat.le_of_lt_succ (hl.trans_le (hx i)), he⟩)

end TopologyByExample.ThinBranch
