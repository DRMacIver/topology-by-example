/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Arms
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.EarringTorus.Moves
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Motions of the twin cones

Disk and interval motions fixing the marked points give cone motions
fixing the foot. Acting independently in the two coordinates preserves
the union of the two axes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.TwinCone

private theorem arm_motion (g : Disk ≃ₜ Disk) (k : I ≃ₜ I) (hk : k 0 = 0) :
    ∃ e : Arm ≃ₜ Arm, ∀ z : Disk × I, e (q z) = q (g z.1, k z.2) := by
  let p := g.prodCongr k
  have zero (z : Disk × I) : (p z).2 = 0 ↔ z.2 = 0 :=
    ⟨fun h ↦ k.injective (h.trans hk.symm), fun h ↦ (congrArg k h).trans hk⟩
  have fibres (z w : Disk × I) : Setoid.ker q z w ↔ Setoid.ker q (p z) (p w) := by
    change q z = q w ↔ q (p z) = q (p w)
    rw [q_eq, q_eq, p.injective.eq_iff, zero, zero]
  let d := Homeomorph.Quotient.congr (rX := Setoid.ker q) (rY := Setoid.ker q) p fibres
  let Q : C(Disk × I, Arm) := ⟨q, continuous_q⟩
  let j := (show IsQuotientMap Q from quotient_q).homeomorph
  refine ⟨j.symm.trans (d.trans j), fun z ↦ ?_⟩
  change j (d (j.symm (j (Quotient.mk _ z)))) = _
  rw [Homeomorph.symm_apply_apply]
  rfl

private theorem arm_moves (h : ∃ S : Set Disk, S.Finite ∧ ∀ x : Disk,
    ∃ g : Disk ≃ₜ Disk, g origin = origin ∧ g x ∈ S) :
    ∃ A : Set Arm, A.Finite ∧ ∀ y : Arm, ∃ e : Arm ≃ₜ Arm, e foot = foot ∧ e y ∈ A := by
  obtain ⟨S, hs, disk⟩ := h
  obtain ⟨T, ht, height⟩ := EarringTorus.interval_moves
  refine ⟨q '' (S ×ˢ T), (hs.prod ht).image _, fun y ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
  obtain ⟨g, hg, hx⟩ := disk x
  obtain ⟨k, hk, h1, hu⟩ := height t
  obtain ⟨e, he⟩ := arm_motion g k hk
  refine ⟨e, ?_, ⟨(g x, k t), ⟨hx, hu⟩, (he (x, t)).symm⟩⟩
  change e (q (origin, 1)) = q (origin, 1)
  simp only [he, hg, h1]

/-- Finitely many representatives on the split disk under motions fixing
the origin suffice for finitely many orbits on the twin cones. -/
theorem space_orbits (h : ∃ S : Set Disk, S.Finite ∧ ∀ x : Disk,
    ∃ g : Disk ≃ₜ Disk, g origin = origin ∧ g x ∈ S) : FinitelyManyOrbitsSpace Space := by
  obtain ⟨A, ha, move⟩ := arm_moves h
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨Subtype.val ⁻¹' (A ×ˢ A), (ha.prod ha).preimage Subtype.val_injective.injOn, fun y ↦ ?_⟩
  obtain ⟨f, hf, hx⟩ := move y.val.1
  obtain ⟨g, hg, hy⟩ := move y.val.2
  have fixed (e : Arm ≃ₜ Arm) (he : e foot = foot) (z : Arm) : z = foot ↔ e z = foot :=
    ⟨fun h ↦ (congrArg e h).trans he, fun h ↦ e.injective (h.trans he.symm)⟩
  let m : Space ≃ₜ Space := (f.prodCongr g).subtype fun z ↦
    or_congr (fixed f hf z.1) (fixed g hg z.2)
  exact ⟨m y, ⟨hx, hy⟩, m.symm, m.symm_apply_apply y⟩

end TopologyByExample.TwinCone
