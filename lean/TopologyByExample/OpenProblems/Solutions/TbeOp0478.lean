/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# TBE-OP-0478: no universal one-dimensional separable metrizable Abelian group

There is no separable metrizable Abelian Hausdorff topological group `G` of covering dimension at
most one into which every separable metrizable Abelian Hausdorff topological group of covering
dimension at most one embeds as a topological subgroup (`disproved`).

Suppose `G` were one. The real line `L` (written multiplicatively) and the circle `C` both have
covering dimension at most one, so they embed in `G` as subgroups. A locally compact subgroup of a
Hausdorff group is closed, so the copy of `L` is closed; its intersection with the compact copy of
`C` is then a compact subgroup of the line, hence trivial. Consequently
`(s, t) ↦ φ s * ψ (exp (π i t))` is a continuous injection of the square `[0, 1]²` into `G`, a
closed embedding since the square is compact. But the square does not have covering dimension at
most one (`not_coveringDimLe_one_of_isClosedEmbedding`, via Brouwer's theorem on the dimension of
cubes), and covering dimension passes to closed subspaces. The facts that the line and the circle
have covering dimension at most one are `realLine_coveringDimLe_one` and
`circle_coveringDimLe_one`; the refinement and shrinking forms of covering dimension are translated
by `TbeOp1242.coveringDimLe_of_coveringDimLe_shrink` and its converse.

The source read is D. Dikranjan and D. Shakhmatov, "Selected topics from the structure theory of
topological groups", *Open Problems in Topology II* (2007), Ch. 41, Question 7, p. 390, which asks,
for each infinite cardinal `τ` and natural number `n`, for an (Abelian) group of dimension at most
`n` and weight at most `τ` containing a copy of every such group; the case `τ = ω` is attributed
there to Arhangel'skii. The statement formalized here is the countable-weight Abelian case, with
all `n` taken together; it is refuted at `n = 1`. The same argument, with `ℝⁿ` in place of the
line, works for every `n ≥ 1` (this is not formalized); the case `n = 0` is not addressed
here. The answer is elementary for the question as printed.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found. Not claimed as new (it may well
be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter Real TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0478

/-- The real line has covering dimension at most one. -/
theorem realLine_coveringDimLe_one : OpenProblems.CoveringDimLe 1 ℝ := by
  have : EmbeddableInRealLine ℝ := ⟨⟨id, IsEmbedding.id⟩⟩
  exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.embeddableInRealLine_dimAtMostOne (X := ℝ)).out

/-- The circle has covering dimension at most one. -/
theorem circle_coveringDimLe_one : OpenProblems.CoveringDimLe 1 Circle :=
  TbeOp1242.coveringDimLe_of_coveringDimLe_shrink PolishSpaces.circle_dimAtMostOne.out

/-- A space containing a closed copy of the square `[0, 1]²` does not have covering dimension at
most one. -/
theorem not_coveringDimLe_one_of_isClosedEmbedding {X : Type*} [TopologicalSpace X]
    {f : (Fin 2 → unitInterval) → X}
    (hf : IsClosedEmbedding f) : ¬OpenProblems.CoveringDimLe 1 X := fun h ↦
  PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf
      (TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h))

/-- The range of an embedding of a locally compact space into a Hausdorff space is locally closed
at each of its points. -/
theorem isLocallyClosedAt_range {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] [T2Space Y] {f : X → Y} (hf : IsEmbedding f) (x : X) :
    IsLocallyClosedAt (range f) (f x) := by
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
  rw [hf.isInducing.nhds_eq_comap] at hKx
  obtain ⟨U, hU, hUK⟩ := mem_comap.1 hKx
  have hfK : IsClosed (f '' K) := (hK.image hf.continuous).isClosed
  refine isLocallyClosedAt_iff_exists_inter_closure_subset.2
    ⟨interior U, interior_mem_nhds.2 hU, ?_⟩
  calc interior U ∩ closure (range f) ⊆ closure (interior U ∩ range f) :=
        isOpen_interior.inter_closure
    _ ⊆ f '' K := by
        refine hfK.closure_subset_iff.2 ?_
        rintro _ ⟨hy, z, rfl⟩
        exact ⟨z, hUK (show f z ∈ U from interior_subset hy), rfl⟩
    _ ⊆ range f := image_subset_range f K

