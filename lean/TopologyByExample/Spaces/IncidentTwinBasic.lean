/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinResults

/-!
# Isolated vertices attached at both ends of an edge

Use the isolated twin pairs of a Cantor patch subspace as anchors.
Each edge of a graph on their codes contributes two new points.
Near an anchor we insist on all the sufficiently close edges of
the corresponding label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set Topology PiNat TwinPatches

/-- A choice of edges among the codes carrying isolated twins.
Only distinct ordered endpoints produce an edge. -/
structure Graph where
  /-- The retained subspace of a paired patch system. -/
  base : IsolatedTwins.Data
  /-- The allowed pairs of codes. -/
  adj : base.extra → base.extra → Prop

namespace Graph

variable (G : Graph)

/-- The old point of a specified code and label. -/
def anchor (a : G.base.extra) (i : Bool) : G.base.Space :=
  ⟨G.base.system.point (a.val, i), Or.inr a.property⟩

theorem anchor_injective {a b : G.base.extra} {i j : Bool}
    (h : G.anchor a i = G.anchor b j) : a = b ∧ i = j :=
  ⟨Subtype.ext (congrArg G.base.code h), congrArg (fun x : G.base.Space ↦ x.val.val.2) h⟩

theorem anchor_open (a : G.base.extra) (i : Bool) :
    IsOpen ({G.anchor a i} : Set G.base.Space) :=
  G.base.isolated _ a.property

/-- The edge set with the ends recorded in order. -/
abbrev Edge := {e : G.base.extra × G.base.extra // e.1 ≠ e.2 ∧ G.adj e.1 e.2}

/-- Incidence disregards the order of the endpoints. -/
def Incident (e : G.Edge) (a : G.base.extra) : Prop := a = e.val.1 ∨ a = e.val.2

/-- The number of initial bits on which the endpoints agree. -/
def level (e : G.Edge) : ℕ := firstDiff e.val.1.val e.val.2.val

theorem incident_close (e : G.Edge) (n : ℕ) (hn : n ≤ G.level e)
    {a b : G.base.extra} (ha : G.Incident e a) (hb : G.Incident e b) :
    b.val ∈ cylinder a.val n := by
  have h := (mem_cylinder_iff_le_firstDiff
    (show e.val.1.val ≠ e.val.2.val from fun h ↦ e.property.1 (Subtype.ext h)) n).mpr hn
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact self_mem_cylinder _ _
  · exact mem_cylinder_iff_eq.mpr (mem_cylinder_iff_eq.mp h).symm
  · exact h
  · exact self_mem_cylinder _ _

/-- A retained point or an isolated new point attached to one edge. -/
inductive Space
  | old (x : G.base.Space)
  | node (e : G.Edge) (i : Bool)

/-- An edge cannot be long at both endpoints relative to these cutoffs. -/
def Cutoffs : Prop :=
  ∃ n : G.base.extra → ℕ, ∀ e : G.Edge, G.level e < max (n e.val.1) (n e.val.2)

end Graph

end TopologyByExample.IncidentTwins
