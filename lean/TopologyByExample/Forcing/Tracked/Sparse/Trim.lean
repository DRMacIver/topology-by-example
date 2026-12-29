/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Exception.Basic
public import TopologyByExample.Forcing.Tracked.Segments
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Shrinking the prescribed wings around a node

Each wing contains at most one point of the sparse set. Avoid that
point by intersecting the wing with a basic clopen neighbourhood of the
node. The prescribed colour on this smaller set still suffices for
continuity of the track.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H D a s i : ZFSet.{u}}

private theorem avoids_wing_point (ha : a ∈ aleph1In V) (h : Splits V H a)
    (hs : s ∈ nodes V a) (hsp : Sparse V D) (hi : i ∈ ZFSet.omega) :
    ∃ U ∈ base V H a, s ∈ U ∧ ∀ x ∈ D, Wing V a s i x → x ∉ U := by
  have hm := trans aleph1In_mem ha
  have hp := mem_paths.mpr (nodes_path hs)
  by_cases hex : ∃ x ∈ D, Wing V a s i x
  · obtain ⟨x, hx, hw⟩ := hex
    have hnode := hw.node ha hs hi
    obtain ⟨U, hu, hsu, hxu⟩ := h.separate hm (isOrdinal_aleph1In.mem ha) hp
      (mem_paths.mpr (nodes_path hnode)) (by
        rw [nodes_full hs, nodes_full hnode]
        exact (hw.ne hs).symm)
    exact ⟨U, hu, hsu, fun _ hy hw' ↦ (hsp.wing ha hs hi hx hy hw hw') ▸ hxu⟩
  exact ⟨_, base_top h.mem hm, hp, fun x hx hw ↦ (hex ⟨x, hx, hw⟩).elim⟩

/-- A table of prescribed subsets of wings, with a clopen neighbourhood
witnessing each restriction. -/
theorem exists_trimmed (ha : a ∈ aleph1In V) (h : Splits V H a) (hs : s ∈ nodes V a)
    (hD : D ∈ V) (hsp : Sparse V D) :
    ∃ C ∈ V, ∀ i ∈ ZFSet.omega, ∃ U ∈ base V H a, s ∈ U ∧
      (∀ x ∈ D, Wing V a s i x → x ∉ U) ∧
      ∀ x, x ∈ apply C i ↔ x ∈ U ∧ Wing V a s i x := by
  have hK := paths_mem (V := V)
  have hR := branches_mem (V := V)
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  have hm := trans aleph1In_mem ha
  have hB := base_mem h.mem hm
  have hsm := (nodes_path hs).mem
  obtain ⟨C, hc, hf, he⟩ := exists_selector_of_definable hw (powersetIn_mem hK)
    (P := fun i E ↦ ∃ U ∈ base V H a, s ∈ U ∧ (∀ x ∈ D, Wing V a s i x → x ∉ U) ∧
      ∀ x ∈ paths V, x ∈ E ↔ x ∈ U ∧ Wing V a s i x)
    (by unfold Wing Segment mark; zfdef) fun i hi ↦ by
      obtain ⟨U, hu, hsu, ht⟩ := avoids_wing_point ha h hs hsp hi
      have hm' := trans hB hu
      have hi' := trans hw hi
      let E := ZFSet.sep (Wing V a s i) U
      have hE : E ∈ V := sep_mem_of_definable (by unfold Wing Segment mark; zfdef) hm'
      exact ⟨E, (mem_powersetIn hK).mpr ⟨hE, fun _ hz ↦ base_sub hu (ZFSet.sep_subset hz)⟩,
        U, hu, hsu, ht, fun _ _ ↦ ZFSet.mem_sep⟩
  refine ⟨C, hc, fun i hi ↦ ?_⟩
  obtain ⟨U, hu, hsu, ht, heq⟩ := he i hi
  have hsub := ((mem_powersetIn hK).mp (apply_mem_codomain hf hi)).2
  exact ⟨U, hu, hsu, ht, fun x ↦ ⟨fun hx ↦ (heq x (hsub hx)).mp hx,
    fun hx ↦ (heq x (base_sub hu hx.1)).mpr hx⟩⟩

end TopologyByExample.Forcing.Tracked
