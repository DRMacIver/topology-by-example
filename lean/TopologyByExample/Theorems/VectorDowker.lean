/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VectorOrbits
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.CountableClosedMetacompactCover
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import Mathlib.Topology.Order.Compact
import TopologyByExample.Theorems.CompatibleGroupSeparation
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Countable paracompactness of normal real topological vector spaces

A scalar function that respects short translations along a line gives a closed
product neighbourhood with an interval factor. Apply Dowker's criterion twice
and cover the space by countably many dilates of this neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology Set Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Product

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

private theorem bump_away (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ g : E → ℝ, Continuous g ∧ ∀ᶠ x in 𝓝 (0 : E), g x < 1 / 4 ∧
      ∀ t : ℝ, 2 ≤ |t| → |t| ≤ 4 → 3 / 4 < g (x - t • v) := by
  let K := {t : ℝ | 2 ≤ |t| ∧ |t| ≤ 4}
  have hk : IsCompact K := by
    have he : K = Icc (-4 : ℝ) 4 ∩ {t | 2 ≤ |t|} := by
      ext
      simp [K, abs_le, and_comm]
    rw [he]
    exact isCompact_Icc.inter_right (isClosed_le continuous_const continuous_id.abs)
  obtain ⟨W, hW, hw, hv⟩ := hv
  obtain ⟨D, T, hD, _, hd, ht, hs⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (0 : E))) (isCompact_Icc (a := (-1 : ℝ)) (b := 1))
    (hW.preimage (continuous_snd.smul continuous_fst)) (by
      rintro ⟨x, t⟩ ⟨hx, _⟩
      obtain rfl := mem_singleton_iff.mp hx
      change t • (0 : E) ∈ W
      rwa [smul_zero])
  have : RealVectorTopologySpace E := ⟨⟨_, _, inferInstance, inferInstance⟩⟩
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  obtain ⟨u, hu, huZ, hu1⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (0 : E) D hD (hd rfl)
  let g (x : E) := (u x).val
  have hg : Continuous g := continuous_subtypeVal.comp hu
  have h0 (t : ℝ) (h : t ∈ K) : g (0 - t • v) = 1 := by
    have ht' : 2 ≤ |t| := h.1
    have hn : -t ≠ 0 := neg_ne_zero.mpr (abs_pos.mp (by linarith))
    have hit : (-t)⁻¹ ∈ Icc (-1 : ℝ) 1 := by
      apply abs_le.mp
      rw [abs_inv, abs_neg]
      exact inv_le_one_of_one_le₀ (by linarith)
    have hne : (0 : E) - t • v ∉ D := by
      intro he
      have hmem : (-t)⁻¹ • ((0 : E) - t • v) ∈ W :=
        hs (a := (0 - t • v, (-t)⁻¹)) ⟨he, ht hit⟩
      rw [zero_sub, ← neg_smul, inv_smul_smul₀ hn] at hmem
      exact hv hmem
    exact congrArg Subtype.val (show u _ = (1 : I) from hu1 hne)
  have hu : IsOpen {p : E × ℝ | 3 / 4 < g (p.1 - p.2 • v)} :=
    isOpen_lt continuous_const (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const)))
  obtain ⟨U, _, ho, _, hu0, ht, hsub⟩ := generalized_tube_lemma isCompact_singleton hk hu
    (show ({0} : Set E) ×ˢ K ⊆ _ from by
      rintro ⟨x, t⟩ ⟨hx, ht⟩
      obtain rfl := mem_singleton_iff.mp hx
      change 3 / 4 < g (0 - t • v)
      rw [h0 t ht]
      norm_num)
  have hg0 : g 0 < 1 / 4 := by norm_num [g, huZ]
  refine ⟨g, hg, ?_⟩
  filter_upwards [ho.mem_nhds (hu0 rfl),
    (isOpen_lt hg continuous_const).mem_nhds hg0] with x hx hgx
  exact ⟨hgx, fun t h₁ h₂ ↦ hsub (a := (x, t)) ⟨hx, ht ⟨h₁, h₂⟩⟩⟩

