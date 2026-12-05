/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCHCarrierTools
public import TopologyByExample.Theorems.CompleteBiconnectedCantorExtension

/-!
# Closed obstacles in the carrier recursion

Local graph curves have nowhere-dense traces in the bucket-handle continuum.
Compact composant transversals have nowhere-dense vertical sections. Composant
saturations supply the meager sigma-compact obstacles for successive stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The union of composants meeting a set. -/
def saturation (S : Set carrier) : Set carrier := ⋃ x ∈ S, composant x

/-- Each set is contained in its composant saturation. -/
theorem subset_saturation (S : Set carrier) : S ⊆ saturation S :=
  fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_composant_self x⟩

/-- Composant saturations are saturated. -/
theorem saturation_saturated (S : Set carrier) : ComposantSaturated (saturation S) := by
  intro x y hx hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨z, hz, indecomposable_carrier.mem_composant_trans hxz hy⟩

/-- Countable sets have meager composant saturations. -/
theorem isMeagre_saturation_countable {S : Set carrier} (hS : S.Countable) :
    IsMeagre (saturation S) :=
  isMeagre_biUnion hS fun x _ ↦ indecomposable_carrier.isMeagre_composant x

/-- Countable sets have sigma-compact composant saturations. -/
theorem isSigmaCompact_saturation_countable {S : Set carrier} (hS : S.Countable) :
    IsSigmaCompact (saturation S) :=
  isSigmaCompact_biUnion hS fun x _ ↦ isSigmaCompact_composant x

/-- Compact sets have sigma-compact composant saturations. -/
theorem isSigmaCompact_saturation_compact {S : Set carrier} (hS : IsCompact S) :
    IsSigmaCompact (saturation S) := by
  rw [saturation, Conj5Cantor.composantSaturation_eq_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ fun U ↦
    Conj5Cantor.isCompact_relationImage
      (Conj5Cantor.isClosed_componentRelation
        (isOpen_of_mem_countableBasis U.property).isClosed_compl) hS

/-- Sigma-compact subsets of the carrier have G-delta complements. -/
theorem isGδ_compl_of_isSigmaCompact {S : Set carrier} (hS : IsSigmaCompact S) :
    IsGδ Sᶜ := by
  obtain ⟨K, hK, rfl⟩ := hS
  rw [compl_iUnion]
  exact IsGδ.iInter fun n ↦ (hK n).isClosed.isOpen_compl.isGδ

/-- In the compact carrier, a set with G-delta complement is sigma compact. -/
theorem isSigmaCompact_of_isGδ_compl {S : Set carrier} (hS : IsGδ Sᶜ) :
    IsSigmaCompact S := by
  obtain ⟨U, hU, he⟩ := hS.eq_iInter_nat
  have hS' : S = ⋃ n, (U n)ᶜ := by
    rw [← compl_compl S, he, compl_iInter]
  rw [hS']
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hU n).isClosed_compl.isCompact

/-- Adjoining one point outside all occupied composants preserves independence. -/
theorem ComposantIndependent.insert {D : Set carrier} (hD : ComposantIndependent D)
    {r : carrier} (hr : ∀ x ∈ D, r ∉ composant x) : ComposantIndependent (insert r D) := by
  rintro x (rfl | hx) y (rfl | hy) hxy
  · rfl
  · exact False.elim (hr y hy (mem_composant_symm hxy))
  · exact False.elim (hr x hx hxy)
  · exact hD x hx y hy hxy

/-- Two transversals combine if their shared composants contain only shared points. -/
theorem ComposantIndependent.union_of_saturation {E C : Set carrier}
    (hE : ComposantIndependent E) (hC : ComposantIndependent C)
    (hCE : C ∩ saturation E ⊆ E) : ComposantIndependent (E ∪ C) := by
  intro x hx y hy hxy
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact hE x hx y hy hxy
  · exact hE x hx y (hCE ⟨hy, mem_iUnion₂.mpr ⟨x, hx, hxy⟩⟩) hxy
  · exact hE x (hCE ⟨hx, mem_iUnion₂.mpr ⟨y, hy, mem_composant_symm hxy⟩⟩) y hy hxy
  · exact hC x hx y hy hxy

/-- A local graph curve has a closed trace on the carrier. -/
theorem isClosed_curveTrace {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ) :
    IsClosed ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) :=
  J.isCompact_curve.isClosed.preimage continuous_subtypeVal

