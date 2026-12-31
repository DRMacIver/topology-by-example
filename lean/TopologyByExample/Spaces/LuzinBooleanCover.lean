/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanSectionCodes
public import TopologyByExample.Spaces.LuzinBooleanSums
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Covering a set by images of a lower power

We will cover the meagre part of each positive power of the subgroup by
countably many continuous images of the preceding power. All our maps
extend continuously to the full ambient cubes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {r : OmegaOne → Cube} {m : ℕ} {X Y : Type} [TopologicalSpace X]
  [TopologicalSpace Y] {A B : Set X}

/-- The finite power of the subgroup as a subset of the ambient power. -/
def tuples (r : OmegaOne → Cube) (n : ℕ) : Set (Power n) :=
  {x | ∀ j, x j ∈ subgroup r}

/-- A countable family of continuous maps covers the set with images of the
indicated power of the subgroup. -/
def Covered (r : OmegaOne → Cube) (m : ℕ) (A : Set X) : Prop :=
  ∃ F : Set C(Power m, X), F.Countable ∧ ∀ x ∈ A, ∃ f ∈ F, x ∈ f '' tuples r m

/-- The same countable family covers any smaller set. -/
theorem Covered.mono (h : Covered r m A) (hs : B ⊆ A) : Covered r m B := by
  obtain ⟨F, hc, hf⟩ := h
  exact ⟨F, hc, fun x hx ↦ hf x (hs hx)⟩

/-- Constant maps cover any countable set. -/
theorem Covered.of_countable (hc : A.Countable) : Covered r m A := by
  refine ⟨_, hc.image (ContinuousMap.const (Power m)), fun x hx ↦ ?_⟩
  exact ⟨_, mem_image_of_mem _ hx, 0, fun _ ↦ (subgroup r).zero_mem, rfl⟩

/-- Countable unions of covered sets are covered. -/
theorem Covered.iUnion {I : Type*} [Countable I] {S : I → Set X}
    (h : ∀ i, Covered r m (S i)) : Covered r m (⋃ i, S i) := by
  choose F hc hf using h
  refine ⟨_, countable_iUnion hc, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨f, hmem, hy⟩ := hf i x hi
  exact ⟨f, mem_iUnion.mpr ⟨i, hmem⟩, hy⟩

/-- A union of two covered sets is covered. -/
theorem Covered.union (ha : Covered r m A) (hb : Covered r m B) : Covered r m (A ∪ B) := by
  obtain ⟨F, hc, hf⟩ := ha
  obtain ⟨G, hd, hg⟩ := hb
  refine ⟨_, hc.union hd, ?_⟩
  rintro x (hx | hx)
  · obtain ⟨f, hm, hy⟩ := hf x hx
    exact ⟨f, Or.inl hm, hy⟩
  obtain ⟨f, hm, hy⟩ := hg x hx
  exact ⟨f, Or.inr hm, hy⟩

/-- Compose each member of a cover with a fixed continuous map. -/
theorem Covered.image (h : Covered r m A) {g : X → Y} (hg : Continuous g) :
    Covered r m (g '' A) := by
  obtain ⟨F, hc, hf⟩ := h
  let g' : C(X, Y) := ⟨g, hg⟩
  refine ⟨_, hc.image g'.comp, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨f, hm, y, hy, rfl⟩ := hf x hx
  exact ⟨_, mem_image_of_mem _ hm, y, hy, rfl⟩

/-- Taking a product with the subgroup raises the required power by one. -/
theorem Covered.product (h : Covered r m A) :
    Covered r (m + 1) (A ×ˢ (subgroup r : Set Cube)) := by
  obtain ⟨F, hc, hf⟩ := h
  let tail : C(Power (m + 1), Power m) :=
    ⟨fun z i ↦ z i.succ, continuous_pi fun _ ↦ continuous_apply _⟩
  let first : C(Power (m + 1), Cube) := ⟨fun z ↦ z 0, continuous_apply _⟩
  let lift (f : C(Power m, X)) := (f.comp tail).prodMk first
  refine ⟨_, hc.image lift, ?_⟩
  rintro ⟨x, t⟩ ⟨hx, ht⟩
  obtain ⟨f, hm, y, hy, rfl⟩ := hf x hx
  refine ⟨_, mem_image_of_mem _ hm, Fin.cons t y, ?_, ?_⟩
  · intro i
    cases i using Fin.cases with
    | zero => rw [Fin.cons_zero]; exact ht
    | succ j => simpa only [Fin.cons_succ] using hy j
  · change (f (fun j ↦ (Fin.cons t y : Power (m + 1)) j.succ), (Fin.cons t y : Power (m + 1)) 0) = _
    simp only [Fin.cons_succ, Fin.cons_zero]

end TopologyByExample.LuzinBoolean
