/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Property
public import TopologyByExample.Forcing.IndependentSplitting.NewData
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property with labels for new Cohen reals

If one ordinal `γ` catches a finite set of predecessors, then it is struck by all traces which meet
this finite set. So a stationary relation whose ordinals catch all finite sets has the covering
property for each neighbourhood of a label. This gives the covering property with labels for the
data given by the new reals of an extension by finite partial functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {S T O F Z U L e h d s γ γ₀ : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- If for each finite set of ordinals a member of `T` catches the predecessors up to the elements
of this set, then `T` is joint. -/
theorem joint_of_catch (hc : ∀ B : Set ZFSet.{u}, B.Finite → (∀ β ∈ B, β ∈ O) →
    ∃ γ ∈ T, ∀ β ∈ B, β ∈ γ ∧ ∀ η ∈ γ, idx e γ η ≤ idx e γ β →
      η ∈ F ∨ ZFSet.pair γ (zfNat (idx e γ η)) ∈ h) : Joint O e h T F := by
  intro L hL hLt
  have hb (W : {W // W ∈ L}) := (hLt W.val W.property).2.1
  choose b hb using hb
  have : Finite {W // W ∈ L} := hL
  obtain ⟨γ, hγ, h1⟩ := hc (Set.range b) (Set.finite_range b) fun β hβ ↦ by
    obtain ⟨W, rfl⟩ := hβ
    exact (hLt W.val W.property).1.subset (hb W)
  refine ⟨γ, hγ, fun W hW ↦ ?_⟩
  obtain ⟨h2, h3⟩ := h1 _ ⟨⟨W, hW⟩, rfl⟩
  rcases coversBy_singleton (O := O) h2 h3 W (hLt W hW).1 (hb ⟨W, hW⟩) with
    ⟨η, hη, h4⟩ | ⟨γ', h4, h5⟩
  · exact ((hLt W hW).2.2 η hη h4).elim
  · exact ZFSet.mem_singleton.mp h4 ▸ h5

/-- The covering property with labels holds for the data given by the new reals along a set `s` of
the smaller model. -/
theorem cohen_new (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hZ : IsLabels N Z U) (hi : IsIndexing (aleph1In N) e)
    (he : e ∈ N) (hd : IsBlocks N d) (hs : s ∈ N) (hγ₀ : γ₀ ∈ aleph1In N)
    (hdata : ∀ δ ∈ aleph1In N, γ₀ ∈ δ → ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔
      ¬(Bit H (place d δ n) {∅} ↔ δ ∈ s)) : LabelledCoveringIn N' Z U e h := by
  intro L hL hLs hLt
  have hN := hX.subset_model
  have hO := aleph1In_mem (M := N)
  have hO' := aleph1In_mem (M := N')
  have hw := omega_mem (M := N)
  have hw' := omega_mem (M := N')
  have hdN := hd.mem
  have h1 := hX.aleph1_eq
  have hZ' := hZ.up hN h1
  have hZN := hZ.mem
  have hZN' := hN hZN
  have hdN' := hN hdN
  have heN' := hN he
  have h2N := two_mem N
  have h2N' := two_mem N'
  have hγ₀N := trans hO hγ₀
  have h0N := empty_mem N
  have h1N := one_mem N
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  obtain ⟨Y, hY, hT⟩ := exists_label_table hX hZ hL
  have hYN := hN hY
  obtain ⟨C, hC, hCc, hCm⟩ := hd.exists_club
  have hCN := hN hC
  obtain ⟨G, hG, hGm⟩ := hH
  -- press down the predecessors whose places are used
  have hS1 := ((hLt.inter_club hCN ((isClubIn_congr h1).mpr hCc)).above (h1.symm ▸ hγ₀))
  have hnear := near_mem hZN' hL (empty_mem N')
  obtain ⟨F, hF, hs5⟩ := hS1.press_finite
    (R := fun F γ ↦ ∃ y ∈ Z, ∃ p ∈ G, ZFSet.pair p (ZFSet.pair γ y) ∈ Y ∧
      ∀ η ∈ γ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair γ η) n ∈ e → ∀ ξ ∈ aleph1In N', ZFSet.pair (ZFSet.pair γ n) ξ ∈ d →
          ∀ i ∈ two, ZFSet.pair ξ i ∈ p → η ∈ F)
    (by
      have hγ₀N' := hN hγ₀N
      exact sep_mem_of_definable (by tvdef) (inter_mem hnear hCN))
    (by tvdef) fun γ hγ ↦ by
      obtain ⟨hγ1, y, hy, hγL, -⟩ := mem_near.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hγ).1).1
      rw [h1] at hγ1
      obtain ⟨p, hp, h2⟩ := (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hγ1, hy⟩)).mp hγL
      have hpP := hX.subset p hp
      have hfin : {η | η ∈ γ ∧ ∃ i, ZFSet.pair (place d γ (zfNat (idx e γ η))) i ∈ p}.Finite := by
        refine Set.Finite.of_finite_image (f := fun η ↦ place d γ (zfNat (idx e γ η)))
          ((finite_dom_cohen hpP).subset ?_) fun a ha b hb hab ↦ ?_
        · rintro _ ⟨η, ⟨-, h⟩, rfl⟩
          exact h
        · exact hi.idx_injective hγ1 ha.1 hb.1 (zfNat_injective (hd.place_inj hγ1 hγ1
            (hwm (zfNat_mem_omega _)) (hwm (zfNat_mem_omega _)) hab).2)
      obtain ⟨F, hF, hFm⟩ := exists_fin hO' hfin fun η hη ↦ h1.symm ▸ mem_aleph1_trans hη.1 hγ1
      refine ⟨F, hF, fun η hη ↦ ((hFm η).mp hη).1, y, hy, p, (hGm p).mpr hp, h2,
        fun η hη n hn h4 ξ _ h5 i _ h6 ↦ (hFm η).mpr ⟨hη, i, ?_⟩⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      rw [(hi.pair_mem_iff hγ1 hη).mp h4]
      rwa [(hd.pair_iff hγ1 (hwm hn)).mp h5] at h6
  have hFN' := fin_mem hO' hF
  have hFN := fin_mem hO (fin_down hN hO (h1 ▸ hF))
  -- the pairs which are forced by conditions with this set of predecessors
  let L₁ := ZFSet.pairSep (fun γ y ↦ γ ∈ C ∧ γ₀ ∈ γ ∧ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair γ y) ∈ Y ∧
      ∀ η ∈ γ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair γ η) n ∈ e → ∀ ξ ∈ aleph1In N', ZFSet.pair (ZFSet.pair γ n) ξ ∈ d →
          ∀ i ∈ two, ZFSet.pair ξ i ∈ p → η ∈ F) (aleph1In N') Z
  have hL₁ : L₁ ∈ N' := by
    have hγ₀N' := hN hγ₀N
    exact pairSep_mem (by tvdef) hO' hZN'
  have hL₁L {γ y : ZFSet.{u}} (h : ZFSet.pair γ y ∈ L₁) : ZFSet.pair γ y ∈ L := by
    obtain ⟨hγ, hy, -, -, p, hp, h2, -⟩ := Filling.pair_mem_pairSep.mp h
    exact (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hγ, hy⟩)).mpr ⟨p, (hGm p).mp hp, h2⟩
  have hden := exists_dense hZ' hL₁ (hs5.mono (fun γ hγ ↦ by
    obtain ⟨hγ1, y, hy, h2⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨hγ2, hγ3⟩ := ZFSet.mem_sep.mp hγ1
    have hγ4 := hs5.1 hγ
    exact mem_near.mpr ⟨hγ4, y, hy, Filling.pair_mem_pairSep.mpr
      ⟨hγ4, hy, (ZFSet.mem_inter.mp hγ2).2, hγ3, h2⟩, avoids_empty⟩) near_subset)
  obtain ⟨γ₁, hγ₁, -⟩ := hden.2 _ (isClubIn_above zero_mem_aleph1).1
    (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, y₁, -, hγy, hy₁⟩ := ZFSet.mem_sep.mp hγ₁
  refine ⟨F, hF, γ₁, y₁, hL₁L hγy, fun O hOU ha ↦ ?_⟩
  have hON := trans hZ.nbhd_mem hOU
  have hON' := hN hON
  obtain ⟨r, hr, hs4⟩ := hX.exists_root ⟨G, hG, hGm⟩ (Φ := fun p γ ↦ γ ∈ C ∧ γ₀ ∈ γ ∧
    (∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧ ZFSet.pair p (ZFSet.pair γ y) ∈ Y) ∧
      ∀ η ∈ γ, ∀ n ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair γ η) n ∈ e → ∀ ξ ∈ aleph1In N', ZFSet.pair (ZFSet.pair γ n) ξ ∈ d →
          ∀ i ∈ two, ZFSet.pair ξ i ∈ p → η ∈ F) (by
            have hγ₀N' := hN hγ₀N
            tvdef) (near_mem hZN' hL₁ hON') (hy₁.stationary hOU ha) fun γ hγ ↦ by
    obtain ⟨-, y, hy, h2, h3⟩ := mem_near.mp hγ
    obtain ⟨-, -, h4, h5, p, hp, h6, h7⟩ := Filling.pair_mem_pairSep.mp h2
    exact ⟨p, (hGm p).mp hp, h4, h5, ⟨y, hy, h3, h6⟩, h7⟩
  have hrP := hX.subset r hr
  rw [h1]
  refine joint_of_catch fun B hB hBO ↦ ?_
  obtain ⟨B', hB', hBm⟩ := exists_fin hO hB hBO
  have hB'N := fin_mem hO hB'
  have hPN := cohen_mem (N := N)
  refine Exists.elim (hX.meets_below (Φ := fun q ↦
    ∃ δ ∈ aleph1In N, γ₀ ∈ δ ∧ (∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧ ZFSet.pair q (ZFSet.pair δ y) ∈ Y) ∧
      ∀ β ∈ B', β ∈ δ ∧ ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ η) n ∈ e →
        (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ β) m ∈ e → m ∉ n) → η ∈ F ∨
          ∀ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d →
            (δ ∈ s ∧ ZFSet.pair ξ ∅ ∈ q) ∨ (δ ∉ s ∧ ZFSet.pair ξ {∅} ∈ q))
      (by tvdef) hr fun q hq hqr ↦ ?_) ?_
  · have hrq := (pair_mem_cohenLe.mp hqr).2.2
    obtain ⟨α, hα, hαb⟩ := exists_finite_bound ((finite_dom_cohen hq).union hB) fun x hx ↦ by
      rcases hx with ⟨i, hx⟩ | hx
      exacts [(ZFSet.pair_mem_prod.mp ((mem_cohen.mp hq).2.1 hx)).1, hBO x hx]
    obtain ⟨γ, hγ, hαγ⟩ := hs4.2 _ (isClubIn_above hα).1 (isClubIn_above hα).2
    have hαγ := (ZFSet.mem_sep.mp hαγ).2
    have hγ1 := hs4.1 hγ
    have hbγ {x : ZFSet.{u}} (hx : x ∈ {ξ | ∃ i, ZFSet.pair ξ i ∈ q} ∪ B) : x ∈ γ :=
      mem_trans_aleph1 hγ1 (hαb x hx) hαγ
    obtain ⟨-, p, hp, ⟨hγC, hγ₀γ, ⟨y, hy, hyO, hpY⟩, hpF⟩, hps⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨hpP, hrp⟩ := (mem_cone_cohen hrP).mp hp
    have hu : p ∪ q ∈ cohen N := union_mem_cohen hpP hq fun ξ i hi j hj h2 h3 ↦ by
      have hξ := hbγ (.inl ⟨j, h3⟩)
      have h4 : ZFSet.pair ξ i ∈ r := by
        by_contra h4
        exact hps ξ hξ (mem_cohenSupp.mpr ⟨hpP, mem_aleph1_trans hξ hγ1, i, hi, h2, h4⟩)
      exact cohen_unique hq (hrq h4) h3
    obtain ⟨v, hv, hv0, hv1⟩ : ∃ v ∈ two, (γ ∈ s → v = ∅) ∧ (γ ∉ s → v = {∅}) := by
      by_cases h : γ ∈ s
      · exact ⟨∅, mem_two.mpr (.inl rfl), fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨{∅}, mem_two.mpr (.inr rfl), fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
    let A := {ξ | (∀ j, ZFSet.pair ξ j ∉ p) ∧ ∃ η, (η ∈ γ ∧ ∃ β ∈ B, idx e γ η < idx e γ β + 1) ∧
      place d γ (zfNat (idx e γ η)) = ξ}
    have hAf : A.Finite := by
      refine ((hB.biUnion fun β _ ↦ hi.finite_lt hγ1 (idx e γ β + 1)).image
        fun η ↦ place d γ (zfNat (idx e γ η))).subset fun ξ hξ ↦ ?_
      obtain ⟨-, η, ⟨h2, β, hβ, h3⟩, h4⟩ := hξ
      exact ⟨η, Set.mem_biUnion hβ ⟨h2, h3⟩, h4⟩
    obtain ⟨q', hq', h2, h3⟩ := exists_cohen_extend hu hv hAf
      (fun ξ ⟨_, η, _, h⟩ ↦ h ▸ hd.place_mem hγ1 (hwm (zfNat_mem_omega _)))
      fun ξ ⟨h4, η, _, h⟩ j hj ↦ by
        rcases ZFSet.mem_union.mp hj with hj | hj
        · exact h4 j hj
        · exact (hCm γ hγC _ (hwm (zfNat_mem_omega _))).1 (h ▸ hbγ (.inl ⟨j, hj⟩))
    have hpq' : p ⊆ q' := fun z hz ↦ h2 (ZFSet.mem_union.mpr (.inl hz))
    refine ⟨q', hq', pair_mem_cohenLe.mpr ⟨hq', hq, fun z hz ↦
      h2 (ZFSet.mem_union.mpr (.inr hz))⟩, γ, hγ1, hγ₀γ, ⟨y, hy, hyO,
      hT.mono p hpP q' hq' _ (pair_mem_cohenLe.mpr ⟨hq', hpP, hpq'⟩) hpY⟩,
      fun β hβ ↦ ⟨hbγ (.inr ((hBm β).mp hβ)), fun η hη n hn h4 h5 ↦ ?_⟩⟩
    have hβ := (hBm β).mp hβ
    by_cases h6 : ∃ i, ZFSet.pair (place d γ n) i ∈ p
    · obtain ⟨i, h6⟩ := h6
      exact .inl (hpF η hη n hn h4 _ (h1.symm ▸ hd.place_mem hγ1 (hwm hn))
        ((hd.pair_iff hγ1 (hwm hn)).mpr rfl) i
          (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hpP).2.1 h6)).2 h6)
    · refine .inr fun ξ _ h7 ↦ ?_
      obtain rfl := (hd.pair_iff hγ1 (hwm hn)).mp h7
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hk := (hi.pair_mem_iff hγ1 hη).mp h4
      have h8 := h5 _ (zfNat_mem_omega _) ((hi.pair_mem_iff hγ1 (hbγ (.inr hβ))).mpr rfl)
      have h9 := h3 (place d γ (zfNat k)) ⟨fun j hj ↦ h6 ⟨j, hj⟩, η, ⟨hη, β, hβ, by
        have := mt zfNat_mem_iff.mpr h8
        lia⟩, by rw [hk]⟩
      by_cases h : γ ∈ s
      · exact .inl ⟨h, hv0 h ▸ h9⟩
      · exact .inr ⟨h, hv1 h ▸ h9⟩
  · rintro q ⟨hq, -, δ, hδ, hγ₀δ, ⟨y, hy, hyO, hqY⟩, hΦ⟩
    refine ⟨δ, mem_near.mpr ⟨h1.symm ▸ hδ, y, hy,
      (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hy⟩)).mpr ⟨q, hq, hqY⟩, hyO⟩, fun β hβ ↦ ?_⟩
    obtain ⟨hβδ, hΦ⟩ := hΦ β ((hBm β).mpr hβ)
    refine ⟨hβδ, fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hΦ η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h2 ↦ (hdata δ hδ hγ₀δ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · rcases h2 _ (hd.place_mem hδ (hwm hn)) ((hd.pair_iff hδ (hwm hn)).mpr rfl) with
        ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact fun h5 ↦ zero_ne_one (Bit.unique hX ⟨q, hq, h4⟩ (h5.mpr h3))
      · exact fun h5 ↦ h3 (h5.mp ⟨q, hq, h4⟩)

/-- Adding Cohen reals keeps the covering property with labels. -/
theorem cohen_old (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hZ : IsLabels N Z U) (hi : IsIndexing (aleph1In N) e)
    (he : e ∈ N) (hh : h ∈ N) (hc : LabelledCoveringIn N Z U e h) :
    LabelledCoveringIn N' Z U e h := by
  intro L hL hLs hS
  obtain ⟨Y, hY, hT⟩ := exists_label_table hX hZ hL
  have hYN := hX.subset_model hY
  have h1 := hX.aleph1_eq
  have hZN := hX.subset_model hZ.mem
  obtain ⟨r, hr, hs⟩ := hX.exists_root hH (Φ := fun p γ ↦ ∃ y ∈ Z,
    ZFSet.pair p (ZFSet.pair γ y) ∈ Y) (by tvdef) (near_mem hZN hL (empty_mem N')) hS fun γ hγ ↦ by
      obtain ⟨hγ, y, hy, h2, -⟩ := mem_near.mp hγ
      obtain ⟨p, hp, h3⟩ := (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hγ, hy⟩)).mp h2
      exact ⟨p, hp, y, hy, h3⟩
  exact hasGood_of_supports (hX.below hr) (hasSupports_cohen (hX.subset r hr)) hZ hc hi he hh hY
    (hX.isTable_below hr hT) hs

end TopologyByExample.IndependentSplitting.Labelled
