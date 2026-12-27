/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Blocks
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Pieces
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests

/-!
# Borel sets in restricted charts

An elementary image is the image of an elementary subset of a finite
power under a chart restricted to the increasing enumerations of the
support of the output.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m f A Y z : ZFSet.{u}}

/-- The image of a subset of a power under a restricted chart. -/
def part (X S m f A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ A, Ready X S m f t ∧ apply f t = z) S

/-- Membership in a restricted image. -/
theorem mem_part :
    z ∈ part X S m f A ↔ z ∈ S ∧ ∃ t ∈ A, Ready X S m f t ∧ apply f t = z :=
  ZFSet.mem_sep

/-- Elementary images in a given chart. -/
def BasicImage (V : Set ZFSet.{u}) [TransitiveModel V] (X S m f Y : ZFSet.{u}) : Prop :=
  ∃ A ∈ blocks V X m, Y = part X S m f A

namespace Base

variable (h : Base V X S)
include h

/-- Restricted images of internal sets are internal. -/
theorem part_mem (hm : m ∈ V) (hf : f ∈ V) : ∀ A ∈ V, part X S m f A ∈ V := by
  intro A ha
  exact sep_mem_of_definable (by zfdef [h.def_ready, def_app, app_mem]) h.mem_S

/-- The restricted image operation in a fixed chart is first-order. -/
theorem def_part (hm : m ∈ V) (hf : f ∈ V) :
    Definable2 V fun Y A ↦ Y = part X S m f A := by
  refine definable_op₁ _ (h.part_mem hm hf) ?_
  have hs := h.mem_S
  have hd : Definable2 V fun z A ↦ z ∈ S ∧ ∃ t ∈ A, Ready X S m f t ∧ apply f t = z := by
    zfdef [h.def_ready, def_app, app_mem]
  exact hd.of_iff fun _ _ ↦ mem_part.symm

/-- Elementary images are uniformly first-order. -/
theorem def_basicImage : Definable3 V (BasicImage V X S) := by
  have hx := h.mem_X
  have hs := h.mem_S
  have hd : Definable3 V fun m f Y ↦ ∃ A ∈ blocks V X m,
      Y ⊆ S ∧ ∀ z ∈ S, z ∈ Y ↔ ∃ t ∈ A, Ready X S m f t ∧ apply f t = z := by
    zfdef [def_blocks hx, blocks_mem hx, h.def_ready, def_app, app_mem]
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨A, ha, hy, he⟩
    refine ⟨_, ha, ZFSet.ext fun z ↦ Iff.trans ?_ mem_part.symm⟩
    exact ⟨fun hz ↦ ⟨hy hz, (he _ (hy hz)).mp hz⟩, fun hz ↦ (he _ hz.1).mpr hz.2⟩
  rintro ⟨A, ha, he⟩
  rw [he]
  exact ⟨_, ha, ZFSet.sep_subset, fun _ hz ↦ mem_part.trans (and_iff_right hz)⟩

/-- Restricted chart images of Borel sets are tests. -/
theorem part_test (hsec : Sections V X) (hm : m ∈ ZFSet.omega)
    (hf : f ∈ charts V X S m) (ha : A ∈ borel V X m) :
    part X S m f A ∈ tests V X S := by
  have hx := h.mem_X
  have hv := trans (omega_mem (M := V)) hm
  have ht := ((Test.of_borel hx hv ha).and (h.ready_test hm hf) hx hv)
  have he : part X S m f A = picture S f
      (ZFSet.sep (fun t ↦ t ∈ A ∧ Ready X S m f t) (tuples V X m)) := by
    ext z
    rw [mem_part, mem_picture]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨t, ht, hr, he⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨borel_sub hx hv ha ht, ht, hr⟩, he⟩
    rintro ⟨t, ht, he⟩
    exact ⟨_, (ZFSet.mem_sep.mp ht).2.1, (ZFSet.mem_sep.mp ht).2.2, he⟩
  rw [he]
  exact h.image_borel hsec hm hf ht

end Base

end TopologyByExample.Forcing.CaptureFrame
