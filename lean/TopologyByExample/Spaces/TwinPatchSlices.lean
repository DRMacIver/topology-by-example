/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchAllCovers
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Systems with two clopen slices

The binary coordinate can be continuous even when the space is
large and locally countable. Exact selections on individual slices
still give countable clopen refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology TopologicalSpace

/-- One of the two labelled copies of Cantor space as a set. -/
def level (M : System) (b : Bool) : Set M.Space := {x | x.val.2 = b}

/-- Continuity of the binary label. -/
def Split (M : System) : Prop := Continuous (fun x : M.Space ↦ x.val.2)

/-- Exact selections for requests confined to one of the two labels. -/
def SliceSelection (M : System) : Prop := ∀ b, M.SelectsOn (M.level b)

variable {M : System}

theorem Split.compression (h : M.Split) : SeparableCompression M.Space := by
  have hc : Continuous M.point.symm := M.continuous_code.prodMk h
  have ht := continuous_iff_le_induced.mp hc
  let f := M.point.symm
  refine ⟨⟨_, ht, ?_⟩⟩
  let : TopologicalSpace M.Space := TopologicalSpace.induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, M.point.symm.injective⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

theorem Split.level_clopen (h : M.Split) (b : Bool) : IsClopen (M.level b) :=
  (show IsClopen ({b} : Set Bool) from ⟨isClosed_discrete _, isOpen_discrete _⟩).preimage h

theorem SliceSelection.extent (h : M.SliceSelection) (S : Set M.Space) (hs : ¬S.Countable) :
    ∃ x, AccPt x (𝓟 S) := by
  have hl : ∃ b, ¬(S ∩ M.level b).Countable := by
    by_contra! hh
    have hc : (⋃ b, S ∩ M.level b).Countable := countable_iUnion hh
    refine hs (hc.mono ?_)
    intro x hx
    exact mem_iUnion.mpr ⟨x.val.2, hx, rfl⟩
  obtain ⟨b, hb⟩ := hl
  have hu : ¬(⋂ _n : ℕ, closure (M.code '' (S ∩ M.level b))).Countable := by
    rw [iInter_const]
    exact fun e ↦ large_image hb (e.mono subset_closure)
  obtain ⟨u, hm, z, hz, hn⟩ := h b _ (fun _ ↦ inter_subset_right) hu
  refine ⟨z, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨k, hk⟩ := (hz.eventually hU).exists
  exact ⟨u k, ⟨hk, (hm k).1⟩, fun e ↦ hn k (congrArg M.code e)⟩

theorem SliceSelection.refinement (h : M.SliceSelection) (hs : M.Split) : M.Refinement := by
  intro F hf he
  let G := fun b n ↦ F n ∩ M.level b
  have hv (b : Bool) : M.Refines (G b) := by
    have hc (n : ℕ) : IsClosed (G b n) := (hf n).inter (hs.level_clopen b).1
    have hg : ⋂ n, G b n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
      notMem_empty x (he ▸ mem_iInter.mpr fun n ↦ (mem_iInter.mp hx n).1)
    exact clopen_cover hc hg ((h b).closed (fun _ ↦ inter_subset_right) hc hg)
  choose W hw hp hc using hv
  refine ⟨⋃ b, (fun U ↦ U ∩ M.level b) '' W b, countable_iUnion fun b ↦ (hw b).image _, ?_, ?_⟩
  · intro U hu
    obtain ⟨b, V, hv, rfl⟩ := mem_iUnion.mp hu
    obtain ⟨ho, n, hn⟩ := hp b V hv
    exact ⟨ho.inter (hs.level_clopen b), n,
      disjoint_left.mpr fun x hx hx' ↦ disjoint_left.mp hn hx.1 ⟨hx', hx.2⟩⟩
  intro x
  obtain ⟨U, hu, hx⟩ := hc x.val.2 x
  exact ⟨_, mem_iUnion.mpr ⟨x.val.2, U, hu, rfl⟩, hx, rfl⟩

end TopologyByExample.TwinPatches.System
