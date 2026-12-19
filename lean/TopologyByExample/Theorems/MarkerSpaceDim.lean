/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerSpace
public import TopologyByExample.Theorems.MarkerPieceDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Dimension of the marked railway tree

The railway tree `W` over a base `Z` splits as the tree whose root piece is cut down to the
attachment points of the root (a countable set), together with the closed copy of `Z` in the root
piece. The cut-down tree carries a weight in the sense of `MarkerTree.Weight`: the norm of the base
coordinate plus the weight of the marker coordinate. So it is the union of two zero-dimensional
sets.

* `countableDimensionalSpace_H`, `countableDimensionalSpace_H2`: over a countable-dimensional base,
  `H` and `H₂` are countable-dimensional.
* `dimAtMostOneSpace_H`, `dimAtMostOneSpace_H2`: over a discrete base, the root piece is the set of
  attachment points, so `W` is the union of two zero-dimensional sets, and `H` and `H₂` have
  dimension at most one.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function
open scoped lp ENNReal NNReal

namespace TopologyByExample.MarkerSpace

open MarkerTree MarkerPiece
open PolishSpaces (zeroDimensionalSpace_image countableDimensionalSpace_of_union
  countableDimensionalSpace_prod_bool zeroDimensionalSpace_fst_preimage
  zeroDimensionalSpace_preimage consSet iUnion_consSet zeroDimensionalSpace_consSet)

/-! ### Adding a point at infinity -/

section Ext

open NormInfinityExtension

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {Y : Type*} [TopologicalSpace Y]
  {j : Y → E}

theorem isInducing_incl (hj : IsEmbedding j) : IsInducing (incl j) :=
  (IsInducing.subtypeVal (t := {z : Ext j | z ≠ point j})).comp
    (punctured hj).symm.isEmbedding.isInducing

/-- Adding the point at infinity preserves countable dimension. -/
theorem countableDimensionalSpace_ext (hj : IsEmbedding j) [CountableDimensionalSpace Y] :
    CountableDimensionalSpace (Ext j) := by
  obtain ⟨A, hA, hAz⟩ := CountableDimensionalSpace.out (X := Y)
  refine countableDimensionalSpace_of_union {point j} (fun n ↦ incl j '' A n) ?_
    (zeroDimensionalSpace_of_subsingleton subsingleton_singleton)
    fun n ↦ zeroDimensionalSpace_image (isInducing_incl hj) (hAz n)
  refine eq_univ_of_forall fun z ↦ ?_
  obtain rfl | ⟨y, rfl⟩ := eq_point_or_incl z
  · exact Or.inl rfl
  · have hy : y ∈ ⋃ n, A n := by rw [hA]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hy
    exact Or.inr (mem_iUnion.2 ⟨n, y, hn, rfl⟩)

/-- If `Y` is the union of two zero-dimensional sets, then adding the point at infinity gives a
space of dimension at most one. -/
theorem dimAtMostOneSpace_ext (hj : IsEmbedding j) [SecondCountableTopology (Ext j)]
    (S₁ S₂ : Set Y) (hcov : S₁ ∪ S₂ = univ) (h₁ : ZeroDimensionalSpace S₁)
    (h₂ : ZeroDimensionalSpace S₂) : DimAtMostOneSpace (Ext j) := by
  have hcov' : (punctured hj).symm '' S₁ ∪ (punctured hj).symm '' S₂ = univ := by
    rw [← image_union, hcov, image_univ, (punctured hj).symm.surjective.range_eq]
  obtain ⟨T₁, T₂, hT, hT₁, hT₂⟩ := PolishSpaces.exists_two_zeroDimensional_cover_insert_point
    (point j) ⟨_, _, hcov', zeroDimensionalSpace_image (punctured hj).symm.isInducing h₁,
      zeroDimensionalSpace_image (punctured hj).symm.isInducing h₂⟩
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hT

end Ext

/-! ### The tree with its root piece cut down -/

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z]

instance : SecondCountableTopology (W Z) := UniformSpace.secondCountable_of_separable _

