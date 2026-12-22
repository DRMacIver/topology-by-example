/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Spaces.OpenNatSierpinskiCircle

/-!
# Shared helpers for medium cluster 5 main-property closures

General helper lemmas shared across `MediumCluster5MainClosuresPart01` and
`MediumCluster5MainClosuresPart02`.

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

/-! ## Section 1: Shared general helpers -/

/-- `unitInterval.symm` (`σ`) is injective. -/
theorem unitInterval_symm_injective : Injective (unitInterval.symm) := fun a b h ↦ by
  simpa only [unitInterval.symm_symm] using congrArg unitInterval.symm h

/-- Convex combination of two real numbers strictly less than `c` is strictly less than `c`. -/
theorem convex_lt {a b c t : ℝ} (ha : a < c) (hb : b < c) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (1 - t) * a + t * b < c := by
  by_cases h0 : t = 0
  · subst h0; linarith
  · have hpos : 0 < t := lt_of_le_of_ne ht0 (Ne.symm h0)
    nlinarith

/-- Convex combination of two reals strictly greater than `c` is strictly greater than `c`. -/
theorem convex_gt {a b c t : ℝ} (ha : c < a) (hb : c < b) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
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


namespace OpenNatAndRayHelpers

/-- If `K` is saturated and `x ⤳ y` with `y ∈ K`, then `x ∈ K`. -/
theorem isSaturated_mem_of_specializes {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsSaturated K) {x y : X} (hxy : x ⤳ y) (hy : y ∈ K) : x ∈ K := by
  rw [← hK, mem_saturation_iff]
  exact ⟨y, hy, specLE_iff_specializes.2 hxy⟩

/-- A two-point set `{x, y}` with `x ⤳ y` is preconnected. -/
theorem isPreconnected_pair_of_specializes {X : Type*} [TopologicalSpace X]
    {x y : X} (hxy : x ⤳ y) : IsPreconnected ({x, y} : Set X) := by
  intro U V hUo hVo hcov ⟨u, hu, huU⟩ ⟨v, hv, hvV⟩
  rcases hu with rfl | rfl
  · rcases hv with rfl | rfl
    · exact ⟨_, Or.inl rfl, huU, hvV⟩
    · exact ⟨_, Or.inl rfl, huU, (specializes_iff_forall_open.1 hxy) V hVo hvV⟩
  · rcases hv with rfl | rfl
    · exact ⟨_, Or.inl rfl, (specializes_iff_forall_open.1 hxy) U hUo huU, hvV⟩
    · exact ⟨_, Or.inr rfl, huU, hvV⟩

end OpenNatAndRayHelpers

end TopologyByExample.MediumCluster5MainClosures
