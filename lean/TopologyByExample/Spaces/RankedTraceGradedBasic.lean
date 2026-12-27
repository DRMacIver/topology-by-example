/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGrading
public import Mathlib.Topology.Bases

/-!
# Local bases on graded traces

Intersect each ordinary local base at the branch with its own open initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Graded

variable {I : Type} [LinearOrder I] {a : Branch → I}

instance : FirstCountableTopology (Graded a) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu⟩ := (𝓝 x.val).exists_antitone_basis
  let B (n : ℕ) := forget a ⁻¹' U n ∩ {y | a y.val ≤ a x.val}
  have hb : (𝓝 x).HasCountableBasis (fun _ ↦ True) B := by
    refine ⟨⟨fun W ↦ ?_⟩, countable_univ⟩
    constructor
    · intro hw
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨D, hd, h, hs⟩ := open_iff.mp ho _ hx
      obtain ⟨n, hn⟩ := hu.mem_iff.mp (hd.mem_nhds h)
      exact ⟨n, trivial, fun y hy ↦ hv (hs _ (hn hy.1) hy.2)⟩
    rintro ⟨n, -, hs⟩
    exact mem_of_superset (inter_mem ((continuous a).continuousAt.preimage_mem_nhds (hu.mem n))
      ((initial _).mem_nhds (show x ∈ {y : Graded a | a y.val ≤ a x.val} from le_rfl))) hs
  exact hb.isCountablyGenerated

end Graded

end TopologyByExample.RankedTrace
