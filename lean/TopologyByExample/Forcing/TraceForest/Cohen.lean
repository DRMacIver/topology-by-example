/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedCCC

/-!
# A fixed copy of Cohen forcing in the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

/-- The conditions are labelled by finite binary strings, ordered by extension. -/
structure Strings (W R π : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc W rndBinSeqs π
  zero : apply π ∅ = ∅
  onto : ∀ s ∈ rndBinSeqs, ∃ ξ ∈ W, apply π ξ = s
  sub : R ⊆ ZFSet.prod W W
  le : ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ R ↔ apply π η ⊆ apply π ξ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R π : ZFSet.{u}}

private theorem ccc : HasCCC V (cohenOnePoset V) := fun _ ha h ↦
  isCountableIn_of_subset ha rndBinSeqs_mem h.1 isCountableIn_rndBinSeqs

/-- Restricting the forcing relation to a ground copy works in any extension
with the same first uncountable ordinal. -/
theorem Strings.order (h : Strings (aleph1In V) R π) (hπ : π ∈ V) :
    Book.IsCccOrder V (aleph1In V) R := by
  have hb := boundedPreorder_of_map ccc hπ h.func h.zero h.onto (l := R) fun a ha b hb ↦
    (h.le a ha b hb).trans <| by
      rw [cohenOnePoset_le_iff]
      exact ⟨fun hs ↦ ⟨apply_mem_codomain h.func ha, apply_mem_codomain h.func hb, hs⟩,
        fun hs ↦ hs.2.2⟩
  refine ⟨hb.refl, hb.top, fun a b c hab hbc ↦ ?_, hb.relCCC⟩
  obtain ⟨ha, hb'⟩ := ZFSet.pair_mem_prod.mp (h.sub hab)
  exact hb.trans a ha b hb' c (ZFSet.pair_mem_prod.mp (h.sub hbc)).2 hab hbc

theorem exists_strings (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ R ∈ V, ∃ π ∈ V, Strings (aleph1In V) R π ∧ CountableTraces (aleph1In V) R := by
  let Q := cohenOnePoset V
  have hi : HasInjectionIn V Q.P (aleph1In V) :=
    hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have ht : HasCountableTraces V Q := fun A _ _ _ ↦
    ⟨Q.P, Q.P_mem, subset_rfl, isCountableIn_rndBinSeqs, fun p hp ↦ ⟨p, hp, fun _ _ ↦ Iff.rfl⟩⟩
  obtain ⟨π, hπ, R, hr, hf, h0, hs, hsub, he, -⟩ := Book.exists_isCccOrder Q hi ccc
  refine ⟨R, hr, π, hπ, ⟨hf, h0, hs, hsub, ?_⟩, ht.pullback hπ hf hs he⟩
  intro a ha b hb
  rw [he a ha b hb, cohenOnePoset_le_iff]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨apply_mem_codomain hf ha, apply_mem_codomain hf hb, h⟩⟩

end TopologyByExample.Forcing.TraceForest
