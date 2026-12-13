/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import Mathlib.Topology.Separation.Regular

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
