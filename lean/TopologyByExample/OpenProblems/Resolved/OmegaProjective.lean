/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Countable i-weight for ω-projective spaces of weight at most the continuum

Choose two distinct points, whenever possible, in each countable
intersection of unions of two basic open sets. A map with Gδ fibers
which is injective on all these chosen points is injective everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OmegaProjective

open QagtPartQ3

/-- TBE-OP-3176, Problem 35 of Tkachuk's survey. -/
public theorem op3176 : TkachukOmegaProjectiveWeightLeCCountableIWeight := by
  intro X _ _ hp hw
  obtain ⟨B, hb, he⟩ := csInf_mem (s := {κ : Cardinal.{0} | ∃ B : Set (Set X),
    IsTopologicalBasis B ∧ #B = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
  have hB : #B ≤ 𝔠 := he.le.trans hw
  let pair (q : ℕ → ↥B × ↥B) (x y : X) : Prop :=
    x ≠ y ∧ (∀ n, x ∈ (q n).1.val) ∧ (∀ n, y ∈ (q n).2.val)
  let Q := {q : ℕ → ↥B × ↥B | ∃ x y, pair q x y}
  have hQ : #Q ≤ 𝔠 := by
    refine (mk_set_le Q).trans ?_
    rw [← power_def, mk_nat, mk_prod, lift_id]
    exact (power_le_power_right (mul_le_of_le aleph0_le_continuum hB hB)).trans_eq
      continuum_power_aleph0
  choose a b h using fun q : Q ↦ q.property
  have hc : #(range a ∪ range b : Set X) ≤ 𝔠 :=
    (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      (mk_range_le.trans hQ) (mk_range_le.trans hQ))
  obtain ⟨M, _, ht, hM, hs, hf, hi⟩ := hp _ hc
  have inj : Function.Injective ht := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, ho, hu⟩ := ((IsGδ.singleton (ht x)).preimage hf).eq_iInter_nat
    have pick (z : X) (hz : ht z = ht x) (n : ℕ) : ∃ V : ↥B, z ∈ V.val ∧ V.val ⊆ U n := by
      have hz' : z ∈ ⋂ i, U i := hu.le hz
      obtain ⟨V, hv, hzv, hvu⟩ := hb.exists_subset_of_mem_open (mem_iInter.mp hz' n) (ho n)
      exact ⟨⟨V, hv⟩, hzv, hvu⟩
    choose V hx hV using pick x rfl
    choose W hy hW using pick y hxy.symm
    let q : Q := ⟨fun n ↦ (V n, W n), x, y, hne, hx, hy⟩
    have ha : ht (a q) = ht x := hu.ge (mem_iInter.mpr fun n ↦ hV n ((h q).2.1 n))
    have hb' : ht (b q) = ht x := hu.ge (mem_iInter.mpr fun n ↦ hW n ((h q).2.2 n))
    exact (h q).1 (hi (Or.inl (mem_range_self q)) (Or.inr (mem_range_self q))
      (ha.trans hb'.symm))
  exact ⟨range ht, inferInstance, rangeFactorization ht, inferInstance, inferInstance,
    hf.rangeFactorization, rangeFactorization_injective.mpr inj, rangeFactorization_surjective⟩

end TopologyByExample.OpenProblems.Resolved.OmegaProjective
