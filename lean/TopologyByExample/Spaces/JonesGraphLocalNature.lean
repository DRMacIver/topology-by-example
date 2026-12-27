/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPinning
public import TopologyByExample.Spaces.JonesGraphDense
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Neither local connectedness nor strong local homogeneity

Away from a horizontal level there are no nontrivial connected
pieces and no nonidentity homeomorphisms supported there. Every
point has such a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Example

variable (A : Example)

theorem punctured_open {V : Set A.graph} (ho : IsOpen V) {x} (hx : x ∈ V) :
    ∃ z ∈ V, z ≠ x := by
  obtain ⟨z, hz, hn⟩ := BernsteinRecursion.exists_outside (A.open_card ho ⟨x, hx⟩)
    ((Cardinal.le_aleph0_iff_set_countable.mpr (countable_singleton x)).trans_lt
      Cardinal.aleph0_lt_continuum)
  exact ⟨z, hz, hn⟩

theorem local_obstruction (x : A.graph) :
    ∃ W : Set A.graph, IsOpen W ∧ x ∈ W ∧
      (∀ V ⊆ W, IsPreconnected V → V.Subsingleton) ∧
      ∀ e : A.graph ≃ₜ A.graph, (∀ z, z ∉ W → e z = z) → e = Homeomorph.refl _ := by
  obtain ⟨y, hy⟩ := exists_ne x.val.2
  let W := {p : A.graph | p.val.2 ≠ y}
  have ho : IsOpen W := isOpen_ne_fun continuous_subtypeVal.snd continuous_const
  exact ⟨_, ho, Ne.symm hy, fun _ h hc ↦ A.off_level y hc (fun _ hp ↦ h hp),
    fun _ h ↦ A.pins (y := y) (fun p hp ↦ h p fun hn ↦ hn hp)⟩

theorem not_locally_connected : ¬LocallyConnectedSpace A.graph := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty A.graph)
  obtain ⟨W, ho, hx, hc, -⟩ := A.local_obstruction x
  obtain ⟨V, hs, hv, hh, ht⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    x W (ho.mem_nhds hx)
  obtain ⟨z, hz, hn⟩ := A.punctured_open hv hh
  exact hn (hc V hs ht.isPreconnected hz hh)

theorem not_strong_local : ¬StronglyLocallyHomogeneousSpace A.graph := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty A.graph)
  obtain ⟨W, ho, hx, -, he⟩ := A.local_obstruction x
  obtain ⟨V, hv, hh, hs, ht⟩ := h.out x W ho hx
  obtain ⟨z, hz, hn⟩ := A.punctured_open hv hh
  obtain ⟨e, hm, hg⟩ := ht z hz x hh
  rw [he e (fun p hp ↦ hg _ fun h ↦ hp (hs h))] at hm
  exact hn hm

end Example

end TopologyByExample.JonesGraph
