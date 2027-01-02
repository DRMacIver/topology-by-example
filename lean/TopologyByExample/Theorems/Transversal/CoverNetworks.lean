/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Compact
public import TopologyByExample.Theorems.Transversal.Character
import all TopologyByExample.Theorems.Transversal.Reflection
import all TopologyByExample.Theorems.Transversal.FullCover
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable cs*-networks along covers

For an infinite converging set, use a network on the piece containing
all but finitely many of its points. The network obtained in this way
may depend on the countable support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {P : Set X → Prop}

/-- A countable neighbourhood base meets every infinite converging set
infinitely often inside each neighbourhood. -/
theorem CountableCsStar.of_first [FirstCountableTopology X] : CountableCsStar X := by
  intro x
  obtain ⟨B, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨range B, countable_range _, fun U hu hx S hi hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (hu.mem_nhds hx)
  refine ⟨_, mem_range_self n, hn, ?_⟩
  rw [inter_comm]
  exact hi.inter_of_finite_sdiff (hs _ ((ho n).2.mem_nhds (ho n).1))

namespace Transversal.CoversConvergence

/-- Pass from countable cs*-character on the pieces to a countable
network on each countable support. -/
theorem network (h : CoversConvergence P) (hw : ∀ V : Set X, P V → CountableCsStar V)
    {x : X} {D : Set X} (hd : D.Countable) (hx : x ∈ D) :
    ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L := by
  obtain ⟨K, hc, hp⟩ := h x D hd hx
  choose L hl hn using fun i ↦ networkOn_of_subspace (hp i).1 (hw _ (hp i).2)
  refine ⟨⋃ i, L i, countable_iUnion hl, fun U hu hU A ha hi ht ↦ ?_⟩
  obtain ⟨i, hf⟩ := hc A ha ht
  obtain ⟨W, hw, hs, hiw⟩ := hn i U hu hU (A ∩ K i) inter_subset_right
    (hi.inter_of_finite_sdiff hf) (ht.subset inter_subset_left)
  exact ⟨W, mem_iUnion.mpr ⟨i, hw⟩, hs, hiw.mono (inter_subset_inter_right _ inter_subset_left)⟩

/-- Countable cs*-character on the pieces implies both dichotomies. -/
theorem of_csStar (h : CoversConvergence P) (hw : ∀ V : Set X, P V → CountableCsStar V) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have aux (x : X) := transversal_of_network (x := x) fun _ ↦ h.network hw
  exact ⟨⟨fun x ↦ (aux x).1⟩, ⟨fun x ↦ (aux x).2⟩⟩

/-- In particular first countability is only needed on the pieces. -/
theorem of_first (h : CoversConvergence P) (hw : ∀ V : Set X, P V → FirstCountableTopology V) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  h.of_csStar fun V hv ↦ @CountableCsStar.of_first _ _ (hw V hv)

end Transversal.CoversConvergence

end TopologyByExample.Alpha
