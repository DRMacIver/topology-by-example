/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Basic
public import TopologyByExample.Forcing.LabelCovers.Blocks
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Definability of the label and block tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H n R : ZFSet.{u}}

theorem term_sdiff {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ t ρ \ s ρ) :=
  .of_mem (fun ρ hρ ↦ sdiff_mem (ht.mem ρ hρ) (hs.mem ρ hρ))
    (((DefinablePred.mem' (.var 0) ht.shift).and (.not (.mem' (.var 0) hs.shift))).of_iff
      fun _ _ ↦ ZFSet.mem_sdiff.symm)

theorem def_sdiff : Definable3 V fun y a b ↦ y = a \ b :=
  (term_sdiff (.var 0) (.var 1)).graph

theorem closed_sdiff : ∀ a ∈ V, ∀ b ∈ V, a \ b ∈ V := fun _ ha _ hb ↦ sdiff_mem ha hb

theorem def_agree (hH : H ∈ V) (hn : n ∈ V) : Definable3 V (Agree H n) := by
  unfold Agree
  zfdef

theorem def_approx (hH : H ∈ V) (hn : n ∈ V) : Definable3 V (Approx V H n) := by
  have hω := aleph1In_mem (M := V)
  have hfin := finSubsetsIn_mem hω
  have ha := def_agree hH hn
  unfold Approx
  zfdef [ha]

theorem def_cofinal : Definable1 V (IsCofinalAleph1In V) := by
  have hω := aleph1In_mem (M := V)
  unfold IsCofinalAleph1In
  zfdef

theorem def_covers : Definable3 V Covers := by
  unfold Covers
  zfdef

theorem def_hasCover : Definable2 V (HasCover V) := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold HasCover Covers
  zfdef

theorem def_misses (hR : R ∈ V) : Definable2 V (Misses R) := by
  unfold Misses
  zfdef

end TopologyByExample.Forcing.LabelCovers
