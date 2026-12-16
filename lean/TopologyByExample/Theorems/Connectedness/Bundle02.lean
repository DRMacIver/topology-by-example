/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Star
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Order.Interval.Set.OrdConnected
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle02`

Consolidated from 35 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.FixedFan
section _Consolidated_001

/-!
# The fixed-point property of the Knaster–Kuratowski fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open KnasterKuratowski

namespace KnasterKuratowskiFan

private def foot (x : params) : cantorSet := ⟨x.val.1, x.property.1⟩

private theorem continuous_foot : Continuous foot :=
  continuous_subtypeVal.fst.subtype_mk _

private theorem open_foot : IsOpenMap foot := by
  intro U hu
  apply Metric.isOpen_iff.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hu x hx
  refine ⟨ε, hε, fun c hc ↦ ?_⟩
  obtain ⟨y, hy, hy₁, hy₂, hy₃⟩ :=
    exists_height_gt (c.val ∈ endpoints) (snd_lt_of_mem_params x.property) hε
  refine ⟨⟨(c.val, y), c.property, ⟨x.property.2.1.1.trans hy₁.le, hy₂⟩, hy.symm⟩, hsub ?_, rfl⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
  exact max_lt hc (by rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]; exact hy₃)

private theorem scale_rat (a : ℚ) (ha : (a : ℝ) < 1 / 2) (y : ℝ) :
    (a : ℝ) + (1 - 2 * a) * y ∈ range ((↑) : ℚ → ℝ) ↔ y ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨q, he⟩
    refine ⟨(q - a) / (1 - 2 * a), ?_⟩
    push_cast
    rw [div_eq_iff (by linarith)]
    linarith
  · rintro ⟨q, rfl⟩
    exact ⟨a + (1 - 2 * a) * q, by push_cast; rfl⟩

private def shrink {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (x : params) : params :=
  ⟨(x.val.1, (a : ℝ) + (1 - 2 * a) * x.val.2), x.property.1, by
    have h := x.property.2.1
    have hp : 0 < 1 - 2 * (a : ℝ) := by linarith [ha.2]
    constructor
    · exact add_nonneg ha.1 (mul_nonneg hp.le h.1)
    · nlinarith [mul_lt_mul_of_pos_left h.2 hp],
    x.property.2.2.trans (scale_rat a ha.2 _).symm⟩

private theorem shrink_le {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (x : params) : x.val.2 ≤ (shrink ha x).val.2 := by
  change _ ≤ (a : ℝ) + (1 - 2 * a) * x.val.2
  nlinarith [ha.1, x.property.2.1.2]

private theorem shrink_surj {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    {x : params} (hx : (a : ℝ) ≤ x.val.2) : ∃ y, shrink ha y = x := by
  let z := (x.val.2 - a) / (1 - 2 * (a : ℝ))
  have hp : 0 < 1 - 2 * (a : ℝ) := by linarith [ha.2]
  have he : (a : ℝ) + (1 - 2 * a) * z = x.val.2 := by
    unfold z
    rw [mul_div_cancel₀ _ hp.ne']
    ring
  have h : (x.val.1, z) ∈ params := by
    refine ⟨x.property.1, ⟨div_nonneg (sub_nonneg.mpr hx) hp.le,
      (div_lt_iff₀ hp).mpr (by linarith [x.property.2.1.2])⟩, ?_⟩
    exact x.property.2.2.trans (by rw [← scale_rat a ha.2 z, he])
  exact ⟨⟨_, h⟩, Subtype.ext (Prod.ext rfl he)⟩

private theorem sector_connected (g : params → KnasterKuratowskiFan) (hg : Continuous g)
    (hn : ∀ x : params, ∀ ε > 0, ∃ y : params, y.val.1 = x.val.1 ∧ dist (g y) apexPt < ε) :
    IsPreconnected (insert apexPt (range g)) := by
  let S := insert apexPt (range g)
  let e : params → S := fun x ↦ ⟨g x, mem_insert_of_mem _ (mem_range_self x)⟩
  let p : S := ⟨apexPt, mem_insert _ _⟩
  have hall (U : Set S) (hu : IsClopen U) (hp : p ∈ U) : U = univ := by
    apply eq_univ_of_forall
    rintro ⟨z, hz⟩
    rcases hz with rfl | ⟨x, rfl⟩
    · exact hp
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hu.isOpen _ hp
    obtain ⟨y, hy, hd⟩ := hn x ε hε
    exact mem_of_isClopen (hu.preimage (show Continuous e from hg.subtype_mk _))
      (a := y) (b := x) hy (hball (show e y ∈ Metric.ball p ε from hd))
  apply isPreconnected_iff_preconnectedSpace.mpr
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases hp : p ∈ U
  · exact .inr (hall _ hu hp)
  exact .inl (compl_univ_iff.mp (hall _ hu.compl hp))

private theorem sector_constant {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt)
    {V : Set cantorSet} (hv : IsClopen V)
    {a : ℚ} (ha : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2))
    (avoid : ∀ x : params, foot x ∈ V → (a : ℝ) ≤ x.val.2 → f (toFan x) ≠ apexPt)
    (x : params) (hx : foot x ∈ V) (hy : (a : ℝ) ≤ x.val.2) :
    f (toFan x) = f apexPt := by
  classical
  let g (z : params) := if foot z ∈ V then toFan (shrink ha z) else apexPt
  have hg : Continuous g := by
    refine Continuous.if ?_ (continuous_toFan.comp ?_) continuous_const
    · rw [show {x | foot x ∈ V} = foot ⁻¹' V from rfl,
        (hv.preimage continuous_foot).frontier_eq]
      simp
    · unfold shrink
      fun_prop
  have hn (z : params) (ε : ℝ) (he : 0 < ε) :
      ∃ y : params, y.val.1 = z.val.1 ∧ dist (g y) apexPt < ε := by
    obtain ⟨y, h, hd⟩ := exists_toFan_near_apex z he
    refine ⟨y, h, ?_⟩
    unfold g
    split
    · have hl : 1 / 2 - y.val.2 < ε := by
        rw [Subtype.dist_eq, Prod.dist_eq] at hd
        have h' := (max_lt_iff.mp hd).2
        change dist y.val.2 (1 / 2 : ℝ) < ε at h'
        rw [Real.dist_eq, abs_lt] at h'
        linarith
      exact (dist_legPoint_apex_le (cantorSet_subset_unitInterval (shrink ha y).property.1)
        (shrink ha y).property.2.1.2.le).trans_lt (by linarith [shrink_le ha y])
    simpa using he
  have hsub : f '' insert apexPt (range g) ⊆ {apexPt}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    rcases hz with rfl | ⟨w, rfl⟩
    · exact hfp
    unfold g
    split
    · rename_i hw
      apply avoid (shrink ha w) hw
      change (a : ℝ) ≤ a + (1 - 2 * (a : ℝ)) * w.val.2
      exact le_add_of_nonneg_right (mul_nonneg (by linarith [ha.2]) w.property.2.1.1)
    exact hfp
  have hs := isTotallyDisconnected_compl_apexPt _ hsub
    ((sector_connected g hg hn).image _ hf.continuousOn)
  obtain ⟨y, rfl⟩ := shrink_surj ha hy
  apply hs _ (mem_image_of_mem _ (mem_insert _ _))
  exact mem_image_of_mem _ (mem_insert_of_mem _ ⟨y, ite_eq_left (show foot y ∈ V from hx)⟩)

private def bad (f : KnasterKuratowskiFan → KnasterKuratowskiFan) (r : ℝ) : Set cantorSet :=
  foot '' {x : params | r < x.val.2 ∧ f (toFan x) ≠ f apexPt}

private theorem open_bad {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (r : ℝ) : IsOpen (bad f r) :=
  open_foot _ ((isOpen_lt continuous_const continuous_subtypeVal.snd).inter
    (isOpen_ne_fun (hf.comp continuous_toFan) continuous_const))

private theorem bad_anti (f : KnasterKuratowskiFan → KnasterKuratowskiFan) :
    Antitone (bad f) := by
  intro r s hrs
  exact image_mono fun _ hx ↦ ⟨hrs.trans_lt hx.1, hx.2⟩

private theorem upper_bound {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) :
    ∃ b < (1 / 2 : ℝ), bad f b = ∅ := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun hf (continuous_const (y := apexPt))) apexPt hfp
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn
    (show max (0 : ℝ) (1 / 2 - ε) < 1 / 2 from max_lt (by norm_num) (by linarith))
  have hmem : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := ⟨(max_lt_iff.mp ha).1.le, ha'⟩
  have h (x : params) (_ : foot x ∈ (univ : Set cantorSet)) (hx : (a : ℝ) ≤ x.val.2) :
      f (toFan x) ≠ apexPt := by
    apply hball
    exact (dist_legPoint_apex_le (cantorSet_subset_unitInterval x.property.1)
      x.property.2.1.2.le).trans_lt (by linarith [(max_lt_iff.mp ha).2])
  refine ⟨a, ha', eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro _ ⟨x, ⟨hx, hn⟩, rfl⟩
  exact hn (sector_constant hf hfp isClopen_univ hmem h x trivial hx.le)

private def peak (f : KnasterKuratowskiFan → KnasterKuratowskiFan) (c : cantorSet)
    (t : ℝ) : Prop :=
  (∀ r < t, c ∈ closure (bad f r)) ∧ ∀ r > t, c ∉ closure (bad f r)

private theorem peak_missing {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) {c : cantorSet}
    {t : ℝ} (ht : 0 < t) (ht' : t < 1 / 2) (hp : peak f c t) : (c.val, t) ∉ params := by
  intro hm
  let x : params := ⟨_, hm⟩
  have he : f (toFan x) = f apexPt := by
    by_contra hn
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
      (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := f apexPt))) x hn
    obtain ⟨y, hy, hy₁, hy₂⟩ := exists_mem_params_gt hm hε
    obtain ⟨r, hr, hr'⟩ := exists_between hy₁
    apply hp.2 r hr
    refine subset_closure ⟨⟨_, hy⟩, ⟨hr', hball ?_⟩, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    exact max_lt (by simpa [x]) (by
      change dist y t < ε
      rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]
      exact hy₂)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := apexPt)))
    x (show f (toFan x) ≠ apexPt by rw [he]; exact hfp)
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn
    (show max 0 (t - ε) < t from max_lt ht (by linarith))
  have hmem : (a : ℝ) ∈ Ico (0 : ℝ) (1 / 2) :=
    ⟨(max_lt_iff.mp ha).1.le, ha'.trans ht'⟩
  obtain ⟨V, hv, hc, hs⟩ := exists_isClopen_mem_of_isOpen
    ((Metric.isOpen_ball (x := c) (ε := ε)).inter
      (isClosed_closure (s := bad f (t + ε / 2))).isOpen_compl)
    ⟨Metric.mem_ball_self hε, hp.2 _ (by linarith)⟩
  have avoid (z : params) (hz : foot z ∈ V) (hz' : (a : ℝ) ≤ z.val.2) :
      f (toFan z) ≠ apexPt := by
    by_cases hy : t + ε / 2 < z.val.2
    · have hh : f (toFan z) = f apexPt := by
        by_contra hn
        exact (hs hz).2 (subset_closure ⟨z, ⟨hy, hn⟩, rfl⟩)
      exact hh ▸ hfp
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    exact max_lt (hs hz).1 (by
      change dist z.val.2 t < ε
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith [(max_lt_iff.mp ha).2])
  obtain ⟨_, hz, z, ⟨hy, hn⟩, rfl⟩ := mem_closure_iff.mp (hp.1 _ ha') V hv.isOpen hc
  exact hn (sector_constant hf hfp hv hmem avoid z hz hy.le)

private theorem exists_peak {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) {c : cantorSet} (hc : c ∈ bad f 0) :
    ∃ t, 0 < t ∧ t < 1 / 2 ∧ peak f c t := by
  let S : Set ℝ := {r | c ∈ closure (bad f r)}
  have hn : S.Nonempty := ⟨0, subset_closure hc⟩
  obtain ⟨b, hb, he⟩ := upper_bound hf hfp
  have hub : b ∈ upperBounds S := by
    intro r hr
    by_contra! h
    have hh := closure_mono (bad_anti f h.le) (show c ∈ closure (bad f r) from hr)
    simp [he] at hh
  refine ⟨sSup S, ?_, (csSup_le hn hub).trans_lt hb, ?_, ?_⟩
  · obtain ⟨x, ⟨hx, hne⟩, hfoot⟩ := hc
    obtain ⟨r, hr, hr'⟩ := exists_between hx
    exact lt_csSup_of_lt ⟨b, hub⟩
      (show r ∈ S from subset_closure ⟨x, ⟨hr', hne⟩, hfoot⟩) hr
  · intro r hr
    obtain ⟨s, hs, h⟩ := exists_lt_of_lt_csSup hn hr
    exact closure_mono (bad_anti f h.le) hs
  · exact fun r hr hm ↦ hr.not_ge (le_csSup ⟨b, hub⟩ (show r ∈ S from hm))

private theorem no_bad {f : KnasterKuratowskiFan → KnasterKuratowskiFan}
    (hf : Continuous f) (hfp : f apexPt ≠ apexPt) : ¬ (bad f 0).Nonempty := by
  intro hw
  let C (r : ℚ) : Set cantorSet :=
    (⋂ s : ℝ, ⋂ (_ : s < r), closure (bad f s)) ∩ (bad f r)ᶜ
  have hc (r) : IsClosed (C r) :=
    (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure).inter
      (open_bad hf r).isClosed_compl
  have hcov : ∀ c ∈ bad f 0, c.val ∉ endpoints → ∃ r, c ∈ C r := by
    intro c h he
    obtain ⟨t, ht, ht', hp⟩ := exists_peak hf hfp h
    have hr : t ∈ range ((↑) : ℚ → ℝ) := by
      by_contra hn
      exact peak_missing hf hfp ht ht' hp ⟨c.property, ⟨ht.le, ht'⟩, iff_of_false he hn⟩
    obtain ⟨r, rfl⟩ := hr
    refine ⟨r, mem_iInter.mpr fun s ↦ mem_iInter.mpr (hp.1 s), ?_⟩
    rintro ⟨x, ⟨hx, hn⟩, hfoot⟩
    obtain ⟨s, hs, hs'⟩ := exists_between hx
    exact hp.2 s hs (subset_closure ⟨x, ⟨hs', hn⟩, hfoot⟩)
  obtain ⟨r, hr⟩ := exists_inter_interior_nonempty hc (open_bad hf 0) hw hcov
  obtain ⟨c, ⟨h, hci⟩, he⟩ := exists_mem_endpoints_of_isOpen
    ((open_bad hf 0).inter isOpen_interior) hr
  obtain ⟨t, ht, ht', hp⟩ := exists_peak hf hfp h
  have heq : (r : ℝ) = t := by
    apply le_antisymm
    · by_contra! hlt
      obtain ⟨s, hs, hs'⟩ := exists_between hlt
      exact hp.2 _ hs (mem_iInter.mp (mem_iInter.mp
        (show c ∈ ⋂ s : ℝ, ⋂ (_ : s < r), closure (bad f s) from
          (interior_subset hci).1) s) hs')
    by_contra! hlt
    obtain ⟨d, hd, hd'⟩ := mem_closure_iff.mp (hp.1 _ hlt) _ isOpen_interior hci
    exact (show d ∈ C r from interior_subset hd).2 hd'
  exact peak_missing hf hfp ht ht' hp
    ⟨c.property, ⟨ht.le, ht'⟩, iff_of_true he ⟨r, heq⟩⟩

/-- Moving the apex forces its image to be fixed. -/
theorem fixedPointProperty : FixedPointProperty KnasterKuratowskiFan := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f apexPt = apexPt
  · exact ⟨apexPt, h⟩
  refine ⟨f apexPt, ?_⟩
  by_contra hn
  obtain ⟨x, hx⟩ : f apexPt ∈ range toFan := by rw [range_toFan]; exact h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun (hf.comp continuous_toFan) (continuous_const (y := f apexPt)))
    x (show f (toFan x) ≠ f apexPt by rw [hx]; exact hn)
  obtain ⟨y, hy, hy₁, hy₂⟩ := exists_mem_params_gt x.property hε
  let z : params := ⟨_, hy⟩
  refine no_bad hf h ⟨foot z, z, ⟨x.property.2.1.1.trans_lt hy₁, hball ?_⟩, rfl⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
  exact max_lt (by simpa [z]) (by
    change dist y x.val.2 < ε
    rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hy₁)]
    exact hy₂)

end KnasterKuratowskiFan

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.HalfDiscArcs
section _Consolidated_002

/-!
# Local arcs in the half-disc topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.HalfDisc

/-- Each open half-disc is arc connected. -/
theorem injectivelyPathConnectedSpace_disc (x : ℝ) {r : ℝ}
    (hr : 0 < r) : InjectivelyPathConnectedSpace (disc x r) := by
  have he : disc x r = ofPlane '' planeDisc x r := by
    ext p
    exact ⟨fun hp ↦ ⟨p.toPlane, hp, ofPlane_toPlane p⟩,
      by rintro ⟨q, hq, rfl⟩; exact (ofPlane_mem_disc_iff hq.2.le).mpr hq⟩
  rw [he]
  apply injectivelyPathConnectedSpace_image_of_continuousOn
    (continuousOn_ofPlane (V := planeDisc x r) (fun q hq ↦ hq.2))
  · intro z hz w hw h
    simpa only [toPlane_ofPlane hz.2.le, toPlane_ofPlane hw.2.le] using congrArg toPlane h
  · exact injectivelyPathConnectedSpace_of_starConvex (starConvex_planeDisc x hr)

/-- The open half-disc with its centre adjoined is arc connected. -/
theorem injectivelyPathConnectedSpace_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (disc x r) : Set HalfDisc) := by
  let S : Set HalfDisc := insert (axisPt x) (disc x r)
  have hc : ofPlane (x, r / 2) ∈ disc x r := ofPlane_mem_disc (half_pos hr) (by linarith)
  let c : S := ⟨_, mem_insert_of_mem _ hc⟩
  have hub (y : S) : ArcJoined y c := by
    rcases y.property with hy | hy
    · let f (t : unitInterval) := ofPlane (x, r / 2 * t)
      have hf : Continuous f := (continuous_ofPlane_vertical x).comp (by fun_prop)
      have hm (t : unitInterval) : f t ∈ S := by
        rcases (unitInterval.nonneg t).eq_or_lt with ht | ht
        · left
          simp only [f, ← ht, mul_zero, axisPt]
        · right
          exact ofPlane_mem_disc (by positivity) (by nlinarith [unitInterval.le_one t])
      let γ : Path y c :=
        { toFun := fun t ↦ ⟨f t, hm t⟩
          continuous_toFun := hf.subtype_mk _
          source' := Subtype.ext (by simpa [f, axisPt] using hy.symm)
          target' := Subtype.ext (by simp [f, c]) }
      intro _
      refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
      have he := congrArg (fun w : S ↦ w.val.toPlane.2) h
      change (ofPlane (x, r / 2 * (s : ℝ))).toPlane.2 =
        (ofPlane (x, r / 2 * (t : ℝ))).toPlane.2 at he
      rw [toPlane_ofPlane (mul_nonneg (half_pos hr).le s.property.1),
        toPlane_ofPlane (mul_nonneg (half_pos hr).le t.property.1)] at he
      exact mul_left_cancel₀ (half_pos hr).ne' he
    · have harc : ArcJoined (⟨y.val, hy⟩ : disc x r) ⟨_, hc⟩ :=
        (injectivelyPathConnectedSpace_disc x hr).exists_injective_path _ _
      exact harc.map (f := Set.inclusion (subset_insert (axisPt x) (disc x r)))
        (by fun_prop) (Set.inclusion_injective _)
  exact ⟨fun y z ↦ (hub y).trans (hub z).symm⟩

/-- The half-disc topology is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace HalfDisc := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_disc x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_disc x hr⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end TopologyByExample.HalfDisc

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.HausdorffPathImage
section _Consolidated_003

/-!
# Hausdorff path images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample
/-- A Hausdorff continuous image of a compact second-countable space is second countable. -/
theorem secondCountable_of_compact_surjection {A B : Type*}
    [TopologicalSpace A] [TopologicalSpace B] [CompactSpace A]
    [SecondCountableTopology A] [T2Space B] {f : A → B}
    (hf : Continuous f) (hs : Function.Surjective f) : SecondCountableTopology B := by
  classical
  let C := countableBasis A
  have hC := isBasis_countableBasis A
  let D := sUnion '' {s : Set (Set A) | s.Finite ∧ s ⊆ C}
  have hDc : D.Countable := (countable_ofPred_finite_subset (countable_countableBasis A)).image _
  let g : Set A → Set B := fun U ↦ (f '' Uᶜ)ᶜ
  have hbase : IsTopologicalBasis (g '' D) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨U, ⟨s, ⟨hfin, hsub⟩, rfl⟩, rfl⟩
      exact (hf.isClosedMap _
        (isOpen_sUnion (fun V hV ↦ hC.isOpen (hsub hV))).isClosed_compl).isOpen_compl
    · intro y V hy hV
      let E := {U ∈ C | U ⊆ f ⁻¹' V}
      have hcover : f ⁻¹' {y} ⊆ ⋃ U ∈ E, U := by
        intro x hx
        have hxV : x ∈ f ⁻¹' V := by
          have he : f x = y := hx
          simpa [he] using hy
        obtain ⟨U, hUC, hxU, hUV⟩ := hC.mem_nhds_iff.mp ((hV.preimage hf).mem_nhds hxV)
        exact mem_iUnion₂.mpr ⟨U, ⟨hUC, hUV⟩, hxU⟩
      obtain ⟨s, hsE, hsfin, hscov⟩ :=
        (isClosed_singleton.preimage hf).isCompact.elim_finite_subcover_image (b := E) (c := id)
          (fun U hU ↦ hC.isOpen hU.1) hcover
      let U := ⋃₀ s
      have hUD : U ∈ D := ⟨s, ⟨hsfin, fun W hW ↦ (hsE hW).1⟩, rfl⟩
      refine ⟨g U, mem_image_of_mem g hUD, ?_, ?_⟩
      · rintro ⟨x, hx, hxy⟩
        exact hx (by
          simpa only [U, sUnion_eq_biUnion, id_eq] using
            hscov (show x ∈ f ⁻¹' {y} from hxy))
      · intro z hz
        obtain ⟨x, rfl⟩ := hs z
        have hxU : x ∈ U := by
          by_contra hx
          exact hz ⟨x, hx, rfl⟩
        obtain ⟨W, hWs, hxW⟩ := hxU
        exact (hsE hWs).2 hxW
  exact hbase.secondCountableTopology (hDc.image g)

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path into a Hausdorff space is a quotient map onto its image. -/
theorem Path.isQuotientMap_rangeFactorization (p : Path x y) :
    IsQuotientMap (Set.rangeFactorization p) := by
  exact IsQuotientMap.of_surjective_continuous Set.rangeFactorization_surjective
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t))

/-- The image of a path in a Hausdorff space is locally path connected. -/
theorem Path.locallyPathConnectedSpace_range (p : Path x y) :
    LocallyPathConnectedSpace (Set.range p) := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (Path.isQuotientMap_rangeFactorization p).locallyPathConnectedSpace

omit [T2Space X] in
/-- The image of a path is compact. -/
theorem Path.compactSpace_range (p : Path x y) : CompactSpace (Set.range p) :=
  isCompact_iff_compactSpace.mp (isCompact_range p.continuous)

/-- The image of a path in a Hausdorff space is second countable. -/
theorem Path.secondCountableTopology_range (p : Path x y) :
    SecondCountableTopology (Set.range p) :=
  secondCountable_of_compact_surjection
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t)) Set.rangeFactorization_surjective

/-- The image of a path in a Hausdorff space is metrizable. -/
theorem Path.metrizableSpace_range (p : Path x y) : MetrizableSpace (Set.range p) := by
  let := Path.compactSpace_range p
  let := Path.secondCountableTopology_range p
  infer_instance

omit [T2Space X] in
/-- If the image of a path is arc connected, its endpoints can be joined by an arc
in the ambient space. -/
theorem Path.arcJoined_of_injectivelyPathConnectedSpace_range (p : Path x y)
    [InjectivelyPathConnectedSpace (Set.range p)] : ArcJoined x y := by
  let a : Set.range p := ⟨x, ⟨0, p.source⟩⟩
  let b : Set.range p := ⟨y, ⟨1, p.target⟩⟩
  exact (show ArcJoined a b from InjectivelyPathConnectedSpace.exists_injective_path a b).map
    continuous_subtypeVal Subtype.val_injective

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HyperconnectedDispersion
section _Consolidated_004

/-!
# Hyperconnected spaces with a countable dispersion set are separable

Every hyperconnected (`PreirreducibleSpace`) topological space `X` admitting a countable
dispersion set `D` is separable: if `D` is dense then `D` witnesses separability; otherwise
`U = (closure D)ᶜ` is a nonempty open subset of `Dᶜ`, hence preconnected (being open in a
preirreducible space), hence a singleton `{u₀}` since `Dᶜ` is totally disconnected, and any
nonempty open singleton in a preirreducible space is dense.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every hyperconnected (`PreirreducibleSpace`) topological space with a countable dispersion set
is separable. -/
theorem separable_of_preirreducible_hasCountableDispersionSet {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (hDisp : HasCountableDispersionSet X) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDtd⟩ := hDisp
  by_cases hDdense : Dense D
  · exact ⟨⟨D, hDcnt, hDdense⟩⟩
  · have hne : ((closure D)ᶜ : Set X).Nonempty := by
      by_contra h
      rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at h
      exact hDdense (dense_iff_closure_eq.2 h)
    let U : Set X := (closure D)ᶜ
    have hUopen : IsOpen U := isClosed_closure.isOpen_compl
    have hUsub : U ⊆ Dᶜ := compl_subset_compl.2 subset_closure
    have hUpreconn : IsPreconnected U := by
      intro A B hA hB _ ⟨a, haU, haA⟩ ⟨b, hbU, hbB⟩
      have hinter := PreirreducibleSpace.isPreirreducible_univ (U ∩ A) (U ∩ B)
        (hUopen.inter hA) (hUopen.inter hB) ⟨a, trivial, haU, haA⟩ ⟨b, trivial, hbU, hbB⟩
      obtain ⟨c, -, ⟨hcU, hcA⟩, ⟨_, hcB⟩⟩ := hinter
      exact ⟨c, hcU, hcA, hcB⟩
    have hUsubsing : U.Subsingleton := hDtd U hUsub hUpreconn
    obtain ⟨u₀, hu₀⟩ := hne
    have hUeq : U = {u₀} := hUsubsing.eq_singleton_of_mem hu₀
    refine ⟨⟨{u₀}, countable_singleton u₀, ?_⟩⟩
    intro x
    rw [mem_closure_iff]
    intro V hV hxV
    have hinter := PreirreducibleSpace.isPreirreducible_univ V U hV hUopen
      ⟨x, trivial, hxV⟩ ⟨u₀, trivial, hu₀⟩
    obtain ⟨y, -, hyV, hyU⟩ := hinter
    rw [hUeq] at hyU
    exact ⟨y, hyV, hyU⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.InjectivePathConcat
section _Consolidated_005

/-!
# Concatenating injective paths

Two injective paths that meet only at the junction concatenate to an injective path, and a path
whose values lie in a set is a path in that subspace.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.InjectivePathConcat

/-- The concatenation of two injective paths meeting only at the junction is injective. -/
theorem injective_trans {X : Type*} [TopologicalSpace X] {x y z : X} (γ : Path x y)
    (δ : Path y z) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → s = 1 ∧ t = 0) : Function.Injective (γ.trans δ) := by
  intro s t hst
  simp only [Path.trans_apply] at hst
  split_ifs at hst with hs ht ht
  · have := congrArg Subtype.val (hγ hst)
    simp only at this
    exact Subtype.ext (by linarith)
  · obtain ⟨h1, h2⟩ := h _ _ hst
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (t : ℝ) ≤ 1 / 2 by linarith) ht
  · obtain ⟨h1, h2⟩ := h _ _ hst.symm
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (s : ℝ) ≤ 1 / 2 by linarith) hs
  · have := congrArg Subtype.val (hδ hst)
    simp only at this
    exact Subtype.ext (by linarith)

/-- A path whose values lie in a set, as a path in that subspace. -/
def toSub {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S} (γ : Path (p : X) q)
    (h : ∀ s, γ s ∈ S) : Path p q where
  toFun s := ⟨γ s, h s⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

/-- A path into a subspace is injective when the original path is. -/
theorem toSub_injective {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S}
    {γ : Path (p : X) q} (h : ∀ s, γ s ∈ S) (hγ : Function.Injective γ) :
    Function.Injective (toSub γ h) :=
  fun _ _ hst ↦ hγ (congrArg Subtype.val hst)

end TopologyByExample.InjectivePathConcat

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
section _Consolidated_006

/-!
# Obstructions for locally connected biconnected spaces

Every locally connected, $T_1$, nondegenerate, biconnected space is hyperconnected
(`PreirreducibleSpace`): any two disjoint nonempty open sets would contain disjoint nondegenerate
connected open subsets. Because every dense subset of a hyperconnected space is connected,
biconnectedness forces strong irresolvability obstructions:

* `subsingleton_of_firstCountable_locallyConnected_t1_biconnected`: every first-countable, locally
  connected, $T_1$, biconnected space is a subsingleton (via Hewitt's dispersion-character
  resolvability theorem).
* `hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected`: every separable,
  locally connected, $T_1$, nondegenerate, biconnected space has a countable dispersion set.
* `not_baireSpace_of_separable_locallyConnected_t1_biconnected`: every separable, locally
  connected, $T_1$, nondegenerate, biconnected space is not Baire (it contains a countable nonempty
  open subset covered by its closed nowhere-dense singletons).
* `sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected` and
  `not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected`:
  adding Lindelöfness and homogeneity forces the space to be countable, hence $\sigma$-compact and
  not countable dense homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

section LocallyConnectedCore

variable {X : Type u} [TopologicalSpace X]

/-- In a connected $T_1$ nontrivial space, no singleton is open. -/
private theorem not_isOpen_singleton_of_connected_t1_nontrivial
    [PreconnectedSpace X] [T1Space X] [Nontrivial X] (x : X) : ¬ IsOpen ({x} : Set X) := by
  intro hopen
  have huniv : ({x} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
  have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- In a connected $T_1$ nontrivial space, every nonempty open set is infinite. -/
private theorem infinite_of_isOpen_nonempty [PreconnectedSpace X] [T1Space X] [Nontrivial X]
    {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) : U.Infinite := by
  intro hfin
  obtain ⟨x, hxU⟩ := hUne
  have hcl : IsClosed (U \ {x}) := (hfin.subset sdiff_subset).isClosed
  have hx_open : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = U ∩ (U \ {x})ᶜ := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
      constructor
      · rintro rfl; exact ⟨hxU, fun h ↦ h.2 rfl⟩
      · rintro ⟨hyU, hnot⟩
        by_contra hne
        exact hnot ⟨hyU, hne⟩
    rw [heq]
    exact hUo.inter hcl.isOpen_compl
  exact not_isOpen_singleton_of_connected_t1_nontrivial x hx_open

/-- Every dense subset of a hyperconnected space is preconnected. -/
theorem isPreconnected_of_dense_of_preirreducible [PreirreducibleSpace X] {D : Set X}
    (hD : Dense D) : IsPreconnected D := by
  intro U V hUo hVo _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
  have hUV : (U ∩ V).Nonempty := by
    have h := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
      ⟨x, mem_univ x, hxU⟩ ⟨y, mem_univ y, hyV⟩
    simpa only [univ_inter] using h
  obtain ⟨z, hzUV, hzD⟩ := dense_iff_inter_open.mp hD (U ∩ V) (hUo.inter hVo) hUV
  exact ⟨z, hzD, hzUV.1, hzUV.2⟩

/-- Every dense subset of a $T_1$ nontrivial space has at least two points. -/
private theorem not_subsingleton_of_dense [T1Space X] [Nontrivial X] {D : Set X} (hD : Dense D) :
    ¬ D.Subsingleton := by
  intro hsub
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  rcases hsub.eq_empty_or_singleton with rfl | ⟨x, rfl⟩
  · exact (dense_iff_inter_open.mp hD Set.univ isOpen_univ ⟨a, trivial⟩).elim fun _ h ↦ h.2
  · have hcl : closure ({x} : Set X) = {x} := isClosed_singleton.closure_eq
    rw [hD.closure_eq] at hcl
    have ha : a ∈ ({x} : Set X) := hcl.symm ▸ trivial
    have hb : b ∈ ({x} : Set X) := hcl.symm ▸ trivial
    exact hab (ha.trans hb.symm)

/-- Every locally connected, $T_1$, nondegenerate, biconnected space is hyperconnected. -/
theorem preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
    [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    PreirreducibleSpace X := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨U', ⟨hU'o, hxU', hU'c⟩, hU'sub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hUo.mem_nhds hxU)
  obtain ⟨V', ⟨hV'o, hyV', hV'c⟩, hV'sub⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hVo.mem_nhds hyV)
  have hU'V'_disj : Disjoint U' V' := by
    rw [Set.disjoint_iff_inter_eq_empty]
    exact Set.eq_empty_of_subset (Set.inter_subset_inter hU'sub hV'sub) hdisj
  have hU'subVc : U' ⊆ V'ᶜ := hU'V'_disj.subset_compl_right
  let M : Set X := connectedComponentIn V'ᶜ x
  have hMconn : IsPreconnected M := isPreconnected_connectedComponentIn
  have hU'subM : U' ⊆ M := hU'c.isPreconnected.subset_connectedComponentIn hxU' hU'subVc
  have hxM : x ∈ M := hU'subM hxU'
  have hMclosed : IsClosed M := by
    rw [← closure_subset_iff_isClosed]
    exact hMconn.closure.subset_connectedComponentIn (subset_closure hxM)
      (hV'o.isClosed_compl.closure_subset_iff.mpr (connectedComponentIn_subset V'ᶜ x))
  have hMnon : ¬ M.Subsingleton := fun hsub ↦
    (infinite_of_isOpen_nonempty hU'o ⟨x, hxU'⟩) (hsub.anti hU'subM).finite
  have hV'subMc : V' ⊆ Mᶜ := fun z hzV' hzM ↦ connectedComponentIn_subset V'ᶜ x hzM hzV'
  have hMcnon : ¬ Mᶜ.Subsingleton := fun hsub ↦
    (infinite_of_isOpen_nonempty hV'o ⟨y, hyV'⟩) (hsub.anti hV'subMc).finite
  have hMcconn : IsPreconnected Mᶜ := by
    intro A B hAo hBo hcov hA hB
    by_contra hAB
    rw [Set.not_nonempty_iff_eq_empty] at hAB
    -- Since `V' ⊆ Mᶜ` is connected, `V'` lies entirely in `A` or entirely in `B`.
    have hsep : (∃ W : Set X, IsOpen W ∧ W ⊆ Mᶜ ∧ W.Nonempty ∧ Disjoint W V' ∧
        ∀ z ∈ closure W, z ∈ M ∪ W) := by
      have hdisj_case : ∀ (P Q : Set X), IsOpen P → IsOpen Q → Mᶜ ⊆ P ∪ Q →
          (Mᶜ ∩ Q).Nonempty → Mᶜ ∩ (P ∩ Q) = ∅ → V' ⊆ P →
          ∃ W : Set X, IsOpen W ∧ W ⊆ Mᶜ ∧ W.Nonempty ∧ Disjoint W V' ∧
            ∀ z ∈ closure W, z ∈ M ∪ W := by
        intro P Q hPo hQo hPQ hQne hPQempty hV'P
        refine ⟨Mᶜ ∩ Q, hMclosed.isOpen_compl.inter hQo, inter_subset_left, hQne, ?_, ?_⟩
        · rw [Set.disjoint_left]
          intro z ⟨hzMc, hzQ⟩ hzV'
          exact Set.eq_empty_iff_forall_notMem.mp hPQempty z ⟨hzMc, hV'P hzV', hzQ⟩
        · intro z hzcl
          by_cases hzM : z ∈ M
          · exact Or.inl hzM
          · right
            refine ⟨hzM, ?_⟩
            rcases hPQ hzM with hzP | hzQ
            · exfalso
              obtain ⟨w, hw, ⟨hwMc, hwQ⟩⟩ :=
                mem_closure_iff.mp hzcl (Mᶜ ∩ P) (hMclosed.isOpen_compl.inter hPo) ⟨hzM, hzP⟩
              exact Set.eq_empty_iff_forall_notMem.mp hPQempty w ⟨hwMc, hw.2, hwQ⟩
            · exact hzQ
      by_cases hV'A : (V' ∩ A).Nonempty
      · have hV'subA : V' ⊆ A := by
          intro z hzV'
          rcases hcov (hV'subMc hzV') with hzA | hzB
          · exact hzA
          · exfalso
            obtain ⟨w, hwV', hwA, hwB⟩ :=
              hV'c.isPreconnected A B hAo hBo (hV'subMc.trans hcov) hV'A ⟨z, hzV', hzB⟩
            exact Set.eq_empty_iff_forall_notMem.mp hAB w ⟨hV'subMc hwV', hwA, hwB⟩
        exact hdisj_case A B hAo hBo hcov hB hAB hV'subA
      · have hV'subB : V' ⊆ B := fun z hzV' ↦
          (hcov (hV'subMc hzV')).resolve_left fun hzA ↦ hV'A ⟨z, hzV', hzA⟩
        have hcov' : Mᶜ ⊆ B ∪ A := by simpa only [union_comm] using hcov
        have hAB' : Mᶜ ∩ (B ∩ A) = ∅ := by simpa only [inter_comm] using hAB
        exact hdisj_case B A hBo hAo hcov' hA hAB' hV'subB
    obtain ⟨W, hWo, hWsubMc, ⟨b, hbW⟩, hWdisjV', hclW⟩ := hsep
    let B₀ : Set X := connectedComponentIn W b
    have hB₀o : IsOpen B₀ := hWo.connectedComponentIn
    have hB₀conn : IsPreconnected B₀ := isPreconnected_connectedComponentIn
    have hB₀subW : B₀ ⊆ W := connectedComponentIn_subset W b
    have hbB₀ : b ∈ B₀ := mem_connectedComponentIn hbW
    have hB₀cl_sub : closure B₀ ⊆ M ∪ B₀ := by
      intro z hzcl
      rcases hclW z (closure_mono hB₀subW hzcl) with hzM | hzW
      · exact Or.inl hzM
      · right
        have hB₀z_conn : IsPreconnected (B₀ ∪ {z}) :=
          hB₀conn.subset_closure subset_union_left fun w hw ↦
            hw.elim (fun hwB₀ ↦ subset_closure hwB₀) (fun h ↦ h ▸ hzcl)
        have hB₀z_subW : B₀ ∪ {z} ⊆ W := union_subset hB₀subW (singleton_subset_iff.mpr hzW)
        exact (hB₀z_conn.subset_connectedComponentIn (Or.inl hbB₀) hB₀z_subW) (Or.inr rfl)
    have hmeetM : (closure B₀ ∩ M).Nonempty := by
      by_contra hno
      rw [Set.not_nonempty_iff_eq_empty] at hno
      have hB₀closed : IsClosed B₀ := by
        rw [← closure_subset_iff_isClosed]
        intro z hzcl
        rcases hB₀cl_sub hzcl with hzM | hzB₀
        · exact (Set.eq_empty_iff_forall_notMem.mp hno z ⟨hzcl, hzM⟩).elim
        · exact hzB₀
      have huniv : B₀ = Set.univ := IsClopen.eq_univ ⟨hB₀closed, hB₀o⟩ ⟨b, hbB₀⟩
      exact hWsubMc (hB₀subW (huniv ▸ mem_univ x)) hxM
    obtain ⟨z, hzcl, hzM⟩ := hmeetM
    have hB₀z_conn : IsPreconnected (B₀ ∪ {z}) :=
      hB₀conn.subset_closure subset_union_left fun w hw ↦
        hw.elim (fun hwB₀ ↦ subset_closure hwB₀) (fun h ↦ h ▸ hzcl)
    have hMB₀_conn : IsPreconnected (M ∪ B₀) := by
      have heq : M ∪ B₀ = M ∪ (B₀ ∪ {z}) := by
        ext w; simp only [mem_union, mem_singleton_iff]
        exact ⟨fun h ↦ h.elim Or.inl (fun h' ↦ Or.inr (Or.inl h')),
          fun h ↦ h.elim Or.inl (fun h' ↦ h'.elim Or.inr (fun hwz ↦ Or.inl (hwz ▸ hzM)))⟩
      rw [heq]
      exact hMconn.union z hzM (Or.inr rfl) hB₀z_conn
    have hMB₀_subVc : M ∪ B₀ ⊆ V'ᶜ :=
      union_subset (connectedComponentIn_subset V'ᶜ x) (hB₀subW.trans hWdisjV'.subset_compl_right)
    have hbM : b ∈ M :=
      (hMB₀_conn.subset_connectedComponentIn (Or.inl hxM) hMB₀_subVc) (Or.inr hbB₀)
    exact hWsubMc hbW hbM
  rcases BiconnectedSpace.partition_subsingleton M Mᶜ hMconn hMcconn
      disjoint_compl_right (union_compl_self M) with hMs | hMcs
  · exact hMnon hMs
  · exact hMcnon hMcs

/-- In a hyperconnected, $T_1$, nontrivial, biconnected space, no two disjoint dense subsets
can exist. -/
private theorem not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected
    [PreirreducibleSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X]
    {A B : Set X} (hAd : Dense A) (hBd : Dense B) (hdisj : Disjoint A B) : False := by
  have hAc : IsPreconnected A := isPreconnected_of_dense_of_preirreducible hAd
  have hAcd : Dense Aᶜ := hBd.mono hdisj.subset_compl_left
  have hAcc : IsPreconnected Aᶜ := isPreconnected_of_dense_of_preirreducible hAcd
  rcases BiconnectedSpace.partition_subsingleton A Aᶜ hAc hAcc
      disjoint_compl_right (union_compl_self A) with hAs | hAcs
  · exact not_subsingleton_of_dense hAd hAs
  · exact not_subsingleton_of_dense hAcd hAcs

/-! ### Theorem A: First-countable, locally connected, $T_1$, biconnected spaces -/

/-- Every first-countable, locally connected, $T_1$, biconnected space has at most one point. -/
theorem subsingleton_of_firstCountable_locallyConnected_t1_biconnected
    [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [BiconnectedSpace X] :
    Subsingleton X := by
  by_contra hnot
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hnot
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  -- Choose a nonempty open set `U₀` achieving the minimum cardinality `κ` (dispersion character).
  let P := {U : Set X // IsOpen U ∧ U.Nonempty}
  let S : Set Cardinal.{u} := Set.range (fun U : P ↦ #U.val)
  have hSne : S.Nonempty := ⟨#(Set.univ : Set X),
    ⟨Set.univ, isOpen_univ, Set.univ_nonempty⟩, rfl⟩
  let κ : Cardinal.{u} := sInf S
  have hκ_mem : κ ∈ S := csInf_mem hSne
  obtain ⟨U₀, hU₀_card⟩ := hκ_mem
  dsimp only at hU₀_card
  have hκ_le : ∀ U : Set X, IsOpen U → U.Nonempty → κ ≤ #U := fun U hUo hUne ↦
    csInf_le (OrderBot.bddBelow S) ⟨⟨U, hUo, hUne⟩, rfl⟩
  have hU₀_inf : U₀.val.Infinite := infinite_of_isOpen_nonempty U₀.property.1 U₀.property.2
  have hκ_ge : ℵ₀ ≤ κ := by
    rw [← hU₀_card]
    have : Infinite U₀.val := hU₀_inf.to_subtype
    exact Cardinal.aleph0_le_mk U₀.val
  -- Build a basis of nonempty open subsets of `U₀` indexed by `U₀ × ℕ`.
  have hbasis : ∀ x : U₀.val, ∃ s : ℕ → Set X,
      (∀ n, IsOpen (s n) ∧ x.val ∈ s n ∧ s n ⊆ U₀.val) ∧
      (∀ W : Set X, IsOpen W → x.val ∈ W → ∃ n, s n ⊆ W) := fun x ↦ by
    obtain ⟨t, ht⟩ := (𝓝 x.val).exists_antitone_basis
    have hopen : ∀ n, ∃ B : Set X, IsOpen B ∧ x.val ∈ B ∧ B ⊆ t n ∩ U₀.val := fun n ↦ by
      obtain ⟨B, hBsub, hBo, hxB⟩ := mem_nhds_iff.mp
        (Filter.inter_mem (ht.mem n) (U₀.property.1.mem_nhds x.property))
      exact ⟨B, hBo, hxB, hBsub⟩
    refine ⟨fun n ↦ (hopen n).choose,
      fun n ↦ ⟨(hopen n).choose_spec.1, (hopen n).choose_spec.2.1,
        (hopen n).choose_spec.2.2.trans inter_subset_right⟩,
      fun W hWo hxW ↦ ?_⟩
    obtain ⟨n, hn⟩ := ht.mem_iff.mp (hWo.mem_nhds hxW)
    exact ⟨n, (hopen n).choose_spec.2.2.trans (inter_subset_left.trans hn)⟩
  let I : Type u := U₀.val × ULift.{u} ℕ
  let V : I → Set X := fun ⟨x, n⟩ ↦ (hbasis x).choose n.down
  have hV_open : ∀ i, IsOpen (V i) := fun ⟨x, n⟩ ↦ ((hbasis x).choose_spec.1 n.down).1
  have hV_ne : ∀ i, (V i).Nonempty := fun ⟨x, n⟩ ↦ ⟨x.val, ((hbasis x).choose_spec.1 n.down).2.1⟩
  have hI_card : #I = κ := by
    change #(U₀.val × ULift.{u} ℕ) = κ
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hU₀_card, Cardinal.mk_uLift,
      Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact Cardinal.mul_eq_left hκ_ge hκ_ge Cardinal.aleph0_ne_zero
  -- Index `V` along `κ.ord.ToType`, a well-order of order type `κ.ord`.
  have hα_card : #(κ.ord.ToType) = κ := by
    rw [← Ordinal.card_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop),
      Ordinal.type_toType, Cardinal.card_ord]
  let e : κ.ord.ToType ≃ I := (Cardinal.eq.mp (hα_card.trans hI_card.symm)).some
  let W : κ.ord.ToType → Set X := fun i ↦ V (e i)
  have hW_card : ∀ i, κ ≤ #(W i) := fun i ↦ hκ_le (W i) (hV_open (e i)) (hV_ne (e i))
  have hinit_lt : ∀ i : κ.ord.ToType, #{y : κ.ord.ToType // y < i} < κ := fun i ↦ by
    have hlt : Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i < κ.ord := by
      simpa only [Ordinal.type_toType] using
        Ordinal.typein_lt_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i
    have hcard : (Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i).card < κ :=
      Cardinal.lt_ord.mp hlt
    simpa [Ordinal.card_typein] using hcard
  -- Transfinite recursion along `κ.ord.ToType` picking disjoint fresh pairs `(a_i, b_i) ∈ W i`.
  have hstep : ∀ (i : κ.ord.ToType) (old : ∀ j, j < i → X × X),
      ∃ p : X × X, p.1 ∈ W i ∧ p.2 ∈ W i ∧ p.1 ≠ p.2 ∧
        ∀ j (hj : j < i), p.1 ≠ (old j hj).1 ∧ p.1 ≠ (old j hj).2 ∧
          p.2 ≠ (old j hj).1 ∧ p.2 ≠ (old j hj).2 := by
    intro i old
    let pred := {y : κ.ord.ToType // y < i}
    let used : Set X :=
      range (fun j : pred ↦ (old j.val j.property).1) ∪
        range (fun j : pred ↦ (old j.val j.property).2)
    have hused_lt : #used < κ := by
      have h1 : #(range (fun j : pred ↦ (old j.val j.property).1)) ≤ #pred :=
        Cardinal.mk_range_le
      have h2 : #(range (fun j : pred ↦ (old j.val j.property).2)) ≤ #pred :=
        Cardinal.mk_range_le
      calc #used ≤ #(range (fun j : pred ↦ (old j.val j.property).1)) +
              #(range (fun j : pred ↦ (old j.val j.property).2)) := Cardinal.mk_union_le _ _
        _ ≤ #pred + #pred := add_le_add h1 h2
        _ < κ := Cardinal.add_lt_of_lt hκ_ge (hinit_lt i) (hinit_lt i)
    have hrem : ¬ ((W i \ used : Set X)).Subsingleton := by
      intro hsub
      have hsub_le : #((W i \ used : Set X)) ≤ 1 :=
        Cardinal.mk_le_one_iff_set_subsingleton.mpr hsub
      have hWi_le : #(W i) ≤ #((W i \ used : Set X)) + #used := by
        calc #(W i) ≤ #((W i \ used ∪ used : Set X)) :=
              Cardinal.mk_le_mk_of_subset (by intro z hz; by_cases h : z ∈ used <;> simp [hz, h])
          _ ≤ #((W i \ used : Set X)) + #used := Cardinal.mk_union_le _ _
      have hlt : #((W i \ used : Set X)) + #used < κ :=
        Cardinal.add_lt_of_lt hκ_ge
          (hsub_le.trans_lt (Cardinal.one_lt_aleph0.trans_le hκ_ge)) hused_lt
      exact hlt.not_ge ((hW_card i).trans hWi_le)
    obtain ⟨a, ⟨haW, haU⟩, b, ⟨hbW, hbU⟩, hab⟩ := Set.not_subsingleton_iff.mp hrem
    refine ⟨(a, b), haW, hbW, hab, fun j hj ↦ ?_⟩
    exact ⟨fun h ↦ haU (Or.inl ⟨⟨j, hj⟩, h.symm⟩), fun h ↦ haU (Or.inr ⟨⟨j, hj⟩, h.symm⟩),
      fun h ↦ hbU (Or.inl ⟨⟨j, hj⟩, h.symm⟩), fun h ↦ hbU (Or.inr ⟨⟨j, hj⟩, h.symm⟩)⟩
  let f : κ.ord.ToType → X × X := wellFounded_lt.fix fun i old ↦ (hstep i old).choose
  have hf_spec : ∀ i : κ.ord.ToType,
      (f i).1 ∈ W i ∧ (f i).2 ∈ W i ∧ (f i).1 ≠ (f i).2 ∧
        ∀ j, j < i → (f i).1 ≠ (f j).1 ∧ (f i).1 ≠ (f j).2 ∧
          (f i).2 ≠ (f j).1 ∧ (f i).2 ≠ (f j).2 := fun i ↦ by
    dsimp only [f]
    rw [WellFounded.fix_eq]
    exact (hstep i (fun j _ ↦ f j)).choose_spec
  let A : Set X := range (fun i ↦ (f i).1)
  let B : Set X := range (fun i ↦ (f i).2)
  have hAB_disj : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hij⟩
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · exact ((hf_spec j).2.2.2 i hlt).2.2.1 hij
    · exact (hf_spec i).2.2.1 hij.symm
    · exact ((hf_spec i).2.2.2 j hgt).2.1 hij.symm
  have hA_dense : Dense A := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hOU : (O ∩ U₀.val).Nonempty := by
      have h := PreirreducibleSpace.isPreirreducible_univ O U₀.val hOo U₀.property.1
        (by simpa only [univ_inter] using hOne)
        (by simpa only [univ_inter] using U₀.property.2)
      simpa only [univ_inter] using h
    obtain ⟨x, hxO, hxU₀⟩ := hOU
    obtain ⟨n, hn⟩ := (hbasis ⟨x, hxU₀⟩).choose_spec.2 O hOo hxO
    let i : κ.ord.ToType := e.symm (⟨x, hxU₀⟩, ULift.up n)
    have hWi : W i = (hbasis ⟨x, hxU₀⟩).choose n := by
      simp only [W, i, Equiv.apply_symm_apply, V]
    exact ⟨(f i).1, hn (hWi ▸ (hf_spec i).1), i, rfl⟩
  have hB_dense : Dense B := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hOU : (O ∩ U₀.val).Nonempty := by
      have h := PreirreducibleSpace.isPreirreducible_univ O U₀.val hOo U₀.property.1
        (by simpa only [univ_inter] using hOne)
        (by simpa only [univ_inter] using U₀.property.2)
      simpa only [univ_inter] using h
    obtain ⟨x, hxO, hxU₀⟩ := hOU
    obtain ⟨n, hn⟩ := (hbasis ⟨x, hxU₀⟩).choose_spec.2 O hOo hxO
    let i : κ.ord.ToType := e.symm (⟨x, hxU₀⟩, ULift.up n)
    have hWi : W i = (hbasis ⟨x, hxU₀⟩).choose n := by
      simp only [W, i, Equiv.apply_symm_apply, V]
    exact ⟨(f i).2, hn (hWi ▸ (hf_spec i).2.1), i, rfl⟩
  exact not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected hA_dense hB_dense hAB_disj

/-! ### Theorems D, E, F: Separable, locally connected, $T_1$, nondegenerate, biconnected spaces -/

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space has a countable
nonempty open subset. -/
private theorem exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U.Countable := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense X
  have hDc_not_dense : ¬ Dense Dᶜ := fun hDc ↦
    not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected hD_dense hDc
      disjoint_compl_right
  rw [dense_iff_closure_eq] at hDc_not_dense
  have hU_ne : (closure Dᶜ)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hDc_not_dense hemp
  have hU_sub : (closure Dᶜ)ᶜ ⊆ D := fun x hx ↦ by
    by_contra hxD
    exact hx (subset_closure hxD)
  exact ⟨(closure Dᶜ)ᶜ, isClosed_closure.isOpen_compl, hU_ne, hD_cnt.mono hU_sub⟩

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    HasCountableDispersionSet X := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense X
  have hD_conn : IsPreconnected D := isPreconnected_of_dense_of_preirreducible hD_dense
  have hD_non : ¬ D.Subsingleton := not_subsingleton_of_dense hD_dense
  refine ⟨D, hD_cnt, fun C hCsub hCconn ↦ ?_⟩
  have hDsubCc : D ⊆ Cᶜ := fun x hxD hxC ↦ hCsub hxC hxD
  have hCc_dense : Dense Cᶜ := hD_dense.mono hDsubCc
  have hCc_conn : IsPreconnected Cᶜ := isPreconnected_of_dense_of_preirreducible hCc_dense
  have hCc_non : ¬ Cᶜ.Subsingleton := not_subsingleton_of_dense hCc_dense
  exact (BiconnectedSpace.partition_subsingleton Cᶜ C hCc_conn hCconn disjoint_compl_left
    (compl_union_self C)).resolve_left hCc_non

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space is not Baire. -/
theorem not_baireSpace_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    ¬ BaireSpace X := by
  intro hbaire
  obtain ⟨U, hUo, hUne, hUcnt⟩ :=
    exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected (X := X)
  have : Countable U := hUcnt.to_subtype
  have hopen : ∀ u : U, IsOpen ({u.val}ᶜ : Set X) := fun _ ↦ isClosed_singleton.isOpen_compl
  have hdense : ∀ u : U, Dense ({u.val}ᶜ : Set X) := fun u ↦ by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    have hVinf : V.Infinite := infinite_of_isOpen_nonempty hVo hVne
    obtain ⟨v, hvV, hvu⟩ := (hVinf.sdiff (Set.finite_singleton u.val)).nonempty
    exact ⟨v, hvV, hvu⟩
  have hd : Dense (⋂ u : U, ({u.val}ᶜ : Set X)) :=
    dense_iInter_of_isOpen hopen hdense
  obtain ⟨x, hxU, hxI⟩ := dense_iff_inter_open.mp hd U hUo hUne
  exact (mem_iInter.mp hxI ⟨x, hxU⟩) rfl

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is countable. -/
private theorem countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : Countable X := by
  obtain ⟨U, hUo, ⟨u₀, hu₀⟩, hUcnt⟩ :=
    exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected (X := X)
  choose h hh using fun x : X ↦ HomogeneousSpace.out u₀ x
  let V : X → Set X := fun x ↦ h x '' U
  have hVo : ∀ x, IsOpen (V x) := fun x ↦ (h x).isOpenMap U hUo
  have hVcov : Set.univ ⊆ ⋃ x, V x := fun x _ ↦
    mem_iUnion.mpr ⟨x, u₀, hu₀, hh x⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X)) V hVo hVcov
  have huniv_cnt : (Set.univ : Set X).Countable :=
    (ht_cnt.biUnion fun x _ ↦ hUcnt.image (h x)).mono ht_cov
  exact Set.countable_univ_iff.mp huniv_cnt

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is $\sigma$-compact. -/
theorem sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : SigmaCompactSpace X := by
  have : Countable X :=
    countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  refine ⟨⟨fun n ↦ {f n}, fun _ ↦ isCompact_singleton, ?_⟩⟩
  ext x
  simp only [mem_iUnion, mem_singleton_iff, mem_univ, iff_true]
  obtain ⟨n, rfl⟩ := hf x
  exact ⟨n, rfl⟩

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is not countable dense homogeneous. -/
theorem not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  have : Countable X :=
    countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hd_compl : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    obtain ⟨v, hvV, hvne⟩ :=
      ((infinite_of_isOpen_nonempty hVo hVne).sdiff (Set.finite_singleton x₀)).nonempty
    exact ⟨v, hvV, hvne⟩
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x₀}ᶜ : Set X)
    (Set.to_countable _) dense_univ (Set.to_countable _) hd_compl
  have : x₀ ∈ ({x₀}ᶜ : Set X) := by
    rw [← he]
    exact ⟨e.symm x₀, trivial, e.apply_symm_apply x₀⟩
  exact this rfl

end LocallyConnectedCore

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalArcCardinality
section _Consolidated_007

/-!
# Cardinality obstruction to local arc connectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- An arc-connected set in a space smaller than continuum has at most one point. -/
theorem subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [InjectivelyPathConnectedSpace X]
    (h : CardinalityLessThanContinuum X) : Subsingleton X := by
  refine ⟨fun x y => ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hc := Cardinal.lift_mk_le_lift_mk_of_injective hp
  rw [Cardinal.mk_unitInterval, Cardinal.lift_continuum, Cardinal.lift_uzero] at hc
  exact (not_le_of_gt h) hc

/-- A locally arc-connected space smaller than continuum is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
    {X : Type*} [TopologicalSpace X] [LocallyInjectivelyPathConnectedSpace X]
    (h : CardinalityLessThanContinuum X) : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  let := hV
  have hs : CardinalityLessThanContinuum V := (Cardinal.mk_set_le V).trans_lt h
  let := subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum hs
  have he : V = {x} := by
    ext y
    constructor
    · intro hy
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)
    · rintro rfl
      exact hxV
  rwa [he] at hVo

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocalBaseBounds
section _Consolidated_008

/-!
# Local bases from components and common specializations

In the locally connected zero-dimensional case, the components themselves form a
locally finite basis. In the ultraconnected case, look at the basic neighbourhoods
of a single point. Among these, the ones meeting only finitely many members of
a given locally finite family already cover the space.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalBaseBounds

variable {X : Type*} [TopologicalSpace X]

section Components

variable [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

omit [LocallyConnectedSpace X] in
private theorem component_subset {x : X} {U : Set X} (hx : x ∈ U) (hu : IsOpen U) :
    connectedComponent x ⊆ U := by
  obtain ⟨V, hv, hxv, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hu
  exact (hv.connectedComponent_subset hxv).trans hs

/-- The distinct connected components form a locally finite basis. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase X := by
  let B := range (connectedComponent (α := X))
  refine ⟨fun _ ↦ B, ?_, fun _ x ↦ ?_⟩
  · rw [iUnion_const]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦
      ⟨connectedComponent x, mem_range_self x, mem_connectedComponent, component_subset hx hu⟩
    rintro _ ⟨x, rfl⟩
    exact isOpen_connectedComponent
  · refine ⟨connectedComponent x, isOpen_connectedComponent.mem_nhds mem_connectedComponent, ?_⟩
    refine (finite_singleton (⟨connectedComponent x, mem_range_self x⟩ : B)).subset ?_
    rintro ⟨_, y, rfl⟩ ⟨z, hz, hx⟩
    exact Subtype.ext ((connectedComponent_eq hz).trans (connectedComponent_eq hx).symm)

/-- Every open set is already closed. -/
theorem extremallyDisconnected : ExtremallyDisconnected X where
  open_closure U hu := by
    have hc : IsClosed U := by
      apply isClosed_of_closure_subset
      intro x hx
      obtain ⟨y, hy, hyu⟩ :=
        mem_closure_iff.mp hx _ isOpen_connectedComponent mem_connectedComponent
      exact component_subset hyu hu ((connectedComponent_eq hy) ▸ mem_connectedComponent)
    rwa [hc.closure_eq]

end Components

/-- Each layer of the basis has only countably many nonempty members. -/
theorem secondCountable [SigmaLocallyFiniteBase X] [UltraconnectedSpace X] :
    SecondCountableTopology X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  apply hb.sdiff_empty.secondCountableTopology
  rcases isEmpty_or_nonempty X with h | hp
  · exact to_countable _
  obtain ⟨p⟩ := hp
  let U := {u ∈ ⋃ n, B n | p ∈ u}
  have hc : U.Countable := by
    apply (countable_iUnion fun n ↦ ((hf n).point_finite p).countable.image Subtype.val).mono
    rintro u ⟨hu, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, ⟨u, hn⟩, hp, rfl⟩
  let hits (n : ℕ) (u : Set X) := {b : B n | ((b : Set X) ∩ u).Nonempty}
  have hcount (n : ℕ) :
      (⋃ u ∈ {u ∈ U | (hits n u).Finite}, Subtype.val '' hits n u).Countable :=
    (hc.mono (sep_subset _ _)).biUnion fun _ h ↦ h.2.countable.image _
  apply (countable_iUnion hcount).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hne
  obtain ⟨z, hp, hz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p y
  obtain ⟨V, hv, hfin⟩ := hf n z
  obtain ⟨u, hub, hzu, huv⟩ := hb.mem_nhds_iff.mp hv
  have ho := hb.isOpen hub
  have hu : u ∈ U := ⟨hub, (specializes_iff_mem_closure.mpr hp).mem_open ho hzu⟩
  have hfu : (hits n u).Finite := hfin.subset fun _ h ↦ h.mono (inter_subset_inter_right _ huv)
  exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨u, ⟨hu, hfu⟩, ⟨s, hn⟩,
    ⟨y, hy, (specializes_iff_mem_closure.mpr hz).mem_open ho hzu⟩, rfl⟩⟩

end TopologyByExample.LocalBaseBounds

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.LocalCharacter
section _Consolidated_009

/-!
# Local bases and character

Character is the raw minimum size of a local base: it is one at an isolated
point, without inflation to an infinite cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] {x : X} {B : Set (Set X)}

/-- A local base consists of neighbourhoods and refines every neighbourhood. -/
structure IsLocalBase (x : X) (B : Set (Set X)) : Prop where
  /-- Each member is a neighbourhood of the given point. -/
  mem_nhds : ∀ U ∈ B, U ∈ 𝓝 x
  /-- Every neighbourhood contains a member of the family. -/
  cofinal : ∀ U ∈ 𝓝 x, ∃ V ∈ B, V ⊆ U

/-- A local base is nonempty, including at an isolated point. -/
theorem IsLocalBase.nonempty (hB : IsLocalBase x B) : B.Nonempty := by
  obtain ⟨V, hV, _⟩ := hB.cofinal univ univ_mem
  exact ⟨V, hV⟩

/-- The local-base definition agrees with the filter-basis interface. -/
theorem isLocalBase_iff_hasBasis :
    IsLocalBase x B ↔ (𝓝 x).HasBasis (· ∈ B) id := by
  constructor
  · intro h
    exact ⟨fun U => ⟨h.cofinal U, fun ⟨V, hV, hVU⟩ => mem_of_superset (h.mem_nhds V hV) hVU⟩⟩
  · intro h
    exact ⟨fun U hU => h.mem_of_mem hU, fun U hU => h.mem_iff.mp hU⟩

/-- All neighbourhoods form a local base. -/
theorem isLocalBase_nhds (x : X) : IsLocalBase x {U | U ∈ 𝓝 x} :=
  ⟨fun _ h => h, fun U hU => ⟨U, hU, Subset.rfl⟩⟩

/-- The least cardinality of a local base at a point. -/
noncomputable def localCharacter (x : X) : Cardinal.{u} :=
  sInf {κ | ∃ B : Set (Set X), IsLocalBase x B ∧ #B = κ}

/-- A local base attains the minimum defining local character. -/
theorem exists_localBase_cardinal_eq (x : X) :
    ∃ B : Set (Set X), IsLocalBase x B ∧ #B = localCharacter x := by
  have hne : {κ : Cardinal.{u} | ∃ B : Set (Set X), IsLocalBase x B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isLocalBase_nhds x, rfl⟩
  exact csInf_mem hne

/-- Any local base bounds the local character. -/
theorem IsLocalBase.localCharacter_le (hB : IsLocalBase x B) : localCharacter x ≤ #B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- A character bound is equivalent to the existence of a base of that size or smaller. -/
theorem localCharacter_le_iff {κ : Cardinal.{u}} :
    localCharacter x ≤ κ ↔ ∃ B : Set (Set X), IsLocalBase x B ∧ #B ≤ κ := by
  constructor
  · intro h
    obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
    exact ⟨B, hB, hcard.trans_le h⟩
  · rintro ⟨B, hB, hcard⟩
    exact hB.localCharacter_le.trans hcard

/-- Local character is positive at every point. -/
theorem one_le_localCharacter (x : X) : 1 ≤ localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
  rw [← hcard]
  have : Nonempty B := hB.nonempty.to_subtype
  exact Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero_iff.mpr ‹Nonempty B›)

/-- Replacing each base member by an open neighbourhood does not increase its size. -/
theorem IsLocalBase.exists_open (hB : IsLocalBase x B) :
    ∃ C : Set (Set X), IsLocalBase x C ∧ (∀ U ∈ C, IsOpen U) ∧ #C ≤ #B := by
  classical
  have hex : ∀ U : B, ∃ V : Set X, V ⊆ U.val ∧ IsOpen V ∧ x ∈ V :=
    fun U => mem_nhds_iff.mp (hB.mem_nhds U U.property)
  choose V hsub hopen hmem using hex
  refine ⟨range V, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro U ⟨i, rfl⟩
    exact (hopen i).mem_nhds (hmem i)
  · intro U hU
    obtain ⟨W, hW, hWU⟩ := hB.cofinal U hU
    exact ⟨V ⟨W, hW⟩, mem_range_self _, (hsub _).trans hWU⟩
  · rintro U ⟨i, rfl⟩
    exact hopen i
  · exact mk_range_le

/-- Character can equivalently be computed using open local bases. -/
theorem exists_open_localBase_cardinal_eq (x : X) :
    ∃ B : Set (Set X), IsLocalBase x B ∧ (∀ U ∈ B, IsOpen U) ∧
      #B = localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
  obtain ⟨C, hC, hCo, hCB⟩ := hB.exists_open
  exact ⟨C, hC, hCo, le_antisymm (hCB.trans_eq hcard) hC.localCharacter_le⟩

/-- An isolated point has character exactly one. -/
theorem localCharacter_eq_one_of_isOpen_singleton (hx : IsOpen ({x} : Set X)) :
    localCharacter x = 1 := by
  apply le_antisymm _ (one_le_localCharacter x)
  have hB : IsLocalBase x {({x} : Set X)} := by
    refine ⟨?_, ?_⟩
    · rintro U (rfl : U = {x})
      exact hx.mem_nhds (mem_singleton x)
    · intro U hU
      exact ⟨{x}, rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩
  simpa using hB.localCharacter_le

/-- First countability bounds raw local character by aleph-zero. -/
theorem localCharacter_le_aleph0 [FirstCountableTopology X] (x : X) :
    localCharacter x ≤ ℵ₀ := by
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hB : IsLocalBase x (range V) := by
    refine ⟨?_, ?_⟩
    · rintro U ⟨n, rfl⟩
      exact hV.toHasBasis.mem_of_mem trivial
    · intro U hU
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.mp hU
      exact ⟨V n, mem_range_self _, hn⟩
  have : Countable (range V) := (countable_range V).to_subtype
  exact hB.localCharacter_le.trans mk_le_aleph0

/-- The character of a space is the supremum of its local characters. -/
noncomputable def character (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, localCharacter x

/-- Every local character is bounded by the character of the whole space. -/
theorem localCharacter_le_character (x : X) : localCharacter x ≤ character X := by
  apply le_ciSup
  exact ⟨Cardinal.sum (fun x : X => localCharacter x), by
    rintro _ ⟨y, rfl⟩
    exact le_sum _ y⟩

/-- A uniform bound on local character bounds the character of the space. -/
theorem character_le_iff {κ : Cardinal.{u}} :
    character X ≤ κ ↔ ∀ x : X, localCharacter x ≤ κ := by
  exact ⟨fun h x => (localCharacter_le_character x).trans h, fun h => ciSup_le' h⟩

/-- A nonempty space has positive character. -/
theorem one_le_character [Nonempty X] : 1 ≤ character X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact (one_le_localCharacter x).trans (localCharacter_le_character x)

/-- First countability bounds the character of a space by aleph-zero. -/
theorem character_le_aleph0 [FirstCountableTopology X] : character X ≤ ℵ₀ :=
  character_le_iff.mpr localCharacter_le_aleph0

end TopologyByExample.CardinalFunctions

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.LocalReturn
section _Consolidated_010

/-!
# Delaying the return of a nonisolated point

Strong local homogeneity allows successive perturbations of a homeomorphism
away from the first finitely many points of an orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

/-- In any neighbourhood of a nonisolated point, a supported homeomorphism can
prevent that point from returning for any prescribed finite number of steps. -/
theorem exists_local_nonreturn {X : Type*} [TopologicalSpace X] [T1Space X]
    [StronglyLocallyHomogeneousSpace X] (p : X) (hp : ¬ IsOpen ({p} : Set X))
    (U : Set X) (hu : U ∈ 𝓝 p) (n : ℕ) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∀ i : ℕ, 0 < i → i ≤ n → f^[i] p ≠ p := by
  induction n with
  | zero => exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, fun i hi hi' ↦ by omega⟩
  | succ n ih =>
    obtain ⟨f, hf, hn⟩ := ih
    by_cases hr : f^[n + 1] p = p
    · let A := (fun i : ℕ ↦ f^[i] p) '' Icc 1 n
      have hpA : p ∉ A := by
        rintro ⟨i, hi, he⟩
        exact hn i hi.1 hi.2 he
      have ho : IsOpen (interior U \ A) := isOpen_interior.sdiff
        ((finite_Icc _ _).image _).isClosed
      obtain ⟨V, hv, hpv, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho
        ⟨mem_interior_iff_mem_nhds.mpr hu, hpA⟩
      obtain ⟨q, hq, hne⟩ : ∃ q ∈ V, q ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show V ⊆ {p} from fun x hx ↦ h x hx)
          (singleton_subset_iff.mpr hpv)) ▸ hv)
      obtain ⟨k, hk, hfix⟩ := hm p hpv q hq
      refine ⟨f.trans k, ?_, ?_⟩
      · intro x hx
        rw [Homeomorph.trans_apply, hf x hx]
        exact hfix x (fun he ↦ hx (interior_subset (hsub he).1))
      have same (i : ℕ) (hi : i ≤ n) : (f.trans k)^[i] p = f^[i] p := by
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hv'
          exact (hsub hv').2 ⟨i + 1, ⟨by omega, hi⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi hle
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hr, hk]
        exact hne
      · rw [same i (by omega)]
        exact hn i hi (by omega)
    · refine ⟨f, hf, fun i hi hle ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · exact hr
      · exact hn i hi (by omega)

end TopologyByExample.HomeoGroups

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.LocallyCompactCompression
section _Consolidated_011

/-!
# First countability from a locally compact compression

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- A weakly locally compact space admitting a continuous injection into a first-countable
Hausdorff space is first countable. -/
theorem firstCountable_of_weaklyLocallyCompact_compression
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [WeaklyLocallyCompactSpace X] [T2Space Y] [FirstCountableTopology Y]
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have he : IsClosedEmbedding (fun z : K ↦ f z.val) :=
    (hf.comp continuous_subtypeVal).isClosedEmbedding (hi.comp Subtype.val_injective)
  let _ : FirstCountableTopology K := he.isEmbedding.firstCountableTopology
  let z : K := ⟨x, mem_of_mem_nhds hxK⟩
  have hc : (map ((↑) : K → X) (𝓝 z)).IsCountablyGenerated := inferInstance
  rw [map_nhds_subtypeVal] at hc
  change (𝓝[K] x).IsCountablyGenerated at hc
  rwa [nhdsWithin_eq_nhds.mpr hxK] at hc

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.LocallyConnectedOrder
section _Consolidated_012

/-!
# Connected and locally connected linearly ordered spaces are locally compact

We prove that every preconnected linearly ordered topological space (LOTS) is locally compact
(`locallyCompactSpace_of_preconnectedSpace_orderTopology`), and more generally that every locally
connected LOTS is locally compact (`locallyCompactSpace_of_locallyConnectedSpace_orderTopology`).

A preconnected LOTS is densely ordered and order-complete (every nonempty bounded-above subset has
a least upper bound, and dually for greatest lower bounds), so it carries a
`ConditionallyCompleteLinearOrder` compatible with its topology; hence every closed interval
`[a, b]` is compact and forms a local base of compact neighborhoods. For a locally connected LOTS,
every point has an open connected (hence order-convex) neighborhood whose subspace topology
coincides with its induced order topology.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private theorem denselyOrdered_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : DenselyOrdered X := by
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra h
  push Not at h
  have hIic_eq : Iic a = Iio b := by
    ext x
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hx ↦ lt_of_le_of_lt hx hab, fun hx ↦ not_lt.mp fun hax ↦ not_le_of_gt hx (h x hax)⟩
  have hIci_eq : Ici b = Ioi a := by
    ext x
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hx ↦ lt_of_lt_of_le hab hx, fun hx ↦ h x hx⟩
  have hU : IsOpen (Iic a) := hIic_eq ▸ isOpen_Iio
  have hV : IsOpen (Ici b) := hIci_eq ▸ isOpen_Ioi
  have hcov : univ ⊆ Iic a ∪ Ici b := by
    intro x _
    by_cases hxa : x ≤ a
    · exact Or.inl hxa
    · exact Or.inr (h x (lt_of_not_ge hxa))
  have hne1 : (univ ∩ Iic a).Nonempty := ⟨a, trivial, le_rfl⟩
  have hne2 : (univ ∩ Ici b).Nonempty := ⟨b, trivial, le_rfl⟩
  obtain ⟨c, _, hca, hbc⟩ :=
    PreconnectedSpace.isPreconnected_univ (Iic a) (Ici b) hU hV hcov hne1 hne2
  exact not_lt_of_ge (hbc.trans hca) hab

private theorem exists_isLUB_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddAbove S) :
    ∃ s : X, IsLUB S s := by
  by_cases hmax : ∃ m ∈ S, ∀ s ∈ S, s ≤ m
  · obtain ⟨m, hmS, hm⟩ := hmax
    exact ⟨m, hm, fun y hy ↦ hy hmS⟩
  push Not at hmax
  by_contra hnolub
  let A : Set X := {y | ∃ s ∈ S, y ≤ s}
  let B : Set X := {y | ∀ s ∈ S, s < y}
  have hA_open : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro y ⟨s, hsS, hys⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hsS
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_lt hys hss')) ?_
    intro z hz
    exact ⟨s', hs'S, hz.le⟩
  have hB_open : IsOpen B := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyub : y ∈ upperBounds S := fun s hs ↦ (hy s hs).le
    have hnotlub : ¬ IsLUB S y := fun h ↦ hnolub ⟨y, h⟩
    have hnotlb : ¬ y ∈ lowerBounds (upperBounds S) := fun h ↦ hnotlub ⟨hyub, h⟩
    rw [mem_lowerBounds] at hnotlb
    push Not at hnotlb
    obtain ⟨z, hzub, hzy⟩ := hnotlb
    refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy) ?_
    intro w hw s hs
    exact lt_of_le_of_lt (hzub hs) hw
  have hcov : univ ⊆ A ∪ B := by
    intro y _
    by_cases h : ∀ s ∈ S, s < y
    · exact Or.inr h
    · push Not at h
      exact Or.inl h
  have hneA : (univ ∩ A).Nonempty := by
    obtain ⟨s, hs⟩ := hne
    exact ⟨s, trivial, s, hs, le_rfl⟩
  have hneB : (univ ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := hbdd
    refine ⟨u, trivial, fun s hs ↦ ?_⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hs
    exact lt_of_lt_of_le hss' (hu hs'S)
  obtain ⟨c, _, ⟨s, hsS, hcs⟩, hcB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hA_open hB_open hcov hneA hneB
  exact not_lt_of_ge hcs (hcB s hsS)

private theorem exists_isGLB_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddBelow S) :
    ∃ s : X, IsGLB S s := by
  have : PreconnectedSpace Xᵒᵈ :=
    ⟨fun U V hU hV hcov hne1 hne2 ↦
      PreconnectedSpace.isPreconnected_univ (α := X) U V hU hV hcov hne1 hne2⟩
  have hne' : (OrderDual.ofDual ⁻¹' S).Nonempty := hne
  have hbdd' : BddAbove (OrderDual.ofDual ⁻¹' S) := hbdd
  obtain ⟨s, hs⟩ := exists_isLUB_of_preconnectedSpace_orderTopology (X := Xᵒᵈ) hne' hbdd'
  exact ⟨OrderDual.ofDual s, hs⟩

private theorem isCompact_Icc_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp [h']
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp [h']
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

/-- Every preconnected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : LocallyCompactSpace X := by
  by_cases hneX : Nonempty X
  · have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace_orderTopology
    have hcomp : ∀ a b : X, IsCompact (Icc a b) := isCompact_Icc_of_preconnected
    refine ⟨fun x s hs ↦ ?_⟩
    by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
    · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨l', hll', hl'x⟩ := exists_between hlx
      obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
      refine ⟨Icc l' u',
        Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hl'x, hxu'⟩) Ioo_subset_Icc_self,
        ?_, hcomp l' u'⟩
      intro y ⟨hly, hyu⟩
      rcases le_total y x with hyx | hxy
      · exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
      · exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
    · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨l', hll', hl'x⟩ := exists_between hlx
      have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
      refine ⟨Icc l' x, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hl'x)
        (fun y hy ↦ ⟨hy.le, hmax y⟩), ?_, hcomp l' x⟩
      intro y ⟨hly, hyx⟩
      exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
    · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
      have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
      refine ⟨Icc x u', Filter.mem_of_superset (isOpen_Iio.mem_nhds hxu')
        (fun y hy ↦ ⟨hmin y, hy.le⟩), ?_, hcomp x u'⟩
      intro y ⟨hxy, hyu⟩
      exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
    · have hsub : ∀ y : X, y = x := fun y ↦
        le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
      refine ⟨{x}, Filter.mem_of_superset univ_mem (fun y _ ↦ hsub y),
        singleton_subset_iff.mpr (mem_of_mem_nhds hs), isCompact_singleton⟩
  · refine ⟨fun x _ _ ↦ (hneX ⟨x⟩).elim⟩

private theorem orderTopology_subtype_of_isOpen_ordConnected
    {X : Type*} [τ : TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    {V : Set X} (hVopen : IsOpen V) (hVconv : V.OrdConnected) :
    OrderTopology V := by
  constructor
  apply le_antisymm
  · change _ ≤ TopologicalSpace.generateFrom _
    rw [TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro s ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · intro S hS
    let tOrd : TopologicalSpace V :=
      TopologicalSpace.generateFrom {s | ∃ a : V, s = Ioi a ∨ s = Iio a}
    change @IsOpen V tOrd S
    have hV_val_open : IsOpen (Subtype.val '' S) :=
      hVopen.isOpenMap_subtypeVal S hS
    rw [@isOpen_iff_mem_nhds V tOrd]
    intro v hvS
    have hmem : Subtype.val '' S ∈ 𝓝 v.val :=
      hV_val_open.mem_nhds ⟨v, hvS, rfl⟩
    have hleft : ∃ L : Set V, @IsOpen V tOrd L ∧ v ∈ L ∧ ∀ w ∈ L, w ≤ v → w ∈ S := by
      by_cases hlt : (Iio v.val).Nonempty
      · obtain ⟨l, hlv, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hmem hlt
        by_cases hlV : l ∈ V
        · refine ⟨Ioi ⟨l, hlV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨l, hlV⟩, Or.inl rfl⟩,
            hlv, fun w hw hwv ↦ ?_⟩
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hw, hwv⟩
          exact Subtype.ext huw ▸ huS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
          have hlw : l < w.val := by
            by_contra hwl
            have hwl' : w.val ≤ l := not_lt.mp hwl
            exact hlV (hVconv.out w.property v.property ⟨hwl', hlv.le⟩)
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hlw, hwv⟩
          exact Subtype.ext huw ▸ huS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm hwv (not_lt.mp fun h ↦ hlt ⟨w.val, h⟩))
        exact hweq ▸ hvS
    have hright : ∃ R : Set V, @IsOpen V tOrd R ∧ v ∈ R ∧ ∀ w ∈ R, v ≤ w → w ∈ S := by
      by_cases hgt : (Ioi v.val).Nonempty
      · obtain ⟨u, hvu, hIco⟩ := exists_Ico_subset_of_mem_nhds hmem hgt
        by_cases huV : u ∈ V
        · refine ⟨Iio ⟨u, huV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨u, huV⟩, Or.inr rfl⟩,
            hvu, fun w hw hvw ↦ ?_⟩
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hw⟩
          exact Subtype.ext hzw ▸ hzS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
          have hwu : w.val < u := by
            by_contra huw
            have huw' : u ≤ w.val := not_lt.mp huw
            exact huV (hVconv.out v.property w.property ⟨hvu.le, huw'⟩)
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hwu⟩
          exact Subtype.ext hzw ▸ hzS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm (not_lt.mp fun h ↦ hgt ⟨w.val, h⟩) hvw)
        exact hweq ▸ hvS
    obtain ⟨L, hLo, hvL, hLS⟩ := hleft
    obtain ⟨R, hRo, hvR, hRS⟩ := hright
    refine Filter.mem_of_superset ((@IsOpen.inter V tOrd L R hLo hRo).mem_nhds ⟨hvL, hvR⟩) ?_
    intro w ⟨hwL, hwR⟩
    rcases le_total w v with hwv | hvw
    · exact hLS w hwL hwv
    · exact hRS w hwR hvw

/-- Every locally connected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_locallyConnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [LocallyConnectedSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨V, ⟨hVopen, hxV, hVconn⟩, hVs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hs
  have hVord : OrderTopology V :=
    orderTopology_subtype_of_isOpen_ordConnected hVopen hVconn.isPreconnected.ordConnected
  have hVpre : PreconnectedSpace V :=
    Subtype.preconnectedSpace hVconn.isPreconnected
  have hVlc : LocallyCompactSpace V :=
    locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hKnhds, _, hKcomp⟩ :=
    hVlc.local_compact_nhds ⟨x, hxV⟩ univ univ_mem
  refine ⟨Subtype.val '' K, ?_, ?_, hKcomp.image continuous_subtypeVal⟩
  · rw [mem_nhds_iff] at hKnhds ⊢
    obtain ⟨W, hWK, hWopen, hxW⟩ := hKnhds
    exact ⟨Subtype.val '' W, image_mono hWK, hVopen.isOpenMap_subtypeVal W hWopen,
      ⟨⟨x, hxV⟩, hxW, rfl⟩⟩
  · rintro _ ⟨w, _, rfl⟩
    exact hVs w.property

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.LocallyConnectedPaths
section _Consolidated_013

/-!
# Small connected chains in locally connected metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]

/-- Two points belonging to one small open connected set. -/
def SmallLink (ε : ℝ) (x y : X) : Prop :=
  ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ y ∈ V ∧
    ∀ u ∈ V, ∀ v ∈ V, dist u v < ε

/-- Local connectedness supplies connected neighbourhoods of small diameter. -/
theorem exists_small_neighbourhood (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧
      ∀ u ∈ V, ∀ v ∈ V, dist u v < ε := by
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hV⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      (ball_mem_nhds x (half_pos hε))
  refine ⟨V, hVo, hVc, hxV, fun u hu v hv ↦ ?_⟩
  have hu' : dist u x < ε / 2 := hV hu
  have hv' : dist v x < ε / 2 := hV hv
  calc
    dist u v ≤ dist u x + dist x v := dist_triangle _ _ _
    _ < ε := by rw [dist_comm x v]; linarith

/-- Connectedness turns small connected neighbourhoods into finite chains. -/
theorem smallLink_chain [PreconnectedSpace X] {ε : ℝ} (hε : 0 < ε) (x y : X) :
    Relation.ReflTransGen (SmallLink ε) x y := by
  let A : Set X := {z | Relation.ReflTransGen (SmallLink ε) x z}
  have hAo : IsOpen A := isOpen_iff_mem_nhds.mpr fun z hz ↦ by
    obtain ⟨V, hVo, hVc, hzV, hV⟩ := exists_small_neighbourhood z hε
    exact Filter.mem_of_superset (hVo.mem_nhds hzV) fun w hw ↦
      hz.tail ⟨V, hVo, hVc, hzV, hw, hV⟩
  have hAc : IsOpen Aᶜ := isOpen_iff_mem_nhds.mpr fun z hz ↦ by
    obtain ⟨V, hVo, hVc, hzV, hV⟩ := exists_small_neighbourhood z hε
    refine Filter.mem_of_superset (hVo.mem_nhds hzV) fun w hw hwA ↦ ?_
    exact hz (hwA.tail ⟨V, hVo, hVc, hw, hzV, hV⟩)
  have he : A = univ := IsClopen.eq_univ ⟨by simpa using hAc.isClosed_compl, hAo⟩
    ⟨x, Relation.ReflTransGen.refl⟩
  change y ∈ A
  rw [he]
  exact mem_univ y

/-- A small link whose witnessing neighbourhood lies in a prescribed set. -/
def SmallLinkWithin (ε : ℝ) (U : Set X) (x y : X) : Prop :=
  ∃ V : Set X, V ⊆ U ∧ IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ y ∈ V ∧
    ∀ u ∈ V, ∀ v ∈ V, dist u v < ε

/-- Chains can be refined inside any connected open neighbourhood. -/
theorem smallLink_chain_within {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    Relation.ReflTransGen (SmallLinkWithin ε U) x y := by
  let : LocallyConnectedSpace U := hU.isOpenEmbedding_subtypeVal.locallyConnectedSpace
  let : PreconnectedSpace U := isPreconnected_iff_preconnectedSpace.mp hUc
  have h := smallLink_chain hε (⟨x, hx⟩ : U) ⟨y, hy⟩
  refine Relation.ReflTransGen.lift (fun z : U ↦ (z : X)) (fun a b hab ↦ ?_) _ _ h
  obtain ⟨V, hVo, hVc, ha, hb, hV⟩ := hab
  refine ⟨Subtype.val '' V, ?_, hU.isOpenMap_subtypeVal V hVo,
    hVc.image _ continuous_subtypeVal.continuousOn, mem_image_of_mem _ ha,
    mem_image_of_mem _ hb, ?_⟩
  · rintro z ⟨w, _, rfl⟩
    exact w.property
  · rintro u ⟨a, ha, rfl⟩ v ⟨b, hb, rfl⟩
    exact hV a ha b hb

/-- A reflexive transitive relation witness gives a finite sequence of links. -/
theorem finite_chain {α : Type*} {r : α → α → Prop} {a b : α}
    (h : Relation.ReflTransGen r a b) :
    ∃ n : ℕ, ∃ f : ℕ → α, f 0 = a ∧ f n = b ∧ ∀ i < n, r (f i) (f (i + 1)) := by
  classical
  induction h with
  | refl => exact ⟨0, fun _ ↦ a, rfl, rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | @tail b c hab hbc ih =>
    obtain ⟨n, f, hf0, hfn, hf⟩ := ih
    refine ⟨n + 1, Function.update f (n + 1) c, ?_, by simp, fun i hi ↦ ?_⟩
    · simpa using hf0
    · by_cases hin : i = n
      · subst i
        simpa [Function.update_of_ne (show n ≠ n + 1 by omega), hfn] using hbc
      · have hil : i < n := by omega
        simpa [Function.update_of_ne (show i ≠ n + 1 by omega),
          Function.update_of_ne (show i + 1 ≠ n + 1 by omega)] using hf i hil

/-- A connected open set admits finite refinements by small connected open sets. -/
theorem finite_small_chain_within {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ n : ℕ, ∃ f : ℕ → X, f 0 = x ∧ f n = y ∧
      ∀ i < n, SmallLinkWithin ε U (f i) (f (i + 1)) :=
  finite_chain (smallLink_chain_within hU hUc hε hx hy)

end TopologyByExample.LocallyConnectedPaths

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ConnectedPolygonRefinement
section _Consolidated_014

/-!
# Refining connected polygonal paths

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]

/-- A point has a small connected open neighbourhood inside any given open set. -/
theorem smallLinkWithin_self {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U)
    {ε : ℝ} (hε : 0 < ε) : SmallLinkWithin ε U x x := by
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hV⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      (Filter.inter_mem (hU.mem_nhds hx) (ball_mem_nhds x (half_pos hε)))
  refine ⟨V, fun z hz ↦ (hV hz).1, hVo, hVc, hxV, hxV, fun a ha b hb ↦ ?_⟩
  have ha' : dist a x < ε / 2 := (hV ha).2
  have hb' : dist b x < ε / 2 := (hV hb).2
  calc
    dist a b ≤ dist a x + dist x b := dist_triangle _ _ _
    _ < ε := by rw [dist_comm x b]; linarith

omit [LocallyConnectedSpace X] in
/-- A finite small-link chain gives a polygon with equally small labelled sets. -/
theorem exists_polygon_of_chain {ε : ℝ} {U : Set X} {x y : X}
    (hself : SmallLinkWithin ε U x x)
    (h : Relation.ReflTransGen (SmallLinkWithin ε U) x y) :
    ∃ p : Polygon X x y, p.Small dist ε ∧ p.Within U := by
  induction h with
  | refl =>
    obtain ⟨V, hVU, hVo, hVc, hx, _, hV⟩ := hself
    exact ⟨.segment V hVo hVc hx hx, fun a ha b hb ↦ (hV a ha b hb).le, hVU⟩
  | @tail b c hab hbc ih =>
    obtain ⟨p, hp, hpin⟩ := ih
    obtain ⟨V, hVU, hVo, hVc, hb, hc, hV⟩ := hbc
    exact ⟨.join p (.segment V hVo hVc hb hc),
      ⟨hp, fun a ha b hb ↦ (hV a ha b hb).le⟩, hpin, hVU⟩

/-- Any two points in a connected open set admit arbitrarily small polygonal refinements. -/
theorem exists_small_polygon {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Polygon X x y, p.Small dist ε ∧ p.Within U :=
  exists_polygon_of_chain (smallLinkWithin_self hU hx hε)
    (smallLink_chain_within hU hUc hε hx hy)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [LocallyConnectedSpace X] in
/-- Every point on a small polygon is close to a vertex in the original metric space. -/
theorem polygon_near_vertex {e : X → E} (he : Isometry e) {δ : ℝ}
    {x y : X} (p : Polygon X x y) (hp : p.Small dist δ)
    {S : Set X} (hS : p.Within S) (t : unitInterval) :
    ∃ z ∈ S, dist (Polygon.path e p t) (e z) ≤ δ := by
  induction p generalizing t with
  | @segment x y U ho hc hx hy =>
    refine ⟨x, hS hx, ?_⟩
    have hball (z : X) (hz : z ∈ U) : e z ∈ closedBall (e x) δ := by
      change dist (e z) (e x) ≤ δ
      rw [he.dist_eq]
      exact hp z hz x hx
    exact Polygon.path_mem (convex_closedBall (e x) δ) hball
      (.segment U ho hc hx hy) (Subset.refl U) t
  | join p q ihp ihq =>
    change ∃ z ∈ S, dist (((Polygon.path e p).trans (Polygon.path e q)) t) (e z) ≤ δ
    rw [Path.trans_apply]
    split_ifs
    · exact ihp hp.1 hS.1 _
    · exact ihq hp.2 hS.2 _

/-- Refining each leaf preserves its ambient set and changes the path by a controlled amount. -/
theorem exists_polygon_refinement {e : X → E} (he : Isometry e)
    {ε δ : ℝ} (hε : 0 < ε) {x y : X} (p : Polygon X x y) (hp : p.Small dist δ) :
    ∃ q : Polygon X x y, q.Small dist ε ∧
      (∀ S, p.Within S → q.Within S) ∧
      ∀ t, dist (Polygon.path e q t) (Polygon.path e p t) ≤ 2 * δ := by
  induction p with
  | @segment x y U ho hc hx hy =>
    obtain ⟨q, hq, hqin⟩ := exists_small_polygon ho hc.isPreconnected hε hx hy
    have hball (z : X) (hz : z ∈ U) : e z ∈ closedBall (e x) δ := by
      change dist (e z) (e x) ≤ δ
      rw [he.dist_eq]
      exact hp z hz x hx
    refine ⟨q, hq, fun S hS ↦ hqin.mono hS, fun t ↦ ?_⟩
    have hnew := Polygon.path_mem (convex_closedBall (e x) δ) hball q hqin t
    have hold := Polygon.path_mem (convex_closedBall (e x) δ) hball
      (.segment U ho hc hx hy) (Subset.refl U) t
    have htri := dist_triangle (Polygon.path e q t) (e x)
      (Polygon.path e (.segment U ho hc hx hy) t)
    rw [dist_comm (e x)] at htri
    change dist _ _ ≤ δ at hnew hold
    linarith
  | join p q ihp ihq =>
    obtain ⟨p', hp', hpin, hpd⟩ := ihp hp.1
    obtain ⟨q', hq', hqin, hqd⟩ := ihq hp.2
    refine ⟨.join p' q', ⟨hp', hq'⟩, fun S hS ↦ ⟨hpin S hS.1, hqin S hS.2⟩, ?_⟩
    exact Polygon.dist_trans_le _ _ _ _ hpd hqd

end TopologyByExample.LocallyConnectedPaths

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ConnectedPolygonLimit
section _Consolidated_015

/-!
# Limits of connected polygon refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric Filter
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Successively refined polygons converge to a path in the closure of the embedded open set. -/
theorem exists_path_in_closure {e : X → E} (he : Isometry e)
    {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U) {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Path (e x) (e y), range p ⊆ closure (e '' U) := by
  classical
  let A (n : ℕ) := {p : Polygon X x y // p.Small dist ((1 / 2 : ℝ) ^ n) ∧ p.Within U}
  obtain ⟨p₀, hp₀, hp₀U⟩ := exists_small_polygon hU hUc (show (0 : ℝ) < 1 by norm_num) hx hy
  have step (n : ℕ) (p : A n) : ∃ q : A (n + 1),
      ∀ t, dist (Polygon.path e q.val t) (Polygon.path e p.val t) ≤ 2 * (1 / 2 : ℝ) ^ n := by
    obtain ⟨q, hq, hqin, hdist⟩ := exists_polygon_refinement he
      (show 0 < (1 / 2 : ℝ) ^ (n + 1) by positivity) p.val p.property.1
    exact ⟨⟨q, hq, hqin U p.property.2⟩, hdist⟩
  choose next hnext using step
  let p : (n : ℕ) → A n := Nat.rec ⟨p₀, by simpa using hp₀, hp₀U⟩ next
  let f : ℕ → C(unitInterval, E) := fun n ↦ (Polygon.path e (p n).val).toContinuousMap
  have hcauchy : CauchySeq f := by
    apply cauchySeq_of_le_geometric (1 / 2 : ℝ) 2 (by norm_num)
    intro n
    apply (ContinuousMap.dist_le (by positivity)).mpr
    intro t
    rw [dist_comm]
    exact hnext n (p n) t
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have heval (t : unitInterval) : Tendsto (fun n ↦ f n t) atTop (𝓝 (g t)) :=
    ((continuous_eval_const t).tendsto g).comp hg
  have h0 : g 0 = e x := by
    have h : e x = g 0 := by simpa [f] using heval 0
    exact h.symm
  have h1 : g 1 = e y := by
    have h : e y = g 1 := by simpa [f] using heval 1
    exact h.symm
  refine ⟨{ toContinuousMap := g, source' := h0, target' := h1 }, ?_⟩
  rintro _ ⟨t, rfl⟩
  change g t ∈ closure (e '' U)
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  have hpow : ∀ᶠ n : ℕ in atTop, (1 / 2 : ℝ) ^ n < ε / 2 :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).eventually (gt_mem_nhds (half_pos hε))
  have hclose : ∀ᶠ n : ℕ in atTop, dist (f n t) (g t) < ε / 2 :=
    (tendsto_iff_dist_tendsto_zero.mp (heval t)).eventually (gt_mem_nhds (half_pos hε))
  obtain ⟨n, hn, hn'⟩ := (hpow.and hclose).exists
  obtain ⟨z, hz, hzd⟩ := polygon_near_vertex he (p n).val (p n).property.1 (p n).property.2 t
  refine ⟨e z, ⟨z, hz, rfl⟩, ?_⟩
  have hb : dist (g t) (e z) < ε := by
    have ht := dist_triangle (g t) (f n t) (e z)
    have hzd' : dist (f n t) (e z) ≤ (1 / 2 : ℝ) ^ n := hzd
    have hn'' : dist (g t) (f n t) < ε / 2 := by simpa only [dist_comm] using hn'
    linarith
  simpa [dist_comm] using hb

end TopologyByExample.LocallyConnectedPaths

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CompleteLocallyConnected
section _Consolidated_016

/-!
# Local path connectedness of complete locally connected metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric Filter
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X] [CompleteSpace X]

/-- Two points of a connected open set can be joined inside its closure. -/
theorem exists_path_in_closure_complete {U : Set X} (hU : IsOpen U)
    (hUc : IsPreconnected U) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Path x y, range p ⊆ closure U := by
  classical
  let e := MetricBanachEmbedding.embed x
  have he := MetricBanachEmbedding.isometry_embed x
  have hec := MetricBanachEmbedding.isClosedEmbedding_embed x
  obtain ⟨p, hp⟩ := exists_path_in_closure he hU hUc hx hy
  have hsub : closure (e '' U) ⊆ range e := closure_minimal
    (by rintro z ⟨w, _, rfl⟩; exact mem_range_self _) hec.isClosed_range
  have hpre (t : unitInterval) : ∃ z, e z = p t := hsub (hp (mem_range_self t))
  choose r hr using hpre
  have hrc : Continuous r := he.isEmbedding.isInducing.continuous_iff.mpr (by
    change Continuous (fun t ↦ e (r t))
    exact p.continuous.congr fun t ↦ (hr t).symm)
  have h0 : r 0 = x := he.injective ((hr 0).trans p.source)
  have h1 : r 1 = y := he.injective ((hr 1).trans p.target)
  refine ⟨{ toFun := r, continuous_toFun := hrc, source' := h0, target' := h1 }, ?_⟩
  rintro _ ⟨t, rfl⟩
  rw [he.isEmbedding.closure_eq_preimage_closure_image]
  change e (r t) ∈ closure (e '' U)
  rw [hr]
  exact hp (mem_range_self t)

/-- A complete locally connected metric space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [hasBasis_self]
  intro O hO
  obtain ⟨K, hKnhds, hKclosed, hKO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVK⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hKnhds
  have hcl : closure V ⊆ O := (closure_minimal hVK hKclosed).trans hKO
  have hVpath : V ⊆ pathComponentIn O x := by
    intro y hy
    obtain ⟨p, hp⟩ := exists_path_in_closure_complete hVo hVc.isPreconnected hxV hy
    exact ⟨p, fun t ↦ hcl (hp (mem_range_self t))⟩
  exact ⟨pathComponentIn O x, Filter.mem_of_superset (hVo.mem_nhds hxV) hVpath,
    isPathConnected_pathComponentIn (mem_of_mem_nhds hO), pathComponentIn_subset⟩

end TopologyByExample.LocallyConnectedPaths

namespace TopologyByExample

/-- Every completely metrizable locally connected space is locally path connected. -/
theorem locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
    {Y : Type*} [TopologicalSpace Y] [IsCompletelyMetrizableSpace Y]
    [LocallyConnectedSpace Y] : LocallyPathConnectedSpace Y := by
  let := upgradeIsCompletelyMetrizable Y
  exact LocallyConnectedPaths.locallyPathConnectedSpace

end TopologyByExample

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.LocallyConnectedZeroDimensional
section _Consolidated_017

/-!
# Perfect normality of locally connected zero-dimensional spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

/-- Every open set in a locally connected zero-dimensional space is closed. -/
theorem isClosed_of_isOpen_of_locallyConnected_zeroDimensional {U : Set X} (hU : IsOpen U) :
    IsClosed U := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
  intro y hy hyU
  have hsub := connectedComponent_subset_of_isOpen hU hyU
  rw [← connectedComponent_eq hy] at hsub
  exact hx (hsub mem_connectedComponent)

/-- Every closed set in a locally connected zero-dimensional space is open. -/
theorem isOpen_of_isClosed_of_locallyConnected_zeroDimensional {F : Set X} (hF : IsClosed F) :
    IsOpen F := by
  simpa only [compl_compl] using
    (isClosed_of_isOpen_of_locallyConnected_zeroDimensional hF.isOpen_compl).isOpen_compl

/-- A locally connected zero-dimensional space is perfectly normal. -/
theorem perfectlyNormalSpace_of_locallyConnected_zeroDimensional : PerfectlyNormalSpace X where
  normal s t hs ht hst :=
    ⟨s, t, isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs,
      isOpen_of_isClosed_of_locallyConnected_zeroDimensional ht, subset_rfl, subset_rfl, hst⟩
  closed_gdelta _ hs := (isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs).isGδ

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.LocallyFiniteMap
section _Consolidated_018

/-!
# Locally finite families as maps into a uniform function space

A bounded family of continuous real functions, each zero outside a member of a
locally finite family, defines a continuous map into the uniform function
metric. Near any point only finitely many coordinates can be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] [TopologicalSpace ι] [DiscreteTopology ι]

/-- A uniformly bounded family gives a pointwise map into bounded functions on a discrete index. -/
def boundedFamilyMap (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1) :
    X → ι →ᵇ ℝ := fun x ↦
  BoundedContinuousFunction.mkOfDiscrete (fun i ↦ f i x) 1
    (fun i j ↦ Real.dist_le_of_mem_Icc_01 (hf i x) (hf j x))

/-- Evaluation of the bounded family map is the original coordinate function. -/
@[simp] theorem boundedFamilyMap_apply (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1)
    (x : X) (i : ι) : boundedFamilyMap f hf x i = f i x := rfl

/-- Local finiteness of supports upgrades coordinatewise continuity to uniform-metric continuity. -/
theorem continuous_boundedFamilyMap (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1)
    (U : ι → Set X) (hU : LocallyFinite U) (hzero : ∀ i x, x ∉ U i → f i x = 0) :
    Continuous (boundedFamilyMap f hf) := by
  apply continuous_iff_continuousAt.2
  intro x
  refine (nhds_basis_closedBall.tendsto_right_iff).2 fun ε hε ↦ ?_
  obtain ⟨V, hxV, hfin⟩ := hU x
  have hcoord : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | (U i ∩ V).Nonempty},
      dist (f i y) (f i x) ≤ ε := by
    apply (eventually_all_finite hfin).2
    intro i _
    exact (f i).continuous.continuousAt (closedBall_mem_nhds _ hε)
  filter_upwards [hxV, hcoord] with y hyV hy
  apply (BoundedContinuousFunction.dist_le hε.le).2
  intro i
  by_cases hi : (U i ∩ V).Nonempty
  · exact hy i hi
  · have hix : x ∉ U i := fun hx ↦ hi ⟨x, hx, mem_of_mem_nhds hxV⟩
    have hiy : y ∉ U i := fun hy ↦ hi ⟨y, hy, hyV⟩
    simp only [boundedFamilyMap_apply, hzero i x hix, hzero i y hiy, dist_self]
    exact hε.le

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.MetacompactnessSigmaLocallyFiniteBase
section _Consolidated_019

/-!
# Countable metacompactness with a σ-locally finite base

A countably metacompact space with a σ-locally finite base is metacompact
(`TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase`).
Given an open cover `U` and the layers `B n` of the base, let `C n` be the members of `B n` lying
in some member of `U`, and `W n` the union of the `C k` with `k ≤ n`. The increasing open sets
`W n` cover the space; a point-finite open refinement `V` of them gives the point-finite open
refinement `{v ∩ b : v ∈ V, b ∈ C k, k ≤ n(v)}` of `U`, where `v ⊆ W (n v)`. Only the point
finiteness of each layer is used. This is the classical argument and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably metacompact space with a σ-locally finite base is metacompact. -/
theorem metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase
    [CountablyMetacompactSpace X] [SigmaLocallyFiniteBase X] : MetacompactSpace X := by
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun U hUo hU ↦ ?_⟩
  let C : ℕ → Set (Set X) := fun n ↦ {b | b ∈ B n ∧ ∃ u ∈ U, b ⊆ u}
  let W : ℕ → Set X := fun n ↦ ⋃ k ∈ Iic n, ⋃₀ C k
  have hBo : ∀ n, ∀ b ∈ B n, IsOpen b := fun n b hb ↦ hB.isOpen (mem_iUnion.2 ⟨n, hb⟩)
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_biUnion fun k _ ↦ isOpen_sUnion fun b hb ↦ hBo k b hb.1
  have hWcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨b, hb, hxb, hbu⟩ := hB.exists_subset_of_mem_open hxu (hUo u hu)
    obtain ⟨k, hk⟩ := mem_iUnion.1 hb
    exact mem_sUnion.2 ⟨W k, mem_range_self k,
      mem_biUnion (x := k) (mem_Iic.2 le_rfl) (mem_sUnion.2 ⟨b, ⟨hk, u, hu, hbu⟩, hxb⟩)⟩
  obtain ⟨V, hVo, hVcov, hVfin, hVW⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range W) (countable_range W) (forall_mem_range.2 hWo) hWcov
  have hVW' : ∀ v ∈ V, ∃ m, v ⊆ W m := fun v hv ↦ by
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hVW v hv
    exact ⟨m, hm⟩
  choose! n hn using hVW'
  let V' : Set (Set X) :=
    {s | ∃ v ∈ V, ∃ k ∈ Iic (n v), ∃ b ∈ C k, s = v ∩ b}
  refine ⟨V', ?_, ?_, fun x ↦ ?_, ?_⟩
  · rintro _ ⟨v, hv, k, -, b, hb, rfl⟩
    exact (hVo v hv).inter (hBo k b hb.1)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hn v hv hxv)
    obtain ⟨b, hb, hxb⟩ := mem_sUnion.1 hxk
    exact mem_sUnion.2 ⟨v ∩ b, ⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
  · -- The members of `V'` through `x` come from finitely many `v` and finitely many `b`.
    have hVx : {v | v ∈ V ∧ x ∈ v}.Finite := by
      refine ((hVfin x).image Subtype.val).subset ?_
      rintro v ⟨hv, hxv⟩
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    have hBx : ∀ k, {b | b ∈ B k ∧ x ∈ b}.Finite := fun k ↦ by
      refine (((hBf k).point_finite x).image Subtype.val).subset ?_
      rintro b ⟨hb, hxb⟩
      exact ⟨⟨b, hb⟩, hxb, rfl⟩
    have hfin : {s | s ∈ V' ∧ x ∈ s}.Finite := by
      refine (hVx.biUnion fun v _ ↦ (finite_Iic (n v)).biUnion fun k _ ↦
        (hBx k).image fun b ↦ v ∩ b).subset ?_
      rintro _ ⟨⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
      exact mem_biUnion (x := v) ⟨hv, hxv⟩ <| mem_biUnion (x := k) hk ⟨b, ⟨hb.1, hxb⟩, rfl⟩
    exact (hfin.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩
  · rintro _ ⟨v, -, k, -, b, ⟨-, u, hu, hbu⟩, rfl⟩
    exact ⟨u, hu, inter_subset_right.trans hbu⟩

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.MillerPlaneArches
section _Consolidated_020

/-!
# Disjoint polygonal arches with a retained vertical limit

A pair of straight segments joins symmetric points to an apex above their
center. The apex height is one plus the horizontal radius, so arches of
vanishing width retain a nondegenerate vertical limit. At a fixed center,
two arms meet only at a common starting point or the shared apex of a
reflected pair. All coordinate statements are quantitative identities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

/-- A straight half-arch, with nonvanishing vertical size as its width tends to zero. -/
def arch (a x u : ℝ) : ℝ × ℝ :=
  (a + (x - a) * (1 - u), (1 + |x - a|) * u)

/-- The arch varies continuously with its center, endpoint and time. -/
theorem continuous_arch : Continuous (fun p : ℝ × ℝ × ℝ ↦ arch p.1 p.2.1 p.2.2) := by
  unfold arch
  fun_prop

/-- The arch starts at its specified horizontal endpoint. -/
theorem arch_zero (a x : ℝ) : arch a x 0 = (x, 0) := by
  ext <;> simp [arch]

/-- The two arms of a reflected pair have the same apex. -/
theorem arch_one (a x : ℝ) : arch a x 1 = (a, 1 + |x - a|) := by
  simp [arch]

/-- The horizontal displacement never exceeds its initial radius. -/
theorem arch_horizontal (a x : ℝ) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    |(arch a x u).1 - a| = |x - a| * (1 - u) := by
  rw [show (arch a x u).1 - a = (x - a) * (1 - u) by simp [arch]]
  rw [abs_mul, abs_of_nonneg (show 0 ≤ 1 - u from sub_nonneg.mpr hu.2)]

/-- The point lies on the horizontal segment between its endpoint and center. -/
theorem arch_fst_mem_interval {a x u l r : ℝ} (ha : a ∈ Icc l r) (hx : x ∈ Icc l r)
    (hu : u ∈ Icc (0 : ℝ) 1) : (arch a x u).1 ∈ Icc l r := by
  change l ≤ a + (x - a) * (1 - u) ∧ a + (x - a) * (1 - u) ≤ r
  constructor
  · nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hu.2),
      mul_nonneg (sub_nonneg.mpr ha.1) hu.1]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hx.2) (sub_nonneg.mpr hu.2),
      mul_nonneg (sub_nonneg.mpr ha.2) hu.1]