/-- The image of a locally compact group under an embedding homomorphism into a Hausdorff group
is closed. -/
theorem isClosed_range_of_isEmbedding {H G : Type*} [Group H] [TopologicalSpace H]
    [LocallyCompactSpace H] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (φ : H →* G) (hφ : IsEmbedding φ) : IsClosed (range φ) := by
  have h := φ.range.isClosed_of_isLocallyClosedAt (x := φ 1) ⟨1, rfl⟩
  rw [MonoidHom.coe_range] at h
  exact h (isLocallyClosedAt_range hφ 1)

/-- A compact subgroup of the real line (written multiplicatively) is trivial. -/
theorem eq_one_of_isCompact {S : Subgroup (Multiplicative ℝ)}
    (hS : IsCompact (S : Set (Multiplicative ℝ))) {a : Multiplicative ℝ} (ha : a ∈ S) : a = 1 := by
  obtain ⟨C, hC⟩ := hS.exists_bound_of_continuousOn
    (f := fun b : Multiplicative ℝ ↦ b.toAdd) continuous_toAdd.continuousOn
  by_contra hne
  have hpos : 0 < ‖a.toAdd‖ := norm_pos_iff.2 fun h ↦ hne (toAdd_eq_zero.1 h)
  obtain ⟨n, hn⟩ := exists_nat_gt (C / ‖a.toAdd‖)
  have hb := hC (a ^ n) (S.pow_mem ha n)
  rw [toAdd_pow, nsmul_eq_mul, norm_mul, Real.norm_natCast] at hb
  rw [div_lt_iff₀ hpos] at hn
  linarith

/-- If the line and the circle embed as subgroups of a Hausdorff group, the two copies meet only
in the identity. -/
theorem eq_one_of_mem_range {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ) (ψ : Circle →* G)
    (hψ : Continuous ψ) {a : Multiplicative ℝ} (ha : φ a ∈ range ψ) : a = 1 := by
  let S : Subgroup (Multiplicative ℝ) := ψ.range.comap φ
  have hcpt : IsCompact (φ '' (S : Set (Multiplicative ℝ))) := by
    have : φ '' (S : Set (Multiplicative ℝ)) = range ψ ∩ range φ := by
      ext y
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact ⟨hb, b, rfl⟩
      · rintro ⟨hy, b, rfl⟩
        exact ⟨b, hy, rfl⟩
    rw [this]
    exact (isCompact_range hψ).inter_right (isClosed_range_of_isEmbedding φ hφ)
  exact eq_one_of_isCompact (hφ.isInducing.isCompact_iff.2 hcpt) (S := S) ha

/-- If the line and the circle embed as subgroups of a commutative Hausdorff group `G`, then the
square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ (Multiplicative.ofAdd (x 0 : ℝ) / Multiplicative.ofAdd (y 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) / Circle.exp (π * (x 1 : ℝ))) := by
    rw [map_div, map_div, div_eq_div_iff_mul_eq_mul]
    simpa only [f, mul_comm] using hxy
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  rw [div_eq_one] at h0
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0)
  rw [h0, div_self', map_one, eq_comm, map_div, div_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- **TBE-OP-0478.** There is no separable metrizable Abelian Hausdorff topological group of
covering dimension at most one that contains a copy of every such group as a topological
subgroup: the real line and the circle would force a closed copy of the square. -/
theorem disproved : ¬TopologicalGroups.ArhangelskiiUniversalSeparableMetricAbelianGroupDimN := by
  intro h
  obtain ⟨G, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0478
