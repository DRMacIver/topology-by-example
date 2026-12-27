/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsStages

/-!
# Dependence of legal moves on the earlier blocks

A sampled tuple uses only labels below the stage. Their blocks have
already been chosen, even when a label occurs long after its block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiamondRows

open Tsaban

variable {D : Schedule} {S : Slots} {d e : Ω → Block} {a : Ω}

/-- Truncating the history after the earlier blocks leaves each window unchanged. -/
theorem window_eq (h : EqOn d e (Iio a)) (b : Ω) : window d b a = window e b a :=
  iUnion₂_congr fun c hc ↦ by rw [h hc.2]

/-- The admissibility test reads only the preceding blocks. -/
theorem Admits.transfer {u : ℕ → Cantor} (hu : Admits D d a u) (h : EqOn d e (Iio a)) :
    Admits D e a u := by
  refine ⟨hu.1, fun b hb T ht ↦ ?_⟩
  rw [← window_eq h]
  exact hu.2 b hb T (by rw [h hb]; exact ht)

/-- Every label in a sample refers to a known block. -/
theorem Sample.transfer {u : ℕ → Cantor} {T : Test} (ht : Sample D S d a u T)
    (h : EqOn d e (Iio a)) : Sample D S e a u T := by
  obtain ⟨he, hf, v, hi, hv, hp⟩ := ht
  refine ⟨he, hf, v, hi, hv, fun i ↦ ?_⟩
  have heq (n : ℕ) : S.x e (v n i) = S.x d (v n i) := by
    have hm : v n ∈ T.family := hv ▸ mem_range_self n
    have hr : (S.slot (v n i)).1 < a := (S.le _).trans_lt ((hf hm).1 i)
    simp only [Slots.x, h hr]
  simp only [heq]
  exact hp i

/-- Legality is invariant under any changes at or beyond the current stage. -/
theorem Legal.transfer {z : Block} (hz : Legal D S d a z) (h : EqOn d e (Iio a)) :
    Legal D S e a z := by
  refine ⟨hz.ok.transfer h, fun T ht ↦ (hz.valid T ht).transfer h, ?_, ?_⟩
  · exact fun u T hu ht ↦ hz.active u T (hu.transfer h.symm) (ht.transfer h.symm)
  rintro hm ⟨u, hu, hi⟩
  exact hz.prescribe hm ⟨u, hu.transfer h.symm, hi⟩

end TopologyByExample.DiamondRows
