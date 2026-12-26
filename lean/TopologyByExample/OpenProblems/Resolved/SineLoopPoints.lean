/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopCentres
public import TopologyByExample.OpenProblems.Resolved.SineLoopLocal
import all TopologyByExample.OpenProblems.Resolved.EndReplacement
import TopologyByExample.OpenProblems.Resolved.EndReplacement
import TopologyByExample.OpenProblems.Resolved.FourCells
import TopologyByExample.OpenProblems.Resolved.Invariance
import all TopologyByExample.OpenProblems.Resolved.Invariance
import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# The one-point sets of a continuum with the hyperspace of the sine loop

Let `Y` be a continuum whose hyperspace of subcontinua is homeomorphic to that of the sine loop.
We show that the homeomorphism carries the one-point subsets of `Y` to one-point subsets of the sine
loop. Consequently `Y` is homeomorphic to a subcontinuum of the sine loop.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

variable {Y : Type} [TopologicalSpace Y]

/-- If an open set is contained in an arc, then its points are not centres of two-cells in the
hyperspace of subcontinua. -/
theorem not_centre [CompactSpace Y] [T2Space Y] {γ : I → Y} (hγ : Continuous γ)
    (hγi : Function.Injective γ) {O : Set Y} (hO : IsOpen O) (hOγ : O ⊆ range γ) {y : Y}
    (hy : y ∈ O) {g : (Fin 2 → ℝ) → SubcontinuumHyperspace Y} (hg : Continuous g)
    (hgi : Function.Injective g) : g 0 ≠ sing y := by
  intro h0
  obtain ⟨g', hg', hgi', h0', h1⟩ := SymmetricProducts.exists_shrink hg hgi 0
    (N := {L | L.val.val ⊆ O}) (((isOpen_subset hO).preimage continuous_subtypeVal).mem_nhds
      (by rw [h0]; exact singleton_subset_iff.2 hy))
  have h2 : ∀ x, (g' x).val.val ⊆ O := fun x ↦ (h1 (mem_range_self x)).2
  have he : IsClosedEmbedding γ := hγ.isClosedEmbedding hγi
  obtain ⟨μ, hμ⟩ := ContinuousMap.exists_extension' he
    (⟨fun t ↦ (t : ℝ), continuous_subtypeVal⟩ : C(I, ℝ))
  have hμγ : ∀ t, μ (γ t) = t := fun t ↦ congrFun hμ t
  obtain ⟨m, hm, hm'⟩ := EndReplacement.exists_min (g := μ) μ.continuous
  obtain ⟨M, hM, hM'⟩ := EndReplacement.exists_min (g := fun y ↦ -μ y) (by fun_prop)
  let φ : (Fin 2 → ℝ) → (Fin 2 → ℝ) := fun x ↦ plane' (m (g' x).val, -M (g' x).val)
  have hv : Continuous fun x ↦ (g' x).val := continuous_subtypeVal.comp hg'
  have hφ : Continuous φ := continuous_plane'.comp
    ((hm.comp hv).prodMk (hM.comp hv).neg)
  have hdet : ∀ x z, z ∈ (g' x).val.val ↔
      ∃ t : I, γ t = z ∧ (t : ℝ) ∈ Icc (m (g' x).val) (-M (g' x).val) := by
    intro x z
    constructor
    · intro hz
      obtain ⟨t, rfl⟩ := hOγ (h2 x hz)
      have h3 := (hm' (g' x).val).2 _ hz
      have h4 := (hM' (g' x).val).2 _ hz
      rw [hμγ] at h3
      simp only [hμγ] at h4
      exact ⟨t, rfl, h3, by linarith⟩
    · rintro ⟨t, rfl, ht⟩
      obtain ⟨a, ha, ha'⟩ := (hm' (g' x).val).1
      obtain ⟨b, hb, hb'⟩ := (hM' (g' x).val).1
      have h3 : (t : ℝ) ∈ μ '' (g' x).val.val :=
        ((g' x).property.isPreconnected.image μ μ.continuous.continuousOn).ordConnected.out
          (mem_image_of_mem _ ha) (mem_image_of_mem _ hb) ⟨ha' ▸ ht.1, by linarith [ht.2]⟩
      obtain ⟨z, hz, hzt⟩ := h3
      obtain ⟨t', rfl⟩ := hOγ (h2 x hz)
      rw [hμγ] at hzt
      rwa [← Subtype.ext hzt]
  have hφi : Function.Injective φ := by
    intro x x' h
    have h3 := plane'_injective h
    simp only [Prod.mk.injEq] at h3
    refine hgi' (ext_val (Set.ext fun z ↦ ?_))
    rw [hdet, hdet, h3.1, h3.2]
  have hle : ∀ x, φ x 0 ≤ φ x 1 := by
    intro x
    obtain ⟨a, ha, ha'⟩ := (hm' (g' x).val).1
    have h4 := (hM' (g' x).val).2 _ ha
    change m (g' x).val ≤ -M (g' x).val
    linarith
  have heq : φ 0 0 = φ 0 1 := by
    obtain ⟨a, ha, ha'⟩ := (hm' (g' 0).val).1
    obtain ⟨b, hb, hb'⟩ := (hM' (g' 0).val).1
    rw [h0', h0] at ha hb
    change m (g' 0).val = -M (g' 0).val
    rw [← ha', ← hb', show a = y from ha, show b = y from hb, neg_neg]
  have h3 : IsOpen (range φ) := (Invariance.isOpenMap_of_injective hφ hφi).isOpen_range
  have h4 : Continuous fun t : ℝ ↦ Function.update (φ 0) 1 (φ 0 1 + t) :=
    continuous_const.update _ (by fun_prop)
  have h5 : (fun t : ℝ ↦ Function.update (φ 0) 1 (φ 0 1 + t)) ⁻¹' range φ ∈ 𝓝 0 := by
    refine (h3.preimage h4).mem_nhds ⟨0, ?_⟩
    dsimp only
    rw [add_zero, Function.update_eq_self]
  obtain ⟨ε, hε, h6⟩ := Metric.mem_nhds_iff.1 h5
  obtain ⟨x, hx⟩ := h6 (show -(ε / 2) ∈ Metric.ball (0 : ℝ) ε by
    rw [mem_ball_zero_iff, norm_neg, Real.norm_of_nonneg (by positivity)]
    linarith)
  have h7 := hle x
  rw [hx] at h7
  dsimp only at h7
  rw [Function.update_self, Function.update_of_ne (by decide), heq] at h7
  linarith

theorem isOpen_nontrivial : IsOpen {K : SubcontinuumHyperspace Loop | K.val.val.Nontrivial} := by
  have h1 : {K : SubcontinuumHyperspace Loop | K.val.val.Nontrivial} =
      (range (sing (Y := Loop)))ᶜ := by
    ext K
    constructor
    · rintro h ⟨x, rfl⟩
      exact not_nontrivial_singleton h
    · intro h
      by_contra hn
      obtain ⟨x, hx⟩ := K.property.nonempty
      exact h ⟨x, ext_val ((not_nontrivial_iff.1 hn).eq_singleton_of_mem hx).symm⟩
  rw [h1]
  exact (isCompact_range continuous_sing).isClosed.isOpen_compl

variable [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y] [Nontrivial Y]
  (h : SubcontinuumHyperspace Loop ≃ₜ SubcontinuumHyperspace Y)

omit [CompactSpace Y] in
theorem not_isOpen_point (y : Y) : ¬ IsOpen {y} := fun ho ↦ by
  rcases isClopen_iff.1 (⟨isClosed_singleton, ho⟩ : IsClopen {y}) with h1 | h1
  · exact (singleton_nonempty y).ne_empty h1
  · obtain ⟨z, hz⟩ := exists_ne y
    exact hz (h1 ▸ mem_univ z : z ∈ ({y} : Set Y))

/-- The points of `Y` correspond to points and to parts of the bar. -/
theorem subset_bar_or (y : Y) (hn : (h.symm (sing y)).val.val.Nontrivial) :
    ∀ x ∈ (h.symm (sing y)).val.val, At 1 x := by
  by_contra hc
  have hbar : IsClosed {x : Loop | At 1 x} :=
    isClosed_at.preimage (f := fun x : Loop ↦ ((1 : ℝ), x)) (by fun_prop)
  let 𝒲 : Set (SubcontinuumHyperspace Loop) :=
    {K | K.val.val.Nontrivial} ∩ {K | (K.val.val ∩ {x | At 1 x}ᶜ).Nonempty}
  have h𝒲 : IsOpen 𝒲 := isOpen_nontrivial.inter
    ((isOpen_meets hbar.isOpen_compl).preimage continuous_subtypeVal)
  have h𝒲' : ∀ K ∈ 𝒲, ¬ ∀ x ∈ K.val.val, At 1 x := fun K hK h1 ↦ by
    obtain ⟨x, hx, hx1⟩ := hK.2
    exact hx1 (h1 x hx)
  let V : Set Y := {y | h.symm (sing y) ∈ 𝒲}
  have hV : IsOpen V := h𝒲.preimage (h.symm.continuous.comp continuous_sing)
  have hyV : y ∈ V := by
    push Not at hc
    obtain ⟨x, hx, hx1⟩ := hc
    exact ⟨hn, x, hx, hx1⟩
  have hloc : ∀ z ∈ V, ImKleinen z := by
    intro z hz
    refine imKleinen_of_sing ?_
    have h1 := (imKleinen_loop (h𝒲' _ hz)).map h
    rwa [h.apply_symm_apply] at h1
  rcases arc_or_four ⟨y, hyV⟩ not_isOpen_point (fun z hz N hN ↦
    exists_pathConnected hV hloc hz hN) with ⟨γ, hγ, hγi, O, hOV, hO, ⟨w, hw⟩, hOγ⟩ | ⟨f, hf, hfi⟩
  · obtain ⟨z, hz, hzu⟩ : ∃ z ∈ O, (h.symm (sing z)).val.val ≠ univ := by
      by_contra! hn
      refine not_isOpen_point w ?_
      convert! hO using 1
      refine subset_antisymm (singleton_subset_iff.2 hw) fun z hz ↦ ?_
      exact sing_injective (h.symm.injective (ext_val ((hn z hz).trans (hn w hw).symm)))
    obtain ⟨f, hf, hfi, hf0⟩ := isCentre (hOV hz).1 (h𝒲' _ (hOV hz)) hzu
    exact not_centre hγ hγi hO hOγ hz (h.continuous.comp hf) (h.injective.comp hfi)
      (by rw [Function.comp_apply, hf0, h.apply_symm_apply])
  · exact not_injective_four (h.symm.continuous.comp hf) (h.symm.injective.comp hfi)

omit [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y] [Nontrivial Y] in
theorem nhds_sing [T2Space Y] {𝒰 : Set (SubcontinuumHyperspace Y)} {y : Y} (h𝒰 : 𝒰 ∈ 𝓝 (sing y)) :
    ∃ O, IsOpen O ∧ y ∈ O ∧ ∀ L : SubcontinuumHyperspace Y, L.val.val ⊆ O → L ∈ 𝒰 := by
  obtain ⟨t, ht, h1⟩ := (mem_nhds_induced Subtype.val (sing y) 𝒰).1 h𝒰
  obtain ⟨s, hst, hs, hys⟩ := mem_nhds_iff.1 ht
  suffices ∃ O, IsOpen O ∧ y ∈ O ∧ ∀ L : VietorisHyperspace Y, L.val ⊆ O → L ∈ s by
    obtain ⟨O, hO, hyO, h2⟩ := this
    exact ⟨O, hO, hyO, fun L hL ↦ h1 (hst (h2 L.val hL))⟩
  clear hst h1 ht
  induction hs with
  | basic s hs =>
    rcases hs with ⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩
    · exact ⟨U, hU, hys rfl, fun L hL ↦ hL⟩
    · obtain ⟨_, rfl, hyU⟩ := hys
      refine ⟨U, hU, hyU, fun L hL ↦ ?_⟩
      obtain ⟨z, hz⟩ := L.property.2
      exact ⟨z, hz, hL hz⟩
  | univ => exact ⟨univ, isOpen_univ, mem_univ y, fun _ _ ↦ mem_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨O, hO, hyO, h1⟩ := hs hys.1
    obtain ⟨O', hO', hyO', h2⟩ := ht hys.2
    exact ⟨O ∩ O', hO.inter hO', ⟨hyO, hyO'⟩, fun L hL ↦
      ⟨h1 L (hL.trans inter_subset_left), h2 L (hL.trans inter_subset_right)⟩⟩
  | sUnion S _ hS =>
    obtain ⟨s, hs, hys⟩ := hys
    obtain ⟨O, hO, hyO, h1⟩ := hS s hs hys
    exact ⟨O, hO, hyO, fun L hL ↦ ⟨s, hs, h1 L hL⟩⟩

/-- The points of `Y` correspond to points and to the bar. -/
theorem eq_bar (y : Y) (hn : (h.symm (sing y)).val.val.Nontrivial) :
    h.symm (sing y) = cSeg (-1, 1) := by
  have hb := subset_bar_or h y hn
  rcases cases_hyper (h.symm (sing y)) with ⟨p, hp, hK⟩ | ⟨p, h4, h5, h6, hK⟩ |
    ⟨p, hp, h4, h5, hK⟩ | ⟨p, h4, h5, h6, hK⟩ | hK
  · by_contra hne
    have h1 : p ≠ (-1, 1) := fun h1 ↦ hne (hK.trans (h1 ▸ rfl))
    have h2 : p.1 < p.2 := by
      refine hp.2.1.lt_of_ne fun h2 ↦ ?_
      rw [hK, cSeg_val hp, ← h2] at hn
      obtain ⟨x, hx, z, hz, hxz⟩ := hn
      exact hxz (eq_of_height hx.1 hz.1 ((le_antisymm hx.2.2 hx.2.1).trans
        (le_antisymm hz.2.1 hz.2.2)))
    obtain ⟨𝒩, h𝒩, h𝒩n, h3⟩ := bar_limit hp h2 h1
    rw [← hK] at h𝒩 h3
    obtain ⟨O, hO, hyO, h4⟩ := nhds_sing (h.symm.continuous.continuousAt.preimage_mem_nhds h𝒩)
    have h5 : h ⁻¹' {L | L.val.val ⊆ O} ∈ 𝓝 (h.symm (sing y)) := by
      refine h.continuous.continuousAt.preimage_mem_nhds ?_
      rw [h.apply_symm_apply]
      exact ((isOpen_subset hO).preimage continuous_subtypeVal).mem_nhds
        (singleton_subset_iff.2 hyO)
    obtain ⟨E, hE, h6⟩ := h3 _ h5
    obtain ⟨z, hz⟩ := (h E).property.nonempty
    have h7 := (isConnected_between (K := sing z) (D := h E) (singleton_subset_iff.2 hz)).image
      h.symm h.symm.continuous.continuousOn
    have h8 : h.symm '' {M | (sing z).val.val ⊆ M.val.val ∧ M.val.val ⊆ (h E).val.val} ⊆ 𝒩 := by
      rintro _ ⟨M, hM, rfl⟩
      exact h4 M (hM.2.trans hE)
    have h9 : h.symm (sing z) ∈ h.symm '' {M | (sing z).val.val ⊆ M.val.val ∧
        M.val.val ⊆ (h E).val.val} := ⟨_, ⟨Subset.rfl, singleton_subset_iff.2 hz⟩, rfl⟩
    have h10 := h6 _ h8 h7.isPreconnected
      ⟨h E, ⟨singleton_subset_iff.2 hz, Subset.rfl⟩, h.symm_apply_apply E⟩ _ h9
    obtain ⟨x, hx⟩ := (h.symm (sing z)).property.nonempty
    exact h10 x hx (subset_bar_or h z (h𝒩n _ (h8 h9)) x hx)
  · have h7 : p.1 ∈ Ioo (0 : ℝ) 1 := ⟨h4, h5.trans_lt h6⟩
    refine absurd (hb (phi p.1) ?_) (not_at_one h7)
    rw [hK, cRay_val ⟨h4.le, h5, h6.le, h5.trans_lt h6⟩]
    exact mem_ray ⟨h4.le, h7.2⟩ ⟨le_rfl, h5⟩
  · refine absurd (hb (phi p.2.2) ?_) (not_at_one ⟨h4, h5⟩)
    rw [hK, cExt_val hp]
    exact Or.inr (mem_ray ⟨h4.le, h5⟩ ⟨h4.le, le_rfl⟩)
  · refine absurd (hb (phi p.2) ?_) (not_at_one ⟨h4.trans_lt h5, h6⟩)
    rw [hK, cTwo_val ⟨h4, h5.le, h6.le⟩]
    exact Or.inr (mem_ray ⟨h4.trans h5.le, h6⟩ ⟨le_rfl, h6.le⟩)
  · have h7 : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := by norm_num
    exact absurd (hb (phi (1 / 2)) (hK ▸ mem_univ _)) (not_at_one h7)

/-- The points of `Y` correspond to points of the sine loop. -/
public theorem exists_sing (y : Y) : ∃ x, h.symm (sing y) = sing x := by
  have hc : Continuous fun y : Y ↦ h.symm (sing y) := h.symm.continuous.comp continuous_sing
  have h1 : IsClosed {y : Y | h.symm (sing y) ∈ range (sing (Y := Loop))} :=
    (isCompact_range continuous_sing).isClosed.preimage hc
  have h2 : {y : Y | h.symm (sing y) ∈ range (sing (Y := Loop))}ᶜ =
      {y | h.symm (sing y) = cSeg (-1, 1)} := by
    have hp : ((-1 : ℝ), (1 : ℝ)) ∈ PSeg := ⟨le_rfl, by norm_num, le_rfl⟩
    ext y
    constructor
    · intro hy
      refine eq_bar h y (not_not.1 fun hn ↦ hy ?_)
      obtain ⟨x, hx⟩ := (h.symm (sing y)).property.nonempty
      exact ⟨x, ext_val ((not_nontrivial_iff.1 hn).eq_singleton_of_mem hx).symm⟩
    · rintro hy ⟨x, hx⟩
      have h3 : ({x} : Set Loop) = seg (-1) 1 := by
        rw [← cSeg_val hp, ← (hy : _ = _), ← hx]
        rfl
      have h4 : bar (-1) = x := h3.symm.subset (bar_mem_seg ⟨le_rfl, by norm_num⟩
        ⟨le_rfl, by norm_num⟩)
      have h5 : bar 1 = x := h3.symm.subset (bar_mem_seg ⟨by norm_num, le_rfl⟩
        ⟨by norm_num, le_rfl⟩)
      have h6 := congrArg height (h4.trans h5.symm)
      rw [height_bar ⟨le_rfl, by norm_num⟩, height_bar ⟨by norm_num, le_rfl⟩] at h6
      norm_num at h6
  have h3 : IsClopen {y : Y | h.symm (sing y) ∈ range (sing (Y := Loop))} := by
    refine ⟨h1, ?_⟩
    rw [← isClosed_compl_iff, h2]
    exact isClosed_eq hc continuous_const
  rcases isClopen_iff.1 h3 with h4 | h4
  · rw [h4, compl_empty] at h2
    obtain ⟨a, b, hab⟩ := exists_pair_ne Y
    have h5 : ∀ y : Y, h.symm (sing y) = cSeg (-1, 1) := fun y ↦ h2.subset (mem_univ y)
    exact absurd (sing_injective (h.symm.injective ((h5 a).trans (h5 b).symm))) hab
  · obtain ⟨x, hx⟩ : y ∈ {y : Y | h.symm (sing y) ∈ range (sing (Y := Loop))} := h4 ▸ mem_univ y
    exact ⟨x, hx.symm⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
