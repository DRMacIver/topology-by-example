/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverStep
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# Refining through all the Borel matrices

Following the countable-chain construction for pairs of γ-sets, retain
both endpoints of every pattern and all their finite modifications.
Now the two sides together satisfy the Borel selection requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair
open scoped MeasureTheory

/-- The points retained at a collection of stages. -/
def points (S : Set Pattern) :=
  ⋃ p ∈ S, ⋃ b : Bool, variants (p.point b)

theorem points_mono {S T : Set Pattern} (h : S ⊆ T) : points S ⊆ points T :=
  iUnion₂_mono' fun p hp ↦ ⟨p, h hp, Subset.rfl⟩

theorem variants_subset {S : Set Pattern} {p : Pattern} (h : p ∈ S) (b : Bool) :
    variants (p.point b) ⊆ points S :=
  fun _ hx ↦ mem_iUnion₂.mpr ⟨p, h, mem_iUnion.mpr ⟨b, hx⟩⟩

theorem point_mem {S : Set Pattern} {p : Pattern} (h : p ∈ S) (b : Bool) :
    p.point b ∈ points S :=
  variants_subset h b (Eventually.of_forall fun _ ↦ rfl)

/-- One row matrix and one bound on the free positions. -/
abbrev Task := (ℕ → ℕ → {A : Set Bits // MeasurableSet[borel Bits] A}) × (ℕ → ℕ)

/-- Discard the Borel witnesses from the matrix. -/
def entries (t : Task) (n k : ℕ) := (t.1 n k).val

private theorem tasks (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ t : OmegaOne → Task, Surjective t := by
  have hb : #{U : Set Bits // MeasurableSet[borel Bits] U} ≤ 𝔠 := by
    have := (countable_countableBasis Bits).to_subtype
    have h := MeasurableSpace.cardinal_measurableSet_le_continuum
      (s := countableBasis Bits) (mk_le_aleph0.trans aleph0_le_continuum)
    rwa [← (isBasis_countableBasis Bits).borel_eq_generateFrom] at h
  have hf {X : Type} (h : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
    rw [← power_def, mk_nat]
    exact (power_le_power_right h).trans_eq continuum_power_aleph0
  have hc : #Task ≤ #OmegaOne := by
    change #Task ≤ #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [Task, mk_prod, lift_id, lift_id, mk_toType, Ordinal.card_omega, ← hCH]
    exact mul_le_of_le aleph0_le_continuum (hf (hf hb)) (hf (mk_nat.le.trans aleph0_le_continuum))
  have : Nonempty Task :=
    ⟨(fun _ _ ↦ ⟨∅, @MeasurableSet.empty Bits (borel Bits)⟩, fun _ ↦ 0)⟩
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, invFun_surjective e.injective⟩

/-- At each stage a matrix that covers the points so far admits a selection
which works on all possible future points. -/
structure Solves (q : Pattern) (S : Set Pattern) (t : Task) : Prop where
  /-- Refine every earlier pattern. -/
  refines : ∀ r ∈ S, q.Refines r
  /-- Leave free positions sufficiently far apart. -/
  thin : q.Thin t.2
  /-- Meet the Borel selection requirement. -/
  select : Covers (entries t) (points S ∪ variants (q.point false)) →
    Chosen (entries t) (points S ∪ {x | q.Admits x})

private theorem step (t : Task) (a : OmegaOne) (prev : ∀ b, b < a → Pattern) :
    ∃ q, ∀ S, S = range (fun b : Iio a ↦ prev b.val b.property) → Pattern.Chain S →
      Solves q S t := by
  let S := range fun b : Iio a ↦ prev b.val b.property
  by_cases h : Pattern.Chain S
  · have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hs : S.Countable := countable_range _
    obtain ⟨p, hp⟩ := h.diagonal hs
    have hd : (points S).Countable :=
      hs.biUnion fun _ _ ↦ countable_iUnion fun _ ↦ variants_countable _
    obtain ⟨q, hq, ht, hc⟩ := refine_step p (entries t) (fun n k ↦ (t.1 n k).property) hd t.2
    refine ⟨q, ?_⟩
    rintro _ rfl _
    exact ⟨fun r hr ↦ hq.trans (hp r hr), ht, hc⟩
  exact ⟨Pattern.blank, by rintro _ rfl hs; exact (h hs).elim⟩

/-- Under CH all tasks can be met along one sequence of refinements. -/
theorem refine_all (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ p : OmegaOne → Pattern, (∀ a b, a < b → (p b).Refines (p a)) ∧
      ∀ t : Task, ∃ a, Solves (p a) (earlier p a) t := by
  obtain ⟨t, ht⟩ := tasks hCH
  let p : OmegaOne → Pattern := wellFounded_lt.fix fun a prev ↦ (step (t a) a prev).choose
  have spec (a) : Solves (p a) (earlier p a) (t a) := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have h : Pattern.Chain (earlier p a) := by
        rintro _ ⟨b, rfl⟩ _ ⟨c, rfl⟩
        rcases lt_trichotomy b c with h | rfl | h
        · exact .inr ((ih c c.property).refines _ (mem_earlier p h))
        · exact .inl (p b).refines_self
        exact .inl ((ih b b.property).refines _ (mem_earlier p h))
      have eq : p a = (step (t a) a (fun b _ ↦ p b)).choose := by
        unfold p
        rw [WellFounded.fix_eq]
      rw [eq]
      exact (step (t a) a (fun b _ ↦ p b)).choose_spec _ rfl h
  refine ⟨p, fun _ b h ↦ (spec b).refines _ (mem_earlier _ h), fun s ↦ ?_⟩
  obtain ⟨a, rfl⟩ := ht s
  exact ⟨a, spec a⟩

end TopologyByExample.OpenProblems.Resolved.SilverSelection
