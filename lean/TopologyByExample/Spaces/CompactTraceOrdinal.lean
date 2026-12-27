/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceReconstruction
public import TopologyByExample.Spaces.CompactTraceEven
public import TopologyByExample.Spaces.OrdinalPatchProfile

/-!
# Integer traces on compact ordinal patches

Each compact ordinal patch system admits a trace extension in ZFC.
Under CH it also admits one meeting every infinite subset of the integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology TopologicalSpace Filter Cardinal OrdinalPatches

/-- An ordinal patch system and a trace assignment on its canonical base. -/
structure OrdinalData where
  /-- The ordinal remainder. -/
  patches : System
  /-- The assignment of integers to compact open sets. -/
  labels : Labels patches.base

namespace OrdinalData

variable (M : OrdinalData)

/-- Underlying integer trace extension data. -/
def data : MooreTraces.Data M.patches.Space := M.labels.data M.patches.basis

/-- The ordinal trace extension. -/
abbrev Space := M.data.Space

/-- Every infinite set of integers meets a single assigned set infinitely often. -/
def Hitting : Prop := Hits M.labels.trace

theorem compact_basic (i : M.data.base) : IsCompact i.val := by
  obtain ⟨B, p, rfl⟩ := i
  exact M.patches.piece_compact p

variable (P : System)

theorem fresh : Fresh (fun i : P.base ↦ i.val) := by
  intro S hs
  obtain ⟨U, hu, hne, hd⟩ := P.fresh (F := Subtype.val '' S)
    (by rintro _ ⟨i, _, rfl⟩; exact i.property) (hs.image _)
  exact ⟨⟨U, hu⟩, hne, fun j hj ↦ hd.mono_right (subset_sUnion_of_mem
    (mem_image_of_mem _ hj))⟩

/-- One ZFC assignment leaving infinitely many integers untouched. -/
def sparse : OrdinalData :=
  let h := missing_assignment (fun i : P.base ↦ i.val) P.base_size
  ⟨P, ⟨h.choose, h.choose_spec.1⟩⟩

theorem sparse_misses : ¬(sparse P).Hitting :=
  (missing_assignment (fun i : P.base ↦ i.val) P.base_size).choose_spec.2

/-- A choice of hitting traces under CH. -/
def full (hc : continuum.{0} = ℵ₁) : OrdinalData :=
  let h := assignment hc P.base_size (fresh P)
  ⟨P, ⟨h.choose, h.choose_spec.1.traces⟩⟩

theorem full_hits (hc : continuum.{0} = ℵ₁) : (full P hc).Hitting :=
  (assignment hc P.base_size (fresh P)).choose_spec.2

theorem exists_sparse : ∃ M : OrdinalData, M.patches = P ∧ ¬ M.Hitting :=
  ⟨sparse P, rfl, sparse_misses P⟩

theorem exists_hitting (hc : continuum.{0} = ℵ₁) :
    ∃ M : OrdinalData, M.patches = P ∧ M.Hitting :=
  ⟨full P hc, rfl, full_hits P hc⟩

end OrdinalData

end TopologyByExample.CompactTraces
