/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MediumCluster5MainClosuresHelpers
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
import all TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import all TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.OpenNatSierpinskiCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionComb

/-!
# Main-property closures for medium cluster 5 (part 1)

Closes unknown main-property cells for `CompactHausdorffBatch12ConnectedT5`,
`CompactHausdorffBatch2Spaces`, `OpenNatSierpinskiCircle`, `RayExtensionComb`,
and `RayExtensionBernsteinCone`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. It was split from
`MediumCluster5MainClosures.lean` by Antigravity (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function OnePoint
open scoped unitInterval

namespace TopologyByExample.MediumCluster5MainClosures

/-! ## Section 2: `CompactHausdorffBatch12ConnectedT5` spaces -/

namespace ConeMrowkaQSetClosures

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

/-- `ConeMrowkaQSet.Space` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    (ConeMrowkaQSet.Space hMA hNCH) :=
  injectivelyPathConnectedSpace_of_homeomorph (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH
      := hNCH)).symm
    injectivelyPathConnectedSpace_onePoint_prod_Ioc

/-- `MrowkaQSet cantorQ` is uncountable. -/
private theorem not_countable_mrowkaQSet :
    ¬Countable (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ) := by
  intro hc
  have hq : Countable MrowkaQSetConstruction.cantorQ :=
    Function.Injective.countable (f := MrowkaQSetConstruction.MrowkaQSet.tip)
      (fun _ _ h ↦ by cases h; rfl)
  exact MrowkaQSetConstruction.cantorQ_uncountable hq.to_set

/-- `ConeMrowkaQSet.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (ConeMrowkaQSet.Space hMA hNCH) := fun h ↦
  not_hasCountableDispersionSet_onePoint_prod_Ioc not_countable_mrowkaQSet
    (hasCountableDispersionSet_of_homeomorph
      (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH := hNCH)) h)

/-- `ConeMrowkaQSet.Space` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace (ConeMrowkaQSet.Space hMA hNCH) := by
  intro h
  have h1 : LocallyConnectedSpace
      (OnePoint (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ ×
        Set.Ioc (0 : ℝ) 1)) :=
    locallyConnectedSpace_of_isOpenEmbedding
      (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH := hNCH)).symm.isOpenEmbedding
  refine not_locallyConnectedSpace_onePoint_prod_Ioc (fun hloc ↦ ?_) h1
  have : DiscreteTopology (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ) :=
    discreteTopology_of_totallyDisconnected_locallyConnected
  obtain ⟨D, hDc, hDd⟩ :=
    (inferInstance : SeparableSpace
      (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ)).exists_countable_dense
  have hDeq : D = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hyx, hyD⟩ := hDd.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact mem_singleton_iff.1 hyx ▸ hyD
  rw [hDeq] at hDc
  exact not_countable_mrowkaQSet (countable_univ_iff.1 hDc)

end ConeMrowkaQSetClosures

namespace ConeKunenLineClosures

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}

/-- `KunenUnitInterval.Base hCH` is uncountable. -/
private theorem not_countable_kunenBase : ¬Countable (KunenUnitInterval.Base hCH) := by
  intro hc
  have hω : Countable OmegaOne :=
    Function.Injective.countable (f := fun α : OmegaOne ↦ (⟨α⟩ : KunenUnitInterval.Base hCH))
      (fun _ _ h ↦ by cases h; rfl)
  exact not_countable (α := OmegaOne) hω

/-- `KunenUnitInterval.Base hCH` is totally disconnected. -/
private theorem totallyDisconnected_kunenBase :
    TotallyDisconnectedSpace (KunenUnitInterval.Base hCH) := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hne
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne
  obtain ⟨k, -, hksub⟩ := (KunenUnitInterval.nhds_hasBasis_nhdBase hCH x).mem_iff.1
    (hUo.mem_nhds hxU)
  have hcl : IsClopen (KunenUnitInterval.nhdBase hCH x k) :=
    KunenUnitInterval.isClopen_nhdBase hCH x k
  have hy_not : y ∉ KunenUnitInterval.nhdBase hCH x k := fun hyk ↦ hUV.le_bot ⟨hksub hyk, hyV⟩
  obtain ⟨z, -, hz1, hz2⟩ := hs (KunenUnitInterval.nhdBase hCH x k)
    (KunenUnitInterval.nhdBase hCH x k)ᶜ hcl.isOpen hcl.isClosed.isOpen_compl
    (fun w _ ↦ em _) ⟨x, hx, KunenUnitInterval.mem_nhdBase_self hCH x k⟩ ⟨y, hy, hy_not⟩
  exact hz2 hz1

/-- `KunenUnitInterval.Base hCH` is not discrete. -/
private theorem not_discrete_kunenBase : ¬DiscreteTopology (KunenUnitInterval.Base hCH) := by
  intro hdisc
  have hsep : SeparableSpace (KunenUnitInterval.Base hCH) := by
    obtain ⟨D, hDc, hDd⟩ := (ConeKunenLine.separableSpace (hCH := hCH)).exists_countable_dense
    let p : ConeKunenLine.Space hCH → Option (KunenUnitInterval.Base hCH) := fun z ↦
      match z.toOnePoint with
      | ∞ => Option.none
      | OnePoint.some q => Option.some q.1
    refine ⟨{x | Option.some x ∈ p '' D}, ?_, ?_⟩
    · have h1 : (p '' D).Countable := hDc.image p
      have : Countable (p '' D) := h1.to_subtype
      exact (Function.Injective.countable (f := fun x : {x | Option.some x ∈ p '' D} ↦
        (⟨Option.some x.val, x.property⟩ : p '' D))
        (fun a b h ↦ Subtype.ext (Option.some.inj (congrArg Subtype.val h)))).to_set
    · rw [dense_iff_inter_open]
      intro U hUo ⟨x, hxU⟩
      let W : Set (ConeKunenLine.Space hCH) :=
        (ConeKunenLine.homeoOnePoint (hCH := hCH)) ⁻¹'
          (((↑) : KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1 → _) '' (U ×ˢ Set.univ))
      have hWo : IsOpen W :=
        (OnePoint.isOpenEmbedding_coe.isOpenMap _ (hUo.prod isOpen_univ)).preimage
          (ConeKunenLine.homeoOnePoint (hCH := hCH)).continuous
      let t₁ : Set.Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
      have hWne : W.Nonempty := ⟨⟨OnePoint.some (x, t₁)⟩, ⟨(x, t₁), ⟨hxU, trivial⟩, rfl⟩⟩
      obtain ⟨z, hzW, hzD⟩ := hDd.inter_open_nonempty W hWo hWne
      obtain ⟨⟨y, t⟩, ⟨hyU, -⟩, hyz⟩ := hzW
      exact ⟨y, hyU, ⟨z, hzD, by
        have hz_eq : z.toOnePoint = OnePoint.some (y, t) := hyz.symm
        simp only [hz_eq, p]⟩⟩
  obtain ⟨D, hDc, hDd⟩ := hsep.exists_countable_dense
  have hDeq : D = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hyx, hyD⟩ := hDd.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact mem_singleton_iff.1 hyx ▸ hyD
  rw [hDeq] at hDc
  exact not_countable_kunenBase (countable_univ_iff.1 hDc)

/-- `KunenUnitInterval.Base hCH` is not locally connected. -/
private theorem not_locallyConnected_kunenBase :
    ¬LocallyConnectedSpace (KunenUnitInterval.Base hCH) := fun _ ↦
  let _ : TotallyDisconnectedSpace (KunenUnitInterval.Base hCH) := totallyDisconnected_kunenBase
  not_discrete_kunenBase discreteTopology_of_totallyDisconnected_locallyConnected

/-- `ConeKunenLine.Space` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (ConeKunenLine.Space hCH) :=
  injectivelyPathConnectedSpace_of_homeomorph (ConeKunenLine.homeoOnePoint (hCH := hCH)).symm
    injectivelyPathConnectedSpace_onePoint_prod_Ioc

/-- `ConeKunenLine.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (ConeKunenLine.Space hCH) := fun h ↦
  not_hasCountableDispersionSet_onePoint_prod_Ioc (not_countable_kunenBase (hCH := hCH))
    (hasCountableDispersionSet_of_homeomorph (ConeKunenLine.homeoOnePoint (hCH := hCH)) h)

/-- `ConeKunenLine.Space` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace (ConeKunenLine.Space hCH) := fun _ ↦
  not_locallyConnectedSpace_onePoint_prod_Ioc (not_locallyConnected_kunenBase (hCH := hCH))
    (locallyConnectedSpace_of_isOpenEmbedding
      (ConeKunenLine.homeoOnePoint (hCH := hCH)).symm.isOpenEmbedding)

end ConeKunenLineClosures

namespace LuzinCombCompactClosures

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}

/-- Vertical injective path from `inlPt (x, t)` down to `inrPt (projBase hCH x)` in
`LuzinCombCompact.Space hCH`. -/
private def verticalPath (x : KunenUnitInterval.Base hCH) (t : Set.Ioc (0 : ℝ) 1) :
    Path (LuzinCombCompact.inlPt (hCH := hCH) (x, t))
      (LuzinCombCompact.inrPt (hCH := hCH) (KunenUnitInterval.projBase hCH x)) where
  toFun s :=
    if h : (s : ℝ) < 1 then
      LuzinCombCompact.inlPt (hCH := hCH) (x, ⟨(1 - (s : ℝ)) * (t : ℝ),
        ⟨mul_pos (sub_pos.2 h) t.property.1, by nlinarith [s.property.1, t.property.2]⟩⟩)
    else
      LuzinCombCompact.inrPt (hCH := hCH) (KunenUnitInterval.projBase hCH x)
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) < 1
    · have hev : (fun u : I ↦
          if h : (u : ℝ) < 1 then
            LuzinCombCompact.inlPt (hCH := hCH) (x, ⟨(1 - (u : ℝ)) * (t : ℝ),
              ⟨mul_pos (sub_pos.2 h) t.property.1, by nlinarith [u.property.1, t.property.2]⟩⟩)
          else
            LuzinCombCompact.inrPt (hCH := hCH) (KunenUnitInterval.projBase hCH x)) =ᶠ[𝓝 s]
          (fun u : I ↦ LuzinCombCompact.inlPt (hCH := hCH) (x,
            ⟨max ((1 - (u : ℝ)) * (t : ℝ)) ((1 - (s : ℝ)) * (t : ℝ) / 2), by
              have hpos : 0 < (1 - (s : ℝ)) * (t : ℝ) / 2 := by nlinarith [t.property.1]
              exact ⟨lt_of_lt_of_le hpos (le_max_right _ _),
                max_le (by nlinarith [u.property.1, u.property.2, t.property.1, t.property.2])
                  (by nlinarith [s.property.1, t.property.2])⟩⟩)) := by
        have hopen : IsOpen {u : I | (u : ℝ) < (1 + (s : ℝ)) / 2} :=
          isOpen_lt continuous_subtypeVal continuous_const
        filter_upwards [hopen.mem_nhds (show (s : ℝ) < (1 + (s : ℝ)) / 2 by linarith)] with u hu
        have hu1 : (u : ℝ) < 1 := by linarith
        simp only [hu1, dite_true]
        congr 2
        apply Subtype.ext
        dsimp only
        symm
        exact max_eq_left (by nlinarith [t.property.1])
      refine ContinuousAt.congr ?_ hev.symm
      have hinl : Continuous (LuzinCombCompact.inlPt (hCH := hCH)) :=
        continuous_def.2 fun _ hU ↦ hU.1
      refine (hinl.comp (continuous_const.prodMk ?_)).continuousAt
      exact Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).max continuous_const) _
    · have hs1 : (s : ℝ) = 1 := le_antisymm s.property.2 (not_lt.1 hs)
      rw [ContinuousAt]
      simp only [hs, dite_false]
      rw [tendsto_nhds]
      intro U hUo hcU
      obtain ⟨k, hksub⟩ := hUo.2 (KunenUnitInterval.projBase hCH x) hcU
      have hrpos : 0 < LuzinCombCompact.combRad k := LuzinCombCompact.combRad_pos k
      have hopen : IsOpen {u : I | 1 - LuzinCombCompact.combRad k / (2 * (t : ℝ)) < (u : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hs_mem : 1 - LuzinCombCompact.combRad k / (2 * (t : ℝ)) < (s : ℝ) := by
        rw [hs1]
        have : 0 < LuzinCombCompact.combRad k / (2 * (t : ℝ)) :=
          div_pos hrpos (by linarith [t.property.1])
        linarith
      filter_upwards [hopen.mem_nhds hs_mem] with u hu
      by_cases hu1 : (u : ℝ) < 1
      · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
        simp only [hu1, ↓reduceDIte]
        refine hksub (Or.inr ⟨(x, _), ⟨Metric.mem_ball_self hrpos, fun _ ↦ ?_⟩, rfl⟩)
        have h1 : 1 - (u : ℝ) < LuzinCombCompact.combRad k / (2 * (t : ℝ)) := by linarith
        have h2 := mul_lt_mul_of_pos_right h1 t.property.1
        have htne : (t : ℝ) ≠ 0 := ne_of_gt t.property.1
        have h3 : LuzinCombCompact.combRad k / (2 * (t : ℝ)) * (t : ℝ) =
            LuzinCombCompact.combRad k / 2 := by field_simp
        dsimp only
        linarith
      · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
        simp only [hu1, ↓reduceDIte]
        exact hcU
  source' := by
    have h0 : ((0 : I) : ℝ) < 1 := zero_lt_one
    simp only [h0, ↓reduceDIte]
    congr 2
    exact Subtype.ext (by simp only [Icc.coe_zero, sub_zero, one_mul])
  target' := by
    have h1 : ¬((1 : I) : ℝ) < 1 := lt_irrefl 1
    simp only [h1, ↓reduceDIte]

private theorem verticalPath_injective (x : KunenUnitInterval.Base hCH) (t : Set.Ioc (0 : ℝ) 1) :
    Injective (verticalPath (hCH := hCH) x t) := by
  intro s₁ s₂ h
  by_cases h1 : (s₁ : ℝ) < 1 <;> by_cases h2 : (s₂ : ℝ) < 1
  · simp only [verticalPath, Path.coe_mk_mk, h1, h2, dite_true] at h
    have hp := LuzinCombCompact.inlPt_injective h
    have hval := congrArg (fun p : KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ)) hp
    dsimp only at hval
    have ht : 0 < (t : ℝ) := t.property.1
    exact Subtype.ext (by nlinarith)
  · simp only [verticalPath, Path.coe_mk_mk, h1, h2, dite_true, dite_false] at h
    exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h).elim
  · simp only [verticalPath, Path.coe_mk_mk, h1, h2, dite_true, dite_false] at h
    exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h.symm).elim
  · exact Subtype.ext (le_antisymm (s₁.property.2.trans (not_lt.1 h2))
      (s₂.property.2.trans (not_lt.1 h1)))

/-- Continuous inclusion of the spine `[0, 1]` into `LuzinCombCompact.Space hCH`. -/
private theorem continuous_inrPt : Continuous (LuzinCombCompact.inrPt (hCH := hCH)) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro c hc
  obtain ⟨k, hksub⟩ := hUo.2 c hc
  exact ⟨Metric.ball c (LuzinCombCompact.combRad k),
    fun d hd ↦ hksub (Or.inl ⟨d, hd, rfl⟩), Metric.isOpen_ball,
    Metric.mem_ball_self (LuzinCombCompact.combRad_pos k)⟩

/-- Injective path along the spine `[0, 1]` between `inrPt c₁` and `inrPt c₂`. -/
private def spinePath (c₁ c₂ : I) :
    Path (LuzinCombCompact.inrPt (hCH := hCH) c₁) (LuzinCombCompact.inrPt (hCH := hCH) c₂) where
  toFun s := LuzinCombCompact.inrPt (hCH := hCH)
    ⟨(1 - (s : ℝ)) * (c₁ : ℝ) + (s : ℝ) * (c₂ : ℝ),
      ⟨by nlinarith [s.property.1, s.property.2, c₁.property.1, c₂.property.1],
       by nlinarith [s.property.1, s.property.2, c₁.property.2, c₂.property.2]⟩⟩
  continuous_toFun := continuous_inrPt.comp (Continuous.subtype_mk
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)) _)
  source' := by congr 1; exact Subtype.ext (by simp)
  target' := by congr 1; exact Subtype.ext (by simp)

private theorem spinePath_injective {c₁ c₂ : I} (hne : c₁ ≠ c₂) :
    Injective (spinePath (hCH := hCH) c₁ c₂) := by
  intro s₁ s₂ h
  have hval := congrArg Subtype.val (LuzinCombCompact.inrPt_injective h)
  dsimp only at hval
  have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((c₂ : ℝ) - (c₁ : ℝ)) = 0 := by linarith
  rcases mul_eq_zero.1 hdiff with h0 | h0
  · exact Subtype.ext (by linarith)
  · exact (hne (Subtype.ext (by linarith))).elim

