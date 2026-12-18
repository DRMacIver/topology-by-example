/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NoetherianMAD
import all TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The binary tree inside a maximal almost disjoint family obstructs α₁

A sequence of sets converging simultaneously to more and more points on
one branch would, by α₁ at those points, admit a diagonal converging to
all of them. Maximality forces the diagonal back onto that branch.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology
namespace TopologyByExample.NoetherianMAD
open Ellentuck

private def z : ℕ → Bool := fun _ ↦ false

private def turn (n : ℕ) : ℕ → Bool := fun i ↦ decide (i = n)

private theorem shared {i n : ℕ} (hi : i ≤ n) : prefixCode z i ∈ (branch (turn n)).val := by
  refine ⟨i, ?_⟩
  unfold prefixCode bitPrefix
  have he : (fun k : Fin i ↦ turn n k) = (fun k : Fin i ↦ z k) := by
    funext k
    simp [turn, z, (lt_of_lt_of_le k.isLt hi).ne]
  rw [he]

private theorem block (f : ℕ → Bool) : (branch f).val ∈ infiniteMADFamily :=
  binaryBranchFamily_subset_infiniteMADFamily ⟨f, rfl⟩

/-- The maximal extension is needed only to find a block meeting the diagonal. -/
theorem not_alpha_one : ¬ Alpha.Space .one Space := by
  classical
  intro h
  let R (n : ℕ) := nat '' (branch (turn n)).val
  have hc (i n : ℕ) (hi : i ≤ n) :
      Alpha.Converges (nat (prefixCode z i)) (R n) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    let b : ↥infiniteMADFamily := ⟨_, block (turn n)⟩
    have hf := finite_sdiff (i := .inl b) ho hx (mem_image_of_mem nat (shared hi))
    exact hf.subset fun _ h ↦ ⟨h.1, fun hv' ↦ h.2 (hv hv')⟩
  have aux (i : ℕ) : ∃ A : Set Space, Alpha.Converges (nat (prefixCode z i)) A ∧
      ∀ n, i ≤ n → (R n \ A).Finite := by
    obtain ⟨A, _, _, _, ha, hb⟩ := h.out (nat (prefixCode z i)) (fun j ↦ R (i+j))
      (fun j ↦ ⟨to_countable _, (branch (turn (i+j))).property.image injective_nat.injOn,
        hc _ _ (Nat.le_add_right _ _)⟩) (by simp)
    refine ⟨A, ha, fun n hn ↦ ?_⟩
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
    exact hb j
  choose A hA hfin using aux
  have pick (n : ℕ) : ∃ k : ℕ, n < k ∧ k ∉ (branch z).val ∧ ∀ i ≤ n, nat k ∈ A i := by
    have hn : turn n ≠ z := fun he ↦ by
      have := congrFun he n
      simp [turn, z] at this
    have hf := (finite_Iic n).biUnion (fun i hi ↦ hfin i n hi)
    obtain ⟨k, hk, he⟩ := (branch (turn n)).property.exists_notMem_finite
      (((finite_Iic n).union (finite_inter_branch hn)).union (hf.preimage injective_nat.injOn))
    refine ⟨k, lt_of_not_ge (fun hle ↦ he (.inl (.inl hle))),
      fun hmem ↦ he (.inl (.inr ⟨hk, hmem⟩)), fun i hi ↦ ?_⟩
    by_contra hno
    exact he (.inr (mem_iUnion₂.mpr ⟨i, hi, mem_image_of_mem nat hk, hno⟩))
  choose u hu hu' hdiag using pick
  have hinf : (range u).Infinite := by
    intro hf
    obtain ⟨n, hn⟩ := hf.bddAbove
    exact (hu n).not_ge (hn (mem_range_self n))
  obtain ⟨B, hb, hi⟩ := maximal_infiniteMADFamily.meets_infinite _ hinf
  have hsub : (branch z).val ⊆ B := by
    rintro _ ⟨i, rfl⟩
    by_contra hno
    let b : ↥infiniteMADFamily := ⟨B, hb⟩
    have hopen := (isClosed_piece (.inl b)).isOpen_compl
    have hv : nat (prefixCode z i) ∈ (piece (.inl b))ᶜ := by
      rintro ⟨k, hk, he⟩
      exact hno (injective_nat he ▸ hk)
    have hf := (hA i _ (hopen.mem_nhds hv)).preimage injective_nat.injOn
    obtain ⟨_, ⟨hk, ⟨n, rfl⟩⟩, hx⟩ := hi.exists_notMem_finite
      (((finite_Iic i).image u).union hf)
    have hle : i ≤ n := le_of_not_gt fun hlt ↦ hx (.inl (mem_image_of_mem u hlt.le))
    exact hx (.inr ⟨hdiag n i hle, fun hc' ↦ hc' (mem_image_of_mem nat hk)⟩)
  have hne : B ≠ (branch z).val := by
    obtain ⟨_, hk, ⟨n, rfl⟩⟩ := hi.nonempty
    exact fun he ↦ hu' n (he ▸ hk)
  exact (branch z).property ((maximal_infiniteMADFamily.finite_inter hb (block z) hne).subset
    (subset_inter hsub (Subset.refl _)))

end TopologyByExample.NoetherianMAD
