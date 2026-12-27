/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTrimmed

/-!
# Finite and countable cutoffs characterise covering properties

Passing to all higher levels of a cutoff gives a basis. A
point-countable basis, a point-countable refinement for every
open cover and a countable cutoff are thus equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set TopologicalSpace Space

variable {K : Type} (M : Data K)

theorem metacompact_iff : MetacompactSpace M.Space ↔ M.FiniteCuts := by
  refine ⟨M.finiteCuts_of_metacompact, ?_⟩
  rintro ⟨f, hf⟩
  constructor
  intro U ho hc
  obtain ⟨g, h, hs⟩ := M.trim_refinement f ho hc
  refine ⟨_, h.isOpen, h.cover, fun p ↦ ?_, h.refines⟩
  have hp := M.trim_finite g (fun u ↦ (hf u).subset (hs u)) p
  exact (hp.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩

theorem metaLindelof_iff : MetaLindelofSpace M.Space ↔ M.CountableCuts := by
  refine ⟨M.countableCuts_of_metaLindelof, ?_⟩
  rintro ⟨f, hf⟩
  constructor
  intro U ho hc
  obtain ⟨g, h, hs⟩ := M.trim_refinement f ho hc
  exact ⟨fun _ ↦ _, fun _ ↦ h, M.trim_countable g fun u ↦ (hf u).mono (hs u)⟩

theorem pointCountable_iff : M.PointCountable ↔ M.CountableCuts := by
  refine ⟨M.countableCuts_of_pointCountable, ?_⟩
  rintro ⟨f, hf⟩
  let g (k : ℕ) (x : ℕ → K) := max (f x) k
  let B (k : ℕ) := range (M.trim (g k))
  refine ⟨⋃ k, B k, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun p ↦ ?_⟩
  · intro v h
    obtain ⟨k, x, rfl⟩ := mem_iUnion.mp h
    exact (M.trim_open _ x).1
  · intro p V hp ho
    obtain ⟨k, _, hk⟩ := (M.cell_basis p).mem_iff.mp (ho.mem_nhds hp)
    refine ⟨_, mem_iUnion.mpr ⟨k, mem_range_self p⟩, (M.trim_open _ p).2, ?_⟩
    cases p with
    | tip x => exact (basic_mono (le_max_right _ _)).trans hk
    | node u => exact hk
  have hc (k : ℕ) : {v ∈ B k | p ∈ v}.Countable := by
    refine M.trim_countable (g k) ?_ p
    intro u
    refine Set.Countable.mono ?_ (hf u)
    intro x hx
    exact ⟨(le_max_left _ _).trans hx.1, hx.2⟩
  refine (countable_iUnion hc).mono ?_
  rintro v ⟨hv, hp⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨k, hk, hp⟩

end TopologyByExample.TransversalFans.Data
