/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerSpace
public import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# Clopen separations for closed sets

At most one member of a disjoint closed pair can have an unbounded
ordinal trace. Separate a compact part of the other member first.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology


variable (C : Chain)

theorem clopen_bounded {F H : Set C.Space} (hf : IsClosed F) (hh : IsClosed H)
    (hd : Disjoint F H) (hb : BddAbove (C.marked.old ⁻¹' F)) :
    ∃ U, IsClopen U ∧ F ⊆ U ∧ H ⊆ Uᶜ := by
  obtain ⟨a, ha⟩ := hb
  let W := C.block (a, a) 0
  have hc : IsCompact W := C.block_compact _ _
  have ho : IsOpen W := C.block_open _ _
  have he : IsOpen (F \ W) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases C.marked.covers y with ⟨x, rfl⟩ | ⟨n, rfl⟩
    · apply (hy.2 _).elim
      rw [show W = _ from rfl, old_mem, interval_diag]
      exact ha hy.1
    exact mem_of_superset ((C.marked.isolated n).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  have := C.system.clopen_basis
  obtain ⟨U, hu, hs, ht⟩ := SatV3.exists_isClopen_of_isCompact
    (hc.of_isClosed_subset (hf.inter hc.isClosed) inter_subset_right)
    hh (hd.mono_left inter_subset_left)
  refine ⟨U ∪ (F \ W), hu.union ⟨hf.sdiff ho, he⟩, ?_, fun y hy ↦ ?_⟩
  · intro y hy
    by_cases h : y ∈ W
    · exact Or.inl (hs ⟨hy, h⟩)
    exact Or.inr ⟨hy, h⟩
  exact fun h ↦ h.elim (ht hy) (fun h' ↦ disjoint_left.mp hd h'.1 hy)

theorem clopen_separation : UltranormalSpace C.Space := by
  constructor
  intro F H hf hh hd
  rcases C.marked.disjoint_bound hf hh hd with h | h
  · exact C.clopen_bounded hf hh hd h
  obtain ⟨U, hu, hs, ht⟩ := C.clopen_bounded hh hf hd.symm h
  exact ⟨Uᶜ, hu.compl, ht, by rwa [compl_compl]⟩

end TopologyByExample.GammaTowers.Chain
