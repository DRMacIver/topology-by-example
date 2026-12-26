/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.TreeOrbits
import TopologyByExample.OpenProblems.Resolved.TreeWandering
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Maps of finite trees with finitely many periodic points

We prove that a continuous self-map of a finite tree with only finitely many periodic points has
only finitely many non-wandering points (`finite_nonwandering`). This answers Problem 12 of the
chapter on dendrites in *Open Problems in Topology II* in the negative (`op3329`). The result
follows from a theorem of T. Li and X. Ye (*Chain recurrent points of a tree map*, Bull. Austral.
Math. Soc. 59 (1999)); the proof here follows the idea of unstable directions at the periodic
points.

All points outside an explicit finite set are wandering by `exists_wandering`: outside this set are
the points in the interiors of arcs which are not periodic and which are not on the boundary of one
of finitely many connected sets, swept out by the branches at the periodic points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Resolved.TreeMaps

variable {X : Type}

/-- Finitely many periodic points have a common period. -/
theorem exists_common_period {f : X → X} (hP : {x | ∃ n, 0 < n ∧ f^[n] x = x}.Finite) :
    ∃ N, 0 < N ∧ ∀ x, (∃ n, 0 < n ∧ f^[n] x = x) → f^[N] x = x := by
  classical
  refine ⟨∏ x ∈ hP.toFinset, Function.minimalPeriod f x, Finset.prod_pos fun x hx ↦ ?_,
    fun x hx ↦ ?_⟩
  · obtain ⟨n, hn, hx⟩ := hP.mem_toFinset.1 hx
    exact Function.minimalPeriod_pos_of_mem_periodicPts ⟨n, hn, hx⟩
  · exact (Function.isPeriodicPt_minimalPeriod f x).trans_dvd
      (Finset.dvd_prod_of_mem _ (hP.mem_toFinset.2 hx))

variable [TopologicalSpace X]

/-- The branches at a point, with initial arcs which avoid a finite set. -/
theorem exists_branches_avoiding (hX : DendriteSpace X)
    (hfin : {p : X | IsEndpointInDendroid p}.Finite) {P : Set X} (hP : P.Finite) (q : X) :
    ∃ ℓ ρ : ℝ, 0 < ρ ∧ ρ < ℓ ∧ ∃ (ι : Type) (_ : Finite ι) (β : ι → Branch q ℓ),
      (∀ w, w ≠ q → ∃ i, 0 < (β i).h w) ∧
      (∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j) ∧
      ∀ i, ∀ s ∈ Ioc 0 ρ, (β i).b s ∉ P := by
  obtain ⟨ℓ, hℓ, ι, hι, β, hcov, hdis⟩ := exists_branches hX hfin q
  have h1 : ∀ i, ∀ᶠ ρ in 𝓝[>] (0 : ℝ), ∀ s ∈ Ioc 0 ρ, (β i).b s ∉ P := by
    intro i
    have h2 : ((β i).h '' P \ {0}).Finite := (hP.image _).sdiff
    obtain ⟨e, he, h3⟩ := Metric.isOpen_iff.1 h2.isClosed.isOpen_compl 0 fun h ↦ h.2 rfl
    filter_upwards [nhdsWithin_le_nhds (Iio_mem_nhds (lt_min he hℓ))] with ρ hρ s hs hsP
    have h4 : s < min e ℓ := hs.2.trans_lt hρ
    refine h3 (Metric.mem_ball.2 ?_) ⟨⟨_, hsP, rfl⟩, ?_⟩
    · rw [(β i).h_b s hs.1.le (h4.trans_le (min_le_right _ _)), Real.dist_eq, sub_zero,
        abs_of_pos hs.1]
      exact h4.trans_le (min_le_left _ _)
    · rw [(β i).h_b s hs.1.le (h4.trans_le (min_le_right _ _))]
      exact hs.1.ne'
  obtain ⟨ρ, ⟨h2, h3⟩, h4⟩ := ((eventually_all.2 h1).and
    (nhdsWithin_le_nhds (Iio_mem_nhds hℓ))).and self_mem_nhdsWithin |>.exists
  exact ⟨ℓ, ρ, h4, h3, ι, hι, β, hcov, hdis, h2⟩

