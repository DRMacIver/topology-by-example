/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowBlocks
public import TopologyByExample.Theorems.BaireSouslin
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Category and the four successive α-gaps

On every disjoint matrix, α₁.₅ forces the cofinite ideal to be
nonmeagre, and α₂ forces this even for the smaller of the two
intersection ideals. Each implication reverses.

At the first gap there is a proper ideal without the Baire property.
At the third gap even the largest ideal can be meagre while the
infinite-intersection ideal is still tall. At the other two gaps the
corresponding stronger requirement leaves only the finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal Filter MeasureTheory

namespace TopologyByExample.Alpha

variable {J : Set (Set ℕ)}

/-- A proper ideal on the integers with the Baire property is meagre.
Pin a prefix on which it is residual and take two complementary tails. -/
theorem isMeagre_of_ideal (h : Law J) (hb : BaireMeasurableSet (codes J)) :
    IsMeagre (codes J) := by
  by_contra hn
  obtain ⟨U, hu, ⟨p, hp⟩, he⟩ := exists_open_of_not_isMeagre hb hn
  obtain ⟨n, hsub⟩ := prefix_mem (hu.mem_nhds hp)
  have hr : ∀ᶠ z in residual (ℕ → Bool), decode (pin p n z) ∈ J :=
    ((tendsto_residual_of_isOpenMap (pin_continuous p n) (pin_open p n)).eventually he).mono
      fun z hz ↦ hz (hsub (pin_mem p n z))
  let flip : (ℕ → Bool) → ℕ → Bool := fun z i ↦ !(z i)
  have hc : Continuous flip := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)
  have hi : Involutive flip := fun z ↦ funext fun i ↦ Bool.not_not (z i)
  let e : (ℕ → Bool) ≃ₜ (ℕ → Bool) := ⟨⟨flip, flip, hi, hi⟩, hc, hc⟩
  obtain ⟨z, hz, hw⟩ := (dense_of_mem_residual (hr.and
    ((tendsto_residual_of_isOpenMap e.continuous e.isOpenMap).eventually hr))).nonempty
  apply h.proper
  refine h.lower ?_ (h.union (h.finite (finite_Iio n)) (h.union hz hw))
  intro i _
  by_cases hlt : i < n
  · exact .inl hlt
  right
  change pin p n z i = true ∨ pin p n (flip z) i = true
  cases hzi : z i <;> simp only [pin, ite_eq_right hlt, flip, hzi, Bool.not_false, or_true,
    true_or, Bool.not_true]

variable {X : Type*} [TopologicalSpace X] {x : X}
  {q : Portion} {s : ℕ → Set X}

/-- Nonmeagreness of a row ideal is precisely the whole-block condition. -/
theorem rowIdeal.blocks_iff :
    CoversBlocks (rowIdeal q x s) ↔ ¬ IsMeagre (codes (rowIdeal q x s)) :=
  coversBlocks_iff fun {_ _} ↦ lower

/-- α₁.₅ is equivalent to nonmeagreness of every cofinite-capture ideal. -/
theorem half_iff_nonmeagre :
    Selects .half x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ¬ IsMeagre (codes (rowIdeal .cofinite x s)) := by
  simp only [half_iff_blocks, rowIdeal.blocks_iff]

/-- Nonmeagreness of the weakest ideal on every matrix already gives α₂. -/
theorem two_iff_nonmeagre_hit :
    Selects .two x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ¬ IsMeagre (codes (rowIdeal .hit x s)) := by
  exact ⟨fun h s hs hd ↦ rowIdeal.blocks_iff.mp (CoversBlocks.full
    (two_iff_hit_full.mp h s hs hd)), fun h ↦ two_of_hit_blocks
      fun s hs hd ↦ rowIdeal.blocks_iff.mpr (h _ hs hd)⟩