/-- `LuzinCombCompact.Space` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (LuzinCombCompact.Space hCH)
    := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with ⟨p₁ | c₁⟩ <;> rcases z₂ with ⟨p₂ | c₂⟩
  · by_cases hx : p₁.1 = p₂.1
    · rcases p₁ with ⟨x₁, t₁⟩
      rcases p₂ with ⟨x₂, t₂⟩
      dsimp only at hx
      subst hx
      have htne : (t₁ : ℝ) ≠ (t₂ : ℝ) := fun h ↦
        hne (by congr 2; exact Prod.ext rfl (Subtype.ext h))
      have hinl : Continuous (LuzinCombCompact.inlPt (hCH := hCH)) :=
        continuous_def.2 fun _ hU ↦ hU.1
      let r : Path (LuzinCombCompact.inlPt (hCH := hCH) (x₁, t₁))
          (LuzinCombCompact.inlPt (hCH := hCH) (x₁, t₂)) :=
        { toFun := fun s ↦ LuzinCombCompact.inlPt (hCH := hCH)
            (x₁, ⟨(1 - (s : ℝ)) * (t₁ : ℝ) + (s : ℝ) * (t₂ : ℝ), by
              refine ⟨?_, by nlinarith [s.property.1, s.property.2, t₁.property.2, t₂.property.2]⟩
              by_cases hs0 : (s : ℝ) = 0
              · rw [hs0]; linarith [t₁.property.1]
              · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
                nlinarith [s.property.2, t₁.property.1, t₂.property.1]⟩)
          continuous_toFun := by
            refine hinl.comp (continuous_const.prodMk (Continuous.subtype_mk ?_ _))
            fun_prop
          source' := by congr 2; exact Subtype.ext (by simp)
          target' := by congr 2; exact Subtype.ext (by simp) }
      refine ⟨r, fun s₁ s₂ h ↦ ?_⟩
      have hval := congrArg (fun p : KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ))
        (LuzinCombCompact.inlPt_injective h)
      dsimp only at hval
      have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((t₂ : ℝ) - (t₁ : ℝ)) = 0 := by linarith
      rcases mul_eq_zero.1 hdiff with h0 | h0
      · exact Subtype.ext (by linarith)
      · exact (htne (by linarith)).elim
    · have hcne : KunenUnitInterval.projBase hCH p₁.1 ≠ KunenUnitInterval.projBase hCH p₂.1 :=
        fun h ↦ hx (KunenUnitInterval.projBase_injective hCH h)
      let q₁ := (verticalPath (hCH := hCH) p₁.1 p₁.2).trans
        (spinePath (hCH := hCH) (KunenUnitInterval.projBase hCH p₁.1)
          (KunenUnitInterval.projBase hCH p₂.1))
      have hq₁ : Injective q₁ :=
        injective_path_trans
          (verticalPath (hCH := hCH) p₁.1 p₁.2)
          (spinePath (hCH := hCH) (KunenUnitInterval.projBase hCH p₁.1)
            (KunenUnitInterval.projBase hCH p₂.1))
          (verticalPath_injective p₁.1 p₁.2) (spinePath_injective hcne) (fun s t h ↦ by
            by_cases hs : (s : ℝ) < 1
            · simp only [verticalPath, spinePath, Path.coe_mk_mk, hs, dite_true] at h
              exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h).elim
            · have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs))
              simp only [verticalPath, spinePath, Path.coe_mk_mk, hs, dite_false] at h
              have ht0 : t = 0 :=
                spinePath_injective hcne (h.symm.trans (spinePath _ _).source.symm)
              exact ⟨hs1, ht0⟩)
      refine exists_injective_path_trans q₁ (verticalPath (hCH := hCH) p₂.1 p₂.2).symm
        hq₁ ((verticalPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective) (fun s t h ↦ ?_)
      change q₁ s = verticalPath (hCH := hCH) p₂.1 p₂.2 (σ t) at h
      by_cases ht : (σ t : ℝ) < 1
      · simp only [verticalPath, Path.coe_mk_mk, ht, dite_true] at h
        by_cases hs : (s : ℝ) ≤ 2⁻¹
        · have h' : verticalPath (hCH := hCH) p₁.1 p₁.2
              ⟨2 * (s : ℝ), by constructor <;> linarith [s.property.1]⟩ =
              LuzinCombCompact.inlPt (hCH := hCH) (p₂.1, ⟨(1 - (σ t : ℝ)) * (p₂.2 : ℝ),
                ⟨mul_pos (sub_pos.2 ht) p₂.2.property.1,
                 by nlinarith [(σ t).property.1, p₂.2.property.2]⟩⟩) := by
            simpa [q₁, Path.trans_apply, hs] using h
          by_cases hs2 : 2 * (s : ℝ) < 1
          · simp only [verticalPath, Path.coe_mk_mk, hs2, dite_true] at h'
            have hp := LuzinCombCompact.inlPt_injective (hCH := hCH) h'
            exact (hx (Prod.mk.inj hp).1).elim
          · simp only [verticalPath, Path.coe_mk_mk, hs2, dite_false] at h'
            exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h'.symm).elim
        · have h' : spinePath (hCH := hCH) (KunenUnitInterval.projBase hCH p₁.1)
              (KunenUnitInterval.projBase hCH p₂.1)
              ⟨2 * (s : ℝ) - 1, by constructor <;> linarith [s.property.2]⟩ =
              LuzinCombCompact.inlPt (hCH := hCH) (p₂.1, ⟨(1 - (σ t : ℝ)) * (p₂.2 : ℝ),
                ⟨mul_pos (sub_pos.2 ht) p₂.2.property.1,
                 by nlinarith [(σ t).property.1, p₂.2.property.2]⟩⟩) := by
            simpa [q₁, Path.trans_apply, hs] using h
          exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h'.symm).elim
      · have hσ1 : (1 : ℝ) - (t : ℝ) = 1 := le_antisymm (σ t).property.2 (not_lt.1 ht)
        have ht0 : t = 0 := Subtype.ext (by change (t : ℝ) = 0; linarith)
        simp only [verticalPath, Path.coe_mk_mk, ht, dite_false] at h
        have hs1 : s = 1 := hq₁ (h.trans q₁.target.symm)
        exact ⟨hs1, ht0⟩
  · by_cases heq : KunenUnitInterval.projBase hCH p₁.1 = c₂
    · subst heq
      exact ⟨verticalPath (hCH := hCH) p₁.1 p₁.2, verticalPath_injective p₁.1 p₁.2⟩
    · refine exists_injective_path_trans
        (verticalPath (hCH := hCH) p₁.1 p₁.2)
        (spinePath (hCH := hCH) (KunenUnitInterval.projBase hCH p₁.1) c₂)
        (verticalPath_injective p₁.1 p₁.2) (spinePath_injective heq) (fun s t h ↦ ?_)
      by_cases hs : (s : ℝ) < 1
      · change (if h : (s : ℝ) < 1 then _ else _) = _ at h
        simp only [hs, ↓reduceDIte] at h
        exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h).elim
      · have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs))
        change (if h : (s : ℝ) < 1 then _ else _) = _ at h
        simp only [hs, ↓reduceDIte] at h
        exact ⟨hs1, spinePath_injective heq (h.symm.trans (spinePath _ _).source.symm)⟩
  · by_cases heq : c₁ = KunenUnitInterval.projBase hCH p₂.1
    · subst heq
      exact ⟨(verticalPath (hCH := hCH) p₂.1 p₂.2).symm,
        (verticalPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective⟩
    · refine exists_injective_path_trans
        (spinePath (hCH := hCH) c₁ (KunenUnitInterval.projBase hCH p₂.1))
        (verticalPath (hCH := hCH) p₂.1 p₂.2).symm
        (spinePath_injective heq)
        ((verticalPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective) (fun s t h ↦ ?_)
      change spinePath (hCH := hCH) c₁ (KunenUnitInterval.projBase hCH p₂.1) s =
        verticalPath (hCH := hCH) p₂.1 p₂.2 (σ t) at h
      by_cases ht : (σ t : ℝ) < 1
      · simp only [verticalPath, spinePath, Path.coe_mk_mk, ht, dite_true] at h
        exact (LuzinCombCompact.inlPt_ne_inrPt _ _ h.symm).elim
      · have hσ1 : (1 : ℝ) - (t : ℝ) = 1 := le_antisymm (σ t).property.2 (not_lt.1 ht)
        have ht0 : t = 0 := Subtype.ext (by change (t : ℝ) = 0; linarith)
        simp only [verticalPath, spinePath, Path.coe_mk_mk, ht, dite_false] at h
        exact ⟨spinePath_injective heq (h.trans (spinePath _ _).target.symm), ht0⟩
  · have hcne : c₁ ≠ c₂ := fun h ↦ hne (by congr 2)
    exact ⟨spinePath (hCH := hCH) c₁ c₂, spinePath_injective hcne⟩

/-- `LuzinCombCompact.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (LuzinCombCompact.Space hCH) := by
  have hinl : Continuous (LuzinCombCompact.inlPt (hCH := hCH)) :=
    continuous_def.2 fun _ hU ↦ hU.1
  let F : KunenUnitInterval.Base hCH → Set (LuzinCombCompact.Space hCH) := fun x ↦
    (fun t : Set.Ioc (0 : ℝ) 1 ↦ LuzinCombCompact.inlPt (hCH := hCH) (x, t)) '' univ
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected
    (ConeKunenLineClosures.not_countable_kunenBase (hCH := hCH)) F ?_ ?_ ?_
  · intro x₁ x₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro z ⟨t₁, -, rfl⟩ ⟨t₂, -, h⟩
    exact hne (congrArg Prod.fst (LuzinCombCompact.inlPt_injective h)).symm
  · intro x
    have hIoc : IsPreconnected (univ : Set (Set.Ioc (0 : ℝ) 1)) := by
      have : PreconnectedSpace (Set.Ioc (0 : ℝ) 1) :=
        isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
      exact isPreconnected_univ
    exact hIoc.image _ (hinl.comp (continuous_const.prodMk continuous_id)).continuousOn
  · intro x
    let t₁ : Set.Ioc (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let t₂ : Set.Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
    refine ⟨LuzinCombCompact.inlPt (hCH := hCH) (x, t₁), ⟨t₁, mem_univ _, rfl⟩,
      LuzinCombCompact.inlPt (hCH := hCH) (x, t₂), ⟨t₂, mem_univ _, rfl⟩, fun h ↦ ?_⟩
    have hval := congrArg (fun p : KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ))
      (LuzinCombCompact.inlPt_injective h)
    norm_num [t₁, t₂] at hval

/-- `LuzinCombCompact.Space` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace (LuzinCombCompact.Space hCH) := by
  intro h
  have hinl : IsOpenEmbedding (LuzinCombCompact.inlPt (hCH := hCH)) := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap
      (continuous_def.2 fun _ hU ↦ hU.1) LuzinCombCompact.inlPt_injective fun U hUo ↦ ?_
    refine ⟨?_, fun c hc ↦ ?_⟩
    · rwa [preimage_image_eq U LuzinCombCompact.inlPt_injective]
    · obtain ⟨p, -, hp⟩ := hc
      exact (LuzinCombCompact.inlPt_ne_inrPt p c hp).elim
  have : LocallyConnectedSpace (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1) :=
    locallyConnectedSpace_of_isOpenEmbedding hinl
  have hsurj : Surjective (Prod.fst : KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1 → _) :=
    fun x ↦ ⟨(x, ⟨1, by norm_num, le_rfl⟩), rfl⟩
  exact ConeKunenLineClosures.not_locallyConnected_kunenBase
    (locallyConnectedSpace_of_isOpenMap_surjective continuous_fst isOpenMap_fst hsurj)

end LuzinCombCompactClosures

/-! ## Section 3: `CompactHausdorffBatch2Spaces` spaces -/

namespace TychonoffCubeTwoToCClosures

/-- `[0, 1]^{2^𝔠}` has cardinality strictly greater than `2^𝔠`. -/
theorem not_mk_le_two_pow_continuum : ¬(#TychonoffCubeTwoToC.Space ≤ 2 ^ 𝔠) := by
  intro hle
  have h2 : #(Set ℝ → Bool) ≤ #TychonoffCubeTwoToC.Space :=
    Cardinal.mk_le_of_injective (f := fun f s ↦ if f s then (1 : I) else 0) fun f g h ↦ by
      funext s
      have hs := congrFun h s
      cases hf : f s <;> cases hg : g s
      · rfl
      · simp only [hf, hg, ite_true] at hs
        exact (zero_ne_one (congrArg Subtype.val hs)).elim
      · simp only [hf, hg, ite_true] at hs
        exact (one_ne_zero (congrArg Subtype.val hs)).elim
      · rfl
  have hpow : #(Set ℝ → Bool) = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_set, Cardinal.mk_real,
      Cardinal.lift_id, Cardinal.lift_id]
  rw [hpow] at h2
  exact (Cardinal.cantor ((2 : Cardinal) ^ 𝔠)).not_ge (h2.trans hle)

/-- `[0, 1]^{2^𝔠}` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace TychonoffCubeTwoToC.Space
    := by
  refine ⟨fun f g hne ↦ ?_⟩
  have hne' : ∃ s : Set ℝ, f s ≠ g s := by
    by_contra h
    push Not at h
    exact hne (funext h)
  obtain ⟨s₀, hs₀⟩ := hne'
  let p : Path f g :=
    { toFun := fun t s ↦ ⟨(1 - (t : ℝ)) * (f s : ℝ) + (t : ℝ) * (g s : ℝ),
        ⟨by nlinarith [t.property.1, t.property.2, (f s).property.1, (g s).property.1],
         by nlinarith [t.property.1, t.property.2, (f s).property.2, (g s).property.2]⟩⟩
      continuous_toFun := continuous_pi fun s ↦ Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)) _
      source' := by funext s; exact Subtype.ext (by simp)
      target' := by funext s; exact Subtype.ext (by simp) }
  refine ⟨p, fun t₁ t₂ h ↦ ?_⟩
  have hval := congrArg Subtype.val (congrFun h s₀)
  dsimp only [Path.coe_mk', ContinuousMap.coe_mk, p] at hval
  have hdiff : ((t₁ : ℝ) - (t₂ : ℝ)) * ((g s₀ : ℝ) - (f s₀ : ℝ)) = 0 := by linarith
  rcases mul_eq_zero.1 hdiff with h0 | h0
  · exact Subtype.ext (by linarith)
  · exact (hs₀ (Subtype.ext (by linarith))).elim

/-- `[0, 1]^{2^𝔠}` is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    TychonoffCubeTwoToC.Space := by
  refine ⟨fun f U hUo hfU ↦ ?_⟩
  obtain ⟨S, W, hWo, hsub⟩ := isOpen_pi_iff.1 hUo f hfU
  have hball : ∀ s ∈ S, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (f s) ε ⊆ W s := fun s hs ↦
    Metric.isOpen_iff.1 (hWo s hs).1 (f s) (hWo s hs).2
  choose ε hεpos hεsub using hball
  let V : Set TychonoffCubeTwoToC.Space :=
    {g | ∀ s, (hs : s ∈ S) → g s ∈ Metric.ball (f s) (ε s hs)}
  have hVo : IsOpen V := by
    have hVeq : V = ⋂ (s : S), (fun g : TychonoffCubeTwoToC.Space ↦ g s.val) ⁻¹'
        Metric.ball (f s.val) (ε s.val s.property) := by
      ext g; simp only [Metric.mem_ball, mem_ofPred_eq, mem_iInter, mem_preimage, Subtype.forall, V]
    rw [hVeq]
    exact isOpen_iInter_of_finite fun s ↦ Metric.isOpen_ball.preimage (continuous_apply s.val)
  refine ⟨V, hVo, fun s hs ↦ Metric.mem_ball_self (hεpos s hs), fun g hg ↦ hsub fun s hs ↦
    hεsub s hs (hg s hs), ⟨fun ⟨g₁, hg₁⟩ ⟨g₂, hg₂⟩ hne ↦ ?_⟩⟩
  have hne' : ∃ s₀ : Set ℝ, g₁ s₀ ≠ g₂ s₀ := by
    by_contra h; push Not at h; exact hne (Subtype.ext (funext h))
  obtain ⟨s₀, hs₀⟩ := hne'
  let q : Path (⟨g₁, hg₁⟩ : V) ⟨g₂, hg₂⟩ :=
    { toFun := fun t ↦ ⟨fun s ↦ ⟨(1 - (t : ℝ)) * (g₁ s : ℝ) + (t : ℝ) * (g₂ s : ℝ),
        ⟨by nlinarith [t.property.1, t.property.2, (g₁ s).property.1, (g₂ s).property.1],
         by nlinarith [t.property.1, t.property.2, (g₁ s).property.2, (g₂ s).property.2]⟩⟩,
        fun s hs ↦ by
        have h1 : |(g₁ s : ℝ) - (f s : ℝ)| < ε s hs := by
          simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hg₁ s hs
        have h2 : |(g₂ s : ℝ) - (f s : ℝ)| < ε s hs := by
          simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hg₂ s hs
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        dsimp only
        have hEq : (1 - (t : ℝ)) * (g₁ s : ℝ) + (t : ℝ) * (g₂ s : ℝ) - (f s : ℝ) =
            (1 - (t : ℝ)) * ((g₁ s : ℝ) - (f s : ℝ)) + (t : ℝ) * ((g₂ s : ℝ) - (f s : ℝ)) := by
          ring
        rw [hEq, abs_lt]
        rw [abs_lt] at h1 h2
        exact ⟨convex_gt h1.1 h2.1 t.property.1 t.property.2,
          convex_lt h1.2 h2.2 t.property.1 t.property.2⟩⟩
      continuous_toFun := Continuous.subtype_mk (continuous_pi fun s ↦ Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)) _) _
      source' := Subtype.ext (by funext s; exact Subtype.ext (by simp))
      target' := Subtype.ext (by funext s; exact Subtype.ext (by simp)) }
  refine ⟨q, fun t₁ t₂ h ↦ ?_⟩
  have hval := congrArg Subtype.val (congrFun (congrArg Subtype.val h) s₀)
  dsimp only [Path.coe_mk', ContinuousMap.coe_mk, q] at hval
  have hdiff : ((t₁ : ℝ) - (t₂ : ℝ)) * ((g₂ s₀ : ℝ) - (g₁ s₀ : ℝ)) = 0 := by linarith
  rcases mul_eq_zero.1 hdiff with h0 | h0
  · exact Subtype.ext (by linarith)
  · exact (hs₀ (Subtype.ext (by linarith))).elim

/-- `[0, 1]^{2^𝔠}` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TychonoffCubeTwoToC.Space := by
  classical
  let F : ℝ → Set TychonoffCubeTwoToC.Space := fun r ↦
    (fun t : I ↦ fun s : Set ℝ ↦ if s = ∅ then t else if r ∈ s then (1 : I) else 0) '' univ
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected
    (not_countable (α := ℝ)) F ?_ ?_ ?_
  · intro r₁ r₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro g ⟨t₁, -, rfl⟩ ⟨t₂, -, h⟩
    have hs := congrFun h {r₁}
    have hne0 : ({r₁} : Set ℝ) ≠ ∅ := (Set.singleton_nonempty r₁).ne_empty
    have hr₂ : r₂ ∉ ({r₁} : Set ℝ) := fun h' ↦ hne (mem_singleton_iff.1 h').symm
    simp only [hne0, ite_false, mem_singleton_iff, ite_true, hr₂] at hs
    exact one_ne_zero (α := ℝ) (by simpa using congrArg Subtype.val hs)
  · intro r
    have hcont : Continuous (fun t : I ↦
        (fun s : Set ℝ ↦ if s = ∅ then t else if r ∈ s then (1 : I) else 0)) :=
      continuous_pi fun s ↦ by
        by_cases hs : s = ∅
        · simp only [hs, ↓reduceIte]; exact continuous_id
        · simpa only [hs, ↓reduceIte] using continuous_const
    exact isPreconnected_univ.image _ hcont.continuousOn
  · intro r
    refine ⟨_, ⟨(0 : I), mem_univ _, rfl⟩, _, ⟨(1 : I), mem_univ _, rfl⟩, fun h ↦ ?_⟩
    have h0 := congrFun h ∅
    simp only [ite_true] at h0
    exact zero_ne_one (α := ℝ) (by simpa using congrArg Subtype.val h0)

end TychonoffCubeTwoToCClosures

namespace CompactSupercontinuumStarClosures

/-- `CompactSupercontinuumStar.Space` has cardinality at most `2^𝔠`. -/
theorem mk_le_two_pow_continuum : #CompactSupercontinuumStar.Space ≤ 2 ^ 𝔠 := by
  have hinf : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 :=
    Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor 𝔠).le
  have hbase : #CompactSupercontinuumStar.Base ≤ 2 ^ 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    have h1 : #(WithDiscreteTopology (Set ℝ)) = 2 ^ 𝔠 := by
      have e : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
      rw [Cardinal.mk_congr e, Cardinal.mk_set, Cardinal.mk_real]
    have h2 : #(Set.Ico (0 : ℝ) 1) ≤ 𝔠 :=
      (Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real
    rw [h1]
    exact (mul_le_mul_right (h2.trans (Cardinal.cantor 𝔠).le) (2 ^ 𝔠)).trans_eq
      (Cardinal.mul_eq_self hinf)
  have h1 : #CompactSupercontinuumStar.Space = #CompactSupercontinuumStar.Base + 1 := by
    change #(Option CompactSupercontinuumStar.Base) = _
    rw [Cardinal.mk_option]
  rw [h1]
  have hle1 : (1 : Cardinal) ≤ 2 ^ 𝔠 := Cardinal.one_lt_aleph0.le.trans hinf
  exact (add_le_add hbase hle1).trans_eq (Cardinal.add_eq_self hinf)

private theorem radialPath_injective (r : WithDiscreteTopology (Set ℝ)) (u : Set.Ico (0 : ℝ) 1) :
    Injective (CompactSupercontinuumStar.radialPath r u) := by
  intro s₁ s₂ h
  by_cases h1 : (s₁ : ℝ) < 1 <;> by_cases h2 : (s₂ : ℝ) < 1
  · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, h1, h2, dite_true] at h
    have hval := congrArg (fun p : CompactSupercontinuumStar.Base ↦ (p.2 : ℝ))
      (Option.some_injective _ h)
    dsimp only at hval
    have hu : (u : ℝ) < 1 := u.property.2
    exact Subtype.ext (by nlinarith)
  · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, h1, h2, dite_true,
      dite_false] at h
    exact (OnePoint.coe_ne_infty _ h).elim
  · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, h1, h2, dite_true,
      dite_false] at h
    exact (OnePoint.coe_ne_infty _ h.symm).elim
  · exact Subtype.ext (le_antisymm (s₁.property.2.trans (not_lt.1 h2))
      (s₂.property.2.trans (not_lt.1 h1)))

/-- `CompactSupercontinuumStar.Space` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    CompactSupercontinuumStar.Space := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  cases z₁ with
  | none =>
    cases z₂ with
    | none => exact (hne rfl).elim
    | some p₂ =>
      exact ⟨(CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm,
        (radialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective⟩
  | some p₁ =>
    cases z₂ with
    | none =>
      exact ⟨CompactSupercontinuumStar.radialPath p₁.1 p₁.2, radialPath_injective p₁.1 p₁.2⟩
    | some p₂ =>
      by_cases hr : p₁.1 = p₂.1
      · rcases p₁ with ⟨r₁, u₁⟩
        rcases p₂ with ⟨r₂, u₂⟩
        dsimp only at hr
        subst hr
        have hune : (u₁ : ℝ) ≠ (u₂ : ℝ) := fun h ↦ hne (by congr 2; exact Subtype.ext h)
        let q : Path (OnePoint.some (r₁, u₁) : CompactSupercontinuumStar.Space)
            (OnePoint.some (r₁, u₂)) :=
          { toFun := fun s ↦ OnePoint.some (r₁,
              (⟨(1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ),
                ⟨by nlinarith [s.property.1, s.property.2, u₁.property.1, u₂.property.1],
                 by
                   by_cases hs1 : (s : ℝ) = 1
                   · rw [hs1]; linarith [u₂.property.2]
                   · have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
                     nlinarith [s.property.1, u₁.property.2, u₂.property.2]⟩⟩ :
                Set.Ico (0 : ℝ) 1))
            continuous_toFun := by
              refine OnePoint.continuous_coe.comp (continuous_const.prodMk ?_)
              refine Continuous.subtype_mk ?_ _
              fun_prop
            source' := by congr 2; exact Subtype.ext (by simp)
            target' := by congr 2; exact Subtype.ext (by simp) }
        refine ⟨q, fun s₁ s₂ h ↦ ?_⟩
        have hval := congrArg (fun p : CompactSupercontinuumStar.Base ↦ (p.2 : ℝ))
          (Option.some_injective _ h)
        dsimp only at hval
        have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((u₂ : ℝ) - (u₁ : ℝ)) = 0 := by linarith
        rcases mul_eq_zero.1 hdiff with h0 | h0
        · exact Subtype.ext (by linarith)
        · exact (hune (by linarith)).elim
      · refine exists_injective_path_trans
          (CompactSupercontinuumStar.radialPath p₁.1 p₁.2)
          (CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm
          (radialPath_injective p₁.1 p₁.2)
          ((radialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective) (fun s t h ↦ ?_)
        change CompactSupercontinuumStar.radialPath p₁.1 p₁.2 s =
          CompactSupercontinuumStar.radialPath p₂.1 p₂.2 (σ t) at h
        by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (σ t : ℝ) < 1
        · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht, dite_true] at h
          have hp := Option.some.inj h
          exact (hr (Prod.mk.inj hp).1).elim
        · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht, dite_true,
            dite_false] at h
          exact (OnePoint.coe_ne_infty _ h).elim
        · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht, dite_true,
            dite_false] at h
          exact (OnePoint.coe_ne_infty _ h.symm).elim
        · refine ⟨Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs)), ?_⟩
          have hσ1 : (1 : ℝ) - (t : ℝ) = 1 := le_antisymm (σ t).property.2 (not_lt.1 ht)
          exact Subtype.ext (by change (t : ℝ) = 0; linarith)

/-- Local injective path connectedness of `CompactSupercontinuumStar.Space` at a finite ray point.
-/
private theorem locallyInjectivelyPathConnected_some (p : CompactSupercontinuumStar.Base)
    (U : Set CompactSupercontinuumStar.Space) (hUo : IsOpen U)
    (hzU : (OnePoint.some p : CompactSupercontinuumStar.Space) ∈ U) :
    ∃ V, IsOpen V ∧ (OnePoint.some p : CompactSupercontinuumStar.Space) ∈ V ∧ V ⊆ U ∧
      InjectivelyPathConnectedSpace V := by
  classical
  rcases p with ⟨r, u⟩
  have hpre : IsOpen ((fun t : Set.Ico (0 : ℝ) 1 ↦
      (OnePoint.some (r, t) : CompactSupercontinuumStar.Space)) ⁻¹' U) :=
    hUo.preimage (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id))
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hpre u hzU
  let V : Set CompactSupercontinuumStar.Space :=
    (fun t : Set.Ico (0 : ℝ) 1 ↦ (OnePoint.some (r, t) : CompactSupercontinuumStar.Space)) ''
      Metric.ball u ε
  have hVo : IsOpen V := by
    have heq : V = ((↑) : CompactSupercontinuumStar.Base → CompactSupercontinuumStar.Space) ''
        (({r} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ Metric.ball u ε) := by
      ext w; simp only [mem_image, Metric.mem_ball, Subtype.exists, mem_Ico, mem_prod,
          mem_singleton_iff, Prod.exists, ↓existsAndEq, true_and, V]
    rw [heq]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _
      ((isOpen_discrete {r}).prod Metric.isOpen_ball)
  refine ⟨V, hVo, ⟨u, Metric.mem_ball_self hεpos, rfl⟩, ?_, ⟨fun ⟨z₁, hz₁⟩ ⟨z₂, hz₂⟩ hne ↦ ?_⟩⟩
  · rintro _ ⟨t, ht, rfl⟩; exact hball ht
  · obtain ⟨u₁, hu₁, rfl⟩ := hz₁
    obtain ⟨u₂, hu₂, rfl⟩ := hz₂
    have hune : (u₁ : ℝ) ≠ (u₂ : ℝ) := fun h ↦
      hne (Subtype.ext (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext h))))
    let q : Path (⟨OnePoint.some (r, u₁), ⟨u₁, hu₁, rfl⟩⟩ : V)
        ⟨OnePoint.some (r, u₂), ⟨u₂, hu₂, rfl⟩⟩ :=
      { toFun := fun s ↦ ⟨OnePoint.some (r, (⟨(1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ),
          ⟨by nlinarith [s.property.1, s.property.2, u₁.property.1, u₂.property.1],
           by
             by_cases hs1 : (s : ℝ) = 1
             · rw [hs1]; linarith [u₂.property.2]
             · have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
               nlinarith [s.property.1, u₁.property.2, u₂.property.2]⟩⟩ :
            Set.Ico (0 : ℝ) 1)),
          ⟨⟨(1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ),
            ⟨by nlinarith [s.property.1, s.property.2, u₁.property.1, u₂.property.1],
             by
               by_cases hs1 : (s : ℝ) = 1
               · rw [hs1]; linarith [u₂.property.2]
               · have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
                 nlinarith [s.property.1, u₁.property.2, u₂.property.2]⟩⟩, by
            have h1 : |(u₁ : ℝ) - (u : ℝ)| < ε := by
              simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hu₁
            have h2 : |(u₂ : ℝ) - (u : ℝ)| < ε := by
              simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hu₂
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            dsimp only
            have hEq : (1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ) - (u : ℝ) =
                (1 - (s : ℝ)) * ((u₁ : ℝ) - (u : ℝ)) + (s : ℝ) * ((u₂ : ℝ) - (u : ℝ)) := by
              ring
            rw [hEq, abs_lt]
            rw [abs_lt] at h1 h2
            exact ⟨convex_gt h1.1 h2.1 s.property.1 s.property.2,
              convex_lt h1.2 h2.2 s.property.1 s.property.2⟩, rfl⟩⟩
        continuous_toFun := by
          refine Continuous.subtype_mk (OnePoint.continuous_coe.comp
            (continuous_const.prodMk (Continuous.subtype_mk ?_ _))) _
          fun_prop
        source' := Subtype.ext (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp))))
        target' := Subtype.ext (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))) }
    refine ⟨q, fun s₁ s₂ h ↦ ?_⟩
    have hval := congrArg (fun p : CompactSupercontinuumStar.Base ↦ (p.2 : ℝ))
      (Option.some_injective _ (congrArg Subtype.val h))
    dsimp only at hval
    have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((u₂ : ℝ) - (u₁ : ℝ)) = 0 := by linarith
    rcases mul_eq_zero.1 hdiff with h0 | h0
    · exact Subtype.ext (by linarith)
    · exact (hune (by linarith)).elim

/-- `CompactSupercontinuumStar.Space` is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CompactSupercontinuumStar.Space := by
  classical
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  cases z with
  | some p => exact locallyInjectivelyPathConnected_some p U hUo hzU
  | none =>
    have hKcomp : IsCompact ((((↑) : CompactSupercontinuumStar.Base → _) ⁻¹' U)ᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hzU).1 hUo).2
    have hFfin : (Prod.fst '' ((((↑) : CompactSupercontinuumStar.Base → _) ⁻¹' U)ᶜ)).Finite :=
      (hKcomp.image continuous_fst).finite_of_discrete
    let F : Finset (WithDiscreteTopology (Set ℝ)) := hFfin.toFinset
    have hbound : ∀ r : WithDiscreteTopology (Set ℝ),
        ∃ c : ℝ, 0 < c ∧ c < 1 ∧
          ∀ u : Set.Ico (0 : ℝ) 1,
            (r, u) ∈ ((((↑) : CompactSupercontinuumStar.Base → _) ⁻¹' U)ᶜ) → u.val < c :=
      fun r ↦ CompactSupercontinuumStar.exists_upper_bound_on_spike hKcomp r
    choose c hc0 hc1 hcb using hbound
    let K' : Set CompactSupercontinuumStar.Base :=
      ⋃ r ∈ (F : Set (WithDiscreteTopology (Set ℝ))),
        ({r} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ {u : Set.Ico (0 : ℝ) 1 | (u : ℝ) ≤ c r}
    have hK'comp : IsCompact K' := by
      refine F.finite_toSet.isCompact_biUnion fun r _ ↦ isCompact_singleton.prod ?_
      have himg : Subtype.val '' {u : Set.Ico (0 : ℝ) 1 | (u : ℝ) ≤ c r} =
          Icc (0 : ℝ) (c r) := by
        ext t
        constructor
        · rintro ⟨u, hu, rfl⟩; exact ⟨u.property.1, hu⟩
        · rintro ⟨h0, hle⟩; exact ⟨⟨t, h0, hle.trans_lt (hc1 r)⟩, hle, rfl⟩
      rw [IsInducing.subtypeVal.isCompact_iff, himg]
      exact isCompact_Icc
    let V : Set CompactSupercontinuumStar.Space :=
      insert ∞ ((((↑) : CompactSupercontinuumStar.Base → _) '' K'ᶜ))
    have hVo : IsOpen V := by
      rw [OnePoint.isOpen_iff_of_mem (mem_insert ∞ _)]
      have hpre : (((↑) : CompactSupercontinuumStar.Base → _) ⁻¹' V) = K'ᶜ := by
        ext p
        simp only [mem_preimage, mem_insert_iff, coe_ne_infty, mem_image, mem_compl_iff,
            some_eq_iff, exists_eq_right, false_or, V]
      rw [hpre, compl_compl]
      exact ⟨hK'comp.isClosed, hK'comp⟩
    have hVU : V ⊆ U := by
      rintro z (rfl | ⟨⟨r, u⟩, hnotK', rfl⟩)
      · exact hzU
      · by_contra hnotU
        have hrF : r ∈ F := hFfin.mem_toFinset.2 ⟨(r, u), hnotU, rfl⟩
        exact hnotK' (mem_biUnion hrF ⟨rfl, (hcb r u hnotU).le⟩)
    have hradV : ∀ r u, (OnePoint.some (r, u) : CompactSupercontinuumStar.Space) ∈ V →
        ∀ s : I, CompactSupercontinuumStar.radialPath r u s ∈ V := by
      intro r u hru s
      by_cases hs : (s : ℝ) < 1
      · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, dite_true]
        refine Or.inr ⟨_, fun hmem ↦ ?_, rfl⟩
        obtain ⟨r', hr'F, rfl, hle⟩ := mem_iUnion₂.1 hmem
        have hle : (1 - (s : ℝ)) * (u : ℝ) + (s : ℝ) ≤ c r := by simpa only [
            mem_ofPred_eq] using hle
        have hgt : c r < (u : ℝ) := by
          rcases hru with h | ⟨p, hp, hp_eq⟩
          · exact (OnePoint.coe_ne_infty _ h).elim
          · have hp_eq' := Option.some_injective _ hp_eq
            subst hp_eq'
            by_contra hnot
            exact hp (mem_biUnion hr'F ⟨rfl, not_lt.1 hnot⟩)
        nlinarith [s.property.1, u.property.2]
      · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, dite_false]
        exact Or.inl rfl
    refine ⟨V, hVo, Or.inl rfl, hVU, ⟨fun ⟨z₁, hz₁⟩ ⟨z₂, hz₂⟩ hne ↦ ?_⟩⟩
    cases z₁ with
    | none =>
      cases z₂ with
      | none => exact (hne rfl).elim
      | some p₂ =>
        let q : Path (⟨∞, hz₁⟩ : V) ⟨OnePoint.some p₂, hz₂⟩ :=
          { toFun := fun s ↦ ⟨(CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm s,
              hradV p₂.1 p₂.2 hz₂ (σ s)⟩
            continuous_toFun := Continuous.subtype_mk
              (CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm.continuous _
            source' := Subtype.ext (by simp only [Path.source])
            target' := Subtype.ext (by simp only [Path.target, Prod.mk.eta]) }
        exact ⟨q, fun s₁ s₂ h ↦
          ((radialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective)
            (congrArg Subtype.val h)⟩
    | some p₁ =>
      cases z₂ with
      | none =>
        let q : Path (⟨OnePoint.some p₁, hz₁⟩ : V) ⟨∞, hz₂⟩ :=
          { toFun := fun s ↦ ⟨CompactSupercontinuumStar.radialPath p₁.1 p₁.2 s,
              hradV p₁.1 p₁.2 hz₁ s⟩
            continuous_toFun := Continuous.subtype_mk
              (CompactSupercontinuumStar.radialPath p₁.1 p₁.2).continuous _
            source' := Subtype.ext (by simp only [Path.source, Prod.mk.eta])
            target' := Subtype.ext (by simp only [Path.target]) }
        exact ⟨q, fun s₁ s₂ h ↦ radialPath_injective p₁.1 p₁.2 (congrArg Subtype.val h)⟩
      | some p₂ =>
        by_cases hr : p₁.1 = p₂.1
        · rcases p₁ with ⟨r₁, u₁⟩
          rcases p₂ with ⟨r₂, u₂⟩
          dsimp only at hr
          subst hr
          have hune : (u₁ : ℝ) ≠ (u₂ : ℝ) := fun h ↦
            hne (Subtype.ext (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext h))))
          let q : Path (⟨OnePoint.some (r₁, u₁), hz₁⟩ : V) ⟨OnePoint.some (r₁, u₂), hz₂⟩ :=
            { toFun := fun s ↦ ⟨OnePoint.some (r₁,
                (⟨(1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ),
                  ⟨by nlinarith [s.property.1, s.property.2, u₁.property.1, u₂.property.1],
                   by
                     by_cases hs1 : (s : ℝ) = 1
                     · rw [hs1]; linarith [u₂.property.2]
                     · have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
                       nlinarith [s.property.1, u₁.property.2, u₂.property.2]⟩⟩ :
                  Set.Ico (0 : ℝ) 1)), by
                refine Or.inr ⟨_, fun hmem ↦ ?_, rfl⟩
                obtain ⟨r', hr'F, rfl, hle⟩ := mem_iUnion₂.1 hmem
                have hgt1 : c r₁ < (u₁ : ℝ) := by
                  rcases hz₁ with h | ⟨p, hp, hpeq⟩
                  · exact (OnePoint.coe_ne_infty _ h).elim
                  · have hp' := Option.some_injective _ hpeq
                    subst hp'
                    by_contra hnot
                    exact hp (mem_biUnion hr'F ⟨rfl, not_lt.1 hnot⟩)
                have hgt2 : c r₁ < (u₂ : ℝ) := by
                  rcases hz₂ with h | ⟨p, hp, hpeq⟩
                  · exact (OnePoint.coe_ne_infty _ h).elim
                  · have hp' := Option.some_injective _ hpeq
                    subst hp'
                    by_contra hnot
                    exact hp (mem_biUnion hr'F ⟨rfl, not_lt.1 hnot⟩)
                have hle' : (1 - (s : ℝ)) * (u₁ : ℝ) + (s : ℝ) * (u₂ : ℝ) ≤ c r₁ := by
                  simpa only [mem_ofPred_eq] using hle
                exact (convex_gt hgt1 hgt2 s.property.1 s.property.2).not_ge hle'⟩
              continuous_toFun := by
                refine Continuous.subtype_mk (OnePoint.continuous_coe.comp
                  (continuous_const.prodMk (Continuous.subtype_mk ?_ _))) _
                fun_prop
              source' := Subtype.ext
                (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp))))
              target' := Subtype.ext
                (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))) }
          refine ⟨q, fun s₁ s₂ h ↦ ?_⟩
          have hval := congrArg (fun p : CompactSupercontinuumStar.Base ↦ (p.2 : ℝ))
            (Option.some_injective _ (congrArg Subtype.val h))
          dsimp only at hval
          have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((u₂ : ℝ) - (u₁ : ℝ)) = 0 := by linarith
          rcases mul_eq_zero.1 hdiff with h0 | h0
          · exact Subtype.ext (by linarith)
          · exact (hune (by linarith)).elim
        · let q₁ : Path (⟨OnePoint.some p₁, hz₁⟩ : V) ⟨∞, Or.inl rfl⟩ :=
            { toFun := fun s ↦ ⟨CompactSupercontinuumStar.radialPath p₁.1 p₁.2 s,
                hradV p₁.1 p₁.2 hz₁ s⟩
              continuous_toFun := Continuous.subtype_mk
                (CompactSupercontinuumStar.radialPath p₁.1 p₁.2).continuous _
              source' := Subtype.ext (by simp only [Path.source, Prod.mk.eta])
              target' := Subtype.ext (by simp only [Path.target]) }
          let q₂ : Path (⟨∞, Or.inl rfl⟩ : V) ⟨OnePoint.some p₂, hz₂⟩ :=
            { toFun := fun s ↦ ⟨(CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm s,
                hradV p₂.1 p₂.2 hz₂ (σ s)⟩
              continuous_toFun := Continuous.subtype_mk
                (CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm.continuous _
              source' := Subtype.ext (by simp only [Path.source])
              target' := Subtype.ext (by simp only [Path.target, Prod.mk.eta]) }
          refine exists_injective_path_trans q₁ q₂
            (fun s₁ s₂ h ↦ radialPath_injective p₁.1 p₁.2 (congrArg Subtype.val h))
            (fun s₁ s₂ h ↦ ((radialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective)
              (congrArg Subtype.val h)) (fun s t h ↦ ?_)
          have hval : CompactSupercontinuumStar.radialPath p₁.1 p₁.2 s =
              CompactSupercontinuumStar.radialPath p₂.1 p₂.2 (σ t) := congrArg Subtype.val h
          by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (σ t : ℝ) < 1
          · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht,
              dite_true] at hval
            have hp := Option.some.inj hval
            exact (hr (Prod.mk.inj hp).1).elim
          · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht, dite_true,
              dite_false] at hval
            exact (OnePoint.coe_ne_infty _ hval).elim
          · simp only [CompactSupercontinuumStar.radialPath, Path.coe_mk_mk, hs, ht, dite_true,
              dite_false] at hval
            exact (OnePoint.coe_ne_infty _ hval.symm).elim
          · refine ⟨Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs)), ?_⟩
            have hσ1 : (1 : ℝ) - (t : ℝ) = 1 := le_antisymm (σ t).property.2 (not_lt.1 ht)
            exact Subtype.ext (by change (t : ℝ) = 0; linarith)

/-- `CompactSupercontinuumStar.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CompactSupercontinuumStar.Space := by
  let F : WithDiscreteTopology (Set ℝ) → Set CompactSupercontinuumStar.Space := fun r ↦
    (fun u : Set.Ico (0 : ℝ) 1 ↦ (OnePoint.some (r, u) : CompactSupercontinuumStar.Space)) '' univ
  have hunc : ¬Countable (WithDiscreteTopology (Set ℝ)) := fun hc ↦ by
    have e : Set ℝ ≃ WithDiscreteTopology (Set ℝ) := (WithTopology.equiv (Set ℝ) ⊥).symm
    have : Countable (Set ℝ) := e.countable_iff.2 hc
    exact batch2_not_countable_set_real this
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hunc F ?_ ?_ ?_
  · intro r₁ r₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro z ⟨u₁, -, rfl⟩ ⟨u₂, -, h⟩
    exact hne (congrArg Prod.fst (Option.some_injective _ h)).symm
  · intro r
    have hIco : IsPreconnected (univ : Set (Set.Ico (0 : ℝ) 1)) := by
      have : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
        isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ico
      exact isPreconnected_univ
    exact hIco.image _
      (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)).continuousOn
  · intro r
    let u₁ : Set.Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
    let u₂ : Set.Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    refine ⟨OnePoint.some (r, u₁), ⟨u₁, mem_univ _, rfl⟩,
      OnePoint.some (r, u₂), ⟨u₂, mem_univ _, rfl⟩, fun h ↦ ?_⟩
    have hval := congrArg (fun p : CompactSupercontinuumStar.Base ↦ (p.2 : ℝ))
      (Option.some_injective _ h)
    norm_num [u₁, u₂] at hval

end CompactSupercontinuumStarClosures

/-! ### Shared Stone–Čech half-line helpers for `BetaHalfLineHighWeightRemainder` and
`BetaHalfLineIdentifiedPair` -/

namespace BetaHalfLineHelpers

/-- Continuous sine-bump function `t ↦ max 0 (sin (π t))` clipped to `[0, 1]` on `[0, ∞)`. -/
def sinBump (t : Set.Ici (0 : ℝ)) : I :=
  Set.projIcc (0 : ℝ) 1 zero_le_one (Real.sin (Real.pi * (t : ℝ)))

theorem continuous_sinBump : Continuous sinBump :=
  continuous_projIcc.comp (Real.continuous_sin.comp (continuous_const.mul continuous_subtypeVal))

/-- Selective bump equal to `sinBump t` on intervals `[2n, 2n + 1]` with `n ∈ S`, and `0`
elsewhere. -/
def selBump (S : Set ℕ) (t : Set.Ici (0 : ℝ)) : I := by
  classical
  exact if Nat.floor ((t : ℝ) / 2) ∈ S then sinBump t else 0

theorem selBump_eq_ite (S : Set ℕ) (t : Set.Ici (0 : ℝ)) [Decidable (Nat.floor ((t : ℝ) / 2) ∈ S)] :
    selBump S t = if Nat.floor ((t : ℝ) / 2) ∈ S then sinBump t else 0 := by
  classical
  simp only [selBump]
  split_ifs <;> rfl

theorem continuous_selBump (S : Set ℕ) : Continuous (selBump S) := by
  classical
  rw [continuous_iff_continuousAt]
  intro t
  have ht0 : 0 ≤ (t : ℝ) := t.property
  let n : ℕ := Nat.floor ((t : ℝ) / 2)
  by_cases hodd : (2 * (n : ℝ) + 1) < (t : ℝ)
  · have hopen : IsOpen {s : Set.Ici (0 : ℝ) | (2 * (n : ℝ) + 1) < (s : ℝ) ∧
        (s : ℝ) < 2 * ((n : ℝ) + 1)} :=
      (isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const)
    have ht_lt : (t : ℝ) < 2 * ((n : ℝ) + 1) := by
      have := Nat.lt_floor_add_one ((t : ℝ) / 2)
      dsimp only [n]
      linarith
    have hev : selBump S =ᶠ[𝓝 t] fun _ ↦ (0 : I) := by
      filter_upwards [hopen.mem_nhds ⟨hodd, ht_lt⟩] with s hs
      rw [selBump_eq_ite]
      split_ifs
      · apply Subtype.ext
        change (Set.projIcc (0 : ℝ) 1 zero_le_one (Real.sin (Real.pi * (s : ℝ))) : ℝ) = 0
        rw [Set.projIcc_of_le_left zero_le_one]
        have h1 : Real.sin (Real.pi * (s : ℝ)) = Real.sin (Real.pi * ((s : ℝ) - 2 * (n : ℝ))) := by
          have : Real.pi * (s : ℝ) = Real.pi * ((s : ℝ) - 2 * (n : ℝ)) +
              (n : ℤ) * (2 * Real.pi) := by
            push_cast; ring
          rw [this, Real.sin_add_int_mul_two_pi]
        rw [h1]
        have harg1 : 0 ≤ Real.pi * ((s : ℝ) - 2 * (n : ℝ)) - Real.pi := by
          nlinarith [Real.pi_pos, hs.1]
        have harg2 : Real.pi * ((s : ℝ) - 2 * (n : ℝ)) - Real.pi ≤ Real.pi := by
          nlinarith [Real.pi_pos, hs.2]
        have hneg := Real.sin_nonneg_of_nonneg_of_le_pi harg1 harg2
        rw [Real.sin_sub_pi] at hneg
        linarith
      · rfl
    exact continuousAt_const.congr hev.symm
  · by_cases hmid : (2 * (n : ℝ)) < (t : ℝ) ∧ (t : ℝ) < (2 * (n : ℝ) + 1)
    · have hopen : IsOpen {s : Set.Ici (0 : ℝ) | (2 * (n : ℝ)) < (s : ℝ) ∧
          (s : ℝ) < (2 * (n : ℝ) + 1)} :=
        (isOpen_lt continuous_const continuous_subtypeVal).inter
          (isOpen_lt continuous_subtypeVal continuous_const)
      have hev : selBump S =ᶠ[𝓝 t] fun s ↦ if n ∈ S then sinBump s else 0 := by
        filter_upwards [hopen.mem_nhds hmid] with s hs
        have hfl : Nat.floor ((s : ℝ) / 2) = n := by
          rw [Nat.floor_eq_iff (by linarith [s.property])]
          exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
        rw [selBump_eq_ite, hfl]
      refine ContinuousAt.congr ?_ hev.symm
      by_cases hn : n ∈ S
      · simp only [hn, ite_true]; exact continuous_sinBump.continuousAt
      · simp only [hn, ite_false]; exact continuousAt_const
    · have hsin0 : sinBump t = 0 := by
        have hteq : (t : ℝ) = 2 * (n : ℝ) ∨ (t : ℝ) = 2 * (n : ℝ) + 1 := by
          have hge : (n : ℝ) ≤ (t : ℝ) / 2 := Nat.floor_le (by linarith)
          have hle : (t : ℝ) ≤ 2 * (n : ℝ) + 1 := not_lt.1 hodd
          by_cases h1 : 2 * (n : ℝ) < (t : ℝ)
          · right
            by_contra hne
            exact hmid ⟨h1, lt_of_le_of_ne hle hne⟩
          · left; linarith
        apply Subtype.ext
        change (Set.projIcc (0 : ℝ) 1 zero_le_one (Real.sin (Real.pi * (t : ℝ))) : ℝ) = 0
        rcases hteq with h1 | h1
        · rw [h1, show Real.pi * (2 * (n : ℝ)) = ((2 * n : ℕ) : ℝ) * Real.pi by push_cast; ring,
            Real.sin_nat_mul_pi, Set.projIcc_left]
        · rw [h1, show Real.pi * (2 * (n : ℝ) + 1) = ((2 * n + 1 : ℕ) : ℝ) * Real.pi by
              push_cast; ring,
            Real.sin_nat_mul_pi, Set.projIcc_left]
      rw [ContinuousAt]
      have hval0 : selBump S t = 0 := by
        rw [selBump_eq_ite]; split_ifs <;> [exact hsin0; rfl]
      rw [hval0, Metric.tendsto_nhds]
      intro ε hε
      have hcont := Metric.tendsto_nhds.1 (continuous_sinBump.continuousAt (x := t)) ε hε
      rw [hsin0] at hcont
      filter_upwards [hcont] with s hs
      rw [selBump_eq_ite]
      split_ifs
      · exact hs
      · simpa only [dist_self, gt_iff_lt] using hε

/-- Point `2n + 1/2` in `[0, ∞)`. -/
def halfPt (n : ℕ) : Set.Ici (0 : ℝ) := ⟨2 * (n : ℝ) + 1 / 2, by change (0 : ℝ) ≤ _; positivity⟩

theorem sinBump_half (n : ℕ) : sinBump (halfPt n) = 1 := by
  apply Subtype.ext
  change (Set.projIcc (0 : ℝ) 1 zero_le_one
    (Real.sin (Real.pi * (2 * (n : ℝ) + 1 / 2))) : ℝ) = 1
  have h : Real.pi * (2 * (n : ℝ) + 1 / 2) = Real.pi / 2 + (n : ℤ) * (2 * Real.pi) := by
    push_cast; ring
  rw [h, Real.sin_add_int_mul_two_pi, Real.sin_pi_div_two, Set.projIcc_right]

theorem selBump_half (S : Set ℕ) (n : ℕ) [Decidable (n ∈ S)] :
    selBump S (halfPt n) = if n ∈ S then 1 else 0 := by
  classical
  have hfl : Nat.floor ((2 * (n : ℝ) + 1 / 2) / 2) = n := by
    rw [Nat.floor_eq_iff (by positivity)]
    constructor <;> linarith
  rw [selBump_eq_ite]
  change (if Nat.floor ((2 * (n : ℝ) + 1 / 2) / 2) ∈ S then sinBump (halfPt n) else 0) = _
  rw [hfl, sinBump_half]
  split_ifs <;> rfl

theorem selBump_add_compl (S : Set ℕ) (t : Set.Ici (0 : ℝ)) :
    (selBump S t : ℝ) + (selBump Sᶜ t : ℝ) = (sinBump t : ℝ) := by
  classical
  rw [selBump_eq_ite, selBump_eq_ite]
  by_cases h : Nat.floor ((t : ℝ) / 2) ∈ S
  · have hc : Nat.floor ((t : ℝ) / 2) ∉ Sᶜ := fun h' ↦ h' h
    simp only [h, ↓reduceIte, hc, Icc.coe_zero, add_zero]
  · have hc : Nat.floor ((t : ℝ) / 2) ∈ Sᶜ := h
    simp only [h, ↓reduceIte, Icc.coe_zero, hc, zero_add]

theorem selBump_mul_compl (S : Set ℕ) (t : Set.Ici (0 : ℝ)) :
    (selBump S t : ℝ) * (selBump Sᶜ t : ℝ) = 0 := by
  classical
  rw [selBump_eq_ite, selBump_eq_ite]
  by_cases h : Nat.floor ((t : ℝ) / 2) ∈ S
  · have hc : Nat.floor ((t : ℝ) / 2) ∉ Sᶜ := fun h' ↦ h' h
    simp only [h, ↓reduceIte, hc, Icc.coe_zero, mul_zero]
  · have hc : Nat.floor ((t : ℝ) / 2) ∈ Sᶜ := h
    simp only [h, ↓reduceIte, Icc.coe_zero, hc, zero_mul]

/-- Splitting an infinite set of naturals into two disjoint infinite sets. -/
theorem exists_infinite_split {A : Set ℕ} (hA : A.Infinite) :
    ∃ A₁ A₂ : Set ℕ, A₁ ⊆ A ∧ A₂ ⊆ A ∧ Disjoint A₁ A₂ ∧ A₁.Infinite ∧ A₂.Infinite := by
  let e := Nat.nth (· ∈ A)
  have he_mem : ∀ k, e k ∈ A := fun k ↦ Nat.nth_mem_of_infinite hA k
  have he_inj : Injective e := Nat.nth_injective hA
  refine ⟨e '' {k | Even k}, e '' {k | Odd k}, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨k, -, rfl⟩; exact he_mem k
  · rintro _ ⟨k, -, rfl⟩; exact he_mem k
  · rw [Set.disjoint_left]
    rintro _ ⟨k₁, hk₁, rfl⟩ ⟨k₂, hk₂, h⟩
    have := he_inj h.symm
    subst this
    exact (Nat.not_even_iff_odd.2 hk₂) hk₁
  · have heven : ({k : ℕ | Even k}).Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 2 * n)
        (fun a b h ↦ by dsimp only at h; omega) (fun n ↦ ⟨n, by omega⟩)
    exact heven.image he_inj.injOn
  · have hodd : ({k : ℕ | Odd k}).Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 2 * n + 1)
        (fun a b h ↦ by dsimp only at h; omega) (fun n ↦ ⟨n, by omega⟩)
    exact hodd.image he_inj.injOn

