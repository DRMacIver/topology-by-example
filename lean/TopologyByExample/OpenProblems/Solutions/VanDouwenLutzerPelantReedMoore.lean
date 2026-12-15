/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Theorems.MooreProductNotCountableUnionMetrizable

/-!
# Van Douwen–Lutzer–Pelant–Reed: a Moore space that is not a small union of metrizable subspaces

Under the continuum hypothesis, a family of fewer than `𝔠` subsets is countable, so the countable
power of the Niemytzki plane (a separable first-countable Moore space with an uncountable discrete
subspace, its `x`-axis) is a Moore space that is not covered by fewer than `𝔠` metrizable
subspaces. This is Example 2.1 of van Douwen, Lutzer, Pelant and Reed, *On unions of metrizable
subspaces*, Canad. J. Math. 32 (1980). The main library proves it in ZFC for countable covers
(`TopologyByExample.MooreProduct.sUnion_ne_univ_of_metrizable_pi`); the cardinal `𝔠 = ℵ₁` is used
only to turn "fewer than `𝔠`" into "countable". The statement of TBE-OP-4074 is the plain one, and
this proves it in any model of the continuum hypothesis, certified by
`TopologyByExample.Forcing.chIndependentOfZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.VanDouwenLutzerPelantReedMoore

open Set Topology TopologicalSpace TopologyByExample.Niemytzki

/-- A regular `T₁` developable space is a Moore space in the sense of the open-problem
catalogue. -/
theorem isMooreSpace_of_developable {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    [T1Space Y] [Develop.Developable Y] : IsMooreSpace Y := by
  obtain ⟨V, hVo, hV⟩ := Develop.Developable.out (X := Y)
  refine ⟨inferInstance, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨c, rfl⟩
    exact (hVo n c).1
  · exact eq_univ_of_forall fun x ↦ ⟨V n x, ⟨x, rfl⟩, (hVo n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hV x U (hU.mem_nhds hx)
    refine ⟨n, ?_⟩
    rintro y ⟨W, ⟨⟨c, rfl⟩, hxW⟩, hyW⟩
    exact hn c hxW hyW

/-- TBE-OP-4074: under the continuum hypothesis, the countable power of the Niemytzki plane is a
Moore space that is not a union of fewer than `𝔠` metrizable subspaces. -/
theorem op4074 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit1SetTheoretic.ReedMaNotChMooreNotUnionFewMetrizable := by
  refine ⟨ℕ → Niemytzki, inferInstance, ?_, ?_⟩
  · have : Develop.Developable Niemytzki := Develop.niemytzki
    have : Develop.Developable (ℕ → Niemytzki) := Develop.developable_pi_nat
    exact isMooreSpace_of_developable
  · rintro ⟨ℱ, hcard, hmet, hcov⟩
    have hcount : ℱ.Countable := by
      rw [h] at hcard
      exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 hcard)
    have hE : IsDiscrete (axis : Set Niemytzki) := discreteTopology_axis.isDiscrete
    have hEc : ¬ (axis : Set Niemytzki).Countable := fun hc ↦ by
      have := Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [cardinal_axis] at this
      exact absurd Cardinal.aleph0_lt_continuum (not_lt.2 this)
    exact MooreProduct.sUnion_ne_univ_of_metrizable_pi hE hEc hcount hmet hcov

end TopologyByExample.OpenProblems.Solutions.VanDouwenLutzerPelantReedMoore
