/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDeparture
public import Mathlib.Analysis.Calculus.FDeriv.Analytic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.DiscreteSubset

/-!
# Finite intersections under analytic diffeomorphisms

For a nonidentity map the graph on the encoded branches
is compact and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {g : ℝ ≃ₜ ℝ}

/-- Analyticity of a real homeomorphism in both directions. -/
def BiAnalytic (g : ℝ ≃ₜ ℝ) : Prop :=
  AnalyticOnNhd ℝ g univ ∧ AnalyticOnNhd ℝ g.symm univ

theorem isolated (hg : BiAnalytic g) (hne : (g : ℝ → ℝ) ≠ id) {a b : Branch}
    (he : g (code a) = code b) :
    ∀ᶠ p : Branch × Branch in 𝓝 (a, b), g (code p.1) = code p.2 → p = (a, b) := by
  have h₁ := order (hg.1 _ (mem_univ _)).differentiableAt he
  have h₂ := order (hg.2 _ (mem_univ _)).differentiableAt (g.symm_apply_eq.mpr he.symm)
  have hs : Tendsto Prod.swap (𝓝 (a, b)) (𝓝 (b, a)) := continuous_swap.continuousAt
  have hf : Tendsto Prod.fst (𝓝 (a, b)) (𝓝 a) := continuous_fst.continuousAt
  filter_upwards [h₁, hs.eventually h₂, coincide a b, hf.eventually
    (distinct hg.1 hne a)] with p hp hq hw hv
  intro h
  have hi : p.1 = a ↔ p.2 = b := by
    rw [← code_injective.eq_iff, ← g.injective.eq_iff, h, he, code_injective.eq_iff]
  by_cases hx : p.1 = a
  · exact Prod.ext hx (hi.mp hx)
  obtain ⟨n, hn⟩ := exists_first hx
  obtain ⟨m, hm⟩ := exists_first (mt hi.mpr hx)
  have hnm := (hp h n m hn hm).antisymm (hq (g.symm_apply_eq.mpr h.symm) m n hm hn)
  subst m
  obtain rfl := hw n hn hm
  exact (hv p.2 n hn hm h).elim

theorem finite_graph (hg : BiAnalytic g) (hne : (g : ℝ → ℝ) ≠ id) :
    {p : Branch × Branch | g (code p.1) = code p.2}.Finite := by
  have hc := isClosed_eq (g.continuous.comp (code_continuous.comp continuous_fst))
    (code_continuous.comp continuous_snd)
  apply hc.isCompact.finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro ⟨a, b⟩ he
  obtain ⟨V, hs, ho, h⟩ := mem_nhds_iff.mp (isolated hg hne (a := a) (b := b) he)
  exact ⟨V, ho, Subset.antisymm (fun _ hp ↦ hs hp.1 hp.2)
    (singleton_subset_iff.mpr ⟨h, he⟩)⟩

end TopologyByExample.RankedTrace
