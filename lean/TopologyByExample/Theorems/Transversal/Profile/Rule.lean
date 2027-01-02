/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Countable
public import TopologyByExample.Theorems.Transversal.Symmetric.Model
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Compatibility of the seven local selection properties

For a proposed profile of the five α-properties and two transversal
dichotomies, the ordering and the two factorisations are necessary.
Meets of realizable profiles are realizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The order and the two factorisations. -/
def Compatible (P : Kind → Prop) (A B : Prop) : Prop :=
  FinalSegment P ∧ (P .half ↔ P .two ∧ A) ∧ (P .three ↔ P .four ∧ B)

/-- An exact local realization. -/
def Possible (P : Kind → Prop) (A B : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
    (∀ k, Selects k x ↔ P k) ∧ (FullAt x ↔ A) ∧ (PartialAt x ↔ B)

variable {X : Type*} [TopologicalSpace X] {P Q : Kind → Prop} {A B C E : Prop}

theorem at_point (x : X) :
    Compatible (fun k ↦ Selects k x) (FullAt x) (PartialAt x) :=
  ⟨selects_finalSegment x, half_iff_two_full, three_iff_four_partial⟩

theorem at_space (X : Type*) [TopologicalSpace X] :
    Compatible (fun k ↦ Space k X) (FullTransversalDichotomy X)
      (PartialTransversalDichotomy X) :=
  ⟨space_finalSegment X, space_half_iff_two_full, space_three_iff_four_partial⟩

theorem Possible.compatible (h : Possible P A B) : Compatible P A B := by
  obtain ⟨X, t, x, hx, ha, hb⟩ := h
  rw [← funext fun k ↦ propext (hx k), ← ha, ← hb]
  exact at_point x

theorem Possible.meet (h : Possible P A B) (g : Possible Q C E) :
    Possible (fun k ↦ P k ∧ Q k) (A ∧ C) (B ∧ E) := by
  obtain ⟨X, t, x, hx, ha, hb⟩ := h
  obtain ⟨Y, v, y, hy, hc, he⟩ := g
  obtain ⟨Z, w, z, hz, hf, hp⟩ := axes x y
  exact ⟨Z, w, z, fun k ↦ (hz k).trans (and_congr (hx k) (hy k)),
    hf.trans (and_congr ha hc), hp.trans (and_congr hb he)⟩

theorem Possible.almostDiscrete (h : Possible P A B) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ (∀ k, @Space k ℕ t ↔ P k) ∧
      (@FullTransversalDichotomy ℕ t ↔ A) ∧ (@PartialTransversalDichotomy ℕ t ↔ B) := by
  obtain ⟨X, t, x, hx, ha, hb⟩ := h
  obtain ⟨v, ht, hu, hd, he, hf, hp⟩ := almostDiscrete_point x
  exact ⟨v, ht, hu, hd, fun k ↦ (he k).trans (hx k), hf.trans ha, hp.trans hb⟩

theorem Possible.symmetric (h : Possible P A B) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), SymmetricWitness Y ∧
      (∀ k, Space k Y ↔ P k) ∧ (FullTransversalDichotomy Y ↔ A) ∧
      (PartialTransversalDichotomy Y ↔ B) := by
  obtain ⟨X, t, x, hx, ha, hb⟩ := h
  obtain ⟨Y, v, hy, he, hf, hp⟩ := symmetric_point x
  exact ⟨Y, v, hy, fun k ↦ (he k).trans (hx k), hf.trans ha, hp.trans hb⟩

end TopologyByExample.Alpha.Transversal.Profile
