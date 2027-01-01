/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiScale

/-!
# An ordered family of intervals catching arbitrary height choices

When 𝔟 = 𝔡, take a dominating scale and build an interval in each
column at each stage of a second recursion. Place the interval
eventually above all earlier intervals. Evaluate the scale at the
pair consisting of the column and the new lower endpoint to obtain
the upper endpoint. Thus even a choice made as a function of the
lower endpoint is bounded by the upper endpoint at all late stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips

open CardinalCharacteristics

/-- The two bounds on an interval in each column and the properties
we need from the sequence of such interval systems. -/
structure System where
  /-- The lower endpoints. -/
  lower : BoundingIndex → ℕ → ℕ
  /-- The upper endpoints. -/
  upper : BoundingIndex → ℕ → ℕ
  /-- All intervals are nonempty. -/
  le : ∀ i n, lower i n ≤ upper i n
  /-- Any later strip is eventually strictly above an earlier one. -/
  sep : ∀ ⦃i j⦄, i < j → ∀ᶠ n in atTop, upper i n < lower j n
  /-- The strips rise past every prescribed function. -/
  high : ∀ f : ℕ → ℕ, ∃ i, ∀ᶠ n in atTop, f n < lower i n
  /-- On every sufficiently late strip, a prescribed function evaluated
  at the lower endpoints is eventually below the upper endpoints. -/
  catches : ∀ f : ℕ → ℕ → ℕ, ∃ i, ∀ j ≥ i, ∀ᶠ n in atTop, f n (lower j n) ≤ upper j n

namespace Build

/-- Evaluate the scale on the new lower endpoint. -/
def topHeight (d g : ℕ → ℕ) (n : ℕ) := max (g n) (d (Nat.pair n (g n)))

/-- Choose the lower bound after the earlier upper bounds are known. -/
def base (d : BoundingIndex → ℕ → ℕ) : BoundingIndex → ℕ → ℕ :=
  wellFounded_lt.fix fun i old ↦ BoundingScale.next i
    (fun j ↦ topHeight (d j.val) (old j.val j.property)) (d i)

variable (d : BoundingIndex → ℕ → ℕ)

/-- The exact list of earlier bounds used in the recursion. -/
theorem base_eq (i : BoundingIndex) :
    base d i = BoundingScale.next i
      (fun j ↦ topHeight (d j.val) (base d j.val)) (d i) := by
  rw [base, WellFounded.fix_eq]

/-- The new lower bound dominates the current term of the scale. -/
theorem le_base (i : BoundingIndex) (n : ℕ) : d i n ≤ base d i n := by
  rw [base_eq]
  exact (BoundingScale.exists_next _ _ _).choose_spec.2.1 n

/-- The lower bound strictly dominates each earlier upper bound. -/
theorem sep {i j : BoundingIndex} (h : i < j) :
    ∀ᶠ n in atTop, topHeight (d i) (base d i) n < base d j n := by
  rw [base_eq d j]
  exact (BoundingScale.exists_next j
    (fun k ↦ topHeight (d k.val) (base d k.val)) (d j)).choose_spec.2.2 ⟨i, h⟩

/-- A dominating family indexed by 𝔟 which dominates on every final segment. -/
theorem dominating (h : boundingNumber = dominatingNumber) :
    ∃ d : BoundingIndex → ℕ → ℕ, ∀ f : ℕ → ℕ, ∃ i, ∀ j ≥ i, f ≤ᶠ[atTop] d j := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  let e : BoundingIndex ≃ F := Classical.choice
    (Cardinal.eq.mp (cardinal_boundingIndex.trans (h.trans hc.symm)))
  let g (i) := (e i).val
  refine ⟨BoundingScale.family g, fun f ↦ ?_⟩
  obtain ⟨a, ha, hf⟩ := hF f
  obtain ⟨i, hi⟩ := e.surjective ⟨a, ha⟩
  have hfi : f ≤ᶠ[atTop] g i := by simpa only [g, hi] using hf
  have hle := hfi.trans (Eventually.of_forall (BoundingScale.le_family g i))
  refine ⟨i, fun j hij ↦ ?_⟩
  rcases hij.eq_or_lt with rfl | hlt
  · exact hle
  exact hle.trans ((BoundingScale.eventually_lt_family g hlt).mono fun _ hn ↦ hn.le)

end Build

/-- Ordered strips with the two domination properties exist under 𝔟 = 𝔡. -/
theorem exists_system (h : boundingNumber = dominatingNumber) : Nonempty System := by
  obtain ⟨d, hd⟩ := Build.dominating h
  refine ⟨⟨Build.base d, fun i ↦ Build.topHeight (d i) (Build.base d i),
    fun _ _ ↦ le_max_left _ _, fun {_ _} ↦ Build.sep d, ?_, ?_⟩⟩
  · intro f
    obtain ⟨i, hi⟩ := hd (fun n ↦ f n + 1)
    exact ⟨i, (hi i le_rfl).mono fun n hn ↦ hn.trans (Build.le_base d i n)⟩
  intro f
  obtain ⟨i, hi⟩ := hd (fun p ↦ f p.unpair.1 p.unpair.2)
  refine ⟨i, fun j hij ↦ ?_⟩
  have ht : Tendsto (fun n ↦ Nat.pair n (Build.base d j n)) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ Nat.left_le_pair _ _) tendsto_id
  filter_upwards [ht.eventually (hi j hij)] with n hn
  simp only [Nat.unpair_pair] at hn
  exact hn.trans (le_max_right _ _)

end TopologyByExample.Alpha.Strips
