/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Resolutions of elementary size-3 main-68 frontier gaps

Elementary two-premise implication theorems (`anticompact ∧ arc-connected ⇒ discrete`,
`anticompact ∧ locally-arc-connected ⇒ discrete`,
`locally-relatively-compact ∧ ultraconnected ⇒ compact`,
`weakly-locally-compact ∧ kc ⇒ locally-relatively-compact`,
`sigma-compact ∧ kc ⇒ metacompact`,
`regular ∧ sigma-locally-finite-base ⇒ paracompact`),
product transfer theorems for `¬HasCountableDispersionSet`,
countable dispersion sets for `CircleTwoOrigins`, `CountableStar`, and
`CountableMetricHedgehog`, and the Banach space `ℓ¹(Set (Set ℝ))` (`L1SuperContinuum`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.SizeThreeGapResolutions

universe u v

/-! ### 1. Anticompact + (locally) arc connected -/

/-- An anticompact injectively path connected space has at most one point, since any injective path
from `[0, 1]` has an infinite compact range. -/
theorem subsingleton_of_anticompact_injectivelyPathConnected {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  have hcomp : IsCompact (range p) := isCompact_range p.continuous
  have hfin : (range p).Finite := AnticompactSpace.finite_of_isCompact (range p) hcomp
  have hinf : (range p).Infinite := infinite_range_of_injective hp
  exact hinf hfin

/-- Every anticompact injectively path connected space is discrete (in fact, a subsingleton). -/
theorem discreteTopology_of_anticompact_injectivelyPathConnected {X : Type u} [TopologicalSpace X]
    [AnticompactSpace X] [InjectivelyPathConnectedSpace X] : DiscreteTopology X := by
  have : Subsingleton X := subsingleton_of_anticompact_injectivelyPathConnected
  infer_instance

/-- Every anticompact locally injectively path connected space is discrete. -/
theorem discreteTopology_of_anticompact_locallyInjectivelyPathConnected {X : Type u}
    [TopologicalSpace X]
    [AnticompactSpace X] [LocallyInjectivelyPathConnectedSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨V, hVo, hxV, _, hVarc⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
  have : InjectivelyPathConnectedSpace V := hVarc
  have : AnticompactSpace V := ⟨fun K hK ↦ by
    have hK' : IsCompact (((↑) : V → X) '' K) := hK.image continuous_subtypeVal
    have hfin := AnticompactSpace.finite_of_isCompact _ hK'
    exact hfin.of_finite_image Subtype.val_injective.injOn⟩
  have : Subsingleton V := subsingleton_of_anticompact_injectivelyPathConnected (X := V)
  have hVeq : V = {x} := by
    ext y
    constructor
    · intro hyV
      exact congrArg Subtype.val (Subsingleton.elim (⟨y, hyV⟩ : V) ⟨x, hxV⟩)
    · rintro rfl; exact hxV
  rwa [← hVeq]

/-! ### 2. Locally relatively compact + ultraconnected ⇒ compact -/

/-- Every locally relatively compact ultraconnected space is compact. -/
theorem compactSpace_of_locallyRelativelyCompact_ultraconnected {X : Type u} [TopologicalSpace X]
    [LocallyRelativelyCompactSpace X] [UltraconnectedSpace X] : CompactSpace X := by
  by_cases hne : Nonempty X
  · obtain ⟨x⟩ := hne
    obtain ⟨U, hUo, hxU, hK⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ ?_)
    have hKcov : closure U ⊆ ⋃ i, V i := fun y _ ↦ hVcov (mem_univ y)
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo hKcov
    refine ⟨t, fun y _ ↦ ?_⟩
    by_contra hy
    have hcl2 : IsClosed (⋃ i ∈ t, V i)ᶜ := (isOpen_biUnion fun i _ ↦ hVo i).isClosed_compl
    obtain ⟨z, hz1, hz2⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    have hzU : z ∈ closure U :=
      closure_minimal (singleton_subset_iff.mpr (subset_closure hxU)) isClosed_closure hz1
    have hzV : z ∈ (⋃ i ∈ t, V i)ᶜ :=
      closure_minimal (singleton_subset_iff.mpr hy) hcl2 hz2
    exact hzV (ht hzU)
  · have : IsEmpty X := not_nonempty_iff.mp hne
    infer_instance

/-! ### 3. Weakly locally compact + KC ⇒ locally relatively compact -/

/-- In a KC space, every compact neighborhood is closed, so weak local compactness implies
local relative compactness. -/
theorem locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc {X : Type u} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [KCSpace X] : LocallyRelativelyCompactSpace X := by
  rw [locallyRelativelyCompactSpace_iff_closed]
  intro x
  obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds x
  exact ⟨K, hKnhds, KCSpace.isClosed_of_isCompact K hKcomp, hKcomp⟩

/-! ### 4. Sigma-compact + KC ⇒ metacompact -/

/-- Every σ-compact KC space is metacompact: writing `X = ⋃ n, K n` with each `K n` compact
(hence closed by KC), covering each `K n \ ⋃_{i < n} K i` by finitely many open sets disjoint
from `⋃_{i < n} K i` yields a point-finite open refinement. -/
theorem metacompactSpace_of_sigmaCompact_kc {X : Type u} [TopologicalSpace X]
    [SigmaCompactSpace X] [KCSpace X] : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  let K : ℕ → Set X := compactCovering X
  have hKc : ∀ n, IsCompact (K n) := isCompact_compactCovering X
  have hKcl : ∀ n, IsClosed (K n) := fun n ↦ KCSpace.isClosed_of_isCompact _ (hKc n)
  have hKcov : ∀ x : X, ∃ n, x ∈ K n := fun x ↦ by
    have : x ∈ ⋃ n, K n := by rw [iUnion_compactCovering]; trivial
    exact mem_iUnion.mp this
  let P : ℕ → Set X := fun n ↦ ⋃ i < n, K i
  have hPcl : ∀ n, IsClosed (P n) := fun n ↦
    (finite_lt_nat n).isClosed_biUnion fun i _ ↦ hKcl i
  have hUcov' : ∀ n, K n ⊆ ⋃ u ∈ U, u := fun n x _ ↦ by
    rw [← sUnion_eq_biUnion, hUcov]; trivial
  have hfin_sub : ∀ n, ∃ F : Finset (Set X), (∀ u ∈ F, u ∈ U) ∧ K n ⊆ ⋃ u ∈ F, u := fun n ↦ by
    obtain ⟨F, hFU, hFfin, hFK⟩ := (hKc n).elim_finite_subcover_image
      (fun u hu ↦ hUo u hu) (hUcov' n)
    refine ⟨hFfin.toFinset, fun u hu ↦ hFU (hFfin.mem_toFinset.mp hu), ?_⟩
    intro x hx
    obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.mp (hFK hx)
    exact mem_iUnion₂.mpr ⟨u, hFfin.mem_toFinset.mpr huF, hxu⟩
  choose F hFU hFK using hfin_sub
  let V : Set (Set X) := ⋃ n : ℕ, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v hv
    obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
    exact (hUo u (hFU n u huF)).sdiff (hPcl n)
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    let m := Nat.find (hKcov x)
    have hxm : x ∈ K m := Nat.find_spec (hKcov x)
    have hxP : x ∉ P m := by
      simp only [P, mem_iUnion]
      rintro ⟨i, hi, hxi⟩
      exact Nat.find_min (hKcov x) hi hxi
    obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.mp (hFK m hxm)
    exact ⟨u \ P m, mem_iUnion.mpr ⟨m, u, huF, rfl⟩, hxu, hxP⟩
  · intro x
    obtain ⟨m, hxm⟩ := hKcov x
    have hsub : {v : V | x ∈ (v : Set X)} ⊆
        Subtype.val ⁻¹' (⋃ n ≤ m, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))) := by
      rintro ⟨v, hv⟩ hxv
      obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
      have hnm : n ≤ m := by
        by_contra hlt
        have hmlt : m < n := Nat.lt_of_not_ge hlt
        exact hxv.2 (mem_iUnion₂.mpr ⟨m, hmlt, hxm⟩)
      exact mem_iUnion₂.mpr ⟨n, hnm, u, huF, rfl⟩
    have hfin_rhs : (⋃ n ≤ m, (fun u : Set X ↦ u \ P n) '' (F n : Set (Set X))).Finite :=
      (finite_le_nat m).biUnion fun n _ ↦ (F n).finite_toSet.image _
    exact (hfin_rhs.preimage Subtype.val_injective.injOn).subset hsub
  · rintro v hv
    obtain ⟨n, u, huF, rfl⟩ := by simpa [V] using hv
    exact ⟨u, hFU n u huF, sdiff_subset⟩

/-! ### 5. Regular + σ-locally finite base ⇒ paracompact -/

/-- Every regular space with a σ-locally finite base is pseudometrizable (Nagata–Smirnov),
hence paracompact. -/
theorem paracompactSpace_of_regular_sigmaLocallyFiniteBase {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  have : PseudoMetrizableSpace X := pseudoMetrizableSpace_of_sigmaLocallyFiniteBase (X := X)
  let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric X
  infer_instance

/-! ### 6. Product transfer for `¬HasCountableDispersionSet` -/

/-- If `X` is uncountable and `Y` is not totally disconnected, then `X × Y` has no countable
dispersion set: removing any countable set leaves some fiber `{x} × C` untouched. -/
theorem not_hasCountableDispersionSet_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬Countable X) (hY : ¬TotallyDisconnectedSpace Y) :
    ¬HasCountableDispersionSet (X × Y) := by
  intro h
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  have hYnot : ¬IsTotallyDisconnected (univ : Set Y) := fun htd ↦ hY ⟨htd⟩
  rw [IsTotallyDisconnected] at hYnot
  push Not at hYnot
  obtain ⟨C, _, hCpre, hCnotSub⟩ := hYnot
  have hpi1 : (Prod.fst '' D).Countable := hDc.image Prod.fst
  have hex : ∃ x : X, x ∉ Prod.fst '' D := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set X) = Prod.fst '' D := (eq_univ_of_forall hall).symm
    have hcu : (univ : Set X).Countable := huniv ▸ hpi1
    exact hX (countable_univ_iff.mp hcu)
  obtain ⟨x, hx⟩ := hex
  let S : Set (X × Y) := (fun y ↦ (x, y)) '' C
  have hSsub : S ⊆ Dᶜ := by
    rintro ⟨a, b⟩ ⟨y, _, hxy⟩ hD
    simp only [Prod.mk.injEq] at hxy
    exact hx ⟨(a, b), hD, hxy.1.symm⟩
  have hSpre : IsPreconnected S :=
    hCpre.image _ (continuous_const.prodMk continuous_id).continuousOn
  have hSsubsing : S.Subsingleton := hDtd S hSsub hSpre
  obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hCnotSub
  have := hSsubsing ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, rfl⟩
  exact hne (Prod.mk.inj this).2

/-- Symmetric form of `not_hasCountableDispersionSet_prod_left`. -/
theorem not_hasCountableDispersionSet_prod_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TotallyDisconnectedSpace X) (hY : ¬Countable Y) :
    ¬HasCountableDispersionSet (X × Y) := by
  intro h
  exact not_hasCountableDispersionSet_prod_left hY hX
    (hasCountableDispersionSet_of_homeomorph (Homeomorph.prodComm X Y) h)

/-! ### 7. Countable dispersion sets for `CircleTwoOrigins`, `CountableStar`, and
`CountableMetricHedgehog` -/

/-- Helper: if `f : X → Y` is continuous and injective on `Dᶜ`, and `f '' Dᶜ` is totally
disconnected, then `Dᶜ` is totally disconnected. -/
private lemma isTotallyDisconnected_of_continuous_injOn {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {D : Set X} (hinj : InjOn f Dᶜ) (htd : IsTotallyDisconnected (f '' Dᶜ)) :
    IsTotallyDisconnected Dᶜ := by
  intro S hSD hSpre
  have hsub : (f '' S).Subsingleton :=
    htd (f '' S) (image_mono hSD) (hSpre.image f hf.continuousOn)
  intro x hx y hy
  exact hinj (hSD hx) (hSD hy) (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- The circle with two origins has a countable dispersion set (pull back a countable dispersion
set of the circle together with the doubled point). -/
theorem circleTwoOrigins_hasCountableDispersionSet :
    HasCountableDispersionSet CircleTwoOrigins := by
  obtain ⟨D₀, hD₀c, hD₀td⟩ := PolishSpaces.circle_hasCountableDispersionSet.exists_set
  let f : CircleTwoOrigins → Circle := WithOrigins.proj
  have hf : Continuous f := WithOrigins.continuous_proj
  let D_circle : Set Circle := {1} ∪ D₀
  have hD_circle_count : D_circle.Countable := (countable_singleton _).union hD₀c
  let D : Set CircleTwoOrigins := f ⁻¹' D_circle
  have hD_count : D.Countable := by
    have hsub : D ⊆ (fun p : Circle × Bool ↦ WithOrigins.mk p.1 p.2) '' (D_circle ×ˢ Set.univ) := by
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      exact ⟨(x, i), ⟨hz, trivial⟩, rfl⟩
    exact ((hD_circle_count.prod (Set.to_countable Set.univ)).image _).mono hsub
  refine ⟨D, hD_count, ?_⟩
  have hinj : InjOn f Dᶜ := by
    intro z₁ hz₁ z₂ hz₂ hfeq
    obtain ⟨x₁, i₁, rfl⟩ := WithOrigins.exists_mk z₁
    obtain ⟨x₂, i₂, rfl⟩ := WithOrigins.exists_mk z₂
    simp only [f, WithOrigins.proj_mk] at hfeq
    subst hfeq
    have hx1 : x₁ ≠ 1 := fun h ↦ hz₁ (Or.inl h)
    exact WithOrigins.mk_eq_mk_of_ne hx1 i₁ i₂
  refine isTotallyDisconnected_of_continuous_injOn hf hinj ?_
  have hsub : f '' Dᶜ ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hmem
    exact hz (Or.inr hmem)
  exact fun S hS hSp ↦ hD₀td S (hS.trans hsub) hSp

/-- The countable CW-star `⋁_{n : ℕ} [0, 1]` has a countable dispersion set (delete the center
and the rational points on every spoke). -/
theorem countableStar_hasCountableDispersionSet :
    HasCountableDispersionSet CountableStar := by
  let D : Set CountableStar :=
    {CWStar.center} ∪
      {x : CountableStar | ∃ (n : ℕ) (q : ℚ) (hq : (q : ℝ) ∈ Ioc (0 : ℝ) 1),
        x = CWStar.pt n ⟨q, hq⟩}
  have hD_count : D.Countable := by
    refine (countable_singleton _).union ?_
    have hsub : {x : CountableStar | ∃ (n : ℕ) (q : ℚ) (hq : (q : ℝ) ∈ Ioc (0 : ℝ) 1),
        x = CWStar.pt n ⟨q, hq⟩} ⊆
        Set.range (fun p : ℕ × {q : ℚ // (q : ℝ) ∈ Ioc (0 : ℝ) 1} ↦
          CWStar.pt p.1 ⟨(p.2.val : ℝ), p.2.property⟩) := by
      rintro x ⟨n, q, hq, rfl⟩
      exact ⟨(n, ⟨q, hq⟩), rfl⟩
    exact (countable_range _).mono hsub
  refine ⟨D, hD_count, ?_⟩
  intro S hSD hSpre x hx y hy
  by_contra hxy
  have hx_ne : x ≠ CWStar.center := fun h ↦ hSD hx (Or.inl h)
  have hy_ne : y ≠ CWStar.center := fun h ↦ hSD hy (Or.inl h)
  cases x with
  | center => exact hx_ne rfl
  | pt n r =>
    cases y with
    | center => exact hy_ne rfl
    | pt m s =>
      by_cases hnm : n = m
      · subst hnm
        have hrs : r.val ≠ s.val := fun h ↦ hxy (congrArg (CWStar.pt n) (Subtype.ext h))
        have hsep : ∀ (r' s' : Ioc (0 : ℝ) 1), CWStar.pt n r' ∈ S → CWStar.pt n s' ∈ S →
            r'.val < s'.val → False := by
          intro r' s' hr' hs' hlt
          obtain ⟨q, hrq, hqs⟩ := exists_rat_btwn hlt
          have hq_mem : (q : ℝ) ∈ Ioc (0 : ℝ) 1 :=
            ⟨lt_trans r'.property.1 hrq, le_trans hqs.le s'.property.2⟩
          let U' : Set CountableStar :=
            {z | ∃ t : Ioc (0 : ℝ) 1, z = CWStar.pt n t ∧ (q : ℝ) < t.val}
          let V' : Set CountableStar := (U' ∪ {CWStar.pt n ⟨q, hq_mem⟩})ᶜ
          have hU'_open : IsOpen U' := by
            rw [CWStar.isOpen_iff]
            intro k
            by_cases hkn : k = n
            · subst hkn
              have heq : CWStar.spoke k ⁻¹' U' = {t : I | (q : ℝ) < t.val} := by
                ext t
                simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, U']
                split_ifs with ht
                · constructor
                  · rintro ⟨_, h, _⟩; cases h
                  · intro h; rw [ht] at h; exact (not_lt.mpr hq_mem.1.le h).elim
                · constructor
                  · rintro ⟨t', ht', hqt⟩
                    cases ht'; exact hqt
                  · intro hqt
                    exact ⟨⟨t.val, lt_of_le_of_ne t.property.1 (Ne.symm ht), t.property.2⟩,
                      rfl, hqt⟩
              rw [heq]
              exact isOpen_lt continuous_const continuous_subtypeVal
            · have heq : CWStar.spoke k ⁻¹' U' = ∅ := by
                ext t
                simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, U']
                split_ifs
                · rintro ⟨_, h, _⟩; cases h
                · rintro ⟨_, h, _⟩; exact hkn (CWStar.pt.inj h).1
              rw [heq]; exact isOpen_empty
          have hV'_open : IsOpen V' := by
            rw [CWStar.isOpen_iff]
            intro k
            by_cases hkn : k = n
            · subst hkn
              have heq : CWStar.spoke k ⁻¹' V' = {t : I | t.val < (q : ℝ)} := by
                ext t
                simp only [mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff,
                  mem_ofPred_eq, CWStar.spoke, V', U']
                split_ifs with ht
                · simp only [ht, hq_mem.1, iff_true]
                  rintro (⟨_, h, _⟩ | h) <;> cases h
                · constructor
                  · intro hnot
                    by_contra hge
                    push Not at hge
                    rcases lt_or_eq_of_le hge with hgt | heq_q
                    · exact hnot (Or.inl ⟨_, rfl, hgt⟩)
                    · apply hnot; right; congr 1; exact Subtype.ext heq_q.symm
                  · intro hlt_q hmem
                    rcases hmem with ⟨t', ht', hqt⟩ | heq_q
                    · cases ht'; exact not_lt.mpr hlt_q.le hqt
                    · have := congrArg Subtype.val (CWStar.pt.inj heq_q).2
                      exact ne_of_lt hlt_q this
              rw [heq]
              exact isOpen_lt continuous_subtypeVal continuous_const
            · have heq : CWStar.spoke k ⁻¹' V' = Set.univ := by
                ext t
                simp only [mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff,
                  CWStar.spoke, V', U']
                split_ifs
                · simp only [mem_univ, iff_true]
                  rintro (⟨_, h, _⟩ | h) <;> cases h
                · simp only [mem_univ, iff_true]
                  rintro (⟨_, h, _⟩ | h)
                  · exact hkn (CWStar.pt.inj h).1
                  · exact hkn (CWStar.pt.inj h).1
              rw [heq]; exact isOpen_univ
          have hSsub : S ⊆ U' ∪ V' := by
            intro z hz
            by_cases hU : z ∈ U'
            · exact Or.inl hU
            · right
              intro hmem
              rcases hmem with hmem | rfl
              · exact hU hmem
              · exact hSD hz (Or.inr ⟨n, q, hq_mem, rfl⟩)
          have hU'S : (S ∩ U').Nonempty := ⟨CWStar.pt n s', hs', ⟨s', rfl, hqs⟩⟩
          have hV'S : (S ∩ V').Nonempty := by
            refine ⟨CWStar.pt n r', hr', ?_⟩
            rintro (⟨t', ht', hqt⟩ | heq_q)
            · cases ht'; exact not_lt.mpr hrq.le hqt
            · have := congrArg Subtype.val (CWStar.pt.inj heq_q).2
              exact ne_of_lt hrq this
          obtain ⟨z, _, hzU', hzV'⟩ := hSpre U' V' hU'_open hV'_open hSsub hU'S hV'S
          exact hzV' (Or.inl hzU')
        rcases lt_or_gt_of_ne hrs with hlt | hgt
        · exact hsep r s hx hy hlt
        · exact hsep s r hy hx hgt
      · let U' : Set CountableStar := {z | ∃ t : Ioc (0 : ℝ) 1, z = CWStar.pt n t}
        let V' : Set CountableStar := {z | ∃ k t, k ≠ n ∧ z = CWStar.pt k t}
        have hU'_open : IsOpen U' := by
          rw [CWStar.isOpen_iff]
          intro k
          by_cases hkn : k = n
          · subst hkn
            have heq : CWStar.spoke k ⁻¹' U' = {t : I | (0 : ℝ) < t.val} := by
              ext t
              simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, U']
              split_ifs with ht
              · simp only [ht, lt_self_iff_false, iff_false]
                rintro ⟨_, h⟩; cases h
              · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.1 (Ne.symm ht), fun _ ↦ ⟨_, rfl⟩⟩
            rw [heq]
            exact isOpen_lt continuous_const continuous_subtypeVal
          · have heq : CWStar.spoke k ⁻¹' U' = ∅ := by
              ext t
              simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, U']
              split_ifs
              · rintro ⟨_, h⟩; cases h
              · rintro ⟨_, h⟩; exact hkn (CWStar.pt.inj h).1
            rw [heq]; exact isOpen_empty
        have hV'_open : IsOpen V' := by
          rw [CWStar.isOpen_iff]
          intro k
          by_cases hkn : k = n
          · subst hkn
            have heq : CWStar.spoke k ⁻¹' V' = ∅ := by
              ext t
              simp only [mem_preimage, mem_empty_iff_false, iff_false, CWStar.spoke, V']
              split_ifs
              · rintro ⟨_, _, _, h⟩; cases h
              · rintro ⟨_, _, hne, h⟩; exact hne (CWStar.pt.inj h).1.symm
            rw [heq]; exact isOpen_empty
          · have heq : CWStar.spoke k ⁻¹' V' = {t : I | (0 : ℝ) < t.val} := by
              ext t
              simp only [mem_preimage, mem_ofPred_eq, CWStar.spoke, V']
              split_ifs with ht
              · simp only [ht, lt_self_iff_false, iff_false]
                rintro ⟨_, _, _, h⟩; cases h
              · exact ⟨fun _ ↦ lt_of_le_of_ne t.property.1 (Ne.symm ht),
                  fun _ ↦ ⟨k, _, hkn, rfl⟩⟩
            rw [heq]
            exact isOpen_lt continuous_const continuous_subtypeVal
        have hSsub : S ⊆ U' ∪ V' := by
          intro z hz
          cases z with
          | center => exact (hSD hz (Or.inl rfl)).elim
          | pt k t =>
            by_cases hkn : k = n
            · subst hkn; exact Or.inl ⟨t, rfl⟩
            · exact Or.inr ⟨k, t, hkn, rfl⟩
        have hU'S : (S ∩ U').Nonempty := ⟨CWStar.pt n r, hx, ⟨r, rfl⟩⟩
        have hV'S : (S ∩ V').Nonempty := ⟨CWStar.pt m s, hy, ⟨m, s, Ne.symm hnm, rfl⟩⟩
        obtain ⟨z, _, ⟨t₁, hz1⟩, ⟨k, t₂, hkn, hz2⟩⟩ := hSpre U' V' hU'_open hV'_open hSsub hU'S hV'S
        rw [hz1] at hz2
        exact hkn (CWStar.pt.inj hz2).1.symm