/-- A continuous real coordinate, respecting translations of size at most one
along a vector distinguishable from the origin. -/
theorem local_coordinate (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ F : E → ℝ, Continuous F ∧ F 0 = 1 / 2 ∧ ∀ᶠ x in 𝓝 (0 : E),
      ∀ s : ℝ, |s| ≤ 1 → F (x + s • v) = F x + s := by
  obtain ⟨g, hg, hn⟩ := bump_away v hv
  let P (x : E) (t : ℝ) := t - 8 * g (x - t • v)
  let K := Icc (-3 : ℝ) 3
  let f (x : E) := sSup (P x '' K)
  have hp : Continuous (Function.uncurry P) :=
    continuous_snd.sub (continuous_const.mul (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const))))
  have hc : Continuous f := isCompact_Icc.continuous_sSup hp
  have mx (x) : ∃ t ∈ K, f x = P x t ∧ ∀ s ∈ K, P x s ≤ P x t :=
    isCompact_Icc.exists_sSup_image_eq_and_ge (nonempty_Icc.mpr (by norm_num))
      (hp.comp (Continuous.prodMk_right x)).continuousOn
  refine ⟨fun x ↦ f x - f 0 + 1 / 2, (hc.sub continuous_const).add continuous_const, by ring, ?_⟩
  filter_upwards [hn] with x hx
  have good (s : ℝ) (hs : |s| ≤ 1) :
      ∃ r : ℝ, |r| < 2 ∧ f (x + s • v) = P x r + s := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hh := hm s (abs_le.mp (show |s| ≤ 3 by linarith))
    have eq : x + s • v - t • v = x - (t - s) • v := by rw [sub_smul]; abel
    unfold P at hh he
    rw [add_sub_cancel_right, eq] at hh
    have hts : |t - s| < 2 := by
      by_contra! hh'
      have hb : |t - s| ≤ 4 := by
        have := abs_le.mpr (show -3 ≤ t ∧ t ≤ 3 from ht)
        linarith [abs_sub_le t 0 s, show |t-0| = |t| by simp, show |0-s| = |s| by simp]
      linarith [hx.1, hx.2 _ hh' hb, (abs_le.mp hs).1, ht.2]
    exact ⟨t - s, hts, by rw [he, eq]; unfold P; ring⟩
  have bound (s r : ℝ) (hs : |s| ≤ 1) (hr : |r| < 2) :
      P x r + s ≤ f (x + s • v) := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hsr : |s + r| ≤ 3 := by linarith [abs_add_le s r]
    rw [he]
    refine le_trans (le_of_eq ?_) (hm (s + r) (abs_le.mp hsr))
    unfold P
    rw [add_smul, show x + s • v - (s • v + r • v) = x - r • v by abel]
    ring
  intro s hs
  obtain ⟨r, hr, he⟩ := good s hs
  obtain ⟨b, hb, he'⟩ := good 0 (by simp)
  have hf := bound 0 r (by simp) hr
  have hf' := bound s b hs hb
  simp only [zero_smul, add_zero] at hf he'
  linarith

/-- An interval factor on a closed neighbourhood of zero. -/
theorem interval_neighbourhood [NontrivialTopology E] :
    ∃ (B : Set E) (i : B × I → E), IsClosed B ∧ IsClosedEmbedding i ∧ range i ∈ 𝓝 0 := by
  obtain ⟨v, hv⟩ : ∃ v : E, ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W := by
    by_contra! h
    apply NontrivialTopology.ne_top E
    apply top_unique
    intro A ha
    rw [TopologicalSpace.isOpen_top_iff]
    rcases A.eq_empty_or_nonempty with he | ⟨a, ha'⟩
    · exact Or.inl he
    right
    refine eq_univ_of_forall fun x ↦ ?_
    have hm : a + (x - a) ∈ A := h (x - a) _ (ha.preimage
      (continuous_const.add continuous_id)) (by change a + 0 ∈ A; simpa using ha')
    simpa [add_comm] using hm
  obtain ⟨F, hF, h0, hn⟩ := local_coordinate v hv
  let B := {y : E | ∀ s : I, F (y + (s : ℝ) • v) = s}
  have hb : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun s ↦ isClosed_eq
      (hF.comp (continuous_id.add continuous_const)) continuous_const
  let i (p : B × I) := p.1.val + (p.2 : ℝ) • v
  let j (x : E) := (x - F x • v, F x)
  have hi : Continuous i := (continuous_subtypeVal.comp continuous_fst).add
    ((continuous_subtypeVal.comp continuous_snd).smul continuous_const)
  have hj : Continuous j := (continuous_id.sub (hF.smul continuous_const)).prodMk hF
  have he : j ∘ i = Prod.map Subtype.val Subtype.val := by
    funext ⟨y, s⟩
    simp [j, i, y.property s]
  have hr : range i = j ⁻¹' (B ×ˢ Icc 0 1) := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩
      change (j ∘ i) p ∈ B ×ˢ Icc 0 1
      rw [he]
      exact ⟨p.1.property, p.2.property⟩
    · rintro ⟨hy, ht⟩
      exact ⟨(⟨x - F x • v, hy⟩, ⟨F x, ht⟩), sub_add_cancel x _⟩
  refine ⟨B, i, hb, ⟨IsEmbedding.of_comp hi hj ?_, ?_⟩, ?_⟩
  · rw [he]
    exact IsEmbedding.prodMap IsEmbedding.subtypeVal IsEmbedding.subtypeVal
  · rw [hr]
    exact (hb.prod isClosed_Icc).preimage hj
  · rw [hr]
    have hm : ∀ᶠ x in 𝓝 (0 : E), F x ∈ Ioo 0 1 :=
      (isOpen_Ioo.preimage hF).mem_nhds (by simp [h0]; norm_num)
    filter_upwards [hm, hn] with x hx h
    refine ⟨?_, Ioo_subset_Icc_self hx⟩
    intro t
    change F (x - F x • v + (t : ℝ) • v) = t
    have ht : |(t : ℝ) - F x| ≤ 1 := by
      rw [abs_le]
      constructor <;> linarith [hx.1, hx.2, t.property.1, t.property.2]
    rw [show x - F x • v + (t : ℝ) • v = x + ((t : ℝ) - F x) • v by rw [sub_smul]; abel,
      h _ ht]
    ring

private theorem countable_dilates [NormalSpace E] [NontrivialTopology E] :
    CountablyParacompactSpace E := by
  obtain ⟨B, i, hb, hi, hn⟩ := interval_neighbourhood (E := E)
  have : NormalSpace B := hb.isClosedEmbedding_subtypeVal.normalSpace
  have : NormalSpace (B × I) := hi.normalSpace
  have : CountablyParacompactSpace B :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  have : NormalSpace (B × I × I) := normalSpace_prod_of_countablyParacompactSpace
  have : NormalSpace ((B × I) × I) :=
    (Homeomorph.prodAssoc B I I).isClosedEmbedding.normalSpace
  have : CountablyParacompactSpace (B × I) :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  let d (n : ℕ) : B × I → E :=
    Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity) ∘ i
  have hd (n) : IsClosedEmbedding (d n) :=
    (Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity)).isClosedEmbedding.comp hi
  have : CountablyMetacompactSpace E := by
    refine countablyMetacompactSpace_of_countable_closed_cover (fun n ↦ range (d n))
      (fun n ↦ (hd n).isClosed_range) (eq_univ_of_forall fun x ↦ ?_) fun n ↦ ?_
    · have ht : Tendsto (fun n : ℕ ↦ (1 / ((n : ℝ) + 1)) • x) atTop (𝓝 (0 : E)) := by
        simpa only [zero_smul] using
          ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul (tendsto_const_nhds (x := x)))
      obtain ⟨n, y, hy⟩ := (ht.eventually hn).exists
      refine mem_iUnion.mpr ⟨n, y, ?_⟩
      change ((n : ℝ) + 1) • i y = x
      rw [hy, one_div, smul_inv_smul₀ (by positivity)]
    · have : CountablyParacompactSpace (range (d n)) :=
        (hd n).isEmbedding.toHomeomorph.symm.isClosedEmbedding.countablyParacompactSpace
      infer_instance
  exact countablyParacompactSpace_of_normal_countablyMetacompact

end Product

/-- No normal real topological vector space is Dowker. -/
theorem countably_paracompact [NormalSpace E] [h : RealVectorTopologySpace E] :
    CountablyParacompactSpace E := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  rcases indiscrete_or_nontrivial E with h | h
  · infer_instance
  · exact countable_dilates

end TopologyByExample.RealVectorTopologySpace
