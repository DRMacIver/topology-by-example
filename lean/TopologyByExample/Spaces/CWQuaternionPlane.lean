/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWQuaternionLine
public import TopologyByExample.Theorems.RankOneHomologyCover
public import TopologyByExample.Theorems.LefschetzParity
public import TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Cell structure and homology of the quaternionic projective plane

The quaternionic projective plane has one cell in dimensions zero, four
and eight. The proofs of the cell attachment lemmas generalize arguments
for the complex projective plane written by Codex working under the
direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open CWComplexes CWManifolds

namespace CWComplexes.CellAttach

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y}

/-- Attaching a cell to a sphere of lower dimension gives a CW complex. -/
theorem cw_of_sphere {m n : ℕ} (a : CellAttach Y S n) (e : S ≃ₜ EuclSphere m)
    (hm : 1 ≤ m) (hmn : m < n) : CWComplexSpace Y := by
  let : CWComplex (univ : Set (EuclSphere m)) := euclSphereCWComplex m hm
  let f : EuclSphere m → Y := Subtype.val ∘ e.symm
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.symm.isEmbedding
  have hs : range f = S := by
    rw [show f = Subtype.val ∘ e.symm from rfl, range_comp, e.symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  have : Nonempty (EuclSphere m) := ⟨euclSphereSouthPole m⟩
  apply ComplexPlane.extend_cw a hf hs
  · intro k
    exact inferInstanceAs (Finite (PLift (k = 0 ∨ k = m)))
  · intro k i
    have h : k = 0 ∨ k = m := (show PLift (k = 0 ∨ k = m) from i).down
    omega

/-- Simple connectivity is preserved by attaching one cell of dimension
at least two. -/
theorem simplyConnected {n : ℕ} (a : CellAttach Y S (n + 2)) [SimplyConnectedSpace S] :
    SimplyConnectedSpace Y := by
  let U : Set Y := {a.center}ᶜ
  let V : Set Y := Sᶜ
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x = a.center
    · exact Or.inr (hx.symm ▸ a.center_mem_compl)
    · exact Or.inl hx
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set Y) (EuclSphere (n + 1)) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere (n + 1)).trans
        (piSphereHomeomorphEuclSphere (n + 1)).toHomotopyEquiv)
  have := euclSphere_pathConnected n
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : SimplyConnectedSpace U :=
    a.puncturedHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance
  have : ContractibleSpace V := a.openCell_contractible
  have : SimplyConnectedSpace V := contractible_simplyConnected
  exact simplyConnected_of_open_simplyConnected_cover isClosed_singleton.isOpen_compl
    a.isClosed_A.isOpen_compl hc

end CWComplexes.CellAttach

namespace QuaternionPlane

attribute [local instance] plane_t2 plane_compact

/-- The projective plane has a CW structure with one cell each in dimensions
zero, four and eight. -/
theorem cw : CWComplexSpace Plane := a.cw_of_sphere line (by decide) (by decide)

/-- Attaching the eight-cell to a four-sphere preserves simple connectivity. -/
theorem simple : SimplyConnectedSpace Plane := by
  have : SimplyConnectedSpace A :=
    line.toHomotopyEquiv.simplyConnectedSpace_iff.mpr (euclSphere_simplyConnected 2)
  exact a.simplyConnected

attribute [local instance] simple cw

theorem nonempty : Nonempty Plane := inferInstance

theorem connected : PreconnectedSpace Plane := inferInstance

/-- The hyperplane in the quaternionic projective plane is a four-sphere. -/
theorem line_sphere : Nonempty (A ≃ₜ EuclSphere 4) := ⟨line⟩

/-- Positive singular homology is freely generated in degrees four and eight. -/
theorem homology (R : Type) [CommRing R] : RankOneHomology R Plane {8, 4} :=
  RankOneHomology.attach a
    ((RankOneHomology.sphere R (by decide : 0 < 4)).of_homotopyEquiv line.toHomotopyEquiv)
    (by decide) (by decide)

theorem free : TorsionFreeHomologySpace Plane := (homology ℤ).torsionFree

theorem euler (K : Type) [Field K] : HasEulerOver K Plane 3 := by
  have h := (homology K).euler
  norm_num [Finset.sum_insert] at h
  exact h

theorem nonzero : ¬EulerCharacteristicZeroSpace Plane :=
  fun h ↦ (by decide : (3 : ℤ) ≠ 0) ((HasEulerOver.zero_iff (euler ℚ)).mp h)

/-- A nonzero fourth homology class survives with rational coefficients. -/
theorem notRationallyAcyclic : ¬RationallyAcyclicSpace Plane := by
  intro h
  have := h.vanish 4 (by decide)
  have : Subsingleton ℚ :=
    ((homology ℚ).generator 4 (by decide)).some.surjective.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)

/-- Every homeomorphism of the quaternionic projective plane has a fixed point. -/
theorem fixedHomeomorphism : HomeomorphismFixedPointProperty Plane :=
  homeomorphismFixedPoint_of_odd_euler (euler ℚ) (by decide) (homology ℚ).rank_le

end QuaternionPlane

end TopologyByExample