/-- The countable metric hedgehog in `ℓ¹(ℕ)` has a countable dispersion set (delete `0` and all
points with a rational nonzero coordinate). -/
theorem countableMetricHedgehog_hasCountableDispersionSet :
    HasCountableDispersionSet Spaces.CountableMetricHedgehog.Hedgehog := by
  let H := Spaces.CountableMetricHedgehog.Hedgehog
  let D : Set H := {x : H | (x : Spaces.CountableMetricHedgehog.E) = 0 ∨
    ∃ (n : ℕ) (q : ℚ), q ≠ 0 ∧ (x : Spaces.CountableMetricHedgehog.E) n = (q : ℝ)}
  have hD_count : D.Countable := by
    let S₀ : Set H := {x : H | (x : Spaces.CountableMetricHedgehog.E) = 0}
    have hS₀ : S₀.Countable :=
      Set.Subsingleton.countable fun a ha b hb ↦ Subtype.ext (ha.trans hb.symm)
    let S₁ : Set H := {x : H | ∃ (n : ℕ) (q : ℚ), q ≠ 0 ∧
      (x : Spaces.CountableMetricHedgehog.E) n = (q : ℝ)}
    have hS₁ : S₁.Countable := by
      have hsub : S₁ ⊆ ⋃ p : ℕ × {q : ℚ // q ≠ 0},
          {x : H | (x : Spaces.CountableMetricHedgehog.E) p.1 = (p.2.val : ℝ)} := by
        rintro x ⟨n, q, hq, hxn⟩
        exact mem_iUnion.mpr ⟨(n, ⟨q, hq⟩), hxn⟩
      refine (Set.countable_iUnion fun p ↦ Set.Subsingleton.countable fun a ha b hb ↦ ?_).mono hsub
      apply Subtype.ext
      ext j
      by_cases hjp : j = p.1
      · subst hjp; exact ha.trans hb.symm
      · have hne : ((p.2.val : ℚ) : ℝ) ≠ 0 := by exact_mod_cast p.2.property
        have ha0 : (a : Spaces.CountableMetricHedgehog.E) j = 0 :=
          (a.property.2 p.1 j (Ne.symm hjp)).resolve_left (by rw [ha]; exact hne)
        have hb0 : (b : Spaces.CountableMetricHedgehog.E) j = 0 :=
          (b.property.2 p.1 j (Ne.symm hjp)).resolve_left (by rw [hb]; exact hne)
        exact ha0.trans hb0.symm
    exact hS₀.union hS₁
  refine ⟨D, hD_count, ?_⟩
  intro S hSD hSpre x hx y hy
  by_contra hxy
  have hx0 : (x : Spaces.CountableMetricHedgehog.E) ≠ 0 := fun h ↦ hSD hx (Or.inl h)
  have hy0 : (y : Spaces.CountableMetricHedgehog.E) ≠ 0 := fun h ↦ hSD hy (Or.inl h)
  have hex_i : ∃ i : ℕ, (x : Spaces.CountableMetricHedgehog.E) i ≠ 0 := by
    by_contra hall; push Not at hall
    exact hx0 (by ext i; exact hall i)
  obtain ⟨i, hxi_ne⟩ := hex_i
  have hxi_pos : 0 < (x : Spaces.CountableMetricHedgehog.E) i :=
    lt_of_le_of_ne (x.property.1 i).1 (Ne.symm hxi_ne)
  have hcont_i : Continuous (fun z : H ↦ (z : Spaces.CountableMetricHedgehog.E) i) :=
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
  by_cases hyi : (y : Spaces.CountableMetricHedgehog.E) i = 0
  · obtain ⟨q, hq0, hqx⟩ := exists_rat_btwn hxi_pos
    let U : Set H := {z | (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i}
    let V : Set H := {z | (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ)}
    have hU : IsOpen U := isOpen_lt continuous_const hcont_i
    have hV : IsOpen V := isOpen_lt hcont_i continuous_const
    have hSsub : S ⊆ U ∪ V := by
      intro z hz
      rcases lt_trichotomy ((z : Spaces.CountableMetricHedgehog.E) i) (q : ℝ) with h | h | h
      · exact Or.inr h
      · exfalso
        have hqne : q ≠ 0 := by exact_mod_cast hq0.ne'
        exact hSD hz (Or.inr ⟨i, q, hqne, h⟩)
      · exact Or.inl h
    have hyV : y ∈ V := show (y : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) by
      rw [hyi]; exact hq0
    obtain ⟨z, _, hzU, hzV⟩ := hSpre U V hU hV hSsub ⟨x, hx, hqx⟩ ⟨y, hy, hyV⟩
    exact lt_asymm (show (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i from hzU)
      (show (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) from hzV)
  · have hne_i : (x : Spaces.CountableMetricHedgehog.E) i ≠
        (y : Spaces.CountableMetricHedgehog.E) i := by
      intro heq
      apply hxy; apply Subtype.ext; ext j
      by_cases hji : j = i
      · subst hji; exact heq
      · have hxj := (x.property.2 i j (Ne.symm hji)).resolve_left hxi_ne
        have hyj := (y.property.2 i j (Ne.symm hji)).resolve_left hyi
        exact hxj.trans hyj.symm
    have hyi_pos : 0 < (y : Spaces.CountableMetricHedgehog.E) i :=
      lt_of_le_of_ne (y.property.1 i).1 (Ne.symm hyi)
    have hsep : ∀ (a b : H), a ∈ S → b ∈ S →
        0 < (a : Spaces.CountableMetricHedgehog.E) i →
        (a : Spaces.CountableMetricHedgehog.E) i < (b : Spaces.CountableMetricHedgehog.E) i →
        False := by
      intro a b ha hb hai_pos hlt
      obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hlt
      have hq0 : (0 : ℝ) < q := lt_trans hai_pos haq
      let U : Set H := {z | (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i}
      let V : Set H := {z | (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ)}
      have hU : IsOpen U := isOpen_lt continuous_const hcont_i
      have hV : IsOpen V := isOpen_lt hcont_i continuous_const
      have hSsub : S ⊆ U ∪ V := by
        intro z hz
        rcases lt_trichotomy ((z : Spaces.CountableMetricHedgehog.E) i) (q : ℝ) with h | h | h
        · exact Or.inr h
        · exfalso
          have hqne : q ≠ 0 := by exact_mod_cast hq0.ne'
          exact hSD hz (Or.inr ⟨i, q, hqne, h⟩)
        · exact Or.inl h
      obtain ⟨z, _, hzU, hzV⟩ := hSpre U V hU hV hSsub ⟨b, hb, hqb⟩ ⟨a, ha, haq⟩
      exact lt_asymm (show (q : ℝ) < (z : Spaces.CountableMetricHedgehog.E) i from hzU)
        (show (z : Spaces.CountableMetricHedgehog.E) i < (q : ℝ) from hzV)
    rcases lt_or_gt_of_ne hne_i with hlt | hgt
    · exact hsep x y hx hy hxi_pos hlt
    · exact hsep y x hy hx hyi_pos hgt

/-! ### 8. The Banach space `ℓ¹(Set (Set ℝ))` (`L1SuperContinuum`) -/

/-- The Banach space `ℓ¹(Set (Set ℝ))`: completely metrizable, arc connected, locally arc
connected, and of cardinality strictly greater than `2^𝔠`. -/
abbrev L1SuperContinuum : Type := lp (fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) 1

/-- `L1SuperContinuum` is completely metrizable (as a Banach space). -/
theorem l1SuperContinuum_completelyMetrizable :
    IsCompletelyMetrizableSpace L1SuperContinuum := inferInstance

/-- `L1SuperContinuum` is injectively path connected (every normed real vector space is). -/
theorem l1SuperContinuum_injectivelyPathConnected : InjectivelyPathConnectedSpace L1SuperContinuum
    := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨⟨⟨fun t ↦ (1 - (t : ℝ)) • x + (t : ℝ) • y, ?_⟩, ?_, ?_⟩, ?_⟩
  · fun_prop
  · simp
  · simp
  · intro s t hst
    apply Subtype.ext
    have hdiff : ((t : ℝ) - (s : ℝ)) • (y - x) = 0 := by
      have h1 : (1 - (s : ℝ)) • x + (s : ℝ) • y = (1 - (t : ℝ)) • x + (t : ℝ) • y := hst
      calc ((t : ℝ) - (s : ℝ)) • (y - x)
          = ((1 - (t : ℝ)) • x + (t : ℝ) • y) - ((1 - (s : ℝ)) • x + (s : ℝ) • y) := by
            module
        _ = 0 := sub_eq_zero.mpr h1.symm
    rcases smul_eq_zero.mp hdiff with hst0 | hyx
    · linarith
    · exact (hxy (sub_eq_zero.mp hyx).symm).elim

/-- `L1SuperContinuum` is locally injectively path connected (every normed real vector space is). -/
theorem l1SuperContinuum_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    L1SuperContinuum :=
  locallyInjectivelyPathConnectedSpace_of_normedSpace

/-- `L1SuperContinuum` has cardinality strictly greater than `2^𝔠`, via the basis vectors
`lp.single 1 i 1`. -/
theorem l1SuperContinuum_not_cardinalityAtMostTwoToC :
    ¬(Cardinal.mk L1SuperContinuum ≤ 2 ^ Cardinal.continuum) := by
  intro hle
  have hinj : Function.Injective (fun i : SizeTwoGapResolutions.SuperContinuum ↦
      lp.single (p := 1) (E := fun _ : SizeTwoGapResolutions.SuperContinuum ↦ ℝ) i (1 : ℝ)) := by
    intro i j hij
    by_contra hne
    have h1 := congrArg (fun f : L1SuperContinuum ↦ f i) hij
    simp [lp.single_apply, hne] at h1
  have hle' : Cardinal.mk SizeTwoGapResolutions.SuperContinuum ≤ 2 ^ continuum :=
    le_trans (Cardinal.mk_le_of_injective hinj) hle
  exact SizeTwoGapResolutions.superContinuum_not_cardinalityAtMostTwoToContinuum hle'

/-! ### 9. Continuum Hypothesis: cardinality `< 𝔠` implies countable -/

/-- Under the Continuum Hypothesis (`𝔠 = ℵ₁`), every type of cardinality strictly less than `𝔠`
is countable. -/
theorem countable_of_ch_cardinalityLessThanContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {X : Type u}
    (h : Cardinal.mk X < Cardinal.continuum.{u}) : Countable X := by
  have hCHu : Cardinal.continuum.{u} = Cardinal.aleph.{u} 1 := by
    have := congrArg Cardinal.lift.{u, 0} hCH
    simpa [Cardinal.lift_continuum, Cardinal.lift_aleph] using this
  rw [hCHu, ← Cardinal.succ_aleph0] at h
  exact Cardinal.mk_le_aleph0_iff.mp (Order.lt_succ_iff.mp h)

end TopologyByExample.SizeThreeGapResolutions