/-- The pieces of the tree, with the root piece cut down to its attachment points. -/
def pieceR : List ℕ → Set V
  | [] => range (att' Z [])
  | k :: ν => piece' Z (k :: ν)

/-- The tree datum with the root piece cut down to its attachment points. -/
def dataR : Data V where
  piece := pieceR Z
  att := att' Z
  zero_mem k ν := (data Z).zero_mem k ν
  att_mem ν k := by
    cases ν with
    | nil => exact mem_range_self k
    | cons j μ => exact (data Z).att_mem (j :: μ) k
  att_injective := (data Z).att_injective
  att_ne_zero := (data Z).att_ne_zero

theorem dataR_piece_subset (ν : List ℕ) : (dataR Z).piece ν ⊆ (data Z).piece ν := by
  cases ν with
  | nil => rintro _ ⟨k, rfl⟩; exact (data Z).att_mem [] k
  | cons k μ => exact subset_rfl

theorem carrierR_subset : (dataR Z).carrier ⊆ (data Z).carrier := fun _ hx ν ↦
  ⟨dataR_piece_subset Z ν (hx ν).1, (hx ν).2⟩

theorem mem_carrierR {x : ℓ¹(List ℕ, V)} (hx : x ∈ (data Z).carrier)
    (h0 : x [] ∈ range (att' Z [])) : x ∈ (dataR Z).carrier := fun ν ↦ by
  cases ν with
  | nil => exact ⟨h0, (hx []).2⟩
  | cons k μ => exact hx (k :: μ)

/-- Every point of the tree lies in the cut-down tree or in the copy of the base. -/
theorem mem_carrierR_or (x : W Z) : x.val ∈ (dataR Z).carrier ∨ x ∈ range (rootEmb Z) := by
  by_cases h : x.val [] ∈ range (att' Z [])
  · exact Or.inl (mem_carrierR Z x.property h)
  · right
    have hx := Data.eq_vec_of_not_att (D := data Z) x.property (μ := []) trivial
      fun k hk ↦ h ⟨k, hk.symm⟩
    obtain ⟨⟨z, hz⟩, h0⟩ := (x.property []).1
    refine ⟨z, Subtype.ext ?_⟩
    change (data Z).vec [] _ = x.val
    rw [hx]
    congr 1
    exact Prod.ext hz h0.symm

theorem isSeparable_carrierR : IsSeparable (dataR Z).carrier :=
  (isSeparable_W Z).mono (carrierR_subset Z)

/-! ### The weight of the cut-down tree -/

omit [IsCompletelyMetrizableSpace Z] [SeparableSpace Z] [Infinite Z] in
/-- The weight on the values of the tree. -/
def phiV (v : V) : ℝ := ‖v.1‖ + weight v.2

omit [IsCompletelyMetrizableSpace Z] [SeparableSpace Z] [Infinite Z] in
theorem phiV_zero : phiV 0 = 0 := by simp [phiV, weight]

theorem phiV_of_fst_eq_zero {v : V} (hv : v.1 = 0) : phiV v = weight v.2 := by
  rw [phiV, hv, norm_zero, zero_add]

theorem lipschitzWith_phiV : LipschitzWith 4 phiV := by
  refine LipschitzWith.of_dist_le_mul fun v w ↦ ?_
  rw [Real.dist_eq, dist_eq_norm]
  have h1 : ‖v.1 - w.1‖ ≤ ‖v - w‖ := norm_fst_le (v - w)
  have h2 : ‖v.2 - w.2‖ ≤ ‖v - w‖ := norm_snd_le (v - w)
  have h3 : |‖v.1‖ - ‖w.1‖| ≤ ‖v.1 - w.1‖ := abs_norm_sub_norm_le _ _
  have h4 := lipschitzWith_weight.dist_le_mul v.2 w.2
  rw [Real.dist_eq, dist_eq_norm] at h4
  push_cast at h4 ⊢
  have h5 : phiV v - phiV w = (‖v.1‖ - ‖w.1‖) + (weight v.2 - weight w.2) := by
    simp only [phiV]; ring
  rw [h5]
  calc |(‖v.1‖ - ‖w.1‖) + (weight v.2 - weight w.2)|
      ≤ |‖v.1‖ - ‖w.1‖| + |weight v.2 - weight w.2| := abs_add_le _ _
    _ ≤ 4 * ‖v - w‖ := by nlinarith

theorem norm_le_phiV {ν : List ℕ} {p : V} (hp : p ∈ (dataR Z).piece ν) : ‖p‖ ≤ phiV p := by
  cases ν with
  | nil =>
    obtain ⟨k, rfl⟩ := hp
    change ‖(attRoot Z k, (0 : VP))‖ ≤ ‖attRoot Z k‖ + weight 0
    rw [Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _)]
    simp [weight]
  | cons k μ =>
    obtain ⟨hp1, hp2⟩ := hp
    have hp1' : p.1 = 0 := hp1
    rw [Prod.norm_def, phiV_of_fst_eq_zero hp1', hp1', norm_zero, max_eq_right (norm_nonneg _)]
    exact norm_le_weight (two_le_size _) hp2

theorem level_phiV (ν : List ℕ) (s : ℝ) : ZeroDimensionalSpace
    ↥({p | p ∈ (dataR Z).piece ν ∧ phiV p = s} ∪ range ((dataR Z).att ν)) := by
  cases ν with
  | nil =>
    have hsub : {p | p ∈ (dataR Z).piece [] ∧ phiV p = s} ∪ range ((dataR Z).att []) ⊆
        range (att' Z []) :=
      union_subset (fun p hp ↦ hp.1) subset_rfl
    have : Countable ↥({p | p ∈ (dataR Z).piece [] ∧ phiV p = s} ∪ range ((dataR Z).att [])) :=
      ((countable_range _).mono hsub).to_subtype
    infer_instance
  | cons k μ =>
    have heq : {p | p ∈ (dataR Z).piece (k :: μ) ∧ phiV p = s} ∪ range ((dataR Z).att (k :: μ)) =
        (Prod.mk (0 : VZ)) '' ({q | q ∈ piece (size (k :: μ)) ∧ weight q = s} ∪
          range (attPiece (size (k :: μ)))) := by
      ext p
      constructor
      · rintro (⟨⟨hp1, hp2⟩, hps⟩ | ⟨n, rfl⟩)
        · have hp1' : p.1 = 0 := hp1
          refine ⟨p.2, Or.inl ⟨hp2, ?_⟩, Prod.ext hp1'.symm rfl⟩
          rw [← hps, phiV_of_fst_eq_zero hp1']
        · exact ⟨_, Or.inr ⟨n, rfl⟩, rfl⟩
      · rintro ⟨q, hq | ⟨n, rfl⟩, rfl⟩
        · exact Or.inl ⟨⟨rfl, hq.1⟩, by rw [phiV_of_fst_eq_zero rfl]; exact hq.2⟩
        · exact Or.inr ⟨n, rfl⟩
    rw [heq]
    exact zeroDimensionalSpace_image (isInducing_prodMkRight 0)
      (zeroDimensionalSpace_level (two_le_size _) s (countable_range _)
        fun _ ⟨n, hn⟩ ↦ hn ▸ ((attPiece_spec (two_le_size _)).2.1 n).1)

theorem kadec_phiV (ν : List ℕ) (p : V) (hp : p ∈ (dataR Z).piece ν) (hirr : Irrational (phiV p))
    {η : ℝ} (hη : 0 < η) : ∃ U F : Set V, IsOpen U ∧ IsClosed F ∧
      U ∩ (dataR Z).piece ν = F ∩ (dataR Z).piece ν ∧ p ∈ U ∧ ∃ δ > 0, ∀ q ∈ (dataR Z).piece ν,
        q ∈ U → phiV p - η < phiV q ∧ (phiV q < phiV p + δ → ‖q - p‖ < η) := by
  cases ν with
  | nil =>
    have : Countable ↥((dataR Z).piece []) := (countable_range (att' Z [])).to_subtype
    obtain ⟨U, F, hU, hF, hUF, hpU, hFb⟩ :=
      exists_open_closed_of_zeroDimensional (P := (dataR Z).piece []) hp (ε := η / 4)
        (by positivity)
    refine ⟨U, F, hU, hF, hUF, hpU, 1, one_pos, fun q hq hqU ↦ ?_⟩
    have hqF : q ∈ F ∩ (dataR Z).piece [] := by rw [← hUF]; exact ⟨hqU, hq⟩
    have hd : ‖q - p‖ < η / 4 := by
      have := hFb hqF.1
      rwa [mem_ball, dist_eq_norm] at this
    have hl := lipschitzWith_phiV.dist_le_mul q p
    rw [Real.dist_eq, dist_eq_norm] at hl
    push_cast at hl
    have h1 := neg_abs_le (phiV q - phiV p)
    exact ⟨by linarith, fun _ ↦ by linarith⟩
  | cons k μ =>
    obtain ⟨hp1, hp2⟩ := hp
    have hp1' : p.1 = 0 := hp1
    rw [phiV_of_fst_eq_zero hp1'] at hirr
    obtain ⟨U, F, hU, hF, hUF, hpU, δ, hδ, hq⟩ := kadec_piece (two_le_size (k :: μ)) hp2 hirr hη
    refine ⟨Prod.snd ⁻¹' U, Prod.snd ⁻¹' F, hU.preimage continuous_snd,
      hF.preimage continuous_snd, ?_, hpU, δ, hδ, fun q ⟨hq1, hq2⟩ hqU ↦ ?_⟩
    · ext q
      constructor
      · rintro ⟨hqU, hq1, hq2⟩
        have : q.2 ∈ F ∩ piece (size (k :: μ)) := by rw [← hUF]; exact ⟨hqU, hq2⟩
        exact ⟨this.1, hq1, hq2⟩
      · rintro ⟨hqF, hq1, hq2⟩
        have : q.2 ∈ U ∩ piece (size (k :: μ)) := by rw [hUF]; exact ⟨hqF, hq2⟩
        exact ⟨this.1, hq1, hq2⟩
    · have hq1' : q.1 = 0 := hq1
      have hn : ‖q - p‖ = ‖q.2 - p.2‖ := by
        rw [Prod.norm_def, Prod.fst_sub, Prod.snd_sub, hq1', hp1', sub_zero, norm_zero,
          max_eq_right (norm_nonneg _)]
      rw [phiV_of_fst_eq_zero hp1', phiV_of_fst_eq_zero hq1', hn]
      exact hq q.2 hq2 hqU

/-- The weight of the cut-down tree. -/
def weightR : Weight (dataR Z) where
  φ := phiV
  K := 4
  lipschitz := lipschitzWith_phiV
  map_zero := phiV_zero
  norm_le _ _ hp := norm_le_phiV Z hp
  level ν s := level_phiV Z ν s
  kadec ν p hp hirr _ hη := kadec_phiV Z ν p hp hirr hη

/-- The cut-down tree is the union of two zero-dimensional sets. -/
theorem exists_cover_carrierR : ∃ A B : Set ℓ¹(List ℕ, V), A ∪ B = (dataR Z).carrier ∧
    ZeroDimensionalSpace A ∧ ZeroDimensionalSpace B :=
  (weightR Z).exists_two_zeroDimensional (isSeparable_carrierR Z)

/-! ### Countable dimension -/

/-- Over a countable-dimensional base, the tree is countable-dimensional. -/
theorem countableDimensionalSpace_W [CountableDimensionalSpace Z] :
    CountableDimensionalSpace (W Z) := by
  obtain ⟨A, B, hAB, hA, hB⟩ := exists_cover_carrierR Z
  obtain ⟨C, hC, hCz⟩ := CountableDimensionalSpace.out (X := Z)
  refine countableDimensionalSpace_of_union (Subtype.val ⁻¹' A)
    (consSet (Subtype.val ⁻¹' B) fun n ↦ rootEmb Z '' C n) ?_
    (zeroDimensionalSpace_preimage hA fun _ h ↦ h.2)
    (zeroDimensionalSpace_consSet (zeroDimensionalSpace_preimage hB fun _ h ↦ h.2)
      fun n ↦ zeroDimensionalSpace_image (isClosedEmbedding_rootEmb Z).isInducing (hCz n))
  rw [iUnion_consSet]
  refine eq_univ_of_forall fun x ↦ ?_
  rcases mem_carrierR_or Z x with h | ⟨z, rfl⟩
  · rw [← hAB] at h
    rcases h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · have hz : z ∈ ⋃ n, C n := by rw [hC]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hz
    exact Or.inr (Or.inr (mem_iUnion.2 ⟨n, z, hn, rfl⟩))

theorem countableDimensionalSpace_H [CountableDimensionalSpace Z] :
    CountableDimensionalSpace (H Z) :=
  have := countableDimensionalSpace_W Z
  countableDimensionalSpace_ext (isEmbedding_val Z)

theorem countableDimensionalSpace_H2 [CountableDimensionalSpace Z] :
    CountableDimensionalSpace (H2 Z) :=
  have := countableDimensionalSpace_W Z
  have : CountableDimensionalSpace (W Z × Bool) := countableDimensionalSpace_prod_bool
  countableDimensionalSpace_ext (isEmbedding_j2 Z)

/-! ### Dimension at most one over a discrete base -/

section Discrete

variable [DiscreteTopology Z]

/-- Over a discrete base, every point of the root piece is an attachment point. -/
theorem exists_attRoot_eq (z : Z) : ∃ n, attRoot Z n = emb Z z := by
  obtain ⟨O, hO, hOz⟩ := (isEmbedding_emb Z).isInducing.isOpen_iff.1 (isOpen_discrete {z})
  have hz : emb Z z ∈ O := by
    have : z ∈ emb Z ⁻¹' O := by rw [hOz]; rfl
    exact this
  obtain ⟨_, hy, ⟨n, rfl⟩⟩ := _root_.mem_closure_iff.1 ((attRoot_spec Z).2.2 ⟨z, rfl⟩) O hO hz
  obtain ⟨z', hz'⟩ := (attRoot_spec Z).2.1 n
  have : z' ∈ emb Z ⁻¹' O := by rw [mem_preimage, hz']; exact hy
  rw [hOz, mem_singleton_iff] at this
  exact ⟨n, by rw [← hz', this]⟩

theorem mem_carrierR_of_discrete (x : W Z) : x.val ∈ (dataR Z).carrier := by
  refine mem_carrierR Z x.property ?_
  obtain ⟨⟨z, hz⟩, h0⟩ := (x.property []).1
  obtain ⟨n, hn⟩ := exists_attRoot_eq Z z
  exact ⟨n, Prod.ext (hn.trans hz) (show (0 : VP) = _ from (show _ = (0 : VP) from h0).symm)⟩

/-- Over a discrete base, the tree is the union of two zero-dimensional sets. -/
theorem exists_cover_W : ∃ S₁ S₂ : Set (W Z), S₁ ∪ S₂ = univ ∧ ZeroDimensionalSpace S₁ ∧
    ZeroDimensionalSpace S₂ := by
  obtain ⟨A, B, hAB, hA, hB⟩ := exists_cover_carrierR Z
  refine ⟨Subtype.val ⁻¹' A, Subtype.val ⁻¹' B, ?_,
    zeroDimensionalSpace_preimage hA fun _ h ↦ h.2, zeroDimensionalSpace_preimage hB fun _ h ↦ h.2⟩
  rw [← preimage_union, hAB]
  exact eq_univ_of_forall fun x ↦ mem_carrierR_of_discrete Z x

theorem dimAtMostOneSpace_H : DimAtMostOneSpace (H Z) := by
  have : SecondCountableTopology (H Z) := UniformSpace.secondCountable_of_separable _
  obtain ⟨S₁, S₂, h, h₁, h₂⟩ := exists_cover_W Z
  exact dimAtMostOneSpace_ext (isEmbedding_val Z) S₁ S₂ h h₁ h₂

theorem dimAtMostOneSpace_H2 : DimAtMostOneSpace (H2 Z) := by
  have : SecondCountableTopology (H2 Z) := UniformSpace.secondCountable_of_separable _
  obtain ⟨S₁, S₂, h, h₁, h₂⟩ := exists_cover_W Z
  refine dimAtMostOneSpace_ext (isEmbedding_j2 Z) (Prod.fst ⁻¹' S₁) (Prod.fst ⁻¹' S₂) ?_
    (zeroDimensionalSpace_fst_preimage h₁) (zeroDimensionalSpace_fst_preimage h₂)
  rw [← preimage_union, h, preimage_univ]

end Discrete

end TopologyByExample.MarkerSpace
