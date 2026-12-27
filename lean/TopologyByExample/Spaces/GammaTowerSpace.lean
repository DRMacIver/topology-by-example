/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerModels

/-!
# The γℕ-space of an increasing chain

The ordinary ordinal trace extension gives the required topology.
The labels are the prescribed sets, including all finite exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology CompactTraces

variable (C : Chain)

/-- The associated ordinal trace extension. -/
def system : OrdinalData := ⟨usual, C.trace, C.valid⟩

/-- The γℕ-space of the chain. -/
abbrev Space := C.system.Space

/-- The closed ordinal copy and the dense isolated integers. -/
def marked : Presentation OmegaOne C.Space :=
  (presentation C.system.data).along (usual.homeo usual_ordinary)

/-- The index of an interval in the compact open base. -/
def slot (p : OmegaOne × OmegaOne) : usual.base := ⟨_, mem_range_self p⟩

theorem trace_slot (p : OmegaOne × OmegaOne) : C.trace (slot p) = C.label p :=
  C.label_unique (piece_ends (slot p))

/-- The compact lift after deleting a finite initial set of integers. -/
def block (p : OmegaOne × OmegaOne) (k : ℕ) : Set C.Space :=
  C.system.data.patch (slot p) k

theorem old_mem (p : OmegaOne × OmegaOne) (k : ℕ) (x : OmegaOne) :
    C.marked.old x ∈ C.block p k ↔ x ∈ interval p := piece_test p x

theorem added_mem (p : OmegaOne × OmegaOne) (k n : ℕ) :
    C.marked.added n ∈ C.block p k ↔ n ∈ C.label p ∧ k ≤ n := by
  change n ∈ C.trace (slot p) ∧ k ≤ n ↔ _
  rw [trace_slot]

theorem block_open (p : OmegaOne × OmegaOne) (k : ℕ) : IsOpen (C.block p k) :=
  C.system.data.patch_open _ k

theorem block_compact (p : OmegaOne × OmegaOne) (k : ℕ) : IsCompact (C.block p k) :=
  MooreTraces.Data.compact_patch (C.system.compact_basic _) k

theorem old_preimage (p : OmegaOne × OmegaOne) (k : ℕ) :
    C.marked.old ⁻¹' C.block p k = interval p :=
  Set.ext (C.old_mem p k)

theorem integer_preimage (p : OmegaOne × OmegaOne) :
    C.marked.added ⁻¹' C.block p 0 = C.label p := by
  ext n
  rw [mem_preimage, added_mem, and_iff_left (Nat.zero_le n)]

theorem hitting : C.system.Hitting ↔ C.Hits := by
  constructor
  · intro h S hs
    obtain ⟨i, hi⟩ := h _ hs
    exact ⟨(ends i).1, fun hf ↦ hi (hf.subset fun _ hn ↦ ⟨hn.1, hn.2.1⟩)⟩
  intro h S hs
  obtain ⟨i, hi⟩ := h _ hs
  refine ⟨slot (i, i), ?_⟩
  change (S ∩ C.trace (slot (i, i))).Infinite
  rwa [trace_slot, label_diag]

theorem countably_compact : CountablyCompactSpace C.Space ↔ C.Hits :=
  C.system.countably_compact_iff.trans ((and_iff_right usual_ordinary).trans C.hitting)

theorem pseudocompact : PseudocompactSpace C.Space ↔ C.Hits :=
  C.system.pseudocompact_iff.trans C.hitting

end TopologyByExample.GammaTowers.Chain