/-- Horizontal distance and vertical height determine the radius and time. -/
theorem radius_time_unique {r s u v : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s)
    (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1)
    (hd : r * (1 - u) = s * (1 - v)) (hh : (1 + r) * u = (1 + s) * v) :
    r = s ∧ u = v := by
  have hsum : r + u = s + v := by nlinarith
  have hprod : (r - s) * (1 + s - u) = 0 := by
    have hm := congrArg (fun z : ℝ ↦ z * (1 + s)) hsum
    nlinarith
  have hrs : r = s := by
    rcases mul_eq_zero.mp hprod with he | he
    · exact sub_eq_zero.mp he
    · have hs0 : s = 0 := by linarith [hu.2]
      have hu1 : u = 1 := by linarith
      have hr0 : r = 0 := by linarith [hv.2]
      exact hr0.trans hs0.symm
  exact ⟨hrs, by linarith⟩

/-- At a fixed center, equality determines time and radius exactly. -/
theorem arch_eq_radius_time {a x y u v : ℝ} (hu : u ∈ Icc (0 : ℝ) 1)
    (hv : v ∈ Icc (0 : ℝ) 1) (he : arch a x u = arch a y v) :
    |x - a| = |y - a| ∧ u = v := by
  apply radius_time_unique (abs_nonneg _) (abs_nonneg _) hu hv
  · have hh := congrArg (fun p : ℝ × ℝ ↦ |p.1 - a|) he
    rwa [arch_horizontal a x hu, arch_horizontal a y hv] at hh
  · exact congrArg Prod.snd he

