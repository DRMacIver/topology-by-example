/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BookCenters
import TopologyByExample.OpenProblems.Resolved.Selections
import Mathlib.Tactic

/-!
# Books in symmetric products of spaces which need not be locally connected

The pages of a book in a symmetric product of an arcwise connected compact metrizable space `Z`
without simple closed curves lie in the symmetric product of a dendrite in `Z`. So the centre of an
`(m+1)`-dimensional book in `F_{m+1}(Z)` contains the vertex of a simple triod of `Z`
(`not_isBookCenter_symmetricProduct`), if `F_{m+1}(ℝ)` embeds in `ℝᵐ⁺¹`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {K Z : Type} [TopologicalSpace K] [TopologicalSpace Z] {m n : ℕ}

/-- The union of three finite sets and a point. -/
def joint [T1Space Z] (f : Fin 3 → SymmetricProductSpace Z n) (y : Z) :
    SymmetricProductSpace Z (3 * n + 1) :=
  ofSet (insert y (⋃ i, pts (f i))) ((finite_iUnion fun i ↦ pts_finite (f i)).insert y)
    (insert_nonempty _ _) (by
      refine (ncard_insert_le _ _).trans (Nat.add_le_add_right ?_ 1)
      have h1 : (⋃ i, pts (f i)) = pts (f 0) ∪ pts (f 1) ∪ pts (f 2) := by
        ext x
        simp only [mem_iUnion, mem_union, Fin.exists_fin_succ, Fin.succ_zero_eq_one,
          Fin.succ_one_eq_two, IsEmpty.exists_iff, or_false, or_assoc]
      rw [h1]
      have h2 := ncard_union_le (pts (f 0) ∪ pts (f 1)) (pts (f 2))
      have h3 := ncard_union_le (pts (f 0)) (pts (f 1))
      have := pts_ncard (f 0)
      have := pts_ncard (f 1)
      have := pts_ncard (f 2)
      omega)

theorem continuous_joint [T1Space Z] {f : K → Fin 3 → SymmetricProductSpace Z n} {y : K → Z}
    (hf : ∀ i, Continuous fun k ↦ f k i) (hy : Continuous y) :
    Continuous fun k ↦ joint (f k) (y k) := by
  refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
  · have h1 : {k | pts (joint (f k) (y k)) ⊆ U} = y ⁻¹' U ∩ ⋂ i, {k | pts (f k i) ⊆ U} := by
      ext k
      change insert _ _ ⊆ U ↔ _
      simp only [insert_subset_iff, iUnion_subset_iff, mem_inter_iff, mem_preimage, mem_iInter,
        mem_ofPred_eq]
    rw [h1]
    exact (hU.preimage hy).inter
      (isOpen_iInter_of_finite fun i ↦ (isOpen_subset hU).preimage (hf i))
  · have h1 : {k | (pts (joint (f k) (y k)) ∩ U).Nonempty} =
        y ⁻¹' U ∪ ⋃ i, {k | (pts (f k i) ∩ U).Nonempty} := by
      ext k
      change (insert _ _ ∩ U).Nonempty ↔ _
      simp only [mem_union, mem_preimage, mem_iUnion, mem_ofPred_eq]
      constructor
      · rintro ⟨x, rfl | hx, hxU⟩
        · exact Or.inl hxU
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact Or.inr ⟨i, x, hi, hxU⟩
      · rintro (h | ⟨i, x, hi, hxU⟩)
        · exact ⟨_, mem_insert _ _, h⟩
        · exact ⟨x, mem_insert_of_mem _ (mem_iUnion.2 ⟨i, hi⟩), hxU⟩
    rw [h1]
    exact (hU.preimage hy).union (isOpen_iUnion fun i ↦ (isOpen_meets hU).preimage (hf i))

