/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakPoints
public import TopologyByExample.Theorems.PseudocompactCovers

/-!
# Extenders on bounded continuous functions

This file proves the bounded-domain implications in Tkachuk's original Problems 4.10.3
and 4.10.11, complementing the declarations for the full function spaces. On a discrete
copy of the natural numbers the tail indicators converge pointwise to zero. After extension
the resulting differences give an infinite locally finite family of nonempty open sets,
which pseudocompactness excludes. Compare Mykhaylyuk, *Continuous extension of functions
from countable sets*, Theorem 2.3 and Corollary 2.4 in the arXiv version.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.BoundedExtender

open Set Filter Topology TopologicalSpace

/-- Bounded continuous functions with the topology of pointwise convergence. -/
abbrev Domain (A : Type*) [TopologicalSpace A] :=
  {g : CpSpace A // BddAbove (range g.val) ∧ BddBelow (range g.val)}

/-- An operator continuous for both pointwise topologies which extends each bounded
continuous function on the given subspace. -/
def HasExtender {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ E : Domain A → CpSpace X, Continuous E ∧ ∀ g a, (E g).val a.val = g.val.val a

private theorem impossible_tails {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X]
    [PseudocompactSpace X] (a : ℕ → X) (g : ℕ → X → ℝ) (hg : ∀ n, Continuous (g n))
    (hz : ∀ x, Tendsto (fun n ↦ g n x) atTop (𝓝 0))
    (ha : ∀ n m, n < m → g n (a m) = 1) : False := by
  let U (n : ℕ) : Set X := ⋂ k ∈ Finset.range n, {x | 1 / 2 < g k x}
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_biInter_finset fun k _ ↦ isOpen_lt continuous_const (hg k)
  have hne (n : ℕ) : (U n).Nonempty :=
    ⟨a n, mem_iInter₂.mpr fun k hk ↦ by
      change (1 / 2 : ℝ) < g k (a n)
      rw [ha _ _ (Finset.mem_range.mp hk)]
      norm_num⟩
  have hl : LocallyFinite U := by
    intro x
    obtain ⟨k, hk⟩ := ((hz x).eventually_lt_const (show (0 : ℝ) < 1 / 2 by norm_num)).exists
    let V := {y | g k y < 1 / 2}
    refine ⟨V, (isOpen_lt (hg k) continuous_const).mem_nhds hk, (finite_Iic k).subset ?_⟩
    intro n hn
    change n ≤ k
    by_contra! hgt
    obtain ⟨y, hy, hy'⟩ := hn
    have h := mem_iInter₂.mp hy k (Finset.mem_range.mpr hgt)
    exact (show g k y < 1 / 2 from hy').not_gt h
  apply Set.infinite_univ (α := ℕ)
  exact (finite_nonempty_locallyFinite_open hl ho).subset fun n _ ↦ hne n

/-- An infinite pseudocompact Hausdorff completely regular space cannot have
pointwise-continuous extension operators for bounded functions on all countable subsets. -/
theorem finite_of_bounded_extenders {X : Type} [TopologicalSpace X] [T35Space X]
    [PseudocompactSpace X] (h : ∀ A : Set X, A.Countable → HasExtender A) : Finite X := by
  classical
  by_contra hfin
  let : Infinite X := not_finite_iff_infinite.mp hfin
  obtain ⟨u, hu⟩ := exists_topology_isEmbedding_nat X
  let e := hu.toHomeomorph
  let : DiscreteTopology (range u) := e.symm.isEmbedding.discreteTopology
  let v (n : ℕ) : Domain (range u) :=
    ⟨⟨fun a ↦ if n < e.symm a then 1 else 0, continuous_of_discreteTopology⟩,
      ⟨1, by
        rintro _ ⟨a, rfl⟩
        change (if n < e.symm a then (1 : ℝ) else 0) ≤ 1
        split_ifs <;> norm_num⟩,
      ⟨0, by
        rintro _ ⟨a, rfl⟩
        change 0 ≤ (if n < e.symm a then (1 : ℝ) else 0)
        split_ifs <;> norm_num⟩⟩
  let z : Domain (range u) := ⟨⟨fun _ ↦ 0, continuous_const⟩,
    ⟨0, by rintro _ ⟨a, rfl⟩; rfl⟩, ⟨0, by rintro _ ⟨a, rfl⟩; rfl⟩⟩
  have hv : Tendsto v atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro a
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop (e.symm a)] with n hn
    exact (ite_eq_right hn.not_gt).symm
  obtain ⟨E, hE, hext⟩ := h (range u) (countable_range u)
  let g (n : ℕ) (x : X) := (E (v n)).val x - (E z).val x
  have hg (n : ℕ) : Continuous (g n) := (E (v n)).property.sub (E z).property
  apply impossible_tails u g hg
  · intro x
    have H : Continuous fun f : CpSpace X ↦ f.val x :=
      (continuous_apply x).comp continuous_subtypeVal
    simpa only [Function.comp_apply, sub_self, g] using
      (((H.comp hE).continuousAt.tendsto.comp hv).sub
      (tendsto_const_nhds (x := (E z).val x)))
  · intro n m hnm
    change (E (v n)).val (e m).val - (E z).val (e m).val = _
    rw [hext, hext]
    simp [v, z, hnm]

/-- The countable-subspace extender property fails for the weak P-points even
when only bounded real input functions are required. -/
theorem not_bounded_extenders_weak_points :
    ¬ ∀ A : Set WeakPoints.CW, A.Countable → HasExtender A := by
  intro h
  have := WeakPoints.catalogue_properties.1
  exact (not_finite_iff_infinite.mpr WeakPoints.catalogue_properties.2)
    (finite_of_bounded_extenders h)

end TopologyByExample.OpenProblems.Solutions.BoundedExtender
