/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerCompact
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.LeafBundle006

/-!
# Menger and Rothberger selections on powers of closed rays

At a least point every open cover offers the entire space. Conversely,
the Menger property of an infinite power implies compactness of its factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet CoverGames

variable {I A : Type} [LinearOrder A]

theorem whole_mem (h : ∃ a : A, IsBot a) {U : Set (Set (Space I A))}
    (hu : Legal .point U) : univ ∈ U := by
  obtain ⟨a, ha⟩ := h
  let x : Space I A := fun _ ↦ toUpperSet a
  obtain ⟨V, hv, hs⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  have he : V = univ := eq_univ_of_forall fun y ↦
    upper (hu.2.1 V hv) (fun _ ↦ ha _) (hs (mem_singleton x))
  exact he ▸ hv

theorem rothberger (h : ∃ a : A, IsBot a) {m : Memory} :
    Wins .point .one m (Space I A) :=
  ⟨fun _ _ ↦ {univ}, fun _ _ _ _ ↦ rfl, fun _ hu ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (whole_mem h (hu n)), _, rfl⟩,
      fun s _ ↦ ⟨univ, mem_iUnion.mpr ⟨0, rfl⟩, subset_univ s⟩⟩⟩

theorem bot_of_menger [Infinite I] [Nonempty A] (h : Wins .point .fin .sequence (Space I A)) :
    ∃ a : A, IsBot a := by
  obtain ⟨a⟩ := ‹Nonempty A›
  let e := Infinite.natEmbedding I
  have hc : CompactSpace (WithUpperSet A) := compact_of_power (SatX3.wins_of_surjective
    (f := fun x : Space I A ↦ x ∘ e) (continuous_pi fun n ↦ continuous_apply (e n))
    e.injective.surjective_comp_right h)
  rcases Topology.IsUpperSet.compactSpace_iff.mp hc with he | hb
  · exact (he.false (toUpperSet a)).elim
  · exact hb

theorem menger_iff [Infinite I] [Nonempty A] :
    Wins .point .fin .sequence (Space I A) ↔ ∃ a : A, IsBot a :=
  ⟨bot_of_menger, fun h ↦ (rothberger h).finite⟩

end TopologyByExample.RayPowers
