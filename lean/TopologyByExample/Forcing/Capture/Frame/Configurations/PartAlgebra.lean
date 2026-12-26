/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Seeds

/-!
# Restricted images and the Borel operations

A restricted chart is injective, so images under it preserve relative
complements inside its image. Thus a σ-algebra containing the elementary
images contains the images of all Borel subsets of the finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m f A B C : ZFSet.{u}}

/-- The image of a countable union can be expressed by counting over its index set. -/
theorem part_join (X S m f C : ZFSet.{u}) :
    part X S m f (ZFSet.sUnion C) =
      ZFSet.sep (fun z ↦ ∃ A ∈ C, ∃ t ∈ A, Ready X S m f t ∧ apply f t = z) S := by
  ext z
  rw [mem_part, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, he⟩
    obtain ⟨A, ha, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact ⟨_, ha, _, ht, he⟩
  rintro ⟨A, ha, t, ht, he⟩
  exact ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ha, ht⟩, he⟩

namespace Base

variable (h : Base V X S)
include h

/-- Restricted images preserve relative complements within their range. -/
theorem part_neg (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (ha : A ⊆ tuples V X m) :
    part X S m f (neg (tuples V X m) A) =
      neg S (neg S (part X S m f (tuples V X m)) ∪ part X S m f A) := by
  ext z
  rw [mem_part, mem_neg, ZFSet.mem_union, not_or, mem_neg]
  constructor
  · rintro ⟨hz, t, ht, hr, he⟩
    obtain ⟨ht, hn⟩ := mem_neg.mp ht
    refine ⟨hz, fun hn ↦ hn.2 (mem_part.mpr ⟨hz, _, ht, hr, he⟩), fun h' ↦ ?_⟩
    obtain ⟨-, u, hu, hr', he'⟩ := mem_part.mp h'
    exact hn ((h.ready_inj hm hf ht (ha hu) hr hr' (he.trans he'.symm)).symm ▸ hu)
  rintro ⟨hz, hn, hn'⟩
  have hy := Classical.byContradiction fun hh ↦ hn ⟨hz, hh⟩
  obtain ⟨-, t, ht, hr, he⟩ := mem_part.mp hy
  exact ⟨hz, _, mem_neg.mpr ⟨ht, fun hh ↦ hn' (mem_part.mpr ⟨hz, _, hh, hr, he⟩)⟩, hr, he⟩

/-- Images of Borel sets belong to any internal σ-algebra containing the generators. -/
theorem part_in (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (hb : B ∈ V) (hc : SigmaClosed V S B) (hg : seeds V X S ⊆ B)
    (ha : A ∈ borel V X m) : part X S m f A ∈ B := by
  have hx := h.mem_X
  have hs := h.mem_S
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  have hfv := trans (charts_mem hx hs _ hv) hf
  let D := ZFSet.sep (fun A ↦ part X S m f A ∈ B) (powersetIn V (tuples V X m))
  have hd : D ∈ V := sep_mem_of_definable
    (by zfdef [h.def_part hv hfv, h.part_mem hv hfv]) (powersetIn_mem ht)
  have hd' (Y) : Y ∈ D ↔ Y ∈ V ∧ Y ⊆ tuples V X m ∧ part X S m f Y ∈ B := by
    unfold D
    rw [ZFSet.mem_sep, mem_powersetIn ht, and_assoc]
  have hh (Y) (hy : Y ∈ blocks V X m) : part X S m f Y ∈ B :=
    hg (h.mem_seeds.mpr ⟨_, hm, _, hf, _, hy, rfl⟩)
  have he := hh _ (ZFSet.mem_insert_iff.mpr (.inl rfl))
  have hcy : cylinders V X m ⊆ D := by
    intro Y hy
    obtain ⟨hy', hsub, -⟩ := (mem_cylinders hx hv).mp hy
    exact (hd' _).mpr ⟨hy', hsub, hh _ (ZFSet.mem_insert_iff.mpr (.inr hy))⟩
  suffices hD : SigmaClosed V (tuples V X m) D from
    ((hd' _).mp (borel_le hx hv hd hD hcy ha)).2.2
  refine ⟨fun Y hy ↦ ((hd' _).mp hy).2.1, fun Y hy ↦ ?_, fun C hcv hcs hcc ↦ ?_⟩
  · obtain ⟨hy, hys, hyb⟩ := (hd' _).mp hy
    refine (hd' _).mpr ⟨neg_mem _ ht _ hy, ZFSet.sep_subset, ?_⟩
    rw [h.part_neg hm hf hys]
    exact hc.compl _ (hc.union hb (hc.compl _ he) hyb)
  refine (hd' _).mpr ⟨sUnion_mem hcv, fun t ht ↦ ?_, ?_⟩
  · obtain ⟨Y, hy, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact ((hd' _).mp (hcs hy)).2.1 ht
  rw [part_join]
  have hr : Definable2 V fun Y z ↦ ∃ t ∈ Y, Ready X S m f t ∧ apply f t = z := by
    zfdef [h.def_ready, def_app, app_mem]
  exact hc.indexed hs hcv hcc hr fun _ hy ↦ ((hd' _).mp (hcs hy)).2.2

end Base

end TopologyByExample.Forcing.CaptureFrame
