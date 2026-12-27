/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointDemand
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Prompts

/-!
# Countably many sign and evaluation tests at one stage

Index each requirement by its earlier codes. A parameter in the
configuration space supplies the remaining data. Thus there are
countably many binary tests to impose on the new scheme.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace CaptureFrame CaptureVertices Germ Program
open Levels (Valid Numeric Moving Wanted)
open Check (BasisAt basis_iff)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B D L A U E Q c W v f Y Z r s w k q δ e n d : ZFSet.{u}} {N : Device.{u}}

/-- Earlier bases with an earlier permitted pool. -/
def bases (S B L Y : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ZFSet.omega ⊆ (unpack p).1 ∧ (unpack p).1 ⊆ Y ∧
    BasisAt S B (unpack p).1 (unpack p).2) (ZFSet.prod L L)

theorem mem_bases : ZFSet.pair W v ∈ bases S B L Y ↔
    W ∈ L ∧ ZFSet.omega ⊆ W ∧ W ⊆ Y ∧ v ∈ L ∧ Basis S B W v := by
  simp only [bases, ZFSet.mem_sep, ZFSet.pair_mem_prod, unpack_pair, basis_iff]
  tauto

theorem bases_count (hs : Stored V S B) (hr : Ranked V B r)
    (hδ : δ ∈ aleph1In V) (hY : Y ∈ V) :
    bases S B (early B r δ) Y ∈ V ∧ IsCountableIn V (bases S B (early B r δ) Y) := by
  have hω := omega_mem (M := V)
  have ht := hr.growth.product hr.growth
  have hm : bases S B (early B r δ) Y ∈ V :=
    sep_mem_of_definable (by zfdef [Check.basis_def hs, internal_left.mem,
      internal_left.defn, internal_right.mem, internal_right.defn]) (ht.mem hδ)
  exact ⟨hm, isCountableIn_of_subset hm (ht.mem hδ) ZFSet.sep_subset (ht.count hδ)⟩

/-- Indices of the requirements on moving variables. -/
def names (S B L A Y : ZFSet.{u}) := ZFSet.prod (bases S B L Y) (L ∩ A)

