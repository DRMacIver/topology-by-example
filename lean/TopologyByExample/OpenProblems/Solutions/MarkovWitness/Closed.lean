/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.RowGroup
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Closure in every Hausdorff group topology

At a point outside the set of basis elements, continuity of multiplication gives a
neighborhood containing at most one basis element per row. A group element encoding
those choices distinguishes them all from the given point by a single continuous
test.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

open Set Topology Filter

noncomputable section

theorem isClosed_A (t₀ : TopologicalSpace G) (ht : @IsTopologicalGroup G t₀ _)
    (h₂ : @T2Space G t₀) : @IsClosed G t₀ A := by
  let _ := t₀
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  let good : Set (G × G) := {p | p.1 * p.2 ≠ marker * (p.2 * p.1)}
  have hgood : IsOpen good := isOpen_ne_fun (continuous_fst.mul continuous_snd)
    (continuous_const.mul (continuous_snd.mul continuous_fst))
  have hxx : (x, x) ∈ good := by
    intro h
    apply marker_ne
    exact mul_right_cancel (h.symm.trans (one_mul _).symm)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (hgood.mem_nhds hxx)
  let S : Set G := a '' (↑x.p.1.support : Set I)
  have hS : Sᶜ ∈ 𝓝 x := by
    apply (x.p.1.support.finite_toSet.image a).isClosed.isOpen_compl.mem_nhds
    rintro ⟨i, _, e⟩
    exact hx ⟨i, e⟩
  let U : Set G := (u ∩ v) ∩ Sᶜ
  have hU : U ∈ 𝓝 x := inter_mem (inter_mem hu hv) hS
  have unique_lt {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : ¬ i < j := by
    intro h
    have hp : (a (n,i),a (n,j)) ∈ good := huv (show (a (n,i),a (n,j)) ∈ u ×ˢ v from ⟨hi.1.1,hj.1.2⟩)
    exact hp (row_pair (n := n) h)
  have unique {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : i = j :=
    le_antisymm (Nat.le_of_not_gt (unique_lt hj hi)) (Nat.le_of_not_gt (unique_lt hi hj))
  let t : T := fun n =>
    if h : ∃ j, a (n, j) ∈ U then Finsupp.single h.choose 1 else 0
  have hit {n j : ℕ} (h : a (n, j) ∈ U) : t n j = 1 := by
    have he : ∃ k, a (n, k) ∈ U := ⟨j, h⟩
    simp [t, he, unique he.choose_spec h]
  have miss (i : I) (hi : i ∈ x.p.1.support) : t i.1 i.2 = 0 := by
    rcases i with ⟨n, j⟩
    dsimp [t]
    split_ifs with h
    · have hne : j ≠ h.choose := by
        rintro rfl
        exact h.choose_spec.2 ⟨_, hi, rfl⟩
      simp [Finsupp.single_eq_of_ne hne]
    · rfl
  let E : Set G := {y | tester t * y ≠ marker * (y * tester t)}
  have hE : IsOpen E := isOpen_ne_fun (continuous_const.mul continuous_id)
    (continuous_const.mul (continuous_id.mul continuous_const))
  have hEx : x ∈ E := by
    intro h
    have he := (tester_pair t x).mp h
    rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_eq_zero
      (fun i hi => by rw [miss i hi, smul_zero])] at he
    exact zero_ne_one he
  refine mem_of_superset (inter_mem hU (hE.mem_nhds hEx)) ?_
  rintro _ ⟨hu', he'⟩ ⟨⟨n, j⟩, rfl⟩
  apply he'
  apply (tester_pair _ _).mpr
  simp [a, hit hu']

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness
