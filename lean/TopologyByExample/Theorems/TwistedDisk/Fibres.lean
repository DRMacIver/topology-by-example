/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Graph

/-!
# The fibres of the twisted disk

Over a centre the free coordinate parametrises the entire fibre. All other
fibres over the disk are singletons. Connectedness follows by pulling back
the closed disk under the resulting closed map with connected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TwistedDisk.Plan

open FilippovDiskConstructions

variable (P : Plan)

/-- At a centre the free circle coordinate is a homeomorphism on the fibre. -/
theorem circle_fibre (q : ClosedDisk) (i : Request) (hi : q.val = P.p i) :
    Nonempty (↥(base (P := P) ⁻¹' {q}) ≃ₜ Circle) := by
  let F := base (P := P) ⁻¹' {q}
  have hpos (x : F) : pos x.val = P.p i :=
    (congrArg Subtype.val (show base x.val = q from x.property)).trans hi
  have : CompactSpace F := isCompact_iff_compactSpace.mp
    (isClosed_singleton.preimage continuous_base).isCompact
  let f (x : F) := coord i x.val
  have hf : Function.Bijective f := by
    refine ⟨fun x y h ↦ Subtype.ext (ext_centre i (hpos x) (hpos y) h), ?_⟩
    intro a
    obtain ⟨x, hx, ha⟩ := P.lift_exists q a
    exact ⟨⟨x, hx⟩, ha i hi⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
    ((continuous_coord i).comp continuous_subtypeVal)⟩

/-- Every fibre over the disk is a singleton or a circle. -/
theorem fibres (q : ClosedDisk) :
    Subsingleton ↥(base (P := P) ⁻¹' {q}) ∨
      Nonempty (↥(base (P := P) ⁻¹' {q}) ≃ₜ Circle) := by
  by_cases h : ∃ i, q.val = P.p i
  · obtain ⟨i, hi⟩ := h
    exact Or.inr (P.circle_fibre q i hi)
  left
  rw [Set.subsingleton_coe]
  intro x hx y hy
  have hxq : pos x = q.val := congrArg Subtype.val (show base x = q from hx)
  have hyq : pos y = q.val := congrArg Subtype.val (show base y = q from hy)
  exact ext (hxq.trans hyq.symm) fun i hi ↦ (h ⟨i, hxq.symm.trans hi⟩).elim

/-- The projection to the plane has connected fibres over its image. -/
theorem pos_connected : HasConnectedFibers (pos (P := P)) := by
  intro z
  by_cases h : z ∈ Metric.closedBall (0 : ℂ) 1
  · let q : ClosedDisk := ⟨z, h⟩
    have he : pos (P := P) ⁻¹' {z} = base (P := P) ⁻¹' {q} := by
      ext x
      exact ⟨fun hx ↦ Subtype.ext hx, fun hx ↦ congrArg Subtype.val (show base x = q from hx)⟩
    rw [he]
    rcases P.fibres q with hq | heq
    · exact ((Set.subsingleton_coe _).mp hq).isPreconnected
    · have : PathConnectedSpace Circle := pathConnectedSpace_S1
      exact isPreconnected_iff_preconnectedSpace.mpr
        (heq.some.symm.surjective.denseRange.preconnectedSpace heq.some.symm.continuous)
  · have hz : z ∉ range (pos (P := P)) := by rwa [P.range_pos]
    rw [preimage_singleton_eq_empty.mpr hz]
    exact isPreconnected_empty

/-- The twisted disk is connected. -/
instance : ConnectedSpace P.Space where
  toNonempty := ⟨(P.onto oneDisk).choose⟩
  isPreconnected_univ := by
    have hc : IsPreconnected (range (pos (P := P))) := by
      rw [P.range_pos]
      exact (convex_closedBall (0 : ℂ) 1).isPreconnected
    simpa only [preimage_range] using
      isPreconnected_preimage_of_connectedFibers continuous_pos.isClosedMap
        P.pos_connected hc (Subset.rfl)

/-- At least one interior fibre is a circle. -/
theorem exists_circle : ∃ q : ClosedDisk, ‖q.val‖ < 1 ∧
    Nonempty (↥(base (P := P) ⁻¹' {q}) ≃ₜ Circle) := by
  let i : Request := ⟨⟨fun t ↦ (t.val : ℂ), Complex.continuous_ofReal.comp
    continuous_subtypeVal⟩, 0, 1, by simp⟩
  let q : ClosedDisk := ⟨P.p i, by simpa using (P.inside i).le⟩
  exact ⟨q, P.inside i, P.circle_fibre q i rfl⟩

end TopologyByExample.TwistedDisk.Plan
