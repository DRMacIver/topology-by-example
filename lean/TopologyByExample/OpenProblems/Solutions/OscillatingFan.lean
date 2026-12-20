/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanJump
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer048
public import TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.Theorems.PolishBiconnectedSeparators
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Perfect

/-!
# A Polish space with a dispersion point and a fixed-point-free self-map

On each ray a proposed separation has at most countably many boundary heights.
An isolated boundary height must be one of the deleted points. Baire category
then fixes a single equation for such a height on an open set of labels.
The jumps of the defining graph force two different boundaries in the same
interval on a single ray, contradicting the defining color conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PolishBiconnectedVL
open TopologyByExample.OpenProblems.Solutions.Dijkstra

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

private def Base := Keep \ {vertex}

private theorem base_of_safe (p : Cantor) {t : ℝ} (h : Safe p t) (hn : t ≠ 0) :
    rayPt p t ∈ Base :=
  ⟨rayPt_keep p t h, fun e ↦ hn (congrArg Fan.ht e)⟩

private theorem good_between (p : Cantor) {x y : ℝ} (h : x < y) :
    ∃ t ∈ Ioo x y, rayPt p t ∈ Base := by
  by_contra! hn
  refine not_countable_Ioo h (((bad_countable p).insert 0).mono ?_)
  intro t ht
  by_cases h0 : t = 0
  · exact Or.inl h0
  exact Or.inr fun hs ↦ hn t ht (base_of_safe p hs h0)

private theorem color_cover {U V : Set Fan} (hc : Base ⊆ U ∪ V) (p : Cantor) :
    ∀ t, t ∈ closure (rayPt p ⁻¹' U) ∪ closure (rayPt p ⁻¹' V) := by
  intro t
  rw [← closure_union, ← preimage_union]
  apply mem_closure_iff_nhds.mpr
  intro W hw
  obtain ⟨a, b, ht, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hw
  obtain ⟨u, hu, hk⟩ := good_between p (ht.1.trans ht.2)
  exact ⟨u, hs hu, hc hk⟩

private theorem ray_recover {p : Cantor} {t : ℝ} {U : Set Fan}
    (ho : IsOpen U) (ht : rayPt p t ∈ U) :
    ∃ N ∈ 𝓝 t, ∀ b ∈ N, ∃ z ∈ uIcc t b, rayPt p z ∈ U ∧ (b ≠ t → z ≠ t) := by
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
  let f (u : ℕ → ℝ) : Ambient := (u, fun i ↦ if p i then u 0 else 0)
  have hf : Continuous f := by
    refine continuous_id.prodMk (continuous_pi fun i ↦ ?_)
    cases p i <;> simp [continuous_apply, continuous_const]
  have h (z : ℝ) : orbit z ∈ f ⁻¹' W ↔ rayPt p z ∈ U := by
    rw [← he]
    have hz : encodeFan (rayPt p z) = f (orbit z) := by
      refine Prod.ext rfl ?_
      funext i
      exact digit_ray p z i
    rw [mem_preimage, mem_preimage, hz]
  obtain ⟨N, hn, hr⟩ := recover (hw.preimage hf) ((h t).mpr ht)
  refine ⟨N, hn, fun b hb ↦ ?_⟩
  obtain ⟨z, hz, hu, hne⟩ := hr b hb
  exact ⟨z, hz, (h z).mp hu, hne⟩

private def boundary (p : Cantor) (U V : Set Fan) :=
  closure (rayPt p ⁻¹' U) ∩ closure (rayPt p ⁻¹' V)

private theorem boundary_between {U V : Set Fan} (hc : Base ⊆ U ∪ V) {p : Cantor}
    {a b : ℝ} (ha : rayPt p a ∈ U) (hb : rayPt p b ∈ V) :
    ∃ z ∈ uIcc a b, z ∈ boundary p U V :=
  isPreconnected_closed_iff.mp isPreconnected_uIcc _ _
    isClosed_closure isClosed_closure (fun t _ ↦ color_cover hc p t)
    ⟨a, left_mem_uIcc, subset_closure ha⟩ ⟨b, right_mem_uIcc, subset_closure hb⟩

