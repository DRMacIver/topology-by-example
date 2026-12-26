/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrderArcs
import Mathlib.Tactic

/-!
# Limits of continua in semi-Kelley continua

Let `X` be a compact metric space. A continuum `K` is a limit along an ultrafilter `g` on `X` if
there are continua `B x ∋ x` which converge to `K` along `g`. Let `K` be a continuum in a
semi-Kelley continuum which is a finite union of continua `N j`, where `N j` is a limit along an
ultrafilter `g j`. We show that `K` itself is a limit along one of the ultrafilters `g j`.

For the proof, each `N j` is enlarged to a maximal limit continuum in `K`. The enlargements are
nested, so the largest of them is `K`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.SemiKelley

variable {X : Type*} [MetricSpace X]

/-! ### Limits of families of sets -/

/-- The limits of the points of a family of sets in the hyperspace along a filter. -/
@[expose] public def LimSet {ι : Type*} (F : Filter ι) (S : ι → Set (NonemptyCompacts X)) :
    Set (NonemptyCompacts X) :=
  {K | ∀ ε > 0, ∀ᶠ i in F, ∃ N ∈ S i, dist N K < ε}

public theorem isClosed_limSet {ι : Type*} (F : Filter ι) (S : ι → Set (NonemptyCompacts X)) :
    IsClosed (LimSet F S) := by
  refine isClosed_of_closure_subset fun K hK ε hε ↦ ?_
  obtain ⟨L, hL, hKL⟩ := Metric.mem_closure_iff.1 hK (ε / 2) (half_pos hε)
  filter_upwards [hL (ε / 2) (half_pos hε)] with i ⟨N, hN, hNL⟩
  refine ⟨N, hN, (dist_triangle N L K).trans_lt ?_⟩
  rw [dist_comm K L] at hKL
  linarith

public theorem mem_limSet_of_tendsto {ι : Type*} {F : Filter ι}
    {S : ι → Set (NonemptyCompacts X)} {B : ι → NonemptyCompacts X} (hB : ∀ᶠ i in F, B i ∈ S i)
    {K : NonemptyCompacts X} (h : Tendsto B F (𝓝 K)) : K ∈ LimSet F S := by
  intro ε hε
  filter_upwards [hB, Metric.tendsto_nhds.1 h ε hε] with i h1 h2
  exact ⟨B i, h1, h2⟩

public theorem exists_tendsto_of_mem_limSet [CompactSpace X] {ι : Type*} {F : Filter ι}
    {S : ι → Set (NonemptyCompacts X)} (hS : ∀ i, IsClosed (S i)) (hne : ∀ i, (S i).Nonempty)
    {K : NonemptyCompacts X} (h : K ∈ LimSet F S) :
    ∃ B : ι → NonemptyCompacts X, (∀ i, B i ∈ S i) ∧ Tendsto B F (𝓝 K) := by
  choose B hB hBm using fun i ↦ (hS i).isCompact.exists_isMinOn (hne i)
    (f := fun N ↦ dist N K) (by fun_prop)
  refine ⟨B, hB, Metric.tendsto_nhds.2 fun ε hε ↦ ?_⟩
  filter_upwards [h ε hε] with i ⟨N, hN, hNK⟩
  exact (isMinOn_iff.1 (hBm i) N hN).trans_lt hNK

/-- The set of continua which contain a given point. -/
@[expose] public def At (x : X) : Set (NonemptyCompacts X) := {N | N ∈ Continua X ∧ x ∈ N}

public theorem isClosed_at (x : X) : IsClosed (At x) := by
  have h : At x = Continua X ∩ Ici {x} := by
    ext N
    refine and_congr_right fun _ ↦ ⟨fun h y hy ↦ ?_, fun h ↦ h (mem_singleton x)⟩
    obtain rfl : y = x := hy
    exact h
  rw [h]
  exact isClosed_continua.inter isClosed_Ici

public theorem singleton_mem_at (x : X) : ({x} : NonemptyCompacts X) ∈ At x :=
  ⟨isPreconnected_singleton, mem_singleton x⟩

/-! ### Maximal limit continua -/

