/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.StepSize
public import TopologyByExample.Forcing.Capture.Frame.Events.Extension
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable ranks for the generated sets

Every level contains the results of applying the generating operations
to any one earlier level. At a limit ordinal this means a union over the
earlier levels. The levels are increasing and every countable family
drawn from their union in the model lies in a single level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T G A C r α β : ZFSet.{u}}

/-- The levels of the hierarchy, starting at the empty level. -/
structure Ranks (V : Set ZFSet.{u}) [TransitiveModel V] (T G r : ZFSet.{u}) : Prop where
  basis : CaptureEvents.Basis V T G
  mem : r ∈ V
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V (powersetIn V T)) r
  rule : ∀ α ∈ aleph1In V, ∀ A ∈ powersetIn V T,
    A ∈ apply r α ↔ ∃ β ∈ α, Next V T G (apply r β) A

/-- Recursion in the model produces the hierarchy. -/
theorem exists_ranks (h : CaptureEvents.Basis V T G) : ∃ r, Ranks V T G r := by
  have ht := h.domain
  have hi := powersetIn_mem ht
  let Add (r α A : ZFSet.{u}) := ∃ β ∈ α, Next V T G (apply r β) A
  have had : Definable3 V Add := by
    unfold Add
    zfdef [def_next ht h.mem]
  have hd : Definable3 V fun α r Y ↦ ∀ A ∈ powersetIn V T, A ∈ Y ↔ Add r α A := by
    zfdef [had]
  obtain ⟨r, hr, hf, hh⟩ := exists_recursion_of_definable aleph1In_mem isOrdinal_aleph1In
    (powersetIn_mem hi) ((mem_powersetIn hi).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  refine ⟨_, h, hr, hf, fun α hα A ha ↦ ?_⟩
  have hv := trans aleph1In_mem hα
  have hr' := restrict_mem hr hv
  have hA : Definable1 V (Add (restrict r α) α) := by zfdef [had]
  have he := hh _ hα ⟨_, (mem_powersetIn hi).mpr ⟨sep_mem_of_definable hA hi, ZFSet.sep_subset⟩,
    fun _ ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)⟩ A ha
  refine he.trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
  rw [read_restrict hf (isOrdinal_aleph1In.isTransitive _ hα) hβ]

namespace Ranks

variable (h : Ranks V T G r)
include h

/-- Each level belongs to the model. -/
theorem level (hα : α ∈ aleph1In V) : apply r α ∈ V :=
  ((mem_powersetIn (powersetIn_mem h.basis.domain)).mp (apply_mem_codomain h.func hα)).1

/-- Every level consists of subsets of the domain. -/
theorem sub (hα : α ∈ aleph1In V) : apply r α ⊆ powersetIn V T :=
  ((mem_powersetIn (powersetIn_mem h.basis.domain)).mp (apply_mem_codomain h.func hα)).2

/-- Increasingness of the hierarchy. -/
theorem mono (hβ : β ∈ aleph1In V) (hα : α ∈ β) : apply r α ⊆ apply r β := by
  intro A ha
  have hv := smaller hβ hα
  have ht := h.sub hv ha
  obtain ⟨γ, hγ, he⟩ := (h.rule _ hv _ ht).mp ha
  exact (h.rule _ hβ _ ht).mpr ⟨_, sub_stage hβ hα hγ, he⟩

/-- Each set in the final family occurs at some countable level. -/
theorem appears : A ∈ ZFSet.sUnion (ran r) ↔ ∃ α ∈ aleph1In V, A ∈ apply r α := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨Y, hy, ha⟩
    obtain ⟨α, hα, rfl⟩ := (CohenSymmetry.range_iff h.func).mp hy
    exact ⟨_, hα, ha⟩
  rintro ⟨α, hα, ha⟩
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc h.func hα⟩, ha⟩

/-- The ranks of a countable family admit a common countable bound. -/
theorem bounded (hc : C ∈ V) (hs : C ⊆ ZFSet.sUnion (ran r)) (hcnt : IsCountableIn V C) :
    ∃ β ∈ aleph1In V, C ⊆ apply r β := by
  have hr := h.mem
  have hd : Definable2 V fun A α ↦ A ∈ apply r α := by zfdef
  obtain ⟨β, hβ, hh⟩ := exists_countable_bound hc hcnt hd fun _ ha ↦ h.appears.mp (hs ha)
  refine ⟨_, hβ, fun A ha ↦ ?_⟩
  obtain ⟨α, hα, he⟩ := hh _ ha
  exact h.mono hβ hα he

end Ranks

end TopologyByExample.Forcing.CaptureFrame