/-- Arms with the same center meet only by exact agreement or at a reflected common apex. -/
theorem arch_eq_iff {a x y u v : ℝ} (hu : u ∈ Icc (0 : ℝ) 1)
    (hv : v ∈ Icc (0 : ℝ) 1) : arch a x u = arch a y v ↔
    u = v ∧ (x = y ∨ (u = 1 ∧ x + y = 2 * a)) := by
  constructor
  · intro he
    obtain ⟨hr, huv⟩ := arch_eq_radius_time hu hv he
    refine ⟨huv, ?_⟩
    by_cases hxy : x = y
    · exact Or.inl hxy
    right
    have hf := congrArg Prod.fst he
    change a + (x - a) * (1 - u) = a + (y - a) * (1 - v) at hf
    have hp : (x - y) * (1 - u) = 0 := by rw [← huv] at hf; nlinarith
    have hu1 : u = 1 := by
      have := (mul_eq_zero.mp hp).resolve_left (sub_ne_zero.mpr hxy)
      linarith
    refine ⟨hu1, ?_⟩
    rcases abs_eq_abs.mp hr with he | he
    · exact False.elim (hxy (by linarith))
    · linarith
  · rintro ⟨rfl, hxy | ⟨rfl, hxy⟩⟩
    · rw [hxy]
    · rw [arch_one, arch_one]
      have he : x - a = -(y - a) := by linarith
      rw [he, abs_neg]

