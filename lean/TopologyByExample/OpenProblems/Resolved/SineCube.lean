/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.TinyBundle013
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic

/-!
# An image of the sine curve that contains an indecomposable continuum

Every nondegenerate subcontinuum of the closed topologist's sine curve is decomposable, since it is
cut by a point. A path `γ` which fills the Hilbert cube gives the map `(t, s) ↦ (t, γ s)` of the
sine curve onto the union of a ray and a Hilbert cube, in which each continuum that joins the end of
the ray to the cube contains the whole cube, and therefore an indecomposable continuum. So the image
is not λ-connected, if this word means that any two points lie in a hereditarily decomposable
subcontinuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SineCube

/-- A continuum that is cut by a point is decomposable. -/
private theorem decomposable {M : Type} [TopologicalSpace M] (hM : IsContinuum M) {g : M → ℝ}
    (hg : Continuous g) {c : ℝ} (hc : ∀ x y, g x = c → g y = c → x = y) {a b : M} (ha : g a < c)
    (hb : c < g b) : IsDecomposableContinuum M := by
  have h1 : CompactSpace M := hM.2.1
  have h2 : ConnectedSpace M := hM.2.2.1
  obtain ⟨m, hm⟩ : ∃ m, g m = c := mem_range_of_exists_le_of_exists_ge hg ⟨a, ha.le⟩ ⟨b, hb.le⟩
  refine ⟨hM, {x | g x ≤ c}, {x | c ≤ g x}, (isClosed_le hg continuous_const).isCompact, ?_,
    fun h ↦ ?_, (isClosed_le continuous_const hg).isCompact, ?_, fun h ↦ ?_, ?_⟩
  · have h3 : Continuous fun x ↦ if g x ≤ c then x else m :=
      continuous_id.if_le continuous_const hg continuous_const fun x hx ↦ hc _ _ hx hm
    convert! isConnected_range h3 using 1
    ext x
    constructor
    · intro hx; exact ⟨x, ite_eq_left hx⟩
    · rintro ⟨y, rfl⟩
      by_cases hy : g y ≤ c
      · simp only [hy, ite_true]; exact hy
      · simp only [hy, ite_false]; exact hm.le
  · exact absurd (h ▸ mem_univ b : b ∈ {x | g x ≤ c}) (not_le.2 hb)
  · have h3 : Continuous fun x ↦ if c ≤ g x then x else m :=
      continuous_id.if_le continuous_const continuous_const hg fun x hx ↦ hc _ _ hx.symm hm
    convert! isConnected_range h3 using 1
    ext x
    constructor
    · intro hx; exact ⟨x, ite_eq_left hx⟩
    · rintro ⟨y, rfl⟩
      by_cases hy : c ≤ g y
      · simp only [hy, ite_true]; exact hy
      · simp only [hy, ite_false]; exact hm.ge
  · exact absurd (h ▸ mem_univ a : a ∈ {x | c ≤ g x}) (not_le.2 ha)
  · exact eq_univ_of_forall fun x ↦ le_total (g x) c

/-- The closed topologist's sine curve. -/
private def C : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 ∈ Icc (-1 : ℝ) 1 ∧ (p.1 = 0 ∨ p.2 = Real.sin (1 / p.1))}

