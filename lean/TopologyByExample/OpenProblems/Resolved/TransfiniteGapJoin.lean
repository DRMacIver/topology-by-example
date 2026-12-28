/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapDescent
import Mathlib.Tactic

/-!
# Compact binary joins

Above each point join the permitted vertices of a binary cover to the
permitted vertices of a second finite cover. The fibre is a connected
bipartite graph. Each edge is a straight segment.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Join
open Set Topology
open scoped unitInterval

variable {X J : Type} [TopologicalSpace X] (f : X → Z) (S : Labels Bit) (T : Labels J)

/-- A signed coordinate for the binary side and weights for the fine side. -/
abbrev Room (J : Type) := ℝ × (J → ℝ)

/-- The binary vertices have opposite signs. -/
def low (J : Type) (i : Bit) : Room J := (if i = 0 then -1 else 1, 0)

/-- The fine vertices have disjoint supports. -/
def high (j : J) : Room J := by
  classical
  exact (0, fun k ↦ if k = j then 1 else 0)

/-- A segment joining the two types of vertices. -/
def segment (i : Bit) (j : J) (t : I) : Room J :=
  (1 - (t : ℝ)) • low J i + (t : ℝ) • high j

/-- Initial vertex. -/
theorem start (i : Bit) (j : J) : segment i j 0 = low J i := by simp [segment]

/-- Final vertex. -/
theorem finish (i : Bit) (j : J) : segment i j 1 = high j := by simp [segment]

/-- The straight segment is continuous. -/
theorem continuous_segment (i : Bit) (j : J) : Continuous (segment i j) := by
  unfold segment
  fun_prop

/-- The graph over z. -/
def graph (z : Z) : Set (Room J) :=
  {v | ∃ i j, z ∈ S.sets i ∧ z ∈ T.sets j ∧ v ∈ range (segment i j)}

/-- Every permitted binary vertex occurs. -/
theorem low_mem {z : Z} {i : Bit} (h : z ∈ S.sets i) : low J i ∈ graph S T z :=
  ⟨i, T.pick z, h, T.mem z, 0, start _ _⟩

/-- Every permitted fine vertex occurs. -/
theorem high_mem {z : Z} {j : J} (h : z ∈ T.sets j) : high j ∈ graph S T z :=
  ⟨S.pick z, j, S.mem z, h, 1, finish _ _⟩

/-- Any point is joined to a fixed binary vertex by at most two segments. -/
theorem graph_connected (z : Z) : IsPreconnected (graph S T z) := by
  apply isPreconnected_of_forall (low J (S.pick z))
  rintro v ⟨i, j, hi, hj, hv⟩
  refine ⟨range (segment (S.pick z) j) ∪ range (segment i j),
    union_subset (fun _ h ↦ ⟨_, _, S.mem z, hj, h⟩) (fun _ h ↦ ⟨_, _, hi, hj, h⟩),
    .inl ⟨0, start _ _⟩, .inr hv, ?_⟩
  exact IsPreconnected.union (high j) ⟨1, finish _ _⟩ ⟨1, finish _ _⟩
    (isPreconnected_range (continuous_segment _ _)) (isPreconnected_range (continuous_segment _ _))

/-- The total space of the new stage. -/
def total : Set (X × Room J) := {p | p.2 ∈ graph S T (f p.1)}

/-- Base points over which the whole edge is available. -/
def domain (i : Bit) (j : J) : Set X := f ⁻¹' (S.sets i ∩ T.sets j)

/-- Every edge has a closed domain. -/
theorem closed_domain (hf : Continuous f) (i : Bit) (j : J) : IsClosed (domain f S T i j) :=
  ((S.closed i).inter (T.closed j)).preimage hf

/-- Finite unions of the closed edge cylinders give a compact space. -/
theorem compact_total [CompactSpace X] [Finite J] (hf : Continuous f) :
    IsCompact (total f S T) := by
  have e : total f S T = ⋃ i, ⋃ j, domain f S T i j ×ˢ range (segment i j) := by
    ext p
    simp only [total, graph, domain, mem_ofPred_eq, mem_iUnion, mem_prod,
      mem_preimage, mem_inter_iff,
      and_assoc]
  rw [e]
  exact isCompact_iUnion fun i ↦ isCompact_iUnion fun j ↦
    (closed_domain f S T hf i j).isCompact.prod (isCompact_range (continuous_segment i j))

/-- Forget the new graph. -/
def project (x : total f S T) : X := x.val.1

/-- Projection to the preceding stage. -/
theorem continuous_project : Continuous (project f S T) := continuous_subtypeVal.fst

/-- The stage conditions persist under adding an independent graph factor. -/
theorem stage (hf : Stage f) : Stage (f ∘ project f S T) := by
  refine ⟨hf.cont.comp (continuous_project _ _ _), ?_, ?_⟩
  · intro z
    obtain ⟨x, rfl⟩ := hf.onto z
    exact ⟨⟨(x, low J (S.pick (f x))), low_mem S T (S.mem _)⟩, rfl⟩
  · intro z
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have e : Subtype.val '' ((f ∘ project f S T) ⁻¹' {z}) =
        (f ⁻¹' {z}) ×ˢ graph S T z := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        change f x.val.1 = z at hx
        subst z
        exact ⟨rfl, x.property⟩
      · rintro ⟨hx, hy⟩
        change f p.1 = z at hx
        subst z
        exact ⟨⟨p, hy⟩, rfl, rfl⟩
    rw [e]
    exact (hf.fibre z).prod (graph_connected S T z)

end Join
end TopologyByExample.OpenProblems.Resolved.Gap
