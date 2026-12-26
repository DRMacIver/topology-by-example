/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Ultrafilter
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The pointwise function space on ω₁ is not pseudoradial

This is the ω₁ case of the ordinal classification of Gerlits, Nagy and
Szentmiklóssy, also stated in Dimov and Tironi, *Some remarks on almost
radiality in function spaces* (1987), Theorem 2.7.

The functions are tail indicators, each tagged by its own real at the
isolated minimum. If a linearly indexed net converges outside the family,
its cutoffs must eventually exceed every countable ordinal. The countably
many stages needed for convergence of the tags then have a common upper
bound. The tags, and hence the functions, must be eventually constant.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps

noncomputable section

private def tag (r : ℝ) : CpSpace OmegaOne :=
  ⟨(Iic ⊥).indicator fun _ ↦ r,
    (show IsClopen (Iic (⊥ : OmegaOne)) from
      ⟨isClosed_Iic, OmegaOne.isOpen_Iic _⟩).continuous_indicator continuous_const⟩

private def tailFn (r : OmegaOne → ℝ) (a : OmegaOne) : CpSpace OmegaOne :=
  ⟨fun x ↦ (tag (r a)).val x + (Ioi a).indicator (fun _ ↦ (1 : ℝ)) x,
    (tag (r a)).property.add ((show IsClopen (Ioi a) by
      rw [← compl_Iic]
      exact (show IsClopen (Iic a) from
        ⟨isClosed_Iic, OmegaOne.isOpen_Iic _⟩).compl).continuous_indicator continuous_const)⟩

private theorem at_bot (r : OmegaOne → ℝ) (a : OmegaOne) :
    (tailFn r a).val ⊥ = r a := by
  simp [tailFn, tag]

private theorem above_bot (r : OmegaOne → ℝ) (a x : OmegaOne) (hx : ⊥ < x) :
    (tailFn r a).val x = if a < x then 1 else 0 := by
  simp [tailFn, tag, indicator, hx.ne']

private theorem unbounded {r : OmegaOne → ℝ} {ι : Type} [LinearOrder ι] [Nonempty ι]
    {a : ι → OmegaOne} {f : CpSpace OmegaOne} (hf : f ∉ range (tailFn r))
    (ht : Tendsto (fun i ↦ tailFn r (a i)) atTop (𝓝 f)) :
    ∀ b : OmegaOne, ∀ᶠ i in atTop, b < a i := by
  have hi : IsEmbedding (Subtype.val : CpSpace OmegaOne → OmegaOne → ℝ) :=
    ⟨⟨rfl⟩, Subtype.val_injective⟩
  have : T2Space (CpSpace OmegaOne) := hi.t2Space
  have he (b : OmegaOne) : ∀ᶠ i in atTop, a i ≠ b := by
    have hh : f ≠ tailFn r b := fun h ↦ hf ⟨b, h.symm⟩
    filter_upwards [ht.eventually (isOpen_compl_singleton.mem_nhds hh)] with i hi
    exact fun h ↦ hi (congrArg (tailFn r) h)
  have hv (x : OmegaOne) : Tendsto (fun i ↦ (tailFn r (a i)).val x) atTop (𝓝 (f.val x)) :=
    (((continuous_apply x).comp hi.continuous).tendsto f).comp ht
  intro b
  refine wellFounded_lt.induction (C := fun b ↦ ∀ᶠ i in atTop, b < a i) b fun b ih ↦ ?_
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ b) with heq | hb
  · subst b
    exact (he ⊥).mono fun i hi ↦ bot_lt_iff_ne_bot.mpr hi
  by_cases h : f.val b = 0
  · have hsmall := (hv b).eventually (Iio_mem_nhds (show f.val b < 1 by rw [h]; norm_num))
    filter_upwards [hsmall, he b] with i hi hne
    refine lt_of_le_of_ne (le_of_not_gt fun hlt ↦ ?_) hne.symm
    change (tailFn r (a i)).val b < 1 at hi
    rw [above_bot r _ _ hb, ite_eq_left hlt] at hi
    exact lt_irrefl _ hi
  · have hu : {x | f.val x ≠ 0} ∈ 𝓝 b :=
      f.property.continuousAt (isOpen_compl_singleton.mem_nhds h)
    obtain ⟨d, hd, hsub⟩ := exists_Ioc_subset_of_mem_nhds hu ⟨⊥, hb⟩
    filter_upwards [ih d hd, he b] with i hi hne
    by_contra hle
    have hlt : a i < b := lt_of_le_of_ne (le_of_not_gt hle) hne
    apply hsub (show a i ∈ Ioc d b from ⟨hi, hlt.le⟩)
    apply tendsto_nhds_unique (hv (a i))
    apply tendsto_const_nhds.congr'
    filter_upwards [ih (a i) hlt] with j hj
    rw [above_bot r _ _ (bot_le.trans_lt hi), ite_eq_right hj.not_gt]

