/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConePaths
public import TopologyByExample.Theorems.EmbeddedArcs

/-!
# Embedded-arc connectedness and hereditary Lindelöfness of uniform-height cones

The uniform-height cone `UniformCone X` is connected by embedded arcs if and only if `X` is `T₁`,
and is hereditarily Lindelöf if and only if `X` is hereditarily Lindelöf.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW1

section HereditarilyLindelof

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a hereditarily Lindelöf space with a second countable space is hereditarily
Lindelöf. -/
theorem hereditarilyLindelofSpace_prod_of_secondCountable
    [HereditarilyLindelofSpace X] [SecondCountableTopology Y] :
    HereditarilyLindelofSpace (X × Y) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := exists_countable_basis Y
  let A : Set Y → ι → Set X := fun B i ↦ ⋃ (V : Set X) (_ : IsOpen V) (_ : V ×ˢ B ⊆ U i), V
  have hAo : ∀ B i, IsOpen (A B i) := fun B i ↦
    isOpen_iUnion fun V ↦ isOpen_iUnion fun hV ↦ isOpen_iUnion fun _ ↦ hV
  have hcov : ∀ B ∈ ℬ, ∃ t : Set ι, t.Countable ∧ ⋃ i, A B i ⊆ ⋃ i ∈ t, A B i := fun B _ ↦
    (HereditarilyLindelofSpace.isHereditarilyLindelof_univ (⋃ i, A B i)
      (subset_univ _)).elim_countable_subcover (A B) (hAo B) subset_rfl
  choose t htc ht using hcov
  refine ⟨⋃ (B : Set Y) (hB : B ∈ ℬ), t B hB,
    hℬc.biUnion fun B hB ↦ htc B hB, fun ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU hxy)
  obtain ⟨V, W, hVo, hWo, hxV, hyW, hVW⟩ := isOpen_prod_iff.mp (hUo i) x y hi
  obtain ⟨B, hBℬ, hyB, hBW⟩ := hℬb.mem_nhds_iff.mp (hWo.mem_nhds hyW)
  have hxA : x ∈ ⋃ j, A B j := mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨V, mem_iUnion.mpr ⟨hVo,
    mem_iUnion.mpr ⟨(prod_mono Subset.rfl hBW).trans hVW, hxV⟩⟩⟩⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht B hBℬ hxA)
  obtain ⟨V', hV'⟩ := mem_iUnion.mp hxj
  obtain ⟨-, hV'⟩ := mem_iUnion.mp hV'
  obtain ⟨hV'sub, hxV'⟩ := mem_iUnion.mp hV'
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion₂.mpr ⟨B, hBℬ, hj⟩, hV'sub ⟨hxV', hyB⟩⟩

