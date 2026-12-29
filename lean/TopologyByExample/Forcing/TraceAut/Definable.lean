/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.BackForth
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Definability of conditions on partial automorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

theorem definable_iso : Definable1 V (Iso V) := by
  have hs := subsets_mem (V := V)
  have hz := empty_mem V
  have hd : Definable1 V fun F ↦ F ⊆ ZFSet.prod (subsets V) (subsets V) ∧
      ZFSet.pair ∅ ∅ ∈ F ∧ ∀ a ∈ subsets V, ∀ b ∈ subsets V, ZFSet.pair a b ∈ F →
      ZFSet.pair (ZFSet.omega \ a) (ZFSet.omega \ b) ∈ F ∧
      ∀ c ∈ subsets V, ∀ d ∈ subsets V, ZFSet.pair c d ∈ F →
        ZFSet.pair (a ∪ c) (b ∪ d) ∈ F ∧ (AlmostSubset a c ↔ AlmostSubset b d) := by
    zfdef [definable2_almostSubset]
    · exact LabelCovers.term_sdiff (.const omega_mem) (.var 1)
    · exact LabelCovers.term_sdiff (.const omega_mem) (.var 0)
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨h, h0, he⟩
    have hr {a b : ZFSet.{u}} (hab : ZFSet.pair a b ∈ ρ 0) := ZFSet.pair_mem_prod.mp (h hab)
    have hc {a b : ZFSet.{u}} (hab : ZFSet.pair a b ∈ ρ 0) :=
      he _ (hr hab).1 _ (hr hab).2 hab
    exact ⟨h, h0, fun ha ↦ (hc ha).1,
      fun ha hb ↦ ((hc ha).2 _ (hr hb).1 _ (hr hb).2 hb).1,
      fun ha hb ↦ ((hc ha).2 _ (hr hb).1 _ (hr hb).2 hb).2⟩
  exact fun h ↦ ⟨h.sub, h.zero, fun _ _ _ _ he ↦
    ⟨h.compl he, fun _ _ _ _ he' ↦ ⟨h.join he he', h.iff he he'⟩⟩⟩

theorem definable_ready : Definable1 V (Ready V) := by
  have hs := subsets_mem (V := V)
  unfold Ready
  zfdef [definable_iso, definable_cuts]

theorem definable_within : Definable2 V Within := by
  unfold Within
  zfdef

theorem definable_state (ht : T ∈ V) : Definable1 V (State V T) := by
  have hk := aleph2In_mem (M := V)
  have hd : Definable1 V fun F ↦ Ready V F ∧
      ∃ α ∈ aleph2In V, Within (apply T α) F := by
    zfdef [definable_ready, definable_within]
  exact hd.of_iff fun _ h ↦ ⟨fun he ↦ ⟨h _, he.1, he.2⟩, fun he ↦ ⟨he.ready, he.bounded⟩⟩

theorem definable_rejects : Definable2 V (Rejects V) := by
  have hs := subsets_mem (V := V)
  unfold Rejects
  zfdef

end TopologyByExample.Forcing.TraceAut