/-- A free ultrafilter on `ℕ` extending an infinite set `A`. -/
def freeUltrafilterOfInfinite {A : Set ℕ} (hA : A.Infinite) : Ultrafilter ℕ :=
  @Ultrafilter.of ℕ (cofinite ⊓ 𝓟 A) hA.cofinite_inf_principal_neBot

theorem mem_freeUltrafilterOfInfinite {A : Set ℕ} (hA : A.Infinite) :
    A ∈ freeUltrafilterOfInfinite hA :=
  @Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 A) hA.cofinite_inf_principal_neBot
    _ (mem_inf_of_right (mem_principal_self A))

theorem freeUltrafilterOfInfinite_le_cofinite {A : Set ℕ} (hA : A.Infinite) :
    (freeUltrafilterOfInfinite hA : Filter ℕ) ≤ cofinite :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 A) hA.cofinite_inf_principal_neBot).trans inf_le_left

/-- Stone–Čech remainder local-connectedness obstruction via `selBump`. -/
theorem not_locallyConnected_stoneCech_remainder_at
    {X : Type*} [TopologicalSpace X]
    (π : X → Set.Ici (0 : ℝ)) (hπ : Continuous π)
    (sec : Set.Ici (0 : ℝ) → X) (hπsec : ∀ t, π (sec t) = t)
    (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ cofinite)
    (z₀ : StoneCech X)
    (hz₀_tend : Tendsto (fun n : ℕ ↦ stoneCechUnit (sec (halfPt n))) (u : Filter ℕ) (𝓝 z₀))
    (hrem : ∀ (v : Ultrafilter ℕ), (v : Filter ℕ) ≤ cofinite →
      ∀ z : StoneCech X,
        Tendsto (fun n : ℕ ↦ stoneCechUnit (sec (halfPt n))) (v : Filter ℕ) (𝓝 z) →
        z ∈ (range (stoneCechUnit : X → StoneCech X))ᶜ)
    (W : Set (StoneCech X)) (hWo : IsOpen W) (hz₀W : z₀ ∈ W)
    (hCconn : IsPreconnected (W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ))
    (hWsub : ∀ z ∈ W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ,
      (1 / 2 : ℝ) < (stoneCechExtend (β := I) (continuous_sinBump.comp hπ) z : ℝ)) : False := by
  classical
  let Φ : StoneCech X → I := stoneCechExtend (continuous_sinBump.comp hπ)
  have hΦc : Continuous Φ := continuous_stoneCechExtend (continuous_sinBump.comp hπ)
  let Ψ : Set ℕ → StoneCech X → I := fun S ↦ stoneCechExtend ((continuous_selBump S).comp hπ)
  have hΨc : ∀ S, Continuous (Ψ S) := fun S ↦
    continuous_stoneCechExtend ((continuous_selBump S).comp hπ)
  have hadd : ∀ S z, (Ψ S z : ℝ) + (Ψ Sᶜ z : ℝ) = (Φ z : ℝ) := fun S z ↦ by
    have hfun : (fun w : StoneCech X ↦ (Ψ S w : ℝ) + (Ψ Sᶜ w : ℝ)) =
        (fun w : StoneCech X ↦ (Φ w : ℝ)) := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_subtypeVal.comp (hΨc S)).add (continuous_subtypeVal.comp (hΨc Sᶜ)))
        (continuous_subtypeVal.comp hΦc) ?_
      funext x
      simp only [comp_apply, Ψ, Φ, stoneCechExtend_stoneCechUnit]
      exact selBump_add_compl S (π x)
    exact congrFun hfun z
  have hmul : ∀ S z, (Ψ S z : ℝ) * (Ψ Sᶜ z : ℝ) = 0 := fun S z ↦ by
    have hfun : (fun w : StoneCech X ↦ (Ψ S w : ℝ) * (Ψ Sᶜ w : ℝ)) = fun _ ↦ (0 : ℝ) := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_subtypeVal.comp (hΨc S)).mul (continuous_subtypeVal.comp (hΨc Sᶜ)))
        continuous_const ?_
      funext x
      simp only [comp_apply, Ψ, stoneCechExtend_stoneCechUnit]
      exact selBump_mul_compl S (π x)
    exact congrFun hfun z
  have hval_lim : ∀ (S : Set ℕ) (v : Ultrafilter ℕ) (z : StoneCech X),
      Tendsto (fun n : ℕ ↦ stoneCechUnit (sec (halfPt n))) (v : Filter ℕ) (𝓝 z) →
      (S ∈ v → Ψ S z = 1) ∧ (S ∉ v → Ψ S z = 0) := by
    intro S v z hzt
    have hcomp := ((hΨc S).tendsto z).comp hzt
    constructor
    · intro hSv
      have hev : (fun n : ℕ ↦ Ψ S (stoneCechUnit (sec (halfPt n)))) =ᶠ[v] fun _ ↦ (1 : I) := by
        filter_upwards [hSv] with n hn
        simp only [Ψ, stoneCechExtend_stoneCechUnit, comp_apply, hπsec, selBump_half, hn, ite_true]
      exact tendsto_nhds_unique (hcomp.congr' hev) tendsto_const_nhds
    · intro hSv
      have hSc : Sᶜ ∈ v := Ultrafilter.compl_mem_iff_notMem.2 hSv
      have hev : (fun n : ℕ ↦ Ψ S (stoneCechUnit (sec (halfPt n)))) =ᶠ[v] fun _ ↦ (0 : I) := by
        filter_upwards [hSc] with n hn
        have hnot : n ∉ S := hn
        simp only [Ψ, stoneCechExtend_stoneCechUnit, comp_apply, hπsec, selBump_half, hnot,
          ite_false]
      exact tendsto_nhds_unique (hcomp.congr' hev) tendsto_const_nhds
  obtain ⟨K, hKnhds, hKcl, hKW⟩ := exists_mem_nhds_isClosed_subset (hWo.mem_nhds hz₀W)
  have hAu : {n : ℕ | stoneCechUnit (sec (halfPt n)) ∈ K} ∈ u := hz₀_tend hKnhds
  have hAinf :
      {n : ℕ | stoneCechUnit (sec (halfPt n)) ∈ K}.Infinite := by
    intro hfin
    have hc : ({n : ℕ | stoneCechUnit (sec (halfPt n)) ∈ K})ᶜ ∈ u :=
      hu (mem_cofinite.2 (by simpa only [compl_compl] using hfin))
    exact (Ultrafilter.compl_mem_iff_notMem.1 hc) hAu
  obtain ⟨A₁, A₂, hA₁sub, hA₂sub, hdisj, hA₁inf, hA₂inf⟩ := exists_infinite_split hAinf
  have hex : ∃ S : Set ℕ,
      S ⊆ {n : ℕ | stoneCechUnit (sec (halfPt n)) ∈ K} ∧ S.Infinite ∧ S ∉ u := by
    by_cases h1 : A₁ ∈ u
    · refine ⟨A₂, hA₂sub, hA₂inf, fun h2 ↦ ?_⟩
      obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 h2)
      exact hdisj.le_bot ⟨hn1, hn2⟩
    · exact ⟨A₁, hA₁sub, hA₁inf, h1⟩
  obtain ⟨S, hSsub, hSinf, hSnotu⟩ := hex
  let v : Ultrafilter ℕ := freeUltrafilterOfInfinite hSinf
  have hv_cof : (v : Filter ℕ) ≤ cofinite := freeUltrafilterOfInfinite_le_cofinite hSinf
  have hSv : S ∈ v := mem_freeUltrafilterOfInfinite hSinf
  obtain ⟨z₁, -, hz₁_tend⟩ := isCompact_univ.ultrafilter_le_nhds
    (v.map (fun n : ℕ ↦ stoneCechUnit (sec (halfPt n)))) (by simp)
  have hz₁_tend' :
      Tendsto (fun n : ℕ ↦ stoneCechUnit (sec (halfPt n))) (v : Filter ℕ) (𝓝 z₁) :=
    hz₁_tend
  have hz₁K : z₁ ∈ K := hKcl.mem_of_tendsto hz₁_tend' (Filter.mem_of_superset hSv hSsub)
  have hz₁C : z₁ ∈ W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ :=
    ⟨hKW hz₁K, hrem v hv_cof z₁ hz₁_tend'⟩
  have hz₀C : z₀ ∈ W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ :=
    ⟨hz₀W, hrem u hu z₀ hz₀_tend⟩
  let U₁ : Set (StoneCech X) := {z | (0 : ℝ) < (Ψ S z : ℝ)}
  let U₂ : Set (StoneCech X) := {z | (0 : ℝ) < (Ψ Sᶜ z : ℝ)}
  have hU₁o : IsOpen U₁ := isOpen_lt continuous_const (continuous_subtypeVal.comp (hΨc S))
  have hU₂o : IsOpen U₂ := isOpen_lt continuous_const (continuous_subtypeVal.comp (hΨc Sᶜ))
  have hcov : W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ ⊆ U₁ ∪ U₂ := fun z hz ↦ by
    have hpos : 0 < (Φ z : ℝ) := lt_trans (by norm_num) (hWsub z hz)
    have hs := hadd S z
    by_cases h1 : 0 < (Ψ S z : ℝ)
    · exact Or.inl h1
    · refine Or.inr ?_
      have h0 : (Ψ S z : ℝ) = 0 := le_antisymm (not_lt.1 h1) (Ψ S z).property.1
      change (0 : ℝ) < (Ψ Sᶜ z : ℝ)
      linarith
  have hU₁ne : ((W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ) ∩ U₁).Nonempty := by
    refine ⟨z₁, hz₁C, ?_⟩
    have h1 := (hval_lim S v z₁ hz₁_tend').1 hSv
    change (0 : ℝ) < (Ψ S z₁ : ℝ)
    rw [h1]; norm_num
  have hU₂ne : ((W ∩ (range (stoneCechUnit : X → StoneCech X))ᶜ) ∩ U₂).Nonempty := by
    refine ⟨z₀, hz₀C, ?_⟩
    have hScu : Sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.2 hSnotu
    have h1 := (hval_lim Sᶜ u z₀ hz₀_tend).1 hScu
    change (0 : ℝ) < (Ψ Sᶜ z₀ : ℝ)
    rw [h1]; norm_num
  obtain ⟨z, -, hz1, hz2⟩ := hCconn U₁ U₂ hU₁o hU₂o hcov hU₁ne hU₂ne
  exact (mul_pos hz1 hz2).ne' (hmul S z)

end BetaHalfLineHelpers

namespace BetaHalfLineHighWeightRemainderClosures

/-- `BetaHalfLineHighWeightRemainder.Space` has cardinality strictly greater than `2^𝔠`. -/
theorem not_mk_le_two_pow_continuum :
    ¬(#BetaHalfLineHighWeightRemainder.Space ≤ 2 ^ 𝔠) := by
  intro hle
  let proj : StoneCech BetaHalfLineHighWeightRemainder.HalfProd → TychonoffCubeTwoToC.Space :=
    stoneCechExtend continuous_snd
  have hsurj : Surjective (fun z : BetaHalfLineHighWeightRemainder.Space ↦ proj z.val) := by
    intro f
    let u : Ultrafilter ℕ := Ultrafilter.of cofinite
    have hu : (u : Filter ℕ) ≤ cofinite := Ultrafilter.of_le cofinite
    let seq : ℕ → StoneCech BetaHalfLineHighWeightRemainder.HalfProd :=
      fun n ↦ stoneCechUnit ((⟨(n : ℝ), Nat.cast_nonneg n⟩, f) :
        BetaHalfLineHighWeightRemainder.HalfProd)
    obtain ⟨z, -, hzt⟩ := isCompact_univ.ultrafilter_le_nhds (u.map seq) (by simp)
    have hzt' : Tendsto seq (u : Filter ℕ) (𝓝 z) := hzt
    have hzrem : z ∈ (range (stoneCechUnit : BetaHalfLineHighWeightRemainder.HalfProd → _))ᶜ := by
      rw [BetaHalfLineHighWeightRemainder.compl_range_eq_iInter_tailHull, mem_iInter]
      intro m
      refine isClosed_closure.mem_of_tendsto hzt' ?_
      have hm : {n : ℕ | m ≤ n} ∈ u :=
        hu (mem_cofinite.2 ((finite_lt_nat m).subset fun n hn ↦ by simpa using hn))
      filter_upwards [hm] with n hn
      exact subset_closure ⟨(⟨(n : ℝ), Nat.cast_nonneg n⟩, f),
        show (m : ℝ) ≤ (n : ℝ) from Nat.cast_le.2 hn, rfl⟩
    refine ⟨⟨z, hzrem⟩, ?_⟩
    have hcomp : Tendsto (proj ∘ seq) (u : Filter ℕ) (𝓝 (proj z)) :=
      ((continuous_stoneCechExtend continuous_snd).tendsto z).comp hzt'
    have hconst : proj ∘ seq = fun _ ↦ f := by
      funext n
      simp only [Nonneg.mk_natCast, comp_apply, stoneCechExtend_stoneCechUnit, proj, seq]
    rw [hconst] at hcomp
    exact tendsto_nhds_unique hcomp tendsto_const_nhds
  exact TychonoffCubeTwoToCClosures.not_mk_le_two_pow_continuum
    ((Cardinal.mk_le_of_surjective hsurj).trans hle)

/-- `BetaHalfLineHighWeightRemainder.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet BetaHalfLineHighWeightRemainder.Space := by
  let proj : StoneCech BetaHalfLineHighWeightRemainder.HalfProd → TychonoffCubeTwoToC.Space :=
    stoneCechExtend continuous_snd
  have hprojc : Continuous proj := continuous_stoneCechExtend continuous_snd
  let emb (f : TychonoffCubeTwoToC.Space) :
      StoneCech (Set.Ici (0 : ℝ)) → StoneCech BetaHalfLineHighWeightRemainder.HalfProd :=
    stoneCechExtend (continuous_stoneCechUnit.comp
      (continuous_id.prodMk (continuous_const (y := f))))
  have hemb_cont : ∀ f, Continuous (emb f) := fun f ↦
    continuous_stoneCechExtend
      (continuous_stoneCechUnit.comp (continuous_id.prodMk (continuous_const (y := f))))
  have hproj_emb : ∀ f z, proj (emb f z) = f := fun f z ↦ by
    have hfun : proj ∘ emb f = fun _ ↦ f := by
      refine denseRange_stoneCechUnit.equalizer (hprojc.comp (hemb_cont f)) continuous_const ?_
      funext t
      simp only [id_eq, comp_apply, stoneCechExtend_stoneCechUnit, proj, emb]
    exact congrFun hfun z
  let back : StoneCech BetaHalfLineHighWeightRemainder.HalfProd → StoneCech (Set.Ici (0 : ℝ)) :=
    stoneCechExtend (continuous_stoneCechUnit.comp continuous_fst)
  have hback_emb : ∀ f z, back (emb f z) = z := fun f z ↦ by
    have hfun : back ∘ emb f = id := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_stoneCechExtend (continuous_stoneCechUnit.comp continuous_fst)).comp
          (hemb_cont f)) continuous_id ?_
      funext t
      simp only [id_eq, comp_apply, stoneCechExtend_stoneCechUnit, back, emb]
    exact congrFun hfun z
  have hemb_rem : ∀ f (z : BetaHalfLineRemainder.Space),
      emb f z.val ∈ (range (stoneCechUnit : BetaHalfLineHighWeightRemainder.HalfProd → _))ᶜ := by
    intro f z ⟨p, hp⟩
    have h1 := congrArg back hp
    rw [hback_emb] at h1
    simp only [back, stoneCechExtend_stoneCechUnit, comp_apply] at h1
    exact z.property ⟨p.1, h1⟩
  let F : TychonoffCubeTwoToC.Space → Set BetaHalfLineHighWeightRemainder.Space := fun f ↦
    (fun z : BetaHalfLineRemainder.Space ↦ (⟨emb f z.val, hemb_rem f z⟩ :
      BetaHalfLineHighWeightRemainder.Space)) '' univ
  have hunc : ¬Countable TychonoffCubeTwoToC.Space := fun _ ↦
    TychonoffCubeTwoToCClosures.not_mk_le_two_pow_continuum
      (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor 𝔠).le))
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hunc F ?_ ?_ ?_
  · intro f₁ f₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro w ⟨z₁, -, rfl⟩ ⟨z₂, -, h⟩
    have h1 := congrArg (fun x : BetaHalfLineHighWeightRemainder.Space ↦ proj x.val) h
    simp only [hproj_emb] at h1
    exact hne h1.symm
  · intro f
    have : PreconnectedSpace BetaHalfLineRemainder.Space := BetaHalfLineRemainder.preconnectedSpace
    exact isPreconnected_univ.image _
      (Continuous.subtype_mk ((hemb_cont f).comp continuous_subtypeVal) _).continuousOn
  · intro f
    have : Nontrivial BetaHalfLineRemainder.Space := BetaHalfLineRemainder.nontrivial
    obtain ⟨z₁, z₂, hne⟩ := exists_pair_ne BetaHalfLineRemainder.Space
    refine ⟨⟨emb f z₁.val, hemb_rem f z₁⟩, ⟨z₁, mem_univ _, rfl⟩,
      ⟨emb f z₂.val, hemb_rem f z₂⟩, ⟨z₂, mem_univ _, rfl⟩, fun h ↦ ?_⟩
    have h1 := congrArg (fun x : BetaHalfLineHighWeightRemainder.Space ↦ back x.val) h
    simp only [hback_emb] at h1
    exact hne (Subtype.ext h1)

/-- `BetaHalfLineHighWeightRemainder.Space` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace BetaHalfLineHighWeightRemainder.Space := by
  intro hloc
  let f₀ : TychonoffCubeTwoToC.Space := fun _ ↦ 0
  let sec : Set.Ici (0 : ℝ) → BetaHalfLineHighWeightRemainder.HalfProd := fun t ↦ (t, f₀)
  let u : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hu : (u : Filter ℕ) ≤ cofinite := Ultrafilter.of_le cofinite
  let seq : ℕ → StoneCech BetaHalfLineHighWeightRemainder.HalfProd :=
    fun n ↦ stoneCechUnit (sec (BetaHalfLineHelpers.halfPt n))
  obtain ⟨z₀, -, hz₀_tend⟩ := isCompact_univ.ultrafilter_le_nhds (u.map seq) (by simp)
  have hz₀_tend' : Tendsto seq (u : Filter ℕ) (𝓝 z₀) := hz₀_tend
  have hrem : ∀ (v : Ultrafilter ℕ), (v : Filter ℕ) ≤ cofinite →
      ∀ z : StoneCech BetaHalfLineHighWeightRemainder.HalfProd,
        Tendsto seq (v : Filter ℕ) (𝓝 z) →
        z ∈ (range (stoneCechUnit : BetaHalfLineHighWeightRemainder.HalfProd → _))ᶜ := by
    intro v hv z hzt
    rw [BetaHalfLineHighWeightRemainder.compl_range_eq_iInter_tailHull, mem_iInter]
    intro m
    refine isClosed_closure.mem_of_tendsto hzt ?_
    have hm : {n : ℕ | m ≤ n} ∈ v :=
      hv (mem_cofinite.2 ((finite_lt_nat m).subset fun n hn ↦ by simpa using hn))
    filter_upwards [hm] with n hn
    refine subset_closure ⟨sec (BetaHalfLineHelpers.halfPt n), ?_, rfl⟩
    change (m : ℝ) ≤ 2 * (n : ℝ) + 1 / 2
    have : (m : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
    linarith
  have hz₀_rem : z₀ ∈ (range (stoneCechUnit : BetaHalfLineHighWeightRemainder.HalfProd → _))ᶜ :=
    hrem u hu z₀ hz₀_tend'
  let Φ : StoneCech BetaHalfLineHighWeightRemainder.HalfProd → I :=
    stoneCechExtend (BetaHalfLineHelpers.continuous_sinBump.comp continuous_fst)
  have hΦc : Continuous Φ :=
    continuous_stoneCechExtend (BetaHalfLineHelpers.continuous_sinBump.comp continuous_fst)
  have hΦz₀ : Φ z₀ = 1 := by
    have hcomp : Tendsto (Φ ∘ seq) (u : Filter ℕ) (𝓝 (Φ z₀)) := (hΦc.tendsto z₀).comp hz₀_tend'
    have hconst : Φ ∘ seq = fun _ ↦ (1 : I) := by
      funext n
      simp only [comp_apply, Φ, seq, sec, stoneCechExtend_stoneCechUnit]
      exact BetaHalfLineHelpers.sinBump_half n
    rw [hconst] at hcomp
    exact tendsto_nhds_unique hcomp tendsto_const_nhds
  let U : Set BetaHalfLineHighWeightRemainder.Space := {z | (1 / 2 : ℝ) < (Φ z.val : ℝ)}
  have hUo : IsOpen U :=
    isOpen_lt continuous_const (continuous_subtypeVal.comp (hΦc.comp continuous_subtypeVal))
  have hz₀U : (⟨z₀, hz₀_rem⟩ : BetaHalfLineHighWeightRemainder.Space) ∈ U := by
    change (1 / 2 : ℝ) < (Φ z₀ : ℝ)
    rw [hΦz₀]; norm_num
  obtain ⟨V, hVU, hVo, hz₀V, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hloc ⟨z₀, hz₀_rem⟩ U (hUo.mem_nhds hz₀U)
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.1 hVo
  have hWeq : W ∩ (range (stoneCechUnit : BetaHalfLineHighWeightRemainder.HalfProd → _))ᶜ =
      Subtype.val '' V := by
    ext z
    constructor
    · rintro ⟨hzW, hzrem⟩
      refine ⟨⟨z, hzrem⟩, ?_, rfl⟩
      rw [← hWV]; exact hzW
    · rintro ⟨⟨z, hzrem⟩, hzV, rfl⟩
      rw [← hWV] at hzV
      exact ⟨hzV, hzrem⟩
  refine BetaHalfLineHelpers.not_locallyConnected_stoneCech_remainder_at
    Prod.fst continuous_fst sec (fun _ ↦ rfl) u hu z₀ hz₀_tend' hrem
    W hWo (by rw [← hWV] at hz₀V; exact hz₀V) ?_ ?_
  · rw [hWeq]
    exact hVconn.isPreconnected.image _ continuous_subtypeVal.continuousOn
  · intro z hz
    rw [hWeq] at hz
    obtain ⟨w, hwV, rfl⟩ := hz
    exact hVU hwV

end BetaHalfLineHighWeightRemainderClosures

namespace BetaHalfLineIdentifiedPairClosures

/-- The type of free ultrafilters on `ℕ` is uncountable. -/
private theorem not_countable_freeUltrafilter_nat :
    ¬Countable {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite} := by
  intro hc
  let branch (f : ℕ → Bool) : Set ℕ :=
    range fun n : ℕ ↦ Encodable.encode (List.ofFn fun i : Fin n ↦ f i.val)
  have hbr_inf : ∀ f : ℕ → Bool, (branch f).Infinite := fun f ↦
    Set.infinite_range_of_injective fun m n h ↦ by
      have hlen := congrArg List.length (Encodable.encode_injective h)
      simpa only [List.length_ofFn] using hlen
  let emb : (ℕ → Bool) → {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite} := fun f ↦
    ⟨BetaHalfLineHelpers.freeUltrafilterOfInfinite (hbr_inf f),
     BetaHalfLineHelpers.freeUltrafilterOfInfinite_le_cofinite (hbr_inf f)⟩
  have hemb_inj : Injective emb := by
    intro f g hfg
    by_contra hne
    have hex : ∃ k : ℕ, f k ≠ g k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨k, hk⟩ := hex
    have huf : (emb f).val = (emb g).val := congrArg Subtype.val hfg
    have h1 : branch f ∈ (emb f).val :=
      BetaHalfLineHelpers.mem_freeUltrafilterOfInfinite (hbr_inf f)
    have h2 : branch g ∈ (emb f).val :=
      huf ▸ BetaHalfLineHelpers.mem_freeUltrafilterOfInfinite (hbr_inf g)
    have hfin : (branch f ∩ branch g).Finite := by
      refine ((finite_lt_nat (k + 1)).image fun n : ℕ ↦
        Encodable.encode (List.ofFn fun i : Fin n ↦ f i.val)).subset ?_
      rintro _ ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
      have hlist := Encodable.encode_injective hn
      have hmn : m = n := by
        have := congrArg List.length hlist
        simpa only [List.length_ofFn] using this.symm
      subst hmn
      refine ⟨m, ?_, rfl⟩
      change m < k + 1
      by_contra hge
      have hkm : k < m := by omega
      have hget := congrArg (fun l : List Bool ↦ l[k]?) hlist
      simp only [List.length_ofFn, hkm, getElem?_pos, List.getElem_ofFn, Option.some.injEq] at hget
      exact hk hget.symm
    have hcof : (branch f ∩ branch g)ᶜ ∈ (emb f).val :=
      (emb f).property (mem_cofinite.2 (by simpa using hfin))
    exact (Ultrafilter.compl_mem_iff_notMem.1 hcof) (inter_mem h1 h2)
  have : Countable (ℕ → Bool) := Function.Injective.countable hemb_inj
  exact batch2_not_countable_cantor this

/-- Closed interval `[2n + 1/4, 2n + 3/4]` inside `[0, ∞)`. -/
private def betaSeg (n : ℕ) : Set (Set.Ici (0 : ℝ)) :=
  {t : Set.Ici (0 : ℝ) | 2 * (n : ℝ) + 1 / 4 ≤ (t : ℝ) ∧ (t : ℝ) ≤ 2 * (n : ℝ) + 3 / 4}

/-- Closure of `⋃ n ∈ S, betaSeg n` inside `StoneCech [0, ∞)`. -/
private def betaHull (S : Set ℕ) : Set (StoneCech (Set.Ici (0 : ℝ))) :=
  closure (stoneCechUnit '' (⋃ n ∈ S, betaSeg n))

/-- Standard continuum `F₀ u = ⋂ S ∈ u, betaHull S` for a free ultrafilter `u`. -/
private def betaF0 (u : {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}) :
    Set (StoneCech (Set.Ici (0 : ℝ))) :=
  ⋂ (S : Set ℕ) (_ : S ∈ u.val), betaHull S

private theorem betaF0_subset_rem (u : {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}) :
    betaF0 u ⊆ (range (stoneCechUnit : Set.Ici (0 : ℝ) → _))ᶜ := by
  intro z hz ⟨t, ht⟩
  let φ : Set.Ici (0 : ℝ) → I := fun s ↦
    Set.projIcc (0 : ℝ) 1 zero_le_one ((s : ℝ) - ((t : ℝ) + 1))
  have hφc : Continuous φ :=
    continuous_projIcc.comp (continuous_subtypeVal.sub continuous_const)
  let Φ : StoneCech (Set.Ici (0 : ℝ)) → I := stoneCechExtend hφc
  have hΦc : Continuous Φ := continuous_stoneCechExtend hφc
  obtain ⟨m, hm⟩ := exists_nat_gt ((t : ℝ) + 2)
  have hmu : {n : ℕ | m ≤ n} ∈ u.val :=
    u.property (mem_cofinite.2 ((finite_lt_nat m).subset fun n hn ↦ by simpa using hn))
  have hzm : z ∈ betaHull {n : ℕ | m ≤ n} := mem_iInter₂.1 hz _ hmu
  have h1 : Φ z = 1 := by
    have hcl : IsClosed {w : StoneCech (Set.Ici (0 : ℝ)) | Φ w = 1} :=
      isClosed_eq hΦc continuous_const
    refine (closure_minimal ?_ hcl) hzm
    rintro _ ⟨s, hs, rfl⟩
    obtain ⟨n, hn, hs1, -⟩ := mem_iUnion₂.1 hs
    change stoneCechExtend hφc (stoneCechUnit s) = 1
    rw [stoneCechExtend_stoneCechUnit]
    have hmn : (m : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
    exact Set.projIcc_of_right_le zero_le_one (by linarith)
  have h0 : Φ z = 0 := by
    rw [← ht]
    change stoneCechExtend hφc (stoneCechUnit t) = 0
    rw [stoneCechExtend_stoneCechUnit]
    exact Set.projIcc_of_le_left zero_le_one (by linarith)
  rw [h0] at h1
  exact zero_ne_one (congrArg Subtype.val h1)

private theorem isPreconnected_betaF0 (u : {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}) :
    IsPreconnected (betaF0 u) := by
  intro U V hUo hVo hcov ⟨z₁, hz₁F, hz₁U⟩ ⟨z₂, hz₂F, hz₂V⟩
  by_contra hdisj
  rw [not_nonempty_iff_eq_empty] at hdisj
  have hK₁ : IsClosed (betaF0 u ∩ Vᶜ) :=
    (isClosed_biInter fun _ _ ↦ isClosed_closure).inter hVo.isClosed_compl
  have hK₂ : IsClosed (betaF0 u ∩ Uᶜ) :=
    (isClosed_biInter fun _ _ ↦ isClosed_closure).inter hUo.isClosed_compl
  have hKdisj : Disjoint (betaF0 u ∩ Vᶜ) (betaF0 u ∩ Uᶜ) := by
    rw [Set.disjoint_left]
    rintro w ⟨hwF, hwV⟩ ⟨-, hwU⟩
    rcases hcov hwF with h | h <;> [exact hwU h; exact hwV h]
  obtain ⟨U', V', hU'o, hV'o, hK₁U', hK₂V', hU'V'⟩ := normal_separation hK₁ hK₂ hKdisj
  have hexS' : ∃ S' ∈ u.val, betaHull S' ⊆ U' ∪ V' := by
    have hcov' : betaF0 u ⊆ U' ∪ V' := fun w hw ↦ by
      rcases hcov hw with hU | hV
      · by_cases hwV : w ∈ V
        · have : w ∈ betaF0 u ∩ (U ∩ V) := ⟨hw, hU, hwV⟩
          rw [hdisj] at this; exact this.elim
        · exact Or.inl (hK₁U' ⟨hw, hwV⟩)
      · by_cases hwU : w ∈ U
        · have : w ∈ betaF0 u ∩ (U ∩ V) := ⟨hw, hwU, hV⟩
          rw [hdisj] at this; exact this.elim
        · exact Or.inr (hK₂V' ⟨hw, hwU⟩)
    have hfin : ¬∀ t : Finset {S : Set ℕ // S ∈ u.val},
        (⋂ S ∈ t, (betaHull S.val ∩ (U' ∪ V')ᶜ)).Nonempty := by
      intro hall
      obtain ⟨w, hw⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (ι := Finset {S : Set ℕ // S ∈ u.val})
        (t := fun t ↦ ⋂ S ∈ t, (betaHull S.val ∩ (U' ∪ V')ᶜ))
        (fun t₁ t₂ ↦ ⟨t₁ ∪ t₂,
          fun w hw ↦ mem_iInter₂.2 fun S hS ↦ mem_iInter₂.1 hw S (by simp [hS]),
          fun w hw ↦ mem_iInter₂.2 fun S hS ↦ mem_iInter₂.1 hw S (by simp [hS])⟩)
        hall
        (fun t ↦ (isClosed_biInter fun S _ ↦
          isClosed_closure.inter (hU'o.union hV'o).isClosed_compl).isCompact)
        (fun t ↦ isClosed_biInter fun S _ ↦
          isClosed_closure.inter (hU'o.union hV'o).isClosed_compl)
      have hwF : w ∈ betaF0 u := mem_iInter₂.2 fun S hS ↦
        (mem_iInter₂.1 (mem_iInter.1 hw {⟨S, hS⟩}) ⟨S, hS⟩ (Finset.mem_singleton_self _)).1
      have hwnot : w ∈ (U' ∪ V')ᶜ :=
        (mem_iInter₂.1 (mem_iInter.1 hw {⟨univ, Filter.univ_mem⟩})
          ⟨univ, Filter.univ_mem⟩ (Finset.mem_singleton_self _)).2
      exact hwnot (hcov' hwF)
    push Not at hfin
    obtain ⟨t, ht⟩ := hfin
    let S' : Set ℕ := ⋂ s ∈ t, s.val
    refine ⟨S', (Filter.biInter_mem t.finite_toSet).2 fun s _ ↦ s.property, fun w hw ↦ ?_⟩
    by_contra hnot
    have hw' : w ∈ ⋂ s ∈ t, (betaHull s.val ∩ (U' ∪ V')ᶜ) :=
      mem_iInter₂.2 fun s hs ↦ ⟨closure_mono (image_mono (biUnion_subset_biUnion_left
        fun n hn ↦ mem_iInter₂.1 hn s hs)) hw, hnot⟩
    rw [ht] at hw'
    exact hw'
  obtain ⟨S', hS'u, hS'sub⟩ := hexS'
  let S₁ : Set ℕ := {n ∈ S' | stoneCechUnit '' betaSeg n ⊆ U'}
  let S₂ : Set ℕ := {n ∈ S' | stoneCechUnit '' betaSeg n ⊆ V'}
  have hS'eq : S' = S₁ ∪ S₂ := by
    ext n
    constructor
    · intro hnS'
      have hseg_conn : IsPreconnected (stoneCechUnit '' betaSeg n) := by
        have hIcc : IsPreconnected (betaSeg n) := by
          rw [← IsInducing.subtypeVal.isPreconnected_image]
          have himg : Subtype.val '' betaSeg n =
              Icc (2 * (n : ℝ) + 1 / 4) (2 * (n : ℝ) + 3 / 4) := by
            ext r
            constructor
            · rintro ⟨t, ht, rfl⟩; exact ht
            · rintro ⟨h1, h2⟩; exact ⟨⟨r, by change (0 : ℝ) ≤ r; linarith⟩, ⟨h1, h2⟩, rfl⟩
          rw [himg]
          exact isPreconnected_Icc
        exact hIcc.image _ continuous_stoneCechUnit.continuousOn
      have hseg_sub : stoneCechUnit '' betaSeg n ⊆ U' ∪ V' := fun w hw ↦
        hS'sub (subset_closure (by
          obtain ⟨t, ht, rfl⟩ := hw
          exact ⟨t, mem_biUnion hnS' ht, rfl⟩))
      have hsplit : stoneCechUnit '' betaSeg n ⊆ U' ∨ stoneCechUnit '' betaSeg n ⊆ V' := by
        by_contra hnot
        rw [not_or, not_subset, not_subset] at hnot
        obtain ⟨⟨w₁, hw₁, hw₁notU⟩, ⟨w₂, hw₂, hw₂notV⟩⟩ := hnot
        have hw₁V : w₁ ∈ V' := (hseg_sub hw₁).resolve_left hw₁notU
        have hw₂U : w₂ ∈ U' := (hseg_sub hw₂).resolve_right hw₂notV
        obtain ⟨w, -, hwU, hwV⟩ :=
          hseg_conn U' V' hU'o hV'o hseg_sub ⟨w₂, hw₂, hw₂U⟩ ⟨w₁, hw₁, hw₁V⟩
        exact hU'V'.le_bot ⟨hwU, hwV⟩
      rcases hsplit with h1 | h2
      · exact Or.inl ⟨hnS', h1⟩
      · exact Or.inr ⟨hnS', h2⟩
    · rintro (⟨h, -⟩ | ⟨h, -⟩) <;> exact h
  rw [hS'eq] at hS'u
  rcases (Ultrafilter.union_mem_iff.1 hS'u) with hS₁u | hS₂u
  · have hz₂V' : z₂ ∈ V' := hK₂V' ⟨hz₂F, fun hU ↦ by
      have : z₂ ∈ betaF0 u ∩ (U ∩ V) := ⟨hz₂F, hU, hz₂V⟩
      rw [hdisj] at this; exact this⟩
    have hz₂h : z₂ ∈ betaHull S₁ := mem_iInter₂.1 hz₂F S₁ hS₁u
    obtain ⟨w, hwV', t, ht, rfl⟩ := mem_closure_iff.1 hz₂h V' hV'o hz₂V'
    obtain ⟨n, hnS₁, htn⟩ := mem_iUnion₂.1 ht
    exact hU'V'.le_bot ⟨hnS₁.2 ⟨t, htn, rfl⟩, hwV'⟩
  · have hz₁U' : z₁ ∈ U' := hK₁U' ⟨hz₁F, fun hV ↦ by
      have : z₁ ∈ betaF0 u ∩ (U ∩ V) := ⟨hz₁F, hz₁U, hV⟩
      rw [hdisj] at this; exact this⟩
    have hz₁h : z₁ ∈ betaHull S₂ := mem_iInter₂.1 hz₁F S₂ hS₂u
    obtain ⟨w, hwU', t, ht, rfl⟩ := mem_closure_iff.1 hz₁h U' hU'o hz₁U'
    obtain ⟨n, hnS₂, htn⟩ := mem_iUnion₂.1 ht
    exact hU'V'.le_bot ⟨hwU', hnS₂.2 ⟨t, htn, rfl⟩⟩

/-- `BetaHalfLineRemainder.Space` contains uncountably many pairwise disjoint nontrivial connected
subsets, one for each free ultrafilter on `ℕ`. -/
private theorem exists_uncountable_disjoint_preconnected_betaHalfLine :
    ∃ (ι : Type) (_ : ¬Countable ι) (F : ι → Set BetaHalfLineRemainder.Space),
      Pairwise (Disjoint on F) ∧ (∀ i, IsPreconnected (F i)) ∧ (∀ i, (F i).Nontrivial) := by
  let ι : Type := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}
  let F (u : ι) : Set BetaHalfLineRemainder.Space := Subtype.val ⁻¹' betaF0 u
  have hΨ_on_seg : ∀ (S : Set ℕ) (n : ℕ) (t : Set.Ici (0 : ℝ)), t ∈ betaSeg n →
      (n ∈ S → (1 / 2 : ℝ) ≤ (BetaHalfLineHelpers.selBump S t : ℝ)) ∧
      (n ∉ S → (BetaHalfLineHelpers.selBump S t : ℝ) = 0) := by
    classical
    intro S n t ht
    have hfl : Nat.floor ((t : ℝ) / 2) = n := by
      have ht0 : 0 ≤ (t : ℝ) := t.property
      rw [Nat.floor_eq_iff (by linarith)]
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    constructor
    · intro hn
      rw [BetaHalfLineHelpers.selBump_eq_ite]
      simp only [hfl, hn, ite_true, BetaHalfLineHelpers.sinBump]
      have h1 : Real.sin (Real.pi * (t : ℝ)) = Real.sin (Real.pi * ((t : ℝ) - 2 * (n : ℝ))) := by
        have : Real.pi * (t : ℝ) = Real.pi * ((t : ℝ) - 2 * (n : ℝ)) +
            (n : ℤ) * (2 * Real.pi) := by
          push_cast; ring
        rw [this, Real.sin_add_int_mul_two_pi]
      have hge : (1 / 2 : ℝ) ≤ Real.sin (Real.pi * (t : ℝ)) := by
        rw [h1]
        by_cases hmid : (t : ℝ) - 2 * (n : ℝ) ≤ 1 / 2
        · have hle : Real.pi / 6 ≤ Real.pi * ((t : ℝ) - 2 * (n : ℝ)) := by
            nlinarith [Real.pi_pos, ht.1]
          have hle2 : Real.pi * ((t : ℝ) - 2 * (n : ℝ)) ≤ Real.pi / 2 := by
            nlinarith [Real.pi_pos]
          have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos]) hle2 hle
          simpa only [one_div, ge_iff_le, Real.sin_pi_div_six] using this
        · have hsym : Real.sin (Real.pi * ((t : ℝ) - 2 * (n : ℝ))) =
              Real.sin (Real.pi - Real.pi * ((t : ℝ) - 2 * (n : ℝ))) := (Real.sin_pi_sub _).symm
          rw [hsym]
          have hle : Real.pi / 6 ≤ Real.pi - Real.pi * ((t : ℝ) - 2 * (n : ℝ)) := by
            nlinarith [Real.pi_pos, ht.2]
          have hle2 : Real.pi - Real.pi * ((t : ℝ) - 2 * (n : ℝ)) ≤ Real.pi / 2 := by
            nlinarith [Real.pi_pos]
          have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos]) hle2 hle
          simpa only [one_div, Real.sin_pi_sub, ge_iff_le, Real.sin_pi_div_six] using this
      have hle1 : Real.sin (Real.pi * (t : ℝ)) ≤ 1 := Real.sin_le_one _
      change (1 / 2 : ℝ) ≤ (Set.projIcc (0 : ℝ) 1 zero_le_one (Real.sin (Real.pi * (t : ℝ))) : ℝ)
      rw [Set.projIcc_of_mem zero_le_one ⟨by linarith, hle1⟩]
      exact hge
    · intro hn
      rw [BetaHalfLineHelpers.selBump_eq_ite]
      simp only [hfl, hn, ↓reduceIte, Icc.coe_zero]
  refine ⟨ι, not_countable_freeUltrafilter_nat, F, ?_, ?_, ?_⟩
  · intro u v huv
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro ⟨z, hzrem⟩ hzu hzv
    have hne : u.val ≠ v.val := fun h ↦ huv (Subtype.ext h)
    have hex : ∃ S : Set ℕ, S ∈ u.val ∧ S ∉ v.val := by
      by_contra hall; push Not at hall
      exact hne (Ultrafilter.eq_of_le (fun S hS ↦ hall S hS)).symm
    obtain ⟨S, hSu, hSv⟩ := hex
    have hScv : Sᶜ ∈ v.val := Ultrafilter.compl_mem_iff_notMem.2 hSv
    let Ψ : StoneCech (Set.Ici (0 : ℝ)) → I :=
      stoneCechExtend (BetaHalfLineHelpers.continuous_selBump S)
    have hΨc : Continuous Ψ := continuous_stoneCechExtend (BetaHalfLineHelpers.continuous_selBump S)
    have hge : (1 / 2 : ℝ) ≤ (Ψ z : ℝ) := by
      have hcl : IsClosed {w : StoneCech (Set.Ici (0 : ℝ)) | (1 / 2 : ℝ) ≤ (Ψ w : ℝ)} :=
        isClosed_le continuous_const (continuous_subtypeVal.comp hΨc)
      refine (closure_minimal ?_ hcl) (mem_iInter₂.1 hzu S hSu)
      rintro _ ⟨t, ht, rfl⟩
      obtain ⟨n, hnS, htn⟩ := mem_iUnion₂.1 ht
      change (1 / 2 : ℝ) ≤ (Ψ (stoneCechUnit t) : ℝ)
      simp only [Ψ, stoneCechExtend_stoneCechUnit]
      exact (hΨ_on_seg S n t htn).1 hnS
    have h0 : (Ψ z : ℝ) = 0 := by
      have hcl : IsClosed {w : StoneCech (Set.Ici (0 : ℝ)) | (Ψ w : ℝ) = 0} :=
        isClosed_eq (continuous_subtypeVal.comp hΨc) continuous_const
      refine (closure_minimal ?_ hcl) (mem_iInter₂.1 hzv Sᶜ hScv)
      rintro _ ⟨t, ht, rfl⟩
      obtain ⟨n, hnSc, htn⟩ := mem_iUnion₂.1 ht
      change (Ψ (stoneCechUnit t) : ℝ) = 0
      simp only [Ψ, stoneCechExtend_stoneCechUnit]
      exact (hΨ_on_seg S n t htn).2 hnSc
    linarith
  · intro u
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' F u = betaF0 u := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩; exact hw
      · intro hz; exact ⟨⟨z, betaF0_subset_rem u hz⟩, hz, rfl⟩
    rw [himg]
    exact isPreconnected_betaF0 u
  · intro u
    let pt1 (n : ℕ) : Set.Ici (0 : ℝ) := ⟨2 * (n : ℝ) + 1 / 4, by change (0 : ℝ) ≤ _; positivity⟩
    let pt2 (n : ℕ) : Set.Ici (0 : ℝ) := ⟨2 * (n : ℝ) + 3 / 4, by change (0 : ℝ) ≤ _; positivity⟩
    let seq1 : ℕ → StoneCech (Set.Ici (0 : ℝ)) := fun n ↦ stoneCechUnit (pt1 n)
    let seq2 : ℕ → StoneCech (Set.Ici (0 : ℝ)) := fun n ↦ stoneCechUnit (pt2 n)
    obtain ⟨z₁, -, hz₁t⟩ := isCompact_univ.ultrafilter_le_nhds (u.val.map seq1) (by simp)
    obtain ⟨z₂, -, hz₂t⟩ := isCompact_univ.ultrafilter_le_nhds (u.val.map seq2) (by simp)
    have hz₁t' : Tendsto seq1 (u.val : Filter ℕ) (𝓝 z₁) := hz₁t
    have hz₂t' : Tendsto seq2 (u.val : Filter ℕ) (𝓝 z₂) := hz₂t
    have hz₁F : z₁ ∈ betaF0 u := mem_iInter₂.2 fun S hS ↦
      isClosed_closure.mem_of_tendsto hz₁t' (Filter.mem_of_superset hS fun n hn ↦
        subset_closure ⟨pt1 n, mem_biUnion hn ⟨le_rfl, by dsimp only [pt1]; linarith⟩, rfl⟩)
    have hz₂F : z₂ ∈ betaF0 u := mem_iInter₂.2 fun S hS ↦
      isClosed_closure.mem_of_tendsto hz₂t' (Filter.mem_of_superset hS fun n hn ↦
        subset_closure ⟨pt2 n, mem_biUnion hn ⟨by dsimp only [pt2]; linarith, le_rfl⟩, rfl⟩)
    let g : Set.Ici (0 : ℝ) → I := fun t ↦
      Set.projIcc (0 : ℝ) 1 zero_le_one (Real.cos (Real.pi * (t : ℝ)))
    have hg : Continuous g :=
      continuous_projIcc.comp
        (Real.continuous_cos.comp (continuous_const.mul continuous_subtypeVal))
    let G : StoneCech (Set.Ici (0 : ℝ)) → I := stoneCechExtend hg
    have hGc : Continuous G := continuous_stoneCechExtend hg
    have hGz₁ : (G z₁ : ℝ) = Real.sqrt 2 / 2 := by
      have hcomp : Tendsto ((fun w ↦ (G w : ℝ)) ∘ seq1) (u.val : Filter ℕ) (𝓝 (G z₁ : ℝ)) :=
        ((continuous_subtypeVal.comp hGc).tendsto z₁).comp hz₁t'
      have hconst : ((fun w ↦ (G w : ℝ)) ∘ seq1) = fun _ ↦ Real.sqrt 2 / 2 := by
        funext n
        simp only [comp_apply, seq1, G, stoneCechExtend_stoneCechUnit, g, pt1]
        have harg : Real.pi * (2 * (n : ℝ) + 1 / 4) =
            Real.pi / 4 + (n : ℤ) * (2 * Real.pi) := by
          push_cast; ring
        rw [harg, Real.cos_add_int_mul_two_pi, Real.cos_pi_div_four]
        have hsq : 0 ≤ Real.sqrt 2 / 2 ∧ Real.sqrt 2 / 2 ≤ 1 := by
          refine ⟨by positivity, ?_⟩
          have : Real.sqrt 2 ≤ 2 := by
            rw [Real.sqrt_le_left (by norm_num)]; norm_num
          linarith
        rw [Set.projIcc_of_mem zero_le_one hsq]
      rw [hconst] at hcomp
      exact tendsto_nhds_unique hcomp tendsto_const_nhds
    have hGz₂ : (G z₂ : ℝ) = 0 := by
      have hcomp : Tendsto ((fun w ↦ (G w : ℝ)) ∘ seq2) (u.val : Filter ℕ) (𝓝 (G z₂ : ℝ)) :=
        ((continuous_subtypeVal.comp hGc).tendsto z₂).comp hz₂t'
      have hconst : ((fun w ↦ (G w : ℝ)) ∘ seq2) = fun _ ↦ (0 : ℝ) := by
        funext n
        simp only [comp_apply, seq2, G, stoneCechExtend_stoneCechUnit, g, pt2]
        have harg : Real.pi * (2 * (n : ℝ) + 3 / 4) =
            3 * Real.pi / 4 + (n : ℤ) * (2 * Real.pi) := by
          push_cast; ring
        rw [harg, Real.cos_add_int_mul_two_pi]
        have hcos : Real.cos (3 * Real.pi / 4) ≤ 0 := by
          have : 3 * Real.pi / 4 = Real.pi - Real.pi / 4 := by ring
          rw [this, Real.cos_pi_sub, Real.cos_pi_div_four]
          have : 0 ≤ Real.sqrt 2 / 2 := by positivity
          linarith
        rw [Set.projIcc_of_le_left zero_le_one hcos]
      rw [hconst] at hcomp
      exact tendsto_nhds_unique hcomp tendsto_const_nhds
    refine ⟨⟨z₁, betaF0_subset_rem u hz₁F⟩, hz₁F, ⟨z₂, betaF0_subset_rem u hz₂F⟩, hz₂F, fun h ↦ ?_⟩
    have h1 := congrArg (fun w : BetaHalfLineRemainder.Space ↦ (G w.val : ℝ)) h
    rw [hGz₁, hGz₂] at h1
    have hpos : 0 < Real.sqrt 2 / 2 := by positivity
    linarith

/-- `BetaHalfLineIdentifiedPair.Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet BetaHalfLineIdentifiedPair.Space := by
  obtain ⟨ι, hι, F, hdisj, hconn, hnt⟩ := exists_uncountable_disjoint_preconnected_betaHalfLine
  let ι' : Type := {i : ι // BetaHalfLineIdentifiedPair.pointP ∉ F i ∧
    BetaHalfLineIdentifiedPair.pointQ ∉ F i}
  have hι' : ¬Countable ι' := by
    intro hc
    have hbadP : ({i : ι | BetaHalfLineIdentifiedPair.pointP ∈ F i}).Subsingleton :=
      fun i hi j hj ↦ by by_contra hne; exact (hdisj hne).le_bot ⟨hi, hj⟩
    have hbadQ : ({i : ι | BetaHalfLineIdentifiedPair.pointQ ∈ F i}).Subsingleton :=
      fun i hi j hj ↦ by by_contra hne; exact (hdisj hne).le_bot ⟨hi, hj⟩
    have hunion : (({i : ι | BetaHalfLineIdentifiedPair.pointP ∈ F i} ∪
        {i : ι | BetaHalfLineIdentifiedPair.pointQ ∈ F i}) : Set ι).Countable :=
      hbadP.countable.union hbadQ.countable
    have hcomp : ({i : ι | BetaHalfLineIdentifiedPair.pointP ∉ F i ∧
        BetaHalfLineIdentifiedPair.pointQ ∉ F i} : Set ι).Countable := hc.to_set
    have hall : (univ : Set ι).Countable := (hunion.union hcomp).mono fun i _ ↦ by
      by_cases hp : BetaHalfLineIdentifiedPair.pointP ∈ F i
      · exact Or.inl (Or.inl hp)
      · by_cases hq : BetaHalfLineIdentifiedPair.pointQ ∈ F i
        · exact Or.inl (Or.inr hq)
        · exact Or.inr ⟨hp, hq⟩
    exact hι (countable_univ_iff.1 hall)
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hι'
    (fun i : ι' ↦ BetaHalfLineIdentifiedPair.proj '' F i.val) ?_ ?_ ?_
  · intro i j hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hxy⟩
    rcases BetaHalfLineIdentifiedPair.proj_eq_iff.1 hxy with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact (hdisj (fun h ↦ hne (Subtype.ext h))).le_bot ⟨hx, hy⟩
    · exact j.property.1 hy
    · exact j.property.2 hy
  · intro i
    exact (hconn i.val).image _ continuous_quotient_mk'.continuousOn
  · intro i
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt i.val
    refine ⟨BetaHalfLineIdentifiedPair.proj x, ⟨x, hx, rfl⟩,
      BetaHalfLineIdentifiedPair.proj y, ⟨y, hy, rfl⟩, fun h ↦ ?_⟩
    rcases BetaHalfLineIdentifiedPair.proj_eq_iff.1 h with h' | ⟨rfl, -⟩ | ⟨rfl, -⟩
    · exact hxy h'
    · exact i.property.1 hx
    · exact i.property.2 hx

/-- `BetaHalfLineIdentifiedPair.Space` is not locally connected. -/
theorem not_locallyConnectedSpace :
    ¬LocallyConnectedSpace BetaHalfLineIdentifiedPair.Space := by
  classical
  intro hloc
  let A (k : Fin 3) : Set ℕ := {n : ℕ | n % 3 = k.val}
  have hAinf : ∀ k : Fin 3, (A k).Infinite := fun k ↦
    Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 3 * n + k.val)
      (fun a b h ↦ by dsimp only at h; omega) (fun n ↦ by change (3 * n + k.val) % 3 = k.val; omega)
  let u (k : Fin 3) : Ultrafilter ℕ := BetaHalfLineHelpers.freeUltrafilterOfInfinite (hAinf k)
  have hu_cof : ∀ k : Fin 3, (u k : Filter ℕ) ≤ cofinite := fun k ↦
    BetaHalfLineHelpers.freeUltrafilterOfInfinite_le_cofinite (hAinf k)
  let seq : ℕ → StoneCech (Set.Ici (0 : ℝ)) := fun n ↦ stoneCechUnit (BetaHalfLineHelpers.halfPt n)
  have hlim : ∀ k : Fin 3, ∃ z : StoneCech (Set.Ici (0 : ℝ)),
      Tendsto seq (u k : Filter ℕ) (𝓝 z) := fun k ↦ by
    obtain ⟨z, -, hzt⟩ := isCompact_univ.ultrafilter_le_nhds ((u k).map seq) (by simp)
    exact ⟨z, hzt⟩
  choose z hzt using hlim
  have hz_inj : Injective z := by
    intro k₁ k₂ h
    by_contra hne
    let Ψ : StoneCech (Set.Ici (0 : ℝ)) → I :=
      stoneCechExtend (BetaHalfLineHelpers.continuous_selBump (A k₁))
    have hΨc : Continuous Ψ :=
      continuous_stoneCechExtend (BetaHalfLineHelpers.continuous_selBump (A k₁))
    have h1 : Ψ (z k₁) = 1 := by
      have hcomp := (hΨc.tendsto (z k₁)).comp (hzt k₁)
      have hev : (fun n : ℕ ↦ Ψ (seq n)) =ᶠ[u k₁] fun _ ↦ (1 : I) := by
        filter_upwards [BetaHalfLineHelpers.mem_freeUltrafilterOfInfinite (hAinf k₁)] with n hn
        simp only [Ψ, seq, stoneCechExtend_stoneCechUnit, BetaHalfLineHelpers.selBump_half, hn,
          ite_true]
      exact tendsto_nhds_unique (hcomp.congr' hev) tendsto_const_nhds
    have h0 : Ψ (z k₂) = 0 := by
      have hcomp := (hΨc.tendsto (z k₂)).comp (hzt k₂)
      have hev : (fun n : ℕ ↦ Ψ (seq n)) =ᶠ[u k₂] fun _ ↦ (0 : I) := by
        filter_upwards [BetaHalfLineHelpers.mem_freeUltrafilterOfInfinite (hAinf k₂)] with n hn
        have hnot : n ∉ A k₁ := fun h1' ↦ hne (Fin.ext (h1'.symm.trans hn))
        simp only [Ψ, seq, stoneCechExtend_stoneCechUnit, BetaHalfLineHelpers.selBump_half, hnot,
          ite_false]
      exact tendsto_nhds_unique (hcomp.congr' hev) tendsto_const_nhds
    rw [h, h0] at h1
    exact zero_ne_one (congrArg Subtype.val h1)
  have hexk : ∃ k : Fin 3, z k ≠ BetaHalfLineIdentifiedPair.pointP.val ∧
      z k ≠ BetaHalfLineIdentifiedPair.pointQ.val := by
    by_contra hall
    push Not at hall
    have h0 := hall 0
    have h1 := hall 1
    have h2 := hall 2
    by_cases hp0 : z 0 = BetaHalfLineIdentifiedPair.pointP.val
    · by_cases hp1 : z 1 = BetaHalfLineIdentifiedPair.pointP.val
      · exact absurd (hz_inj (hp0.trans hp1.symm)) (by decide)
      · have hq1 := h1 hp1
        by_cases hp2 : z 2 = BetaHalfLineIdentifiedPair.pointP.val
        · exact absurd (hz_inj (hp0.trans hp2.symm)) (by decide)
        · exact absurd (hz_inj (hq1.trans (h2 hp2).symm)) (by decide)
    · have hq0 := h0 hp0
      by_cases hp1 : z 1 = BetaHalfLineIdentifiedPair.pointP.val
      · by_cases hp2 : z 2 = BetaHalfLineIdentifiedPair.pointP.val
        · exact absurd (hz_inj (hp1.trans hp2.symm)) (by decide)
        · exact absurd (hz_inj (hq0.trans (h2 hp2).symm)) (by decide)
      · exact absurd (hz_inj (hq0.trans (h1 hp1).symm)) (by decide)
  obtain ⟨k, hneP, hneQ⟩ := hexk
  have hrem : ∀ (v : Ultrafilter ℕ), (v : Filter ℕ) ≤ cofinite →
      ∀ w : StoneCech (Set.Ici (0 : ℝ)),
        Tendsto seq (v : Filter ℕ) (𝓝 w) →
        w ∈ (range (stoneCechUnit : Set.Ici (0 : ℝ) → _))ᶜ := by
    intro v hv w hwt ⟨t, ht⟩
    let φ : Set.Ici (0 : ℝ) → I := fun s ↦
      Set.projIcc (0 : ℝ) 1 zero_le_one ((s : ℝ) - ((t : ℝ) + 1))
    have hφc : Continuous φ :=
      continuous_projIcc.comp (continuous_subtypeVal.sub continuous_const)
    let Φ : StoneCech (Set.Ici (0 : ℝ)) → I := stoneCechExtend hφc
    have hΦc : Continuous Φ := continuous_stoneCechExtend hφc
    obtain ⟨m, hm⟩ := exists_nat_gt ((t : ℝ) + 2)
    have hmv : {n : ℕ | m ≤ n} ∈ v :=
      hv (mem_cofinite.2 ((finite_lt_nat m).subset fun n hn ↦ by simpa using hn))
    have h1 : Φ w = 1 := by
      have hcomp := (hΦc.tendsto w).comp hwt
      have hev : (fun n : ℕ ↦ Φ (seq n)) =ᶠ[v] fun _ ↦ (1 : I) := by
        filter_upwards [hmv] with n hn
        change stoneCechExtend hφc (stoneCechUnit (BetaHalfLineHelpers.halfPt n)) = 1
        rw [stoneCechExtend_stoneCechUnit]
        have hmn : (m : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        exact Set.projIcc_of_right_le zero_le_one (by dsimp [BetaHalfLineHelpers.halfPt]; linarith)
      exact tendsto_nhds_unique (hcomp.congr' hev) tendsto_const_nhds
    have h0 : Φ w = 0 := by
      rw [← ht]
      change stoneCechExtend hφc (stoneCechUnit t) = 0
      rw [stoneCechExtend_stoneCechUnit]
      exact Set.projIcc_of_le_left zero_le_one (by linarith)
    rw [h0] at h1
    exact zero_ne_one (congrArg Subtype.val h1)
  have hzrem : z k ∈ (range (stoneCechUnit : Set.Ici (0 : ℝ) → _))ᶜ :=
    hrem (u k) (hu_cof k) (z k) (hzt k)
  let zpt : BetaHalfLineRemainder.Space := ⟨z k, hzrem⟩
  let Φ : StoneCech (Set.Ici (0 : ℝ)) → I := stoneCechExtend BetaHalfLineHelpers.continuous_sinBump
  have hΦc : Continuous Φ := continuous_stoneCechExtend BetaHalfLineHelpers.continuous_sinBump
  have hΦz : Φ (z k) = 1 := by
    have hcomp : Tendsto (Φ ∘ seq) (u k : Filter ℕ) (𝓝 (Φ (z k))) :=
      (hΦc.tendsto (z k)).comp (hzt k)
    have hconst : Φ ∘ seq = fun _ ↦ (1 : I) := by
      funext n
      simp only [comp_apply, Φ, seq, stoneCechExtend_stoneCechUnit]
      exact BetaHalfLineHelpers.sinBump_half n
    rw [hconst] at hcomp
    exact tendsto_nhds_unique hcomp tendsto_const_nhds
  let U₀ : Set BetaHalfLineRemainder.Space :=
    {w | (1 / 2 : ℝ) < (Φ w.val : ℝ)} ∩
      ({BetaHalfLineIdentifiedPair.pointP, BetaHalfLineIdentifiedPair.pointQ} : Set _)ᶜ
  have hU₀o : IsOpen U₀ :=
    (isOpen_lt continuous_const (continuous_subtypeVal.comp (hΦc.comp continuous_subtypeVal))).inter
      (isClosed_singleton.union isClosed_singleton).isOpen_compl
  have hU₀sat : BetaHalfLineIdentifiedPair.pointP ∈ U₀ ↔
      BetaHalfLineIdentifiedPair.pointQ ∈ U₀ := by
    simp only [one_div, mem_inter_iff, mem_ofPred_eq, mem_compl_iff, mem_insert_iff,
        mem_singleton_iff, true_or, not_true_eq_false, and_false, or_true, U₀]
  have hzU₀ : zpt ∈ U₀ := by
    refine ⟨?_, ?_⟩
    · change (1 / 2 : ℝ) < (Φ (z k) : ℝ); rw [hΦz]; norm_num
    · rintro (h | h)
      · exact hneP (congrArg Subtype.val h)
      · exact hneQ (congrArg Subtype.val h)
  have hprojU₀o : IsOpen (BetaHalfLineIdentifiedPair.proj '' U₀) :=
    BetaHalfLineIdentifiedPair.isOpen_proj_image_of_saturated hU₀o hU₀sat
  obtain ⟨V, hVU, hVo, hzV, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hloc
      (BetaHalfLineIdentifiedPair.proj zpt) (BetaHalfLineIdentifiedPair.proj '' U₀)
      (hprojU₀o.mem_nhds ⟨zpt, hzU₀, rfl⟩)
  let V' : Set BetaHalfLineRemainder.Space := BetaHalfLineIdentifiedPair.proj ⁻¹' V
  have hV'o : IsOpen V' := hVo.preimage continuous_quotient_mk'
  have hV'sub : V' ⊆ U₀ := by
    intro w hw
    have hw' : w ∈ BetaHalfLineIdentifiedPair.proj ⁻¹' (BetaHalfLineIdentifiedPair.proj '' U₀) :=
      hVU hw
    rwa [BetaHalfLineIdentifiedPair.preimage_image_proj_of_saturated hU₀sat] at hw'
  have hV'conn : IsPreconnected V' := by
    intro A B hAo hBo hcov ⟨x, hxV', hxA⟩ ⟨y, hyV', hyB⟩
    have hAsat : BetaHalfLineIdentifiedPair.pointP ∈ A ∩ V' ↔
        BetaHalfLineIdentifiedPair.pointQ ∈ A ∩ V' := by
      constructor <;> rintro ⟨-, h⟩ <;> [exact ((hV'sub h).2 (Or.inl rfl)).elim;
        exact ((hV'sub h).2 (Or.inr rfl)).elim]
    have hBsat : BetaHalfLineIdentifiedPair.pointP ∈ B ∩ V' ↔
        BetaHalfLineIdentifiedPair.pointQ ∈ B ∩ V' := by
      constructor <;> rintro ⟨-, h⟩ <;> [exact ((hV'sub h).2 (Or.inl rfl)).elim;
        exact ((hV'sub h).2 (Or.inr rfl)).elim]
    have hA'o : IsOpen (BetaHalfLineIdentifiedPair.proj '' (A ∩ V')) :=
      BetaHalfLineIdentifiedPair.isOpen_proj_image_of_saturated (hAo.inter hV'o) hAsat
    have hB'o : IsOpen (BetaHalfLineIdentifiedPair.proj '' (B ∩ V')) :=
      BetaHalfLineIdentifiedPair.isOpen_proj_image_of_saturated (hBo.inter hV'o) hBsat
    have hcov' : V ⊆ (BetaHalfLineIdentifiedPair.proj '' (A ∩ V')) ∪
        (BetaHalfLineIdentifiedPair.proj '' (B ∩ V')) := by
      intro q hqV
      obtain ⟨w, rfl⟩ := Quotient.exists_rep q
      have hwV' : w ∈ V' := hqV
      rcases hcov hwV' with hwA | hwB
      · exact Or.inl ⟨w, ⟨hwA, hwV'⟩, rfl⟩
      · exact Or.inr ⟨w, ⟨hwB, hwV'⟩, rfl⟩
    obtain ⟨q, -, ⟨w₁, ⟨hw₁A, hw₁V'⟩, rfl⟩, ⟨w₂, ⟨hw₂B, hw₂V'⟩, hEq⟩⟩ :=
      hVconn.isPreconnected _ _ hA'o hB'o hcov'
        ⟨_, hxV', ⟨x, ⟨hxA, hxV'⟩, rfl⟩⟩ ⟨_, hyV', ⟨y, ⟨hyB, hyV'⟩, rfl⟩⟩
    rcases BetaHalfLineIdentifiedPair.proj_eq_iff.1 hEq with rfl | ⟨rfl, -⟩ | ⟨rfl, -⟩
    · exact ⟨w₂, hw₁V', hw₁A, hw₂B⟩
    · exact ((hV'sub hw₂V').2 (Or.inl rfl)).elim
    · exact ((hV'sub hw₂V').2 (Or.inr rfl)).elim
  obtain ⟨W, hWo, hWV'⟩ := isOpen_induced_iff.1 hV'o
  have hWeq : W ∩ (range (stoneCechUnit : Set.Ici (0 : ℝ) → _))ᶜ = Subtype.val '' V' := by
    ext w
    constructor
    · rintro ⟨hwW, hwrem⟩
      exact ⟨⟨w, hwrem⟩, hWV' ▸ hwW, rfl⟩
    · rintro ⟨⟨w, hwrem⟩, hwV', rfl⟩
      rw [← hWV'] at hwV'
      exact ⟨hwV', hwrem⟩
  refine BetaHalfLineHelpers.not_locallyConnected_stoneCech_remainder_at
    id continuous_id id (fun _ ↦ rfl) (u k) (hu_cof k) (z k) (hzt k) hrem
    W hWo (by have hzV' : zpt ∈ V' := hzV; rw [← hWV'] at hzV'; exact hzV') ?_ ?_
  · rw [hWeq]
    exact hV'conn.image _ continuous_subtypeVal.continuousOn
  · intro w hw
    rw [hWeq] at hw
    obtain ⟨v, hvV', rfl⟩ := hw
    exact (hV'sub hvV').1

end BetaHalfLineIdentifiedPairClosures

/-! ## Section 4: `OpenNatSierpinskiCircle`, `RayExtensionComb`, `RayExtensionBernsteinCone` -/

namespace OpenNatAndRayHelpers

/-- An open embedding from a non-meagre space yields a non-meagre codomain. -/
theorem not_isMeagre_univ_of_isOpenEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsOpenEmbedding f) (hX : ¬IsMeagre (Set.univ : Set X)) :
    ¬IsMeagre (Set.univ : Set Y) := by
  intro hY
  rw [isMeagre_iff_countable_union_isNowhereDense] at hY
  obtain ⟨S, hSnd, hSc, hScov⟩ := hY
  apply hX
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨(fun A ↦ f ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨A, hAS, rfl⟩
    have hnd : IsNowhereDense A := hSnd A hAS
    rw [IsNowhereDense] at hnd ⊢
    rw [eq_empty_iff_forall_notMem]
    intro x hx
    have hsub : f '' interior (closure (f ⁻¹' A)) ⊆ closure A := by
      rintro _ ⟨y, hy, rfl⟩
      exact (hf.continuous.closure_preimage_subset A) (interior_subset hy)
    have hopen : IsOpen (f '' interior (closure (f ⁻¹' A))) :=
      hf.isOpenMap _ isOpen_interior
    have hmem : f x ∈ interior (closure A) :=
      (interior_maximal hsub hopen) ⟨x, hx, rfl⟩
    rw [hnd] at hmem
    exact hmem
  · intro x _
    have hfx : f x ∈ ⋃₀ S := hScov (mem_univ (f x))
    obtain ⟨A, hAS, hfxA⟩ := mem_sUnion.1 hfx
    exact mem_sUnion.2 ⟨f ⁻¹' A, ⟨A, hAS, rfl⟩, hfxA⟩

/-- The preimage of a saturated set under a continuous map is saturated. -/
private theorem isSaturated_preimage {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {K : Set Y} (hK : IsSaturated K) :
    IsSaturated (f ⁻¹' K) := by
  refine subset_antisymm ?_ (subset_saturation _)
  intro x hx
  obtain ⟨y, hy, hyx⟩ := mem_saturation_iff.1 hx
  exact isSaturated_mem_of_specializes hK ((specLE_iff_specializes.1 hyx).map hf) hy

/-- `OpenNatExtension B` is σ-compact (covered by the compact sets `upTo n`). -/
theorem openNat_isCompact_upTo {B : Type*} [TopologicalSpace B] (n : ℕ) :
    IsCompact (OpenNatExtension.upTo (B := B) n) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  have hmem : OpenNatExtension.inr n ∈ ⋃ i, U i := hcov (show n ≤ n from le_rfl)
  obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  cases z with
  | inl b => exact (hUo i).2.2 ⟨n, hi⟩ b
  | inr k => exact (hUo i).2.1 n k hz hi

theorem openNat_sigmaCompactSpace {B : Type*} [TopologicalSpace B] :
    SigmaCompactSpace (OpenNatExtension B) :=
  ⟨⟨OpenNatExtension.upTo, openNat_isCompact_upTo, by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    cases z with
    | inl b => exact ⟨0, trivial⟩
    | inr n => exact ⟨n, show n ≤ n from le_rfl⟩⟩⟩

theorem openNat_not_locallyRelativelyCompactSpace {B : Type*} [TopologicalSpace B] :
    ¬LocallyRelativelyCompactSpace (OpenNatExtension B) := by
  intro h
  obtain ⟨U, hUo, h0U, hK⟩ := h.exists_isOpen_isCompact_closure (OpenNatExtension.inr 0)
  have hcl : closure U = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun V hVo hzV ↦ ?_
    cases z with
    | inl b => exact ⟨OpenNatExtension.inl b, hzV, hUo.2.2 ⟨0, h0U⟩ b⟩
    | inr n => exact ⟨OpenNatExtension.inr 0, hVo.2.1 n 0 (Nat.zero_le n) hzV, h0U⟩
  rw [hcl] at hK
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover OpenNatExtension.upTo OpenNatExtension.isOpen_upTo
    (fun z _ ↦ by
      cases z with
      | inl b => exact mem_iUnion.2 ⟨0, trivial⟩
      | inr n => exact mem_iUnion.2 ⟨n, show n ≤ n from le_rfl⟩)
  let N := t.sup id + 1
  have hN : OpenNatExtension.inr (B := B) N ∈ ⋃ i ∈ t, OpenNatExtension.upTo i := ht (mem_univ _)
  obtain ⟨i, hit, hiN⟩ := mem_iUnion₂.1 hN
  have hle : i ≤ t.sup id := Finset.le_sup (f := id) hit
  change N ≤ i at hiN
  omega

theorem openNat_not_semiregularSpace {B : Type*} [TopologicalSpace B] :
    ¬SemiregularSpace (OpenNatExtension B) := by
  intro h
  have h0 : OpenNatExtension.inr (B := B) 0 ∈ OpenNatExtension.upTo 0 := show 0 ≤ 0 from le_rfl
  obtain ⟨V, hVreg, h0V, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.1
    (OpenNatExtension.isOpen_upTo 0) _ h0
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have hcl : closure V = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun W hWo hzW ↦ ?_
    cases z with
    | inl b => exact ⟨OpenNatExtension.inl b, hzW, hVo.2.2 ⟨0, h0V⟩ b⟩
    | inr n => exact ⟨OpenNatExtension.inr 0, hWo.2.1 n 0 (Nat.zero_le n) hzW, h0V⟩
  have hVuniv : V = Set.univ := by
    have : interior (closure V) = V := hVreg
    rw [hcl, interior_univ] at this
    exact this.symm
  have h1 : OpenNatExtension.inr (B := B) 1 ∈ OpenNatExtension.upTo 0 :=
    hVsub (hVuniv ▸ mem_univ _)
  change (1 : ℕ) ≤ 0 at h1
  omega

theorem openNat_not_anticompactSpace {B : Type*} [TopologicalSpace B] [Infinite B] :
    ¬AnticompactSpace (OpenNatExtension B) := fun h ↦ by
  have hfin := h.finite_of_isCompact _ (openNat_isCompact_upTo (B := B) 0)
  have hsub : range (OpenNatExtension.inl : B → OpenNatExtension B) ⊆ OpenNatExtension.upTo 0 := by
    rintro _ ⟨b, rfl⟩; trivial
  exact (Set.infinite_range_of_injective OpenNatExtension.inl_injective) (hfin.subset hsub)

theorem openNat_not_preirreducibleSpace {B : Type*} [TopologicalSpace B]
    (hB : ¬PreirreducibleSpace B) : ¬PreirreducibleSpace (OpenNatExtension B) := by
  intro h
  apply hB
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  have hU' : IsOpen (OpenNatExtension.inl '' U) :=
    OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo
  have hV' : IsOpen (OpenNatExtension.inl '' V) :=
    OpenNatExtension.isOpenEmbedding_inl.isOpenMap V hVo
  obtain ⟨_, -, ⟨x, hxU, rfl⟩, ⟨y, hyV, hyx⟩⟩ :=
    h.isPreirreducible_univ _ _ hU' hV'
      (by obtain ⟨u, -, hu⟩ := hUne; exact ⟨OpenNatExtension.inl u, trivial, u, hu, rfl⟩)
      (by obtain ⟨v, -, hv⟩ := hVne; exact ⟨OpenNatExtension.inl v, trivial, v, hv, rfl⟩)
  exact ⟨x, trivial, hxU, OpenNatExtension.inl_injective hyx ▸ hyV⟩

theorem openNat_not_extremallyDisconnected {B : Type*} [TopologicalSpace B]
    (hB : ¬PreirreducibleSpace B) : ¬ExtremallyDisconnected (OpenNatExtension B) := by
  intro h
  have hnot : ∃ U V : Set B, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ Disjoint U V := by
    by_contra hall
    push Not at hall
    apply hB
    refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
    rw [univ_inter] at hUne hVne ⊢
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hall U V hUo hVo hUne hVne (Set.disjoint_iff_inter_eq_empty.2 hemp)
  obtain ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩ := hnot
  have hU'o : IsOpen (OpenNatExtension.inl '' U) :=
    OpenNatExtension.isOpenEmbedding_inl.isOpenMap U hUo
  have hcl_open : IsOpen (closure (OpenNatExtension.inl '' U)) := h.open_closure _ hU'o
  have h0cl : OpenNatExtension.inr (B := B) 0 ∈ closure (OpenNatExtension.inl '' U) := by
    refine mem_closure_iff.2 fun W hWo h0W ↦ ?_
    exact ⟨OpenNatExtension.inl x, hWo.2.2 ⟨0, h0W⟩ x, x, hxU, rfl⟩
  have hycl : OpenNatExtension.inl y ∈ closure (OpenNatExtension.inl '' U) :=
    hcl_open.2.2 ⟨0, h0cl⟩ y
  obtain ⟨_, ⟨z, hzV, rfl⟩, ⟨w, hwU, hzw⟩⟩ := mem_closure_iff.1 hycl
    (OpenNatExtension.inl '' V) (OpenNatExtension.isOpenEmbedding_inl.isOpenMap V hVo)
    ⟨y, hyV, rfl⟩
  exact hUV.le_bot ⟨OpenNatExtension.inl_injective hzw ▸ hwU, hzV⟩

theorem openNat_secondCountableTopology {B : Type*} [TopologicalSpace B]
    [SecondCountableTopology B] : SecondCountableTopology (OpenNatExtension B) := by
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := TopologicalSpace.exists_countable_basis B
  have hbasis : IsTopologicalBasis (((fun U ↦ OpenNatExtension.inl '' U) '' ℬ) ∪
      range OpenNatExtension.upTo) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨U, hUℬ, rfl⟩ | ⟨n, rfl⟩)
      · exact OpenNatExtension.isOpenEmbedding_inl.isOpenMap U (hℬb.isOpen hUℬ)
      · exact OpenNatExtension.isOpen_upTo n
    · intro z W hzW hWo
      cases z with
      | inl b =>
        obtain ⟨U, hUℬ, hbU, hUW⟩ := hℬb.isOpen_iff.1 hWo.1 b hzW
        exact ⟨OpenNatExtension.inl '' U, Or.inl ⟨U, hUℬ, rfl⟩, ⟨b, hbU, rfl⟩,
          image_subset_iff.2 hUW⟩
      | inr n =>
        refine ⟨OpenNatExtension.upTo n, Or.inr ⟨n, rfl⟩, show n ≤ n from le_rfl, fun w hw ↦ ?_⟩
        cases w with
        | inl b => exact hWo.2.2 ⟨n, hzW⟩ b
        | inr k => exact hWo.2.1 n k hw hzW
  exact ⟨⟨_, (hℬc.image _).union (countable_range _), hbasis.eq_generateFrom⟩⟩

theorem openNat_locallyCompactSpace {B : Type*} [TopologicalSpace B] [LocallyCompactSpace B] :
    LocallyCompactSpace (OpenNatExtension B) := by
  refine ⟨fun z s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hzU⟩ := mem_nhds_iff.1 hs
  cases z with
  | inl b =>
    obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds b (OpenNatExtension.inl ⁻¹' U) (hUo.1.mem_nhds hzU)
    exact ⟨OpenNatExtension.inl '' K,
      OpenNatExtension.isOpenEmbedding_inl.image_mem_nhds.2 hKnhds,
      (image_subset_iff.2 hKsub).trans hUs, hKc.image OpenNatExtension.continuous_inl⟩
  | inr n =>
    refine ⟨OpenNatExtension.upTo n,
      (OpenNatExtension.isOpen_upTo n).mem_nhds (show n ≤ n from le_rfl),
      fun w hw ↦ hUs ?_, openNat_isCompact_upTo n⟩
    cases w with
    | inl b => exact hUo.2.2 ⟨n, hzU⟩ b
    | inr k => exact hUo.2.1 n k hw hzU

theorem openNat_coherentSpace {B : Type*} [TopologicalSpace B] [CoherentSpace B] :
    CoherentSpace (OpenNatExtension B) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hupTo : ∀ K : Set (OpenNatExtension B), IsCompact K → IsSaturated K →
      (∃ n : ℕ, OpenNatExtension.inr n ∈ K) → ∃ m : ℕ, K = OpenNatExtension.upTo m := by
    intro K hKc hKs ⟨n₀, hn₀⟩
    obtain ⟨t, ht⟩ := hKc.elim_finite_subcover OpenNatExtension.upTo OpenNatExtension.isOpen_upTo
      (fun z _ ↦ by
        cases z with
        | inl b => exact mem_iUnion.2 ⟨0, trivial⟩
        | inr n => exact mem_iUnion.2 ⟨n, show n ≤ n from le_rfl⟩)
    have hbdd : BddAbove (OpenNatExtension.inr (B := B) ⁻¹' K) := by
      refine ⟨t.sup id, fun n hn ↦ ?_⟩
      obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hn)
      exact le_trans hi (Finset.le_sup (f := id) hit)
    let m := sSup (OpenNatExtension.inr (B := B) ⁻¹' K)
    have hmK : OpenNatExtension.inr (B := B) m ∈ K :=
      Nat.sSup_mem ⟨n₀, hn₀⟩ hbdd
    refine ⟨m, ?_⟩
    ext z
    cases z with
    | inl b =>
      refine ⟨fun _ ↦ trivial, fun _ ↦ isSaturated_mem_of_specializes hKs ?_ hmK⟩
      change OpenNatExtension.inl b ⤳ OpenNatExtension.inr m
      rw [specializes_iff_forall_open]
      intro U hUo hmU
      exact hUo.2.2 ⟨m, hmU⟩ b
    | inr k =>
      constructor
      · intro hkK; exact le_csSup hbdd hkK
      · intro hkm
        refine isSaturated_mem_of_specializes hKs ?_ hmK
        change OpenNatExtension.inr k ⤳ OpenNatExtension.inr m
        rw [specializes_iff_forall_open]
        intro U hUo hmU
        exact hUo.2.1 m k hkm hmU
  by_cases h1 : ∃ n : ℕ, OpenNatExtension.inr (B := B) n ∈ K₁
  · by_cases h2 : ∃ n : ℕ, OpenNatExtension.inr (B := B) n ∈ K₂
    · obtain ⟨m₁, rfl⟩ := hupTo K₁ hK₁ hS₁ h1
      obtain ⟨m₂, rfl⟩ := hupTo K₂ hK₂ hS₂ h2
      have heq : OpenNatExtension.upTo (B := B) m₁ ∩ OpenNatExtension.upTo m₂ =
          OpenNatExtension.upTo (min m₁ m₂) := by
        ext z
        cases z with
        | inl b => change (True ∧ True) ↔ True; simp only [and_self]
        | inr k => change (k ≤ m₁ ∧ k ≤ m₂) ↔ k ≤ min m₁ m₂; exact le_min_iff.symm
      rw [heq]
      exact openNat_isCompact_upTo _
    · push Not at h2
      obtain ⟨n₁, hn₁⟩ := h1
      have hsub : K₂ ⊆ K₁ := fun z hz ↦ by
        cases z with
        | inr n => exact (h2 n hz).elim
        | inl b =>
          refine isSaturated_mem_of_specializes hS₁ ?_ hn₁
          change OpenNatExtension.inl b ⤳ OpenNatExtension.inr n₁
          rw [specializes_iff_forall_open]
          intro U hUo hn₁U
          exact hUo.2.2 ⟨n₁, hn₁U⟩ b
      rw [inter_eq_right.2 hsub]
      exact hK₂
  · push Not at h1
    by_cases h2 : ∃ n : ℕ, OpenNatExtension.inr (B := B) n ∈ K₂
    · obtain ⟨n₂, hn₂⟩ := h2
      have hsub : K₁ ⊆ K₂ := fun z hz ↦ by
        cases z with
        | inr n => exact (h1 n hz).elim
        | inl b =>
          refine isSaturated_mem_of_specializes hS₂ ?_ hn₂
          change OpenNatExtension.inl b ⤳ OpenNatExtension.inr n₂
          rw [specializes_iff_forall_open]
          intro U hUo hn₂U
          exact hUo.2.2 ⟨n₂, hn₂U⟩ b
      rw [inter_eq_left.2 hsub]
      exact hK₁
    · push Not at h2
      have heq1 : K₁ = OpenNatExtension.inl '' (OpenNatExtension.inl ⁻¹' K₁) := by
        ext z
        cases z with
        | inl b => exact ⟨fun hb ↦ ⟨b, hb, rfl⟩,
            fun ⟨_, hb, h⟩ ↦ OpenNatExtension.inl_injective h ▸ hb⟩
        | inr n => exact ⟨fun hn ↦ (h1 n hn).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      have heq2 : K₂ = OpenNatExtension.inl '' (OpenNatExtension.inl ⁻¹' K₂) := by
        ext z
        cases z with
        | inl b => exact ⟨fun hb ↦ ⟨b, hb, rfl⟩,
            fun ⟨_, hb, h⟩ ↦ OpenNatExtension.inl_injective h ▸ hb⟩
        | inr n => exact ⟨fun hn ↦ (h2 n hn).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      have hKc1 : IsCompact (OpenNatExtension.inl ⁻¹' K₁) := by
        rw [OpenNatExtension.isOpenEmbedding_inl.isInducing.isCompact_iff, ← heq1]; exact hK₁
      have hKc2 : IsCompact (OpenNatExtension.inl ⁻¹' K₂) := by
        rw [OpenNatExtension.isOpenEmbedding_inl.isInducing.isCompact_iff, ← heq2]; exact hK₂
      have hinter : IsCompact ((OpenNatExtension.inl ⁻¹' K₁) ∩ (OpenNatExtension.inl ⁻¹' K₂)) :=
        CoherentSpace.isCompact_inter _ _ hKc1
          (isSaturated_preimage OpenNatExtension.continuous_inl hS₁)
          hKc2 (isSaturated_preimage OpenNatExtension.continuous_inl hS₂)
      rw [heq1, heq2, ← image_inter OpenNatExtension.inl_injective]
      exact hinter.image OpenNatExtension.continuous_inl

/-- Compact subsets of `RayExtension X` of the form `X ⊔ [a, ∞)`. -/
def rayClosedTail {X : Type*} (a : ℝ) : Set (RayExtension X) :=
  {z | match z with | Sum.inl _ => True | Sum.inr r => a ≤ r}

theorem ray_isCompact_closedTail {X : Type*} [TopologicalSpace X] (a : ℝ) :
    IsCompact (rayClosedTail (X := X) a) := by
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  have ha : RayExtension.inr a ∈ ⋃ i, U i := hcov (show a ≤ a from le_rfl)
  obtain ⟨i, hi⟩ := mem_iUnion.1 ha
  obtain ⟨b, hba, hbsub⟩ := (hUo i).2.1 a hi
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  cases z with
  | inl x => exact (hUo i).2.2 ⟨a, hi⟩ x
  | inr r => exact hbsub r (lt_of_lt_of_le hba hz)

theorem ray_sigmaCompactSpace {X : Type*} [TopologicalSpace X] :
    SigmaCompactSpace (RayExtension X) :=
  ⟨⟨fun n : ℕ ↦ rayClosedTail (-(n : ℝ)), fun n ↦ ray_isCompact_closedTail _, by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    cases z with
    | inl x => exact ⟨0, trivial⟩
    | inr r =>
      obtain ⟨n, hn⟩ := exists_nat_ge (-r)
      exact ⟨n, by change -(n : ℝ) ≤ r; linarith⟩⟩⟩

theorem ray_not_anticompactSpace {X : Type*} [TopologicalSpace X] :
    ¬AnticompactSpace (RayExtension X) := fun h ↦ by
  have hfin := h.finite_of_isCompact _ (ray_isCompact_closedTail (X := X) 0)
  have hinf : (range fun n : ℕ ↦ RayExtension.inr (X := X) (n : ℝ)).Infinite :=
    Set.infinite_range_of_injective fun a b h ↦ by
      exact_mod_cast RayExtension.inr_injective h
  exact hinf (hfin.subset fun _ ⟨n, hn⟩ ↦ hn ▸ (show (0 : ℝ) ≤ (n : ℝ) from Nat.cast_nonneg n))

theorem ray_not_locallyRelativelyCompactSpace {X : Type*} [TopologicalSpace X] :
    ¬LocallyRelativelyCompactSpace (RayExtension X) := by
  intro h
  obtain ⟨U, hUo, h0U, hK⟩ := h.exists_isOpen_isCompact_closure (RayExtension.inr 0)
  have hcl : closure U = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun V hVo hzV ↦ ?_
    cases z with
    | inl x => exact ⟨RayExtension.inl x, hzV, hUo.2.2 ⟨0, h0U⟩ x⟩
    | inr r =>
      obtain ⟨a, har, hasub⟩ := hVo.2.1 r hzV
      obtain ⟨b, hb0, hbsub⟩ := hUo.2.1 0 h0U
      exact ⟨RayExtension.inr (max a b + 1), hasub _ (by linarith [le_max_left a b]),
        hbsub _ (by linarith [le_max_right a b])⟩
  rw [hcl] at hK
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n : ℕ ↦ RayExtension.ray (-(n : ℝ)))
    (fun n ↦ RayExtension.isOpen_ray _) (fun z _ ↦ by
      cases z with
      | inl x => exact mem_iUnion.2 ⟨0, trivial⟩
      | inr r =>
        obtain ⟨n, hn⟩ := exists_nat_gt (-r)
        exact mem_iUnion.2 ⟨n, by change -(n : ℝ) < r; linarith⟩)
  let N := t.sup id + 1
  have hN : RayExtension.inr (X := X) (-(N : ℝ)) ∈
      ⋃ n ∈ t, RayExtension.ray (X := X) (-(n : ℝ)) := ht (mem_univ _)
  obtain ⟨n, hnt, hnN⟩ := mem_iUnion₂.1 hN
  change -(n : ℝ) < -(N : ℝ) at hnN
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hle' : (n : ℝ) ≤ ((t.sup id : ℕ) : ℝ) := Nat.cast_le.2 hle
  have hNeq : (N : ℝ) = ((t.sup id : ℕ) : ℝ) + 1 := by simp only [Nat.cast_add, Nat.cast_one, N]
  linarith

theorem ray_not_semiregularSpace {X : Type*} [TopologicalSpace X] :
    ¬SemiregularSpace (RayExtension X) := by
  intro h
  have h0 : RayExtension.inr (X := X) 1 ∈ RayExtension.ray 0 := show (0 : ℝ) < 1 from zero_lt_one
  obtain ⟨V, hVreg, h1V, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.1
    (RayExtension.isOpen_ray 0) _ h0
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have hcl : closure V = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_closure_iff.2 fun W hWo hzW ↦ ?_
    cases z with
    | inl x => exact ⟨RayExtension.inl x, hzW, hVo.2.2 ⟨1, h1V⟩ x⟩
    | inr r =>
      obtain ⟨a, har, hasub⟩ := hWo.2.1 r hzW
      obtain ⟨b, hb1, hbsub⟩ := hVo.2.1 1 h1V
      exact ⟨RayExtension.inr (max a b + 1), hasub _ (by linarith [le_max_left a b]),
        hbsub _ (by linarith [le_max_right a b])⟩
  have hVuniv : V = Set.univ := by
    have : interior (closure V) = V := hVreg
    rw [hcl, interior_univ] at this
    exact this.symm
  have hneg : RayExtension.inr (X := X) (-1) ∈ RayExtension.ray 0 :=
    hVsub (hVuniv ▸ mem_univ _)
  change (0 : ℝ) < -1 at hneg
  linarith

theorem ray_not_hasCountableDispersionSet {X : Type*} [TopologicalSpace X] :
    ¬HasCountableDispersionSet (RayExtension X) := by
  intro h
  obtain ⟨D, hDc, hDt⟩ := h.exists_set
  have hpre : (RayExtension.inr (X := X) ⁻¹' D).Countable :=
    hDc.preimage RayExtension.inr_injective
  have hnotu : (RayExtension.inr (X := X) ⁻¹' D)ᶜ.Infinite := by
    intro hfin
    have hall : (Set.univ : Set ℝ).Countable := by
      have : (Set.univ : Set ℝ) = (RayExtension.inr (X := X) ⁻¹' D) ∪
          (RayExtension.inr (X := X) ⁻¹' D)ᶜ := (union_compl_self _).symm
      rw [this]
      exact hpre.union hfin.countable
    exact not_countable (α := ℝ) (countable_univ_iff.1 hall)
  obtain ⟨r₁, hr₁, r₂, hr₂, hne⟩ := hnotu.nontrivial
  have hpair_sub : ({RayExtension.inr r₁, RayExtension.inr r₂} : Set (RayExtension X)) ⊆ Dᶜ := by
    rintro z (rfl | rfl) <;> assumption
  have hpair_conn : IsPreconnected ({RayExtension.inr r₁, RayExtension.inr r₂} :
      Set (RayExtension X)) := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hspec : RayExtension.inr (X := X) r₂ ⤳ RayExtension.inr r₁ := by
        rw [specializes_iff_forall_open]
        intro U hUo hr₁U
        obtain ⟨a, har₁, hasub⟩ := hUo.2.1 r₁ hr₁U
        exact hasub r₂ (har₁.trans hlt)
      rw [pair_comm]
      exact isPreconnected_pair_of_specializes hspec
    · have hspec : RayExtension.inr (X := X) r₁ ⤳ RayExtension.inr r₂ := by
        rw [specializes_iff_forall_open]
        intro U hUo hr₂U
        obtain ⟨a, har₂, hasub⟩ := hUo.2.1 r₂ hr₂U
        exact hasub r₁ (har₂.trans hgt)
      exact isPreconnected_pair_of_specializes hspec
  have hss := hDt _ hpair_sub hpair_conn
  exact hne (RayExtension.inr_injective (hss (Or.inl rfl) (Or.inr rfl)))

theorem ray_coherentSpace {X : Type*} [TopologicalSpace X] [CoherentSpace X] :
    CoherentSpace (RayExtension X) := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  by_cases h1 : ∃ r : ℝ, RayExtension.inr (X := X) r ∈ K₁
  · by_cases h2 : ∃ r : ℝ, RayExtension.inr (X := X) r ∈ K₂
    · -- Both saturated compact sets meet `ℝ`, so each is `rayClosedTail aᵢ`!
      have htail : ∀ K : Set (RayExtension X), IsCompact K → IsSaturated K →
          (∃ r : ℝ, RayExtension.inr r ∈ K) → ∃ a : ℝ, K = rayClosedTail a := by
        intro K hKc hKs ⟨r₀, hr₀⟩
        have hSnonemp : (RayExtension.inr (X := X) ⁻¹' K).Nonempty := ⟨r₀, hr₀⟩
        have hbdd : BddBelow (RayExtension.inr (X := X) ⁻¹' K) := by
          by_contra hnot
          obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
            (fun r : RayExtension.inr (X := X) ⁻¹' K ↦ RayExtension.ray r.val)
            (fun r ↦ RayExtension.isOpen_ray r.val) (fun z hz ↦ by
              cases z with
              | inl x => exact mem_iUnion.2 ⟨⟨r₀, hr₀⟩, trivial⟩
              | inr r =>
                have : ∃ s ∈ RayExtension.inr (X := X) ⁻¹' K, s < r := by
                  by_contra hall; push Not at hall
                  exact hnot ⟨r, hall⟩
                obtain ⟨s, hs, hsr⟩ := this
                exact mem_iUnion.2 ⟨⟨s, hs⟩, hsr⟩)
          have hfin : (t.image Subtype.val : Set ℝ).Finite := (t.image Subtype.val).finite_toSet
          by_cases hte : t.Nonempty
          · obtain ⟨m, hm⟩ := Finset.exists_min_image t Subtype.val hte
            have hm_mem : RayExtension.inr (X := X) m.val ∈
                ⋃ r ∈ t, RayExtension.ray (X := X) r.val := ht m.property
            obtain ⟨r, hrt, hrm⟩ := mem_iUnion₂.1 hm_mem
            change r.val < m.val at hrm
            exact (hm.2 r hrt).not_gt hrm
          · rw [Finset.not_nonempty_iff_eq_empty.1 hte] at ht
            simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
                mem_empty_iff_false] using ht hr₀
        let a := sInf (RayExtension.inr (X := X) ⁻¹' K)
        have haK : RayExtension.inr (X := X) a ∈ K := by
          by_contra hnot
          obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
            (fun r : RayExtension.inr (X := X) ⁻¹' K ↦ RayExtension.ray r.val)
            (fun r ↦ RayExtension.isOpen_ray r.val) (fun z hz ↦ by
              cases z with
              | inl x => exact mem_iUnion.2 ⟨⟨r₀, hr₀⟩, trivial⟩
              | inr r =>
                have har : a < r := lt_of_le_of_ne (csInf_le hbdd hz) (fun h ↦ hnot (h ▸ hz))
                obtain ⟨s, hs, hsr⟩ := exists_lt_of_csInf_lt hSnonemp har
                exact mem_iUnion.2 ⟨⟨s, hs⟩, hsr⟩)
          by_cases hte : t.Nonempty
          · obtain ⟨m, hm⟩ := Finset.exists_min_image t Subtype.val hte
            obtain ⟨r, hrt, hrm⟩ := mem_iUnion₂.1 (ht m.property)
            change r.val < m.val at hrm
            exact (hm.2 r hrt).not_gt hrm
          · rw [Finset.not_nonempty_iff_eq_empty.1 hte] at ht
            simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
                mem_empty_iff_false] using ht hr₀
        refine ⟨a, ?_⟩
        ext z
        cases z with
        | inl x =>
          refine ⟨fun _ ↦ trivial, fun _ ↦ isSaturated_mem_of_specializes hKs ?_ haK⟩
          change RayExtension.inl x ⤳ RayExtension.inr a
          rw [specializes_iff_forall_open]
          intro U hUo haU
          exact hUo.2.2 ⟨a, haU⟩ x
        | inr r =>
          constructor
          · intro hrK; exact csInf_le hbdd hrK
          · intro har
            rcases eq_or_lt_of_le (show a ≤ r from har) with rfl | hlt
            · exact haK
            · refine isSaturated_mem_of_specializes hKs ?_ haK
              change RayExtension.inr r ⤳ RayExtension.inr a
              rw [specializes_iff_forall_open]
              intro U hUo haU
              obtain ⟨b, hba, hbsub⟩ := hUo.2.1 a haU
              exact hbsub r (hba.trans hlt)
      obtain ⟨a₁, rfl⟩ := htail K₁ hK₁ hS₁ h1
      obtain ⟨a₂, rfl⟩ := htail K₂ hK₂ hS₂ h2
      have heq : rayClosedTail (X := X) a₁ ∩ rayClosedTail a₂ = rayClosedTail (max a₁ a₂) := by
        ext z
        cases z with
        | inl x => change (True ∧ True) ↔ True; simp only [and_self]
        | inr r => change (a₁ ≤ r ∧ a₂ ≤ r) ↔ max a₁ a₂ ≤ r; exact max_le_iff.symm
      rw [heq]
      exact ray_isCompact_closedTail _
    · push Not at h2
      obtain ⟨r₁, hr₁⟩ := h1
      have hsub : K₂ ⊆ K₁ := fun z hz ↦ by
        cases z with
        | inr r => exact (h2 r hz).elim
        | inl x =>
          refine isSaturated_mem_of_specializes hS₁ ?_ hr₁
          change RayExtension.inl x ⤳ RayExtension.inr r₁
          rw [specializes_iff_forall_open]
          intro U hUo hr₁U
          exact hUo.2.2 ⟨r₁, hr₁U⟩ x
      rw [inter_eq_right.2 hsub]
      exact hK₂
  · push Not at h1
    by_cases h2 : ∃ r : ℝ, RayExtension.inr (X := X) r ∈ K₂
    · obtain ⟨r₂, hr₂⟩ := h2
      have hsub : K₁ ⊆ K₂ := fun z hz ↦ by
        cases z with
        | inr r => exact (h1 r hz).elim
        | inl x =>
          refine isSaturated_mem_of_specializes hS₂ ?_ hr₂
          change RayExtension.inl x ⤳ RayExtension.inr r₂
          rw [specializes_iff_forall_open]
          intro U hUo hr₂U
          exact hUo.2.2 ⟨r₂, hr₂U⟩ x
      rw [inter_eq_left.2 hsub]
      exact hK₁
    · push Not at h2
      have heq1 : K₁ = RayExtension.inl '' (RayExtension.inl ⁻¹' K₁) := by
        ext z
        cases z with
        | inl x => exact ⟨fun hx ↦ ⟨x, hx, rfl⟩, fun ⟨_, hx, h⟩ ↦ RayExtension.inl_injective h ▸ hx⟩
        | inr r => exact ⟨fun hr ↦ (h1 r hr).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      have heq2 : K₂ = RayExtension.inl '' (RayExtension.inl ⁻¹' K₂) := by
        ext z
        cases z with
        | inl x => exact ⟨fun hx ↦ ⟨x, hx, rfl⟩, fun ⟨_, hx, h⟩ ↦ RayExtension.inl_injective h ▸ hx⟩
        | inr r => exact ⟨fun hr ↦ (h2 r hr).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      have hKc1 : IsCompact (RayExtension.inl ⁻¹' K₁) := by
        rw [RayExtension.isOpenEmbedding_inl.isInducing.isCompact_iff, ← heq1]; exact hK₁
      have hKc2 : IsCompact (RayExtension.inl ⁻¹' K₂) := by
        rw [RayExtension.isOpenEmbedding_inl.isInducing.isCompact_iff, ← heq2]; exact hK₂
      have hKs1 : IsSaturated (RayExtension.inl ⁻¹' K₁) :=
        isSaturated_preimage RayExtension.continuous_inl hS₁
      have hKs2 : IsSaturated (RayExtension.inl ⁻¹' K₂) :=
        isSaturated_preimage RayExtension.continuous_inl hS₂
      have hinter : IsCompact ((RayExtension.inl ⁻¹' K₁) ∩ (RayExtension.inl ⁻¹' K₂)) :=
        CoherentSpace.isCompact_inter _ _ hKc1 hKs1 hKc2 hKs2
      rw [heq1, heq2, ← image_inter RayExtension.inl_injective]
      exact hinter.image RayExtension.continuous_inl

theorem ray_secondCountableTopology {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] : SecondCountableTopology (RayExtension X) := by
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := TopologicalSpace.exists_countable_basis X
  have hbasis : IsTopologicalBasis (((fun U ↦ RayExtension.inl '' U) '' ℬ) ∪
      range (fun q : ℚ ↦ RayExtension.ray (X := X) (q : ℝ))) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨U, hUℬ, rfl⟩ | ⟨q, rfl⟩)
      · exact RayExtension.isOpenEmbedding_inl.isOpenMap U (hℬb.isOpen hUℬ)
      · exact RayExtension.isOpen_ray (q : ℝ)
    · intro z W hzW hWo
      cases z with
      | inl x =>
        obtain ⟨U, hUℬ, hxU, hUW⟩ := hℬb.isOpen_iff.1 hWo.1 x hzW
        exact ⟨RayExtension.inl '' U, Or.inl ⟨U, hUℬ, rfl⟩, ⟨x, hxU, rfl⟩,
          image_subset_iff.2 hUW⟩
      | inr r =>
        obtain ⟨a, har, hasub⟩ := hWo.2.1 r hzW
        obtain ⟨q, haq, hqr⟩ := exists_rat_btwn har
        refine ⟨RayExtension.ray (q : ℝ), Or.inr ⟨q, rfl⟩, show (q : ℝ) < r from hqr,
          fun w hw ↦ ?_⟩
        cases w with
        | inl x => exact hWo.2.2 ⟨r, hzW⟩ x
        | inr s => exact hasub s (haq.trans hw)
  exact ⟨⟨_, (hℬc.image _).union (countable_range _), hbasis.eq_generateFrom⟩⟩

theorem ray_locallyCompactSpace {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X] :
    LocallyCompactSpace (RayExtension X) := by
  refine ⟨fun z s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hzU⟩ := mem_nhds_iff.1 hs
  cases z with
  | inl x =>
    obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
      (LocallyCompactSpace.local_compact_nhds x (RayExtension.inl ⁻¹' U) (hUo.1.mem_nhds hzU))
    exact ⟨RayExtension.inl '' K,
      RayExtension.isOpenEmbedding_inl.image_mem_nhds.2 hKnhds,
      (image_subset_iff.2 hKsub).trans hUs, hKc.image RayExtension.continuous_inl⟩
  | inr r =>
    obtain ⟨a, har, hasub⟩ := hUo.2.1 r hzU
    let c := (a + r) / 2
    refine ⟨rayClosedTail c, ?_, fun w hw ↦ hUs ?_, ray_isCompact_closedTail c⟩
    · refine mem_of_superset
        ((RayExtension.isOpen_ray c).mem_nhds (show c < r by dsimp only [c]; linarith))
        fun w hw ↦ ?_
      cases w with
      | inl x => trivial
      | inr s => exact le_of_lt (show c < s from hw)
    · cases w with
      | inl x => exact hUo.2.2 ⟨r, hzU⟩ x
      | inr s => exact hasub s (by change c ≤ s at hw; dsimp only [c] at hw; linarith)

theorem ray_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (RayExtension X) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | inl x =>
    refine ⟨rayClosedTail 0, ray_isCompact_closedTail 0, ?_⟩
    refine mem_of_superset
      (RayExtension.isOpenEmbedding_inl.isOpen_range.mem_nhds ⟨x, rfl⟩) ?_
    rintro _ ⟨y, rfl⟩
    trivial
  | inr r =>
    refine ⟨rayClosedTail (r - 1), ray_isCompact_closedTail (r - 1), ?_⟩
    refine mem_of_superset
      ((RayExtension.isOpen_ray (r - 1)).mem_nhds (show r - 1 < r by linarith))
      fun w hw ↦ ?_
    cases w with
    | inl x => trivial
    | inr s => exact le_of_lt (show r - 1 < s from hw)

theorem ray_not_locallyCompactSpace {X : Type*} [TopologicalSpace X]
    (hX : ¬WeaklyLocallyCompactSpace X) : ¬LocallyCompactSpace (RayExtension X) := by
  intro h
  apply hX
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
    LocallyCompactSpace.local_compact_nhds (RayExtension.inl x)
      (range (RayExtension.inl : X → RayExtension X))
      (RayExtension.isOpenEmbedding_inl.isOpen_range.mem_nhds ⟨x, rfl⟩)
  have hKeq : RayExtension.inl '' (RayExtension.inl ⁻¹' K) = K :=
    image_preimage_eq_iff.2 hKsub
  refine ⟨RayExtension.inl ⁻¹' K, ?_,
    RayExtension.continuous_inl.continuousAt.preimage_mem_nhds hKnhds⟩
  rw [RayExtension.isOpenEmbedding_inl.isInducing.isCompact_iff, hKeq]
  exact hKc

end OpenNatAndRayHelpers

namespace OpenNatSierpinskiCircleClosures

private theorem sierpinskiCircle_secondCountable : SecondCountableTopology SierpinskiCircle := by
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := TopologicalSpace.exists_countable_basis Circle
  let ℬ' : Set (Set SierpinskiCircle) :=
    ((fun U ↦ SierpinskiCircle.of '' U) '' ℬ) ∪
      ((fun U ↦ insert SierpinskiCircle.dup (SierpinskiCircle.of '' U)) ''
        {U ∈ ℬ | (-1 : Circle) ∈ U})
  have hbasis : IsTopologicalBasis ℬ' := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨U, hUℬ, rfl⟩ | ⟨U, ⟨hUℬ, h1U⟩, rfl⟩)
      · exact SierpinskiCircle.isOpenEmbedding_of.isOpenMap U (hℬb.isOpen hUℬ)
      · refine ⟨?_, fun _ ↦ Or.inr ⟨-1, h1U, rfl⟩⟩
        have hpre : SierpinskiCircle.of ⁻¹'
            insert SierpinskiCircle.dup (SierpinskiCircle.of '' U) = U := by
          ext z; simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image,
              SierpinskiCircle.of.injEq, exists_eq_right, false_or]
        rw [hpre]
        exact hℬb.isOpen hUℬ
    · intro z W hzW hWo
      cases z with
      | of c =>
        obtain ⟨U, hUℬ, hcU, hUW⟩ := hℬb.isOpen_iff.1 hWo.1 c hzW
        exact ⟨SierpinskiCircle.of '' U, Or.inl ⟨U, hUℬ, rfl⟩, ⟨c, hcU, rfl⟩,
          image_subset_iff.2 hUW⟩
      | dup =>
        have h1W : (-1 : Circle) ∈ SierpinskiCircle.of ⁻¹' W := hWo.2 hzW
        obtain ⟨U, hUℬ, h1U, hUW⟩ := hℬb.isOpen_iff.1 hWo.1 (-1) h1W
        refine ⟨insert SierpinskiCircle.dup (SierpinskiCircle.of '' U),
          Or.inr ⟨U, ⟨hUℬ, h1U⟩, rfl⟩, Or.inl rfl, ?_⟩
        rintro _ (rfl | ⟨c, hcU, rfl⟩)
        · exact hzW
        · exact hUW hcU
  exact ⟨⟨ℬ', (hℬc.image _).union ((hℬc.mono fun _ h ↦ And.left h).image _),
    hbasis.eq_generateFrom⟩⟩

private theorem sierpinskiCircle_locallyCompact : LocallyCompactSpace SierpinskiCircle := by
  refine ⟨fun z s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hzU⟩ := mem_nhds_iff.1 hs
  cases z with
  | of c =>
    obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds c (SierpinskiCircle.of ⁻¹' U) (hUo.1.mem_nhds hzU)
    exact ⟨SierpinskiCircle.of '' K,
      SierpinskiCircle.isOpenEmbedding_of.image_mem_nhds.2 hKnhds,
      (image_subset_iff.2 hKsub).trans hUs, hKc.image SierpinskiCircle.continuous_of⟩
  | dup =>
    have h1U : (-1 : Circle) ∈ SierpinskiCircle.of ⁻¹' U := hUo.2 hzU
    obtain ⟨K, hKnhds, hKsub, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds (-1 : Circle) (SierpinskiCircle.of ⁻¹' U)
        (hUo.1.mem_nhds h1U)
    obtain ⟨V, hVK, hVo, h1V⟩ := mem_nhds_iff.1 hKnhds
    refine ⟨insert SierpinskiCircle.dup (SierpinskiCircle.of '' K), ?_,
      fun w hw ↦ hUs ?_,
      (hKc.image SierpinskiCircle.continuous_of).insert SierpinskiCircle.dup⟩
    · refine mem_of_superset (IsOpen.mem_nhds (s := insert SierpinskiCircle.dup
          (SierpinskiCircle.of '' V)) ?_ (Or.inl rfl)) ?_
      · refine ⟨?_, fun _ ↦ Or.inr ⟨-1, h1V, rfl⟩⟩
        have hpre : SierpinskiCircle.of ⁻¹'
            insert SierpinskiCircle.dup (SierpinskiCircle.of '' V) = V := by
          ext c; simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image,
              SierpinskiCircle.of.injEq, exists_eq_right, false_or]
        rw [hpre]; exact hVo
      · exact insert_subset_insert (image_mono hVK)
    · rcases hw with rfl | ⟨c, hcK, rfl⟩
      · exact hzU
      · exact hKsub hcK

private theorem sierpinskiCircle_coherent : CoherentSpace SierpinskiCircle := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hof : ∀ K : Set SierpinskiCircle, IsCompact K → IsSaturated K →
      IsCompact (SierpinskiCircle.of ⁻¹' K) := by
    intro K hKc hKs
    by_cases hd : SierpinskiCircle.dup ∈ K
    · -- `SierpinskiCircle.retract` maps `K` continuously onto `of ⁻¹' K`!
      have himg : SierpinskiCircle.retract '' K = SierpinskiCircle.of ⁻¹' K := by
        ext c
        constructor
        · rintro ⟨w, hwK, rfl⟩
          cases w with
          | of z => exact hwK
          | dup =>
            refine OpenNatAndRayHelpers.isSaturated_mem_of_specializes hKs ?_ hwK
            rw [specializes_iff_forall_open]
            intro U hUo hdU
            exact hUo.2 hdU
        · intro hc
          exact ⟨SierpinskiCircle.of c, hc, rfl⟩
      rw [← himg]
      exact hKc.image SierpinskiCircle.continuous_retract
    · have hKeq : SierpinskiCircle.of '' (SierpinskiCircle.of ⁻¹' K) = K := by
        ext w; cases w with | of c => simp | dup => simp [hd]
      rw [SierpinskiCircle.isOpenEmbedding_of.isInducing.isCompact_iff, hKeq]
      exact hKc
  have hinter : IsCompact ((SierpinskiCircle.of ⁻¹' K₁) ∩ (SierpinskiCircle.of ⁻¹' K₂)) :=
    (hof K₁ hK₁ hS₁).inter (hof K₂ hK₂ hS₂)
  have hsub : K₁ ∩ K₂ ⊆ insert SierpinskiCircle.dup
      (SierpinskiCircle.of '' ((SierpinskiCircle.of ⁻¹' K₁) ∩ (SierpinskiCircle.of ⁻¹' K₂))) := by
    rintro w ⟨hw1, hw2⟩
    cases w with
    | dup => exact Or.inl rfl
    | of c => exact Or.inr ⟨c, ⟨hw1, hw2⟩, rfl⟩
  by_cases hd : SierpinskiCircle.dup ∈ K₁ ∩ K₂
  · have heq : K₁ ∩ K₂ = insert SierpinskiCircle.dup
        (SierpinskiCircle.of '' ((SierpinskiCircle.of ⁻¹' K₁) ∩ (SierpinskiCircle.of ⁻¹' K₂))) := by
      refine Subset.antisymm hsub ?_
      rintro w (rfl | ⟨c, ⟨hc1, hc2⟩, rfl⟩)
      · exact hd
      · exact ⟨hc1, hc2⟩
    rw [heq]
    exact (hinter.image SierpinskiCircle.continuous_of).insert SierpinskiCircle.dup
  · have heq : K₁ ∩ K₂ =
        SierpinskiCircle.of '' ((SierpinskiCircle.of ⁻¹' K₁) ∩ (SierpinskiCircle.of ⁻¹' K₂)) := by
      ext w
      cases w with
      | dup => simp only [hd, mem_image, mem_inter_iff, mem_preimage, reduceCtorEq, and_false,
          exists_const]
      | of c => simp only [mem_inter_iff, mem_image, mem_preimage, SierpinskiCircle.of.injEq,
          exists_eq_right]
    rw [heq]
    exact hinter.image SierpinskiCircle.continuous_of

theorem mk_eq_continuum : #OpenNatSierpinskiCircle = 𝔠 := by
  have hcircle : #Circle = 𝔠 := by
    refine le_antisymm ?_ ?_
    · calc #Circle ≤ #ℂ := Cardinal.mk_subtype_le _
        _ = 𝔠 := by
          have e : ℂ ≃ ℝ × ℝ := Complex.equivRealProd
          rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          exact Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    · let f : Ioo (0 : ℝ) 1 → Circle := fun t ↦
        ⟨⟨t.val, Real.sqrt (1 - t.val ^ 2)⟩, by
          simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
            Metric.mem_sphere, dist_zero_right, Complex.norm_def, Complex.normSq_mk]
          have h1 : 0 ≤ 1 - t.val ^ 2 := by nlinarith [t.property.1, t.property.2]
          rw [Real.mul_self_sqrt h1]
          simp only [Real.sqrt_eq_one]; ring⟩
      have hinj : Injective f := fun a b h ↦ by
        have hre := congrArg (fun c : Circle ↦ (c : ℂ).re) h
        exact Subtype.ext hre
      have hIoo : #(Ioo (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ioo_real zero_lt_one
      rw [← hIoo]
      exact Cardinal.mk_le_of_injective hinj
  have hsc : #SierpinskiCircle = 𝔠 := by
    have e : SierpinskiCircle ≃ Option Circle :=
      { toFun := fun | .dup => Option.none | .of c => Option.some c
        invFun := fun | Option.none => .dup | Option.some c => .of c
        left_inv := fun | .dup => rfl | .of _ => rfl
        right_inv := fun | Option.none => rfl | Option.some _ => rfl }
    rw [Cardinal.mk_congr e, Cardinal.mk_option, hcircle]
    exact Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)
  change #(SierpinskiCircle ⊕ ℕ) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, hsc, Cardinal.mk_nat]
  exact Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le

theorem secondCountableTopology : SecondCountableTopology OpenNatSierpinskiCircle :=
  let _ : SecondCountableTopology SierpinskiCircle := sierpinskiCircle_secondCountable
  OpenNatAndRayHelpers.openNat_secondCountableTopology

theorem sigmaCompactSpace : SigmaCompactSpace OpenNatSierpinskiCircle :=
  OpenNatAndRayHelpers.openNat_sigmaCompactSpace

theorem locallyCompactSpace : LocallyCompactSpace OpenNatSierpinskiCircle :=
  let _ : LocallyCompactSpace SierpinskiCircle := sierpinskiCircle_locallyCompact
  OpenNatAndRayHelpers.openNat_locallyCompactSpace

theorem coherentSpace : CoherentSpace OpenNatSierpinskiCircle :=
  let _ : CoherentSpace SierpinskiCircle := sierpinskiCircle_coherent
  OpenNatAndRayHelpers.openNat_coherentSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace OpenNatSierpinskiCircle :=
  OpenNatAndRayHelpers.openNat_not_locallyRelativelyCompactSpace

theorem not_semiregularSpace : ¬SemiregularSpace OpenNatSierpinskiCircle :=
  OpenNatAndRayHelpers.openNat_not_semiregularSpace

theorem not_anticompactSpace : ¬AnticompactSpace OpenNatSierpinskiCircle := by
  have : Infinite Circle := Infinite.of_injective (fun n : ℕ ↦
      (⟨⟨1 / ((n : ℝ) + 2), Real.sqrt (1 - (1 / ((n : ℝ) + 2)) ^ 2)⟩, by
        simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
          Metric.mem_sphere, dist_zero_right, Complex.norm_def, Complex.normSq_mk]
        have hpos : (0 : ℝ) < (n : ℝ) + 2 := by positivity
        have hlt : 1 / ((n : ℝ) + 2) < 1 := by rw [div_lt_one hpos]; linarith
        have h1 : 0 ≤ 1 - (1 / ((n : ℝ) + 2)) ^ 2 := by nlinarith [div_nonneg zero_le_one hpos.le]
        rw [Real.mul_self_sqrt h1, Real.sqrt_eq_one]
        field_simp
        ring⟩ : Circle)) (fun a b h ↦ by
      have hre : (1 : ℝ) / ((a : ℝ) + 2) = 1 / ((b : ℝ) + 2) :=
        congrArg (fun c : Circle ↦ (c : ℂ).re) h
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have hmul := (div_eq_div_iff ha.ne' hb.ne').1 hre
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith))
  have : Infinite SierpinskiCircle :=
    Infinite.of_injective SierpinskiCircle.of SierpinskiCircle.of_injective
  exact OpenNatAndRayHelpers.openNat_not_anticompactSpace

private theorem sierpinskiCircle_not_preirreducible : ¬PreirreducibleSpace SierpinskiCircle := by
  intro h
  obtain ⟨U, V, hUo, hVo, h1U, hm1V, hUV⟩ := t2_separation (show (1 : Circle) ≠ -1 by
    intro heq
    have : ((1 : Circle) : ℂ) = ((-1 : Circle) : ℂ) := congrArg Subtype.val heq
    norm_num at this)
  obtain ⟨_, -, ⟨x, hxU, rfl⟩, ⟨y, hyV, hyx⟩⟩ := h.isPreirreducible_univ _ _
    (SierpinskiCircle.isOpenEmbedding_of.isOpenMap U hUo)
    (SierpinskiCircle.isOpenEmbedding_of.isOpenMap V hVo)
    ⟨SierpinskiCircle.of 1, trivial, 1, h1U, rfl⟩
    ⟨SierpinskiCircle.of (-1), trivial, -1, hm1V, rfl⟩
  exact hUV.le_bot ⟨hxU, SierpinskiCircle.of_injective hyx ▸ hyV⟩

theorem not_preirreducibleSpace : ¬PreirreducibleSpace OpenNatSierpinskiCircle :=
  OpenNatAndRayHelpers.openNat_not_preirreducibleSpace sierpinskiCircle_not_preirreducible

theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenNatSierpinskiCircle :=
  OpenNatAndRayHelpers.openNat_not_extremallyDisconnected sierpinskiCircle_not_preirreducible

theorem not_isMeagre_univ : ¬IsMeagre (Set.univ : Set OpenNatSierpinskiCircle) := by
  have hcircle : ¬IsMeagre (Set.univ : Set Circle) := by
    intro hm
    have hd : Dense (Set.univ : Set Circle)ᶜ := dense_of_mem_residual hm
    obtain ⟨c, hc⟩ := hd.nonempty
    exact hc (mem_univ c)
  have hsc : ¬IsMeagre (Set.univ : Set SierpinskiCircle) :=
    OpenNatAndRayHelpers.not_isMeagre_univ_of_isOpenEmbedding
      SierpinskiCircle.isOpenEmbedding_of hcircle
  exact OpenNatAndRayHelpers.not_isMeagre_univ_of_isOpenEmbedding
    OpenNatExtension.isOpenEmbedding_inl hsc

theorem hasCountableDispersionSet : HasCountableDispersionSet OpenNatSierpinskiCircle := by
  classical
  let Qre : Set Circle := {c : Circle | ∃ q : ℚ, (c : ℂ).re = q}
  let Qim : Set Circle := {c : Circle | ∃ q : ℚ, (c : ℂ).im = q}
  have hQre_c : Qre.Countable := by
    have hEq : Qre = ⋃ q : ℚ, {c : Circle | (c : ℂ).re = q} := by ext c; simp only [mem_ofPred_eq,
        mem_iUnion, Qre]
    rw [hEq]
    refine countable_iUnion fun q ↦ Set.Finite.countable ?_
    refine Set.Finite.of_finite_image (f := fun c : Circle ↦ decide (0 ≤ (c : ℂ).im))
      (Set.toFinite _) ?_
    intro c₁ hc₁ c₂ hc₂ hdec
    have hre : (c₁ : ℂ).re = (c₂ : ℂ).re := hc₁.trans hc₂.symm
    have hn1 : (c₁ : ℂ).re ^ 2 + (c₁ : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (c₁ : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      linarith
    have hn2 : (c₂ : ℂ).re ^ 2 + (c₂ : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (c₂ : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      linarith
    have himsq : (c₁ : ℂ).im ^ 2 = (c₂ : ℂ).im ^ 2 := by rw [hre] at hn1; linarith
    have him : (c₁ : ℂ).im = (c₂ : ℂ).im := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 himsq with h | h
      · exact h
      · change decide (0 ≤ (c₁ : ℂ).im) = decide (0 ≤ (c₂ : ℂ).im) at hdec
        by_cases h1 : 0 ≤ (c₁ : ℂ).im
        · have h2 : 0 ≤ (c₂ : ℂ).im := of_decide_eq_true (hdec.symm.trans (decide_eq_true h1))
          linarith
        · have h2 : ¬0 ≤ (c₂ : ℂ).im := fun h2 ↦
            h1 (of_decide_eq_true (hdec.trans (decide_eq_true h2)))
          linarith
    exact Subtype.ext (Complex.ext hre him)
  have hQim_c : Qim.Countable := by
    have hEq : Qim = ⋃ q : ℚ, {c : Circle | (c : ℂ).im = q} := by ext c; simp only [mem_ofPred_eq,
        mem_iUnion, Qim]
    rw [hEq]
    refine countable_iUnion fun q ↦ Set.Finite.countable ?_
    refine Set.Finite.of_finite_image (f := fun c : Circle ↦ decide (0 ≤ (c : ℂ).re))
      (Set.toFinite _) ?_
    intro c₁ hc₁ c₂ hc₂ hdec
    have him : (c₁ : ℂ).im = (c₂ : ℂ).im := hc₁.trans hc₂.symm
    have hn1 : (c₁ : ℂ).re ^ 2 + (c₁ : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (c₁ : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      linarith
    have hn2 : (c₂ : ℂ).re ^ 2 + (c₂ : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (c₂ : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      linarith
    have hresq : (c₁ : ℂ).re ^ 2 = (c₂ : ℂ).re ^ 2 := by rw [him] at hn1; linarith
    have hre : (c₁ : ℂ).re = (c₂ : ℂ).re := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 hresq with h | h
      · exact h
      · change decide (0 ≤ (c₁ : ℂ).re) = decide (0 ≤ (c₂ : ℂ).re) at hdec
        by_cases h1 : 0 ≤ (c₁ : ℂ).re
        · have h2 : 0 ≤ (c₂ : ℂ).re := of_decide_eq_true (hdec.symm.trans (decide_eq_true h1))
          linarith
        · have h2 : ¬0 ≤ (c₂ : ℂ).re := fun h2 ↦
            h1 (of_decide_eq_true (hdec.trans (decide_eq_true h2)))
          linarith
    exact Subtype.ext (Complex.ext hre him)
  let D : Set OpenNatSierpinskiCircle :=
    range OpenNatExtension.inr ∪ {OpenNatExtension.inl SierpinskiCircle.dup} ∪
      (fun c ↦ OpenNatExtension.inl (SierpinskiCircle.of c)) '' (Qre ∪ Qim)
  refine ⟨D, ((countable_range _).union (countable_singleton _)).union
    ((hQre_c.union hQim_c).image _), ?_⟩
  intro s hs hconn x hx y hy
  by_contra hne
  have hmem_of : ∀ z ∈ s, ∃ c : Circle, z = OpenNatExtension.inl (SierpinskiCircle.of c) := by
    intro z hz
    cases z with
    | inr n => exact ((hs hz) (Or.inl (Or.inl ⟨n, rfl⟩))).elim
    | inl w =>
      cases w with
      | dup => exact ((hs hz) (Or.inl (Or.inr rfl))).elim
      | of c => exact ⟨c, rfl⟩
  obtain ⟨c₁, rfl⟩ := hmem_of x hx
  obtain ⟨c₂, rfl⟩ := hmem_of y hy
  have hcne : c₁ ≠ c₂ := fun h ↦ hne (h ▸ rfl)
  have hpre_conn : IsPreconnected (SierpinskiCircle.of ⁻¹' (OpenNatExtension.inl ⁻¹' s)) := by
    have hemb : IsEmbedding (OpenNatExtension.inl ∘ SierpinskiCircle.of) :=
      OpenNatExtension.isOpenEmbedding_inl.isEmbedding.comp
        SierpinskiCircle.isOpenEmbedding_of.isEmbedding
    rw [← hemb.isInducing.isPreconnected_image]
    have himg : (OpenNatExtension.inl ∘ SierpinskiCircle.of) ''
        (SierpinskiCircle.of ⁻¹' (OpenNatExtension.inl ⁻¹' s)) = s := by
      ext z; constructor
      · rintro ⟨c, hc, rfl⟩; exact hc
      · intro hz; obtain ⟨c, rfl⟩ := hmem_of z hz; exact ⟨c, hz, rfl⟩
    rw [himg]; exact hconn
  have hsep : ∀ (f : Circle → ℝ), Continuous f → f c₁ ≠ f c₂ →
      (∀ c ∈ SierpinskiCircle.of ⁻¹' (OpenNatExtension.inl ⁻¹' s), ∀ q : ℚ, f c ≠ q) → False := by
    intro f hf hne_f hnoq
    obtain ⟨q, hq⟩ : ∃ q : ℚ, (f c₁ < q ∧ (q : ℝ) < f c₂) ∨ (f c₂ < q ∧ (q : ℝ) < f c₁) := by
      rcases lt_or_gt_of_ne hne_f with hlt | hgt
      · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt; exact ⟨q, Or.inl ⟨h1, h2⟩⟩
      · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hgt; exact ⟨q, Or.inr ⟨h1, h2⟩⟩
    let U : Set Circle := {c | f c < q}
    let V : Set Circle := {c | (q : ℝ) < f c}
    have hUo : IsOpen U := isOpen_lt hf continuous_const
    have hVo : IsOpen V := isOpen_lt continuous_const hf
    have hcov : SierpinskiCircle.of ⁻¹' (OpenNatExtension.inl ⁻¹' s) ⊆ U ∪ V := fun c hc ↦
      lt_or_gt_of_ne (hnoq c hc q)
    rcases hq with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain ⟨c, -, hcU, hcV⟩ := hpre_conn U V hUo hVo hcov ⟨c₁, hx, h1⟩ ⟨c₂, hy, h2⟩
      exact (lt_trans (show f c < q from hcU) (show (q : ℝ) < f c from hcV)).false
    · obtain ⟨c, -, hcU, hcV⟩ := hpre_conn U V hUo hVo hcov ⟨c₂, hy, h1⟩ ⟨c₁, hx, h2⟩
      exact (lt_trans (show f c < q from hcU) (show (q : ℝ) < f c from hcV)).false
  by_cases hre : (c₁ : ℂ).re ≠ (c₂ : ℂ).re
  · exact hsep (fun c ↦ (c : ℂ).re) (Complex.continuous_re.comp continuous_subtypeVal) hre
      fun c hc q hq ↦ (hs hc) (Or.inr ⟨c, Or.inl ⟨q, hq⟩, rfl⟩)
  · push Not at hre
    have him : (c₁ : ℂ).im ≠ (c₂ : ℂ).im := fun him ↦ hcne (Subtype.ext (Complex.ext hre him))
    exact hsep (fun c ↦ (c : ℂ).im) (Complex.continuous_im.comp continuous_subtypeVal) him
      fun c hc q hq ↦ (hs hc) (Or.inr ⟨c, Or.inr ⟨q, hq⟩, rfl⟩)

end OpenNatSierpinskiCircleClosures

namespace RayExtensionCombClosures

theorem mk_eq_continuum : #RayExtensionComb = 𝔠 := by
  change #(CombSpace ⊕ ℝ) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_real]
  have hle : #CombSpace ≤ 𝔠 := by
    calc #CombSpace ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real]
        simp only [Cardinal.lift_id]
        exact Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  exact Cardinal.add_eq_right Cardinal.aleph0_lt_continuum.le hle

theorem secondCountableTopology : SecondCountableTopology RayExtensionComb :=
  OpenNatAndRayHelpers.ray_secondCountableTopology

theorem sigmaCompactSpace : SigmaCompactSpace RayExtensionComb :=
  OpenNatAndRayHelpers.ray_sigmaCompactSpace

theorem locallyCompactSpace : LocallyCompactSpace RayExtensionComb :=
  OpenNatAndRayHelpers.ray_locallyCompactSpace

theorem coherentSpace : CoherentSpace RayExtensionComb :=
  have : CoherentSpace CombSpace := ⟨fun _ _ hK₁ _ hK₂ _ ↦ hK₁.inter hK₂⟩
  OpenNatAndRayHelpers.ray_coherentSpace

theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace RayExtensionComb :=
  OpenNatAndRayHelpers.ray_not_locallyRelativelyCompactSpace

theorem not_semiregularSpace : ¬SemiregularSpace RayExtensionComb :=
  OpenNatAndRayHelpers.ray_not_semiregularSpace

theorem not_anticompactSpace : ¬AnticompactSpace RayExtensionComb :=
  OpenNatAndRayHelpers.ray_not_anticompactSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RayExtensionComb :=
  OpenNatAndRayHelpers.ray_not_hasCountableDispersionSet

theorem not_isMeagre_univ : ¬IsMeagre (Set.univ : Set RayExtensionComb) := by
  have hcomb : ¬IsMeagre (Set.univ : Set CombSpace) := by
    intro hm
    have hd : Dense (Set.univ : Set CombSpace)ᶜ := dense_of_mem_residual hm
    obtain ⟨x, hx⟩ := hd.nonempty
    exact hx (mem_univ x)
  exact OpenNatAndRayHelpers.not_isMeagre_univ_of_isOpenEmbedding
    RayExtension.isOpenEmbedding_inl hcomb

end RayExtensionCombClosures

namespace RayExtensionBernsteinConeClosures

private theorem uniformCone_bernstein_secondCountable :
    SecondCountableTopology (UniformCone BernsteinPlane.carrier) := by
  have hmet : MetrizableSpace (UniformCone BernsteinPlane.carrier) :=
    UniformCone.metrizableSpace
  -- `UniformCone` is separable (dense image of countable dense `D ⊆ carrier` × `ℚ ∩ (0, 1]`).
  have hsep : SeparableSpace (UniformCone BernsteinPlane.carrier) := by
    obtain ⟨D, hDc, hDd⟩ :=
      (inferInstance : SeparableSpace BernsteinPlane.carrier).exists_countable_dense
    let Q : Set (Set.Ioc (0 : ℝ) 1) := {t | ∃ q : ℚ, (q : ℝ) = (t : ℝ)}
    have hQc : Q.Countable := by
      have : Countable ℚ := inferInstance
      refine (Function.Injective.countable (f := fun t : Q ↦
        Classical.choose t.property) (fun a b h ↦ Subtype.ext (Subtype.ext ?_))).to_set
      have ha := Classical.choose_spec a.property
      have hb := Classical.choose_spec b.property
      have h' : Classical.choose a.property = Classical.choose b.property := h
      rw [← ha, ← hb, h']
    let S : Set (UniformCone BernsteinPlane.carrier) :=
      insert UniformCone.apex ((fun p : BernsteinPlane.carrier × Set.Ioc (0 : ℝ) 1 ↦
        UniformCone.of p) '' (D ×ˢ Q))
    refine ⟨S, ((hDc.prod hQc).image _).insert _, ?_⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨z, hzU⟩
    cases z with
    | none => exact ⟨UniformCone.apex, hzU, Or.inl rfl⟩
    | some p =>
      rcases p with ⟨x, t⟩
      have hpre : IsOpen ((UniformCone.of (X := BernsteinPlane.carrier)) ⁻¹' U) :=
        hUo.preimage UniformCone.continuous_of
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, htV₂, hprod⟩ := isOpen_prod_iff.1 hpre x t hzU
      obtain ⟨d, hdV₁, hdD⟩ := hDd.inter_open_nonempty V₁ hV₁o ⟨x, hxV₁⟩
      obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hV₂o t htV₂
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show max (0 : ℝ) ((t : ℝ) - ε) < (t : ℝ) by
        exact max_lt t.property.1 (by linarith))
      let tq : Set.Ioc (0 : ℝ) 1 := ⟨(q : ℝ), lt_of_le_of_lt (le_max_left _ _) hq1,
        hq2.le.trans t.property.2⟩
      have htqV₂ : tq ∈ V₂ := hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hgt : (t : ℝ) - ε < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
        exact ⟨by dsimp only [tq]; linarith, by dsimp only [tq]; linarith⟩)
      exact ⟨UniformCone.of (d, tq), hprod ⟨hdV₁, htqV₂⟩, Or.inr ⟨(d, tq), ⟨hdD, q, rfl⟩, rfl⟩⟩
  let _ := hmet
  let _ := hsep
  let _ : MetricSpace (UniformCone BernsteinPlane.carrier) :=
    TopologicalSpace.metrizableSpaceMetric (UniformCone BernsteinPlane.carrier)
  exact UniformSpace.secondCountable_of_separable (UniformCone BernsteinPlane.carrier)

theorem mk_eq_continuum : #RayExtensionBernsteinCone = 𝔠 := by
  change #(UniformCone BernsteinPlane.carrier ⊕ ℝ) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_real]
  have hle : #(UniformCone BernsteinPlane.carrier) ≤ 𝔠 := by
    let f : UniformCone BernsteinPlane.carrier → Option (BernsteinPlane.carrier × ℝ) :=
      fun | Option.none => Option.none | Option.some p => Option.some (p.1, (p.2 : ℝ))
    have hinj : Injective f := by
      rintro (⟨⟩ | ⟨x₁, t₁⟩) (⟨⟩ | ⟨x₂, t₂⟩) h
      · rfl
      · dsimp only [f] at h; cases h
      · dsimp only [f] at h; cases h
      · dsimp only [f] at h
        have h1 := Option.some.inj h
        have h2 := Prod.mk.inj h1
        exact congrArg Option.some (Prod.ext h2.1 (Subtype.ext h2.2))
    refine (Cardinal.mk_le_of_injective hinj).trans ?_
    rw [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
      BernsteinPlane.cardinal_carrier, Cardinal.mk_real,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    exact (Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le
      (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)).le
  exact Cardinal.add_eq_right Cardinal.aleph0_lt_continuum.le hle

theorem secondCountableTopology : SecondCountableTopology RayExtensionBernsteinCone :=
  let _ : SecondCountableTopology (UniformCone BernsteinPlane.carrier) :=
    uniformCone_bernstein_secondCountable
  OpenNatAndRayHelpers.ray_secondCountableTopology

theorem sigmaCompactSpace : SigmaCompactSpace RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_sigmaCompactSpace

theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_weaklyLocallyCompactSpace

theorem not_locallyCompactSpace : ¬LocallyCompactSpace RayExtensionBernsteinCone := by
  refine OpenNatAndRayHelpers.ray_not_locallyCompactSpace fun hwlc ↦ ?_
  apply BernsteinPlane.not_weakly_locally_compact
  refine ⟨fun x ↦ ?_⟩
  let t1 : Set.Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
  obtain ⟨K, hKc, hKnhds⟩ := hwlc.exists_compact_mem_nhds (UniformCone.of (x, t1))
  let K' : Set (UniformCone BernsteinPlane.carrier) :=
    K ∩ {z | (1 / 2 : ℝ) ≤ UniformCone.height z}
  have hK'c : IsCompact K' :=
    hKc.inter_right (isClosed_le continuous_const UniformCone.continuous_height)
  let π : UniformCone BernsteinPlane.carrier → BernsteinPlane.carrier :=
    fun | .apex => x | .of p => p.1
  have hπc : ContinuousOn π K' := by
    intro z hz
    cases z with
    | none =>
      have h0 : (1 / 2 : ℝ) ≤ 0 := hz.2
      linarith
    | some p =>
      rcases p with ⟨y, t⟩
      have hcont : ContinuousAt π (UniformCone.of (y, t)) := by
        rw [ContinuousAt, tendsto_nhds]
        intro W hWo hyW
        have hU : IsOpen ((UniformCone.of (X := BernsteinPlane.carrier)) '' (W ×ˢ Set.univ)) :=
          UniformCone.isOpenEmbedding_of.isOpenMap _ (hWo.prod isOpen_univ)
        refine mem_of_superset (hU.mem_nhds ⟨(y, t), ⟨hyW, trivial⟩, rfl⟩) ?_
        rintro _ ⟨⟨w, s⟩, ⟨hwW, -⟩, rfl⟩
        exact hwW
      exact hcont.continuousWithinAt
  refine ⟨π '' K', hK'c.image_of_continuousOn hπc, ?_⟩
  have hnhds' : K' ∈ 𝓝 (UniformCone.of (x, t1)) :=
    inter_mem hKnhds (mem_of_superset
      ((isOpen_lt continuous_const UniformCone.continuous_height).mem_nhds
        (show (1 / 2 : ℝ) < 1 by norm_num))
      fun _ hz ↦ le_of_lt hz)
  have hpre : (fun y : BernsteinPlane.carrier ↦ UniformCone.of (y, t1)) ⁻¹' K' ∈ 𝓝 x :=
    (UniformCone.continuous_of.comp
      (continuous_id.prodMk continuous_const)).continuousAt.preimage_mem_nhds hnhds'
  exact mem_of_superset hpre fun y hy ↦ ⟨UniformCone.of (y, t1), hy, rfl⟩

theorem coherentSpace : CoherentSpace RayExtensionBernsteinCone :=
  let _ : MetrizableSpace (UniformCone BernsteinPlane.carrier) := UniformCone.metrizableSpace
  have : CoherentSpace (UniformCone BernsteinPlane.carrier) :=
    ⟨fun _ _ hK₁ _ hK₂ _ ↦ hK₁.inter hK₂⟩
  OpenNatAndRayHelpers.ray_coherentSpace

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_not_locallyRelativelyCompactSpace

theorem not_semiregularSpace : ¬SemiregularSpace RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_not_semiregularSpace

theorem not_anticompactSpace : ¬AnticompactSpace RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_not_anticompactSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RayExtensionBernsteinCone :=
  OpenNatAndRayHelpers.ray_not_hasCountableDispersionSet

end RayExtensionBernsteinConeClosures


end TopologyByExample.MediumCluster5MainClosures
