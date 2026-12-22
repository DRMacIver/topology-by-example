/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology

/-!
# Contracting the star with bands

At every time, each point stays at the same height or comes within
its original height of the root. Thus all basic neighbourhoods of the
hub are invariant under the contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Bands

open Space

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X}

private def action (t : I) : Space a → Space a
  | hub => hub
  | pt i y => arm i ((a i).H (t, y.val))

private theorem invariant (t : I) {d : ℝ} (hd : 0 < d) (b : OmegaOne) (E : Set OmegaOne) :
    MapsTo (action t) (ball d b E : Set (Space a)) (ball d b E) := by
  rintro (_ | ⟨i, y⟩) hy
  · trivial
  refine (arm_ball hd _ _ _ _).mpr ?_
  rcases (show patch a d b E i y.val from hy) with hr | ⟨hh, hi, h⟩
  · exact .inl (((a i).rad _ _).trans_lt hr)
  rcases (a i).keep t y.val with he | he
  · exact .inr (by rw [he]; exact ⟨hh, hi, h⟩)
  exact .inl (he.trans_lt hh)

variable [CompactSpace X] [T1Space X]

private theorem continuous_action :
    Continuous (fun z : I × Space a ↦ action z.1 z.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, _ | ⟨i, y⟩⟩
  · refine tendsto_nhds.mpr fun U hu hh ↦ ?_
    obtain ⟨d, hd, b, E, he, hs⟩ := at_hub (hu.mem_nhds (show hub ∈ U from hh))
    filter_upwards [continuous_snd.continuousAt (x := (t, (hub : Space a)))
      ((ball_open hd b he).mem_nhds trivial)] with z hz
    exact hs (invariant z.1 hd b E hz)
  have hi : Continuous (fun z : I × Space a ↦
      (arm i ((a i).H (z.1, retract i z.2)) : Space a)) :=
    (continuous_arm _).comp ((a i).H.continuous.comp
      (continuous_fst.prodMk ((continuous_retract i).comp continuous_snd)))
  refine hi.continuousAt.congr ?_
  filter_upwards [continuous_snd.continuousAt (x := (t, (pt i y : Space a)))
    ((open_punctured_arm i).mem_nhds (mem_range_self y))] with z hz
  obtain ⟨w, hw⟩ := hz
  change pt i w = z.2 at hw
  simp [← hw, action, retract]

/-- Contract all the arms simultaneously, fixing the hub. -/
def contraction : Tag.Contraction (hub : Space a) where
  toFun z := action z.1 z.2
  continuous_toFun := continuous_action
  map_zero_left z := by
    cases z with
    | hub => rfl
    | pt i y => simp [action]
  map_one_left z := by
    cases z with
    | hub => rfl
    | pt i y => simp [action, arm_ne _ y.prop]
  prop' := by
    intro t z hz
    change z = hub at hz
    subst z
    rfl

theorem lpc [LocallyPathConnectedSpace X] : LocallyPathConnectedSpace (Space a) := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  constructor
  · intro i
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    have h : JoinedIn U x (arm i y) := hy
    refine mem_of_superset (pathComponentIn_mem_nhds ((hu.1 i).mem_nhds h.target_mem))
      fun z hz ↦ h.trans ?_
    have hj : JoinedIn (arm i ⁻¹' U) y z := hz
    exact (hj.map (continuous_arm i).continuousOn).mono (image_preimage_subset _ _)
  intro hh
  have hx : JoinedIn U x hub := hh
  obtain ⟨d, hd, b, E, he, hs⟩ := hu.2 hx.target_mem
  refine ⟨d, hd, b, E, he, ?_⟩
  intro z hz
  refine hx.trans ⟨⟨⟨fun t ↦ contraction (t, z), contraction.continuous.comp
    (continuous_id.prodMk continuous_const)⟩, ?_, ?_⟩, ?_⟩
  · simp
  · simp
  intro t
  exact hs (invariant t hd b E hz)

end TopologyByExample.IndependentProjection.Bands