private theorem no_isolated_color {U V : Set Fan} (ho : IsOpen U) (hd : Disjoint U V)
    (hc : Base ⊆ U ∪ V) {p : Cantor} {t : ℝ} (ht : t ∈ boundary p U V)
    (hu : rayPt p t ∈ U) : AccPt t (𝓟 (boundary p U V)) := by
  obtain ⟨N, hn, hr⟩ := ray_recover ho hu
  apply accPt_iff_nhds.mpr
  intro W hw
  obtain ⟨a, b, ha, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem hn hw)
  obtain ⟨u, htu, hv⟩ := mem_closure_iff.mp ht.2 _ isOpen_Ioo ha
  have hne : u ≠ t := by rintro rfl; exact disjoint_left.mp hd hu hv
  obtain ⟨v, hvu, hu', hvn⟩ := hr u (hs htu).1
  obtain ⟨z, hz, hzb⟩ := boundary_between hc hu' (show rayPt p u ∈ V from hv)
  have hsub : uIcc v u ⊆ uIcc t u := uIcc_subset_uIcc hvu right_mem_uIcc
  refine ⟨z, ⟨(hs (ordConnected_Ioo.uIcc_subset ha htu (hsub hz))).2, hzb⟩, ?_⟩
  have := hvn hne
  rw [mem_uIcc] at hvu hz
  grind only

private theorem boundary_countable {U V : Set Fan} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hc : Base ⊆ U ∪ V) (p : Cantor) :
    (boundary p U V).Countable := by
  have ha (t : ℝ) (ht : ¬∃ n, orbit t n = 0) : ContinuousAt (rayPt p) t := by
    apply fanEmb.isInducing.continuousAt_iff.mpr
    have h : ContinuousAt orbit t := continuousAt_pi.mpr fun n ↦
      (orbit_cont n).2 _ fun i _ he ↦ ht ⟨i, he⟩
    refine h.prodMk_nhds (continuousAt_pi.mpr fun i ↦ ?_)
    change ContinuousAt (fun z ↦ digit (rayPt p z) i) t
    simp_rw [digit_ray]
    split <;> first | exact continuousAt_id | exact continuousAt_const
  refine ((bad_countable p).union countable_bad).mono ?_
  intro t ht
  by_contra hn
  have hh := ha t (fun h ↦ hn (Or.inr h))
  rcases hc (base_of_safe p (by by_contra h; exact hn (Or.inl h))
    (fun h ↦ hn (Or.inr ⟨0, h⟩))) with h | h
  · exact mem_closure_iff_frequently.mp ht.2
      ((hh.eventually (ho.eventually_mem h)).mono fun _ hm ↦ disjoint_left.mp hd hm)
  · exact mem_closure_iff_frequently.mp ht.1
      ((hh.eventually (hv.eventually_mem h)).mono fun _ hm ↦ disjoint_left.mp hd.symm hm)

