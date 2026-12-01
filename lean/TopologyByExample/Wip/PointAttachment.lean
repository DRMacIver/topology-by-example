/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Attaching an open point above a specified point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Attach one open point to `X`, specializing to `p`. -/
def PointAttachment {X : Type*} (p : X) :=
  {z : X × Prop // z.2 → z.1 = p}

namespace PointAttachment
variable {X : Type*} [TopologicalSpace X] (p : X)

instance : TopologicalSpace (PointAttachment p) := inferInstanceAs (TopologicalSpace
  {z : X × Prop // z.2 → z.1 = p})

/-- The original copy of the space. -/
def base (x : X) : PointAttachment p := ⟨(x, False), False.elim⟩

/-- The attached point. -/
def point : PointAttachment p := ⟨(p, True), fun _ ↦ rfl⟩

/-- Collapse the new point to its attachment point. -/
def retract (z : PointAttachment p) : X := z.val.1

/-- The two-point fibre over the attachment point. -/
def fibre (b : Prop) : PointAttachment p := ⟨(p, b), fun _ ↦ rfl⟩

/-- The original inclusion is continuous. -/
theorem continuous_base : Continuous (base p) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The collapse map is continuous. -/
theorem continuous_retract : Continuous (retract p) :=
  continuous_fst.comp continuous_subtypeVal

/-- The fibre inclusion is continuous. -/
theorem continuous_fibre : Continuous (fibre p) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

omit [TopologicalSpace X] in
/-- Every point is old or is the attached point. -/
theorem eq_base_or_point (z : PointAttachment p) :
    (∃ x, z = base p x) ∨ z = point p := by
  rcases Classical.propComplete z.val.2 with h | h
  · right
    apply Subtype.ext
    exact Prod.ext (z.property (h.mpr trivial)) h
  · left
    exact ⟨z.val.1, Subtype.ext (Prod.ext rfl h)⟩

/-- The new point specializes to the old attachment point. -/
theorem point_specializes_base : point p ⤳ base p p := by
  apply (subtype_specializes_iff _ _).mpr
  exact specializes_rfl.prod (Sierpinski.true_specializes False)

/-- The attachment is never T₁. -/
theorem not_t1Space : ¬ T1Space (PointAttachment p) := by
  intro _
  have h := (point_specializes_base p).eq
  have := congrArg (fun z : PointAttachment p ↦ z.val.2) h
  exact true_ne_false this

/-- Attaching this point preserves connectedness. -/
instance [PreconnectedSpace X] : PreconnectedSpace (PointAttachment p) where
  isPreconnected_univ := by
    let : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
    have hc := (isPreconnected_range (continuous_base p)).union (base p p)
      (mem_range_self p) (show base p p ∈ range (fibre p) from ⟨False, rfl⟩)
      (isPreconnected_range (continuous_fibre p))
    have he : range (base p) ∪ range (fibre p) = univ := by
      apply eq_univ_of_forall
      intro z
      rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
      · exact Or.inl (mem_range_self x)
      · exact Or.inr ⟨True, rfl⟩
    rwa [he] at hc

omit [TopologicalSpace X] in
/-- The collapse map is onto. -/
theorem retract_surjective : Function.Surjective (retract p) :=
  fun x ↦ ⟨base p x, rfl⟩

/-- Strong connectedness of the attachment would imply it for the base. -/
theorem stronglyConnectedSpace_base [StronglyConnectedSpace (PointAttachment p)] :
    StronglyConnectedSpace X :=
  stronglyConnectedSpace_of_surjective (retract_surjective p) (continuous_retract p)

/-- Path connectedness of the attachment would imply it for the base. -/
theorem pathPreconnectedSpace_base [PathPreconnectedSpace (PointAttachment p)] :
    PathPreconnectedSpace X :=
  pathPreconnectedSpace_of_surjective (retract_surjective p) (continuous_retract p)

/-- The added point is open. -/
theorem isOpen_point : IsOpen ({point p} : Set (PointAttachment p)) := by
  have he : ({point p} : Set (PointAttachment p)) =
      (fun z : PointAttachment p ↦ z.val.2) ⁻¹' {True} := by
    ext z
    change z = point p ↔ z.val.2 = True
    constructor
    · rintro rfl
      rfl
    · intro h
      exact Subtype.ext (Prod.ext (z.property (h.mpr trivial)) h)
  rw [he]
  exact isOpen_singleton_true.preimage (continuous_snd.comp continuous_subtypeVal)

/-- A dispersion point remains a dispersion point after the attachment. -/
theorem isTotallyDisconnected_compl_base [T1Space X]
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    IsTotallyDisconnected ({base p p}ᶜ : Set (PointAttachment p)) := by
  intro s hs hc
  let v : Set (PointAttachment p) := retract p ⁻¹' ({p}ᶜ : Set X)
  have hv : IsOpen v := isClosed_singleton.isOpen_compl.preimage (continuous_retract p)
  have hd : Disjoint ({point p} : Set (PointAttachment p)) v := by
    rw [Set.disjoint_singleton_left]
    change ¬ p ≠ p
    exact not_not_intro rfl
  have hcov : s ⊆ {point p} ∪ v := by
    intro z hz
    rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · right
      change x ≠ p
      intro h
      subst x
      exact hs hz rfl
    · exact Or.inl rfl
  by_cases hn : point p ∈ s
  · have h := hc.subset_left_of_subset_union (isOpen_point p) hv hd hcov
      ⟨point p, hn, rfl⟩
    intro a ha b hb
    exact (show a = point p from h ha).trans (show b = point p from h hb).symm
  · have himg : retract p '' s ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩
      exact (hcov hz).resolve_left (fun h ↦ hn (h ▸ hz))
    have hsub := hp _ himg (hc.image _ (continuous_retract p).continuousOn)
    intro a ha b hb
    have hab := hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    rcases eq_base_or_point p a with ⟨x, rfl⟩ | rfl
    · rcases eq_base_or_point p b with ⟨y, rfl⟩ | rfl
      · exact congrArg (base p) hab
      · exact (hn hb).elim
    · exact (hn ha).elim

/-- The old dispersion point witnesses dispersion in the attachment. -/
theorem hasDispersionPoint [T1Space X] [PreconnectedSpace X]
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    HasDispersionPoint (PointAttachment p) where
  exists_point := ⟨base p p, isTotallyDisconnected_compl_base p hp⟩

end PointAttachment
end TopologyByExample