/-- The trace of a local graph curve is nowhere dense in the carrier. -/
theorem isNowhereDense_curveTrace {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ) :
    IsNowhereDense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) := by
  apply (isClosed_curveTrace J).isNowhereDense_iff.mpr
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro p hp
  have hpJ := interior_subset hp
  have hpy := J.height p.val hpJ
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve))
  have hpO : p.val ∈ O := by
    change p ∈ Subtype.val ⁻¹' O
    rw [hOeq]
    exact hp
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.mp hO p.val hpO
  let lo : ℝ := max (-1) (p.val.2 - ε)
  let hi : ℝ := min 1 (p.val.2 + ε)
  have hlo : lo < p.val.2 := max_lt hpy.1 (by linarith)
  have hhi : p.val.2 < hi := lt_min hpy.2 (by linarith)
  obtain ⟨y, hyJ, hy⟩ := ((J.countable_fibre x).dense_compl (𝕜 := ℝ)).exists_mem_open
    isOpen_Ioo (nonempty_Ioo.mpr (hlo.trans hhi))
  have hylo : -1 < y := (le_max_left _ _).trans_lt hy.1
  have hyhi : y < 1 := hy.2.trans_le (min_le_left _ _)
  let q := verticalPoint x ⟨y, hylo.le, hyhi.le⟩
  have hqball : q.val ∈ Metric.ball p.val ε := by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    constructor
    · simpa [q, verticalPoint, x] using hε
    · rw [Real.dist_eq, abs_lt]
      have ha : p.val.2 - ε < y := (le_max_right _ _).trans_lt hy.1
      have hb : y < p.val.2 + ε := hy.2.trans_le (min_le_right _ _)
      change -ε < y - p.val.2 ∧ y - p.val.2 < ε
      constructor <;> linarith
  have hq : q ∈ interior ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) :=
    hOeq ▸ hεO hqball
  apply hyJ
  have hqJ : q ∈ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve := interior_subset hq
  exact hqJ

/-- A compact composant transversal has nowhere-dense sections in the retained band. -/
theorem isNowhereDense_verticalSection {S : Set carrier} (hSc : IsCompact S)
    (hSi : ComposantIndependent S) (x : cantorSet) :
    IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈
      ((Subtype.val : carrier → ℝ × ℝ) '' S) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)} := by
  let F := {y : ℝ | ((x : ℝ), y) ∈
    ((Subtype.val : carrier → ℝ × ℝ) '' S) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)}
  have hFc : IsClosed F :=
    ((hSc.image continuous_subtypeVal).isClosed.inter (isClosed_univ.prod isClosed_Icc)).preimage
      (continuous_const.prodMk continuous_id)
  have hFs : F.Subsingleton := by
    intro y hy z hz
    obtain ⟨⟨p, hp, hpe⟩, _, hyband⟩ := hy
    obtain ⟨⟨q, hq, hqe⟩, _, hzband⟩ := hz
    have hpv : p = verticalPoint x ⟨y, hyband⟩ := Subtype.ext hpe
    have hqv : q = verticalPoint x ⟨z, hzband⟩ := Subtype.ext hqe
    have he := hSi p hp q hq (by
      rw [hpv, hqv]
      exact verticalPoint_mem_composant x _ _)
    exact congrArg Prod.snd (hpe.symm.trans ((congrArg Subtype.val he).trans hqe))
  exact hFc.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (hFs.countable.dense_compl (𝕜 := ℝ)))

end TopologyByExample.Conj5Carrier
