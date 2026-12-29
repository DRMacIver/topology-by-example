/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.OffNode
public import TopologyByExample.Forcing.Tracked.Sparse.Cover
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Tracked.Diamond
import TopologyByExample.Forcing.Tracked.Construction
import TopologyByExample.Forcing.Tracked.Good
import TopologyByExample.Forcing.Tracked.Avoidance
import TopologyByExample.Forcing.Tracked.Saturation

/-!
# A compactification with control of compact sets in the remainder

Diamond supplies a list of terminal sets. Decoding a second list from
the first lets the same construction make every infinite sparse set
of branches accumulate at a terminal path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The ground space with all closed sets in the remainder covered by exceptions. -/
theorem exists_sparse_ground (hd : DiamondIn V) (hc : CHIn V) :
    ∃ H, Splits V H (aleph1In V) ∧ Labelled V H ∧ Lines V H (aleph1In V) ∧
      (space V H).Good V ∧ (space V H).Close V ∧
      ∀ G ∈ V, (space V H).Closed G → G ⊆ branches V → ∃ J ∈ exceptions V, G ⊆ J := by
  obtain ⟨g, hg⟩ := exists_guesses hd hc
  obtain ⟨w, hw⟩ := hg.exists_sparseList
  obtain ⟨H, h, hf, ht, hs⟩ := exists_construction_with hg hw
  have hl := hf.lines h aleph1In_mem subset_rfl isOrdinal_aleph1In
  have hs' := hg.saturated h ht
  have hh := (h.good hs' (hl.track hs' h) exists_end).toGood
  exact ⟨H, h, fun a ha s hn ↦ (hs a ha s hn).2, hl, hh, hg.close h ht,
    fun _ ↦ hw.covered h hh (fun a ha s hn ↦ (hs a ha s hn).1)⟩

end TopologyByExample.Forcing.Tracked
