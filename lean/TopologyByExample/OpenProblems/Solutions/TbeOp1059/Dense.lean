/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Bases
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Basic

/-!
# A countable dense subset of the Cantor cube indexed by Cantor space

The Cantor cube `2 ^ (2 ^ ℕ)`, realised as `(ℕ → Bool) → Bool` with the product topology, is
separable: the functions that depend only on a finite initial segment of their argument form a
countable dense set. This is an explicit instance of the Hewitt–Marczewski–Pondiczery theorem.
Two such functions that agree on all eventually-false sequences are equal; this is why an explicit
dense set is used here rather than the existence statement
`TopologyByExample.CantorCubeContinuum.separableSpace` for the Cantor cube `ℝ → Bool`. The dense
set and the proofs are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The function on Cantor space that applies `ψ` to the first `m` terms of its argument. -/
def dpt (q : Σ m : ℕ, (Fin m → Bool) → Bool) : (ℕ → Bool) → Bool :=
  fun s => q.2 (fun i : Fin q.1 => s i)

/-- The finitely determined functions on Cantor space. -/
def Dset : Set ((ℕ → Bool) → Bool) := range dpt

/-- The finitely determined functions form a countable set. -/
theorem countable_Dset : Dset.Countable := countable_range _

/-- Finitely many binary sequences are told apart by some finite initial segment. -/
theorem exists_prefix_separating (I : Finset (ℕ → Bool)) :
    ∃ m, ∀ s ∈ I, ∀ t ∈ I, (∀ i < m, s i = t i) → s = t := by
  classical
  let n : (ℕ → Bool) × (ℕ → Bool) → ℕ := fun p =>
    if h : p.1 = p.2 then 0 else (Function.ne_iff.mp h).choose + 1
  refine ⟨(I ×ˢ I).sup n, fun s hs t ht hst => ?_⟩
  by_contra h
  have hle : n (s, t) ≤ (I ×ˢ I).sup n := Finset.le_sup (Finset.mem_product.mpr ⟨hs, ht⟩)
  have hn : n (s, t) = (Function.ne_iff.mp h).choose + 1 := dite_eq_right h
  exact (Function.ne_iff.mp h).choose_spec (hst _ (by omega))

/-- Every function on Cantor space agrees with a finitely determined one on a given finite set. -/
theorem exists_mem_Dset_eqOn (z : (ℕ → Bool) → Bool) (I : Finset (ℕ → Bool)) :
    ∃ δ ∈ Dset, ∀ s ∈ I, δ s = z s := by
  classical
  obtain ⟨m, hm⟩ := exists_prefix_separating I
  let ψ : (Fin m → Bool) → Bool := fun w =>
    if h : ∃ s ∈ I, (fun i : Fin m => s i) = w then z h.choose else false
  refine ⟨dpt ⟨m, ψ⟩, mem_range_self _, fun s hs => ?_⟩
  have h : ∃ s' ∈ I, (fun i : Fin m => s' i) = (fun i : Fin m => s i) := ⟨s, hs, rfl⟩
  change ψ (fun i : Fin m => s i) = z s
  simp only [ψ, dite_eq_left h]
  congr 1
  refine hm _ h.choose_spec.1 _ hs fun i hi => ?_
  exact congrFun h.choose_spec.2 ⟨i, hi⟩

/-- The finitely determined functions are dense in the Cantor cube. -/
theorem dense_Dset : Dense Dset := by
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ => ?_
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU z hz
  obtain ⟨δ, hδ, hδz⟩ := exists_mem_Dset_eqOn z I
  refine ⟨δ, hIU fun a ha => ?_, hδ⟩
  rw [hδz a ha]
  exact (hu a ha).2

/-- The coordinate projections are finitely determined. -/
theorem eval_mem_Dset (n : ℕ) : (fun s : ℕ → Bool => s n) ∈ Dset :=
  ⟨⟨n + 1, fun w => w ⟨n, Nat.lt_succ_self n⟩⟩, rfl⟩

/-- There are infinitely many finitely determined functions. -/
theorem infinite_Dset : Dset.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n (s : ℕ → Bool) => s n) ?_ eval_mem_Dset
  intro a b hab
  by_contra h
  have := congrFun hab (fun i => decide (i = a))
  simp only [decide_true] at this
  exact h (of_decide_eq_true this.symm).symm

/-- Two finitely determined functions agreeing on the eventually-false sequences are equal. -/
theorem eq_of_eqOn_evZero {δ δ' : (ℕ → Bool) → Bool} (hδ : δ ∈ Dset) (hδ' : δ' ∈ Dset)
    (h : EqOn δ δ' evZero) : δ = δ' := by
  obtain ⟨⟨m, ψ⟩, rfl⟩ := hδ
  obtain ⟨⟨m', ψ'⟩, rfl⟩ := hδ'
  funext s
  let s' : ℕ → Bool := fun i => if i < max m m' then s i else false
  have hs' : s' ∈ evZero := ⟨max m m', fun i hi => ite_eq_right (by omega)⟩
  have e1 : dpt ⟨m, ψ⟩ s = dpt ⟨m, ψ⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  have e2 : dpt ⟨m', ψ'⟩ s = dpt ⟨m', ψ'⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  rw [e1, e2, h hs']

end TopologyByExample.OpenProblems.Solutions.TbeOp1059
