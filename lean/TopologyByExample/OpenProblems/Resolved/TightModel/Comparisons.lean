/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RootLabels

/-!
# Ground comparisons of tokens

For definability all quantifiers over children can be bounded
by the set of tagged arrays.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

variable (ht : t ∈ V)

/-- Represent one array in a list of children. -/
def Found (t δ x y : ZFSet.{u}) :=
  ∃ v ∈ B.tagged t, B.Kid t y v ∧ B.Agree δ x v

include ht in
/-- Existence of a representative is a first order test. -/
theorem found_def : Definable3 V (B.Found t) := by
  have hr := B.tagged_mem ht
  unfold Found
  zfdef [B.kid_def ht, B.agree_def]

/-- Express representation using the child set of the array presentation. -/
theorem found_iff : B.Found t δ x y ↔
    ∃ v ∈ (B.arrays ht).kids y, (B.arrays ht).same δ x v :=
  ⟨fun ⟨v, _, h, e⟩ ↦ ⟨v, h, e⟩, fun ⟨v, h, e⟩ ↦ ⟨v, h.2.1, h, e⟩⟩

/-- Definability of the list comparison. -/
theorem included_def : Definable3 V (B.arrays ht).Included := by
  have hr := B.tagged_mem ht
  have h : Definable3 V (fun δ x y ↦
      ∀ u ∈ B.tagged t, B.Kid t x u → B.Found t δ u y) := by
    zfdef [B.kid_def ht, B.found_def ht]
  exact h.of_iff fun _ _ ↦ ⟨fun hh u hu ↦ (B.found_iff ht).mp (hh u hu.2.1 hu),
    fun hh u _ hu ↦ (B.found_iff ht).mpr (hh u hu)⟩

/-- Definability of the strict comparison. -/
theorem under_def : Definable2 V (B.arrays ht).Under := by
  have hl := (B.base ht).labels
  have hh := (B.base ht).levels
  have hb := B.bounds
  have h : Definable2 V (fun x y ↦
      apply B.b ((B.base ht).label x) ∈ (B.base ht).ht y ∧
      B.Found t ((B.base ht).ht y) x y ∧
      (B.arrays ht).Included ((B.base ht).ht y) x y) := by
    unfold Deck.ht Deck.label
    zfdef [B.found_def ht, B.included_def ht, Deck.def_apply (V := V)]
    all_goals exact fun _ ha _ hb ↦ apply_mem ha hb
  exact h.of_iff fun _ _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ B.found_iff ht

/-- The entire comparison of two tokens is first order. -/
theorem adjacent_def : Definable2 V (B.arrays ht).Adjacent := by
  have hl := (B.base ht).labels
  have hh := (B.base ht).levels
  unfold Arrays.Adjacent Arrays.Peers Deck.ht Deck.label
  zfdef [B.under_def ht, B.included_def ht, Deck.def_apply (V := V)]
  all_goals exact fun _ ha _ hb ↦ apply_mem ha hb

/-- A token is adjacent to itself. -/
theorem adjacent_self (x : ZFSet.{u}) : (B.arrays ht).Adjacent x x := by
  have h : (B.arrays ht).Included ((B.base ht).ht x) x x :=
    fun u hu ↦ ⟨u, hu, ((B.arrays ht).equiv _).refl u⟩
  exact ⟨fun h ↦ (ZFSet.mem_irrefl _ h).elim, fun h ↦ (ZFSet.mem_irrefl _ h).elim,
    fun _ ↦ ⟨rfl, h, h⟩⟩

/-- The deck with the full comparison. -/
def deck : Deck V where
  X := B.tokens t
  C := Chart.relation (B.tokens t) (B.tokens t) (B.arrays ht).Adjacent
  L := B.heads t
  H := B.heights
  W := B.W
  entries := B.tokens_mem ht
  pairs := Chart.relation_mem (B.tokens_mem ht) (B.tokens_mem ht) (B.adjacent_def ht)
  labels := B.heads_mem ht
  levels := B.heights_mem
  tests := B.tests
  self x hx := Chart.mem_relation.mpr ⟨hx, hx, B.adjacent_self ht x⟩
  swap x y h := by
    obtain ⟨hx, hy, h₁, h₂, h₃⟩ := Chart.mem_relation.mp h
    refine Chart.mem_relation.mpr ⟨hy, hx, h₂, h₁, fun he ↦ ?_⟩
    obtain ⟨he, h, h'⟩ := h₃ he.symm
    exact ⟨he.symm, h', h⟩
  agree _ _ _ _ h he := ((Chart.mem_relation.mp h).2.2.2.2 he).1
  countable := (B.base ht).countable

end Kit

end TopologyByExample.Forcing.LevelSelection