private theorem isClosed_C : IsClosed C := by
  have h1 : IsClosed {p : ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 1} := isClosed_Icc.preimage continuous_fst
  have h2 : IsClosed {p : ℝ × ℝ | p.2 ∈ Icc (-1 : ℝ) 1} := isClosed_Icc.preimage continuous_snd
  have h3 : C = {p : ℝ × ℝ | p.1 ∈ Icc (0 : ℝ) 1} ∩ ({p : ℝ × ℝ | p.2 ∈ Icc (-1 : ℝ) 1} ∩
    {p : ℝ × ℝ | p.1 = 0 ∨ p.2 = Real.sin (1 / p.1)}) := rfl
  rw [h3]
  refine h1.inter (h2.inter ?_)
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  replace hp : p ∈ closure {p : ℝ × ℝ | p.1 = 0 ∨ p.2 = Real.sin (1 / p.1)} := hp
  change p.1 = 0 ∨ p.2 = Real.sin (1 / p.1)
  by_contra hcon
  have h0 : p.1 ≠ 0 := fun h ↦ hcon (Or.inl h)
  have hne : p.2 - Real.sin (1 / p.1) ≠ 0 := fun h ↦ hcon (Or.inr (sub_eq_zero.1 h))
  have hcont : ContinuousAt (fun p : ℝ × ℝ ↦ p.2 - Real.sin (1 / p.1)) p := by
    fun_prop (disch := exact h0)
  have h1 : ∀ᶠ q : ℝ × ℝ in 𝓝 p, q.1 ≠ 0 ∧ q.2 - Real.sin (1 / q.1) ≠ 0 :=
    (continuousAt_fst.eventually_ne h0).and (hcont.eventually_ne hne)
  obtain ⟨q, hq, hq'⟩ := (mem_closure_iff_frequently.1 hp |>.and_eventually h1).exists
  rcases hq with h | h
  · exact hq'.1 h
  · exact hq'.2 (sub_eq_zero.2 h)

private theorem isCompact_C : IsCompact C :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_C fun _ hp ↦
    mk_mem_prod hp.1 hp.2.1

/-- The curve comes back to each height arbitrarily near to the limit segment. -/
private theorem exists_seq {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) :
    ∃ t : ℕ → ℝ, (∀ n, t n ∈ Ioo (0 : ℝ) 1) ∧ (∀ n, Real.sin (1 / t n) = s) ∧
      Tendsto t atTop (𝓝 0) := by
  have h1 (n : ℕ) : (n : ℝ) + 1 < Real.arcsin s + (n + 1 : ℕ) * (2 * Real.pi) := by
    have h2 := Real.neg_pi_div_two_le_arcsin s
    have h3 := Real.pi_gt_d2
    have h4 : (0 : ℝ) ≤ n := n.cast_nonneg
    push_cast
    nlinarith
  have h0 (n : ℕ) : (0 : ℝ) < n + 1 := by positivity
  refine ⟨fun n ↦ (Real.arcsin s + (n + 1 : ℕ) * (2 * Real.pi))⁻¹, fun n ↦ ⟨?_, ?_⟩, fun n ↦ ?_, ?_⟩
  · exact inv_pos.2 ((h0 n).trans (h1 n))
  · refine inv_lt_one_of_one_lt₀ (lt_of_le_of_lt ?_ (h1 n))
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  · rw [one_div, inv_inv, Real.sin_add_nat_mul_two_pi, Real.sin_arcsin hs.1 hs.2]
  · refine tendsto_inv_atTop_zero.comp (tendsto_atTop_mono (fun n ↦ (h1 n).le) ?_)
    exact tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop

