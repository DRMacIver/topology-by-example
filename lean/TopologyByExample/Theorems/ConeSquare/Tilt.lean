/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Control
import TopologyByExample.Theorems.ConeSquare.Support
import TopologyByExample.Theorems.ConeSquare.Uniform

/-!
# Tilting a cap onto a saturated face

In the product of an attached cylinder with a spare interval and the
Hilbert cube, the cylinder's cap intersects the spare interval's top face
in a corner. Compress the cap onto this corner. In a collar, independently
compress the entire side face onto the same corner. The two changes of
coordinates together tilt the cap onto the side face, with arbitrarily
small motion in the base space.

This is a variant of the tilting method in J. E. West, *Sums of Hilbert
cube factors*, Pacific J. Math. 54 (1974), 293–303.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Arm

attribute [local instance] cubeMetric

variable {X : Type*} [MetricSpace X] {A : Set X}

private abbrev Thick (A : Set X) := Arm A × I × Q
private abbrev Collar (A : Set X) := A × I × I × Q

private def corner (A : Set X) (z : Thick A) : Prop := z.1.val.2 = 1 ∧ z.2.1 = 1
private def face (A : Set X) (z : Thick A) : Prop := z.1.val.1 ∈ A ∧ z.2.1 = 1

omit [MetricSpace X] in
private theorem in_arm {z : Arm A} (hz : z.val.2 = 1) : z.val.1 ∈ A :=
  z.property.resolve_left fun h ↦ zero_ne_one (h.symm.trans hz)

private theorem cap [CompactSpace X] (hA : IsClosed A)
    (e : I × I × Q ≃ₜ I × I × Q)
    (hb : ∀ u, e (0, u) = (0, 1, head.symm u)) (ht : ∀ u, e (1, u) = (1, u)) :
    ∃ d : Thick A ≃ₜ Thick A, (∀ z, (d z).1.val.1 = z.1.val.1) ∧
      ∀ z, z.1.val.2 = 1 ↔ corner A (d z) := by
  let r := unitInterval.symmHomeomorph.prodCongr (Homeomorph.refl (I × Q))
  let f := r.trans (e.trans r)
  have hf₀ (u) : f (0, u) = (0, u) := by
    change r (e (unitInterval.symm 0, u)) = _
    rw [unitInterval.symm_zero, ht]
    exact Prod.ext unitInterval.symm_one rfl
  have hf₁ (u) : f (1, u) = (1, 1, head.symm u) := by
    change r (e (unitInterval.symm 1, u)) = _
    rw [unitInterval.symm_one, hb]
    exact Prod.ext unitInterval.symm_zero rfl
  obtain ⟨d, hl, hr⟩ := move hA f hf₀
  have hd (a : A) (u : I × Q) : d (bar A a 1, u) = (bar A a 1, 1, head.symm u) := by
    change d (right A (a, 1, u)) = _
    rw [hr, hf₁]
    rfl
  refine ⟨d, fun z ↦ ?_, fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
  · rcases cover A z with ⟨w, rfl⟩ | ⟨⟨a, u⟩, rfl⟩
    · rw [hl]
    · rw [hr]
      rfl
  · let a : A := ⟨z.1.val.1, in_arm hz⟩
    have he : z = (bar A a 1, z.2) := Prod.ext (Subtype.ext (Prod.ext rfl hz)) rfl
    rw [he, hd]
    exact ⟨rfl, rfl⟩
  · let a : A := ⟨(d z).1.val.1, in_arm hz.1⟩
    have he : d z = (bar A a 1, 1, (d z).2.2) :=
      Prod.ext (Subtype.ext (Prod.ext rfl hz.1)) (Prod.ext hz.2 rfl)
    have he' : z = (bar A a 1, head (d z).2.2) := d.injective (by
      rw [hd, head.symm_apply_apply]
      exact he)
    exact congrArg (fun u : Thick A ↦ u.1.val.2) he'

