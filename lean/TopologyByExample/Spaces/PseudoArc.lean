/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrookedPlaneRefinement

/-!
# A nondegenerate hereditarily indecomposable planar continuum

The stages are explicit types of straight rectangle chains transported by
Lipschitz plane charts. Their successors are constructed from finite crooked
integer walks, rather than postulated. The nested limit retains the two
endpoints of the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PseudoArcConstruction

/-- A straight rectangle chain together with a controlled global plane chart. -/
structure ChartChain where
  /-- The number of horizontal spacing intervals. -/
  intervals : ℕ
  /-- The endpoint centers are distinct. -/
  intervals_pos : 0 < intervals
  /-- The vertical radius of the straight links. -/
  height : ℝ
  /-- The links have positive height. -/
  height_pos : 0 < height
  /-- The global plane chart used to draw the chain. -/
  chart : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)
  /-- The chart retains the origin. -/
  chart_zero : chart (0, 0) = (0, 0)
  /-- The chart retains the right endpoint. -/
  chart_one : chart (1, 0) = (1, 0)
  /-- A Lipschitz constant for the chart. -/
  constant : ℝ≥0
  /-- The chosen bound is positive. -/
  constant_pos : 0 < constant
  /-- The chart satisfies the bound. -/
  lipschitz_chart : LipschitzWith constant chart

/-- The open plane chain drawn by the chart. -/
def ChartChain.chain (S : ChartChain) : OpenChain (ℝ × ℝ) :=
  (rectangleChain S.intervals (1 / (S.intervals : ℝ)) S.height
    (by have := S.intervals_pos; positivity) S.height_pos).map S.chart

/-- Every drawn chain retains the origin. -/
theorem ChartChain.zero_mem (S : ChartChain) : (0, 0) ∈ S.chain.support := by
  rw [chain, OpenChain.support_map]
  exact ⟨(0, 0), zero_mem_rectangleChain S.intervals _ S.height_pos, S.chart_zero⟩

/-- Every drawn chain retains the right endpoint. -/
theorem ChartChain.one_mem (S : ChartChain) : (1, 0) ∈ S.chain.support := by
  have hN : (S.intervals : ℝ) ≠ 0 := by exact_mod_cast S.intervals_pos.ne'
  rw [chain, OpenChain.support_map]
  refine ⟨(1, 0), ?_, S.chart_one⟩
  simpa only [one_div_mul_cancel hN] using end_mem_rectangleChain S.intervals
    (show 0 < 1 / (S.intervals : ℝ) by have := S.intervals_pos; positivity) S.height_pos

