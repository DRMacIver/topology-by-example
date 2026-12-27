/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Connections
public import TopologyByExample.Spaces.MengerCells.Children

/-!
# A compact connected set spanning the anchors of a cluster

For a connected cluster, join a root anchor to every other anchor by a compact connection
of the given colour. There are finitely many such anchors, so the union is again compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

variable {n : ℕ} {s : Set (Vertex n)} {c : Bool}

private abbrev Pin (s : Set (Vertex n)) :=
  {p : Vertex n × Grid // p.1 ∈ s ∧ Incident n p.2 p.1.val}

private instance (s : Set (Vertex n)) : Finite (Pin s) := by
  let f (p : Pin s) : Vertex n × (Fin 3 → Fin (3 ^ n)) :=
    ⟨p.val.1, fun i ↦ ⟨p.val.2 i, p.property.2.1.bounds i⟩⟩
  apply Finite.of_injective f
  intro p q h
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  exact Subtype.ext (Prod.ext h₁ (funext fun i ↦ congrArg Fin.val (congrFun h₂ i)))

/-- A set contains all anchors of the given colour belonging to a cluster. -/
def Spans (K : Set MengerCurve) (s : Set (Vertex n)) (c : Bool) : Prop :=
  ∀ (v : Vertex n), v ∈ s → ∀ (u : Grid) (h : Incident n u v.val), anchor h c ∈ K

/-- Every connected cluster has a compact connected set in the given frame containing all
its anchors and avoiding the outside cells. -/
theorem compact_span (hs : (net n).Linked s) (hne : s.Nonempty) (c : Bool) :
    ∃ K : Set MengerCurve, IsCompact K ∧ IsConnected K ∧ K ⊆ inside s c ∧ Spans K s c := by
  obtain ⟨v, hv⟩ := hne
  obtain ⟨u, hu⟩ := v.property
  have h (p : Pin s) := reach_cluster hs hv p.property.1 hu p.property.2 c
  unfold Reach at h
  choose L hk hp hsub hroot hl using h
  have hroot' : (⋂ p, L p).Nonempty := ⟨_, mem_iInter.mpr hroot⟩
  refine ⟨⋃ p, L p, isCompact_iUnion hk,
    ⟨⟨_, mem_iUnion.mpr ⟨⟨(v, u), hv, hu⟩, hroot _⟩⟩, isPreconnected_iUnion hroot' hp⟩,
    iUnion_subset hsub, ?_⟩
  intro w hw a ha
  exact mem_iUnion.mpr ⟨⟨(w, a), hw, ha⟩, hl _⟩

/-- Every point in the interior frame belongs to the cluster. -/
theorem inside_subset : inside s c ⊆ cluster n s := by
  intro x hx
  obtain ⟨v, hv⟩ := boxes_cover n x
  exact mem_cluster.mpr ⟨v, hx.2 v hv, hv⟩

/-- A span of the children of a single cell lies within that cell. -/
theorem inside_siblings {v : Vertex n} : inside (siblings v) c ⊆ cell n v := by
  intro x hx
  obtain ⟨w, hw, h⟩ := mem_cluster.mp (inside_subset hx)
  exact (cell_children v _).mpr ⟨w, hw, h⟩

/-- Points in a frame internal to the children of a cell avoid every other parent cell. -/
theorem inside_parent {v : Vertex n} {x : MengerCurve} (hx : x ∈ inside (siblings v) c)
    {w : Vertex n} (hw : x ∈ cell n w) : w = v := by
  obtain ⟨z, rfl, hz⟩ := (cell_children w _).mp hw
  exact hx.2 z hz

/-- A compact span of the children meets a span of the parent by inheritance of anchors. -/
theorem Spans.inter {K L : Set MengerCurve} (h : Spans K s c) {v : Vertex n} (hv : v ∈ s)
    (h' : Spans L (siblings v) c) : (K ∩ L).Nonempty := by
  obtain ⟨u, hu⟩ := v.property
  obtain ⟨w, hw, a, ha, he⟩ := inherit_anchor hu c
  exact ⟨anchor ha c, he.symm ▸ h v hv u hu, h' w hw a ha⟩

end TopologyByExample.MengerCells
