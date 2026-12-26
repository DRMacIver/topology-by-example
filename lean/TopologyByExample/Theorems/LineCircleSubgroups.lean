/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.LocallyClosed
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.OpenSubgroup
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Topological groups containing the line and the circle

If a Hausdorff topological group `G` contains copies of both the real line `Multiplicative ℝ` and
the circle `Circle` as topological subgroups, then `(s, t) ↦ φ s * ψ (exp (π i t))` is a closed
embedding of the square `[0, 1]²` into `G` (`exists_isClosedEmbedding_square`), so the covering
dimension of `G` is at least two (`not_coveringDimLe_one`), as is that of its Stone–Čech
compactification (`not_coveringDimLe_stoneCech_one`). The group `G` need not be commutative.

A locally compact subgroup of a Hausdorff group is closed (`isClosed_range_of_isEmbedding`), so the
copy of the line is closed. Its intersection with the compact copy of the circle is a compact
subgroup of the line, hence trivial (`eq_one_of_mem_range`). The square does not have covering
dimension at most one, by Brouwer's theorem.

The argument was proposed by OpenAI's Codex (GPT-6.2 Astra). The commutative case was written by
Claude (Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman), as part of
the solution of TBE-OP-0478. The noncommutative case was written by Antigravity (Google's AI
model) working under the direction of David R. MacIver, as part of the solution of TBE-OP-0460.
Claude (Anthropic's AI model) moved both to the library under the direction of David R. MacIver.
-/

public section

open Set Topology Filter Real

namespace TopologyByExample.LineCircleSubgroups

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

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square {G : Type*} [Group G] [TopologicalSpace G]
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
  have hφψ : φ ((Multiplicative.ofAdd (y 0 : ℝ))⁻¹ * Multiplicative.ofAdd (x 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) * (Circle.exp (π * (x 1 : ℝ)))⁻¹) := by
    dsimp only [f] at hxy
    rw [map_mul, map_inv, map_mul, map_inv]
    calc (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ * φ (Multiplicative.ofAdd (x 0 : ℝ))
        = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
      _ = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (y 0 : ℝ)) * ψ (Circle.exp (π * (y 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by rw [hxy]
      _ = ψ (Circle.exp (π * (y 1 : ℝ))) * (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  have h0_eq : Multiplicative.ofAdd (x 0 : ℝ) = Multiplicative.ofAdd (y 0 : ℝ) :=
    (inv_mul_eq_one.1 h0).symm
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0_eq)
  rw [h0, map_one, eq_comm, map_mul, map_inv, mul_inv_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- A Hausdorff topological group containing copies of the line and of the circle does not have
covering dimension at most one. -/
theorem not_coveringDimLe_one {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) : ¬CoveringDimLe G 1 := fun h ↦
  have ⟨_, hf⟩ := exists_isClosedEmbedding_square φ hφ ψ hψ
  PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf h)

/-- If a Hausdorff topological group contains copies of the line and of the circle, then its
Stone–Čech compactification does not have covering dimension at most one. -/
theorem not_coveringDimLe_stoneCech_one {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) : ¬CoveringDimLe (StoneCech G) 1 := by
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square φ hφ ψ hψ
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : T35Space G := {}
  have hf' : IsClosedEmbedding (stoneCechUnit ∘ f) :=
    (continuous_stoneCechUnit.comp hf.continuous).isClosedEmbedding
      (isEmbedding_stoneCechUnit.injective.comp hf.injective)
  exact fun h ↦ PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf' h)

end TopologyByExample.LineCircleSubgroups
