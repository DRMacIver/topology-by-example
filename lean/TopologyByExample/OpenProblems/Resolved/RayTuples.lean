/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodSets
import all TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import TopologyByExample.OpenProblems.Resolved.Invariance
import Mathlib.Tactic

/-!
# Subsets of a dense open ray

Let `j : [0, ∞) → X` be an embedding with dense open image. The subsets of the image with exactly
`n` elements form an open, dense and connected set of good points of the `n`-th symmetric product,
and they have small connected neighbourhoods (`isPiece_raySets`). There is no injective continuous
map from `ℝⁿ` through such a set if it contains the end `j 0` of the ray (`not_through_end`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {n : ℕ} {j : Ici (0 : ℝ) → X}

/-- The subsets of the ray with exactly `n` elements. -/
@[expose] public def raySets (n : ℕ) (j : Ici (0 : ℝ) → X) : Set (SymmetricProductSpace X n) :=
  {A | pts A ⊆ range j ∧ (pts A).ncard = n}

theorem exists_tuple_of_mem [T1Space X] [NeZero n] (hj : IsEmbedding j)
    {A : SymmetricProductSpace X n} (hA : A ∈ raySets n j) :
    ∃ v : Fin n → Ici (0 : ℝ), StrictMono v ∧ tuple (j ∘ v) = A := by
  classical
  have h1 : (j ⁻¹' pts A).Finite := (pts_finite A).preimage hj.injective.injOn
  have h2 : h1.toFinset.card = n := by
    have h3 := ncard_image_of_injective (j ⁻¹' pts A) hj.injective
    rw [image_preimage_eq_of_subset hA.1] at h3
    exact (ncard_eq_toFinset_card _ h1).symm.trans (h3.symm.trans hA.2)
  refine ⟨h1.toFinset.orderEmbOfFin h2, (h1.toFinset.orderEmbOfFin h2).strictMono,
    pts_injective ?_⟩
  rw [pts_tuple, range_comp, Finset.range_orderEmbOfFin, Finite.coe_toFinset,
    image_preimage_eq_of_subset hA.1]

theorem tuple_mem_raySets [T1Space X] [NeZero n] (hj : IsEmbedding j) {v : Fin n → Ici (0 : ℝ)}
    (hv : Function.Injective v) : tuple (j ∘ v) ∈ raySets n j :=
  ⟨range_comp_subset_range _ _, by
    rw [pts_tuple, ← Nat.card_coe_set_eq, Nat.card_range_of_injective (hj.injective.comp hv),
      Nat.card_fin]⟩

/-- Coordinates near a subset of the ray with `n` elements. -/
theorem exists_rayCoords [T2Space X] [NeZero n] (hj : IsEmbedding j) (ho : IsOpen (range j))
    {A : SymmetricProductSpace X n} (hA : A ∈ raySets n j)
    {𝒪 : Set (SymmetricProductSpace X n)} (hO : 𝒪 ∈ 𝓝 A) :
    ∃ N ∈ 𝓝 A, N ⊆ 𝒪 ∧ N ⊆ raySets n j ∧ IsPreconnected N ∧
      ∃ ψ : SymmetricProductSpace X n → (Fin n → ℝ), ContinuousOn ψ N ∧ InjOn ψ N ∧
        (∀ B ∈ N, ∀ i, 0 ≤ ψ B i) ∧ (j ⟨0, le_refl 0⟩ ∈ pts A → ∃ i, ψ A i = 0) := by
  have hjo : IsOpenEmbedding j := ⟨hj, ho⟩
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici 0).locallyPathConnectedSpace
  obtain ⟨v, hv, rfl⟩ := exists_tuple_of_mem hj hA
  obtain ⟨W, hW, hvW, hWd, hWO⟩ := exists_box (hj.injective.comp hv.injective) hO
  choose C hCW hCo hvC hCc using fun i ↦ locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (v i) (j ⁻¹' W i) (hj.continuous.continuousAt.preimage_mem_nhds
      ((hW i).mem_nhds (hvW i)))
  let U : Fin n → Set X := fun i ↦ j '' C i
  have hUo : ∀ i, IsOpen (U i) := fun i ↦ hjo.isOpenMap _ (hCo i)
  have hUW : ∀ i, U i ⊆ W i := fun i ↦ image_subset_iff.2 (hCW i)
  have hUd : ∀ i k, i ≠ k → Disjoint (U i) (U k) := fun i k h ↦
    (hWd i k h).mono (hUW i) (hUW k)
  have hvU : ∀ i, (j ∘ v) i ∈ U i := fun i ↦ ⟨v i, hvC i, rfl⟩
  obtain ⟨q, hq, hqU, hqr, hqt⟩ := exists_coords hUo hUd
  have hN : family U = tuple '' univ.pi U := by
    ext B
    constructor
    · intro hB
      exact ⟨fun i ↦ q i B, fun i _ ↦ hqU B hB i, pts_injective (hqr B hB).symm⟩
    · rintro ⟨u, hu, rfl⟩
      exact tuple_mem_family fun i ↦ hu i trivial
  have hray : ∀ u : Fin n → X, (∀ i, u i ∈ U i) → tuple u ∈ raySets n j := by
    intro u hu
    choose w hw hwu using hu
    obtain rfl : j ∘ w = u := funext hwu
    refine tuple_mem_raySets hj fun i k h ↦ ?_
    by_contra hik
    refine disjoint_left.1 (hUd i k hik) ⟨w i, hw i, rfl⟩ ?_
    rw [h]
    exact ⟨w k, hw k, rfl⟩
  -- the inverse of the embedding
  obtain ⟨l, hl⟩ : ∃ l : X → Ici (0 : ℝ), ∀ s, l (j s) = s :=
    ⟨Function.invFun j, Function.leftInverse_invFun hj.injective⟩
  have hlc : ContinuousOn l (range j) := by
    rintro _ ⟨s, rfl⟩
    refine ContinuousAt.continuousWithinAt ?_
    rw [ContinuousAt, ← hjo.map_nhds_eq, tendsto_map'_iff, hl]
    exact tendsto_id.congr fun s ↦ (hl s).symm
  have hUj : ∀ i, U i ⊆ range j := fun i ↦ image_subset_range _ _
  refine ⟨family U, (isOpen_family' hUo).mem_nhds (tuple_mem_family hvU), ?_, ?_, ?_,
    fun B i ↦ (l (q i B) : ℝ), ?_, ?_, fun B _ i ↦ (l (q i B)).property, ?_⟩
  · rw [hN]
    rintro _ ⟨u, hu, rfl⟩
    exact hWO u fun i ↦ hUW i (hu i trivial)
  · rw [hN]
    rintro _ ⟨u, hu, rfl⟩
    exact hray u fun i ↦ hu i trivial
  · rw [hN]
    exact (isPreconnected_univ_pi fun i ↦ (hCc i).isPreconnected.image _
      hj.continuous.continuousOn).image _ continuous_tuple.continuousOn
  · refine continuousOn_pi.2 fun i ↦ continuous_subtypeVal.comp_continuousOn
      (hlc.comp (hq i) fun B hB ↦ hUj i (hqU B hB i))
  · intro B hB B' hB' h
    refine pts_injective ?_
    rw [hqr B hB, hqr B' hB']
    congr 1
    funext i
    have h1 : l (q i B) = l (q i B') := Subtype.ext (congrFun h i)
    obtain ⟨s, hs⟩ := hUj i (hqU B hB i)
    obtain ⟨s', hs'⟩ := hUj i (hqU B' hB' i)
    rw [← hs, ← hs', hl, hl] at h1
    rw [← hs, ← hs', h1]
  · rintro ⟨i, hi⟩
    refine ⟨i, ?_⟩
    dsimp only
    rw [hqt _ hvU i, hi, hl]

/-- The subsets of the ray with exactly `n` elements form a piece. -/
public theorem isPiece_raySets [T2Space X] [NeZero n] (hj : IsEmbedding j) (ho : IsOpen (range j))
    (hjd : Dense (range j)) : IsPiece n (raySets n j) where
  isOpen := isOpen_iff_mem_nhds.2 fun A hA ↦ by
    obtain ⟨N, hN, -, hNr, -⟩ := exists_rayCoords hj ho hA univ_mem
    exact mem_of_superset hN hNr
  dense := by
    have hjo : IsOpenEmbedding j := ⟨hj, ho⟩
    refine dense_iff_inter_open.2 fun 𝒪 hO ⟨A, hA⟩ ↦ ?_
    obtain ⟨t, rfl⟩ := surjective_tuple A
    obtain ⟨W, hW, hWO⟩ := isOpen_pi_iff'.1 (hO.preimage (continuous_tuple (X := X) (n := n))) t hA
    obtain ⟨v, hv, hvW⟩ := exists_injective_mem (W := fun i ↦ j ⁻¹' W i) fun i ↦ by
      obtain ⟨_, hs, s, rfl⟩ := hjd.inter_open_nonempty _ (hW i).1 ⟨_, (hW i).2⟩
      have : (𝓝[≠] s).NeBot := by
        have : Nontrivial (Ici (0 : ℝ)) :=
          ⟨⟨0, le_refl 0⟩, ⟨1, zero_le_one⟩, fun h ↦ zero_ne_one (congrArg Subtype.val h)⟩
        have : ConnectedSpace (Ici (0 : ℝ)) := Subtype.connectedSpace isConnected_Ici
        infer_instance
      exact infinite_of_mem_nhds s (((hW i).1.preimage hj.continuous).mem_nhds hs)
    exact ⟨tuple (j ∘ v), hWO fun i _ ↦ hvW i, tuple_mem_raySets hj hv⟩
  preconnected := by
    let P : Set (Fin n → ℝ) := {v | (∀ i, 0 ≤ v i) ∧ StrictMono v}
    have hP : Convex ℝ P := by
      intro v hv w hw a b ha hb hab
      refine ⟨fun i ↦ ?_, fun i k hik ↦ ?_⟩
      · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        exact add_nonneg (mul_nonneg ha (hv.1 i)) (mul_nonneg hb (hw.1 i))
      · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        rcases ha.eq_or_lt with rfl | ha'
        · rw [zero_add] at hab
          simpa [hab] using hw.2 hik
        · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left (hv.2 hik) ha')
            (mul_le_mul_of_nonneg_left (hw.2 hik).le hb)
    let f : (Fin n → ℝ) → SymmetricProductSpace X n := fun v ↦
      tuple fun i ↦ j ⟨max (v i) 0, le_max_right _ _⟩
    have hf : Continuous f := continuous_tuple.comp (continuous_pi fun i ↦
      hj.continuous.comp (((continuous_apply i).max continuous_const).subtype_mk _))
    have h1 : raySets n j = f '' P := by
      ext A
      constructor
      · intro hA
        obtain ⟨v, hv, rfl⟩ := exists_tuple_of_mem hj hA
        refine ⟨fun i ↦ v i, ⟨fun i ↦ (v i).property, fun i k h ↦ hv h⟩, ?_⟩
        refine congrArg tuple (funext fun i ↦ congrArg j (Subtype.ext ?_))
        exact max_eq_left (v i).property
      · rintro ⟨v, hv, rfl⟩
        refine tuple_mem_raySets hj (v := fun i ↦ ⟨max (v i) 0, le_max_right _ _⟩) fun i k h ↦ ?_
        have h2 : max (v i) 0 = max (v k) 0 := congrArg Subtype.val h
        rw [max_eq_left (hv.1 i), max_eq_left (hv.1 k)] at h2
        exact hv.2.injective h2
    rw [h1]
    exact hP.isPreconnected.image _ hf.continuousOn
  good := fun A hA ↦ by
    obtain ⟨N, hN, -, -, -, ψ, h1, h2, -⟩ := exists_rayCoords hj ho hA univ_mem
    exact ⟨N, hN, ψ, h1, h2⟩
  small := fun A hA 𝒪 hO ↦ by
    obtain ⟨N, hN, hNO, -, hNc, -⟩ := exists_rayCoords hj ho hA hO
    exact ⟨N, hN, hNc, hNO⟩

/-- No injective continuous image of `ℝⁿ` passes through a set which contains the end of the
ray. -/
public theorem not_through_end [T2Space X] [NeZero n] (hj : IsEmbedding j) (ho : IsOpen (range j))
    {A : SymmetricProductSpace X n} (hA : A ∈ raySets n j) (h0 : j ⟨0, le_refl 0⟩ ∈ pts A)
    {g : (Fin n → ℝ) → SymmetricProductSpace X n} (hg : Continuous g)
    (hi : Function.Injective g) : g 0 ≠ A := by
  classical
  intro hgA
  obtain ⟨N, hN, -, -, -, ψ, h1, h2, h3, h4⟩ := exists_rayCoords hj ho hA univ_mem
  obtain ⟨i, hi0⟩ := h4 h0
  obtain ⟨g', hg', hi', h5, h6⟩ := exists_shrink hg hi 0 (hgA ▸ hN)
  have h7 : ∀ v, g' v ∈ N := fun v ↦ (h6 (mem_range_self v)).2
  have h8 : IsOpen (range (ψ ∘ g')) := (Invariance.isOpenMap_of_injective
    (h1.comp_continuous hg' h7) fun v w h ↦ hi' (h2 (h7 v) (h7 w) h)).isOpen_range
  have h9 : Continuous fun t : ℝ ↦ Function.update (ψ A) i t :=
    continuous_const.update i continuous_id
  have h10 : (fun t : ℝ ↦ Function.update (ψ A) i t) ⁻¹' range (ψ ∘ g') ∈ 𝓝 0 :=
    (h8.preimage h9).mem_nhds ⟨0, by
      dsimp only
      rw [Function.comp_apply, h5, hgA, ← hi0, Function.update_eq_self]⟩
  obtain ⟨ε, hε, h11⟩ := Metric.mem_nhds_iff.1 h10
  obtain ⟨v, hv⟩ := h11 (show -(ε / 2) ∈ Metric.ball (0 : ℝ) ε by
    rw [mem_ball_zero_iff, norm_neg, Real.norm_of_nonneg (by positivity)]
    linarith)
  have h12 := h3 _ (h7 v) i
  have h13 := congrFun hv i
  dsimp only at h13
  rw [Function.comp_apply, Function.update_self] at h13
  linarith

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