/-- The uniform-height cone is hereditarily Lindelöf if and only if its base is. -/
theorem uniformCone_hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (UniformCone X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro _
    refine ⟨fun s _ ↦ ?_⟩
    rw [UniformCone.isEmbedding_base.isInducing.isLindelof_iff]
    exact HereditarilyLindelofSpace.isHereditarilyLindelof_univ (UniformCone.base '' s)
      (subset_univ _)
  · intro _
    have hprod : HereditarilyLindelofSpace (X × ConeHeight) :=
      hereditarilyLindelofSpace_prod_of_secondCountable
    refine ⟨fun s _ ↦ ?_⟩
    have hof : IsLindelof (UniformCone.of '' (UniformCone.of ⁻¹' s)) :=
      (hprod.isHereditarilyLindelof_univ (UniformCone.of ⁻¹' s) (subset_univ _)).image
        UniformCone.continuous_of
    by_cases ha : UniformCone.apex ∈ s
    · have hseq : s = insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s)) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp [ha]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp [UniformCone.of_ne_apex, UniformCone.of_injective.eq_iff]
      rw [hseq]
      exact hof.insert UniformCone.apex
    · have hseq : s = UniformCone.of '' (UniformCone.of ⁻¹' s) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp [ha, UniformCone.of_ne_apex]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp [UniformCone.of_injective.eq_iff]
      rw [hseq]
      exact hof

end HereditarilyLindelof

section EmbeddedArcs

open UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem isEmbedding_of_continuous_leftInv {Y : Type*} [TopologicalSpace Y]
    {f : unitInterval → Y} (hf : Continuous f) (g : Y → ℝ) (hg : Continuous g)
    (hfg : ∀ t : unitInterval, g (f t) = t.val) : IsEmbedding f := by
  refine ⟨⟨le_antisymm hf.le_induced ?_⟩,
    fun a b hab ↦ Subtype.ext (by rw [← hfg a, ← hfg b, hab])⟩
  have hcomp : g ∘ f = Subtype.val := funext hfg
  calc TopologicalSpace.induced f (inferInstance : TopologicalSpace Y)
      ≤ TopologicalSpace.induced f
          (TopologicalSpace.induced g (inferInstance : TopologicalSpace ℝ)) :=
        induced_mono hg.le_induced
    _ = TopologicalSpace.induced (g ∘ f) (inferInstance : TopologicalSpace ℝ) := induced_compose ..
    _ = TopologicalSpace.induced Subtype.val (inferInstance : TopologicalSpace ℝ) := by rw [hcomp]
    _ = (inferInstance : TopologicalSpace unitInterval) := rfl

/-- An embedded arc from the apex to any positive-height point. -/
private theorem exists_embedded_arc_apex_of (p : X × ConeHeight) :
    ∃ γ : Path (apex : UniformCone X) (of p), IsEmbedding γ := by
  let h : unitInterval → unitInterval := fun s ↦
    ⟨s.val * p.2.val, mul_nonneg s.property.1 p.2.property.1.le,
      by nlinarith [s.property.1, s.property.2, p.2.property.1, p.2.property.2]⟩
  have hh : Continuous h := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  let γ : Path (apex : UniformCone X) (of p) :=
    { toFun := fun s ↦ radial p.1 (h s)
      continuous_toFun := (continuous_radial p.1).comp hh
      source' := by simp [h, radial]
      target' := by simp [h, radial, p.2.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous (fun z ↦ height z / p.2.val)
    (continuous_height.div_const _) fun s ↦ ?_⟩
  change height (radial p.1 (h s)) / p.2.val = s.val
  rw [height_radial]
  exact mul_div_cancel_right₀ s.val p.2.property.1.ne'

/-- An embedded arc between two distinct points on the same spine. -/
private theorem exists_embedded_arc_same_spine (x : X) (t₁ t₂ : ConeHeight) (hne : t₁ ≠ t₂) :
    ∃ γ : Path (of (x, t₁)) (of (x, t₂)), IsEmbedding γ := by
  have hne' : t₁.val ≠ t₂.val := fun h ↦ hne (Subtype.ext h)
  let h : unitInterval → unitInterval := fun s ↦
    ⟨(1 - s.val) * t₁.val + s.val * t₂.val,
      add_nonneg (mul_nonneg (sub_nonneg.mpr s.property.2) t₁.property.1.le)
        (mul_nonneg s.property.1 t₂.property.1.le),
      by
        calc (1 - s.val) * t₁.val + s.val * t₂.val
            ≤ (1 - s.val) * 1 + s.val * 1 :=
              add_le_add (mul_le_mul_of_nonneg_left t₁.property.2 (sub_nonneg.mpr s.property.2))
                (mul_le_mul_of_nonneg_left t₂.property.2 s.property.1)
          _ = 1 := by ring⟩
  have hh : Continuous h :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  let γ : Path (of (x, t₁)) (of (x, t₂)) :=
    { toFun := fun s ↦ radial x (h s)
      continuous_toFun := (continuous_radial x).comp hh
      source' := by simp [h, radial, t₁.property.1]
      target' := by simp [h, radial, t₂.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous
    (fun z ↦ (height z - t₁.val) / (t₂.val - t₁.val))
    ((continuous_height.sub continuous_const).div_const _) fun s ↦ ?_⟩
  change (height (radial x (h s)) - t₁.val) / (t₂.val - t₁.val) = s.val
  rw [height_radial]
  have hsub : t₂.val - t₁.val ≠ 0 := sub_ne_zero.mpr hne'.symm
  dsimp only [h]
  field_simp
  ring

/-- An embedded arc through the apex joining two points on distinct spines in a `T₁` base. -/
private theorem exists_embedded_arc_diff_spine [T1Space X]
    (x₁ x₂ : X) (hx : x₁ ≠ x₂) (t₁ t₂ : ConeHeight) :
    ∃ γ : Path (of (x₁, t₁)) (of (x₂, t₂)), IsEmbedding γ := by
  let h₁ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((1 - 2 * s.val) * t₁.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.1
        have ht := t₁.property.1.le
        have ht1 := t₁.property.2
        nlinarith)⟩
  let h₂ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((2 * s.val - 1) * t₂.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.2
        have ht := t₂.property.1.le
        have ht1 := t₂.property.2
        nlinarith)⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.max
      ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).mul
        continuous_const)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.max
      (((continuous_const.mul continuous_subtypeVal).sub continuous_const).mul
        continuous_const)).subtype_mk _
  let f : unitInterval → UniformCone X := fun s ↦
    if s.val ≤ 1 / 2 then radial x₁ (h₁ s) else radial x₂ (h₂ s)
  have hf_cont : Continuous f := by
    refine Continuous.if_le ((continuous_radial x₁).comp hh₁) ((continuous_radial x₂).comp hh₂)
      continuous_subtypeVal continuous_const fun s hs ↦ ?_
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    have h2 : h₂ s = 0 := Subtype.ext (by simp [h₂, hs])
    rw [h1, h2, radial_zero, radial_zero]
  have hf_lt : ∀ {s : unitInterval} (hs : s.val < 1 / 2),
      f s = of (x₁, ⟨(1 - 2 * s.val) * t₁.val, mul_pos (by linarith) t₁.property.1, by
        have := s.property.1; have := t₁.property.1; have := t₁.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (1 - 2 * s.val) * t₁.val := mul_pos (by linarith) t₁.property.1
    simp only [f, hs.le, ↓reduceIte, radial, h₁, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_eq : ∀ {s : unitInterval}, s.val = 1 / 2 → f s = apex := by
    intro s hs
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    simp only [f, hs.le, ↓reduceIte, h1, radial_zero]
  have hf_gt : ∀ {s : unitInterval} (hs : 1 / 2 < s.val),
      f s = of (x₂, ⟨(2 * s.val - 1) * t₂.val, mul_pos (by linarith) t₂.property.1, by
        have := s.property.2; have := t₂.property.1; have := t₂.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (2 * s.val - 1) * t₂.val := mul_pos (by linarith) t₂.property.1
    simp only [f, not_le.mpr hs, ↓reduceIte, radial, h₂, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · rw [hf_lt ha, hf_lt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 1 - 2 * a.val = 1 - 2 * b.val := mul_right_cancel₀ t₁.property.1.ne' hval
        linarith)
    · rw [hf_lt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_lt ha, hf_gt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)))
    · rw [hf_eq ha, hf_lt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq ha, hf_gt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · rw [hf_gt ha, hf_lt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)).symm)
    · rw [hf_gt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_gt ha, hf_gt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 2 * a.val - 1 = 2 * b.val - 1 := mul_right_cancel₀ t₂.property.1.ne' hval
        linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro s
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy s.val (1 / 2) with hs | hs | hs
    · let c := (1 - 2 * s.val) * t₁.val
      let W : Set (X × ConeHeight) :=
        {x₂}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₁.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_lt hs]
        exact mem_image_of_mem of ⟨hx, by
          change |c - c| < 2 * ε * t₁.val
          rw [sub_self, abs_zero]
          have := t₁.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val| < 2 * ε * t₁.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val =
              -(2 * t₁.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_neg, abs_of_pos (by linarith [t₁.property.1])] at hph
          nlinarith [t₁.property.1]
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
    · let δ := min (2 * ε * t₁.val) (2 * ε * t₂.val)
      have hδ : 0 < δ := lt_min (by have := t₁.property.1; positivity)
        (by have := t₂.property.1; positivity)
      refine ⟨{z : UniformCone X | height z < δ}, ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_eq hs]
        exact strip_mem_nhds hδ
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hs]
        change height (f r) < δ at hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr', height_of] at hr
          have hlt : (1 - 2 * r.val) * t₁.val < 2 * ε * t₁.val := hr.trans_le (min_le_left _ _)
          have h1 : 1 - 2 * r.val < 2 * ε := by nlinarith [t₁.property.1]
          rw [abs_of_neg (by linarith)]
          linarith
        · rw [hr', sub_self, abs_zero]
          exact hε
        · rw [hf_gt hr', height_of] at hr
          have hlt : (2 * r.val - 1) * t₂.val < 2 * ε * t₂.val := hr.trans_le (min_le_right _ _)
          have h1 : 2 * r.val - 1 < 2 * ε := by nlinarith [t₂.property.1]
          rw [abs_of_pos (by linarith)]
          linarith
    · let c := (2 * s.val - 1) * t₂.val
      let W : Set (X × ConeHeight) :=
        {x₁}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₂.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_gt hs]
        exact mem_image_of_mem of ⟨hx.symm, by
          change |c - c| < 2 * ε * t₂.val
          rw [sub_self, abs_zero]
          have := t₂.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val| < 2 * ε * t₂.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val =
              (2 * t₂.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_of_pos (by linarith [t₂.property.1])] at hph
          nlinarith [t₂.property.1]
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩⟩
  · change f 0 = of (x₁, t₁)
    rw [hf_lt (show (0 : unitInterval).val < 1 / 2 by norm_num)]
    congr 1
    ext <;> simp
  · change f 1 = of (x₂, t₂)
    rw [hf_gt (show (1 / 2 : ℝ) < (1 : unitInterval).val by norm_num)]
    congr 1
    ext
    · rfl
    · simp; norm_num

private theorem isEmbedding_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- The uniform-height cone is connected by embedded arcs if and only if its base is `T₁`. -/
theorem uniformCone_embeddedArcs_connected_iff :
    EmbeddedArcs.Connected (UniformCone X) ↔ T1Space X := by
  constructor
  · intro h
    have : T1Space (UniformCone X) := EmbeddedArcs.t1
    exact isEmbedding_base.t1Space
  · intro _
    refine ⟨fun u w huw ↦ ?_⟩
    cases u with
    | none =>
      cases w with
      | none => exact False.elim (huw rfl)
      | some q => exact exists_embedded_arc_apex_of q
    | some p =>
      cases w with
      | none =>
        obtain ⟨γ, hγ⟩ := exists_embedded_arc_apex_of p
        exact ⟨γ.symm, isEmbedding_symm hγ⟩
      | some q =>
        by_cases hx : p.1 = q.1
        · rcases p with ⟨x₁, t₁⟩
          rcases q with ⟨x₂, t₂⟩
          dsimp only at hx
          subst hx
          have ht : t₁ ≠ t₂ := fun h ↦ huw (by rw [h])
          exact exists_embedded_arc_same_spine x₁ t₁ t₂ ht
        · exact exists_embedded_arc_diff_spine p.1 q.1 hx p.2 q.2

end EmbeddedArcs

end TopologyByExample.SatW1
