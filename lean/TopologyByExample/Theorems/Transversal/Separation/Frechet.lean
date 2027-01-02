/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Convergence
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.AlphaPairedFour

/-!
# Orthogonality on a support omitting its limit point

In a Fréchet–Urysohn T₁ space a set accumulating at the centre but
omitting it contains an infinite converging set. On such a support
the sets missing a neighbourhood are precisely the orthogonal of the
converging sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X] [T1Space X]
  {x : X} {D : Set X}

/-- On a support omitting the centre, Fréchet–Urysohn and T₁ give the
reverse orthogonality identity. -/
theorem avoiding_eq_orth_converging (hx : x ∉ D) :
    avoiding x D = orth (converging x D) := by
  refine Subset.antisymm (avoiding_subset_orth x D) fun B hb ↦ mem_avoiding_iff.mpr ?_
  intro hc
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hc
  choose f hf he using fun i ↦ show ∃ z ∈ B, (z : X) = u i from hu i
  have hr : Subtype.val '' range f = range u := by
    rw [← range_comp, show Subtype.val ∘ f = u from funext he]
  have hm : range f ∈ converging x D := by
    change Converges x (Subtype.val '' range f)
    rw [hr]
    exact converges_range_of_tendsto ht
  have hfin : (range u).Finite := by
    rw [← hr]
    exact ((hb _ hm).subset (subset_inter (range_subset_iff.mpr hf) Subset.rfl)).image _
  have hx' : x ∈ closure (range u) :=
    mem_closure_of_tendsto ht (Eventually.of_forall fun i ↦ mem_range_self i)
  rw [hfin.isClosed.closure_eq, ← hr] at hx'
  obtain ⟨z, _, rfl⟩ := hx'
  exact hx z.property

end TopologyByExample.Alpha.Transversal.Separation
