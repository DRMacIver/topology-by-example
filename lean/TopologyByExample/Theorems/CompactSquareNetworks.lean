/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactExamples
public import TopologyByExample.Spaces.CayleyProfiniteExamples

/-!
# Paths and connected neighbourhoods in compact labelled networks

A compact network of rigid squares is path connected as soon as some edge joins each source to
each target. It is never locally connected, since the open edges are the components of an open
subset, while infinitely many edges accumulate.

## Main results

* `TopologyByExample.Cayley.Compact.Diagram.pathPreconnected`
* `TopologyByExample.Cayley.Compact.Diagram.not_locallyConnected`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Cayley.Compact

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)

/-- If every source is joined to every target by an edge, then the network is path connected. -/
theorem pathPreconnected (h : ∀ b c, ∃ e, D.endpoint false e = b ∧ D.endpoint true e = c) :
    PathPreconnectedSpace D.Point := by
  let := RigidSquare.pathPreconnectedSpace
  have edge (e : E) (x y : RigidSquare) : Joined (D.put e x) (D.put e y) :=
    (PathPreconnectedSpace.joined x y).map (D.continuous_put e)
  have across (b c : B) : Joined (D.vertex false b) (D.vertex true c) := by
    obtain ⟨e, rfl, rfl⟩ := h b c
    rw [← D.put_pin, ← D.put_pin]
    exact edge e _ _
  have source (z : D.Point) : ∃ b, Joined (D.vertex false b) z := by
    obtain ⟨⟨e, x⟩, rfl⟩ := D.surj z
    refine ⟨D.endpoint false e, ?_⟩
    rw [← D.put_pin]
    exact edge e _ _
  constructor
  intro x y
  obtain ⟨b, hb⟩ := source x
  obtain ⟨c, hc⟩ := source y
  exact hb.symm.trans ((across b b).trans ((across c b).symm.trans hc))

/-- A network with an edge is not locally connected. Otherwise its open edges would be open, so
the compact space of edges would be discrete and hence finite. -/
theorem not_locallyConnected [CompactSpace E] [TotallySeparatedSpace E] (e : E) :
    ¬LocallyConnectedSpace D.Point := by
  intro hl
  have strips (f : E) : IsOpen (D.strip f) := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨W, ⟨ho, hm, hc⟩, hW⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      ((D.open_zone univ isOpen_univ).mem_nhds (D.strip_zone f hx))
    refine Filter.mem_of_superset (ho.mem_nhds hm) fun y hy ↦ ?_
    obtain ⟨g, hg⟩ := D.cover (hW hy)
    obtain rfl := D.constant_edge hc.isPreconnected hW ⟨x, hm, hx⟩ ⟨y, hy, hg⟩
    exact hg
  have hd : DiscreteTopology E := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro f
    obtain ⟨-, ⟨x, hx, -⟩⟩ := (D.strip_inside f ▸ D.connected_strip f).nonempty
    have hc : Continuous (fun g ↦ D.put g x) :=
      D.quotient.continuous.comp (continuous_id.prodMk continuous_const)
    have hp : D.put f x ∈ D.strip f := by
      rw [D.strip_inside]
      exact mem_image_of_mem _ hx
    convert (strips f).preimage hc using 1
    ext g
    simp only [mem_singleton_iff, mem_preimage]
    refine ⟨fun h ↦ h ▸ hp, fun h ↦ ?_⟩
    rcases D.put_cases g x with ⟨i, hi⟩ | hi
    · rw [hi, D.put_pin] at h
      exact (show False from h).elim
    · rw [D.put_edge g x hi] at h
      exact h
  have := finite_of_compact_of_discrete (X := E)
  exact D.many false (D.endpoint false e) (Set.toFinite _).countable

/-- Path connectedness and failure of local connectedness for compact labelled networks. -/
theorem paths_and_localConnectedness [CompactSpace E] [TotallySeparatedSpace E] :
    ((∀ b c, ∃ e, D.endpoint false e = b ∧ D.endpoint true e = c) →
      PathPreconnectedSpace D.Point) ∧ (Nonempty E → ¬LocallyConnectedSpace D.Point) :=
  ⟨D.pathPreconnected, fun ⟨e⟩ ↦ D.not_locallyConnected e⟩

end Diagram

namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)
  [CompactSpace B] [T2Space B]

/-- The limit arrows join every pair of points on opposite sides. -/
theorem exists_arrow (b c : B) :
    ∃ e, A.diagram.endpoint false e = b ∧ A.diagram.endpoint true e = c := by
  let f (e : A.Arrows) : B × B := (A.endpoint false e, A.endpoint true e)
  have hf : Continuous f := (A.endpoint_cont false).prodMk (A.endpoint_cont true)
  have hd : DenseRange f := by
    refine (A.dense.prodMap A.dense).mono ?_
    rintro _ ⟨⟨g, k⟩, rfl⟩
    exact ⟨A.arrow g k (fun _ ↦ false), rfl⟩
  have hs : Surjective f := by
    rw [← range_eq_univ, ← (isCompact_range hf).isClosed.closure_eq]
    exact hd.closure_range
  obtain ⟨e, he⟩ := hs (b, c)
  exact ⟨e, congrArg Prod.fst he, congrArg Prod.snd he⟩

/-- The compact network of a group orbit is path connected. -/
theorem pathPreconnected : PathPreconnectedSpace A.Space :=
  A.diagram.pathPreconnected A.exists_arrow

/-- The compact network of a group orbit is not locally connected. -/
theorem not_locallyConnected [TotallyDisconnectedSpace B] : ¬LocallyConnectedSpace A.Space :=
  A.diagram.not_locallyConnected (A.arrow 1 1 (fun _ ↦ false))

end Orbit

namespace Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- The network of a profinite group is path connected. -/
theorem pathPreconnected : PathPreconnectedSpace (Space G n) :=
  (diagram G n).pathPreconnected fun b c ↦ ⟨(b, c, fun _ ↦ false), rfl, rfl⟩

/-- The network of a profinite group is not locally connected. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace (Space G n) :=
  (diagram G n).not_locallyConnected (.inl 1, .inl 1, fun _ ↦ false)

end Profinite

end TopologyByExample.Cayley.Compact
