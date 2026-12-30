/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.LargePartition
public import TopologyByExample.Spaces.ColourGraph.Monotone
public import TopologyByExample.Spaces.ColourGraph.CategoryValues
import TopologyByExample.Cardinals.MetricCellularity

/-!
# The two scales of cardinal invariants of the graph

The open partition forces the cardinal functions bounded by the
number of points to attain this bound. Even the weakest local bases
have the size of the power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal hiding univ
open Cardinals

/-- The cardinal functions measuring local and global bases take
their largest possible values on the graph. -/
theorem maximal_bases :
    (∀ x : Space, localPiCharacter Space x = 2 ^ 𝔠 ∧ localCharacter Space x = 2 ^ 𝔠) ∧
      piWeight Space = 2 ^ 𝔠 ∧ weight Space = 2 ^ 𝔠 ∧
      #{U : Set Space | IsClopen U} = 2 ^ 𝔠 :=
  ⟨fun x ↦ ⟨local_pi_character x,local_character x⟩,weights.1,weights.2,clopen_cardinality⟩

/-- Cardinal functions bounded above by the size of the space and below
by the extent or cellularity all equal continuum. -/
theorem cardinal_invariants :
    cellularity Space = 𝔠 ∧ density Space = 𝔠 ∧ networkWeight Space = 𝔠 ∧
      extent Space = 𝔠 ∧ spread Space = 𝔠 ∧ lindelofDegree Space = 𝔠 ∧
      hereditaryDensity Space = 𝔠 ∧ hereditaryLindelof Space = 𝔠 := by
  obtain ⟨f,hf,hs⟩ := all_codes isOpen_univ univ_nonempty
  have hc : 𝔠 ≤ cellularity Space := by
    refine codes_cardinality.symm.le.trans (mk_le_cellularity_indexed _ hf ?_ ?_)
    · intro i
      obtain ⟨x,-,hx⟩ := hs i
      exact ⟨x,hx⟩
    intro i j h
    exact disjoint_left.mpr fun x hx hy ↦ h ((show f x = i from hx).symm.trans hy)
  obtain ⟨D,hd,hi,hm⟩ := closed_discrete
  have he := hm.trans (mk_le_extent hd hi)
  have hcard : card Space = 𝔠 := (card_eq_mk _).trans cardinality
  have hu := (hereditaryDensity_le_card Space).trans_eq hcard
  have hv := (hereditaryLindelof_le_card Space).trans_eq hcard
  have hw := (networkWeight_le_card Space).trans_eq hcard
  have hdens := hc.trans (cellularity_le_density _)
  have hl := he.trans (extent_le_lindelofDegree _)
  have hsp := he.trans (extent_le_spread _)
  exact ⟨le_antisymm ((cellularity_le_card _).trans_eq hcard) hc,
    le_antisymm ((density_le_card _).trans_eq hcard) hdens,
    le_antisymm hw (hdens.trans (density_le_networkWeight _)),
    le_antisymm ((extent_le_lindelofDegree _).trans
      ((lindelofDegree_le_card _).trans_eq hcard)) he,
    le_antisymm ((spread_le_hereditaryDensity _).trans hu) hsp,
    le_antisymm ((lindelofDegree_le_card _).trans_eq hcard) hl,
    le_antisymm hu (hdens.trans (density_le_hereditaryDensity _)),
    le_antisymm hv (hl.trans (lindelofDegree_le_hereditaryLindelof _))⟩

end TopologyByExample.ColourGraph
