/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Weights
import TopologyByExample.Forcing.RandomSouslin.Cross

/-!
# Avoiding finitely many events with distinct slots

If no condition in an event reaches its slot threshold, the event
uses at most twice that share of the original measure. For distinct
slots the resulting geometric sum is strictly less than half.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p E T : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

private theorem geometric {a : ℝ} (ha : 0 < a) (I : Finset ℕ) :
    ∑ i ∈ I, a / (4 * 2 ^ i) < a / 2 := by
  obtain ⟨k, hk⟩ := I.exists_nat_subset_range
  refine lt_of_le_of_lt (Finset.sum_le_sum_of_subset_of_nonneg hk
    (fun _ _ _ ↦ by positivity)) ?_
  have h (n : ℕ) : ∑ i ∈ Finset.range n, a / (4 * 2 ^ i) + a / (2 * 2 ^ n) = a / 2 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, add_assoc, pow_succ, ← ih]
      congr 1
      field_simp
      ring
  exact lt_of_lt_of_eq (lt_add_of_pos_right _ (by positivity)) (h k)

private theorem small {S : ZFSet.{u} → Prop} (h : IsRegularSet P S) (hp : p ∈ P.P)
    {n : ℕ} (hs : ∀ q, P.Le q p → S q →
      ¬ m.μ.real (m.c p) ≤ 8 * 2 ^ n * m.μ.real (m.c q)) :
    m.μ.real (m.c p ∩ m.event S) ≤ m.μ.real (m.c p) / (4 * 2 ^ n) := by
  have hμ := m.pos p hp
  by_contra! hl
  obtain ⟨q, hqp, hq, hqμ⟩ := m.exists_le_half h hp (lt_trans (by positivity) hl)
  apply hs q hqp hq
  rw [div_lt_iff₀ (by positivity)] at hl
  linarith [mul_lt_mul_of_pos_right hqμ (show (0 : ℝ) < 8 * 2 ^ n by positivity)]

/-- Avoid all the events while keeping more than half the original measure. -/
theorem avoids {ι : Type*} (m : MeasureRep.{u, v} M.carrier P) (hp : p ∈ P.P)
    {S : ι → ZFSet.{u} → Prop} (h : ∀ i, IsRegularSet P (S i))
    (F : Finset ι) (f : ι → ℕ) (hf : Set.InjOn f (↑F : Set ι))
    (hs : ∀ i ∈ F, ∀ q, P.Le q p → S i q →
      ¬ m.μ.real (m.c p) ≤ 8 * 2 ^ f i * m.μ.real (m.c q)) :
    ∃ q, P.Le q p ∧ (∀ i ∈ F, Perp P (S i) q) ∧ m.μ.real (m.c p) / 2 < m.μ.real (m.c q) := by
  have hμ := m.pos p hp
  have hsum : ∑ i ∈ F, m.μ.real (m.c p ∩ m.event (S i)) < m.μ.real (m.c p) / 2 := by
    have hg := geometric hμ (F.image f)
    rw [Finset.sum_image hf] at hg
    exact lt_of_le_of_lt (Finset.sum_le_sum fun i hi ↦ small (h i) hp (hs i hi)) hg
  have htotal : m.μ.real (m.c p) ≤ m.μ.real (m.c p \ ⋃ i ∈ F, m.event (S i)) +
      ∑ i ∈ F, m.μ.real (m.c p ∩ m.event (S i)) := by
    refine (measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
      ((measureReal_union_le _ (⋃ i ∈ F, m.c p ∩ m.event (S i))).trans
        (add_le_add_right (measureReal_biUnion_finset_le _ _) _))
    by_cases hx' : x ∈ ⋃ i ∈ F, m.event (S i)
    · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hx'
      exact .inr (Set.mem_iUnion₂.mpr ⟨i, hi, hx, hxi⟩)
    · exact .inl ⟨hx, hx'⟩
  exact m.exists_le_perp h F hp (by positivity) (by linarith)

end TopologyByExample.Forcing.RandomFree
