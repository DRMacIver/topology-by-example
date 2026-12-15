/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Theorems.MetricRealcompactness
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.CardinalityBounds

/-!
# A meagre realcompact space with a dispersion point

Let `E` be the complete Erdős space with its point at infinity `p`, a connected separable metric
space in which `p` is a dispersion point. The witness is the subspace of `E × ℝ` of the points
`(e, dist e p * q)` with `q` rational. For each rational `q` the points with second coordinate
`dist e p * q` form a closed copy `C q` of `E` through `(p, 0)`, so the witness is connected.

Away from `(p, 0)` the continuous maps `(e, t) ↦ t / dist e p` (with rational values) and
`(e, t) ↦ e` (with values in `E \ {p}`) separate points and have totally disconnected targets, so
`(p, 0)` is a dispersion point. Each copy `C q` is closed with empty interior, since changing `q`
slightly, or moving `e` towards `p` on another copy, approaches every point from outside `C q`; so
the witness is a countable union of nowhere dense sets. It is a separable metric space of
cardinality at most `𝔠`, hence realcompact.

The declarations are in the namespace `TopologyByExample.RationalSlopeErdos`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.RationalSlopeErdos

/-- The complete Erdős space with its point at infinity. -/
abbrev E : Type := CompleteErdosInfinity

/-- The point at infinity. -/
noncomputable abbrev p : E := CompleteErdosInfinity.point

/-- The points `(e, dist e p * q)` with `q` rational. -/
def carrier : Set (E × ℝ) := {z | ∃ q : ℚ, z.2 = dist z.1 p * q}

/-- The witness. -/
abbrev Space : Type := carrier

/-- The copy of `E` with ratio `q`. -/
noncomputable def copy (q : ℚ) (e : E) : Space := ⟨(e, dist e p * q), q, rfl⟩

/-- Each copy is a continuous image of `E`. -/
theorem continuous_copy (q : ℚ) : Continuous (copy q) :=
  (continuous_id.prodMk ((continuous_id.dist continuous_const).mul continuous_const)).subtype_mk _

/-- The common point of all copies. -/
noncomputable def tip : Space := copy 0 p

/-- All copies pass through the tip. -/
theorem copy_p (q : ℚ) : copy q p = tip := by
  simp [copy, tip]

/-- The point at infinity is not isolated in `E`. -/
theorem p_mem_closure : p ∈ closure ({p}ᶜ : Set E) := by
  by_contra h
  have hopen : IsOpen ({p} : Set E) := by
    rw [← compl_compl ({p} : Set E), isOpen_compl_iff, ← closure_eq_iff_isClosed]
    refine (closure_minimal subset_rfl ?_).antisymm subset_closure
    rw [← isOpen_compl_iff, compl_compl, isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff] at hx
    subst hx
    rw [mem_closure_iff_nhds] at h
    push Not at h
    obtain ⟨t, ht, hte⟩ := h
    exact mem_of_superset ht fun y hy ↦ by
      by_contra hyp
      exact (eq_empty_iff_forall_notMem.1 hte) y ⟨hy, hyp⟩
  have := (isClopen_iff.1 ⟨isClosed_singleton, hopen⟩).resolve_left (singleton_nonempty p).ne_empty
  have hx : CompleteErdosInfinity.ofErdos 0 ∈ ({p} : Set E) := this ▸ mem_univ _
  exact CompleteErdosInfinity.ofErdos_ne_point 0 hx

/-- The witness is the union of the copies. -/
theorem iUnion_range_copy : ⋃ q : ℚ, range (copy q) = Set.univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨⟨e, t⟩, q, hq⟩ := z
  exact mem_iUnion.2 ⟨q, e, Subtype.ext (Prod.ext rfl hq.symm)⟩

/-- The witness is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  refine ⟨?_⟩
  rw [← iUnion_range_copy]
  exact isPreconnected_iUnion ⟨tip, mem_iInter.2 fun q ↦ ⟨p, copy_p q⟩⟩
    fun q ↦ isPreconnected_range (continuous_copy q)

