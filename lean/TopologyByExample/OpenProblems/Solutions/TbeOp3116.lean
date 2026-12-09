/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Solutions.TbeOp3116.Dugundji
public import TopologyByExample.OpenProblems.Solutions.TbeOp3116.Sequence
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# `C_p(X)` maps continuously onto its square for compact metrizable `X`

Problem TBE-OP-3116 (Arhangel'skii, *Open Problems in Topology* (1990), Ch. 31, Problem 5, compact
metrizable case) asks whether, for every infinite compact metrizable space `X`, the space `C_p(X)`
of continuous real functions with the pointwise topology maps continuously onto
`C_p(X) × C_p(X)`. It does: this is Proposition 5.4 of M. Krupski and W. Marciszewski, *A
metrizable X with C_p(X) not homeomorphic to C_p(X) × C_p(X)* (arXiv:1503.04229; the arXiv
version of the proposition and its proof was read directly). They attribute the result to
W. Marciszewski's doctoral thesis (1987, in Polish), which was not read.

The proof follows theirs. Choose a convergent family `s : ℕ × ℕ → X` of distinct points with limit
`x₀` outside it. The map `R f = (f (s p) - f x₀)_p` is a continuous surjection of `C_p(X)` onto the
space `c₀(ℕ × ℕ)` with the pointwise topology (Tietze). This space contains a closed copy `P` of
the Baire space; the Banach space `E = C(X) × C(X)` (sup norms) is Polish, so it is a continuous
image of `P`, and by Dugundji's theorem that map extends to a continuous `H : c₀(ℕ × ℕ) → E`. Then
`f ↦ H (R f)` is continuous into the norm topology, hence into the pointwise topology, and onto.

Departures from the source: the source uses the function space of the convergent sequence itself
and obtains the closed copy of the irrationals from Hurewicz's theorem; here the space
`c₀(ℕ × ℕ)` with the pointwise topology is used instead, with an explicit closed embedding of the
Baire space (`TbeOp3116.BaireCopy`), which is the agents' own replacement for Hurewicz's theorem.
Dugundji's theorem (for a closed subset of a metrizable space and values in a real normed space)
is proved in `TbeOp3116.Dugundji` by the standard partition-of-unity argument. The map built here
is not linear; by Proposition 5.5 of the same paper, for some compact metrizable `X` (a Cook
continuum) no linear continuous surjection exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

open TopologyByExample.OpenProblems

/-- Restriction to a convergent family, normalised at the limit, as a map into `c₀(ℕ × ℕ)`. -/
noncomputable def restrictC0 {X : Type*} [TopologicalSpace X] (x₀ : X) (s : ℕ × ℕ → X)
    (hlim : Tendsto s cofinite (𝓝 x₀)) (f : CpSpace X) : C0 :=
  ⟨fun p => f.val (s p) - f.val x₀, by
    have := ((f.property.tendsto x₀).comp hlim).sub_const (f.val x₀)
    simpa [c0Set] using this⟩

/-- The normalised restriction map `restrictC0` is continuous. -/
theorem continuous_restrictC0 {X : Type*} [TopologicalSpace X] (x₀ : X) (s : ℕ × ℕ → X)
    (hlim : Tendsto s cofinite (𝓝 x₀)) : Continuous (restrictC0 x₀ s hlim) := by
  have hv : Continuous fun f : CpSpace X => f.val := continuous_induced_dom
  refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
  exact ((continuous_apply (s p)).comp hv).sub ((continuous_apply x₀).comp hv)

/-- The inclusion of `C(X, ℝ)` (compact-open topology) into `C_p(X)` is continuous. -/
theorem continuous_toCp {X : Type*} [TopologicalSpace X] :
    Continuous fun g : C(X, ℝ) => (⟨g, g.continuous⟩ : CpSpace X) :=
  continuous_induced_rng.2 (continuous_pi fun x => continuous_eval_const x)

/-- For every infinite compact metrizable `X`, `C_p(X)` maps continuously onto `C_p(X)²`. -/
theorem proved : Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareCompactMetrizable := by
  intro X _ _ _ _
  obtain ⟨x₀, s, hs, hne, hlim⟩ := exists_injective_tendsto (X := X)
  let _ := TopologicalSpace.metrizableSpaceMetric X
  have : PolishSpace (C(X, ℝ) × C(X, ℝ)) := inferInstance
  obtain ⟨h, hhc, hhs⟩ := PolishSpace.exists_nat_nat_continuous_surjective (C(X, ℝ) × C(X, ℝ))
  let R := restrictC0 x₀ s hlim
  have hRs : Surjective R := by
    intro y
    obtain ⟨f, hf0, hfs⟩ := exists_continuous_interpolate hs hne hlim y.property
    refine ⟨⟨f, f.continuous⟩, Subtype.ext (funext fun p => ?_)⟩
    simp [R, restrictC0, hf0, hfs]
  let φ := isClosedEmbedding_baireEmb.toIsEmbedding.toHomeomorph
  obtain ⟨G, hG, hGe⟩ := exists_continuous_extension_of_isClosed
    isClosedEmbedding_baireEmb.isClosed_range (h ∘ φ.symm) (hhc.comp φ.symm.continuous)
  have hGα : ∀ α, G (baireEmb α) = h α := by
    intro α
    have hφ : φ α = ⟨baireEmb α, mem_range_self α⟩ := rfl
    rw [hGe ⟨baireEmb α, mem_range_self α⟩, comp_apply, ← hφ, φ.symm_apply_apply]
  have hGR : Continuous fun f => G (R f) := hG.comp (continuous_restrictC0 x₀ s hlim)
  refine ⟨fun f => (⟨(G (R f)).1, (G (R f)).1.continuous⟩,
    ⟨(G (R f)).2, (G (R f)).2.continuous⟩), ?_, ?_⟩
  · exact (continuous_toCp.comp (continuous_fst.comp hGR)).prodMk
      (continuous_toCp.comp (continuous_snd.comp hGR))
  · rintro ⟨a, b⟩
    obtain ⟨α, hα⟩ := hhs (⟨a.val, a.property⟩, ⟨b.val, b.property⟩)
    obtain ⟨f, hf⟩ := hRs (baireEmb α)
    refine ⟨f, ?_⟩
    have hfα : G (R f) = (⟨a.val, a.property⟩, ⟨b.val, b.property⟩) := by
      rw [hf, hGα, hα]
    simp only [hfα]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3116
