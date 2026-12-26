/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LSpaces.SphereChart

/-!
# Filippov's resolution of the sphere

Shrink the boundary of the resolved disk to a point. Projection to the closed disk descends
to a map into the two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint Cardinal TopologicalSpace

namespace TopologyByExample.FilippovSphere

open FilippovDiskConstructions

variable (h : continuum.{0} = aleph 1)

/-- The part of the resolved disk lying over the open disk. -/
def inside : Set (FilippovSet (luzinSet h)) := proj ⁻¹' disk

theorem isOpen_inside : IsOpen (inside h) :=
  isOpen_disk.preimage continuous_proj

/-- Replace the entire boundary by a single point. -/
abbrev Space := OnePoint (inside h)

theorem compactSpace : CompactSpace (Space h) := inferInstance

theorem t2Space : T2Space (Space h) := by
  have : CompactSpace (FilippovSet (luzinSet h)) := compactSpace_filippovSet _
  have : LocallyCompactSpace (inside h) := (isOpen_inside h).locallyCompactSpace
  infer_instance

theorem quotientMap : IsQuotientMap (collapse (inside h)) := by
  have : CompactSpace (FilippovSet (luzinSet h)) := compactSpace_filippovSet _
  have : T2Space (Space h) := t2Space h
  have h₁ : oneDisk.val ∉ luzinSet h :=
    fun hx ↦ oneDisk_notMem_ball (luzinSet_subset_ball h hx)
  refine .of_surjective_continuous (collapse_surjective ?_) (continuous_collapse (isOpen_inside h))
  exact ⟨liftOff oneDisk h₁, oneDisk_notMem_ball⟩

/-- Project the resolved open disk onto its base. -/
def planeProj (x : inside h) : disk := ⟨proj x.val, x.property⟩

/-- Project the resolved sphere onto the ordinary sphere. -/
def projection : Space h → S2 := sphereEquiv ∘ OnePoint.map (planeProj h)

theorem projection_collapse (x : FilippovSet (luzinSet h)) :
    projection h (collapse (inside h) x) = sphereEquiv (collapse disk (proj x)) := by
  by_cases hx : x ∈ inside h
  · rw [collapse_mem (⟨x, hx⟩ : inside h), collapse_mem (⟨proj x, hx⟩ : disk)]
    rfl
  · rw [collapse_out hx, collapse_out (show proj x ∉ disk from hx)]
    rfl

theorem continuous_projection : Continuous (projection h) := by
  rw [(quotientMap h).continuous_iff]
  have he : projection h ∘ collapse (inside h) =
      sphereEquiv ∘ collapse disk ∘ proj := funext (projection_collapse h)
  rw [he]
  exact sphereEquiv.continuous.comp ((continuous_collapse isOpen_disk).comp continuous_proj)

theorem surjective_planeProj : Function.Surjective (planeProj h) := by
  intro x
  by_cases hx : x.val.val ∈ luzinSet h
  · exact ⟨⟨liftOn (luzinSet_subset_ball h) ⟨x.val.val, hx⟩ oneS1, x.property⟩, rfl⟩
  · exact ⟨⟨liftOff x.val hx, x.property⟩, rfl⟩

theorem surjective_projection : Function.Surjective (projection h) := by
  refine sphereEquiv.surjective.comp ?_
  rw [Function.Surjective, OnePoint.forall]
  refine ⟨⟨∞, rfl⟩, fun x ↦ ?_⟩
  obtain ⟨y, rfl⟩ := surjective_planeProj h x
  exact ⟨y, rfl⟩

end TopologyByExample.FilippovSphere
