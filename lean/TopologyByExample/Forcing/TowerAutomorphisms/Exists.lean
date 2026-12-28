/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.Presentation

/-!
# Existence of the iteration of tower forcings

The order of the tower forcing at each stage is defined by one formula from the generic filter, so
there is a finite support iteration with these orders. If the permutation of a stage keeps some
promises in a generic extension, then a condition in the generic filter forces this.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}}

/-- The normal conditions form a set of the ground model. -/
theorem exists_normal_set (ok : D.Ok N.carrier) (B : Book N) :
    ∃ Q ∈ N.carrier, ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
  obtain ⟨P, hP, h⟩ := definable_normal ok B.index_top 0
  refine ⟨ZFSet.sep P (fsDomain N.carrier (aleph2In N.carrier)),
    sep_mem_of_definable hP (fsDomain_mem aleph2In_mem), fun p hp ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hp, h p hp]
  exact ⟨fun ⟨n, _, L, h⟩ ↦ ⟨n, L, h⟩, fun ⟨n, L, h⟩ ↦ ⟨n, n.zero_le, L, h⟩⟩

private theorem valid (ok : D.Ok N.carrier) :
    Presentation.Valid ⟨D, Normal D⟩ N := by
  refine ⟨ok.S_mem, ok.E_mem, ok.X_mem, ok.sub, ?_, exists_normal_set ok⟩
  intro β hβ a ha x hx
  obtain ⟨ζ, _, ν, h, _⟩ := ok.name _ (ok.prom β hβ a ha).1 x hx
  exact ⟨ζ, ν, h⟩

/-- Some finite support iteration uses the tower forcing at each stage. -/
theorem exists_book (ok : D.Ok N.carrier) : ∃ B : Book N, IsTower D B := by
  obtain ⟨B, hB⟩ := ((valid ok).followable (empty_mem N.carrier) (fun _ β ↦ β)
    (.var 1)).exists_book
  exact ⟨B, fun β hβ ↦ (hB β hβ).choose_spec.2⟩

/-- If the permutation of a stage keeps some promises, a condition in the filter forces this. -/
theorem exists_forces_keeps {B : Book N} (ok : D.Ok N.carrier) {α β L : ZFSet.{u}}
    (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) (hβ : β ∈ N.carrier)
    (hL : L ∈ N.carrier) {k : ℕ} (h : Keeps D K β L k) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → Keeps D K' β L k :=
  (valid ok).exists_forces_keeps hα hK hβ hL h

end TopologyByExample.Forcing.Tower
