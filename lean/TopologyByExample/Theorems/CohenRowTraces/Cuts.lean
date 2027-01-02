/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenRowTraces.Covers
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Countable traces preclude long chains with simple sections

A countable closed cover has a member meeting both sides of
every sufficiently late cut, with the bound uniform over all
countable closed covers. This rules out a long increasing sequence
of functions and forces the bounding number to be ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Filter

namespace TopologyByExample.SetTheory.CohenRowTraces

open Cardinal Ordinal
open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- On any second countable space, every sufficiently late cut is crossed
by one member of every countable closed cover of the sequence. -/
theorem Traces.cuts (h : Traces) [SecondCountableTopology X] (x : Index → X) :
    ∃ γ : Index, ∀ β > γ, ∀ C : ℕ → Set X, (∀ j, IsClosed (C j)) →
      (∀ i, ∃ j, x i ∈ C j) → ∃ j, (∃ i < β, x i ∈ C j) ∧ (∃ i ≥ β, x i ∈ C j) := by
  obtain ⟨D, hd, hc⟩ := h.closedCovers x
  have hi : #Index = ℵ_ 2 := by rw [mk_toType, card_omega]
  obtain ⟨a⟩ : Nonempty Index := mk_ne_zero_iff.mp (by rw [hi]; exact (aleph_pos _).ne')
  choose b _ hb using fun n ↦ hd n a
  obtain ⟨γ, hg⟩ := CoverGames.rowIndices_bounded b
  refine ⟨γ, fun β hβ C hC hx ↦ ?_⟩
  obtain ⟨n, j, hj⟩ := hc C hC hx
  obtain ⟨i, hi, hm⟩ := hd n β
  exact ⟨j, ⟨b n, (hg n).trans_lt hβ, hj _ (hb n)⟩, ⟨i, hi.le, hj _ hm⟩⟩

/-- In particular no sequence of length ω₂ can have every initial
segment and its complement relatively Fσ, separating the two parts. -/
theorem Traces.no_separated_cuts (h : Traces) [SecondCountableTopology X] (x : Index → X)
    (hl : ∀ β : Index, ∃ L : ℕ → Set X, (∀ j, IsClosed (L j)) ∧
        ∀ i, (∃ j, x i ∈ L j) ↔ i < β)
    (hr : ∀ β : Index, ∃ R : ℕ → Set X, (∀ j, IsClosed (R j)) ∧
        ∀ i, (∃ j, x i ∈ R j) ↔ β ≤ i) : False := by
  obtain ⟨γ, hg⟩ := h.cuts x
  obtain ⟨D, hd, -⟩ := h.closedCovers x
  obtain ⟨β, hβ, -⟩ := hd 0 γ
  obtain ⟨L, hL, he⟩ := hl β
  obtain ⟨R, hR, hf⟩ := hr β
  let C (n : ℕ) := if n.unpair.1 = 0 then L n.unpair.2 else R n.unpair.2
  have hc (n : ℕ) : IsClosed (C n) := by
    unfold C
    split
    · exact hL _
    · exact hR _
  have hx (i : Index) : ∃ n, x i ∈ C n := by
    rcases lt_or_ge i β with hi | hi
    · obtain ⟨j, hj⟩ := (he i).mpr hi
      exact ⟨Nat.pair 0 j, by simpa [C] using hj⟩
    obtain ⟨j, hj⟩ := (hf i).mpr hi
    exact ⟨Nat.pair 1 j, by simpa [C] using hj⟩
  obtain ⟨n, ⟨i, hi, hi'⟩, k, hk, hk'⟩ := hg β hβ C hc hx
  by_cases hm : n.unpair.1 = 0
  · exact hk.not_gt ((he k).mp ⟨n.unpair.2, by simpa [C, hm] using hk'⟩)
  exact hi.not_ge ((hf i).mp ⟨n.unpair.2, by simpa [C, hm] using hi'⟩)

/-- The two sides of each cut in a strictly eventually increasing
sequence of functions are countable unions of closed sets. -/
theorem Traces.no_long_scale (h : Traces) (f : Index → ℕ → ℕ)
    (hf : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n) : False := by
  apply h.no_separated_cuts f
  · intro β
    refine ⟨fun j ↦ {g | ∀ n ≥ j, g n < f β n}, fun j ↦ ?_, fun i ↦ ?_⟩
    · simp only [ofPred_forall]
      refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ ?_
      change IsClosed ((fun g : ℕ → ℕ ↦ g n) ⁻¹' Iio (f β n))
      exact (isClosed_discrete _).preimage (continuous_apply n)
    change (∃ j, ∀ n ≥ j, f i n < f β n) ↔ _
    rw [← eventually_atTop]
    refine ⟨fun hlt ↦ ?_, hf i β⟩
    rcases lt_trichotomy i β with hi | rfl | hi
    · exact hi
    · obtain ⟨_, hn⟩ := hlt.exists
      exact hn.false.elim
    obtain ⟨_, hn, hn'⟩ := (hlt.and (hf β i hi)).exists
    exact (hn.asymm hn').elim
  intro β
  refine ⟨fun j ↦ {g | ∀ n ≥ j, f β n ≤ g n}, fun j ↦ ?_, fun i ↦ ?_⟩
  · simp only [ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ ?_
    change IsClosed ((fun g : ℕ → ℕ ↦ g n) ⁻¹' Ici (f β n))
    exact (isClosed_discrete _).preimage (continuous_apply n)
  change (∃ j, ∀ n ≥ j, f β n ≤ f i n) ↔ _
  rw [← eventually_atTop]
  constructor
  · intro hle
    by_contra! hi
    obtain ⟨_, hn, hn'⟩ := (hle.and (hf i β hi)).exists
    exact hn.not_gt hn'
  intro hi
  rcases hi.eq_or_lt with rfl | hi
  · exact Eventually.of_forall fun _ ↦ le_rfl
  exact (hf β i hi).mono fun _ hn ↦ hn.le

/-- The trace principle alone forces the bounding number to be ℵ₁. -/
theorem Traces.bounding (h : Traces) : boundingNumber = ℵ₁ := by
  refine le_antisymm (le_of_not_gt fun hn ↦ ?_) aleph_one_le_boundingNumber
  have hb : ℵ_ 2 ≤ boundingNumber := by
    rw [← one_add_one_eq_two, ← succ_aleph]
    exact Order.succ_le_of_lt hn
  obtain ⟨e⟩ := Ordinal.type_le_iff.mp (show Ordinal.type (α := Index) LT.lt ≤
      Ordinal.type (α := BoundingIndex) LT.lt by
    rw [Ordinal.type_toType, Ordinal.type_toType, ← ord_aleph]
    exact ord_le_ord.mpr hb)
  obtain ⟨f, -, hf, -⟩ := exists_bounding_scale
  exact h.no_long_scale (fun i ↦ f (e i)) fun _ _ hi ↦ hf _ _ (e.map_rel_iff.mpr hi)

end TopologyByExample.SetTheory.CohenRowTraces
