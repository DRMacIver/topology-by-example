/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.Presentation

/-!
# Describing the tower forcing over an initial segment

The normal conditions form a set in the ground model. A condition of the
iteration can force a permutation to keep a given collection of promises.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}}

/-- The normal conditions form a set of the ground model. -/
theorem exists_normal_set (ok : D.Ok N.carrier) (B : Book N) :
    ∃ Q ∈ N.carrier, ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
  obtain ⟨P, hP, h⟩ := definable_normal ok B.index_top 0
  refine ⟨ZFSet.sep P (fsDomain N.carrier (aleph2In N.carrier)),
    sep_mem_of_definable hP (fsDomain_mem aleph2In_mem), fun p hp ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hp, h p hp]
  exact ⟨fun ⟨n, _, L, h⟩ ↦ ⟨n, L, h⟩, fun ⟨n, L, h⟩ ↦ ⟨n, n.zero_le, L, h⟩⟩

theorem Code.Ok.valid (ok : D.Ok N.carrier) :
    Presentation.Valid ⟨D.toCode, Normal D⟩ N := by
  refine ⟨ok.S_mem, ok.E_mem, ok.X_mem, ok.sub, ?_, exists_normal_set ok⟩
  intro β hβ a ha x hx
  obtain ⟨ζ, _, ν, h, _⟩ := ok.name _ (ok.prom β hβ a ha).1 x hx
  exact ⟨ζ, ν, h⟩

/-- If the permutation of a stage keeps some promises, a condition in the filter forces this. -/
theorem exists_forces_keeps {B : Book N} (ok : D.Ok N.carrier) {α β L : ZFSet.{u}}
    (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hβ : β ∈ N.carrier)
    (hL : L ∈ N.carrier) {k : ℕ} (h : Keeps D K β L k) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → Keeps D K' β L k :=
  ok.valid.exists_forces_keeps hα hK hβ hL h

end TopologyByExample.Forcing.MixedTower
