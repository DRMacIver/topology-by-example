/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Run
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Pledge
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Agreement of the decision schedule with the numberings

Every earlier test has been decided by the beginning of a club
of stages. Conversely continuity of the schedule ensures that all
the preceding requests have earlier test codes and levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α δ i f g h z r : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

variable {C : ZFSet.{u}} {Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable (K : Context V S X B Ω π P I) (hr : Ranked V B r)
  (H : Record V S B Ω π P C Add D f)
include K hr H

theorem locked : ∀ᶠ δ in clubs V, Locked S B Ω π (apply f δ) (early B r δ) δ := by
  let R z i := height z ∈ Ω → Decided S B Ω π (height z) (array z) (apply f i)
  have hS := K.stored.domain
  have hB := K.stored.tests
  have hΩ := K.levels.indices
  have hπ := K.levels.mem
  have hf := H.mem
  have hω := omega_mem (M := V)
  have hd : Definable2 V R := by
    unfold R Decided height array CaptureGuides.Decides Requires row down
    zfdef [internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  have he (ξ) (_ : ξ ∈ aleph1In V) (z) (hz : z ∈ ZFSet.prod ξ (early B r ξ)) :
      ∃ i ∈ aleph1In V, R z i := by
    obtain ⟨α, -, g, hg, rfl⟩ := ZFSet.mem_prod.mp hz
    simp only [R, height, array, unpack_pair]
    by_cases h : α ∈ Ω
    · obtain ⟨i, hi, hh⟩ := H.decide α h _ (early_sub hg)
      exact ⟨_, hi, fun _ ↦ hh⟩
    exact ⟨_, omega_subset_aleph1In ZFSet.omega_zero, fun ha ↦ (h ha).elim⟩
  filter_upwards [club_limit V, ((Growth.ord V).product hr.growth).reflect hd he]
    with δ hδ hh α hα ha g hg
  obtain ⟨i, hi, he⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨ha, hg⟩)
  simp only [R, height, array, unpack_pair] at he
  exact (he hα).mono (H.mono _ hδ.1 _ hi)

theorem confined : ∀ᶠ δ in clubs V, apply f δ ⊆ ZFSet.prod δ (early B r δ) := by
  let R (z i : ZFSet.{u}) := height z ∈ i ∧ apply r (array z) ∈ i
  let T (ξ η : ZFSet.{u}) := ∀ z ∈ apply f ξ, ∃ i ∈ η, R z i
  have hr' := hr.graph
  have hf := H.mem
  have hd : Definable2 V R := by
    unfold R height array
    zfdef [internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  have ht : Definable2 V T := by unfold T; zfdef [hd]
  have he ξ (hξ : ξ ∈ aleph1In V) : ∃ η ∈ aleph1In V, T ξ η := by
    obtain ⟨hm, hc, hs⟩ := K.state_iff.mp (H.state hξ)
    refine exists_countable_bound hm hc hd fun z hz ↦ ?_
    obtain ⟨α, hα, g, hg, rfl⟩ := ZFSet.mem_prod.mp (hs.sub hz)
    simpa only [R, height, array, unpack_pair] using exists_mem_aleph1In_above (K.levels.small hα)
      (hr.rank hg)
  filter_upwards [club_limit V, club_closed ht he] with δ hδ hh z hz
  obtain ⟨ξ, hξ, he⟩ := H.low _ hδ.1 hδ.2 _ hz
  obtain ⟨η, hη, ht⟩ := hh ξ hξ
  obtain ⟨i, hi, he⟩ := ht _ he
  obtain ⟨α, -, g, hg, rfl⟩ :=
    ZFSet.mem_prod.mp ((K.state_iff.mp (H.state hδ.1)).2.2.sub hz)
  simp only [R, height, array, unpack_pair] at he
  have hsub := sub_stage hδ.1 (sub_stage hδ.1 hη hi)
  exact ZFSet.pair_mem_prod.mpr ⟨hsub he.1, mem_early.mpr ⟨hg, hsub he.2⟩⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
