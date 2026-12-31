/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Address
public import TopologyByExample.Spaces.Octagon.BridgeCover

/-!
# A finite covering of each page spine

Use a copy of the central graph and its three collars on every sheet.
For each block over a core use one lifted core circle, with attaching
angles translated by the sheet offsets. This makes both attaching
squares pullbacks and gives the required covering projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

theorem local_collect {ι Y : Type} {A : ι → Type} [TopologicalSpace Y]
    [∀ i, TopologicalSpace (A i)] {f : ∀ i, C(A i, Y)}
    (hf : ∀ i, IsLocalHomeomorph (f i)) : IsLocalHomeomorph (collect f) := by
  apply local_homeo (isOpenMap_sigma.mpr fun i ↦ (hf i).isOpenMap)
  rintro ⟨i, x⟩
  obtain ⟨U, hu, hx, hi⟩ := (hf i).isLocallyInjective x
  refine ⟨Sigma.mk i '' U, isOpenMap_sigmaMk _ hu, ⟨x, hx, rfl⟩, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ he
  exact congrArg (Sigma.mk i) (hi ha hb he)

namespace Sheets

open Bridge

/-- One theta graph per sheet. -/
abbrev Graphs := Σ _ : Sheet, Theta

/-- A copy of the three collars per sheet. -/
abbrev Collars := Σ _ : Sheet, Cuffs

/-- Projection on each graph. -/
def graphs : C(Graphs, Theta) := collect fun _ ↦ .id _

/-- Projection on each family of three cuffs. -/
def collars : C(Collars, Cuffs) := collect fun _ ↦ .id _

/-- Attach the three cuffs on each sheet to the corresponding graph. -/
def start : C(Collars, Graphs) := family fun _ ↦ attach

theorem start_lifts : Lifts start attach graphs collars where
  square _ := rfl
  lift := by
    rintro ⟨s, x⟩ a h
    exact ⟨⟨s, a⟩, congrArg (Sigma.mk s) h.symm, rfl⟩
  unique := by
    rintro ⟨s, a⟩ ⟨t, c⟩ he h
    obtain rfl : s = t := congrArg Sigma.fst he
    exact congrArg (Sigma.mk s) h

variable (b : Bool)

/-- One lifted core circle per block. -/
abbrev Circles := Σ i, Σ _ : Block b i, Turn

/-- Project each lifted core by the corresponding power map. -/
def circles : C(Circles b, Cuffs) :=
  family fun i ↦ collect fun _ ↦ wind (mult b i)

/-- Glue a cuff to the lifted core with the prescribed angular offset. -/
def finish : C(Collars, Circles b) :=
  collect fun s ↦ family fun i ↦ (summand (fun _ : Block b i ↦ Turn) (block b i s)).comp
    ⟨fun x ↦ x + offset b i s, by fun_prop⟩

@[simp] theorem finish_apply (s : Sheet) (i : Fin 3) (x : Turn) :
    finish b ⟨s, i, x⟩ = ⟨i, block b i s, x + offset b i s⟩ := rfl

theorem finish_lifts : Lifts (finish b) (powers (mult b)) (circles b) collars where
  square := by
    rintro ⟨s, i, x⟩
    change (⟨i, wind (mult b i) (x + offset b i s)⟩ : Cuffs) = ⟨i, wind (mult b i) x⟩
    rw [wind_add, wind_offset, add_zero]
  lift := by
    rintro ⟨i, u, y⟩ ⟨j, x⟩ he
    obtain rfl : i = j := congrArg Sigma.fst he
    have h : wind (mult b i) y = wind (mult b i) x :=
      congrArg (fun p : Cuffs ↦ p.2) he
    obtain ⟨s, hs, he⟩ := lift b i u x y h
    exact ⟨⟨s, i, x⟩, by rw [finish_apply, hs, he], rfl⟩
  unique := by
    rintro ⟨s, a⟩ ⟨t, c⟩ he h
    obtain rfl : a = c := h
    obtain ⟨i, x⟩ := a
    rw [finish_apply, finish_apply] at he
    have he' := sigma_mk_injective he
    have hs : block b i s = block b i t := congrArg Sigma.fst he'
    have ha : x + offset b i s = x + offset b i t := congrArg (fun z ↦ z.2) he'
    rw [unique b i s t hs (add_left_cancel ha)]

theorem graphs_local : IsLocalHomeomorph graphs :=
  local_collect fun _ ↦ IsOpenEmbedding.id.isLocalHomeomorph

theorem collars_open : IsOpenMap collars :=
  isOpenMap_sigma.mpr fun _ ↦ IsOpenMap.id

theorem circles_local : IsLocalHomeomorph (circles b) := by
  apply local_collect
  intro i
  exact IsOpenEmbedding.sigmaMk.isLocalHomeomorph.comp
    (local_collect (fun _ ↦ (wind_cover (mult_pos b i)).isLocalHomeomorph))

/-- The covering complex. -/
abbrev Cover := Bridge start (finish b)

/-- Forget the sheet labels. -/
def project : C(Cover b, Core b) :=
  Bridge.map graphs (circles b) collars start_lifts.square (finish_lifts b).square

set_option synthInstance.maxSize 1024 in
theorem covering : IsCoveringMap (project b) :=
  map_covering start_lifts (finish_lifts b) graphs_local (circles_local b) collars_open

end Sheets

end TopologyByExample.CWOctagon
