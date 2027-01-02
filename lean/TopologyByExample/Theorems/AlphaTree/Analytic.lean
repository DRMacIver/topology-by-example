/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGameHistory
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import all Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Continuous families of trees representing analytic sets

A continuous parametrization gives a tree of pairs of finite initial
segments. Fixing the second coordinate gives a tree with a branch
exactly on the analytic set. A diagonal argument gives an analytic set
whose complement is not analytic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {Y : Type*}

private theorem past_eq {a b : ℕ → Y} {n : ℕ} (h : past a n = past b n) :
    ∀ i < n, a i = b i := by
  induction n with
  | zero => exact fun i hi ↦ (Nat.not_lt_zero i hi).elim
  | succ n ih =>
    obtain ⟨he, hp⟩ : a n = b n ∧ past a n = past b n := List.cons.inj h
    intro i hi
    rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hlt
    · exact he
    exact ih hp i hlt

variable [TopologicalSpace Y]

private theorem tendsto_past {a : ℕ → ℕ → Y} {b : ℕ → Y}
    (h : ∀ n, past (a n) n = past b n) : Tendsto a atTop (𝓝 b) :=
  tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr'
    ((eventually_gt_atTop i).mono fun n hn ↦ (past_eq (h n) i hn).symm)

/-- Every analytic set of sequences is a projection of the branches
of a tree of pairs, with words written in reverse order. -/
theorem pair_tree [T2Space Y] {A : Set (ℕ → Y)} (ha : AnalyticSet A) :
    ∃ W : Set (List ℕ × List Y),
      (∀ a b s t, (a :: s, b :: t) ∈ W → (s, t) ∈ W) ∧
      ∀ y, y ∈ A ↔ ∃ u : ℕ → ℕ, ∀ n, (past u n, past y n) ∈ W := by
  rcases ha with rfl | ⟨g, hg, rfl⟩
  · exact ⟨∅, fun _ _ _ _ ↦ id, fun _ ↦ ⟨False.elim, fun ⟨_, h⟩ ↦ h 0⟩⟩
  let W := {p | ∃ (u : ℕ → ℕ) (n : ℕ), (past u n, past (g u) n) = p}
  refine ⟨W, ?_, fun y ↦ ?_⟩
  · rintro a b s t ⟨u, n, he⟩
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    cases n with
    | zero => exact (List.cons_ne_nil _ _ h₁.symm).elim
    | succ n => exact ⟨u, n, Prod.ext (List.cons.inj h₁).2 (List.cons.inj h₂).2⟩
  constructor
  · rintro ⟨u, rfl⟩
    exact ⟨u, fun n ↦ ⟨u, n, rfl⟩⟩
  rintro ⟨u, hu⟩
  have hr (n) : ∃ v, past v n = past u n ∧ past (g v) n = past y n := by
    obtain ⟨v, m, he⟩ := hu n
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    have hm : m = n := by simpa only [past_length] using congr_arg List.length h₁
    subst m
    exact ⟨v, h₁, h₂⟩
  choose v hv hw using hr
  exact ⟨u, tendsto_nhds_unique ((hg.tendsto _).comp (tendsto_past hv))
    (tendsto_past (a := g ∘ v) hw)⟩

variable [DiscreteTopology Y]

/-- A finite history over a discrete alphabet is locally constant. -/
theorem locally_past (y : ℕ → Y) (n : ℕ) :
    ∀ᶠ z in 𝓝 y, past z n = past y n := by
  induction n with
  | zero => exact Eventually.of_forall fun _ ↦ rfl
  | succ n ih =>
    have he : ∀ᶠ z in 𝓝 y, z n = y n :=
      (continuous_apply n).continuousAt.preimage_mem_nhds
        ((isOpen_discrete {y n}).mem_nhds (mem_singleton _))
    exact (he.and ih).mono fun z hz ↦ congr_arg₂ List.cons hz.1 hz.2

/-- A diagonal analytic set on Baire space whose complement cannot
be analytic. -/
theorem analytic_not_coanalytic :
    ∃ A : Set (ℕ → ℕ), AnalyticSet A ∧ ¬ AnalyticSet Aᶜ := by
  classical
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat (List ℕ × List ℕ)
  let U (n) := {p : (ℕ → ℕ) × (ℕ → ℕ) | p.1 (b (past p.2 n, past p.1 n)) ≠ 0}
  have ho (n) : IsOpen (U n) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨z, u⟩ hz
    let i := b (past u n, past z n)
    have he : ∀ᶠ p : (ℕ → ℕ) × (ℕ → ℕ) in 𝓝 (z, u), p.1 i ≠ 0 :=
      ((continuous_apply i).comp continuous_fst).continuousAt.preimage_mem_nhds
        ((isOpen_discrete {k : ℕ | k ≠ 0}).mem_nhds hz)
    filter_upwards [he, (continuous_fst.tendsto (z, u)).eventually (locally_past z n),
      (continuous_snd.tendsto (z, u)).eventually (locally_past u n)] with p hp h₁ h₂
    change p.1 (b (past p.2 n, past p.1 n)) ≠ 0
    rw [h₁, h₂]
    exact hp
  let A := Prod.fst '' (⋂ n, U n)
  have ha : AnalyticSet A := by
    refine (AnalyticSet.iInter (s := U) ?_).image_of_continuous continuous_fst
    intro n
    simpa only [image_id] using (ho n).analyticSet_image continuous_id
  refine ⟨A, ha, fun h ↦ ?_⟩
  obtain ⟨W, -, hw⟩ := pair_tree h
  let c (i) : ℕ := if i ∈ b '' W then 1 else 0
  have hc (p) : c (b p) ≠ 0 ↔ p ∈ W := by
    simp only [c, mem_image, hb.eq_iff, exists_eq_right]
    split <;> simp_all only [ne_eq, one_ne_zero, not_false_eq_true, not_true_eq_false]
  have he : c ∈ A ↔ c ∈ Aᶜ := by
    rw [hw]
    constructor
    · rintro ⟨⟨_, u⟩, hu, rfl⟩
      exact ⟨u, fun n ↦ (hc _).mp (mem_iInter.mp hu n)⟩
    rintro ⟨u, hu⟩
    exact ⟨(c, u), mem_iInter.mpr fun n ↦ (hc _).mpr (hu n), rfl⟩
  exact iff_not_self he

end TopologyByExample.Alpha.Obstruction
