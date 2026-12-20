/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyOpenEdges
public import TopologyByExample.Theorems.TinyBundle020

/-!
# Compact bipartite networks of rigid squares

Take a compact family of copies of the rigid square and identify two
marked points of each with the source and target of the corresponding
arrow. Continuous variation of the marks and the incidence maps makes
the equivalence relation closed. The two vertex classes are kept separate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Plan (inside)

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E]

/-- Bipartite incidence data. The two parts are indexed by the same
space B. The arrow labels are positive heights in the rigid square. -/
structure Diagram (B E : Type) [TopologicalSpace B] [TopologicalSpace E] where
  /-- The two endpoints, one in each part. -/
  endpoint : Bool → E → B
  /-- Height of the puncture that records the arrow label. -/
  mark : E → I
  nz : ∀ e, mark e ≠ 0
  endpoint_cont : ∀ i, Continuous (endpoint i)
  mark_cont : Continuous mark
  many : ∀ i b, ¬{e | endpoint i e = b}.Countable

namespace Diagram

variable (D : Diagram B E)

/-- Each point is one vertex or a point of a unique open edge. -/
inductive Point
  | node (i : Bool) (b : B)
  | edge (e : E) (x : RigidSquare) (hx : x ∈ inside (D.mark e))

/-- The vertex indexed by b on side i. -/
def vertex (i : Bool) (b : B) : D.Point := .node i b

/-- Square coordinate at a source or target. -/
def pin (i : Bool) (e : E) := if i then puncture 0 else puncture (D.mark e)

open Classical in
/-- Attach the two endpoints of a copy and leave all its other points distinct. -/
def put (e : E) (x : RigidSquare) : D.Point :=
  if ha : x = puncture (D.mark e) then D.vertex false (D.endpoint false e)
  else if hb : x = puncture 0 then D.vertex true (D.endpoint true e)
  else .edge e x ⟨ha, hb⟩

theorem put_edge (e : E) (x : RigidSquare) (hx : x ∈ inside (D.mark e)) :
    D.put e x = .edge e x hx := by
  simp [put, hx.1, hx.2]

theorem put_pin (i : Bool) (e : E) :
    D.put e (D.pin i e) = D.vertex i (D.endpoint i e) := by
  cases i <;> simp [put, pin, puncture_injective.ne (D.nz e).symm]

theorem vertex_injective (i : Bool) : Injective (D.vertex i) := by
  intro x y h
  exact (Point.node.inj h).2

theorem put_cases (e : E) (x : RigidSquare) :
    (∃ i, x = D.pin i e) ∨ x ∈ inside (D.mark e) := by
  by_cases ha : x = puncture (D.mark e)
  · exact Or.inl ⟨false, ha⟩
  by_cases hb : x = puncture 0
  · exact Or.inl ⟨true, hb⟩
  exact Or.inr ⟨ha, hb⟩

theorem put_eq (e f : E) (x y : RigidSquare) :
    D.put e x = D.put f y ↔ (e = f ∧ x = y) ∨
      ∃ i, x = D.pin i e ∧ y = D.pin i f ∧ D.endpoint i e = D.endpoint i f := by
  constructor
  · intro h
    rcases D.put_cases e x with ⟨i, rfl⟩ | hx <;>
      rcases D.put_cases f y with ⟨j, rfl⟩ | hy
    · rw [D.put_pin, D.put_pin] at h
      obtain ⟨rfl, he⟩ := Point.node.inj h
      exact Or.inr ⟨i, rfl, rfl, he⟩
    · rw [D.put_pin, D.put_edge _ _ hy, vertex] at h
      contradiction
    · rw [D.put_pin, D.put_edge _ _ hx, vertex] at h
      contradiction
    · rw [D.put_edge _ _ hx, D.put_edge _ _ hy] at h
      exact Or.inl (Point.edge.inj h)
  rintro (⟨rfl, rfl⟩ | ⟨i, rfl, rfl, he⟩)
  · rfl
  rw [D.put_pin, D.put_pin, he]

theorem put_injective (e : E) : Injective (D.put e) := by
  intro x y h
  rcases (D.put_eq _ _ _ _).mp h with ⟨-, he⟩ | ⟨i, rfl, rfl, -⟩
  · exact he
  rfl

