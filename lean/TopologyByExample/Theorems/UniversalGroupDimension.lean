/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CoveringDimensionNormal
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.LocallyClosed

/-!
# Obstruction to universal one-dimensional separable metrizable topological groups

Suppose a Hausdorff topological group `G` contains topological subgroup copies of both the real
line `Multiplicative ℝ` and the circle `Circle`. A locally compact subgroup of a Hausdorff group
is closed (`isClosed_range_of_isEmbedding`), so the copy of `ℝ` is closed; its intersection with
the compact copy of `Circle` is then a compact subgroup of `ℝ`, hence trivial
(`eq_one_of_mem_range`). Consequently `(s, t) ↦ φ (ofAdd s) * ψ (exp (π t))` is a closed embedding
of the square `[0, 1]²` into `G` (`exists_isClosedEmbedding_square`), even without commutativity.

Since both `ℝ` and `Circle` have covering dimension at most one while `[0, 1]²` does not (by
Brouwer's dimension theorem), no Hausdorff topological group of covering dimension at most one can
contain topological subgroup copies of both `ℝ` and `Circle`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found. Not claimed as new (it may well
be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter Real TopologicalSpace
open TopologyByExample.CoveringDimensionNormal

namespace TopologyByExample.UniversalGroupDimension

/-- The real line has covering dimension at most one (refinement form). -/
theorem realLine_coveringDimLe_one :
    ∀ (k : ℕ) (U : Fin k → Set ℝ), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ (m : ℕ) (V : Fin m → Set ℝ),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = univ) ∧
        ∀ x : ℝ, {j : Fin m | x ∈ V j}.ncard ≤ 1 + 1 := by
  have : EmbeddableInRealLine ℝ := ⟨⟨id, IsEmbedding.id⟩⟩
  exact refinement_of_coveringDimLe_shrink
    (PolishSpaces.embeddableInRealLine_dimAtMostOne (X := ℝ)).out

/-- The circle has covering dimension at most one (refinement form). -/
theorem circle_coveringDimLe_one :
    ∀ (k : ℕ) (U : Fin k → Set Circle), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ (m : ℕ) (V : Fin m → Set Circle),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = univ) ∧
        ∀ x : Circle, {j : Fin m | x ∈ V j}.ncard ≤ 1 + 1 :=
  refinement_of_coveringDimLe_shrink PolishSpaces.circle_dimAtMostOne.out

/-- A space containing a closed copy of the square `[0, 1]²` does not have covering dimension at
most one (refinement form). -/
theorem not_coveringDimLe_one_of_isClosedEmbedding {X : Type*} [TopologicalSpace X]
    {f : (Fin 2 → unitInterval) → X}
    (hf : IsClosedEmbedding f) :
    ¬∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
      ∃ (m : ℕ) (V : Fin m → Set X),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = univ) ∧
        ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ 1 + 1 := fun h ↦
  PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf
      (coveringDimLe_shrink_of_refinement h))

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

end TopologyByExample.UniversalGroupDimension
