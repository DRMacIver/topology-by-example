/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Gluing
public import TopologyByExample.Theorems.ConeSquare.Relative
public import TopologyByExample.Theorems.ConeSquare.OrderFactor
import all TopologyByExample.Theorems.ConeSquare.OrderFactor

/-!
# Equivalence of directions with a common vertex

In the product of a cubical cone with the Hilbert cube, points positive
in a specified coordinate are equivalent by homeomorphisms fixing its
zero set. Split off that coordinate as the attached cylinder. Its base
times the Hilbert cube is another Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace Arm

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] {A : Set X}

omit [TopologicalSpace X] [T2Space X] [CompactSpace X] in
private theorem on_cylinder {z : Arm A × Q} (hz : z.1.val.2 ≠ 0) :
    ∃ w : I × A × Q, right A (w.2.1, w.1, w.2.2) = z ∧ w.1 ≠ 0 :=
  ⟨(z.1.val.2, ⟨z.1.val.1, z.1.property.resolve_left hz⟩, z.2), rfl, hz⟩

/-- Attached cylinders with a cube factor are homogeneous away from the
attaching face, even when the entire original space must be fixed. -/
theorem move_off_foot (ha : IsClosed A) (h : IsFactor A) {x y : Arm A × Q}
    (hx : x.1.val.2 ≠ 0) (hy : y.1.val.2 ≠ 0) :
    ∃ e : Arm A × Q ≃ₜ Arm A × Q, (∀ z, z.1.val.2 = 0 → e z = z) ∧ e x = y := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  let f := fun z : I × A × Q ↦ right A (z.2.1, z.1, z.2.2)
  have hf : Continuous f := (continuous_right A).comp
    (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
  have hi : Injective f := by
    intro z w he
    have he' := injective_right A he
    exact congrArg (fun u : A × I × Q ↦ (u.2.1, u.1, u.2.2)) he'
  have hc : Covers (left A) f := fun z ↦ (cover A z).imp_right fun ⟨u, hu⟩ ↦
    ⟨(u.2.1, u.1, u.2.2), hu⟩
  obtain ⟨u, hu, hu'⟩ := on_cylinder hx
  obtain ⟨w, hw, hw'⟩ := on_cylinder hy
  obtain ⟨d, hd, hm⟩ := IsCube.move_off_face h hu' hw'
  have he (a : X × Q) (b : I × A × Q) : left A a = f b → b.1 = 0 :=
    fun hab ↦ congrArg (fun z : Arm A × Q ↦ z.1.val.2) hab.symm
  have he' (b : I × A × Q) (hb : b.1 = 0) : d b = b :=
    (congrArg d (Prod.ext hb rfl : b = (0, b.2))).trans
      ((hd _).trans (Prod.ext hb.symm rfl))
  have ht (a b) : left A a = f b ↔ left A a = (f ∘ d) b := by
    constructor
    · intro hab
      rwa [comp_apply, he' b (he _ _ hab)]
    · intro hab
      have hh := d.injective (he' (d b) (he _ _ hab))
      exact hab.trans (congrArg f hh)
  have hc' : Covers (left A) (f ∘ d) := fun z ↦ (hc z).imp_right fun ⟨b, hb⟩ ↦
    ⟨d.symm b, (congrArg f (d.apply_symm_apply _)).trans hb⟩
  obtain ⟨e, hl, hr⟩ := glue (continuous_left A) (injective_left A) hf hi hc
    (continuous_left A) (injective_left A) (hf.comp d.continuous) (hi.comp d.injective) hc' ht
  refine ⟨e, fun z hz ↦ ?_, ?_⟩
  · have hz' : z = left A (z.1.val.1, z.2) := Prod.ext (Subtype.ext (Prod.ext rfl hz)) rfl
    exact (congrArg e hz').trans ((hl _).trans hz'.symm)
  · exact (congrArg e hu.symm).trans ((hr u).trans ((congrArg f hm).trans hw))

end Arm

namespace flags

variable {α : Type*} [PartialOrder α] [Finite α]

/-- In a cubical cone times the Hilbert cube one may move any point with
a given positive coordinate to any other such point, fixing the entire
zero set of that coordinate. -/
theorem move_positive (s : Set α) (a : α) (ha : a ∈ s) {x y : flags s × Q}
    (hx : x.1.val a ≠ 0) (hy : y.1.val a ≠ 0) :
    ∃ e : flags s × Q ≃ₜ flags s × Q, (∀ z, z.1.val a = 0 → e z = z) ∧ e x = y := by
  classical
  let t := s \ {a}
  have he : insert a t = s := insert_sdiff_singleton.trans (insert_eq_of_mem ha)
  have h : IsFactor (link a t) := (factor _).of_homeomorph (linkHomeomorph a t)
  let c := ((Homeomorph.setCongr (congrArg flags he.symm)).trans
    (peelHomeomorph (show a ∉ t from fun h' ↦ h'.2 rfl))).prodCongr (Homeomorph.refl Q)
  have hk (z : flags s × Q) : (c z).1.val.2 = z.1.val a := rfl
  obtain ⟨e, hf, hm⟩ := Arm.move_off_foot (link_closed a t) h
    (show (c x).1.val.2 ≠ 0 by rwa [hk]) (show (c y).1.val.2 ≠ 0 by rwa [hk])
  refine ⟨(c.trans e).trans c.symm, fun z hz ↦ ?_, c.symm_apply_eq.mpr hm⟩
  exact c.symm_apply_eq.mpr (hf _ ((hk z).trans hz))

end flags

end TopologyByExample.ConeSquare