private theorem isConnected_C : IsConnected C := by
  have hmem {t : ℝ} (ht : t ∈ Ioc (0 : ℝ) 1) : (t, Real.sin (1 / t)) ∈ C :=
    ⟨⟨ht.1.le, ht.2⟩, Real.sin_mem_Icc _, Or.inr rfl⟩
  have hG : IsPreconnected ((fun t : ℝ ↦ (t, Real.sin (1 / t))) '' Ioc 0 1) := by
    refine isPreconnected_Ioc.image _ (continuousOn_id.prodMk ?_)
    exact Real.continuous_sin.comp_continuousOn
      (continuousOn_const.div continuousOn_id fun t ht ↦ ht.1.ne')
  refine ⟨⟨_, hmem (right_mem_Ioc.2 one_pos)⟩, hG.subset_closure ?_ ?_⟩
  · rintro _ ⟨t, ht, rfl⟩; exact hmem ht
  · rintro ⟨t, s⟩ ⟨ht, hs, h⟩
    by_cases h0 : t = 0
    · subst h0
      obtain ⟨u, hu, hus, hul⟩ := exists_seq hs
      refine mem_closure_of_tendsto (hul.prodMk_nhds (tendsto_const_nhds (x := s)))
        (Eventually.of_forall fun n ↦ ⟨u n, ⟨(hu n).1, (hu n).2.le⟩, ?_⟩)
      simp only [hus n]
    · refine subset_closure ⟨t, ⟨lt_of_le_of_ne ht.1 (Ne.symm h0), ht.2⟩, ?_⟩
      exact Prod.ext rfl (h.resolve_left h0).symm

/-- Continua that embed in the sine curve are hereditarily decomposable. -/
private theorem hereditarily {Z : Type} [TopologicalSpace Z] (hZ : IsContinuum Z) {j : Z → ℝ × ℝ}
    (hj : Continuous j) (hinj : Injective j) (hC : ∀ z, j z ∈ C) :
    IsHereditarilyDecomposable Z := by
  refine ⟨hZ, fun S hS hSc hSn ↦ ?_⟩
  have : T2Space Z := hZ.2.2.2
  have hSC : IsContinuum ↥S := ⟨nontrivial_coe_sort.2 hSn, isCompact_iff_compactSpace.1 hS,
    isConnected_iff_connectedSpace.1 hSc, inferInstance⟩
  have hj1 : Continuous fun x : S ↦ (j x).1 := by fun_prop
  have hj2 : Continuous fun x : S ↦ (j x).2 := by fun_prop
  have key {g : S → ℝ} (hg : Continuous g) {a b : S} (hab : g a ≠ g b)
      (h : ∀ c, min (g a) (g b) < c → ∀ x y : S, g x = c → g y = c → x = y) :
      IsDecomposableContinuum ↥S := by
    rcases lt_or_gt_of_ne hab with hlt | hlt
    · exact decomposable hSC hg (h ((g a + g b) / 2) (by rw [min_eq_left hlt.le]; linarith))
        (a := a) (b := b) (by linarith) (by linarith)
    · exact decomposable hSC hg (h ((g a + g b) / 2) (by rw [min_eq_right hlt.le]; linarith))
        (a := b) (b := a) (by linarith) (by linarith)
  obtain ⟨a, b, hab⟩ := (nontrivial_coe_sort.2 hSn).exists_pair_ne
  have hext {x y : S} (h1 : (j x).1 = (j y).1) (h2 : (j x).2 = (j y).2) : x = y :=
    Subtype.ext (hinj (Prod.ext h1 h2))
  by_cases h0 : (j a).1 = (j b).1
  · by_cases h1 : (j a).1 = 0
    · by_cases hall : ∀ x : S, (j x).1 = 0
      · exact key hj2 (a := a) (b := b) (fun h ↦ hab (hext h0 h)) fun c _ x y hx hy ↦
          hext ((hall x).trans (hall y).symm) (hx.trans hy.symm)
      · push Not at hall
        obtain ⟨x, hx⟩ := hall
        refine key hj1 (a := a) (b := x) (fun h ↦ hx (h ▸ h1)) fun c hc y z hy hz ↦ ?_
        have hc0 : 0 < c := lt_of_le_of_lt (le_min (hC _).1.1 (hC _).1.1) hc
        refine hext (hy.trans hz.symm) ?_
        rw [(hC y).2.2.resolve_left (by rw [hy]; exact hc0.ne'),
          (hC z).2.2.resolve_left (by rw [hz]; exact hc0.ne'), hy, hz]
    · refine absurd (hext h0 ?_) hab
      rw [(hC a).2.2.resolve_left h1, (hC b).2.2.resolve_left (h0 ▸ h1), h0]
  · refine key hj1 (a := a) (b := b) h0 fun c hc y z hy hz ↦ ?_
    have hc0 : 0 < c := lt_of_le_of_lt (le_min (hC _).1.1 (hC _).1.1) hc
    refine hext (hy.trans hz.symm) ?_
    rw [(hC y).2.2.resolve_left (by rw [hy]; exact hc0.ne'),
      (hC z).2.2.resolve_left (by rw [hz]; exact hc0.ne'), hy, hz]

/-- The Hilbert cube. -/
private abbrev Q : Type := ℕ → I

/-- A path that fills the Hilbert cube. -/
private theorem exists_filling :
    ∃ γ : ℝ → Q, Continuous γ ∧ ∀ q, ∃ s ∈ Icc (-1 : ℝ) 1, γ s = q := by
  obtain ⟨h, hh, hs⟩ : ∃ h : (ℕ → Bool) → Q, Continuous h ∧ Surjective h := by
    let _ : MetricSpace Q := metrizableSpaceMetric Q
    exact exists_nat_bool_continuous_surjective_of_compact Q
  let e := cantorSetHomeomorphNatToBool
  obtain ⟨γ, hγ⟩ := ContinuousMap.exists_restrict_eq isClosed_cantorSet
    (⟨fun x ↦ h (e x), hh.comp e.continuous⟩ : C(cantorSet, Q))
  refine ⟨γ, γ.continuous, fun q ↦ ?_⟩
  obtain ⟨z, rfl⟩ := hs q
  refine ⟨e.symm z, ?_, ?_⟩
  · have h1 := cantorSet_subset_unitInterval (e.symm z).property
    exact ⟨by linarith [h1.1], h1.2⟩
  · have h1 := DFunLike.congr_fun hγ (e.symm z)
    change γ (e.symm z) = h (e (e.symm z)) at h1
    rw [h1, e.apply_symm_apply]

/-- **TBE-OP-4682.** Continuous images of λ-connected plane continua need not be λ-connected, in the
sense that any two points lie in a hereditarily decomposable subcontinuum. -/
public theorem op4682 :
    ¬ PearlTopologyProceedings1.PearlG09ContinuousImageLambdaConnectedPlaneCont := by
  intro H
  obtain ⟨γ, hγ, hfill⟩ := exists_filling
  let F : ℝ × ℝ → ℝ × Q := fun p ↦ (p.1, γ p.2)
  have hF : Continuous F := by fun_prop
  let Y : Set (ℝ × Q) := F '' C
  let f : ↥C → ↥Y := fun p ↦ ⟨F p, mem_image_of_mem F p.property⟩
  have hf : Continuous f := Continuous.subtype_mk (hF.comp continuous_subtypeVal) _
  have hfs : Surjective f := by
    rintro ⟨_, p, hp, rfl⟩; exact ⟨⟨p, hp⟩, rfl⟩
  have hzero (q : Q) : ((0 : ℝ), q) ∈ Y := by
    obtain ⟨s, hs, rfl⟩ := hfill q
    exact ⟨(0, s), ⟨⟨le_rfl, zero_le_one⟩, hs, Or.inl rfl⟩, rfl⟩
  have hYC : IsMetricContinuum ↥Y := by
    refine ⟨⟨⟨⟨(0, fun _ ↦ 0), hzero _⟩, ⟨(0, fun _ ↦ 1), hzero _⟩, fun h ↦ ?_⟩,
      isCompact_iff_compactSpace.1 (isCompact_C.image hF),
      isConnected_iff_connectedSpace.1 (isConnected_C.image _ hF.continuousOn), inferInstance⟩,
      inferInstance⟩
    have h1 := congrFun (congrArg (fun z : ↥Y ↦ z.val.2) h) 0
    exact zero_ne_one h1
  have hCC : IsContinuum ↥C := by
    refine ⟨⟨⟨(0, 0), ⟨⟨le_rfl, zero_le_one⟩, ⟨by norm_num, by norm_num⟩, Or.inl rfl⟩⟩,
      ⟨(0, 1), ⟨⟨le_rfl, zero_le_one⟩, ⟨by norm_num, by norm_num⟩, Or.inl rfl⟩⟩, fun h ↦ ?_⟩,
      isCompact_iff_compactSpace.1 isCompact_C, isConnected_iff_connectedSpace.1 isConnected_C,
      inferInstance⟩
    exact zero_ne_one (congrArg (fun z : ↥C ↦ z.val.2) h)
  have hlam := H C ↥Y f ⟨⟨hCC, inferInstance⟩, fun x y hxy ↦ by
    have h1 := hCC.2.1
    have h2 := hCC.2.2.1
    refine ⟨univ, isCompact_univ, isConnected_univ, mem_univ _, mem_univ _, ?_⟩
    refine hereditarily ⟨nontrivial_coe_sort.2 ⟨x, mem_univ _, y, mem_univ _, hxy⟩,
      isCompact_iff_compactSpace.1 isCompact_univ,
      isConnected_iff_connectedSpace.1 isConnected_univ, inferInstance⟩
      (j := fun z ↦ z.val.val) (by fun_prop) (fun a b h ↦ Subtype.ext (Subtype.ext h))
      fun z ↦ z.val.property⟩ hYC hf hfs
  -- a continuum that joins the end of the ray to the cube contains the cube
  let y₁ : ↥Y := f ⟨(1, Real.sin (1 / 1)), ⟨⟨zero_le_one, le_rfl⟩, Real.sin_mem_Icc _, Or.inr rfl⟩⟩
  let y₀ : ↥Y := ⟨(0, fun _ ↦ 0), hzero _⟩
  obtain ⟨L, hL, hLc, h1, h0, hLd⟩ := hlam.2 y₁ y₀ fun h ↦
    one_ne_zero (congrArg (fun z : ↥Y ↦ z.val.1) h)
  have hLcube (q : Q) : (⟨(0, q), hzero q⟩ : ↥Y) ∈ L := by
    obtain ⟨s, hs, rfl⟩ := hfill q
    obtain ⟨t, ht, hts, htl⟩ := exists_seq hs
    have hmem (n : ℕ) : ∃ z ∈ L, z.val = (t n, γ s) := by
      obtain ⟨z, hz, hz1⟩ := hLc.isPreconnected.intermediate_value h0 h1
        (f := fun z : ↥Y ↦ z.val.1) (by fun_prop)
        (show t n ∈ Icc (0 : ℝ) 1 from ⟨(ht n).1.le, (ht n).2.le⟩)
      refine ⟨z, hz, ?_⟩
      obtain ⟨p, hp, hpz⟩ := z.property
      have hp1 : p.1 = t n := by rw [← hz1]; exact congrArg Prod.fst hpz
      have hp2 := hp.2.2.resolve_left (by rw [hp1]; exact (ht n).1.ne')
      rw [hp1, hts n] at hp2
      rw [← hpz]
      simp only [F, hp1, hp2]
    choose z hz hzv using hmem
    refine hL.isClosed.mem_of_tendsto (f := z) (b := atTop) (tendsto_subtype_rng.2 ?_)
      (Eventually.of_forall hz)
    simp only [hzv]
    exact htl.prodMk_nhds tendsto_const_nhds
  -- the bucket handle
  let φ : BucketHandle.Space → ↥L := fun x ↦ ⟨⟨(0, x.val), hzero _⟩, hLcube _⟩
  have hφ : Continuous φ := by fun_prop
  have hφi : Injective φ := fun x y h ↦
    Subtype.ext (congrArg (fun z : ↥L ↦ z.val.val.2) h)
  have hdec := hLd.2 (range φ) (isCompact_range hφ) (isConnected_range hφ) (by
    obtain ⟨x, y, hxy⟩ := exists_pair_ne BucketHandle.Space
    exact ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, fun h ↦ hxy (hφi h)⟩)
  obtain ⟨-, A, B, hA, hAc, hAu, hB, hBc, hBu, hAB⟩ := hdec
  let e : BucketHandle.Space ≃ₜ ↥(range φ) := (hφ.isClosedEmbedding hφi).isEmbedding.toHomeomorph
  have hu {D : Set ↥(range φ)} (h : e.symm '' D = univ) : D = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hyx⟩ : e.symm x ∈ e.symm '' D := h ▸ mem_univ _
    rwa [← e.symm.injective hyx]
  rcases BucketHandle.indecomposable (e.symm '' A) (e.symm '' B) (hA.image e.symm.continuous)
    (hAc.isPreconnected.image _ e.symm.continuous.continuousOn) (hB.image e.symm.continuous)
    (hBc.isPreconnected.image _ e.symm.continuous.continuousOn)
    (by rw [← image_union, hAB, image_univ, e.symm.surjective.range_eq]) with h | h
  · exact hAu (hu h)
  · exact hBu (hu h)

end TopologyByExample.OpenProblems.Resolved.SineCube