private theorem side_move [CompactSpace X] (hA : IsClosed A)
    (c : Collar A ≃ₜ Thick A) (hc : ∀ a j q, c (a, 0, j, q) = (bar A a j, 1, q))
    (e : I × I × Q ≃ₜ I × I × Q)
    (hb : ∀ u, e (0, u) = (0, 1, head.symm u)) (ht : ∀ u, e (1, u) = (1, u))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ d : Thick A ≃ₜ Thick A, (∀ z, dist (d z).1.val.1 z.1.val.1 < ε) ∧
      ∀ a j q, d (bar A a j, 1, q) = (bar A a 1, 1, head.symm (j, q)) := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.isCompact
  obtain ⟨δ, hδ, h⟩ := uniform_error (f := fun z ↦ (c z).1.val.1)
    c.continuous.fst.subtypeVal.fst (half_pos hε)
  let u : I := ⟨min δ 1, le_min hδ.le zero_le_one, min_le_right _ _⟩
  have hu' : 0 < u := lt_min hδ zero_lt_one
  have near (b : A) (z : I × I × Q) (hz : z.1 < u) :
      dist (c (b, z)).1.val.1 b.val < ε / 2 := by
    have hr : dist (b, z) (b, (0 : I), z.2) < δ := by
      rw [Prod.dist_eq, Prod.dist_eq, max_lt_iff, max_lt_iff, dist_self, dist_self,
        Subtype.dist_eq, Real.dist_eq]
      change 0 < δ ∧ |(z.1 : ℝ) - 0| < δ ∧ 0 < δ
      rw [sub_zero, abs_of_nonneg z.1.property.1]
      exact ⟨hδ, lt_of_lt_of_le hz (min_le_left _ _), hδ⟩
    have hh := h hr
    rw [hc] at hh
    exact hh
  obtain ⟨f, hf, hn⟩ := localize_cylinder e ht hu'
  let d := c.symm.trans (((Homeomorph.refl A).prodCongr f).trans c)
  have hd (a : A) (z : I × I × Q) : d (c (a, z)) = c (a, f z) := by
    change c ((Homeomorph.refl A).prodCongr f (c.symm (c (a, z)))) = _
    rw [c.symm_apply_apply]
    rfl
  refine ⟨d, fun z ↦ ?_, fun a j q ↦ ?_⟩
  · obtain ⟨⟨a, w⟩, rfl⟩ := c.surjective z
    rw [hd]
    rcases le_or_gt u w.1 with hw | hw
    · rw [hn w hw, dist_self]
      exact hε
    have hw' : (f w).1 < u := by
      apply lt_of_not_ge
      intro h'
      have he : f w = w := f.injective (hn (f w) h')
      rw [he] at h'
      exact hw.not_ge h'
    exact (dist_triangle _ a.val _).trans_lt
      ((add_lt_add (near a (f w) hw') ((dist_comm _ _).trans_lt (near a w hw))).trans_eq
        (add_halves ε))
  · rw [← hc, hd, hf _ _ (hb _), hc]

private theorem side_iff (d : Thick A ≃ₜ Thick A)
    (hd : ∀ a j q, d (bar A a j, 1, q) = (bar A a 1, 1, head.symm (j, q)))
    (z : Thick A) : face A z ↔ corner A (d z) := by
  constructor
  · intro hz
    let a : A := ⟨z.1.val.1, hz.1⟩
    have he : z = (bar A a z.1.val.2, 1, z.2.2) :=
      Prod.ext (Subtype.ext rfl) (Prod.ext hz.2 rfl)
    rw [he, hd]
    exact ⟨rfl, rfl⟩
  · intro hz
    let a : A := ⟨(d z).1.val.1, in_arm hz.1⟩
    let u := head (d z).2.2
    have he : z = (bar A a u.1, 1, u.2) := by
      apply d.injective
      rw [hd]
      have eq : head.symm (u.1, u.2) = (d z).2.2 := head.symm_apply_apply _
      rw [eq]
      exact Prod.ext (Subtype.ext (Prod.ext rfl hz.1)) (Prod.ext hz.2 rfl)
    rw [he]
    exact ⟨a.property, rfl⟩

/-- A collar along the whole side of the cylinder lets us tilt the cap
onto this side. The auxiliary homeomorphism squeezes a face onto a corner
and fixes the opposite face. -/
theorem canTilt_of_collar [CompactSpace X] (hA : IsClosed A)
    (c : A × I × I × Q ≃ₜ Arm A × I × Q)
    (hc : ∀ a j q, c (a, 0, j, q) = (bar A a j, 1, q))
    (e : I × I × Q ≃ₜ I × I × Q)
    (hb : ∀ u, e (0, u) = (0, 1, head.symm u)) (ht : ∀ u, e (1, u) = (1, u)) :
    CanTilt A := by
  intro ε hε
  obtain ⟨f, hf, hf'⟩ := cap hA e hb ht
  obtain ⟨d, hd, hd'⟩ := side_move hA c hc e hb ht hε
  let k := (Homeomorph.refl (Arm A)).prodCongr head
  let r := k.trans (f.trans d.symm)
  have hr (z) : height A z = 1 ↔ face A (r z) := by
    rw [side_iff d hd']
    change (k z).1.val.2 = 1 ↔ corner A (d (d.symm (f (k z))))
    rw [d.apply_symm_apply, hf']
  let u := r.trans k.symm
  refine ⟨u, fun z ↦ ?_, fun z w hw hz ↦ ?_⟩
  · have h := hd (d.symm (f (k z)))
    rw [d.apply_symm_apply, hf, dist_comm] at h
    exact h
  · have hx : (r z).1.val.1 = (r w).1.val.1 := by
      have h' := congrArg Prod.fst hw
      exact h'
    have hq : head.symm (r z).2 = head.symm (r w).2 := by
      have h' := congrArg Prod.snd hw
      exact h'
    rw [hr, face, ← hx, ← head.symm.injective hq]
    exact (hr z).mp hz

end TopologyByExample.ConeSquare.Arm