private theorem isolated_boundary {U V : Set Fan} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hc : Base ⊆ U ∪ V) {p : Cantor} {x y : ℝ}
    (hx : rayPt p x ∈ U) (hy : rayPt p y ∈ V)
    (hz : 0 ∉ uIcc x y ∨ vertex ∈ U ∪ V) :
    ∃ t ∈ boundary p U V, (t ≠ 0 ∨ vertex ∈ U ∪ V) ∧
      ¬ AccPt t (𝓟 (boundary p U V)) := by
  let B := boundary p U V
  have hcl : IsClosed B := isClosed_closure.inter isClosed_closure
  have : CompleteSpace B := hcl.completeSpace_coe
  have : Countable B := (boundary_countable ho hv hd hc p).to_subtype
  have hden := dense_iUnion_interior_of_closed (f := fun z : B ↦ {z})
    (fun _ ↦ isClosed_singleton) (by ext; simp)
  have hopen : IsOpen {z : B | z.val ≠ 0 ∨ vertex ∈ U ∪ V} :=
    (isOpen_ne_fun continuous_subtypeVal continuous_const).union isOpen_const
  obtain ⟨t, ht, hb⟩ := boundary_between hc hx hy
  obtain ⟨z, hzi, hz'⟩ := hden.exists_mem_open hopen
    ⟨⟨t, hb⟩, hz.imp_left (fun h e ↦ h (e ▸ ht))⟩
  obtain ⟨u, hu⟩ := mem_iUnion.mp hzi
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp
    (show IsOpen (interior ({u} : Set B)) from isOpen_interior)
  have hzu : z = u := interior_subset hu
  refine ⟨z.val, z.property, hz', fun h ↦ ?_⟩
  obtain ⟨w, ⟨hw, hw'⟩, hne⟩ := accPt_iff_nhds.mp h O
    (ho.mem_nhds (show z.val ∈ O from show z ∈ Subtype.val ⁻¹' O by rwa [he]))
  have hwu : (⟨w, hw'⟩ : B) = u := by
    apply (show interior ({u} : Set B) ⊆ {u} from interior_subset)
    rw [← he]
    exact hw
  exact hne (congrArg Subtype.val (hwu.trans hzu.symm))

private def Threshold (U V : Set Fan) (a b : ℚ) (p : Cantor) (x : ℝ) : Prop :=
  x ∈ Icc (a : ℝ) b ∧
  (∀ t ∈ Ioo (a : ℝ) b, rayPt p t ∈ U → t ≤ x) ∧
  (∀ t ∈ Ioo (a : ℝ) b, rayPt p t ∈ V → x ≤ t)

private theorem ray_threshold {U V : Set Fan} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hc : Base ⊆ U ∪ V) {p : Cantor} {x y : ℝ}
    (hx : rayPt p x ∈ U) (hy : rayPt p y ∈ V)
    (hz : 0 ∉ uIcc x y ∨ vertex ∈ U ∪ V) :
    ∃ (a b : ℚ) (t : ℝ), ¬Safe p t ∧
      (Threshold U V a b p t ∨ Threshold V U a b p t) := by
  obtain ⟨t, ht, ht0, hn⟩ := isolated_boundary ho hv hd hc hx hy hz
  have hnu : rayPt p t ∉ U := fun h ↦ hn (no_isolated_color ho hd hc ht h)
  have hnv : rayPt p t ∉ V := by
    intro h
    apply hn
    rw [boundary, inter_comm]
    exact no_isolated_color hv hd.symm (by rwa [union_comm]) ⟨ht.2, ht.1⟩ h
  have hne : t ≠ 0 := by
    rintro rfl
    rw [vertex_eq] at hnu hnv
    exact (ht0.resolve_left (not_not.mpr rfl)).elim hnu hnv
  have hbad : ¬Safe p t := fun h ↦ (hc (base_of_safe p h hne)).elim hnu hnv
  rw [accPt_iff_nhds] at hn
  push Not at hn
  obtain ⟨W, hw, he⟩ := hn
  obtain ⟨l, r, ht', hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hw
  obtain ⟨a, ha, hat⟩ := exists_rat_btwn ht'.1
  obtain ⟨b, htb, hb⟩ := exists_rat_btwn ht'.2
  have hi : t ∈ Ioo (a : ℝ) b := ⟨hat, htb⟩
  have hsep {u v : ℝ} (hu : u ∈ Ioo (a : ℝ) b) (hw : v ∈ Ioo (a : ℝ) b)
      (hu' : rayPt p u ∈ U) (hw' : rayPt p v ∈ V) : t ∈ uIcc u v := by
    obtain ⟨z, hz, hz'⟩ := boundary_between hc hu' hw'
    have he' : z = t := he z
      ⟨hs (Ioo_subset_Ioo ha.le hb.le (ordConnected_Ioo.uIcc_subset hu hw hz)), hz'⟩
    rwa [← he']
  obtain ⟨u, hu, hu'⟩ := mem_closure_iff.mp ht.1 _ isOpen_Ioo hi
  obtain ⟨v, hw, hw'⟩ := mem_closure_iff.mp ht.2 _ isOpen_Ioo hi
  have hu0 : u ≠ t := by rintro rfl; exact hnu hu'
  have hv0 : v ≠ t := by rintro rfl; exact hnv hw'
  have h := mem_uIcc.mp (hsep hu hw hu' hw')
  refine ⟨a, b, t, hbad, ?_⟩
  rcases h with h | h
  · left
    refine ⟨Ioo_subset_Icc_self hi, fun s h₁ h₂ ↦ ?_, fun s h₁ h₂ ↦ ?_⟩
    · have := mem_uIcc.mp (hsep h₁ hw h₂ hw')
      grind only
    · have := mem_uIcc.mp (hsep hu h₁ hu' h₂)
      grind only
  · right
    refine ⟨Ioo_subset_Icc_self hi, fun s h₁ h₂ ↦ ?_, fun s h₁ h₂ ↦ ?_⟩
    · have := mem_uIcc.mp (hsep hu h₁ hu' h₂)
      grind only
    · have := mem_uIcc.mp (hsep h₁ hw h₂ hw')
      grind only

private theorem threshold_unique {U V : Set Fan} (hc : Base ⊆ U ∪ V) {a b : ℚ}
    {p : Cantor} {x y : ℝ} (hx : Threshold U V a b p x) (hy : Threshold U V a b p y) :
    x = y := by
  have hle {s t : ℝ} (hs : Threshold U V a b p s) (ht : Threshold U V a b p t) : t ≤ s := by
    by_contra! h
    obtain ⟨u, hu, hk⟩ := good_between p h
    have hi := Ioo_subset_Ioo hs.1.1 ht.1.2 hu
    exact (hc hk).elim (fun h ↦ hu.1.not_ge (hs.2.1 u hi h))
      (fun h ↦ hu.2.not_ge (ht.2.2 u hi h))
  exact le_antisymm (hle hy hx) (hle hx hy)

private theorem threshold_closed {U V : Set Fan} (hu : IsOpen U) (hv : IsOpen V)
    (a b : ℚ) : IsClosed {w : Cantor × ℝ | Threshold U V a b w.1 w.2} := by
  apply isClosed_of_closure_subset
  rintro ⟨p, x⟩ h
  refine ⟨?_, ?_, ?_⟩
  · refine closure_minimal ?_ (isClosed_Icc.preimage continuous_snd) h
    intro w hw
    exact hw.1
  · intro t ht
    have hc : IsClosed {w : Cantor × ℝ | rayPt w.1 t ∈ U → t ≤ w.2} :=
      isClosed_imp (hu.preimage ((cont_rayPt t).comp continuous_fst))
        (isClosed_le continuous_const continuous_snd)
    refine closure_minimal ?_ hc h
    intro w hw
    exact hw.2.1 t ht
  · intro t ht
    have hc : IsClosed {w : Cantor × ℝ | rayPt w.1 t ∈ V → w.2 ≤ t} :=
      isClosed_imp (hv.preimage ((cont_rayPt t).comp continuous_fst))
        (isClosed_le continuous_snd continuous_const)
    refine closure_minimal ?_ hc h
    intro w hw
    exact hw.2.2 t ht

private def Layer (U V : Set Fan) (a b : ℚ) (s : Finset ℕ) (m : Matrix) (J : Set ℝ) :
    Set Cantor :=
  {p | ∃ x z : ℝ, Threshold U V a b p x ∧ z ∈ J ∧ Ends (flipAt s p) z ∧ Rel m x z}

private theorem layer_closed {U V : Set Fan} (hu : IsOpen U) (hv : IsOpen V)
    (a b : ℚ) (s : Finset ℕ) (m : Matrix) {J : Set ℝ} (hj : IsClosed J) :
    IsClosed (Layer U V a b s m J) := by
  let I := Icc (a : ℝ) (b : ℝ)
  have he : Layer U V a b s m J =
      {p | ∃ x : I, ∃ z : Box, Threshold U V a b p x ∧ z.val ∈ J ∧
        Ends (flipAt s p) z ∧ Rel m x z} := by
    ext p
    exact ⟨fun ⟨x, z, ht, hz, h, hr⟩ ↦ ⟨⟨x, ht.1⟩, ⟨z, ends_box h⟩, ht, hz, h, hr⟩,
      fun ⟨x, z, ht, hz, h, hr⟩ ↦ ⟨x, z, ht, hz, h, hr⟩⟩
  rw [he]
  have : CompactSpace I := isCompact_iff_compactSpace.mp isCompact_Icc
  apply proj_closed
  apply proj_closed
  have hp : Continuous (fun w : (Cantor × I) × Box ↦ w.1.1) := continuous_fst.fst
  have hx : Continuous (fun w : (Cantor × I) × Box ↦ w.1.2.val) :=
    continuous_subtypeVal.comp continuous_fst.snd
  have hz : Continuous (fun w : (Cantor × I) × Box ↦ w.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  exact ((threshold_closed hu hv a b).preimage (hp.prodMk hx)).inter
    ((hj.preimage hz).inter ((ends_closed.preimage (((flip_cont s).comp hp).prodMk hz)).inter
      ((rel_closed m).preimage (hx.prodMk hz))))

private theorem layer_thin {U V : Set Fan} (hu : IsOpen U) (hv : IsOpen V)
    (hc : Base ⊆ U ∪ V) (a b : ℚ) (s : Finset ℕ) (m : Matrix) :
    interior (Layer U V a b s m univ) = ∅ := by
  let W := interior (Layer U V a b s m univ)
  apply not_nonempty_iff_eq_empty.mp
  rintro ⟨p, hp⟩
  have ho : IsOpen (flipAt s ⁻¹' W) := isOpen_interior.preimage (flip_cont s)
  have hne : (flipAt s ⁻¹' W).Nonempty := ⟨flipAt s p, by
    rw [mem_preimage, flip_flip]
    exact hp⟩
  obtain ⟨_, ⟨n, rfl⟩, hq⟩ := (dense_BSet 0).exists_mem_open ho hne
  let q := bPt 0 n
  let r := flipAt s q
  have hl : r ∈ Layer U V a b s m (Iic (lo q)) := by
    rw [← (layer_closed hu hv a b s m isClosed_Iic).closure_eq]
    apply mem_closure_iff.mpr
    intro D hd hr
    obtain ⟨i, ⟨hi, hi'⟩, hlt⟩ := exists_bPt_lt_in_open 0 (twoSided_bPt 0 n).1
      (ho.inter (hd.preimage (flip_cont s))) ⟨hq, hr⟩
    obtain ⟨x, z, ht, -, he, hm⟩ := interior_subset hi
    rw [flip_flip] at he
    refine ⟨_, hi', x, z, ht, ?_, ?_, hm⟩
    · exact (ends_bounds he).2.trans (ends_gap hlt).le
    · simpa only [flip_flip] using he
  have hh : r ∈ Layer U V a b s m (Ici (hi q)) := by
    rw [← (layer_closed hu hv a b s m isClosed_Ici).closure_eq]
    apply mem_closure_iff.mpr
    intro D hd hr
    obtain ⟨i, ⟨hi, hi'⟩, hlt⟩ := exists_bPt_gt_in_open 0 (twoSided_bPt 0 n).2
      (ho.inter (hd.preimage (flip_cont s))) ⟨hq, hr⟩
    obtain ⟨x, z, ht, -, he, hm⟩ := interior_subset hi
    rw [flip_flip] at he
    refine ⟨_, hi', x, z, ht, ?_, ?_, hm⟩
    · exact (ends_gap hlt).le.trans (ends_bounds he).1
    · simpa only [flip_flip] using he
  obtain ⟨x, z, hx, hz, -, hr⟩ := hl
  obtain ⟨y, w, hy, hw, -, hr'⟩ := hh
  obtain rfl := threshold_unique hc hx hy
  obtain rfl := rel_z hr hr'
  have hlt : lo q < hi q := add_lt_add_left
    ((jumpL_lt_jumpMid 0 n).trans (jumpMid_lt_jumpU 0 n)) _
  exact hlt.not_ge (le_trans hw hz)

private theorem no_mix {U V : Set Fan} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hc : Base ⊆ U ∪ V) {q : Cantor} {x y : ℝ}
    (hx : rayPt q x ∈ U) (hy : rayPt q y ∈ V) (hz : 0 ∉ uIcc x y ∨ vertex ∈ U ∪ V) :
    False := by
  let T := ℚ × ℚ × Finset ℕ × Matrix
  let F (i : T) := Layer U V i.1 i.2.1 i.2.2.1 i.2.2.2 univ ∪
    Layer V U i.1 i.2.1 i.2.2.1 i.2.2.2 univ
  have cl (i : T) : IsClosed (F i) :=
    (layer_closed hu hv _ _ _ _ isClosed_univ).union
      (layer_closed hv hu _ _ _ _ isClosed_univ)
  have nd (i : T) : IsNowhereDense (F i) := by
    apply IsNowhereDense.union
    · rw [IsNowhereDense, (layer_closed hu hv _ _ _ _ isClosed_univ).closure_eq]
      exact layer_thin hu hv hc _ _ _ _
    · rw [IsNowhereDense, (layer_closed hv hu _ _ _ _ isClosed_univ).closure_eq]
      exact layer_thin hv hu (by rwa [union_comm]) _ _ _ _
  have hs : (fun p ↦ rayPt p x) ⁻¹' U ∩ (fun p ↦ rayPt p y) ⁻¹' V ⊆ ⋃ i, F i := by
    intro p hp
    obtain ⟨a, b, t, ht, h⟩ := ray_threshold hu hv hd hc hp.1 hp.2 hz
    unfold Safe at ht
    push Not at ht
    obtain ⟨s, m, z, he, hr⟩ := ht
    refine mem_iUnion.mpr ⟨(a, b, s, m), ?_⟩
    rcases h with h | h
    · exact Or.inl ⟨t, z, h, trivial, he, hr⟩
    · exact Or.inr ⟨t, z, h, trivial, he, hr⟩
  have hp := interior_maximal hs
    ((hu.preimage (cont_rayPt x)).inter (hv.preimage (cont_rayPt y))) (a := q) ⟨hx, hy⟩
  rw [interior_iUnion_of_isClosed cl nd] at hp
  exact hp

private theorem no_split {U V : Set Fan} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hc : Keep ⊆ U ∪ V) (hvtx : vertex ∈ U) (hn : V.Nonempty) :
    False := by
  obtain ⟨x, hx⟩ := hn
  exact no_mix hu hv hd (sdiff_subset.trans hc) (q := x.label) (x := 0) (y := x.ht)
    (by rwa [vertex_eq]) (by rwa [rayPt_eq]) (Or.inr (Or.inl hvtx))

private theorem connected_keep : IsPreconnected Keep := by
  apply isPreconnected_of_forall_closedSeparator_inter_nonempty
  rintro S ⟨-, U, V, hu, hv, hd, hnu, hnv, he⟩
  by_contra hn
  have hc : Keep ⊆ U ∪ V := by
    rw [he]
    exact fun x hx hs ↦ hn ⟨x, hx, hs⟩
  rcases hc vertex_in with h | h
  · exact no_split hu hv hd hc h hnv
  · exact no_split hv hu hd.symm (by rwa [union_comm]) h hnu

open FrontierMined PolishProfiles

/-- A Polish space with a dispersion point and no fixed-point property. -/
public theorem witness : PolishSpacesFrontierDispersionPointNotFpp := by
  have := keep_gdelta.polishSpace
  have := isPreconnected_iff_preconnectedSpace.mp connected_keep
  have hd : HasDispersionPoint Keep := { exists_point := ⟨_, disp⟩ }
  exact ⟨Keep, inferInstance, inferInstance, inferInstance, hd, no_fixed⟩

/-- TBE-OP-7099. The counterexample is completely metrizable. -/
public theorem op7099 : Curated100Frontier7099 := by
  obtain ⟨X, t, hm, -, hd, hf⟩ := witness
  exact ⟨X, t, hm, hd, hf⟩

/-- TBE-OP-6547. The wedge construction supplies the strongly infinite-dimensional profile. -/
public theorem op6547 : PolishProfile1001110000011000001000000000000 :=
  Solutions.AgyProfilesPolishEquiv.op4947_iff_op6547.mp witness

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
