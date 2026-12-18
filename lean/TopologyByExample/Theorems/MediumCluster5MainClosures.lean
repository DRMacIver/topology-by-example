/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
import all TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import all TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.KhalimskySequenceInterval
public import TopologyByExample.Spaces.OpenNatSierpinskiCircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionComb
public import TopologyByExample.Spaces.ScatteredDoubleInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.SolomonVariantDouble

/-!
# Main-property closures for fifteen base spaces (medium cluster 5)

This file closes unknown main-property cells across fifteen base spaces:
* `TopologyByExample.ConeMrowkaQSet.Space`
* `TopologyByExample.ConeKunenLine.Space`
* `TopologyByExample.LuzinCombCompact.Space`
* `TopologyByExample.TychonoffCubeTwoToC.Space`
* `TopologyByExample.CompactSupercontinuumStar.Space`
* `TopologyByExample.BetaHalfLineHighWeightRemainder.Space`
* `TopologyByExample.BetaHalfLineIdentifiedPair.Space`
* `TopologyByExample.OpenNatSierpinskiCircle`
* `TopologyByExample.RayExtensionBernsteinCone`
* `TopologyByExample.RayExtensionComb`
* `TopologyByExample.KhalimskySequenceInterval`
* `TopologyByExample.ScatteredDoubleInterval`
* `TopologyByExample.ScatteredOmegaOneNatTail`
* `TopologyByExample.SolomonVariant.Space`
* `TopologyByExample.SolomonVariantDouble.Space`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function OnePoint
open scoped unitInterval

namespace TopologyByExample.MediumCluster5MainClosures

/-! ## Section 1: Shared general helpers -/

/-- `unitInterval.symm` (`σ`) is injective. -/
private theorem unitInterval_symm_injective : Injective (unitInterval.symm) := fun a b h ↦ by
  simpa only [unitInterval.symm_symm] using congrArg unitInterval.symm h

/-- Convex combination of two real numbers strictly less than `c` is strictly less than `c`. -/
private theorem convex_lt {a b c t : ℝ} (ha : a < c) (hb : b < c) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (1 - t) * a + t * b < c := by
  by_cases h0 : t = 0
  · subst h0; linarith
  · have hpos : 0 < t := lt_of_le_of_ne ht0 (Ne.symm h0)
    nlinarith

/-- Convex combination of two reals strictly greater than `c` is strictly greater than `c`. -/
private theorem convex_gt {a b c t : ℝ} (ha : c < a) (hb : c < b) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    c < (1 - t) * a + t * b := by
  by_cases h0 : t = 0
  · subst h0; linarith
  · have hpos : 0 < t := lt_of_le_of_ne ht0 (Ne.symm h0)
    nlinarith

/-- If a space contains uncountably many pairwise disjoint nontrivial preconnected subsets,
then it has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected
    {X ι : Type*} [TopologicalSpace X] (hι : ¬Countable ι)
    (F : ι → Set X) (hdisj : Pairwise (Disjoint on F))
    (hconn : ∀ i, IsPreconnected (F i)) (hnt : ∀ i, (F i).Nontrivial) :
    ¬HasCountableDispersionSet X := by
  intro h
  obtain ⟨D, hDc, hDt⟩ := h.exists_set
  have hhit : ¬∀ i : ι, (F i ∩ D).Nonempty := by
    intro hall
    choose g hgF hgD using hall
    have hinj : Injective g := by
      intro i j hij
      by_contra hne
      exact (hdisj hne).le_bot ⟨hgF i, hij ▸ hgF j⟩
    have : Countable D := hDc.to_subtype
    have hιc : Countable ι :=
      Function.Injective.countable (f := fun i ↦ (⟨g i, hgD i⟩ : D))
        (fun i j h' ↦ hinj (congrArg Subtype.val h'))
    exact hι hιc
  push Not at hhit
  obtain ⟨i, hi⟩ := hhit
  have hsub : F i ⊆ Dᶜ := fun x hxF hxD ↦ by
    have : x ∈ F i ∩ D := ⟨hxF, hxD⟩
    rw [hi] at this
    exact this
  have hss : (F i).Subsingleton := hDt (F i) hsub (hconn i)
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt i
  exact hxy (hss hx hy)

/-- An open subspace of a locally connected space is locally connected. -/
theorem locallyConnectedSpace_of_isOpenEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsOpenEmbedding f) [LocallyConnectedSpace Y] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hU
  have hfUo : IsOpen (f '' U₀) := hf.isOpenMap U₀ hU₀o
  obtain ⟨V, hVfU, hVo, hfxV, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance (f x) (f '' U₀)
      (hfUo.mem_nhds ⟨x, hxU₀, rfl⟩)
  refine ⟨f ⁻¹' V, fun y hy ↦ ?_, hVo.preimage hf.continuous, hfxV, ⟨⟨x, hfxV⟩, ?_⟩⟩
  · obtain ⟨z, hzU, hzy⟩ := hVfU hy
    exact hU₀U (hf.injective hzy ▸ hzU)
  · have himg : f '' (f ⁻¹' V) = V := image_preimage_eq_iff.2 (hVfU.trans (image_subset_range f U₀))
    rw [← hf.isInducing.isPreconnected_image, himg]
    exact hVconn.isPreconnected

/-- A continuous open surjection preserves local connectedness. -/
theorem locallyConnectedSpace_of_isOpenMap_surjective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hfc : Continuous f) (hfo : IsOpenMap f) (hfs : Surjective f)
    [LocallyConnectedSpace X] : LocallyConnectedSpace Y := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro y U hU
  obtain ⟨x, rfl⟩ := hfs y
  obtain ⟨V, hVsub, hVo, hxV, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance x (f ⁻¹' U)
      (hfc.continuousAt.preimage_mem_nhds hU)
  exact ⟨f '' V, image_subset_iff.2 hVsub, hfo V hVo, ⟨x, hxV, rfl⟩,
    hVconn.image f hfc.continuousOn⟩

/-- A totally disconnected locally connected space is discrete. -/
theorem discreteTopology_of_totallyDisconnected_locallyConnected {X : Type*}
    [TopologicalSpace X] [TotallyDisconnectedSpace X] [LocallyConnectedSpace X] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hcomp : connectedComponent x = {x} := by
    ext y
    constructor
    · intro hy
      exact (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        isPreconnected_connectedComponent) hy mem_connectedComponent
    · rintro rfl
      exact mem_connectedComponent
  rw [← hcomp]
  exact isOpen_connectedComponent

/-- Helper: gluing two injective paths that meet only at their common midpoint. -/
theorem injective_path_trans {X : Type*} [TopologicalSpace X]
    {x y z : X} (p : Path x y) (q : Path y z)
    (hp : Injective p) (hq : Injective q)
    (hmeet : ∀ s t : I, p s = q t → s = 1 ∧ t = 0) :
    Injective (p.trans q) := by
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 2⁻¹ <;> by_cases ht : (t : ℝ) ≤ 2⁻¹
  · have h1 : p ⟨2 * (s : ℝ), by constructor <;> linarith [s.property.1]⟩ =
        p ⟨2 * (t : ℝ), by constructor <;> linarith [t.property.1]⟩ := by
      simpa only [Path.trans_apply, one_div, hs, ↓reduceDIte, ht] using hst
    have h2 := congrArg Subtype.val (hp h1)
    exact Subtype.ext (by dsimp at h2; linarith)
  · have h1 : p ⟨2 * (s : ℝ), by constructor <;> linarith [s.property.1]⟩ =
        q ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.property.2]⟩ := by
      simpa only [Path.trans_apply, one_div, hs, ↓reduceDIte, ht] using hst
    obtain ⟨hs1, ht0⟩ := hmeet _ _ h1
    have h1' := congrArg Subtype.val hs1
    have h2' := congrArg Subtype.val ht0
    dsimp only [Icc.coe_zero] at h1' h2'
    exact Subtype.ext (by linarith)
  · have h1 : p ⟨2 * (t : ℝ), by constructor <;> linarith [t.property.1]⟩ =
        q ⟨2 * (s : ℝ) - 1, by constructor <;> linarith [s.property.2]⟩ := by
      simpa only [Path.trans_apply, one_div, ht, ↓reduceDIte, hs] using hst.symm
    obtain ⟨ht1, hs0⟩ := hmeet _ _ h1
    have h1' := congrArg Subtype.val ht1
    have h2' := congrArg Subtype.val hs0
    dsimp only [Icc.coe_zero] at h1' h2'
    exact Subtype.ext (by linarith)
  · have h1 : q ⟨2 * (s : ℝ) - 1, by constructor <;> linarith [s.property.2]⟩ =
        q ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.property.2]⟩ := by
      simpa only [Path.trans_apply, one_div, hs, ↓reduceDIte, ht] using hst
    have h2 := congrArg Subtype.val (hq h1)
    exact Subtype.ext (by dsimp at h2; linarith)

/-- Existential wrapper around `injective_path_trans`. -/
theorem exists_injective_path_trans {X : Type*} [TopologicalSpace X]
    {x y z : X} (p : Path x y) (q : Path y z)
    (hp : Injective p) (hq : Injective q)
    (hmeet : ∀ s t : I, p s = q t → s = 1 ∧ t = 0) :
    ∃ r : Path x z, Injective r :=
  ⟨p.trans q, injective_path_trans p q hp hq hmeet⟩

/-- Radial injective path from `(x, t)` to `∞` in `OnePoint (X × (0, 1])`. -/
private def onePointIocRadialPath {X : Type*} [TopologicalSpace X]
    (x : X) (t : Set.Ioc (0 : ℝ) 1) :
    Path (OnePoint.some (x, t) : OnePoint (X × Set.Ioc (0 : ℝ) 1)) ∞ where
  toFun s :=
    if h : (s : ℝ) < 1 then
      OnePoint.some (x, (⟨(1 - (s : ℝ)) * (t : ℝ),
        ⟨mul_pos (sub_pos.2 h) t.property.1,
         by nlinarith [s.property.1, t.property.2]⟩⟩ : Set.Ioc (0 : ℝ) 1))
    else ∞
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) < 1
    · have hev : (fun u : I ↦
          if h : (u : ℝ) < 1 then
            (OnePoint.some (x, (⟨(1 - (u : ℝ)) * (t : ℝ),
              ⟨mul_pos (sub_pos.2 h) t.property.1,
               by nlinarith [u.property.1, t.property.2]⟩⟩ : Set.Ioc (0 : ℝ) 1)) :
              OnePoint (X × Set.Ioc (0 : ℝ) 1))
          else ∞) =ᶠ[𝓝 s]
          (fun u : I ↦ (OnePoint.some (x,
            (⟨max ((1 - (u : ℝ)) * (t : ℝ)) ((1 - (s : ℝ)) * (t : ℝ) / 2), by
              have hpos : 0 < (1 - (s : ℝ)) * (t : ℝ) / 2 := by nlinarith [t.property.1]
              refine ⟨lt_of_lt_of_le hpos (le_max_right _ _), max_le ?_ ?_⟩
              · nlinarith [u.property.1, u.property.2, t.property.1, t.property.2]
              · nlinarith [s.property.1, t.property.2]⟩ : Set.Ioc (0 : ℝ) 1)) :
            OnePoint (X × Set.Ioc (0 : ℝ) 1))) := by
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
      refine (OnePoint.continuous_coe.comp (continuous_const.prodMk ?_)).continuousAt
      exact Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).max continuous_const) _
    · have hs1 : (s : ℝ) = 1 := le_antisymm s.property.2 (not_lt.1 hs)
      rw [ContinuousAt]
      simp only [hs, dite_false]
      rw [tendsto_nhds]
      intro U hUo hinfU
      have hKcomp : IsCompact ((((↑) : X × Set.Ioc (0 : ℝ) 1 → _) ⁻¹' U)ᶜ) :=
        ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
      let S : Set ℝ := (fun p : X × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ)) ''
        ((((↑) : X × Set.Ioc (0 : ℝ) 1 → _) ⁻¹' U)ᶜ)
      have hScomp : IsCompact S := hKcomp.image (continuous_subtypeVal.comp continuous_snd)
      rcases S.eq_empty_or_nonempty with hSemp | hSne
      · refine Filter.Eventually.of_forall fun u ↦ ?_
        by_cases hu : (u : ℝ) < 1
        · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
          simp only [hu, ↓reduceDIte]
          by_contra hnot
          have : (1 - (u : ℝ)) * (t : ℝ) ∈ S := ⟨(x, _), hnot, rfl⟩
          rw [hSemp] at this
          exact this
        · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
          simp only [hu, ↓reduceDIte]
          exact hinfU
      · obtain ⟨m, hmS, hmin⟩ := hScomp.exists_isMinOn hSne continuousOn_id
        obtain ⟨p, _, hpm⟩ := hmS
        have hmpos : 0 < m := hpm ▸ p.2.property.1
        have hopen : IsOpen {u : I | 1 - m / (2 * (t : ℝ)) < (u : ℝ)} :=
          isOpen_lt continuous_const continuous_subtypeVal
        have hs_mem : 1 - m / (2 * (t : ℝ)) < (s : ℝ) := by
          rw [hs1]
          have : 0 < m / (2 * (t : ℝ)) := div_pos hmpos (by linarith [t.property.1])
          linarith
        filter_upwards [hopen.mem_nhds hs_mem] with u hu
        by_cases hu1 : (u : ℝ) < 1
        · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
          simp only [hu1, ↓reduceDIte]
          by_contra hnot
          have hmemS : (1 - (u : ℝ)) * (t : ℝ) ∈ S := ⟨(x, _), hnot, rfl⟩
          have hle : m ≤ (1 - (u : ℝ)) * (t : ℝ) := hmin hmemS
          have hlt : (1 - (u : ℝ)) * (t : ℝ) < m / 2 := by
            have h1 : 1 - (u : ℝ) < m / (2 * (t : ℝ)) := by linarith
            have h2 := mul_lt_mul_of_pos_right h1 t.property.1
            have htne : (t : ℝ) ≠ 0 := ne_of_gt t.property.1
            have h3 : m / (2 * (t : ℝ)) * (t : ℝ) = m / 2 := by field_simp
            linarith
          linarith
        · change (if h : (u : ℝ) < 1 then _ else _) ∈ U
          simp only [hu1, ↓reduceDIte]
          exact hinfU
  source' := by
    have h0 : ((0 : I) : ℝ) < 1 := zero_lt_one
    simp only [h0, ↓reduceDIte]
    congr 2
    exact Subtype.ext (by simp)
  target' := by
    have h1 : ¬((1 : I) : ℝ) < 1 := lt_irrefl 1
    simp only [h1, ↓reduceDIte]

private theorem onePointIocRadialPath_injective {X : Type*} [TopologicalSpace X]
    (x : X) (t : Set.Ioc (0 : ℝ) 1) : Injective (onePointIocRadialPath x t) := by
  intro s₁ s₂ h
  by_cases h1 : (s₁ : ℝ) < 1 <;> by_cases h2 : (s₂ : ℝ) < 1
  · simp only [onePointIocRadialPath, Path.coe_mk_mk, h1, h2, dite_true] at h
    have hp := Option.some_injective _ h
    have hval := congrArg (fun p : X × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ)) hp
    dsimp only at hval
    have ht : 0 < (t : ℝ) := t.property.1
    exact Subtype.ext (by nlinarith)
  · simp only [onePointIocRadialPath, Path.coe_mk_mk, h1, h2, dite_true, dite_false] at h
    exact (OnePoint.coe_ne_infty _ h).elim
  · simp only [onePointIocRadialPath, Path.coe_mk_mk, h1, h2, dite_true, dite_false] at h
    exact (OnePoint.coe_ne_infty _ h.symm).elim
  · exact Subtype.ext (le_antisymm (s₁.property.2.trans (not_lt.1 h2))
      (s₂.property.2.trans (not_lt.1 h1)))

/-- For any topological space `X`, `OnePoint (X × (0, 1])` is injectively path connected. -/
theorem injectivelyPathConnectedSpace_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X] :
    InjectivelyPathConnectedSpace (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  cases z₁ with
  | infty =>
    cases z₂ with
    | infty => exact (hne rfl).elim
    | coe p₂ =>
      exact ⟨(onePointIocRadialPath p₂.1 p₂.2).symm,
        (onePointIocRadialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective⟩
  | coe p₁ =>
    cases z₂ with
    | infty =>
      exact ⟨onePointIocRadialPath p₁.1 p₁.2, onePointIocRadialPath_injective p₁.1 p₁.2⟩
    | coe p₂ =>
      by_cases hx : p₁.1 = p₂.1
      · rcases p₁ with ⟨x₁, t₁⟩
        rcases p₂ with ⟨x₂, t₂⟩
        dsimp only at hx
        subst hx
        have htne : (t₁ : ℝ) ≠ (t₂ : ℝ) := fun h ↦
          hne (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext h)))
        let r : Path (OnePoint.some (x₁, t₁) : OnePoint (X × Set.Ioc (0 : ℝ) 1))
            (OnePoint.some (x₁, t₂)) :=
          { toFun := fun s ↦ OnePoint.some (x₁,
              (⟨(1 - (s : ℝ)) * (t₁ : ℝ) + (s : ℝ) * (t₂ : ℝ), by
                refine ⟨?_, ?_⟩
                · by_cases hs0 : (s : ℝ) = 0
                  · rw [hs0]; linarith [t₁.property.1]
                  · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
                    nlinarith [s.property.2, t₁.property.1, t₂.property.1]
                · nlinarith [s.property.1, s.property.2, t₁.property.2, t₂.property.2]⟩ :
                Set.Ioc (0 : ℝ) 1))
            continuous_toFun := by
              refine OnePoint.continuous_coe.comp (continuous_const.prodMk ?_)
              refine Continuous.subtype_mk ?_ _
              fun_prop
            source' := by congr 2; exact Subtype.ext (by simp)
            target' := by congr 2; exact Subtype.ext (by simp) }
        refine ⟨r, fun s₁ s₂ h ↦ ?_⟩
        have hval := congrArg (fun p : X × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ))
          (Option.some_injective _ h)
        dsimp only at hval
        have hdiff : ((s₁ : ℝ) - (s₂ : ℝ)) * ((t₂ : ℝ) - (t₁ : ℝ)) = 0 := by linarith
        rcases mul_eq_zero.1 hdiff with h0 | h0
        · exact Subtype.ext (by linarith)
        · exact (htne (by linarith)).elim
      · refine exists_injective_path_trans
          (onePointIocRadialPath p₁.1 p₁.2) (onePointIocRadialPath p₂.1 p₂.2).symm
          (onePointIocRadialPath_injective p₁.1 p₁.2)
          ((onePointIocRadialPath_injective p₂.1 p₂.2).comp unitInterval_symm_injective) ?_
        intro s t h
        have hsymm : (onePointIocRadialPath p₂.1 p₂.2).symm t =
            onePointIocRadialPath p₂.1 p₂.2 (σ t) := rfl
        rw [hsymm] at h
        by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (σ t : ℝ) < 1
        · simp only [onePointIocRadialPath, Path.coe_mk_mk, hs, ht, dite_true] at h
          have hp := Option.some.inj h
          exact (hx (Prod.mk.inj hp).1).elim
        · simp only [onePointIocRadialPath, Path.coe_mk_mk, hs, ht, dite_true, dite_false] at h
          exact (OnePoint.coe_ne_infty _ h).elim
        · simp only [onePointIocRadialPath, Path.coe_mk_mk, hs, ht, dite_true, dite_false] at h
          exact (OnePoint.coe_ne_infty _ h.symm).elim
        · refine ⟨Subtype.ext (le_antisymm s.property.2 (not_lt.1 hs)), ?_⟩
          have hσ1 : (1 : ℝ) - (t : ℝ) = 1 := le_antisymm (σ t).property.2 (not_lt.1 ht)
          exact Subtype.ext (by change (t : ℝ) = 0; linarith)

/-- If `X` is uncountable, then `OnePoint (X × (0, 1])` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X]
    (hX : ¬Countable X) : ¬HasCountableDispersionSet (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  let F : X → Set (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := fun x ↦
    (fun t : Set.Ioc (0 : ℝ) 1 ↦ (OnePoint.some (x, t) : OnePoint (X × Set.Ioc (0 : ℝ) 1))) '' univ
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hX F ?_ ?_ ?_
  · intro x₁ x₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro z ⟨t₁, -, rfl⟩ ⟨t₂, -, h⟩
    exact hne (congrArg Prod.fst (Option.some_injective _ h)).symm
  · intro x
    have hIoc : IsPreconnected (univ : Set (Set.Ioc (0 : ℝ) 1)) := by
      have : PreconnectedSpace (Set.Ioc (0 : ℝ) 1) :=
        isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
      exact isPreconnected_univ
    exact hIoc.image _
      (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)).continuousOn
  · intro x
    let t₁ : Set.Ioc (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let t₂ : Set.Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
    refine ⟨OnePoint.some (x, t₁), ⟨t₁, mem_univ _, rfl⟩,
      OnePoint.some (x, t₂), ⟨t₂, mem_univ _, rfl⟩, fun h ↦ ?_⟩
    have hval := congrArg (fun p : X × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ)) (Option.some_injective _ h)
    norm_num [t₁, t₂] at hval

/-- If `X` is not locally connected, then `OnePoint (X × (0, 1])` is not locally connected. -/
theorem not_locallyConnectedSpace_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X]
    (hX : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  intro h
  have : LocallyConnectedSpace (X × Set.Ioc (0 : ℝ) 1) :=
    locallyConnectedSpace_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
  have hsurj : Surjective (Prod.fst : X × Set.Ioc (0 : ℝ) 1 → X) := fun x ↦
    ⟨(x, ⟨1, by norm_num, le_rfl⟩), rfl⟩
  exact hX (locallyConnectedSpace_of_isOpenMap_surjective continuous_fst isOpenMap_fst hsurj)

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
        simp [p, hz_eq]⟩⟩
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
    exact Subtype.ext (by simp)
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
            source' := Subtype.ext (by simp)
            target' := Subtype.ext (by simp) }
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
            source' := Subtype.ext (by simp)
            target' := Subtype.ext (by simp) }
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
              source' := Subtype.ext (by simp)
              target' := Subtype.ext (by simp) }
          let q₂ : Path (⟨∞, Or.inl rfl⟩ : V) ⟨OnePoint.some p₂, hz₂⟩ :=
            { toFun := fun s ↦ ⟨(CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm s,
                hradV p₂.1 p₂.2 hz₂ (σ s)⟩
              continuous_toFun := Continuous.subtype_mk
                (CompactSupercontinuumStar.radialPath p₂.1 p₂.2).symm.continuous _
              source' := Subtype.ext (by simp)
              target' := Subtype.ext (by simp) }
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
        (fun a b h ↦ by dsimp at h; omega) (fun n ↦ ⟨n, by omega⟩)
    exact heven.image he_inj.injOn
  · have hodd : ({k : ℕ | Odd k}).Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 2 * n + 1)
        (fun a b h ↦ by dsimp at h; omega) (fun n ↦ ⟨n, by omega⟩)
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
      hu (mem_cofinite.2 (by simpa using hfin))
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
        subset_closure ⟨pt1 n, mem_biUnion hn ⟨le_rfl, by dsimp [pt1]; linarith⟩, rfl⟩)
    have hz₂F : z₂ ∈ betaF0 u := mem_iInter₂.2 fun S hS ↦
      isClosed_closure.mem_of_tendsto hz₂t' (Filter.mem_of_superset hS fun n hn ↦
        subset_closure ⟨pt2 n, mem_biUnion hn ⟨by dsimp [pt2]; linarith, le_rfl⟩, rfl⟩)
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
      (fun a b h ↦ by dsimp at h; omega) (fun n ↦ by change (3 * n + k.val) % 3 = k.val; omega)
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

/-- If `K` is saturated and `x ⤳ y` with `y ∈ K`, then `x ∈ K`. -/
private theorem isSaturated_mem_of_specializes {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsSaturated K) {x y : X} (hxy : x ⤳ y) (hy : y ∈ K) : x ∈ K := by
  rw [← hK, mem_saturation_iff]
  exact ⟨y, hy, specLE_iff_specializes.2 hxy⟩

