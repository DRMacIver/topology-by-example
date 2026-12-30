/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.ColourGraph.Pieces
public import TopologyByExample.Theorems.ColourGraph.Trim

/-!
# Complete normality of graphs over Baire P-spaces

The horizontal base is assumed to admit clopen neighbourhoods of
nowhere dense sets inside prescribed open sets. The vertical space
need only be regular and second countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

namespace Side

variable {g} (s : g.Side A B) (t : g.Side B A)

include s t

/-- The countable lists of rectangles yield disjoint open neighbourhoods
after assigning the exceptional points to clopen pieces. -/
theorem separated [BaireSpace D] [PSpace D] [T1Space D]
    (h : ClopenOnNowhereDense D) : SeparatedNhds A B := by
  have hs := stable.isOpen s.horizontal
  have ht := stable.isOpen t.horizontal
  let G := stable s.H ∩ stable t.H
  have hd : Dense G :=
    (stable.dense s.horizontal).inter_of_isOpen_left (stable.dense t.horizontal) hs
  have he : IsNowhereDense Gᶜ :=
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hs.inter ht,hd⟩).2
  obtain ⟨u,v,huv⟩ := s.pieces t h he
  let U := (s.trim t Iio \ v.enlarged) ∪ u.extra
  let V := (t.trim s Iic \ u.enlarged) ∪ v.extra
  have hU : IsOpen U :=
    ((s.trim_open t finite_Iio).sdiff v.closed_enlarged).union u.open_extra
  have hV : IsOpen V :=
    ((t.trim_open s finite_Iic).sdiff u.closed_enlarged).union v.open_extra
  refine ⟨U,V,hU,hV,?_,?_,disjoint_left.mpr ?_⟩
  · intro x hx
    by_cases hg : g.base x ∈ G
    · exact Or.inl ⟨s.trim_mem t hx hg.2 Iio,v.misses hx⟩
    exact Or.inr (mem_iUnion.mpr (u.cover x hx hg))
  · intro x hx
    by_cases hg : g.base x ∈ G
    · exact Or.inl ⟨t.trim_mem s hx hg.1 Iic,u.misses hx⟩
    exact Or.inr (mem_iUnion.mpr (v.cover x hx hg))
  rintro x (hx | hx) (hy | hy)
  · exact disjoint_left.mp (s.trim_disjoint t) hx.1 hy.1
  · exact hx.2 (v.subset_enlarged hy)
  · exact hy.2 (u.subset_enlarged hx)
  exact disjoint_left.mp (u.extra_disjoint v huv) hx hy

end Side

include g

/-- A graph over a T₁ P-space with clopen neighbourhoods for nowhere
dense sets is completely normal whenever the vertical factor is regular
and second countable. The base is automatically Baire. -/
theorem completely_normal [PSpace D] [T1Space D]
    [RegularSpace Y] [SecondCountableTopology Y] (h : ClopenOnNowhereDense D) :
    CompletelyNormalSpace X := by
  have : BaireSpace D :=
    NodecSpace.baire_of_almostP (fun _ he ↦ h.closed he) AlmostPSpace.of_pSpace
  constructor
  intro A B ha hb
  obtain ⟨s⟩ := g.side_exists hb
  obtain ⟨t⟩ := g.side_exists ha.symm
  exact separatedNhds_iff_disjoint.mp (s.separated t h)

end GraphMap

end TopologyByExample.ColourGraph