/-- Each drawn chain admits an arbitrarily crooked closure refinement of the same form. -/
theorem ChartChain.exists_next (S : ChartChain) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ T : ChartChain, T.chain.ClosureRefines S.chain ∧ T.chain.MetricCrooked ρ := by
  have hK : (0 : ℝ) < S.constant := by exact_mod_cast S.constant_pos
  obtain ⟨n, hn, ε, η, hε, hη, hrefine, hcrooked⟩ :=
    exists_crooked_plane_refinement S.intervals S.intervals_pos S.height_pos (div_pos hρ hK)
  let w := crookedWalk n
  let g := traversalChart w.normalized w.continuous_normalized ε hε.ne'
  let L : ℝ≥0 := ⟨(w.length : ℝ) / n, by positivity⟩
  let K := max (L + 1) (‖ε‖₊ * (1 + L + 1))
  have hKpos : 0 < K := lt_of_lt_of_le (by positivity) (le_max_left _ _)
  have hg : LipschitzWith K g :=
    lipschitz_traversalChart w.normalized w.continuous_normalized (w.lipschitz_normalized hn) hε.ne'
  let T : ChartChain :=
    { intervals := w.length
      intervals_pos := w.length_pos hn
      height := η
      height_pos := hη
      chart := g.trans S.chart
      chart_zero := by
        change S.chart (g (0, 0)) = (0, 0)
        rw [traversalChart_zero _ _ _ w.normalized_zero, S.chart_zero]
      chart_one := by
        change S.chart (g (1, 0)) = (1, 0)
        rw [traversalChart_one _ _ _ (w.normalized_one hn), S.chart_one]
      constant := S.constant * K
      constant_pos := mul_pos S.constant_pos hKpos
      lipschitz_chart := S.lipschitz_chart.comp hg }
  have he : T.chain = (w.planeChain hn ε η hε hη).map S.chart := by
    dsimp only [ChartChain.chain, T, CrookedWalk.planeChain]
    exact (OpenChain.map_map _ _ _).symm
  refine ⟨T, ?_, ?_⟩
  · rw [he]
    exact hrefine.map S.chart
  · rw [he]
    have h := hcrooked.map S.chart S.constant_pos S.lipschitz_chart
    simpa only [mul_div_cancel₀ _ hK.ne'] using h

/-- Select one of the proved crooked refinements. -/
def ChartChain.next (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) : ChartChain :=
  (S.exists_next hρ).choose

/-- The selected successor is a closure refinement. -/
theorem ChartChain.next_closureRefines (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) :
    (S.next ρ hρ).chain.ClosureRefines S.chain := (S.exists_next hρ).choose_spec.1

/-- The selected successor obeys the requested crookedness bound. -/
theorem ChartChain.next_metricCrooked (S : ChartChain) (ρ : ℝ) (hρ : 0 < ρ) :
    (S.next ρ hρ).chain.MetricCrooked ρ := (S.exists_next hρ).choose_spec.2

/-- Start with two overlapping rectangles along the unit interval. -/
def initial : ChartChain where
  intervals := 1
  intervals_pos := by decide
  height := 1
  height_pos := by norm_num
  chart := Homeomorph.refl _
  chart_zero := rfl
  chart_one := rfl
  constant := 1
  constant_pos := by norm_num
  lipschitz_chart := LipschitzWith.id

/-- The recursively chosen sequence of increasingly crooked plane chains. -/
def stage : ℕ → ChartChain
  | 0 => initial
  | n + 1 => (stage n).next (1 / (n + 2 : ℝ)) (by positivity)

/-- Each stage closure-refines its predecessor. -/
theorem stage_closureRefines (n : ℕ) : (stage (n + 1)).chain.ClosureRefines (stage n).chain :=
  (stage n).next_closureRefines _ _

/-- The successor stages have shrinking crookedness bounds. -/
theorem stage_metricCrooked (n : ℕ) : (stage (n + 1)).chain.MetricCrooked (1 / (n + 2 : ℝ)) :=
  (stage n).next_metricCrooked _ _

/-- The initial chain is bounded. -/
theorem initial_hasMesh : initial.chain.HasMesh 4 := by
  have h := (rectangleChain_hasMesh 1 (by norm_num : (0 : ℝ) < 1)
    (by norm_num : (0 : ℝ) < 1)).map (Homeomorph.refl (ℝ × ℝ))
      (by norm_num : (0 : ℝ≥0) < 1) LipschitzWith.id
  convert h using 1 <;> norm_num [ChartChain.chain, initial]

/-- Every positive error admits a stage crooked to that accuracy. -/
theorem exists_metricCrooked {ε : ℝ} (hε : 0 < ε) : ∃ n, (stage n).chain.MetricCrooked ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 1, (stage_metricCrooked n).mono ?_⟩
  have hle : 1 / (n + 2 : ℝ) ≤ 1 / (n + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    linarith
  exact (hle.trans_lt hn).le

/-- All sufficiently late stages have any prescribed positive mesh bound. -/
theorem stage_fine (ε : ℝ) (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → (stage n).chain.HasMesh ε := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine ⟨m + 1, ?_⟩
  intro n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  have hle : 1 / (k + 2 : ℝ) ≤ 1 / (m + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    have hmk : m ≤ k := by omega
    exact_mod_cast (show m + 1 ≤ k + 2 by omega)
  exact ((stage_metricCrooked k).mono (hle.trans_lt hm).le).hasMesh

/-- The planar limit of the constructed chain sequence. -/
def carrier : Set (ℝ × ℝ) := limitSet (fun n ↦ (stage n).chain)

/-- The origin belongs to the constructed limit. -/
theorem zero_mem_carrier : (0, 0) ∈ carrier := mem_limitSet fun n ↦ (stage n).zero_mem

/-- The other endpoint belongs to the constructed limit. -/
theorem one_mem_carrier : (1, 0) ∈ carrier := mem_limitSet fun n ↦ (stage n).one_mem

/-- The constructed planar limit is compact. -/
theorem isCompact_carrier : IsCompact carrier :=
  isCompact_limitSet (fun n ↦ (stage n).chain) stage_closureRefines initial_hasMesh

/-- The constructed planar limit is connected. -/
theorem isConnected_carrier : IsConnected carrier :=
  isConnected_limitSet (fun n ↦ (stage n).chain) stage_closureRefines initial_hasMesh
    stage_fine (fun n ↦ (stage n).zero_mem)

/-- Every subcontinuum of the constructed limit is indecomposable. -/
theorem hereditarily_indecomposable {S A B : Set (ℝ × ℝ)}
    (hS : IsPreconnected S) (hSK : S ⊆ carrier)
    (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B) (hunion : S = A ∪ B) :
    S = A ∨ S = B :=
  indecomposable_subcontinuum_of_metricCrooked (fun n ↦ (stage n).chain)
    (fun n ↦ iInter_subset _ n) (fun _ ↦ exists_metricCrooked)
    hS hSK hAcompact hA hBcompact hB hunion

/-- The limit is covered by arbitrarily fine finite plane chains. -/
theorem chainable (ε : ℝ) (hε : 0 < ε) :
    ∃ C : OpenChain (ℝ × ℝ), carrier ⊆ C.support ∧ C.HasMesh ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  exact ⟨(stage n).chain, iInter_subset _ n, hn.hasMesh⟩

/-- The plane subspace obtained by the crooked-chain construction. -/
abbrev Space := carrier

instance : Nonempty Space := ⟨⟨(0, 0), zero_mem_carrier⟩⟩

instance : Nontrivial Space := by
  refine ⟨⟨⟨(0, 0), zero_mem_carrier⟩, ⟨(1, 0), one_mem_carrier⟩, ?_⟩⟩
  intro h
  have h' := congrArg (fun x : Space ↦ x.val.1) h
  norm_num at h'

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isCompact_carrier

instance : ConnectedSpace Space := isConnected_iff_connectedSpace.mp isConnected_carrier

end TopologyByExample.PseudoArcConstruction