/-- The preimage of a saturated set under a continuous map is saturated. -/
private theorem isSaturated_preimage {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {K : Set Y} (hK : IsSaturated K) :
    IsSaturated (f ⁻¹' K) := by
  refine subset_antisymm ?_ (subset_saturation _)
  intro x hx
  obtain ⟨y, hy, hyx⟩ := mem_saturation_iff.1 hx
  exact isSaturated_mem_of_specializes hK ((specLE_iff_specializes.1 hyx).map hf) hy

/-- A two-point set `{x, y}` with `x ⤳ y` is preconnected. -/
private theorem isPreconnected_pair_of_specializes {X : Type*} [TopologicalSpace X]
    {x y : X} (hxy : x ⤳ y) : IsPreconnected ({x, y} : Set X) := by
  intro U V hUo hVo hcov ⟨u, hu, huU⟩ ⟨v, hv, hvV⟩
  rcases hu with rfl | rfl
  · rcases hv with rfl | rfl
    · exact ⟨_, Or.inl rfl, huU, hvV⟩
    · exact ⟨_, Or.inl rfl, huU, (specializes_iff_forall_open.1 hxy) V hVo hvV⟩
  · rcases hv with rfl | rfl
    · exact ⟨_, Or.inl rfl, (specializes_iff_forall_open.1 hxy) U hUo huU, hvV⟩
    · exact ⟨_, Or.inr rfl, huU, hvV⟩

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
        ((RayExtension.isOpen_ray c).mem_nhds (show c < r by dsimp [c]; linarith))
        fun w hw ↦ ?_
      cases w with
      | inl x => trivial
      | inr s => exact le_of_lt (show c < s from hw)
    · cases w with
      | inl x => exact hUo.2.2 ⟨r, hzU⟩ x
      | inr s => exact hasub s (by change c ≤ s at hw; dsimp [c] at hw; linarith)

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
          simp; ring⟩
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
        exact ⟨by dsimp [tq]; linarith, by dsimp [tq]; linarith⟩)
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
      · dsimp [f] at h; cases h
      · dsimp [f] at h; cases h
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

/-! ## Section 5: `ScatteredDoubleInterval`, `ScatteredOmegaOneNatTail`,
`KhalimskySequenceInterval` -/

namespace ScatteredHelpers

/-- Bisection criterion for `CoherentSpace`: if `proj : X → I` is continuous and every compact
saturated set has a specialization-maximum on each nonempty fibre, and fibres are linearly
ordered by specialization, then `X` is coherent. -/
theorem coherentSpace_of_proj_unitInterval {X : Type*} [TopologicalSpace X]
    (proj : X → I) (hproj : Continuous proj)
    (hlin : ∀ x y : X, proj x = proj y → x ⤳ y ∨ y ⤳ x)
    (hmax : ∀ (K : Set X), IsCompact K → IsSaturated K → ∀ c : I,
      (K ∩ proj ⁻¹' {c}).Nonempty →
      ∃ m ∈ K ∩ proj ⁻¹' {c}, ∀ y ∈ K ∩ proj ⁻¹' {c}, y ⤳ m) :
    CoherentSpace X := by
  classical
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  by_contra hno
  let Bad (a b : ℝ) : Prop :=
    ¬∃ t : Finset ι, (K₁ ∩ K₂) ∩ proj ⁻¹' {s : I | a ≤ (s : ℝ) ∧ (s : ℝ) ≤ b} ⊆ ⋃ i ∈ t, U i
  have hbad0 : Bad 0 1 := by
    intro ⟨t, ht⟩
    apply hno
    refine ⟨t, fun x hx ↦ ht ⟨hx, (proj x).property.1, (proj x).property.2⟩⟩
  have hstep : ∀ p : {p : ℝ × ℝ // p.1 ≤ p.2 ∧ Bad p.1 p.2},
      ∃ q : {q : ℝ × ℝ // q.1 ≤ q.2 ∧ Bad q.1 q.2},
        p.val.1 ≤ q.val.1 ∧ q.val.2 ≤ p.val.2 ∧ q.val.2 - q.val.1 = (p.val.2 - p.val.1) / 2 := by
    rintro ⟨⟨a, b⟩, hle, hab⟩
    let m := (a + b) / 2
    by_cases hL : Bad a m
    · exact ⟨⟨(a, m), by dsimp [m]; linarith, hL⟩, le_rfl, by dsimp [m]; linarith,
        by dsimp [m]; ring⟩
    · have hR : Bad m b := by
        intro ⟨tR, htR⟩
        have hL' : ∃ t : Finset ι, (K₁ ∩ K₂) ∩
            proj ⁻¹' {s : I | a ≤ (s : ℝ) ∧ (s : ℝ) ≤ m} ⊆ ⋃ i ∈ t, U i := by
          by_contra hnot; exact hL hnot
        obtain ⟨tL, htL⟩ := hL'
        apply hab
        refine ⟨tL ∪ tR, fun x ⟨hxK, hxa, hxb⟩ ↦ ?_⟩
        by_cases hxm : (proj x : ℝ) ≤ m
        · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (htL ⟨hxK, hxa, hxm⟩)
          exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hit, hxi⟩
        · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (htR ⟨hxK, le_of_not_ge hxm, hxb⟩)
          exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hit, hxi⟩
      exact ⟨⟨(m, b), by dsimp [m]; linarith, hR⟩, by dsimp [m]; linarith, le_rfl,
        by dsimp [m]; ring⟩
  let seq : ℕ → {p : ℝ × ℝ // p.1 ≤ p.2 ∧ Bad p.1 p.2} :=
    Nat.rec ⟨(0, 1), zero_le_one, hbad0⟩ fun _ p ↦ Classical.choose (hstep p)
  have hspec : ∀ n, (seq n).val.1 ≤ (seq (n + 1)).val.1 ∧ (seq (n + 1)).val.2 ≤ (seq n).val.2 ∧
      (seq (n + 1)).val.2 - (seq (n + 1)).val.1 = ((seq n).val.2 - (seq n).val.1) / 2 :=
    fun n ↦ Classical.choose_spec (hstep (seq n))
  have hwidth : ∀ n, (seq n).val.2 - (seq n).val.1 = (1 / 2 : ℝ) ^ n := by
    intro n; induction n with
    | zero => simp only [Nat.rec_zero, sub_zero, one_div, pow_zero, seq]
    | succ n ih =>
      rw [(hspec n).2.2, ih, pow_succ]
      ring
  have hmono1 : Monotone (fun n ↦ (seq n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ (hspec n).1
  have hanti2 : Antitone (fun n ↦ (seq n).val.2) :=
    antitone_nat_of_succ_le fun n ↦ (hspec n).2.1
  have hle : ∀ n, (seq n).val.1 ≤ (seq n).val.2 := fun n ↦ by
    have := hwidth n; have : (0 : ℝ) < (1 / 2 : ℝ) ^ n := by positivity
    linarith
  have hbdd : BddAbove (range fun n ↦ (seq n).val.1) :=
    ⟨1, by rintro _ ⟨n, rfl⟩; exact (hle n).trans (hanti2 (Nat.zero_le n))⟩
  let c0 : ℝ := sSup (range fun n ↦ (seq n).val.1)
  have hc0_in : ∀ n, (seq n).val.1 ≤ c0 ∧ c0 ≤ (seq n).val.2 := fun n ↦ by
    refine ⟨le_csSup hbdd ⟨n, rfl⟩, csSup_le (range_nonempty _) ?_⟩
    rintro _ ⟨m, rfl⟩
    exact (hmono1 (le_max_left m n)).trans ((hle (max m n)).trans (hanti2 (le_max_right m n)))
  let c : I := ⟨c0, (hc0_in 0).1, (hc0_in 0).2⟩
  have hdisj_elim : ∀ (K : Set X), IsCompact K → (K₁ ∩ K₂) ⊆ K →
      ∀ (V : Set X), IsOpen V → K ∩ proj ⁻¹' {c} ⊆ V →
      ∃ n : ℕ, (K₁ ∩ K₂) ∩
        proj ⁻¹' {s : I | (seq n).val.1 ≤ (s : ℝ) ∧ (s : ℝ) ≤ (seq n).val.2} ⊆ V := by
    intro K hKc hsubK V hVo hKV
    have hHc : IsCompact (K ∩ Vᶜ) := hKc.inter_right hVo.isClosed_compl
    have hcl : IsClosed (proj '' (K ∩ Vᶜ)) := (hHc.image hproj).isClosed
    have hc_not : c ∉ proj '' (K ∩ Vᶜ) := by
      rintro ⟨x, ⟨hxK, hxV⟩, hxc⟩
      exact hxV (hKV ⟨hxK, hxc⟩)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hcl.isOpen_compl c hc_not
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hεpos (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨n, fun x ⟨hx12, hxa, hxb⟩ ↦ ?_⟩
    by_contra hxnotV
    have hmem : proj x ∈ proj '' (K ∩ Vᶜ) := ⟨x, ⟨hsubK hx12, hxnotV⟩, rfl⟩
    have hdist : dist (proj x) c < ε := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      have hw := hwidth n
      have hc1 := (hc0_in n).1
      have hc2 := (hc0_in n).2
      exact ⟨by linarith, by linarith⟩
    exact hball hdist hmem
  by_cases h1 : (K₁ ∩ proj ⁻¹' {c}).Nonempty
  · by_cases h2 : (K₂ ∩ proj ⁻¹' {c}).Nonempty
    · obtain ⟨m₁, hm₁, hm₁max⟩ := hmax K₁ hK₁ hS₁ c h1
      obtain ⟨m₂, hm₂, hm₂max⟩ := hmax K₂ hK₂ hS₂ c h2
      rcases hlin m₁ m₂ (hm₁.2.trans hm₂.2.symm) with h12 | h21
      · have hm₁K₂ : m₁ ∈ K₂ := OpenNatAndRayHelpers.isSaturated_mem_of_specializes hS₂ h12 hm₂.1
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hm₁.1, hm₁K₂⟩)
        obtain ⟨n, hn⟩ := hdisj_elim K₁ hK₁ inter_subset_left (U i) (hUo i)
          (fun y hy ↦ (specializes_iff_forall_open.1 (hm₁max y hy)) (U i) (hUo i) hi)
        exact (seq n).property.2
          ⟨{i}, fun x hx ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, hn hx⟩⟩
      · have hm₂K₁ : m₂ ∈ K₁ := OpenNatAndRayHelpers.isSaturated_mem_of_specializes hS₁ h21 hm₁.1
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hm₂K₁, hm₂.1⟩)
        obtain ⟨n, hn⟩ := hdisj_elim K₂ hK₂ inter_subset_right (U i) (hUo i)
          (fun y hy ↦ (specializes_iff_forall_open.1 (hm₂max y hy)) (U i) (hUo i) hi)
        exact (seq n).property.2
          ⟨{i}, fun x hx ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, hn hx⟩⟩
    · rw [not_nonempty_iff_eq_empty] at h2
      obtain ⟨n, hn⟩ := hdisj_elim K₂ hK₂ inter_subset_right ∅ isOpen_empty (by rw [h2])
      exact (seq n).property.2 ⟨∅, fun x hx ↦ (hn hx).elim⟩
  · rw [not_nonempty_iff_eq_empty] at h1
    obtain ⟨n, hn⟩ := hdisj_elim K₁ hK₁ inter_subset_left ∅ isOpen_empty (by rw [h1])
    exact (seq n).property.2 ⟨∅, fun x hx ↦ (hn hx).elim⟩

end ScatteredHelpers

namespace ScatteredDoubleIntervalClosures

theorem mk_eq_continuum : #ScatteredDoubleInterval = 𝔠 := by
  have e : ScatteredDoubleInterval ≃ I × Bool :=
    { toFun := fun p ↦ (p.coord, p.upper)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_bool]
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  rw [hI]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_lt_continuum.le) (by norm_num)

theorem firstCountableTopology : FirstCountableTopology ScatteredDoubleInterval := by
  refine ⟨fun p ↦ ?_⟩
  cases hb : p.upper with
  | false =>
    have hopen : IsOpen ({p} : Set ScatteredDoubleInterval) := fun y hy ↦ by
      have := congrArg ScatteredDouble.upper (mem_singleton_iff.1 hy)
      rw [hb] at this
      exact (Bool.false_ne_true this.symm).elim
    have hB : (𝓝 p).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ {p}) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        exact ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩
      · rintro ⟨_, -, hsub⟩
        exact mem_of_superset (hopen.mem_nhds rfl) hsub
    exact hB.isCountablyGenerated
  | true =>
    let B (n : ℕ) : Set ScatteredDoubleInterval :=
      {p} ∪ {q | q.upper = false ∧ q.coord ∈ Metric.ball p.coord (1 / ((n : ℝ) + 1))}
    have hBo : ∀ n, IsOpen (B n) := fun n y hy ↦ by
      rcases hy with hy | hy
      · have hpy : p = ⟨y, true⟩ := hy.symm
        refine ⟨Metric.ball p.coord (1 / ((n : ℝ) + 1)), Metric.isOpen_ball, ?_,
          fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
        rw [hpy]; exact Metric.mem_ball_self (by positivity)
      · exact (Bool.false_ne_true hy.1.symm).elim
    have hB : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
        have hpEq : p = ⟨p.coord, true⟩ := ScatteredDouble.ext rfl hb
        have hpW' : (⟨p.coord, true⟩ : ScatteredDoubleInterval) ∈ W := hpEq ▸ hpW
        obtain ⟨V, hVo, hpV, hVsub⟩ := hWo p.coord hpW'
        obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo p.coord hpV
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hεpos
        refine ⟨n, trivial, fun q hq ↦ hWU ?_⟩
        rcases hq with rfl | ⟨hqf, hqb⟩
        · exact hpW
        · have hqeq : q = ⟨q.coord, false⟩ := ScatteredDouble.ext rfl hqf
          rw [hqeq]
          exact hVsub q.coord (hball (Metric.ball_subset_ball hn.le hqb))
      · rintro ⟨n, -, hsub⟩
        exact mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hsub
    exact hB.isCountablyGenerated

theorem not_ccc :
    ¬(∀ S : Set (Set ScatteredDoubleInterval),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set ScatteredDoubleInterval) := range fun t : I ↦ ({⟨t, false⟩} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩
    refine ⟨fun y hy ↦ (Bool.false_ne_true (congrArg ScatteredDouble.upper
      (mem_singleton_iff.1 hy)).symm).elim, singleton_nonempty _⟩) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : (⟨t₁, false⟩ : ScatteredDoubleInterval) = ⟨t₂, false⟩ :=
      (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have ht12 : t₁ = t₂ := congrArg ScatteredDouble.coord h12
    exact hne (ht12 ▸ rfl))
  have hIc : Countable I := by
    have : Countable S := hSc.to_subtype
    exact Function.Injective.countable
      (f := fun t : I ↦ (⟨{⟨t, false⟩}, ⟨t, rfl⟩⟩ : S))
      (fun a b h ↦ congrArg ScatteredDouble.coord
        (singleton_injective (congrArg Subtype.val h)))
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)

theorem not_lindelofSpace : ¬LindelofSpace ScatteredDoubleInterval := by
  intro hL
  let U (t : I) : Set ScatteredDoubleInterval := {⟨t, true⟩} ∪ {q | q.upper = false}
  have hUo : ∀ t, IsOpen (U t) := fun t y _ ↦
    ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  have hcov : (Set.univ : Set ScatteredDoubleInterval) ⊆ ⋃ t : I, U t := fun p _ ↦ by
    cases hb : p.upper with
    | false => exact mem_iUnion.2 ⟨0, Or.inr hb⟩
    | true => exact mem_iUnion.2 ⟨p.coord, Or.inl (ScatteredDouble.ext rfl hb)⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := ScatteredDoubleInterval)).elim_countable_subcover U hUo hcov
  have hSeq : S = Set.univ := eq_univ_of_forall fun t ↦ by
    obtain ⟨s, hsS, hts⟩ := mem_iUnion₂.1 (hScov (mem_univ ⟨t, true⟩))
    rcases hts with h1 | h2
    · have hts' : t = s := congrArg ScatteredDouble.coord h1
      exact hts'.symm ▸ hsS
    · exact (Bool.false_ne_true h2.symm).elim
  rw [hSeq] at hSc
  have : Countable I := countable_univ_iff.1 hSc
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)

theorem not_limitPointCompact :
    ¬(∀ s : Set ScatteredDoubleInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let s : Set ScatteredDoubleInterval :=
    range fun n : ℕ ↦ ⟨⟨1 / ((n : ℝ) + 2), by positivity, by
      have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
      exact div_le_one_of_le₀ this (by positivity)⟩, true⟩
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have hval := congrArg (fun p : ScatteredDoubleInterval ↦ (p.coord : ℝ)) hab
    dsimp only at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval
      linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨x, hx⟩ := h s hsinf
  let W : Set ScatteredDoubleInterval := {x} ∪ {q | q.upper = false}
  have hWo : IsOpen W := fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  obtain ⟨y, ⟨hyW, hys⟩, hyne⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl rfl))
  rcases hyW with rfl | hyf
  · exact hyne rfl
  · obtain ⟨n, rfl⟩ := hys
    exact Bool.false_ne_true hyf.symm

theorem pseudocompactSpace : PseudocompactSpace ScatteredDoubleInterval := by
  refine ⟨fun f ↦ ?_⟩
  let g : I → ℝ := fun t ↦ f ⟨t, false⟩
  have hfeq : ∀ t : I, f ⟨t, true⟩ = g t := fun t ↦
    (ScatteredDouble.specializes_false_true t |>.map f.continuous).eq.symm
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro t
    rw [ContinuousAt, tendsto_nhds]
    intro V hVo hgtV
    have hpre : IsOpen (f ⁻¹' V) := hVo.preimage f.continuous
    have ht_mem : ⟨t, true⟩ ∈ f ⁻¹' V := by change f ⟨t, true⟩ ∈ V; rw [hfeq]; exact hgtV
    obtain ⟨W, hWo, htW, hWsub⟩ := hpre t ht_mem
    exact mem_of_superset (hWo.mem_nhds htW) fun s hs ↦ hWsub s hs
  have hcomp : IsCompact (range g) := isCompact_range hgc
  have hreq : range f = range g := by
    ext r
    constructor
    · rintro ⟨⟨t, b⟩, rfl⟩
      cases b with
      | false => exact ⟨t, rfl⟩
      | true => exact ⟨t, (hfeq t).symm⟩
    · rintro ⟨t, rfl⟩
      exact ⟨⟨t, false⟩, rfl⟩
  rw [hreq]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace ScatteredDoubleInterval := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let K : Set ScatteredDoubleInterval :=
    insert ⟨0, true⟩ (range fun n : ℕ ↦ ⟨pts n, false⟩)
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, hVo, h0V, hVsub⟩ := hUo i₀ 0 hi₀
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    have hcovn : ∀ n : ℕ, ∃ i : ι, (⟨pts n, false⟩ : ScatteredDoubleInterval) ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range N).image f), fun p hp ↦ ?_⟩
    rcases hp with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · refine mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hVsub (pts n) (hball ?_)⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        dsimp only [Icc.coe_zero, pts]
        rw [sub_zero, abs_of_pos (by positivity)]
        have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 2 := by
          have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 (not_lt.1 hn)
          linarith
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦ (⟨pts n, false⟩ : ScatteredDoubleInterval)).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have hval := congrArg (fun p : ScatteredDoubleInterval ↦ (p.coord : ℝ)) hab
      dsimp only [pts] at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have := (div_eq_div_iff ha.ne' hb.ne').1 hval
        linarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  exact hinf (hfin.subset (subset_insert _ _))

theorem coherentSpace : CoherentSpace ScatteredDoubleInterval := by
  refine ScatteredHelpers.coherentSpace_of_proj_unitInterval ScatteredDouble.coord
    ScatteredDouble.continuous_coord ?_ ?_
  · rintro ⟨x, bx⟩ ⟨y, by_⟩ hxy
    dsimp only at hxy
    subst hxy
    cases bx <;> cases by_
    · exact Or.inl specializes_rfl
    · exact Or.inl (ScatteredDouble.specializes_false_true x)
    · exact Or.inr (ScatteredDouble.specializes_false_true x)
    · exact Or.inl specializes_rfl
  · intro K _ _ c ⟨p, hpK, hpc⟩
    have hpc' : p.coord = c := mem_singleton_iff.1 hpc
    by_cases ht : (⟨c, true⟩ : ScatteredDoubleInterval) ∈ K
    · refine ⟨⟨c, true⟩, ⟨ht, rfl⟩, fun ⟨y, by_⟩ ⟨_, hyc⟩ ↦ ?_⟩
      have hyc' : y = c := mem_singleton_iff.1 hyc
      subst hyc'
      cases by_
      · exact ScatteredDouble.specializes_false_true y
      · exact specializes_rfl
    · refine ⟨⟨c, false⟩, ⟨?_, rfl⟩, fun ⟨y, by_⟩ ⟨hyK, hyc⟩ ↦ ?_⟩
      · cases hb : p.upper with
        | false =>
          have hpEq : p = ⟨c, false⟩ := ScatteredDouble.ext hpc' hb
          exact hpEq ▸ hpK
        | true =>
          have hpEq : p = ⟨c, true⟩ := ScatteredDouble.ext hpc' hb
          exact (ht (hpEq ▸ hpK)).elim
      · have hyc' : y = c := mem_singleton_iff.1 hyc
        subst hyc'
        cases by_
        · exact specializes_rfl
        · exact (ht hyK).elim

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ScatteredDoubleInterval := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds ⟨0, true⟩
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo 0 h0U
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  -- `K` contains `V × {false}`, with infinitely many `t_n → r := min (ε/2) (1/2) > 0`.
  -- Upper points in `K` are finite (since `I × {true}` is closed discrete), so pick `r ∈ V \ F`!
  have hFfin : (K ∩ {p | p.upper = true}).Finite := by
    have hKcl : IsCompact (K ∩ {p | p.upper = true}) :=
      hKc.inter_right (by
        have h := ScatteredDouble.isClosed_upper (Y := I) Set.univ
        simpa using h)
    obtain ⟨t, ht⟩ := hKcl.elim_finite_subcover
      (fun p : ↥(K ∩ {p | p.upper = true}) ↦ ({p.val} ∪ {q | q.upper = false} : Set _))
      (fun _ y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩)
      (fun p hp ↦ mem_iUnion.2 ⟨⟨p, hp⟩, Or.inl rfl⟩)
    classical
    refine (t.image Subtype.val).finite_toSet.subset fun p hp ↦ ?_
    obtain ⟨q, hqt, hpq⟩ := mem_iUnion₂.1 (ht hp)
    rcases hpq with rfl | hpf
    · exact Finset.mem_image_of_mem Subtype.val hqt
    · exact (Bool.false_ne_true (hpf.symm.trans hp.2)).elim
  -- Pick `r ∈ (0, min ε 1)` such that `(r, true) ∉ K`.
  have hex_r : ∃ r : I, (0 : ℝ) < (r : ℝ) ∧ (r : ℝ) < min ε 1 ∧
      (⟨r, true⟩ : ScatteredDoubleInterval) ∉ K := by
    have hinf : ({r : I | (0 : ℝ) < (r : ℝ) ∧ (r : ℝ) < min ε 1}).Infinite := by
      have hpos : 0 < min ε 1 := lt_min hεpos zero_lt_one
      refine Set.infinite_of_injective_forall_mem
        (f := fun n : ℕ ↦ (⟨min ε 1 / ((n : ℝ) + 2), by positivity,
          (div_le_self hpos.le (by linarith)).trans (min_le_right ε 1)⟩ : I))
        (fun a b hab ↦ ?_) (fun n ↦ ⟨by positivity, by
          exact div_lt_self hpos (by linarith)⟩)
      have hval := congrArg Subtype.val hab
      dsimp only at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have hmul := (div_eq_div_iff ha.ne' hb.ne').1 hval
        nlinarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
    have hfin' : ({r : I | (⟨r, true⟩ : ScatteredDoubleInterval) ∈ K}).Finite := by
      refine hFfin.preimage (f := fun r : I ↦ (⟨r, true⟩ : ScatteredDoubleInterval))
        (fun a _ b _ h ↦ congrArg ScatteredDouble.coord h) |>.subset ?_
      intro r hr
      exact ⟨hr, rfl⟩
    obtain ⟨r, hr1, hr2⟩ := (hinf.sdiff hfin').nonempty
    exact ⟨r, hr1.1, hr1.2, hr2⟩
  obtain ⟨r, hr0, hrlt, hrnotK⟩ := hex_r
  classical
  have hδ : ∃ δ : ℝ, 0 < δ ∧ Metric.ball r δ ⊆ V ∧
      ∀ p ∈ K, p.upper = true → δ ≤ dist p.coord r := by
    have hrV : r ∈ V := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
        show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos hr0]
      exact lt_of_lt_of_le hrlt (min_le_left _ _))
    obtain ⟨δ₁, hδ₁, hball₁⟩ := Metric.isOpen_iff.1 hVo r hrV
    let S := (hFfin.toFinset.image fun p : ScatteredDoubleInterval ↦ dist p.coord r)
    by_cases hSne : S.Nonempty
    · let dmin := S.min' hSne
      have hdpos : 0 < dmin := by
        obtain ⟨p, hp, hpeq⟩ := Finset.mem_image.1 (Finset.min'_mem S hSne)
        change 0 < S.min' hSne
        rw [← hpeq]
        refine dist_pos.2 fun hEq ↦ ?_
        have hpK := (hFfin.mem_toFinset.1 hp)
        have hpu : p.upper = true := hpK.2
        have hpEq : p = ⟨r, true⟩ := ScatteredDouble.ext hEq hpu
        exact hrnotK (hpEq ▸ hpK.1)
      refine ⟨min δ₁ dmin, lt_min hδ₁ hdpos,
        (Metric.ball_subset_ball (min_le_left _ _)).trans hball₁,
        fun p hpK hpu ↦ (min_le_right _ _).trans (Finset.min'_le S _
          (Finset.mem_image_of_mem _ (hFfin.mem_toFinset.2 ⟨hpK, hpu⟩)))⟩
    · refine ⟨δ₁, hδ₁, hball₁, fun p hpK hpu ↦ ?_⟩
      exact (hSne ⟨dist p.coord r,
        Finset.mem_image_of_mem _ (hFfin.mem_toFinset.2 ⟨hpK, hpu⟩)⟩).elim
  obtain ⟨δ, hδpos, hballδ, hdist⟩ := hδ
  let W₀ : Set ScatteredDoubleInterval :=
    {p | p.upper = true ∧ δ ≤ dist p.coord r} ∪
      {q | q.upper = false ∧ δ / 2 < dist q.coord r}
  have hW₀o : IsOpen W₀ := by
    intro y hy
    rcases hy with ⟨-, hdy⟩ | ⟨hf, -⟩
    · refine ⟨{s : I | δ / 2 < dist s r},
        isOpen_lt continuous_const (continuous_id.dist continuous_const),
        by dsimp; linarith, fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
    · exact (Bool.false_ne_true hf.symm).elim
  let cov : Option I → Set ScatteredDoubleInterval
    | Option.none => W₀
    | Option.some s => {⟨s, false⟩}
  have hcov_o : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none => exact hW₀o
    | some s =>
      intro y hy
      have hy' : (⟨y, true⟩ : ScatteredDoubleInterval) = ⟨s, false⟩ := mem_singleton_iff.1 hy
      exact (Bool.false_ne_true (congrArg ScatteredDouble.upper hy').symm).elim
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hcov_o (fun p hpK ↦ by
    cases hb : p.upper with
    | false =>
      exact mem_iUnion.2 ⟨Option.some p.coord, mem_singleton_iff.2 (ScatteredDouble.ext rfl hb)⟩
    | true =>
      exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨hb, hdist p hpK hb⟩⟩)
  -- `Metric.ball r (δ / 2)` is infinite, and every `s` in it has `⟨s, false⟩ ∈ K \ W₀`.
  have hinf_ball : (Metric.ball r (δ / 2)).Infinite := by
    let δ' := min (δ / 2) (r : ℝ)
    have hδ'pos : 0 < δ' := lt_min (by positivity) hr0
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ ↦ (⟨(r : ℝ) - δ' / ((n : ℝ) + 2), by
        have : δ' / ((n : ℝ) + 2) ≤ δ' := div_le_self hδ'pos.le (by linarith)
        have : δ' ≤ (r : ℝ) := min_le_right _ _
        linarith, by
        have : 0 < δ' / ((n : ℝ) + 2) := by positivity
        linarith [r.property.2]⟩ : I))
      (fun a b hab ↦ ?_) (fun n ↦ ?_)
    · have hval := congrArg Subtype.val hab
      dsimp only at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have heq : δ' / ((a : ℝ) + 2) = δ' / ((b : ℝ) + 2) := by linarith
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have hmul := (div_eq_div_iff ha.ne' hb.ne').1 heq
        nlinarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
    · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      dsimp only
      have h1 : 0 < δ' / ((n : ℝ) + 2) := by positivity
      have h2 : δ' / ((n : ℝ) + 2) < δ' := div_lt_self hδ'pos (by linarith)
      rw [show (r : ℝ) - δ' / ((n : ℝ) + 2) - (r : ℝ) = -(δ' / ((n : ℝ) + 2)) by ring,
        abs_neg, abs_of_pos h1]
      exact lt_of_lt_of_le h2 (min_le_left _ _)
  let Ffin : Finset I := t.image fun i ↦ i.getD 0
  have hsub_t : Metric.ball r (δ / 2) ⊆ (Ffin : Set I) := fun s hs ↦ by
    have hsV : s ∈ V := hballδ (Metric.ball_subset_ball (by linarith) hs)
    have hsK : (⟨s, false⟩ : ScatteredDoubleInterval) ∈ K := hUK (hVsub s hsV)
    obtain ⟨i, hit, hsi⟩ := mem_iUnion₂.1 (ht hsK)
    cases i with
    | none =>
      rcases hsi with ⟨hf, -⟩ | ⟨-, hgt⟩
      · exact (Bool.false_ne_true hf).elim
      · exact ((Metric.mem_ball.1 hs).not_ge hgt.le).elim
    | some s' =>
      have hss' : s = s' := congrArg ScatteredDouble.coord (mem_singleton_iff.1 hsi)
      subst hss'
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some s, hit, rfl⟩)
  exact hinf_ball (Ffin.finite_toSet.subset hsub_t)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredDoubleInterval := fun h ↦ by
  have : WeaklyLocallyCompactSpace ScatteredDoubleInterval := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_semiregularSpace : ¬SemiregularSpace ScatteredDoubleInterval := by
  intro h
  let U₀ : Set ScatteredDoubleInterval := {⟨0, true⟩} ∪ {q | q.upper = false}
  have hU₀o : IsOpen U₀ := fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  obtain ⟨W, hWreg, h0W, hWsub⟩ := h.isTopologicalBasis.isOpen_iff.1 hU₀o ⟨0, true⟩ (Or.inl rfl)
  have hWo : IsOpen W := h.isTopologicalBasis.isOpen hWreg
  obtain ⟨V, hVo, h0V, hVsub⟩ := hWo 0 h0W
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let s : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have hs0 : s ≠ 0 := fun hEq ↦ by
    have : (0 : ℝ) < min (ε / 2) 1 := lt_min (by positivity) zero_lt_one
    have hval := congrArg Subtype.val hEq
    dsimp only [Icc.coe_zero, s] at hval
    linarith
  have hsV : s ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_nonneg (by positivity)]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  -- `{⟨s, true⟩} ∪ (V × {false})` is an open nhd of `⟨s, true⟩` contained in `closure W`!
  have hs_int : (⟨s, true⟩ : ScatteredDoubleInterval) ∈ interior (closure W) := by
    let O : Set ScatteredDoubleInterval := {⟨s, true⟩} ∪ {q | q.upper = false ∧ q.coord ∈ V}
    have hOo : IsOpen O := fun y hy ↦ by
      rcases hy with hy | ⟨hf, -⟩
      · have hsy : s = y := (congrArg ScatteredDouble.coord hy).symm
        exact ⟨V, hVo, hsy ▸ hsV, fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
      · exact (Bool.false_ne_true hf.symm).elim
    have hOsub : O ⊆ closure W := by
      rintro q (rfl | ⟨hqf, hqV⟩)
      · exact (ScatteredDouble.specializes_false_true s).mem_closed isClosed_closure
          (subset_closure (hVsub s hsV))
      · have hqeq : q = ⟨q.coord, false⟩ := ScatteredDouble.ext rfl hqf
        exact subset_closure (hqeq ▸ hVsub q.coord hqV)
    exact (interior_maximal hOsub hOo) (Or.inl rfl)
  have hsW : (⟨s, true⟩ : ScatteredDoubleInterval) ∈ W := by
    have : interior (closure W) = W := hWreg
    rwa [← this]
  rcases hWsub hsW with h1 | h2
  · exact hs0 (congrArg ScatteredDouble.coord h1)
  · exact Bool.false_ne_true h2.symm

theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase ScatteredDoubleInterval := by
  intro h
  obtain ⟨B, hBb, hBlf⟩ := h.exists_basis
  have hex : ∀ t : I, ∃ n : ℕ, ∃ b ∈ B n, (⟨t, true⟩ : ScatteredDoubleInterval) ∈ b ∧
      b ⊆ {⟨t, true⟩} ∪ {q | q.upper = false} := by
    intro t
    have hUo : IsOpen ({⟨t, true⟩} ∪ {q : ScatteredDoubleInterval | q.upper = false}) :=
      fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
    obtain ⟨b, hb, htb, hbsub⟩ := hBb.isOpen_iff.1 hUo ⟨t, true⟩ (Or.inl rfl)
    obtain ⟨n, hbn⟩ := mem_iUnion.1 hb
    exact ⟨n, b, hbn, htb, hbsub⟩
  choose n b hbn htb hbsub using hex
  have hrat : ∀ t : I, ∃ p q : ℚ, (p : ℝ) < (t : ℝ) ∧ (t : ℝ) < (q : ℝ) ∧
      ∀ s : I, (p : ℝ) < (s : ℝ) → (s : ℝ) < (q : ℝ) →
        (⟨s, false⟩ : ScatteredDoubleInterval) ∈ b t := by
    intro t
    have hbo : IsOpen (b t) := hBb.isOpen (mem_iUnion.2 ⟨n t, hbn t⟩)
    obtain ⟨V, hVo, htV, hVsub⟩ := hbo t (htb t)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
    refine ⟨p, q, hp2, hq1, fun s hs1 hs2 ↦ hVsub s (hball ?_)⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose p q hp hq hsub using hrat
  -- Pigeonhole: `I` is uncountable, `ℕ × ℚ × ℚ` is countable, so some fibre is infinite!
  let tag : I → ℕ × ℚ × ℚ := fun t ↦ (n t, p t, q t)
  have hex_inf : ∃ k : ℕ × ℚ × ℚ, (tag ⁻¹' {k}).Infinite := by
    by_contra hall
    push Not at hall
    have hIc : (Set.univ : Set I).Countable := by
      have : (Set.univ : Set I) = ⋃ k : ℕ × ℚ × ℚ, tag ⁻¹' {k} := by ext t; simp only [mem_univ,
          mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
      rw [this]
      exact countable_iUnion fun k ↦ (hall k).countable
    have : Countable I := countable_univ_iff.1 hIc
    have hI : #I = 𝔠 := by
      refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
      rw [← Cardinal.mk_Ioo_real zero_lt_one]
      exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
        (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
        (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
    exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)
  obtain ⟨⟨n₀, p₀, q₀⟩, hinf⟩ := hex_inf
  obtain ⟨t₀, ht₀⟩ := hinf.nonempty
  have ht₀eq : n t₀ = n₀ ∧ p t₀ = p₀ ∧ q t₀ = q₀ := by
    have h1 := Prod.mk.inj ht₀
    exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
  -- Every `t ∈ tag ⁻¹' {(n₀, p₀, q₀)}` has `⟨t₀, false⟩ ∈ b t`, and `t ↦ b t` is injective!
  obtain ⟨W, hWnhds, hWfin⟩ := hBlf n₀ ⟨t₀, false⟩
  have ht₀W : (⟨t₀, false⟩ : ScatteredDoubleInterval) ∈ W := mem_of_mem_nhds hWnhds
  let S : Set I := tag ⁻¹' {(n₀, p₀, q₀)}
  have hinj : InjOn b S := by
    intro t₁ ht₁ t₂ ht₂ hEq
    have hmem : (⟨t₁, true⟩ : ScatteredDoubleInterval) ∈ b t₂ := hEq ▸ htb t₁
    rcases hbsub t₂ hmem with h1 | h2
    · exact congrArg ScatteredDouble.coord h1
    · exact (Bool.false_ne_true h2.symm).elim
  have himg : b '' S ⊆ {U : Set ScatteredDoubleInterval | U ∈ B n₀ ∧ (W ∩ U).Nonempty} := by
    rintro _ ⟨t, ht, rfl⟩
    have hteq : n t = n₀ ∧ p t = p₀ ∧ q t = q₀ := by
      have h1 := Prod.mk.inj ht
      exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
    refine ⟨hteq.1 ▸ hbn t, ⟨t₀, false⟩, ht₀W, ?_⟩
    exact hsub t t₀ (hteq.2.1 ▸ ht₀eq.2.1 ▸ hp t₀) (hteq.2.2 ▸ ht₀eq.2.2 ▸ hq t₀)
  have hfin_set : {U : Set ScatteredDoubleInterval | U ∈ B n₀ ∧ (W ∩ U).Nonempty}.Finite := by
    have h1 := hWfin.image (Subtype.val : B n₀ → Set ScatteredDoubleInterval)
    refine h1.subset fun U ⟨hUB, hUW⟩ ↦ ⟨⟨U, hUB⟩, ?_, rfl⟩
    obtain ⟨w, hwW, hwU⟩ := hUW
    exact ⟨w, hwU, hwW⟩
  exact (hinf.image hinj) (hfin_set.subset himg)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScatteredDoubleInterval := by
  let F : I → Set ScatteredDoubleInterval := fun t ↦ {⟨t, false⟩, ⟨t, true⟩}
  have hunc : ¬Countable I := fun _ ↦ by
    have hI : #I = 𝔠 := by
      refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
      rw [← Cardinal.mk_Ioo_real zero_lt_one]
      exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
        (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
        (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
    exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hunc F ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;> exact hne (congrArg ScatteredDouble.coord h)
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (ScatteredDouble.specializes_false_true t)
  · intro t
    exact ⟨⟨t, false⟩, Or.inl rfl, ⟨t, true⟩, Or.inr rfl, fun h ↦
      Bool.false_ne_true (congrArg ScatteredDouble.upper h)⟩

end ScatteredDoubleIntervalClosures

namespace ScatteredOmegaOneNatTailClosures

/-- Helper: `base ⟨t, α⟩ ⤳ base ⟨t, β⟩` whenever `α ≤ β`. -/
private theorem specializes_base_le (t : I) {α β : OmegaOne} (h : α ≤ β) :
    ScatteredOmegaOneNatTail.base ⟨t, α⟩ ⤳ ScatteredOmegaOneNatTail.base ⟨t, β⟩ := by
  rw [specializes_iff_forall_open]
  intro U hUo hβU
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact hβU
  · exact hUo.1.1 t β α hβU hlt

/-- Helper: `base ⟨0, α⟩ ⤳ tail n` for all `α` and `n`. -/
private theorem specializes_base_tail (α : OmegaOne) (n : ℕ) :
    ScatteredOmegaOneNatTail.base ⟨0, α⟩ ⤳ ScatteredOmegaOneNatTail.tail n := by
  rw [specializes_iff_forall_open]
  intro U hUo hnU
  obtain ⟨V, -, h0V, hsub⟩ := hUo.2.2 n hnU
  exact hsub 0 h0V α

/-- Helper: `tail m ⤳ tail n` whenever `m ≤ n`. -/
private theorem specializes_tail_le {m n : ℕ} (h : m ≤ n) :
    ScatteredOmegaOneNatTail.tail m ⤳ ScatteredOmegaOneNatTail.tail n := by
  rw [specializes_iff_forall_open]
  intro U hUo hnU
  exact hUo.2.1 m n h hnU

private theorem mk_I : #I = 𝔠 := by
  refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
  rw [← Cardinal.mk_Ioo_real zero_lt_one]
  exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
    (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
    (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))

private theorem not_countable_I : ¬Countable I := fun _ ↦
  Cardinal.aleph0_lt_continuum.not_ge (mk_I ▸ Cardinal.mk_le_aleph0)

theorem mk_eq_continuum : #ScatteredOmegaOneNatTail = 𝔠 := by
  have e : ScatteredOmegaOneNatTail ≃ (I × OmegaOne) ⊕ ℕ :=
    { toFun := fun | .base p => Sum.inl (p.coord, p.level) | .tail n => Sum.inr n
      invFun := fun | Sum.inl (t, α) => .base ⟨t, α⟩ | Sum.inr n => .tail n
      left_inv := fun | .base _ => rfl | .tail _ => rfl
      right_inv := fun | Sum.inl _ => rfl | Sum.inr _ => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_I, Cardinal.mk_nat]
  have hω₁ : #OmegaOne ≤ 𝔠 := by
    have hlt : #OmegaOne = Cardinal.aleph 1 := by
      change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hlt, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  have hne : #OmegaOne ≠ 0 := Cardinal.mk_ne_zero _
  rw [Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le hω₁ hne]
  exact Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le

theorem firstCountableTopology : FirstCountableTopology ScatteredOmegaOneNatTail := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | base p =>
    rcases p with ⟨t, α⟩
    by_cases hbot : α = ⊥
    · subst hbot
      have hopen : IsOpen ({ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩} :
          Set ScatteredOmegaOneNatTail) := by
        refine ⟨?_, (fun _ _ _ h ↦ (by cases h)), (fun _ h ↦ (by cases h))⟩
        refine ⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩
        · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          exact (not_lt_bot (hβbot ▸ hγβ)).elim
        · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          exact (lt_irrefl ⊥ (hβbot ▸ hβ)).elim
      have hB : (𝓝 (ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩)).HasBasis (fun _ : Unit ↦ True)
          (fun _ ↦ {ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩}) := by
        rw [Filter.hasBasis_iff]
        intro U
        exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
          fun ⟨_, _, hsub⟩ ↦ mem_of_superset (hopen.mem_nhds rfl) hsub⟩
      exact hB.isCountablyGenerated
    · have hpos : (⊥ : OmegaOne) < α := bot_lt_iff_ne_bot.2 hbot
      let B (n : ℕ) : Set ScatteredOmegaOneNatTail :=
        {ScatteredOmegaOneNatTail.base ⟨t, α⟩} ∪
          {z | ∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ β < α ∧
            s ∈ Metric.ball t (1 / ((n : ℝ) + 1))}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩,
          fun _ _ _ h ↦ (by rcases h with h | ⟨_, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, h, -⟩ <;> cases h)⟩
        · rcases hs with hs | ⟨s', β', heq, hβ'α, hs'b⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs)
            have ht' : s = t := congrArg ScatteredOmegaOneInterval.coord hp
            have hα' : β = α := congrArg ScatteredOmegaOneInterval.level hp
            exact Or.inr ⟨s, γ, rfl, hα' ▸ hγβ, ht' ▸ Metric.mem_ball_self (by positivity)⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective heq
            have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord hp
            have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level hp
            exact Or.inr ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α), hs' ▸ hs'b⟩
        · rcases hs with hs | ⟨s', β', heq, hβ'α, hs'b⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs)
            have ht' : s = t := congrArg ScatteredOmegaOneInterval.coord hp
            have hα' : β = α := congrArg ScatteredOmegaOneInterval.level hp
            refine ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball,
              ht' ▸ Metric.mem_ball_self (by positivity), fun u hu γ hγβ ↦
              Or.inr ⟨u, γ, rfl, hα' ▸ hγβ, hu⟩⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective heq
            have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord hp
            have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level hp
            refine ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball, hs' ▸ hs'b,
              fun u hu γ hγβ ↦ Or.inr ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α), hu⟩⟩
      have hB : (𝓝 (ScatteredOmegaOneNatTail.base ⟨t, α⟩)).HasBasis (fun _ : ℕ ↦ True) B := by
        rw [Filter.hasBasis_iff]
        intro U
        constructor
        · intro hU
          obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
          obtain ⟨V, hVo, htV, hVsub⟩ := hWo.1.2 t α hpW hpos
          obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hεpos
          refine ⟨n, trivial, fun z hz ↦ hWU ?_⟩
          rcases hz with rfl | ⟨s, β, rfl, hβα, hsb⟩
          · exact hpW
          · exact hVsub s (hball (Metric.ball_subset_ball hn.le hsb)) β hβα
        · rintro ⟨n, -, hsub⟩
          exact mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hsub
      exact hB.isCountablyGenerated
  | tail n =>
    let B (k : ℕ) : Set ScatteredOmegaOneNatTail :=
      {z | (∃ m ≤ n, z = ScatteredOmegaOneNatTail.tail m) ∨
        (∃ s α, z = ScatteredOmegaOneNatTail.base ⟨s, α⟩ ∧
          s ∈ Metric.ball (0 : I) (1 / ((k : ℝ) + 1)))}
    have hBo : ∀ k, IsOpen (B k) := fun k ↦ by
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m j hmj hj ↦ ?_, fun m hm ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', α', heq, hsb⟩
        · cases h
        · have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, hs' ▸ hsb⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', α', heq, hsb⟩
        · cases h
        · have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Metric.ball 0 (1 / ((k : ℝ) + 1)), Metric.isOpen_ball, hs' ▸ hsb,
            fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hj with ⟨r, hrn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmj.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hrn), rfl⟩
        · cases h
      · exact ⟨Metric.ball 0 (1 / ((k : ℝ) + 1)), Metric.isOpen_ball,
          Metric.mem_ball_self (by positivity), fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
    have hB : (𝓝 (ScatteredOmegaOneNatTail.tail n)).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hnW⟩ := mem_nhds_iff.1 hU
        obtain ⟨V, hVo, h0V, hVsub⟩ := hWo.2.2 n hnW
        obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hεpos
        refine ⟨k, trivial, fun z hz ↦ hWU ?_⟩
        rcases hz with ⟨m, hmn, rfl⟩ | ⟨s, α, rfl, hsb⟩
        · exact hWo.2.1 m n hmn hnW
        · exact hVsub s (hball (Metric.ball_subset_ball hk.le hsb)) α
      · rintro ⟨k, -, hsub⟩
        exact mem_of_superset ((hBo k).mem_nhds (Or.inl ⟨n, le_rfl, rfl⟩)) hsub
    exact hB.isCountablyGenerated

theorem not_ccc :
    ¬(∀ S : Set (Set ScatteredOmegaOneNatTail),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set ScatteredOmegaOneNatTail) :=
    range fun t : I ↦ ({ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩
    refine ⟨⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩,
      fun _ _ _ h ↦ (by cases h), fun _ h ↦ (by cases h)⟩, singleton_nonempty _⟩
    · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
      exact (not_lt_bot (hβbot ▸ hγβ)).elim
    · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
      exact (lt_irrefl ⊥ (hβbot ▸ hβ)).elim) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : (⟨t₁, ⊥⟩ : ScatteredOmegaOneInterval) = ⟨t₂, ⊥⟩ :=
      ScatteredOmegaOneNatTail.base_injective
        ((mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2))
    have ht12 : t₁ = t₂ := congrArg ScatteredOmegaOneInterval.coord h12
    exact hne (ht12 ▸ rfl))
  have : Countable S := hSc.to_subtype
  exact not_countable_I (Function.Injective.countable
    (f := fun t : I ↦ (⟨{ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩}, ⟨t, rfl⟩⟩ : S))
    (fun a b h ↦ congrArg ScatteredOmegaOneInterval.coord
      (ScatteredOmegaOneNatTail.base_injective (singleton_injective (congrArg Subtype.val h)))))

theorem not_lindelofSpace : ¬LindelofSpace ScatteredOmegaOneNatTail := by
  intro hL
  let cov : OmegaOne ⊕ ℕ → Set ScatteredOmegaOneNatTail
    | Sum.inl α => {z | ∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ β < α}
    | Sum.inr n => {z | (∃ k ≤ n, z = ScatteredOmegaOneNatTail.tail k) ∨
        (∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ (t : ℝ) < 1 / 2)}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | inl α =>
      refine ⟨⟨fun s β γ ⟨t', β', heq, hβ'α⟩ hγβ ↦ ?_,
        fun s β ⟨t', β', heq, hβ'α⟩ _ ↦ ?_⟩,
        fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨Set.univ, isOpen_univ, mem_univ _,
          fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
    | inr n =>
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m k hmk hk ↦ ?_, fun m _ ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨t', β', heq, ht'⟩
        · cases h
        · have hs' : s = t' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, hs' ▸ ht'⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨t', β', heq, ht'⟩
        · cases h
        · have hs' : s = t' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨{u : I | (u : ℝ) < 1 / 2}, isOpen_lt continuous_subtypeVal continuous_const,
            hs' ▸ ht', fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hk with ⟨j, hjn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmk.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hjn), rfl⟩
        · cases h
      · exact ⟨{u : I | (u : ℝ) < 1 / 2}, isOpen_lt continuous_subtypeVal continuous_const,
          by norm_num, fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
  have hcov : (Set.univ : Set ScatteredOmegaOneNatTail) ⊆ ⋃ i, cov i := fun z _ ↦ by
    cases z with
    | base p => exact mem_iUnion.2 ⟨Sum.inl (Order.succ p.level), p.coord, p.level, rfl,
        Order.lt_succ p.level⟩
    | tail n => exact mem_iUnion.2 ⟨Sum.inr n, Or.inl ⟨n, le_rfl, rfl⟩⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := ScatteredOmegaOneNatTail)).elim_countable_subcover cov hco hcov
  have hαc : (Sum.inl ⁻¹' S : Set OmegaOne).Countable := hSc.preimage Sum.inl_injective
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hαc
  obtain ⟨i, hiS, hi⟩ := mem_iUnion₂.1 (hScov (mem_univ (ScatteredOmegaOneNatTail.base ⟨1, γ⟩)))
  cases i with
  | inl α =>
    obtain ⟨_, β, heq, hβα⟩ := hi
    have hγβ : γ = β := congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective heq)
    have hαγ : α ≤ γ := hγ hiS
    exact (hγβ ▸ hβα).not_ge hαγ
  | inr n =>
    rcases hi with ⟨_, _, h⟩ | ⟨t, _, heq, ht⟩
    · cases h
    · have ht1 : (1 : I) = t := congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective heq)
      have h1 : ((1 : I) : ℝ) < 1 / 2 := ht1 ▸ ht
      norm_num at h1

theorem limitPointCompact :
    ∀ s : Set ScatteredOmegaOneNatTail, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_cases htail : ∃ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ s
  · obtain ⟨n, hn⟩ := htail
    refine ⟨ScatteredOmegaOneNatTail.tail (n + 1), accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    obtain ⟨W, hWU, hWo, h1W⟩ := mem_nhds_iff.1 hU
    exact ⟨ScatteredOmegaOneNatTail.tail n,
      ⟨hWU (hWo.2.1 n (n + 1) (Nat.le_succ n) h1W), hn⟩,
      fun h ↦ by have := ScatteredOmegaOneNatTail.tail_injective h; omega⟩
  · push Not at htail
    have hpre_inf : (ScatteredOmegaOneNatTail.base ⁻¹' s).Infinite := by
      have himg : ScatteredOmegaOneNatTail.base '' (ScatteredOmegaOneNatTail.base ⁻¹' s) = s := by
        ext z
        cases z with
        | base p => exact ⟨fun ⟨_, h, heq⟩ ↦ ScatteredOmegaOneNatTail.base_injective heq ▸ h,
            fun h ↦ ⟨p, h, rfl⟩⟩
        | tail n => exact ⟨fun ⟨_, _, h⟩ ↦ (by cases h), fun h ↦ (htail n h).elim⟩
      intro hfin
      exact hs (himg ▸ hfin.image _)
    let e := Set.Infinite.natEmbedding _ hpre_inf
    let u : ℕ → ScatteredOmegaOneInterval := fun n ↦ (e n).val
    have hu_inj : Injective u := Subtype.val_injective.comp e.injective
    have hu_mem : ∀ n, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' s := fun n ↦ (e n).property
    have := ScatteredOmegaOneInterval.countablyCompactSpace
    obtain ⟨p, _, hp⟩ := (CountablyCompactSpace.isCountablyCompact_univ
      (E := ScatteredOmegaOneInterval)).seq_clusterPt u (Eventually.of_forall fun _ ↦ mem_univ _)
    refine ⟨ScatteredOmegaOneNatTail.base p, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    have hfreq : ∃ᶠ n in atTop, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' U :=
      mapClusterPt_iff_frequently.1 hp _
        (ScatteredOmegaOneNatTail.continuous_base.continuousAt.preimage_mem_nhds hU)
    have hex : ∃ n, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' U ∧ u n ≠ p := by
      by_contra hall
      push Not at hall
      obtain ⟨n₁, hn₁⟩ := (Filter.frequently_atTop.1 hfreq) 0
      obtain ⟨n₂, hn₂ge, hn₂⟩ := (Filter.frequently_atTop.1 hfreq) (n₁ + 1)
      have hEq : u n₁ = u n₂ := (hall n₁ hn₁.2).trans (hall n₂ hn₂).symm
      have := hu_inj hEq
      omega
    obtain ⟨n, hnU, hnp⟩ := hex
    exact ⟨ScatteredOmegaOneNatTail.base (u n), ⟨hnU, hu_mem n⟩,
      fun h ↦ hnp (ScatteredOmegaOneNatTail.base_injective h)⟩

theorem pseudocompactSpace : PseudocompactSpace ScatteredOmegaOneNatTail := by
  refine ⟨fun f ↦ ?_⟩
  let g : I → ℝ := fun t ↦ f (ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩)
  have hfeq_base : ∀ p : ScatteredOmegaOneInterval,
      f (ScatteredOmegaOneNatTail.base p) = g p.coord :=
    fun p ↦ ((specializes_base_le p.coord bot_le).map f.continuous).eq.symm
  have hfeq_tail : ∀ n : ℕ, f (ScatteredOmegaOneNatTail.tail n) = g 0 := fun n ↦
    ((specializes_base_tail ⊥ n).map f.continuous).eq.symm
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro t
    rw [Metric.continuousAt_iff]
    intro ε hε
    have hopen : IsOpen (f ⁻¹' Metric.ball (g t) ε) :=
      Metric.isOpen_ball.preimage f.continuous
    have htmem : ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩ ∈ f ⁻¹' Metric.ball (g t) ε := by
      change f (ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩) ∈ Metric.ball (g t) ε
      rw [hfeq_base]
      exact Metric.mem_ball_self hε
    obtain ⟨V, hVo, htV, hVsub⟩ := hopen.1.2 t (Order.succ ⊥) htmem (Order.lt_succ ⊥)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    exact ⟨δ, hδ, fun s hs ↦ hVsub s (hball hs) ⊥ (Order.lt_succ ⊥)⟩
  have hcomp : IsCompact (range g) := isCompact_univ.image hgc |> fun h ↦ by rwa [image_univ] at h
  have hrange : range f = range g := by
    ext r
    constructor
    · rintro ⟨z, rfl⟩
      cases z with
      | base p => exact ⟨p.coord, (hfeq_base p).symm⟩
      | tail n => exact ⟨0, (hfeq_tail n).symm⟩
    · rintro ⟨t, rfl⟩
      exact ⟨ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, rfl⟩
  rw [hrange]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace ScatteredOmegaOneNatTail := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let K : Set ScatteredOmegaOneNatTail :=
    insert (ScatteredOmegaOneNatTail.base ⟨0, Order.succ ⊥⟩)
      (range fun n : ℕ ↦ ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩)
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, hVo, h0V, hVsub⟩ := (hUo i₀).1.2 0 (Order.succ ⊥) hi₀ (Order.lt_succ ⊥)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    have hcovn : ∀ n : ℕ, ∃ i : ι, ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩ ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range N).image f), fun p hp ↦ ?_⟩
    rcases hp with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · refine mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          hVsub (pts n) (hball ?_) ⊥ (Order.lt_succ ⊥)⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
          show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos (by positivity)]
        dsimp only [pts]
        have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 2 := by
          have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 (not_lt.1 hn)
          linarith
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦ ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have hval := congrArg (fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ))
        (ScatteredOmegaOneNatTail.base_injective hab)
      dsimp only [pts] at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have := (div_eq_div_iff ha.ne' hb.ne').1 hval
        linarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  exact hinf (hfin.subset (subset_insert _ _))

theorem coherentSpace : CoherentSpace ScatteredOmegaOneNatTail := by
  refine ScatteredHelpers.coherentSpace_of_proj_unitInterval ScatteredOmegaOneNatTail.proj
    ScatteredOmegaOneNatTail.continuous_proj ?_ ?_
  · intro x y hxy
    cases x with
    | base p =>
      cases y with
      | base q =>
        rcases p with ⟨tp, αp⟩
        rcases q with ⟨tq, αq⟩
        have hcoord : tp = tq := hxy
        subst hcoord
        rcases le_total αp αq with h | h
        · exact Or.inl (specializes_base_le tp h)
        · exact Or.inr (specializes_base_le tp h)
      | tail n =>
        have hp0 : p.coord = 0 := hxy
        exact Or.inl (by
          have : p = ⟨0, p.level⟩ := ScatteredOmegaOneInterval.ext hp0 rfl
          rw [this]; exact specializes_base_tail p.level n)
    | tail m =>
      cases y with
      | base q =>
        have hq0 : q.coord = 0 := hxy.symm
        exact Or.inr (by
          have : q = ⟨0, q.level⟩ := ScatteredOmegaOneInterval.ext hq0 rfl
          rw [this]; exact specializes_base_tail q.level m)
      | tail n =>
        rcases le_total m n with h | h
        · exact Or.inl (specializes_tail_le h)
        · exact Or.inr (specializes_tail_le h)
  · intro K hKc _ c hne
    by_cases htail : c = 0 ∧ ∃ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ K
    · rcases htail with ⟨rfl, n₀, hn₀⟩
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
        (fun n : ℕ ↦ range ScatteredOmegaOneNatTail.base ∪
          {x | ∃ k ≤ n, x = ScatteredOmegaOneNatTail.tail k})
        ScatteredOmegaOneNatTail.isOpen_base_union_tail_le
        (fun z _ ↦ by
          cases z with
          | base p => exact mem_iUnion.2 ⟨0, Or.inl ⟨p, rfl⟩⟩
          | tail n => exact mem_iUnion.2 ⟨n, Or.inr ⟨n, le_rfl, rfl⟩⟩)
      have hbdd : BddAbove (ScatteredOmegaOneNatTail.tail ⁻¹' K) := by
        refine ⟨t.sup id, fun n hn ↦ ?_⟩
        obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hn)
        rcases hi with ⟨_, h⟩ | ⟨k, hki, heq⟩
        · cases h
        · have hnk : n = k := ScatteredOmegaOneNatTail.tail_injective heq
          exact (hnk ▸ hki).trans (Finset.le_sup (f := id) hit)
      let m := sSup (ScatteredOmegaOneNatTail.tail ⁻¹' K)
      have hmK : ScatteredOmegaOneNatTail.tail m ∈ K := Nat.sSup_mem ⟨n₀, hn₀⟩ hbdd
      refine ⟨ScatteredOmegaOneNatTail.tail m, ⟨hmK, rfl⟩, fun y ⟨hyK, hy0⟩ ↦ ?_⟩
      cases y with
      | base p =>
        have hp0 : p.coord = 0 := mem_singleton_iff.1 hy0
        have hp : p = ⟨0, p.level⟩ := ScatteredOmegaOneInterval.ext hp0 rfl
        rw [hp]; exact specializes_base_tail p.level m
      | tail k => exact specializes_tail_le (le_csSup hbdd hyK)
    · have hno_tail : ∀ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ K →
          ScatteredOmegaOneNatTail.proj (ScatteredOmegaOneNatTail.tail n) ≠ c := by
        intro n hnK h0c
        exact htail ⟨h0c.symm, n, hnK⟩
      let A : Set OmegaOne := {α | ScatteredOmegaOneNatTail.base ⟨c, α⟩ ∈ K}
      have hAne : A.Nonempty := by
        obtain ⟨y, hyK, hyc⟩ := hne
        cases y with
        | base p =>
          have hpc : p.coord = c := mem_singleton_iff.1 hyc
          have hpEq : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
          exact ⟨p.level, hpEq ▸ hyK⟩
        | tail n => exact (hno_tail n hyK (mem_singleton_iff.1 hyc)).elim
      by_contra hno_max
      have hno_top : ∀ α ∈ A, ∃ β ∈ A, α < β := by
        intro α hαA
        by_contra hall
        push Not at hall
        apply hno_max
        refine ⟨ScatteredOmegaOneNatTail.base ⟨c, α⟩, ⟨hαA, rfl⟩, fun y ⟨hyK, hyc⟩ ↦ ?_⟩
        cases y with
        | base p =>
          have hpc : p.coord = c := mem_singleton_iff.1 hyc
          have hp : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
          have hpA : p.level ∈ A := hp ▸ hyK
          rw [hp]; exact specializes_base_le c (hall p.level hpA)
        | tail n => exact (hno_tail n hyK (mem_singleton_iff.1 hyc)).elim
      let cov : Option A → Set ScatteredOmegaOneNatTail
        | Option.none => ScatteredOmegaOneNatTail.proj ⁻¹' ({c} : Set I)ᶜ
        | Option.some α => {z | ∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ β < α.val}
      have hco : ∀ i : Option A, IsOpen (cov i) := by
        rintro (_ | α)
        · exact isClosed_singleton.isOpen_compl.preimage
            ScatteredOmegaOneNatTail.continuous_proj
        · refine ⟨⟨fun s β γ ⟨_, β', heq, hβ'α⟩ hγβ ↦ ?_,
            fun s β ⟨_, β', heq, hβ'α⟩ _ ↦ ?_⟩,
            fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
          · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
              (ScatteredOmegaOneNatTail.base_injective heq)
            exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
          · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
              (ScatteredOmegaOneNatTail.base_injective heq)
            exact ⟨Set.univ, isOpen_univ, mem_univ _,
              fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hco (fun z hzK ↦ by
        by_cases hzc : ScatteredOmegaOneNatTail.proj z = c
        · cases z with
          | base p =>
            have hpc : p.coord = c := hzc
            have hp : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
            have hpA : p.level ∈ A := hp ▸ hzK
            obtain ⟨β, hβA, hpβ⟩ := hno_top p.level hpA
            exact mem_iUnion.2 ⟨Option.some ⟨β, hβA⟩, p.coord, p.level, rfl, hpβ⟩
          | tail n => exact (hno_tail n hzK hzc).elim
        · exact mem_iUnion.2 ⟨Option.none, hzc⟩)
      classical
      let S : Finset OmegaOne := t.biUnion fun i ↦ match i with
        | Option.none => ∅
        | Option.some α => {α.val}
      obtain ⟨α₀, hα₀A⟩ := hAne
      by_cases hSne : S.Nonempty
      · let m := S.max' hSne
        have hmA : m ∈ A := by
          obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.1 (Finset.max'_mem S hSne)
          cases i with
          | none => simp only [Finset.notMem_empty] at hi
          | some α =>
            have hmEq : S.max' hSne = α.val := Finset.mem_singleton.1 hi
            change S.max' hSne ∈ A
            rw [hmEq]
            exact α.property
        obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hmA)
        cases i with
        | none => exact hi rfl
        | some α =>
          obtain ⟨_, β, heq, hβα⟩ := hi
          have hmβ : m = β := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          have hαm : α.val ≤ m := Finset.le_max' S α.val
            (Finset.mem_biUnion.2 ⟨Option.some α, hit, Finset.mem_singleton_self _⟩)
          exact (hmβ ▸ hβα).not_ge hαm
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hα₀A)
        cases i with
        | none => exact hi rfl
        | some α =>
          exact hSne ⟨α.val, Finset.mem_biUnion.2 ⟨Option.some α, hit, Finset.mem_singleton_self _⟩⟩

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (ScatteredOmegaOneNatTail.tail 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo.2.2 0 h0U
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let t : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have htpos : (0 : ℝ) < (t : ℝ) := lt_min (by positivity) zero_lt_one
  have htV : t ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos htpos]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  let cov : OmegaOne ⊕ ℕ → Set ScatteredOmegaOneNatTail
    | Sum.inl α => {z | ∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ β < α}
    | Sum.inr n => {z | (∃ k ≤ n, z = ScatteredOmegaOneNatTail.tail k) ∨
        (∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ (s : ℝ) < (t : ℝ))}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | inl α =>
      refine ⟨⟨fun s β γ ⟨_, β', heq, hβ'α⟩ hγβ ↦ ?_,
        fun s β ⟨_, β', heq, hβ'α⟩ _ ↦ ?_⟩,
        fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨Set.univ, isOpen_univ, mem_univ _,
          fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
    | inr n =>
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m k hmk hk ↦ ?_, fun m _ ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', _, heq, hs'⟩
        · cases h
        · have heq' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, heq' ▸ hs'⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', _, heq, hs'⟩
        · cases h
        · have heq' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨{u : I | (u : ℝ) < (t : ℝ)}, isOpen_lt continuous_subtypeVal continuous_const,
            heq' ▸ hs', fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hk with ⟨j, hjn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmk.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hjn), rfl⟩
        · cases h
      · exact ⟨{u : I | (u : ℝ) < (t : ℝ)}, isOpen_lt continuous_subtypeVal continuous_const,
          htpos, fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
  obtain ⟨F, hF⟩ := hKc.elim_finite_subcover cov hco (fun z _ ↦ by
    cases z with
    | base p => exact mem_iUnion.2 ⟨Sum.inl (Order.succ p.level), p.coord, p.level, rfl,
        Order.lt_succ p.level⟩
    | tail n => exact mem_iUnion.2 ⟨Sum.inr n, Or.inl ⟨n, le_rfl, rfl⟩⟩)
  classical
  let Afin : Finset OmegaOne := F.biUnion fun i ↦ match i with
    | Sum.inl α => {α}
    | Sum.inr _ => ∅
  let γ : OmegaOne := if hne : Afin.Nonempty then Afin.max' hne else ⊥
  have hmem : ScatteredOmegaOneNatTail.base ⟨t, γ⟩ ∈ K := hUK (hVsub t htV γ)
  obtain ⟨i, hiF, hi⟩ := mem_iUnion₂.1 (hF hmem)
  cases i with
  | inl α =>
    obtain ⟨_, β, heq, hβα⟩ := hi
    have hγβ : γ = β := congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective heq)
    have hαA : α ∈ Afin := Finset.mem_biUnion.2 ⟨Sum.inl α, hiF, Finset.mem_singleton_self α⟩
    have hαγ : α ≤ γ := by
      have hne : Afin.Nonempty := ⟨α, hαA⟩
      simp only [γ, hne, ↓reduceDIte]
      exact Finset.le_max' Afin α hαA
    exact (hγβ ▸ hβα).not_ge hαγ
  | inr n =>
    rcases hi with ⟨_, _, h⟩ | ⟨s, _, heq, hs⟩
    · cases h
    · have hts : t = s := congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective heq)
      exact (lt_irrefl (t : ℝ)) (hts ▸ hs)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredOmegaOneNatTail := fun h ↦ by
  have : WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_semiregularSpace : ¬SemiregularSpace ScatteredOmegaOneNatTail := by
  intro h
  let U₀ : Set ScatteredOmegaOneNatTail :=
    {ScatteredOmegaOneNatTail.base ⟨0, Order.succ ⊥⟩} ∪
      {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩}
  have hU₀o : IsOpen U₀ := by
    refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs _ ↦ ?_⟩,
      fun _ _ _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
      fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
    · rcases hs with hs | ⟨s', heq⟩
      · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
        have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
        exact Or.inr ⟨s, hγ ▸ rfl⟩
      · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact (not_lt_bot (hβ ▸ hγβ)).elim
    · rcases hs with hs | ⟨s', heq⟩
      · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
        refine ⟨Set.univ, isOpen_univ, mem_univ _, fun u _ γ hγβ ↦ ?_⟩
        have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
        exact Or.inr ⟨u, hγ ▸ rfl⟩
      · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        refine ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦
          (not_lt_bot (hβ ▸ hγβ)).elim⟩
  obtain ⟨W, hWreg, h0W, hWsub⟩ := h.isTopologicalBasis.isOpen_iff.1 hU₀o _ (Or.inl rfl)
  have hWo : IsOpen W := h.isTopologicalBasis.isOpen hWreg
  obtain ⟨V, hVo, h0V, hVsub⟩ := hWo.1.2 0 (Order.succ ⊥) h0W (Order.lt_succ ⊥)
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let s : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have hspos : (0 : ℝ) < (s : ℝ) := lt_min (by positivity) zero_lt_one
  have hs0 : s ≠ 0 := fun hEq ↦ by
    have : (s : ℝ) = 0 := congrArg Subtype.val hEq
    linarith
  have hsV : s ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos hspos]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  have hs_int : ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩ ∈ interior (closure W) := by
    let O : Set ScatteredOmegaOneNatTail :=
      {ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩} ∪
        {z | ∃ u ∈ V, z = ScatteredOmegaOneNatTail.base ⟨u, ⊥⟩}
    have hOo : IsOpen O := by
      refine ⟨⟨fun u β γ hu hγβ ↦ ?_, fun u β hu _ ↦ ?_⟩,
        fun _ _ _ h ↦ (by rcases h with h | ⟨_, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, h⟩ <;> cases h)⟩
      · rcases hu with hu | ⟨u', hu', heq⟩
        · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hu)
          have hu' : u = s := congrArg ScatteredOmegaOneInterval.coord hp
          have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level hp
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨u, hu' ▸ hsV, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact (not_lt_bot (hβ ▸ hγβ)).elim
      · rcases hu with hu | ⟨u', hu', heq⟩
        · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hu)
          have hu' : u = s := congrArg ScatteredOmegaOneInterval.coord hp
          have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level hp
          refine ⟨V, hVo, hu' ▸ hsV, fun v hv γ hγβ ↦ ?_⟩
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨v, hv, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦ (not_lt_bot (hβ ▸ hγβ)).elim⟩
    have hOsub : O ⊆ closure W := by
      rintro z (rfl | ⟨u, huV, rfl⟩)
      · exact (specializes_base_le s (Order.lt_succ ⊥).le).mem_closed isClosed_closure
          (subset_closure (hVsub s hsV ⊥ (Order.lt_succ ⊥)))
      · exact subset_closure (hVsub u huV ⊥ (Order.lt_succ ⊥))
    exact (interior_maximal hOsub hOo) (Or.inl rfl)
  have hsW : ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩ ∈ W := by
    have : interior (closure W) = W := hWreg
    rwa [← this]
  rcases hWsub hsW with h1 | ⟨u, hu⟩
  · exact hs0 (congrArg ScatteredOmegaOneInterval.coord
      (ScatteredOmegaOneNatTail.base_injective h1))
  · exact (Order.lt_succ (⊥ : OmegaOne)).ne' (congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective hu))

theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase ScatteredOmegaOneNatTail := by
  intro h
  obtain ⟨B, hBb, hBlf⟩ := h.exists_basis
  have hex : ∀ t : I, ∃ n : ℕ, ∃ b ∈ B n,
      ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩ ∈ b ∧
      b ⊆ {ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩} ∪
        {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩} := by
    intro t
    have hUo : IsOpen ({ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩} ∪
        {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩}) := by
      refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs _ ↦ ?_⟩,
        fun _ _ _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
      · rcases hs with hs | ⟨_, heq⟩
        · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨s, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact (not_lt_bot (hβ ▸ hγβ)).elim
      · rcases hs with hs | ⟨_, heq⟩
        · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          refine ⟨Set.univ, isOpen_univ, mem_univ _, fun u _ γ hγβ ↦ ?_⟩
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨u, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦ (not_lt_bot (hβ ▸ hγβ)).elim⟩
    obtain ⟨b, hb, htb, hbsub⟩ := hBb.isOpen_iff.1 hUo _ (Or.inl rfl)
    obtain ⟨n, hbn⟩ := mem_iUnion.1 hb
    exact ⟨n, b, hbn, htb, hbsub⟩
  choose n b hbn htb hbsub using hex
  have hrat : ∀ t : I, ∃ p q : ℚ, (p : ℝ) < (t : ℝ) ∧ (t : ℝ) < (q : ℝ) ∧
      ∀ s : I, (p : ℝ) < (s : ℝ) → (s : ℝ) < (q : ℝ) →
        ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩ ∈ b t := by
    intro t
    have hbo : IsOpen (b t) := hBb.isOpen (mem_iUnion.2 ⟨n t, hbn t⟩)
    obtain ⟨V, hVo, htV, hVsub⟩ := hbo.1.2 t (Order.succ ⊥) (htb t) (Order.lt_succ ⊥)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
    refine ⟨p, q, hp2, hq1, fun s hs1 hs2 ↦ hVsub s (hball ?_) ⊥ (Order.lt_succ ⊥)⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose p q hp hq hsub using hrat
  let tag : I → ℕ × ℚ × ℚ := fun t ↦ (n t, p t, q t)
  have hex_inf : ∃ k : ℕ × ℚ × ℚ, (tag ⁻¹' {k}).Infinite := by
    by_contra hall
    push Not at hall
    have hIc : (Set.univ : Set I).Countable := by
      have : (Set.univ : Set I) = ⋃ k : ℕ × ℚ × ℚ, tag ⁻¹' {k} := by ext t; simp only [mem_univ,
          mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
      rw [this]
      exact countable_iUnion fun k ↦ (hall k).countable
    exact not_countable_I (countable_univ_iff.1 hIc)
  obtain ⟨⟨n₀, p₀, q₀⟩, hinf⟩ := hex_inf
  obtain ⟨t₀, ht₀⟩ := hinf.nonempty
  have ht₀eq : n t₀ = n₀ ∧ p t₀ = p₀ ∧ q t₀ = q₀ := by
    have h1 := Prod.mk.inj ht₀
    exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
  obtain ⟨W, hWnhds, hWfin⟩ := hBlf n₀ (ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩)
  have ht₀W : ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩ ∈ W := mem_of_mem_nhds hWnhds
  let S : Set I := tag ⁻¹' {(n₀, p₀, q₀)}
  have hinj : InjOn b S := by
    intro t₁ _ t₂ _ hEq
    have hmem : ScatteredOmegaOneNatTail.base ⟨t₁, Order.succ ⊥⟩ ∈ b t₂ := hEq ▸ htb t₁
    rcases hbsub t₂ hmem with h1 | ⟨_, h2⟩
    · exact congrArg ScatteredOmegaOneInterval.coord (ScatteredOmegaOneNatTail.base_injective h1)
    · exact ((Order.lt_succ (⊥ : OmegaOne)).ne' (congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective h2))).elim
  have himg : b '' S ⊆ {U : Set ScatteredOmegaOneNatTail | U ∈ B n₀ ∧ (W ∩ U).Nonempty} := by
    rintro _ ⟨t, ht, rfl⟩
    have hteq : n t = n₀ ∧ p t = p₀ ∧ q t = q₀ := by
      have h1 := Prod.mk.inj ht
      exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
    refine ⟨hteq.1 ▸ hbn t, ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩, ht₀W, ?_⟩
    exact hsub t t₀ (hteq.2.1 ▸ ht₀eq.2.1 ▸ hp t₀) (hteq.2.2 ▸ ht₀eq.2.2 ▸ hq t₀)
  have hfin_set : {U : Set ScatteredOmegaOneNatTail | U ∈ B n₀ ∧ (W ∩ U).Nonempty}.Finite := by
    have h1 := hWfin.image (Subtype.val : B n₀ → Set ScatteredOmegaOneNatTail)
    refine h1.subset fun U ⟨hUB, hUW⟩ ↦ ⟨⟨U, hUB⟩, ?_, rfl⟩
    obtain ⟨w, hwW, hwU⟩ := hUW
    exact ⟨w, hwU, hwW⟩
  exact (hinf.image hinj) (hfin_set.subset himg)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScatteredOmegaOneNatTail := by
  let F : I → Set ScatteredOmegaOneNatTail := fun t ↦
    {ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩}
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected not_countable_I F
    ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;>
      exact hne (congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective h))
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (specializes_base_le t (Order.lt_succ ⊥).le)
  · intro t
    exact ⟨ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, Or.inl rfl,
      ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩, Or.inr rfl, fun h ↦
      (Order.lt_succ (⊥ : OmegaOne)).ne (congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective h))⟩

end ScatteredOmegaOneNatTailClosures

namespace KhalimskySequenceIntervalClosures

/-- The constant convergent sequence at `t ∈ [0, 1]`. -/
private def constSeq (t : I) : ConvergentUnitSeq :=
  ⟨fun _ ↦ t, t, tendsto_const_nhds⟩

/-- A sequence with `seq 0 = 0` and `seq (n + 1) = t`, converging to `t`. -/
private def zeroThenConst (t : I) : ConvergentUnitSeq :=
  ⟨fun n ↦ match n with | 0 => 0 | _ + 1 => t, t, by
    rw [tendsto_atTop_nhds]
    intro U hUt hUo
    exact ⟨1, fun n hn ↦ by cases n with | zero => omega | succ m => exact hUt⟩⟩

private theorem mk_I : #I = 𝔠 := by
  refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
  rw [← Cardinal.mk_Ioo_real zero_lt_one]
  exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
    (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
    (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))

private theorem not_countable_I : ¬Countable I := fun _ ↦
  Cardinal.aleph0_lt_continuum.not_ge (mk_I ▸ Cardinal.mk_le_aleph0)

private theorem specializes_line_even_odd (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    KhalimskySequenceInterval.line τ i (2 * k) ⤳
      KhalimskySequenceInterval.line τ i (2 * k + 1) := by
  rw [specializes_iff_forall_open]
  intro U hUo hU
  exact (hUo.1 τ i k hU).1

private theorem specializes_line_even_odd_right (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    KhalimskySequenceInterval.line τ i (2 * k + 2) ⤳
      KhalimskySequenceInterval.line τ i (2 * k + 1) := by
  rw [specializes_iff_forall_open]
  intro U hUo hU
  exact (hUo.1 τ i k hU).2

theorem mk_eq_continuum : #KhalimskySequenceInterval = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hSeq : #ConvergentUnitSeq ≤ 𝔠 := by
      have hinj : Injective (fun τ : ConvergentUnitSeq ↦ τ.seq) := by
        intro τ₁ τ₂ h
        cases τ₁ with
        | mk s₁ l₁ t₁ =>
          cases τ₂ with
          | mk s₂ l₂ t₂ =>
            dsimp only at h
            subst h
            have hl : l₁ = l₂ := tendsto_nhds_unique t₁ t₂
            subst hl
            rfl
      calc #ConvergentUnitSeq ≤ #(ℕ → I) := Cardinal.mk_le_of_injective hinj
        _ = 𝔠 ^ ℵ₀ := by
          rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, mk_I, Cardinal.mk_nat,
            Cardinal.lift_id]
        _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul,
            Cardinal.mul_eq_self le_rfl]
    let f : KhalimskySequenceInterval →
        I ⊕ (ConvergentUnitSeq × Option ℕ) ⊕ (ConvergentUnitSeq × Option ℕ × ℤ)
      | .top t => Sum.inl t
      | .seq τ i => Sum.inr (Sum.inl (τ, i))
      | .line τ i k => Sum.inr (Sum.inr (τ, i, k))
    have hinj : Injective f := by
      rintro (t₁ | ⟨τ₁, i₁⟩ | ⟨τ₁, i₁, k₁⟩) (t₂ | ⟨τ₂, i₂⟩ | ⟨τ₂, i₂, k₂⟩) h <;>
        dsimp [f] at h
      · exact congrArg KhalimskySequenceInterval.top (Sum.inl.inj h)
      · cases h
      · cases h
      · cases h
      · have h1 := Sum.inl.inj (Sum.inr.inj h)
        have h2 := Prod.mk.inj h1
        rw [h2.1, h2.2]
      · cases h
      · cases h
      · cases h
      · have h1 := Sum.inr.inj (Sum.inr.inj h)
        have h2 := Prod.mk.inj h1
        have h3 := Prod.mk.inj h2.2
        rw [h2.1, h3.1, h3.2]
    have hopt : #(Option ℕ) = ℵ₀ := by
      rw [Cardinal.mk_option, Cardinal.mk_nat]
      exact Cardinal.add_eq_left le_rfl Cardinal.one_lt_aleph0.le
    have hint : #ℤ = ℵ₀ := Cardinal.mk_int
    have h1 : #(ConvergentUnitSeq × Option ℕ) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hopt]
      exact (mul_le_mul' hSeq Cardinal.aleph0_lt_continuum.le).trans_eq
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
    have h2 : #(ConvergentUnitSeq × Option ℕ × ℤ) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.lift_id, Cardinal.lift_id, hopt, hint, Cardinal.mul_eq_self le_rfl]
      exact (mul_le_mul' hSeq Cardinal.aleph0_lt_continuum.le).trans_eq
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
    refine (Cardinal.mk_le_of_injective hinj).trans ?_
    rw [Cardinal.mk_sum, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.lift_id, Cardinal.lift_id, mk_I]
    have h12 : #(ConvergentUnitSeq × Option ℕ) + #(ConvergentUnitSeq × Option ℕ × ℤ) ≤ 𝔠 :=
      (add_le_add h1 h2).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
    exact (add_le_add le_rfl h12).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
  · rw [← mk_I]
    exact Cardinal.mk_le_of_injective (f := KhalimskySequenceInterval.top)
      (fun _ _ h ↦ by injection h)

theorem not_ccc :
    ¬(∀ S : Set (Set KhalimskySequenceInterval),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let pt (t : I) : KhalimskySequenceInterval :=
    KhalimskySequenceInterval.line (constSeq t) Option.none 0
  have hopen : ∀ t : I, IsOpen ({pt t} : Set KhalimskySequenceInterval) := fun t ↦ by
    refine ⟨fun τ i k hk ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
      fun _ h ↦ (by cases h)⟩
    have hk' := mem_singleton_iff.1 hk
    injection hk' with _ _ h0
    omega
  let S : Set (Set KhalimskySequenceInterval) := range fun t : I ↦ ({pt t} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩; exact ⟨hopen t, singleton_nonempty _⟩) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt t₁ = pt t₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hτ : constSeq t₁ = constSeq t₂ := by injection h12
    have ht : t₁ = t₂ := congrArg ConvergentUnitSeq.lim hτ
    exact hne (ht ▸ rfl))
  have : Countable S := hSc.to_subtype
  exact not_countable_I (Function.Injective.countable
    (f := fun t : I ↦ (⟨{pt t}, ⟨t, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      have hτ : constSeq a = constSeq b := by injection h1
      exact congrArg ConvergentUnitSeq.lim hτ))

theorem not_lindelofSpace : ¬LindelofSpace KhalimskySequenceInterval := by
  intro hL
  let cov : Option I → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ τ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i k, x = KhalimskySequenceInterval.line τ i k}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none =>
      refine ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun τ _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ, Option.some n, rfl⟩⟩⟩
    | some t =>
      refine ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  have hcov : (Set.univ : Set KhalimskySequenceInterval) ⊆ ⋃ i, cov i := fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.some t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨τ, i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := KhalimskySequenceInterval)).elim_countable_subcover cov hco hcov
  have hIc : (Set.univ : Set I).Countable := by
    refine (hSc.preimage (Option.some_injective I)).mono fun t _ ↦ ?_
    obtain ⟨i, hiS, hit⟩ := mem_iUnion₂.1 (hScov (mem_univ (KhalimskySequenceInterval.top t)))
    cases i with
    | none => rcases hit with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
    | some s =>
      rcases hit with h | ⟨_, _, _, h⟩
      · have hts : t = s := by injection h
        exact hts ▸ hiS
      · cases h
  exact not_countable_I (countable_univ_iff.1 hIc)

theorem not_limitPointCompact :
    ¬(∀ s : Set KhalimskySequenceInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let s : Set KhalimskySequenceInterval := range fun n : ℕ ↦ KhalimskySequenceInterval.top (pts n)
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have hpt : pts a = pts b := by injection hab
    have hval := congrArg Subtype.val hpt
    dsimp only [pts] at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval
      linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨x, hx⟩ := h s hsinf
  cases x with
  | top t =>
    let W : Set KhalimskySequenceInterval :=
      {KhalimskySequenceInterval.top t} ∪ {z | ∃ τ i k, z = KhalimskySequenceInterval.line τ i k}
    have hWo : IsOpen W :=
      ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
    obtain ⟨y, ⟨hyW, ⟨n, rfl⟩⟩, hyne⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl rfl))
    rcases hyW with h | ⟨_, _, _, h⟩
    · exact hyne h
    · cases h
  | seq τ i =>
    let W : Set KhalimskySequenceInterval :=
      {z | (∃ τ' i', z = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' k, z = KhalimskySequenceInterval.line τ' i' k)}
    have hWo : IsOpen W :=
      ⟨fun τ' i' k _ ↦ ⟨Or.inr ⟨τ', i', 2 * k, rfl⟩, Or.inr ⟨τ', i', 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ' i' _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ', i', k, rfl⟩⟩,
        fun τ' _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ', Option.some n, rfl⟩⟩⟩
    obtain ⟨y, ⟨hyW, ⟨n, rfl⟩⟩, _⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl ⟨τ, i, rfl⟩))
    rcases hyW with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | line τ i k =>
    let W : Set KhalimskySequenceInterval :=
      {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m}
    have hWo : IsOpen W :=
      ⟨fun τ' i' m _ ↦ ⟨⟨τ', i', 2 * m, rfl⟩, ⟨τ', i', 2 * m + 2, rfl⟩⟩,
        fun _ ⟨_, _, _, h⟩ ↦ (by cases h),
        fun _ _ ⟨_, _, _, h⟩ ↦ (by cases h),
        fun _ ⟨_, _, _, h⟩ ↦ (by cases h)⟩
    obtain ⟨y, ⟨⟨_, _, _, h⟩, ⟨n, rfl⟩⟩, _⟩ :=
      accPt_iff_nhds.1 hx W (hWo.mem_nhds ⟨τ, i, k, rfl⟩)
    cases h

theorem pseudocompactSpace : PseudocompactSpace KhalimskySequenceInterval := by
  refine ⟨fun f ↦ ?_⟩
  have hline_const : ∀ τ i (k : ℤ),
      f (KhalimskySequenceInterval.line τ i k) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i k
    have hstep : ∀ m : ℤ,
        f (KhalimskySequenceInterval.line τ i (m + 1)) =
          f (KhalimskySequenceInterval.line τ i m) := fun m ↦ by
      rcases Int.even_or_odd m with ⟨r, rfl⟩ | ⟨r, rfl⟩
      · rw [← two_mul]
        exact ((specializes_line_even_odd τ i r).map f.continuous).eq.symm
      · have h1 : 2 * r + 1 + 1 = 2 * r + 2 := by ring
        rw [h1]
        exact ((specializes_line_even_odd_right τ i r).map f.continuous).eq
    induction k using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (hstep n).trans ih
    | pred n ih =>
      have h1 := hstep (-(n : ℤ) - 1)
      rw [show -(n : ℤ) - 1 + 1 = -(n : ℤ) by ring] at h1
      exact h1.symm.trans ih
  have htop_eq : ∀ τ i,
      f (KhalimskySequenceInterval.top (τ.eval i)) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.line τ i (n : ℤ)) atTop
        (𝓝 (KhalimskySequenceInterval.top (τ.eval i))) := by
      rw [tendsto_atTop_nhds]
      intro U hUt hUo
      obtain ⟨K, hK⟩ := hUo.2.1 (τ.eval i) hUt τ i rfl
      exact ⟨2 * K, fun n hn ↦ hK n (by exact_mod_cast hn)⟩
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (n : ℤ))) atTop
        (𝓝 (f (KhalimskySequenceInterval.top (τ.eval i)))) :=
      (f.continuous.tendsto _).comp htend
    have hconst : (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (n : ℤ))) =
        fun _ ↦ f (KhalimskySequenceInterval.line τ i 0) := funext fun n ↦ hline_const τ i n
    rw [hconst] at hftend
    exact tendsto_nhds_unique hftend tendsto_const_nhds
  have hseq_eq : ∀ τ i,
      f (KhalimskySequenceInterval.seq τ i) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.line τ i (-(n : ℤ))) atTop
        (𝓝 (KhalimskySequenceInterval.seq τ i)) := by
      rw [tendsto_atTop_nhds]
      intro U hUs hUo
      obtain ⟨K, hK⟩ := hUo.2.2.1 τ i hUs
      exact ⟨2 * K, fun n hn ↦ hK (-(n : ℤ)) (by omega)⟩
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (-(n : ℤ)))) atTop
        (𝓝 (f (KhalimskySequenceInterval.seq τ i))) :=
      (f.continuous.tendsto _).comp htend
    have hconst : (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (-(n : ℤ)))) =
        fun _ ↦ f (KhalimskySequenceInterval.line τ i 0) := funext fun n ↦ hline_const τ i (-n)
    rw [hconst] at hftend
    exact tendsto_nhds_unique hftend tendsto_const_nhds
  let g : I → ℝ := fun t ↦ f (KhalimskySequenceInterval.top t)
  have hfeq : ∀ x : KhalimskySequenceInterval, f x = g (KhalimskySequenceInterval.proj x) := by
    intro x
    cases x with
    | top t => rfl
    | seq τ i => exact (hseq_eq τ i).trans (htop_eq τ i).symm
    | line τ i k => exact (hline_const τ i k).trans (htop_eq τ i).symm
  have hgseq : SeqContinuous g := by
    intro u t hut
    let τ : ConvergentUnitSeq := ⟨u, t, hut⟩
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.seq τ (Option.some n)) atTop
        (𝓝 (KhalimskySequenceInterval.seq τ Option.none)) := by
      rw [tendsto_atTop_nhds]
      intro U hU hUo
      exact hUo.2.2.2 τ hU
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.seq τ (Option.some n))) atTop
        (𝓝 (f (KhalimskySequenceInterval.seq τ Option.none))) :=
      (f.continuous.tendsto _).comp htend
    have h1 : (fun n : ℕ ↦ f (KhalimskySequenceInterval.seq τ (Option.some n))) = g ∘ u :=
      funext fun n ↦ hfeq _
    rw [h1, hfeq] at hftend
    exact hftend
  have hgc : Continuous g := hgseq.continuous
  have hcomp : IsCompact (range g) := isCompact_univ.image hgc |> fun h ↦ by rwa [image_univ] at h
  have hrange : range f = range g := by
    ext r
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨KhalimskySequenceInterval.proj x, (hfeq x).symm⟩
    · rintro ⟨t, rfl⟩; exact ⟨KhalimskySequenceInterval.top t, rfl⟩
  rw [hrange]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace KhalimskySequenceInterval := by
  intro h
  let τ₀ := constSeq 0
  let K : Set KhalimskySequenceInterval :=
    insert (KhalimskySequenceInterval.seq τ₀ (Option.some 0))
      (range fun n : ℕ ↦ KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ)))
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨M, hM⟩ := (hUo i₀).2.2.1 τ₀ (Option.some 0) hi₀
    have hcovn : ∀ n : ℕ, ∃ i : ι,
        KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ)) ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range (2 * M)).image f), fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < 2 * M
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hM (-(n : ℤ)) (by omega)⟩
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦
      KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ))).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      injection hab with _ _ hk
      omega
  exact hinf (hfin.subset (subset_insert _ _))

