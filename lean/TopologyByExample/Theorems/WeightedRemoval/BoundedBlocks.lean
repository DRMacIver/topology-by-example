/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.BlockFractions
public import TopologyByExample.Theorems.WeightedRemoval.ClosedLevels

/-!
# An Fσ ideal of bounded block counts without the P-ideal property

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open Filter ConnectedCuts
namespace Blocks

variable {b : ℕ → ℕ}

/-- A uniform finite bound on the numbers chosen from the separate blocks. -/
def Bounded (A : Set (Point b)) : Prop := ∃ k, ∀ n, (part A n).ncard ≤ k

theorem Bounded.mono {A B : Set (Point b)} (hb : Bounded B) (h : A ⊆ B) : Bounded A := by
  obtain ⟨k, hk⟩ := hb
  exact ⟨k, fun n ↦ (ncard_le_ncard (show part A n ⊆ part B n from fun _ hx ↦ h hx)).trans
    (hk n)⟩

theorem Bounded.union {A B : Set (Point b)} (ha : Bounded A) (hb : Bounded B) :
    Bounded (A ∪ B) := by
  obtain ⟨j, hj⟩ := ha
  obtain ⟨k, hk⟩ := hb
  exact ⟨j + k, fun n ↦ (ncard_union_le (part A n) (part B n)).trans (Nat.add_le_add (hj n) (hk n))⟩

theorem bounded_finite {A : Set (Point b)} (h : A.Finite) : Bounded A :=
  ⟨A.ncard, fun n ↦ ncard_le_ncard_of_injOn
    (fun i : Fin (b n) ↦ (⟨n, i⟩ : Point b)) (fun _ hx ↦ hx)
    (fun _ _ _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2) h⟩

/-- A fixed bound is a closed condition since each block is finite. -/
theorem bounded_isFSigma (b : ℕ → ℕ) :
    IsFSigmaSet {z : Point b → Bool | Bounded {x | z x = true}} := by
  let K (k n : ℕ) := {z : Point b → Bool | (part {x | z x = true} n).ncard ≤ k}
  have hK (k n : ℕ) : IsClosed (K k n) := by
    let read (z : Point b → Bool) (i : Fin (b n)) := z ⟨n, i⟩
    have hc : Continuous read := continuous_pi fun i ↦ continuous_apply (⟨n, i⟩ : Point b)
    exact (isClosed_discrete {u : Fin (b n) → Bool | {i | u i = true}.ncard ≤ k}).preimage hc
  refine ⟨fun k ↦ ⋂ n, K k n, fun k ↦ isClosed_iInter (hK k), ?_⟩
  ext z
  simp only [mem_ofPred_eq, Bounded, mem_iUnion, mem_iInter, K]

/-- Each fixed position across all the blocks selects at most one point
per block. No bounded set can almost contain all these columns. -/
theorem bounded_not_p (hb : Tendsto b atTop atTop) :
    ∃ D : ℕ → Set (Point b), (∀ i, Bounded (D i)) ∧
      ¬ ∃ J, Bounded J ∧ ∀ i, (D i \ J).Finite := by
  let D (i : ℕ) : Set (Point b) := {x | x.2.val = i}
  refine ⟨D, fun i ↦ ⟨1, fun n ↦ ncard_le_one_iff_subsingleton.mpr ?_⟩, ?_⟩
  · intro x hx y hy
    exact Fin.ext ((show x.val = i from hx).trans (show y.val = i from hy).symm)
  rintro ⟨J, ⟨k, hk⟩, hj⟩
  have hfin : (⋃ i ∈ Iic k, D i \ J).Finite :=
    (finite_Iic k).biUnion fun i _ ↦ hj i
  obtain ⟨m, hm⟩ := (hfin.image Sigma.fst).bddAbove
  obtain ⟨n, hn, hsize⟩ := ((eventually_gt_atTop m).and
    (hb.eventually (eventually_ge_atTop (k + 1)))).exists
  let e : Fin (k + 1) → Fin (b n) := Fin.castLE hsize
  have he (i : Fin (k + 1)) : e i ∈ part J n := by
    by_contra hi
    have hx : (⟨n, e i⟩ : Point b) ∈ ⋃ j ∈ Iic k, D j \ J :=
      mem_iUnion₂.mpr ⟨i.val, Nat.le_of_lt_succ i.isLt, rfl, hi⟩
    exact hn.not_ge (hm (mem_image_of_mem Sigma.fst hx))
  have hinj : Function.Injective e := Fin.castLE_injective hsize
  have hh := (ncard_le_ncard_of_injOn e (fun i (_ : i ∈ univ) ↦ he i) hinj.injOn).trans (hk n)
  rw [ncard_univ, Nat.card_fin] at hh
  exact Nat.not_succ_le_self k hh

end Blocks

end TopologyByExample.WeightedRemoval
