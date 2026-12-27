/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
import Mathlib.Tactic.TypeStar

/-!
# Resolvability and nodec countable powers

Every nontrivial countable power is resolvable. Having a nodec countable
power forces the topology to be indiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem dense_eventually_constant (a : X) :
    Dense {f : ℕ → X | ∀ᶠ i in atTop, f i = a} := by
  intro f
  let g (k i : ℕ) := if i < k then f i else a
  have hg : Tendsto g atTop (𝓝 f) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun k hk ↦ (ite_eq_left hk).symm)
  exact mem_closure_of_tendsto hg (Eventually.of_forall fun k ↦
    (eventually_ge_atTop k).mono fun i hi ↦ ite_eq_right (not_lt.mpr hi))

/-- Two different eventual values witness resolvability of a nontrivial countable power. -/
theorem ResolvableSpace.countablePower : Nontrivial X → ResolvableSpace (ℕ → X) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  refine ⟨_, _, dense_eventually_constant a, dense_eventually_constant b, disjoint_left.mpr ?_⟩
  intro f ha hb
  obtain ⟨i, hi, hj⟩ := (Eventually.and ha hb).exists
  exact hab (hi.symm.trans hj)

private theorem mem_open_of_nodec_power (h : NodecSpace (ℕ → X))
    {U : Set X} (ho : IsOpen U) {b : X} (hb : b ∈ U) (a : X) : a ∈ U := by
  by_contra ha
  let d (k i : ℕ) := if i = k then b else a
  have hd : IsNowhereDense (range d) := by
    apply interior_eq_empty_iff_dense_compl.mpr
    refine (dense_eventually_constant b).mono ?_
    intro f hf
    obtain ⟨i, hi, hj⟩ : ∃ i : ℕ, f i = b ∧ f (i + 1) = b := (eventually_atTop.1 hf).imp fun i h ↦
      ⟨h i le_rfl, h (i + 1) (Nat.le_succ _)⟩
    have hv (j : ℕ) : IsOpen {g : ℕ → X | g j ∈ U} := ho.preimage (continuous_apply j)
    have huv := (hv i).inter (hv (i + 1))
    intro hc
    obtain ⟨_, ⟨hu, hv⟩, k, rfl⟩ := mem_closure_iff.mp hc _ huv
      ⟨show f i ∈ U from hi.symm ▸ hb, show f (i + 1) ∈ U from hj.symm ▸ hb⟩
    change d k i ∈ U at hu
    change d k (i + 1) ∈ U at hv
    by_cases he : i = k
    · subst k
      exact ha (by simpa [d] using hv)
    exact ha (by simpa [d, he] using hu)
  have ht : Tendsto d atTop (𝓝 (fun _ ↦ a)) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_ne_atTop i).mono fun k hk ↦ (ite_eq_right hk.symm).symm)
  obtain ⟨k, hk⟩ := (h _ hd).mem_of_tendsto ht (Eventually.of_forall (mem_range_self (f := d)))
  have he : b = a := by simpa [d] using congrFun hk k
  exact ha (he ▸ hb)

/-- If a countable power is nodec its factor has no proper nonempty open set. -/
theorem NodecSpace.indiscrete_of_countablePower (h : NodecSpace (ℕ → X)) :
    IndiscreteTopology X :=
  indiscrete_iff_forall_inseparable.mpr fun x y ↦
    inseparable_iff_forall_isOpen.mpr fun _ ho ↦
      ⟨fun hx ↦ mem_open_of_nodec_power h ho hx y, fun hy ↦ mem_open_of_nodec_power h ho hy x⟩

end TopologyByExample