theorem sequentialSpace : SequentialSpace KhalimskySequenceInterval := by
  refine ⟨fun s hs ↦ isOpen_compl_iff.1 ?_⟩
  refine ⟨fun τ i k hk ↦ ?_, fun t ht τ i heval ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
  · refine ⟨fun hmem ↦ hk (hs (fun _ ↦ hmem) ?_), fun hmem ↦ hk (hs (fun _ ↦ hmem) ?_)⟩
    · exact tendsto_const_nhds.mono_right (specializes_line_even_odd τ i k)
    · exact tendsto_const_nhds.mono_right (specializes_line_even_odd_right τ i k)
  · by_contra hnot
    push Not at hnot
    choose k hkge hks using hnot
    apply ht
    refine hs (fun n ↦ not_not.1 (hks n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hUt hUo
    obtain ⟨M, hM⟩ := hUo.2.1 t hUt τ i heval
    exact ⟨M, fun n hn ↦ hM (k n) (by have := hkge n; omega)⟩
  · by_contra hnot
    push Not at hnot
    choose k hkle hks using hnot
    apply hi
    refine hs (fun n ↦ not_not.1 (hks n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hUs hUo
    obtain ⟨M, hM⟩ := hUo.2.2.1 τ i hUs
    exact ⟨M, fun n hn ↦ hM (k n) (by have := hkle n; omega)⟩
  · by_contra hnot
    push Not at hnot
    choose m hmge hms using hnot
    apply hτ
    refine hs (fun n ↦ not_not.1 (hms n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hU hUo
    obtain ⟨N, hN⟩ := hUo.2.2.2 τ hU
    exact ⟨N, fun n hn ↦ hN (m n) (hn.trans (hmge n))⟩

theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace KhalimskySequenceInterval := by
  intro h
  let τ₀ := constSeq 0
  let A : Set KhalimskySequenceInterval :=
    {x | ∃ n k : ℕ, x = KhalimskySequenceInterval.line τ₀ (Option.some n) (-(2 * (k : ℤ)))}
  have hcl : KhalimskySequenceInterval.seq τ₀ Option.none ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨N, hN⟩ := hUo.2.2.2 τ₀ h0U
    obtain ⟨K, hK⟩ := hUo.2.2.1 τ₀ (Option.some N) (hN N le_rfl)
    exact ⟨KhalimskySequenceInterval.line τ₀ (Option.some N) (-(2 * (K : ℤ))),
      hK _ le_rfl, N, K, rfl⟩
  obtain ⟨u, huA, hutend⟩ := (@seqClosure_eq_closure _ _ h A) ▸ hcl
  choose n k hu_eq using huA
  classical
  by_cases hfin : (range n).Finite
  · let N := hfin.toFinset.sup id + 1
    let U : Set KhalimskySequenceInterval :=
      {KhalimskySequenceInterval.seq τ₀ Option.none} ∪
        {x | ∃ m ≥ N, x = KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
        {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ Option.none z} ∪
        {x | ∃ m ≥ N, ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ (Option.some m) z}
    have hUo : IsOpen U := by
      refine ⟨fun τ i z hz ↦ ?_, fun _ h ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
      · rcases hz with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨m, hmN, _, h⟩
        · cases h
        · cases h
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inl (Or.inr ⟨2 * z, rfl⟩), Or.inl (Or.inr ⟨2 * z + 2, rfl⟩)⟩
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inr ⟨m, hmN, 2 * z, rfl⟩, Or.inr ⟨m, hmN, 2 * z + 2, rfl⟩⟩
      · rcases h with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩ <;> cases h
      · rcases hi with ((h | ⟨m, hmN, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          exact ⟨0, fun z _ ↦ Or.inl (Or.inr ⟨z, rfl⟩)⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          exact ⟨0, fun z _ ↦ Or.inr ⟨m, hmN, z, rfl⟩⟩
        · cases h
        · cases h
      · rcases hτ with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩
        · injection h with hτ
          subst hτ
          exact ⟨N, fun m hmN ↦ Or.inl (Or.inl (Or.inr ⟨m, hmN, rfl⟩))⟩
        · injection h with _ h'
          cases h'
        · cases h
        · cases h
    obtain ⟨J, hJ⟩ := (tendsto_atTop_nhds.1 hutend) U (Or.inl (Or.inl (Or.inl rfl))) hUo
    have hmem := hJ J le_rfl
    rw [hu_eq J] at hmem
    rcases hmem with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨m, hmN, _, h⟩
    · cases h
    · cases h
    · injection h with _ h'; cases h'
    · injection h with _ h' _
      have hnm : n J = m := Option.some.inj h'
      have hle : n J ≤ hfin.toFinset.sup id :=
        Finset.le_sup (f := id) (hfin.mem_toFinset.2 ⟨J, rfl⟩)
      omega
  · -- `range n` is infinite: for each `m ∈ range n`, pick the first `j` with `n j = m`
    -- and exclude `u j` by setting the left tail at `m` strictly below `-2 * k j`.
    let K (m : ℕ) : ℕ := if hm : ∃ j, n j = m then k (Nat.find hm) + 1 else 0
    let U : Set KhalimskySequenceInterval :=
      {x | (∃ i, x = KhalimskySequenceInterval.seq τ₀ i) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ Option.none z) ∨
        (∃ m : ℕ, ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ (Option.some m) z ∧
          z ≤ -(2 * (K m : ℤ)))}
    have hUo : IsOpen U := by
      refine ⟨fun τ i z hz ↦ ?_, fun _ h ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
      · rcases hz with ⟨_, h⟩ | ⟨_, h⟩ | ⟨m, z', h, hz'⟩
        · cases h
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inr (Or.inl ⟨2 * z, rfl⟩), Or.inr (Or.inl ⟨2 * z + 2, rfl⟩)⟩
        · injection h with hτ hi' hz''
          subst hτ; subst hi'
          exact ⟨Or.inr (Or.inr ⟨m, 2 * z, rfl, by omega⟩),
            Or.inr (Or.inr ⟨m, 2 * z + 2, rfl, by omega⟩)⟩
      · rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h
      · rcases hi with ⟨i', h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          cases i with
          | none => exact ⟨0, fun z _ ↦ Or.inr (Or.inl ⟨z, rfl⟩)⟩
          | some m => exact ⟨K m, fun z hz ↦ Or.inr (Or.inr ⟨m, z, rfl, hz⟩)⟩
        · cases h
        · cases h
      · rcases hτ with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨0, fun m _ ↦ Or.inl ⟨Option.some m, rfl⟩⟩
        · cases h
        · cases h
    obtain ⟨J, hJ⟩ := (tendsto_atTop_nhds.1 hutend) U (Or.inl ⟨Option.none, rfl⟩) hUo
    have hex_m : ∃ m ∈ range n, m ∉ (Finset.range J).image n := by
      by_contra hall
      push Not at hall
      exact hfin (((Finset.range J).image n).finite_toSet.subset hall)
    obtain ⟨m, hm_range, hm_not⟩ := hex_m
    let j₀ := Nat.find hm_range
    have hj₀_eq : n j₀ = m := Nat.find_spec hm_range
    have hj₀_ge : J ≤ j₀ := by
      by_contra hlt
      exact hm_not (Finset.mem_image.2 ⟨j₀, Finset.mem_range.2 (not_le.1 hlt), hj₀_eq⟩)
    have hmem := hJ j₀ hj₀_ge
    rw [hu_eq j₀] at hmem
    rcases hmem with ⟨_, h⟩ | ⟨_, h⟩ | ⟨m', z', h, hz'⟩
    · cases h
    · injection h with _ h' _; cases h'
    · injection h with _ h' hz''
      have hm' : m' = m := (Option.some.inj h').symm.trans hj₀_eq
      subst m'
      have hKm : K m = k j₀ + 1 := by
        dsimp only [K]
        split_ifs with hm
        · rfl
        · exact (hm hm_range).elim
      omega

/-- Every compact set in `KhalimskySequenceInterval` meets only finitely many lines `L(τ, i)`. -/
private theorem finite_lines_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    ({p : ConvergentUnitSeq × Option ℕ |
      ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}).Finite := by
  classical
  let M : Set (ConvergentUnitSeq × Option ℕ) :=
    {p | ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}
  let witness (p : ConvergentUnitSeq × Option ℕ) : ℤ :=
    if h : p ∈ M then Classical.choose h else 0
  let Kpos (p : ConvergentUnitSeq × Option ℕ) : ℕ := Int.natAbs (witness p) + 1
  let Kneg (p : ConvergentUnitSeq × Option ℕ) : ℕ := Int.natAbs (witness p) + 1
  let cov : I ⊕ ConvergentUnitSeq ⊕ (ConvergentUnitSeq × Option ℕ × ℤ) →
      Set KhalimskySequenceInterval
    | Sum.inl t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i z, x = KhalimskySequenceInterval.line τ i z ∧ τ.eval i = t ∧
          2 * (Kpos (τ, i) : ℤ) ≤ z}
    | Sum.inr (Sum.inl τ) =>
        {x | (∃ i, x = KhalimskySequenceInterval.seq τ i) ∨
          (∃ i z, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ -(2 * (Kneg (τ, i) : ℤ)))}
    | Sum.inr (Sum.inr (τ, i, k)) =>
        {KhalimskySequenceInterval.line τ i (2 * k),
         KhalimskySequenceInterval.line τ i (2 * k + 1),
         KhalimskySequenceInterval.line τ i (2 * k + 2)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    rcases idx with t | τ | ⟨τ, i, k⟩
    · refine ⟨fun τ i z hz ↦ ?_, fun t' ht' τ i heval ↦ ?_,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      · rcases hz with h | ⟨τ', i', z', h, heval, hge⟩
        · cases h
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr ⟨τ, i, 2 * z, rfl, heval, by omega⟩,
            Or.inr ⟨τ, i, 2 * z + 2, rfl, heval, by omega⟩⟩
      · rcases ht' with h | ⟨_, _, _, h, -⟩
        · have ht'' : t' = t := by injection h
          subst ht''
          exact ⟨Kpos (τ, i), fun z hz ↦ Or.inr ⟨τ, i, z, rfl, heval, hz⟩⟩
        · cases h
    · refine ⟨fun τ' i z hz ↦ ?_, fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
        fun τ' i hi ↦ ?_, fun τ' hτ' ↦ ?_⟩
      · rcases hz with ⟨_, h⟩ | ⟨i', z', h, hle⟩
        · cases h
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr ⟨i, 2 * z, rfl, by omega⟩, Or.inr ⟨i, 2 * z + 2, rfl, by omega⟩⟩
      · rcases hi with ⟨i', h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨Kneg (τ', i), fun z hz ↦ Or.inr ⟨i, z, rfl, hz⟩⟩
        · cases h
      · rcases hτ' with ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
        · cases h
    · refine ⟨fun τ' i' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with h | h | h <;> cases h),
        fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
        fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
      rcases hm with h | h | h
      · injection h with _ _ h'; omega
      · injection h with hτ hi hm'
        subst hτ; subst hi
        have hmk : m = k := by omega
        subst hmk
        exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
      · injection h with _ _ h'; omega
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Sum.inl t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Sum.inr (Sum.inl τ), Or.inl ⟨i, rfl⟩⟩
    | line τ i z =>
      rcases Int.even_or_odd z with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), Or.inl (by rw [two_mul])⟩
      · exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), Or.inr (Or.inl rfl)⟩)
  let Fpairs : Finset (ConvergentUnitSeq × Option ℕ) := F.biUnion fun idx ↦ match idx with
    | Sum.inl _ => ∅
    | Sum.inr (Sum.inl _) => ∅
    | Sum.inr (Sum.inr (τ, i, _)) => {(τ, i)}
  refine Fpairs.finite_toSet.subset fun p hp ↦ ?_
  have hwK : KhalimskySequenceInterval.line p.1 p.2 (witness p) ∈ K := by
    have hpM : p ∈ M := hp
    simp only [witness, hpM, ↓reduceDIte]
    exact Classical.choose_spec hpM
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hwK)
  rcases idx with t | τ | ⟨τ, i, k⟩
  · rcases hmem with h | ⟨τ', i', z', h, _, hge⟩
    · cases h
    · injection h with hτ hi hz
      have hp' : (τ', i') = p := Prod.ext hτ.symm hi.symm
      subst hp'
      have : (witness (τ', i')) < 2 * (Kpos (τ', i') : ℤ) := by
        dsimp [Kpos]; omega
      omega
  · rcases hmem with ⟨_, h⟩ | ⟨i', z', h, hle⟩
    · cases h
    · injection h with hτ hi hz
      have hp' : (τ, i') = p := Prod.ext hτ.symm hi.symm
      subst hp'
      have : -(2 * (Kneg (τ, i') : ℤ)) < witness (τ, i') := by
        dsimp [Kneg]; omega
      omega
  · have hp_eq : p = (τ, i) := by
      rcases hmem with h | h | h <;> (injection h with hτ hi _; exact Prod.ext hτ hi)
    rw [hp_eq]
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), hidxF,
      Finset.mem_singleton_self _⟩)

/-- If `K` is compact and `top (τ.eval i) ∉ K`, then `K` is bounded above on the line `L(τ, i)`. -/
private theorem line_bddAbove_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (i : Option ℕ) (hno : KhalimskySequenceInterval.top (τ.eval i) ∉ K) :
    ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z ≤ M := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, t ≠ τ.eval i ∧ x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i', x = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' z, (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.line τ' i' z) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ 0)}
    | Option.some m => {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ 2 * (m : ℤ)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i' k hk ↦ ?_, fun t ht τ' i' heval ↦ ?_,
        fun τ' i' _ ↦ ?_, fun τ' _ ↦ ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n, rfl⟩)⟩⟩
      · rcases hk with ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z, h, hz⟩
        · cases h
        · cases h
        · injection h with hτ hi _
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k, hne, rfl⟩)),
            Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k + 2, hne, rfl⟩))⟩
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inr ⟨2 * k, rfl, by omega⟩)),
            Or.inr (Or.inr (Or.inr ⟨2 * k + 2, rfl, by omega⟩))⟩
      · rcases ht with ⟨t', hne, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · have htt' : t = t' := by injection h
          have hpne : (τ', i') ≠ (τ, i) := fun hp ↦ by
            have h1 := Prod.mk.inj hp
            exact hne (htt' ▸ heval.symm.trans (by rw [h1.1, h1.2]))
          exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hpne, rfl⟩))⟩
        · cases h
        · cases h
        · cases h
      · by_cases hp : (τ', i') = (τ, i)
        · have h1 := Prod.mk.inj hp
          rcases h1 with ⟨rfl, rfl⟩
          exact ⟨0, fun z hz ↦ Or.inr (Or.inr (Or.inr ⟨z, rfl, by omega⟩))⟩
        · exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩
    | some m =>
      refine ⟨fun τ' i' k ⟨z, h, hz⟩ ↦ ?_,
        fun _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ ⟨_, h, _⟩ ↦ (by cases h)⟩
      injection h with hτ hi hz'
      subst hτ; subst hi
      exact ⟨⟨2 * k, rfl, by omega⟩, ⟨2 * k + 2, rfl, by omega⟩⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t =>
      by_cases ht : t = τ.eval i
      · exact (hno (ht ▸ hxK)).elim
      · exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, ht, rfl⟩⟩
    | seq τ' i' => exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i', rfl⟩)⟩
    | line τ' i' z =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact mem_iUnion.2 ⟨Option.some (Int.natAbs z), z, rfl, by omega⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩)
  let M : ℕ := F.sup fun idx ↦ idx.getD 0
  refine ⟨2 * (M : ℤ), fun z hzK ↦ ?_⟩
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hzK)
  cases idx with
  | none =>
    rcases hmem with ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z', h, hz'⟩
    · cases h
    · cases h
    · injection h with hτ hi _
      exact (hne (Prod.ext hτ.symm hi.symm)).elim
    · injection h with _ _ hz''; omega
  | some m =>
    obtain ⟨z', h, hz'⟩ := hmem
    injection h with _ _ hz''
    have hm : m ≤ M := Finset.le_sup (f := fun idx : Option ℕ ↦ idx.getD 0) hidxF
    omega

/-- If `K` is compact and `seq τ i ∉ K`, then `K` is bounded below on the line `L(τ, i)`. -/
private theorem line_bddBelow_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (i : Option ℕ) (hno : KhalimskySequenceInterval.seq τ i ∉ K) :
    ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → M ≤ z := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i', (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' z, (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.line τ' i' z) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ 0 ≤ z)}
    | Option.some m => {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ -(2 * (m : ℤ)) ≤ z}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i' k hk ↦ ?_, fun t _ τ' i' _ ↦ ?_,
        fun τ' i' hi' ↦ ?_, fun τ' hτ' ↦ ?_⟩
      · rcases hk with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z, h, hz⟩
        · cases h
        · cases h
        · injection h with hτ hi _
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k, hne, rfl⟩)),
            Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k + 2, hne, rfl⟩))⟩
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inr ⟨2 * k, rfl, by omega⟩)),
            Or.inr (Or.inr (Or.inr ⟨2 * k + 2, rfl, by omega⟩))⟩
      · by_cases hp : (τ', i') = (τ, i)
        · have h1 := Prod.mk.inj hp
          rcases h1 with ⟨rfl, rfl⟩
          exact ⟨0, fun z hz ↦ Or.inr (Or.inr (Or.inr ⟨z, rfl, by omega⟩))⟩
        · exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩
      · rcases hi' with ⟨_, h⟩ | ⟨_, _, hne, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · cases h
        · injection h with hτ hi
          subst hτ; subst hi
          exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hne, rfl⟩))⟩
        · cases h
        · cases h
      · rcases hτ' with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · cases h
        · injection h with hτ _
          subst hτ
          cases i with
          | none =>
            exact ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n,
              fun hp ↦ (by cases (Prod.mk.inj hp).2), rfl⟩)⟩
          | some n₀ =>
            exact ⟨n₀ + 1, fun n hn ↦ Or.inr (Or.inl ⟨τ', Option.some n,
              fun hp ↦ (by have := Option.some.inj (Prod.mk.inj hp).2; omega), rfl⟩)⟩
        · cases h
        · cases h
    | some m =>
      refine ⟨fun τ' i' k ⟨z, h, hz⟩ ↦ ?_,
        fun _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ ⟨_, h, _⟩ ↦ (by cases h)⟩
      injection h with hτ hi hz'
      subst hτ; subst hi
      exact ⟨⟨2 * k, rfl, by omega⟩, ⟨2 * k + 2, rfl, by omega⟩⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | seq τ' i' =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact (hno hxK).elim
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i', hp, rfl⟩)⟩
    | line τ' i' z =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact mem_iUnion.2 ⟨Option.some (Int.natAbs z), z, rfl, by omega⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩)
  let M : ℕ := F.sup fun idx ↦ idx.getD 0
  refine ⟨-(2 * (M : ℤ)), fun z hzK ↦ ?_⟩
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hzK)
  cases idx with
  | none =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z', h, hz'⟩
    · cases h
    · cases h
    · injection h with hτ hi _
      exact (hne (Prod.ext hτ.symm hi.symm)).elim
    · injection h with _ _ hz''; omega
  | some m =>
    obtain ⟨z', h, hz'⟩ := hmem
    injection h with _ _ hz''
    have hm : m ≤ M := Finset.le_sup (f := fun idx : Option ℕ ↦ idx.getD 0) hidxF
    omega

/-- In `KhalimskySequenceInterval`, `{t | top t ∈ K}` is finite for every compact `K`. -/
private theorem finite_top_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    {t : I | KhalimskySequenceInterval.top t ∈ K}.Finite := by
  classical
  let cov : Option I → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ τ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i k, x = KhalimskySequenceInterval.line τ i k}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun τ _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ, Option.some n, rfl⟩⟩⟩
    | some t =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.some t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨τ, i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩)
  refine (F.image fun i ↦ i.getD 0).finite_toSet.subset fun t ht ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF ht)
  cases idx with
  | none => rcases hmem with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | some s =>
    rcases hmem with h | ⟨_, _, _, h⟩
    · have hts : t = s := by injection h
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some s, hidxF, hts.symm⟩)
    · cases h

/-- In `KhalimskySequenceInterval`, `{τ | ∃ i, seq τ i ∈ K}` is finite for every compact `K`. -/
private theorem finite_seq_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    {τ : ConvergentUnitSeq | ∃ i, KhalimskySequenceInterval.seq τ i ∈ K}.Finite := by
  classical
  let cov : Option ConvergentUnitSeq → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some τ => {x | (∃ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ i k, x = KhalimskySequenceInterval.line τ i k)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h)⟩
    | some τ =>
      exact ⟨fun τ' i k hk ↦ (by
          rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
          · cases h
          · injection h with hτ _ _; subst hτ
            exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
        fun τ' i hi ↦ (by
          rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
          · cases h),
        fun τ' hτ' ↦ (by
          rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.some τ, Or.inl ⟨i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩)
  refine (F.image fun i ↦ i.getD (constSeq 0)).finite_toSet.subset fun τ ⟨i, hi⟩ ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hi)
  cases idx with
  | none => rcases hmem with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | some τ' =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, h⟩
    · have hτ : τ = τ' := by injection h
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some τ', hidxF, hτ.symm⟩)
    · cases h

/-- If `K` is compact and `seq τ none ∉ K`, then `{n | seq τ (some n) ∈ K}` is finite. -/
private theorem finite_seqSome_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (hno : KhalimskySequenceInterval.seq τ Option.none ∉ K) :
    {n : ℕ | KhalimskySequenceInterval.seq τ (Option.some n) ∈ K}.Finite := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i, τ' ≠ τ ∧ x = KhalimskySequenceInterval.seq τ' i) ∨
        (∃ τ' i k, x = KhalimskySequenceInterval.line τ' i k)}
    | Option.some n => {KhalimskySequenceInterval.seq τ (Option.some n)} ∪
        {x | ∃ τ' i k, x = KhalimskySequenceInterval.line τ' i k}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i k _ ↦ ⟨Or.inr (Or.inr ⟨τ', i, 2 * k, rfl⟩),
          Or.inr (Or.inr ⟨τ', i, 2 * k + 2, rfl⟩)⟩,
        fun _ _ τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩,
        fun τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩,
        fun τ' hτ' ↦ ?_⟩
      rcases hτ' with ⟨_, h⟩ | ⟨τ'', _, hne, h⟩ | ⟨_, _, _, h⟩
      · cases h
      · injection h with hτ _; subst hτ
        exact ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n, hne, rfl⟩)⟩
      · cases h
    | some n =>
      exact ⟨fun τ' i k _ ↦ ⟨Or.inr ⟨τ', i, 2 * k, rfl⟩, Or.inr ⟨τ', i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ', i, k, rfl⟩⟩,
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | line τ' i k => exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩
    | seq τ' i =>
      by_cases hτ : τ' = τ
      · subst hτ
        cases i with
        | none => exact (hno hxK).elim
        | some n => exact mem_iUnion.2 ⟨Option.some n, Or.inl rfl⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i, hτ, rfl⟩)⟩)
  refine (F.image fun i ↦ i.getD 0).finite_toSet.subset fun n hn ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hn)
  cases idx with
  | none =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, hne, h⟩ | ⟨_, _, _, h⟩
    · cases h
    · injection h with hτ _; exact (hne hτ.symm).elim
    · cases h
  | some m =>
    rcases hmem with h | ⟨_, _, _, h⟩
    · injection h with _ h'
      have hnm : n = m := Option.some.inj h'
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some m, hidxF, hnm.symm⟩)
    · cases h

theorem coherentSpace : CoherentSpace KhalimskySequenceInterval := by
  classical
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  let K := K₁ ∩ K₂
  have hpick : ∀ x ∈ K, ∃ i : ι, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  -- Step 1: cover the finitely many `top` points in `K`.
  have htop_fin : {t : I | KhalimskySequenceInterval.top t ∈ K}.Finite :=
    (finite_top_of_isCompact hK₁).subset fun t ht ↦ ht.1
  have htop_cov : ∃ F₁ : Finset ι, ∀ t : I, KhalimskySequenceInterval.top t ∈ K →
      KhalimskySequenceInterval.top t ∈ ⋃ i ∈ F₁, U i := by
    refine ⟨htop_fin.toFinset.attach.image fun t ↦
      Classical.choose (hpick _ (htop_fin.mem_toFinset.1 t.property)), fun t ht ↦ ?_⟩
    let j := Classical.choose (hpick _ ht)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_image.2
      ⟨⟨t, htop_fin.mem_toFinset.2 ht⟩, Finset.mem_attach _ _, rfl⟩,
      Classical.choose_spec (hpick _ ht)⟩
  obtain ⟨F₁, hF₁⟩ := htop_cov
  -- Step 2: cover all `seq τ i ∈ K` with a finite `F₂`.
  have hseq_fin : {τ : ConvergentUnitSeq | ∃ i, KhalimskySequenceInterval.seq τ i ∈ K}.Finite :=
    (finite_seq_of_isCompact hK₁).subset fun τ ⟨i, hi⟩ ↦ ⟨i, hi.1⟩
  have hseq_one : ∀ τ : ConvergentUnitSeq, ∃ Fτ : Finset ι,
      ∀ i : Option ℕ, KhalimskySequenceInterval.seq τ i ∈ K →
        KhalimskySequenceInterval.seq τ i ∈ ⋃ j ∈ Fτ, U j := by
    intro τ
    by_cases hnone : KhalimskySequenceInterval.seq τ Option.none ∈ K
    · obtain ⟨j₀, hj₀⟩ := hpick _ hnone
      obtain ⟨N, hN⟩ := (hUo j₀).2.2.2 τ hj₀
      let rem : Finset ℕ := (Finset.range N).filter fun n ↦
        KhalimskySequenceInterval.seq τ (Option.some n) ∈ K
      refine ⟨insert j₀ (rem.attach.image fun n ↦
        Classical.choose (hpick _ (Finset.mem_filter.1
          (show n.val ∈ (Finset.range N).filter _ from n.property)).2)), fun i hi ↦ ?_⟩
      cases i with
      | none => exact mem_iUnion₂.2 ⟨j₀, Finset.mem_insert_self _ _, hj₀⟩
      | some n =>
        by_cases hn : n < N
        · have hnrem : n ∈ rem := Finset.mem_filter.2 ⟨Finset.mem_range.2 hn, hi⟩
          exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hi),
            Finset.mem_insert_of_mem (Finset.mem_image.2
              ⟨⟨n, hnrem⟩, Finset.mem_attach _ _, rfl⟩),
            Classical.choose_spec (hpick _ hi)⟩
        · exact mem_iUnion₂.2 ⟨j₀, Finset.mem_insert_self _ _, hN n (not_lt.1 hn)⟩
    · have hfin : {n : ℕ | KhalimskySequenceInterval.seq τ (Option.some n) ∈ K}.Finite := by
        by_cases h1 : KhalimskySequenceInterval.seq τ Option.none ∈ K₁
        · have h2 : KhalimskySequenceInterval.seq τ Option.none ∉ K₂ := fun h2 ↦ hnone ⟨h1, h2⟩
          exact (finite_seqSome_of_isCompact hK₂ τ h2).subset fun n hn ↦ hn.2
        · exact (finite_seqSome_of_isCompact hK₁ τ h1).subset fun n hn ↦ hn.1
      refine ⟨hfin.toFinset.attach.image fun n ↦
        Classical.choose (hpick _ (hfin.mem_toFinset.1 n.property)), fun i hi ↦ ?_⟩
      cases i with
      | none => exact (hnone hi).elim
      | some n =>
        exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hi),
          Finset.mem_image.2 ⟨⟨n, hfin.mem_toFinset.2 hi⟩, Finset.mem_attach _ _, rfl⟩,
          Classical.choose_spec (hpick _ hi)⟩
  choose Fτ hFτ using hseq_one
  let F₂ : Finset ι := hseq_fin.toFinset.biUnion Fτ
  -- Step 3: `K` meets only finitely many lines `L(τ, i)`, and on each line `F₁ ∪ F₂` already
  -- covers any unbounded tail!
  have hlines_fin : {p : ConvergentUnitSeq × Option ℕ |
      ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}.Finite :=
    (finite_lines_of_isCompact hK₁).subset fun p ⟨z, hz⟩ ↦ ⟨z, hz.1⟩
  have hline_cov : ∀ p : ConvergentUnitSeq × Option ℕ, ∃ Fp : Finset ι,
      ∀ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K →
        KhalimskySequenceInterval.line p.1 p.2 z ∈ ⋃ j ∈ F₁ ∪ F₂ ∪ Fp, U j := by
    rintro ⟨τ, i⟩
    have hhi : ∃ Mhi : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → Mhi < z →
        KhalimskySequenceInterval.line τ i z ∈ ⋃ j ∈ F₁, U j := by
      by_cases htop : KhalimskySequenceInterval.top (τ.eval i) ∈ K
      · obtain ⟨j, hjF₁, hj⟩ := mem_iUnion₂.1 (hF₁ (τ.eval i) htop)
        obtain ⟨M, hM⟩ := (hUo j).2.1 (τ.eval i) hj τ i rfl
        exact ⟨2 * (M : ℤ), fun z _ hgt ↦ mem_iUnion₂.2 ⟨j, hjF₁, hM z hgt.le⟩⟩
      · have hbdd : ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z ≤ M := by
          by_cases h1 : KhalimskySequenceInterval.top (τ.eval i) ∈ K₁
          · have h2 : KhalimskySequenceInterval.top (τ.eval i) ∉ K₂ := fun h2 ↦ htop ⟨h1, h2⟩
            obtain ⟨M, hM⟩ := line_bddAbove_of_isCompact hK₂ τ i h2
            exact ⟨M, fun z hz ↦ hM z hz.2⟩
          · obtain ⟨M, hM⟩ := line_bddAbove_of_isCompact hK₁ τ i h1
            exact ⟨M, fun z hz ↦ hM z hz.1⟩
        obtain ⟨M, hM⟩ := hbdd
        exact ⟨M, fun z hz hgt ↦ (hgt.not_ge (hM z hz)).elim⟩
    have hlo : ∃ Mlo : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z < Mlo →
        KhalimskySequenceInterval.line τ i z ∈ ⋃ j ∈ F₂, U j := by
      by_cases hseq : KhalimskySequenceInterval.seq τ i ∈ K
      · have hτin : τ ∈ hseq_fin.toFinset := hseq_fin.mem_toFinset.2 ⟨i, hseq⟩
        obtain ⟨j, hjFτ, hj⟩ := mem_iUnion₂.1 (hFτ τ i hseq)
        obtain ⟨M, hM⟩ := (hUo j).2.2.1 τ i hj
        exact ⟨-(2 * (M : ℤ)), fun z _ hlt ↦ mem_iUnion₂.2
          ⟨j, Finset.mem_biUnion.2 ⟨τ, hτin, hjFτ⟩, hM z hlt.le⟩⟩
      · have hbdd : ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → M ≤ z := by
          by_cases h1 : KhalimskySequenceInterval.seq τ i ∈ K₁
          · have h2 : KhalimskySequenceInterval.seq τ i ∉ K₂ := fun h2 ↦ hseq ⟨h1, h2⟩
            obtain ⟨M, hM⟩ := line_bddBelow_of_isCompact hK₂ τ i h2
            exact ⟨M, fun z hz ↦ hM z hz.2⟩
          · obtain ⟨M, hM⟩ := line_bddBelow_of_isCompact hK₁ τ i h1
            exact ⟨M, fun z hz ↦ hM z hz.1⟩
        obtain ⟨M, hM⟩ := hbdd
        exact ⟨M, fun z hz hlt ↦ (hlt.not_ge (hM z hz)).elim⟩
    obtain ⟨Mhi, hMhi⟩ := hhi
    obtain ⟨Mlo, hMlo⟩ := hlo
    let mid : Finset ℤ := (Finset.Icc Mlo Mhi).filter fun z ↦
      KhalimskySequenceInterval.line τ i z ∈ K
    refine ⟨mid.attach.image fun z ↦
      Classical.choose (hpick _ (Finset.mem_filter.1
        (show z.val ∈ (Finset.Icc Mlo Mhi).filter _ from z.property)).2), fun z hz ↦ ?_⟩
    by_cases hgt : Mhi < z
    · obtain ⟨j, hjF₁, hj⟩ := mem_iUnion₂.1 (hMhi z hz hgt)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_left _ hjF₁), hj⟩
    · by_cases hlt : z < Mlo
      · obtain ⟨j, hjF₂, hj⟩ := mem_iUnion₂.1 (hMlo z hz hlt)
        exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_right _ hjF₂), hj⟩
      · have hzmid : z ∈ mid :=
          Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨not_lt.1 hlt, not_lt.1 hgt⟩, hz⟩
        exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hz),
          Finset.mem_union_right _ (Finset.mem_image.2
            ⟨⟨z, hzmid⟩, Finset.mem_attach _ _, rfl⟩),
          Classical.choose_spec (hpick _ hz)⟩
  choose Fp hFp using hline_cov
  refine ⟨F₁ ∪ F₂ ∪ hlines_fin.toFinset.biUnion Fp, fun x hx ↦ ?_⟩
  cases x with
  | top t =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hF₁ t hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_left _ hj), hxj⟩
  | seq τ i =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFτ τ i hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _
      (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨τ, hseq_fin.mem_toFinset.2 ⟨i, hx⟩, hj⟩)),
      hxj⟩
  | line τ i z =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFp (τ, i) z hx)
    rcases Finset.mem_union.1 hj with h12 | hp
    · exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ h12, hxj⟩
    · exact mem_iUnion₂.2 ⟨j, Finset.mem_union_right _
        (Finset.mem_biUnion.2 ⟨(τ, i), hlines_fin.mem_toFinset.2 ⟨z, hx⟩, hp⟩), hxj⟩

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace KhalimskySequenceInterval := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (KhalimskySequenceInterval.top 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  have hfin := finite_lines_of_isCompact hKc
  have hsub : (fun t : I ↦ (zeroThenConst t, Option.some 0)) '' Set.univ ⊆
      {p : ConvergentUnitSeq × Option ℕ |
        ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K} := by
    rintro _ ⟨t, -, rfl⟩
    obtain ⟨M, hM⟩ := hUo.2.1 0 h0U (zeroThenConst t) (Option.some 0) rfl
    exact ⟨2 * (M : ℤ), hUK (hM _ le_rfl)⟩
  have hinf : ((fun t : I ↦ (zeroThenConst t, Option.some 0)) '' Set.univ).Infinite := by
    rw [image_univ]
    refine Set.infinite_range_of_injective (fun a b hEq ↦ ?_)
    have hτ : zeroThenConst a = zeroThenConst b := (Prod.mk.inj hEq).1
    exact congrArg ConvergentUnitSeq.lim hτ
  exact hinf (hfin.subset hsub)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace KhalimskySequenceInterval := fun h ↦ by
  have : WeaklyLocallyCompactSpace KhalimskySequenceInterval := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet KhalimskySequenceInterval := by
  let F : I → Set KhalimskySequenceInterval := fun t ↦
    {KhalimskySequenceInterval.line (constSeq t) Option.none 0,
     KhalimskySequenceInterval.line (constSeq t) Option.none 1}
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected not_countable_I F
    ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;>
      (injection h with hτ _ _; exact hne (congrArg ConvergentUnitSeq.lim hτ))
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (specializes_line_even_odd (constSeq t) Option.none 0)
  · intro t
    exact ⟨KhalimskySequenceInterval.line (constSeq t) Option.none 0, Or.inl rfl,
      KhalimskySequenceInterval.line (constSeq t) Option.none 1, Or.inr rfl, fun h ↦ by
        injection h with _ _ hk; omega⟩

/-- Helper: in `KhalimskySequenceInterval`, `{line τ i (2k)}` is regular open. -/
private theorem isRegularOpen_line_even (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    interior (closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval)) = {KhalimskySequenceInterval.line τ i (2 * k)} := by
  have hBo : IsOpen ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) := by
    refine ⟨fun _ _ m hm ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
      fun _ h ↦ (by cases h)⟩
    injection (mem_singleton_iff.1 hm) with _ _ hm'
    omega
  refine subset_antisymm ?_ (interior_maximal subset_closure hBo)
  intro x hx
  have hcl_sub : closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) ⊆
      {KhalimskySequenceInterval.line τ i (2 * k - 1),
       KhalimskySequenceInterval.line τ i (2 * k),
       KhalimskySequenceInterval.line τ i (2 * k + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
    rcases hnot with ⟨h1, h2, h3⟩
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m ∧ τ'.eval i' = t ∧
          2 * (Int.natAbs (2 * k) + 1 : ℤ) ≤ m}
      have hWo : IsOpen W := by
        refine ⟨fun τ' i' m hm ↦ ?_, fun t' ht' τ' i' heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨τ', i', 2 * m, rfl, heval, by omega⟩,
              Or.inr ⟨τ', i', 2 * m + 2, rfl, heval, by omega⟩⟩
        · rcases ht' with h | ⟨_, _, _, h, -⟩
          · have : t' = t := by injection h
            subst this
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨τ', i', m, rfl, heval, hm⟩⟩
          · cases h
      obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hw with h | ⟨_, _, _, h, _, hge⟩
      · cases h
      · injection h with _ _ hm; omega
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧
            m ≤ -(2 * (Int.natAbs (2 * k) + 1 : ℤ)))}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
          fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨i'', m, rfl, hm⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
      · cases h
      · injection h with _ _ hm; omega
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact h2 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw).symm)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'
            subst hτ; subst hi
            have : r = m := by omega
            subst this
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hw with h | h | h
        · injection h with hτ hi hm
          subst hτ; subst hi
          exact h3 (by congr 1; omega)
        · injection h with _ _ hm; omega
        · injection h with hτ hi hm
          subst hτ; subst hi
          exact h1 (by congr 1; omega)
  have hxcl : x ∈ closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) := interior_subset hx
  have hio : IsOpen (interior (closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval))) := isOpen_interior
  rcases hcl_sub hxcl with rfl | rfl | rfl
  · have hmem := (hio.1 τ i (k - 1) (by
      simpa [show 2 * (k - 1) + 1 = 2 * k - 1 by ring] using hx)).1
    rcases hcl_sub (interior_subset hmem) with h | h | h <;> (injection h with _ _ hk; omega)
  · exact mem_singleton _
  · have hmem := (hio.1 τ i k hx).2
    rcases hcl_sub (interior_subset hmem) with h | h | h <;> (injection h with _ _ hk; omega)

