/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowTubeJoin
public import TopologyByExample.Spaces.CWConnectedSumFieldHomology
public import TopologyByExample.Spaces.CWConnectedSumFreeProduct
public import TopologyByExample.Theorems.FreeProductFundamentalGroup

/-!
# Adding the fundamental group of a rationally acyclic order complex

In a connected sum with the pair manifold, the fundamental group of the
order complex enters as a free factor. A rationally acyclic order complex
leaves rational homology unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open scoped Monoid.Coprod

namespace TopologyByExample.BlowUp.Around.Sum

open CWComplexes CWTube McCord

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)
  {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  {b : Ball X (m P r + 1)} (u : Outside b)

attribute [local instance] compact_original t2_original path_original homogeneous_original

/-- A rationally acyclic order complex leaves the positive rational
homology groups of the other summand unchanged. -/
theorem homology (hp : RationallyAcyclicSpace (Realization P)) (j : ℕ) (hj : 1 ≤ j) :
    Nonempty (SingularHomology ℚ X j ≃ₗ[ℚ] SingularHomology ℚ (Space P r u) j) := by
  have hk : RationallyAcyclicSpace (Realization (Faces (core P r))) :=
    (rationallyAcyclicSpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P r))).mpr hp
  have := (rest P r).exterior_path (mark P r)
  have : Nontrivial (SingularHomology ℚ (M P r) (2 * m P r + 1 + 1)) :=
    Module.nontrivial_of_finrank_pos (by rw [rational_top _ (vertices P r) hk]; exact one_pos)
      (R := ℚ)
  exact CWConnectedSum.homology_of_sphere ℚ (d := 2 * m P r + 1)
    (u.attach (mark P r)) ((rest P r).attach (mark P r)) (by omega)
    (chart_original P r) (rational_vanish _ (vertices P r) hk) j hj

variable [HomogeneousSpace X] [PreconnectedSpace X]

attribute [local instance] path

/-- Rational acyclicity is preserved by adding a pair manifold around
a rationally acyclic complex. -/
theorem rational (hp : RationallyAcyclicSpace (Realization P)) [hx : RationallyAcyclicSpace X] :
    RationallyAcyclicSpace (Space P r u) := by
  refine ⟨path P r u, fun j hj ↦ ?_⟩
  exact (homology P r u hp j hj).some.toEquiv.subsingleton_congr.mp (hx.vanish j hj)

/-- The fundamental group of the order complex is a new free factor. -/
theorem pi (z : Space P r u) (x : X) (p : Realization P) :
    Nonempty (FundamentalGroup (Space P r u) z ≃*
      (FundamentalGroup X x ∗ FundamentalGroup (Realization P) p)) := by
  have := u.exterior_path (mark P r)
  have := (rest P r).exterior_path (mark P r)
  let y := Classical.arbitrary (M P r)
  have hd : 3 ≤ 2 * (m P r + 1) := by have := (odd P r).pos; omega
  obtain ⟨e⟩ := CWConnectedSum.fundamentalGroup (u.attach (mark P r))
    ((rest P r).attach (mark P r)) hd z x y
  let g := piEquiv (core P r) (unused P r) y
  obtain ⟨q, ⟨f⟩⟩ := flags_pi P (extra P r) (enough P r)
    (projection (core P r) (Realization.comparison y))
  let k := (g.trans f).trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected q p)
  exact ⟨e.trans ((MulEquiv.refl _).coprodCongr k)⟩

/-- A simply connected order complex leaves the fundamental group unchanged. -/
theorem pi_of_simple [SimplyConnectedSpace (Realization P)] (z : Space P r u) (x : X) :
    Nonempty (FundamentalGroup (Space P r u) z ≃* FundamentalGroup X x) := by
  let p := Classical.arbitrary (Realization P)
  obtain ⟨e⟩ := pi P r u z x p
  exact ⟨e.trans (MulEquiv.ofBijective _ (GroupTheory.coprod_inl_bijective _ _)).symm⟩

end TopologyByExample.BlowUp.Around.Sum
