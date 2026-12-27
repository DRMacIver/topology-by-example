/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Gaps

/-!
# A compact family of planar sections over Cantor space

Start with a unit square over each code. Delete an open rectangle
for every admitted word. The horizontal strip index records the word
length, while the vertical gap identifies the word. Openness of each
tree test makes the remaining set closed even as the code varies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- Plane containing each section. -/
abbrev Plane := ℝ × ℝ

/-- The unit square. -/
def square : Set Plane := Icc 0 1 ×ˢ Icc 0 1

/-- The open rectangle to be deleted when a node is present. For the
empty word the horizontal interval is empty. -/
def hole (u : Word) : Set Plane :=
  Ioo (edge (u.length - 1)) (edge u.length) ×ˢ (gap u).inside

/-- The closed planar section over a code. -/
def fibre (z : Cantor) : Set Plane :=
  square ∩ {p | ∀ u, ¬(tree z u ∧ p ∈ hole u)}

/-- The whole compactum before embedding into three-space. -/
def carrier : Set (Cantor × Plane) := {q | q.2 ∈ fibre q.1}

/-- The distinguished bottom point whose membership in the kernel
will be equivalent to well-foundedness. -/
def tip : Plane := (1, 0)

theorem tip_mem (z : Cantor) : tip ∈ fibre z := by
  refine ⟨⟨⟨zero_le_one, le_rfl⟩, ⟨le_rfl, zero_le_one⟩⟩, fun u h ↦ ?_⟩
  exact (edge_lt _).not_ge h.2.1.2.le

theorem carrier_closed : IsClosed carrier := by
  have hs : IsClosed square := isClosed_Icc.prod isClosed_Icc
  have hh (u) : IsOpen (hole u) := isOpen_Ioo.prod isOpen_Ioo
  have hf (u) : IsClosed {q : Cantor × Plane | ¬(tree q.1 u ∧ q.2 ∈ hole u)} :=
    ((tree_open u).prod (hh u)).isClosed_compl
  change IsClosed ({q : Cantor × Plane | q.2 ∈ square} ∩
    {q | ∀ u, ¬(tree q.1 u ∧ q.2 ∈ hole u)})
  exact IsClosed.inter (hs.preimage continuous_snd) (by
    simpa only [ofPred_forall] using isClosed_iInter hf)

theorem carrier_compact : IsCompact carrier :=
  (isCompact_univ.prod (isCompact_Icc.prod isCompact_Icc)).of_isClosed_subset
    carrier_closed fun _ h ↦ ⟨mem_univ _, h.1⟩

theorem fibre_closed (z : Cantor) : IsClosed (fibre z) :=
  carrier_closed.preimage (continuous_const.prodMk continuous_id)

theorem fibre_compact (z : Cantor) : IsCompact (fibre z) :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset (fibre_closed z) inter_subset_left

/-- A continuous map tracing the distinguished points of the sections. -/
def marker (z : Cantor) : carrier := ⟨(z, tip), tip_mem z⟩

theorem continuous_marker : Continuous marker :=
  (continuous_id.prodMk continuous_const).subtype_mk _

end TopologyByExample.JacksonMauldin