/-- A maximal limit continuum in a compact set. -/
@[expose] public def IsMaxLimit (K M : NonemptyCompacts X) : Prop :=
  M ≤ K ∧ ∃ s : ℕ → NonemptyCompacts X, (∀ n, s n ∈ Continua X) ∧ Tendsto s atTop (𝓝 M) ∧
    ∀ (s' : ℕ → NonemptyCompacts X) (M' : NonemptyCompacts X), (∀ n, s' n ∈ Continua X) →
      (∀ n, s n ≤ s' n) → Tendsto s' atTop (𝓝 M') → M' ≤ K → M' = M

/-- The condition in the definition of semi-Kelley continua. -/
@[expose] public def IsSemiKelley (X : Type*) [MetricSpace X] : Prop :=
  ∀ K ∈ Continua X, ∀ M₁ M₂, IsMaxLimit K M₁ → IsMaxLimit K M₂ → M₁ ≤ M₂ ∨ M₂ ≤ M₁

variable [CompactSpace X]

/-- A limit continuum can be enlarged to a maximal one. -/
private theorem exists_isMaxLimit {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) {K M₀ : NonemptyCompacts X} {A : ℕ → NonemptyCompacts X}
    (hA : ∀ n, A n ∈ Continua X) (h : Tendsto A atTop (𝓝 M₀)) (hK : M₀ ≤ K) :
    ∃ (A' : ℕ → NonemptyCompacts X) (M : NonemptyCompacts X), (∀ n, A' n ∈ Continua X) ∧
      (∀ n, A n ≤ A' n) ∧ Tendsto A' atTop (𝓝 M) ∧ M₀ ≤ M ∧ IsMaxLimit K M := by
  let S (n : ℕ) : Set (NonemptyCompacts X) := Continua X ∩ Ici (A n)
  have hS (n) : IsClosed (S n) := isClosed_continua.inter isClosed_Ici
  have hne (n) : (S n).Nonempty := ⟨A n, hA n, self_mem_Ici⟩
  obtain ⟨M, ⟨hM, hMK⟩, hMm⟩ := ((isClosed_limSet atTop S).inter
    (isClosed_Iic (a := K))).isCompact.exists_isMaxOn
    ⟨M₀, mem_limSet_of_tendsto (S := S)
      (.of_forall fun n ↦ ⟨hA n, self_mem_Ici⟩) h, hK⟩ hμ.continuousOn
  obtain ⟨A', hA', hA'M⟩ := exists_tendsto_of_mem_limSet hS hne hM
  refine ⟨A', M, fun n ↦ (hA' n).1, fun n ↦ (hA' n).2, hA'M,
    le_of_tendsto_of_tendsto' h hA'M fun n ↦ (hA' n).2, hMK, A', fun n ↦ (hA' n).1, hA'M,
    fun s M' hs hs' hsM hM'K ↦ ?_⟩
  have h1 : M ≤ M' := le_of_tendsto_of_tendsto' hA'M hsM hs'
  have h2 : M' ∈ LimSet atTop S := mem_limSet_of_tendsto (S := S)
    (.of_forall fun n ↦ ⟨hs n, (show A n ≤ A' n from (hA' n).2).trans (hs' n)⟩) hsM
  exact (h1.eq_of_not_lt fun h3 ↦ (hm h3).not_ge (hMm ⟨h2, hM'K⟩)).symm

/-- A continuum which is a finite union of limits along ultrafilters is a limit along one of
them. -/
public theorem exists_mem_limSet {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) (hX : IsSemiKelley X) {J : Type*} [Finite J] [Nonempty J]
    {g : J → Ultrafilter X} {B : J → X → NonemptyCompacts X} (hB : ∀ j, ∀ᶠ x in g j, B j x ∈ At x)
    {N : J → NonemptyCompacts X} (hN : ∀ j, Tendsto (B j) (g j) (𝓝 (N j)))
    {K : NonemptyCompacts X} (hK : K ∈ Continua X) (hNK : ∀ j, N j ≤ K)
    (hc : ∀ x ∈ K, ∃ j, x ∈ N j) : ∃ j, K ∈ LimSet (g j : Filter X) At := by
  by_contra! hcon
  have h1 (j : J) : ∃ ε > 0, ∀ᶠ x in g j, ∀ M ∈ At x, ε ≤ dist M K := by
    have h2 := hcon j
    simp only [LimSet, mem_ofPred_eq, not_forall] at h2
    obtain ⟨ε, hε, h2⟩ := h2
    refine ⟨ε, hε, (Ultrafilter.eventually_not.2 h2).mono fun x hx M hM ↦ ?_⟩
    by_contra! h3
    exact hx ⟨M, hM, h3⟩
  choose ε hε h1 using h1
  -- sequences which converge to the sets `N j`
  have h2 (j : J) (n : ℕ) : ∃ x, B j x ∈ At x ∧ (∀ M ∈ At x, ε j ≤ dist M K) ∧
      dist (B j x) (N j) < 1 / ((n : ℝ) + 1) :=
    ((hB j).and ((h1 j).and (Metric.tendsto_nhds.1 (hN j) _ (by positivity)))).exists
  choose x hxB hx hxN using h2
  have h3 (j : J) : Tendsto (fun n ↦ B j (x j n)) atTop (𝓝 (N j)) :=
    tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hxN j n).le)
      tendsto_one_div_add_atTop_nhds_zero_nat)
  choose A M hA hBA hAM hNM hMK using fun j ↦
    exists_isMaxLimit hμ hm (fun n ↦ (hxB j n).1) (h3 j) (hNK j)
  -- the largest of the maximal limit continua
  obtain ⟨j, hj⟩ := Finite.exists_max fun j ↦ μ (M j)
  have h4 (i : J) : M i ≤ M j := by
    rcases hX K hK _ _ (hMK i) (hMK j) with h5 | h5
    · exact h5
    · exact (h5.eq_of_not_lt fun h6 ↦ (hm h6).not_ge (hj i)).ge
  have h5 : M j = K := (hMK j).1.antisymm fun y hy ↦ by
    obtain ⟨i, hi⟩ := hc y hy
    exact h4 i (hNM i hi)
  have h6 := hAM j
  rw [h5] at h6
  obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.1 h6 (ε j) (hε j)).exists
  exact (hx j n _ ⟨hA j n, hBA j n (hxB j n).2⟩).not_gt hn

end TopologyByExample.OpenProblems.Resolved.SemiKelley