/-- Indices of the requirements on numerical fields. -/
def numerical (S B L Y : ZFSet.{u}) :=
  ZFSet.prod (bases S B L Y) (ZFSet.prod L (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_names : ZFSet.pair (ZFSet.pair W v) f ∈ names S B L A Y ↔
    (W ∈ L ∧ ZFSet.omega ⊆ W ∧ W ⊆ Y ∧ v ∈ L ∧ Basis S B W v) ∧ f ∈ L ∧ f ∈ A := by
  rw [names, ZFSet.pair_mem_prod, mem_bases, ZFSet.mem_inter]

theorem names_cases {i : ZFSet.{u}} (hi : i ∈ names S B L A Y) :
    ∃ W v f, i = ZFSet.pair (ZFSet.pair W v) f := by
  obtain ⟨p, hp, _, _, rfl⟩ := ZFSet.mem_prod.mp hi
  obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  exact ⟨_, _, _, rfl⟩

theorem mem_numerical :
    Levels.entry W v e d n ∈ numerical S B L Y ↔
      (W ∈ L ∧ ZFSet.omega ⊆ W ∧ W ⊆ Y ∧ v ∈ L ∧ Basis S B W v) ∧
      e ∈ L ∧ d ∈ ZFSet.omega ∧ n ∈ ZFSet.omega := by
  simp only [Levels.entry, numerical, ZFSet.pair_mem_prod, mem_bases]

theorem numerical_cases {i : ZFSet.{u}} (hi : i ∈ numerical S B L Y) :
    ∃ W v e d n, i = Levels.entry W v e d n := by
  obtain ⟨p, hp, a, ha, rfl⟩ := ZFSet.mem_prod.mp hi
  obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨_, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp hb
  exact ⟨_, _, _, _, _, rfl⟩

/-- The variable test at an index. -/
def nameTest (S A E Q s w c k Z i : ZFSet.{u}) :=
  Literal S A E Q s w c k Z (unpack (unpack i).1).2 (unpack i).2

/-- The evaluation test at an index. -/
def fieldTest (N : Device.{u}) (q U Z i : ZFSet.{u}) :=
  Numeric N q U Z (unpack (unpack i).1).2 (unpack (unpack i).2).1
    (unpack (unpack (unpack i).2).2).1 (unpack (unpack (unpack i).2).2).2

theorem pack_names (F : Frame V S X B) (hs : Stored V S B)
    (H : Catalogue V S X B (arraysOn S B S) E Q s w c) (hr : Ranked V B r)
    (hδ : δ ∈ aleph1In V) (hY : Y ∈ V) (hk : k ∈ S) (hZ : Z ∈ B) :
    ∃ b ∈ B, Packs S (names S B (early B r δ) (arraysOn S B S) Y) b
      (nameTest S (arraysOn S B S) E Q s w c k Z) := by
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hk' := trans hS hk
  have hZ' := trans hs.tests hZ
  have hA := H.arrays
  have hE := H.comparisons
  have hQ := H.constants
  have hs' := H.ranks
  have hw := H.vertices
  have hc := H.choices
  have hd : Definable3 V (nameTest S (arraysOn S B S) E Q s w c k Z) := by
    unfold nameTest Literal Supported Moving Wanted Tagged Germ.Fresh Represents Germ.Earlier
      variableAt same fixed row atLetter
    zfdef [def_app, app_mem, internal_left.mem, internal_left.defn,
      internal_right.mem, internal_right.defn]
  obtain ⟨hm, hc⟩ := bases_count hs hr hδ hY
  have hi := inter_mem (hr.growth.mem hδ) hA
  have ht := isCountableIn_of_subset hi (hr.growth.mem hδ)
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (hr.growth.count hδ)
  refine hs.pack F.alg (prod_mem hm hi) (isCountableIn_prod hm hi hc ht) hd fun i hi ↦ ?_
  obtain ⟨W, v, f, rfl⟩ := names_cases hi
  obtain ⟨⟨_, _, _, _, hv⟩, _, hf⟩ := mem_names.mp hi
  simpa only [nameTest, unpack_pair] using literal_test F hs H hk hZ hv.toArray hf

theorem pack_fields (F : Frame V S X B) (hs : Stored V S B)
    (hr : Ranked V B r) (hδ : δ ∈ aleph1In V) (hY : Y ∈ V)
    (hn : N.Correct q) (hq : q ∈ V) (hZ : Z ∈ B) (hd : D ⊆ S) (hu : U ∈ V)
    (ht : TestFilter B D U) (hm : Measurable S B U) :
    ∃ b ∈ B, Packs S (numerical S B (early B r δ) Y) b (fieldTest N q U Z) := by
  have hω := omega_mem (M := V)
  have hZ' := trans hs.tests hZ
  have hf : Definable3 V (fieldTest N q U Z) := by
    unfold fieldTest Numeric Valid Device.bounded Device.faint Device.pass input Large
    zfdef [internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn,
      N.first.defn (V := V), N.second.defn (V := V), N.third.defn (V := V)]
  obtain ⟨ha, hc⟩ := bases_count hs hr hδ hY
  have hi := hr.growth.product ((Growth.nat V).product (Growth.nat V))
  refine hs.pack F.alg (prod_mem ha (hi.mem hδ))
    (isCountableIn_prod ha (hi.mem hδ) hc (hi.count hδ)) hf fun i hi ↦ ?_
  obtain ⟨W, v, e, d, n, rfl⟩ := numerical_cases hi
  obtain ⟨⟨_, _, _, _, hv⟩, he, hd', hn'⟩ := mem_numerical.mp hi
  simpa only [fieldTest, Levels.entry, unpack_pair] using numeric_test F hs hn hd ht hm hZ
    hv.toArray (early_sub he) hd' hn'

end TopologyByExample.Forcing.CaptureSmall.JointCheck
