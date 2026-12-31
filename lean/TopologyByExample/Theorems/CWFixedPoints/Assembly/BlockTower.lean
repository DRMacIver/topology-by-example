/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Sequence
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.AddCell
public import TopologyByExample.Theorems.CWFixedPoints.Graph.GraphStage
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A block of Euler characteristic zero admits a fixed point free map

Index the cells in order of dimension. The defining incidence relation
of the block gives connectivity by links through cells and shared
intervals in the graph. Each vertex lies on an attaching map, and
the graph of the block uses only edges having access to high cells.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Cells X} {B : Set C.H} {n : ℕ}

namespace Sequence

variable (S : C.Sequence B n)

/-- A stage with the subspace topology. -/
def stage (k : ℕ) : Stage X where
  carrier := S.part k
  compact := isCompact_iff_compactSpace.mp (S.compact k)
  cw := S.cw k
  nonempty := (S.nonempty k).to_subtype
  incl := ⟨Subtype.val, continuous_subtypeVal⟩
  inj := Subtype.val_injective

/-- The sequence of disk attachments constructing the block. -/
def tower : Tower X n where
  stage := S.stage
  dim i := (S.disk i).dim
  high i := (S.disk i).high
  step i := (S.disk i).attachment (S.compact _).isClosed (S.wall i) (S.off i) (S.next i)
  comm _ _ := rfl

/-- Initial graph of the block. -/
abbrev graph : EdgeSpace (S.tower.stage 0).carrier := (C.graph B).graph

theorem reachable {e : (C.graph B).E} {i : Fin n} {x : ℝ}
    (h : x ∈ reach ((C.graph B).edge e) (S.disk i).wall) :
    x ∈ reach (S.tower.edge S.graph e) (S.tower.wall i) := by
  refine reach_reparam (e := (C.graph B).edge e) (Homeomorph.refl ℝ) ?_ h.1 h
  intro t ht
  change (C.graph B).edge e (clamp t) = (C.graph B).edge e t
  rw [clamp_val ⟨t, Ioo_subset_Icc_self ht⟩]

theorem edge_access (e : S.graph.E) (r : ℝ) (hr : r < 1) :
    ∃ i, ∃ x ∈ reach (S.tower.edge S.graph e) (S.tower.wall i), r < x := by
  obtain ⟨j, hj, x, hx, h⟩ := C.graph_access S.block e hr
  obtain ⟨i, rfl⟩ := S.index hj
  exact ⟨i, x, S.reachable hx, h⟩

theorem vertex_access (v : S.graph.V) :
    ∃ i, (S.tower.stage 0).incl (S.graph.vertex v) ∈ range (S.tower.wall i) := by
  obtain ⟨j, hj, h, -⟩ := C.base_wall (B := B) v.property.2
  obtain ⟨i, rfl⟩ := S.index hj
  exact ⟨i, h⟩

theorem link (i j : Fin n)
    (h : C.direct (S.label i) (S.label j) ∨ C.overlap (S.label i) (S.label j)) :
    S.tower.linked i j ∨ S.tower.shared S.graph i j := by
  rcases h with ⟨hl, b, s, hb, hs⟩ | h
  · refine Or.inl ⟨S.before hl, b, s, hb, fun t ↦ ?_⟩
    exact (hs t).trans ((S.disk i).attachment_chart (S.compact _).isClosed
      (S.wall i) (S.off i) (S.next i) (b t)).symm
  obtain ⟨e, x, hx, hx'⟩ := C.graph_overlap S.block (S.member i) h
  exact Or.inr ⟨e, x, S.reachable hx, S.reachable hx'⟩

theorem connected (i j : Fin n) :
    Relation.EqvGen (fun i j ↦ S.tower.linked i j ∨ S.tower.shared S.graph i j) i j := by
  have h : S.label j ∈ C.block (S.label i) :=
    (C.block_eq S.block (S.member i)).ge (S.member j)
  change Relation.EqvGen _ _ _ at h
  generalize hi : S.label i = a at h
  generalize hj : S.label j = b at h
  induction h generalizing i j with
  | rel a b he =>
    subst a b
    exact Relation.EqvGen.rel _ _ (S.link i j he)
  | refl a =>
    have h' := S.inj (hi.trans hj.symm)
    subst j
    exact Relation.EqvGen.refl _
  | symm a b _ ih => exact Relation.EqvGen.symm _ _ (ih j i hj hi)
  | trans a b c he _ ih ih' =>
    obtain ⟨k, hk⟩ := S.index (C.block_closed S.block (hi ▸ S.member i) he)
    exact Relation.EqvGen.trans _ _ _ (ih i k hi hk) (ih' k j hk hj)

theorem motion (hχ : EulerCharacteristicZeroSpace (S.part n)) :
    ¬ FixedPointProperty (S.part n) :=
  S.tower.graph_motion S.graph S.vertex_access S.edge_access S.connected hχ

end Sequence

variable (C)

theorem cw_body (hb : B ∈ C.blocks) : CWComplexSpace (C.body B) := by
  obtain ⟨n, ⟨S⟩⟩ := C.exists_sequence hb
  rw [← S.last]
  exact S.cw n

theorem motion_body (hb : B ∈ C.blocks) (hχ : EulerCharacteristicZeroSpace (C.body B)) :
    ¬ FixedPointProperty (C.body B) := by
  obtain ⟨_, ⟨S⟩⟩ := C.exists_sequence hb
  rw [← S.last] at hχ ⊢
  exact S.motion hχ

assert_standard_axioms motion_body

end TopologyByExample.FixedPointIndex.Cells