/-- α₂ is equivalent to nonmeagreness of every infinite-intersection ideal. -/
theorem two_iff_nonmeagre :
    Selects .two x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ¬ IsMeagre (codes (rowIdeal .infinite x s)) := by
  exact ⟨fun h s hs hd ↦ rowIdeal.blocks_iff.mp (CoversBlocks.full
    (two_iff_full.mp h s hs hd)), fun h ↦ two_of_hit_blocks
      fun s hs hd ↦ (rowIdeal.blocks_iff.mpr (h _ hs hd)).mono rowIdeal.infinite_subset⟩

/-- At the first gap some cofinite-capture ideal lacks the Baire property. -/
theorem half_not_one_ideal (h : Selects .half x) (hn : ¬ Selects .one x) :
    ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      Law (rowIdeal .cofinite x s) ∧ ¬ IsMeagre (codes (rowIdeal .cofinite x s)) ∧
      ¬ BaireMeasurableSet (codes (rowIdeal .cofinite x s)) := by
  rw [one_iff_full] at hn
  push Not at hn
  obtain ⟨s, hs, hd, hn⟩ := hn
  have hl := rowIdeal.law hs (mt rowIdeal.full_iff.mpr hn)
  have hm := half_iff_nonmeagre.mp h s hs hd
  exact ⟨s, hs, hd, hl, hm, fun hb ↦ hm (isMeagre_of_ideal hl hb)⟩

/-- An analytic cofinite-capture ideal on every disjoint matrix
precludes the first gap. -/
theorem one_of_half_of_analytic (h : Selects .half x)
    (ha : ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      AnalyticSet (codes (rowIdeal .cofinite x s))) : Selects .one x := by
  by_contra hn
  obtain ⟨s, hs, hd, -, -, hb⟩ := half_not_one_ideal h hn
  exact hb (baireMeasurableSet_of_analytic (ha s hs hd))

/-- At the second gap the first ideal can be Fin while the second is full. -/
theorem two_not_half_ideal (h : Selects .two x) (hn : ¬ Selects .half x) :
    ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      rowIdeal .cofinite x s = {I | I.Finite} ∧ rowIdeal .infinite x s = univ := by
  rw [half_iff_tall, rowIdeal.not_tall_iff] at hn
  obtain ⟨s, hs, hd, he⟩ := hn
  exact ⟨s, hs, hd, he, two_iff_full.mp h s hs hd⟩

/-- At the third gap even the largest ideal can be meagre with
the middle one still tall. -/
theorem three_not_two_ideal (h : Selects .three x) (hn : ¬ Selects .two x) :
    ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      Tall (rowIdeal .infinite x s) ∧ IsMeagre (codes (rowIdeal .infinite x s)) ∧
      IsMeagre (codes (rowIdeal .hit x s)) := by
  rw [two_iff_nonmeagre_hit] at hn
  push Not at hn
  obtain ⟨s, hs, hd, hm⟩ := hn
  exact ⟨s, hs, hd, three_iff_tall.mp h s hs hd,
    hm.mono (fun _ hz ↦ rowIdeal.infinite_subset hz), hm⟩

/-- At the fourth gap the middle ideal can be Fin, with the largest tall. -/
theorem four_not_three_ideal (h : Selects .four x) (hn : ¬ Selects .three x) :
    ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      rowIdeal .infinite x s = {I | I.Finite} ∧ Tall (rowIdeal .hit x s) := by
  rw [three_iff_tall, rowIdeal.not_tall_iff] at hn
  obtain ⟨s, hs, hd, he⟩ := hn
  exact ⟨s, hs, hd, he, four_iff_tall.mp h s hs hd⟩

/-- Without α₄ even the last ideal can be Fin. -/
theorem not_four_iff_fin :
    ¬ Selects .four x ↔ ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
      rowIdeal .hit x s = {I | I.Finite} := by
  rw [four_iff_tall, rowIdeal.not_tall_iff]

end TopologyByExample.Alpha
