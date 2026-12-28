/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# The collared Prüfer surface with `ℵ₁` lines

For a set `E` of real numbers glue to the open upper half plane, for each `e` in `E`, a closed lower
half plane along the lines of the upper half plane that converge to `(e, 0)`. The result is a
connected surface covered by the planes `chart e` for `e` in `E`, any two of which meet in the open
upper half plane.

* The surface is Hausdorff and its weight is at most `ℵ₁` if `E` has `ℵ₁` elements.
* If `E` is uncountable, the surface is not metrizable: the closure of the upper half plane is
  separable and contains an uncountable closed discrete set.
* It contains no copy of `ω₁`: the obvious map to the plane is constant on a tail of `ω₁`, and its
  fibres are points and lines.

So if `ℵ₁ < 𝔠`, there is a connected surface of weight less than `𝔠` that is neither metrizable nor
contains a copy of `ω₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CollaredPruefer

variable {E : Set ℝ}

/-- The points of the surface: `none` marks the open upper half plane. -/
@[ext] structure Surface (E : Set ℝ) : Type where
  /-- The line, or `none` for a point of the upper half plane. -/
  mark : Option E
  /-- The first coordinate. -/
  fst : ℝ
  /-- The second coordinate. -/
  snd : ℝ
  /-- Exactly the points with positive second coordinate lie in the upper half plane. -/
  mark_eq_none : mark = none ↔ 0 < snd

open scoped Classical in
/-- The plane around the line glued in at `e`. -/
noncomputable def chart (e : E) (q : ℝ × ℝ) : Surface E :=
  if h : 0 < q.2 then ⟨none, e + q.1 * q.2, q.2, by simpa using h⟩
    else ⟨some e, q.1, q.2, by simpa using h⟩

noncomputable instance topology : TopologicalSpace (Surface E) :=
  ⨆ e : E, .coinduced (chart e) inferInstance

theorem isOpen_iff {U : Set (Surface E)} : IsOpen U ↔ ∀ e, IsOpen (chart e ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

theorem continuous_chart (e : E) : Continuous (chart e) :=
  continuous_def.2 fun _ h ↦ isOpen_iff.1 h e

/-- The map of the surface to the plane. -/
noncomputable def toPlane (p : Surface E) : ℝ × ℝ :=
  (p.mark.elim p.fst Subtype.val, p.snd)

theorem toPlane_chart (e : E) (q : ℝ × ℝ) :
    toPlane (chart e q) = (e + q.1 * max q.2 0, q.2) := by
  unfold chart toPlane
  split_ifs with h
  · simp [max_eq_left h.le]
  · simp [max_eq_right (not_lt.1 h)]

theorem continuous_toPlane : Continuous (toPlane : Surface E → ℝ × ℝ) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 fun e ↦ ?_
  have h : toPlane ∘ chart e = fun q ↦ ((e : ℝ) + q.1 * max q.2 0, q.2) := funext (toPlane_chart e)
  rw [← preimage_comp, h]
  exact hU.preimage (by fun_prop)

theorem snd_chart (e : E) (q : ℝ × ℝ) : (chart e q).snd = q.2 := by
  unfold chart
  split_ifs <;> rfl

theorem chart_of_pos (e : E) {q : ℝ × ℝ} (h : 0 < q.2) :
    chart e q = ⟨none, e + q.1 * q.2, q.2, by simpa using h⟩ := by
  simp [chart, h]

theorem chart_of_not_pos (e : E) {q : ℝ × ℝ} (h : ¬ 0 < q.2) :
    chart e q = ⟨some e, q.1, q.2, by simpa using h⟩ := by
  simp [chart, h]

theorem chart_injective (e : E) : Function.Injective (chart e) := by
  intro p q h
  have h2 : p.2 = q.2 := by rw [← snd_chart e p, h, snd_chart]
  by_cases hp : 0 < p.2
  · have h1 := congr_arg Surface.fst h
    simp only [chart_of_pos e hp, chart_of_pos e (h2 ▸ hp), ← h2] at h1
    exact Prod.ext (mul_right_cancel₀ hp.ne' (add_left_cancel h1)) h2
  · have h1 := congr_arg Surface.fst h
    simp only [chart_of_not_pos e hp, chart_of_not_pos e (h2 ▸ hp)] at h1
    exact Prod.ext h1 h2

theorem chart_eq_iff {e e' : E} (he : e ≠ e') {p q : ℝ × ℝ} :
    chart e' p = chart e q ↔ 0 < p.2 ∧ q = (((e' : ℝ) + p.1 * p.2 - e) / p.2, p.2) := by
  constructor
  · intro h
    have h2 : p.2 = q.2 := by rw [← snd_chart e' p, h, snd_chart]
    by_cases hp : 0 < p.2
    · have h1 := congr_arg Surface.fst h
      simp only [chart_of_pos e' hp, chart_of_pos e (h2 ▸ hp), ← h2] at h1
      refine ⟨hp, Prod.ext ?_ h2.symm⟩
      simp only [eq_div_iff hp.ne', h1]
      ring
    · have h1 := congr_arg Surface.mark h
      simp only [chart_of_not_pos e' hp, chart_of_not_pos e (h2 ▸ hp), Option.some.injEq] at h1
      exact (he h1.symm).elim
  · rintro ⟨hp, rfl⟩
    rw [chart_of_pos e' hp, chart_of_pos e (by exact hp)]
    simp [div_mul_cancel₀ _ hp.ne']

theorem isOpenMap_chart (e : E) : IsOpenMap (chart e) := by
  refine fun V hV ↦ isOpen_iff.2 fun e' ↦ ?_
  by_cases he : e = e'
  · subst he
    rwa [preimage_image_eq _ (chart_injective e)]
  have h : chart e' ⁻¹' (chart e '' V) = {p : ℝ × ℝ | 0 < p.2} ∩
      (fun p ↦ (((e' : ℝ) + p.1 * p.2 - e) / p.2, p.2)) ⁻¹' V := by
    ext p
    constructor
    · rintro ⟨q, hq, h⟩
      obtain ⟨hp, rfl⟩ := (chart_eq_iff he).1 h.symm
      exact ⟨hp, hq⟩
    · exact fun h ↦ ⟨_, h.2, ((chart_eq_iff he).2 ⟨h.1, rfl⟩).symm⟩
  rw [h]
  refine ContinuousOn.isOpen_inter_preimage ?_ (isOpen_lt continuous_const continuous_snd) hV
  exact (ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp ↦ (ne_of_gt hp)).prodMk
    continuous_snd.continuousOn

theorem isOpenEmbedding_chart (e : E) : IsOpenEmbedding (chart e) :=
  .of_continuous_injective_isOpenMap (continuous_chart e) (chart_injective e) (isOpenMap_chart e)

/-- Points with the same image in the plane lie in one chart. -/
theorem exists_chart [Nonempty E] (p : Surface E) :
    ∃ e : E, ∀ q : Surface E, toPlane q = toPlane p → q ∈ range (chart e) := by
  have key (e : E) (p : Surface E) (hp : p.mark = none ∨ p.mark = some e) :
      p ∈ range (chart e) := by
    rcases hp with hp | hp
    · have h0 := p.mark_eq_none.1 hp
      refine ⟨((p.fst - e) / p.snd, p.snd), ?_⟩
      rw [chart_of_pos e (by exact h0)]
      ext <;> simp [div_mul_cancel₀ _ h0.ne', hp]
    · have h0 : ¬ 0 < p.snd := fun h0 ↦ by simpa [hp] using p.mark_eq_none.2 h0
      refine ⟨(p.fst, p.snd), ?_⟩
      rw [chart_of_not_pos e h0]
      ext <;> simp [hp]
  have h2 {q : Surface E} (h : toPlane q = toPlane p) : p.snd = q.snd :=
    (congr_arg (fun x : ℝ × ℝ ↦ x.2) h).symm
  rcases hp : p.mark with _ | e
  · exact ⟨Classical.arbitrary E, fun q h ↦
      key _ q (.inl (q.mark_eq_none.2 (h2 h ▸ p.mark_eq_none.1 hp)))⟩
  · refine ⟨e, fun q h ↦ key _ q (.inr ?_)⟩
    rcases hq : q.mark with _ | e'
    · simpa [hp] using p.mark_eq_none.2 (h2 h ▸ q.mark_eq_none.1 hq)
    · have h1 : (e' : ℝ) = e := by
        simpa [toPlane, hp, hq] using congr_arg (fun x : ℝ × ℝ ↦ x.1) h
      rw [Subtype.ext h1]

/-- The charts cover the surface. -/
theorem exists_eq_chart [Nonempty E] (p : Surface E) : ∃ (e : E) (x : ℝ × ℝ), chart e x = p :=
  (exists_chart p).imp fun _ h ↦ h p rfl

theorem t2Space [Nonempty E] : T2Space (Surface E) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  by_cases h : toPlane p = toPlane q
  · obtain ⟨e, he⟩ := exists_chart q
    obtain ⟨⟨x, rfl⟩, ⟨y, rfl⟩⟩ := And.intro (he p h) (he q rfl)
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (fun h ↦ hpq (h ▸ rfl) : x ≠ y)
    exact ⟨_, _, isOpenMap_chart e U hU, isOpenMap_chart e V hV, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, (disjoint_image_iff (chart_injective e)).2 hd⟩
  · exact separated_by_continuous continuous_toPlane h

theorem iUnion_range [Nonempty E] : ⋃ e : E, range (chart e) = Set.univ :=
  eq_univ_of_forall fun p ↦ mem_iUnion.2 (exists_eq_chart p)

theorem connectedSpace [Nonempty E] : ConnectedSpace (Surface E) := by
  obtain ⟨e₀⟩ := ‹Nonempty E›
  have : Nonempty E := ⟨e₀⟩
  have h : IsPreconnected (⋃ e : E, range (chart e)) := by
    refine isPreconnected_iUnion ⟨chart e₀ (0, 1), mem_iInter.2 fun e ↦ ?_⟩
      fun e ↦ isPreconnected_range (continuous_chart e)
    by_cases he : e = e₀
    · exact he ▸ mem_range_self _
    · exact ⟨_, ((chart_eq_iff he).2 ⟨one_pos, rfl⟩).symm⟩
  rw [iUnion_range] at h
  exact { isPreconnected_univ := h, toNonempty := ⟨chart e₀ (0, 1)⟩ }

theorem locallyEuclidean [Nonempty E] (p : Surface E) :
    ∃ U : Set (Surface E), IsOpen U ∧ p ∈ U ∧ Nonempty (U ≃ₜ (Fin 2 → ℝ)) := by
  obtain ⟨e, h⟩ := exists_eq_chart p
  exact ⟨_, (isOpenEmbedding_chart e).isOpen_range, h,
    ⟨(isOpenEmbedding_chart e).isEmbedding.toHomeomorph.symm.trans
      (Homeomorph.finTwoArrow (X := ℝ)).symm⟩⟩

theorem topWeight_le [Nonempty E] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hE : #E ≤ κ) :
    topWeight (Surface E) ≤ κ := by
  have hB : IsTopologicalBasis (⋃ e : E, image (chart e) '' countableBasis (ℝ × ℝ)) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro U hU
      obtain ⟨e, V, hV, rfl⟩ := mem_iUnion.1 hU
      exact isOpenMap_chart e V (isOpen_of_mem_countableBasis hV)
    · intro p U hp hU
      obtain ⟨e, x, rfl⟩ := exists_eq_chart p
      obtain ⟨V, hV, hx, hVU⟩ := (isBasis_countableBasis (ℝ × ℝ)).exists_subset_of_mem_open hp
        (isOpen_iff.1 hU e)
      exact ⟨_, mem_iUnion.2 ⟨e, V, hV, rfl⟩, mem_image_of_mem _ hx, image_subset_iff.2 hVU⟩
  have h : topWeight (Surface E) ≤ _ := csInf_le (OrderBot.bddBelow _) ⟨_, hB, rfl⟩
  refine h.trans ((mk_iUnion_le _).trans ?_)
  refine mul_le_of_le hκ hE (ciSup_le' fun e ↦ ?_)
  exact ((countable_countableBasis (ℝ × ℝ)).image _).le_aleph0.trans hκ

theorem not_metrizableSpace (hE : ¬ E.Countable) : ¬ MetrizableSpace (Surface E) := by
  intro hm
  let := metrizableSpaceMetric (Surface E)
  have hne : Nonempty E := by
    by_contra h
    exact hE (by simp [not_nonempty_iff_eq_empty'.1 h])
  obtain ⟨e₀⟩ := hne
  have hs : IsSeparable (closure (chart e₀ '' {q | 0 < q.2})) :=
    ((IsSeparable.of_separableSpace _).image (continuous_chart e₀)).closure
  let f : E → Surface E := fun e ↦ chart e (0, 0)
  have hf (e : E) : f e ∈ closure (chart e₀ '' {q : ℝ × ℝ | 0 < q.2}) := by
    have h1 : chart e '' {q : ℝ × ℝ | 0 < q.2} ⊆ chart e₀ '' {q : ℝ × ℝ | 0 < q.2} := by
      rintro _ ⟨q, hq, rfl⟩
      by_cases h : e₀ = e
      · exact h ▸ ⟨q, hq, rfl⟩
      · exact ⟨((e + q.1 * q.2 - e₀) / q.2, q.2), hq, ((chart_eq_iff h).2 ⟨hq, rfl⟩).symm⟩
    refine closure_mono h1 (image_closure_subset_closure_image (continuous_chart e)
      (mem_image_of_mem _ ?_))
    have : Filter.Tendsto (fun t : ℝ ↦ ((0 : ℝ), t)) (𝓝[>] 0) (𝓝 (0, 0)) :=
      (Continuous.tendsto (by fun_prop) 0).mono_left nhdsWithin_le_nhds
    exact mem_closure_of_tendsto this (by filter_upwards [self_mem_nhdsWithin] with t ht using ht)
  have hr : IsSeparable (range f) := hs.mono (range_subset_iff.2 hf)
  have : SecondCountableTopology (range f) := hr.secondCountableTopology
  have : DiscreteTopology (range f) := by
    refine discreteTopology_iff_isOpen_singleton.2 ?_
    rintro ⟨_, e, rfl⟩
    refine ⟨range (chart e), (isOpenEmbedding_chart e).isOpen_range, ?_⟩
    ext ⟨_, e', rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨q, hq⟩
      by_cases h : e' = e
      · rw [h]
      · exact absurd ((chart_eq_iff (Ne.symm h)).1 hq.symm).1 (lt_irrefl _)
    · exact fun h ↦ ⟨(0, 0), (congr_arg Subtype.val h).symm⟩
  have hc : Countable (range f) := separableSpace_iff_countable.1 inferInstance
  have hfi : Function.Injective f := fun e e' h ↦ by
    by_contra he
    exact absurd ((chart_eq_iff (Ne.symm he)).1 h).1 (lt_irrefl _)
  exact hE (countable_coe_iff.1 ((rangeFactorization_injective.2 hfi).countable))

theorem not_isEmbedding [Nonempty E] (j : OmegaOne → Surface E) : ¬ IsEmbedding j := by
  intro hj
  obtain ⟨a, ha⟩ :=
    OmegaOnePlusOne.exists_forall_ge_apply_eq (continuous_toPlane.comp hj.continuous)
  obtain ⟨e, he⟩ := exists_chart (j a)
  choose g hg using fun b ↦ he (j (max b a)) (ha _ (le_max_right b a))
  have hgc : Continuous g := by
    rw [(isOpenEmbedding_chart e).isEmbedding.continuous_iff]
    exact (hj.continuous.comp (continuous_id.max continuous_const)).congr fun b ↦ (hg b).symm
  obtain ⟨c, hc⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hgc
  obtain ⟨b, hb⟩ := exists_gt (max c a)
  have h : max b a = max c a := hj.injective
    ((hg b).symm.trans ((congr_arg _ (hc b ((le_max_left _ _).trans hb.le))).trans (hg c)))
  exact ((le_max_left b a).trans h.le).not_gt hb

/-- If `ℵ₁ < 𝔠`, a collared Prüfer surface with `ℵ₁` lines is a connected surface of weight less
than `𝔠` that is not metrizable and contains no copy of `ω₁`. -/
public theorem op2549 :
    ¬ EncyclopediaAndHandbook.ConsistentNotChManifoldWeightLtCMetrizableOrOmegaOne := by
  rintro ⟨hc, h⟩
  obtain ⟨E, hE⟩ := le_mk_iff_exists_set.1 (hc.le.trans_eq mk_real.symm)
  have hu : ¬ E.Countable := fun h ↦ by
    have := hE ▸ h.le_aleph0
    exact this.not_gt aleph0_lt_aleph_one
  have hne : Nonempty E := mk_ne_zero_iff.1 (hE ▸ (aleph_pos 1).ne')
  rcases h 2 one_le_two (Surface E) ⟨t2Space, locallyEuclidean⟩ connectedSpace
    ((topWeight_le aleph0_lt_aleph_one.le hE.le).trans_lt hc) with h | ⟨j, hj⟩
  · exact not_metrizableSpace hu h
  · exact not_isEmbedding j hj

end TopologyByExample.OpenProblems.Resolved.CollaredPruefer
