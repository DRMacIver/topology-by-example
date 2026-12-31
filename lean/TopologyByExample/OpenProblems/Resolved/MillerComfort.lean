/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Resolved.NearCoherence
import all TopologyByExample.OpenProblems.Resolved.NearCoherence

/-!
# Downward directedness of the Comfort group preorder

A Rudin–Keisler image is lower in the Comfort group preorder, since
a limit along the image is a limit of a reindexed sequence along the
original ultrafilter. Near coherence therefore gives a common lower
bound to every pair. This applies to the catalogue question, which
omits the original assumption of Martin's axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.MillerImages

open Set Filter Topology Cardinal Function SelectionPrinciples

open Opit1GeneralContinuaAlgCp

/-- Reindexing along a map gives compactness for the image ultrafilter. -/
theorem pCompact_of_image {p q : BetaNatRemainder} (he : IsRudinKeislerBelow p.val q.val)
    {X : Type} [TopologicalSpace X] (h : IsPCompact q X) : IsPCompact p X := by
  obtain ⟨f, hf⟩ := he
  intro s
  obtain ⟨x, hx⟩ := h (s ∘ f)
  exact ⟨x, by rw [← hf, Ultrafilter.coe_map]; exact tendsto_map' hx⟩

/-- TBE-OP-3264 fails under Miller's principles. -/
theorem not_op3264 (h : MillerPrinciples) :
    ¬ GarciaFerreiraMaNotDownwardDirectedGroupOrder := by
  intro hn
  apply hn
  intro p q
  obtain ⟨f, ht, he⟩ := NearCoherence.coherent h.1 h.2.1 p.val q.val p.property q.property
  exact ⟨⟨p.val.map f, ht.mono_left p.property⟩,
    fun _ _ _ _ _ ↦ pCompact_of_image ⟨f, rfl⟩,
    fun _ _ _ _ _ ↦ pCompact_of_image ⟨f, he.symm⟩⟩

end TopologyByExample.OpenProblems.Resolved.MillerImages
