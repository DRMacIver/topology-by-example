/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsCodes

/-!
# Simultaneous approximation at a guessed limit stage

Apply the approximation lemma of Tsaban at a cofinal set of smaller
stages. Each finite list of coordinates can be matched infinitely
often. Exhausting the initial segment then gives one sequence with
distinct terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiamondRows

open Tsaban

/-- Choose different representatives from a sequence of infinite sets. -/
theorem distinct_choices {α : Type*} (A : ℕ → Set α) (h : ∀ n, (A n).Infinite) :
    ∃ f : ℕ → α, Function.Injective f ∧ ∀ n, f n ∈ A n := by
  have fresh (n : ℕ) (p : ∀ k, k < n → α) :
      ∃ x ∈ A n, ∀ k, ∀ hk : k < n, x ≠ p k hk := by
    obtain ⟨x, hx, hm⟩ := ((h n).sdiff
      (finite_range (fun k : Fin n ↦ p k k.isLt))).nonempty
    exact ⟨x, hx, fun k hk he ↦ hm ⟨⟨k, hk⟩, he.symm⟩⟩
  let f : ℕ → α := WellFoundedLT.fix fun n p ↦ (fresh n p).choose
  have hf (n) : f n ∈ A n ∧ ∀ k < n, f n ≠ f k := by
    have he : f n = (fresh n (fun k _ ↦ f k)).choose := WellFoundedLT.fix_eq _ _
    exact he.symm ▸ (fresh n (fun k _ ↦ f k)).choose_spec
  refine ⟨f, ?_, fun n ↦ (hf n).1⟩
  intro i j hij
  exact le_antisymm (le_of_not_gt fun hl ↦ (hf i).2 j hl hij)
    (le_of_not_gt fun hl ↦ (hf j).2 i hl hij.symm)

/-- A countable ordinal closed under the approximation function admits a
sequence in the initial segment converging to any truncated external tuple. -/
theorem approximate {m : ℕ} (hm : 0 < m) (F : Set (Fin m → Ω)) (x : Ω → Cantor)
    (hx : ∀ i, x i ∈ PowBelow i) (hc : ∀ i, (support (x i)).Countable) :
    ∃ f : Ω → Ω, ∀ a : Ω, ⊥ < a → (∀ b < a, Order.succ b < a) → (∀ b < a, f b < a) →
      ∀ t ∈ F, ¬ TupleBelow a t → ∃ v : ℕ → Fin m → Ω,
        Function.Injective v ∧ (∀ n, v n ∈ F ∧ TupleBelow a (v n)) ∧
        ∀ i, Tendsto (fun n ↦ x (v n i)) atTop (𝓝 (trunc a (x (t i)))) := by
  choose f hf hg using fun b ↦ exists_approx_ordinal hm F x hc b
  refine ⟨f, ?_⟩
  intro a ha hl hcl t ht hn
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have : Nonempty (Iio a) := ⟨⊥, ha⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio a)
  let K (n : ℕ) := range (fun j : Fin n ↦ (e j).val)
  let A (n : ℕ) := {s ∈ F | TupleBelow a s ∧ ∀ i, EqOn (x (s i)) (x (t i)) (K n)}
  have inf (n : ℕ) : (A n).Infinite := by
    have hs : K n ⊆ Iio a := range_subset_iff.mpr fun j ↦ (e j).property
    obtain ⟨b, hb, hK⟩ := finite_below ha hl (finite_range _) hs
    obtain ⟨v, hv, hF, hp⟩ := hg b t ht (fun h ↦ hn fun i ↦ (h i).trans (hcl b hb))
    have heq (i) (j : K n) :
        ∀ᶠ k in atTop, x (v k i) j.val = x (t i) j.val := by
      have h := tendsto_pi_nhds.mp (hp i) j.val
      rw [nhds_discrete, tendsto_pure] at h
      have hj : j.val < f b := lt_trans (show j.val < b from hK j.property) (hf b)
      simpa only [trunc, ite_eq_left hj] using h
    have : Finite (K n) := (finite_range _).to_subtype
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ heq i j)
    refine ((Set.Ici_infinite N).image hv.injOn).mono ?_
    rintro _ ⟨k, hk, rfl⟩
    exact ⟨(hF k).1, fun i ↦ ((hF k).2 i).trans (hcl b hb),
      fun i j hj ↦ hN k hk i ⟨j, hj⟩⟩
  obtain ⟨v, hv, hvA⟩ := distinct_choices A inf
  refine ⟨v, hv, fun n ↦ ⟨(hvA n).1, (hvA n).2.1⟩, fun i ↦ tendsto_pi_nhds.mpr ?_⟩
  intro j
  rw [nhds_discrete, tendsto_pure]
  by_cases hj : j < a
  · obtain ⟨k, hk⟩ := he ⟨j, hj⟩
    filter_upwards [eventually_gt_atTop k] with n hn
    have hm : j ∈ K n := ⟨⟨k, hn⟩, congrArg Subtype.val hk⟩
    exact ((hvA n).2.2 i hm).trans (by simp [trunc, hj])
  exact Eventually.of_forall fun n ↦
    (hx _ j (((hvA n).2.1 i).le.trans (le_of_not_gt hj))).trans (by simp [trunc, hj])

end TopologyByExample.DiamondRows