private theorem radial {r : OmegaOne → ℝ} (hr : Function.Injective r) :
    IsRadiallyClosed (range (tailFn r)) := by
  intro S _ _ _ f hS ht
  choose a ha using fun i : S ↦ hS i.property
  have ht' : Tendsto (fun i ↦ tailFn r (a i)) atTop (𝓝 f) := by
    simpa only [ha] using ht
  by_contra hf
  have hu := unbounded hf ht'
  have hi : IsInducing (Subtype.val : CpSpace OmegaOne → OmegaOne → ℝ) := ⟨rfl⟩
  have hr' : Tendsto (fun i ↦ r (a i)) atTop (𝓝 (f.val ⊥)) := by
    simp_rw [← at_bot r]
    exact (((continuous_apply ⊥).comp hi.continuous).tendsto f).comp ht'
  choose N hN using fun n : ℕ ↦ eventually_atTop.mp
    (Metric.tendsto_nhds.mp hr' (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ a (N n))
  obtain ⟨i, hi⟩ := eventually_atTop.mp (hu b)
  have fixed (j : S) (hj : i ≤ j) : r (a j) = f.val ⊥ := by
    by_contra hn
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    have hle : N n ≤ j := by
      by_contra! hlt
      exact (hi (N n) (hj.trans hlt.le)).not_ge (hb (mem_range_self n))
    exact hn.not_ge (hN n j hle).le
  obtain ⟨j, hj, hj'⟩ := ((eventually_ge_atTop i).and (hu (a i))).exists
  exact hj'.ne (hr ((fixed i le_rfl).trans (fixed j hj).symm))

/-- The tagged tail family witnesses non-pseudoradiality of Cₚ(ω₁). -/
public theorem not_pseudoradial : ¬ IsPseudoradialSpace (CpSpace OmegaOne) := by
  have hcard : #OmegaOne ≤ #(Icc (0 : ℝ) 1) := by
    change #(Ordinal.omega 1).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega, mk_Icc_real zero_lt_one, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt aleph0_lt_continuum
  obtain ⟨e⟩ := (le_def _ _).mp hcard
  let r (a : OmegaOne) := (e a).val
  have hr : Function.Injective r := Subtype.val_injective.comp e.injective
  obtain ⟨t, _, ht⟩ := isCompact_Icc.exists_mapClusterPt_of_frequently
    (show ∃ᶠ a in atTop, r a ∈ Icc 0 1 from
      (Eventually.of_forall fun a ↦ (e a).property).frequently)
  obtain ⟨U, hU, hu⟩ := mapClusterPt_iff_ultrafilter.mp ht
  have hi : IsInducing (Subtype.val : CpSpace OmegaOne → OmegaOne → ℝ) := ⟨rfl⟩
  have hlim : Tendsto (tailFn r) U (𝓝 (tag t)) := by
    apply hi.tendsto_nhds_iff.mpr
    refine tendsto_pi_nhds.mpr fun x ↦ ?_
    change Tendsto (fun a ↦ (tailFn r a).val x) U (𝓝 ((tag t).val x))
    rcases eq_or_lt_of_le (bot_le : ⊥ ≤ x) with h | hx
    · subst x
      simpa only [at_bot, tag, indicator_of_mem (mem_Iic.mpr le_rfl)] using hu
    · apply tendsto_const_nhds.congr'
      filter_upwards [(eventually_ge_atTop x).filter_mono hU] with a ha
      simp [above_bot r _ _ hx, ha.not_gt, tag, hx.ne']
  intro h
  obtain ⟨a, ha⟩ := (h _ (radial hr)).mem_of_tendsto hlim
    (Eventually.of_forall fun a ↦ mem_range_self a)
  obtain ⟨x, hx⟩ := exists_gt a
  have hp := bot_le.trans_lt hx
  have he := congrArg (fun f : CpSpace OmegaOne ↦ f.val x) ha
  have hz : (tag t).val x = 0 := indicator_of_notMem (show x ∉ Iic ⊥ from hp.not_ge) (fun _ ↦ t)
  change (tailFn r a).val x = (tag t).val x at he
  rw [above_bot r _ _ hp, ite_eq_left hx, hz] at he
  exact one_ne_zero he

end

end TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps
