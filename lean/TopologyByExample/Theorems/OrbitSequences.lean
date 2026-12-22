/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Strict specialisation along an open orbit

A strict generalisation in an open homeomorphism orbit can be iterated. The
resulting sequence has strictly increasing point closures and converges to
each of its terms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Filter Set Topology

namespace TopologyByExample.OrbitSequences

variable {X : Type*} [TopologicalSpace X]

/-- Iterating a homeomorphism moving a point to a strict generalisation gives
an injective sequence converging to each of its terms. -/
theorem chain (e : X ≃ₜ X) (x : X) (hu : e x ⤳ x) (hd : ¬x ⤳ e x) :
    let f := fun n : ℕ ↦ (e : X → X)^[n] x
    StrictMono (fun n ↦ closure ({f n} : Set X)) ∧ Injective f ∧
      ∀ k, Tendsto f atTop (𝓝 (f k)) := by
  let f (n : ℕ) := (e : X → X)^[n] x
  have hs : StrictMono (fun n ↦ closure ({f n} : Set X)) := by
    apply strictMono_nat_of_lt_succ
    intro n
    have h : f (n + 1) ⤳ f n ∧ ¬f n ⤳ f (n + 1) := by
      induction n with
      | zero => exact ⟨hu, hd⟩
      | succ n ih =>
        have he (m : ℕ) : f (m + 1) = e (f m) := iterate_succ_apply' e m x
        rw [he (n + 1), he n]
        rw [he n] at ih
        exact ⟨ih.1.map e.continuous, mt e.isInducing.specializes_iff.mp ih.2⟩
    exact lt_of_le_not_ge (specializes_iff_closure_subset.mp h.1)
      (mt specializes_iff_closure_subset.mpr h.2)
  refine ⟨hs, fun i j hij ↦ hs.injective (congrArg (fun t ↦ closure ({t} : Set X)) hij),
    fun k ↦ tendsto_def.mpr fun s h ↦ ?_⟩
  filter_upwards [eventually_ge_atTop k] with m hm
  exact specializes_iff_pure.mp (specializes_iff_closure_subset.mpr (hs.monotone hm)) h

/-- In a space with open homeomorphism orbits, failure of R₀ forces a
nontrivial convergent sequence. -/
theorem sequence [OpenOrbitsSpace X] (h : ¬R0Space X) :
    HasNontrivialConvergentSequence X := by
  by_contra hn
  refine h ⟨⟨fun z x hu ↦ ?_⟩⟩
  obtain ⟨e, rfl⟩ := specializes_iff_forall_open.mp hu _ (OpenOrbitsSpace.out x)
    ⟨Homeomorph.refl X, rfl⟩
  by_contra hd
  obtain ⟨_, hf, ht⟩ := chain e x hu hd
  exact hn ⟨_, _, hf, ht 0⟩

end TopologyByExample.OrbitSequences
