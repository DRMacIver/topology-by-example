/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Example
public import TopologyByExample.Theorems.ColourGraph.Fibres
public import TopologyByExample.Theorems.ColourGraph.BaireGraph
public import TopologyByExample.Theorems.CompactOmegaResolvable

/-!
# The dense colour graph is totally separated but has no clopen basis

It is Baire and carries countably many disjoint dense sets. Each point
has other points of the same colour in every Gδ set containing it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal TopologicalSpace

/-- The countable cylinders form a clopen base. -/
instance : ZeroDimensionalSpace Base := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    fun x U hx hu ↦ ?_
  obtain ⟨P,hp,hl,hm,hs⟩ := exists_box (a := initial) (f := construction.bit)
    (L := univ) hu hx
  exact ⟨_,⟨box_closed _ _ _ hl,box_open hp hl⟩,hm,hs⟩

/-- The two projections bound the cardinality from above and below. -/
theorem cardinality : #Space = 𝔠 := by
  refine le_antisymm ((mk_congr projection).le.trans seed_small) ?_
  have hs : Surjective graph.value := by
    intro t
    obtain ⟨x,_,hx⟩ := full _ isOpen_univ univ_nonempty t
    exact ⟨x,hx⟩
  exact mk_unitInterval.symm.le.trans (mk_le_of_surjective hs)

/-- The horizontal projection pulls back clopen separators of points. -/
theorem totally_separated : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr ?_
  intro x y hne
  have hx : graph.base x ∈ ({graph.base y}ᶜ : Set Base) := graph.injective.ne hne
  obtain ⟨C,hc,hm,hs⟩ := exists_isClopen_mem_of_isOpen isClosed_singleton.isOpen_compl hx
  exact ⟨_,hc.preimage graph.continuous_base,hm,fun hy ↦ hs hy rfl⟩

/-- There is no basis of clopen sets. -/
theorem not_zero_dimensional : ¬ ZeroDimensionalSpace Space := full.not_zero_dimensional

/-- No point of the graph is a Gδ. -/
theorem no_gdelta_point (x : Space) : ¬ IsGδ ({x} : Set Space) := by
  intro h
  obtain ⟨_,hy,hne,_⟩ := full.same_colour h (mem_singleton x)
  exact hne hy

/-- In particular the graph does not have Gδ points. -/
theorem not_gdelta_points : ¬ ∀ x : Space, IsGδ ({x} : Set Space) :=
  fun h ↦ no_gdelta_point (Classical.arbitrary _) (h _)

/-- Simultaneous dense open requirements on the graph can always be met. -/
theorem baire : BaireSpace Space := full.baire

/-- The open projection to the interval supplies disjoint dense subsets. -/
theorem omega_resolvable : OmegaResolvableSpace Space :=
  OmegaResolvableSpace.of_isOpenMap full.open_value
    (OmegaResolvableSpace.of_locallyCompact interval_no_isolated)

end TopologyByExample.ColourGraph
