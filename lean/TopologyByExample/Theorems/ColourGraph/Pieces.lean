/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Assignment

/-!
# Closing the exceptional rectangles

The horizontal pieces are pairwise disjoint and clopen, and their
union is clopen in the P-space. Thus taking the vertical closures
gives a closed set, still missing the opposite side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap.Side.Pieces

variable {g : GraphMap X D Y} {A B : Set X} {E : Set D}
  {s : g.Side A B} {t : g.Side B A} (u : s.Pieces E) (v : t.Pieces E)

/-- Open union of the rectangles selected for the exceptional points. -/
def extra : Set X := ⋃ n, g.rect (u.C n) (s.K n)

/-- Enlarge the selected rectangles by closing their vertical factors. -/
def enlarged : Set X := ⋃ n, g.rect (u.C n) (closure (s.K n))

/-- The selected rectangles form an open set. -/
theorem open_extra : IsOpen u.extra :=
  isOpen_iUnion fun n ↦ g.rect_open (u.clopen n).isOpen (s.vertical n)

/-- The enlarged set contains the open union. -/
theorem subset_enlarged : u.extra ⊆ u.enlarged := by
  intro x hx
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨n,hn.1,subset_closure hn.2⟩

/-- No point of the opposite side enters the enlarged set. -/
theorem misses {x : X} (hx : x ∈ B) : x ∉ u.enlarged := by
  intro he
  obtain ⟨n,hn⟩ := mem_iUnion.mp he
  exact s.avoid x hx n (u.subset n hn.1) hn.2

/-- Disjoint horizontal assignments yield disjoint open unions. -/
theorem extra_disjoint (h : ∀ i j, Disjoint (u.C i) (v.C j)) :
    Disjoint u.extra v.extra := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨i,hi⟩ := mem_iUnion.mp hx
  obtain ⟨j,hj⟩ := mem_iUnion.mp hy
  exact disjoint_left.mp (h i j) hi.1 hj.1

/-- On the clopen union of the horizontal pieces each point has only one
vertical condition to check. Off that union there are no conditions. -/
theorem closed_enlarged [PSpace D] : IsClosed u.enlarged := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  by_cases hm : g.base x ∈ ⋃ n, u.C n
  · obtain ⟨n,hn⟩ := mem_iUnion.mp hm
    have hv : g.value x ∉ closure (s.K n) :=
      fun h ↦ hx (mem_iUnion.mpr ⟨n,hn,h⟩)
    refine ⟨_,?_,g.rect_open (u.clopen n).isOpen isClosed_closure.isOpen_compl,hn,hv⟩
    intro y hy he
    obtain ⟨m,hym⟩ := mem_iUnion.mp he
    rcases eq_or_ne n m with rfl | hne
    · exact hy.2 hym.2
    exact disjoint_left.mp (u.disjoint hne) hy.1 hym.1
  refine ⟨_,?_,(clopen_union u.clopen).isClosed.isOpen_compl.preimage g.continuous_base,hm⟩
  intro y hy he
  obtain ⟨m,hym⟩ := mem_iUnion.mp he
  exact hy (mem_iUnion.mpr ⟨m,hym.1⟩)

end GraphMap.Side.Pieces

end TopologyByExample.ColourGraph
