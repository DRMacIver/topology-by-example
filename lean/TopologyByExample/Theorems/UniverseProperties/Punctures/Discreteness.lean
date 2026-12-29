/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Character
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Discrete points supported on disjoint coordinates

Suppose each point differs from a fixed center and no two points
differ from it in the same coordinate. Every subset of the family is
closed after deleting the center. For points of countable character
we may expand the family so each σ-compact set missing the center
meets only countably many of the expansions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {I Γ X : Type} [TopologicalSpace X] {e : X → Γ → ℝ} {t : X} {Z : Set X}

omit [TopologicalSpace X] in
private theorem exists_difference (he : Function.Injective e) {x : X} (h : x ≠ t) :
    ∃ γ, e x γ ≠ e t γ := by
  by_contra! h'
  exact h (he (funext h'))

private theorem closed_image [T1Space X] (he : IsEmbedding e) {d : I → ↥(Z \ {t})}
    (hd : ∀ i j γ, e (d i) γ ≠ e t γ → e (d j) γ ≠ e t γ → i = j)
    (A : Set I) : IsClosed (d '' A) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨γ, hγ⟩ := exists_difference he.injective (show x.val ≠ t from x.property.2)
  let V := {y : ↥(Z \ {t}) | e y γ ≠ e t γ}
  have ho : IsOpen V := isOpen_ne_fun
    (((continuous_apply γ).comp he.continuous).comp continuous_subtypeVal) continuous_const
  have hs : (V ∩ d '' A).Subsingleton := by
    rintro _ ⟨hi, i, -, rfl⟩ _ ⟨hj, j, -, rfl⟩
    exact congrArg d (hd i j γ hi hj)
  refine mem_of_superset ((ho.sdiff hs.isClosed).mem_nhds
    (show x ∈ V \ (V ∩ d '' A) from ⟨hγ, fun h ↦ hx h.2⟩)) ?_
  exact fun _ h h' ↦ h.2 ⟨h.1, h'⟩

private theorem countable_expansions [T2Space X] (hz : IsCompact Z) {U : I → Set X}
    (hl : LocallyFinite fun i ↦ ((↑) ⁻¹' U i : Set (↥(Z \ {t})))) {L : Set X}
    (hL : IsSigmaCompact L) (ht : t ∉ L) :
    {i | (U i ∩ L ∩ Z).Nonempty}.Countable := by
  let Y := Z \ {t}
  obtain ⟨K, hk, he⟩ := hL
  have hf (n : ℕ) : {i | (U i ∩ K n ∩ Z).Nonempty}.Finite := by
    have hs : K n ∩ Z ⊆ Y := fun x h ↦ ⟨h.2, fun h' ↦ ht
      ((show x = t from h') ▸ ((subset_iUnion K n).trans he.le h.1))⟩
    have hc : IsCompact ((↑) ⁻¹' (K n ∩ Z) : Set Y) := by
      rw [Subtype.isCompact_iff, image_preimage_eq_of_subset
        (by rw [Subtype.range_coe]; exact hs)]
      exact (hk n).inter_right hz.isClosed
    refine (hl.finite_nonempty_inter_compact hc).subset ?_
    rintro i ⟨x, ⟨hU, hx⟩, hZ⟩
    exact ⟨⟨x, hs ⟨hx, hZ⟩⟩, hU, hx, hZ⟩
  refine (countable_iUnion fun n ↦ (hf n).countable).mono ?_
  rintro i ⟨x, ⟨hU, hx⟩, hZ⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ hx)
  exact mem_iUnion.mpr ⟨n, x, ⟨hU, hn⟩, hZ⟩

/-- Points of countable character with disjoint supports relative to a center
have expansions meeting each σ-compact set outside the center countably often. -/
theorem expand_disjoint [T2Space X] [CompletelyNormalSpace X] (hF : FirstCountableCwh)
    (he : IsEmbedding e) (hz : IsCompact Z) (d : I → Z)
    (hc : #I ≤ ℵ₁) (ht : ∀ i, (d i).val ≠ t)
    (hd : ∀ i j γ, e (d i) γ ≠ e t γ → e (d j) γ ≠ e t γ → i = j)
    (hχ : ∀ i, (𝓝 (d i)).IsCountablyGenerated) :
    ∃ U : I → Set X, (∀ i, IsOpen (U i) ∧ (d i).val ∈ U i) ∧
      ∀ L, IsSigmaCompact L → t ∉ L → {i | (U i ∩ L ∩ Z).Nonempty}.Countable := by
  let Y := Z \ {t}
  let d' : I → Y := fun i ↦ ⟨(d i).val, (d i).property, ht i⟩
  have hi : Function.Injective d' := by
    intro i j hij
    obtain ⟨γ, hγ⟩ := exists_difference he.injective (ht i)
    exact hd i j γ hγ ((show (d i).val = (d j).val from
      congrArg (fun x : Y ↦ x.val) hij) ▸ hγ)
  have hχ' (i : I) : (𝓝 (d' i)).IsCountablyGenerated := by
    have : (𝓝 (inclusion (show Y ⊆ Z from sdiff_subset) (d' i))).IsCountablyGenerated := hχ i
    rw [(IsEmbedding.inclusion (show Y ⊆ Z from sdiff_subset)).isInducing.nhds_eq_comap]
    infer_instance
  have : NormalSpace Y := completelyNormalSpace_iff_forall_normalSpace.mp inferInstance Y
  obtain ⟨V, hv, hl⟩ := hF.expand hc (closed_image (d := d') he hd) hi hχ'
  choose U ho hu using fun i ↦ isOpen_induced_iff.mp (hv i).1
  refine ⟨U, fun i ↦ ⟨ho i, show d' i ∈ (↑) ⁻¹' U i by rw [hu]; exact (hv i).2⟩,
    fun L hL ht ↦ countable_expansions hz ?_ hL ht⟩
  simp_rw [hu]
  exact hl

end TopologyByExample.CoherentNormality.Punctures
