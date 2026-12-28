/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Poset
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.PartitionPromise.NewPoint
import TopologyByExample.Forcing.Universe.QSet

/-!
# Coding finite sequences of countable ordinals by promises

For each point of Cantor space take the full tree with a single promise avoiding that point.
The point is determined by the promise, so the forcing has room for all finite words on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Distinct points of Cantor space give distinct promises on the full tree. -/
private theorem cantor_injects_promise : HasInjectionIn V (cantorRealsIn V) (promisePoset V).P := by
  let P (x p : ZFSet.{u}) := ∃ F ∈ families V, p = ZFSet.pair rndBinSeqs.{u} F ∧
    ∀ t ∈ rndBinSeqs.{u}, (∃ a ∈ F, t ∈ a) ↔ t ⊆ x
  have hb := rndBinSeqs_mem (M := V)
  have hs := families_mem (V := V)
  have hd : Definable2 V P := by unfold P; zfdef
  refine hasInjectionIn_of_selector cantorRealsIn_mem (promisePoset V).P_mem hd ?_ ?_
  · intro x hx
    obtain ⟨hxV, hf⟩ := mem_cantorRealsIn.mp hx
    have hr := rows_point hxV
    refine ⟨_, mem_iff.mpr ⟨hr, thin_point hf rndBinSeqs_isSacksTree⟩, _, hr.mem_families, rfl,
      fun t ht ↦ ?_⟩
    simp only [ZFSet.mem_singleton, exists_eq_left, ZFSet.mem_sep, ht, true_and]
  · rintro x hx y hy p _ ⟨F, -, rfl, hF⟩ ⟨G, -, he, hG⟩
    obtain rfl := (ZFSet.pair_inj.mp he).2
    exact point_eq (mem_cantorRealsIn.mp hx).2 (mem_cantorRealsIn.mp hy).2 fun t ht h ↦
      (hG t ht).mp ((hF t ht).mpr h)

/-- The forcing with promises admits all finite words on ω₁ as indices. -/
theorem words_inject_promise :
    HasInjectionIn V (finSeqs (aleph1In V)) (promisePoset V).P := by
  have hf := finSeqs_mem_of_mem (aleph1In_mem (M := V))
  exact hasInjectionIn_trans hf aleph1In_mem (promisePoset V).P_mem
    (hasInjectionIn_finSeqs_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hf)
    (hasInjectionIn_trans aleph1In_mem cantorRealsIn_mem (promisePoset V).P_mem
      (hasInjectionIn_aleph1_of_not_isCountableIn cantorRealsIn_mem
        not_isCountableIn_cantorRealsIn) cantor_injects_promise)

end TopologyByExample.Forcing.FanIteration
