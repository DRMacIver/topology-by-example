/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinBouquet
public import TopologyByExample.Theorems.ProjectionBookAttach
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# The cone over the shrinking bouquet

The marked point is on the base. Away from the apex the direction
in the bouquet is continuous, and radial scaling is continuous on
the entire cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open Book CWComplexes CWManifolds PolishSpaces

/-- Collapse the zero end of the cylinder over the bouquet. -/
abbrev Cone := Attach (ContinuousMap.const (E × I) (PUnit.unit : PUnit.{1})) {p | p.2 = 0}

/-- The tip of the cone. -/
def tip : Cone := .old PUnit.unit

/-- Radial parametrisation, with the base at radius one. -/
def ray (z : E) (r : I) : Cone := Attach.join _ _ (z, r)

/-- The base point where the two cones will meet. -/
def root : Cone := ray o 1

theorem ray_zero (z : E) : ray z 0 = tip := Attach.seam _ _ rfl

theorem continuous_ray : Continuous (fun p : E × I ↦ ray p.1 p.2) :=
  Attach.continuous_join _ _

instance : T2Space Cone := Attach.t2 _ _ (isClosed_eq continuous_snd continuous_const)

theorem locallyPathConnected_cone : LocallyPathConnectedSpace Cone := by
  have := unitInterval_cwComplexSpace
  have := cw_locallyPathConnected (X := I)
  infer_instance

/-- The radius on the cone. -/
def radius : C(Cone, I) := ⟨Attach.paste (fun _ ↦ 0) Prod.snd,
  Attach.continuous_paste (fun _ h ↦ h) continuous_const continuous_snd⟩

theorem radius_ray (z : E) (r : I) : radius (ray z r) = r :=
  Attach.paste_join (f := fun _ ↦ 0) (h := Prod.snd) (fun _ h ↦ h) (z, r)

theorem radius_root : radius root = 1 := radius_ray _ _

/-- The direction, with a default value at the apex. -/
def dir : Cone → E := Attach.paste (fun _ ↦ o) Prod.fst

theorem dir_ray (z : E) {r : I} (hr : r ≠ 0) : dir (ray z r) = z := by
  unfold ray
  rw [Attach.off _ _ (show (z, r) ∉ {p : E × I | p.2 = 0} from hr)]
  rfl

theorem dir_root : dir root = o := dir_ray _ one_ne_zero

theorem ray_dir (c : Cone) : ray (dir c) (radius c) = c := by
  revert c
  apply Attach.cases
  · exact fun _ ↦ ray_zero _
  · rintro ⟨z, r⟩
    change ray (dir (ray z r)) (radius (ray z r)) = ray z r
    rw [radius_ray]
    by_cases h : r = 0
    · rw [h, ray_zero, ray_zero]
    · rw [dir_ray z h]

theorem open_direction {U : Set E} (hu : IsOpen U) :
    IsOpen {c | radius c ≠ 0 ∧ dir c ∈ U} := by
  rw [(Attach.quotient _ _).isOpen_preimage.symm, isOpen_sum_iff]
  constructor
  · convert isOpen_empty using 1
    exact eq_empty_of_forall_notMem fun _ h ↦ h.1 rfl
  · convert (isOpen_ne_fun continuous_snd (continuous_const (y := (0 : I)))).inter
      (hu.preimage continuous_fst) using 1
    ext ⟨z, r⟩
    change (radius (ray z r) ≠ 0 ∧ dir (ray z r) ∈ U) ↔ (r ≠ 0 ∧ z ∈ U)
    rw [radius_ray]
    by_cases hr : r = 0
    · simp [hr]
    · rw [dir_ray z hr]

theorem continuous_dir {X : Type} [TopologicalSpace X] {f : X → Cone} (hf : Continuous f)
    (hp : ∀ x, radius (f x) ≠ 0) : Continuous (fun x ↦ dir (f x)) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  convert (open_direction hu).preimage hf using 1
  ext x
  exact ⟨fun h ↦ ⟨hp x, h⟩, fun h ↦ h.2⟩

/-- Scale the distance from the apex by a factor in the unit interval. -/
def scale (u : I) (c : Cone) : Cone := ray (dir c) (u * radius c)

theorem scale_ray (u : I) (e : E) (r : I) : scale u (ray e r) = ray e (u * r) := by
  rw [scale, radius_ray]
  by_cases h : r = 0
  · rw [h, mul_zero, ray_zero, ray_zero]
  · rw [dir_ray e h]

theorem continuous_scale : Continuous (fun p : I × Cone ↦ scale p.1 p.2) := by
  apply Attach.continuous_family (F := scale)
  · have h (p : I × PUnit.{1}) : scale p.1 (Attach.old p.2) = tip := by
      change scale p.1 tip = tip
      rw [← ray_zero o, scale_ray, mul_zero]
    simp only [h]
    exact continuous_const
  · change Continuous (fun p : I × E × I ↦ scale p.1 (ray p.2.1 p.2.2))
    simp only [scale_ray]
    exact continuous_ray.comp (continuous_snd.fst.prodMk
      (continuous_fst.mul continuous_snd.snd))

theorem countable_dim_cone : CountableDimensionalSpace Cone := by
  have := unitInterval_cwComplexSpace
  have := CWComplexes.countableDimensional (X := I)
  have : CountableDimensionalSpace (E × I) := prod_countableDimensional
  let D := {c : Cone | radius c ≠ 0}
  let j (x : D) := (dir x.val, radius x.val)
  have hj : IsEmbedding j := by
    refine IsEmbedding.of_comp
      ((continuous_dir continuous_subtypeVal (fun x : D ↦ x.prop)).prodMk
        (radius.continuous.comp continuous_subtypeVal)) continuous_ray ?_
    convert (IsEmbedding.subtypeVal : IsEmbedding (fun x : D ↦ x.val)) using 1
    exact funext fun x ↦ ray_dir x.val
  refine (countableDimensional_iff_of_extra_point
    (IsEmbedding.subtypeVal : IsEmbedding (fun x : D ↦ x.val)) tip ?_).mpr
      (countableDimensionalSpace_of_isEmbedding hj)
  intro c
  by_cases h : radius c = 0
  · exact Or.inl ((ray_dir c).symm.trans (by rw [h, ray_zero]))
  · exact Or.inr ⟨⟨c, h⟩, rfl⟩

end TopologyByExample.IndependentProjection.Twin