/-- Zero radius retains a full vertical segment. -/
theorem arch_center (a u : ℝ) : arch a a u = (a, u) := by
  simp [arch]

end TopologyByExample.MillerPlane

end
end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.MultipleOriginArcs
section _Consolidated_021

/-!
# Local arcs and obstructions at multiple origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval NNReal

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open embedding transfers an arc-connected neighborhood basis at each point in its range. -/
private theorem exists_open_arc_of_openEmbedding [LocallyInjectivelyPathConnectedSpace X] {f : X →
    Y}
    (hf : IsOpenEmbedding f) (x : X) (U : Set Y) (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, ho, hw, hs, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W ho, mem_image_of_mem f hw, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hArc⟩

/-- Multiplying a point preserves local arc connectedness in a T₁ space. -/
theorem WithOrigins.locallyInjectivelyPathConnectedSpace {ι : Type*} {p : X} [T1Space X]
    [LocallyInjectivelyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace
        (WithOrigins X p ι) := by
  refine ⟨fun q U hU hq ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk q
  exact exists_open_arc_of_openEmbedding (isOpenEmbedding_chart i) x U hU hq

/-- Each of the charts of the everywhere doubled line transfers the real line's local arcs. -/
theorem EverywhereDoubledLine.locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace EverywhereDoubledLine := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  refine ⟨fun q U hU hq ↦ ?_⟩
  simpa using exists_open_arc_of_openEmbedding (isOpenEmbedding_chart q) (coord q) U hU
    (by simpa using hq)

/-- The modified telophase space contains an injective path in its ordinary half-line. -/
theorem ModifiedTelophase.not_biconnected : ¬ BiconnectedSpace ModifiedTelophase := by
  intro _
  let f (t : unitInterval) : ModifiedTelophase := emb ⟨t.val, t.property.1⟩
  have hcont : Continuous f := continuous_emb.comp (continuous_subtypeVal.subtype_mk _)
  let p : Path (f 0) (f 1) := ⟨⟨f, hcont⟩, rfl, rfl⟩
  apply BiconnectedSpace.not_injective_path p
  exact fun _ _ he ↦ Subtype.ext (congrArg (fun r : ℝ≥0 ↦ (r : ℝ)) (emb_injective he))

/-- An injective path with equal endpoint coordinates must remain in their fiber if all
other fibers are singletons. -/
private theorem injective_path_constant_coord {x y : X} (p : Path x y) (hp : Function.Injective p)
    (f : X → ℝ) (hf : Continuous f) (he : f x = f y)
    (huniq : ∀ a b, f a ≠ f x → f a = f b → a = b) (t : unitInterval) :
    f (p t) = f x := by
  by_contra hn
  let g := f ∘ p
  let m := (f x + f (p t)) / 2
  have h₀ : g 0 = f x := by simp [g]
  have h₁ : g 1 = f x := by simp [g, he]
  have hgt : g t = f (p t) := rfl
  have hmid : m ∈ uIcc (f x) (f (p t)) := by
    rw [mem_uIcc]
    rcases lt_or_gt_of_ne hn with h | h
    · right; constructor <;> dsimp [m] <;> linarith
    · left; constructor <;> dsimp [m] <;> linarith
  have hmi : m ≠ f x := by dsimp [m]; intro h; apply hn; linarith
  have hmt : m ≠ f (p t) := by dsimp [m]; intro h; apply hn; linarith
  have hcont : Continuous g := hf.comp p.continuous
  obtain ⟨a, ha, haf⟩ := intermediate_value_uIcc (a := 0) (b := t) hcont.continuousOn
    (h₀.symm ▸ hmid : m ∈ uIcc (g 0) (g t))
  obtain ⟨b, hb, hbf⟩ := intermediate_value_uIcc (a := t) (b := 1) hcont.continuousOn
    (show m ∈ uIcc (g t) (g 1) by rwa [h₁, hgt, uIcc_comm])
  have hsame : a = b := hp (huniq _ _ (fun ha ↦ hmi (haf.symm.trans ha)) (haf.trans hbf.symm))
  rw [uIcc_of_le (show 0 ≤ t from bot_le)] at ha
  rw [uIcc_of_le (show t ≤ 1 from le_top)] at hb
  have hat : a = t := le_antisymm ha.2 (hsame ▸ hb.1)
  exact hmt (haf.symm.trans (congrArg g hat))

/-- When the base embeds continuously in the real line, two different origins cannot be
joined by an injective path. -/
theorem WithOrigins.not_injectivelyPathConnectedSpace {ι : Type*} [Nontrivial ι] {p : X} [T1Space X]
    (f : X → ℝ) (hf : Continuous f) (hi : Function.Injective f) :
    ¬ InjectivelyPathConnectedSpace (WithOrigins X p ι) := by
  intro ha
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  obtain ⟨q, hq⟩ := ha.exists_injective_path (origin i) (origin j) (origin_injective.ne hij)
  have huniq (a b : WithOrigins X p ι) (hne : f (proj a) ≠ f p)
      (he : f (proj a) = f (proj b)) : a = b := by
    obtain ⟨a, k, rfl⟩ := exists_mk a
    obtain ⟨b, l, rfl⟩ := exists_mk b
    have hab : a = b := hi he
    subst b
    exact mk_eq_mk_of_ne (fun e ↦ hne (congrArg f e)) _ _
  have hall (t : unitInterval) : proj (q t) = p :=
    hi (injective_path_constant_coord q hq (f ∘ proj) (hf.comp continuous_proj) rfl huniq t)
  let A := q ⁻¹' {origin i}
  have hAc : IsClosed A := isClosed_singleton.preimage q.continuous
  have hAo : IsOpen A := by
    have he : A = q ⁻¹' range (chart i : X → WithOrigins X p ι) := by
      ext t
      constructor
      · intro h
        exact ⟨p, (show q t = origin i from h).symm⟩
      · rintro ⟨z, hz⟩
        have hzp : z = p := (congrArg proj hz).trans (hall t)
        exact hz.symm.trans (congrArg (chart i) hzp)
    rw [he]
    exact (isOpen_range_chart i).preimage q.continuous
  have hfull := IsClopen.eq_univ ⟨hAc, hAo⟩ ⟨0, by simp [A]⟩
  have h1 : (1 : unitInterval) ∈ A := hfull ▸ trivial
  exact hij (origin_injective (by simpa [A] using h1 : origin j = origin i)).symm

/-- The line with any number of origins is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_lineWithOrigins {ι : Type*} :
    LocallyInjectivelyPathConnectedSpace (LineWithOrigins ι) := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  exact WithOrigins.locallyInjectivelyPathConnectedSpace

/-- The line with at least two origins is not arc connected. -/
theorem not_injectivelyPathConnectedSpace_lineWithOrigins {ι : Type*} [Nontrivial ι] :
    ¬ InjectivelyPathConnectedSpace (LineWithOrigins ι) :=
  WithOrigins.not_injectivelyPathConnectedSpace id continuous_id Function.injective_id

/-- The telophase space is locally arc connected. -/
theorem Telophase.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    Telophase := by
  let : LocallyInjectivelyPathConnectedSpace unitInterval
      := locallyInjectivelyPathConnectedSpace_unitInterval
  exact WithOrigins.locallyInjectivelyPathConnectedSpace

/-- The two copies of the endpoint prevent arc connectedness of the telophase space. -/
theorem Telophase.not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace Telophase :=
  WithOrigins.not_injectivelyPathConnectedSpace Subtype.val continuous_subtypeVal
      Subtype.val_injective

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.NormalArcObstruction
section _Consolidated_022

/-!
# Normal connected locally arc-connected spaces are arc connected

This file proves that every normal, connected, locally arc-connected space is arc connected,
without assuming any lower separation axiom (`T₀`, `T₁`, `T₂`, or regularity):

* `TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally`:
  every normal, connected, locally arc-connected space is arc connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Two points in `X` are arc-related if they are equal or joined by an injective path. -/
private def ArcRel (x y : X) : Prop :=
  x = y ∨ ∃ p : Path x y, Function.Injective p

private theorem arcRel_refl (x : X) : ArcRel x x := Or.inl rfl

/-- If the closures of two points meet in a locally arc-connected space, the points are
arc-related. -/
private theorem arcRel_of_closure_inter_nonempty [LocallyInjectivelyPathConnectedSpace X] {x y : X}
    (hne : (closure ({x} : Set X) ∩ closure ({y} : Set X)).Nonempty) : ArcRel x y := by
  by_cases hxy : x = y
  · exact Or.inl hxy
  · obtain ⟨z, hzx, hzy⟩ := hne
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    have hxV : x ∈ V := by
      obtain ⟨w, hwV, hwx⟩ := mem_closure_iff.mp hzx V hV hzV
      rwa [mem_singleton_iff.mp hwx] at hwV
    have hyV : y ∈ V := by
      obtain ⟨w, hwV, hwy⟩ := mem_closure_iff.mp hzy V hV hzV
      rwa [mem_singleton_iff.mp hwy] at hwV
    obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
      (fun h ↦ hxy (congrArg Subtype.val h))
    exact Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

/-- In a normal space, the set of parameter pairs `(t, s)` whose point closures meet along two
continuous paths is closed in `I × I`. -/
private theorem isClosed_closureInter_pairs [NormalSpace X]
    {x w w' : X} (α : Path x w) (β : Path w w') :
    IsClosed {q : I × I | (closure ({α q.1} : Set X) ∩ closure ({β q.2} : Set X)).Nonempty} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨t, s⟩ hts
  have hdis : Disjoint (closure ({α t} : Set X)) (closure ({β s} : Set X)) := by
    rw [Set.disjoint_iff_inter_eq_empty]
    exact Set.not_nonempty_iff_eq_empty.mp hts
  obtain ⟨f, hf0, hf1, -⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure hdis
  let U : Set X := f ⁻¹' Iio (1 / 3 : ℝ)
  let W : Set X := f ⁻¹' Ioi (2 / 3 : ℝ)
  have hU : IsOpen U := isOpen_Iio.preimage f.continuous
  have hW : IsOpen W := isOpen_Ioi.preimage f.continuous
  refine ⟨(α ⁻¹' U) ×ˢ (β ⁻¹' W), ?_, (hU.preimage α.continuous).prod (hW.preimage β.continuous),
    ?_, ?_⟩
  · rintro ⟨t', s'⟩ ⟨ht', hs'⟩ ⟨z, hz1, hz2⟩
    have hcl1 : closure ({α t'} : Set X) ⊆ f ⁻¹' Iic (1 / 3 : ℝ) :=
      closure_minimal (singleton_subset_iff.mpr (le_of_lt ht')) (isClosed_Iic.preimage f.continuous)
    have hcl2 : closure ({β s'} : Set X) ⊆ f ⁻¹' Ici (2 / 3 : ℝ) :=
      closure_minimal (singleton_subset_iff.mpr (le_of_lt hs')) (isClosed_Ici.preimage f.continuous)
    have h1 : f z ≤ 1 / 3 := hcl1 hz1
    have h2 : 2 / 3 ≤ f z := hcl2 hz2
    linarith
  · change f (α t) < 1 / 3
    rw [hf0 (subset_closure rfl)]
    norm_num
  · change 2 / 3 < f (β s)
    rw [hf1 (subset_closure rfl)]
    norm_num

/-- Splicing two injective paths in a normal space when the start point of the first avoids the
closures along the second and the end point of the second avoids the closures along the first. -/
private theorem exists_injective_path_splice [NormalSpace X]
    {x w w' : X} (α : Path x w) (hα : Function.Injective α)
    (β : Path w w') (hβ : Function.Injective β)
    (hstart : ∀ s : I, ¬(closure ({x} : Set X) ∩ closure ({β s} : Set X)).Nonempty)
    (hend : ∀ t : I, ¬(closure ({α t} : Set X) ∩ closure ({w'} : Set X)).Nonempty) :
    ∃ γ : Path x w', Function.Injective γ := by
  classical
  let F : Set (I × I) := {q | (closure ({α q.1} : Set X) ∩ closure ({β q.2} : Set X)).Nonempty}
  have hF_closed : IsClosed F := isClosed_closureInter_pairs α β
  have hF_compact : IsCompact F := hF_closed.isCompact
  have h10 : ((1 : I), (0 : I)) ∈ F := ⟨w, subset_closure (by simp), subset_closure (by simp)⟩
  let S₁ : Set I := Prod.fst '' F
  have hS₁_ne : S₁.Nonempty := ⟨1, ((1 : I), (0 : I)), h10, rfl⟩
  have hS₁_compact : IsCompact S₁ := hF_compact.image continuous_fst
  obtain ⟨t₀, ht₀_mem, ht₀_min⟩ := hS₁_compact.exists_isMinOn hS₁_ne continuousOn_id
  have ht₀_pos : (0 : ℝ) < t₀.val := by
    by_contra hle
    have ht₀_zero : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₀.property.1)
    obtain ⟨⟨t', s'⟩, hts'F, ht'eq⟩ := ht₀_mem
    have : t' = 0 := ht'eq.trans ht₀_zero
    subst this
    exact hstart s' (by simpa [F] using hts'F)
  let S₂ : Set I := {s : I | (t₀, s) ∈ F}
  have hS₂_ne : S₂.Nonempty := by
    obtain ⟨⟨t', s'⟩, hts'F, ht'eq⟩ := ht₀_mem
    dsimp at ht'eq
    subst ht'eq
    exact ⟨s', hts'F⟩
  have hS₂_closed : IsClosed S₂ :=
    hF_closed.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨s₀, hs₀_mem, hs₀_max⟩ := hS₂_closed.isCompact.exists_isMaxOn hS₂_ne continuousOn_id
  have hs₀_lt : s₀.val < 1 := by
    by_contra hge
    have hs₀_one : s₀ = 1 := Subtype.ext (le_antisymm s₀.property.2 (not_lt.mp hge))
    exact hend t₀ (by simpa [F, S₂, hs₀_one] using hs₀_mem)
  obtain ⟨z, hzα, hzβ⟩ := hs₀_mem
  have h_left_mem : ∀ u : I, u.val < 1 / 2 → 2 * u.val * t₀.val ∈ Icc (0 : ℝ) 1 := by
    intro u hu
    constructor
    · nlinarith [u.property.1, t₀.property.1]
    · nlinarith [u.property.2, t₀.property.2]
  have h_right_mem :
      ∀ u : I, 1 / 2 < u.val → s₀.val + (2 * u.val - 1) * (1 - s₀.val) ∈ Icc (0 : ℝ) 1 := by
    intro u hu
    constructor
    · nlinarith [s₀.property.1, s₀.property.2]
    · nlinarith [u.property.2, s₀.property.2]
  let g : I → X := fun u ↦
    if h1 : u.val < 1 / 2 then α ⟨2 * u.val * t₀.val, h_left_mem u h1⟩
    else if h2 : 1 / 2 < u.val then β ⟨s₀.val + (2 * u.val - 1) * (1 - s₀.val), h_right_mem u h2⟩
    else z
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro u
    by_cases h1 : u.val < 1 / 2
    · have hopen : IsOpen {v : I | v.val < 1 / 2} := isOpen_Iio.preimage continuous_subtypeVal
      have hcont_left : Continuous (fun v : I ↦
          α (Set.projIcc (0 : ℝ) 1 zero_le_one (2 * v.val * t₀.val))) :=
        α.continuous.comp (continuous_projIcc.comp
          ((continuous_const.mul continuous_subtypeVal).mul continuous_const))
      refine hcont_left.continuousAt.congr ?_
      filter_upwards [hopen.mem_nhds h1] with v hv
      simp only [g, dite_eq_left hv]
      congr 1
      exact Set.projIcc_of_mem zero_le_one (h_left_mem v hv)
    · by_cases h2 : 1 / 2 < u.val
      · have hopen : IsOpen {v : I | 1 / 2 < v.val} := isOpen_Ioi.preimage continuous_subtypeVal
        have hcont_right : Continuous (fun v : I ↦
            β (Set.projIcc (0 : ℝ) 1 zero_le_one (s₀.val + (2 * v.val - 1) * (1 - s₀.val)))) :=
          β.continuous.comp (continuous_projIcc.comp
            (continuous_const.add (((continuous_const.mul continuous_subtypeVal).sub
              continuous_const).mul continuous_const)))
        refine hcont_right.continuousAt.congr ?_
        filter_upwards [hopen.mem_nhds h2] with v hv
        have hnot1 : ¬v.val < 1 / 2 := not_lt.mpr hv.le
        simp only [g, dite_eq_right hnot1, dite_eq_left hv]
        congr 1
        exact Set.projIcc_of_mem zero_le_one (h_right_mem v hv)
      · have hu_eq : u.val = 1 / 2 := le_antisymm (not_lt.mp h2) (not_lt.mp h1)
        have hgu : g u = z := by
          dsimp only [g]
          rw [dite_eq_right h1, dite_eq_right h2]
        rw [ContinuousAt, hgu, nhds_basis_opens z |>.tendsto_right_iff]
        intro W ⟨hzW, hWo⟩
        have hαt₀ : α t₀ ∈ W := by
          obtain ⟨w₁, hw₁W, hw₁⟩ := mem_closure_iff.mp hzα W hWo hzW
          rwa [mem_singleton_iff.mp hw₁] at hw₁W
        have hβs₀ : β s₀ ∈ W := by
          obtain ⟨w₁, hw₁W, hw₁⟩ := mem_closure_iff.mp hzβ W hWo hzW
          rwa [mem_singleton_iff.mp hw₁] at hw₁W
        obtain ⟨δ₁, hδ₁, hball₁⟩ := Metric.isOpen_iff.mp (hWo.preimage α.continuous) t₀ hαt₀
        obtain ⟨δ₂, hδ₂, hball₂⟩ := Metric.isOpen_iff.mp (hWo.preimage β.continuous) s₀ hβs₀
        let ε : ℝ := min (δ₁ / 2) (δ₂ / 2)
        have hε : 0 < ε := lt_min (half_pos hδ₁) (half_pos hδ₂)
        filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        have hdist : |v.val - 1 / 2| < ε := by
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hu_eq] at hv
          exact hv
        by_cases hv1 : v.val < 1 / 2
        · simp only [g, dite_eq_left hv1]
          apply hball₁
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have h1' : |2 * v.val * t₀.val - t₀.val| = 2 * |v.val - 1 / 2| * t₀.val := by
            have : 2 * v.val * t₀.val - t₀.val = 2 * (v.val - 1 / 2) * t₀.val := by ring
            rw [this, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
              abs_of_pos ht₀_pos]
          rw [h1']
          have hlt : |v.val - 1 / 2| < δ₁ / 2 := lt_of_lt_of_le hdist (min_le_left _ _)
          nlinarith [t₀.property.2, abs_nonneg (v.val - 1 / 2)]
        · by_cases hv2 : 1 / 2 < v.val
          · simp only [g, dite_eq_right hv1, dite_eq_left hv2]
            apply hball₂
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            have h2' : |s₀.val + (2 * v.val - 1) * (1 - s₀.val) - s₀.val| =
                2 * |v.val - 1 / 2| * (1 - s₀.val) := by
              have : s₀.val + (2 * v.val - 1) * (1 - s₀.val) - s₀.val =
                  2 * (v.val - 1 / 2) * (1 - s₀.val) := by ring
              rw [this, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
                abs_of_pos (sub_pos.mpr hs₀_lt)]
            rw [h2']
            have hlt : |v.val - 1 / 2| < δ₂ / 2 := lt_of_lt_of_le hdist (min_le_right _ _)
            nlinarith [s₀.property.1, abs_nonneg (v.val - 1 / 2)]
          · simp only [g, dite_eq_right hv1, dite_eq_right hv2]
            exact hzW
  have hg_inj : Function.Injective g := by
    intro u₁ u₂ heq
    by_cases h1 : u₁.val < 1 / 2 <;> by_cases h2 : u₂.val < 1 / 2
    · simp only [g, dite_eq_left h1, dite_eq_left h2] at heq
      have harg := congrArg Subtype.val (hα heq)
      exact Subtype.ext (by nlinarith [ht₀_pos])
    · by_cases h2' : 1 / 2 < u₂.val
      · simp only [g, dite_eq_left h1, dite_eq_right h2, dite_eq_left h2'] at heq
        let t₁ : I := ⟨2 * u₁.val * t₀.val, h_left_mem u₁ h1⟩
        let s₂ : I := ⟨s₀.val + (2 * u₂.val - 1) * (1 - s₀.val), h_right_mem u₂ h2'⟩
        have hmem : (t₁, s₂) ∈ F :=
          ⟨α t₁, subset_closure rfl, subset_closure (mem_singleton_iff.mpr heq)⟩
        have hmin := ht₀_min ⟨(t₁, s₂), hmem, rfl⟩
        have hlt : t₁.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
      · simp only [g, dite_eq_left h1, dite_eq_right h2, dite_eq_right h2'] at heq
        let t₁ : I := ⟨2 * u₁.val * t₀.val, h_left_mem u₁ h1⟩
        have hmem : (t₁, s₀) ∈ F :=
          ⟨z, subset_closure (mem_singleton_iff.mpr heq.symm), hzβ⟩
        have hmin := ht₀_min ⟨(t₁, s₀), hmem, rfl⟩
        have hlt : t₁.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
    · by_cases h1' : 1 / 2 < u₁.val
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_left h2] at heq
        let t₂ : I := ⟨2 * u₂.val * t₀.val, h_left_mem u₂ h2⟩
        let s₁ : I := ⟨s₀.val + (2 * u₁.val - 1) * (1 - s₀.val), h_right_mem u₁ h1'⟩
        have hmem : (t₂, s₁) ∈ F :=
          ⟨α t₂, subset_closure rfl, subset_closure (mem_singleton_iff.mpr heq.symm)⟩
        have hmin := ht₀_min ⟨(t₂, s₁), hmem, rfl⟩
        have hlt : t₂.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
      · simp only [g, dite_eq_right h1, dite_eq_right h1', dite_eq_left h2] at heq
        let t₂ : I := ⟨2 * u₂.val * t₀.val, h_left_mem u₂ h2⟩
        have hmem : (t₂, s₀) ∈ F :=
          ⟨z, subset_closure (mem_singleton_iff.mpr heq), hzβ⟩
        have hmin := ht₀_min ⟨(t₂, s₀), hmem, rfl⟩
        have hlt : t₂.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
    · by_cases h1' : 1 / 2 < u₁.val <;> by_cases h2' : 1 / 2 < u₂.val
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_right h2, dite_eq_left h2'] at heq
        have harg := congrArg Subtype.val (hβ heq)
        exact Subtype.ext (by nlinarith [hs₀_lt])
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_right h2,
          dite_eq_right h2'] at heq
        let s₁ : I := ⟨s₀.val + (2 * u₁.val - 1) * (1 - s₀.val), h_right_mem u₁ h1'⟩
        have hmem : s₁ ∈ S₂ := ⟨z, hzα, subset_closure (mem_singleton_iff.mpr heq.symm)⟩
        have hmax := hs₀_max hmem
        have hgt : s₀.val < s₁.val := by nlinarith [hs₀_lt]
        exact absurd (lt_of_lt_of_le hgt hmax) (lt_irrefl _)
      · simp only [g, dite_eq_right h1, dite_eq_right h1', dite_eq_right h2,
          dite_eq_left h2'] at heq
        let s₂ : I := ⟨s₀.val + (2 * u₂.val - 1) * (1 - s₀.val), h_right_mem u₂ h2'⟩
        have hmem : s₂ ∈ S₂ := ⟨z, hzα, subset_closure (mem_singleton_iff.mpr heq)⟩
        have hmax := hs₀_max hmem
        have hgt : s₀.val < s₂.val := by nlinarith [hs₀_lt]
        exact absurd (lt_of_lt_of_le hgt hmax) (lt_irrefl _)
      · have hu₁ : u₁.val = 1 / 2 := le_antisymm (not_lt.mp h1') (not_lt.mp h1)
        have hu₂ : u₂.val = 1 / 2 := le_antisymm (not_lt.mp h2') (not_lt.mp h2)
        exact Subtype.ext (hu₁.trans hu₂.symm)
  refine ⟨⟨⟨g, hg_cont⟩, ?_, ?_⟩, hg_inj⟩
  · have h0 : (0 : I).val < 1 / 2 := by norm_num
    simp only [g, dite_eq_left h0]
    convert α.source using 2
    exact Subtype.ext (by simp)
  · have h1n : ¬(1 : I).val < 1 / 2 := by norm_num
    have h1p : 1 / 2 < (1 : I).val := by norm_num
    simp only [g, dite_eq_right h1n, dite_eq_left h1p]
    convert β.target using 2
    exact Subtype.ext (by simp; ring)

/-- In a normal locally arc-connected space, `ArcRel` is transitive. -/
private theorem arcRel_trans [NormalSpace X] [LocallyInjectivelyPathConnectedSpace X] {x w w' : X}
    (hxw : ArcRel x w) (hww' : ArcRel w w') : ArcRel x w' := by
  by_cases hxw' : x = w'
  · exact Or.inl hxw'
  rcases hxw with rfl | ⟨α, hα⟩
  · exact hww'
  rcases hww' with rfl | ⟨β, hβ⟩
  · exact Or.inr ⟨α, hα⟩
  by_cases hcl : (closure ({x} : Set X) ∩ closure ({w'} : Set X)).Nonempty
  · exact arcRel_of_closure_inter_nonempty hcl
  have hdis : Disjoint (closure ({x} : Set X)) (closure ({w'} : Set X)) := by
    rw [Set.disjoint_iff_inter_eq_empty]
    exact Set.not_nonempty_iff_eq_empty.mp hcl
  obtain ⟨f, hf0, hf1, -⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure hdis
  let S₀ : Set I := {s : I | (closure ({x} : Set X) ∩ closure ({β s} : Set X)).Nonempty}
  have hS₀_closed : IsClosed S₀ := by
    have hpre := (isClosed_closureInter_pairs α β).preimage
      (continuous_const (y := (0 : I)) |>.prodMk continuous_id)
    have heq : (fun s : I ↦ ((0 : I), s)) ⁻¹'
        {q : I × I | (closure ({α q.1} : Set X) ∩ closure ({β q.2} : Set X)).Nonempty} = S₀ := by
      ext s
      simp [S₀]
    exact heq ▸ hpre
  by_cases hS₀_ne : S₀.Nonempty
  · obtain ⟨s₀, hs₀_mem, hs₀_max⟩ := hS₀_closed.isCompact.exists_isMaxOn hS₀_ne continuousOn_id
    have hs₀_lt : s₀.val < 1 := by
      by_contra hge
      have hs₀_one : s₀ = 1 := Subtype.ext (le_antisymm s₀.property.2 (not_lt.mp hge))
      exact hcl (by simpa [S₀, hs₀_one] using hs₀_mem)
    obtain ⟨z₀, hz₀x, hz₀β⟩ := hs₀_mem
    have hUx_open : IsOpen (f ⁻¹' Iio (1 / 3 : ℝ)) := isOpen_Iio.preimage f.continuous
    have hz₀_in : z₀ ∈ f ⁻¹' Iio (1 / 3 : ℝ) := by
      change f z₀ < 1 / 3
      rw [hf0 hz₀x]
      norm_num
    obtain ⟨V₀, hV₀o, hz₀V₀, hV₀sub, hV₀arc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z₀ (f ⁻¹' Iio (1 / 3 : ℝ)) hUx_open hz₀_in
    have hxV₀ : x ∈ V₀ := by
      obtain ⟨u, huV₀, hux⟩ := mem_closure_iff.mp hz₀x V₀ hV₀o hz₀V₀
      rwa [mem_singleton_iff.mp hux] at huV₀
    have hβs₀V₀ : β s₀ ∈ V₀ := by
      obtain ⟨u, huV₀, huβ⟩ := mem_closure_iff.mp hz₀β V₀ hV₀o hz₀V₀
      rwa [mem_singleton_iff.mp huβ] at huV₀
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hV₀o.preimage β.continuous) s₀ hβs₀V₀
    let s₂_val : ℝ := min ((s₀.val + 1) / 2) (s₀.val + δ / 2)
    have hs₂_gt : s₀.val < s₂_val := lt_min (by linarith) (by linarith)
    have hs₂_lt : s₂_val < 1 := lt_of_le_of_lt (min_le_left _ _) (by linarith)
    let s₂ : I := ⟨s₂_val, ⟨le_trans s₀.property.1 hs₂_gt.le, hs₂_lt.le⟩⟩
    have hβs₂V₀ : β s₂ ∈ V₀ := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have hle : s₂_val - s₀.val ≤ δ / 2 := by
        have := min_le_right ((s₀.val + 1) / 2) (s₀.val + δ / 2)
        linarith
      rw [abs_of_pos (sub_pos.mpr hs₂_gt)]
      linarith
    have hx_ne_βs₂ : x ≠ β s₂ := by
      intro heq
      have hmem : s₂ ∈ S₀ :=
        ⟨x, subset_closure rfl, subset_closure (mem_singleton_iff.mpr heq)⟩
      exact absurd (lt_of_lt_of_le hs₂_gt (hs₀_max hmem)) (lt_irrefl _)
    obtain ⟨η_sub, hη_inj⟩ := hV₀arc.exists_injective_path ⟨x, hxV₀⟩ ⟨β s₂, hβs₂V₀⟩
      (fun h ↦ hx_ne_βs₂ (congrArg Subtype.val h))
    let η : Path x (β s₂) := η_sub.map continuous_subtypeVal
    have hη : Function.Injective η := Subtype.val_injective.comp hη_inj
    have hβ_tail_mem : ∀ u : I, s₂.val + u.val * (1 - s₂.val) ∈ Icc (0 : ℝ) 1 := fun u ↦
      ⟨by nlinarith [s₂.property.1, u.property.1, hs₂_lt],
       by nlinarith [u.property.2, hs₂_lt]⟩
    let β_tail : Path (β s₂) w' :=
      { toFun := fun u ↦ β ⟨s₂.val + u.val * (1 - s₂.val), hβ_tail_mem u⟩
        continuous_toFun := β.continuous.comp
          ((continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
        source' := by convert rfl using 2; exact Subtype.ext (by simp)
        target' := by convert β.target using 2; exact Subtype.ext (by simp) }
    have hβ_tail : Function.Injective β_tail := fun u₁ u₂ heq ↦ by
      have harg := congrArg Subtype.val (hβ heq)
      exact Subtype.ext (by nlinarith [hs₂_lt])
    have hstart : ∀ u : I, ¬(closure ({x} : Set X) ∩ closure ({β_tail u} : Set X)).Nonempty := by
      intro u hne
      let s' : I := ⟨s₂.val + u.val * (1 - s₂.val), hβ_tail_mem u⟩
      have hmem : s' ∈ S₀ := hne
      have hgt : s₀.val < s'.val := by nlinarith [hs₂_gt, u.property.1, hs₂_lt]
      exact absurd (lt_of_lt_of_le hgt (hs₀_max hmem)) (lt_irrefl _)
    have hend : ∀ t : I, ¬(closure ({η t} : Set X) ∩ closure ({w'} : Set X)).Nonempty := by
      intro t ⟨z, hz1, hz2⟩
      have hη_in : η t ∈ f ⁻¹' Iio (1 / 3 : ℝ) := hV₀sub (η_sub t).property
      have hcl1 : closure ({η t} : Set X) ⊆ f ⁻¹' Iic (1 / 3 : ℝ) :=
        closure_minimal (singleton_subset_iff.mpr (le_of_lt hη_in))
          (isClosed_Iic.preimage f.continuous)
      have h1 : f z ≤ 1 / 3 := hcl1 hz1
      have h2 : f z = 1 := hf1 hz2
      linarith
    exact Or.inr (exists_injective_path_splice η hη β_tail hβ_tail hstart hend)
  · have hstart₀ : ∀ s : I, ¬(closure ({x} : Set X) ∩ closure ({β s} : Set X)).Nonempty :=
      fun s hs ↦ hS₀_ne ⟨s, hs⟩
    let T₁ : Set I := {t : I | (closure ({α t} : Set X) ∩ closure ({w'} : Set X)).Nonempty}
    have hT₁_closed : IsClosed T₁ := by
      have hpre := (isClosed_closureInter_pairs α β).preimage
        (continuous_id.prodMk (continuous_const (y := (1 : I))))
      have heq : (fun t : I ↦ (t, (1 : I))) ⁻¹'
          {q : I × I | (closure ({α q.1} : Set X) ∩ closure ({β q.2} : Set X)).Nonempty} = T₁ := by
        ext t
        simp [T₁]
      exact heq ▸ hpre
    by_cases hT₁_ne : T₁.Nonempty
    · obtain ⟨t₁, ht₁_mem, ht₁_min⟩ := hT₁_closed.isCompact.exists_isMinOn hT₁_ne continuousOn_id
      have ht₁_pos : (0 : ℝ) < t₁.val := by
        by_contra hle
        have ht₁_zero : t₁ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₁.property.1)
        exact hcl (by simpa [T₁, ht₁_zero] using ht₁_mem)
      obtain ⟨z₁, hz₁α, hz₁w'⟩ := ht₁_mem
      have hUw'_open : IsOpen (f ⁻¹' Ioi (2 / 3 : ℝ)) := isOpen_Ioi.preimage f.continuous
      have hz₁_in : z₁ ∈ f ⁻¹' Ioi (2 / 3 : ℝ) := by
        change 2 / 3 < f z₁
        rw [hf1 hz₁w']
        norm_num
      obtain ⟨V₁, hV₁o, hz₁V₁, hV₁sub, hV₁arc⟩ :=
        LocallyInjectivelyPathConnectedSpace.exists_open z₁ (f ⁻¹' Ioi (2 / 3 : ℝ)) hUw'_open hz₁_in
      have hw'V₁ : w' ∈ V₁ := by
        obtain ⟨u, huV₁, huw'⟩ := mem_closure_iff.mp hz₁w' V₁ hV₁o hz₁V₁
        rwa [mem_singleton_iff.mp huw'] at huV₁
      have hαt₁V₁ : α t₁ ∈ V₁ := by
        obtain ⟨u, huV₁, huα⟩ := mem_closure_iff.mp hz₁α V₁ hV₁o hz₁V₁
        rwa [mem_singleton_iff.mp huα] at huV₁
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hV₁o.preimage α.continuous) t₁ hαt₁V₁
      let t₂_val : ℝ := max (t₁.val / 2) (t₁.val - δ / 2)
      have ht₂_pos : 0 < t₂_val := lt_of_lt_of_le (half_pos ht₁_pos) (le_max_left _ _)
      have ht₂_lt : t₂_val < t₁.val := max_lt (by linarith) (by linarith)
      let t₂ : I := ⟨t₂_val, ⟨ht₂_pos.le, le_trans ht₂_lt.le t₁.property.2⟩⟩
      have hαt₂V₁ : α t₂ ∈ V₁ := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have hle : t₁.val - t₂_val ≤ δ / 2 := by
          have := le_max_right (t₁.val / 2) (t₁.val - δ / 2)
          linarith
        rw [abs_sub_comm, abs_of_pos (sub_pos.mpr ht₂_lt)]
        linarith
      have hαt₂_ne_w' : α t₂ ≠ w' := by
        intro heq
        have hmem : t₂ ∈ T₁ :=
          ⟨w', subset_closure (mem_singleton_iff.mpr heq.symm), subset_closure rfl⟩
        exact absurd (lt_of_lt_of_le ht₂_lt (ht₁_min hmem)) (lt_irrefl _)
      obtain ⟨β₁_sub, hβ₁_inj⟩ := hV₁arc.exists_injective_path ⟨α t₂, hαt₂V₁⟩ ⟨w', hw'V₁⟩
        (fun h ↦ hαt₂_ne_w' (congrArg Subtype.val h))
      let β₁ : Path (α t₂) w' := β₁_sub.map continuous_subtypeVal
      have hβ₁ : Function.Injective β₁ := Subtype.val_injective.comp hβ₁_inj
      have hα_init_mem : ∀ u : I, u.val * t₂.val ∈ Icc (0 : ℝ) 1 := fun u ↦
        ⟨by nlinarith [u.property.1, ht₂_pos],
         by nlinarith [u.property.2, t₂.property.2]⟩
      let α_init : Path x (α t₂) :=
        { toFun := fun u ↦ α ⟨u.val * t₂.val, hα_init_mem u⟩
          continuous_toFun := α.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by convert α.source using 2; exact Subtype.ext (by simp)
          target' := by convert rfl using 2; exact Subtype.ext (by simp) }
      have hα_init : Function.Injective α_init := fun u₁ u₂ heq ↦ by
        have harg := congrArg Subtype.val (hα heq)
        exact Subtype.ext (by nlinarith [ht₂_pos])
      have hstart : ∀ s : I, ¬(closure ({x} : Set X) ∩ closure ({β₁ s} : Set X)).Nonempty := by
        intro s ⟨z, hz1, hz2⟩
        have hβ₁_in : β₁ s ∈ f ⁻¹' Ioi (2 / 3 : ℝ) := hV₁sub (β₁_sub s).property
        have hcl2 : closure ({β₁ s} : Set X) ⊆ f ⁻¹' Ici (2 / 3 : ℝ) :=
          closure_minimal (singleton_subset_iff.mpr (le_of_lt hβ₁_in))
            (isClosed_Ici.preimage f.continuous)
        have h1 : f z = 0 := hf0 hz1
        have h2 : 2 / 3 ≤ f z := hcl2 hz2
        linarith
      have hend : ∀ u : I, ¬(closure ({α_init u} : Set X) ∩ closure ({w'} : Set X)).Nonempty := by
        intro u hne
        let t' : I := ⟨u.val * t₂.val, hα_init_mem u⟩
        have hmem : t' ∈ T₁ := hne
        have hlt : t'.val < t₁.val := by nlinarith [u.property.2, ht₂_lt, ht₂_pos]
        exact absurd (lt_of_lt_of_le hlt (ht₁_min hmem)) (lt_irrefl _)
      exact Or.inr (exists_injective_path_splice α_init hα_init β₁ hβ₁ hstart hend)
    · have hend₀ : ∀ t : I, ¬(closure ({α t} : Set X) ∩ closure ({w'} : Set X)).Nonempty :=
        fun t ht ↦ hT₁_ne ⟨t, ht⟩
      exact Or.inr (exists_injective_path_splice α hα β hβ hstart₀ hend₀)

/-- Every normal, connected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_normal_preconnected_locally
    [NormalSpace X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let C : Set X := {z : X | ArcRel x z}
  have hC_open : IsOpen C := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    refine ⟨V, fun w hw ↦ ?_, hV, hzV⟩
    by_cases hzw : z = w
    · exact hzw ▸ hz
    · obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨z, hzV⟩ ⟨w, hw⟩
        (fun h ↦ hzw (congrArg Subtype.val h))
      exact arcRel_trans hz (Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩)
  have hCc_open : IsOpen Cᶜ := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    refine ⟨V, fun w hw hxw ↦ hz ?_, hV, hzV⟩
    by_cases hzw : z = w
    · exact hzw ▸ hxw
    · obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨w, hw⟩ ⟨z, hzV⟩
        (fun h ↦ hzw (congrArg Subtype.val h).symm)
      exact arcRel_trans hxw (Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩)
  have hC_clopen : IsClopen C := ⟨isOpen_compl_iff.mp hCc_open, hC_open⟩
  have hC_univ : C = univ := hC_clopen.eq_univ ⟨x, arcRel_refl x⟩
  have hyC : y ∈ C := hC_univ.symm ▸ mem_univ y
  exact hyC.resolve_left hxy

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.OnePointDispersion
section _Consolidated_023

/-!
# Dispersion at infinity in a one-point compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample

/-- A connected one-point compactification of a totally disconnected space has a dispersion
point at infinity. -/
theorem hasDispersionPoint_onePoint {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace (OnePoint X)] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (OnePoint X) :=
  { ‹PreconnectedSpace (OnePoint X)› with exists_point := ⟨∞, by
      rw [OnePoint.compl_infty]
      exact OnePoint.isOpenEmbedding_coe.isEmbedding.isTotallyDisconnected_range.mpr
        inferInstance⟩ }

end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.OrdConnectedCofinal
section _Consolidated_024

/-!
# Countable cofinal sets in order-connected subsets

`TopologyByExample.firstCountableTopology_of_countable_cofinal` shows that a linear order is first
countable in its order topology when every `Set.Iio a` has a countable cofinal subset and every
`Set.Ioi a` has a countable coinitial subset. This file shows that these hypotheses are inherited
by order-connected subsets, and that they hold trivially in a countable linear order.

## Main statements

* `TopologyByExample.exists_countable_cofinal_Iio_of_countable`,
  `TopologyByExample.exists_countable_coinitial_Ioi_of_countable`: the hypotheses hold in a
  countable linear order (for instance `Bool`).
* `TopologyByExample.OrdConnected.exists_countable_cofinal_Iio`,
  `TopologyByExample.OrdConnected.exists_countable_coinitial_Ioi`: they pass to order-connected
  subsets.
* `TopologyByExample.OrdConnected.firstCountableTopology`: an order-connected subset of such a
  linear order is first countable in its own order topology.

## Tags

order topology, first countable, cofinal, order-connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {α : Type*} [LinearOrder α]

/-- In a countable linear order, each `Set.Iio a` is a countable cofinal subset of itself. -/
theorem exists_countable_cofinal_Iio_of_countable [Countable α] (a : α) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c :=
  ⟨Iio a, subset_rfl, to_countable _, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩

/-- In a countable linear order, each `Set.Ioi a` is a countable coinitial subset of itself. -/
theorem exists_countable_coinitial_Ioi_of_countable [Countable α] (a : α) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b :=
  ⟨Ioi a, subset_rfl, to_countable _, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩

namespace OrdConnected

variable {s : Set α} [s.OrdConnected]

/-- If every `Set.Iio a` in `α` has a countable cofinal subset, then so does every `Set.Iio a` in
an order-connected subset of `α`. -/
theorem exists_countable_cofinal_Iio
    (h : ∀ a : α, ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c) (a : s) :
    ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c := by
  obtain ⟨t, hta, htc, ht⟩ := h a
  refine ⟨Subtype.val ⁻¹' t, fun c hc ↦ hta hc, htc.preimage Subtype.val_injective,
    fun b hb ↦ ?_⟩
  obtain ⟨c, hct, hbc⟩ := ht b hb
  exact ⟨⟨c, Set.OrdConnected.out ‹_› b.property a.property ⟨hbc, (hta hct).le⟩⟩, hct, hbc⟩

/-- If every `Set.Ioi a` in `α` has a countable coinitial subset, then so does every `Set.Ioi a`
in an order-connected subset of `α`. -/
theorem exists_countable_coinitial_Ioi
    (h : ∀ a : α, ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b) (a : s) :
    ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b := by
  obtain ⟨t, hta, htc, ht⟩ := h a
  refine ⟨Subtype.val ⁻¹' t, fun c hc ↦ hta hc, htc.preimage Subtype.val_injective,
    fun b hb ↦ ?_⟩
  obtain ⟨c, hct, hcb⟩ := ht b hb
  exact ⟨⟨c, Set.OrdConnected.out ‹_› a.property b.property ⟨(hta hct).le, hcb⟩⟩, hct, hcb⟩

/-- An order-connected subset `s` of a linear order in which every `Set.Iio a` has a countable
cofinal subset and every `Set.Ioi a` a countable coinitial subset is first countable in its own
order topology. -/
theorem firstCountableTopology [TopologicalSpace s] [OrderTopology s]
    (hl : ∀ a : α, ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c)
    (hr : ∀ a : α, ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b) :
    FirstCountableTopology s :=
  firstCountableTopology_of_countable_cofinal (exists_countable_cofinal_Iio hl)
    (exists_countable_coinitial_Ioi hr)

end OrdConnected

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.OrderTopologyTotallySeparated
section _Consolidated_025

/-!
# A totally separated linearly orderable space is zero-dimensional

Let `X` carry the order topology of a linear order and be totally separated. For `a < x` choose
a clopen set `C` containing `x` but not `a`; then `C ∩ Ioi a = C ∩ Ici a` is clopen, contains
`x` and lies in `Ioi a`. Symmetrically for `x < b`. Since the rays `Ioi a` (`a < x`) and
`Iio b` (`x < b`) generate the neighbourhood filter of `x`, and finite intersections of clopen
sets are clopen, the clopen neighbourhoods of `x` form a neighbourhood basis.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In a totally separated space with the order topology of a linear order, the clopen
neighbourhoods of every point form a basis of its neighbourhood filter. -/
theorem zeroDimensionalSpace_of_orderTopology_of_totallySeparated {X : Type*}
    [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  have hB : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C).HasBasis
      (fun C ↦ IsClopen C ∧ x ∈ C) id :=
    hasBasis_biInf_principal' (fun C hC D hD ↦ ⟨C ∩ D, ⟨hC.1.inter hD.1, hC.2, hD.2⟩,
      inter_subset_left, inter_subset_right⟩) ⟨univ, isClopen_univ, mem_univ x⟩
  have hle : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C) ≤ 𝓝 x := by
    rw [nhds_eq_order]
    refine le_inf (le_iInf₂ fun a ha ↦ ?_) (le_iInf₂ fun b hb ↦ ?_)
    · obtain ⟨C, hC, hxC, haC⟩ := exists_isClopen_of_totally_separated (ne_of_gt ha)
      have hEq : C ∩ Ioi a = C ∩ Ici a := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact haC h.1
      have hcl : IsClopen (C ∩ Ioi a) :=
        ⟨hEq ▸ hC.1.inter isClosed_Ici, hC.2.inter isOpen_Ioi⟩
      exact (iInf₂_le (C ∩ Ioi a) ⟨hcl, hxC, ha⟩).trans
        (principal_mono.2 inter_subset_right)
    · obtain ⟨C, hC, hxC, hbC⟩ := exists_isClopen_of_totally_separated (ne_of_lt hb)
      have hEq : C ∩ Iio b = C ∩ Iic b := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact hbC h.1
      have hcl : IsClopen (C ∩ Iio b) :=
        ⟨hEq ▸ hC.1.inter isClosed_Iic, hC.2.inter isOpen_Iio⟩
      exact (iInf₂_le (C ∩ Iio b) ⟨hcl, hxC, hb⟩).trans
        (principal_mono.2 inter_subset_right)
  have hge : 𝓝 x ≤ ⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C :=
    le_iInf₂ fun C hC ↦ le_principal_iff.2 (hC.1.isOpen.mem_nhds hC.2)
  rwa [le_antisymm hge hle]

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.OrderTopologyZeroDimensional
section _Consolidated_026

/-!
# Totally disconnected linearly ordered spaces are zero-dimensional

Let `X` carry the order topology of a linear order. If `a ≤ w` and `[a, w]` is split by open sets
`u ∋ a` and `v ∋ w` that cover it and are disjoint on it, then the points `z ≥ a` such that
`[a, z] ⊄ u` or `z > w` form a clopen up-set containing `w` but not `a`. When `X` is totally
disconnected, every interval `[a, p]` with `a < p` is split in this way, so every point `p > a`
has a clopen neighbourhood inside `(a, →)`; dually below. Finite intersections of these give a
clopen base, so a totally disconnected linearly ordered space is zero-dimensional.

The declarations are in the namespace `TopologyByExample.OrderTopologyZeroDimensional`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OrderDual TopologicalSpace

namespace TopologyByExample.OrderTopologyZeroDimensional

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A separation of `[a, w]` with `a` and `w` on different sides yields a clopen up-set
containing `w` but not `a`. -/
theorem exists_isClopen_isUpperSet {a w : X} {u v : Set X} (haw : a ≤ w) (hu : IsOpen u)
    (hv : IsOpen v) (hcov : Icc a w ⊆ u ∪ v) (hdisj : ∀ z ∈ Icc a w, z ∈ u → z ∉ v)
    (ha : a ∈ u) (hw : w ∈ v) :
    ∃ E : Set X, IsClopen E ∧ IsUpperSet E ∧ a ∉ E ∧ w ∈ E := by
  have hwu : w ∉ u := fun h ↦ hdisj w ⟨haw, le_rfl⟩ h hw
  let D : Set X := Iio a ∪ {z | a ≤ z ∧ z ≤ w ∧ Icc a z ⊆ u}
  have hDlow : ∀ ⦃y z⦄, z ≤ y → y ∈ D → z ∈ D := by
    rintro y z hzy (hy | ⟨hay, hyw, hyu⟩)
    · exact Or.inl (lt_of_le_of_lt hzy hy)
    · rcases lt_or_ge z a with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, hzy.trans hyw, (Icc_subset_Icc_right hzy).trans hyu⟩
  have hup : ∀ r, a ≤ r → r ∉ u → Ici r ⊆ Dᶜ := by
    rintro r har hru y hy (hya | ⟨-, -, hyu⟩)
    · exact absurd (har.trans hy) (not_le.2 hya)
    · exact hru (hyu ⟨har, hy⟩)
  have hDopen : IsOpen D := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    rcases hz with hz | ⟨haz, hzw, hzu⟩
    · exact mem_of_superset (isOpen_Iio.mem_nhds hz) fun y hy ↦ Or.inl hy
    · have hzu' : z ∈ u := hzu ⟨haz, le_rfl⟩
      have hzw' : z < w := lt_of_le_of_ne hzw fun h ↦ hwu (h ▸ hzu')
      obtain ⟨d, hzd, hd⟩ := exists_Ico_subset_of_mem_nhds (hu.mem_nhds hzu') ⟨w, hzw'⟩
      have hdw : d ≤ w := by
        by_contra h
        exact hwu (hd ⟨hzw'.le, not_le.1 h⟩)
      refine mem_of_superset (isOpen_Iio.mem_nhds hzd) fun y hy ↦ ?_
      rcases lt_or_ge y a with hya | hya
      · exact Or.inl hya
      · refine Or.inr ⟨hya, (le_of_lt hy).trans hdw, fun r hr ↦ ?_⟩
        rcases le_or_gt r z with hrz | hrz
        · exact hzu ⟨hr.1, hrz⟩
        · exact hd ⟨hrz.le, lt_of_le_of_lt hr.2 hy⟩
  have hEopen : IsOpen Dᶜ := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    have haz : a ≤ z := not_lt.1 fun h ↦ hz (Or.inl h)
    rcases lt_or_ge w z with hwz | hzw
    · refine mem_of_superset (isOpen_Ioi.mem_nhds hwz) ?_
      rintro y hy (hya | ⟨-, hyw, -⟩)
      · exact absurd (lt_of_le_of_lt (haw.trans hy.le) hya) (lt_irrefl _)
      · exact absurd hyw (not_le.2 hy)
    · have : ¬Icc a z ⊆ u := fun h ↦ hz (Or.inr ⟨haz, hzw, h⟩)
      obtain ⟨r, hr, hru⟩ := not_subset.1 this
      rcases lt_or_eq_of_le hr.2 with hrz | rfl
      · exact mem_of_superset (isOpen_Ioi.mem_nhds hrz)
          ((Ioi_subset_Ici_self).trans (hup r hr.1 hru))
      · have hrv : r ∈ v := (hcov ⟨hr.1, hzw⟩).resolve_left hru
        have har : a < r := lt_of_le_of_ne hr.1 fun h ↦ hru (h ▸ ha)
        obtain ⟨c, hcr, hc⟩ := exists_Ioc_subset_of_mem_nhds (hv.mem_nhds hrv) ⟨a, har⟩
        refine mem_of_superset (isOpen_Ioi.mem_nhds (max_lt hcr har)) fun y hy ↦ ?_
        rcases le_or_gt r y with hry | hyr
        · exact hup r hr.1 hru hry
        · have hy' : max c a < y := hy
          have hyv : y ∈ v := hc ⟨(le_max_left c a).trans_lt hy', hyr.le⟩
          have hyaw : y ∈ Icc a w := ⟨((le_max_right c a).trans_lt hy').le, hyr.le.trans hzw⟩
          have hyu : y ∉ u := fun h ↦ hdisj y hyaw h hyv
          exact hup y hyaw.1 hyu le_rfl
  refine ⟨Dᶜ, ⟨hDopen.isClosed_compl, hEopen⟩, fun y z hyz hy hz ↦ hy (hDlow hyz hz),
    fun h ↦ h (Or.inr ⟨le_rfl, haw, by simpa using ha⟩), hup w haw hwu le_rfl⟩

variable [TotallyDisconnectedSpace X]

/-- In a totally disconnected linearly ordered space, a point `p > a` has a clopen neighbourhood
inside `(a, →)`. -/
theorem exists_isClopen_subset_Ioi {a p : X} (hap : a < p) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → Icc a p ⊆ u ∪ v → a ∈ u →
      (Icc a p ∩ v).Nonempty → Icc a p ∩ (u ∩ v) = ∅ →
      ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Ioi a := by
    rintro u v hu hv hcov ha ⟨w, hw, hwv⟩ hdisj
    obtain ⟨E, hE, hEup, haE, hwE⟩ := exists_isClopen_isUpperSet hw.1 hu hv
      ((Icc_subset_Icc_right hw.2).trans hcov)
      (fun z hz hzu hzv ↦ (eq_empty_iff_forall_notMem.1 hdisj) z
        ⟨Icc_subset_Icc_right hw.2 hz, hzu, hzv⟩) ha hwv
    refine ⟨E, hE, hEup hw.2 hwE, fun z hz ↦ ?_⟩
    by_contra h
    exact haE (hEup (not_lt.1 h) hz)
  have hnc : ¬IsPreconnected (Icc a p) := fun h ↦ hap.ne
    (isTotallyDisconnected_of_totallyDisconnectedSpace (Icc a p) _ subset_rfl h
      (left_mem_Icc.2 hap.le) (right_mem_Icc.2 hap.le))
  by_contra hno
  apply hnc
  intro u v hu hv hcov hu' hv'
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  rcases hcov (left_mem_Icc.2 hap.le) with ha | ha
  · exact hno (key u v hu hv hcov ha hv' hempty)
  · exact hno (key v u hv hu (by rwa [union_comm]) ha hu' (by rwa [inter_comm v u]))

/-- In a totally disconnected linearly ordered space, a point `p < b` has a clopen neighbourhood
inside `(←, b)`. -/
theorem exists_isClopen_subset_Iio {b p : X} (hpb : p < b) :
    ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ Iio b := by
  have : TotallyDisconnectedSpace Xᵒᵈ := ‹TotallyDisconnectedSpace X›
  obtain ⟨C, hC, hpC, hCs⟩ :=
    exists_isClopen_subset_Ioi (X := Xᵒᵈ) (a := toDual b) (p := toDual p) (toDual_lt_toDual.2 hpb)
  exact ⟨toDual ⁻¹' C, hC.preimage continuous_toDual, hpC,
    fun z hz ↦ toDual_lt_toDual.1 (hCs hz)⟩

/-- A totally disconnected linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := isTopologicalBasis_of_subbasis (OrderTopology.topology_eq_generate_intervals (α := X))
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p U hpU hU ↦ ?_
  obtain ⟨_, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hpF, hFU⟩ := hB.exists_subset_of_mem_open hpU hU
  have hC : ∀ s ∈ F, ∃ C : Set X, IsClopen C ∧ p ∈ C ∧ C ⊆ s := by
    intro s hs
    obtain ⟨c, rfl | rfl⟩ := hFsub hs
    · exact exists_isClopen_subset_Ioi (mem_sInter.1 hpF _ hs)
    · exact exists_isClopen_subset_Iio (mem_sInter.1 hpF _ hs)
  choose! C hC using hC
  refine ⟨⋂ s ∈ F, C s, ⟨isClosed_biInter fun s hs ↦ (hC s hs).1.1,
    hFfin.isOpen_biInter fun s hs ↦ (hC s hs).1.2⟩, mem_iInter₂.2 fun s hs ↦ (hC s hs).2.1, ?_⟩
  exact (subset_sInter fun s hs ↦ (biInter_subset_of_mem hs).trans (hC s hs).2.2).trans hFU

end TopologyByExample.OrderTopologyZeroDimensional

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.OverlappingIntervalArcs
section _Consolidated_027

/-!
# Arcs in the overlapping interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OverlappingInterval

/-- The Euclidean segment between any two points is an injective path in the coarser topology. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OverlappingInterval := by
  let : InjectivelyPathConnectedSpace (Icc (-1 : ℝ) 1) := injectivelyPathConnectedSpace_of_convex
      (convex_Icc _ _)
  exact injectivelyPathConnectedSpace_of_continuous_bijective continuous_ofIcc
    toIcc.symm.injective toIcc.symm.surjective

/-- Every nonempty open set is a convex interval in its usual real coordinates. -/
theorem convex_image_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U) (hn : U.Nonempty) :
    Convex ℝ (toReal '' U) := by
  have hzero : 0 ∈ toReal '' U := ⟨zero, zero_mem_of_isOpen hU hn, rfl⟩
  have hstar : StarConvex ℝ 0 (toReal '' U) := by
    rintro _ ⟨x, hx, rfl⟩ a b ha hb hab
    let t : unitInterval := ⟨b, hb, by linarith⟩
    exact ⟨scale t x, scale_mem hU hx t, by simp [t, smul_eq_mul]⟩
  exact (hstar.ordConnected hzero).convex

/-- Every point in the overlapping interval has a basis of arc-connected open neighborhoods. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    OverlappingInterval := by
  refine ⟨fun x U hU hx ↦ ⟨U, hU, hx, subset_rfl, ?_⟩⟩
  let e := Equiv.Set.image toReal U toReal_injective
  let : InjectivelyPathConnectedSpace (toReal '' U) :=
    injectivelyPathConnectedSpace_of_convex (convex_image_of_isOpen hU ⟨x, hx⟩)
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f
      := e.symm) _ e.symm.injective e.symm.surjective
  have hcoord (z : toReal '' U) : toReal (e.symm z).val = z.val := congrArg Subtype.val
    (e.apply_symm_apply z)
  have hcont : Continuous fun z : toReal '' U ↦ toReal (e.symm z).val := by
    simpa only [hcoord] using (continuous_subtypeVal : Continuous ((↑) : toReal '' U → ℝ))
  exact (continuous_ofIcc.comp (hcont.subtype_mk (fun _ ↦ toReal_mem _))).subtype_mk _

end TopologyByExample.OverlappingInterval

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
section _Consolidated_028

/-!
# Countable paracompactness and a σ-locally finite base give paracompactness

No separation axiom is needed. Let `𝓑 = ⋃ₙ 𝓑ₙ` be a base with each `𝓑ₙ` locally finite, and let
`𝓤` be an open cover. Let `𝓡ₙ ⊆ 𝓑ₙ` be the members of `𝓑ₙ` lying inside some member of `𝓤`,
and `Wₙ = ⋃ 𝓡ₙ`. The sets `Wₙ` form a countable open cover, so they have a locally finite open
refinement `𝓥`. Choosing for each `V ∈ 𝓥` an index `n(V)` with `V ⊆ W_{n(V)}`, the sets `V ∩ B`
with `V ∈ 𝓥` and `B ∈ 𝓡_{n(V)}` form a locally finite open refinement of `𝓤`: near a point only
finitely many `V` occur, and for each of them only finitely many `B ∈ 𝓑_{n(V)}`.

Hence no space is countably paracompact, has a σ-locally finite base, and fails to be
paracompact.

The declarations are in the namespace `TopologyByExample.ParacompactSigmaLocallyFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ParacompactSigmaLocallyFinite

universe u

/-- A countably paracompact space with a σ-locally finite base is paracompact. -/
theorem paracompactSpace_of_sigmaLocallyFiniteBase {X : Type u} [TopologicalSpace X]
    [CountablyParacompactSpace X] [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  obtain ⟨B, hB, hLF⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun α s hso hsU ↦ ?_⟩
  let R : ℕ → Set (Set X) := fun k ↦ {b | b ∈ B k ∧ ∃ a, b ⊆ s a}
  let W : ℕ → Set X := fun k ↦ ⋃₀ R k
  have hBo : ∀ k, ∀ b ∈ B k, IsOpen b := fun k b hb ↦ hB.isOpen (mem_iUnion.2 ⟨k, hb⟩)
  have hWo : ∀ k, IsOpen (W k) := fun k ↦ isOpen_sUnion fun b hb ↦ hBo k b hb.1
  have hWU : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, hxa⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ x : x ∈ ⋃ a, s a)
    obtain ⟨b, hb, hxb, hba⟩ := hB.exists_subset_of_mem_open hxa (hso a)
    obtain ⟨k, hk⟩ := mem_iUnion.1 hb
    exact ⟨W k, mem_range_self k, b, ⟨hk, a, hba⟩, hxb⟩
  obtain ⟨V, hVo, hVU, hVlf, hVref⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range W) (countable_range W) (by rintro _ ⟨k, rfl⟩; exact hWo k) hWU
  have hn : ∀ v ∈ V, ∃ k, v ⊆ W k := fun v hv ↦ by
    obtain ⟨_, ⟨k, rfl⟩, h⟩ := hVref v hv
    exact ⟨k, h⟩
  choose! n hn using hn
  let β := {p : Set X × Set X // p.1 ∈ V ∧ p.2 ∈ R (n p.1)}
  refine ⟨β, fun p ↦ p.val.1 ∩ p.val.2,
    fun p ↦ (hVo _ p.property.1).inter (hBo _ _ p.property.2.1), ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := (hVU.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨b, hb, hxb⟩ := hn v hv hxv
    exact mem_iUnion.2 ⟨⟨(v, b), hv, hb⟩, hxv, hxb⟩
  · intro x
    obtain ⟨N₁, hN₁, hF₁⟩ := hVlf x
    have hloc : ∀ k, ∃ N ∈ 𝓝 x, {b | b ∈ B k ∧ (b ∩ N).Nonempty}.Finite := fun k ↦ by
      obtain ⟨N, hN, hfin⟩ := hLF k x
      refine ⟨N, hN, (hfin.image Subtype.val).subset ?_⟩
      rintro b ⟨hb, hbN⟩
      exact ⟨⟨b, hb⟩, hbN, rfl⟩
    choose N hN hNfin using hloc
    let F₁ : Set (Set X) := {v | v ∈ V ∧ (v ∩ N₁).Nonempty}
    have hF₁ : F₁.Finite := (hF₁.image Subtype.val).subset (by
      rintro v ⟨hv, h⟩
      exact ⟨⟨v, hv⟩, h, rfl⟩)
    have hK : (n '' F₁).Finite := hF₁.image n
    refine ⟨N₁ ∩ ⋂ k ∈ n '' F₁, N k,
      inter_mem hN₁ ((biInter_mem hK).2 fun k _ ↦ hN k), ?_⟩
    have hG : (⋃ k ∈ n '' F₁, {b | b ∈ B k ∧ (b ∩ N k).Nonempty}).Finite :=
      hK.biUnion fun k _ ↦ hNfin k
    refine ((hF₁.prod hG).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨⟨v, b⟩, hv, hb⟩ ⟨y, ⟨hyv, hyb⟩, hyN₁, hyN⟩
    have hvF : v ∈ F₁ := ⟨hv, y, hyv, hyN₁⟩
    refine ⟨hvF, mem_iUnion₂.2 ⟨n v, mem_image_of_mem n hvF, hb.1, y, hyb, ?_⟩⟩
    exact mem_iInter₂.1 hyN (n v) (mem_image_of_mem n hvF)
  · rintro ⟨⟨v, b⟩, hv, hb, a, hba⟩
    exact ⟨a, inter_subset_right.trans hba⟩

end TopologyByExample.ParacompactSigmaLocallyFinite

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.PathClasses
section _Consolidated_029

/-!
# Unique path classes, including in the empty space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism preserves emptiness. -/
theorem Homeomorph.isEmpty_iff (e : X ≃ₜ Y) : IsEmpty X ↔ IsEmpty Y :=
  e.toEquiv.isEmpty_congr

/-- Each pair of points has exactly one path class iff the space is empty or simply connected. -/
theorem uniquePathClass_iff :
    (∀ x y : X, Nonempty (Unique (Path.Homotopic.Quotient x y))) ↔
      IsEmpty X ∨ SimplyConnectedSpace X := by
  rw [simply_connected_iff_unique_homotopic]
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun _ ↦ .inl h, fun _ x ↦ isEmptyElim x⟩
  · exact ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left (not_isEmpty_iff.mpr h)).2⟩

/-- A homeomorphism preserves the unique path class condition. -/
theorem Homeomorph.uniquePathClass_iff (e : X ≃ₜ Y) :
    (IsEmpty X ∨ SimplyConnectedSpace X) ↔ (IsEmpty Y ∨ SimplyConnectedSpace Y) :=
  or_congr e.toEquiv.isEmpty_congr e.toHomotopyEquiv.simplyConnectedSpace_iff

/-- A simply connected space is nonempty. -/
theorem not_isEmpty_of_simplyConnectedSpace [SimplyConnectedSpace X] : ¬ IsEmpty X :=
  not_isEmpty_iff.mpr inferInstance

/-- A simply connected space has a unique path class for each pair of points. -/
theorem uniquePathClass_of_simplyConnectedSpace [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
  .inr inferInstance

/-- The empty space has no pairs of points. -/
theorem uniquePathClass_of_isEmpty [IsEmpty X] : IsEmpty X ∨ SimplyConnectedSpace X :=
  .inl inferInstance

/-- The nonempty case of the unique path class condition is simple connectedness. -/
theorem simplyConnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) (hne : ¬ IsEmpty X) : SimplyConnectedSpace X :=
  h.resolve_left hne

/-- The unique path class condition entails path preconnectedness. -/
theorem pathPreconnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) : PathPreconnectedSpace X := by
  rcases h with h | h <;> infer_instance

end TopologyByExample

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.PointedClopenExtension
section _Consolidated_030

/-!
# Extending clopen correspondences while preserving a P-point

A countable signature fibre through a P-point is a neighborhood of that point.
A local modification inside this fibre corrects the distinguished membership
without losing any of the finite-pattern witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable signature fibre through a P-point is a neighborhood. -/
theorem fibre_mem_nhds_of_pPoint [Countable ι] (A : ι → Clopens X) {p : X}
    (hp : SpecialPoints.IsPPoint p) : fibre A (signature A p) ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  rw [fibre_eq_iInter]
  exact countable_iInter_mem.mpr fun i ↦ (literal A (i, signature A p i)).isOpen.mem_nhds
    ((mem_literal_iff A p (i, signature A p i)).mpr rfl)

/-- A neighbourhood signature fibre contains a clopen piece leaving another point outside. -/
theorem exists_fibre_piece_of_fibre_mem_nhds [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : fibre A (signature A p) ∈ 𝓝 p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D := by
  have hn := Filter.inter_mem hp (U.isOpen.mem_nhds hpU)
  obtain ⟨O, hOs, hO, hpO⟩ := mem_nhds_iff.mp hn
  obtain ⟨r, hrO, hrp⟩ := (infinite_of_mem_nhds p (hO.mem_nhds hpO)).nontrivial.exists_ne p
  obtain ⟨D, hD, hpD, hDs⟩ := exists_isClopen_mem_of_isOpen
    (hO.inter (isClosed_singleton (x := r)).isOpen_compl) ⟨hpO, Ne.symm hrp⟩
  exact ⟨⟨D, hD⟩, hpD, fun _ h ↦ hOs (hDs h).1, r, hOs hrO,
    fun h ↦ (hDs h).2 rfl⟩

/-- A local piece around a P-point can leave a second point of the same signature outside. -/
theorem exists_fibre_piece [Countable ι] [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : SpecialPoints.IsPPoint p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D :=
  exists_fibre_piece_of_fibre_mem_nhds A (fibre_mem_nhds_of_pPoint A hp) U hpU

/-- Two new clopens split every existing finite pattern in the same way. -/
def MatchedCut (A : ι → Clopens X) (B : ι → Clopens Y) (U : Clopens X) (V : Clopens Y) : Prop :=
  ∀ s : Finset (ι × Bool),
    ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
    ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)

/-- Complementing both new clopens preserves their matching property. -/
theorem MatchedCut.compl {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V) :
    MatchedCut A B Uᶜ Vᶜ := by
  intro s
  simpa only [Clopens.coe_compl, compl_compl] using ⟨(h s).2, (h s).1⟩

/-- A matched cut can contain a point whose signature fibre is a neighbourhood. -/
theorem MatchedCut.force_mem_of_fibre_mem_nhds [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : fibre B (signature B q) ∈ 𝓝 q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W := by
  classical
  by_cases hqV : q ∈ V
  · exact ⟨V, h, hqV⟩
  obtain ⟨D, hqD, hDs, r, hr, hrD⟩ := exists_fibre_piece_of_fibre_mem_nhds B hq Vᶜ hqV
  refine ⟨V ⊔ D, ?_, Or.inr hqD⟩
  intro s
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).1.mp hs
    exact ⟨y, hy, Or.inl hyV⟩
  · rintro ⟨y, hy, hyV | hyD⟩
    · exact (h s).1.mpr ⟨y, hy, hyV⟩
    · have hsig : signature B y = signature A p := (hDs hyD).1.trans hpq.symm
      exact ⟨p, (mem_cell_of_signature_eq hsig s).mp hy, hpU⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).2.mp hs
    by_cases hyD : y ∈ D
    · have hsig : signature B r = signature B y := hr.1.trans (hDs hyD).1.symm
      exact ⟨r, (mem_cell_of_signature_eq hsig s).mpr hy,
        fun hmem ↦ hmem.elim hr.2 hrD⟩
    · exact ⟨y, hy, fun hmem ↦ hmem.elim hyV hyD⟩
  · rintro ⟨y, hy, hyn⟩
    exact (h s).2.mpr ⟨y, hy, fun hV ↦ hyn (Or.inl hV)⟩

/-- A matched cut can be adjusted to contain the target P-point
when it contains the source point. -/
theorem MatchedCut.force_mem [Countable ι] [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W :=
  h.force_mem_of_fibre_mem_nhds hpq (fibre_mem_nhds_of_pPoint B hq) hpU

/-- The countable matching step can preserve the membership pattern of a chosen P-point. -/
theorem exists_matching_clopen_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] [Countable ι]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (U : Clopens X) :
    ∃ V : Clopens Y, MatchedCut A B U V ∧ (p ∈ U ↔ q ∈ V) := by
  classical
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG h U
  by_cases hpU : p ∈ U
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem hV hpq hq hpU
    exact ⟨W, hW, iff_of_true hpU hqW⟩
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem (MatchedCut.compl hV) hpq hq hpU
    refine ⟨Wᶜ, ?_, iff_of_false hpU ?_⟩
    · simpa only [compl_compl] using hW.compl
    · exact fun h ↦ h hqW

end TopologyByExample.ClopenPatterns

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.ClopenAvoidance
section _Consolidated_031

/-!
# Making a distinguished fibre avoid an open set

At a countable stage a nonisolated P-point is not the sole realization of
its signature. A matched clopen avoiding that point can be made to meet any
prescribed nonempty target clopen. The target modification only needs a
neighborhood signature fibre, rather than a P-point of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every signature has a realization distinct from a nonisolated P-point. -/
theorem SamePatterns.exists_signature_ne [CompactSpace X] [Countable ι]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) (y : Y) :
    ∃ x, signature A x = signature B y ∧ x ≠ p := by
  obtain ⟨x, hx⟩ := h.symm.exists_signature y
  by_cases hxp : x = p
  · subst x
    have hf := fibre_mem_nhds_of_pPoint A hp
    by_contra! hn
    apply hni
    apply mem_of_superset hf
    intro z hz
    exact hn z (hz.trans hx)
  · exact ⟨x, hx, hxp⟩

/-- A countable correspondence can pair a clopen avoiding the P-point
with one meeting any prescribed nonempty target clopen. -/
theorem Corresponds.extend_avoiding [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y] [PerfectSpace Y]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (B : Clopens Y) (hB : (B : Set Y).Nonempty) :
    ∃ U V, Corresponds (insert (U, V) R) ∧ p ∉ U ∧
      ((V : Set Y) ∩ (B : Set Y)).Nonempty := by
  let := hc.to_subtype
  let A₀ : R → Clopens X := fun i ↦ i.val.1
  let B₀ : R → Clopens Y := fun i ↦ i.val.2
  obtain ⟨y, hy⟩ := hB
  obtain ⟨x, hxy, hxp⟩ := hR.samePatterns.exists_signature_ne hp hni y
  obtain ⟨U, hU, hxU, hUp⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := p)).isOpen_compl hxp
  have hg := (isGδ_fibre B₀ (signature B₀ y)).inter B.isOpen.isGδ
  obtain ⟨z, hz⟩ := (hG _ hg ⟨y, rfl, hy⟩).nonempty
  have hzn := mem_interior_iff_mem_nhds.mp hz
  have hz' : z ∈ fibre B₀ (signature B₀ y) ∩ (B : Set Y) := interior_subset hz
  have hf : fibre B₀ (signature B₀ z) ∈ 𝓝 z := by
    rw [hz'.1]
    exact mem_of_superset hzn inter_subset_left
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG hR.samePatterns (⟨U, hU⟩ : Clopens X)
  obtain ⟨W, hW, hzW⟩ := MatchedCut.force_mem_of_fibre_mem_nhds hV
    (hxy.trans hz'.1.symm) hf hxU
  exact ⟨⟨U, hU⟩, W, hR.insert_of_matching hW,
    fun h ↦ hUp h rfl, z, hzW, hz'.2⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.PowerWeightContinuum
section _Consolidated_032

/-!
# Powers indexed by the sets of reals have weight above the continuum

A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`: a basic
neighbourhood of a constant point lies inside only finitely many of the open cylinders
`{z | z i ≠ b}`, so a basis has at least `2 ^ 𝔠` members.

The declarations are in the namespace `TopologyByExample.PowerWeightContinuum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.PowerWeightContinuum

variable {Y : Type} [TopologicalSpace Y]

/-- A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`. -/
theorem notWeightAtMostContinuumPi [T1Space Y] [Nontrivial Y] :
    ¬ WeightAtMostContinuum (Set ℝ → Y) := by
  classical
  rintro ⟨B, hB, hcard⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let p : Set ℝ → Y := fun _ ↦ a
  have hU : ∀ i : Set ℝ, ∃ V ∈ B, p ∈ V ∧ V ⊆ (fun z : Set ℝ → Y ↦ z i) ⁻¹' {b}ᶜ := fun i ↦
    hB.isOpen_iff.1 (isOpen_compl_singleton.preimage (continuous_apply i)) p hab
  choose g hgB hpg hgsub using hU
  let G : Set ℝ → B := fun i ↦ ⟨g i, hgB i⟩
  have hfib : ∀ V : B, #(G ⁻¹' {V}) ≤ ℵ₀ := by
    rintro ⟨V, hV⟩
    by_cases h : ∃ i, g i = V
    · obtain ⟨i0, rfl⟩ := h
      have hnhds : g i0 ∈ 𝓝 p := (hB.isOpen hV).mem_nhds (hpg i0)
      rw [nhds_pi, Filter.mem_pi'] at hnhds
      obtain ⟨I, t, ht, hsub⟩ := hnhds
      refine Cardinal.mk_le_aleph0_iff.2 (Set.Countable.to_subtype ?_)
      refine (I.finite_toSet.subset ?_).countable
      intro j hj
      by_contra hjI
      have hmem : Function.update p j b ∈ g i0 := by
        refine hsub fun k hk ↦ ?_
        have hkj : k ≠ j := fun hkj ↦ hjI (hkj ▸ hk)
        rw [Function.update_of_ne hkj]
        exact mem_of_mem_nhds (ht k)
      have hj' : g j = g i0 := congrArg Subtype.val hj
      have := hgsub j (hj' ▸ hmem)
      simp at this
    · have : G ⁻¹' {⟨V, hV⟩} = ∅ := by
        ext i
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
        intro hi
        exact h ⟨i, congrArg Subtype.val hi⟩
      rw [this]
      simp
  have h1 : #(Set ℝ) ≤ #B * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le G hfib
  have h2 : #B * ℵ₀ ≤ 𝔠 := by
    calc #B * ℵ₀ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hcard _
      _ = 𝔠 := Cardinal.mul_aleph0_eq aleph0_le_continuum
  have h3 : #(Set ℝ) = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  exact (Cardinal.cantor 𝔠).not_ge (h3 ▸ h1.trans h2)

end TopologyByExample.PowerWeightContinuum

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.PropertyCombinations
section _Consolidated_033

/-!
# Standard combinations of separation and covering properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PropertyCombinations

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace RegularHausdorff

/-- Being regular Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (RegularSpace X ∧ T2Space X) ↔
      (RegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.regularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being regular Hausdorff. -/
theorem intro [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is regular Hausdorff is regular. -/
theorem toRegular (h : RegularSpace X ∧ T2Space X) :
    RegularSpace X := h.1

/-- A space that is regular Hausdorff is Hausdorff. -/
theorem toT2 (h : RegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end RegularHausdorff

namespace Tychonoff

/-- Being Tychonoff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X ∧ T2Space X) ↔
      (CompletelyRegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyRegularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being Tychonoff. -/
theorem intro [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Tychonoff is completely regular. -/
theorem toCompletelyRegular (h : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X := h.1

/-- A space that is Tychonoff is Hausdorff. -/
theorem toT2 (h : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end Tychonoff

namespace NormalHausdorff

/-- Being normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (NormalSpace X ∧ T2Space X) ↔
      (NormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.normalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being normal Hausdorff. -/
theorem intro [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is normal Hausdorff is normal. -/
theorem toNormal (h : NormalSpace X ∧ T2Space X) :
    NormalSpace X := h.1

/-- A space that is normal Hausdorff is Hausdorff. -/
theorem toT2 (h : NormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end NormalHausdorff

namespace CompletelyNormalHausdorff

/-- Being completely normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X ∧ T2Space X) ↔
      (CompletelyNormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyNormalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being completely normal Hausdorff. -/
theorem intro [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is completely normal Hausdorff is completely normal. -/
theorem toCompletelyNormal (h : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X := h.1

/-- A space that is completely normal Hausdorff is Hausdorff. -/
theorem toT2 (h : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end CompletelyNormalHausdorff

namespace PerfectlyNormalT1

/-- Being perfectly normal T₁ is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X ∧ T1Space X) ↔
      (PerfectlyNormalSpace Y ∧ T1Space Y) := by
  rw [Homeomorph.perfectlyNormalSpace_iff e,
    Homeomorph.t1Space_iff e]

/-- The defining conditions for being perfectly normal T₁. -/
theorem intro [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is perfectly normal T₁ is perfectly normal. -/
theorem toPerfectlyNormal (h : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X := h.1

/-- A space that is perfectly normal T₁ is T₁. -/
theorem toT1 (h : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X := h.2

end PerfectlyNormalT1

namespace Polish

/-- Being Polish is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↔
      (TopologicalSpace.SeparableSpace Y ∧ TopologicalSpace.IsCompletelyMetrizableSpace Y) := by
  rw [Homeomorph.separableSpace_iff e,
    Homeomorph.isCompletelyMetrizableSpace_iff e]

/-- The defining conditions for being Polish. -/
theorem intro [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Polish is separable. -/
theorem toSeparable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X := h.1

/-- A space that is Polish is completely metrizable. -/
theorem toCompletelyMetrizable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := h.2

end Polish

namespace Stonean

/-- Being Stonean is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ ExtremallyDisconnected Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.extremallyDisconnected_iff e]

/-- The defining conditions for being Stonean. -/
theorem intro [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is Stonean is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X := h.1

/-- A space that is Stonean is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X := h.2.1

/-- A space that is Stonean is extremally disconnected. -/
theorem toExtremallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X := h.2.2

end Stonean

namespace ContinuumSpace

/-- Being a continuum is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ PreconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.preconnectedSpace_iff e]

/-- The defining conditions for being a continuum. -/
theorem intro [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a continuum is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a continuum is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a continuum is connected. -/
theorem toConnected (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X := h.2.2

end ContinuumSpace

namespace StoneSpace

/-- Being a Stone space is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ TotallyDisconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.totallyDisconnectedSpace_iff e]

/-- The defining conditions for being a Stone space. -/
theorem intro [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a Stone space is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a Stone space is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a Stone space is totally disconnected. -/
theorem toTotallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X := h.2.2

end StoneSpace

end TopologyByExample.PropertyCombinations

end

end _Consolidated_033

-- Source: TopologyByExample.Theorems.RadialMetricArcs
section _Consolidated_034

/-!
# Arc-connected balls for the radial metric

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Complex Metric

namespace TopologyByExample.RadialMetric

/-- A ball with all its points collinear with its centre in the radial metric is arc connected. -/
private theorem injectivelyPathConnectedSpace_ball {c : ℂ} {r : ℝ} (hr : 0 < r)
    (hc : ∀ y, toRad y ∈ ball (toRad c) r → Coll c y) :
    InjectivelyPathConnectedSpace (ball (toRad c) r) := by
  let o : ball (toRad c) r := ⟨toRad c, mem_ball_self hr⟩
  suffices h : ∀ y : ball (toRad c) r, ArcJoined o y from
    ⟨fun x y ↦ (h x).symm.trans (h y)⟩
  rintro ⟨v, hv⟩
  obtain ⟨y, rfl⟩ := toRad.surjective v
  intro h
  have hne : y ≠ c := by rintro rfl; exact h rfl
  have hcol := hc _ hv
  let p := segPath hcol
  have hp (t : unitInterval) : p t ∈ ball (toRad c) r := by
    rw [segPath_apply, Metric.mem_ball, dist_comm, show toRad c = toRad (seg c y 0) by simp [seg],
      dist_seg hcol, zero_sub, abs_neg, abs_of_nonneg t.property.1]
    rw [Metric.mem_ball, dist_comm, dist_eq, rdist_of_coll hcol, norm_sub_rev] at hv
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans_lt hv
  let q : Path o ⟨_, hv⟩ :=
    { toFun := fun t ↦ ⟨p t, hp t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  refine ⟨q, fun s t hst ↦ Subtype.ext ?_⟩
  have he : p s = p t := congrArg Subtype.val hst
  have hd : dist (p s) (p t) = 0 := dist_eq_zero.mpr he
  rw [segPath_apply, segPath_apply, dist_seg hcol, mul_eq_zero] at hd
  have hy : ‖y - c‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr hne)
  exact sub_eq_zero.mp (abs_eq_zero.mp (hd.resolve_right hy))

/-- Small balls give an arc-connected neighbourhood basis for the radial metric. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace RadialMetric
    := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨c, rfl⟩ := toRad.surjective x
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds hx)
  by_cases hc : c = 0
  · subst c
    exact ⟨_, isOpen_ball, mem_ball_self hε, hsub,
      injectivelyPathConnectedSpace_ball hε (fun y _ ↦ coll_zero_left y)⟩
  · let r := min ε ‖c‖
    have hr : 0 < r := lt_min hε (norm_pos_iff.mpr hc)
    refine ⟨_, isOpen_ball, mem_ball_self hr, (ball_subset_ball (min_le_left _ _)).trans hsub,
      injectivelyPathConnectedSpace_ball hr ?_⟩
    intro y hy
    by_contra hn
    rw [mem_ball, dist_comm, dist_eq, rdist_of_not_coll hn] at hy
    exact (not_lt_of_ge ((min_le_right ε ‖c‖).trans (le_add_of_nonneg_right (norm_nonneg y)))) hy

end TopologyByExample.RadialMetric

end

end _Consolidated_034

-- Source: TopologyByExample.Theorems.ScatteredOrderZeroDimensional
section _Consolidated_035

/-!
# Scattered linearly ordered spaces are zero-dimensional

In a scattered linearly ordered topological space, every nondegenerate closed interval `[a, b]`
contains a jump `c < d` (no point strictly between them): otherwise every point of `[a, b]` would
be an accumulation point of `[a, b]`, so `[a, b]` would be a nonempty dense-in-itself set. For a
jump `c < d` the ray `(-∞, c] = (-∞, d)` is clopen. Given an open neighbourhood `U` of `x`, choose
`[x, e) ⊆ U` and `(e', x] ⊆ U` when `x` is not extremal, take jumps in `[x, e]` and `[e', x]`,
and intersect the two resulting clopen rays to get a clopen neighbourhood of `x` inside `U`.

Main result: `TopologyByExample.zeroDimensionalSpace_of_scattered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- Every nondegenerate closed interval of a scattered linearly ordered space contains a jump. -/
theorem exists_jump_of_lt [ScatteredSpace X] {a b : X} (hab : a < b) :
    ∃ c d, a ≤ c ∧ c < d ∧ d ≤ b ∧ ∀ z, ¬ (c < z ∧ z < d) := by
  by_contra h
  push Not at h
  have hpre : Preperfect (Icc a b) := by
    intro y hy
    rw [accPt_iff_frequently, frequently_iff]
    intro N hN
    by_cases hyb : y < b
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN ⟨b, hyb⟩
      obtain ⟨z, hz₁, hz₂⟩ := h y (min e b) hy.1 (lt_min he hyb) (min_le_right _ _)
      exact ⟨z, hsub ⟨hz₁.le, hz₂.trans_le (min_le_left _ _)⟩, hz₁.ne',
        hy.1.trans hz₁.le, hz₂.le.trans (min_le_right _ _)⟩
    · have hay : a < y := hab.trans_le (not_lt.1 hyb)
      obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN ⟨a, hay⟩
      obtain ⟨z, hz₁, hz₂⟩ := h (max e a) y (le_max_right _ _) (max_lt he hay) hy.2
      exact ⟨z, hsub ⟨(le_max_left _ _).trans_lt hz₁, hz₂.le⟩, hz₂.ne,
        (le_max_right _ _).trans hz₁.le, hz₂.le.trans hy.2⟩
  exact (nonempty_Icc.2 hab.le).ne_empty (ScatteredSpace.eq_empty_of_preperfect _ hpre)

/-- At a jump `c < d`, the ray `(-∞, c]` is clopen. -/
theorem isClopen_Iic_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Iic c) := by
  have : Iic c = Iio d := by
    ext z
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hz ↦ hz.trans_lt hcd, fun hz ↦ not_lt.1 fun hcz ↦ h z ⟨hcz, hz⟩⟩
  exact ⟨isClosed_Iic, this ▸ isOpen_Iio⟩

/-- At a jump `c < d`, the ray `[d, ∞)` is clopen. -/
theorem isClopen_Ici_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Ici d) := by
  have : Ici d = Ioi c := by
    ext z
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hz ↦ hcd.trans_le hz, fun hz ↦ not_lt.1 fun hzd ↦ h z ⟨hz, hzd⟩⟩
  exact ⟨isClosed_Ici, this ▸ isOpen_Ioi⟩

/-- A scattered linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_scattered [ScatteredSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen)
    fun x U hxU hU ↦ ?_
  have hN : U ∈ 𝓝 x := hU.mem_nhds hxU
  have hR : ∃ R : Set X, IsClopen R ∧ x ∈ R ∧ ∀ z ∈ R, x ≤ z → z ∈ U := by
    by_cases hmax : ∃ u, x < u
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN hmax
      obtain ⟨c, d, hxc, hcd, hde, hj⟩ := exists_jump_of_lt he
      exact ⟨Iic c, isClopen_Iic_of_jump hj hcd, hxc, fun z hz hxz ↦
        hsub ⟨hxz, (mem_Iic.1 hz).trans_lt (hcd.trans_le hde)⟩⟩
    · push Not at hmax
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hxz ↦
        (le_antisymm (hmax z) hxz).symm ▸ hxU⟩
  have hL : ∃ L : Set X, IsClopen L ∧ x ∈ L ∧ ∀ z ∈ L, z ≤ x → z ∈ U := by
    by_cases hmin : ∃ l, l < x
    · obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN hmin
      obtain ⟨c, d, hec, hcd, hdx, hj⟩ := exists_jump_of_lt he
      exact ⟨Ici d, isClopen_Ici_of_jump hj hcd, hdx, fun z hz hzx ↦
        hsub ⟨hec.trans_lt (hcd.trans_le hz), hzx⟩⟩
    · push Not at hmin
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hzx ↦
        (le_antisymm hzx (hmin z)) ▸ hxU⟩
  obtain ⟨R, hRc, hxR, hRU⟩ := hR
  obtain ⟨L, hLc, hxL, hLU⟩ := hL
  refine ⟨L ∩ R, hLc.inter hRc, ⟨hxL, hxR⟩, fun z hz ↦ ?_⟩
  rcases le_total x z with hxz | hzx
  · exact hRU z hz.2 hxz
  · exact hLU z hz.1 hzx

end TopologyByExample

end

end _Consolidated_035