/-- A continuous self-map of a finite tree with finitely many periodic points has finitely many
non-wandering points. -/
public theorem finite_nonwandering (hX : IsFiniteTreeSpace X) {f : X → X} (hf : Continuous f)
    (hP : {x | ∃ n, 0 < n ∧ f^[n] x = x}.Finite) :
    {x | ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, ∃ n, 0 < n ∧ f^[n] y ∈ U}.Finite := by
  obtain ⟨hX, hfin⟩ := hX
  have := hX.1
  have := hX.2.1
  rcases isEmpty_or_nonempty X with h0 | ⟨⟨u⟩⟩
  · exact Set.toFinite _
  let P : Set X := {x | ∃ n, 0 < n ∧ f^[n] x = x}
  have : Finite P := hP.to_subtype
  obtain ⟨N, hN, hNP⟩ := exists_common_period hP
  obtain ⟨κ, hκ, h, γ, B, hh, hγ, hB, h01, hhγ, hfib, hcov⟩ := exists_charts hX hfin u
  choose ℓ ρ hρ hρℓ ι hι β hβ hdis hβP using fun q : P ↦ exists_branches_avoiding hX hfin hP q.val
  let E : Set X := {u} ∪ P ∪ ⋃ i, γ i '' (B i ∪ ⋃ (q : P), ⋃ (σ : ι q), ⋃ (j : Fin N),
    {s | s ∈ Icc (0 : ℝ) 1 ∧ s ∉ B i ∧ γ i s ∈ frontier (sweep f N (β q σ) (ρ q) j)})
  have hE : E.Finite := by
    refine ((finite_singleton u).union hP).union (finite_iUnion fun i ↦ Set.Finite.image _
      ((hB i).union (finite_iUnion fun q ↦ finite_iUnion fun σ ↦ finite_iUnion fun j ↦ ?_)))
    exact finite_frontier (hh i) (hB i) (hhγ i) (hfib i)
      (isPreconnected_sweep hf (hNP _ q.property) _ (hρ q).le j)
  refine hE.subset fun x hx ↦ ?_
  by_contra hxE
  have hxu : x ≠ u := fun h ↦ hxE (Or.inl (Or.inl h))
  have hxP : x ∉ P := fun h ↦ hxE (Or.inl (Or.inr h))
  obtain ⟨i, s₀, hs₀, rfl⟩ := hcov x hxu
  have hxi : s₀ ∉ B i ∪ ⋃ (q : P), ⋃ (σ : ι q), ⋃ (j : Fin N),
      {s | s ∈ Icc (0 : ℝ) 1 ∧ s ∉ B i ∧ γ i s ∈ frontier (sweep f N (β q σ) (ρ q) j)} :=
    fun h ↦ hxE (Or.inr (mem_iUnion.2 ⟨i, s₀, h, rfl⟩))
  have hsB : s₀ ∉ B i := fun h ↦ hxi (Or.inl h)
  obtain ⟨q, hq, hconv⟩ := exists_tendsto_orbit hf hh hγ hB h01 hhγ hfib hcov hP hNP hN (γ i s₀)
  have hqP : q ∈ P := ⟨N, hN, hq⟩
  -- a good interval around `s₀`
  obtain ⟨r, hr, hr1⟩ : ∃ r > 0, ∀ s ∈ Metric.ball s₀ r,
      s ∈ Icc (0 : ℝ) 1 ∧ s ∉ B i ∧ γ i s ∉ P := by
    have h1 : ∀ᶠ s in 𝓝 s₀, s ∈ Icc (0 : ℝ) 1 := Icc_mem_nhds
      (lt_of_le_of_ne hs₀.1 fun h ↦ hsB (h ▸ (h01 i).1))
      (lt_of_le_of_ne hs₀.2 fun h ↦ hsB (h ▸ (h01 i).2))
    have h2 : ∀ᶠ s in 𝓝 s₀, s ∉ B i := (hB i).isClosed.isOpen_compl.mem_nhds hsB
    have h3 : ∀ᶠ s in 𝓝 s₀, γ i s ∉ P :=
      (hγ i).continuousAt.preimage_mem_nhds (hP.isClosed.isOpen_compl.mem_nhds hxP)
    exact Metric.eventually_nhds_iff_ball.1 (h1.and (h2.and h3))
  obtain ⟨U, hU, h1⟩ := exists_wandering hf (hh i) (hγ i) hr (fun s hs ↦ hhγ i s (hr1 s hs).1)
    (fun s hs ↦ hfib i s (hr1 s hs).1 (hr1 s hs).2.1)
    (fun s hs n hn h ↦ (hr1 s hs).2.2 ⟨n, hn, h⟩) hN hq hconv (β ⟨q, hqP⟩) (hβ ⟨q, hqP⟩)
    (hdis ⟨q, hqP⟩) (hρ ⟨q, hqP⟩) (hρℓ ⟨q, hqP⟩)
    (fun σ s hs n hn h ↦ hβP ⟨q, hqP⟩ σ s hs ⟨n, hn, h⟩)
    (fun σ j hj h ↦ hxi (Or.inr (mem_iUnion.2 ⟨⟨q, hqP⟩, mem_iUnion.2 ⟨σ, mem_iUnion.2
      ⟨⟨j, hj⟩, hs₀, hsB, h⟩⟩⟩)))
  obtain ⟨y, hy, n, hn, hyn⟩ := hx _ isOpen_interior (mem_interior_iff_mem_nhds.2 hU)
  exact h1 y (interior_subset hy) n hn (interior_subset hyn)

/-- TBE-OP-3329: no continuous self-map of a finite tree has infinitely many non-wandering points
but only finitely many periodic points. -/
public theorem op3329 : ¬ CharatonikIllanesTreeMapInfiniteNonwanderingFinitePeriodic := by
  rintro ⟨X, _, f, hX, hf, hinf, hP⟩
  exact hinf (finite_nonwandering hX hf hP)

end TopologyByExample.OpenProblems.Resolved.TreeMaps
