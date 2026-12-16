/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Instances.RatLemmas
import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.WithTopology
public import TopologyByExample.Operators.ConsolidatedPart01
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Operators.ConsolidatedPart02`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Operators.CoreOnePointTransfers
section _Consolidated_001

/-!
# Remaining transfer theorems and counterexamples for one-point compactification

This file resolves the remaining transfer questions for the one-point compactification
`OnePoint X`:

## Transfer theorems

* `secondCategory_onePoint`: one-point compactification preserves being of second category.
* `totallyPathDisconnectedSpace_onePoint`, `totallyPathDisconnectedSpace_onePoint_iff`:
  one-point compactification preserves (and reflects) total path disconnectedness.
* `hasCountableDispersionSet_of_onePoint`: one-point compactification reflects having a
  countable dispersion set.
* `preirreducibleSpace_of_onePoint`: one-point compactification reflects hyperconnectedness.
* `kcSpace_of_onePoint`: one-point compactification reflects the KC property.
* `locallyInjectivelyPathConnectedSpace_of_onePoint`: one-point compactification reflects local arc
  connectedness.
* `semiregularSpace_of_onePoint`: one-point compactification reflects semiregularity.
* `uniqueSequentialLimitsSpace_of_onePoint`: one-point compactification reflects unique
  sequential limits.

## Counterexample proofs

* `WilanskyCoherenceSpace`: Wilansky's ultrafilter space (`ℕ ∪ {ω₀} ∪ (𝒰_∞ × ℕ)`), proved
  coherent (`coherentSpace_wilanskyCoherence`), while its one-point compactification is not
  coherent (`not_coherentSpace_onePoint_wilanskyCoherence`).
* `not_preconnectedSpace_onePoint_of_compact_nonempty`,
  `not_preconnectedSpace_onePoint_sierpinski`: the one-point compactification of a nonempty
  compact space (in particular `Prop`) is disconnected.
* `injectivelyPathConnectedSpace_onePoint_real_sum`: `OnePoint (ℝ ⊕ ℝ)` is arc connected.
* `secondCategory_onePoint_of_compact`, `secondCategory_onePoint_cofiniteNat`: the one-point
  compactification of a compact space (in particular `CofiniteTopology ℕ`) is of second category.
* `ultraconnectedSpace_onePoint_two_leftRay`: `OnePoint (LeftRay ⊕ LeftRay)` is ultraconnected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped _root_.OnePoint

namespace TopologyByExample.CoreOnePointTransfers

variable {X : Type*} [TopologicalSpace X]

/-! ### Preservation theorems -/

/-- One-point compactification preserves being of second category in itself: `X` is an open
subspace of `OnePoint X`, so if `OnePoint X` were meagre, `X` would be meagre as well. -/
theorem secondCategory_onePoint (h : ¬ IsMeagre (univ : Set X)) :
    ¬ IsMeagre (univ : Set (OnePoint X)) := by
  intro hm
  apply h
  simpa using hm.preimage_of_isOpenMap OnePoint.continuous_coe
    OnePoint.isOpenEmbedding_coe.isOpenMap

/-- One-point compactification preserves total path disconnectedness. Since `X` is totally path
disconnected, it is `T₁`, so `OnePoint X` is `T₁`. For any path `γ` in `OnePoint X` that enters
`X` at some time `t₀` with `γ t₀ = x₀`, the fibre `{t | γ t = x₀}` is closed (since `{x₀}` is
closed) and open (every point of it lies in a small ball inside the open set `γ⁻¹(X)`, on which
`γ` is constant by total path disconnectedness of `X`), hence all of `I`. -/
theorem totallyPathDisconnectedSpace_onePoint [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (OnePoint X) where
  eq_of_joined a b hab := by
    obtain ⟨γ⟩ := hab
    have : T1Space (OnePoint X) := (t1Space_onePoint_iff (X := X)).2 inferInstance
    let U : Set unitInterval := γ ⁻¹' range ((↑) : X → OnePoint X)
    by_cases hU : U.Nonempty
    · obtain ⟨t₀, x₀, hx₀⟩ := hU
      have hU_open : IsOpen U := OnePoint.isOpen_range_coe.preimage γ.continuous
      let S : Set unitInterval := {t | γ t = (x₀ : OnePoint X)}
      have hS_closed : IsClosed S := isClosed_singleton.preimage γ.continuous
      have hS_open : IsOpen S := by
        rw [Metric.isOpen_iff]
        intro t ht
        have htU : t ∈ U := ⟨x₀, ht.symm⟩
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU_open t htU
        refine ⟨ε, hε, fun s hs ↦ ?_⟩
        obtain ⟨x, hx⟩ := hball hs
        let f : unitInterval → unitInterval := fun r ↦
          ⟨(1 - (r : ℝ)) * (t : ℝ) + (r : ℝ) * (s : ℝ), by
            have h0 : (0 : ℝ) ≤ (1 - (r : ℝ)) * (t : ℝ) + (r : ℝ) * (s : ℝ) := by
              nlinarith [r.property.1, r.property.2, t.property.1, s.property.1]
            have h1 : (1 - (r : ℝ)) * (t : ℝ) + (r : ℝ) * (s : ℝ) ≤ 1 := by
              nlinarith [r.property.1, r.property.2, t.property.2, s.property.2]
            exact ⟨h0, h1⟩⟩
        have hf_cont : Continuous f := Continuous.subtype_mk (by fun_prop) _
        have hf_mem : ∀ r : unitInterval, f r ∈ U := by
          intro r
          apply hball
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hs ⊢
          have hdiff : (f r : ℝ) - (t : ℝ) = (r : ℝ) * ((s : ℝ) - (t : ℝ)) := by
            change (1 - (r : ℝ)) * (t : ℝ) + (r : ℝ) * (s : ℝ) - (t : ℝ) = _
            ring
          rw [hdiff, abs_mul, abs_of_nonneg r.property.1]
          calc (r : ℝ) * |(s : ℝ) - (t : ℝ)|
              ≤ 1 * |(s : ℝ) - (t : ℝ)| :=
                mul_le_mul_of_nonneg_right r.property.2 (abs_nonneg _)
            _ = |(s : ℝ) - (t : ℝ)| := one_mul _
            _ < ε := hs
        choose g hg using hf_mem
        have hg_cont : Continuous g := by
          rw [OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff]
          have hcomp : ((↑) : X → OnePoint X) ∘ g = γ ∘ f := funext hg
          rw [hcomp]
          exact γ.continuous.comp hf_cont
        have hg0 : g 0 = x₀ := OnePoint.coe_injective (by
          rw [hg 0]
          have hf0 : f 0 = t := by ext; simp [f]
          rw [hf0, ht])
        have hg1 : g 1 = x := OnePoint.coe_injective (by
          rw [hg 1]
          have hf1 : f 1 = s := by ext; simp [f]
          rw [hf1, hx])
        have hjoin : Joined x₀ x := ⟨⟨⟨g, hg_cont⟩, hg0, hg1⟩⟩
        change γ s = (x₀ : OnePoint X)
        rw [← hx, TotallyPathDisconnectedSpace.eq_of_joined x₀ x hjoin]
      have hS_univ : S = univ :=
        IsClopen.eq_univ ⟨hS_closed, hS_open⟩ ⟨t₀, hx₀.symm⟩
      have h0 : γ 0 = (x₀ : OnePoint X) := by
        change (0 : unitInterval) ∈ S; rw [hS_univ]; trivial
      have h1 : γ 1 = (x₀ : OnePoint X) := by
        change (1 : unitInterval) ∈ S; rw [hS_univ]; trivial
      exact γ.source.symm.trans (h0.trans (h1.symm.trans γ.target))
    · have hnot : ∀ t : unitInterval, γ t = ∞ := by
        intro t
        induction h : γ t using OnePoint.rec with
        | infty => rfl
        | coe x => exact (hU ⟨t, x, h.symm⟩).elim
      exact γ.source.symm.trans ((hnot 0).trans ((hnot 1).symm.trans γ.target))

/-- The one-point compactification of `X` is totally path disconnected if and only if `X` is. -/
theorem totallyPathDisconnectedSpace_onePoint_iff :
    TotallyPathDisconnectedSpace (OnePoint X) ↔ TotallyPathDisconnectedSpace X :=
  ⟨fun _ ↦ totallyPathDisconnectedSpace_of_onePoint,
    fun _ ↦ totallyPathDisconnectedSpace_onePoint⟩

/-! ### Reflection theorems -/

/-- If `OnePoint X` has a countable dispersion set, then so does `X`. -/
theorem hasCountableDispersionSet_of_onePoint [HasCountableDispersionSet (OnePoint X)] :
    HasCountableDispersionSet X := by
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := OnePoint X)
  refine ⟨((↑) : X → OnePoint X) ⁻¹' D, hDc.preimage OnePoint.coe_injective, ?_⟩
  intro s hs hconn x hx y hy
  have himg : ((↑) : X → OnePoint X) '' s ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  have heq := hDt _ himg (hconn.image _ OnePoint.continuous_coe.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  exact OnePoint.coe_injective heq

/-- If `OnePoint X` is hyperconnected (preirreducible), then so is `X`, an open subspace. -/
theorem preirreducibleSpace_of_onePoint [PreirreducibleSpace (OnePoint X)] :
    PreirreducibleSpace X where
  isPreirreducible_univ U V hU hV hUne hVne := by
    obtain ⟨x₀, -, hx₀⟩ := hUne
    obtain ⟨y₀, -, hy₀⟩ := hVne
    have h1 : (univ ∩ ((↑) : X → OnePoint X) '' U).Nonempty :=
      ⟨(x₀ : OnePoint X), trivial, x₀, hx₀, rfl⟩
    have h2 : (univ ∩ ((↑) : X → OnePoint X) '' V).Nonempty :=
      ⟨(y₀ : OnePoint X), trivial, y₀, hy₀, rfl⟩
    obtain ⟨_, -, ⟨x, hx, rfl⟩, ⟨y, hy, hxy⟩⟩ :=
      PreirreducibleSpace.isPreirreducible_univ _ _
        (OnePoint.isOpenEmbedding_coe.isOpenMap _ hU)
        (OnePoint.isOpenEmbedding_coe.isOpenMap _ hV) h1 h2
    have hEq : y = x := OnePoint.coe_injective hxy
    exact ⟨x, trivial, hx, hEq ▸ hy⟩

/-- If `OnePoint X` is KC, then so is `X`. -/
theorem kcSpace_of_onePoint [KCSpace (OnePoint X)] : KCSpace X where
  isClosed_of_isCompact K hK := by
    have hcl : IsClosed (((↑) : X → OnePoint X) '' K) :=
      KCSpace.isClosed_of_isCompact _ (hK.image OnePoint.continuous_coe)
    simpa [preimage_image_eq _ OnePoint.coe_injective] using
      hcl.preimage OnePoint.continuous_coe

/-- If `OnePoint X` is locally arc connected, then so is `X`, an open subspace. -/
theorem locallyInjectivelyPathConnectedSpace_of_onePoint [LocallyInjectivelyPathConnectedSpace
    (OnePoint X)] :
    LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hU hxU := by
    obtain ⟨V, hV, hxV, hVU, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open
        (x : OnePoint X)
      (((↑) : X → OnePoint X) '' U) (OnePoint.isOpenEmbedding_coe.isOpenMap _ hU)
      (mem_image_of_mem _ hxU)
    let W : Set X := ((↑) : X → OnePoint X) ⁻¹' V
    have hW_open : IsOpen W := hV.preimage OnePoint.continuous_coe
    have hxW : x ∈ W := hxV
    have hWU : W ⊆ U := by
      intro y hy
      obtain ⟨z, hzU, hzy⟩ := hVU hy
      exact OnePoint.coe_injective hzy ▸ hzU
    have hV_sub_range : V ⊆ range ((↑) : X → OnePoint X) :=
      hVU.trans (image_subset_range _ _)
    have he : W ≃ₜ V :=
      { toFun := fun y ↦ ⟨(y.val : OnePoint X), y.property⟩
        invFun := fun z ↦ ⟨(hV_sub_range z.property).choose, by
          change ((hV_sub_range z.property).choose : OnePoint X) ∈ V
          rw [(hV_sub_range z.property).choose_spec]
          exact z.property⟩
        left_inv := fun y ↦
          Subtype.ext (OnePoint.coe_injective (hV_sub_range y.property).choose_spec)
        right_inv := fun z ↦ Subtype.ext (hV_sub_range z.property).choose_spec
        continuous_toFun :=
          (OnePoint.continuous_coe.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := by
          refine Continuous.subtype_mk ?_ _
          rw [OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff]
          have hcomp : ((↑) : X → OnePoint X) ∘
              (fun z : V ↦ (hV_sub_range z.property).choose) = Subtype.val := by
            funext z
            exact (hV_sub_range z.property).choose_spec
          rw [hcomp]
          exact continuous_subtypeVal }
    exact ⟨W, hW_open, hxW, hWU, injectivelyPathConnectedSpace_of_homeomorph he.symm hArc⟩

/-- If `OnePoint X` is semiregular, then so is `X`, an open subspace. -/
theorem semiregularSpace_of_onePoint [SemiregularSpace (OnePoint X)] : SemiregularSpace X where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) (fun x U hxU hU ↦ ?_)
    · rw [← hs]
      exact isOpen_interior
    · obtain ⟨V, hVreg, hxV, hVU⟩ :=
        SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open (mem_image_of_mem _ hxU)
          (OnePoint.isOpenEmbedding_coe.isOpenMap _ hU)
      let W : Set X := ((↑) : X → OnePoint X) ⁻¹' V
      have hV_eq : ((↑) : X → OnePoint X) '' W = V := by
        ext z
        constructor
        · rintro ⟨y, hy, rfl⟩; exact hy
        · intro hz
          obtain ⟨y, _, rfl⟩ := hVU hz
          exact ⟨y, hz, rfl⟩
      have hW_open : IsOpen W := by
        have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
        exact hVo.preimage OnePoint.continuous_coe
      have hW_reg : interior (closure W) = W := by
        apply Subset.antisymm
        · intro y hy
          have hy' : (y : OnePoint X) ∈ ((↑) : X → OnePoint X) '' interior (closure W) :=
            mem_image_of_mem _ hy
          have hsub : ((↑) : X → OnePoint X) '' interior (closure W) ⊆ interior (closure V) := by
            refine interior_maximal ?_
              (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_interior)
            rw [← hV_eq]
            exact (image_mono interior_subset).trans
              (image_closure_subset_closure_image OnePoint.continuous_coe)
          have := hsub hy'
          rwa [hVreg] at this
        · exact interior_maximal subset_closure hW_open
      refine ⟨W, hW_reg, hxV, ?_⟩
      intro y hy
      obtain ⟨z, hzU, hzy⟩ := hVU hy
      exact OnePoint.coe_injective hzy ▸ hzU

/-- If `OnePoint X` has unique sequential limits, then so does `X`. -/
theorem uniqueSequentialLimitsSpace_of_onePoint [UniqueSequentialLimitsSpace (OnePoint X)] :
    UniqueSequentialLimitsSpace X where
  eq_of_tendsto ha hb :=
    OnePoint.coe_injective (UniqueSequentialLimitsSpace.eq_of_tendsto
      (OnePoint.continuous_coe.continuousAt.tendsto.comp ha)
      (OnePoint.continuous_coe.continuousAt.tendsto.comp hb))

/-! ### Counterexample proofs -/

/-- The one-point compactification of a nonempty compact space is disconnected: the image of `X`
and `{∞}` form a nontrivial clopen partition. -/
theorem not_preconnectedSpace_onePoint_of_compact_nonempty [CompactSpace X] [Nonempty X] :
    ¬ PreconnectedSpace (OnePoint X) := by
  intro h
  have h1 : IsOpen (range ((↑) : X → OnePoint X)) := OnePoint.isOpen_range_coe
  have h2 : IsOpen ({(∞ : OnePoint X)} : Set (OnePoint X)) := by
    rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
    have hpre : ((↑) : X → OnePoint X) ⁻¹' {∞} = ∅ := by
      ext x; simp
    rw [hpre, compl_empty]
    exact ⟨isClosed_univ, isCompact_univ⟩
  have hcov : univ ⊆ range ((↑) : X → OnePoint X) ∪ {∞} := by
    intro z _
    induction z using OnePoint.rec with
    | infty => exact Or.inr rfl
    | coe x => exact Or.inl ⟨x, rfl⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hne1 : (univ ∩ range ((↑) : X → OnePoint X)).Nonempty := ⟨x₀, trivial, x₀, rfl⟩
  have hne2 : (univ ∩ ({∞} : Set (OnePoint X))).Nonempty := ⟨∞, trivial, rfl⟩
  obtain ⟨z, -, ⟨x, rfl⟩, hinf⟩ :=
    PreconnectedSpace.isPreconnected_univ _ _ h1 h2 hcov hne1 hne2
  exact OnePoint.coe_ne_infty x hinf

/-- The one-point compactification of the Sierpiński space `Prop` is disconnected. -/
theorem not_preconnectedSpace_onePoint_sierpinski : ¬ PreconnectedSpace (OnePoint Prop) :=
  not_preconnectedSpace_onePoint_of_compact_nonempty

/-- The one-point compactification of a compact space is of second category in itself, because
`∞` is an isolated point. -/
theorem secondCategory_onePoint_of_compact [CompactSpace X] :
    ¬ IsMeagre (univ : Set (OnePoint X)) := by
  have hiso : HasIsolatedPoint (OnePoint X) := by
    refine ⟨∞, ?_⟩
    rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
    have hpre : ((↑) : X → OnePoint X) ⁻¹' {∞} = ∅ := by
      ext x; simp
    rw [hpre, compl_empty]
    exact ⟨isClosed_univ, isCompact_univ⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint

/-- The one-point compactification of the cofinite topology on `ℕ` is of second category. -/
theorem secondCategory_onePoint_cofiniteNat :
    ¬ IsMeagre (univ : Set (OnePoint (CofiniteTopology ℕ))) :=
  secondCategory_onePoint_of_compact

/-- In `LeftRay ⊕ LeftRay`, no nonempty closed subset is compact. -/
private theorem not_isCompact_of_isClosed_nonempty_two_leftRay
    {K : Set (LeftRay ⊕ LeftRay)} (hc : IsClosed K) (hk : IsCompact K) : K = ∅ := by
  by_contra hne
  obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.1 hne
  have aux : ∀ (s : Set LeftRay), IsClosed s → IsCompact s → s.Nonempty → False := by
    intro s hsc hsk ⟨a, ha⟩
    have hcov : s ⊆ ⋃ b : LeftRay, Iio b := fun x _ ↦ by
      obtain ⟨b, hb⟩ := exists_gt x
      exact mem_iUnion.2 ⟨b, hb⟩
    obtain ⟨t, ht⟩ := hsk.elim_finite_subcover (fun b : LeftRay ↦ Iio b)
      (fun b ↦ LeftRay.isOpen_iff.2 (Or.inr ⟨b, rfl⟩)) hcov
    have hbdd : BddAbove (t : Set LeftRay) := LeftRay.bddAbove_of_countable t.countable_toSet
    obtain ⟨m, hm⟩ := hbdd
    obtain ⟨c, hcgt⟩ := exists_gt (max a m)
    have hac : a ≤ c := (le_max_left a m).trans hcgt.le
    have hcs : c ∈ s := by
      have : c ∈ closure ({a} : Set LeftRay) := by
        rw [LeftRay.closure_singleton]; exact hac
      exact (closure_minimal (singleton_subset_iff.2 ha) hsc) this
    obtain ⟨b, hbt, hcb⟩ := mem_iUnion₂.1 (ht hcs)
    have hbm : b ≤ m := hm hbt
    exact not_lt_of_ge ((le_max_right a m).trans' hbm) (hcb.trans' hcgt)
  rcases z with a | a
  · exact aux (Sum.inl ⁻¹' K) (hc.preimage continuous_inl)
      (IsClosedEmbedding.inl.isProperMap.isCompact_preimage hk) ⟨a, hz⟩
  · exact aux (Sum.inr ⁻¹' K) (hc.preimage continuous_inr)
      (IsClosedEmbedding.inr.isProperMap.isCompact_preimage hk) ⟨a, hz⟩

/-- The one-point compactification of `LeftRay ⊕ LeftRay` is ultraconnected: every nonempty
closed set in `LeftRay ⊕ LeftRay` is non-compact, so the only open neighbourhood of `∞` is `univ`,
hence `∞` lies in the closure of every point. -/
theorem ultraconnectedSpace_onePoint_two_leftRay :
    UltraconnectedSpace (OnePoint (LeftRay ⊕ LeftRay)) where
  closure_inter_closure_nonempty x y := by
    have hinf : ∀ z : OnePoint (LeftRay ⊕ LeftRay),
        (∞ : OnePoint (LeftRay ⊕ LeftRay)) ∈ closure {z} := by
      intro z
      rw [mem_closure_iff]
      intro U hU hinfU
      obtain ⟨hc, hk⟩ := (OnePoint.isOpen_iff_of_mem hinfU).1 hU
      have hempty := not_isCompact_of_isClosed_nonempty_two_leftRay hc hk
      have hUuniv : U = univ := by
        ext w
        simp only [mem_univ, iff_true]
        induction w using OnePoint.rec with
        | infty => exact hinfU
        | coe v =>
          by_contra hv
          have : v ∈ (((↑) : (LeftRay ⊕ LeftRay) → OnePoint (LeftRay ⊕ LeftRay)) ⁻¹' U)ᶜ := hv
          rw [hempty] at this
          exact this
      exact ⟨z, hUuniv ▸ trivial, rfl⟩
    exact ⟨∞, hinf x, hinf y⟩

/-! ### Arc connectedness of `OnePoint (ℝ ⊕ ℝ)` -/

/-- The homeomorphism of `OnePoint (ℝ ⊕ ℝ)` swapping the two copies of `ℝ` and fixing `∞`. -/
private def swapHomeo : OnePoint (ℝ ⊕ ℝ) ≃ₜ OnePoint (ℝ ⊕ ℝ) :=
  let f : OnePoint (ℝ ⊕ ℝ) → OnePoint (ℝ ⊕ ℝ) :=
    OnePoint.rec ∞ (fun z ↦ ((Homeomorph.sumComm ℝ ℝ z : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)))
  have hf_inv : Involutive f := fun z ↦ by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v =>
      rcases v with x | y <;> rfl
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases hinf : (∞ : OnePoint (ℝ ⊕ ℝ)) ∈ U
    · have hinf' : (∞ : OnePoint (ℝ ⊕ ℝ)) ∈ f ⁻¹' U := hinf
      rw [OnePoint.isOpen_iff_of_mem hinf] at hU
      rw [OnePoint.isOpen_iff_of_mem hinf']
      have hpre : (((↑) : (ℝ ⊕ ℝ) → OnePoint (ℝ ⊕ ℝ)) ⁻¹' (f ⁻¹' U))ᶜ =
          (Homeomorph.sumComm ℝ ℝ) ⁻¹' (((↑) : (ℝ ⊕ ℝ) → OnePoint (ℝ ⊕ ℝ)) ⁻¹' U)ᶜ := by
        ext v; rfl
      rw [hpre]
      exact ⟨hU.1.preimage (Homeomorph.sumComm ℝ ℝ).continuous,
        (Homeomorph.sumComm ℝ ℝ).isCompact_preimage.2 hU.2⟩
    · have hinf' : (∞ : OnePoint (ℝ ⊕ ℝ)) ∉ f ⁻¹' U := hinf
      rw [OnePoint.isOpen_iff_of_notMem hinf] at hU
      rw [OnePoint.isOpen_iff_of_notMem hinf']
      exact hU.preimage (Homeomorph.sumComm ℝ ℝ).continuous
  { toFun := f
    invFun := f
    left_inv := hf_inv
    right_inv := hf_inv
    continuous_toFun := hf_cont
    continuous_invFun := hf_cont }

/-- An injective path in `OnePoint (ℝ ⊕ ℝ)` from `∞` to `↑(Sum.inl x)`, moving along
`x + (1 - t) / t` for `t ∈ (0, 1]`. -/
private noncomputable def rayLeft (x : ℝ) :
    Path (∞ : OnePoint (ℝ ⊕ ℝ)) ((Sum.inl x : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)) where
  toFun t := if (t : ℝ) = 0 then ∞
    else ((Sum.inl (x + (1 - (t : ℝ)) / (t : ℝ)) : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ))
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have ht_eq : t = 0 := Subtype.ext ht0
      subst ht_eq
      rw [ContinuousAt]
      have h0 : ((0 : unitInterval) : ℝ) = 0 := rfl
      simp only [h0, ↓reduceIte]
      refine (OnePoint.hasBasis_nhds_infty (X := ℝ ⊕ ℝ)).tendsto_right_iff.2 fun K ⟨_, hK⟩ ↦ ?_
      have hK_left : IsCompact (Sum.inl ⁻¹' K : Set ℝ) :=
        IsClosedEmbedding.inl.isProperMap.isCompact_preimage hK
      obtain ⟨M, hM⟩ := hK_left.isBounded.subset_closedBall (0 : ℝ)
      let ε : ℝ := 1 / (max M 0 + |x| + 2)
      have hε_pos : 0 < ε := by positivity
      have hnhds : {s : unitInterval | (s : ℝ) < ε} ∈ 𝓝 (0 : unitInterval) :=
        (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds (by simpa using hε_pos)
      filter_upwards [hnhds] with s hs
      by_cases hs0 : (s : ℝ) = 0
      · simp [hs0]
      · simp only [hs0, ↓reduceIte]
        left
        refine ⟨Sum.inl (x + (1 - (s : ℝ)) / (s : ℝ)), fun hy ↦ ?_, rfl⟩
        have hmem : x + (1 - (s : ℝ)) / (s : ℝ) ∈ Metric.closedBall (0 : ℝ) M := hM hy
        rw [Metric.mem_closedBall, Real.dist_eq, sub_zero] at hmem
        have hs_pos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        have hdiv : max M 0 + |x| + 2 < 1 / (s : ℝ) := by
          rw [lt_div_iff₀ hs_pos]
          have h1 : (s : ℝ) < 1 / (max M 0 + |x| + 2) := hs
          rw [lt_div_iff₀ (by positivity)] at h1
          linarith
        have hge : x + (1 - (s : ℝ)) / (s : ℝ) > M := by
          have hsub : (1 - (s : ℝ)) / (s : ℝ) = 1 / (s : ℝ) - 1 := by
            rw [sub_div, div_self hs0]
          rw [hsub]
          have hxle : -|x| ≤ x := neg_abs_le x
          have hMle : M ≤ max M 0 := le_max_left M 0
          linarith
        have habs : M < |x + (1 - (s : ℝ)) / (s : ℝ)| := lt_of_lt_of_le hge (le_abs_self _)
        linarith
    · have hpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      have hopen : IsOpen {s : unitInterval | (0 : ℝ) < (s : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have hev : ∀ᶠ (s : unitInterval) in 𝓝 t, (s : ℝ) ≠ 0 :=
        Filter.mem_of_superset (hopen.mem_nhds hpos)
          (fun (s : unitInterval) (hs : (0 : ℝ) < (s : ℝ)) ↦ ne_of_gt hs)
      have hc : ContinuousAt (fun s : unitInterval ↦ x + (1 - (s : ℝ)) / (s : ℝ)) t := by
        refine continuousAt_const.add ?_
        exact (continuousAt_const.sub continuous_subtypeVal.continuousAt).div
          continuous_subtypeVal.continuousAt ht0
      have hc' : ContinuousAt
          (fun s : unitInterval ↦
            ((Sum.inl (x + (1 - (s : ℝ)) / (s : ℝ)) : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ))) t :=
        (OnePoint.continuous_coe.comp continuous_inl).continuousAt.comp hc
      exact hc'.congr (hev.mono fun s hs ↦ by simp [hs])
  source' := by simp
  target' := by simp

private theorem rayLeft_injective (x : ℝ) : Injective (rayLeft x) := by
  intro s t hst
  dsimp [rayLeft] at hst
  by_cases hs : (s : ℝ) = 0 <;> by_cases ht : (t : ℝ) = 0
  · exact Subtype.ext (hs.trans ht.symm)
  · simp only [hs, ht, ↓reduceIte] at hst
    exact (OnePoint.coe_ne_infty _ hst.symm).elim
  · simp only [hs, ht, ↓reduceIte] at hst
    exact (OnePoint.coe_ne_infty _ hst).elim
  · simp only [hs, ht, ↓reduceIte] at hst
    have h1 := Sum.inl.inj (OnePoint.coe_injective hst)
    have h2 : (1 - (s : ℝ)) / (s : ℝ) = (1 - (t : ℝ)) / (t : ℝ) := add_left_cancel h1
    rw [sub_div, div_self hs, sub_div, div_self ht] at h2
    have h3 : 1 / (s : ℝ) = 1 / (t : ℝ) := sub_left_inj.1 h2
    simp only [one_div, inv_inj] at h3
    exact Subtype.ext h3

private theorem rayLeft_range (x : ℝ) (t : unitInterval) :
    rayLeft x t = ∞ ∨ ∃ y : ℝ, rayLeft x t = ((Sum.inl y : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)) := by
  dsimp [rayLeft]
  by_cases ht : (t : ℝ) = 0
  · exact Or.inl (by simp [ht])
  · exact Or.inr ⟨x + (1 - (t : ℝ)) / (t : ℝ), by simp [ht]⟩

/-- `OnePoint (ℝ ⊕ ℝ)` is arc connected: two points on the same copy of `ℝ` are joined by a
linear segment, a point and `∞` by `rayLeft` or its mirror image, and points on opposite copies
by concatenating the two rays at `∞`. -/
theorem injectivelyPathConnectedSpace_onePoint_real_sum : InjectivelyPathConnectedSpace (OnePoint
    (ℝ ⊕ ℝ)) where
  exists_injective_path a b hab := by
    have linPath : ∀ (x y : ℝ), x ≠ y →
        ∃ p : Path ((Sum.inl x : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ))
          ((Sum.inl y : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)), Injective p := by
      intro x y hxy
      let p : Path ((Sum.inl x : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ))
          ((Sum.inl y : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)) :=
        { toFun := fun t ↦
            ((Sum.inl ((1 - (t : ℝ)) * x + (t : ℝ) * y) : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ))
          continuous_toFun := (OnePoint.continuous_coe.comp continuous_inl).comp (by fun_prop)
          source' := by simp
          target' := by simp }
      refine ⟨p, fun s t hst ↦ ?_⟩
      have h1 := Sum.inl.inj (OnePoint.coe_injective hst)
      have h2 : ((s : ℝ) - (t : ℝ)) * (y - x) = 0 := by linarith
      rcases mul_eq_zero.1 h2 with hst' | hyx
      · exact Subtype.ext (sub_eq_zero.1 hst')
      · exact (hxy (sub_eq_zero.1 hyx).symm).elim
    have rayR : ∀ (y : ℝ), ∃ p : Path (∞ : OnePoint (ℝ ⊕ ℝ))
        ((Sum.inr y : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)),
        Injective p ∧
          ∀ t, p t = ∞ ∨ ∃ z : ℝ, p t = ((Sum.inr z : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)) := by
      intro y
      let p : Path (∞ : OnePoint (ℝ ⊕ ℝ)) ((Sum.inr y : ℝ ⊕ ℝ) : OnePoint (ℝ ⊕ ℝ)) :=
        (rayLeft y).map swapHomeo.continuous
      refine ⟨p, swapHomeo.injective.comp (rayLeft_injective y), fun t ↦ ?_⟩
      rcases rayLeft_range y t with h | ⟨z, hz⟩
      · left; change swapHomeo (rayLeft y t) = ∞; rw [h]; rfl
      · right; refine ⟨z, ?_⟩; change swapHomeo (rayLeft y t) = _; rw [hz]; rfl
    induction a using OnePoint.rec with
    | infty =>
      induction b using OnePoint.rec with
      | infty => exact (hab rfl).elim
      | coe vb =>
        rcases vb with x | y
        · exact ⟨rayLeft x, rayLeft_injective x⟩
        · obtain ⟨p, hp, _⟩ := rayR y
          exact ⟨p, hp⟩
    | coe va =>
      induction b using OnePoint.rec with
      | infty =>
        rcases va with x | y
        · refine ⟨(rayLeft x).symm, fun s t hst ↦ ?_⟩
          have h1 := rayLeft_injective x hst
          exact Subtype.ext (by
            have := congrArg Subtype.val h1
            dsimp [unitInterval.symm] at this
            linarith)
        · obtain ⟨p, hp, _⟩ := rayR y
          refine ⟨p.symm, fun s t hst ↦ ?_⟩
          have h1 := hp hst
          exact Subtype.ext (by
            have := congrArg Subtype.val h1
            dsimp [unitInterval.symm] at this
            linarith)
      | coe vb =>
        rcases va with x | x <;> rcases vb with y | y
        · exact linPath x y (fun h ↦ hab (by rw [h]))
        · obtain ⟨pR, hpR, hrangeR⟩ := rayR y
          let pL := (rayLeft x).symm
          refine ⟨pL.trans pR, fun s t hst ↦ ?_⟩
          have hpL_inj : Injective pL := fun u v huv ↦ by
            have h1 := rayLeft_injective x huv
            exact Subtype.ext (by
              have := congrArg Subtype.val h1
              dsimp [unitInterval.symm] at this
              linarith)
          have htrans_eval (u : unitInterval) :
              (pL.trans pR) u =
                if hu : (u : ℝ) ≤ 1 / 2 then pL ⟨2 * u, by
                  exact ⟨by linarith [u.property.1], by linarith⟩⟩
                else pR ⟨2 * u - 1, by
                  exact ⟨by linarith, by linarith [u.property.2]⟩⟩ := Path.trans_apply pL pR u
          rw [htrans_eval s, htrans_eval t] at hst
          split_ifs at hst with hs ht ht
          · have h1 := hpL_inj hst
            have h2 := congrArg Subtype.val h1
            dsimp at h2
            exact Subtype.ext (by linarith)
          · set us : unitInterval := ⟨2 * s, ⟨by linarith [s.property.1], by linarith⟩⟩
            set vt : unitInterval := ⟨2 * t - 1, ⟨by linarith, by linarith [t.property.2]⟩⟩
            have hinfL : pL us = ∞ := by
              rcases rayLeft_range x (unitInterval.symm us) with h | ⟨z₁, hz₁⟩
              · exact h
              · rcases hrangeR vt with h' | ⟨z₂, hz₂⟩
                · exact hst.trans h'
                · exfalso
                  have := OnePoint.coe_injective (hz₁.symm.trans (hst.trans hz₂))
                  exact Sum.inl_ne_inr this
            have hu1 : us = 1 := by
              apply hpL_inj
              rw [hinfL, pL.target]
            have hv0 : vt = 0 := by
              apply hpR
              rw [← hst, hinfL, pR.source]
            have hs_val : (s : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hu1; dsimp [us] at this; linarith
            have ht_val : (t : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hv0; dsimp [vt] at this; linarith
            exact Subtype.ext (hs_val.trans ht_val.symm)
          · set us : unitInterval := ⟨2 * s - 1, ⟨by linarith, by linarith [s.property.2]⟩⟩
            set vt : unitInterval := ⟨2 * t, ⟨by linarith [t.property.1], by linarith⟩⟩
            have hinfR : pR us = ∞ := by
              rcases hrangeR us with h | ⟨z₁, hz₁⟩
              · exact h
              · rcases rayLeft_range x (unitInterval.symm vt) with h' | ⟨z₂, hz₂⟩
                · exact hst.trans h'
                · exfalso
                  have := OnePoint.coe_injective (hz₁.symm.trans (hst.trans hz₂))
                  exact Sum.inr_ne_inl this
            have hu0 : us = 0 := by
              apply hpR
              rw [hinfR, pR.source]
            have hv1 : vt = 1 := by
              apply hpL_inj
              rw [← hst, hinfR, pL.target]
            have hs_val : (s : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hu0; dsimp [us] at this; linarith
            have ht_val : (t : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hv1; dsimp [vt] at this; linarith
            exact Subtype.ext (hs_val.trans ht_val.symm)
          · have h1 := hpR hst
            have h2 := congrArg Subtype.val h1
            dsimp at h2
            exact Subtype.ext (by linarith)
        · obtain ⟨pR, hpR, hrangeR⟩ := rayR x
          let pL := rayLeft y
          refine ⟨pR.symm.trans pL, fun s t hst ↦ ?_⟩
          have hpR_symm_inj : Injective pR.symm := fun u v huv ↦ by
            have h1 := hpR huv
            exact Subtype.ext (by
              have := congrArg Subtype.val h1
              dsimp [unitInterval.symm] at this
              linarith)
          have htrans_eval (u : unitInterval) :
              (pR.symm.trans pL) u =
                if hu : (u : ℝ) ≤ 1 / 2 then pR.symm ⟨2 * u, by
                  exact ⟨by linarith [u.property.1], by linarith⟩⟩
                else pL ⟨2 * u - 1, by
                  exact ⟨by linarith, by linarith [u.property.2]⟩⟩ := Path.trans_apply pR.symm pL u
          rw [htrans_eval s, htrans_eval t] at hst
          split_ifs at hst with hs ht ht
          · have h1 := hpR_symm_inj hst
            have h2 := congrArg Subtype.val h1
            dsimp at h2
            exact Subtype.ext (by linarith)
          · set us : unitInterval := ⟨2 * s, ⟨by linarith [s.property.1], by linarith⟩⟩
            set vt : unitInterval := ⟨2 * t - 1, ⟨by linarith, by linarith [t.property.2]⟩⟩
            have hinfR : pR.symm us = ∞ := by
              rcases hrangeR (unitInterval.symm us) with h | ⟨z₁, hz₁⟩
              · exact h
              · rcases rayLeft_range y vt with h' | ⟨z₂, hz₂⟩
                · exact hst.trans h'
                · exfalso
                  have := OnePoint.coe_injective (hz₁.symm.trans (hst.trans hz₂))
                  exact Sum.inr_ne_inl this
            have hu1 : us = 1 := by
              apply hpR_symm_inj
              rw [hinfR, pR.symm.target]
            have hv0 : vt = 0 := by
              apply rayLeft_injective y
              rw [← hst, hinfR, pL.source]
            have hs_val : (s : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hu1; dsimp [us] at this; linarith
            have ht_val : (t : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hv0; dsimp [vt] at this; linarith
            exact Subtype.ext (hs_val.trans ht_val.symm)
          · set us : unitInterval := ⟨2 * s - 1, ⟨by linarith, by linarith [s.property.2]⟩⟩
            set vt : unitInterval := ⟨2 * t, ⟨by linarith [t.property.1], by linarith⟩⟩
            have hinfL : pL us = ∞ := by
              rcases rayLeft_range y us with h | ⟨z₁, hz₁⟩
              · exact h
              · rcases hrangeR (unitInterval.symm vt) with h' | ⟨z₂, hz₂⟩
                · exact hst.trans h'
                · exfalso
                  have := OnePoint.coe_injective (hz₁.symm.trans (hst.trans hz₂))
                  exact Sum.inl_ne_inr this
            have hu0 : us = 0 := by
              apply rayLeft_injective y
              rw [hinfL, pL.source]
            have hv1 : vt = 1 := by
              apply hpR_symm_inj
              rw [← hst, hinfL, pR.symm.target]
            have hs_val : (s : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hu0; dsimp [us] at this; linarith
            have ht_val : (t : ℝ) = 1 / 2 := by
              have := congrArg Subtype.val hv1; dsimp [vt] at this; linarith
            exact Subtype.ext (hs_val.trans ht_val.symm)
          · have h1 := rayLeft_injective y hst
            have h2 := congrArg Subtype.val h1
            dsimp at h2
            exact Subtype.ext (by linarith)
        · obtain ⟨p, hp⟩ := linPath x y (fun h ↦ hab (by rw [h]))
          exact ⟨p.map swapHomeo.continuous, swapHomeo.injective.comp hp⟩

/-! ### Coherence counterexample: exposed Wilansky ultrafilter space -/

section WilanskyCoherence

/-- Free ultrafilters on `ℕ`. -/
abbrev WFree := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}

/-- Labels for the non-isolated points of the Wilansky coherence space. -/
abbrev WLabel := Option (WFree × ℕ)

/-- An exposed copy of Wilansky's ultrafilter space `ℕ ∪ {ω₀} ∪ (𝒰_∞ × ℕ)` used to show that
one-point compactification does not preserve coherence. -/
def WilanskyCoherenceSpace : Type := ℕ ⊕ WLabel

/-- Natural-number point in `WilanskyCoherenceSpace`. -/
def wNat : ℕ → WilanskyCoherenceSpace := Sum.inl

/-- Limit point in `WilanskyCoherenceSpace`. -/
def wTip : WLabel → WilanskyCoherenceSpace := Sum.inr

/-- Trace filter on `ℕ` associated to each limit point. -/
def wTraceFilter : WLabel → Filter ℕ
  | Option.none => cofinite
  | Option.some (u, _) => u.val

instance : Nonempty WilanskyCoherenceSpace := ⟨wNat 0⟩

instance : TopologicalSpace WilanskyCoherenceSpace where
  IsOpen V := ∀ b, wTip b ∈ V → wNat ⁻¹' V ∈ wTraceFilter b
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hV hW b h := inter_mem (hV b h.1) (hW b h.2)
  isOpen_sUnion Vs h b hb := by
    obtain ⟨V, hV, ht⟩ := hb
    exact mem_of_superset (h V hV b ht) (preimage_mono (subset_sUnion_of_mem hV))

private def wWindow (b : WLabel) (S : Set ℕ) : Set WilanskyCoherenceSpace :=
  insert (wTip b) (wNat '' S)

private theorem wTip_window {b c : WLabel} {S : Set ℕ} :
    wTip c ∈ wWindow b S ↔ c = b := by
  change (Sum.inr c : ℕ ⊕ WLabel) ∈ insert (Sum.inr b) (Sum.inl '' S) ↔ c = b
  simp

private theorem wNat_window {b : WLabel} {S : Set ℕ} {n : ℕ} :
    wNat n ∈ wWindow b S ↔ n ∈ S := by
  change (Sum.inl n : ℕ ⊕ WLabel) ∈ insert (Sum.inr b) (Sum.inl '' S) ↔ n ∈ S
  simp

private theorem wOpen_window (b : WLabel) {S : Set ℕ} (hS : S ∈ wTraceFilter b) :
    IsOpen (wWindow b S) := by
  intro c hc
  obtain rfl := wTip_window.mp hc
  simpa only [show wNat ⁻¹' wWindow c S = S from Set.ext fun _ ↦ wNat_window] using hS

private theorem wFinite_tips_of_isCompact {K : Set WilanskyCoherenceSpace} (hK : IsCompact K) :
    (wTip ⁻¹' K).Finite := by
  have hcov : K ⊆ ⋃ l : WLabel, wWindow l univ := by
    rintro (n | l) _
    · exact mem_iUnion.2 ⟨Option.none, wNat_window.2 trivial⟩
    · exact mem_iUnion.2 ⟨l, wTip_window.2 rfl⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover _ (fun l ↦ wOpen_window l univ_mem) hcov
  refine s.finite_toSet.subset fun l hl ↦ ?_
  obtain ⟨l', hl's, hmem⟩ := mem_iUnion₂.1 (hs hl)
  rwa [wTip_window.1 hmem]

private theorem wFinite_nat_of_isCompact_not_mem_none {K : Set WilanskyCoherenceSpace}
    (hK : IsCompact K) (hnone : wTip Option.none ∉ K) : (wNat ⁻¹' K).Finite := by
  classical
  have hS : (wTip ⁻¹' K).Finite := wFinite_tips_of_isCompact hK
  by_contra hinf
  have hex : ∀ (F : Finset WFree) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ ∀ u ∈ F, B ∉ u.val := by
    intro F
    induction F using Finset.induction_on with
    | empty => intro A hA; exact ⟨A, Subset.rfl, hA, by simp⟩
    | @insert u F hu ih =>
      intro A hA
      obtain ⟨B, hBA, hBinf, hBF⟩ := ih A hA
      obtain ⟨C, hCB, hCinf, hCu⟩ :=
        TopologyByExample.exists_infinite_subset_notMem hBinf u.val
      refine ⟨C, hCB.trans hBA, hCinf, fun v hv ↦ ?_⟩
      rcases Finset.mem_insert.1 hv with rfl | hvF
      · exact hCu
      · intro hCv
        exact hBF v hvF (v.val.sets_of_superset hCv hCB)
  let F : Finset WFree := hS.toFinset.biUnion fun l ↦
    match l with
    | Option.none => ∅
    | Option.some p => {p.1}
  obtain ⟨B, hBK, hBinf, hBF⟩ := hex F (wNat ⁻¹' K) hinf
  let U : Option ℕ → Set WilanskyCoherenceSpace
    | Option.none => ⋃ l ∈ hS.toFinset, wWindow l Bᶜ
    | Option.some n => {wNat n}
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | n)
    · refine isOpen_biUnion fun l hl ↦ wOpen_window l ?_
      have hlK : wTip l ∈ K := hS.mem_toFinset.1 hl
      cases l with
      | none => exact (hnone hlK).elim
      | some p =>
        have hpF : p.1 ∈ F :=
          Finset.mem_biUnion.2 ⟨Option.some p, hl, Finset.mem_singleton_self _⟩
        exact Ultrafilter.compl_mem_iff_notMem.2 (hBF p.1 hpF)
    · intro l hl; exact (Sum.inr_ne_inl (mem_singleton_iff.1 hl)).elim
  have hcov : K ⊆ ⋃ i, U i := by
    rintro (n | l) hx
    · exact mem_iUnion.2 ⟨Option.some n, mem_singleton _⟩
    · exact mem_iUnion.2
        ⟨Option.none, mem_iUnion₂.2 ⟨l, hS.mem_toFinset.2 hx, wTip_window.2 rfl⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  have hBfin : B.Finite := by
    have hinj : InjOn (Option.some : ℕ → Option ℕ)
        ((Option.some : ℕ → Option ℕ) ⁻¹' (t : Set (Option ℕ))) :=
      fun _ _ _ _ hab ↦ Option.some.inj hab
    refine (t.finite_toSet.preimage hinj).subset ?_
    intro n hnB
    have hnK : wNat n ∈ K := hBK hnB
    obtain ⟨i, hit, hni⟩ := mem_iUnion₂.1 (ht hnK)
    rcases i with _ | m
    · obtain ⟨l, _, hwl⟩ := mem_iUnion₂.1 hni
      exact (wNat_window.1 hwl hnB).elim
    · have hnm : n = m := Sum.inl.inj (mem_singleton_iff.1 hni)
      subst hnm
      exact hit
  exact hBinf hBfin

/-- `WilanskyCoherenceSpace` is coherent: the intersection of any two compact subsets is
compact. -/
theorem coherentSpace_wilanskyCoherence : CoherentSpace WilanskyCoherenceSpace where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ _ := by
    have htip : (wTip ⁻¹' (K₁ ∩ K₂)).Finite :=
      (wFinite_tips_of_isCompact hK₁).subset (preimage_mono inter_subset_left)
    by_cases hnone : wTip Option.none ∈ K₁ ∩ K₂
    · rw [isCompact_iff_finite_subcover]
      intro ι U hUo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hnone)
      have hmiss : (wNat ⁻¹' U i₀)ᶜ.Finite := mem_cofinite.1 (hUo i₀ Option.none hi₀)
      have hrem : ((K₁ ∩ K₂) \ U i₀).Finite := by
        have hsub : (K₁ ∩ K₂) \ U i₀ ⊆
            (wNat '' (wNat ⁻¹' U i₀)ᶜ) ∪ (wTip '' (wTip ⁻¹' (K₁ ∩ K₂))) := by
          rintro (n | l) ⟨hx, hxn⟩
          · exact Or.inl ⟨n, hxn, rfl⟩
          · exact Or.inr ⟨l, hx, rfl⟩
        exact ((hmiss.image wNat).union (htip.image wTip)).subset hsub
      classical
      have hrem_cov : ∀ x ∈ (K₁ ∩ K₂) \ U i₀, ∃ i, x ∈ U i :=
        fun x hx ↦ mem_iUnion.1 (hcov hx.1)
      choose f hf using hrem_cov
      let s : Finset ι := insert i₀
        (hrem.toFinset.attach.image fun x ↦ f x.val (hrem.mem_toFinset.1 x.property))
      refine ⟨s, fun x hx ↦ ?_⟩
      by_cases hxi : x ∈ U i₀
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hxi⟩
      · have hxrem : x ∈ (K₁ ∩ K₂) \ U i₀ := ⟨hx, hxi⟩
        refine mem_iUnion₂.2 ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
        exact Finset.mem_image.2
          ⟨⟨x, hrem.mem_toFinset.2 hxrem⟩, Finset.mem_attach _ _, rfl⟩
    · have hnat : (wNat ⁻¹' (K₁ ∩ K₂)).Finite := by
        by_cases h1 : wTip Option.none ∈ K₁
        · have h2 : wTip Option.none ∉ K₂ := fun h2 ↦ hnone ⟨h1, h2⟩
          exact (wFinite_nat_of_isCompact_not_mem_none hK₂ h2).subset
            (preimage_mono inter_subset_right)
        · exact (wFinite_nat_of_isCompact_not_mem_none hK₁ h1).subset
            (preimage_mono inter_subset_left)
      have hfin : (K₁ ∩ K₂).Finite := by
        have hsub : K₁ ∩ K₂ ⊆
            (wNat '' (wNat ⁻¹' (K₁ ∩ K₂))) ∪ (wTip '' (wTip ⁻¹' (K₁ ∩ K₂))) := by
          rintro (n | l) hx
          · exact Or.inl ⟨n, hx, rfl⟩
          · exact Or.inr ⟨l, hx, rfl⟩
        exact ((hnat.image wNat).union (htip.image wTip)).subset hsub
      exact hfin.isCompact

/-- Every closed compact subset of `WilanskyCoherenceSpace` meets `ℕ` finitely. -/
private theorem wFinite_trace {K : Set WilanskyCoherenceSpace} (hc : IsClosed K)
    (hk : IsCompact K) : (wNat ⁻¹' K).Finite := by
  classical
  by_contra h
  let A := wNat ⁻¹' K
  have hz : NeBot (cofinite ⊓ 𝓟 A) :=
    frequently_mem_iff_neBot.mp (Set.Infinite.frequently_cofinite h)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 A)
  let F : WFree := ⟨u, hu.trans inf_le_left⟩
  have huA : A ∈ u := le_principal_iff.mp (hu.trans inf_le_right)
  have hK (n : ℕ) : wTip (Option.some (F, n)) ∈ K := by
    by_contra hn
    exact (Ultrafilter.compl_mem_iff_notMem.mp (hc.isOpen_compl (Option.some (F, n)) hn)) huA
  have hfin : (wTip ⁻¹' K).Finite := wFinite_tips_of_isCompact hk
  have hf : (range (fun n : ℕ ↦ (Option.some (F, n) : WLabel))).Finite := hfin.subset (by
    rintro _ ⟨n, rfl⟩; exact hK n)
  exact (infinite_range_of_injective (f := fun n : ℕ ↦ (Option.some (F, n) : WLabel)) (by
    intro n m hnm; simpa using hnm)) hf

/-- The one-point compactification of `WilanskyCoherenceSpace` is not coherent:
`Q₁ = ℕ ∪ {ω₀}` and `Q₂ = (OnePoint WilanskyCoherenceSpace) \ {ω₀}` are compact open (hence
saturated) subsets whose intersection `ℕ` is an infinite discrete open set and thus not
compact. -/
theorem not_coherentSpace_onePoint_wilanskyCoherence :
    ¬ CoherentSpace (OnePoint WilanskyCoherenceSpace) := by
  intro hcoh
  have hT1_space : T1Space WilanskyCoherenceSpace := by
    refine ⟨fun x ↦ ?_⟩
    rcases x with n | l
    · rw [← isOpen_compl_iff]
      intro c _
      have hle : wTraceFilter c ≤ cofinite := by
        cases c with
        | none => exact le_rfl
        | some p => exact p.1.property
      apply hle
      have hc : ({n}ᶜ : Set ℕ) ∈ cofinite := (finite_singleton n).compl_mem_cofinite
      convert hc using 1
      ext i
      change (Sum.inl i : ℕ ⊕ WLabel) ≠ Sum.inl n ↔ i ≠ n
      simp
    · rw [← isOpen_compl_iff]
      intro c _
      change wNat ⁻¹' ({wTip l}ᶜ : Set WilanskyCoherenceSpace) ∈ wTraceFilter c
      have : wNat ⁻¹' ({wTip l}ᶜ : Set WilanskyCoherenceSpace) = univ := by
        ext i
        change (Sum.inl i : ℕ ⊕ WLabel) ≠ Sum.inr l ↔ True
        simp
      rw [this]
      exact univ_mem
  have hT1_op : T1Space (OnePoint WilanskyCoherenceSpace) :=
    (t1Space_onePoint_iff (X := WilanskyCoherenceSpace)).2 hT1_space
  let Q₁ : Set (OnePoint WilanskyCoherenceSpace) :=
    ((↑) : WilanskyCoherenceSpace → OnePoint WilanskyCoherenceSpace) '' wWindow Option.none univ
  let Q₂ : Set (OnePoint WilanskyCoherenceSpace) :=
    {((wTip Option.none : WilanskyCoherenceSpace) : OnePoint WilanskyCoherenceSpace)}ᶜ
  have hQ₁_open : IsOpen Q₁ :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (wOpen_window Option.none univ_mem)
  have hQ₂_open : IsOpen Q₂ := isClosed_singleton.isOpen_compl
  have hQ₁_comp : IsCompact Q₁ := by
    refine IsCompact.image ?_ OnePoint.continuous_coe
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (wTip_window.2 rfl))
    have hmiss : (wNat ⁻¹' U i₀)ᶜ.Finite := mem_cofinite.1 (hUo i₀ Option.none hi₀)
    have hrem : (wWindow Option.none univ \ U i₀).Finite := by
      have hsub : wWindow Option.none univ \ U i₀ ⊆ wNat '' (wNat ⁻¹' U i₀)ᶜ := by
        rintro x ⟨hx, hxn⟩
        rcases hx with rfl | ⟨n, -, rfl⟩
        · exact (hxn hi₀).elim
        · exact ⟨n, hxn, rfl⟩
      exact (hmiss.image wNat).subset hsub
    classical
    have hrem_cov : ∀ x ∈ wWindow Option.none univ \ U i₀, ∃ i, x ∈ U i :=
      fun x hx ↦ mem_iUnion.1 (hcov hx.1)
    choose f hf using hrem_cov
    let s : Finset ι := insert i₀
      (hrem.toFinset.attach.image fun x ↦ f x.val (hrem.mem_toFinset.1 x.property))
    refine ⟨s, fun x hx ↦ ?_⟩
    by_cases hxi : x ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hxi⟩
    · have hxrem : x ∈ wWindow Option.none univ \ U i₀ := ⟨hx, hxi⟩
      refine mem_iUnion₂.2 ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
      exact Finset.mem_image.2
        ⟨⟨x, hrem.mem_toFinset.2 hxrem⟩, Finset.mem_attach _ _, rfl⟩
  have hQ₂_comp : IsCompact Q₂ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hinfQ₂ : (∞ : OnePoint WilanskyCoherenceSpace) ∈ Q₂ := (OnePoint.coe_ne_infty _).symm
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hinfQ₂)
    obtain ⟨hKc, hKk⟩ := (OnePoint.isOpen_iff_of_mem hi₀).1 (hUo i₀)
    set K : Set WilanskyCoherenceSpace :=
      (((↑) : WilanskyCoherenceSpace → OnePoint WilanskyCoherenceSpace) ⁻¹' U i₀)ᶜ
    have hKfin : K.Finite := by
      have h1 : (wNat ⁻¹' K).Finite := wFinite_trace hKc hKk
      have h2 : (wTip ⁻¹' K).Finite := wFinite_tips_of_isCompact hKk
      have hsub : K ⊆ (wNat '' (wNat ⁻¹' K)) ∪ (wTip '' (wTip ⁻¹' K)) := by
        rintro (n | l) hx
        · exact Or.inl ⟨n, hx, rfl⟩
        · exact Or.inr ⟨l, hx, rfl⟩
      exact ((h1.image wNat).union (h2.image wTip)).subset hsub
    have hrem : (Q₂ \ U i₀).Finite := by
      have hsub : Q₂ \ U i₀ ⊆
          ((↑) : WilanskyCoherenceSpace → OnePoint WilanskyCoherenceSpace) '' K := by
        intro z ⟨_, hzn⟩
        induction z using OnePoint.rec with
        | infty => exact (hzn hi₀).elim
        | coe x => exact ⟨x, hzn, rfl⟩
      exact (hKfin.image _).subset hsub
    classical
    have hrem_cov : ∀ x ∈ Q₂ \ U i₀, ∃ i, x ∈ U i :=
      fun x hx ↦ mem_iUnion.1 (hcov hx.1)
    choose f hf using hrem_cov
    let s : Finset ι := insert i₀
      (hrem.toFinset.attach.image fun x ↦ f x.val (hrem.mem_toFinset.1 x.property))
    refine ⟨s, fun x hx ↦ ?_⟩
    by_cases hxi : x ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hxi⟩
    · have hxrem : x ∈ Q₂ \ U i₀ := ⟨hx, hxi⟩
      refine mem_iUnion₂.2 ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
      exact Finset.mem_image.2
        ⟨⟨x, hrem.mem_toFinset.2 hxrem⟩, Finset.mem_attach _ _, rfl⟩
  have hinter : IsCompact (Q₁ ∩ Q₂) :=
    hcoh.isCompact_inter Q₁ Q₂ hQ₁_comp (IsOpen.isSaturated hQ₁_open)
      hQ₂_comp (IsOpen.isSaturated hQ₂_open)
  have hopen_n (n : ℕ) :
      IsOpen ({((wNat n : WilanskyCoherenceSpace) : OnePoint WilanskyCoherenceSpace)} :
        Set (OnePoint WilanskyCoherenceSpace)) := by
    have h1 : IsOpen ({wNat n} : Set WilanskyCoherenceSpace) := fun l hl ↦
      (Sum.inr_ne_inl (mem_singleton_iff.1 hl)).elim
    simpa [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap _ h1
  have hcov : Q₁ ∩ Q₂ ⊆
      ⋃ n : ℕ, {((wNat n : WilanskyCoherenceSpace) : OnePoint WilanskyCoherenceSpace)} := by
    rintro z ⟨⟨x, hx, rfl⟩, hxQ₂⟩
    rcases hx with rfl | ⟨n, -, rfl⟩
    · exact (hxQ₂ rfl).elim
    · exact mem_iUnion.2 ⟨n, rfl⟩
  obtain ⟨s, hs⟩ := hinter.elim_finite_subcover _ hopen_n hcov
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset s
  have hmem : ((wNat m : WilanskyCoherenceSpace) : OnePoint WilanskyCoherenceSpace) ∈ Q₁ ∩ Q₂ :=
    ⟨⟨wNat m, wNat_window.2 trivial, rfl⟩, fun h ↦ Sum.inl_ne_inr (OnePoint.coe_injective h)⟩
  obtain ⟨n, hns, hmn⟩ := mem_iUnion₂.1 (hs hmem)
  have heq : m = n := Sum.inl.inj (OnePoint.coe_injective (mem_singleton_iff.1 hmn))
  exact hm (heq ▸ hns)

end WilanskyCoherence

end TopologyByExample.CoreOnePointTransfers

end

end _Consolidated_001

-- Source: TopologyByExample.Operators.OpenExtension
section _Consolidated_002

/-!
# The open extension of a space

The *open extension* of a topological space `X` is `X` with one new point `p` adjoined, whose
open sets are the open sets of `X` together with the whole space. Equivalently, a set is open if
its trace on `X` is open and it is the whole space as soon as it contains `p`.

So the only neighbourhood of the new point is the whole space, and the new point is closed. `X`
sits inside the open extension as an open subspace, dense when `X` is nonempty, and the closed
sets are the empty set and the sets containing the new point whose trace on `X` is closed. Every
point specialises to the new point, so the new point lies in the closure of every nonempty set:
the open extension is compact and ultraconnected, whatever `X` is.

The name records that `X` is an open subspace of its open extension, and that the open sets other
than the whole space are exactly the open sets of `X`. The companion construction is
`TopologyByExample.ClosedExtension`, where the new point is open and lies in every nonempty open
set, and `X` is a closed subspace. The excluded point topologies are the open extensions of
discrete spaces.

## Main definitions

* `TopologyByExample.OpenExtension X`: the open extension of `X`, with its topology.
* `TopologyByExample.OpenExtension.point`: the new point.
* `TopologyByExample.OpenExtension.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.OpenExtension.isOpen_iff`, `TopologyByExample.OpenExtension.isClosed_iff`:
  the open and the closed sets.
* `TopologyByExample.OpenExtension.isOpenEmbedding_some`: `X` is an open subspace, and
  `TopologyByExample.OpenExtension.denseRange_some`: a dense one if `X` is nonempty.
* `TopologyByExample.OpenExtension.nhds_point`: the only neighbourhood of the new point is the
  whole space, so every sequence converges to it
  (`TopologyByExample.OpenExtension.tendsto_nhds_point`);
  `TopologyByExample.OpenExtension.nhds_some`: the neighbourhoods of a point of `X` are those
  in `X`.
* `TopologyByExample.OpenExtension.isClosed_singleton_point`,
  `TopologyByExample.OpenExtension.point_mem_closure`: the new point is closed and lies in the
  closure of every nonempty set.
* `TopologyByExample.OpenExtension.specializes_point`,
  `TopologyByExample.OpenExtension.point_specializes_iff`,
  `TopologyByExample.OpenExtension.some_specializes_some_iff`: the specialisation order is that
  of `X` with the new point added on top.
* `TopologyByExample.OpenExtension.instCompactSpace`,
  `TopologyByExample.OpenExtension.instUltraconnectedSpace`: the open extension of any space is
  compact and ultraconnected.
* `TopologyByExample.OpenExtension.t0Space_iff`,
  `TopologyByExample.OpenExtension.alexandrovDiscrete_iff`: it is T₀, or Alexandrov, exactly when
  `X` is; `TopologyByExample.OpenExtension.not_t1Space`: it is not T₁ if `X` is nonempty.

## Transfer theorems

How the properties of the open extension `X*` depend on those of `X`:

* Whatever `X` is, `X*` is compact (so Lindelöf, σ-compact, countably compact, weakly locally
  compact, locally relatively compact, paracompact and countably paracompact), sequentially compact
  and limit point compact, and ultraconnected (so path connected, connected, strongly connected,
  pseudocompact and normal).
* `X*` is first countable, second countable, separable, satisfies the countable chain condition,
  or is locally connected, locally path connected, hyperconnected, scattered, completely normal or
  hereditarily connected, exactly when `X` is. If `X` is nonempty, `X*` is of second category
  exactly when `X` is. `X*` is extremally disconnected exactly when `X` is hyperconnected.
* If `X` is nonempty, `X*` is not R₀ (so not T₁, Hausdorff, Urysohn, functionally Hausdorff,
  regular, completely regular, perfectly normal, metrizable, completely metrizable or discrete),
  not totally disconnected, totally separated, zero-dimensional or totally path disconnected, and
  not indiscrete.
* Semiregularity: if `X*` is semiregular so is `X`; if `X` is regular and not hyperconnected then
  `X*` is semiregular; if `X` is nonempty and hyperconnected then `X*` is not semiregular.

## References

The construction is the open extension of Steen and Seebach, *Counterexamples in Topology*,
Example 16, item 8.

## Tags

open extension, excluded point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The open extension of `X`: `X` with one new point adjoined, whose open sets are the open sets
of `X` and the whole space. The topology is the instance `OpenExtension.instTopologicalSpace`. -/
def OpenExtension (X : Type*) : Type _ := Option X

namespace OpenExtension

variable {X : Type*}

/-- The new point of the open extension. -/
@[match_pattern] def point : OpenExtension X := Option.none

/-- The inclusion of `X` in its open extension. -/
@[coe, match_pattern] def some : X → OpenExtension X := Option.some

/-- The points of `X` are points of its open extension. -/
instance : CoeTC X (OpenExtension X) := ⟨some⟩

/-- The open extension always has a point, the new one. -/
instance : Inhabited (OpenExtension X) := ⟨point⟩

/-- Recursor for `OpenExtension` using the forms `point` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : OpenExtension X → Sort*} (point : C point) (coe : ∀ x : X, C x) :
    ∀ z : OpenExtension X, C z
  | Option.none => point
  | Option.some x => coe x

/-- The inclusion of `X` in its open extension is injective. -/
theorem some_injective : Function.Injective (some : X → OpenExtension X) :=
  Option.some_injective X

/-- Two points of `X` are equal in the open extension if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : OpenExtension X) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of `X` is not the new point. -/
@[simp]
theorem some_ne_point (x : X) : (x : OpenExtension X) ≠ point :=
  nofun

/-- The new point is not a point of `X`. -/
@[simp]
theorem point_ne_some (x : X) : point ≠ (x : OpenExtension X) :=
  nofun

/-- The points of `X` are exactly the points other than the new one. -/
theorem range_some : range (some : X → OpenExtension X) = {point}ᶜ := by
  ext z
  cases z with
  | point => simp
  | coe x => simp

/-- The trace on `X` of the image of a set of `X` is the set. -/
@[simp]
theorem preimage_some_image_some (s : Set X) :
    some ⁻¹' (some '' s : Set (OpenExtension X)) = s :=
  some_injective.preimage_image s

/-- A set not containing the new point is the image of its trace on `X`. -/
theorem image_some_preimage_some {s : Set (OpenExtension X)} (hs : point ∉ s) :
    some '' (some ⁻¹' s) = s := by
  rw [image_preimage_eq_inter_range, range_some, inter_eq_left]
  exact fun z hz hzp ↦ hs (mem_singleton_iff.1 hzp ▸ hz)

/-- The open extension of a countable type is countable. -/
instance [Countable X] : Countable (OpenExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The open extension of an uncountable type is uncountable. -/
instance [Uncountable X] : Uncountable (OpenExtension X) :=
  some_injective.uncountable

/-- The open extension of a nonempty type has two points. -/
instance [Nonempty X] : Nontrivial (OpenExtension X) :=
  ⟨⟨point, some (Classical.arbitrary X), point_ne_some _⟩⟩

/-- The open extension of `X` is countable if and only if `X` is. -/
theorem countable_iff : Countable (OpenExtension X) ↔ Countable X :=
  ⟨fun _ ↦ some_injective.countable, fun _ ↦ inferInstance⟩

variable [TopologicalSpace X]

/-- The topology of the open extension: a set is open if its trace on `X` is open and it is the
whole space whenever it contains the new point. -/
instance instTopologicalSpace : TopologicalSpace (OpenExtension X) where
  IsOpen s := IsOpen (some ⁻¹' s) ∧ (point ∈ s → s = univ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ rfl⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, fun ⟨hps, hpt⟩ ↦ by rw [hs.2 hps, ht.2 hpt, inter_univ]⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨s, hs, hp⟩ ↦ eq_univ_of_univ_subset ((hS s hs).2 hp ▸ subset_sUnion_of_mem hs)⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (hS s hs).1

/-- A set is open if and only if its trace on `X` is open and, if it contains the new point, it is
the whole space. -/
theorem isOpen_iff {s : Set (OpenExtension X)} :
    IsOpen s ↔ IsOpen (some ⁻¹' s) ∧ (point ∈ s → s = univ) :=
  Iff.rfl

/-- A set not containing the new point is open if and only if its trace on `X` is open. -/
theorem isOpen_iff_of_point_notMem {s : Set (OpenExtension X)} (hs : point ∉ s) :
    IsOpen s ↔ IsOpen (some ⁻¹' s) :=
  ⟨And.left, fun h ↦ ⟨h, fun hp ↦ absurd hp hs⟩⟩

/-- An open set containing the new point is the whole space. -/
theorem eq_univ_of_isOpen_of_point_mem {s : Set (OpenExtension X)} (hs : IsOpen s)
    (hp : point ∈ s) : s = univ :=
  hs.2 hp

/-- The image of an open set of `X` is open. -/
theorem isOpen_image_some {U : Set X} (hU : IsOpen U) :
    IsOpen (some '' U : Set (OpenExtension X)) :=
  (isOpen_iff_of_point_notMem (by simp)).2 (by simpa using hU)

/-- The points of `X` form an open set. -/
theorem isOpen_range_some : IsOpen (range (some : X → OpenExtension X)) := by
  simpa using isOpen_image_some (X := X) isOpen_univ

/-- The new point is closed. -/
theorem isClosed_singleton_point : IsClosed ({point} : Set (OpenExtension X)) := by
  rw [← isOpen_compl_iff, ← range_some]
  exact isOpen_range_some

/-- A set is closed if and only if its trace on `X` is closed and, if it is nonempty, it contains
the new point. -/
theorem isClosed_iff {s : Set (OpenExtension X)} :
    IsClosed s ↔ IsClosed (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, isOpen_compl_iff, mem_compl_iff,
    compl_eq_univ_sdiff, sdiff_eq_left, univ_disjoint, ← not_imp_not, not_not,
    ← not_nonempty_iff_eq_empty, not_not]

/-- A nonempty closed set contains the new point. -/
theorem point_mem_of_isClosed {s : Set (OpenExtension X)} (hs : IsClosed s) (hne : s.Nonempty) :
    point ∈ s :=
  (isClosed_iff.1 hs).2 hne

/-- The inclusion of `X` in its open extension is continuous. -/
theorem continuous_some : Continuous (some : X → OpenExtension X) :=
  ⟨fun _ hs ↦ hs.1⟩

/-- The inclusion of `X` in its open extension is an open map. -/
theorem isOpenMap_some : IsOpenMap (some : X → OpenExtension X) :=
  fun _ hU ↦ isOpen_image_some hU

/-- `X` is an open subspace of its open extension. -/
theorem isOpenEmbedding_some : IsOpenEmbedding (some : X → OpenExtension X) :=
  .of_continuous_injective_isOpenMap continuous_some some_injective isOpenMap_some

/-- `X` is a subspace of its open extension. -/
theorem isEmbedding_some : IsEmbedding (some : X → OpenExtension X) :=
  isOpenEmbedding_some.isEmbedding

/-- A set is a neighbourhood of the new point if and only if it is the whole space. -/
theorem mem_nhds_point {s : Set (OpenExtension X)} :
    s ∈ 𝓝 (point : OpenExtension X) ↔ s = univ :=
  ⟨fun hs ↦ let ⟨_, hts, ht, hpt⟩ := mem_nhds_iff.1 hs; eq_univ_of_univ_subset (ht.2 hpt ▸ hts),
    fun hs ↦ hs ▸ univ_mem⟩

/-- The only neighbourhood of the new point is the whole space. -/
theorem nhds_point : 𝓝 (point : OpenExtension X) = ⊤ :=
  Filter.ext fun _ ↦ mem_nhds_point.trans mem_top.symm

/-- Every map converges to the new point, along any filter. -/
theorem tendsto_nhds_point {α : Type*} (f : Filter α) (u : α → OpenExtension X) :
    Tendsto u f (𝓝 point) := by
  rw [nhds_point]
  exact le_top

/-- The neighbourhoods of a point of `X` in the open extension are the images of its
neighbourhoods in `X`. -/
theorem nhds_some (x : X) : 𝓝 (x : OpenExtension X) = map some (𝓝 x) :=
  (isOpenEmbedding_some.map_nhds_eq x).symm

/-- The new point lies in the closure of every nonempty set. -/
theorem point_mem_closure {s : Set (OpenExtension X)} (hs : s.Nonempty) :
    point ∈ closure s :=
  mem_closure_iff.2 fun _ ho hp ↦ by rwa [eq_univ_of_isOpen_of_point_mem ho hp, univ_inter]

/-- The closure of the new point is the new point. -/
theorem closure_singleton_point : closure ({point} : Set (OpenExtension X)) = {point} :=
  isClosed_singleton_point.closure_eq

/-- Every point specialises to the new point. -/
theorem specializes_point (z : OpenExtension X) : z ⤳ point :=
  specializes_iff_mem_closure.2 (point_mem_closure (singleton_nonempty z))

/-- The new point specialises only to itself. -/
theorem point_specializes_iff {z : OpenExtension X} : point ⤳ z ↔ z = point := by
  rw [specializes_iff_mem_closure, closure_singleton_point, mem_singleton_iff]

/-- Two points of `X` are related by specialisation in the open extension exactly as in `X`. -/
theorem some_specializes_some_iff {x y : X} : (x : OpenExtension X) ⤳ y ↔ x ⤳ y :=
  isEmbedding_some.isInducing.specializes_iff

/-- If `X` is nonempty, its points are dense in the open extension. -/
theorem denseRange_some [Nonempty X] : DenseRange (some : X → OpenExtension X) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | point => exact point_mem_closure (range_nonempty _)
  | coe x => exact subset_closure (mem_range_self x)

/-- The open extension of a nonempty space is not T₁: a point of `X` specialises to the new
point. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (OpenExtension X) := fun _ ↦
  some_ne_point (Classical.arbitrary X) (specializes_point _).eq

/-- The open extension of any space is compact: the only open set containing the new point is
the whole space. -/
instance instCompactSpace : CompactSpace (OpenExtension X) :=
  ⟨fun f hf _ ↦ ⟨point, mem_univ _, by rw [ClusterPt, nhds_point, top_inf_eq]; exact hf⟩⟩

/-- The open extension of any space is ultraconnected: the new point lies in the closure of
every point. -/
instance instUltraconnectedSpace : UltraconnectedSpace (OpenExtension X) :=
  ⟨fun x y ↦ ⟨point, point_mem_closure (singleton_nonempty x),
    point_mem_closure (singleton_nonempty y)⟩⟩

/-- The open extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (OpenExtension X) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | point => exact (point_specializes_iff.1 h.specializes).symm
  | coe x =>
    cases b with
    | point => exact point_specializes_iff.1 h.specializes'
    | coe y => exact congrArg some (isEmbedding_some.isInducing.inseparable_iff.1 h).eq

/-- The open extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (OpenExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The open extension of an Alexandrov space is Alexandrov: an intersection of open sets is the
whole space if they all are, and otherwise misses the new point and has open trace on `X`. -/
instance [AlexandrovDiscrete X] : AlexandrovDiscrete (OpenExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun hp ↦ sInter_eq_univ.2 fun s hs ↦
      eq_univ_of_isOpen_of_point_mem (hS s hs) (hp s hs)⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

/-- The open extension is Alexandrov if and only if `X` is. -/
theorem alexandrovDiscrete_iff : AlexandrovDiscrete (OpenExtension X) ↔ AlexandrovDiscrete X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.alexandrovDiscrete, fun _ ↦ inferInstance⟩

/-! ### Properties every open extension has -/

/-- The open extension of any space is Lindelöf. -/
theorem lindelofSpace : LindelofSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is sequentially compact: every sequence converges to the new
point. -/
theorem seqCompactSpace : SeqCompactSpace (OpenExtension X) :=
  ⟨fun _ _ ↦ ⟨point, mem_univ _, id, strictMono_id, tendsto_nhds_point _ _⟩⟩

/-- The open extension of any space is limit point compact: the new point is an accumulation point
of every set with two points. -/
theorem limitPointCompact :
    ∀ s : Set (OpenExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  limitPointCompact_of_ultraconnectedSpace

/-- The open extension of any space is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is weakly locally compact. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace (OpenExtension X) :=
  inferInstance

/-- The open extension of any space is σ-compact and weakly locally compact. -/
theorem sigmaCompactSpace_and_weaklyLocallyCompactSpace :
    SigmaCompactSpace (OpenExtension X) ∧ WeaklyLocallyCompactSpace (OpenExtension X) :=
  ⟨inferInstance, inferInstance⟩

/-- The open extension of any space is paracompact. -/
theorem paracompactSpace : ParacompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is countably paracompact. -/
theorem countablyParacompactSpace : CountablyParacompactSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is connected. -/
theorem preconnectedSpace : PreconnectedSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is path connected: every point specialises to the new point. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace (OpenExtension X) := inferInstance

/-- The open extension of any space is normal: two nonempty closed sets meet at the new point. -/
theorem normalSpace : NormalSpace (OpenExtension X) := inferInstance

/-! ### Properties shared with `X` -/

/-- The open extension of a first countable space is first countable. -/
instance [FirstCountableTopology X] : FirstCountableTopology (OpenExtension X) where
  nhds_generated_countable
    | .point => by rw [nhds_point]; exact isCountablyGenerated_top
    | (x : X) => by rw [nhds_some]; infer_instance

/-- The open extension of `X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (OpenExtension X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.firstCountableTopology, fun _ ↦ inferInstance⟩

/-- The open extension of a second countable space is second countable. -/
instance [SecondCountableTopology X] : SecondCountableTopology (OpenExtension X) := by
  refine IsTopologicalBasis.secondCountableTopology
    (b := insert univ ((fun U ↦ some '' U) '' countableBasis X)) ?_
    (((countable_countableBasis X).image _).insert _)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z u hzu hu ↦ ?_
  · rintro _ (rfl | ⟨U, hU, rfl⟩)
    exacts [isOpen_univ, isOpen_image_some (isOpen_of_mem_countableBasis hU)]
  · cases z with
    | point => exact ⟨univ, mem_insert _ _, mem_univ _, (eq_univ_of_isOpen_of_point_mem hu hzu).ge⟩
    | coe x =>
      obtain ⟨U, hU, hxU, hUu⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open (mem_preimage.2 hzu) hu.1
      exact ⟨_, mem_insert_of_mem _ ⟨U, hU, rfl⟩, ⟨x, hxU, rfl⟩, image_subset_iff.2 hUu⟩

/-- The open extension of `X` is second countable if and only if `X` is. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (OpenExtension X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.secondCountableTopology, fun _ ↦ inferInstance⟩

/-- The open extension of a separable space is separable: a countable dense set of `X` with the new
point added is dense. -/
instance [SeparableSpace X] : SeparableSpace (OpenExtension X) := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense X
  refine ⟨⟨insert point (some '' D), (hDc.image _).insert _, dense_iff_inter_open.2 ?_⟩⟩
  rintro U hU ⟨z, hz⟩
  by_cases hp : point ∈ U
  · exact ⟨point, hp, mem_insert _ _⟩
  · cases z with
    | point => exact absurd hz hp
    | coe x =>
      obtain ⟨y, hyU, hyD⟩ := hD.inter_open_nonempty _ hU.1 ⟨x, hz⟩
      exact ⟨y, hyU, mem_insert_of_mem _ ⟨y, hyD, rfl⟩⟩

/-- The open extension of `X` is separable if and only if `X` is. -/
theorem separableSpace_iff : SeparableSpace (OpenExtension X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ isOpenEmbedding_some.separableSpace, fun _ ↦ inferInstance⟩

/-- The open extension of `X` satisfies the countable chain condition if and only if `X` does: a
family of disjoint nonempty open sets either is the whole space alone or lies in `X`. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (OpenExtension X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  refine ⟨ccc_of_isOpenEmbedding isOpenEmbedding_some, fun h S hS hd ↦ ?_⟩
  by_cases hu : univ ∈ S
  · refine (countable_singleton univ).mono fun s hs ↦ ?_
    by_contra hne
    obtain ⟨z, hz⟩ := (hS s hs).2
    exact disjoint_left.1 (hd hs hu hne) hz (mem_univ z)
  have hp : ∀ s ∈ S, point ∉ s := fun s hs hps ↦
    hu (eq_univ_of_isOpen_of_point_mem (hS s hs).1 hps ▸ hs)
  have hS' : (∀ t ∈ {t : Set X | some '' t ∈ S}, IsOpen t ∧ t.Nonempty) := fun t ht ↦
    ⟨by simpa using (hS _ ht).1.1, (image_nonempty).1 (hS _ ht).2⟩
  have hd' : ({t : Set X | some '' t ∈ S}).PairwiseDisjoint id := fun t ht t' ht' hne ↦
    (disjoint_image_iff some_injective).1
      (hd ht ht' fun h ↦ hne (some_injective.image_injective h))
  refine ((h _ hS' hd').image (image some)).mono fun s hs ↦ ?_
  refine ⟨some ⁻¹' s, ?_, image_some_preimage_some (hp s hs)⟩
  change some '' (some ⁻¹' s) ∈ S
  rwa [image_some_preimage_some (hp s hs)]

/-- The open extension of a locally connected space is locally connected. -/
instance [LocallyConnectedSpace X] : LocallyConnectedSpace (OpenExtension X) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun z u hu ↦ ?_
  cases z with
  | point =>
    rw [mem_nhds_point.1 hu]
    have : ConnectedSpace (OpenExtension X) :=
      { toPreconnectedSpace := preconnectedSpace, toNonempty := ⟨point⟩ }
    exact ⟨univ, subset_rfl, isOpen_univ, mem_univ _, isConnected_univ⟩
  | coe x =>
    rw [nhds_some, mem_map] at hu
    obtain ⟨V, hVu, hV, hxV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› x _ hu
    exact ⟨some '' V, image_subset_iff.2 hVu, isOpen_image_some hV, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_some.continuousOn⟩

/-- The open extension of `X` is locally connected if and only if `X` is. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (OpenExtension X) ↔ LocallyConnectedSpace X :=
  ⟨fun _ ↦ isOpenEmbedding_some.locallyConnectedSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a locally path connected space is locally path connected. -/
instance [LocallyPathConnectedSpace X] : LocallyPathConnectedSpace (OpenExtension X) := by
  refine ⟨fun z ↦ hasBasis_self.2 fun u hu ↦ ?_⟩
  cases z with
  | point =>
    have : PathConnectedSpace (OpenExtension X) := PathPreconnectedSpace.pathConnectedSpace
    exact ⟨univ, univ_mem, isPathConnected_univ, (mem_nhds_point.1 hu).ge⟩
  | coe x =>
    rw [nhds_some, mem_map] at hu
    obtain ⟨V, ⟨hVx, hVc⟩, hVu⟩ := (path_connected_basis x).mem_iff.1 hu
    exact ⟨some '' V, by rw [nhds_some]; exact image_mem_map hVx, hVc.image continuous_some,
      image_subset_iff.2 hVu⟩

/-- The open extension of `X` is locally path connected if and only if `X` is. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (OpenExtension X) ↔ LocallyPathConnectedSpace X :=
  ⟨fun _ ↦ isOpenEmbedding_some.locallyPathConnectedSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a hyperconnected space is hyperconnected: an open set containing the new
point is the whole space, and two nonempty open sets of `X` meet. -/
instance [PreirreducibleSpace X] : PreirreducibleSpace (OpenExtension X) := by
  refine .of_forall_nonempty_inter fun U V hU hV hUne hVne ↦ ?_
  by_cases hpU : point ∈ U
  · rwa [eq_univ_of_isOpen_of_point_mem hU hpU, univ_inter]
  by_cases hpV : point ∈ V
  · rwa [eq_univ_of_isOpen_of_point_mem hV hpV, inter_univ]
  have h' (W : Set (OpenExtension X)) (hpW : point ∉ W) (hW : W.Nonempty) :
      (some ⁻¹' W).Nonempty := by
    obtain ⟨z, hz⟩ := hW
    cases z with
    | point => exact absurd hz hpW
    | coe x => exact ⟨x, hz⟩
  obtain ⟨x, hx⟩ := nonempty_preirreducible_inter hU.1 hV.1 (h' U hpU hUne) (h' V hpV hVne)
  exact ⟨x, hx⟩

/-- The open extension of `X` is hyperconnected if and only if `X` is. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (OpenExtension X) ↔ PreirreducibleSpace X := by
  refine ⟨fun _ ↦ .of_forall_nonempty_inter fun U V hU hV hUne hVne ↦ ?_, fun _ ↦ inferInstance⟩
  obtain ⟨_, ⟨x, hxU, rfl⟩, ⟨y, hyV, hxy⟩⟩ := nonempty_preirreducible_inter
    (isOpen_image_some hU) (isOpen_image_some hV) (hUne.image some) (hVne.image some)
  exact ⟨x, hxU, some_injective hxy ▸ hyV⟩

/-- The open extension of a scattered space is scattered: a set containing a point of `X` has a
point isolated in it within the open set `X`, and otherwise it is the new point alone. -/
instance [ScatteredSpace X] : ScatteredSpace (OpenExtension X) := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hX : (s ∩ range some).Nonempty
  · obtain ⟨y, ⟨hys, hyr⟩, U, hU, hUs⟩ :=
      ScatteredSpace.exists_isolated_of_isEmbedding isEmbedding_some inter_subset_right hX
    refine ⟨y, hys, U ∩ range some, inter_mem hU (isOpen_range_some.mem_nhds hyr), ?_⟩
    rintro z ⟨⟨hzU, hzr⟩, hzs⟩
    exact hUs ⟨hzU, hzs, hzr⟩
  · obtain ⟨z, hz⟩ := hs
    refine ⟨z, hz, univ, univ_mem, fun w ⟨_, hw⟩ ↦ ?_⟩
    have hnr (v) (hv : v ∈ s) : v = point := by
      by_contra hne
      rw [← mem_singleton_iff, ← mem_compl_iff, ← range_some] at hne
      exact hX ⟨v, hv, hne⟩
    rw [mem_singleton_iff, hnr w hw, hnr z hz]

/-- The open extension of `X` is scattered if and only if `X` is. -/
theorem scatteredSpace_iff : ScatteredSpace (OpenExtension X) ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective some_injective continuous_some, fun _ ↦ inferInstance⟩

/-- The open extension of a completely normal space is completely normal: two nonempty separated
sets both miss the new point, which lies in the closure of each, so they are separated in `X`. -/
instance [CompletelyNormalSpace X] : CompletelyNormalSpace (OpenExtension X) := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  rcases t.eq_empty_or_nonempty with rfl | ht
  · simp
  have hps : point ∉ s := fun h ↦ disjoint_left.1 hts h (point_mem_closure ht)
  have hpt : point ∉ t := fun h ↦ disjoint_left.1 hst (point_mem_closure hs) h
  have hcl (u : Set (OpenExtension X)) : closure (some ⁻¹' u) = some ⁻¹' closure u :=
    (isOpenMap_some.preimage_closure_eq_closure_preimage continuous_some u).symm
  have h1 : Disjoint (closure (some ⁻¹' s)) (some ⁻¹' t) := by
    rw [hcl]; exact hst.preimage some
  have h2 : Disjoint (some ⁻¹' s) (closure (some ⁻¹' t)) := by
    rw [hcl]; exact hts.preimage some
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  rw [← image_some_preimage_some hps, ← image_some_preimage_some hpt]
  exact separatedNhds_iff_disjoint.1 ⟨_, _, isOpen_image_some hU, isOpen_image_some hV,
    image_mono hsU, image_mono htV, (disjoint_image_iff some_injective).2 hUV⟩

/-- The open extension of `X` is completely normal if and only if `X` is. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (OpenExtension X) ↔ CompletelyNormalSpace X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.completelyNormalSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a hereditarily connected space is hereditarily connected: a set
containing the new point is connected, since the only open set containing it is the whole space. -/
instance [HereditarilyConnectedSpace X] : HereditarilyConnectedSpace (OpenExtension X) := by
  refine ⟨fun s ↦ ?_⟩
  by_cases hp : point ∈ s
  · intro u v hu hv hsuv hsu hsv
    rcases hsuv hp with hpu | hpv
    · rwa [eq_univ_of_isOpen_of_point_mem hu hpu, univ_inter]
    · rwa [eq_univ_of_isOpen_of_point_mem hv hpv, inter_univ]
  · rw [← image_some_preimage_some hp]
    exact (HereditarilyConnectedSpace.isPreconnected _).image _ continuous_some.continuousOn

/-- The open extension of `X` is hereditarily connected if and only if `X` is. -/
theorem hereditarilyConnectedSpace_iff :
    HereditarilyConnectedSpace (OpenExtension X) ↔ HereditarilyConnectedSpace X :=
  ⟨fun _ ↦ ⟨fun s ↦ isEmbedding_some.isInducing.isPreconnected_image.1
    (HereditarilyConnectedSpace.isPreconnected (some '' s))⟩, fun _ ↦ inferInstance⟩

/-- The new point of the open extension of a nonempty space is nowhere dense: it is closed, and the
only open set containing it is the whole space. -/
theorem isNowhereDense_singleton_point [Nonempty X] :
    IsNowhereDense ({point} : Set (OpenExtension X)) := by
  rw [IsNowhereDense, closure_singleton_point, eq_empty_iff_forall_notMem]
  intro z hz
  have hp : point ∈ interior ({point} : Set (OpenExtension X)) :=
    (interior_subset hz : z = point) ▸ hz
  have := eq_univ_of_isOpen_of_point_mem isOpen_interior hp
  exact some_ne_point (Classical.arbitrary X)
    (interior_subset (this ▸ mem_univ (some (Classical.arbitrary X))))

/-- The open extension of a nonempty space is of second category in itself if and only if `X` is:
`X` is an open subspace, and the new point is nowhere dense. -/
theorem not_isMeagre_univ_iff [Nonempty X] :
    ¬IsMeagre (univ : Set (OpenExtension X)) ↔ ¬IsMeagre (univ : Set X) := by
  refine not_congr ⟨fun h ↦ by simpa using h.preimage_of_isOpenMap continuous_some isOpenMap_some,
    fun h ↦ ?_⟩
  have h₁ := isEmbedding_some.isInducing.isMeagre_image h
  rw [image_univ, range_some] at h₁
  simpa using isNowhereDense_singleton_point.isMeagre.union h₁

/-- If `X` is of second category in itself, so is its open extension: `X` is then nonempty, since
the empty set is meagre. -/
theorem not_isMeagre_univ (h : ¬IsMeagre (univ : Set X)) :
    ¬IsMeagre (univ : Set (OpenExtension X)) := by
  have : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff, ← univ_eq_empty_iff] at hX
    exact h (hX ▸ IsMeagre.empty)
  exact not_isMeagre_univ_iff.2 h

/-- The open extension of `X` is extremally disconnected if and only if `X` is hyperconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (OpenExtension X) ↔ PreirreducibleSpace X := by
  refine ⟨fun _ ↦ preirreducibleSpace_iff.1 ?_,
    fun _ ↦ extremallyDisconnected_of_preirreducibleSpace⟩
  exact preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

/-! ### Separation axioms -/

/-- The open extension of a nonempty space is not R₀: a point of `X` specialises to the new point,
but the new point specialises only to itself. -/
theorem not_r0Space [Nonempty X] : ¬R0Space (OpenExtension X) := fun _ ↦
  some_ne_point (Classical.arbitrary X)
    (point_specializes_iff.1 (specializes_point (some (Classical.arbitrary X))).symm)

/-- The open extension of a nonempty space is not Hausdorff. -/
theorem not_t2Space [Nonempty X] : ¬T2Space (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not Urysohn (in Mathlib's sense, `T25Space`). -/
theorem not_t25Space [Nonempty X] : ¬T25Space (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace [Nonempty X] :
    ¬FunctionallyHausdorffSpace (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not regular. -/
theorem not_regularSpace [Nonempty X] : ¬RegularSpace (OpenExtension X) := fun _ ↦
  not_r0Space (X := X) inferInstance

/-- The open extension of a nonempty space is not completely regular. -/
theorem not_completelyRegularSpace [Nonempty X] : ¬CompletelyRegularSpace (OpenExtension X) :=
  fun _ ↦ not_r0Space (X := X) inferInstance

/-- The open extension of a nonempty space is not perfectly normal. -/
theorem not_perfectlyNormalSpace [Nonempty X] : ¬PerfectlyNormalSpace (OpenExtension X) :=
  fun _ ↦ not_r0Space (X := X) (r0Space_of_perfectlyNormalSpace)

/-- The open extension of a nonempty space is not metrizable. -/
theorem not_metrizableSpace [Nonempty X] : ¬MetrizableSpace (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace [Nonempty X] :
    ¬IsCompletelyMetrizableSpace (OpenExtension X) := fun _ ↦
  not_metrizableSpace (X := X) metrizableSpace_of_isCompletelyMetrizableSpace

/-- The open extension of a nonempty space is not discrete. -/
theorem not_discreteTopology [Nonempty X] : ¬DiscreteTopology (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not indiscrete: `X` is a nonempty open set that is
not the whole space. -/
theorem not_indiscreteTopology [Nonempty X] : ¬IndiscreteTopology (OpenExtension X) := fun _ ↦ by
  rcases (IndiscreteTopology.isOpen_iff _).1 (isOpen_range_some (X := X)) with h | h
  · exact (range_nonempty _).ne_empty h
  · rw [range_some] at h
    exact (h ▸ mem_univ point : point ∈ ({point}ᶜ : Set (OpenExtension X))) rfl

/-! ### Disconnectedness -/

/-- The open extension of a nonempty space is not totally disconnected: it is connected and has two
points. -/
theorem not_totallyDisconnectedSpace [Nonempty X] :
    ¬TotallyDisconnectedSpace (OpenExtension X) := fun _ ↦
  not_preconnectedSpace_of_nontrivial (X := OpenExtension X) inferInstance

/-- The open extension of a nonempty space is not totally separated. -/
theorem not_totallySeparatedSpace [Nonempty X] : ¬TotallySeparatedSpace (OpenExtension X) :=
  fun _ ↦ not_totallyDisconnectedSpace (X := X) inferInstance

/-- The open extension of a nonempty space is not zero-dimensional: being connected, it would be
indiscrete. -/
theorem not_zeroDimensionalSpace [Nonempty X] : ¬ZeroDimensionalSpace (OpenExtension X) :=
  fun _ ↦ not_indiscreteTopology (X := X) indiscreteTopology_of_preconnectedSpace

/-- The open extension of a nonempty space is not totally path disconnected: it is path connected
and has two points. -/
theorem not_totallyPathDisconnectedSpace [Nonempty X] :
    ¬TotallyPathDisconnectedSpace (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-! ### Semiregularity -/

/-- If the open extension of `X` is semiregular, so is `X`, an open subspace. -/
theorem semiregularSpace_of_semiregularSpace [SemiregularSpace (OpenExtension X)] :
    SemiregularSpace X :=
  SemiregularSpace.of_isOpenEmbedding isOpenEmbedding_some

/-- A regular open set of `X` that is not dense in `X` is regular open in the open extension. -/
theorem isRegularOpen_image_some {R : Set X} (hR : IsRegularOpen R) (hd : closure R ≠ univ) :
    IsRegularOpen (some '' R : Set (OpenExtension X)) := by
  have hcl : some ⁻¹' interior (closure (some '' R : Set (OpenExtension X))) =
      interior (closure R) := by
    rw [isOpenMap_some.preimage_interior_eq_interior_preimage continuous_some,
      isOpenMap_some.preimage_closure_eq_closure_preimage continuous_some, preimage_some_image_some]
  rw [isRegularOpen_iff]
  ext z
  cases z with
  | point =>
    refine iff_of_false (fun hp ↦ ?_) (by simp)
    have hu := eq_univ_of_isOpen_of_point_mem isOpen_interior hp
    rw [hu, preimage_univ] at hcl
    exact hd (eq_univ_of_univ_subset (hcl.trans_subset interior_subset).ge)
  | coe x =>
    rw [← mem_preimage, hcl, (isRegularOpen_iff.1 hR), ← mem_preimage, preimage_some_image_some]

/-- If `X` is regular and not hyperconnected, its open extension is semiregular: every point of `X`
has a neighbourhood other than the whole space, and inside it regular open sets of `X` with closure
other than `X`, which stay regular open in the open extension. -/
theorem semiregularSpace_of_not_preirreducibleSpace [RegularSpace X]
    (h : ¬PreirreducibleSpace X) : SemiregularSpace (OpenExtension X) := by
  have key (x : X) : ∃ W, IsOpen W ∧ x ∈ W ∧ W ≠ univ := by
    by_contra! H
    have hx {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : x ∈ U := by
      obtain ⟨y, hy⟩ := hne
      have hyx : y ⤳ x := specializes_iff_forall_open.2 fun s hs hxs ↦ H s hs hxs ▸ mem_univ y
      exact hyx.symm.mem_open hU hy
    exact h (.of_forall_nonempty_inter fun U V hU hV hUne hVne ↦ ⟨x, hx hU hUne, hx hV hVne⟩)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsRegularOpen.isOpen hs)
    fun z u hzu hu ↦ ?_⟩
  cases z with
  | point =>
    exact ⟨univ, isRegularOpen_univ, mem_univ _, (eq_univ_of_isOpen_of_point_mem hu hzu).ge⟩
  | coe x =>
    obtain ⟨W, hW, hxW, hWne⟩ := key x
    obtain ⟨V, hVx, hVc, hVsub⟩ :=
      exists_mem_nhds_isClosed_subset ((hW.inter hu.1).mem_nhds ⟨hxW, hzu⟩)
    set R := interior (closure (interior V))
    have hxR : x ∈ R :=
      interior_mono subset_closure (mem_interior_iff_mem_nhds.2 (interior_mem_nhds.2 hVx))
    have hRV : closure R ⊆ V :=
      closure_minimal (interior_subset.trans (closure_minimal interior_subset hVc)) hVc
    refine ⟨some '' R, isRegularOpen_image_some (isRegularOpen_interior_closure _) ?_,
      ⟨x, hxR, rfl⟩, image_subset_iff.2 fun y hy ↦ (hVsub (hRV (subset_closure hy))).2⟩
    exact fun hR ↦ hWne (eq_univ_of_univ_subset (hR ▸ hRV.trans fun y hy ↦ (hVsub hy).1))

/-- The open extension of a nonempty hyperconnected space is not semiregular: it is hyperconnected,
and a semiregular hyperconnected space is indiscrete. -/
theorem not_semiregularSpace [Nonempty X] [PreirreducibleSpace X] :
    ¬SemiregularSpace (OpenExtension X) := fun _ ↦
  not_indiscreteTopology (X := X) indiscreteTopology_of_preirreducibleSpace_of_semiregularSpace

end OpenExtension

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Operators.PointwiseFunctionSpace
section _Consolidated_003

/-!
# Pointwise function space $C_p(X, Y)$

For topological spaces `X` and `Y`, `PointwiseFunctionSpace X Y` is the space of continuous maps
`C(X, Y)` endowed with the topology of pointwise convergence, i.e., the subspace topology induced
from the product space `X → Y`.

This file defines the canonical operator type with its global `TopologicalSpace` instance and
records the basic separation transfer theorems inherited from `Y` through the embedding into
`X → Y` (`T₀`, `T₁`, `T₂`, regular, and completely regular).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

universe u v

namespace TopologyByExample

/-- The space `C_p(X, Y)` of continuous functions from `X` to `Y` with the topology of pointwise
convergence. -/
structure PointwiseFunctionSpace (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] : Type (max u v) where
  /-- The underlying continuous map. -/
  toContinuousMap : C(X, Y)

namespace PointwiseFunctionSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Coercion to a raw function `X → Y`. -/
def toFun (f : PointwiseFunctionSpace X Y) : X → Y := f.toContinuousMap

instance : TopologicalSpace (PointwiseFunctionSpace X Y) :=
  TopologicalSpace.induced PointwiseFunctionSpace.toFun Pi.topologicalSpace

/-- The evaluation map `C_p(X, Y) → (X → Y)` is a topological embedding. -/
theorem isEmbedding_toFun : IsEmbedding (PointwiseFunctionSpace.toFun (X := X) (Y := Y)) where
  eq_induced := rfl
  injective := fun ⟨_⟩ ⟨_⟩ h ↦ congrArg PointwiseFunctionSpace.mk (DFunLike.ext' h)

/-- If `Y` is `T₀`, then `C_p(X, Y)` is `T₀`. -/
theorem t0Space (_ : T0Space Y) : T0Space (PointwiseFunctionSpace X Y) :=
  isEmbedding_toFun.t0Space

/-- If `Y` is `T₁`, then `C_p(X, Y)` is `T₁`. -/
theorem t1Space (_ : T1Space Y) : T1Space (PointwiseFunctionSpace X Y) :=
  isEmbedding_toFun.t1Space

/-- If `Y` is Hausdorff, then `C_p(X, Y)` is Hausdorff. -/
theorem t2Space (_ : T2Space Y) : T2Space (PointwiseFunctionSpace X Y) :=
  isEmbedding_toFun.t2Space

/-- If `Y` is regular, then `C_p(X, Y)` is regular. -/
theorem regularSpace (_ : RegularSpace Y) : RegularSpace (PointwiseFunctionSpace X Y) :=
  isEmbedding_toFun.isInducing.regularSpace

/-- If `Y` is completely regular, then `C_p(X, Y)` is completely regular. -/
theorem completelyRegularSpace (_ : CompletelyRegularSpace Y) :
    CompletelyRegularSpace (PointwiseFunctionSpace X Y) :=
  isEmbedding_toFun.isInducing.completelyRegularSpace

end PointwiseFunctionSpace

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Operators.ProductTransfers
section _Consolidated_004

/-!
# Products with an indiscrete or a discrete factor, and the factors of a product

If `Y` is indiscrete, the open sets of `X × Y` are exactly the sets `U ×ˢ univ` with `U` open in
`X`: the first projection `X × Y → X` is inducing, and it is surjective when `Y` is nonempty. A
surjective inducing map `f : X' → X` identifies the open sets of `X'` with those of `X` (`U ↦ f ⁻¹'
U`), so every property defined from the lattice of open sets passes both ways along it. We prove
this for Lindelöfness, extremal disconnectedness, countable paracompactness and being of second
category, and deduce the corresponding statements for `X × Y`. Moreover, when `Y` has two distinct
points, every point `(x, y)` of `X × Y` is in the closure of its twin `(x, y')`, so every nonempty
set of `X × Y` has an accumulation point and `X × Y` is limit point compact. Normality passes to
the domain of a surjective inducing map, and complete and perfect normality to the domain of any
inducing map, so `X × Y` is normal, completely normal or perfectly normal if and only if `X` is.

If `D` is discrete, `X × D` is homeomorphic to the disjoint sum of `|D|` copies of `X`, and when
`D` is nonempty each copy is an open and closed subspace. So for normality, complete and perfect
normality, semiregularity, extremal disconnectedness, paracompactness and countable
paracompactness, `X × D` and `D × X` have the property if and only if `X` has it.

Two lemmas identify spaces defined by an induced topology with products: if the topology of `X` is
induced by `f : X → Y`, and `e : X ≃ Y × Z` has first component `f` with `Z` indiscrete, then `e`
is a homeomorphism. And the product of two upper set (Alexandrov) topologies is the upper set
topology of the product order; in particular a subset of `D × Prop`, for `D` discrete and `Prop`
the Sierpiński space, is open exactly when with each `(d, False)` it contains `(d, True)`.

Separately, a separable, first countable or second countable product of two spaces has the property
in each factor whose companion is nonempty, and likewise for discreteness: the projection onto a
factor is a continuous surjection, and the factor embeds in the product as a slice.

The product of a Lindelöf space and a compact space is Lindelöf, by the tube lemma: for each
`x`, finitely many members of an open cover cover the compact slice `{x} ×ˢ univ`, hence a tube
`u ×ˢ univ` around it, and countably many of the open sets `u` cover the Lindelöf factor.
Conversely, Lindelöfness and extremal disconnectedness pass from a product to each factor whose
companion is nonempty, since the projection onto that factor is then a continuous open surjection.

They complement the transfer results of `Operators/Product.lean`.

## Main statements

* `Topology.IsInducing.lindelofSpace_iff_of_surjective`,
  `Topology.IsInducing.extremallyDisconnected_iff_of_surjective`,
  `Topology.IsInducing.countablyParacompactSpace_iff_of_surjective`,
  `Topology.IsInducing.isMeagre_univ_iff_of_surjective`: invariance along surjective inducing maps;
* `TopologyByExample.isInducing_fst_of_indiscreteTopology`,
  `TopologyByExample.isOpen_prod_iff_of_indiscreteTopology`: the open sets of `X × Y` for `Y`
  indiscrete;
* `TopologyByExample.limitPointCompact_prod_of_indiscreteTopology`,
  `TopologyByExample.lindelofSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.extremallyDisconnected_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.not_isMeagre_univ_prod_iff_of_indiscreteTopology`;
* `Topology.IsInducing.normalSpace_of_surjective`,
  `TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology`;
* `TopologyByExample.Homeomorph.sigmaEquivProdOfDiscrete`: `(Σ _ : D, X) ≃ₜ D × X` for discrete
  `D`;
* `TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right` and `_left`, and likewise for
  `completelyNormalSpace`, `perfectlyNormalSpace`, `semiregularSpace`, `extremallyDisconnected`,
  `paracompactSpace` and `countablyParacompactSpace`;
* `Topology.IsUpperSet.prod`, `TopologyByExample.isOpen_prod_prop_iff`;
* `TopologyByExample.homeomorphProdOfIndiscrete`, `TopologyByExample.homeomorphOfInduced`;
* `TopologyByExample.separableSpace_of_prod_left`,
  `TopologyByExample.firstCountableTopology_of_prod_left`,
  `TopologyByExample.secondCountableTopology_of_prod_left`,
  `TopologyByExample.discreteTopology_of_prod_left`, and their `_right` forms.
* `TopologyByExample.lindelofSpace_prod_of_compactSpace`,
  `TopologyByExample.lindelofSpace_prod_of_compactSpace_left`: Lindelöf times compact;
* `IsOpenMap.extremallyDisconnected_of_surjective`;
* `TopologyByExample.lindelofSpace_of_prod_left`,
  `TopologyByExample.extremallyDisconnected_of_prod_left`, and their `_right` forms.

## Tags

product, indiscrete, discrete, inducing map, Lindelöf, extremally disconnected, countably
paracompact, meagre, separable, first countable, second countable, normal, completely normal,
perfectly normal, semiregular, paracompact, upper set topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

/-! ### Invariance along surjective inducing maps -/

namespace Topology.IsInducing

variable {X' X : Type*} [TopologicalSpace X'] [TopologicalSpace X] {f : X' → X}

/-- A surjective inducing map is an open map. -/
theorem isOpenMap_of_surjective (hf : IsInducing f) (hs : Surjective f) : IsOpenMap f :=
  hf.isOpenMap (hs.range_eq ▸ isOpen_univ)

/-- Along a surjective inducing map, the domain is Lindelöf if and only if the codomain is. -/
theorem lindelofSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    LindelofSpace X' ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, ← isLindelof_univ_iff, hf.isLindelof_iff, image_univ_of_surjective hs]

/-- Along a surjective inducing map, the domain is extremally disconnected if and only if the
codomain is. -/
theorem extremallyDisconnected_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    ExtremallyDisconnected X' ↔ ExtremallyDisconnected X := by
  have ho := hf.isOpenMap_of_surjective hs
  refine ⟨fun h ↦ ⟨fun U hU ↦ ?_⟩, fun h ↦ ⟨fun U' hU' ↦ ?_⟩⟩
  · have : IsOpen (f ⁻¹' closure U) := by
      rw [ho.preimage_closure_eq_closure_preimage hf.continuous]
      exact h.open_closure _ (hU.preimage hf.continuous)
    simpa [image_preimage_eq _ hs] using ho _ this
  · obtain ⟨U, hU, rfl⟩ := hf.isOpen_iff.1 hU'
    rw [← ho.preimage_closure_eq_closure_preimage hf.continuous]
    exact (h.open_closure U hU).preimage hf.continuous

/-- Along a surjective inducing map, a set is nowhere dense in the codomain if its preimage is
nowhere dense in the domain. -/
theorem isNowhereDense_image_of_surjective (hf : IsInducing f) (hs : Surjective f) {t : Set X'}
    (ht : IsNowhereDense t) : IsNowhereDense (f '' t) := by
  have ho := hf.isOpenMap_of_surjective hs
  have h : f ⁻¹' interior (closure (f '' t)) = ∅ := by
    rw [ho.preimage_interior_eq_interior_preimage hf.continuous,
      ← hf.closure_eq_preimage_closure_image]
    exact ht
  unfold IsNowhereDense
  rw [← image_preimage_eq (interior (closure (f '' t))) hs, h, image_empty]

/-- Along a surjective inducing map, the domain is meagre in itself if and only if the codomain
is. -/
theorem isMeagre_univ_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    IsMeagre (univ : Set X') ↔ IsMeagre (univ : Set X) := by
  refine ⟨fun h ↦ ?_, fun h ↦ by
    simpa using h.preimage_of_isOpenMap hf.continuous (hf.isOpenMap_of_surjective hs)⟩
  obtain ⟨S, hSd, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  refine isMeagre_iff_countable_union_isNowhereDense.2
    ⟨image f '' S,
      forall_mem_image.2 fun t ht ↦ hf.isNowhereDense_image_of_surjective hs (hSd t ht),
      hSc.image _, fun x _ ↦ ?_⟩
  obtain ⟨x', rfl⟩ := hs x
  obtain ⟨t, ht, hx't⟩ := mem_sUnion.1 (hS (mem_univ x'))
  exact mem_sUnion.2 ⟨f '' t, mem_image_of_mem _ ht, mem_image_of_mem _ hx't⟩

/-- Along an inducing map, the open sets of the domain are saturated: a point with the same image
as a point of an open set lies in it. -/
theorem mem_of_isOpen_of_eq (hf : IsInducing f) {U : Set X'} (hU : IsOpen U) {a b : X'}
    (hab : f a = f b) (ha : a ∈ U) : b ∈ U := by
  obtain ⟨V, -, rfl⟩ := hf.isOpen_iff.1 hU
  exact (mem_preimage.2 (hab ▸ ha : f b ∈ V))

/-- Along a surjective inducing map, the domain is countably paracompact if and only if the
codomain is. -/
theorem countablyParacompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    TopologyByExample.CountablyParacompactSpace X' ↔ TopologyByExample.CountablyParacompactSpace X
    := by
  have ho := hf.isOpenMap_of_surjective hs
  refine ⟨fun h ↦ ⟨fun U hUc hUo hU ↦ ?_⟩, fun h ↦ ⟨fun U' hU'c hU'o hU' ↦ ?_⟩⟩
  · -- Pull the cover back, refine it upstairs and push the refinement down.
    obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.locallyFinite_refinement (preimage f '' U)
      (hUc.image _) (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage hf.continuous)
      (by rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ])
    refine ⟨image f '' V, forall_mem_image.2 fun v hv ↦ ho _ (hVo v hv), ?_, ?_, ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨v, hv, hx'⟩ := mem_sUnion.1 (hV ▸ mem_univ x' : x' ∈ ⋃₀ V)
      exact mem_sUnion.2 ⟨f '' v, mem_image_of_mem _ hv, mem_image_of_mem _ hx'⟩
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x ↦ ?_
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf x'
      obtain ⟨t', ht't, ht'o, hx't'⟩ := mem_nhds_iff.1 ht
      have hfin : {v ∈ V | (v ∩ t').Nonempty}.Finite :=
        htf.subset fun v hv ↦ ⟨hv.1, hv.2.mono (inter_subset_inter_right _ ht't)⟩
      refine ⟨f '' t', ho.image_mem_nhds (ht'o.mem_nhds hx't'), (hfin.image (image f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, _, ⟨a, ha, rfl⟩, b, hb, hab⟩
      exact ⟨v, ⟨hv, b, hf.mem_of_isOpen_of_eq (hVo v hv) hab.symm ha, hb⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, (image_mono hvu).trans (image_preimage_subset f u)⟩
  · -- Push the cover down, refine it downstairs and pull the refinement back.
    obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.locallyFinite_refinement (image f '' U')
      (hU'c.image _) (forall_mem_image.2 fun u hu ↦ ho _ (hU'o u hu)) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨x', rfl⟩ := hs x
        obtain ⟨u, hu, hx'⟩ := mem_sUnion.1 (hU' ▸ mem_univ x' : x' ∈ ⋃₀ U')
        exact mem_sUnion.2 ⟨f '' u, mem_image_of_mem _ hu, mem_image_of_mem _ hx'⟩)
    refine ⟨preimage f '' V, forall_mem_image.2 fun v hv ↦ (hVo v hv).preimage hf.continuous,
      ?_, ?_, ?_⟩
    · rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hV, preimage_univ]
    · refine TopologyByExample.locallyFinite_subtype_iff.2 fun x' ↦ ?_
      obtain ⟨t, ht, htf⟩ := TopologyByExample.locallyFinite_subtype_iff.1 hVf (f x')
      refine ⟨f ⁻¹' t, hf.continuous.continuousAt.preimage_mem_nhds ht,
        (htf.image (preimage f)).subset ?_⟩
      rintro _ ⟨⟨v, hv, rfl⟩, z, hzv, hzt⟩
      exact ⟨v, ⟨hv, f z, hzv, hzt⟩, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      refine ⟨u, hu, fun a ha ↦ ?_⟩
      obtain ⟨b, hb, hab⟩ := hvu ha
      exact hf.mem_of_isOpen_of_eq (hU'o u hu) hab hb

/-- The domain of a surjective inducing map into a normal space is normal. -/
theorem normalSpace_of_surjective [NormalSpace X] (hf : IsInducing f) (hs : Surjective f) :
    NormalSpace X' where
  normal s t hs' ht' hst := by
    obtain ⟨s₀, hs₀, rfl⟩ := hf.isClosed_iff.1 hs'
    obtain ⟨t₀, ht₀, rfl⟩ := hf.isClosed_iff.1 ht'
    exact (normal_separation hs₀ ht₀ (hst.of_preimage hs)).preimage hf.continuous

end Topology.IsInducing

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Products with an indiscrete factor -/

section Indiscrete

variable [IndiscreteTopology Y]

/-- If `Y` is indiscrete, the topology of `X × Y` is induced by the first projection. -/
theorem isInducing_fst_of_indiscreteTopology : IsInducing (Prod.fst : X × Y → X) :=
  ⟨by rw [instTopologicalSpaceProd, IndiscreteTopology.eq_top Y, induced_top, inf_top_eq]⟩

/-- If `Y` is indiscrete, the open sets of `X × Y` are exactly the sets `U ×ˢ univ` with `U` open
in `X`. -/
theorem isOpen_prod_iff_of_indiscreteTopology {W : Set (X × Y)} :
    IsOpen W ↔ ∃ U : Set X, IsOpen U ∧ W = U ×ˢ univ := by
  simp only [isInducing_fst_of_indiscreteTopology.isOpen_iff, prod_univ, eq_comm]

/-- If `Y` is indiscrete and has two distinct points, every nonempty subset of `X × Y` has an
accumulation point: the twin `(x, y')` of any of its points `(x, y)`, with `y' ≠ y`. -/
theorem exists_accPt_prod_of_indiscreteTopology [Nontrivial Y] {s : Set (X × Y)}
    (hs : s.Nonempty) : ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hs
  obtain ⟨y', hy'⟩ := exists_ne y
  refine ⟨(x, y'), accPt_iff_nhds.2 fun U hU ↦
    ⟨(x, y), ⟨?_, hxy⟩, fun h ↦ hy' (congrArg Prod.snd h).symm⟩⟩
  obtain ⟨W, hWU, hWo, hW⟩ := mem_nhds_iff.1 hU
  exact hWU (isInducing_fst_of_indiscreteTopology.mem_of_isOpen_of_eq (a := (x, y'))
    (b := (x, y)) hWo rfl hW)

/-- If `Y` is indiscrete and has two distinct points, `X × Y` is limit point compact: every
infinite subset has an accumulation point. -/
theorem limitPointCompact_prod_of_indiscreteTopology [Nontrivial Y] :
    ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) :=
  fun _ hs ↦ exists_accPt_prod_of_indiscreteTopology hs.nonempty

/-- If `Y` is indiscrete, then `X × Y` is limit point compact unless `Y` has at most one point:
the form of `TopologyByExample.limitPointCompact_prod_of_indiscreteTopology` with the case split on
`Y` made explicit. -/
theorem subsingleton_or_limitPointCompact_prod_of_indiscreteTopology :
    Subsingleton Y ∨ ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  rcases subsingleton_or_nontrivial Y with h | h
  exacts [Or.inl h, Or.inr limitPointCompact_prod_of_indiscreteTopology]

/-- If `Y` is indiscrete and nonempty, `X × Y` is Lindelöf if and only if `X` is. -/
theorem lindelofSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    LindelofSpace (X × Y) ↔ LindelofSpace X :=
  isInducing_fst_of_indiscreteTopology.lindelofSpace_iff_of_surjective Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is extremally disconnected if and only if `X`
is. -/
theorem extremallyDisconnected_prod_iff_of_indiscreteTopology [Nonempty Y] :
    ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected X :=
  isInducing_fst_of_indiscreteTopology.extremallyDisconnected_iff_of_surjective Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is countably paracompact if and only if `X` is. -/
theorem countablyParacompactSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace X :=
  isInducing_fst_of_indiscreteTopology.countablyParacompactSpace_iff_of_surjective
    Prod.fst_surjective

/-- If `Y` is indiscrete and nonempty, `X × Y` is of second category (not meagre in itself) if and
only if `X` is. -/
theorem not_isMeagre_univ_prod_iff_of_indiscreteTopology [Nonempty Y] :
    ¬IsMeagre (univ : Set (X × Y)) ↔ ¬IsMeagre (univ : Set X) :=
  (isInducing_fst_of_indiscreteTopology.isMeagre_univ_iff_of_surjective Prod.fst_surjective).not

/-- If `Y` is indiscrete and nonempty, `X × Y` is normal if and only if `X` is. -/
theorem normalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    NormalSpace (X × Y) ↔ NormalSpace X :=
  ⟨fun _ ↦ normalSpace_of_normalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.normalSpace_of_surjective Prod.fst_surjective⟩

/-- If `Y` is indiscrete and nonempty, `X × Y` is completely normal if and only if `X` is. -/
theorem completelyNormalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace X :=
  ⟨fun _ ↦ completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.completelyNormalSpace⟩

/-- If `Y` is indiscrete and nonempty, `X × Y` is perfectly normal if and only if `X` is. -/
theorem perfectlyNormalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace X :=
  ⟨fun _ ↦ perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.perfectlyNormalSpace⟩

end Indiscrete

/-! ### Products with a discrete factor -/

namespace Homeomorph

/-- If `D` is discrete, the disjoint sum of copies of `X` indexed by `D` is homeomorphic to
`D × X`. -/
def sigmaEquivProdOfDiscrete (D X : Type*) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace X] : (Σ _ : D, X) ≃ₜ D × X where
  toEquiv := Equiv.sigmaEquivProd D X
  continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
  continuous_invFun := continuous_prod_of_discrete_left.2 fun d ↦ by
    exact continuous_sigmaMk (σ := fun _ : D ↦ X) (i := d)

end Homeomorph

section Discrete

/-- If `Y` is discrete, `X × Y` is homeomorphic to the disjoint sum of copies of `X` indexed by
`Y`. -/
private def prodHomeomorphSigmaRight [DiscreteTopology Y] : X × Y ≃ₜ Σ _ : Y, X :=
  (_root_.Homeomorph.prodComm X Y).trans (Homeomorph.sigmaEquivProdOfDiscrete Y X).symm

/-- If `X` is discrete, `X × Y` is homeomorphic to the disjoint sum of copies of `Y` indexed by
`X`. -/
private def prodHomeomorphSigmaLeft [DiscreteTopology X] : X × Y ≃ₜ Σ _ : X, Y :=
  (Homeomorph.sigmaEquivProdOfDiscrete X Y).symm

/-- If `Y` is discrete and nonempty, `X × Y` is normal if and only if `X` is. -/
theorem normalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    NormalSpace (X × Y) ↔ NormalSpace X := by
  rw [Homeomorph.normalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).normalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is normal if and only if `Y` is. -/
theorem normalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    NormalSpace (X × Y) ↔ NormalSpace Y := by
  rw [Homeomorph.normalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).normalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is completely normal if and only if `X` is. -/
theorem completelyNormalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace X := by
  rw [Homeomorph.completelyNormalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).isInducing.completelyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is completely normal if and only if `Y` is. -/
theorem completelyNormalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace Y := by
  rw [Homeomorph.completelyNormalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).isInducing.completelyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is perfectly normal if and only if `X` is. -/
theorem perfectlyNormalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace X := by
  rw [Homeomorph.perfectlyNormalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).isInducing.perfectlyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is perfectly normal if and only if `Y` is. -/
theorem perfectlyNormalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace Y := by
  rw [Homeomorph.perfectlyNormalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).isInducing.perfectlyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is semiregular if and only if `X` is. -/
theorem semiregularSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace X := by
  rw [Homeomorph.semiregularSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ .of_isOpenEmbedding (IsOpenEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)), fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is semiregular if and only if `Y` is. -/
theorem semiregularSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace Y := by
  rw [Homeomorph.semiregularSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ .of_isOpenEmbedding (IsOpenEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)), fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is extremally disconnected if and only if `X` is. -/
theorem extremallyDisconnected_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected X := by
  rw [Homeomorph.extremallyDisconnected_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ ExtremallyDisconnected.of_isOpenEmbedding (IsOpenEmbedding.sigmaMk
    (σ := fun _ : Y ↦ X) (i := Classical.arbitrary Y)), fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is extremally disconnected if and only if `Y` is. -/
theorem extremallyDisconnected_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected Y := by
  rw [Homeomorph.extremallyDisconnected_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ ExtremallyDisconnected.of_isOpenEmbedding (IsOpenEmbedding.sigmaMk
    (σ := fun _ : X ↦ Y) (i := Classical.arbitrary X)), fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is paracompact if and only if `X` is. -/
theorem paracompactSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace X := by
  rw [Homeomorph.paracompactSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).paracompactSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is paracompact if and only if `Y` is. -/
theorem paracompactSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace Y := by
  rw [Homeomorph.paracompactSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).paracompactSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is countably paracompact if and only if `X` is. -/
theorem countablyParacompactSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace X := by
  rw [Homeomorph.countablyParacompactSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).countablyParacompactSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is countably paracompact if and only if `Y` is. -/
theorem countablyParacompactSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace Y := by
  rw [Homeomorph.countablyParacompactSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).countablyParacompactSpace, fun _ ↦ inferInstance⟩

/-- If the upper set topology is the topology of two preorders, then it is the topology of their
product, with the product order. -/
theorem _root_.Topology.IsUpperSet.prod {α β : Type*} [Preorder α] [Preorder β]
    [TopologicalSpace α] [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β] :
    Topology.IsUpperSet (α × β) :=
  Topology.isUpperSet_iff_nhds.2 fun a ↦ by
    rw [nhds_prod_eq, Topology.IsUpperSet.nhds_eq_principal_Ici,
      Topology.IsUpperSet.nhds_eq_principal_Ici, prod_principal_principal, Ici_prod_Ici]

/-- If `D` is discrete, a subset of `D × Prop` is open if and only if, with any point `(d, False)`,
it contains `(d, True)`. -/
theorem isOpen_prod_prop_iff {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {U : Set (D × Prop)} : IsOpen U ↔ ∀ d, (d, False) ∈ U → (d, True) ∈ U := by
  constructor
  · intro hU d hd
    have : ((d, True) : D × Prop) ⤳ (d, False) :=
      specializes_prod.2 ⟨specializes_rfl, Topology.IsUpperSet.specializes_iff_le.2 fun h ↦ h.elim⟩
    exact this.mem_open hU hd
  · intro h
    refine isOpen_iff_mem_nhds.2 fun ⟨d, p⟩ hp ↦ ?_
    rw [nhds_prod_eq, nhds_discrete, Topology.IsUpperSet.nhds_eq_principal_Ici]
    refine mem_prod_iff.2 ⟨{d}, rfl, Ici p, mem_principal_self _, ?_⟩
    rintro ⟨d', q⟩ ⟨rfl, hpq : p ≤ q⟩
    by_cases hq : q
    · by_cases hp' : p
      · simpa [hq, hp'] using hp
      · exact eq_true hq ▸ h d' (by simpa [hp'] using hp)
    · have : ¬p := fun h' ↦ hq (hpq h')
      simpa [hq, this] using hp

end Discrete

/-! ### Topologies induced into a product with an indiscrete factor -/

/-- If `X` carries the topology induced by `f : X → Y`, then `f` (read on `WithTopology`) is an
inducing map. -/
theorem isInducing_comp_ofTopology_induced {X Y : Type*} [TopologicalSpace Y] (f : X → Y) :
    IsInducing (f ∘ WithTopology.ofTopology (t := .induced f ‹_›)) := by
  refine ⟨TopologicalSpace.ext ?_⟩
  ext s
  rw [WithTopology.isOpen_iff, isOpen_induced_iff, isOpen_induced_iff]
  refine exists_congr fun v ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro h
    ext x
    simpa using congrArg (x.ofTopology ∈ ·) h
  · rintro rfl
    rfl

/-- If the topology of `X` is induced by `f : X → Y`, and `e : X ≃ Y × Z` has first component `f`
where `Z` is indiscrete, then `e` is a homeomorphism. -/
def homeomorphProdOfIndiscrete {X Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [IndiscreteTopology Z] (f : X → Y) (e : X ≃ Y × Z) (he : ∀ x, (e x).1 = f x) :
    WithTopology X (.induced f ‹_›) ≃ₜ Y × Z :=
  ((WithTopology.equiv X _).trans e).toHomeomorphOfIsInducing <|
    isInducing_fst_of_indiscreteTopology.of_comp_iff.1 <| by
      convert isInducing_comp_ofTopology_induced f using 1
      funext x
      exact he _

/-- If the topology of `X` is induced by an equivalence `e : X ≃ Y`, then `e` is a
homeomorphism. -/
def homeomorphOfInduced {X Y : Type*} [TopologicalSpace Y] (e : X ≃ Y) :
    WithTopology X (.induced e ‹_›) ≃ₜ Y :=
  ((WithTopology.equiv X _).trans e).toHomeomorphOfIsInducing
    (isInducing_comp_ofTopology_induced e)

/-! ### The factors of a product -/

section Factors

/-- If `X × Y` is separable and `Y` is nonempty, then `X` is separable. -/
theorem separableSpace_of_prod_left [Nonempty Y] [SeparableSpace (X × Y)] : SeparableSpace X :=
  DenseRange.separableSpace (f := (Prod.fst : X × Y → X)) Prod.fst_surjective.denseRange
    continuous_fst

/-- If `X × Y` is separable and `X` is nonempty, then `Y` is separable. -/
theorem separableSpace_of_prod_right [Nonempty X] [SeparableSpace (X × Y)] : SeparableSpace Y :=
  DenseRange.separableSpace (f := (Prod.snd : X × Y → Y)) Prod.snd_surjective.denseRange
    continuous_snd

/-- If `X × Y` is first countable and `Y` is nonempty, then `X` is first countable. -/
theorem firstCountableTopology_of_prod_left [Nonempty Y] [FirstCountableTopology (X × Y)] :
    FirstCountableTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).firstCountableTopology

/-- If `X × Y` is first countable and `X` is nonempty, then `Y` is first countable. -/
theorem firstCountableTopology_of_prod_right [Nonempty X] [FirstCountableTopology (X × Y)] :
    FirstCountableTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).firstCountableTopology

/-- If `X × Y` is second countable and `Y` is nonempty, then `X` is second countable. -/
theorem secondCountableTopology_of_prod_left [Nonempty Y] [SecondCountableTopology (X × Y)] :
    SecondCountableTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).secondCountableTopology

/-- If `X × Y` is second countable and `X` is nonempty, then `Y` is second countable. -/
theorem secondCountableTopology_of_prod_right [Nonempty X] [SecondCountableTopology (X × Y)] :
    SecondCountableTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).secondCountableTopology

/-- If `X × Y` is discrete and `Y` is nonempty, then `X` is discrete. -/
theorem discreteTopology_of_prod_left [Nonempty Y] [DiscreteTopology (X × Y)] :
    DiscreteTopology X :=
  (isEmbedding_prodMkLeft (Classical.arbitrary Y)).discreteTopology

/-- If `X × Y` is discrete and `X` is nonempty, then `Y` is discrete. -/
theorem discreteTopology_of_prod_right [Nonempty X] [DiscreteTopology (X × Y)] :
    DiscreteTopology Y :=
  (isEmbedding_prodMkRight (Classical.arbitrary X)).discreteTopology

end Factors

end TopologyByExample

/-! ### Extremal disconnectedness along open maps -/

/-- The image of an extremally disconnected space under a continuous open surjection is
extremally disconnected: the closure of an open set `U` is the image of the closure of its
preimage, which is open. -/
theorem IsOpenMap.extremallyDisconnected_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ExtremallyDisconnected X] {f : X → Y} (hfo : IsOpenMap f)
    (hfc : Continuous f) (hfs : Surjective f) : ExtremallyDisconnected Y where
  open_closure U hU := by
    rw [← image_preimage_eq (closure U) hfs, hfo.preimage_closure_eq_closure_preimage hfc]
    exact hfo _ (ExtremallyDisconnected.open_closure _ (hU.preimage hfc))

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Lindelöf times compact -/

/-- The product of a Lindelöf space and a compact space is Lindelöf (the tube lemma). -/
instance lindelofSpace_prod_of_compactSpace [LindelofSpace X] [CompactSpace Y] :
    LindelofSpace (X × Y) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
  have hfin : ∀ x : X, ∃ t : Finset ι, ({x} : Set X) ×ˢ (univ : Set Y) ⊆ ⋃ i ∈ t, U i :=
    fun x ↦ (isCompact_singleton.prod isCompact_univ).elim_finite_subcover U hUo
      fun p _ ↦ hU (mem_univ p)
  choose t ht using hfin
  have htube : ∀ x : X, ∃ u : Set X, IsOpen u ∧ x ∈ u ∧
      u ×ˢ (univ : Set Y) ⊆ ⋃ i ∈ t x, U i := fun x ↦ by
    obtain ⟨u, v, hu, -, hxu, hv, huv⟩ := generalized_tube_lemma isCompact_singleton
      isCompact_univ (isOpen_biUnion fun i _ ↦ hUo i) (ht x)
    exact ⟨u, hu, hxu (mem_singleton x), (prod_mono subset_rfl hv).trans huv⟩
  choose u hu hxu hut using htube
  obtain ⟨s, hs, hsu⟩ := countable_cover_nhds fun x ↦ (hu x).mem_nhds (hxu x)
  refine ⟨⋃ x ∈ s, (t x : Set ι), hs.biUnion fun x _ ↦ (t x).countable_toSet, ?_⟩
  rintro ⟨a, b⟩ -
  obtain ⟨x, hx, hax⟩ := mem_iUnion₂.1 (hsu.symm ▸ mem_univ a : a ∈ ⋃ x ∈ s, u x)
  obtain ⟨i, hi, hab⟩ := mem_iUnion₂.1 (hut x (mk_mem_prod hax (mem_univ b)))
  exact mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨x, hx, hi⟩, hab⟩

/-- The product of a compact space and a Lindelöf space is Lindelöf. -/
instance lindelofSpace_prod_of_compactSpace_left [CompactSpace X] [LindelofSpace Y] :
    LindelofSpace (X × Y) :=
  LindelofSpace.of_continuous_surjective (X := Y × X) continuous_swap Prod.swap_surjective

/-! ### The factors of a product -/

/-- If `X × Y` is Lindelöf and `Y` is nonempty, then `X` is Lindelöf. -/
theorem lindelofSpace_of_prod_left [Nonempty Y] [LindelofSpace (X × Y)] : LindelofSpace X :=
  LindelofSpace.of_continuous_surjective (X := X × Y) continuous_fst Prod.fst_surjective

/-- If `X × Y` is Lindelöf and `X` is nonempty, then `Y` is Lindelöf. -/
theorem lindelofSpace_of_prod_right [Nonempty X] [LindelofSpace (X × Y)] : LindelofSpace Y :=
  LindelofSpace.of_continuous_surjective (X := X × Y) continuous_snd Prod.snd_surjective

/-- If `X × Y` is extremally disconnected and `Y` is nonempty, then `X` is extremally
disconnected. -/
theorem extremallyDisconnected_of_prod_left [Nonempty Y] [ExtremallyDisconnected (X × Y)] :
    ExtremallyDisconnected X :=
  (isOpenMap_fst (X := X) (Y := Y)).extremallyDisconnected_of_surjective continuous_fst
    Prod.fst_surjective

/-- If `X × Y` is extremally disconnected and `X` is nonempty, then `Y` is extremally
disconnected. -/
theorem extremallyDisconnected_of_prod_right [Nonempty X] [ExtremallyDisconnected (X × Y)] :
    ExtremallyDisconnected Y :=
  (isOpenMap_snd (X := X) (Y := Y)).extremallyDisconnected_of_surjective continuous_snd
    Prod.snd_surjective

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Operators.SmythPowerdomain.Basic
section _Consolidated_005

/-!
# Basic facts on the Smyth powerdomain `SmythPowerdomain X`

For any topological space `X`, `SmythPowerdomain X` is the space of nonempty compact saturated
subsets of `X` endowed with the upper Vietoris topology, generated by the boxes
`□U = {K | K ⊆ U}` for `U` open in `X`.

Adapted from `TopologyByExample.OpenProblems.Solutions.SmythRat.Basic` (written under the
direction of Lucas Wiman). This file was refactored into the canonical library by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews it and is
responsible for it.
-/

@[expose] public section

open Set Topology

universe u

namespace TopologyByExample

/-- The Smyth powerdomain (upper Vietoris hyperspace) of a topological space `X`: nonempty compact
saturated subsets of `X` with the upper Vietoris topology. -/
structure SmythPowerdomain (X : Type u) [TopologicalSpace X] : Type u where
  /-- The underlying subset of `X`. -/
  val : Set X
  /-- Nonemptiness of the subset. -/
  nonempty : val.Nonempty
  /-- Compactness of the subset. -/
  isCompact : IsCompact val
  /-- Saturation of the subset. -/
  isSaturated : IsSaturated val

namespace SmythPowerdomain

variable {X : Type u} [TopologicalSpace X]

@[ext]
theorem ext {K L : SmythPowerdomain X} (h : K.val = L.val) : K = L := by
  cases K; cases L; simp only at h; subst h; rfl

/-- The box `□U = {K | K.val ⊆ U}`. -/
def box (U : Set X) : Set (SmythPowerdomain X) := {K | K.val ⊆ U}

/-- The upper Vietoris topology on `SmythPowerdomain X`. -/
instance : TopologicalSpace (SmythPowerdomain X) :=
  TopologicalSpace.generateFrom
    {S : Set (SmythPowerdomain X) | ∃ U : Set X, IsOpen U ∧ S = box U}

/-- Boxes of open sets are open. -/
theorem isOpen_box {U : Set X} (hU : IsOpen U) : IsOpen (box U) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- Every open set containing `K` contains a box `□U` with `K ⊆ U` and `U` open. -/
theorem exists_box_subset {G : Set (SmythPowerdomain X)} (hG : IsOpen G)
    {K : SmythPowerdomain X} (hK : K ∈ G) :
    ∃ U : Set X, IsOpen U ∧ K.val ⊆ U ∧ box U ⊆ G := by
  change TopologicalSpace.GenerateOpen _ G at hG
  induction hG generalizing K with
  | basic s hs =>
    obtain ⟨U, hU, rfl⟩ := hs
    exact ⟨U, hU, hK, fun _ h ↦ h⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨U, hU, hKU, hUs⟩ := ihs hK.1
    obtain ⟨V, hV, hKV, hVt⟩ := iht hK.2
    exact ⟨U ∩ V, hU.inter hV, subset_inter hKU hKV,
      fun L hL ↦ ⟨hUs (hL.trans inter_subset_left), hVt (hL.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hKs⟩ := hK
    obtain ⟨U, hU, hKU, hUs⟩ := ih s hs hKs
    exact ⟨U, hU, hKU, fun L hL ↦ ⟨s, hs, hUs hL⟩⟩

/-- In a `T₁` space every subset is saturated. -/
theorem isSaturated_of_t1Space [T1Space X] (K : Set X) : IsSaturated K := by
  refine Subset.antisymm (fun x hx ↦ ?_) (subset_saturation K)
  by_contra hxK
  have hopen : IsOpen ({x}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  exact hx {x}ᶜ ⟨hopen, fun y hy hxy ↦ hxK (hxy ▸ hy)⟩ rfl

/-- The specialization order of the Smyth powerdomain is reverse inclusion. -/
theorem specLE_iff {K L : SmythPowerdomain X} : SpecLE K L ↔ L.val ⊆ K.val := by
  constructor
  · intro hKL
    rw [← K.isSaturated]
    intro x hxL U ⟨hU, hKU⟩
    exact (specializes_iff_mem_closure.2 hKL).mem_open (isOpen_box hU) hKU hxL
  · intro hLK
    rw [SpecLE, ← specializes_iff_mem_closure, specializes_iff_forall_open]
    intro G hG hKG
    obtain ⟨U, _, hKU, hUG⟩ := exists_box_subset hG hKG
    exact hUG (hLK.trans hKU)

/-- The Smyth powerdomain of any space is `T₀`. -/
theorem t0Space : T0Space (SmythPowerdomain X) := by
  refine ⟨fun K L h ↦ ext (Subset.antisymm ?_ ?_)⟩
  · exact specLE_iff.1 (specializes_iff_mem_closure.1 h.specializes)
  · exact specLE_iff.1 (specializes_iff_mem_closure.1 h.specializes')

end SmythPowerdomain

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Operators.SmythPowerdomain.Countable
section _Consolidated_006

/-!
# Countability of the Smyth hyperspace

If `Y` is second countable, so is `SmythPowerdomain Y` with the upper Vietoris topology:
the boxes `□V`, where `V` runs over the finite unions of members of a
countable basis of `Y`, form a countable subbasis generating the topology. Indeed, a compact set
`K` inside an open set `U` is covered by finitely many basic open sets contained in `U`, so every
box `□U` is the union of the boxes `□V ⊆ □U` of this countable family.

* `SmythRat.secondCountableTopology`: `SmythPowerdomain Y` is second countable;
* `SmythRat.firstCountableTopology`: `SmythPowerdomain Y` is first countable.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SmythPowerdomain

variable {Y : Type*} [TopologicalSpace Y]

/-- A compact set inside an open set is covered by finitely many members of a basis, all contained
in the open set. -/
theorem exists_finite_basis_cover {B : Set (Set Y)} (hB : IsTopologicalBasis B) {K U : Set Y}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ s ⊆ B, s.Finite ∧ K ⊆ ⋃₀ s ∧ ⋃₀ s ⊆ U := by
  have hcov : K ⊆ ⋃ v ∈ {v ∈ B | v ⊆ U}, id v := fun x hx ↦ by
    obtain ⟨v, hvB, hxv, hvU⟩ := hB.exists_subset_of_mem_open (hKU hx) hU
    exact mem_biUnion ⟨hvB, hvU⟩ hxv
  obtain ⟨s, hs, hsf, hKs⟩ :=
    hK.elim_finite_subcover_image (fun v (hv : v ∈ {v ∈ B | v ⊆ U}) ↦ hB.isOpen hv.1) hcov
  refine ⟨s, fun v hv ↦ (hs hv).1, hsf, ?_, sUnion_subset fun v hv ↦ (hs hv).2⟩
  simpa [sUnion_eq_biUnion] using hKs

/-- The countable family of boxes `□V`, `V` a finite union of members of `B`. -/
def finiteUnionBoxes (B : Set (Set Y)) : Set (Set (SmythPowerdomain Y)) :=
  (fun s ↦ box (⋃₀ s)) '' {s | s.Finite ∧ s ⊆ B}

/-- For a basis `B`, the boxes of finite unions of members of `B` generate the upper Vietoris
topology. -/
theorem topology_eq_generateFrom {B : Set (Set Y)} (hB : IsTopologicalBasis B) :
    (inferInstance : TopologicalSpace (SmythPowerdomain Y)) =
      generateFrom (finiteUnionBoxes B) := by
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨s, ⟨-, hsB⟩, rfl⟩
    exact isOpen_box (isOpen_sUnion fun v hv ↦ hB.isOpen (hsB hv))
  · change generateFrom (finiteUnionBoxes B) ≤
      generateFrom {S : Set (SmythPowerdomain Y) | ∃ U : Set Y, IsOpen U ∧ S = box U}
    rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨U, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _ (generateFrom (finiteUnionBoxes B)) _).2 fun K hK ↦ ?_
    obtain ⟨s, hsB, hsf, hKs, hsU⟩ := exists_finite_basis_cover hB K.isCompact hU hK
    exact ⟨box (⋃₀ s), fun L hL ↦ hL.trans hsU,
      isOpen_generateFrom_of_mem ⟨s, ⟨hsf, hsB⟩, rfl⟩, hKs⟩

variable [SecondCountableTopology Y]

/-- The Smyth hyperspace of a second-countable space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology (SmythPowerdomain Y) := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis Y
  exact ⟨⟨finiteUnionBoxes B, (countable_ofPred_finite_subset hBc).image _,
    topology_eq_generateFrom hB⟩⟩

/-- The Smyth hyperspace of a second-countable space is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (SmythPowerdomain Y) := by
  have := secondCountableTopology (Y := Y)
  infer_instance

end TopologyByExample.SmythPowerdomain

end

end _Consolidated_006

-- Source: TopologyByExample.Operators.SmythPowerdomain.Rat
section _Consolidated_007

/-!
# The Smyth hyperspace of the rationals is not core-compact, locally compact or Baire

Let `P = SmythPowerdomain ℚ` (the nonempty compact subsets of `ℚ`) with the upper Vietoris topology.

* `SmythRat.not_coreCompactSpace_of_forall_cover` and
  `SmythRat.not_locallyCompactSpace_of_forall_cover`: if every open neighbourhood `W` of some
  point admits an open cover of the whole space with no finite subfamily covering `W`, the space
  is neither core-compact nor locally compact.
* `SmythRat.exists_cover_no_finite_subcover`: the point `{0}` of `P` has this property. Given
  `W ⊇ □V`, choose a closed ball `C ⊆ V` (not compact, as compact subsets of `ℚ` have empty
  interior) and an open cover `(Oᵢ)` of `C` with no finite subcover; the boxes
  `□(⋃_{i ∈ s} Oᵢ ∪ Cᶜ)`, `s` finite, cover `P` and no finitely many of them cover `□V`.
* `SmythRat.not_coreCompactSpace`, `SmythRat.not_locallyCompactSpace`.
* `SmythRat.not_baireSpace`: the boxes `□(ℚ ∖ {r})`, `r ∈ ℚ`, are countably many dense open sets
  with empty intersection.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; the form of the cover through a non-compact closed
ball (in place of a sequence of rationals converging to an irrational) is the agents' own. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SmythPowerdomain

section General

variable {X : Type*} [TopologicalSpace X]

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not core-compact. -/
theorem not_coreCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ CoreCompactSpace X := by
  intro hc
  obtain ⟨V, hV, hxV, -, hwb⟩ := hc.exists_wayBelowOpen univ isOpen_univ x trivial
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h V hV hxV
  obtain ⟨ℱ, hℱ, hfin, hVℱ⟩ := hwb 𝒰 h𝒰o h𝒰
  exact hno ℱ hℱ hfin hVℱ

/-- If every open neighbourhood `W` of `x` admits an open cover of the whole space with no finite
subfamily covering `W`, the space is not locally compact. -/
theorem not_locallyCompactSpace_of_forall_cover (x : X)
    (h : ∀ W : Set X, IsOpen W → x ∈ W → ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ) :
    ¬ LocallyCompactSpace X := by
  intro hl
  obtain ⟨s, hs, -, hsc⟩ := hl.local_compact_nhds x univ Filter.univ_mem
  obtain ⟨𝒰, h𝒰o, h𝒰, hno⟩ := h (interior s) isOpen_interior (mem_interior_iff_mem_nhds.2 hs)
  obtain ⟨ℱ, hℱ, hfin, hsℱ⟩ := hsc.elim_finite_subcover_image (c := id) h𝒰o
    (by simpa [← sUnion_eq_biUnion] using (subset_univ s).trans h𝒰)
  exact hno ℱ hℱ hfin (interior_subset.trans (by simpa [← sUnion_eq_biUnion] using hsℱ))

end General

/-- The point `{q}` of the Smyth hyperspace of `ℚ`. -/
def singletonPt (q : ℚ) : SmythPowerdomain ℚ :=
  ⟨{q}, singleton_nonempty q, isCompact_singleton, isSaturated_of_t1Space _⟩

instance : Nonempty (SmythPowerdomain ℚ) := ⟨singletonPt 0⟩

/-- Every open neighbourhood `W` of `{0}` in the Smyth hyperspace of `ℚ` admits an open cover of
the whole space with no finite subfamily covering `W`. -/
theorem exists_cover_no_finite_subcover (W : Set (SmythPowerdomain ℚ)) (hW : IsOpen W)
    (h0 : singletonPt 0 ∈ W) : ∃ 𝒰 : Set (Set (SmythPowerdomain ℚ)), (∀ U ∈ 𝒰, IsOpen U) ∧
      univ ⊆ ⋃₀ 𝒰 ∧ ∀ ℱ ⊆ 𝒰, ℱ.Finite → ¬ W ⊆ ⋃₀ ℱ := by
  obtain ⟨V, hV, h0V, hVW⟩ := exists_box_subset hW h0
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV 0 (h0V rfl)
  set C : Set ℚ := Metric.closedBall 0 (ε / 2) with hC
  have hCV : C ⊆ V := (Metric.closedBall_subset_ball (by linarith)).trans hεV
  have hCc : ¬ IsCompact C := by
    intro hc
    have h := Rat.interior_compact_eq_empty hc
    have : (0 : ℚ) ∈ interior C :=
      Metric.ball_subset_interior_closedBall (Metric.mem_ball_self (by linarith))
    simp [h] at this
  obtain ⟨ι, O, hOo, hCO, hno⟩ : ∃ (ι : Type) (O : ι → Set ℚ), (∀ i, IsOpen (O i)) ∧
      C ⊆ ⋃ i, O i ∧ ∀ t : Finset ι, ¬ C ⊆ ⋃ i ∈ t, O i := by
    by_contra! H
    exact hCc (isCompact_of_finite_subcover fun O hO hCO ↦ H _ O hO hCO)
  let f : Finset ι → Set (SmythPowerdomain ℚ) := fun s ↦ box ((⋃ i ∈ s, O i) ∪ Cᶜ)
  refine ⟨f '' univ, ?_, ?_, ?_⟩
  · rintro _ ⟨s, -, rfl⟩
    exact isOpen_box ((isOpen_biUnion fun i _ ↦ hOo i).union
      Metric.isClosed_closedBall.isOpen_compl)
  · intro K _
    have hKC : IsCompact (K.val ∩ C) := K.isCompact.inter_right Metric.isClosed_closedBall
    obtain ⟨t, ht⟩ := hKC.elim_finite_subcover O hOo (inter_subset_right.trans hCO)
    refine ⟨f t, ⟨t, mem_univ _, rfl⟩, fun y hy ↦ ?_⟩
    by_cases hyC : y ∈ C
    · exact Or.inl (ht ⟨hy, hyC⟩)
    · exact Or.inr hyC
  · intro ℱ hℱ hfin hWℱ
    obtain ⟨S, -, hS, hWS⟩ := (exists_subset_image_finite_and (p := fun t ↦ W ⊆ ⋃₀ t)).1
      ⟨ℱ, hℱ, hfin, hWℱ⟩
    classical
    refine hno (hS.toFinset.sup id) fun c hc ↦ ?_
    have hmem : singletonPt c ∈ W := hVW (singleton_subset_iff.2 (hCV hc))
    obtain ⟨_, ⟨s, hsS, rfl⟩, hcs⟩ := hWS hmem
    rcases hcs rfl with hcO | hcC
    · obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 hcO
      refine mem_iUnion₂.2 ⟨i, ?_, hci⟩
      exact Finset.le_sup (f := id) (hS.mem_toFinset.2 hsS) hi
    · exact absurd hc hcC

/-- The Smyth hyperspace of `ℚ` is not core-compact. -/
theorem not_coreCompactSpace : ¬ TopologyByExample.CoreCompactSpace (SmythPowerdomain ℚ) :=
  not_coreCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- The Smyth hyperspace of `ℚ` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace (SmythPowerdomain ℚ) :=
  not_locallyCompactSpace_of_forall_cover (singletonPt 0) exists_cover_no_finite_subcover

/-- For `r ∈ ℚ`, the box `□(ℚ ∖ {r})` is dense in the Smyth hyperspace of `ℚ`. -/
theorem dense_box_compl_singleton (r : ℚ) : Dense (box ({r}ᶜ : Set ℚ)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨K, hK⟩ ↦ ?_
  obtain ⟨V, hV, hKV, hVU⟩ := exists_box_subset hU hK
  obtain ⟨v, hv⟩ := K.nonempty
  obtain ⟨s, hsV, hsr⟩ :=
    (dense_compl_singleton r).inter_open_nonempty V hV ⟨v, hKV hv⟩
  exact ⟨singletonPt s, hVU (singleton_subset_iff.2 hsV), singleton_subset_iff.2 hsr⟩

/-- The Smyth hyperspace of `ℚ` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace (SmythPowerdomain ℚ) := by
  intro _
  have hd : Dense (⋂ r : ℚ, box ({r}ᶜ : Set ℚ)) :=
    dense_iInter_of_isOpen (fun r ↦ isOpen_box isClosed_singleton.isOpen_compl)
      dense_box_compl_singleton
  obtain ⟨K, hK⟩ := hd.nonempty
  obtain ⟨r, hr⟩ := K.nonempty
  exact hK _ ⟨r, rfl⟩ hr rfl

/-- The Smyth hyperspace of `ℚ` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace (SmythPowerdomain ℚ) := by
  intro hc
  obtain ⟨𝒰, h𝒰o, hcov, hno⟩ := exists_cover_no_finite_subcover univ isOpen_univ trivial
  obtain ⟨S, hS, hSfin, hScov⟩ :=
    (isCompact_univ (X := SmythPowerdomain ℚ)).elim_finite_subcover_image
      (fun U hU ↦ h𝒰o U hU) (by simpa [sUnion_eq_biUnion] using hcov)
  exact hno S hS hSfin (by simpa [sUnion_eq_biUnion] using hScov)

/-- For any subset `A ⊆ ℕ`, `{0} ∪ {1 / (n + 1) | n ∈ A}` is a compact subset of `ℚ`. -/
private theorem isCompact_zero_inv_image (A : Set ℕ) :
    IsCompact (insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A)) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert 0 _))
  have h0 : (0 : ℚ) ∈ U i₀ := hi₀
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo i₀) 0 h0
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  have hfin : (insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀).Finite := by
    refine ((Finset.range N).finite_toSet.image (fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ))).subset ?_
    rintro x ⟨rfl | ⟨n, hnA, rfl⟩, hxnot⟩
    · exact (hxnot h0).elim
    · refine ⟨n, ?_, rfl⟩
      simp only [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      push Not at hge
      apply hxnot
      apply hball
      simp only [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero, Rat.cast_div, Rat.cast_one,
        Rat.cast_add, Rat.cast_natCast]
      rw [abs_of_pos (by positivity)]
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hgt : 1 / ε < (n : ℝ) + 1 := lt_of_lt_of_le hN (by exact_mod_cast Nat.le_succ_of_le hge)
      rw [div_lt_iff₀ hpos]
      have hmul := (div_lt_iff₀ hε).mp hgt
      linarith
  have hsub : ∀ x ∈ insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀,
      ∃ i : ι, x ∈ U i := fun x hx ↦ mem_iUnion.mp (hUcov hx.1)
  choose f hf using hsub
  classical
  refine ⟨insert i₀ (hfin.toFinset.attach.image fun x ↦ f x.val (hfin.mem_toFinset.mp x.property)),
    fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · have hxmem : x ∈ insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A) \ U i₀ := ⟨hx, hx0⟩
    refine mem_iUnion₂.mpr ⟨f x hxmem, Finset.mem_insert_of_mem ?_, hf x hxmem⟩
    exact Finset.mem_image.mpr ⟨⟨x, hfin.mem_toFinset.mpr hxmem⟩, Finset.mem_attach _ _, rfl⟩

/-- The Smyth hyperspace of `ℚ` is uncountable. -/
theorem not_countable : ¬ Countable (SmythPowerdomain ℚ) := by
  intro h
  let emb : Set ℕ → SmythPowerdomain ℚ := fun A ↦
    ⟨insert (0 : ℚ) ((fun n : ℕ ↦ (1 : ℚ) / (n + 1 : ℚ)) '' A),
      ⟨0, mem_insert 0 _⟩, isCompact_zero_inv_image A, isSaturated_of_t1Space _⟩
  have hinj : Function.Injective emb := by
    intro A B hAB
    have hval : (emb A).val = (emb B).val := congrArg SmythPowerdomain.val hAB
    ext n
    have hmem (S : Set ℕ) : (1 : ℚ) / (n + 1 : ℚ) ∈ (emb S).val ↔ n ∈ S := by
      simp only [emb, mem_insert_iff, mem_image]
      constructor
      · rintro (h0 | ⟨m, hm, hmeq⟩)
        · exact absurd h0 (ne_of_gt (by positivity))
        · have hinv : ((m : ℚ) + 1) = (n : ℚ) + 1 := by
            have := congrArg Inv.inv hmeq
            simpa using this
          have : m = n := by exact_mod_cast add_right_cancel hinv
          exact this ▸ hm
      · exact fun hn ↦ Or.inr ⟨n, hn, rfl⟩
    rw [← hmem A, hval, hmem B]
  have : Countable (Set ℕ) := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  obtain ⟨n, hn⟩ := hf {k | k ∉ f k}
  have := Set.ext_iff.mp hn n
  tauto

/-- For any compact subset `A` of the Smyth hyperspace of `X`, the union `⋃ K ∈ A, K.val` is
compact in `X`. -/
theorem isCompact_biUnion_val {X : Type*} [TopologicalSpace X] {A : Set (SmythPowerdomain X)}
    (hA : IsCompact A) : IsCompact (⋃ K ∈ A, K.val) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  let W : Finset ι → Set (SmythPowerdomain X) := fun s ↦ box (⋃ i ∈ s, U i)
  have hWo (s : Finset ι) : IsOpen (W s) :=
    isOpen_box (isOpen_biUnion fun i _ ↦ hUo i)
  have hWcov : A ⊆ ⋃ s : Finset ι, W s := by
    intro K hK
    obtain ⟨s, hs⟩ := K.isCompact.elim_finite_subcover U hUo
      (Subset.trans (subset_biUnion_of_mem hK) hUcov)
    exact mem_iUnion.mpr ⟨s, hs⟩
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover W hWo hWcov
  classical
  refine ⟨t.biUnion id, fun x hx ↦ ?_⟩
  obtain ⟨K, hKA, hxK⟩ := mem_iUnion₂.mp hx
  obtain ⟨s, hst, hKs⟩ := mem_iUnion₂.mp (ht hKA)
  obtain ⟨i, his, hxi⟩ := mem_iUnion₂.mp (hKs hxK)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨s, hst, his⟩, hxi⟩

/-- In a Hausdorff space, a point outside a compact set can be separated from it by disjoint open
sets. -/
private theorem separate_point_compact {X : Type*} [TopologicalSpace X] [T2Space X]
    {K : Set X} (hK : IsCompact K) {x : X} (hx : x ∉ K) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ K ⊆ V ∧ Disjoint U V := by
  have hsep (y : X) (hy : y ∈ K) :
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V :=
    t2_separation (fun hxy ↦ hx (hxy ▸ hy))
  choose U V hUo hVo hxU hyV hdisj using fun y : K ↦ hsep y.val y.property
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun y : K ↦ V y) hVo
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩)
  refine ⟨⋂ y ∈ s, U y, ⋃ y ∈ s, V y,
    isOpen_biInter_finset fun y _ ↦ hUo y,
    isOpen_biUnion fun y _ ↦ hVo y,
    mem_iInter₂.mpr fun y _ ↦ hxU y,
    hs,
    Set.disjoint_left.mpr fun z hzU hzV ↦ ?_⟩
  obtain ⟨y, hys, hzy⟩ := mem_iUnion₂.mp hzV
  exact Set.disjoint_left.mp (hdisj y) (mem_iInter₂.mp hzU y hys) hzy

/-- For any Hausdorff space `X`, its Smyth hyperspace is coherent. -/
theorem coherentSpace_of_t2Space {X : Type*} [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CoherentSpace (SmythPowerdomain X) := by
  classical
  refine ⟨fun A B hAc hAs hBc hBs ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  have hAf : A ∈ f := hf fun _ h ↦ h.1
  have hBf : B ∈ f := hf fun _ h ↦ h.2
  have hUA : IsCompact (⋃ M ∈ A, M.val) := isCompact_biUnion_val hAc
  let Kset : Set X :=
    {x : X | ∀ U : Set X, IsOpen U → x ∈ U → {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f}
  have hKclosed : IsClosed Kset := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    simp only [Kset, mem_compl_iff, mem_ofPred_eq, not_forall] at hx
    obtain ⟨U, hUo, hxU, hnotf⟩ := hx
    refine ⟨U, fun y hyU hyK ↦ hnotf (hyK U hUo hyU), hUo, hxU⟩
  have hKsub : Kset ⊆ ⋃ M ∈ A, M.val := by
    intro x hxK
    by_contra hxnot
    obtain ⟨U, V, hUo, hVo, hxU, hsubV, hdisj⟩ := separate_point_compact hUA hxnot
    have hboxV : box V ∈ f := Filter.mem_of_superset hAf fun M hMA ↦
      Subset.trans (subset_biUnion_of_mem hMA) hsubV
    have hhit : {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f := hxK U hUo hxU
    obtain ⟨M, hMV, y, hyM, hyU⟩ := f.nonempty_of_mem (Filter.inter_mem hboxV hhit)
    exact Set.disjoint_left.mp hdisj hyU (hMV hyM)
  have hKcomp : IsCompact Kset := hUA.of_isClosed_subset hKclosed hKsub
  have hbox_mem : ∀ U : Set X, IsOpen U → Kset ⊆ U → box U ∈ f := by
    intro U hUo hKU
    by_contra hnot
    have hcompl : {M : SmythPowerdomain X | (M.val ∩ Uᶜ).Nonempty} ∈ f := by
      have hmem : (box U)ᶜ ∈ f := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      refine Filter.mem_of_superset hmem fun M hM ↦ ?_
      exact Set.not_subset.mp hM
    let g : SmythPowerdomain X → X := fun M ↦
      if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose
    have hg_mem : ∀ M ∈ A ∩ {M : SmythPowerdomain X | (M.val ∩ Uᶜ).Nonempty},
        g M ∈ (⋃ M ∈ A, M.val) ∩ Uᶜ := by
      rintro M ⟨hMA, hMU⟩
      have hspec : g M ∈ M.val ∩ Uᶜ := by
        have hMU' : (M.val ∩ Uᶜ).Nonempty := hMU
        change (if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose) ∈ M.val ∩ Uᶜ
        split_ifs
        exact hMU'.choose_spec
      exact ⟨mem_biUnion hMA hspec.1, hspec.2⟩
    have hmap : (f.map g : Filter X) ≤ Filter.principal (⋃ M ∈ A, M.val) := by
      rw [Filter.le_principal_iff]
      change g ⁻¹' (⋃ M ∈ A, M.val) ∈ f
      exact Filter.mem_of_superset (Filter.inter_mem hAf hcompl) fun M hM ↦ (hg_mem M hM).1
    obtain ⟨x, -, hx_lim⟩ := isCompact_iff_ultrafilter_le_nhds.mp hUA (f.map g) hmap
    have hxUc : x ∈ Uᶜ := by
      have hmemUc : Uᶜ ∈ (f.map g : Filter X) := by
        change g ⁻¹' Uᶜ ∈ f
        exact Filter.mem_of_superset (Filter.inter_mem hAf hcompl) fun M hM ↦ (hg_mem M hM).2
      exact hUo.isClosed_compl.mem_of_tendsto hx_lim hmemUc
    have hxK : x ∈ Kset := by
      intro W hWo hxW
      have hWmap : g ⁻¹' W ∈ f := hx_lim (hWo.mem_nhds hxW)
      refine Filter.mem_of_superset (Filter.inter_mem hcompl hWmap) fun M ⟨hMU, hMW⟩ ↦ ?_
      have hspec : g M ∈ M.val ∩ Uᶜ := by
        have hMU' : (M.val ∩ Uᶜ).Nonempty := hMU
        change (if h : (M.val ∩ Uᶜ).Nonempty then h.choose else M.nonempty.choose) ∈ M.val ∩ Uᶜ
        split_ifs
        exact hMU'.choose_spec
      exact ⟨g M, hspec.1, hMW⟩
    exact hxUc (hKU hxK)
  have hKne : Kset.Nonempty := by
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hmem : box (∅ : Set X) ∈ f := hbox_mem ∅ isOpen_empty (hne ▸ Subset.rfl)
    obtain ⟨M, hM⟩ := f.nonempty_of_mem hmem
    obtain ⟨x, hx⟩ := M.nonempty
    exact hM hx
  let K : SmythPowerdomain X := ⟨Kset, hKne, hKcomp, isSaturated_of_t1Space Kset⟩
  have hsub_of_lim : ∀ L : SmythPowerdomain X, (f : Filter (SmythPowerdomain X)) ≤ 𝓝 L →
      K.val ⊆ L.val := by
    intro L hL x hxK
    by_contra hxL
    obtain ⟨U, V, hUo, hVo, hxU, hsubV, hdisj⟩ := separate_point_compact L.isCompact hxL
    have hboxV : box V ∈ f := hL ((isOpen_box hVo).mem_nhds hsubV)
    have hhit : {M : SmythPowerdomain X | (M.val ∩ U).Nonempty} ∈ f := hxK U hUo hxU
    obtain ⟨M, hMV, y, hyM, hyU⟩ := f.nonempty_of_mem (Filter.inter_mem hboxV hhit)
    exact Set.disjoint_left.mp hdisj hyU (hMV hyM)
  obtain ⟨LA, hLA, hLA_lim⟩ :=
    isCompact_iff_ultrafilter_le_nhds.mp hAc f (Filter.le_principal_iff.mpr hAf)
  obtain ⟨LB, hLB, hLB_lim⟩ :=
    isCompact_iff_ultrafilter_le_nhds.mp hBc f (Filter.le_principal_iff.mpr hBf)
  have hKA : K ∈ A := by
    rw [← hAs]
    intro W ⟨hWo, hAW⟩
    obtain ⟨U, hUo, hLAU, hUW⟩ := exists_box_subset hWo (hAW hLA)
    exact hUW (Subset.trans (hsub_of_lim LA hLA_lim) hLAU)
  have hKB : K ∈ B := by
    rw [← hBs]
    intro W ⟨hWo, hBW⟩
    obtain ⟨U, hUo, hLBU, hUW⟩ := exists_box_subset hWo (hBW hLB)
    exact hUW (Subset.trans (hsub_of_lim LB hLB_lim) hLBU)
  refine ⟨K, ⟨hKA, hKB⟩, fun W hW ↦ ?_⟩
  obtain ⟨V, hVW, hVo, hKV⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hUo, hKU, hUV⟩ := exists_box_subset hVo hKV
  exact Filter.mem_of_superset (hbox_mem U hUo hKU) (Subset.trans hUV hVW)

/-- The Smyth hyperspace of `ℚ` is coherent. -/
theorem coherentSpace : TopologyByExample.CoherentSpace (SmythPowerdomain ℚ) :=
  coherentSpace_of_t2Space

/-- Arrow-form transfer theorem: the Smyth hyperspace of any Hausdorff space is coherent. -/
theorem coherentSpace_of_t2 {X : Type*} [TopologicalSpace X] (h : T2Space X) :
    TopologyByExample.CoherentSpace (SmythPowerdomain X) :=
  coherentSpace_of_t2Space

end TopologyByExample.SmythPowerdomain

end

end _Consolidated_007

-- Source: TopologyByExample.Operators.SmythPowerdomain.Scott
section _Consolidated_008

/-!
# The Smyth hyperspace of a metric space carries the Scott topology

For a metric space `Y`, the upper Vietoris topology on the Smyth hyperspace `SmythPowerdomain Y`
(nonempty compact subsets of `Y`, ordered by reverse inclusion) coincides with the Scott topology
of its specialisation order.

* Open sets are Scott open (this holds for any Hausdorff `Y`): if a filtered family `D` of
  nonempty compact sets has least upper bound `s` in an open set, then `s` lies in a box `□U`, the
  intersection of `D` is contained in `s ⊆ U`, and by compactness some member of `D` lies in `U`.
* Scott-open sets are open: if a Scott-open `G ∋ K` contained no box neighbourhood of `K`, pick
  `Lₙ ∉ G` inside the `1/(n+1)`-thickening of `K`. The sets `Mₙ = K ∪ ⋃_{j ≥ n} Lⱼ` are compact
  (`isCompact_union_iUnion_of_thickening`), decrease, and have intersection `K`
  (`iInter_union_iUnion_of_thickening_subset`), so `K` is their least upper bound; Scott openness
  puts some `Mₙ` in `G`, and then `Lₙ ⊆ Mₙ` is in `G` as well, a contradiction.

The main result is `SmythRat.scottTopologySpace`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.SmythPowerdomain

section T2

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- Open sets of the Smyth hyperspace of a Hausdorff space are Scott open for its specialisation
order. -/
theorem isScottOpenSpec_of_isOpen {G : Set (SmythPowerdomain Y)} (hG : IsOpen G) :
    IsScottOpenSpec G := by
  refine ⟨IsOpen.isSaturated hG, fun D hD hdir s hs hsG ↦ ?_⟩
  obtain ⟨U, hU, hsU, hUG⟩ := exists_box_subset hG hsG
  obtain ⟨d₀, hd₀⟩ := hD
  have : Nonempty D := ⟨⟨d₀, hd₀⟩⟩
  have hdir' : Directed (· ⊇ ·) fun d : D ↦ d.val.val := fun a b ↦ by
    obtain ⟨c, hc, hac, hbc⟩ := hdir a a.property b b.property
    exact ⟨⟨c, hc⟩, specLE_iff.1 hac, specLE_iff.1 hbc⟩
  have hI : (⋂ d : D, d.val.val).Nonempty :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hdir'
      (fun d ↦ d.val.nonempty) (fun d ↦ d.val.isCompact)
      (fun d ↦ d.val.isCompact.isClosed)
  have hIc : IsCompact (⋂ d : D, d.val.val) :=
    d₀.isCompact.of_isClosed_subset
      (isClosed_iInter fun d ↦ d.val.isCompact.isClosed)
      (iInter_subset (fun d : D ↦ d.val.val) ⟨d₀, hd₀⟩)
  let I : SmythPowerdomain Y := ⟨_, hI, hIc, isSaturated_of_t1Space _⟩
  have hIs : I.val ⊆ s.val := specLE_iff.1 <| hs.2 I fun d hd ↦
    specLE_iff.2 (iInter_subset (fun d : D ↦ d.val.val) ⟨d, hd⟩)
  obtain ⟨d, hd⟩ :=
    exists_subset_nhds_of_isCompact hdir' (fun d ↦ d.val.isCompact)
      (hU.mem_nhdsSet.2 (hIs.trans hsU))
  exact ⟨d.val, d.property, hUG hd⟩

end T2

variable {Y : Type*} [MetricSpace Y]

/-- If compact sets `Lⱼ` lie in the `1/(j+1)`-thickenings of a compact set `K`, then
`K ∪ ⋃_{j ≥ n} Lⱼ` is compact. -/
theorem isCompact_union_iUnion_of_thickening {K : Set Y} (hK : IsCompact K) {L : ℕ → Set Y}
    (hL : ∀ j, IsCompact (L j)) (hLK : ∀ j, L j ⊆ thickening (1 / ((j : ℝ) + 1)) K) (n : ℕ) :
    IsCompact (K ∪ ⋃ j ≥ n, L j) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hK.elim_finite_subcover U hU (subset_union_left.trans hcov)
  obtain ⟨δ, hδ, hδV⟩ := hK.exists_thickening_subset_open (isOpen_biUnion fun i _ ↦ hU i) ht₀
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  have hfin : IsCompact (⋃ j ∈ Finset.Ico n N, L j) :=
    (Finset.Ico n N).isCompact_biUnion fun j _ ↦ hL j
  obtain ⟨t₁, ht₁⟩ := hfin.elim_finite_subcover U hU fun x hx ↦ by
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact hcov (Or.inr (mem_iUnion₂.2 ⟨j, (Finset.mem_Ico.1 hj).1, hxj⟩))
  refine ⟨t₀ ∪ t₁, ?_⟩
  rintro x (hx | hx)
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
  rcases lt_or_ge j N with hjN | hjN
  · obtain ⟨i, hi, hxi⟩ :=
      mem_iUnion₂.1 (ht₁ (mem_iUnion₂.2 ⟨j, Finset.mem_Ico.2 ⟨hj, hjN⟩, hxj⟩))
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hi, hxi⟩
  · have hle : 1 / ((j : ℝ) + 1) ≤ δ :=
      le_trans (by gcongr) hN.le
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hδV (thickening_mono hle K (hLK j hxj)))
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩

/-- If sets `Lⱼ` lie in the `1/(j+1)`-thickenings of a nonempty closed set `K`, then the
intersection over `n` of `K ∪ ⋃_{j ≥ n} Lⱼ` is contained in `K`. -/
theorem iInter_union_iUnion_of_thickening_subset {K : Set Y} (hK : IsClosed K)
    (hne : K.Nonempty) {L : ℕ → Set Y}
    (hLK : ∀ j, L j ⊆ thickening (1 / ((j : ℝ) + 1)) K) :
    ⋂ n, (K ∪ ⋃ j ≥ n, L j) ⊆ K := by
  intro x hx
  by_contra hxK
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt ((hK.notMem_iff_infDist_pos hne).1 hxK)
  rcases mem_iInter.1 hx N with h | h
  · exact hxK h
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
  have h₁ := (mem_thickening_iff_infDist_lt hne).1 (hLK j hxj)
  have h₂ : 1 / ((j : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
  linarith

/-- Scott-open sets of the Smyth hyperspace of a metric space are open. -/
theorem isOpen_of_isScottOpenSpec {G : Set (SmythPowerdomain Y)} (hG : IsScottOpenSpec G) :
    IsOpen G := by
  refine isOpen_iff_forall_mem_open.2 fun K hK ↦ ?_
  by_contra hno
  push Not at hno
  have hL : ∀ n : ℕ, ∃ L : SmythPowerdomain Y,
      L.val ⊆ thickening (1 / ((n : ℝ) + 1)) K.val ∧ L ∉ G := by
    intro n
    by_contra h
    push Not at h
    exact hno (box (thickening (1 / ((n : ℝ) + 1)) K.val)) (fun L hL ↦ h L hL)
      (isOpen_box isOpen_thickening) (self_subset_thickening (by positivity) _)
  choose L hLK hLG using hL
  let M : ℕ → SmythPowerdomain Y := fun n ↦
    ⟨K.val ∪ ⋃ j ≥ n, (L j).val, K.nonempty.mono subset_union_left,
      isCompact_union_iUnion_of_thickening K.isCompact (fun j ↦ (L j).isCompact) hLK n,
      isSaturated_of_t1Space _⟩
  have hanti : ∀ {m n : ℕ}, m ≤ n → (M n).val ⊆ (M m).val := fun hmn ↦
    union_subset_union_right _ (iUnion₂_mono' fun j hj ↦ ⟨j, hmn.trans hj, subset_rfl⟩)
  have hdir : DirectedOn SpecLE (range M) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨M (max i j), mem_range_self _, specLE_iff.2 (hanti (le_max_left i j)),
      specLE_iff.2 (hanti (le_max_right i j))⟩
  have hlub : IsSpecLUB (range M) K := by
    refine ⟨?_, fun u hu ↦ specLE_iff.2 ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact specLE_iff.2 subset_union_left
    · exact (subset_iInter fun n ↦ specLE_iff.1 (hu (M n) (mem_range_self n))).trans
        (iInter_union_iUnion_of_thickening_subset K.isCompact.isClosed K.nonempty hLK)
  obtain ⟨_, ⟨n, rfl⟩, hnG⟩ := hG.2 (range M) (range_nonempty M) hdir K hlub hK
  refine hLG n (isSaturated_iff_forall_specLE.1 hG.1 _ hnG _ (specLE_iff.2 ?_))
  exact subset_union_of_subset_right
    (subset_iUnion₂ (s := fun j (_ : j ≥ n) ↦ (L j).val) n le_rfl) _

/-- The Smyth hyperspace of a metric space carries the Scott topology of its specialisation
order. -/
theorem scottTopologySpace_metric : ScottTopologySpace (SmythPowerdomain Y) :=
  ⟨fun _ ↦ ⟨isScottOpenSpec_of_isOpen, isOpen_of_isScottOpenSpec⟩⟩


/-- The Smyth powerdomain of a metrizable space carries the Scott topology. -/
theorem scottTopologySpace {Y : Type*} [TopologicalSpace Y]
    (_ : TopologicalSpace.MetrizableSpace Y) :
    ScottTopologySpace (SmythPowerdomain Y) :=
  let : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  scottTopologySpace_metric

end TopologyByExample.SmythPowerdomain

end

end _Consolidated_008

-- Source: TopologyByExample.Operators.SmythPowerdomain.Sober
section _Consolidated_009

/-!
# The Smyth hyperspace of a regular Hausdorff space is sober

Let `Y` be a regular Hausdorff space and `SmythPowerdomain Y` its Smyth hyperspace (nonempty compact
subsets of `Y`, with the upper Vietoris topology generated by the boxes `□U = {K | K ⊆ U}`).
We prove:

* `SmythRat.soberSpace`: `SmythPowerdomain Y` is sober;
* `SmythRat.wellFilteredSpace`: `SmythPowerdomain Y` is well-filtered.

For an irreducible closed set `F` of the hyperspace, let `H` be the family of open sets of `Y`
containing some member of `F` (`SmythRat.openFilter`). It is closed under finite intersections
(by irreducibility of `F`), and by regularity every member of `H` contains the closure of a
smaller member. Compactness then shows that every open set containing `A = ⋂ H` lies in `H`
(`SmythRat.mem_openFilter_of_sInter_subset`); hence `A` is nonempty and compact, `A ∈ F`, and
`A ⊆ L` for every `L ∈ F`. Since the specialisation order is reverse inclusion, `A` is a generic
point of `F`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SmythPowerdomain

variable {Y : Type*} [TopologicalSpace Y] {F : Set (SmythPowerdomain Y)}

/-- For a set `F` of points of the Smyth hyperspace, the open sets of `Y` containing some member
of `F`. -/
def openFilter (F : Set (SmythPowerdomain Y)) : Set (Set Y) :=
  {U | IsOpen U ∧ ∃ K ∈ F, K.val ⊆ U}

/-- If `F` is nonempty, the whole space belongs to `openFilter F`. -/
theorem univ_mem_openFilter (hF : F.Nonempty) : univ ∈ openFilter F :=
  ⟨isOpen_univ, hF.some, hF.some_mem, subset_univ _⟩

/-- `openFilter F` is upward closed among open sets. -/
theorem openFilter_mono {U V : Set Y} (hU : U ∈ openFilter F) (hV : IsOpen V) (hUV : U ⊆ V) :
    V ∈ openFilter F :=
  let ⟨_, K, hK, hKU⟩ := hU
  ⟨hV, K, hK, hKU.trans hUV⟩

/-- If `F` is preirreducible, `openFilter F` is closed under binary intersections. -/
theorem inter_mem_openFilter (hF : IsPreirreducible F) {U V : Set Y} (hU : U ∈ openFilter F)
    (hV : V ∈ openFilter F) : U ∩ V ∈ openFilter F := by
  obtain ⟨hUo, K, hK, hKU⟩ := hU
  obtain ⟨hVo, L, hL, hLV⟩ := hV
  obtain ⟨M, hMF, hMU, hMV⟩ :=
    hF (box U) (box V) (isOpen_box hUo) (isOpen_box hVo) ⟨K, hK, hKU⟩ ⟨L, hL, hLV⟩
  exact ⟨hUo.inter hVo, M, hMF, subset_inter hMU hMV⟩

/-- If `F` is irreducible, `openFilter F` is closed under finite intersections. -/
theorem sInter_mem_openFilter (hF : IsIrreducible F) {s : Set (Set Y)} (hs : s.Finite)
    (hsH : s ⊆ openFilter F) : ⋂₀ s ∈ openFilter F := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using univ_mem_openFilter hF.nonempty
  | @insert V s _ _ ih =>
    rw [sInter_insert]
    exact inter_mem_openFilter hF.isPreirreducible (hsH (mem_insert _ _))
      (ih ((subset_insert _ _).trans hsH))

/-- In a regular space, every member of `openFilter F` contains the closure of another member. -/
theorem exists_closure_subset_of_mem_openFilter [RegularSpace Y] {U : Set Y}
    (hU : U ∈ openFilter F) : ∃ V ∈ openFilter F, closure V ⊆ U := by
  obtain ⟨hUo, K, hK, hKU⟩ := hU
  obtain ⟨V, hVo, hKV, hVU⟩ := K.isCompact.exists_isOpen_closure_subset (hUo.mem_nhdsSet.2 hKU)
  exact ⟨V, ⟨hVo, K, hK, hKV⟩, hVU⟩

/-- In a regular space, for irreducible `F`, every open set containing `⋂₀ openFilter F` belongs
to `openFilter F`. -/
theorem mem_openFilter_of_sInter_subset [RegularSpace Y] (hF : IsIrreducible F) {U : Set Y}
    (hUo : IsOpen U) (hU : ⋂₀ openFilter F ⊆ U) : U ∈ openFilter F := by
  obtain ⟨K, hK⟩ := hF.nonempty
  have hcov : K.val ⊆ ⋃ V ∈ openFilter F, U ∪ (closure V)ᶜ := by
    intro x _
    by_cases hxU : x ∈ U
    · exact mem_biUnion (univ_mem_openFilter hF.nonempty) (Or.inl hxU)
    · obtain ⟨V, hV, hxV⟩ : ∃ V ∈ openFilter F, x ∉ V := by
        by_contra! h
        exact hxU (hU (mem_sInter.2 h))
      obtain ⟨W, hW, hWV⟩ := exists_closure_subset_of_mem_openFilter hV
      exact mem_biUnion hW (Or.inr fun hxW ↦ hxV (hWV hxW))
  obtain ⟨b, hbH, hb, hKb⟩ := K.isCompact.elim_finite_subcover_image
    (fun V _ ↦ hUo.union isClosed_closure.isOpen_compl) hcov
  have hWo : IsOpen (U ∪ ⋃ V ∈ b, (closure V)ᶜ) :=
    hUo.union (isOpen_biUnion fun V _ ↦ isClosed_closure.isOpen_compl)
  have hKW : K.val ⊆ U ∪ ⋃ V ∈ b, (closure V)ᶜ := by
    refine hKb.trans (iUnion₂_subset fun V hV ↦ union_subset subset_union_left ?_)
    exact subset_union_of_subset_right
      (subset_biUnion_of_mem (u := fun V ↦ (closure V)ᶜ) hV) _
  refine openFilter_mono (inter_mem_openFilter hF.isPreirreducible ⟨hWo, K, hK, hKW⟩
    (sInter_mem_openFilter hF hb hbH)) hUo ?_
  rintro x ⟨hxU | hx, hxb⟩
  · exact hxU
  · obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.1 hx
    exact absurd (subset_closure (hxb V hV)) hxV

/-- In a regular space, for irreducible `F`, the set `⋂₀ openFilter F` is nonempty. -/
theorem sInter_openFilter_nonempty [RegularSpace Y] (hF : IsIrreducible F) :
    (⋂₀ openFilter F).Nonempty := by
  by_contra h
  obtain ⟨-, K, -, hK⟩ := mem_openFilter_of_sInter_subset hF isOpen_empty
    (not_nonempty_iff_eq_empty.1 h).subset
  exact K.nonempty.ne_empty (subset_empty_iff.1 hK)

/-- In a regular space, for irreducible `F`, the set `⋂₀ openFilter F` is compact. -/
theorem isCompact_sInter_openFilter [RegularSpace Y] (hF : IsIrreducible F) :
    IsCompact (⋂₀ openFilter F) := by
  refine isCompact_of_finite_subcover fun U hUo hsub ↦ ?_
  obtain ⟨-, K, hK, hKU⟩ := mem_openFilter_of_sInter_subset hF (isOpen_iUnion hUo) hsub
  obtain ⟨t, ht⟩ := K.isCompact.elim_finite_subcover U hUo hKU
  have hmem : (⋃ i ∈ t, U i) ∈ openFilter F := ⟨isOpen_biUnion fun i _ ↦ hUo i, K, hK, ht⟩
  exact ⟨t, sInter_subset_of_mem hmem⟩

/-- For irreducible `F` in the Smyth hyperspace of a regular `T₁` space, the point
`⋂₀ openFilter F` of the hyperspace (it is shown below to be a generic point of the closure
of `F`). -/
noncomputable def genericPt [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F) :
    SmythPowerdomain Y :=
  ⟨⋂₀ openFilter F, sInter_openFilter_nonempty hF, isCompact_sInter_openFilter hF,
    isSaturated_of_t1Space _⟩

/-- `genericPt hF` lies in `F` when `F` is closed. -/
theorem genericPt_mem [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F) (hFc : IsClosed F) :
    genericPt hF ∈ F := by
  by_contra h
  obtain ⟨U, hUo, hAU, hUF⟩ := exists_box_subset hFc.isOpen_compl h
  obtain ⟨-, K, hK, hKU⟩ := mem_openFilter_of_sInter_subset hF hUo hAU
  exact hUF hKU hK

/-- `genericPt hF` is contained in every member of `F`. -/
theorem genericPt_subset [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F)
    {L : SmythPowerdomain Y} (hL : L ∈ F) : (genericPt hF).val ⊆ L.val := by
  intro x hx
  by_contra hxL
  have hmem : ({x}ᶜ : Set Y) ∈ openFilter F :=
    ⟨isOpen_compl_singleton, L, hL, fun y hy hyx ↦ hxL (hyx ▸ hy)⟩
  exact hx _ hmem (mem_singleton x)

/-- `genericPt hF` is a generic point of the irreducible closed set `F`. -/
theorem isGenericPoint_genericPt [T1Space Y] [RegularSpace Y] (hF : IsIrreducible F)
    (hFc : IsClosed F) : IsGenericPoint (genericPt hF) F := by
  refine isGenericPoint_def.2 (Subset.antisymm ?_ fun L hL ↦ ?_)
  · exact closure_minimal (singleton_subset_iff.2 (genericPt_mem hF hFc)) hFc
  · exact specLE_iff.2 (genericPt_subset hF hL)

/-- The Smyth hyperspace of a regular Hausdorff space is sober. -/
theorem soberSpace (_ : T2Space Y) (_ : RegularSpace Y) : SoberSpace (SmythPowerdomain Y) :=
  { sober := fun hF hFc ↦ ⟨_, isGenericPoint_genericPt hF hFc⟩
    toT0Space := t0Space }

/-- The Smyth hyperspace of a regular Hausdorff space is well-filtered. -/
theorem wellFilteredSpace (h2 : T2Space Y) (hr : RegularSpace Y) :
    WellFilteredSpace (SmythPowerdomain Y) :=
  have := soberSpace h2 hr
  wellFilteredSpace_of_soberSpace

end TopologyByExample.SmythPowerdomain

end

end _Consolidated_009

-- Source: TopologyByExample.Operators.SmythPowerdomain
section _Consolidated_010

/-!
# The Smyth powerdomain (upper Vietoris hyperspace)

Aggregator module re-exporting `TopologyByExample.SmythPowerdomain` and its transfer theorems
(`t0Space`, `secondCountableTopology`, `soberSpace`, `scottTopologySpace`) together with the
rational counterexample theorems (`rat_not_coreCompactSpace`, `rat_not_baireSpace`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.SmythPowerdomain

/-- `SmythPowerdomain ℚ` is not core-compact. -/
theorem rat_not_coreCompactSpace : ¬ CoreCompactSpace (SmythPowerdomain ℚ) :=
  not_coreCompactSpace

/-- `SmythPowerdomain ℚ` is not a Baire space. -/
theorem rat_not_baireSpace : ¬ BaireSpace (SmythPowerdomain ℚ) :=
  not_baireSpace

end TopologyByExample.SmythPowerdomain

end

end _Consolidated_010

-- Source: TopologyByExample.Operators.UniqueSequentialLimitsPower
section _Consolidated_011

/-!
# Unique sequential limits in products

Every product of spaces with unique sequential limits has unique sequential limits.
For a power indexed by a nonempty type, the converse follows from the diagonal map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Topology

namespace TopologyByExample

/-- In a product, uniqueness of sequential limits can be checked coordinatewise. -/
theorem uniqueSequentialLimitsSpace_pi {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, UniqueSequentialLimitsSpace (Y i)] :
    UniqueSequentialLimitsSpace (∀ i, Y i) := by
  refine ⟨fun {u a b} ha hb ↦ funext fun i ↦ ?_⟩
  exact UniqueSequentialLimitsSpace.eq_of_tendsto
    (tendsto_pi_nhds.mp ha i) (tendsto_pi_nhds.mp hb i)

/-- A power with a nonempty index set has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_power_iff {ι X : Type*} [Nonempty ι] [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ι → X) ↔ UniqueSequentialLimitsSpace X := by
  refine ⟨fun h ↦ ⟨fun {u a b} ha hb ↦ ?_⟩, fun _ ↦ uniqueSequentialLimitsSpace_pi⟩
  have hd : Continuous (fun x : X ↦ fun _ : ι ↦ x) := continuous_pi fun _ ↦ continuous_id
  have he := h.eq_of_tendsto ((hd.tendsto a).comp ha) ((hd.tendsto b).comp hb)
  exact congrFun he (Classical.arbitrary ι)

/-- A countable power has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_pi_nat_iff {X : Type*} [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ℕ → X) ↔ UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_power_iff

end TopologyByExample

end

end _Consolidated_011
