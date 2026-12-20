/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyCofinite
public import TopologyByExample.Theorems.TorontoStudySingular

/-!
# T₁ examples separating weak and strong quasi-minimality

We replace each small block by the product with a countably infinite set.
The result can be transported back to the original set. Giving each
block the cofinite topology yields a T₁ example at every singular cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable (X : Type u) [Infinite X]

/-- At a singular cardinal there is a partition with the cofinality
many blocks, each infinite but small. -/
public theorem exists_infinite_small_partition (hc : (#X).IsSingular) :
    ∃ (I : Type u) (p : X → I), #I = (#X).ord.cof ∧
      (∀ i, #{x | p x = i} < #X) ∧ ∀ i, {x | p x = i}.Infinite := by
  obtain ⟨I, p, hp, he, hs⟩ := exists_small_partition X
  have hω : ℵ₀ < #X := (aleph0_le_mk X).lt_of_ne
    (fun he ↦ not_isSingular_aleph0 (he.symm ▸ hc))
  have hmk (Y : Type u) : #(Y × ℕ) = #Y * ℵ₀ := by
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero]
  have hj : #X = #(X × ℕ) := by rw [hmk, mk_mul_aleph0_eq]
  let e := Classical.choice (Cardinal.eq.mp hj)
  let q (x : X) := p (e x).1
  refine ⟨I, q, he, fun i ↦ ?_, fun i ↦ ?_⟩
  · let B := {x | p x = i}
    let g (z : B × ℕ) := e.symm (z.1.val, z.2)
    have hsub : {x | q x = i} ⊆ range g := by
      intro x hx
      exact ⟨(⟨(e x).1, hx⟩, (e x).2), e.symm_apply_apply x⟩
    refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt ?_)
    rw [hmk]
    exact mul_lt_of_lt hω.le (hs i) hω
  · obtain ⟨a, ha⟩ := hp i
    let f (n : ℕ) := e.symm (a, n)
    apply infinite_of_injective_forall_mem (f := f)
    · exact fun _ _ h ↦ congrArg Prod.snd (e.symm.injective h)
    · intro n
      change q (f n) = i
      simp [q, f, ha]

/-- At every singular cardinal, weak and strong quasi-minimality
differ even among T₁ spaces. -/
public theorem exists_weak_t1_not_toronto (hc : (#X).IsSingular) :
    ∃ t : TopologicalSpace X, letI := t
      WeaklyQuasiMinimal X ∧ T1Space X ∧ ¬ TorontoSpace X := by
  obtain ⟨I, p, he, hs, hi⟩ := exists_infinite_small_partition X hc
  exact ⟨cofiniteSum p, weak_cofiniteSum he (he.trans_lt hc.cof_ord_lt) hs,
    cofiniteSum_t1 p, not_toronto_cofiniteSum hs hi⟩

end TorontoStudy
end TopologyByExample
