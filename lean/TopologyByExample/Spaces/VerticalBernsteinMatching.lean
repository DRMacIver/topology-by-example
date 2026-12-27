/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinAdjoin

/-!
# Reaching the next point of a dense set

Prescribe a fresh edge with its other endpoint in the target set.
A previous edge suffices whenever one is available.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {x : V} {A : Set (V × V)} {E : Set V} {b : Bool}

theorem match_task (hd : Dense E) (hA : ∀ p ∈ A, endpoint (!b) p ∈ E)
    (hE : ∀ y ∈ E, edge b x y ∈ A) : Task .free A {f | act b f x ∈ E} := by
  classical
  intro T U f hr hl
  by_cases hx : x ∈ used T b
  · obtain ⟨p, hp, rfl⟩ := used_iff.mp hx
    refine ⟨T, Finset.Subset.refl _, f, hr, hl, Eventually.of_forall fun g hg ↦ ?_⟩
    change act b g (endpoint b p) ∈ E
    rw [hg.eval hp b]
    exact hA _ (hl p hp)
  have hi := Mode.interpolate hr.ok hr.fits (hr.openU.mem_nhds hr.mem) hx
  obtain ⟨y, hh, hy⟩ := mem_closure_iff_nhds.mp (hd _) _ hi
  obtain ⟨g, hgu, hgm, hgt, hxy⟩ := hh trivial
  have hf := fits_insert.mpr ⟨hxy, hgt⟩
  refine ⟨_, Finset.subset_insert _ T, g, ⟨hgm, hf, hr.openU, hgu⟩, ?_, ?_⟩
  · intro p hp
    rcases Finset.mem_insert.mp hp with rfl | h
    · exact hE _ hy
    · exact hl _ h
  · refine Eventually.of_forall fun u hu ↦ ?_
    change act b u x ∈ E
    rwa [(fits_insert.mp hu).1]

/-- All forward and backward requirements. -/
def matching (D E : Set V) : Set (Set Motion) :=
  (fun x ↦ {f : Motion | f x ∈ E}) '' D ∪ (fun y ↦ {f : Motion | f⁻¹ y ∈ D}) '' E

theorem match_all {D E : Set V} {f : Motion} (h : ∀ U ∈ matching D E, f ∈ U) :
    f '' D = E := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact h {g : Motion | g x ∈ E} (Or.inl ⟨x, hx, rfl⟩)
  · intro hy
    exact ⟨f⁻¹ y, h {g : Motion | g⁻¹ y ∈ D} (Or.inr ⟨y, hy, rfl⟩), f.apply_inv y⟩

theorem matching_tasks {D E : Set V} (hd : Dense D) (he : Dense E) :
    ∀ U ∈ matching D E, Task .free (D ×ˢ E) U := by
  rintro U (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
  · exact match_task (x := x) (b := true) he (fun _ hp ↦ hp.2) (fun _ hv ↦ ⟨hx, hv⟩)
  · exact match_task (x := y) (b := false) hd (fun _ hp ↦ hp.1) (fun _ hv ↦ ⟨hv, hy⟩)

end TopologyByExample.VerticalBernstein
