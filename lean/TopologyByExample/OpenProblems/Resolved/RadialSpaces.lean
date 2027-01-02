/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.RadialTopology.Layout
import TopologyByExample.Spaces.RadialTopology.Period
import TopologyByExample.Spaces.RadialTopology.Cycle

/-!
# Strong local homogeneity and periodic homeomorphisms

Use the Boolean direct sum with its radial topology, either intact or
with the origin deleted. Both spaces are nonseparable, so their countable
dense homogeneity holds vacuously. Deleting the origin forces the fixed
point property without affecting the local cylinder swaps.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Radial

open TopologyByExample.RadialTopology

/-- The direct sum with all points retained, for use also as a clopen summand. -/
public theorem unpunctured :
    ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧
      PreirreducibleSpace X ∧ StronglyTwoHomogeneousSpace X ∧
      TorsionHomeomorphismGroup X ∧ ¬ CompactSpace X ∧
      ¬ CountableHomeomorphismGroup X ∧ ¬ CompactOpenHomeoGroup X ∧
      ¬ HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬ TopologicalSpace.SeparableSpace X := by
  obtain ⟨I, _, ⟨L⟩⟩ := layout
  let X : Set (V I) := univ
  have full : ∀ v : V I, v ≠ 0 → v ∈ X := fun _ _ ↦ mem_univ _
  exact ⟨X, L.topology X, L.t1 X, L.nonhaus full, L.preirr full, L.two full,
    L.torsion full, L.noncompact full, L.uncountable_group full, L.bad full,
    L.translate (mem_univ _) full, L.slh full, L.nonsep full⟩

private theorem cdh {X : Type} [TopologicalSpace X] (h : ¬ TopologicalSpace.SeparableSpace X) :
    CountableDenseHomogeneousSpace X :=
  ⟨fun A _ hc hd ↦ (h ⟨A, hc, hd⟩).elim⟩

/-- TBE-OP-6290. Translations can avoid all fixed points on the full direct sum. -/
public theorem op6290 : HomeomorphismProfile00001011101101101001000 := by
  obtain ⟨X, t, h1, h2, _, two, tor, nc, cnt, bad, free, slh, ns⟩ := unpunctured
  exact ⟨X, t, two, tor, nc, h2, h1, cnt, bad, free, slh, cdh ns⟩

/-- TBE-OP-6308. On the punctured direct sum every homeomorphism has a fixed point. -/
public theorem op6308 : HomeomorphismProfile00001011101111101001000 := by
  obtain ⟨I, _, ⟨L⟩⟩ := layout
  let X : Set (V I) := {x | x ≠ 0}
  have full : ∀ v : V I, v ≠ 0 → v ∈ X := fun _ h ↦ h
  let _ := L.topology X
  exact ⟨X, L.topology X, L.two full, L.torsion full, L.noncompact full,
    L.nonhaus full, L.t1 X, L.uncountable_group full, L.bad full,
    L.fixed full (fun h ↦ h rfl), L.slh full, cdh (L.nonsep full)⟩

end TopologyByExample.OpenProblems.Resolved.Radial
