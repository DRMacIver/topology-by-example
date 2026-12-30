/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Trim

/-!
# Clopen traces on graphs with dense fibres

Assume every vertical value occurs above every nonempty open part
of the base. Over a smaller open part, a clopen subset of the graph
then agrees with a clopen subset of the vertical space.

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

/-- Every vertical value occurs over every nonempty open subset of the base. -/
def Full : Prop :=
  ∀ U : Set D, IsOpen U → U.Nonempty → ∀ y : Y, ∃ x : X, g.base x ∈ U ∧ g.value x = y

namespace Side

variable {g} (s : g.Side A Aᶜ)

/-- Over a stable point the same open subset of the vertical coordinate
describes the side throughout a horizontal neighbourhood. -/
theorem vertical_local [PSpace D] {d : D} (hd : d ∈ stable s.H) :
    ∃ U V, IsOpen U ∧ d ∈ U ∧ IsOpen V ∧
      ∀ x : X, g.base x ∈ U → (x ∈ A ↔ g.value x ∈ V) := by
  obtain ⟨U,ho,hu,he⟩ := stable.locally_constant s.horizontal hd
  let V := ⋃ n ∈ {n | d ∈ s.H n}, s.K n
  refine ⟨U,V,ho,hu,isOpen_biUnion fun n _ ↦ s.vertical n,fun x hx ↦ ?_⟩
  constructor
  · intro ha
    obtain ⟨n,hn⟩ := s.cover x ha
    exact mem_iUnion₂.mpr ⟨n,(he _ hx n).mp hn.1,hn.2⟩
  intro hv
  by_contra hn
  obtain ⟨n,hnd,hny⟩ := mem_iUnion₂.mp hv
  exact s.avoid x hn n ((he _ hx n).mpr hnd) (subset_closure hny)

end Side

variable {g} [BaireSpace D] [PSpace D] [RegularSpace Y] [SecondCountableTopology Y]

/-- On a smaller nonempty open part of any prescribed base open set,
a clopen subset is given by a clopen subset of the second factor. -/
theorem Full.local_clopen (h : g.Full) (ha : IsClopen A) {W : Set D}
    (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ U V, IsOpen U ∧ U.Nonempty ∧ U ⊆ W ∧ IsClopen V ∧
      ∀ x : X, g.base x ∈ U → (x ∈ A ↔ g.value x ∈ V) := by
  have side (B : Set X) (hb : IsClopen B) : Nonempty (g.Side B Bᶜ) :=
    g.side_exists (by rw [hb.isOpen.isClosed_compl.closure_eq]; exact disjoint_compl_right)
  obtain ⟨s⟩ := side A ha
  obtain ⟨t⟩ := side Aᶜ ha.compl
  have hd := (stable.dense s.horizontal).inter_of_isOpen_left
    (stable.dense t.horizontal) (stable.isOpen s.horizontal)
  obtain ⟨d,⟨hs,ht⟩,hw'⟩ := hd.exists_mem_open hw hn
  obtain ⟨U,V,hu,hm,hv,hA⟩ := s.vertical_local hs
  obtain ⟨P,Q,hp,hp',hq,hB⟩ := t.vertical_local ht
  let R := W ∩ (U ∩ P)
  have hr : IsOpen R := hw.inter (hu.inter hp)
  have hr' : R.Nonempty := ⟨d,hw',hm,hp'⟩
  have he : Vᶜ = Q := by
    ext y
    obtain ⟨x,hx,rfl⟩ := h _ hr hr' y
    exact (not_congr (hA x hx.2.1).symm).trans (hB x hx.2.2)
  exact ⟨R,V,hr,hr',inter_subset_left,⟨isOpen_compl_iff.mp (he.symm ▸ hq),hv⟩,
    fun x hx ↦ hA x hx.2.1⟩

end GraphMap

end TopologyByExample.ColourGraph
