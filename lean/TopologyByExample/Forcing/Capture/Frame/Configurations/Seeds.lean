/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Localization
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Parts
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# A countable family of configuration tests

Take the elementary images in all finite arities. This is an absolute
family of internal sets. Internally it is a countable union of countable
families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S m f Y : ZFSet.{u}}

/-- The elementary images used to generate all configuration tests. -/
def seeds (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun Y ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S m, BasicImage V X S m f Y)
    (powersetIn V S)

namespace Base

variable (h : Base V X S)
include h

/-- All elementary images are internal subsets of the configuration space. -/
theorem basic_mem (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (hy : BasicImage V X S m f Y) : Y ∈ powersetIn V S := by
  obtain ⟨A, ha, rfl⟩ := hy
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem h.mem_X h.mem_S _ hv) hf
  exact (mem_powersetIn h.mem_S).mpr ⟨h.part_mem hv hfv _ (trans (blocks_mem h.mem_X _ hv) ha),
    ZFSet.sep_subset⟩

/-- The elementary images form an internal set. -/
theorem seeds_mem : seeds V X S ∈ V := by
  have hx := h.mem_X
  have hs := h.mem_S
  refine sep_mem_of_definable ?_ (powersetIn_mem hs)
  zfdef [h.def_basicImage, def_charts hx hs, charts_mem hx hs]

/-- Membership in the elementary family. -/
theorem mem_seeds : Y ∈ seeds V X S ↔
    ∃ m ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S m, BasicImage V X S m f Y := by
  refine ⟨fun he ↦ (ZFSet.mem_sep.mp he).2, fun he ↦ ZFSet.mem_sep.mpr ⟨?_, he⟩⟩
  obtain ⟨m, hm, f, hf, hy⟩ := he
  exact h.basic_mem hm hf hy

/-- Absoluteness of the generators. -/
theorem seeds_eq (h' : Base W X S) : seeds V X S = seeds W X S := by
  ext Y
  rw [h.mem_seeds, h'.mem_seeds]
  refine exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
  unfold BasicImage
  rw [h.absolute h' hm, blocks_eq h.mem_X h'.mem_X hm]

/-- The elementary images are tests whenever sections can be projected. -/
theorem seeds_sub (hsec : Sections V X) : seeds V X S ⊆ tests V X S := by
  intro Y hy
  obtain ⟨m, hm, f, hf, A, ha, rfl⟩ := h.mem_seeds.mp hy
  exact h.part_test hsec hm hf (block_borel h.mem_X (trans omega_mem hm) ha)

/-- Countability of the elementary family. -/
theorem seeds_count : IsCountableIn V (seeds V X S) := by
  have hx := h.mem_X
  have hs := h.mem_S
  have hp := powersetIn_mem hs
  have hd : Definable3 V fun m f D ↦ ∀ Y ∈ V, BasicImage V X S m f Y → Y ∈ D := by
    zfdef [h.def_basicImage]
  obtain ⟨K, hk, hks, hkc, hh⟩ := h.chart_choices (cntSubsetsIn_mem hp) hd fun m hm f hf ↦ by
    have hv := trans (omega_mem (M := V)) hm
    have hfv := trans (charts_mem hx hs _ hv) hf
    have hb := blocks_mem hx _ hv
    have hd' : Definable2 V fun A Y ↦ Y = part X S m f A := by zfdef [h.def_part hv hfv]
    obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hb hp hd' fun A ha ↦
      ⟨_, h.basic_mem hm hf ⟨_, ha, rfl⟩, rfl⟩
    refine ⟨_, (mem_cntSubsetsIn hp).mpr ⟨ran_mem hg, ?_,
      isCountableIn_ran hb (blocks_count hx hm) hg hgf⟩, ?_⟩
    · intro Y hy
      obtain ⟨_, ht⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hgf.1 ht)).2
    rintro _ - ⟨A, ha, rfl⟩
    exact he _ ha ▸ mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf ha⟩
  refine isCountableIn_of_subset h.seeds_mem (sUnion_mem hk) ?_
    (isCountableIn_sUnion_of_isCountableIn hk hkc fun _ he ↦
      ((mem_cntSubsetsIn hp).mp (hks he)).2.2)
  intro Y hy
  obtain ⟨m, hm, f, hf, he⟩ := h.mem_seeds.mp hy
  obtain ⟨D, hd, hd'⟩ := hh _ hm _ hf
  exact ZFSet.mem_sUnion.mpr ⟨_, hd, hd' _ (trans h.seeds_mem hy) he⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