/-- Away from the tip, the first coordinate differs from `p`. -/
theorem fst_ne_p {z : Space} (hz : z ≠ tip) : z.val.1 ≠ p := by
  intro h
  obtain ⟨⟨e, t⟩, q, hq⟩ := z
  simp only at h hq
  subst h
  exact hz (Subtype.ext (Prod.ext rfl (by simpa [tip, copy] using hq)))

/-- The complement of the tip is totally disconnected. -/
theorem isTotallyDisconnected_compl_tip : IsTotallyDisconnected ({tip}ᶜ : Set Space) := by
  intro A hA hpre
  -- the ratio is constant on `A`
  let r : Space → ℝ := fun z ↦ z.val.2 / dist z.val.1 p
  have hr : ContinuousOn r {tip}ᶜ := by
    refine ContinuousOn.div (continuous_snd.comp continuous_subtypeVal).continuousOn
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn ?_
    intro z hz
    exact dist_ne_zero.2 (fst_ne_p hz)
  have hrat : r '' A ⊆ range ((↑) : ℚ → ℝ) := by
    rintro _ ⟨z, hzA, rfl⟩
    obtain ⟨⟨e, t⟩, q, hq⟩ := z
    have hne : dist e p ≠ 0 := dist_ne_zero.2 (fst_ne_p (hA hzA))
    refine ⟨q, ?_⟩
    simp only [r] at hq ⊢
    rw [hq, mul_div_cancel_left₀ _ hne]
  have hrsub : (r '' A).Subsingleton :=
    (countable_range ((↑) : ℚ → ℝ)).isTotallyDisconnected _ hrat ((hpre.image r (hr.mono hA)))
  -- the first coordinate is constant on `A`
  have hfsub : ((fun z : Space ↦ z.val.1) '' A).Subsingleton :=
    CompleteErdosInfinity.isTotallyDisconnected_compl_point _
      (by rintro _ ⟨z, hzA, rfl⟩; exact fst_ne_p (hA hzA))
      (hpre.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  intro z hz w hw
  have h1 : z.val.1 = w.val.1 := hfsub ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have h2 : r z = r w := hrsub ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have hne : dist z.val.1 p ≠ 0 := dist_ne_zero.2 (fst_ne_p (hA hz))
  simp only [r, h1] at h2
  rw [← h1] at h2
  refine Subtype.ext (Prod.ext h1 ?_)
  have := congrArg (· * dist z.val.1 p) h2
  simpa [div_mul_cancel₀ _ hne] using this

/-- The tip is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint Space :=
  { preconnectedSpace with exists_point := ⟨tip, isTotallyDisconnected_compl_tip⟩ }

/-- The witness is realcompact. -/
theorem realcompactSpace : RealcompactSpace Space := by
  refine realcompactSpace_of_metrizable_of_belowMeasurable (BelowMeasurable.two_continuum ?_)
  exact cardinal_mk_le_continuum_of_secondCountable_t0.trans (cantor 𝔠).le

/-- Each copy is closed with empty interior. -/
theorem isNowhereDense_range_copy (q : ℚ) : IsNowhereDense (range (copy q)) := by
  have hrange : range (copy q) = {z : Space | z.val.2 = dist z.val.1 p * q} := by
    ext z
    refine ⟨?_, fun h ↦ ⟨z.val.1, Subtype.ext (Prod.ext rfl h.symm)⟩⟩
    rintro ⟨e, rfl⟩
    rfl
  have hcl : IsClosed (range (copy q)) := by
    rw [hrange]
    exact isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (((continuous_fst.comp continuous_subtypeVal).dist continuous_const).mul continuous_const)
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨W, hWsub, hWo, hzW⟩ := mem_interior.1 hz
  obtain ⟨⟨e, t⟩, q₀, hq₀⟩ := z
  by_cases he : e = p
  · -- approach the tip along another copy
    subst he
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.1 p_mem_closure
    have hz' : (⟨(p, t), q₀, hq₀⟩ : Space) = tip := Subtype.ext (Prod.ext rfl (by
      simpa [tip, copy] using hq₀))
    have hlim : Tendsto (fun n ↦ copy (q + 1) (u n)) atTop (𝓝 tip) := by
      rw [← copy_p (q + 1)]
      exact ((continuous_copy (q + 1)).tendsto p).comp hut
    rw [hz'] at hzW
    obtain ⟨n, hn⟩ := (hlim.eventually (hWo.mem_nhds hzW)).exists
    have hmem : copy (q + 1) (u n) ∈ {z : Space | z.val.2 = dist z.val.1 p * q} :=
      hrange ▸ hWsub hn
    have hd : dist (u n) p ≠ 0 := dist_ne_zero.2 (hu n)
    change dist (u n) p * ((q + 1 : ℚ) : ℝ) = dist (u n) p * q at hmem
    have h3 : ((q + 1 : ℚ) : ℝ) = q := mul_left_cancel₀ hd hmem
    have h4 : (q + 1 : ℚ) = q := by exact_mod_cast h3
    linarith
  · -- change the ratio slightly
    have hd : dist e p ≠ 0 := dist_ne_zero.2 he
    have hzq : (⟨(e, t), q₀, hq₀⟩ : Space) = copy q₀ e := Subtype.ext (Prod.ext rfl hq₀)
    have hzq' : (⟨(e, t), q₀, hq₀⟩ : Space) ∈ range (copy q) := hWsub hzW
    have hq : q₀ = q := by
      obtain ⟨e', he'⟩ := hzq'
      have h1 := congrArg (fun z : Space ↦ z.val) he'
      simp only [copy, Prod.mk.injEq] at h1
      obtain ⟨rfl, h2⟩ := h1
      exact_mod_cast (mul_left_cancel₀ hd (h2.trans hq₀)).symm
    subst hq
    -- the copies with ratio `q + 1 / (n + 1)` approach the point
    let qn : ℕ → ℚ := fun n ↦ q₀ + 1 / (n + 1)
    have hqn : Tendsto (fun n ↦ ((qn n : ℚ) : ℝ)) atTop (𝓝 q₀) := by
      have h := (tendsto_const_nhds (x := (q₀ : ℝ))).add
        (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop
          (𝓝 0))
      rw [add_zero] at h
      refine h.congr fun n ↦ ?_
      simp [qn]
    have hlim : Tendsto (fun n ↦ (⟨(e, dist e p * qn n), qn n, rfl⟩ : Space)) atTop
        (𝓝 ⟨(e, t), q₀, hq₀⟩) := by
      refine tendsto_subtype_rng.2 ?_
      refine tendsto_const_nhds.prodMk_nhds ?_
      have hq₀' : t = dist e p * q₀ := hq₀
      rw [hq₀']
      exact tendsto_const_nhds.mul hqn
    obtain ⟨n, hn⟩ := (hlim.eventually (hWo.mem_nhds hzW)).exists
    obtain ⟨e', he'⟩ := hWsub hn
    have h1 := congrArg (fun z : Space ↦ z.val) he'
    simp only [copy, Prod.mk.injEq] at h1
    obtain ⟨rfl, h2⟩ := h1
    have : ((qn n : ℚ) : ℝ) = q₀ := (mul_left_cancel₀ hd h2).symm
    have hqq : qn n = q₀ := by exact_mod_cast this
    have h3 : (1 : ℚ) / (n + 1) > 0 := by positivity
    simp only [qn] at hqq
    linarith

/-- The witness is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  rw [← iUnion_range_copy]
  exact isMeagre_iUnion fun q ↦ (isNowhereDense_range_copy q).isMeagre

end TopologyByExample.RationalSlopeErdos
