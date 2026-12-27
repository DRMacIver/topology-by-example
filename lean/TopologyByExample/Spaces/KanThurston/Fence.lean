/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Cylinder
public import TopologyByExample.Spaces.KanThurston.Primitive

/-!
# Appending a pair of comparable steps to a finite fence

The two new vertices are the midpoint and right endpoint of a double
cylinder with one-point domain. Contract first the new endpoint and
then the midpoint onto the old fence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset FinitePoset.DoubleCylinder

variable {J H G : Type} [PartialOrder J] [PartialOrder H] [Group G] (r : J)

/-- The fence obtained by adding a peak and a final vertex. -/
abbrev Peak := DoubleCylinder (OrderHom.const Unit r) (OrderHom.id : Unit →o Unit)

namespace Peak

/-- Inclusion of the part preceding the new peak. -/
abbrev incl : J →o Peak r := Cylinder.left _ _

/-- Forget the last two vertices. -/
def collapse : Peak r →o J :=
  Cylinder.desc _ _ OrderHom.id (OrderHom.const Unit r) (OrderHom.const Unit r)
    (fun _ ↦ le_rfl) (fun _ ↦ le_rfl)

/-- Map the new vertex to its peak. -/
def raise : Peak r →o Peak r :=
  Cylinder.desc _ _ (incl r) (OrderHom.const Unit (.mid ())) (OrderHom.const Unit (.mid ()))
    (fun _ ↦ le_rfl) (fun _ ↦ le_rfl)

variable [TopologicalSpace J] [Topology.IsUpperSet J]

/-- Appending a peak does not change the homotopy type. -/
def equiv : ContinuousMap.HomotopyEquiv (Peak r) J where
  toFun := continuousMap (collapse r)
  invFun := continuousMap (incl r)
  left_inv := by
    let q := continuousMap (raise r)
    have h : ∀ x, (continuousMap (incl r)).comp (continuousMap (collapse r)) x ≤ q x := by
      rintro (x | ⟨⟩ | ⟨⟩)
      · exact le_refl x
      · exact le_refl r
      · exact le_refl r
    have k : ∀ x, ContinuousMap.id _ x ≤ q x := by
      rintro (x | ⟨⟩ | ⟨⟩)
      · exact le_refl x
      · exact le_refl ()
      · exact le_refl ()
    exact (homotopicRel_of_le h).homotopic.symm.trans (homotopicRel_of_le k).homotopic
  right_inv := ContinuousMap.Homotopic.refl _

variable (a : J →o H) (y m : H) (hl : a r ≤ m) (hr : y ≤ m)

/-- Continue a map over the two new vertices. -/
def extend : Peak r →o H :=
  Cylinder.desc _ _ a (OrderHom.const Unit y) (OrderHom.const Unit m) (fun _ ↦ hl) (fun _ ↦ hr)

/-- Continue a primitive over the two new vertices. -/
def values (L : Flat H G) (d : J → G) : Peak r → G
  | .left j => d j
  | .right _ => (L.step hr)⁻¹ * (L.step hl * d r)
  | .mid _ => L.step hl * d r

omit [TopologicalSpace J] [Topology.IsUpperSet J] in
theorem primitive (L : Flat H G) {l : J} {d : J → G} (hd : (L.pull a).Primitive l d) :
    (L.pull (extend r a y m hl hr)).Primitive (.left l) (values r a y m hl hr L d) := by
  refine ⟨hd.1, ?_⟩
  rintro (x | ⟨⟩ | ⟨⟩) (z | ⟨⟩ | ⟨⟩) h <;> try exact h.elim
  · exact hd.2 h
  · change x ≤ r at h
    change L.step hl * d r = L.step ((a.monotone h).trans hl) * d x
    rw [hd.2 h, L.comp (a.monotone h) hl, mul_assoc]
    rfl
  · change _ = L.step (le_refl y) * _
    rw [L.unit, one_mul]
  · exact (mul_inv_cancel_left (L.step hr) (L.step hl * d r)).symm
  · change _ = L.step (le_refl m) * _
    rw [L.unit, one_mul]

end Peak

end TopologyByExample.KanThurston