/-- Each open triple `{2k, 2k+1, 2k+2}` on a Khalimsky line is open. -/
private theorem isOpen_line_odd_triple (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    IsOpen ({KhalimskySequenceInterval.line τ i (2 * k),
      KhalimskySequenceInterval.line τ i (2 * k + 1),
      KhalimskySequenceInterval.line τ i (2 * k + 2)} : Set KhalimskySequenceInterval) := by
  refine ⟨fun τ' i' m hm ↦ ?_,
    fun _ h ↦ (by rcases h with h | h | h <;> cases h),
    fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
    fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
  rcases hm with h | h | h
  · injection h with _ _ h'; omega
  · injection h with hτ hi hm'
    subst hτ; subst hi
    have hmk : m = k := by omega
    subst hmk
    exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
  · injection h with _ _ h'; omega

/-- Each open triple `{2k, 2k+1, 2k+2}` on a Khalimsky line is regular open. -/
private theorem isRegularOpen_line_odd (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    interior (closure ({KhalimskySequenceInterval.line τ i (2 * k),
      KhalimskySequenceInterval.line τ i (2 * k + 1),
      KhalimskySequenceInterval.line τ i (2 * k + 2)} : Set KhalimskySequenceInterval)) =
    {KhalimskySequenceInterval.line τ i (2 * k),
     KhalimskySequenceInterval.line τ i (2 * k + 1),
     KhalimskySequenceInterval.line τ i (2 * k + 2)} := by
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.line τ i (2 * k),
     KhalimskySequenceInterval.line τ i (2 * k + 1),
     KhalimskySequenceInterval.line τ i (2 * k + 2)}
  have hBo : IsOpen B := by
    refine ⟨fun τ' i' m hm ↦ ?_,
      fun _ h ↦ (by rcases h with h | h | h <;> cases h),
      fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
      fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
    rcases hm with h | h | h
    · injection h with _ _ h'; omega
    · injection h with hτ hi hm'
      subst hτ; subst hi
      have : m = k := by omega
      subst this
      exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · injection h with _ _ h'; omega
  refine subset_antisymm ?_ (interior_maximal subset_closure hBo)
  -- `closure B ⊆ {2k-1, 2k, 2k+1, 2k+2, 2k+3}` on `L(τ, i)`.
  have hcl_sub : closure B ⊆
      {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧
        2 * k - 1 ≤ z ∧ z ≤ 2 * k + 3} := by
    intro y hy
    by_contra hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m ∧ τ'.eval i' = t ∧
          2 * (Int.natAbs (2 * k + 2) + 1 : ℤ) ≤ m}
      have hWo : IsOpen W := by
        refine ⟨fun τ' i' m hm ↦ ?_, fun t' ht' τ' i' heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨τ', i', 2 * m, rfl, heval, by omega⟩,
              Or.inr ⟨τ', i', 2 * m + 2, rfl, heval, by omega⟩⟩
        · rcases ht' with h | ⟨_, _, _, h, -⟩
          · have : t' = t := by injection h
            subst this
            exact ⟨Int.natAbs (2 * k + 2) + 1, fun m hm ↦ Or.inr ⟨τ', i', m, rfl, heval, hm⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      have habs : 2 * k + 2 ≤ (Int.natAbs (2 * k + 2) : ℤ) := Int.le_natAbs
      rcases hw with h | ⟨_, _, _, h, _, hge⟩
      · rcases hB with rfl | rfl | rfl <;> cases h
      · rcases hB with rfl | rfl | rfl <;> (injection h with _ _ hm; omega)
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧
            m ≤ -(2 * (Int.natAbs (2 * k) + 1 : ℤ)))}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨i'', m, rfl, hm⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      have habs : -(Int.natAbs (2 * k) : ℤ) ≤ 2 * k := by
        have h1 : -(2 * k) ≤ (Int.natAbs (-(2 * k)) : ℤ) := Int.le_natAbs
        rw [Int.natAbs_neg] at h1
        omega
      rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
      · rcases hB with rfl | rfl | rfl <;> cases h
      · rcases hB with rfl | rfl | rfl <;> (injection h with _ _ hm; omega)
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        rcases hB with rfl | rfl | rfl <;>
          (injection (mem_singleton_iff.1 hw) with hτ hi hm; subst hτ; subst hi;
            exact hnot ⟨2 * m, by rw [two_mul], by omega, by omega⟩)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'
            subst hτ; subst hi
            have : r = m := by omega
            subst this
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | rfl | rfl <;>
          (rcases hw with h | h | h <;>
            (injection h with hτ hi hm; subst hτ; subst hi;
              exact hnot ⟨2 * m + 1, rfl, by omega, by omega⟩))
  intro x hx
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  obtain ⟨z, rfl, hz1, hz2⟩ := hcl_sub (interior_subset hx)
  by_cases h1 : z = 2 * k - 1
  · subst h1
    have hmem := (hio.1 τ i (k - 1) (by
      simpa [show 2 * (k - 1) + 1 = 2 * k - 1 by ring] using hx)).1
    obtain ⟨z', h, hz1', _⟩ := hcl_sub (interior_subset hmem)
    injection h with _ _ hz''; omega
  · by_cases h2 : z = 2 * k + 3
    · subst h2
      have hmem := (hio.1 τ i (k + 1) (by
        simpa [show 2 * (k + 1) + 1 = 2 * k + 3 by ring] using hx)).2
      obtain ⟨z', h, _, hz2'⟩ := hcl_sub (interior_subset hmem)
      injection h with _ _ hz''; omega
    · have : z = 2 * k ∨ z = 2 * k + 1 ∨ z = 2 * k + 2 := by omega
      rcases this with rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)

/-- Regular-open neighbourhood basis at `top t`. -/
private theorem semiregular_top (t : I) {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.top t ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧ KhalimskySequenceInterval.top t ∈ B ∧ B ⊆ U := by
  classical
  have hexK : ∀ p : ConvergentUnitSeq × Option ℕ, p.1.eval p.2 = t →
      ∃ M : ℕ, ∀ z : ℤ, 2 * (M : ℤ) ≤ z → KhalimskySequenceInterval.line p.1 p.2 z ∈ U :=
    fun p hp ↦ hUo.2.1 t hxU p.1 p.2 hp
  let K (p : ConvergentUnitSeq × Option ℕ) : ℕ :=
    if hp : p.1.eval p.2 = t then Classical.choose (hexK p hp) else 0
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.top t} ∪
      {y | ∃ τ i z, y = KhalimskySequenceInterval.line τ i z ∧ τ.eval i = t ∧
        2 * (K (τ, i) : ℤ) ≤ z}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_, fun t' ht' τ i heval ↦ ?_,
      fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
      fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
    · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
      · cases h
      · injection h with hτ hi hm'
        subst hτ; subst hi
        exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, heval, by omega⟩,
          Or.inr ⟨τ, i, 2 * m + 2, rfl, heval, by omega⟩⟩
    · rcases ht' with h | ⟨_, _, _, h, -⟩
      · have : t' = t := by injection h
        subst this
        exact ⟨K (τ, i), fun z hz ↦ Or.inr ⟨τ, i, z, rfl, heval, hz⟩⟩
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (rfl | ⟨τ, i, z, rfl, heval, hge⟩)
    · exact hxU
    · have hspec := Classical.choose_spec (hexK (τ, i) heval)
      have hKeq : K (τ, i) = Classical.choose (hexK (τ, i) heval) := by
        simp only [K, heval, ↓reduceDIte]
      exact hspec z (hKeq ▸ hge)
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo), Or.inl rfl, hBsub⟩
  -- `closure B` adds only `line τ i (2 * K (τ, i) - 1)` for `τ.eval i = t`.
  have hcl_sub : closure B ⊆ B ∪ {y | ∃ τ i, τ.eval i = t ∧
      y = KhalimskySequenceInterval.line τ i (2 * (K (τ, i) : ℤ) - 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, not_or] at hnot
    cases y with
    | top t' =>
      have htne : t' ≠ t := fun heq ↦ hnot.1 (Or.inl (heq ▸ rfl))
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t'} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ τ.eval i = t'}
      have hWo : IsOpen W := by
        refine ⟨fun τ i m hm ↦ ?_, fun t'' ht'' τ i heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval⟩
          · cases h
          · injection h with hτ hi _; subst hτ; subst hi
            exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, heval⟩, Or.inr ⟨τ, i, 2 * m + 2, rfl, heval⟩⟩
        · rcases ht'' with h | ⟨_, _, _, h, -⟩
          · have htEq : t'' = t' := by injection h
            subst htEq
            exact ⟨0, fun m _ ↦ Or.inr ⟨τ, i, m, rfl, heval⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with rfl | ⟨τ, i, z, rfl, heval, _⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩
        · have htEq : t = t' := by injection h
          exact htne htEq.symm
        · cases h
      · rcases hw with h | ⟨_, _, _, h, heval'⟩
        · cases h
        · injection h with hτ hi _; subst hτ; subst hi
          exact htne (heval'.symm.trans heval)
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧ m ≤ -2)}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'; subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨1, fun m hm ↦ Or.inr ⟨i'', m, rfl, by omega⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      rcases hB with rfl | ⟨τ, i, z, rfl, _, hge⟩
      · rcases hw with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h
      · rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
        · cases h
        · injection h with _ _ hm; omega
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'; subst hτ; subst hi
            have hrm : r = m := by omega
            subst hrm
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | ⟨τ, i, z', rfl, heval, hge⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
          · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
          · by_cases hlt : 2 * m + 1 = 2 * (K (τ, i) : ℤ) - 1
            · exact hnot.2 ⟨τ, i, heval, hlt ▸ rfl⟩
            · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | ⟨τ, i, heval, rfl⟩
  · exact hyB
  · have hmem := (hio.1 τ i ((K (τ, i) : ℤ) - 1) (by
      simpa [show 2 * ((K (τ, i) : ℤ) - 1) + 1 = 2 * (K (τ, i) : ℤ) - 1 by ring] using hy)).1
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, _, _, h, _, hge⟩) | ⟨_, _, _, h⟩
    · cases h
    · injection h with hτ hi hm; subst hτ; subst hi; omega
    · injection h with hτ hi hm; subst hτ; subst hi; omega

