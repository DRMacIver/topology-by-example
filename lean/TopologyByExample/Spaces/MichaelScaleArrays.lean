/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleRectangles
public import TopologyByExample.Theorems.HurewiczSelection

/-!
# Simultaneous selections at every finite support bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open ScaleSets MichaelModification SelectionPrinciples

variable {Y : Type*} [TopologicalSpace Y]

/-- Hurewicz selections for an array of covers. Eventually in the first index
the selection covers a given point simultaneously at all second indices. -/
theorem select_array (h : Hurewicz Y) (W : ℕ → ℕ → Y → Set Y)
    (ho : ∀ n j y, IsOpen (W n j y)) (hc : ∀ n j y, y ∈ W n j y) :
    ∃ T : ℕ → ℕ → Finset Y, ∀ y, ∀ᶠ n in atTop, ∀ j, ∃ z ∈ T n j, y ∈ W n j z := by
  obtain ⟨S, hs⟩ := h.select (ι := fun _ ↦ Y) (fun p ↦ W p.unpair.1 p.unpair.2)
    (fun _ _ ↦ ho _ _ _) fun _ y ↦ ⟨y, hc _ _ _⟩
  refine ⟨fun n j ↦ S (Nat.pair n j), fun y ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hs y)
  filter_upwards [eventually_ge_atTop N] with n hn j
  simpa only [Nat.unpair_pair] using hN _ (hn.trans (Nat.left_le_pair n j))

namespace Family

variable {A : Family} {ι : ℕ → Type*}

/-- By selecting over the second factor one gets a table of finite choices and cutoffs.
A sufficiently late row works for every increasing enumeration beyond the cutoff
at the requested coordinate. -/
theorem table (h : Hurewicz Y) (U : ∀ n, ι n → Set (A.space × Y))
    (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n, ∀ p : A.space, out p ∈ finiteSupport → ∀ y, ∃ i, (p, y) ∈ U n i) :
    ∃ (F : ∀ n, ℕ → Finset (ι n)) (k : ℕ → ℕ → ℕ), ∀ y, ∀ᶠ n in atTop,
      ∀ (j : ℕ) (p : A.space) (f : ℕ → ℕ), StrictMono f → out p = rangeCode f →
        k n j < f j → ∃ i ∈ F n j, (p, y) ∈ U n i := by
  classical
  choose B m W hw hy hs using fun n j y ↦ patch (ho n) (hc n) j y
  obtain ⟨T, ht⟩ := select_array h W hw hy
  refine ⟨fun n j ↦ (T n j).biUnion (B n j), fun n j ↦ (T n j).sup (m n j), fun y ↦ ?_⟩
  filter_upwards [ht y] with n hn j p f hf he hm
  obtain ⟨z, hz, hyz⟩ := hn j
  have hu : m n j z < f j := (Finset.le_sup (f := m n j) hz).trans_lt hm
  have hp : truncate (out p) (m n j z) ∈ supportBound j := by
    rw [he]
    exact truncate_mem_supportBound (rangeCode_sparse_prefix hf hu)
  obtain ⟨i, hi, ha⟩ := hs n j z y hyz p hp
  exact ⟨i, Finset.mem_biUnion.mpr ⟨z, hz, hi⟩, ha⟩

end Family

end TopologyByExample.MichaelScale
