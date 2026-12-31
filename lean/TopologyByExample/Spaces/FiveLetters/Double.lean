/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Boundary
public import TopologyByExample.Spaces.Octagon.Pages

/-!
# The five-sheeted covering of the double

The common surface covering joins the two covered spines by cylinders.
At the first graph vertex the five lifts give a preferred labelling,
hence a monodromy representation on the five letters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge

/-- Initial ends of the two lifted page cylinders. -/
def common : C((Σ _ : Bool, Face), Face) := collect fun _ ↦ .id _

/-- Projection on each of the two page cylinders. -/
def both : C((Σ _ : Bool, Face), (Σ _ : Bool, Surface)) := family fun _ ↦ surfaceProj

theorem common_lifts : Lifts common (collect (walls Bool)) surfaceProj both where
  square _ := rfl
  lift z u h := ⟨⟨u.1, z⟩, rfl, congrArg (Sigma.mk u.1) h⟩
  unique := by
    rintro ⟨i, z⟩ ⟨j, w⟩ h h'
    obtain rfl : i = j := congrArg Sigma.fst h'
    exact congrArg (Sigma.mk i) h

theorem both_lifts : Lifts (family lifted) (family attaching) (family frameProj) both where
  square := by
    rintro ⟨i, z⟩
    exact congrArg (Sigma.mk i) (lifted_square i z)
  lift := by
    rintro ⟨i, z⟩ ⟨j, w⟩ h
    obtain rfl : i = j := congrArg Sigma.fst h
    rw [family_apply, family_apply] at h
    obtain ⟨a, ha, hb⟩ := (lifted_lifts i).lift z w (sigma_mk_injective h)
    exact ⟨⟨i, a⟩, congrArg (Sigma.mk i) ha, congrArg (Sigma.mk i) hb⟩
  unique := by
    rintro ⟨i, z⟩ ⟨j, w⟩ h h'
    obtain rfl : i = j := congrArg Sigma.fst h
    rw [family_apply, family_apply] at h
    rw [both, family_apply, family_apply] at h'
    have h₁ := sigma_mk_injective h
    have h₂ := sigma_mk_injective h'
    exact congrArg (Sigma.mk i) ((lifted_lifts i).unique z w h₁ h₂)

/-- The cover of the double formed from the lifted attaching maps. -/
abbrev House := Bridge common (family lifted)

/-- Projection to the double. -/
def houseProj : C(House, Double) :=
  Bridge.map surfaceProj (family frameProj) both common_lifts.square both_lifts.square

set_option synthInstance.maxSize 2048 in
theorem house_covering : IsCoveringMap houseProj := by
  apply map_covering common_lifts both_lifts surface_covering.isLocalHomeomorph
  · exact local_collect fun i ↦ IsOpenEmbedding.sigmaMk.isLocalHomeomorph.comp
      (frame_covering i).isLocalHomeomorph
  exact (local_collect (f := fun i : Bool ↦ (summand (fun _ ↦ Surface) i).comp surfaceProj)
    fun _ ↦ IsOpenEmbedding.sigmaMk.isLocalHomeomorph.comp
      surface_covering.isLocalHomeomorph).isOpenMap

/-- The first vertex in the first graph of the surface. -/
def polePoint : Surface := left (left ())

/-- Basepoint of the double. -/
def origin : Double := left polePoint

/-- The lifted basepoint on a given sheet. -/
def above (s : Letter) : houseProj ⁻¹' {origin} := ⟨left (left ⟨s, left ()⟩), rfl⟩

theorem above_bijective : Bijective above := by
  constructor
  · intro s t h
    have he := left.inj (congrArg Subtype.val h)
    exact congrArg Sigma.fst (left.inj he)
  rintro ⟨z, hz⟩
  change houseProj z = left polePoint at hz
  cases z with
  | left x =>
    obtain ⟨s, rfl⟩ := surface_left x (left ()) (left.inj hz)
    exact ⟨s, rfl⟩
  | right y => cases hz
  | mid t a => rw [houseProj, map_mid] at hz; cases hz

/-- Identification of the fibre with the five letters. -/
def sheets : Letter ≃ (houseProj ⁻¹' {origin}) := Equiv.ofBijective above above_bijective

/-- Monodromy of the five-sheeted covering of the double. -/
def representation : FundamentalGroup Double origin →* Perm Letter :=
  sheets.symm.permCongrHom.toMonoidHom.comp (house_covering.monodromyPerm origin)

theorem representation_apply (g : FundamentalGroup Double origin) (s : Letter) :
    above (representation g s) = house_covering.monodromy g.toPath (above s) :=
  sheets.apply_symm_apply _

end TopologyByExample.FiveLetters
