/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolution
public import TopologyByExample.Theorems.MetrizableLifts
public import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.TietzeExtension

/-!
# Relative lifting for the rays of a finite poset

Given a map to the poset and prescribed lifts on a closed subset, extend
the height on each ray separately. Prescribe zero at points over strictly
lower labels. A nonnegative Tietze extension plus a function vanishing
precisely on the prescribed set gives the required height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
  {Z : Type*} [TopologicalSpace Z] [PerfectlyNormalSpace Z]

/-- A nonnegative continuous function on a closed set extends to a function
strictly positive off that set. -/
theorem exists_extension_pos {A : Set Z} (ha : IsClosed A) {v : Z → ℝ}
    (hv : ContinuousOn v A) (hn : ∀ z ∈ A, 0 ≤ v z) :
    ∃ u : Z → ℝ, Continuous u ∧ EqOn u v A ∧ ∀ z ∉ A, 0 < u z := by
  obtain ⟨w, hw⟩ := ContinuousMap.exists_restrict_eq ha ⟨_, hv.domRestrict⟩
  obtain ⟨d, hd, hdn⟩ :=
    perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp ‹PerfectlyNormalSpace Z› A ha
  refine ⟨fun z ↦ |w z| + d z, w.continuous.abs.add d.continuous, ?_, ?_⟩
  · intro z hz
    have hw' : w z = v z := DFunLike.congr_fun hw ⟨z, hz⟩
    have hd' : d z = 0 := show z ∈ d ⁻¹' {0} from hd ▸ hz
    change |w z| + d z = v z
    rw [hw', abs_of_nonneg (hn z hz), hd', add_zero]
  intro z hz
  have hd' : d z ≠ 0 := fun he ↦ hz (hd.symm ▸ (show z ∈ d ⁻¹' {0} from he))
  exact add_pos_of_nonneg_of_pos (abs_nonneg _) ((hdn z).1.lt_of_ne hd'.symm)

private theorem lift_coord {A : Set Z} (ha : IsClosed A) {g : Z → P} (hg : Continuous g)
    {v : Z → Space P} (hv : ContinuousOn v A) (he : ∀ z ∈ A, (v z).label = g z) (q : P) :
    ∃ u : Z → ℝ, Continuous u ∧ (∀ z ∈ A, g z = q → u z = (v z).height) ∧
      (∀ z, g z < q → u z = 0) ∧ ∀ z, g z = q → 0 < u z := by
  classical
  let B := A ∩ g ⁻¹' Iic q
  let D := g ⁻¹' Iio q
  have hb : IsClosed B := ha.inter
    ((Topology.IsUpperSet.isClosed_iff_isLower.mpr (IsLowerSet.Iic q)).preimage hg)
  have hd : IsClosed D :=
    (Topology.IsUpperSet.isClosed_iff_isLower.mpr (IsLowerSet.Iio q)).preimage hg
  let w (z : Z) := if g z = q then (v z).height else 0
  have hwB : ContinuousOn w B := by
    have hm : MapsTo v B {x : Space P | x.label ≤ q} := by
      intro z hz
      change (v z).label ≤ q
      rw [he z hz.1]
      exact hz.2
    refine ((continuousOn_coord q).comp (hv.mono inter_subset_left) hm).congr ?_
    intro z hz
    simp [w, coord, he z hz.1]
  have hwD : ContinuousOn w D := by
    refine (continuousOn_const (c := (0 : ℝ))).congr ?_
    intro z hz
    simp [w, (show g z < q from hz).ne]
  have hn (z : Z) (_ : z ∈ B ∪ D) : 0 ≤ w z := by
    unfold w
    split
    · exact (v z).pos.le
    exact le_rfl
  obtain ⟨u, hu, huw, hp⟩ := exists_extension_pos (hb.union hd)
    (hwB.union_of_isClosed hwD hb hd) hn
  have huA (z : Z) (hz : z ∈ A) (hzq : g z = q) : u z = (v z).height := by
    rw [huw (show z ∈ B ∪ D from .inl ⟨hz, hzq.le⟩)]
    simp [w, hzq]
  refine ⟨u, hu, huA, ?_, ?_⟩
  · intro z hz
    rw [huw (show z ∈ B ∪ D from .inr hz)]
    simp [w, hz.ne]
  intro z hz
  by_cases h : z ∈ A
  · rw [huA z h hz]
    exact (v z).pos
  exact hp z fun h' ↦ h'.elim (fun hb ↦ h hb.1) (fun hd ↦ hz.not_lt hd)

/-- The ray projection of a finite poset lifts every map from a perfectly
normal space, with an arbitrary prescribed lift on a closed subset. -/
theorem relative_lift [Finite P] {A : Set Z} (ha : IsClosed A) {g : Z → P} (hg : Continuous g)
    {v : Z → Space P} (hv : ContinuousOn v A) (he : ∀ z ∈ A, (v z).label = g z) :
    ∃ u : Z → Space P, Continuous u ∧ (∀ z, (u z).label = g z) ∧ EqOn u v A := by
  choose w hw hwA hwD hp using lift_coord ha hg hv he
  let u (z : Z) : Space P := ⟨g z, w (g z) z, hp _ z rfl⟩
  refine ⟨u, continuous_of_heights u hg ?_, fun _ ↦ rfl, ?_⟩
  · intro q
    refine ⟨w q, hw q, ?_⟩
    intro z hz
    rcases eq_or_lt_of_le (show g z ≤ q from hz) with rfl | hlt
    · simp [u, coord]
    simpa [u, coord, hlt.ne] using hwD q z hlt
  intro z hz
  exact Space.ext (he z hz).symm (hwA (g z) z hz rfl)

/-- The map taking a point to the label of its ray. -/
def projection : C(Space P, P) := ⟨label, continuous_label⟩

/-- Metrizable pairs satisfy relative lifting for the ray projection. -/
theorem lifts [Finite P] : LiftsMetrizablePairs (projection (P := P)) := by
  intro Z _ _ A ha g hg v hv he
  exact relative_lift ha hg hv he

/-- The ray projection induces an isomorphism of fundamental groups. -/
noncomputable def fundamentalGroupEquiv [Finite P] (x : Space P) :
    FundamentalGroup (Space P) x ≃* FundamentalGroup P x.label :=
  lifts.fundamentalGroupEquiv x

/-- Path preconnectedness of a finite ordered space passes to its rays. -/
theorem pathPreconnectedSpace [Finite P] [PathPreconnectedSpace P] :
    PathPreconnectedSpace (Space P) :=
  LiftsMetrizablePairs.pathPreconnectedSpace (lifts (P := P))

end TopologyByExample.RayResolution
