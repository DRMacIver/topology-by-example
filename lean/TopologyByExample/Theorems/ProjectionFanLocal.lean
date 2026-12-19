/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFan
import all TopologyByExample.Theorems.ProjectionTagTopology
import Mathlib.Topology.Homotopy.Contractible

/-!
# Contracting stars of pointed spaces

A contraction fixing the root extends to the star if it preserves the
marked part at every time. At the centre, compactness of the time
interval gives a single neighbourhood working for every arm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X]

private def action (H : Tag.Contraction o) (t : I) : Space F P o → Space F P o
  | hub => hub
  | pt i y => arm i (H (t, y.val))

private theorem act_arm (H : Tag.Contraction o) (t : I) (i : ι) (y : X) :
    action H t (arm i y : Space F P o) = arm i (H (t, y)) := by
  by_cases h : y = o
  · subst y
    rw [arm_root, show H (t, o) = o from H.eq_snd t rfl, arm_root]
    rfl
  rw [arm_ne _ h]
  rfl

private theorem tube (H : Tag.Contraction o) {U : Set X} (hu : IsOpen U) :
    IsOpen {y | ∀ t, H (t, y) ∈ U} := by
  have he : {y | ∀ t, H (t, y) ∈ U} = (Prod.snd '' (H ⁻¹' U)ᶜ)ᶜ := by
    ext y
    simp
  rw [he]
  exact (isClosedMap_snd_of_compactSpace _ (hu.preimage H.continuous).isClosed_compl).isOpen_compl

private theorem at_hub (H : Tag.Contraction o) (hp : ∀ t, MapsTo (fun y ↦ H (t, y)) P P)
    {U : Set (Space F P o)} (hu : IsOpen U) (hh : hub ∈ U) :
    IsOpen {z : Space F P o | ∀ t, action H t z ∈ U} := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ?_⟩
  · simpa only [preimage_ofPred_eq, act_arm, mem_preimage] using tube H (hu.1 i)
  obtain ⟨⟨V, hv, hV⟩, he⟩ := hu.2 hh
  obtain ⟨W, hw, ho, hW⟩ := mem_nhds_iff.mp hv
  refine ⟨⟨_, (tube H ho).mem_nhds (show ∀ t, H (t, o) ∈ W from fun t ↦ ?_),
    fun i y hy t ↦ ?_⟩, he.mono fun i hi y hy t ↦ ?_⟩
  · rw [show H (t, o) = o from H.eq_snd t rfl]
    exact hW
  · rw [act_arm]
    exact hV i (hw (hy t))
  rw [act_arm]
  exact hi (hp t hy)

variable [T1Space X]

private theorem continuous_action (hF : F ≤ cofinite)
    (H : Tag.Contraction o) (hp : ∀ t, MapsTo (fun y ↦ H (t, y)) P P) :
    Continuous (fun z : I × Space F P o ↦ action H z.1 z.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, _ | ⟨i, y⟩⟩
  · refine tendsto_nhds.mpr fun U hu hh ↦ ?_
    have hh' : hub ∈ U := hh
    filter_upwards [continuous_snd.continuousAt (x := (t, (hub : Space F P o)))
      ((at_hub H hp hu hh').mem_nhds (show ∀ u, action H u hub ∈ U from fun _ ↦ hh'))]
      with z hz
    exact hz z.1
  have hi : Continuous (fun z : I × Space F P o ↦
      (arm i (H (z.1, retract i z.2)) : Space F P o)) :=
    (continuous_arm _).comp (H.continuous.comp
      (continuous_fst.prodMk ((continuous_retract hF i).comp continuous_snd)))
  refine hi.continuousAt.congr ?_
  have ho : IsOpen ((arm i : X → Space F P o) '' {o}ᶜ) :=
    open_arm i isClosed_singleton.isOpen_compl (by simp)
  filter_upwards [continuous_snd.continuousAt (x := (t, (pt i y : Space F P o)))
    (ho.mem_nhds ⟨y, y.prop, arm_ne i y.prop⟩)] with z hz
  obtain ⟨a, ha, he⟩ := hz
  change _ = z.2 at he
  simp only [← he, retract_arm, act_arm]

/-- Lift the stationary contraction from one arm to the entire star. -/
def contraction (hF : F ≤ cofinite) (H : Tag.Contraction o)
    (hp : ∀ t, MapsTo (fun y ↦ H (t, y)) P P) : Tag.Contraction (hub : Space F P o) where
  toFun z := action H z.1 z.2
  continuous_toFun := continuous_action hF H hp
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


omit [T1Space X] in
/-- The arms are joined through the hub. -/
theorem connected [PathConnectedSpace X] : PathConnectedSpace (Space F P o) := by
  have step (z : Space F P o) : Joined hub z := by
    cases z with
    | hub => exact Joined.refl _
    | pt i y =>
      simpa only [arm_root, arm_ne _ y.prop] using
        (PathConnectedSpace.joined o y.val).map (continuous_arm (F := F) (P := P) (o := o) i)
  exact ⟨⟨hub⟩, fun a b ↦ (step a).symm.trans (step b)⟩

omit [T1Space X] in
/-- Path components of open sets are open even at the hub. -/
theorem locallyPathConnected [LocallyPathConnectedSpace X] (hp : IsPathConnected P)
    (ho : o ∈ P) : LocallyPathConnectedSpace (Space F P o) := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  have step (i : ι) {V : Set X} {a b : X} (hv : MapsTo (arm i) V U)
      (h : JoinedIn V a b) : JoinedIn U (arm i a) (arm i b) :=
    (h.map (continuous_arm i).continuousOn).mono (image_subset_iff.mpr hv)
  constructor
  · intro i
    refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
    have ha' : JoinedIn U x (arm i a) := ha
    exact mem_of_superset (pathComponentIn_mem_nhds ((hu.1 i).mem_nhds ha'.target_mem))
      fun _ h ↦ ha'.trans (step i (fun _ hh ↦ hh) h)
  intro hh
  have hx : JoinedIn U x hub := hh
  obtain ⟨⟨V, hv, hV⟩, he⟩ := hu.2 hx.target_mem
  refine ⟨⟨_, pathComponentIn_mem_nhds hv, fun i y hy ↦ ?_⟩, he.mono fun i hi y hy ↦ ?_⟩
  · exact hx.trans (by simpa only [arm_root] using step i (hV i) hy)
  exact hx.trans (by simpa only [arm_root] using step i hi (hp.joinedIn o ho y hy))

/-- A nonempty open set meets the punctured part of some arm. -/
theorem baire [ConnectedSpace X] [Nontrivial X] [Nonempty ι] [BaireSpace X] :
    BaireSpace (Space F P o) := by
  refine ⟨fun V hv hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨z, hz⟩
  obtain ⟨i, y, rfl⟩ := covered z
  exact Tag.hits (continuous_arm i) o (dense_compl_singleton o)
    (fun _ ↦ open_arm i) hv hd hu hz


/-- The neighbourhood filter at an ordinary point comes from its arm. -/
theorem nhds_pt (i : ι) (y : {y : X // y ≠ o}) :
    𝓝 (pt i y : Space F P o) = map (arm i) (𝓝 y.val) := by
  refine le_antisymm ?_ ?_
  · intro U hu
    obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (mem_map.mp hu)
    exact mem_of_superset ((open_arm (F := F) (P := P) (o := o) i
      (ho.sdiff isClosed_singleton) (by simp)).mem_nhds ⟨y, ⟨hm, y.prop⟩, arm_ne i y.prop⟩)
      (image_subset_iff.mpr (sdiff_subset.trans hv))
  change Tendsto (arm i) (𝓝 y.val) (𝓝 (pt i y : Space F P o))
  simpa only [arm_ne i y.prop] using (continuous_arm (F := F) (P := P)
    (o := o) i).tendsto y.val

omit [T1Space X] in
/-- The uniform star has the common neighbourhood filter at the hub. -/
theorem uniform_nhds :
    𝓝 (hub : Space (⊥ : Filter ι) P o) = comap fold (𝓝 o) := by
  refine le_antisymm (tendsto_iff_comap.mp ?_) ?_
  · refine tendsto_nhds.mpr fun U hu ho ↦ ?_
    have h : IsOpen ((fold : Space (⊥ : Filter ι) P o → X) ⁻¹' U) := by
      refine ⟨fun i ↦ ?_, fun _ ↦ ⟨⟨U, hu.mem_nhds ho, fun i y hy ↦ ?_⟩, trivial⟩⟩
      · simp only [preimage_preimage, fold_arm, preimage_id']
        exact hu
      rwa [mem_preimage, fold_arm]
    exact h.mem_nhds ho
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨T, ht, he⟩ := (ho.2 hm).1
  refine mem_comap.mpr ⟨T, ht, ?_⟩
  rintro (_ | ⟨i, y⟩) hy
  · exact hv hm
  exact hv (by simpa only [arm_ne i y.prop] using he i (show y.val ∈ T from hy))

/-- Uniform stars of first-countable spaces are first countable. -/
theorem firstCountable [FirstCountableTopology X] :
    FirstCountableTopology (Space (⊥ : Filter ι) P o) := by
  constructor
  rintro (_ | ⟨i, y⟩)
  · rw [uniform_nhds]
    infer_instance
  rw [nhds_pt]
  infer_instance

end TopologyByExample.IndependentProjection.Fan