/-- The union of the sets of a continuous family over a compact space is closed. -/
theorem isClosed_iUnion_pts [T2Space Z] [CompactSpace K] {c : K → SymmetricProductSpace Z n}
    (hc : Continuous c) : IsClosed (⋃ k, pts (c k)) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
  have h1 : ∀ k, ∃ U V : Set Z, IsOpen U ∧ IsOpen V ∧ pts (c k) ⊆ U ∧ y ∈ V ∧ Disjoint U V := by
    intro k
    obtain ⟨U, V, hU, hV, h2, h3, h4⟩ := SeparatedNhds.of_isCompact_isCompact
      (pts_finite (c k)).isCompact (isCompact_singleton (x := y))
      (disjoint_singleton_right.2 fun h ↦ hy (mem_iUnion.2 ⟨k, h⟩))
    exact ⟨U, V, hU, hV, h2, h3 rfl, h4⟩
  choose U V hU hV hcU hyV hd using h1
  obtain ⟨T, hT⟩ := isCompact_univ.elim_nhds_subcover (fun k ↦ {k' | pts (c k') ⊆ U k})
    fun k _ ↦ ((isOpen_subset (hU k)).preimage hc).mem_nhds (hcU k)
  refine mem_of_superset ((Filter.biInter_finset_mem T).2 fun k _ ↦ (hV k).mem_nhds (hyV k)) ?_
  intro z hz hz'
  obtain ⟨k', hk'⟩ := mem_iUnion.1 hz'
  obtain ⟨k, hk, hkk⟩ := mem_iUnion₂.1 (hT.2 (mem_univ k'))
  exact disjoint_left.1 (hd k) (hkk hk') (mem_iInter₂.1 hz k hk)

/-- Finite sets in a subspace. -/
theorem exists_restrict [T2Space Z] (D : Set Z) [Nonempty D] :
    ∃ ρ : SymmetricProductSpace Z n → SymmetricProductSpace D n,
      ContinuousOn ρ {B | pts B ⊆ D} ∧
        ∀ B, pts B ⊆ D → pts (ρ B) = Subtype.val ⁻¹' pts B := by
  classical
  have hfin : ∀ B : SymmetricProductSpace Z n, (Subtype.val ⁻¹' pts B : Set D).Finite := fun B ↦
    (pts_finite B).preimage Subtype.val_injective.injOn
  have hcard : ∀ B : SymmetricProductSpace Z n, (Subtype.val ⁻¹' pts B : Set D).ncard ≤ n := by
    intro B
    refine le_trans ?_ (pts_ncard B)
    rw [← ncard_image_of_injective _ (Subtype.val_injective (p := (· ∈ D)))]
    exact ncard_le_ncard (image_preimage_subset _ _) (pts_finite B)
  have h0 : ∀ B : SymmetricProductSpace Z n, pts B ⊆ D →
      (Subtype.val ⁻¹' pts B : Set D).Nonempty := fun B hB ↦
    let ⟨x, hx⟩ := pts_nonempty B
    ⟨⟨x, hB hx⟩, hx⟩
  by_cases hne : Nonempty (SymmetricProductSpace D n)
  · let ρ : SymmetricProductSpace Z n → SymmetricProductSpace D n := fun B ↦
      if h : pts B ⊆ D then ofSet _ (hfin B) (h0 B h) (hcard B) else hne.some
    have hρ : ∀ B, pts B ⊆ D → pts (ρ B) = Subtype.val ⁻¹' pts B := fun B hB ↦ by
      simp only [ρ, dite_eq_left hB, pts_ofSet]
    refine ⟨ρ, ?_, hρ⟩
    rw [continuousOn_iff_continuous_domRestrict]
    refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
    · obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
      convert (isOpen_subset (n := n) hO).preimage
        (continuous_subtypeVal (p := fun B : SymmetricProductSpace Z n ↦ pts B ⊆ D)) using 1
      ext B
      change pts (ρ B.val) ⊆ _ ↔ pts B.val ⊆ O
      rw [hρ _ B.property]
      exact ⟨fun h x hx ↦ h (show (⟨x, B.property hx⟩ : D) ∈ Subtype.val ⁻¹' pts B.val from hx),
        fun h x hx ↦ h hx⟩
    · obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
      convert (isOpen_meets (n := n) hO).preimage
        (continuous_subtypeVal (p := fun B : SymmetricProductSpace Z n ↦ pts B ⊆ D)) using 1
      ext B
      change (pts (ρ B.val) ∩ _).Nonempty ↔ (pts B.val ∩ O).Nonempty
      rw [hρ _ B.property]
      exact ⟨fun ⟨x, hx, hxO⟩ ↦ ⟨x, hx, hxO⟩,
        fun ⟨x, hx, hxO⟩ ↦ ⟨⟨x, B.property hx⟩, hx, hxO⟩⟩
  · have h1 : ∀ B : SymmetricProductSpace Z n, ¬ pts B ⊆ D := fun B hB ↦
      hne ⟨ofSet _ (hfin B) (h0 B hB) (hcard B)⟩
    by_cases hZ : Nonempty (SymmetricProductSpace Z n)
    · obtain ⟨B⟩ := hZ
      have hn : 1 ≤ n := ((ncard_pos (pts_finite B)).2 (pts_nonempty B)).trans_le (pts_ncard B)
      obtain ⟨d⟩ := (inferInstance : Nonempty D)
      exact absurd ⟨ofSet {d} (finite_singleton d) (singleton_nonempty d)
        (by rwa [ncard_singleton])⟩ hne
    · exact ⟨fun B ↦ (hZ ⟨B⟩).elim, fun B _ ↦ (hZ ⟨B⟩).elim, fun B ↦ (hZ ⟨B⟩).elim⟩

/-- In the symmetric product of an arcwise connected compact metrizable space without simple closed
curves the centres of books contain vertices of simple triods. -/
public theorem not_isBookCenter_symmetricProduct (hR : LineEmbeds m) [CompactSpace Z]
    [MetrizableSpace Z] [PathConnectedSpace Z] (hZ : NoSimpleClosedCurve Z)
    {A : SymmetricProductSpace Z (m + 1)} (hA : ∀ a ∈ pts A, ¬ IsVertex a) :
    ¬ IsBookCenter m univ A := by
  rintro ⟨β, hβ, -⟩
  let := metrizableSpaceMetric Z
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.1
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, le_rfl, zero_le_one⟩)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  -- a family of finite sets which contains the pages
  let q : (Fin (m + 1) → I) → Fin (m + 1) → ℝ := fun x i ↦ 2 * (x i : ℝ) - 1
  have hq : Continuous q := by fun_prop
  let x₀ : Fin (m + 1) → I := fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩
  have hq0 : q x₀ = 0 := by
    funext i
    simp [q, x₀]
  have hqs : ∀ z : Fin (m + 1) → ℝ, ‖z‖ ≤ 1 → ∃ x, q x = z := fun z hz ↦ by
    have h1 : ∀ i, |z i| ≤ 1 := fun i ↦ (norm_le_pi_norm z i).trans hz
    refine ⟨fun i ↦ ⟨(z i + 1) / 2, by linarith [(abs_le.1 (h1 i)).1],
      by linarith [(abs_le.1 (h1 i)).2]⟩, funext fun i ↦ ?_⟩
    simp only [q]
    ring
  obtain ⟨y, hy⟩ := exists_range_eq (pts_finite A) (pts_nonempty A) (pts_ncard A)
  obtain ⟨α, hα⟩ := PathConnectedSpace.exists_path_through_family y
  let c : (Fin (m + 1) → I) → SymmetricProductSpace Z (3 * (m + 1) + 1) := fun x ↦
    joint (fun i ↦ β i (q x)) (α (x 0))
  have hc : Continuous c := continuous_joint (fun i ↦ (hβ.continuous i).comp hq)
    (α.continuous.comp (continuous_apply 0))
  let D : Set Z := ⋃ x, pts (c x)
  have hβD : ∀ i x, pts (β i (q x)) ⊆ D := fun i x z hz ↦
    mem_iUnion.2 ⟨x, mem_insert_of_mem _ (mem_iUnion.2 ⟨i, hz⟩)⟩
  have hαD : ∀ t, α t ∈ D := fun t ↦ mem_iUnion.2 ⟨fun _ ↦ t, mem_insert _ _⟩
  have hAD : pts A ⊆ D := by
    have h1 := hβD 0 x₀
    rwa [hq0, hβ.zero] at h1
  -- the union is a dendrite
  have : CompactSpace D := isCompact_iff_compactSpace.1 (isClosed_iUnion_pts hc).isCompact
  have : LocallyPathConnectedSpace D := locallyPathConnectedSpace_union hc rfl
  have hjα : ∀ s t, JoinedIn D (α s) (α t) := fun s t ↦
    ((isPathConnected_range α.continuous).joinedIn _ (mem_range_self s) _
      (mem_range_self t)).mono (range_subset_iff.2 hαD)
  have hj : ∀ z ∈ D, JoinedIn D z (α 0) := by
    intro z hz
    obtain ⟨x, hx⟩ := mem_iUnion.1 hz
    obtain ⟨γ⟩ := PathConnectedSpace.joined x x₀
    obtain ⟨s, hs, hs0, hsm⟩ := exists_selection (hc.comp γ.continuous) (x := z) (by
      rw [Function.comp_apply, γ.source]
      exact hx)
    have h1 : JoinedIn D z (s 1) := ⟨⟨⟨s, hs⟩, hs0, rfl⟩, fun t ↦ mem_iUnion.2 ⟨γ t, hsm t⟩⟩
    refine h1.trans ?_
    have h2 := hsm 1
    rw [Function.comp_apply, γ.target] at h2
    rcases h2 with h2 | h2
    · rw [h2]
      exact hjα _ _
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h2
      dsimp only at hi
      rw [hq0, hβ.zero, ← hy] at hi
      obtain ⟨k, hk⟩ := hi
      obtain ⟨t, ht⟩ := hα k
      rw [← hk, ← ht]
      exact hjα _ _
  have : PathConnectedSpace D := isPathConnected_iff_pathConnectedSpace.1
    ⟨α 0, hαD 0, fun {z} hz ↦ (hj z hz).symm⟩
  have hD : DendriteSpace D := ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    fun f hf ↦ hZ ⟨fun z ↦ (f z).val, continuous_subtypeVal.comp f.continuous⟩
      (Subtype.val_injective.comp hf)⟩
  -- the book in the symmetric product of the dendrite
  obtain ⟨ρ, hρ, hρp⟩ := exists_restrict (n := m + 1) D
  have h1 : IsBookCenter m {B : SymmetricProductSpace Z (m + 1) | pts B ⊆ D} A := by
    refine hβ.isBookCenter fun i ↦ ?_
    filter_upwards [Metric.ball_mem_nhds (0 : Fin (m + 1) → ℝ) one_pos] with z hz _
    obtain ⟨x, rfl⟩ := hqs z (mem_ball_zero_iff.1 hz).le
    exact hβD i x
  refine not_isBookCenter_dendrite hR hD (A := ρ A) (fun a ha ↦ ?_)
    ((h1.map hρ fun B hB B' hB' h ↦ ?_).mono (subset_univ _))
  · rw [hρp A hAD] at ha
    rintro ⟨p, hp, hpi, hp0, hpp⟩
    exact hA a ha ⟨fun i t ↦ (p i t).val, fun i ↦ continuous_subtypeVal.comp (hp i),
      fun i ↦ Subtype.val_injective.comp (hpi i), fun i ↦ congrArg Subtype.val (hp0 i),
      fun i j s t h ↦ hpp i j s t (Subtype.ext h)⟩
  · have h2 := congrArg pts h
    rw [hρp B hB, hρp B' hB'] at h2
    have h3 := congrArg (image Subtype.val) h2
    rw [Subtype.image_preimage_coe, Subtype.image_preimage_coe, inter_eq_right.2 hB,
      inter_eq_right.2 hB'] at h3
    exact pts_injective h3

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
