/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleScale
public import TopologyByExample.Spaces.MichaelScaleArrays

/-!
# Diagonal selections covering a cofinal tail of the scale

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification SelectionPrinciples

namespace Scale

variable (s : Scale)

/-- The point of a Michael scale indexed by a given ordinal. -/
def row (a : BoundingIndex) : s.Space :=
  point (rangeCode (s.seq a)) (.inr ⟨_, mem_range_self a, rfl⟩)

/-- On a scale tail one coordinate per row of a table suffices. -/
theorem diagonal (k : ℕ → ℕ → ℕ) :
    ∃ (a : BoundingIndex) (j : ℕ → ℕ), ∀ b, a ≤ b →
      ∀ᶠ n in atTop, k n (j n) < s.seq b (j n) := by
  let g (j : ℕ) := (Finset.range (j + 1)).sup (fun n ↦ k n j)
  obtain ⟨a, ha⟩ : ∃ a, ¬s.seq a ≤ᶠ[atTop] g := by
    by_contra! h
    exact s.escapes ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  have hh (n : ℕ) : ∃ j ≥ n, g j < s.seq a j := by
    by_contra! h
    exact ha (eventually_atTop.2 ⟨n, h⟩)
  choose j hj hg using hh
  refine ⟨a, j, fun b hb ↦ ?_⟩
  have ht : s.seq a ≤ᶠ[atTop] s.seq b := by
    rcases hb.eq_or_lt with h | h
    · exact h ▸ Filter.EventuallyLE.rfl
    · exact (s.grows a b h).mono fun _ hn ↦ hn.le
  obtain ⟨N, hN⟩ := eventually_atTop.1 ht
  filter_upwards [eventually_ge_atTop N] with n hn
  have hm : k n (j n) ≤ g (j n) :=
    Finset.le_sup (f := fun i ↦ k i (j n)) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hj n)))
  exact (hm.trans_lt (hg n)).trans_le (hN _ (hn.trans (hj n)))

variable {Y : Type*} [TopologicalSpace Y] {ι : ℕ → Type*}

/-- Covers of the finite-support part times a Hurewicz space admit finite
selections with eventual coverage on a whole tail times that space. -/
theorem tail_selection (h : Hurewicz Y) (U : ∀ n, ι n → Set (s.Space × Y))
    (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n, ∀ p : s.Space, out p ∈ finiteSupport → ∀ y, ∃ i, (p, y) ∈ U n i) :
    ∃ (a : BoundingIndex) (F : ∀ n, Finset (ι n)), ∀ b, a ≤ b → ∀ y,
      ∀ᶠ n in atTop, ∃ i ∈ F n, (s.row b, y) ∈ U n i := by
  obtain ⟨F, k, hf⟩ := Family.table h U ho hc
  obtain ⟨a, j, hj⟩ := s.diagonal k
  refine ⟨a, fun n ↦ F n (j n), fun b hb y ↦ ?_⟩
  filter_upwards [hf y, hj b hb] with n hn he
  exact hn (j n) _ _ (s.mono b) rfl he

end Scale

end TopologyByExample.MichaelScale
