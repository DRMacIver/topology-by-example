/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.TriangularContinuity
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2Part02

/-!
# Feebly compact countably tight semitopological groups

Tkachenko's Problem 3.19(b) asks for a regular target, so real-valued
function separation is unavailable. The ultrafilter trace argument gives
strong quasicontinuity at the identity for the reversed product. Use
Lucas Wiman's formalization of the group criterion from the separable
case (TBE-OP-3592), based on E. Reznichenko, *Separately continuous
maps into regular spaces and continuity of operations in separable
semitopological groups* (arXiv:2611.04891).

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TightContinuity

open SeparateContinuity

open RecentProgress3Part2
open scoped Pointwise

/-- Strong quasicontinuity in the left multiplier suffices. -/
theorem group_of_strong {G : Type} [Group G] [TopologicalSpace G] [RegularSpace G]
    [SeparatelyContinuousMul G] (hg : HasOpenAccumulation G)
    (hq : ∀ a : G, StronglyQuasicontinuousAt (fun x y : G ↦ y * x) a 1) :
    IsTopologicalGroup G := by
  refine isTopologicalGroup_of_deltaNonmeager hg.deltaNonmeager ?_
  rintro A hA ⟨a, ha⟩
  obtain ⟨U, hu, hn, hs, V, hv, hh⟩ := hq a A (hA.mem_nhds ha) A
    (by simpa only [one_mul] using hA.mem_nhds ha)
  refine ⟨U, interior V, hu, hn, hs, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv, ?_⟩
  rintro _ ⟨v, hv', u, hu', rfl⟩
  exact hh u hu' v (interior_subset hv')

/-- TBE-OP-3590. Countable tightness suffices, with no separability assumption. -/
theorem op3590 : TkachenkoRegularFeeblyCompactCountablyTightSemitopIsTopGroup := by
  intro G g t hs hr _ hf ht
  have : SeparatelyContinuousMul G := ⟨fun {a} ↦ hs.1 a, fun {a} ↦ hs.2 a⟩
  have h := Solutions.TbeOp3592.hasOpenAccumulation_of_isFeeblyCompact hf
  exact group_of_strong h (fun a ↦ strong (f := fun x y : G ↦ y * x) h h
    (fun y ↦ continuous_const_mul y) (fun x ↦ continuous_mul_const x) a 1)

end TopologyByExample.OpenProblems.Resolved.TightContinuity
