/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.ClopenImages

/-!
# Fibres of an everywhere dense colouring

Open subsets of the graph project to open subsets of the target. Distinct
points on each fibre survive countable intersections of neighbourhoods.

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

variable {g}

/-- The projection to the space of colours is open. -/
theorem Full.open_value (h : g.Full) : IsOpenMap g.value := by
  intro A ha
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨H,K,ho,hk,hm,hs⟩ := g.rectangle ha hx
  refine ⟨K,fun t ht ↦ ?_,hk,hm.2⟩
  obtain ⟨y,hy,rfl⟩ := h H ho ⟨_,hm.1⟩ t
  exact ⟨y,hs ⟨hy,ht⟩,rfl⟩

/-- A base with at least two dense colours has no isolated points. -/
theorem Full.no_isolated_base [Nontrivial Y] (h : g.Full) : ¬ HasIsolatedPoint D := by
  intro hi
  obtain ⟨d,hd⟩ := hi.exists_isOpen_singleton
  obtain ⟨a,b,hne⟩ := exists_pair_ne Y
  obtain ⟨x,hx,rfl⟩ := h _ hd (singleton_nonempty d) a
  obtain ⟨y,hy,rfl⟩ := h _ hd (singleton_nonempty d) b
  exact hne (congrArg g.value (g.injective ((show g.base x = d from hx).trans
    (show g.base y = d from hy).symm)))

/-- Each Gδ neighbourhood of a point contains a second graph point of
the same colour. -/
theorem Full.same_colour [PSpace D] [T1Space D] [Nontrivial Y] (h : g.Full)
    (ha : IsGδ A) {x : X} (hx : x ∈ A) : ∃ y ∈ A, y ≠ x ∧ g.value y = g.value x := by
  obtain ⟨V,hv,rfl⟩ := ha.eq_iInter_nat
  choose H K ho _ hm hs using fun n ↦ g.rectangle (hv n) (mem_iInter.mp hx n)
  let U := ⋂ n, H n
  have hopen : IsOpen U := PSpace.isOpen_iInter _ ho
  have hU : g.base x ∈ U := mem_iInter.mpr fun n ↦ (hm n).1
  have hn : (U \ {g.base x}).Nonempty := by
    by_contra he
    have hu : U = {g.base x} :=
      subset_antisymm (fun d hd ↦ Classical.byContradiction fun h' ↦ he ⟨d,hd,h'⟩)
        (singleton_subset_iff.mpr hU)
    exact h.no_isolated_base ⟨_,hu ▸ hopen⟩
  obtain ⟨y,⟨hy,hne⟩,he⟩ := h _ (hopen.sdiff isClosed_singleton) hn (g.value x)
  refine ⟨y,mem_iInter.mpr fun n ↦ hs n ⟨mem_iInter.mp hy n,?_⟩,
    fun e ↦ hne (congrArg g.base e),he⟩
  rw [mem_preimage,he]
  exact (hm n).2

variable [BaireSpace D] [PSpace D] [RegularSpace Y] [SecondCountableTopology Y]
  [PreconnectedSpace Y]

/-- Every nonempty clopen set in the graph contains every colour if
the colour space is connected. -/
theorem Full.clopen_projects (h : g.Full)
    (ha : IsClopen A) (hn : A.Nonempty) (b : Y) : ∃ x ∈ A, g.value x = b := by
  obtain ⟨x,hx⟩ := hn
  obtain ⟨H,K,ho,_,hm,hs⟩ := g.rectangle ha.isOpen hx
  obtain ⟨U,V,hu,hn,hsu,hv,he⟩ := h.local_clopen ha ho ⟨_,hm.1⟩
  obtain ⟨y,hy,hey⟩ := h U hu hn (g.value x)
  have hvn : V.Nonempty := ⟨_,(he y hy).mp (hs ⟨hsu hy,by rw [mem_preimage,hey]; exact hm.2⟩)⟩
  obtain ⟨z,hz,rfl⟩ := h U hu hn b
  exact ⟨z,(he z hz).mpr ((hv.eq_univ hvn).symm.subset (mem_univ _)),rfl⟩

/-- A nontrivial connected space of colours rules out a clopen base. -/
theorem Full.not_zero_dimensional [Nonempty D] [Nontrivial Y] [T1Space Y]
    (h : g.Full) : ¬ ZeroDimensionalSpace X := by
  intro hz
  obtain ⟨a,b,hne⟩ := exists_pair_ne Y
  obtain ⟨x,_,rfl⟩ := h _ isOpen_univ univ_nonempty a
  have hx : x ∈ g.value ⁻¹' ({b}ᶜ : Set Y) := hne
  obtain ⟨C,hc,hx',hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx
    (isClosed_singleton.isOpen_compl.preimage g.continuous_value)
  obtain ⟨y,hy,he⟩ := h.clopen_projects hc ⟨_,hx'⟩ b
  exact hs hy he

end GraphMap

end TopologyByExample.ColourGraph
