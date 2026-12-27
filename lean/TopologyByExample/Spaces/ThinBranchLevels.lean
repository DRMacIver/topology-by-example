/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchSelection
public import TopologyByExample.Spaces.ThinBranchRemainder

/-!
# Upper bounds on subcovers by induction on the number of summands

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I J : Type} [Nonempty I] {B : Set (ℕ → I)} {κ : Cardinal.{0}}

/-- The cardinal analogue of thinness. -/
def Bound (B : Set (ℕ → I)) (κ : Cardinal.{0}) : Prop :=
  ∀ S : Set I, S.Countable → #(confined B S) ≤ κ

theorem cover_level (hk : ℵ₀ ≤ κ) (h : Bound B κ) (n : ℕ)
    (U : J → Set (Space B)) (ho : ∀ j, IsOpen (U j)) (hc : ∀ x, ∃ j, x ∈ U j) :
    ∃ C : Set J, #C ≤ κ ∧ ∀ xs : List (Row (chains B)), xs.length ≤ n →
      ∃ j ∈ C, sumPoint xs ∈ U j := by
  induction n generalizing U with
  | zero =>
    obtain ⟨j, hj⟩ := hc (sumPoint [])
    refine ⟨{j}, ((countable_singleton _).le_aleph0.trans hk),
      fun xs hl ↦ ⟨j, mem_singleton _, ?_⟩⟩
    rwa [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl)]
  | succ n ih =>
    obtain ⟨S, C, hs, hC, ht⟩ := cover_short U ho hc
    choose E he hu using fun a : confined B S ↦ ih (fun j ↦ translate a ⁻¹' U j)
      (fun j ↦ (ho j).preimage (continuous_translate a)) (fun x ↦ hc (translate a x))
    have ha : #(⋃ a, E a) ≤ κ := (mk_iUnion_le _).trans (mul_le_of_le hk (h S hs) (ciSup_le' he))
    refine ⟨C ∪ ⋃ a, E a, (mk_union_le _ _).trans ((add_le_add (hC.le_aleph0.trans hk) ha).trans_eq
      (add_eq_self hk)), fun xs hl ↦ ?_⟩
    by_cases hf : (add xs ∩ over S).Finite
    · obtain ⟨j, hj, hx⟩ := ht (sumPoint xs) hf
      exact ⟨j, Or.inl hj, hx⟩
    obtain ⟨b, hb, ys, hy, he⟩ := remainder xs hf
    let a : confined B S := ⟨b, hb⟩
    obtain ⟨j, hj, hx⟩ := hu a ys (Nat.le_of_lt_succ (hy.trans_le hl))
    have he' : sumPoint xs = translate a (sumPoint ys) := Row.ext he
    exact ⟨j, Or.inr (mem_iUnion.mpr ⟨a, hj⟩), he'.symm ▸ (mem_preimage.mp hx)⟩

theorem Bound.cover (h : Bound B κ) (hk : ℵ₀ ≤ κ) : CoverBound (Space B) κ := by
  intro J U ho hc
  choose C he hu using fun n ↦ cover_level hk h n U ho hc
  refine ⟨⋃ n, C n, (mk_iUnion_le C).trans
    (mul_le_of_le hk (mk_nat.le.trans hk) (ciSup_le' he)), fun x ↦ ?_⟩
  obtain ⟨xs, rfl⟩ := sumPoint_surjective x
  obtain ⟨j, hj, hx⟩ := hu xs.length xs le_rfl
  exact ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hx⟩

end TopologyByExample.ThinBranch
