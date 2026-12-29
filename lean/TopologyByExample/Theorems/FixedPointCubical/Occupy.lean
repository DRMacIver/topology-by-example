/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Frontier

/-!
# The octants occupied by a solid

Take the union of the local masks of the blocks meeting the point.
Their common preferred directions make this a monotone mask. A
coordinate used by the mask occurs on a face through the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

/-- Octants occupied by at least one incident block. -/
def occupy (π : X → Pt) (V : ι → Set X) (P : ι → Block) (x : X) : Mask :=
  fun b ↦ ∃ i, x ∈ brick π V P i ∧ (P i).mask (π x) b

omit [MetricSpace X] in
theorem occupy_uses (hl : (occupy π V P x).uses l) :
    ∃ i, x ∈ brick π V P i ∧ (π x l = (P i).lo l ∨ π x l = (P i).hi l) := by
  obtain ⟨b, s, ⟨i, hi, hb⟩, ht⟩ := hl
  exact ⟨i, hi, Block.uses ⟨b, s, hb, fun h ↦ ht ⟨i, hi, h⟩⟩⟩

namespace Packed

variable (h : Packed π U A V P)

include h

theorem inc (x : X) : (occupy π V P x).Inc (polar (normals P) (π x)) := by
  rintro _ ⟨i, hi, hb⟩ l
  exact ⟨i, hi, h.generic.inc i _ hb l⟩

theorem brick_near (i : ι) (x : X) :
    ∀ᶠ y in 𝓝 x, y ∈ brick π V P i ↔ x ∈ brick π V P i ∧
      (P i).mask (π x) (fill (dir (π x) (π y)) (polar (normals P) (π x))) := by
  by_cases hx : x ∈ brick π V P i
  · have hn := Block.near hx.2 (h.generic.preferred i (π x))
    filter_upwards [h.sheet.continuous.continuousAt.eventually hn,
      (h.source i).mem_nhds hx.1] with y hy hv
    exact ⟨fun hz ↦ ⟨hx, hy.mp hz.2⟩, fun hz ↦ ⟨hv, hy.mpr hz.2⟩⟩
  filter_upwards [(h.compact_brick i).isClosed.isOpen_compl.mem_nhds hx] with y hy
  exact iff_of_false hy fun hz ↦ hx hz.1

variable [Finite ι]

theorem model (x : X) : Model π (solid π V P) x (occupy π V P x).meets := by
  filter_upwards [eventually_all.mpr fun i ↦ h.brick_near i x] with y hy
  rw [solid, mem_iUnion, (h.inc x).test]
  exact exists_congr hy

theorem boundary (x : X) : Model π (frontier (solid π V P)) x (occupy π V P x).wall :=
  (h.model x).boundary h.sheet h.compact.isClosed (h.inc x)

theorem active (hx : x ∈ locus π (frontier (solid π V P)) l) :
    ∃ i, x ∈ brick π V P i ∧ (π x l = (P i).lo l ∨ π x l = (P i).hi l) := by
  rw [locus, mem_ofPred_eq, (h.boundary x).test h.sheet, Mask.active_wall] at hx
  exact occupy_uses hx

theorem orthogonal : Orthogonal π (frontier (solid π V P)) := by
  refine ⟨h.compact.of_isClosed_subset isClosed_frontier h.compact.isClosed.frontier_subset,
    fun x ↦ ?_, fun x l hx ↦ ?_⟩
  · rw [(h.boundary x).test h.sheet]
    exact h.boundary x
  obtain ⟨i, -, he | he⟩ := h.active hx
  · exact he.symm ▸ (P i).low l
  exact he.symm ▸ (P i).high l

theorem directed : Directed π (frontier (solid π V P)) (normals P) :=
  fun x _ ↦ ⟨_, h.inc x, h.boundary x⟩

end Packed

end TopologyByExample.FixedPointIndex.Cubical