/-- Regular-open neighbourhood basis at `seq τ₀ (some n₀)`. -/
private theorem semiregular_seq_some (τ₀ : ConvergentUnitSeq) (n₀ : ℕ)
    {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.seq τ₀ (Option.some n₀) ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧
      KhalimskySequenceInterval.seq τ₀ (Option.some n₀) ∈ B ∧ B ⊆ U := by
  obtain ⟨K₀, hK₀⟩ := hUo.2.2.1 τ₀ (Option.some n₀) hxU
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.seq τ₀ (Option.some n₀)} ∪
      {y | ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ (Option.some n₀) z ∧
        z ≤ -(2 * (K₀ : ℤ))}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_, fun _ h ↦ (by rcases h with h | ⟨_, h, -⟩ <;> cases h),
      fun τ i hi ↦ ?_, fun _ h ↦ ?_⟩
    · rcases hm with h | ⟨z, h, hle⟩
      · cases h
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inr ⟨2 * m, rfl, by omega⟩, Or.inr ⟨2 * m + 2, rfl, by omega⟩⟩
    · rcases hi with h | ⟨_, h, -⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K₀, fun z hz ↦ Or.inr ⟨z, rfl, hz⟩⟩
      · cases h
    · rcases h with h | ⟨_, h, -⟩
      · injection h with _ h'; cases h'
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (rfl | ⟨z, rfl, hle⟩)
    · exact hxU
    · exact hK₀ z hle
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo), Or.inl rfl, hBsub⟩
  have hcl_sub : closure B ⊆ B ∪ {KhalimskySequenceInterval.seq τ₀ Option.none,
      KhalimskySequenceInterval.line τ₀ (Option.some n₀) (-(2 * (K₀ : ℤ)) + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ 2 ≤ m}
      have hWo : IsOpen W :=
        ⟨fun τ i m hm ↦ by
            rcases hm with h | ⟨_, _, _, h, hge⟩
            · cases h
            · injection h with hτ hi hm'; subst hτ; subst hi
              exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, by omega⟩,
                Or.inr ⟨τ, i, 2 * m + 2, rfl, by omega⟩⟩,
          fun _ _ τ i _ ↦ ⟨1, fun m hm ↦ Or.inr ⟨τ, i, m, rfl, by omega⟩⟩,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with rfl | ⟨z, rfl, hle⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
    | seq τ' i' =>
      by_cases hτ : τ' = τ₀
      · subst τ'
        cases i' with
        | none => exact hnot.2.1 rfl
        | some m =>
          have hmn : m ≠ n₀ := fun heq ↦ hnot.1 (Or.inl (heq ▸ rfl))
          let W : Set KhalimskySequenceInterval :=
            {KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
              {z | ∃ k : ℤ, z = KhalimskySequenceInterval.line τ₀ (Option.some m) k}
          have hWo : IsOpen W :=
            ⟨fun τ i k hk ↦ (by
                rcases hk with h | ⟨_, h⟩
                · cases h
                · injection h with hτ hi _; subst hτ; subst hi
                  exact ⟨Or.inr ⟨2 * k, rfl⟩, Or.inr ⟨2 * k + 2, rfl⟩⟩),
              fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
              fun τ i hi ↦ (by
                rcases hi with h | ⟨_, h⟩
                · injection h with hτ hi; subst hτ; subst hi
                  exact ⟨0, fun k _ ↦ Or.inr ⟨k, rfl⟩⟩
                · cases h),
              fun _ h ↦ (by
                rcases h with h | ⟨_, h⟩
                · injection h with _ h'; cases h'
                · cases h)⟩
          obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
          rcases hB with rfl | ⟨z, rfl, _⟩
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; exact hmn (Option.some.inj h').symm
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; exact hmn (Option.some.inj h').symm
      · let W : Set KhalimskySequenceInterval :=
          {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
            (∃ i'' k, z = KhalimskySequenceInterval.line τ' i'' k)}
        have hWo : IsOpen W :=
          ⟨fun τ i k hk ↦ (by
              rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
              · cases h
              · injection h with hτ _ _; subst hτ
                exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
            fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
            fun τ i hi ↦ (by
              rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
              · cases h),
            fun τ hτ' ↦ (by
              rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
              · cases h)⟩
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
        rcases hB with rfl | ⟨z, rfl, _⟩
        · rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ' _; exact hτ hτ'.symm
          · cases h
        · rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
          · cases h
          · injection h with hτ' _ _; exact hτ hτ'.symm
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'; subst hτ; subst hi
            have hrm : r = m := by omega
            subst hrm
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | ⟨z', rfl, hle⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K₀ : ℤ)) + 1
            · exact hnot.2.2 (heq ▸ rfl)
            · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | (rfl | rfl)
  · exact hyB
  · obtain ⟨N, hN⟩ := hio.2.2.2 τ₀ hy
    have hmem := hN (max N (n₀ + 1)) (le_max_left _ _)
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, h, -⟩) | (h | h)
    · injection h with _ h'
      have := Option.some.inj h'
      have := le_max_right N (n₀ + 1)
      omega
    · cases h
    · injection h with _ h'; cases h'
    · cases h
  · have hmem := (hio.1 τ₀ (Option.some n₀) (-(K₀ : ℤ)) (by
      simpa [show 2 * (-(K₀ : ℤ)) + 1 = -(2 * (K₀ : ℤ)) + 1 by ring] using hy)).2
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, h, hle⟩) | (h | h)
    · cases h
    · injection h with _ _ hm; omega
    · cases h
    · injection h with _ _ hm; omega

/-- Regular-open neighbourhood basis at `seq τ₀ none`. -/
private theorem semiregular_seq_none (τ₀ : ConvergentUnitSeq)
    {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.seq τ₀ Option.none ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧
      KhalimskySequenceInterval.seq τ₀ Option.none ∈ B ∧ B ⊆ U := by
  classical
  obtain ⟨N₀, hN₀⟩ := hUo.2.2.2 τ₀ hxU
  obtain ⟨Knone, hKnone⟩ := hUo.2.2.1 τ₀ Option.none hxU
  have hexK : ∀ n : ℕ, N₀ ≤ n →
      ∃ M : ℕ, ∀ z : ℤ, z ≤ -(2 * (M : ℤ)) →
        KhalimskySequenceInterval.line τ₀ (Option.some n) z ∈ U :=
    fun n hn ↦ hUo.2.2.1 τ₀ (Option.some n) (hN₀ n hn)
  let K : Option ℕ → ℕ
    | Option.none => Knone
    | Option.some n => if hn : N₀ ≤ n then Classical.choose (hexK n hn) else 0
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.seq τ₀ Option.none} ∪
      {y | ∃ n ≥ N₀, y = KhalimskySequenceInterval.seq τ₀ (Option.some n)} ∪
      {y | ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ Option.none z ∧
        z ≤ -(2 * (K Option.none : ℤ))} ∪
      {y | ∃ n ≥ N₀, ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ (Option.some n) z ∧
        z ≤ -(2 * (K (Option.some n) : ℤ))}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_,
      fun _ h ↦ (by rcases h with ((h | ⟨_, _, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩ <;> cases h),
      fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
    · rcases hm with ((h | ⟨_, _, h⟩) | ⟨_, h, hle⟩) | ⟨n, hn, _, h, hle⟩
      · cases h
      · cases h
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inl (Or.inr ⟨2 * m, rfl, by omega⟩),
          Or.inl (Or.inr ⟨2 * m + 2, rfl, by omega⟩)⟩
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inr ⟨n, hn, 2 * m, rfl, by omega⟩,
          Or.inr ⟨n, hn, 2 * m + 2, rfl, by omega⟩⟩
    · rcases hi with ((h | ⟨n, hn, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K Option.none, fun z hz ↦ Or.inl (Or.inr ⟨z, rfl, hz⟩)⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K (Option.some n), fun z hz ↦ Or.inr ⟨n, hn, z, rfl, hz⟩⟩
      · cases h
      · cases h
    · rcases hτ with ((h | ⟨_, _, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩
      · injection h with hτ _; subst hτ
        exact ⟨N₀, fun n hn ↦ Or.inl (Or.inl (Or.inr ⟨n, hn, rfl⟩))⟩
      · injection h with _ h'; cases h'
      · cases h
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (((rfl | ⟨n, hn, rfl⟩) | ⟨z, rfl, hle⟩) | ⟨n, hn, z, rfl, hle⟩)
    · exact hxU
    · exact hN₀ n hn
    · exact hKnone z hle
    · have hspec := Classical.choose_spec (hexK n hn)
      have hKeq : K (Option.some n) = Classical.choose (hexK n hn) := by
        simp only [K, hn, ↓reduceDIte]
      exact hspec z (hKeq ▸ hle)
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo),
    Or.inl (Or.inl (Or.inl rfl)), hBsub⟩
  have hcl_sub : closure B ⊆ B ∪ {y | ∃ i : Option ℕ,
      y = KhalimskySequenceInterval.line τ₀ i (-(2 * (K i : ℤ)) + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, not_or] at hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ 2 ≤ m}
      have hWo : IsOpen W :=
        ⟨fun τ i m hm ↦ by
            rcases hm with h | ⟨_, _, _, h, hge⟩
            · cases h
            · injection h with hτ hi hm'; subst hτ; subst hi
              exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, by omega⟩,
                Or.inr ⟨τ, i, 2 * m + 2, rfl, by omega⟩⟩,
          fun _ _ τ i _ ↦ ⟨1, fun m hm ↦ Or.inr ⟨τ, i, m, rfl, by omega⟩⟩,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨_, rfl, hle⟩) | ⟨_, _, _, rfl, hle⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
    | seq τ' i' =>
      by_cases hτ : τ' = τ₀
      · subst τ'
        cases i' with
        | none => exact hnot.1 (Or.inl (Or.inl (Or.inl rfl)))
        | some m =>
          have hlt : m < N₀ := not_le.1 fun hge ↦
            hnot.1 (Or.inl (Or.inl (Or.inr ⟨m, hge, rfl⟩)))
          let W : Set KhalimskySequenceInterval :=
            {KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
              {z | ∃ k : ℤ, z = KhalimskySequenceInterval.line τ₀ (Option.some m) k}
          have hWo : IsOpen W :=
            ⟨fun τ i k hk ↦ (by
                rcases hk with h | ⟨_, h⟩
                · cases h
                · injection h with hτ hi _; subst hτ; subst hi
                  exact ⟨Or.inr ⟨2 * k, rfl⟩, Or.inr ⟨2 * k + 2, rfl⟩⟩),
              fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
              fun τ i hi ↦ (by
                rcases hi with h | ⟨_, h⟩
                · injection h with hτ hi; subst hτ; subst hi
                  exact ⟨0, fun k _ ↦ Or.inr ⟨k, rfl⟩⟩
                · cases h),
              fun _ h ↦ (by
                rcases h with h | ⟨_, h⟩
                · injection h with _ h'; cases h'
                · cases h)⟩
          obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
          rcases hB with ((rfl | ⟨n, hn, rfl⟩) | ⟨_, rfl, _⟩) | ⟨n, hn, _, rfl, _⟩
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; cases h'
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; have := Option.some.inj h'; omega
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; cases h'
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; have := Option.some.inj h'; omega
      · let W : Set KhalimskySequenceInterval :=
          {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
            (∃ i'' k, z = KhalimskySequenceInterval.line τ' i'' k)}
        have hWo : IsOpen W :=
          ⟨fun τ i k hk ↦ (by
              rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
              · cases h
              · injection h with hτ _ _; subst hτ
                exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
            fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
            fun τ i hi ↦ (by
              rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
              · cases h),
            fun τ hτ' ↦ (by
              rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
              · cases h)⟩
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
        rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨_, rfl, _⟩) | ⟨_, _, _, rfl, _⟩ <;>
          (rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
           · first | (injection h with hτ' _; exact hτ hτ'.symm) | cases h
           · first | (injection h with hτ' _ _; exact hτ hτ'.symm) | cases h)
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · have hWo := isOpen_line_odd_triple τ' i' m
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (Or.inr (Or.inl rfl))
        rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨z', rfl, hle⟩) | ⟨n, hn, z', rfl, hle⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K Option.none : ℤ)) + 1
            · exact hnot.2 ⟨Option.none, heq ▸ rfl⟩
            · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
          · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
          · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K (Option.some n) : ℤ)) + 1
            · exact hnot.2 ⟨Option.some n, heq ▸ rfl⟩
            · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | ⟨i, rfl⟩
  · exact hyB
  · have hmem := (hio.1 τ₀ i (-(K i : ℤ)) (by
      simpa [show 2 * (-(K i : ℤ)) + 1 = -(2 * (K i : ℤ)) + 1 by ring] using hy)).2
    rcases hcl_sub (interior_subset hmem) with
        (((h | ⟨_, _, h⟩) | ⟨_, h, hle⟩) | ⟨_, _, _, h, hle⟩) | ⟨i', h⟩
    · cases h
    · cases h
    · injection h with _ hi hm; subst hi; omega
    · injection h with _ hi hm; subst hi; omega
    · injection h with _ hi hm; subst hi; omega

theorem semiregularSpace : SemiregularSpace KhalimskySequenceInterval := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ by
    have : interior (closure s) = s := hs
    rw [← this]; exact isOpen_interior) fun x U hxU hUo ↦ ?_⟩
  cases x with
  | line τ i z =>
    rcases Int.even_or_odd z with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · refine ⟨{KhalimskySequenceInterval.line τ i (2 * k)}, isRegularOpen_line_even τ i k,
        by rw [two_mul]; rfl, singleton_subset_iff.2 (by rwa [← two_mul] at hxU)⟩
    · refine ⟨{KhalimskySequenceInterval.line τ i (2 * k),
        KhalimskySequenceInterval.line τ i (2 * k + 1),
        KhalimskySequenceInterval.line τ i (2 * k + 2)},
        isRegularOpen_line_odd τ i k, Or.inr (Or.inl rfl), ?_⟩
      rintro y (rfl | rfl | rfl)
      · exact (hUo.1 τ i k hxU).1
      · exact hxU
      · exact (hUo.1 τ i k hxU).2
  | top t => exact semiregular_top t hxU hUo
  | seq τ₀ i₀ =>
    cases i₀ with
    | some n₀ => exact semiregular_seq_some τ₀ n₀ hxU hUo
    | none => exact semiregular_seq_none τ₀ hxU hUo

end KhalimskySequenceIntervalClosures

/-! ## Section 6: `SolomonVariant.Space` and `SolomonVariantDouble.Space` -/

namespace SolomonVariantClosures

open TopologyByExample.SolomonSystem.Space

/-- `SolomonScattered` is first-countable. -/
private theorem solomonScattered_firstCountable : FirstCountableTopology SolomonScattered := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | isolated i =>
    have hB : (𝓝 (isolated (d := Solomon.system) i)).HasBasis (fun _ : Unit ↦ True)
        (fun _ ↦ {isolated i}) := by
      rw [Filter.hasBasis_iff]
      intro U
      exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
        fun ⟨_, _, hsub⟩ ↦ mem_of_superset ((isOpen_singleton_isolated i).mem_nhds rfl) hsub⟩
    exact hB.isCountablyGenerated
  | middle a =>
    -- `support a` is countable (it is a union of two countable sequences), so its finite subsets
    -- are countable!
    have hsup_c : (Solomon.system.support a).Countable := by
      have hleft : (a.2.val : Set ℝ).Countable := by
        obtain ⟨u, _, _, _, hu⟩ := Solomon.family_leftSequence a.2.property
        rw [← hu]
        exact countable_range u
      have hreal : (Solomon.realSupport a.1 a.2).Countable :=
        hleft.union (hleft.image (Solomon.reflect (a.1 : ℝ)))
      have hinj : Injective (fun x : SolomonInterval ↦ (x : ℝ)) := Subtype.val_injective
      exact hreal.preimage hinj
    have : Countable (Solomon.system.support a) := hsup_c.to_subtype
    let toF : Finset (Solomon.system.support a) → Finset SolomonInterval :=
      fun s ↦ s.map ⟨Subtype.val, Subtype.val_injective⟩
    have hB : (𝓝 (middle (d := Solomon.system) a)).HasBasis
        (fun _ : Finset (Solomon.system.support a) ↦ True)
        (fun F ↦ basic (d := Solomon.system) a (toF F)) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, haW⟩ := mem_nhds_iff.1 hU
        have hFfin : ({x ∈ Solomon.system.support a | isolated x ∉ W}).Finite := hWo.1 a haW
        have hpre_fin : ({x : Solomon.system.support a | isolated x.val ∉ W}).Finite :=
          hFfin.preimage Subtype.val_injective.injOn |>.subset fun x hx ↦ ⟨x.property, hx⟩
        refine ⟨hpre_fin.toFinset, trivial, fun z hz ↦ hWU ?_⟩
        rcases hz with rfl | ⟨x, ⟨hxsup, hxF⟩, rfl⟩
        · exact haW
        · by_contra hnot
          apply hxF
          exact Finset.mem_coe.2 (Finset.mem_map.2
            ⟨⟨x, hxsup⟩, hpre_fin.mem_toFinset.2 hnot, rfl⟩)
      · rintro ⟨F, -, hsub⟩
        exact mem_of_superset ((isOpen_basic a (toF F)).mem_nhds (mem_basic a (toF F))) hsub
    exact hB.isCountablyGenerated
  | apex =>
    let B (n : ℕ) : Set SolomonScattered :=
      height (d := Solomon.system) ⁻¹' Ioi (1 - 1 / ((n : ℝ) + 2))
    have hB : (𝓝 (apex (d := Solomon.system))).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, haW⟩ := mem_nhds_iff.1 hU
        obtain ⟨t, ht1, htsub⟩ := hWo.2 haW
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < 1 - t by linarith)
        refine ⟨n, trivial, fun z hz ↦ hWU (htsub z ?_)⟩
        have h1 : 1 / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
          one_div_lt_one_div_of_lt (by positivity) (by linarith)
        change 1 - 1 / ((n : ℝ) + 2) < height z at hz
        linarith
      · rintro ⟨n, -, hsub⟩
        have hopen : IsOpen (B n) := isOpen_Ioi.preimage continuous_height
        have hmem : (apex (d := Solomon.system)) ∈ B n := by
          change 1 - 1 / ((n : ℝ) + 2) < 1
          have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
          linarith
        exact mem_of_superset (hopen.mem_nhds hmem) hsub
    exact hB.isCountablyGenerated

theorem firstCountableTopology : FirstCountableTopology SolomonVariant.Space := by
  have : FirstCountableTopology SolomonScattered := solomonScattered_firstCountable
  have : FirstCountableTopology (OnePoint ℕ) := by
    refine ⟨fun x ↦ ?_⟩
    induction x using OnePoint.rec with
    | coe n =>
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        OnePoint.isOpen_iff_of_notMem (by simp) |>.2 (isOpen_discrete _)
      have hB : (𝓝 (n : OnePoint ℕ)).HasBasis (fun _ : Unit ↦ True)
          (fun _ ↦ {(n : OnePoint ℕ)}) := by
        rw [Filter.hasBasis_iff]
        intro U
        exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
          fun ⟨_, _, hsub⟩ ↦ mem_of_superset (hopen.mem_nhds rfl) hsub⟩
      exact hB.isCountablyGenerated
    | infty =>
      let B (N : ℕ) : Set (OnePoint ℕ) :=
        insert ∞ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | N ≤ k})
      have hBo : ∀ N, IsOpen (B N) := fun N ↦ by
        rw [OnePoint.isOpen_iff_of_mem (Or.inl rfl)]
        refine ⟨isClosed_discrete _, ?_⟩
        have hcompl : (((↑) : ℕ → OnePoint ℕ) ⁻¹' B N)ᶜ = {k : ℕ | k < N} := by
          ext k; simp only [mem_compl_iff, mem_preimage, mem_insert_iff, coe_ne_infty, mem_image,
              mem_ofPred_eq, some_eq_iff, exists_eq_right, false_or, not_le, B]
        rw [hcompl]
        exact (finite_Iio N).isCompact
      have hB : (𝓝 (∞ : OnePoint ℕ)).HasBasis (fun _ : ℕ ↦ True) B := by
        rw [Filter.hasBasis_iff]
        intro U
        constructor
        · intro hU
          obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.1 hU
          have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' W)ᶜ.Finite :=
            ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2.finite_of_discrete
          refine ⟨hfin.toFinset.sup id + 1, trivial, fun z hz ↦ hWU ?_⟩
          rcases hz with rfl | ⟨k, hkN, rfl⟩
          · exact hinfW
          · by_contra hnot
            have hle : k ≤ hfin.toFinset.sup id :=
              Finset.le_sup (f := id) (hfin.mem_toFinset.2 hnot)
            change hfin.toFinset.sup id + 1 ≤ k at hkN
            omega
        · rintro ⟨N, -, hsub⟩
          exact mem_of_superset ((hBo N).mem_nhds (Or.inl rfl)) hsub
      exact hB.isCountablyGenerated
  exact (Topology.IsInducing.mk rfl :
    Topology.IsInducing (Subtype.val :
      SolomonVariant.Space → SolomonScattered × OnePoint ℕ)).firstCountableTopology

theorem mk_eq_continuum : #SolomonVariant.Space = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hMiddle : #Solomon.Middle ≤ 𝔠 := by
      have hfam : ∀ r : SolomonInterval, #(Solomon.family r) ≤ 𝔠 := fun r ↦ by
        let g : Solomon.family r → (ℕ → ℝ) := fun s ↦
          Classical.choose (Solomon.family_leftSequence s.property)
        have hinj : Injective g := fun a b h ↦ by
          have ha := (Classical.choose_spec (Solomon.family_leftSequence a.property)).2.2.2
          have hb := (Classical.choose_spec (Solomon.family_leftSequence b.property)).2.2.2
          exact Subtype.ext (ha.symm.trans ((congrArg range h).trans hb))
        calc #(Solomon.family r) ≤ #(ℕ → ℝ) := Cardinal.mk_le_of_injective hinj
          _ = 𝔠 ^ ℵ₀ := by
            rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_real,
              Cardinal.mk_nat, Cardinal.lift_id]
          _ = 𝔠 := by
            rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
      have hsum : #Solomon.Middle = Cardinal.sum fun r : SolomonInterval ↦ #(Solomon.family r) :=
        Cardinal.mk_sigma _
      rw [hsum]
      calc (Cardinal.sum fun r : SolomonInterval ↦ #(Solomon.family r))
          ≤ Cardinal.sum (fun _ : SolomonInterval ↦ 𝔠) :=
            Cardinal.sum_le_sum (fun r ↦ #(Solomon.family r)) (fun _ ↦ 𝔠) hfam
        _ = #SolomonInterval * 𝔠 := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = 𝔠 := by
          rw [Cardinal.mk_Ioo_real zero_lt_one,
            Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    have hSol : #SolomonScattered ≤ 𝔠 := by
      let f : SolomonScattered → Option (SolomonInterval ⊕ Solomon.Middle)
        | .apex => Option.none
        | .isolated x => Option.some (Sum.inl x)
        | .middle a => Option.some (Sum.inr a)
      have hinj : Injective f := by
        rintro (x₁ | a₁ | ⟨⟩) (x₂ | a₂ | ⟨⟩) h <;> dsimp [f] at h
        · exact congrArg isolated (Sum.inl.inj (Option.some.inj h))
        · cases h
        · cases h
        · cases h
        · exact congrArg middle (Sum.inr.inj (Option.some.inj h))
        · cases h
        · cases h
        · cases h
        · rfl
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_option, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mk_Ioo_real zero_lt_one]
      have h1 : 𝔠 + #Solomon.Middle ≤ 𝔠 :=
        (add_le_add le_rfl hMiddle).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
      exact (add_le_add h1
        (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)).trans_eq
        (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
    have hOnePt : #(OnePoint ℕ) = ℵ₀ := by
      change #(Option ℕ) = ℵ₀
      rw [Cardinal.mk_option, Cardinal.mk_nat]
      exact Cardinal.add_eq_left le_rfl Cardinal.one_lt_aleph0.le
    calc #SolomonVariant.Space ≤ #(SolomonScattered × OnePoint ℕ) := Cardinal.mk_subtype_le _
      _ = #SolomonScattered * #(OnePoint ℕ) := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hSol (hOnePt.le.trans Cardinal.aleph0_lt_continuum.le)
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  · rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective
      (f := fun x : SolomonInterval ↦ IsolatedLevels.sample SolomonVariant.reservoir (isolated x) 0)
      (fun a b h ↦ by
        have h1 := congrArg (IsolatedLevels.proj SolomonVariant.reservoir) h
        simp only [IsolatedLevels.proj_sample] at h1
        exact isolated.inj h1)

theorem not_ccc :
    ¬(∀ S : Set (Set SolomonVariant.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let pt (x : SolomonInterval) : SolomonVariant.Space :=
    ⟨(isolated x, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
  have hopen : ∀ x : SolomonInterval, IsOpen ({pt x} : Set SolomonVariant.Space) := fun x ↦ by
    have hU : IsOpen (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
      (isOpen_singleton_isolated x).prod
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {pt x} := by
      ext z
      simp only [mem_preimage, mem_prod, mem_singleton_iff]
      constructor
      · rintro ⟨h1, h2⟩; exact Subtype.ext (Prod.ext h1 h2)
      · rintro rfl; exact ⟨rfl, rfl⟩
    rw [← hpre]
    exact hU.preimage continuous_subtypeVal
  let S : Set (Set SolomonVariant.Space) := range fun x : SolomonInterval ↦ ({pt x} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨x, rfl⟩; exact ⟨hopen x, singleton_nonempty _⟩) (by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt x₁ = pt x₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hx : x₁ = x₂ := isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) h12)
    exact hne (hx ▸ rfl))
  have : Countable S := hSc.to_subtype
  have hIc : Countable SolomonInterval := Function.Injective.countable
    (f := fun x : SolomonInterval ↦ (⟨{pt x}, ⟨x, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      exact isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) h1))
  exact Cardinal.aleph0_lt_continuum.not_ge
    ((Cardinal.mk_Ioo_real zero_lt_one) ▸ Cardinal.mk_le_aleph0)

theorem not_normalSpace : ¬NormalSpace SolomonVariant.Space := by
  intro h
  let _ := h
  let F₁ : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres (range ((↑) : ℚ → ℝ))
  let F₂ : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres {x | Irrational x}
  have hF₁ : IsClosed F₁ :=
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hF₂ : IsClosed F₂ :=
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hdis : Disjoint F₁ F₂ := by
    rw [Set.disjoint_left]
    rintro z ⟨a, ha, hza⟩ ⟨b, hb, hzb⟩
    have hab : b = a := middle.inj (hzb.trans hza.symm)
    subst hab
    exact hb.2 ha.2
  obtain ⟨U, V, hUo, hVo, hF₁U, hF₂V, hUV⟩ := normal_separation hF₁ hF₂ hdis
  let U' := IsolatedLevels.trace SolomonVariant.reservoir U
  let V' := IsolatedLevels.trace SolomonVariant.reservoir V
  have hU'o : IsOpen U' :=
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) hUo
  have hV'o : IsOpen V' :=
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) hVo
  have hRU : Solomon.fibres (range ((↑) : ℚ → ℝ)) ⊆ U' := by
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir (Solomon.fibres _)]
    exact IsolatedLevels.trace_mono _ hF₁U
  have hIV : Solomon.fibres {x | Irrational x} ⊆ V' := by
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir (Solomon.fibres _)]
    exact IsolatedLevels.trace_mono _ hF₂V
  have hUd := Solomon.dense_window_preimage_interior Rat.denseRange_cast hU'o hRU
  have hVd := Solomon.dense_window_preimage_interior dense_irrational hV'o hIV
  obtain ⟨x, hxU, hxV⟩ := (hUd.inter_of_isOpen_left hVd isOpen_interior).nonempty
  have hmemU' : Solomon.windowIsolated x ∈ U' :=
    (interior_subset (s := Solomon.windowIsolated ⁻¹' U') hxU)
  have hmemV' : Solomon.windowIsolated x ∈ V' :=
    (interior_subset (s := Solomon.windowIsolated ⁻¹' V') hxV)
  obtain ⟨n, hnU, hnV⟩ :=
    (Ultrafilter.nonempty_of_mem (Filter.inter_mem hmemU' hmemV'))
  exact hUV.le_bot ⟨hnU, hnV⟩

theorem not_limitPointCompact :
    ¬(∀ s : Set SolomonVariant.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let pts (k : ℕ) : SolomonInterval := ⟨1 / ((k : ℝ) + 2), by positivity, by
    rw [div_lt_one (by positivity)]; linarith⟩
  let s : Set SolomonVariant.Space :=
    range fun k : ℕ ↦ (⟨(isolated (pts k), (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩ :
      SolomonVariant.Space)
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have h1 := isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) hab)
    have hval := congrArg Subtype.val h1
    dsimp only [pts] at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval; linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨z, hz⟩ := h s hsinf
  -- Level `0` is clopen and discrete, so `z` can't be on level `≠ 0` and can't be an accPt on `0`!
  by_cases h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ)
  · have hU : IsOpen (({z.val.1} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) := by
      have hres : z.val.1 ∈ SolomonVariant.reservoir := by
        by_contra hnot
        have hinf := z.property.2 hnot
        exact OnePoint.coe_ne_infty 0 (h0.symm.trans hinf)
      exact (SolomonVariant.isOpen_singleton_of_mem hres).prod
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    let W : Set SolomonVariant.Space :=
      Subtype.val ⁻¹' (({z.val.1} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)))
    have hWo : IsOpen W := hU.preimage continuous_subtypeVal
    obtain ⟨y, ⟨⟨hy1, hy2⟩, _⟩, hyne⟩ :=
      accPt_iff_nhds.1 hz W (hWo.mem_nhds ⟨rfl, h0⟩)
    exact hyne (Subtype.ext (Prod.ext hy1 (hy2.trans h0.symm)))
  · let W : Set SolomonVariant.Space :=
      IsolatedLevels.level SolomonVariant.reservoir ⁻¹' ({((0 : ℕ) : OnePoint ℕ)}ᶜ)
    have hWo : IsOpen W :=
      isClosed_singleton.isOpen_compl.preimage (IsolatedLevels.continuous_level _)
    obtain ⟨y, ⟨hyW, ⟨k, rfl⟩⟩, _⟩ := accPt_iff_nhds.1 hz W (hWo.mem_nhds h0)
    exact hyW rfl

theorem not_pseudocompactSpace : ¬PseudocompactSpace SolomonVariant.Space := by
  classical
  intro h
  -- `level⁻¹({0})` is clopen and discrete, so send `(isolated x, 0) ↦ 1 / x` and `0` elsewhere!
  let fFun : SolomonVariant.Space → ℝ := fun z ↦
    if IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ) then
      1 / SolomonVariant.coord z
    else 0
  have hf_cont : Continuous fFun := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ)
    · have hres : z.val.1 ∈ SolomonVariant.reservoir := by
        by_contra hnot
        exact OnePoint.coe_ne_infty 0 (h0.symm.trans (z.property.2 hnot))
      have hopen : IsOpen ({z} : Set SolomonVariant.Space) := by
        have hU : IsOpen (({z.val.1} : Set SolomonScattered) ×ˢ
            ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
          (SolomonVariant.isOpen_singleton_of_mem hres).prod
            ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
        have hpre : Subtype.val ⁻¹' (({z.val.1} : Set SolomonScattered) ×ˢ
            ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {z} := by
          ext w
          simp only [mem_preimage, mem_prod, mem_singleton_iff]
          exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 (h2.trans h0.symm)),
            by rintro rfl; exact ⟨rfl, h0⟩⟩
        rw [← hpre]
        exact hU.preimage continuous_subtypeVal
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo hUz
      exact mem_of_superset (hopen.mem_nhds rfl) (fun w hw ↦ (mem_singleton_iff.1 hw).symm ▸ hUz)
    · have hW : IsOpen (IsolatedLevels.level SolomonVariant.reservoir ⁻¹'
          ({((0 : ℕ) : OnePoint ℕ)}ᶜ)) :=
        isClosed_singleton.isOpen_compl.preimage (IsolatedLevels.continuous_level _)
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo hUz
      refine mem_of_superset (hW.mem_nhds h0) fun w hw ↦ ?_
      have hfw : fFun w = 0 := ite_eq_right_iff.2 fun hc ↦ (hw hc).elim
      have hfz : fFun z = 0 := ite_eq_right_iff.2 fun hc ↦ (h0 hc).elim
      rw [hfz] at hUz
      change fFun w ∈ U
      rw [hfw]
      exact hUz
  obtain ⟨⟨M, hM⟩, _⟩ := h.bddAbove_and_bddBelow_range ⟨fFun, hf_cont⟩
  obtain ⟨k, hk⟩ := exists_nat_gt M
  let x : SolomonInterval := ⟨1 / ((k : ℝ) + 2), by positivity, by
    rw [div_lt_one (by positivity)]; linarith⟩
  let z : SolomonVariant.Space :=
    ⟨(isolated x, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
  have hfz : fFun z = (k : ℝ) + 2 := by
    have h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ) := rfl
    dsimp only [fFun]
    rw [ite_eq_left_iff.2 fun hc ↦ (hc h0).elim]
    change 1 / (1 / ((k : ℝ) + 2)) = (k : ℝ) + 2
    field_simp
  have hle : fFun z ≤ M := hM ⟨z, rfl⟩
  linarith

/-- Helper: `k ↦ (isolated (1 - 1 / (k + 2)), k)` is an injective sequence converging to `tip`. -/
private theorem exists_nontrivial_seq_tendsto_tip :
    ∃ u : ℕ → SolomonVariant.Space, Injective u ∧ Tendsto u atTop (𝓝 SolomonVariant.tip) := by
  let x (k : ℕ) : SolomonInterval := ⟨1 - 1 / ((k : ℝ) + 2), by
    have : 1 / ((k : ℝ) + 2) < 1 := by rw [div_lt_one (by positivity)]; linarith
    linarith, by
    have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
    linarith⟩
  let u (k : ℕ) : SolomonVariant.Space :=
    ⟨(isolated (x k), (k : ℕ)), by simp [SolomonVariant.reservoir]⟩
  refine ⟨u, fun a b hab ↦ ?_, ?_⟩
  · have h2 := congrArg (fun z : SolomonVariant.Space ↦ z.val.2) hab
    exact OnePoint.coe_injective h2
  · rw [tendsto_subtype_rng]
    have htip : SolomonVariant.tip.val = (apex (d := Solomon.system), (∞ : OnePoint ℕ)) := by
      have hnm : (apex (d := Solomon.system)) ∉ SolomonVariant.reservoir := by
        rintro ⟨_, h⟩; cases h
      simp only [SolomonVariant.tip, IsolatedLevels.sample, hnm, ↓reduceDIte]
    rw [htip, nhds_prod_eq, tendsto_prod_iff']
    refine ⟨?_, ?_⟩
    · rw [tendsto_atTop_nhds]
      intro U haU hUo
      obtain ⟨t, ht1, htsub⟩ := hUo.2 haU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show (0 : ℝ) < 1 - t by linarith)
      refine ⟨N, fun k hk ↦ htsub _ ?_⟩
      change t < 1 - 1 / ((k : ℝ) + 2)
      have hle : (N : ℝ) + 1 ≤ (k : ℝ) + 2 := by
        have : (N : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 hk
        linarith
      have h1 : 1 / ((k : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
    · rw [tendsto_atTop_nhds]
      intro U hinfU hUo
      have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
        ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2.finite_of_discrete
      refine ⟨hfin.toFinset.sup id + 1, fun k hk ↦ ?_⟩
      by_contra hnot
      have hle : k ≤ hfin.toFinset.sup id := Finset.le_sup (f := id) (hfin.mem_toFinset.2 hnot)
      omega

theorem not_anticompactSpace : ¬AnticompactSpace SolomonVariant.Space := by
  intro h
  obtain ⟨u, hu_inj, hu_tend⟩ := exists_nontrivial_seq_tendsto_tip
  have hKc : IsCompact (insert SolomonVariant.tip (range u)) :=
    hu_tend.isCompact_insert_range
  exact (Set.infinite_range_of_injective hu_inj)
    ((h.finite_of_isCompact _ hKc).subset (subset_insert _ _))

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SolomonVariant.Space := by
  intro h
  obtain ⟨u, hu_inj, hu_tend⟩ := exists_nontrivial_seq_tendsto_tip
  obtain ⟨N, hN⟩ :=
    Filter.eventually_atTop.1 (h.eventually_eq_of_tendsto u SolomonVariant.tip hu_tend)
  have hEq : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  have := hu_inj hEq
  omega

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SolomonVariant.Space := by
  intro h
  -- Use decreasing closed sets `F n = proj⁻¹(Solomon.fibres (Solomon.rationalLevels n))`.
  let F (n : ℕ) : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres (Solomon.rationalLevels n)
  have hFcl : ∀ n, IsClosed (F n) := fun n ↦
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hFanti : Antitone F := fun m n hmn ↦
    preimage_mono (Solomon.antitone_rationalFibres hmn)
  have hFinter : ⋂ n, F n = ∅ := by
    rw [← preimage_iInter, Solomon.iInter_rationalFibres, preimage_empty]
  -- `{ (F n)ᶜ | n : ℕ }` is a countable open cover; take a locally finite open refinement `W`.
  let U : Set (Set SolomonVariant.Space) := range fun n : ℕ ↦ (F n)ᶜ
  have hUc : U.Countable := countable_range _
  have hUo : ∀ u ∈ U, IsOpen u := by rintro _ ⟨n, rfl⟩; exact (hFcl n).isOpen_compl
  have hUcov : ⋃₀ U = Set.univ := by
    rw [sUnion_range, ← compl_iInter, hFinter, compl_empty]
  obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := h.locallyFinite_refinement U hUc hUo hUcov
  have hidx_ex : ∀ w : W, ∃ n : ℕ, (w : Set SolomonVariant.Space) ⊆ (F n)ᶜ := fun w ↦ by
    obtain ⟨u, ⟨n, rfl⟩, hsub⟩ := hWref w.val w.property
    exact ⟨n, hsub⟩
  choose idx hidx using hidx_ex
  let G (n : ℕ) : Set SolomonVariant.Space := ⋃ (w : W) (_ : n < idx w), (w : Set _)
  have hGo : ∀ n, IsOpen (G n) := fun n ↦
    isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ hWo w.val w.property
  have hFG : ∀ n, F n ⊆ G n := fun n z hz ↦ by
    obtain ⟨w, hwW, hzw⟩ := mem_sUnion.1 (hWcov.symm ▸ mem_univ z)
    have hgt : n < idx ⟨w, hwW⟩ := by
      by_contra hle
      exact hidx ⟨w, hwW⟩ hzw (hFanti (not_lt.1 hle) hz)
    exact mem_iUnion₂.2 ⟨⟨w, hwW⟩, hgt, hzw⟩
  have hGinter : ⋂ n, closure (G n) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    intro z hz
    obtain ⟨O, hO_nhds, hOfin⟩ := hWlf z
    obtain ⟨V, hVO, hVo, hzV⟩ := mem_nhds_iff.1 hO_nhds
    let N := hOfin.toFinset.sup idx + 1
    have hzcl : z ∈ closure (G N) := mem_iInter.1 hz N
    obtain ⟨y, hyV, hyG⟩ := mem_closure_iff.1 hzcl V hVo hzV
    obtain ⟨w, hwN, hyw⟩ := mem_iUnion₂.1 hyG
    have hw_mem : w ∈ hOfin.toFinset := hOfin.mem_toFinset.2 ⟨y, hyw, hVO hyV⟩
    have hle : idx w ≤ hOfin.toFinset.sup idx := Finset.le_sup (f := idx) hw_mem
    dsimp only [N] at hwN
    omega
  -- Now trace `G n` down to `SolomonScattered`: `T n = trace (G n)` is open containing
  -- `Solomon.fibres (Solomon.rationalLevels n)`, so `interior (windowIsolated ⁻¹' T n)` is dense
  -- open in `Solomon.Window`!
  let T (n : ℕ) : Set SolomonScattered := IsolatedLevels.trace SolomonVariant.reservoir (G n)
  have hTo : ∀ n, IsOpen (T n) := fun n ↦
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) (hGo n)
  have hdense : ∀ n, Dense (interior (Solomon.windowIsolated ⁻¹' T n)) := fun n ↦ by
    refine Solomon.dense_window_preimage_interior (Solomon.dense_rationalLevels n) (hTo n) ?_
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir
      (Solomon.fibres (Solomon.rationalLevels n))]
    exact IsolatedLevels.trace_mono _ (hFG n)
  have : BaireSpace Solomon.Window := isOpen_Ioo.baireSpace
  obtain ⟨x₀, hx₀⟩ :=
    (dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hdense).nonempty
  -- Pick any middle point `a ∈ family (windowPoint x₀)`: `(middle ⟨windowPoint x₀, a⟩, ∞)` lies
  -- in `closure (G n)` for every `n`, contradicting `hGinter`!
  have hex_left : ∃ s, Solomon.LeftSequence (Solomon.windowPoint x₀) s := by
    obtain ⟨s, hs, _⟩ := Solomon.exists_leftSequence_subset (r := Solomon.windowPoint x₀)
      (B := Set.univ) (fun a ha ↦ ⟨(a + (Solomon.windowPoint x₀ : ℝ)) / 2, trivial,
        by linarith, by linarith⟩)
    exact ⟨s, hs⟩
  obtain ⟨s₀, hs₀⟩ := hex_left
  obtain ⟨t₀, ht₀fam, _⟩ := Solomon.family_meets hs₀
  let m₀ : Solomon.Middle := ⟨Solomon.windowPoint x₀, ⟨t₀, ht₀fam⟩⟩
  let z₀ : SolomonVariant.Space :=
    IsolatedLevels.sample SolomonVariant.reservoir (middle m₀) 0
  have hz₀_cl : ∀ n, z₀ ∈ closure (G n) := fun n ↦ by
    rw [mem_closure_iff]
    intro U hUo hz₀U
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.1 hUo
    have hz₀W : ((middle m₀ : SolomonScattered), (∞ : OnePoint ℕ)) ∈ W := by
      have hnm : (middle (d := Solomon.system) m₀) ∉ SolomonVariant.reservoir := by
        rintro ⟨_, h⟩; cases h
      have hval : z₀.val = (middle m₀, ∞) := by simp only [IsolatedLevels.sample, hnm, ↓reduceDIte,
          z₀]
      rw [← hWU] at hz₀U
      exact hval ▸ hz₀U
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hmU₁, hinfU₂, hprod⟩ := isOpen_prod_iff.1 hWo _ _ hz₀W
    -- `x₀ ∈ interior (windowIsolated ⁻¹' T n)` gives an open interval around `x₀` in `T n`.
    have hx₀n : x₀ ∈ interior (Solomon.windowIsolated ⁻¹' T n) := mem_iInter.1 hx₀ n
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 isOpen_interior x₀ hx₀n
    -- `t₀` is a `LeftSequence (windowPoint x₀)`, so it has infinitely many elements in
    -- `(x₀ - ε, x₀) ∩ Window`, hence one NOT in the finite set `support m₀ \ (isolated ⁻¹' U₁)`!
    obtain ⟨u, hu_mono, hu_mem, hu_tend, hu_range⟩ := Solomon.family_leftSequence ht₀fam
    have hfin_bad : ({y ∈ Solomon.system.support m₀ | isolated y ∉ U₁}).Finite := hU₁o.1 m₀ hmU₁
    have hwin_open : IsOpen (Ioo ((x₀ : ℝ) - ε) (x₀ : ℝ) ∩ Ioo (1 / 4 : ℝ) (1 / 2)) :=
      isOpen_Ioo.inter isOpen_Ioo
    have hev : ∀ᶠ k in atTop, u k ∈ Ioo ((x₀ : ℝ) - ε) (x₀ : ℝ) ∩ Ioo (1 / 4 : ℝ) (1 / 2) := by
      have h1 : ∀ᶠ k in atTop, (x₀ : ℝ) - ε < u k :=
        hu_tend (Ioi_mem_nhds (show (x₀ : ℝ) - ε < (Solomon.windowPoint x₀ : ℝ) by
          change (x₀ : ℝ) - ε < (x₀ : ℝ); linarith))
      have h2 : ∀ᶠ k in atTop, u k ∈ Ioo (1 / 4 : ℝ) (1 / 2) :=
        hu_tend (isOpen_Ioo.mem_nhds x₀.property)
      filter_upwards [h1, h2] with k hk1 hk2
      exact ⟨⟨hk1, (hu_mem k).2⟩, hk2⟩
    obtain ⟨K₁, hK₁⟩ := Filter.eventually_atTop.1 hev
    have hinf_good : ({k : ℕ | K₁ ≤ k}).Infinite := Set.Ici_infinite K₁
    have hfin_u : (u ⁻¹' ((fun y : SolomonInterval ↦ (y : ℝ)) ''
        {y ∈ Solomon.system.support m₀ | isolated y ∉ U₁})).Finite :=
      (hfin_bad.image _).preimage hu_mono.injective.injOn
    obtain ⟨k, hkK₁, hk_not⟩ := (hinf_good.sdiff hfin_u).nonempty
    obtain ⟨⟨hk_lo, hk_hi⟩, hk_win⟩ := hK₁ k hkK₁
    let xk : Solomon.Window := ⟨u k, hk_win⟩
    have hxk_in : xk ∈ interior (Solomon.windowIsolated ⁻¹' T n) := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      exact ⟨by dsimp [xk]; linarith, by dsimp [xk]; linarith⟩)
    have hxk_T : Solomon.windowIsolated xk ∈ T n :=
      interior_subset (s := Solomon.windowIsolated ⁻¹' T n) hxk_in
    have hxk_U₁ : isolated (Solomon.windowPoint xk) ∈ U₁ := by
      by_contra hnot
      apply hk_not
      refine ⟨Solomon.windowPoint xk, ⟨?_, hnot⟩, rfl⟩
      exact Or.inl (by change u k ∈ t₀; rw [← hu_range]; exact ⟨k, rfl⟩)
    have hU₂_cofin : {j : ℕ | (j : OnePoint ℕ) ∈ U₂} ∈ Ultrafilter.of (cofinite : Filter ℕ) := by
      have hvlim : Tendsto ((↑) : ℕ → OnePoint ℕ) cofinite (𝓝 ∞) := by
        simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
          (OnePoint.tendsto_coe_infty (X := ℕ))
      exact (Ultrafilter.of_le (cofinite : Filter ℕ)) (hvlim (hU₂o.mem_nhds hinfU₂))
    obtain ⟨j, hjG, hjU₂⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hxk_T hU₂_cofin)
    have hsample_eq : IsolatedLevels.sample SolomonVariant.reservoir
        (Solomon.windowIsolated xk) j =
        ⟨(isolated (Solomon.windowPoint xk), (j : ℕ)), by simp [SolomonVariant.reservoir]⟩ := by
      have hmem : Solomon.windowIsolated xk ∈ SolomonVariant.reservoir := ⟨_, rfl⟩
      simp only [IsolatedLevels.sample, hmem, ↓reduceDIte]
      rfl
    refine ⟨IsolatedLevels.sample SolomonVariant.reservoir (Solomon.windowIsolated xk) j, ?_, hjG⟩
    rw [← hWU, hsample_eq]
    exact hprod ⟨hxk_U₁, hjU₂⟩
  exact (eq_empty_iff_forall_notMem.1 hGinter z₀) (mem_iInter.2 hz₀_cl)

/-- Helper: given a sequence of `Solomon.family (1/2)` sets, construct a rational left sequence
converging to `1/2` that is eventually disjoint from each `f k`. -/
private theorem exists_rat_leftSequence_avoiding
    (r : SolomonInterval) (hr : (r : ℝ) = 1 / 2)
    (f : ℕ → Set ℝ) (hf_fam : ∀ k, ∃ s : Solomon.family r, f k = s.val) :
    ∃ q : ℕ → ℚ,
      (∀ n : ℕ, (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q n : ℝ) ∧
        (q n : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)) ∧
      (∀ n k, k ≤ n → (q n : ℝ) ∉ f k) ∧
      Solomon.LeftSequence r (range fun n : ℕ ↦ (q n : ℝ)) := by
  classical
  have hex_q : ∀ n : ℕ, ∃ q : ℚ,
      (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q : ℝ) ∧
      (q : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4) ∧
      ∀ k ≤ n, (q : ℝ) ∉ f k := by
    intro n
    have hfin : (⋃ k ∈ Finset.range (n + 1),
        {x ∈ f k | x < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)}).Finite := by
      refine (Finset.range (n + 1)).finite_toSet.biUnion fun k _ ↦ ?_
      obtain ⟨s, hs⟩ := hf_fam k
      rw [hs]
      obtain ⟨u, _, _, hu_tend, hu_range⟩ := Solomon.family_leftSequence s.property
      have hev : ∀ᶠ m in atTop, (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4) < u m :=
        hu_tend (Ioi_mem_nhds (by
          rw [hr]
          have : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
          linarith))
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.1 hev
      refine ((Finset.range M).image u).finite_toSet.subset fun x ⟨hx1, hx2⟩ ↦ ?_
      rw [← hu_range] at hx1
      obtain ⟨m, rfl⟩ := hx1
      refine Finset.mem_coe.2 (Finset.mem_image.2 ⟨m, Finset.mem_range.2 ?_, rfl⟩)
      by_contra hge
      exact (hM m (not_lt.1 hge)).not_ge hx2.le
    have hinf_rat : ({q : ℚ | (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q : ℝ) ∧
        (q : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)}).Infinite := by
      let a : ℝ := (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3)
      let b : ℝ := (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)
      have hab : a < b := by
        dsimp only [a, b]
        have h1 : 1 / ((n : ℝ) + 4) < 1 / ((n : ℝ) + 3) :=
          one_div_lt_one_div_of_lt (by positivity) (by linarith)
        linarith
      intro hfin_r
      have hfin_r' : (((↑) : ℚ → ℝ) '' {q : ℚ | a < (q : ℝ) ∧ (q : ℝ) < b}).Finite :=
        hfin_r.image _
      by_cases hne : (((↑) : ℚ → ℝ) '' {q : ℚ | a < (q : ℝ) ∧ (q : ℝ) < b}).Nonempty
      · let c := hfin_r'.toFinset.max' (by simpa using hne)
        have hcb : c < b := by
          obtain ⟨q, hq, hqc⟩ := hfin_r'.mem_toFinset.1 (Finset.max'_mem _ _)
          dsimp only [c]
          rw [← hqc]
          exact hq.2
        obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hcb
        have hq'a : a < (q' : ℝ) := by
          obtain ⟨q₀, hq₀, hq₀c⟩ := hfin_r'.mem_toFinset.1 (Finset.max'_mem _ _)
          exact hq₀.1.trans (hq₀c.symm ▸ hq'1)
        have hle : (q' : ℝ) ≤ c :=
          Finset.le_max' _ _ (hfin_r'.mem_toFinset.2 ⟨q', ⟨hq'a, hq'2⟩, rfl⟩)
        linarith
      · obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hab
        exact hne ⟨q', q', ⟨hq'1, hq'2⟩, rfl⟩
    have hfin_q : (((↑) : ℚ → ℝ) ⁻¹' (⋃ k ∈ Finset.range (n + 1),
        {x ∈ f k | x < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)})).Finite :=
      hfin.preimage Rat.cast_injective.injOn
    obtain ⟨q, ⟨hq1, hq2⟩, hqnot⟩ := (hinf_rat.sdiff hfin_q).nonempty
    refine ⟨q, hq1, hq2, fun k hkn hqfk ↦ hqnot (mem_iUnion₂.2
      ⟨k, Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le hkn)), hqfk, hq2⟩)⟩
  choose q hq1 hq2 hqnot using hex_q
  refine ⟨q, fun n ↦ ⟨hq1 n, hq2 n⟩, hqnot, ?_⟩
  refine ⟨fun n ↦ (q n : ℝ), strictMono_nat_of_lt_succ fun n ↦ ?_, fun n ↦ ?_, ?_, rfl⟩
  · have h1 := hq2 n
    have h2 := hq1 (n + 1)
    have hcast : ((n + 1 : ℕ) : ℝ) + 3 = (n : ℝ) + 4 := by push_cast; ring
    rw [hcast] at h2
    linarith
  · have h1 := hq1 n
    have h2 := hq2 n
    have hmin : (r : ℝ) - min (r : ℝ) (1 - (r : ℝ)) = 0 := by rw [hr]; norm_num
    rw [hmin]
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) := by
      have : 1 / ((n : ℝ) + 3) ≤ 1 / 3 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have hpos2 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
    exact ⟨by linarith, by rw [hr]; linarith⟩
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ ?_⟩
    rw [Real.dist_eq, abs_lt]
    have h1 := hq1 n
    have h2 := hq2 n
    have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 3 := by
      have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn; linarith
    have h3 : 1 / ((n : ℝ) + 3) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) hle
    have h4 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
    rw [hr]
    exact ⟨by linarith, by linarith⟩

