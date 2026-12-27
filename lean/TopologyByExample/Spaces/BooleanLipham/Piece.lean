/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Sections

/-!
# Persistence of crossings in nearby sections

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

variable {L R : Set (X × Y)} {U : Set X} {V : Set Y} {x : X} {y : Y}

theorem seam_nonempty [PreconnectedSpace X] (hl : IsOpen L) (hr : IsOpen R)
    (hg : Dense (good L R)) {a b : X} (ha : (a, y) ∈ L) (hb : (b, y) ∈ R) :
    (seam L R).Nonempty := by
  obtain ⟨z, hz, ha', hb'⟩ := hg.exists_mem_open
    ((open_parameter hl a).inter (open_parameter hr b)) ⟨y, ha, hb⟩
  obtain ⟨c, _, hc⟩ := between hz isPreconnected_univ
    ⟨a, mem_univ _, subset_closure ha'⟩ ⟨b, mem_univ _, subset_closure hb'⟩
  exact ⟨_, hc⟩

/-- Every open part of the section boundary contains a point where the two
closures already meet in one good section. -/
theorem rectangle {W : Set ↥(closure (seam L R))} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ (x : X) (y : Y) (U : Set X) (V : Set Y), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      (x, y) ∈ seam L R ∧ ∀ p : ↥(closure (seam L R)), p.val ∈ U ×ˢ V → p ∈ W := by
  obtain ⟨A, hA, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨p, hp⟩ := hn
  obtain ⟨⟨x, y⟩, hx, hy⟩ := mem_closure_iff.mp p.property _ hA hp
  obtain ⟨U,V,hu,hx',hv,hy',hh⟩ := mem_nhds_prod_iff'.mp (hA.mem_nhds hx)
  exact ⟨x,y,U,V,hu,hv,hx',hy',hy,fun _ h ↦ hh h⟩

/-- The projection of the boundary to the parameters is somewhere dense
on every relatively open set. -/
theorem projection [LocallyConnectedSpace X] (hl : IsOpen L) (hr : IsOpen R)
    (hg : Dense (good L R)) {W : Set ↥(closure (seam L R))} (ho : IsOpen W) (hn : W.Nonempty)
    (A : Set Y) (ha : IsOpen A) (hd : Dense A) :
    ∃ p ∈ W, p.val.2 ∈ A := by
  obtain ⟨x,y,U,V,hu,hv,hx,hy,hs,hw⟩ := rectangle ho hn
  obtain ⟨D, hdU, hdO, hxD, hdC⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹_› x U (hu.mem_nhds hx)
  obtain ⟨a, haD, ha'⟩ := mem_closure_iff.mp hs.2.1 _ hdO hxD
  obtain ⟨b, hbD, hb'⟩ := mem_closure_iff.mp hs.2.2 _ hdO hxD
  have h := hv.inter ((open_parameter hl a).inter (open_parameter hr b))
  obtain ⟨w, hw', hy'⟩ := hd.exists_mem_open h ⟨y,hy,ha',hb'⟩
  obtain ⟨z, hz, hzA, hzV, haz, hbz⟩ := hg.exists_mem_open (ha.inter h) ⟨w,hw',hy'⟩
  obtain ⟨c, hc, hc'⟩ := between hz hdC.isPreconnected
    ⟨a, haD, subset_closure haz⟩ ⟨b, hbD, subset_closure hbz⟩
  exact ⟨⟨(c, z), subset_closure hc'⟩, hw _ ⟨hdU hc, hzV⟩, hzA⟩

end TopologyByExample.BooleanLipham
