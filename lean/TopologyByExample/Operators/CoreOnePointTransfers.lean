/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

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
          have hf0 : f 0 = t := by ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul,
              add_zero, f]
          rw [hf0, ht])
        have hg1 : g 1 = x := OnePoint.coe_injective (by
          rw [hg 1]
          have hf1 : f 1 = s := by ext; simp only [Icc.coe_one, sub_self, zero_mul, one_mul,
              zero_add, f]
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

/-- If `OnePoint X` is locally injectively path connected, then so is `X`, an open subspace. -/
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
      ext x; simp only [OnePoint.coe_preimage_infty, mem_empty_iff_false]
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
      ext x; simp only [OnePoint.coe_preimage_infty, mem_empty_iff_false]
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
      · simp only [union_singleton, hs0, ↓reduceIte, mem_insert_iff, mem_image, mem_compl_iff,
          OnePoint.coe_ne_infty, and_false, exists_const, or_false]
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
  source' := by simp only [Icc.coe_zero, ↓reduceIte]
  target' := by simp only [Icc.coe_one, one_ne_zero, ↓reduceIte, sub_self, div_one, add_zero]

private theorem rayLeft_injective (x : ℝ) : Injective (rayLeft x) := by
  intro s t hst
  dsimp only [rayLeft, Icc.coe_eq_zero, Path.coe_mk', ContinuousMap.coe_mk] at hst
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
  dsimp only [rayLeft, Icc.coe_eq_zero, Path.coe_mk', ContinuousMap.coe_mk]
  by_cases ht : (t : ℝ) = 0
  · exact Or.inl (by simp [ht])
  · exact Or.inr ⟨x + (1 - (t : ℝ)) / (t : ℝ), by simp [ht]⟩

/-- `OnePoint (ℝ ⊕ ℝ)` is injectively path connected: two points on the same copy of `ℝ` are joined
by a linear segment, a point and `∞` by `rayLeft` or its mirror image, and points on opposite copies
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
          source' := by simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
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
            dsimp only [unitInterval.symm] at this
            linarith)
        · obtain ⟨p, hp, _⟩ := rayR y
          refine ⟨p.symm, fun s t hst ↦ ?_⟩
          have h1 := hp hst
          exact Subtype.ext (by
            have := congrArg Subtype.val h1
            dsimp only [unitInterval.symm] at this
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
              dsimp only [unitInterval.symm] at this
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
            dsimp only at h2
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
            dsimp only at h2
            exact Subtype.ext (by linarith)
        · obtain ⟨pR, hpR, hrangeR⟩ := rayR x
          let pL := rayLeft y
          refine ⟨pR.symm.trans pL, fun s t hst ↦ ?_⟩
          have hpR_symm_inj : Injective pR.symm := fun u v huv ↦ by
            have h1 := hpR huv
            exact Subtype.ext (by
              have := congrArg Subtype.val h1
              dsimp only [unitInterval.symm] at this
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
            dsimp only at h2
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
            dsimp only at h2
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
  simp only [mem_insert_iff, Sum.inr.injEq, mem_image, reduceCtorEq, and_false, exists_const,
      or_false]

private theorem wNat_window {b : WLabel} {S : Set ℕ} {n : ℕ} :
    wNat n ∈ wWindow b S ↔ n ∈ S := by
  change (Sum.inl n : ℕ ⊕ WLabel) ∈ insert (Sum.inr b) (Sum.inl '' S) ↔ n ∈ S
  simp only [mem_insert_iff, reduceCtorEq, mem_image, Sum.inl.injEq, exists_eq_right, false_or]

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
      simp only [ne_eq, Sum.inl.injEq]
    · rw [← isOpen_compl_iff]
      intro c _
      change wNat ⁻¹' ({wTip l}ᶜ : Set WilanskyCoherenceSpace) ∈ wTraceFilter c
      have : wNat ⁻¹' ({wTip l}ᶜ : Set WilanskyCoherenceSpace) = univ := by
        ext i
        change (Sum.inl i : ℕ ⊕ WLabel) ≠ Sum.inr l ↔ True
        simp only [ne_eq, reduceCtorEq, not_false_eq_true]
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
    simpa only [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap _ h1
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