/-- The map from the compact family of full edges. -/
def pack (z : E × RigidSquare) : D.Point := D.put z.1 z.2

instance topology : TopologicalSpace D.Point := .coinduced D.pack inferInstance

theorem surj : Surjective D.pack := by
  rintro (⟨i, b⟩ | ⟨e, x, hx⟩)
  · obtain ⟨e, he⟩ := show ∃ e, D.endpoint i e = b from by
      by_contra! h
      exact D.many i b (countable_empty.mono fun e he ↦ (h e he).elim)
    exact ⟨(e, D.pin i e), (D.put_pin i e).trans (congrArg (D.vertex i) he)⟩
  exact ⟨(e, x), D.put_edge e x hx⟩

theorem quotient : IsQuotientMap D.pack := ⟨⟨rfl⟩, D.surj⟩

theorem continuous_put (e : E) : Continuous (D.put e) :=
  D.quotient.continuous.comp (continuous_const.prodMk continuous_id)

theorem continuous_pin (i : Bool) : Continuous (D.pin i) := by
  have hc : Continuous puncture :=
    RigidAttachment.isClosedEmbedding_baseIncl.continuous.comp
      (continuous_const.prodMk continuous_id)
  cases i
  · exact hc.comp D.mark_cont
  exact continuous_const

local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : T2Space RigidSquare := RigidSquare.t2Space

variable [CompactSpace E] [T2Space B] [T2Space E]

instance compact : CompactSpace D.Point :=
  D.surj.compactSpace D.quotient.continuous

omit [CompactSpace E] in
private theorem closed_rel :
    IsClosed {z : (E × RigidSquare) × (E × RigidSquare) | D.pack z.1 = D.pack z.2} := by
  let A (i : Bool) := {z : (E × RigidSquare) × (E × RigidSquare) |
    z.1.2 = D.pin i z.1.1 ∧ z.2.2 = D.pin i z.2.1 ∧ D.endpoint i z.1.1 = D.endpoint i z.2.1}
  have hc (i) : IsClosed (A i) := by
    exact (isClosed_eq continuous_fst.snd ((D.continuous_pin i).comp continuous_fst.fst)).inter
      ((isClosed_eq continuous_snd.snd ((D.continuous_pin i).comp continuous_snd.fst)).inter
        (isClosed_eq ((D.endpoint_cont i).comp continuous_fst.fst)
          ((D.endpoint_cont i).comp continuous_snd.fst)))
  convert (isClosed_diagonal (X := E × RigidSquare)).union (isClosed_iUnion_of_finite hc) using 1
  ext ⟨⟨e, x⟩, f, y⟩
  simp only [mem_ofPred_eq, pack, D.put_eq, mem_union, mem_diagonal_iff, Prod.mk.injEq,
    mem_iUnion, A]

private theorem closed_pack : IsClosedMap D.pack := by
  intro A ha
  apply D.quotient.isClosed_preimage.mp
  have hc := (((ha.preimage continuous_fst).inter D.closed_rel).isCompact.image
    continuous_snd).isClosed
  convert hc using 1
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    exact ⟨(y, x), ⟨hy, he⟩, rfl⟩
  rintro ⟨⟨y, z⟩, ⟨hy, he⟩, rfl⟩
  exact ⟨y, hy, he⟩

instance t2 : T2Space D.Point := by
  have : NormalSpace D.Point :=
    normalSpace_of_closed_continuous_surjective D.quotient.continuous D.closed_pack D.surj
  have : T1Space D.Point := by
    constructor
    intro z
    obtain ⟨y, rfl⟩ := D.surj z
    simpa only [image_singleton] using D.closed_pack {y} isClosed_singleton
  infer_instance

theorem embeds (e : E) : IsClosedEmbedding (D.put e) :=
  (D.continuous_put e).isClosedEmbedding (D.put_injective e)

variable [SecondCountableTopology E]

instance secondCountable : SecondCountableTopology D.Point :=
  let := RigidSquare.secondCountableTopology
  secondCountable_of_compact_surjection D.quotient.continuous D.surj

theorem metrizable : MetrizableSpace D.Point := inferInstance

end Diagram

end TopologyByExample.Cayley.Compact
