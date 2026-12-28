/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MovingSubspaces
public import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.Connected.Clopen

/-!
# Paths through a graph with moving fibres

A local product chart over a path connected neighbourhood lets
each point of one fibre reach the other fibres by paths. This
globalises over a connected base even when none of the fibres
is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
  {G : Set (P × X)} {A D : Set P} {S : Set X} {H : P → X ≃ₜ X}
  {a b : P} {x : X}

/-- Transport a point along a path using an ambient motion. -/
theorem MovesFibres.exists_joinedIn (h : MovesFibres G D S H) (hab : JoinedIn D a b)
    (hx : (a, x) ∈ G) : ∃ y, (b, y) ∈ G ∧ JoinedIn G (a, x) (b, y) := by
  let u := (H a).symm x
  have e : H a u = x := (H a).apply_symm_apply x
  have hu : u ∈ S := (h.mem a hab.mem.1 u).mp (by rwa [e])
  let f : P → P × X := fun p ↦ (p, H p u)
  have hf : ContinuousOn f D := continuousOn_id.prodMk <|
    h.continuousOn.comp (continuousOn_id.prodMk continuousOn_const)
      (fun p hp ↦ ⟨hp, mem_univ u⟩)
  have hs : f '' D ⊆ G := image_subset_iff.mpr fun p hp ↦ (h.mem p hp u).mpr hu
  refine ⟨H b u, (h.mem b hab.mem.2 u).mpr hu, ?_⟩
  simpa only [f, e] using (hab.map hf).mono hs

/-- If a graph has local product charts over path connected
neighbourhoods then every path component meeting one fibre meets
all fibres in the same connected region. -/
theorem exists_joinedIn_of_locally_movesFibres (hc : IsPreconnected A)
    (h : ∀ p ∈ A, ∃ D ∈ 𝓝[A] p, IsPathConnected D ∧ ∃ S H, MovesFibres G D S H)
    (ha : a ∈ A) (hb : b ∈ A) (hx : (a, x) ∈ G) :
    ∃ y, (b, y) ∈ G ∧ JoinedIn G (a, x) (b, y) := by
  let R : P → P → Prop := fun p q ↦ ∀ u, (p, u) ∈ G →
    ∃ v, (q, v) ∈ G ∧ JoinedIn G (p, u) (q, v)
  refine hc.induction₂' R ?_ ?_ ha hb x hx
  · intro p hp
    obtain ⟨U, hu, hU, T, F, hf⟩ := h p hp
    filter_upwards [hu] with q hq
    have hpq := hU.joinedIn p (mem_of_mem_nhdsWithin hp hu) q hq
    exact ⟨fun _ ↦ hf.exists_joinedIn hpq, fun _ ↦ hf.exists_joinedIn hpq.symm⟩
  · intro p q r _ _ _ hpq hqr u hu
    obtain ⟨v, hv, huv⟩ := hpq u hu
    obtain ⟨w, hw, hvw⟩ := hqr v hv
    exact ⟨w, hw, huv.trans hvw⟩

end TopologyByExample
