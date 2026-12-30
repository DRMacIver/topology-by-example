/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Realization
public import Mathlib.Topology.Baire.Lemmas

/-!
# The Baire property in every stage

Countably many dense open requirements can be met while realizing
a prescribed colour in any nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

variable {D} {Y : Type} {u : X → Y} {L : Set J}
  [WellFoundedLT J] (h : D.Independent u) (hL : IsLowerSet L)

include h hL

/-- Every nonempty open subset takes every colour. -/
theorem Independent.colours {U : Set X} (ho : IsOpen[D.topology L] U)
    (hu : U.Nonempty) (t : Y) : ∃ x ∈ U, u x = t := by
  obtain ⟨x,hx⟩ := hu
  obtain ⟨P,hp,-,hs⟩ := D.neighbourhood hL ho hx
  obtain ⟨y,hy,ht⟩ := h.fill t hL hp
  exact ⟨y,hs hy,ht⟩

/-- The same remains true after imposing countably many dense open requirements. -/
theorem Independent.meets {U : Set X} (ho : IsOpen[D.topology L] U)
    (hu : U.Nonempty) (V : ℕ → Set X) (hv : ∀ n, IsOpen[D.topology L] (V n))
    (hd : ∀ n, @Dense X (D.topology L) (V n)) (t : Y) :
    ∃ x ∈ U ∩ ⋂ n, V n, u x = t := by
  obtain ⟨x,hx⟩ := hu
  obtain ⟨P,hp,-,hs⟩ := D.neighbourhood hL ho hx
  have next (n : ℕ) (Q : Pattern I J) (hq : D.Good L Q) :
      ∃ T, D.Good L T ∧ Q ⊆ T ∧ D.realize T ⊆ V n :=
    hq.meet hL ((h.fill t hL hq).imp fun _ hy ↦ hy.1) (hv n) (hd n)
  obtain ⟨F,hf,-,hg,hr⟩ := fusion hp (fun n _ Q ↦ D.realize Q ⊆ V n) next
  obtain ⟨y,hy,ht⟩ := h.fill t hL hg
  exact ⟨y,⟨hs (box_anti (hf.symm.subset.trans (subset_iUnion F 0)) hy),
    mem_iInter.mpr fun n ↦ hr n (box_anti (subset_iUnion F (n+1)) hy)⟩,ht⟩

/-- Every initial stage, including the final space, is Baire. -/
theorem Independent.baire [Nonempty Y] : @BaireSpace X (D.topology L) := by
  let := D.topology L
  refine ⟨fun V hv hd ↦ dense_iff_inter_open.mpr ?_⟩
  intro U ho hu
  obtain ⟨x,hx,-⟩ := h.meets hL ho hu V hv hd (Classical.arbitrary Y)
  exact ⟨x,hx⟩

end Plan

end TopologyByExample.ColourGraph