theorem not_metacompactSpace : ¬MetacompactSpace SolomonVariant.Space := by
  intro h
  classical
  -- Open cover: `U_a = proj⁻¹(basic a ∅)` for `a : Middle`, `U_apex = coord⁻¹(3/4, ∞)`,
  -- and open singletons `{z}` for isolated points.
  let cov : Solomon.Middle ⊕ Unit ⊕ (SolomonInterval × ℕ) → Set SolomonVariant.Space
    | Sum.inl a => IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' basic (d := Solomon.system) a ∅
    | Sum.inr (Sum.inl ()) => SolomonVariant.coord ⁻¹' Ioi (3 / 4 : ℝ)
    | Sum.inr (Sum.inr (x, n)) =>
        {⟨(isolated x, (n : ℕ)), by simp [SolomonVariant.reservoir]⟩}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    rcases i with a | ⟨⟩ | ⟨x, n⟩
    · exact (isOpen_basic (d := Solomon.system) a ∅).preimage (IsolatedLevels.continuous_proj _)
    · exact isOpen_Ioi.preimage SolomonVariant.continuous_coord
    · have hU : IsOpen (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
          ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
        (isOpen_singleton_isolated x).prod
          ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
      have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
          ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) =
          ({⟨(isolated x, (n : ℕ)), by simp [SolomonVariant.reservoir]⟩} :
            Set SolomonVariant.Space) := by
        ext z
        simp only [mem_preimage, mem_prod, mem_singleton_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun hz ↦ hz ▸ ⟨rfl, rfl⟩⟩
      dsimp only [cov]
      rw [← hpre]
      exact hU.preimage continuous_subtypeVal
  have hcov : (⋃ i, cov i) = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z with ⟨⟨x, l⟩, hl⟩
    cases x with
    | isolated y =>
      have hne : l ≠ ∞ := fun hinf ↦ hl.1 hinf ⟨y, rfl⟩
      induction l using OnePoint.rec with
      | infty => exact (hne rfl).elim
      | coe n => exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (y, n)), rfl⟩
    | middle a => exact mem_iUnion.2 ⟨Sum.inl a, mem_basic a ∅⟩
    | apex =>
      refine mem_iUnion.2 ⟨Sum.inr (Sum.inl ()), ?_⟩
      change (3 / 4 : ℝ) < height (apex (d := Solomon.system))
      simp [height]; norm_num
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range cov)
    (by rintro _ ⟨i, rfl⟩; exact hco i) (by rw [sUnion_range, hcov])
  -- Fix level `r = 1/2`.
  let r : SolomonInterval := ⟨1 / 2, by norm_num⟩
  have hpick : ∀ s : Solomon.family r, ∃ v : V,
      IsolatedLevels.sample SolomonVariant.reservoir
        (middle (d := Solomon.system) ⟨r, s⟩) 0 ∈ (v : Set _) := fun s ↦ by
    obtain ⟨v, hvV, hvmem⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ _)
    exact ⟨⟨v, hvV⟩, hvmem⟩
  choose iv hiv using hpick
  -- `iv s` must be contained in `cov (Sum.inl ⟨r, s⟩)`, so `iv` is injective!
  have hiv_sub : ∀ s : Solomon.family r, (iv s : Set _) ⊆ cov (Sum.inl ⟨r, s⟩) := fun s ↦ by
    obtain ⟨_, ⟨idx, rfl⟩, hsub⟩ := hVref (iv s).val (iv s).property
    have hmem := hsub (hiv s)
    have hnm : (middle (d := Solomon.system) ⟨r, s⟩) ∉ SolomonVariant.reservoir := by
      rintro ⟨_, h⟩; cases h
    rcases idx with a | ⟨⟩ | ⟨x, n⟩
    · have h1 : middle (d := Solomon.system) ⟨r, s⟩ ∈ basic a ∅ := by
        simpa only [mem_preimage, IsolatedLevels.proj_sample, cov] using hmem
      rcases h1 with h1 | ⟨_, _, h1⟩
      · have hEq : (⟨r, s⟩ : Solomon.Middle) = a := middle.inj h1
        exact hEq ▸ hsub
      · cases h1
    · have h1 : (3 / 4 : ℝ) < (r : ℝ) := by
        change (3 / 4 : ℝ) < height (IsolatedLevels.proj SolomonVariant.reservoir
          (IsolatedLevels.sample SolomonVariant.reservoir
            (middle (d := Solomon.system) ⟨r, s⟩) 0)) at hmem
        rw [IsolatedLevels.proj_sample] at hmem
        exact hmem
      dsimp [r] at h1; norm_num at h1
    · have h1 := congrArg (fun z : SolomonVariant.Space ↦ z.val.1) (mem_singleton_iff.1 hmem)
      simp only [IsolatedLevels.sample, hnm, ↓reduceDIte] at h1
      cases h1
  have hiv_inj : Injective iv := fun s₁ s₂ hEq ↦ by
    have hmem : IsolatedLevels.sample SolomonVariant.reservoir
        (middle (d := Solomon.system) ⟨r, s₁⟩) 0 ∈ cov (Sum.inl ⟨r, s₂⟩) :=
      hiv_sub s₂ (hEq ▸ hiv s₁)
    have h1 : middle (d := Solomon.system) ⟨r, s₁⟩ ∈ basic (d := Solomon.system) ⟨r, s₂⟩ ∅ := by
      simpa only [mem_preimage, IsolatedLevels.proj_sample, cov] using hmem
    rcases h1 with h1 | ⟨_, _, h1⟩
    · have h2 := middle.inj h1
      exact (Sigma.mk.inj_iff.1 h2).2 |> eq_of_heq
    · cases h1
  -- For each `q ∈ ℚ ∩ (0, 1/2)` and `n : ℕ`, only finitely many `s` have `(q, n) ∈ iv s`.
  let Q : Set ℚ := {q : ℚ | (0 : ℝ) < (q : ℝ) ∧ (q : ℝ) < 1 / 2}
  let qPt (q : Q) (n : ℕ) : SolomonVariant.Space :=
    ⟨(isolated ⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩, (n : ℕ)),
      by simp [SolomonVariant.reservoir]⟩
  let hit (q : Q) (n : ℕ) : Set (Solomon.family r) := {s | qPt q n ∈ (iv s : Set _)}
  have hhit_fin : ∀ q n, (hit q n).Finite := fun q n ↦
    (hVpf (qPt q n)).preimage hiv_inj.injOn
  let AQ : Set (Solomon.family r) := ⋃ p : Q × ℕ, hit p.1 p.2
  have hAQ_c : AQ.Countable := countable_iUnion fun p ↦ (hhit_fin p.1 p.2).countable
  -- Every `s : family r` whose `s.val` meets `Q` infinitely often lies in `AQ`!
  have hmem_AQ : ∀ s : Solomon.family r,
      ({q : Q | (q.val : ℝ) ∈ s.val}).Infinite → s ∈ AQ := by
    intro s hinf
    obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.1 (hVo (iv s).val (iv s).property)
    have hnm : (middle (d := Solomon.system) ⟨r, s⟩) ∉ SolomonVariant.reservoir := by
      rintro ⟨_, h⟩; cases h
    have hsW : ((middle (d := Solomon.system) ⟨r, s⟩ : SolomonScattered),
        (∞ : OnePoint ℕ)) ∈ W := by
      have hval : (IsolatedLevels.sample SolomonVariant.reservoir
          (middle (d := Solomon.system) ⟨r, s⟩) 0).val =
          (middle (d := Solomon.system) ⟨r, s⟩, ∞) := by
        simp only [IsolatedLevels.sample, hnm, ↓reduceDIte]
      have hmem := hiv s
      rw [← hWV] at hmem
      exact hval ▸ hmem
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hmU₁, hinfU₂, hprod⟩ := isOpen_prod_iff.1 hWo _ _ hsW
    have hfin_bad : ({x ∈ Solomon.system.support ⟨r, s⟩ | isolated x ∉ U₁}).Finite :=
      hU₁o.1 ⟨r, s⟩ hmU₁
    have hfin_q : ({q : Q | ∃ x ∈ {x ∈ Solomon.system.support ⟨r, s⟩ | isolated x ∉ U₁},
        (x : ℝ) = (q.val : ℝ)}).Finite := by
      refine (hfin_bad.image (fun x : SolomonInterval ↦ (x : ℝ))).preimage
        (f := fun q : Q ↦ (q.val : ℝ)) (fun a _ b _ h ↦ Subtype.ext (Rat.cast_injective h))
        |>.subset fun q ⟨x, hx, hxq⟩ ↦ ⟨x, hx, hxq⟩
    obtain ⟨q, hqs, hqgood⟩ := (hinf.sdiff hfin_q).nonempty
    have hqU₁ : isolated ⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩ ∈ U₁ := by
      by_contra hnot
      exact hqgood ⟨⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩,
        ⟨Or.inl hqs, hnot⟩, rfl⟩
    have hU₂fin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U₂)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem hinfU₂).1 hU₂o).2.finite_of_discrete
    let n₀ := hU₂fin.toFinset.sup id + 1
    have hn₀ : (n₀ : OnePoint ℕ) ∈ U₂ := by
      by_contra hnot
      have hle : n₀ ≤ hU₂fin.toFinset.sup id :=
        Finset.le_sup (f := id) (hU₂fin.mem_toFinset.2 hnot)
      omega
    exact mem_iUnion.2 ⟨(q, n₀), by
      change qPt q n₀ ∈ (iv s : Set _)
      rw [← hWV]
      exact hprod ⟨hqU₁, hn₀⟩⟩
  -- Enumerate `AQ` (if nonempty) and pick rationals `q_n ∈ (1/2 - 1/(n+3), 1/2 - 1/(n+4))`
  -- avoiding the first `n` elements of `AQ`!
  have hex_enum : ∃ f : ℕ → Set ℝ, (∀ k, ∃ s : Solomon.family r, f k = s.val) ∧
      ∀ s ∈ AQ, ∃ k, f k = s.val := by
    by_cases hne : AQ.Nonempty
    · obtain ⟨g, hg⟩ := hAQ_c.exists_eq_range hne
      exact ⟨fun k ↦ (g k).val, fun k ↦ ⟨g k, rfl⟩, fun s hs ↦ by
        obtain ⟨k, hk⟩ := hg ▸ hs
        exact ⟨k, hk ▸ rfl⟩⟩
    · rw [not_nonempty_iff_eq_empty] at hne
      obtain ⟨s₀, hs₀, _⟩ := Solomon.exists_leftSequence_subset (r := r) (B := Set.univ)
        (fun a ha ↦ ⟨(a + (r : ℝ)) / 2, trivial, by dsimp [r] at ha ⊢; linarith,
          by dsimp [r] at ha ⊢; linarith⟩)
      obtain ⟨t₀, ht₀, _⟩ := Solomon.family_meets hs₀
      exact ⟨fun _ ↦ t₀, fun _ ↦ ⟨⟨t₀, ht₀⟩, rfl⟩, fun s hs ↦ (hne ▸ hs).elim⟩
  obtain ⟨f, hf_fam, hf_cov⟩ := hex_enum
  obtain ⟨q, hqb, hqnot, hLeft⟩ := exists_rat_leftSequence_avoiding r rfl f hf_fam
  obtain ⟨t, htfam, htinf⟩ := Solomon.family_meets hLeft
  have hsAQ : (⟨t, htfam⟩ : Solomon.family r) ∈ AQ := by
    refine hmem_AQ ⟨t, htfam⟩ ?_
    have hsub : ((fun q' : Q ↦ (q'.val : ℝ)) '' {q' : Q | (q'.val : ℝ) ∈ t}) ⊇
        t ∩ range fun n : ℕ ↦ (q n : ℝ) := by
      rintro x ⟨hxt, ⟨n, rfl⟩⟩
      have h1 := (hqb n).1
      have h2 := (hqb n).2
      have hpos : (0 : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) := by
        have : 1 / ((n : ℝ) + 3) ≤ 1 / 3 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith
      have hpos2 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
      exact ⟨⟨q n, by linarith, by linarith⟩, hxt, rfl⟩
    intro hfin
    exact htinf ((hfin.image _).subset hsub)
  obtain ⟨k₀, hk₀⟩ := hf_cov ⟨t, htfam⟩ hsAQ
  -- For all `n ≥ k₀`, `(q n : ℝ) ∉ f k₀ = t`, so `t ∩ range q` is finite!
  have hfin_inter : (t ∩ range fun n : ℕ ↦ (q n : ℝ)).Finite := by
    refine ((Finset.range k₀).image fun n ↦ (q n : ℝ)).finite_toSet.subset ?_
    rintro _ ⟨hxt, ⟨n, rfl⟩⟩
    refine Finset.mem_coe.2 (Finset.mem_image.2 ⟨n, Finset.mem_range.2 ?_, rfl⟩)
    by_contra hge
    exact hqnot n k₀ (not_lt.1 hge) (hk₀ ▸ hxt)
  exact htinf hfin_inter

end SolomonVariantClosures

namespace SolomonVariantDoubleClosures

open TopologyByExample.SolomonSystem.Space

theorem firstCountableTopology : FirstCountableTopology SolomonVariantDouble.Space := by
  have : FirstCountableTopology SolomonVariant.Space :=
    SolomonVariantClosures.firstCountableTopology
  exact (Topology.IsInducing.mk rfl :
    Topology.IsInducing (Subtype.val :
      SolomonVariantDouble.Space → SolomonVariant.Space × ℝ)).firstCountableTopology

theorem mk_eq_continuum : #SolomonVariantDouble.Space = 𝔠 := by
  refine le_antisymm ?_ ?_
  · calc #SolomonVariantDouble.Space
        ≤ #(SolomonVariant.Space × ℝ) := Cardinal.mk_subtype_le _
      _ = #SolomonVariant.Space * #ℝ := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ = 𝔠 := by
        rw [SolomonVariantClosures.mk_eq_continuum, Cardinal.mk_real,
          Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
  · rw [← SolomonVariantClosures.mk_eq_continuum]
    exact Cardinal.mk_le_of_injective
      (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement).injective

theorem not_ccc :
    ¬(∀ S : Set (Set SolomonVariantDouble.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  -- For `x ∈ (0, 1/2)`, `displacement (isolated x, 0) = 0`, so `lower (isolated x, 0)` is an
  -- open singleton in `SolomonVariantDouble.Space`!
  let pt (x : Ioo (0 : ℝ) (1 / 2)) : SolomonVariantDouble.Space :=
    DoubleGraph.lower SolomonVariantDouble.displacement
      ⟨(isolated ⟨x.val, x.property.1, x.property.2.trans (by norm_num)⟩, (0 : ℕ)),
        by simp [SolomonVariant.reservoir]⟩
  have hopen : ∀ x : Ioo (0 : ℝ) (1 / 2), IsOpen ({pt x} : Set SolomonVariantDouble.Space) := by
    intro x
    let xi : SolomonInterval := ⟨x.val, x.property.1, x.property.2.trans (by norm_num)⟩
    let z : SolomonVariant.Space :=
      ⟨(isolated xi, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
    have hzo : IsOpen ({z} : Set SolomonVariant.Space) := by
      have hU : IsOpen (({isolated (d := Solomon.system) xi} : Set SolomonScattered) ×ˢ
          ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
        (isOpen_singleton_isolated _).prod
          ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
      have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) xi} : Set SolomonScattered) ×ˢ
          ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {z} := by
        ext w
        simp only [mem_preimage, mem_prod, mem_singleton_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun hw ↦ hw ▸ ⟨rfl, rfl⟩⟩
      rw [← hpre]
      exact hU.preimage continuous_subtypeVal
    have hpre : DoubleGraph.proj SolomonVariantDouble.displacement ⁻¹' {z} = {pt x} := by
      ext w
      constructor
      · intro hw
        have h1 : w.val.1 = z := hw
        have hdisp : SolomonVariantDouble.displacement z = 0 := by
          change max (SolomonVariant.coord z - 1 / 2) 0 = 0
          have hc : SolomonVariant.coord z = x.val := rfl
          rw [hc]
          exact max_eq_right (by linarith [x.property.2])
        have h2 : w.val.2 = 0 := by
          rcases w.property with h | h
          · exact h
          · rwa [h1, hdisp] at h
        exact Subtype.ext (Prod.ext h1 h2)
      · rintro rfl; rfl
    rw [← hpre]
    exact hzo.preimage (DoubleGraph.continuous_proj _)
  let S : Set (Set SolomonVariantDouble.Space) :=
    range fun x : Ioo (0 : ℝ) (1 / 2) ↦ ({pt x} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨x, rfl⟩; exact ⟨hopen x, singleton_nonempty _⟩) (by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt x₁ = pt x₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hx : x₁ = x₂ := Subtype.ext (congrArg (fun p : SolomonInterval ↦ (p : ℝ)) (isolated.inj
      (congrArg (fun z : SolomonVariant.Space ↦ z.val.1)
        ((DoubleGraph.isClosedEmbedding_lower _).injective h12))))
    exact hne (hx ▸ rfl))
  have : Countable S := hSc.to_subtype
  have hIc : Countable (Ioo (0 : ℝ) (1 / 2)) := Function.Injective.countable
    (f := fun x : Ioo (0 : ℝ) (1 / 2) ↦ (⟨{pt x}, ⟨x, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      exact Subtype.ext (congrArg (fun p : SolomonInterval ↦ (p : ℝ)) (isolated.inj
        (congrArg (fun z : SolomonVariant.Space ↦ z.val.1)
          ((DoubleGraph.isClosedEmbedding_lower _).injective h1)))))
  exact Cardinal.aleph0_lt_continuum.not_ge
    ((Cardinal.mk_Ioo_real (show (0 : ℝ) < 1 / 2 by norm_num)) ▸ Cardinal.mk_le_aleph0)

theorem not_normalSpace : ¬NormalSpace SolomonVariantDouble.Space := by
  intro h
  have := h
  apply SolomonVariantClosures.not_normalSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun s t hs ht hdisj ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation
    (hemb.isClosedMap s hs) (hemb.isClosedMap t ht)
    (Set.disjoint_image_of_injective hemb.injective hdisj)
  exact ⟨DoubleGraph.lower _ ⁻¹' U, DoubleGraph.lower _ ⁻¹' V,
    hUo.preimage hemb.continuous, hVo.preimage hemb.continuous,
    image_subset_iff.1 hsU, image_subset_iff.1 htV, hUV.preimage _⟩

theorem not_limitPointCompact :
    ¬(∀ s : Set SolomonVariantDouble.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  apply SolomonVariantClosures.not_limitPointCompact
  intro s hs
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  obtain ⟨y, hy⟩ := h (DoubleGraph.lower _ '' s) (hs.image hemb.injective.injOn)
  have hy_range : y ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement) := by
    have hcl : y ∈ closure (DoubleGraph.lower _ '' s) := by
      rw [mem_closure_iff]
      intro U hUo hyU
      obtain ⟨z, ⟨hzU, hzs⟩, _⟩ := accPt_iff_nhds.1 hy U (hUo.mem_nhds hyU)
      exact ⟨z, hzU, hzs⟩
    exact (hemb.isClosed_range.closure_subset_iff.2 (image_subset_range _ _)) hcl
  obtain ⟨x, rfl⟩ := hy_range
  refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, hVo, hVW⟩ := hemb.isEmbedding.isInducing.isOpen_iff.1 hWo
  have hxV : DoubleGraph.lower SolomonVariantDouble.displacement x ∈ V := by
    rw [← hVW] at hxW; exact hxW
  obtain ⟨z, ⟨hzV, ⟨x', hx's, rfl⟩⟩, hzne⟩ := accPt_iff_nhds.1 hy V (hVo.mem_nhds hxV)
  exact ⟨x', ⟨hWU (by rw [← hVW]; exact hzV), hx's⟩, fun hEq ↦ hzne (hEq ▸ rfl)⟩

theorem not_pseudocompactSpace : ¬PseudocompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_pseudocompactSpace
  refine ⟨fun f ↦ ?_⟩
  have hbd := h.bddAbove_and_bddBelow_range
    (f.comp ⟨DoubleGraph.proj SolomonVariantDouble.displacement, DoubleGraph.continuous_proj _⟩)
  have heq : range (f.comp ⟨DoubleGraph.proj SolomonVariantDouble.displacement,
      DoubleGraph.continuous_proj _⟩) = range f := by
    ext r
    constructor
    · rintro ⟨z, rfl⟩; exact ⟨DoubleGraph.proj _ z, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨DoubleGraph.lower _ x, rfl⟩
  rwa [heq] at hbd

theorem not_anticompactSpace : ¬AnticompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_anticompactSpace
  refine ⟨fun K hKc ↦ ?_⟩
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  have hfin := h.finite_of_isCompact (DoubleGraph.lower _ '' K) (hKc.image hemb.continuous)
  exact hfin.of_finite_image hemb.injective.injOn

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_sequentiallyDiscreteSpace
  refine ⟨fun u x hut ↦ ?_⟩
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  have hev := h.eventually_eq_of_tendsto (DoubleGraph.lower _ ∘ u)
    (DoubleGraph.lower _ x) ((hemb.continuous.tendsto x).comp hut)
  exact hev.mono fun n hn ↦ hemb.injective hn

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_countablyParacompactSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  have hex : ∀ u : U, ∃ V : Set SolomonVariantDouble.Space, IsOpen V ∧
      DoubleGraph.lower SolomonVariantDouble.displacement ⁻¹' V = u.val :=
    fun u ↦ hemb.isEmbedding.isInducing.isOpen_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hex
  let W : Set (Set SolomonVariantDouble.Space) :=
    insert (range (DoubleGraph.lower SolomonVariantDouble.displacement))ᶜ (range V)
  have hWc : W.Countable := by
    have : Countable U := hUc.to_subtype
    exact (countable_range V).insert _
  have hWo : ∀ w ∈ W, IsOpen w := by
    rintro w (rfl | ⟨u, rfl⟩)
    · exact hemb.isClosed_range.isOpen_compl
    · exact hVo u
  have hWcov : ⋃₀ W = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement)
    · obtain ⟨x, rfl⟩ := hz
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x)
      exact mem_sUnion.2 ⟨V ⟨u, huU⟩, Or.inr ⟨⟨u, huU⟩, rfl⟩, by
        change x ∈ DoubleGraph.lower _ ⁻¹' V ⟨u, huU⟩
        rw [hVpre ⟨u, huU⟩]
        exact hxu⟩
    · exact mem_sUnion.2 ⟨_, Or.inl rfl, hz⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := h.locallyFinite_refinement W hWc hWo hWcov
  let R' : Set (Set SolomonVariant.Space) :=
    {t | ∃ r ∈ R, t = DoubleGraph.lower _ ⁻¹' r ∧ t.Nonempty}
  refine ⟨R', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl, -⟩; exact (hRo r hrR).preimage hemb.continuous
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨r, hrR, hxr⟩ := mem_sUnion.1 (hRcov.symm ▸ mem_univ (DoubleGraph.lower _ x))
    exact mem_sUnion.2 ⟨DoubleGraph.lower _ ⁻¹' r, ⟨r, hrR, rfl, ⟨x, hxr⟩⟩, hxr⟩
  · intro x
    obtain ⟨O, hOnhds, hOfin⟩ := hRlf (DoubleGraph.lower _ x)
    refine ⟨DoubleGraph.lower _ ⁻¹' O, hemb.continuous.continuousAt.preimage_mem_nhds hOnhds, ?_⟩
    let pick : R' → R := fun t ↦ ⟨Classical.choose t.property, (Classical.choose_spec t.property).1⟩
    have hpick_inj : Injective pick := fun a b hEq ↦ by
      have ha := (Classical.choose_spec a.property).2.1
      have hb := (Classical.choose_spec b.property).2.1
      have hr : Classical.choose a.property = Classical.choose b.property :=
        congrArg Subtype.val hEq
      exact Subtype.ext (ha.trans ((congrArg (DoubleGraph.lower _ ⁻¹' ·) hr).trans hb.symm))
    refine (hOfin.preimage hpick_inj.injOn).subset fun t ⟨y, hyt, hyO⟩ ↦ ?_
    have hspec := (Classical.choose_spec t.property).2.1
    refine ⟨DoubleGraph.lower _ y, ?_, hyO⟩
    change y ∈ t.val at hyt
    rw [hspec] at hyt
    exact hyt
  · rintro _ ⟨r, hrR, rfl, ⟨x, hxr⟩⟩
    obtain ⟨w, hwW, hrw⟩ := hRref r hrR
    rcases hwW with rfl | ⟨u, rfl⟩
    · exact (hrw hxr ⟨x, rfl⟩).elim
    · exact ⟨u.val, u.property, fun y hy ↦ by rw [← hVpre u]; exact hrw hy⟩

theorem not_metacompactSpace : ¬MetacompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_metacompactSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  have hex : ∀ u : U, ∃ V : Set SolomonVariantDouble.Space, IsOpen V ∧
      DoubleGraph.lower SolomonVariantDouble.displacement ⁻¹' V = u.val :=
    fun u ↦ hemb.isEmbedding.isInducing.isOpen_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hex
  let W : Set (Set SolomonVariantDouble.Space) :=
    insert (range (DoubleGraph.lower SolomonVariantDouble.displacement))ᶜ (range V)
  have hWo : ∀ w ∈ W, IsOpen w := by
    rintro w (rfl | ⟨u, rfl⟩)
    · exact hemb.isClosed_range.isOpen_compl
    · exact hVo u
  have hWcov : ⋃₀ W = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement)
    · obtain ⟨x, rfl⟩ := hz
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x)
      exact mem_sUnion.2 ⟨V ⟨u, huU⟩, Or.inr ⟨⟨u, huU⟩, rfl⟩, by
        change x ∈ DoubleGraph.lower _ ⁻¹' V ⟨u, huU⟩
        rw [hVpre ⟨u, huU⟩]
        exact hxu⟩
    · exact mem_sUnion.2 ⟨_, Or.inl rfl, hz⟩
  obtain ⟨R, hRo, hRcov, hRpf, hRref⟩ := h.pointFinite_refinement W hWo hWcov
  let R' : Set (Set SolomonVariant.Space) :=
    {t | ∃ r ∈ R, t = DoubleGraph.lower _ ⁻¹' r ∧ t.Nonempty}
  refine ⟨R', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl, -⟩; exact (hRo r hrR).preimage hemb.continuous
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨r, hrR, hxr⟩ := mem_sUnion.1 (hRcov.symm ▸ mem_univ (DoubleGraph.lower _ x))
    exact mem_sUnion.2 ⟨DoubleGraph.lower _ ⁻¹' r, ⟨r, hrR, rfl, ⟨x, hxr⟩⟩, hxr⟩
  · intro x
    let pick : R' → R := fun t ↦ ⟨Classical.choose t.property, (Classical.choose_spec t.property).1⟩
    have hpick_inj : Injective pick := fun a b hEq ↦ by
      have ha := (Classical.choose_spec a.property).2.1
      have hb := (Classical.choose_spec b.property).2.1
      have hr : Classical.choose a.property = Classical.choose b.property :=
        congrArg Subtype.val hEq
      exact Subtype.ext (ha.trans ((congrArg (DoubleGraph.lower _ ⁻¹' ·) hr).trans hb.symm))
    refine ((hRpf (DoubleGraph.lower _ x)).preimage hpick_inj.injOn).subset fun t hxt ↦ ?_
    have hspec := (Classical.choose_spec t.property).2.1
    change DoubleGraph.lower _ x ∈ (pick t).val
    change x ∈ t.val at hxt
    rw [hspec] at hxt
    exact hxt
  · rintro _ ⟨r, hrR, rfl, ⟨x, hxr⟩⟩
    obtain ⟨w, hwW, hrw⟩ := hRref r hrR
    rcases hwW with rfl | ⟨u, rfl⟩
    · exact (hrw hxr ⟨x, rfl⟩).elim
    · exact ⟨u.val, u.property, fun y hy ↦ by rw [← hVpre u]; exact hrw hy⟩

end SolomonVariantDoubleClosures

end TopologyByExample.MediumCluster5MainClosures
