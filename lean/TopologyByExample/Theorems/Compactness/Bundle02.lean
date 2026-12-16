/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Encodable.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Defs
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.OrderIsoNat
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.SetTheory.Ordinal.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Closure
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle07
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Compactness.Bundle02`

Consolidated from 38 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.FirstCountableLinearlyLindelofCh
section _Consolidated_001

/-!
# Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf

A space is *linearly Lindelöf* if every open cover that is linearly ordered by inclusion has a
countable subcover. Arhangel'skii and Buzyakova showed that a first-countable linearly Lindelöf
space has at most `𝔠` points, and a linearly Lindelöf space of network weight below `ℵ_ω` is
Lindelöf. Under CH these combine: every first-countable, Hausdorff, linearly Lindelöf space is
Lindelöf. This file proves that consequence directly, by one closing-off argument of length `ω₁`.

## Main results

* `TopologyByExample.LinearlyLindelof.mk_closure_le_pow_aleph0`: in a first-countable Hausdorff
  space, `#(closure s) ≤ #s ^ ℵ₀`.
* `TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`: under `𝔠 = ℵ₁`, a first-countable
  Hausdorff space in which every open cover linearly ordered by inclusion has a countable subcover
  is Lindelöf.

## Proof

Fix an open cover and, for each point `x`, a member `U x` of it containing `x`. Close off along
`ω₁`: each stage adds the closure of what has been built so far and, for every countable subset `C`
built so far, a point outside `⋃ c ∈ C, U c` if there is one. Under CH every stage has at most
`ℵ₁` points (closures by the first lemma, countable subsets since `ℵ₁ ^ ℵ₀ = ℵ₁`), so the union `F`
has at most `ℵ₁` points; it is closed because a sequence in `F` lies in one stage. Listing `F`
along `ω₁` gives an increasing open cover `Fᶜ ∪ ⋃ {U y : y listed before ξ}`; a countable subcover
yields a countable `C ⊆ F` with `F ⊆ ⋃ c ∈ C, U c`. As `C` lies in one stage, a point outside that
union would have been added to `F`; so the countably many `U c` cover the space.

## References

* A. V. Arhangel'skii and R. Z. Buzyakova, *On linearly Lindelöf and strongly discrete
  Lindelöf spaces*, Proc. Amer. Math. Soc. 127 (1999), Thm 3.1 (reported in E. Pearl's chapter
  of *Open Problems in Topology II*; the closing-off argument here is our own reconstruction).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology Filter

universe u

namespace TopologyByExample.LinearlyLindelof

/-- In a first-countable Hausdorff space the closure of a set `s` has at most `#s ^ ℵ₀` points:
every point of the closure is the limit of a sequence in `s`. -/
theorem mk_closure_le_pow_aleph0 {X : Type u} [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] (s : Set X) : #(closure s) ≤ #s ^ ℵ₀ := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, -⟩
  · simp
  have : Nonempty X := ⟨a⟩
  let g : (ℕ → s) → X := fun f ↦ limUnder atTop fun n ↦ (f n : X)
  have hsub : closure s ⊆ range g := by
    intro x hx
    obtain ⟨f, hfs, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨fun n ↦ ⟨f n, hfs n⟩, hfx.limUnder_eq⟩
  calc #(closure s) ≤ #(range g) := mk_le_mk_of_subset hsub
    _ ≤ #(ℕ → s) := mk_range_le
    _ = #s ^ ℵ₀ := by rw [mk_arrow]; simp

section Omega1

/-- The well order `ω₁`, as a type. -/
private abbrev Omega1 : Type u := (ℵ₁ : Cardinal.{u}).ord.ToType

private lemma mk_omega : #Omega1.{u} = ℵ₁ := mk_ord_toType _

private lemma not_countable_univ : ¬ (Set.univ : Set Omega1.{u}).Countable := fun hc ↦ by
  have h : #Omega1.{u} ≤ ℵ₀ := by
    rw [← mk_univ]
    exact le_aleph0_iff_set_countable.2 hc
  rw [mk_omega] at h
  exact (lt_aleph_one_iff.2 h).ne rfl

private lemma countable_Iio (i : Omega1.{u}) : (Iio i).Countable := by
  have h := mk_Iio_lt i (by rw [mk_omega, Ordinal.type_toType])
  rw [mk_omega] at h
  exact le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 h)

private lemma countable_Iic (i : Omega1.{u}) : (Iic i).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio i).insert i

/-- Every countable subset of `ω₁` is bounded above. -/
private lemma bddAbove_of_countable {S : Set Omega1.{u}} (hS : S.Countable) : BddAbove S := by
  by_contra h
  refine not_countable_univ ((hS.biUnion fun s _ ↦ countable_Iic s).mono fun i _ ↦ ?_)
  obtain ⟨s, hs, hlt⟩ := not_bddAbove_iff.1 h i
  exact mem_biUnion hs hlt.le

private lemma exists_gt (i : Omega1.{u}) : ∃ j, i < j := by
  by_contra! h
  exact not_countable_univ ((countable_Iic i).mono fun j _ ↦ h j)

/-- **Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf.** The hypothesis
`hLL` says that `X` is linearly Lindelöf: every open cover linearly ordered by inclusion has a
countable subcover. -/
theorem lindelofSpace_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{u})) {X : Type u} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X]
    (hLL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, U ⊆ V ∨ V ⊆ U) → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = Set.univ) :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} V hVo hcov ↦ ?_⟩
  choose τ hτ using fun x : X ↦ mem_iUnion.1 (hcov (mem_univ x))
  let U : X → Set X := fun x ↦ V (τ x)
  have hUo (x : X) : IsOpen (U x) := hVo _
  have hxU (x : X) : x ∈ U x := hτ x
  -- A witness outside `⋃ c ∈ C, U c`, if there is one.
  let w : Set X → Set X := fun C ↦
    if h : ∃ x, x ∉ ⋃ c ∈ C, U c then {h.choose} else ∅
  have hw_le (C : Set X) : #(w C) ≤ 1 := by
    dsimp only [w]
    split_ifs
    · exact (mk_singleton _).le
    · simp
  have hw_mem (C : Set X) (hne : ⋃ c ∈ C, U c ≠ Set.univ) : ∃ x ∈ w C, x ∉ ⋃ c ∈ C, U c := by
    have h : ∃ x, x ∉ ⋃ c ∈ C, U c := by
      by_contra! h'
      exact hne (eq_univ_of_forall h')
    refine ⟨h.choose, ?_, h.choose_spec⟩
    simp only [w, h, ↓reduceDIte, mem_singleton_iff]
  let step : Set X → Set X := fun S ↦
    closure S ∪ ⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)
  have hpow : (ℵ₁ : Cardinal.{u}) ^ ℵ₀ = ℵ₁ := by rw [← hCH, continuum_power_aleph0]
  have hstep_card (S : Set X) (hS : #S ≤ ℵ₁) : #(step S) ≤ ℵ₁ := by
    have h1 : #(closure S) ≤ ℵ₁ :=
      (mk_closure_le_pow_aleph0 S).trans ((power_le_power_right hS).trans hpow.le)
    have h2 : #(⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)) ≤ ℵ₁ := by
      refine (mk_iUnion_le _).trans ?_
      calc #{t : Set S // #t ≤ ℵ₀} * ⨆ t : {t : Set S // #t ≤ ℵ₀}, #(w (Subtype.val '' t.val))
          ≤ ℵ₁ * 1 := by
            refine mul_le_mul' ((mk_bounded_set_le S ℵ₀).trans ?_) (ciSup_le' fun t ↦ hw_le _)
            refine (power_le_power_right (max_le hS aleph0_lt_aleph_one.le)).trans hpow.le
        _ = ℵ₁ := mul_one _
    exact (mk_union_le _ _).trans ((add_le_add h1 h2).trans (add_eq_self aleph0_lt_aleph_one.le).le)
  -- The closing-off along `ω₁`.
  let A : Omega1.{u} → Set X :=
    wellFounded_lt.fix fun i rec ↦ ⋃ j : Iio i, step (rec j.val j.property)
  have hA (i : Omega1.{u}) : A i = ⋃ j : Iio i, step (A j.val) := wellFounded_lt.fix_eq _ i
  have hstep_sub {i j : Omega1.{u}} (h : j < i) : step (A j) ⊆ A i := by
    rw [hA i]
    exact subset_iUnion_of_subset ⟨j, h⟩ subset_rfl
  have hsub_step (S : Set X) : S ⊆ step S := subset_closure.trans subset_union_left
  have hmono {i j : Omega1.{u}} (h : j ≤ i) : A j ⊆ A i := by
    rcases h.lt_or_eq with h | rfl
    · exact (hsub_step _).trans (hstep_sub h)
    · exact subset_rfl
  have hA_card (i : Omega1.{u}) : #(A i) ≤ ℵ₁ := by
    refine wellFounded_lt.induction (C := fun i ↦ #(A i) ≤ ℵ₁) i fun i ih ↦ ?_
    · rw [hA i]
      refine (mk_iUnion_le _).trans ?_
      calc #(Iio i) * ⨆ j : Iio i, #(step (A j.val)) ≤ ℵ₁ * ℵ₁ :=
            mul_le_mul' ((le_aleph0_iff_set_countable.2 (countable_Iio i)).trans
              aleph0_lt_aleph_one.le) (ciSup_le' fun j ↦ hstep_card _ (ih j.val j.property))
        _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  let F : Set X := ⋃ i, A i
  have hF_card : #F ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans ?_
    calc #Omega1.{u} * ⨆ i, #(A i) ≤ ℵ₁ * ℵ₁ := mul_le_mul' mk_omega.le (ciSup_le' hA_card)
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hstep_F (i : Omega1.{u}) : step (A i) ⊆ F := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact (hstep_sub hj).trans (subset_iUnion A j)
  -- A countable subset of `F` lies in one stage.
  have hbound (C : Set X) (hCF : C ⊆ F) (hCc : C.Countable) : ∃ b, C ⊆ A b := by
    choose k hk using fun c : C ↦ mem_iUnion.1 (hCF c.property)
    have : Countable C := hCc.to_subtype
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range k)
    exact ⟨b, fun c hc ↦ hmono (hb ⟨⟨c, hc⟩, rfl⟩) (hk ⟨c, hc⟩)⟩
  have hFc : IsClosed F := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨f, hfF, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    obtain ⟨b, hb⟩ := hbound (range f) (range_subset_iff.2 hfF) (countable_range f)
    have hxb : x ∈ closure (A b) :=
      mem_closure_of_tendsto hfx (Eventually.of_forall fun n ↦ hb ⟨n, rfl⟩)
    exact hstep_F b (subset_union_left hxb)
  -- List `F` along `ω₁` and use linear Lindelöfness.
  obtain ⟨e⟩ := (Cardinal.le_def F Omega1.{u}).1 (hF_card.trans mk_omega.ge)
  let W : Omega1.{u} → Set X := fun ξ ↦ Fᶜ ∪ ⋃ (y : F) (_ : e y < ξ), U y
  have hWmono {ξ ζ : Omega1.{u}} (h : ξ ≤ ζ) : W ξ ⊆ W ζ :=
    union_subset_union_right _ (iUnion₂_mono' fun y hy ↦ ⟨y, hy.trans_le h, subset_rfl⟩)
  obtain ⟨𝒱, h𝒱W, h𝒱c, h𝒱cov⟩ := hLL (range W)
    (by
      rintro _ ⟨ξ, rfl⟩
      exact hFc.isOpen_compl.union (isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ hUo y))
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ F
      · obtain ⟨ξ, hξ⟩ := exists_gt (e ⟨x, hx⟩)
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inr (mem_iUnion₂.2 ⟨⟨x, hx⟩, hξ, hxU x⟩)⟩
      · obtain ⟨ξ⟩ : Nonempty Omega1.{u} :=
          mk_ne_zero_iff.1 (by rw [mk_omega]; exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inl hx⟩)
    (by
      rintro _ ⟨ξ, rfl⟩ _ ⟨ζ, rfl⟩
      rcases le_total ξ ζ with h | h
      · exact Or.inl (hWmono h)
      · exact Or.inr (hWmono h))
  choose ξV hξV using fun V : 𝒱 ↦ h𝒱W V.property
  let C : Set X := {y | ∃ h : y ∈ F, ∃ V : 𝒱, e ⟨y, h⟩ < ξV V}
  have hCF : C ⊆ F := fun y ⟨h, _⟩ ↦ h
  have hCc : C.Countable := by
    have : Countable 𝒱 := h𝒱c.to_subtype
    refine (countable_iUnion fun V : 𝒱 ↦
      ((countable_Iio (ξV V)).preimage e.injective).image Subtype.val).mono ?_
    rintro y ⟨h, V, hV⟩
    exact mem_iUnion.2 ⟨V, ⟨y, h⟩, hV, rfl⟩
  have hFC : F ⊆ ⋃ c ∈ C, U c := by
    intro y hy
    obtain ⟨V, hV𝒱, hyV⟩ := h𝒱cov.symm ▸ mem_univ y
    rw [← show W (ξV ⟨V, hV𝒱⟩) = V from hξV ⟨V, hV𝒱⟩] at hyV
    rcases hyV with hyV | hyV
    · exact (hyV hy).elim
    · obtain ⟨y', hy'lt, hyU⟩ := mem_iUnion₂.1 hyV
      exact mem_iUnion₂.2 ⟨y'.val, ⟨y'.property, ⟨V, hV𝒱⟩, hy'lt⟩, hyU⟩
  obtain ⟨b, hCb⟩ := hbound C hCF hCc
  have hcovC : ⋃ c ∈ C, U c = Set.univ := by
    by_contra hne
    obtain ⟨x, hxw, hxn⟩ := hw_mem C hne
    let t : {t : Set (A b) // #t ≤ ℵ₀} :=
      ⟨Subtype.val ⁻¹' C, le_aleph0_iff_set_countable.2 (hCc.preimage Subtype.val_injective)⟩
    have himg : Subtype.val '' t.val = C := by
      simp only [t, Subtype.image_preimage_coe, inter_eq_right.2 hCb]
    have hxstep : x ∈ step (A b) :=
      Or.inr (mem_iUnion.2 ⟨t, himg ▸ hxw⟩)
    exact hxn (hFC (hstep_F b hxstep))
  refine ⟨τ '' C, hCc.image τ, fun x _ ↦ ?_⟩
  obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 (hcovC.symm ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨τ c, mem_image_of_mem τ hc, hxc⟩

end Omega1

end TopologyByExample.LinearlyLindelof

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FullParacompact
section _Consolidated_002

/-!
# Paracompactness from point-star refinements

Iterate point-star refinements. Colour each point by the least original cover member
which contains some star about it. Group sufficiently small stars of the same colour
at each level, then apply countable paracompactness to the level unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.FullyT4Space

universe u
variable {X : Type u} [TopologicalSpace X]

private def Cov (X : Type u) [TopologicalSpace X] :=
  {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}

private def star (V : Cov X) (x : X) : Set X :=
  ⋃₀ {v ∈ V.val | x ∈ v}

private theorem open_star (V : Cov X) (x : X) : IsOpen (star V x) :=
  isOpen_sUnion fun v hv ↦ V.property.1 v hv.1

private theorem self_star (V : Cov X) (x : X) : x ∈ star V x := by
  obtain ⟨v,hv,hx⟩ := mem_sUnion.mp (V.property.2.symm ▸ mem_univ x : x ∈ ⋃₀ V.val)
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hx⟩

private theorem symm_star {V : Cov X} {x y : X} (h : x ∈ star V y) : y ∈ star V x := by
  obtain ⟨v,⟨hv,hy⟩,hx⟩ := mem_sUnion.mp h
  exact mem_sUnion.mpr ⟨v,⟨hv,hx⟩,hy⟩

variable [FullyT4Space X]

private theorem levels (U : Cov X) :
    ∃ V : ℕ → Cov X, (∀ x, ∃ v ∈ U.val, star (V 1) x ⊆ v) ∧ ∀ n x y z, y ∈ star (V (n+1)) x →
      z ∈ star (V (n+1)) y → z ∈ star (V n) x := by
  have step (W : Cov X) : ∃ T : Cov X, ∀ x, ∃ v ∈ W.val, star T x ⊆ v := by
    obtain ⟨T,ho,hc,hs⟩ := pointStar_refinement W.val W.property.1 W.property.2
    refine ⟨⟨T,ho,hc⟩, fun x ↦ ?_⟩
    obtain ⟨v,hv,h⟩ := hs x
    exact ⟨v,hv,sUnion_subset fun w hw ↦ h w hw.1 hw.2⟩
  choose f hf using step
  let V : ℕ → Cov X := Nat.rec U (fun _ ↦ f)
  refine ⟨V,hf U,fun n x y z hy hz ↦ ?_⟩
  obtain ⟨v,hv,h⟩ := hf (V n) y
  exact mem_sUnion.mpr ⟨v,⟨hv,h (symm_star hy)⟩,h hz⟩

private theorem refine_levels {ι : Type u} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ W : ℕ → ι → Set X, (∀ n i, IsOpen (W n i)) ∧ (∀ n i, W n i ⊆ U i) ∧
      (⋃ n, ⋃ i, W n i) = univ ∧ ∀ n, LocallyFinite (W n) := by
  classical
  let _ : LinearOrder ι := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : ι → ι → Prop) :=
    IsWellOrder.wf (r := WellOrderingRel)
  obtain ⟨V,h₀,step⟩ := levels (X := X)
    ⟨range U,forall_mem_range.mpr ho,by rw [sUnion_range,hc]⟩
  let A (x : X) : Set ι := {i | ∃ n, star (V n) x ⊆ U i}
  have ha (x : X) : (A x).Nonempty := by
    obtain ⟨_,⟨i,rfl⟩,hs⟩ := h₀ x
    exact ⟨i,1,hs⟩
  let col (x : X) := wf.min (A x) (ha x)
  let W (n : ℕ) (i : ι) := ⋃ x : X, ⋃ (_ : col x = i), ⋃ (_ : star (V n) x ⊆ U i),
    star (V (n+3)) x
  refine ⟨W,fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ open_star _ _, ?_, ?_, ?_⟩
  · intro n i y hy
    obtain ⟨x,_,h⟩ := mem_iUnion₂.mp hy
    obtain ⟨hs,hy⟩ := mem_iUnion.mp h
    exact hs (step n x x y (self_star _ _)
      (step (n+1) x x y (self_star _ _) (step (n+2) x x y (self_star _ _) hy)))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n,hn⟩ := (show col x ∈ A x from wf.min_mem _ _)
    exact mem_iUnion₂.mpr ⟨n,col x,mem_iUnion₂.mpr ⟨x,rfl,mem_iUnion.mpr ⟨hn,self_star _ _⟩⟩⟩
  · intro n x
    refine ⟨star (V (n+3)) x,(open_star _ _).mem_nhds (self_star _ _),
      Set.Subsingleton.finite ?_⟩
    have key (i j : ι) (hi : (W n i ∩ star (V (n+3)) x).Nonempty)
        (hj : (W n j ∩ star (V (n+3)) x).Nonempty) : i ≤ j := by
      obtain ⟨a,ha',hxa⟩ := hi
      obtain ⟨b,hb,hxb⟩ := hj
      obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp ha'
      obtain ⟨_,hya⟩ := mem_iUnion.mp h
      obtain ⟨z,_,h⟩ := mem_iUnion₂.mp hb
      obtain ⟨hz,hzb⟩ := mem_iUnion.mp h
      have hyx := step (n+2) y a x hya (symm_star hxa)
      have hxz := step (n+2) x b z hxb (symm_star hzb)
      have hzy := symm_star (step (n+1) y x z hyx hxz)
      rw [← hy]
      exact le_of_not_gt (wf.not_lt_min (A y)
        ⟨n+1, fun t ht ↦ hz (step n z y t hzy ht)⟩)
    exact fun i hi j hj ↦ le_antisymm (key i j hi hj) (key j i hj hi)

/-- Every fully T₄ space is paracompact, without a separation hypothesis. -/
public theorem paracompactSpace : ParacompactSpace X := by
  classical
  constructor
  intro ι U ho hc
  obtain ⟨W,hwo,hw,hwc,hwf⟩ := refine_levels U ho hc
  let L (n : ℕ) := ⋃ i, W n i
  have := countablyParacompactSpace (X := X)
  obtain ⟨T,hto,htc,htf,ht⟩ := CountablyParacompactSpace.locallyFinite_refinement (range L)
    (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (hwo n))
    (by rw [sUnion_range]; exact hwc)
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_,⟨n,rfl⟩,hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  let G (p : T × ι) := p.1.val ∩ W (n p.1) p.2
  refine ⟨T × ι,G,fun p ↦ (hto _ p.1.property).inter (hwo _ _), ?_, ?_,
    fun p ↦ ⟨p.2,inter_subset_right.trans (hw _ _)⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨t,ht,hx⟩ := mem_sUnion.mp (htc.symm ▸ mem_univ x : x ∈ ⋃₀ T)
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hn ⟨t,ht⟩ hx)
    exact mem_iUnion.mpr ⟨(⟨t,ht⟩,i),hx,hi⟩
  · intro x
    obtain ⟨A,hA,hf⟩ := htf x
    let F := {t : T | (t.val ∩ A).Nonempty}
    choose B hB hfin using fun t : T ↦ hwf (n t) x
    let I := ⋃ t ∈ F, {i | (W (n t) i ∩ B t).Nonempty}
    have hi : I.Finite := hf.biUnion fun t _ ↦ hfin t
    refine ⟨A ∩ ⋂ t ∈ F, B t, Filter.inter_mem hA
      ((Filter.biInter_mem hf).mpr fun t _ ↦ hB t), (hf.prod hi).subset ?_⟩
    rintro ⟨t,i⟩ ⟨y,⟨hyt,hyi⟩,hyA,hyB⟩
    have ht : t ∈ F := ⟨y,hyt,hyA⟩
    exact ⟨ht,mem_iUnion₂.mpr ⟨t,ht,y,hyi,mem_iInter₂.mp hyB t ht⟩⟩

end TopologyByExample.FullyT4Space

end _Consolidated_002

-- Source: TopologyByExample.Theorems.GameBranches
section _Consolidated_003

/-!
# Simultaneous choice of incomparable binary words

Given finitely many sets of words, each escaping every finite union of branches,
choose one word from each so that no branch contains two of the chosen words.
For each set take a net escaping the branches. Along an ultrafilter, the
zero-padded words have a coordinatewise limit. When choosing a word we avoid
all these limits, so later choices can be made incompatible with this one.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.BranchGame

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- A finite binary word together with its length. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- The initial segment of length n. -/
def initialWord (b : Path) (n : ℕ) : Word := ⟨n, fun i ↦ b i.val⟩

/-- A branch of the binary tree. -/
def line (b : Path) : Set Word := {x | ∀ i : Fin x.1, x.2 i = b i.val}

theorem prefix_mem (b : Path) (n : ℕ) : initialWord b n ∈ line b := fun _ ↦ rfl

/-- Words outside finitely many specified branches. -/
def misses (x : Word) (F : Finset Path) : Prop := ∀ b ∈ F, x ∉ line b

/-- A large set of words escapes every finite union of branches. -/
def Large (A : Set Word) : Prop := ∀ F : Finset Path, ∃ x ∈ A, misses x F

private def pad (x : Word) : Path := fun n ↦ if h : n < x.1 then x.2 ⟨n, h⟩ else false

private theorem comparable {x y : Word} {b : Path} (hx : x ∈ line b) (hy : y ∈ line b)
    (h : x.1 ≤ y.1) : x ∈ line (pad y) := by
  intro i
  have hi := i.isLt.trans_le h
  simp only [pad, dite_eq_left hi]
  exact (hx i).trans (hy ⟨i.val, hi⟩).symm

/-- The limit path records the words which are eventually initial segments. -/
private theorem escape (A : Set Word) (hA : Large A) :
    ∃ b : Path, ∀ F : Finset Path, ∀ E : Finset Word, (∀ y ∈ E, y ∉ line b) →
      ∃ x ∈ A, misses x F ∧ ∀ y ∈ E, ∀ c : Path, x ∈ line c → y ∉ line c := by
  classical
  choose f hf hm using hA
  let u := Ultrafilter.of (atTop : Filter (Finset Path))
  have lim (n : ℕ) : ∃ v : Bool, ∀ᶠ I in u, pad (f I) n = v := by
    rcases u.em (fun I ↦ pad (f I) n = true) with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h.mono fun I hi ↦ by simpa using hi⟩
  choose b hb using lim
  refine ⟨b, fun F E he ↦ ?_⟩
  have avoid (c : Path) : ∀ᶠ I in u, f I ∉ line c :=
    ((eventually_finset_mem_atTop c).filter_mono (Ultrafilter.of_le _)).mono
      fun I hi ↦ hm I c hi
  have sep (y : Word) (hy : y ∈ E) :
      ∀ᶠ I in u, ∀ c : Path, f I ∈ line c → y ∉ line c := by
    have hall := eventually_all.mpr (fun i : Fin y.1 ↦ hb i.val)
    filter_upwards [hall, avoid (pad y)] with I hi hn c hc hyc
    rcases le_total (f I).1 y.1 with h | h
    · exact hn (comparable hc hyc h)
    exact he y hy fun i ↦ (comparable hyc hc h i).trans (hi i)
  obtain ⟨I, hI, hi⟩ := ((eventually_all_finset F |>.mpr fun c _ ↦ avoid c).and
    ((eventually_all_finset E).mpr sep)).exists
  exact ⟨f I, hf I, hI, hi⟩

/-- Simultaneously choose one word in each large set, no two on a common path. -/
theorem choose_incomparable {ι : Type} [Finite ι] (A : ι → Set Word) (hA : ∀ i, Large (A i)) :
    ∃ f : ι → Word, (∀ i, f i ∈ A i) ∧
      ∀ i j, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
  classical
  let := Fintype.ofFinite ι
  choose b hb using fun i ↦ escape _ (hA i)
  let F := Finset.univ.image b
  have sel (s : Finset ι) : ∃ f : ι → Word, (∀ i ∈ s, f i ∈ A i ∧ misses (f i) F) ∧
      ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
    induction s using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ initialWord (fun _ ↦ false) 0, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨f, hf, hd⟩ := ih
      have he : ∀ y ∈ s.image f, y ∉ line (b i) := by
        intro y hy
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
        exact (hf j hj).2 _ (Finset.mem_image_of_mem b (Finset.mem_univ i))
      obtain ⟨x, hx, hm, hs⟩ := hb i F _ he
      let g := Function.update f i x
      have hg (j) (hj : j ∈ s) : g j = f j :=
        Function.update_of_ne (fun h : j = i ↦ hi (h ▸ hj)) _ _
      have gi : g i = x := Function.update_self ..
      refine ⟨g, ?_, ?_⟩
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rw [gi]
          exact ⟨hx, hm⟩
        · rw [hg j hj]
          exact hf j hj
      intro j hj k hk h c
      rcases Finset.mem_insert.mp hj with e₁ | hjs <;>
        rcases Finset.mem_insert.mp hk with e₂ | hks
      · exact (h (e₁.trans e₂.symm)).elim
      · rw [e₁, gi, hg k hks]
        exact hs _ (Finset.mem_image_of_mem f hks) c
      · rw [hg j hjs, e₂, gi]
        exact fun h₁ h₂ ↦ hs _ (Finset.mem_image_of_mem f hjs) c h₂ h₁
      · rw [hg j hjs, hg k hks]
        exact hd _ hjs _ hks h c
  obtain ⟨f, hf, hd⟩ := sel Finset.univ
  exact ⟨f, fun i ↦ (hf i (Finset.mem_univ i)).1,
    fun i j ↦ hd i (Finset.mem_univ i) j (Finset.mem_univ j)⟩

/-- Meeting every basic cell arbitrarily high after finitely many branch deletions. -/
def Hit (U : ℕ → Set Word) (R : Set Path) (A : Set Word) : Prop :=
  ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n : ℕ,
    ∃ x ∈ A, x ∈ U i ∧ n ≤ x.1 ∧ misses x F

/-- Sufficiently long prefixes of a path avoid a fixed finite set of other paths. -/
theorem off_line {b : Path} {F : Finset Path} (hb : b ∉ F) :
    ∃ n : ℕ, ∀ x ∈ line b, n ≤ x.1 → misses x F := by
  have h (c : Path) (hc : c ∈ F) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → x ∉ line c := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp (show b ≠ c from fun e ↦ hb (e ▸ hc))
    filter_upwards [eventually_ge_atTop (j + 1)] with n hn x hx hnx hxc
    let i : Fin x.1 := ⟨j, hn.trans hnx⟩
    exact hj ((hx i).symm.trans (hxc i))
  obtain ⟨n, hn⟩ := ((eventually_all_finset F).mpr h).exists
  exact ⟨n, fun x hx hnx c hc ↦ hn c hc x hx hnx⟩

/-- Any set which is not large admits a finite cover by branches. -/
theorem covered {A : Set Word} (h : ¬ Large A) :
    ∃ K : Finset Path, ∀ x ∈ A, ∃ b ∈ K, x ∈ line b := by
  unfold Large misses at h
  push Not at h
  exact h

/-- On a set covered by K, excluding F eventually amounts to excluding K ∩ F. -/
theorem cutoff (K F : Finset Path) :
    ∃ n : ℕ, ∀ x : Word, n ≤ x.1 → (∃ b ∈ K, x ∈ line b) →
      (∀ b ∈ K, b ∈ F → x ∉ line b) → misses x F := by
  have h (b : Path) (_ : b ∈ K) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → b ∉ F → misses x F := by
    by_cases hb : b ∈ F
    · exact Eventually.of_forall fun _ _ _ _ hn ↦ (hn hb).elim
    obtain ⟨n, hn⟩ := off_line hb
    filter_upwards [eventually_ge_atTop n] with m hm x hx hmx _
    exact hn x hx (hm.trans hmx)
  obtain ⟨n, hn⟩ := ((eventually_all_finset K).mpr h).exists
  refine ⟨n, ?_⟩
  rintro x hx ⟨b, hb, hxb⟩ ha
  exact hn b hb x hxb hx (fun hf ↦ ha b hb hf hxb)

end TopologyByExample.BranchGame

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.GameCells
section _Consolidated_004

/-!
# A Hausdorff basis containing whole levels

Code each point by a sequence beginning with a word prescribed by its level and
continuing with the point itself at every subsequent coordinate. The tails
separate points. By scheduling every word at arbitrarily high levels we ensure
that every basic cylinder contains whole levels of unbounded index.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.BranchGame

/-- On a countable set partitioned into countably many nonempty levels, there is a
Hausdorff topology with a countable basis each member of which contains arbitrarily
high levels. In particular every set meeting all levels meets every basic open. -/
theorem cells {X : Type} [Countable X] (level : X → ℕ) (onto : Function.Surjective level) :
    ∃ (t : TopologicalSpace X) (U : ℕ → Set X),
      @T2Space X t ∧ @TopologicalSpace.IsTopologicalBasis X t (Set.range U) ∧
      ∀ i n : ℕ, ∃ k ≥ n, ∀ x, level x = k → x ∈ U i := by
  obtain ⟨x₀, _⟩ := onto 0
  let : Nonempty (Σ n : ℕ, Fin n → X) := ⟨⟨1, fun _ ↦ x₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Σ n : ℕ, Fin n → X)
  let word (x : X) := e (Nat.unpair (level x)).1
  let code (x : X) (j : ℕ) := if h : j < (word x).1 then (word x).2 ⟨j, h⟩ else x
  have tail (x : X) (j : ℕ) (h : (word x).1 ≤ j) : code x j = x := by
    simp only [code, dite_eq_right (not_lt.mpr h)]
  let cell (w : Σ n : ℕ, Fin n → X) := {x : X | ∀ j : Fin w.1, code x j.val = w.2 j}
  let U (i : ℕ) := cell (e i)
  let pref (x : X) (n : ℕ) : Σ m : ℕ, Fin m → X := ⟨n, fun j ↦ code x j.val⟩
  have hmem (x : X) (n : ℕ) : x ∈ cell (pref x n) := fun _ ↦ rfl
  have hrange (w : Σ n : ℕ, Fin n → X) : cell w ∈ range U := by
    obtain ⟨i, hi⟩ := he w
    exact ⟨i, congrArg cell hi⟩
  have hsub (x : X) (n i : ℕ) (hn : (e i).1 ≤ n) (hx : x ∈ U i) :
      cell (pref x n) ⊆ U i := by
    intro y hy j
    exact (hy ⟨j.val, lt_of_lt_of_le j.isLt hn⟩).trans (hx j)
  let : TopologicalSpace X := generateFrom (range U)
  have hb : IsTopologicalBasis (range U) := by
    refine ⟨?_, ?_, rfl⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ x ⟨hi, hj⟩
      let m := max (e i).1 (e j).1
      exact ⟨_, hrange (pref x m), hmem x m,
        subset_inter (hsub x m i (le_max_left _ _) hi) (hsub x m j (le_max_right _ _) hj)⟩
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, hrange (pref x 0), hmem x 0⟩
  refine ⟨generateFrom (range U), U, ?_, hb, ?_⟩
  · constructor
    intro x y hxy
    let m := max (word x).1 (word y).1
    have hx := tail x m (le_max_left _ _)
    have hy := tail y m (le_max_right _ _)
    refine ⟨_, _, hb.isOpen (hrange (pref x (m + 1))), hb.isOpen (hrange (pref y (m + 1))),
      hmem x _, hmem y _, Set.disjoint_left.mpr ?_⟩
    intro z hzx hzy
    have hxz : code z m = code x m := hzx ⟨m, Nat.lt_succ_self _⟩
    have hyz : code z m = code y m := hzy ⟨m, Nat.lt_succ_self _⟩
    exact hxy (hx.symm.trans (hxz.symm.trans (hyz.trans hy)))
  · intro i n
    refine ⟨Nat.pair i n, Nat.right_le_pair _ _, ?_⟩
    intro x hx j
    have he : word x = e i := by simp [word, hx]
    unfold code
    rw [he, dite_eq_left j.isLt]

end TopologyByExample.BranchGame

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.GameCounting
section _Consolidated_005

/-!
# Counting paths and strategies in the branch game

The possible responses at each finite history can be coded by one subset of
a countable set. To bound an exceptional set of paths, take the ultrafilter
limit of finite labels distinguishing successively longer initial segments.
The limiting labels distinguish the paths themselves.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.BranchGame

/-- There are continuum many binary paths. -/
theorem path_card : #Path = 𝔠 := by
  rw [Path, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

/-- The sets of possible responses to all finite histories admit codes of size continuum. -/
theorem strategies_card : #(List Word → Set Word) ≤ 𝔠 := by
  let code (D : List Word → Set Word) : Set (List Word × Word) := {p | p.2 ∈ D p.1}
  have hi : Function.Injective code := by
    intro D E h
    funext s
    ext x
    exact iff_of_eq (congrArg (fun A : Set (List Word × Word) ↦ (s, x) ∈ A) h)
  calc
    #(List Word → Set Word) ≤ #(Set (List Word × Word)) := mk_le_of_injective hi
    _ = 2 ^ #(List Word × Word) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- A family of finite exceptions indexed by two naturals and a finite subset
of fewer than continuum many paths cannot exhaust all paths. -/
theorem good_path (R : Set Path) (hR : #R < 𝔠) (Bad : ℕ → Finset Path → ℕ → Set Path)
    (hf : ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, (Bad i F n).Finite) :
    ∃ b : Path, ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n, b ∉ Bad i F n := by
  classical
  have hfin : #(Finset R) < 𝔠 := by
    have hle : #(Finset R) ≤ #(List R) := mk_le_of_surjective List.toFinset_surjective
    exact (hle.trans (mk_list_le_max R)).trans_lt (max_lt aleph0_lt_continuum hR)
  let forget (E : Finset R) := E.map (Function.Embedding.subtype (· ∈ R))
  have sub (E : Finset R) : (↑(forget E) : Set Path) ⊆ R := by
    intro b hb
    obtain ⟨c, _, rfl⟩ := Finset.mem_map.mp hb
    exact c.property
  let A (E : Finset R) := ⋃ i, ⋃ n, Bad i (forget E) n
  have hc (E : Finset R) : (A E).Countable :=
    countable_iUnion fun i ↦ countable_iUnion fun n ↦ (hf i _ (sub E) n).countable
  have hu : #(⋃ E, A E) < 𝔠 :=
    (mk_iUnion_le A).trans_lt (mul_lt_of_lt aleph0_le_continuum hfin
      ((ciSup_le' fun E ↦ (hc E).le_aleph0).trans_lt aleph0_lt_continuum))
  have hout : ∃ b, b ∉ ⋃ E, A E := by
    by_contra h
    have hall : (univ : Set Path) ⊆ ⋃ E, A E :=
      fun b _ ↦ Classical.byContradiction fun hb ↦ h ⟨b, hb⟩
    exact hu.not_ge ((mk_univ.trans path_card).ge.trans (mk_le_mk_of_subset hall))
  obtain ⟨b, hb⟩ := hout
  refine ⟨b, fun i F hF n h ↦ hb ?_⟩
  let E := F.subtype (· ∈ R)
  have he : forget E = F := Finset.subtype_map_of_mem (fun _ hx ↦ hF hx)
  refine mem_iUnion.mpr ⟨E, mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨n, ?_⟩⟩⟩
  rw [he]
  exact h

/-- If a fixed finite set of labels distinguishes the prefixes in a family
at arbitrarily large lengths, the family itself is finite. -/
theorem finite_bad (S : Set Path) (F : Finset Path)
    (h : ∀ m : ℕ, ∃ k ≥ m, ∃ f : Path → Path, (∀ b ∈ S, f b ∈ F) ∧
      ∀ a ∈ S, ∀ b ∈ S, f a = f b → initialWord a k = initialWord b k) : S.Finite := by
  choose k hk rest using h
  choose f hf hd using rest
  let u := Ultrafilter.of (atTop : Filter ℕ)
  have label (b : S) : ∃ x : F, ∀ᶠ m in u, f m b.val = x.val := by
    apply (Ultrafilter.eventually_exists_iff (f := u)
      (P := fun (x : F) m ↦ f m b.val = x.val)).mp
    exact Eventually.of_forall fun m ↦ ⟨⟨_, hf m b.val b.property⟩, rfl⟩
  choose g hg using label
  refine Set.finite_coe_iff.mp (Finite.of_injective g ?_)
  intro a b he
  apply Subtype.ext
  funext i
  have ha := hg a
  rw [he] at ha
  have ht : ∀ᶠ m in u, i < m := (eventually_gt_atTop i).filter_mono (Ultrafilter.of_le _)
  obtain ⟨m, him, ham, hbm⟩ := (ht.and (ha.and (hg b))).exists
  have eq := hd m a.val a.property b.val b.property (ham.trans hbm.symm)
  have hp : initialWord a.val (k m) ∈ line b.val := eq.symm ▸ prefix_mem b.val (k m)
  exact hp ⟨i, him.trans_le (hk m)⟩

end TopologyByExample.BranchGame

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.GameDuality
section _Consolidated_006

/-!
# Defeating strategies in the point-picking game

For POINT, the set of possible replies to the next open move is dense. We keep
a compatible history of open moves for each finite sequence of points, so that
a dense selection from the reply sets yields a single play against POINT.

For OPEN on a countable space, all possible moves form a countable family.
A nondense set meeting every member lets POINT stay in that set throughout play.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.BranchGame

variable {X : Type} [TopologicalSpace X]

private abbrev Move (X : Type) [TopologicalSpace X] :=
  {W : Set X // IsOpen W ∧ W.Nonempty}

private def reply (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X)
    {n : ℕ} (p : Fin n → Move X) (W : Move X) : X :=
  τ n (fun i => (Fin.snoc (α := fun _ => Move X) p W i).val)

-- For an unattainable point, invFun chooses an arbitrary legal open move.
private noncomputable def history [Nonempty (Move X)]
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X) :
    (n : ℕ) → (Fin n → X) → Fin n → Move X
  | 0, _ => Fin.elim0
  | n + 1, h =>
    let p := history τ n (fun i => h i.castSucc)
    Fin.snoc p (Function.invFun (reply τ p) (h (Fin.last n)))

/-- A dense selection against every tree of dense sets defeats every POINT strategy. -/
public theorem no_point [Nonempty X]
    (hs : ∀ D : List X → Set X, (∀ s, Dense (D s)) →
      ∃ x : ℕ → X, (∀ n, x n ∈ D (List.ofFn fun i : Fin n => x i.val)) ∧ Dense (range x)) :
    ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
      (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
        ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  rintro ⟨τ, hτ, hwin⟩
  let : Nonempty (Move X) := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have legal {n : ℕ} (p : Fin n → Move X) (W : Move X) : reply τ p W ∈ W.val := by
    let q : Fin (n + 1) → Move X := Fin.snoc p W
    have hq : q (Fin.last n) = W := Fin.snoc_last _ _
    have h := hτ n (fun i => (q i).val) (fun i => (q i).property)
    change reply τ p W ∈ (q (Fin.last n)).val at h
    rw [hq] at h
    exact h
  let D (s : List X) : Set X := List.ofFnRec (C := fun _ => Set X)
    (fun n h => range (reply τ (history τ n h))) s
  have hD (n : ℕ) (h : Fin n → X) :
      D (List.ofFn h) = range (reply τ (history τ n h)) :=
    List.ofFnRec_ofFn (C := fun _ => Set X) (fun m f => range (reply τ (history τ m f))) h
  have denseD (s : List X) : Dense (D s) := by
    rw [← List.ofFn_get s, hD]
    apply dense_iff_inter_open.mpr
    intro W ho hw
    let V : Move X := ⟨W, ho, hw⟩
    exact ⟨_, legal _ V, mem_range_self V⟩
  obtain ⟨x, hx, hd⟩ := hs D denseD
  let p (n : ℕ) := history τ n (fun i => x i.val)
  let U (n : ℕ) := Function.invFun (reply τ (p n)) (x n)
  have step (n : ℕ) : p (n + 1) = Fin.snoc (p n) (U n) := by
    unfold p
    rw [history]
    rfl
  have hp (n : ℕ) : p n = fun i => U i.val := by
    induction n with
    | zero => exact funext fun i => Fin.elim0 i
    | succ n ih =>
      rw [step, ih]
      exact Fin.snoc_init_self (fun i : Fin (n + 1) => U i.val)
  have he : (fun n => τ n (fun i : Fin (n + 1) => (U i.val).val)) = x := by
    funext n
    have hn := hx n
    rw [hD] at hn
    have eq : reply τ (p n) (U n) = x n :=
      Function.invFun_eq (f := reply τ (p n)) (b := x n) hn
    unfold reply at eq
    rw [← step n, hp] at eq
    exact eq
  apply hwin (fun n => (U n).val) (fun n => (U n).property)
  rw [he]
  exact hd

private def play (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i => play m i.val)
termination_by n
decreasing_by exact i.isLt

/-- On a countable space, a nondense transversal for every countable family of
nonempty open sets defeats every OPEN strategy. -/
public theorem no_open [Countable X]
    (hs : ∀ U : Set (Set X), U.Countable → (∀ W ∈ U, IsOpen W ∧ W.Nonempty) →
      ∃ L : Set X, ¬ Dense L ∧ ∀ W ∈ U, (L ∩ W).Nonempty) :
    ¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
      (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
      ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x) := by
  rintro ⟨σ, hσ, hwin⟩
  let U := range (fun p : Σ n : ℕ, Fin n → X => σ p.1 p.2)
  obtain ⟨L, hL, hmeet⟩ := hs U (countable_range _) (by
    rintro _ ⟨⟨n, s⟩, rfl⟩
    exact hσ n s)
  have hit (n : ℕ) (s : Fin n → X) : ∃ x, x ∈ L ∧ x ∈ σ n s :=
    hmeet _ ⟨⟨n, s⟩, rfl⟩
  let m (n : ℕ) (s : Fin n → X) := (hit n s).choose
  have hx (n : ℕ) : play m n ∈ L ∧ play m n ∈ σ n (fun i => play m i.val) := by
    rw [play]
    exact (hit n (fun i => play m i.val)).choose_spec
  apply hL
  apply (hwin (play m) (fun n => (hx n).2)).mono
  rintro _ ⟨n, rfl⟩
  exact (hx n).1

end TopologyByExample.BranchGame

end _Consolidated_006

-- Source: TopologyByExample.Theorems.GameLimit
section _Consolidated_007

/-!
# Limits of finite plays

When each finite play extends the preceding one and the lengths grow without
bound, every coordinate stabilizes. The resulting infinite play respects the
same constraints and contains every word from every finite stage.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.BranchGame

/-- Each word is an allowed move after the preceding words. -/
def Legal (D : List Word → Set Word) (s : List Word) : Prop :=
  ∀ j : Fin s.length, s.get j ∈ D (s.take j.val)

/-- Appending an allowed move preserves legality. -/
theorem legal_append {D : List Word → Set Word} {s : List Word} (hs : Legal D s)
    {x : Word} (hx : x ∈ D s) : Legal D (s ++ [x]) := by
  rintro ⟨i, hi⟩
  change (s ++ [x])[i]'hi ∈ D ((s ++ [x]).take i)
  by_cases h : i < s.length
  · rw [List.getElem_append_left h, List.take_append_of_le_length h.le]
    exact hs ⟨i, h⟩
  · have he : i = s.length := by
      have hi' : i < s.length + 1 := by simpa using hi
      exact Nat.le_antisymm (Nat.le_of_lt_succ hi') (Nat.le_of_not_gt h)
    subst i
    rw [List.take_append_length, List.getElem_append_right (Nat.le_refl s.length),
      List.getElem_singleton]
    exact hx

/-- A growing sequence of legal plays determines a legal infinite play
whose range contains all the finite plays. -/
theorem limit_play {D : List Word → Set Word} (s : ℕ → List Word) (hs : ∀ n, Legal D (s n))
    (hp : ∀ n, s n <+: s (n + 1)) (hl : ∀ n, n ≤ (s n).length) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧
      ∀ n, ∀ y ∈ s n, y ∈ Set.range x := by
  have pref (m n : ℕ) (h : m ≤ n) : s m <+: s n := by
    induction n, h using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (hp n)
  have bound (i : ℕ) : i < (s (i + 1)).length := hl (i + 1)
  let x (i : ℕ) := (s (i + 1))[i]'(bound i)
  have agree (m i : ℕ) (hi : i < (s m).length) : x i = (s m)[i] := by
    rcases Nat.le_total (i + 1) m with h | h
    · exact (pref _ _ h).getElem (bound i)
    · exact ((pref _ _ h).getElem hi).symm
  refine ⟨x, ?_, ?_⟩
  · intro n
    have he : (List.ofFn fun i : Fin n ↦ x i.val) = (s (n + 1)).take n := by
      apply List.ext_getElem
      · rw [List.length_ofFn, List.length_take_of_le (bound n).le]
      · intro i _ hi
        rw [List.getElem_ofFn, List.getElem_take]
        exact agree _ i (hi.trans_le (List.length_take_le' _ _))
    rw [he]
    exact hs (n + 1) ⟨n, bound n⟩
  · intro n y hy
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hy
    exact ⟨i, agree n i hi⟩

end TopologyByExample.BranchGame

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.GameProtection
section _Consolidated_008

/-!
# Keeping a selected play dense

When a set hits every cell after arbitrary finite deletions from R, the
same remains true after enlarging R provided we keep countably many paths out.
For each cell and each height, we only need to protect a finite cover of the
remaining words if one exists.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.BranchGame

/-- A countable set of paths suffices to protect all the hits of a single play. -/
theorem protect {U : ℕ → Set Word} {R : Set Path} {A : Set Word} (ha : Hit U R A) :
    ∃ T : Set Path, T.Countable ∧ Disjoint R T ∧ ∀ B, Disjoint B T → Hit U B A := by
  classical
  let S (i n : ℕ) := {x : Word | x ∈ A ∧ x ∈ U i ∧ n ≤ x.1}
  have aux (i n : ℕ) : ∃ K : Finset Path,
      ¬ Large (S i n) → ∀ x ∈ S i n, ∃ b ∈ K, x ∈ line b := by
    by_cases h : Large (S i n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  choose K hk using aux
  let T := (⋃ i, ⋃ n, (K i n : Set Path)) \ R
  refine ⟨T, (countable_iUnion fun i ↦ countable_iUnion fun n ↦
    (K i n).finite_toSet.countable).mono sdiff_subset, disjoint_left.mpr fun _ h ht ↦ ht.2 h, ?_⟩
  intro B hd i F hf n
  by_cases h : Large (S i n)
  · obtain ⟨x, ⟨hx, hi, hn⟩, hm⟩ := h F
    exact ⟨x, hx, hi, hn, hm⟩
  obtain ⟨m, hm⟩ := cutoff (K i n) F
  obtain ⟨x, hx, hi, hl, hmiss⟩ := ha i (F.filter (· ∈ R))
    (fun _ hb ↦ (Finset.mem_filter.mp hb).2) (max m n)
  have hn := (le_max_right _ _).trans hl
  refine ⟨x, hx, hi, hn, hm x ((le_max_left _ _).trans hl)
    (hk i n h x ⟨hx, hi, hn⟩) ?_⟩
  intro b hb hbf
  have hr : b ∈ R := by
    by_contra hbr
    exact disjoint_left.mp hd (hf hbf) ⟨mem_iUnion₂.mpr ⟨i, n, hb⟩, hbr⟩
  exact hmiss b (Finset.mem_filter.mpr ⟨hbf, hr⟩)

end TopologyByExample.BranchGame

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.GameReserve
section _Consolidated_009

/-!
# Reserving a set of cardinality continuum

Each requirement can be met by keeping a countable set of points out of the
answer. We mark those points and reserve one fresh point at every stage.
The recursion follows the approach of Lucas Wiman in the project's
`OpenProblems.Solutions.OkunevProduct.Partition`, allowing countable marks
for arbitrary requirements.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Cardinal Set

namespace TopologyByExample.BranchGame

open BernsteinRecursion

private structure ChoiceAt (C : Type) where
  marks : Set C
  small : marks.Countable
  point : C

private abbrev Valid {C : Type} (P : Index → Set C → Prop) (a : Index)
    (old : ∀ c, c < a → ChoiceAt C) (d : ChoiceAt C) : Prop :=
  (∀ B : Set C, (∀ c (hc : c < a), (old c hc).point ∈ B) → Disjoint B d.marks → P a B) ∧
  (∀ c (hc : c < a), (old c hc).point ∉ d.marks) ∧ d.point ∉ d.marks ∧
  (∀ c (hc : c < a), d.point ∉ (old c hc).marks) ∧
  ∀ c (hc : c < a), d.point ≠ (old c hc).point

private theorem chooseAt {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B)
    (a : Index) (old : ∀ c, c < a → ChoiceAt C) :
    ∃ d : ChoiceAt C, Valid P a old d := by
  let R := range fun c : Iio a ↦ (old c c.property).point
  have hR : #R < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  obtain ⟨T, hT, hd, hp⟩ := step a R hR
  let M := ⋃ c : Iio a, (old c c.property).marks
  have hM : #M < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a) ?_)
    exact (ciSup_le' fun c : Iio a ↦ (old c c.property).small.le_aleph0).trans_lt
      aleph0_lt_continuum
  have hQ : #(R ∪ M ∪ T : Set C) < 𝔠 := by
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hR hM))
      (hT.le_aleph0.trans_lt aleph0_lt_continuum))
  obtain ⟨x, _, hx⟩ := exists_outside ((mk_univ (α := C)).trans hC) hQ
  refine ⟨⟨T, hT, x⟩, ?_, ?_, fun h ↦ hx (Or.inr h), ?_, ?_⟩
  · intro B hB hBT
    refine hp B ?_ hBT
    rintro _ ⟨c, rfl⟩
    exact hB c c.property
  · intro c hc
    exact Set.disjoint_left.mp hd ⟨⟨c, hc⟩, rfl⟩
  · intro c hc h
    exact hx (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, h⟩)))
  · intro c hc h
    exact hx (Or.inl (Or.inl ⟨⟨c, hc⟩, h.symm⟩))

private theorem reserve_index {C : Type} (hC : #C = 𝔠) (P : Index → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  let build (a : Index) (old : ∀ c, c < a → ChoiceAt C) := (chooseAt hC P step a old).choose
  let d : Index → ChoiceAt C := wellFounded_lt.fix build
  have spec (a : Index) : Valid P a (fun c _ ↦ d c) (d a) := by
    have he : d a = build a (fun c _ ↦ d c) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (chooseAt hC P step a fun c _ ↦ d c).choose_spec
  have inj : Function.Injective (fun a ↦ (d a).point) := by
    intro a c h
    rcases lt_trichotomy a c with hlt | he | hgt
    · exact ((spec c).2.2.2.2 a hlt h.symm).elim
    · exact he
    · exact ((spec a).2.2.2.2 c hgt h).elim
  refine ⟨range (fun a ↦ (d a).point), (mk_range_eq _ inj).trans cardinal_index, ?_⟩
  intro a
  apply (spec a).1 _ (fun c _ ↦ mem_range_self c)
  apply Set.disjoint_left.mpr
  rintro _ ⟨c, rfl⟩
  rcases lt_trichotomy c a with h | rfl | h
  · exact (spec a).2.1 c h
  · exact (spec c).2.2.1
  · exact (spec c).2.2.2.1 a h

/-- Meet at most continuum many requirements by reserving fresh points and
protecting countably many exclusions at each stage. -/
public theorem reserve {C I : Type} (hC : #C = 𝔠) (hI : #I ≤ 𝔠) (P : I → Set C → Prop)
    (step : ∀ i (R : Set C), #R < 𝔠 → ∃ T : Set C, T.Countable ∧ Disjoint R T ∧
      ∀ B, R ⊆ B → Disjoint B T → P i B) :
    ∃ B : Set C, #B = 𝔠 ∧ ∀ i, P i B := by
  classical
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨univ, mk_univ.trans hC, fun i ↦ (h.false i).elim⟩
  | inr h =>
    have hi : #I ≤ #Index := by rw [cardinal_index]; exact hI
    obtain ⟨e⟩ := hi
    obtain ⟨B, hB, hp⟩ := reserve_index hC (fun a ↦ P (Function.invFun e a))
      (fun a ↦ step (Function.invFun e a))
    refine ⟨B, hB, fun i ↦ ?_⟩
    obtain ⟨a, rfl⟩ := Function.invFun_surjective e.injective i
    exact hp a

end TopologyByExample.BranchGame

end _Consolidated_009

-- Source: TopologyByExample.Theorems.GameTopology
section _Consolidated_010

/-!
# A Hausdorff topology on the binary tree for the point-picking game

Start with the cells containing whole levels of unbounded index. Refine the
topology by allowing the deletion of finitely many specified branches and all
words below a given length. Every countable family of nonempty opens is met
by a single branch whose complement is open and nonempty.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.BranchGame

private def patch (V : Set Word) (F : Finset Path) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x F}

private abbrev refined (t : TopologicalSpace Word) (B : Set Path) : TopologicalSpace Word where
  IsOpen W := ∀ x ∈ W, ∃ (V : Set Word) (F : Finset Path) (n : ℕ),
    IsOpen[t] V ∧ (↑F : Set Path) ⊆ B ∧ x ∈ patch V F n ∧ patch V F n ⊆ W
  isOpen_univ _ hx := ⟨univ, ∅, 0, @isOpen_univ Word t, by simp,
    ⟨hx, Nat.zero_le _, by simp [misses]⟩, subset_univ _⟩
  isOpen_inter _ _ hW hZ x hx := by
    classical
    obtain ⟨V, F, n, hV, hF, hxV, h₁⟩ := hW x hx.1
    obtain ⟨Y, G, m, hY, hG, hxY, h₂⟩ := hZ x hx.2
    refine ⟨V ∩ Y, F ∪ G, max n m, hV.inter hY, ?_,
      ⟨⟨hxV.1, hxY.1⟩, max_le hxV.2.1 hxY.2.1, ?_⟩, ?_⟩
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (fun h ↦ hF h) (fun h ↦ hG h)
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (hxV.2.2 b) (hxY.2.2 b)
    · intro y hy
      obtain ⟨hn, hm⟩ := max_le_iff.mp hy.2.1
      exact ⟨h₁ ⟨hy.1.1, hn, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inl hb))⟩,
        h₂ ⟨hy.1.2, hm, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inr hb))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨W, hW, hw⟩ := mem_sUnion.mp hx
    obtain ⟨V, F, n, hV, hF, hxV, h⟩ := hs W hW x hw
    exact ⟨V, F, n, hV, hF, hxV, h.trans (subset_sUnion_of_mem hW)⟩

private theorem refined_le (t : TopologicalSpace Word) (B : Set Path) : refined t B ≤ t := by
  intro W hW x hx
  exact ⟨W, ∅, 0, hW, by simp, ⟨hx, Nat.zero_le _, by simp [misses]⟩,
    fun _ hy ↦ hy.1⟩

private theorem contains_patch {t : TopologicalSpace Word} {U : ℕ → Set Word}
    (hU : @IsTopologicalBasis Word t (range U)) {B : Set Path} {W : Set Word}
    (ho : IsOpen[refined t B] W) (hne : W.Nonempty) :
    ∃ (i : ℕ) (F : Finset Path) (n : ℕ), (↑F : Set Path) ⊆ B ∧ patch (U i) F n ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, F, n, hV, hF, hxV, h⟩ := ho x hx
  obtain ⟨_, ⟨i, rfl⟩, _, hi⟩ := hU.exists_subset_of_mem_open hxV.1 hV
  exact ⟨i, F, n, hF, fun _ hy ↦ h ⟨hi hy.1, hy.2⟩⟩

/-- For any uncountable family of paths one can make exactly the corresponding
finite branch deletions part of the density test. Every countable family of nonempty
opens then has a nondense transversal. -/
public theorem topology :
    ∃ U : ℕ → Set Word, ∀ B : Set Path, ¬ B.Countable →
      ∃ t : TopologicalSpace Word, @T2Space Word t ∧
        (∀ A, @Dense Word t A ↔ Hit U B A) ∧
        (∀ C : Set (Set Word), C.Countable → (∀ W ∈ C, IsOpen[t] W ∧ W.Nonempty) →
          ∃ L : Set Word, ¬ @Dense Word t L ∧ ∀ W ∈ C, (L ∩ W).Nonempty) := by
  classical
  have onto : Function.Surjective (fun x : Word ↦ x.1) :=
    fun n ↦ ⟨initialWord (fun _ ↦ false) n, rfl⟩
  obtain ⟨t, U, h₂, hU, hlevel⟩ := cells (fun x : Word ↦ x.1) onto
  have meet (i : ℕ) (F : Finset Path) (n : ℕ) {b : Path} (hb : b ∉ F) :
      (line b ∩ patch (U i) F n).Nonempty := by
    obtain ⟨m, hm⟩ := off_line hb
    obtain ⟨k, hk, hall⟩ := hlevel i (max n m)
    obtain ⟨hn, hmk⟩ := max_le_iff.mp hk
    exact ⟨initialWord b k, prefix_mem b k, hall (initialWord b k) rfl, hn,
      hm _ (prefix_mem b k) hmk⟩
  have hop (i : ℕ) : IsOpen[t] (U i) := hU.isOpen (mem_range_self i)
  refine ⟨U, fun B hB ↦ ?_⟩
  let : TopologicalSpace Word := refined t B
  have outside (S : Set Path) (hs : S.Countable) : ∃ b ∈ B, b ∉ S :=
    Set.not_subset.mp fun h ↦ hB (hs.mono h)
  have dense (A : Set Word) : Dense A ↔ Hit U B A := by
    constructor
    · intro hA i F hF n
      obtain ⟨b, _, hb⟩ := outside _ F.finite_toSet.countable
      have ho : IsOpen (patch (U i) F n) := fun _ hx ↦
        ⟨U i, F, n, hop i, hF, hx, Subset.rfl⟩
      exact hA.exists_mem_open ho ((meet i F n hb).mono inter_subset_right)
    · intro hA
      refine dense_iff_inter_open.mpr fun W ho hw ↦ ?_
      obtain ⟨i, F, n, hF, hsub⟩ := contains_patch hU ho hw
      obtain ⟨x, hx, h⟩ := hA i F hF n
      exact ⟨x, hsub h, hx⟩
  refine ⟨refined t B, t2Space_antitone (refined_le t B) h₂, dense, ?_⟩
  intro C hc ho
  let : Countable C := hc.to_subtype
  choose i F n hs using fun W : C ↦
    contains_patch hU (ho W.val W.property).1 (ho W.val W.property).2
  obtain ⟨b, hb, hout⟩ := outside (⋃ W : C, (↑(F W) : Set Path))
    (countable_iUnion fun W ↦ (F W).finite_toSet.countable)
  refine ⟨line b, ?_, ?_⟩
  · intro hd
    obtain ⟨x, hx, _, _, hm⟩ := (dense _).mp hd 0 {b} (by simpa using hb) 0
    exact hm b (Finset.mem_singleton_self _) hx
  · intro W hW
    let w : C := ⟨W, hW⟩
    have hbw : b ∉ F w := fun h ↦ hout (mem_iUnion.mpr ⟨w, h⟩)
    obtain ⟨x, hx, h⟩ := meet (i w) (F w) (n w) hbw
    exact ⟨x, hx, (hs w).2 h⟩

end TopologyByExample.BranchGame

end _Consolidated_010

-- Source: TopologyByExample.Theorems.GameTree
section _Consolidated_011

/-!
# A tree of plays for dense selection

A move assigned to a cell may be delayed by playing a finite legal continuation.
On a large set of available moves we separate the choices across the entire
level of the tree. On a small set we remember a finite list of branches to
avoid from then on. This guarantees eventual success in that cell.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BranchGame

variable {U : ℕ → Set Word} {D : List Word → Set Word} {R : Set Path}

/-- A legal history with a finite list of branches excluded from future choices. -/
private structure State (D : List Word → Set Word) (R : Set Path) where
  hist : List Word
  legal : Legal D hist
  old : Finset Path
  sub : (↑old : Set Path) ⊆ R

private def avail (s : State D R) (V : Set Word) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x s.old ∧
    ∃ t : List Word, s.hist <+: t ∧ Legal D t ∧ x ∈ D t}

/-- Taking a step also records how to handle a cell with finitely covered choices. -/
private structure Step (s : State D R) (V : Set Word) (n : ℕ) (x : Word)
    (q : State D R) : Prop where
  mem : x ∈ avail s V n
  saved : x ∈ q.hist
  ext : s.hist <+: q.hist
  longer : s.hist.length < q.hist.length
  keep : s.old ⊆ q.old
  remember : ¬ Large (avail s V n) → ∃ K : Finset Path,
    (∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b) ∧ ∀ b ∈ K, b ∈ R → b ∈ q.old

private theorem advance {s : State D R} {V : Set Word} {n : ℕ} {x : Word}
    (hx : x ∈ avail s V n) : ∃ q, Step s V n x q := by
  classical
  have hc : ∃ K : Finset Path, ¬ Large (avail s V n) →
      ∀ y ∈ avail s V n, ∃ b ∈ K, y ∈ line b := by
    by_cases h : Large (avail s V n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  obtain ⟨K, hk⟩ := hc
  obtain ⟨t, hst, ht, hxt⟩ := hx.2.2.2
  let q : State D R := ⟨t ++ [x], legal_append ht hxt, s.old ∪ K.filter (· ∈ R), by
    intro b hb
    exact (Finset.mem_union.mp hb).elim (fun h ↦ s.sub h)
      (fun h ↦ (Finset.mem_filter.mp h).2)⟩
  refine ⟨q, hx, by simp [q], hst.trans (List.prefix_append _ _), ?_,
    Finset.subset_union_left, fun h ↦ ⟨K, hk h, ?_⟩⟩
  · simpa [q] using Nat.lt_succ_of_le hst.length_le
  · exact fun b hb hr ↦ Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨hb, hr⟩))

private abbrev Level (D : List Word → Set Word) (R : Set Path) (n : ℕ) :=
  (Fin n → Bool) → State D R

private theorem level_step (hd : ∀ s, Hit U R (D s)) (i n : ℕ) (s : Level D R n) :
    ∃ (f : (Fin n → Bool) → Word) (q : Level D R n),
      (∀ j, Step (s j) (U i) n (f j) (q j)) ∧
      ∀ j k, Large (avail (s j) (U i) n) → Large (avail (s k) (U i) n) →
        j ≠ k → ∀ b, f j ∈ line b → f k ∉ line b := by
  classical
  let A (j : Fin n → Bool) := avail (s j) (U i) n
  obtain ⟨g, hg, hsep⟩ := choose_incomparable
    (fun j : {j // Large (A j)} ↦ A j.val) (fun j ↦ j.property)
  have he (j) : (A j).Nonempty := by
    obtain ⟨x, hx, hu, hn, hm⟩ := hd (s j).hist i (s j).old (s j).sub n
    exact ⟨x, hu, hn, hm, _, List.prefix_rfl, (s j).legal, hx⟩
  let f (j) := if hj : Large (A j) then g ⟨j, hj⟩ else (he j).choose
  have hf (j) : f j ∈ A j := by
    unfold f
    split
    · exact hg _
    · exact (he j).choose_spec
  choose q hq using fun j ↦ advance (hf j)
  refine ⟨f, q, hq, fun j k hj hk hne ↦ ?_⟩
  rw [show f j = g ⟨j, hj⟩ from dite_eq_left hj, show f k = g ⟨k, hk⟩ from dite_eq_left hk]
  exact hsep _ _ (fun h ↦ hne (congrArg Subtype.val h))

private def bits (a : Path) (n : ℕ) : Fin n → Bool := fun i ↦ a i.val

private def cellAt (U : ℕ → Set Word) (n : ℕ) := U (Nat.unpair n).1

private theorem tree (hd : ∀ s, Hit U R (D s)) :
    ∃ (s : Path → ℕ → State D R) (f : Path → ℕ → Word),
      (∀ a n, Step (s a n) (cellAt U n) n (f a n) (s a (n + 1))) ∧
      ∀ a b n, Large (avail (s a n) (cellAt U n) n) →
        Large (avail (s b n) (cellAt U n) n) →
        ∀ c, f a n ∈ line c → f b n ∈ line c → initialWord a n = initialWord b n := by
  classical
  choose f q hq hsep using fun n ↦ level_step hd (Nat.unpair n).1 n
  let root : State D R := ⟨[], fun j ↦ Fin.elim0 j, ∅, by simp⟩
  let L : ∀ n, Level D R n := Nat.rec (motive := Level D R)
    (fun _ ↦ root) (fun n l j ↦ q n l (fun i ↦ j i.castSucc))
  refine ⟨fun a n ↦ L n (bits a n), fun a n ↦ f n (L n) (bits a n),
    fun a n ↦ hq n (L n) (bits a n), ?_⟩
  intro a b n ha hb c hx hy
  have he : bits a n = bits b n := by
    by_contra h
    exact hsep n (L n) _ _ ha hb h c hx hy
  exact congrArg (Sigma.mk n) he

private theorem later {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1))) (m k : ℕ) (hle : m ≤ k) :
    (s m).hist <+: (s k).hist ∧ (s m).old ⊆ (s k).old := by
  induction k, hle using Nat.le_induction with
  | base => exact ⟨List.prefix_rfl, Finset.Subset.refl _⟩
  | succ k _ ih => exact ⟨ih.1.trans (hs k).ext, ih.2.trans (hs k).keep⟩

/-- A path missing a prescribed patch must always have had large choices
on visits to its cell. Once a finite cover is available, future choices
avoid all its branches in R and eventually escape any other finite deletion. -/
private theorem large_of_miss {s : ℕ → State D R} {f : ℕ → Word}
    (hs : ∀ n, Step (s n) (cellAt U n) n (f n) (s (n + 1)))
    {i l : ℕ} {F : Finset Path} (hf : (↑F : Set Path) ⊆ R)
    (hm : ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f n) F)
    {n : ℕ} (hi : cellAt U n = U i) : Large (avail (s n) (cellAt U n) n) := by
  by_contra h
  obtain ⟨K, hcover, hsave⟩ := (hs n).remember h
  obtain ⟨m, hcut⟩ := cutoff K F
  let k := Nat.pair i (max (n + 1) (max l m))
  have hk : cellAt U k = U i := by simp [k, cellAt]
  have hb : max (n + 1) (max l m) ≤ k := Nat.right_le_pair _ _
  obtain ⟨hn, hrem⟩ := max_le_iff.mp hb
  obtain ⟨hl, hm'⟩ := max_le_iff.mp hrem
  obtain ⟨hu, hlen, hmiss, t, hst, ht, hxt⟩ := (hs k).mem
  have ha : f k ∈ avail (s n) (cellAt U n) n := by
    obtain ⟨hp, ho⟩ := later hs n k (Nat.le_of_lt hn)
    exact ⟨by rwa [hi, ← hk], (Nat.le_of_lt hn).trans hlen, fun b h ↦ hmiss b (ho h),
      t, hp.trans hst, ht, hxt⟩
  exact hm k hk hl (hcut _ (hm'.trans hlen) (hcover _ ha)
    fun b hb hbf ↦ hmiss b ((later hs _ _ hn).2 (hsave b hb (hf hbf))))

/-- For fewer than continuum many branches, every tree of dense response sets
has a legal play meeting all the density tests. -/
theorem select_play (hr : #R < 𝔠) (hd : ∀ s, Hit U R (D s)) :
    ∃ x : ℕ → Word, (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U R (range x) := by
  classical
  obtain ⟨s, f, hs, sep⟩ := tree hd
  let Bad (i : ℕ) (F : Finset Path) (l : ℕ) :=
    {a : Path | ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F}
  have hf (i : ℕ) (F : Finset Path) (hF : (↑F : Set Path) ⊆ R) (l : ℕ) :
      (Bad i F l).Finite := by
    apply finite_bad _ F
    intro m
    let k := Nat.pair i (max l m)
    have hk : cellAt U k = U i := by simp [cellAt, k]
    have hl : max l m ≤ k := Nat.right_le_pair _ _
    have lab (a : Path) (ha : a ∈ Bad i F l) : ∃ b ∈ F, f a k ∈ line b := by
      have h := ha k hk ((le_max_left _ _).trans hl)
      unfold misses at h
      push Not at h
      exact h
    choose! g hg hline using lab
    refine ⟨k, (le_max_right _ _).trans hl, g, hg, ?_⟩
    intro a ha b hb he
    exact sep a b k (large_of_miss (hs a) hF ha hk) (large_of_miss (hs b) hF hb hk)
      (g b) (he ▸ hline a ha) (hline b hb)
  obtain ⟨a, ha⟩ := good_path R hr Bad hf
  have hl (n : ℕ) : n ≤ (s a n).hist.length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.lt_of_le_of_lt ih (hs a n).longer
  obtain ⟨x, hx, hm⟩ := limit_play (fun n ↦ (s a n).hist)
    (fun n ↦ (s a n).legal) (fun n ↦ (hs a n).ext) hl
  refine ⟨x, hx, fun i F hF l ↦ ?_⟩
  have h : ¬ ∀ n, cellAt U n = U i → l ≤ n → ¬ misses (f a n) F := ha i F hF l
  push Not at h
  obtain ⟨n, hn, hln, hmiss⟩ := h
  exact ⟨f a n, hm _ _ (hs a n).saved, hn ▸ (hs a n).mem.1,
    hln.trans (hs a n).mem.2.1, hmiss⟩

end TopologyByExample.BranchGame

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.GameNeutral
section _Consolidated_012

/-!
# A countable Hausdorff space with a neutral point-picking game

Use the finite binary words. Start from a Hausdorff basis whose members
contain arbitrarily high whole levels. Add the complements of selected
branches as open sets. An uncountable selection defeats OPEN because a
single selected branch can meet every move of a given strategy.

To defeat POINT we arrange that every tree of dense response sets admits
a dense play. At each stage of a recursion of length continuum, fewer than
continuum many branches have been selected. This lets us find the play by
the finite exception argument in GameTree. Keeping countably many paths
out of the selection protects that play at all later stages.

## Main statement

* `TopologyByExample.BranchGame.exists_neutral_space`: in ZFC there is a nonempty Hausdorff space in
  which neither player has a winning strategy in the point-picking game.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.BranchGame

private theorem select_branches (U : ℕ → Set Word) :
    ∃ B : Set BranchGame.Path, #B = 𝔠 ∧ ∀ D : List Word → Set Word,
      (∀ s, Hit U B (D s)) → ∃ x : ℕ → Word,
        (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U B (range x) := by
  apply reserve path_card strategies_card
  intro D R hr
  by_cases h : ∀ s, Hit U R (D s)
  · obtain ⟨x, hx, hd⟩ := select_play hr h
    obtain ⟨T, ht, hrt, hp⟩ := protect hd
    exact ⟨T, ht, hrt, fun B _ hb _ ↦ ⟨x, hx, hp B hb⟩⟩
  refine ⟨∅, countable_empty, disjoint_empty _, fun B hB _ hd ↦ ?_⟩
  exact (h fun s i F hf n ↦ hd s i F (hf.trans hB) n).elim

/-- In ZFC there is a nonempty Hausdorff space in which neither player has a winning strategy in
the point-picking game: OPEN cannot force the chosen points to be dense, and POINT cannot force them
not to be dense. -/
public theorem exists_neutral_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧
      (¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
        (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
        ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x)) ∧
      ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
        (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
        ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
          ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  obtain ⟨U, hu⟩ := topology
  obtain ⟨B, hb, hsel⟩ := select_branches U
  obtain ⟨t, ht, hd, ho⟩ := hu B (fun hc ↦ aleph0_lt_continuum.not_ge (hb ▸ hc.le_aleph0))
  have : Nonempty Word := ⟨initialWord (fun _ ↦ false) 0⟩
  refine ⟨Word, t, this, ht, no_open ho, no_point ?_⟩
  intro D hD
  obtain ⟨x, hx, hx'⟩ := hsel D fun s ↦ (hd _).mp (hD s)
  exact ⟨x, hx, (hd _).mpr hx'⟩

end TopologyByExample.BranchGame

end _Consolidated_012

-- Source: TopologyByExample.Theorems.HereditarilyParacompactCompactSets
section _Consolidated_013

/-!
# Hereditarily paracompact spaces without convergent sequences are coherent

Let `X` be hereditarily paracompact with no injective convergent sequence. If `K` is compact and
`K \ {p}` is not compact, a locally finite open cover of the paracompact subspace `K \ {p}` with
no finite subcover yields an injective sequence meeting new members of the cover; since the
compact set `K` minus a neighbourhood of `p` meets only finitely many members, the sequence
converges to `p`. Hence removing finitely many points from a compact set leaves it compact. An
infinite compact set `K` then has, by Zorn's lemma, a closed set `M` meeting `K` in an infinite
set and minimal with this property: a closed subset of `M` missing a point of `M` meets `K` in a
finite set, so every injective sequence in `M ∩ K` converges to every point of `M ∩ K`. So every
compact set is finite, and the intersection of two compact sets is compact.

The declarations are in the namespace `TopologyByExample.HereditarilyParacompactCompactSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HereditarilyParacompactCompactSets

variable {X : Type*} [TopologicalSpace X]

/-- In a hereditarily paracompact space with no injective convergent sequence, removing a point
from a compact set leaves a compact set. -/
theorem isCompact_diff_singleton_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) (p : X) : IsCompact (K \ {p}) := by
  classical
  by_contra hS
  set S := K \ {p} with hSdef
  have := hpc S
  have hSu : ¬IsCompact (univ : Set S) := by
    rwa [isCompact_iff_isCompact_univ] at hS
  obtain ⟨ι, u, huo, huc, hnf⟩ : ∃ (ι : Type _) (u : ι → Set S), (∀ i, IsOpen (u i)) ∧
      ⋃ i, u i = univ ∧ ∀ t : Finset ι, ¬univ ⊆ ⋃ i ∈ t, u i := by
    rw [isCompact_iff_finite_subcover] at hSu
    simp only [not_forall, exists_prop] at hSu
    obtain ⟨ι, u, huo, huc, hnf⟩ := hSu
    exact ⟨ι, u, huo, univ_subset_iff.1 huc, not_exists.1 hnf⟩
  obtain ⟨v, hvo, hvc, hvlf, hvu⟩ := precise_refinement u huo huc
  have hvnf : ∀ t : Finset ι, ∃ x : S, x ∉ ⋃ i ∈ t, v i := by
    intro t
    by_contra! h
    exact hnf t fun x _ ↦ biUnion_mono subset_rfl (fun i _ ↦ hvu i) (h x)
  have hcov : ∀ x : S, ∃ i, x ∈ v i := fun x ↦ mem_iUnion.1 (hvc ▸ mem_univ x)
  let next : Finset ι → S × ι := fun t ↦
    ⟨(hvnf t).choose, (hcov (hvnf t).choose).choose⟩
  have hnext1 : ∀ t, (next t).1 ∉ ⋃ i ∈ t, v i := fun t ↦ (hvnf t).choose_spec
  have hnext2 : ∀ t, (next t).1 ∈ v (next t).2 := fun t ↦ (hcov _).choose_spec
  let T : ℕ → Finset ι := fun n ↦ Nat.rec ∅ (fun _ t ↦ insert (next t).2 t) n
  let x : ℕ → S := fun n ↦ (next (T n)).1
  let b : ℕ → ι := fun n ↦ (next (T n)).2
  have hxb : ∀ n, x n ∈ v (b n) := fun n ↦ hnext2 _
  have hT : ∀ m n, m < n → b m ∈ T n := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      change b m ∈ insert (next (T n)).2 (T n)
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  have hxnot : ∀ m n, m < n → x n ∉ v (b m) := fun m n hmn hx ↦
    hnext1 (T n) (mem_biUnion (hT m n hmn) hx)
  have hb : Function.Injective b := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hxnot m n h (hmn ▸ hxb n)
    · exact hxnot n m h (hmn.symm ▸ hxb m)
  have hx : Function.Injective fun n ↦ (x n : X) := by
    intro m n hmn
    have hmn' : x m = x n := Subtype.ext hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hxnot m n h (hmn' ▸ hxb m)
    · exact hxnot n m h (hmn'.symm ▸ hxb n)
  refine hns ⟨⟨fun n ↦ (x n : X), p, hx, ?_⟩⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro W ⟨hpW, hWo⟩
  let C : Set S := (↑) ⁻¹' (K ∩ Wᶜ)
  have hC : IsCompact C := by
    rw [Subtype.isCompact_iff]
    have : (↑) '' C = K ∩ Wᶜ := by
      rw [Subtype.image_preimage_coe]
      ext y
      simp only [mem_inter_iff, mem_compl_iff, hSdef, Set.mem_sdiff, mem_singleton_iff]
      constructor
      · rintro ⟨⟨hyK, -⟩, hy⟩
        exact hy
      · rintro ⟨hyK, hyW⟩
        exact ⟨⟨hyK, fun h ↦ hyW (h ▸ hpW)⟩, hyK, hyW⟩
    rw [this]
    exact hK.inter_right hWo.isClosed_compl
  have hfin := hvlf.finite_nonempty_inter_compact hC
  have hev : ∀ᶠ n in atTop, b n ∉ {i | (v i ∩ C).Nonempty} := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hfin.preimage hb.injOn).eventually_cofinite_notMem
  filter_upwards [hev] with n hn
  by_contra hnW
  exact hn ⟨x n, hxb n, (x n).property.1, hnW⟩

/-- In a hereditarily paracompact space with no injective convergent sequence, removing finitely
many points from a compact set leaves a compact set. -/
theorem isCompact_diff_finite_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) {F : Set X} (hF : F.Finite) : IsCompact (K \ F) := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using hK
  | @insert a F _ _ ih =>
    rw [insert_eq, union_comm, ← sdiff_sdiff]
    exact isCompact_diff_singleton_of_hereditarilyParacompact hpc hns ih a

/-- In a hereditarily paracompact space with no injective convergent sequence, every compact set
is finite. -/
theorem finite_of_isCompact_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  let 𝒮 : Set (Set X) := {C | IsClosed C ∧ (C ∩ K).Infinite}
  have huniv : univ ∈ 𝒮 := ⟨isClosed_univ, by simpa using hKi⟩
  obtain ⟨M, -, hM⟩ := zorn_superset_nonempty 𝒮 (fun c hc hch hne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun s hs ↦ (hc hs).1, ?_⟩, fun s hs ↦ sInter_subset_of_mem hs⟩
    intro hfin
    have hK' := isCompact_diff_finite_of_hereditarilyParacompact hpc hns hK hfin
    have : Nonempty c := hne.to_subtype
    obtain ⟨⟨i, hi⟩, hdis⟩ := hK'.elim_directed_family_closed (fun s : c ↦ (s : Set X))
      (fun s ↦ (hc s.property).1) (by
        rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
        rintro y ⟨⟨hyK, hyF⟩, hy⟩
        exact hyF ⟨by simpa [sInter_eq_iInter] using hy, hyK⟩)
      (fun a b ↦ (hch.total a.property b.property).elim (fun h ↦ ⟨a, subset_rfl, h⟩)
        (fun h ↦ ⟨b, h, subset_rfl⟩))
    obtain ⟨y, hy⟩ := ((hc hi).2.sdiff hfin).nonempty
    exact hdis.ne_of_mem ⟨hy.1.2, hy.2⟩ hy.1.1 rfl) univ huniv
  obtain ⟨hMc, hMi⟩ := hM.prop
  obtain ⟨p, hp⟩ := hMi.nonempty
  let f := hMi.natEmbedding
  refine hns ⟨⟨fun n ↦ (f n : X), p, fun m n h ↦ f.injective (Subtype.ext h), ?_⟩⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro W ⟨hpW, hWo⟩
  have hfin : ((M ∩ Wᶜ) ∩ K).Finite := by
    by_contra h
    have := hM.2 ⟨hMc.inter hWo.isClosed_compl, h⟩ inter_subset_left hp.1
    exact this.2 hpW
  have hev : ∀ᶠ n in atTop, (f n : X) ∉ (M ∩ Wᶜ) ∩ K := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hfin.preimage (Subtype.val_injective.comp f.injective).injOn).eventually_cofinite_notMem
  filter_upwards [hev] with n hn
  by_contra hnW
  exact hn ⟨⟨(f n).property.1, hnW⟩, (f n).property.2⟩

end TopologyByExample.HereditarilyParacompactCompactSets

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.HyperconnectedMetacompact
section _Consolidated_014

/-!
# Point-finite covers of nonmeagre hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- In a nonmeagre hyperconnected space, a point-finite open family has only finitely
many nonempty members. -/
theorem finite_nonempty_of_pointFinite_of_nonmeagre {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (hcat : ¬ IsMeagre (univ : Set X))
    (V : Set (Set X)) (hVo : ∀ v ∈ V, IsOpen v)
    (hpf : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) :
    {v : V | (v : Set X).Nonempty}.Finite := by
  classical
  by_contra hinf
  obtain ⟨f, hf⟩ := Set.Infinite.natEmbedding _ hinf
  let g : ℕ → V := fun n ↦ (f n).val
  have hg : Function.Injective g := fun i j h ↦ hf (Subtype.ext h)
  have hmeagre (n : ℕ) : IsMeagre ((g n : Set X)ᶜ) :=
    (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨hVo _ (g n).property, (hVo _ (g n).property).dense (f n).property⟩).2.isMeagre
  apply hcat
  apply (isMeagre_iUnion hmeagre).mono
  intro x _
  have hfin : {n | x ∈ (g n : Set X)}.Finite := (hpf x).preimage hg.injOn
  obtain ⟨n, hn⟩ := hfin.exists_notMem
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- Countable metacompactness forces countable compactness in a nonmeagre
hyperconnected space. -/
theorem countablyCompactSpace_of_countablyMetacompact_of_nonmeagre
    {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X]
    [CountablyMetacompactSpace X] (hcat : ¬ IsMeagre (univ : Set X)) :
    CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover'.mpr fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr hUo)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  have hfin := finite_nonempty_of_pointFinite_of_nonmeagre hcat V hVo hVf
  refine ⟨f '' {v : V | (v : Set X).Nonempty}, hfin.image f, ?_⟩
  intro x _
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨f ⟨v, hv⟩, mem_image_of_mem f ⟨x, hxv⟩, hf ⟨v, hv⟩ hxv⟩

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.InterlockingMetacompact
section _Consolidated_015

/-!
# Metacompactness of the interlocking interval topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.InterlockingInterval

/-- The generating cover is a point-finite refinement of every open cover. -/
theorem metacompactSpace : MetacompactSpace InterlockingInterval := by
  classical
  refine ⟨fun U hUo hU ↦ ⟨subbasis, ?_, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨n, hn, rfl⟩
    exact isOpen_S hn
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn, hx⟩ := exists_mem_S x
    exact mem_sUnion.mpr ⟨S n, ⟨n, hn, rfl⟩, hx⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iio (⌈toReal x + (toReal x)⁻¹⌉₊ + 1)).image S).subset
    rintro _ ⟨⟨_, n, hn, rfl⟩, hx, rfl⟩
    refine ⟨n, ?_, rfl⟩
    have hxpos := toReal_pos x
    have hxinv := inv_pos.mpr hxpos
    have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
    have hlt : (n : ℝ) < toReal x + (toReal x)⁻¹ := by
      rcases hx with h | ⟨h, _⟩
      · have := (lt_inv_comm₀ hxpos hnpos).mp h
        linarith
      · linarith
    have hB := Nat.le_ceil (toReal x + (toReal x)⁻¹)
    have : (n : ℝ) < ⌈toReal x + (toReal x)⁻¹⌉₊ + 1 := by linarith
    exact mem_Iio.mpr (by exact_mod_cast this)
  · rintro _ ⟨n, hn, rfl⟩
    let x := mk ((n : ℝ) + 1 / 2) n (by linarith) (by linarith)
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    refine ⟨u, hu, ?_⟩
    have hxU := (hUo u hu).mem_nhds hxu
    rw [nhds_eq_principal_S hn (by dsimp [x]; linarith) (by dsimp [x]; linarith)] at hxU
    exact hxU

end TopologyByExample.InterlockingInterval

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.LindelofCharacterBound
section _Consolidated_016

/-!
# The Lindelöf-degree and character cardinality bound

The closing-off set exhausts a Hausdorff space: if a point were omitted, a
small open cover of the closed constructed set avoiding that point would
contradict the outside witnesses inserted during the recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] [T2Space X] {κ : Cardinal.{u}}

/-- A Hausdorff space with character and covering bounds kappa has at most two to kappa points. -/
theorem cardinal_le_two_power_of_bounds (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) (hL : HasCoverBound (univ : Set X) κ) :
    #X ≤ 2 ^ κ := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
    obtain ⟨x₀⟩ := hn
    choose U hU hbase using fun x : X => exists_open_indexed_localBase (hχ x)
    let H := ClosingOff.carrier U x₀
    have hH : IsClosed H := ClosingOff.isClosed_carrier U x₀ hκ hχ
    have hx₀ : x₀ ∈ H := ClosingOff.point_mem_carrier U x₀ hκ
    have hHU : H = Set.univ := by
      apply eq_univ_of_forall
      intro q
      by_contra hq
      have hchoose (x : H) : ∃ i, U x.val i ⊆ ({q} : Set X)ᶜ := by
        apply hbase x.val
        apply isClosed_singleton.isOpen_compl.mem_nhds
        intro he
        exact hq (mem_singleton_iff.mp he ▸ x.property)
      choose j hj using hchoose
      have hcov : H ⊆ ⋃ x : H, U x.val (j x) := by
        intro x hx
        exact mem_iUnion.mpr ⟨⟨x, hx⟩, (hU x (j ⟨x, hx⟩)).2⟩
      obtain ⟨f, hf⟩ := (hL.closed_subset hH).enumerated ⟨x₀, hx₀⟩
        (fun x : H => U x.val (j x)) (fun x => (hU x.val (j x)).1) hcov
      let g : κ.out → H × κ.out := fun i => (f i, j (f i))
      have hqU : q ∉ ClosingOff.prescribedUnion U H g := by
        intro hqU
        obtain ⟨i, hi⟩ := mem_iUnion.mp hqU
        exact hj (f i) hi (mem_singleton q)
      obtain ⟨x, hxH, hxU⟩ := ClosingOff.saturated U x₀ hκ g ⟨q, hqU⟩
      exact hxU (hf hxH)
    have hcard := ClosingOff.cardinal_carrier_le U x₀ hκ hχ
    simpa only [← show H = ClosingOff.carrier U x₀ from rfl, hHU, mk_univ] using hcard

/-- The general Hausdorff bound with raw character and countably inflated Lindelöf degree. -/
theorem cardinal_le_two_power_lindelofDegree_mul_character :
    #X ≤ 2 ^ (lindelofDegree X * character X) := by
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
    have hL : lindelofDegree X ≤ lindelofDegree X * character X :=
      le_mul_of_one_le_right zero_le one_le_character
    have hχ : character X ≤ lindelofDegree X * character X :=
      le_mul_of_one_le_left zero_le (one_le_aleph0.trans aleph0_le_lindelofDegree)
    exact cardinal_le_two_power_of_bounds (aleph0_le_lindelofDegree.trans hL)
      (fun x => (localCharacter_le_character x).trans hχ)
      (hasCoverBound_lindelofDegree.mono hL)

/-- Every first-countable Lindelöf Hausdorff space has cardinality at most continuum. -/
theorem cardinal_le_continuum_of_firstCountable_lindelof
    [FirstCountableTopology X] [LindelofSpace X] : #X ≤ 𝔠 := by
  simpa only [two_power_aleph0] using cardinal_le_two_power_of_bounds le_rfl
    (localCharacter_le_aleph0 (X := X))
    (IsLindelof.hasCoverBound (isLindelof_univ : IsLindelof (univ : Set X)))

end TopologyByExample.CardinalFunctions

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.LindelofSequentialSubcover
section _Consolidated_017

/-!
# Open covers of Lindelöf spaces as sequences of singleton families

In a Lindelöf space every open cover `𝒰` has a countable subcover; enumerating it, we obtain a
sequence `𝒱 : ℕ → Set (Set X)` of subfamilies of `𝒰`, each with at most one member, whose
union covers `X`. Such a sequence is simultaneously `σ`-disjoint, `σ`-discrete, and has every
level finite, so it witnesses at once the weak covering properties defined by `σ`-indexed
refinements (screenability, weak `θ`-refinability, ...).

## Main results

* `TopologyByExample.LindelofSpace.exists_seq_subsingleton_subcover`: the sequence above.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.LindelofSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a Lindelöf space, every open cover `𝒰` is covered by a sequence of subfamilies of `𝒰`,
each having at most one member. -/
theorem exists_seq_subsingleton_subcover [LindelofSpace X] (𝒰 : Set (Set X))
    (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) (h𝒰 : ⋃₀ 𝒰 = univ) :
    ∃ 𝒱 : ℕ → Set (Set X), (∀ n, 𝒱 n ⊆ 𝒰 ∧ (𝒱 n).Subsingleton) ∧ ⋃ n, ⋃₀ 𝒱 n = univ := by
  obtain ⟨𝒲, h𝒲𝒰, h𝒲c, h𝒲⟩ := isLindelof_univ.elim_countable_subcover_image
    (b := 𝒰) (c := id) h𝒰o (by simpa [← sUnion_eq_biUnion] using h𝒰.ge)
  let := h𝒲c.toEncodable
  refine ⟨fun n => {U | ∃ h : U ∈ 𝒲, Encodable.encode (⟨U, h⟩ : 𝒲) = n}, fun n => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨hU, -⟩
    exact h𝒲𝒰 hU
  · rintro U ⟨hU, rfl⟩ V ⟨hV, hUV⟩
    exact congrArg Subtype.val (Encodable.encode_injective hUV).symm
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (h𝒲 (mem_univ x))
    exact mem_iUnion.mpr ⟨Encodable.encode (⟨U, hU⟩ : 𝒲), U, ⟨hU, rfl⟩, hxU⟩

end TopologyByExample.LindelofSpace

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.LindelofSubparacompact
section _Consolidated_018

/-!
# Regular Lindelöf spaces have `σ`-discrete closed refinements

Every open cover of a regular Lindelöf space has a countable closed refinement, and a countable
family is `σ`-discrete (each singleton family is discrete). So every regular Lindelöf space is
subparacompact in the classical sense, `TopologyByExample.SigmaDiscreteClosedRefinable`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u

/-- Every regular Lindelöf space is subparacompact: every open cover has a countable closed
refinement, and each singleton closed family is discrete. -/
theorem SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace (X : Type u)
    [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] : SigmaDiscreteClosedRefinable X := by
  classical
  intro 𝒰 h𝒰o h𝒰cov
  -- For each `x ∈ X`, pick `U x ∈ 𝒰` containing `x` and a closed neighborhood `F x ⊆ U x`.
  have hex : ∀ x : X, ∃ (V : Set X) (U : Set X), U ∈ 𝒰 ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒰 := h𝒰cov.symm ▸ mem_univ x
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨F, ⟨hFx, hFcl⟩, hFU⟩ := (closed_nhds_basis x).mem_iff.mp ((h𝒰o U hU𝒰).mem_nhds hxU)
    obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFx
    exact ⟨V, U, hU𝒰, hVo, hxV, (closure_minimal hVF hFcl).trans hFU⟩
  choose V U hU𝒰 hVo hxV hVcl using hex
  -- By Lindelöfness, extract a countable subcover `{V x | x ∈ S}`.
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover V hVo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩)
  by_cases hSne : S.Nonempty
  · have : Countable S := hScnt.to_subtype
    have : Nonempty S := hSne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat S
    refine ⟨fun _ ↦ PUnit, fun n _ ↦ closure (V (enum n).val), fun n ↦ ?_, ?_⟩
    · refine ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ _ ↦ rfl⟩,
        fun _ ↦ ⟨isClosed_closure, U (enum n).val, hU𝒰 (enum n).val, hVcl (enum n).val⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨s, hsS, hxs⟩ := mem_iUnion₂.mp (hScov (mem_univ x))
      obtain ⟨n, hn⟩ := henum ⟨s, hsS⟩
      exact ⟨n, PUnit.unit, subset_closure (by simpa [congrArg Subtype.val hn] using hxs)⟩
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨fun _ ↦ PEmpty, fun _ e ↦ e.elim, fun _ ↦
      ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun i ↦ i.elim⟩, fun e ↦ e.elim⟩, ?_⟩
    ext x
    have hx := hScov (mem_univ x)
    simp [hSne] at hx

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.LinkedOKRefinement
section _Consolidated_019

/-!
# The OK refinement supplied by one linked column

A decreasing sequence of filter members is refined by continuum many sets.
The intersection of `n` distinct refinements is almost contained in the `n`th
member of the sequence. Only the chosen column is consumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedFilters

variable {ι α : Type*}

/-- A finite intersection of members of a family. -/
def finiteIntersection (V : ι → Set α) (E : Finset ι) : Set α := ⋂ x ∈ E, V x

/-- The filter generated by adjoining a family of sets to a given filter. -/
def adjoinFamily (F : Filter α) (V : ι → Set α) : Filter α :=
  ⨅ E : Finset ι, F ⊓ 𝓟 (finiteIntersection V E)

/-- Adjoining a family extends the original filter. -/
theorem adjoinFamily_le (F : Filter α) (V : ι → Set α) : adjoinFamily F V ≤ F :=
  (iInf_le _ ∅).trans inf_le_left

/-- Every adjoined set belongs to the resulting filter. -/
theorem mem_adjoinFamily (F : Filter α) (V : ι → Set α) (x : ι) :
    V x ∈ adjoinFamily F V := by
  classical
  have hle : adjoinFamily F V ≤ F ⊓ 𝓟 (finiteIntersection V {x}) := by
    unfold adjoinFamily
    exact iInf_le (fun E : Finset ι ↦ F ⊓ 𝓟 (finiteIntersection V E)) {x}
  apply hle
  simpa [finiteIntersection] using
    (mem_inf_of_right (mem_principal_self (finiteIntersection V {x})) :
      finiteIntersection V {x} ∈ F ⊓ 𝓟 (finiteIntersection V {x}))

/-- Finite intersections form a decreasing directed family of principal filters. -/
theorem finiteIntersection_directed (F : Filter α) (V : ι → Set α) :
    Directed (· ≥ ·) (fun E : Finset ι ↦ F ⊓ 𝓟 (finiteIntersection V E)) := by
  classical
  intro E D
  refine ⟨E ∪ D, inf_le_inf_left _ (principal_mono.mpr ?_),
    inf_le_inf_left _ (principal_mono.mpr ?_)⟩
  · intro z hz
    exact mem_iInter₂.mpr fun x hx ↦ mem_iInter₂.mp hz x (Finset.mem_union_left _ hx)
  · intro z hz
    exact mem_iInter₂.mpr fun x hx ↦ mem_iInter₂.mp hz x (Finset.mem_union_right _ hx)

/-- The standard refinement supplied by a single column. -/
def okaySets (A : ι → ι → ℕ → Set α) (β : ι) (U : ℕ → Set α) (x : ι) : Set α :=
  ⋃ k : ℕ, A x β (k + 1) ∩ U (k + 1)

/-- Every degree contributes to the OK refinement. -/
theorem mem_okaySets {A : ι → ι → ℕ → Set α} {β x : ι} {U : ℕ → Set α}
    {k : ℕ} {z : α} (hA : z ∈ A x β (k + 1)) (hU : z ∈ U (k + 1)) :
    z ∈ okaySets A β U x := mem_iUnion.mpr ⟨k, hA, hU⟩

/-- The linkedness bound makes each finite refinement intersection almost subordinate. -/
theorem okaySets_finite_error (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (β : ι) (U : ℕ → Set α) (hU : Antitone U) (E : Finset ι) (hE : E.Nonempty) :
    (finiteIntersection (okaySets A β U) E \ U E.card).Finite := by
  have hc : E.card = (E.card - 1) + 1 := by have := Finset.card_pos.mpr hE; omega
  apply (hfinite β (E.card - 1) E hc).subset
  rintro z ⟨hz, hzU⟩
  apply mem_iInter₂.mpr
  intro x hx
  obtain ⟨k, hkA, hkU⟩ := mem_iUnion.mp (mem_iInter₂.mp hz x hx)
  have hk : k + 1 < E.card := by
    by_contra hn
    exact hzU (hU (le_of_not_gt hn) hkU)
  exact hmono x β (by omega) hkA

/-- A pattern using exactly one column. -/
def Pattern.single (β : ι) (E : Finset ι) (n : ℕ) (h : E.card ≤ n) : Pattern ι :=
  ⟨{β}, fun _ ↦ E, fun _ ↦ n, fun _ _ ↦ h⟩

/-- Adjoining the OK family preserves every pattern on the remaining columns. -/
theorem Independent.adjoin_okaySets {A : ι → ι → ℕ → Set α} {F : Filter α}
    {K : Set ι} (h : Independent A F K) (β : ι) (hβ : β ∈ K)
    (U : ℕ → Set α) (hU : ∀ n, U n ∈ F) :
    Independent A (adjoinFamily F (okaySets A β U)) (K \ {β}) := by
  classical
  intro q hq
  let V := okaySets A β U
  have hfinite (E : Finset ι) :
      NeBot ((F ⊓ 𝓟 (finiteIntersection V E)) ⊓ 𝓟 (q.realization A)) := by
    let p := Pattern.single β E (E.card + 1) (Nat.le_succ _)
    have hp : (p.columns : Set ι) ⊆ K := by simpa [p, Pattern.single] using hβ
    have hd : Disjoint p.columns q.columns := by
      apply Finset.disjoint_left.mpr
      intro x hx hxq
      have he : x = β := by simpa [p, Pattern.single] using hx
      exact (hq hxq).2 he
    have hc : ((p.combine q).columns : Set ι) ⊆ K := by
      intro x hx
      rcases Finset.mem_union.mp hx with hx | hx
      · exact hp hx
      · exact (hq hx).1
    have hn := h (p.combine q) hc
    have hUf : F ⊓ 𝓟 (U (E.card + 1)) = F := inf_eq_left.mpr
      (le_principal_iff.mpr (hU _))
    have hn' : NeBot ((F ⊓ 𝓟 (U (E.card + 1))) ⊓
        𝓟 ((p.combine q).realization A)) := by simpa [hUf] using hn
    apply hn'.mono
    rw [inf_assoc, inf_principal, inf_assoc, inf_principal]
    apply inf_le_inf_left
    apply principal_mono.mpr
    rintro z ⟨hzU, hzp⟩
    rw [Pattern.realization_combine p q hd] at hzp
    refine ⟨mem_iInter₂.mpr fun x hx ↦ ?_, hzp.2⟩
    apply mem_okaySets (k := E.card) _ hzU
    exact hzp.1 β (by simp [p, Pattern.single]) x hx
  have hd := finiteIntersection_directed (F ⊓ 𝓟 (q.realization A)) V
  have hn : NeBot (⨅ E : Finset ι,
      (F ⊓ 𝓟 (q.realization A)) ⊓ 𝓟 (finiteIntersection V E)) :=
    iInf_neBot_of_directed' hd fun E ↦ by
      simpa only [inf_assoc, inf_comm, inf_left_comm] using hfinite E
  apply hn.mono
  refine le_inf (le_iInf fun E ↦ ?_) ?_
  · exact le_inf (((iInf_le _ E).trans inf_le_left).trans inf_le_left)
      ((iInf_le _ E).trans inf_le_right)
  · exact ((iInf_le _ ∅).trans inf_le_left).trans inf_le_right

end TopologyByExample.LinkedFilters

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.MathiasSigma
section _Consolidated_020

/-!
# The completely Ramsey sigma-algebra

Countable selective fusion closes the completely Ramsey sets under countable
unions, and closes the Ramsey-null ideal under countable unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- Countably many completely Ramsey partitions can be decided simultaneously
at sufficiently long finite extensions of a given stem. -/
theorem exists_simultaneous_decisions {U : Ultrafilter ℕ} (hU : IsSelective U)
    (s : Finset ℕ) (B : ℕ → Set (Set ℕ)) (hB : ∀ n, CompletelyRamsey U (B n))
    {A : Set ℕ} (hA : A ∈ U) :
    ∃ H ∈ U, H ⊆ A ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ H →
      ∀ n < cut t, cone (s ∪ t) H ⊆ B n ∨ cone (s ∪ t) H ⊆ (B n)ᶜ := by
  classical
  choose C hC hCA hCB using fun t : Finset ℕ ↦ fun n : ℕ ↦ hB n (s ∪ t) A hA
  let D (t : Finset ℕ) : Set ℕ := A ∩ ⋂ n ∈ Finset.range (cut t), C t n
  have hD (t : Finset ℕ) : D t ∈ U :=
    inter_mem hA ((Filter.biInter_finset_mem _).mpr fun n _ ↦ hC t n)
  obtain ⟨H, hH, hHD, hHtail⟩ := hU.fusion D hD
  refine ⟨H, hH, hHD.trans inter_subset_left, fun t ht n hn ↦ ?_⟩
  have htail : H ∩ Ici (cut (s ∪ t)) ⊆ C t n := by
    intro m hm
    have hd := hHtail t ht m hm.1 ((Finset.sup_mono Finset.subset_union_right).trans hm.2)
    exact mem_iInter₂.mp hd.2 n (Finset.mem_range.mpr hn)
  exact (hCB t n).imp ((cone_mono_tail _ htail).trans) ((cone_mono_tail _ htail).trans)

/-- The completely Ramsey sets are closed under countable unions. -/
theorem CompletelyRamsey.iUnion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : ℕ → Set (Set ℕ)}
    (hB : ∀ n, CompletelyRamsey U (B n)) : CompletelyRamsey U (⋃ n, B n) := by
  classical
  intro s A hA
  obtain ⟨H, hH, hHA, hdec⟩ := exists_simultaneous_decisions hU s B hB hA
  have hlocal (X : Set ℕ) (hX : X ∈ cone s H) (hXB : X ∈ ⋃ n, B n) :
      ∃ t : Finset ℕ, (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧ CanForce U (s ∪ t) (⋃ n, B n) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hXB
    obtain ⟨t, htX, hnt, htcone⟩ := exists_long_extension hX n
    have htH : (t : Set ℕ) ⊆ H := fun m hm ↦
      ((hX.2.2 (htX hm).1).resolve_left (htX hm).2).1
    have hpos : cone (s ∪ t) H ⊆ B n := (hdec t htH n hnt).resolve_right
      (fun hneg ↦ hneg htcone hn)
    exact ⟨t, htX, H, hH, hpos.trans (subset_iUnion B n)⟩
  rcases canForce_or_compl_of_local hU hfree s (⋃ n, B n) hH hlocal with h | h
  · obtain ⟨K, hK, hk⟩ := h
    exact ⟨K ∩ A, inter_mem hK hA, inter_subset_right,
      Or.inl ((cone_mono _ inter_subset_left).trans hk)⟩
  · obtain ⟨K, hK, hk⟩ := h
    exact ⟨K ∩ A, inter_mem hK hA, inter_subset_right,
      Or.inr ((cone_mono _ inter_subset_left).trans hk)⟩

/-- Subsets of Ramsey-null sets are Ramsey-null. -/
theorem RamseyNull.mono {U : Ultrafilter ℕ} {B C : Set (Set ℕ)} (hB : RamseyNull U B)
    (hCB : C ⊆ B) : RamseyNull U C := by
  intro s A hA
  obtain ⟨H, hH, hHA, hh⟩ := hB s A hA
  exact ⟨H, hH, hHA, hh.trans (compl_subset_compl.mpr hCB)⟩

/-- A Ramsey-null set cannot contain a cone with a free-ultrafilter tail. -/
theorem RamseyNull.not_canForce {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {B : Set (Set ℕ)} (hB : RamseyNull U B) (s : Finset ℕ) : ¬CanForce U s B := by
  rintro ⟨A, hA, hh⟩
  obtain ⟨H, hH, hHA, hneg⟩ := hB s A hA
  obtain ⟨X, hX⟩ := cone_nonempty hfree s hH
  exact hneg hX (hh (cone_mono _ hHA hX))

/-- Countable unions of Ramsey-null sets are Ramsey-null. -/
theorem RamseyNull.iUnion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : ℕ → Set (Set ℕ)}
    (hB : ∀ n, RamseyNull U (B n)) : RamseyNull U (⋃ n, B n) := by
  intro s A hA
  obtain ⟨H, hH, hHA, hdec⟩ := exists_simultaneous_decisions hU s B
    (fun n ↦ (hB n).completelyRamsey) hA
  refine ⟨H, hH, hHA, fun X hX hXB ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hXB
  obtain ⟨t, htX, hnt, htcone⟩ := exists_long_extension hX n
  have htH : (t : Set ℕ) ⊆ H := fun m hm ↦
    ((hX.2.2 (htX hm).1).resolve_left (htX hm).2).1
  rcases hdec t htH n hnt with hp | hm
  · exact (hB n).not_canForce hfree (s ∪ t) ⟨H, hH, hp⟩
  · exact hm htcone hn

/-- The empty set is Ramsey-null. -/
theorem ramseyNull_empty (U : Ultrafilter ℕ) : RamseyNull U ∅ :=
  fun _ A hA ↦ ⟨A, hA, subset_rfl, by simp⟩

/-- The sigma-algebra of completely Ramsey sets associated with a selective free ultrafilter. -/
@[instance_reducible] def measurableSpace (U : Ultrafilter ℕ) (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) : MeasurableSpace (Set ℕ) where
  MeasurableSet' := CompletelyRamsey U
  measurableSet_empty := (ramseyNull_empty U).completelyRamsey
  measurableSet_compl := fun _ h ↦ h.compl
  measurableSet_iUnion := fun _ h ↦ CompletelyRamsey.iUnion hU hfree h

/-- Ramsey-null sets are closed under unions over any countable index type. -/
theorem RamseyNull.iUnion_countable {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {ι : Type*} [Countable ι]
    {B : ι → Set (Set ℕ)} (hB : ∀ i, RamseyNull U (B i)) : RamseyNull U (⋃ i, B i) := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl h => simpa using ramseyNull_empty U
  | inr h =>
    let : Encodable ι := Encodable.ofCountable ι
    let f : ℕ → ι := fun n ↦ (Encodable.decode (α := ι) n).getD (Classical.choice h)
    have hf : Function.Surjective f := fun i ↦ ⟨Encodable.encode i, by simp [f]⟩
    have he : (⋃ i, B i) = ⋃ n, B (f n) := by
      ext X
      simp only [mem_iUnion]
      exact ⟨fun ⟨i, hi⟩ ↦ let ⟨n, hn⟩ := hf i; ⟨n, hn ▸ hi⟩,
        fun ⟨n, hn⟩ ↦ ⟨f n, hn⟩⟩
    rw [he]
    exact RamseyNull.iUnion hU hfree (fun n ↦ hB (f n))

/-- A completely Ramsey set is null if no positive colour can be forced at any stem. -/
theorem CompletelyRamsey.ramseyNull_of_not_canForce {U : Ultrafilter ℕ}
    {B : Set (Set ℕ)} (hB : CompletelyRamsey U B) (h : ∀ s, ¬CanForce U s B) :
    RamseyNull U B := by
  intro s A hA
  obtain ⟨H, hH, hHA, hp | hn⟩ := hB s A hA
  · exact (h s ⟨H, hH, hp⟩).elim
  · exact ⟨H, hH, hHA, hn⟩

/-- Removing a Ramsey-null subset from a completely Ramsey set preserves complete Ramseyness. -/
theorem CompletelyRamsey.of_sdiff_null {U : Ultrafilter ℕ} {B C : Set (Set ℕ)}
    (hB : CompletelyRamsey U B) (hCB : C ⊆ B) (hN : RamseyNull U (B \ C)) :
    CompletelyRamsey U C := by
  intro s A hA
  obtain ⟨H, hH, hHA, hh⟩ := hB s A hA
  obtain ⟨K, hK, hKH, hk⟩ := hN s H hH
  refine ⟨K, hK, hKH.trans hHA, ?_⟩
  rcases hh with hp | hn
  · left
    intro X hX
    by_contra hxc
    exact hk hX ⟨hp (cone_mono s hKH hX), hxc⟩
  · exact Or.inr ((cone_mono s hKH).trans (hn.trans (compl_subset_compl.mpr hCB)))

/-- The complement of a cone is prefix-open on the infinite subsets. -/
theorem prefixOpen_compl_cone (s : Finset ℕ) (A : Set ℕ) : PrefixOpen (cone s A)ᶜ := by
  classical
  intro X hX hXi k
  have hex : (∃ n ∈ s, n ∉ X) ∨ ∃ n ∈ X, n ∉ (s : Set ℕ) ∪ (A ∩ Ici (cut s)) := by
    by_contra! h
    exact hX ⟨hXi, h.1, h.2⟩
  rcases hex with ⟨n, hns, hnX⟩ | ⟨n, hnX, hnA⟩
  · have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
      intro n _
      exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
    obtain ⟨t, htX, hkt, htcone⟩ := exists_long_extension hbase (max k n)
    have hnt : n < cut t := (le_max_right _ _).trans_lt hkt
    refine ⟨t, by simpa using htcone, (le_max_left _ _).trans hkt.le, fun Y hY hy ↦ ?_⟩
    have hnY : n ∈ Y := hy.2.1 hns
    rcases hY.2.2 hnY with hntm | hntm
    · exact hnX (htX hntm).1
    · exact (not_le_of_gt hnt) hntm.2
  · have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
      intro n _
      exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
    obtain ⟨t, htX, hkt, htcone⟩ := exists_long_extension hbase (max k n)
    have htcone : X ∈ cone t univ := by simpa using htcone
    have hnt : n < cut t := (le_max_right _ _).trans_lt hkt
    have hntm : n ∈ t := (htcone.2.2 hnX).resolve_right (fun h ↦ (not_le_of_gt hnt) h.2)
    refine ⟨t, htcone, (le_max_left _ _).trans hkt.le, fun Y hY hy ↦ ?_⟩
    exact hnA (hy.2.2 (hY.2.1 hntm))

/-- Every individual cone is completely Ramsey for a selective free ultrafilter. -/
theorem completelyRamsey_cone {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (A : Set ℕ) :
    CompletelyRamsey U (cone s A) := by
  simpa only [compl_compl] using ((prefixOpen_compl_cone s A).completelyRamsey hU hfree).compl

end TopologyByExample.Mathias

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.MetricSigmaBasis
section _Consolidated_021

/-!
# Sigma-locally finite bases from small open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set TopologicalSpace Topology Metric
namespace TopologyByExample

/-- Locally finite open covers of arbitrarily small diameter form a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_small_covers {X : Type*} [PseudoMetricSpace X]
    (B : ℕ → Set (Set X)) (ho : ∀ n v, v ∈ B n → IsOpen v)
    (hc : ∀ n, ⋃₀ B n = univ)
    (hf : ∀ n, LocallyFinite (fun v : B n ↦ (v : Set X)))
    (hs : ∀ ε > (0 : ℝ), ∃ n, ∀ v ∈ B n, ∀ x ∈ v, ∀ y ∈ v, dist x y < ε) :
    SigmaLocallyFiniteBase X := by
  refine ⟨⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, hf⟩⟩
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.1 hv
    exact ho n v hn
  · intro x u hxu hu
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hu x hxu
    obtain ⟨n, hn⟩ := hs ε hε
    have hx : x ∈ ⋃₀ B n := by rw [hc]; trivial
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
    refine ⟨v, mem_iUnion.2 ⟨n, hv⟩, hxv, fun y hyv ↦ hball ?_⟩
    exact hn v hv y hyv x hxv

/-- Every pseudometric space has a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_pseudoMetricSpace {X : Type*} [PseudoMetricSpace X] :
    SigmaLocallyFiniteBase X := by
  have hc (n : ℕ) : ∃ B : Set (Set X), (∀ v ∈ B, IsOpen v) ∧ ⋃₀ B = univ ∧
      LocallyFinite (fun v : B ↦ (v : Set X)) ∧
      ∀ v ∈ B, ∃ x : X, v ⊆ ball x (1 / ((n : ℝ) + 1)) := by
    obtain ⟨B, hBo, hB, hBf, hBU⟩ := paracompactSpace_iff_sets.1
      (inferInstance : ParacompactSpace X) (range fun x : X ↦ ball x (1 / ((n : ℝ) + 1)))
      (by rintro _ ⟨x, rfl⟩; exact isOpen_ball) (by
        apply eq_univ_of_forall
        intro x
        exact mem_sUnion.mpr ⟨_, mem_range_self x, mem_ball_self (by positivity)⟩)
    refine ⟨B, hBo, hB, hBf, ?_⟩
    intro v hv
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hBU v hv
    exact ⟨x, hx⟩
  choose B hBo hB hBf hBU using hc
  apply sigmaLocallyFiniteBase_of_small_covers B hBo hB hBf
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, ?_⟩
  intro v hv x hx y hy
  obtain ⟨z, hz⟩ := hBU n v hv
  have hxz := mem_ball.mp (hz hx)
  have hyz := mem_ball.mp (hz hy)
  have ht := dist_triangle x z y
  rw [dist_comm z y] at ht
  linarith

/-- Every metrizable space has a sigma-locally finite basis. -/
theorem sigmaLocallyFiniteBase_of_metrizableSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] : SigmaLocallyFiniteBase X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact sigmaLocallyFiniteBase_of_pseudoMetricSpace

end TopologyByExample

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.MysiorMetacompact
section _Consolidated_022

/-!
# Metacompactness of Mysior's space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Mysior

/-- Mysior's space is metacompact. -/
theorem metacompactSpace : MetacompactSpace Mysior := by
  classical
  let K : Mysior → Set Mysior
    | infty => univ
    | mk x y => if y = 0 then wedge x else {mk x y}
  have hK (z : Mysior) : IsOpen (K z) ∧ z ∈ K z := by
    cases z with
    | infty => exact ⟨isOpen_univ, mem_univ _⟩
    | mk x y =>
      by_cases hy : y = 0
      · subst y
        simpa only [K, ite_true] using ⟨isOpen_wedge x, mk_mem_wedge_self x⟩
      · simp only [K, hy, ite_false]
        exact ⟨isOpen_singleton_mk hy, rfl⟩
  have hindex (p : Mysior) : {z : Mysior | p ∈ K z}.Finite := by
    cases p with
    | infty =>
      apply (finite_singleton infty).subset
      intro z hz
      change infty ∈ K z at hz
      cases z with
      | infty => exact rfl
      | mk x y =>
        by_cases hy : y = 0
        · exact (infty_notMem_wedge x (by simpa only [K, hy, ite_true] using hz)).elim
        · have h : infty = mk x y := by simpa only [K, hy, ite_false, mem_singleton_iff] using hz
          cases h
    | mk a b =>
      apply (Set.toFinite ({infty, mk a 0, mk (a - b) 0, mk a b} : Set Mysior)).subset
      intro z hz
      change mk a b ∈ K z at hz
      cases z with
      | infty => simp
      | mk x y =>
        by_cases hy : y = 0
        · subst y
          have hw : mk a b ∈ wedge x := by simpa only [K, ite_true] using hz
          rcases (mk_mem_wedge.mp hw).2 with h | h
          · simp [h]
          · have hx : x = a - b := by linarith
            simp [hx]
        · have he : mk a b = mk x y := by
            simpa only [K, hy, ite_false, mem_singleton_iff] using hz
          rw [← he]
          simp
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (z : Mysior) : ∃ u ∈ U, z ∈ u := mem_sUnion.mp (hU ▸ mem_univ z)
  choose u hu hzu using hex
  let v (z : Mysior) := u z ∩ K z
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (hUo _ (hu z)).inter (hK z).1
  · apply eq_univ_of_forall
    intro z
    exact mem_sUnion.mpr ⟨v z, mem_range_self z, hzu z, (hK z).2⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hindex x).image v).subset
    rintro _ ⟨⟨_, z, rfl⟩, hx, rfl⟩
    exact ⟨z, hx.2, rfl⟩
  · rintro _ ⟨z, rfl⟩
    exact ⟨u z, hu z, inter_subset_left⟩

end TopologyByExample.Mysior

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.OnePointCompactlyGenerated
section _Consolidated_023

/-!
# Compact generation and ω-boundedness at the point at infinity

Compact generation ensures that the one-point compactification of a KC space is KC.
For an ω-bounded space, every countable subset of the old space stays away from
infinity. This both preserves sequential discreteness and obstructs countable
tightness if the old space is noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact generation allows one to test closedness on the compact subsets of the old space. -/
theorem kcSpace_onePoint_of_compactlyGeneratedSpace [CompactlyGeneratedSpace X] [KCSpace X] :
    KCSpace (OnePoint X) where
  isClosed_of_isCompact K hK := by
    by_cases h : ∞ ∈ K
    · apply (isClosed_iff_of_mem h).mpr
      apply CompactlyGeneratedSpace.isClosed
      intro C hC
      have hc : IsClosed (((↑) : X → OnePoint X) '' C) :=
        isClosed_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hC, hC⟩
      have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage'
        (hK.inter_right hc) (inter_subset_right.trans (image_subset_range _ _))
      rw [preimage_inter, preimage_image_eq _ coe_injective] at ht
      exact KCSpace.isClosed_of_isCompact _ ht
    · have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage' hK
        (show K ⊆ range ((↑) : X → OnePoint X) from fun z hz ↦ by
          induction z using OnePoint.rec with
          | infty => exact (h hz).elim
          | coe x => exact mem_range_self x)
      exact (isClosed_iff_of_notMem h).mpr ⟨KCSpace.isClosed_of_isCompact _ ht, ht⟩

variable (hb : ∀ s : Set X, s.Countable → IsCompact (closure s))

include hb in
/-- A countable subset of an ω-bounded space cannot accumulate at infinity. -/
theorem infty_notMem_closure_of_omegaBounded {s : Set (OnePoint X)}
    (hs : s.Countable) (h : ∞ ∉ s) : ∞ ∉ closure s := by
  let C : Set X := ((↑) : X → OnePoint X) ⁻¹' s
  have hc : IsClosed (((↑) : X → OnePoint X) '' closure C) :=
    isClosed_image_coe.mpr ⟨isClosed_closure, hb C (hs.preimage coe_injective)⟩
  refine fun hx ↦ infty_notMem_image_coe (closure_minimal ?_ hc hx)
  intro z hz
  induction z using OnePoint.rec with
  | infty => exact (h hz).elim
  | coe x => exact mem_image_of_mem _ (subset_closure (show x ∈ C from hz))

include hb in
/-- The one-point compactification of a noncompact ω-bounded space fails countable
tightness at infinity. -/
theorem not_countablyTightSpace_onePoint_of_omegaBounded (hn : ¬CompactSpace X) :
    ¬CountablyTightSpace (OnePoint X) := by
  have : NoncompactSpace X := not_compactSpace_iff.mp hn
  intro ht
  obtain ⟨s, hs, hc, hcl⟩ := ht.out _ _ (denseRange_coe (∞ : OnePoint X))
  exact infty_notMem_closure_of_omegaBounded hb hc (fun hi ↦ infty_notMem_range_coe (hs hi)) hcl

/-- Sequential discreteness persists at infinity if each sequence in the old space
visits a closed compact subset infinitely often. -/
theorem sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact
    [SequentiallyDiscreteSpace X]
    (h : ∀ v : ℕ → X, ∃ K : Set X, IsClosed K ∧ IsCompact K ∧ ∃ᶠ n in atTop, v n ∈ K) :
    SequentiallyDiscreteSpace (OnePoint X) where
  eventually_eq_of_tendsto u z hu := by
    induction z using OnePoint.rec with
    | infty =>
      by_contra hn
      obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
      choose v hv using fun n ↦ show u (φ n) ∈ range ((↑) : X → OnePoint X) from
        not_not.mp (fun ha ↦ hne n (notMem_range_coe_iff.mp ha))
      obtain ⟨K, hcl, hc, hf⟩ := h v
      have ho := isOpen_compl_image_coe.mpr ⟨hcl, hc⟩
      obtain ⟨n, hnv, hnot⟩ := (hf.and_eventually
        ((hu.comp hφ.tendsto_atTop).eventually (ho.eventually_mem infty_notMem_image_coe))).exists
      exact hnot ⟨v n, hnv, hv n⟩
    | coe x =>
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (hu.eventually (isOpen_range_coe.eventually_mem (mem_range_self x)))
      choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
      have ht : Tendsto v atTop (𝓝 x) :=
        isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr
          ((hu.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm)
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht)
      refine eventually_atTop.mpr ⟨M + N, fun n hn ↦ ?_⟩
      have he := hv (n - N)
      rw [hM _ (by omega), Nat.sub_add_cancel (by omega)] at he
      exact he.symm

include hb in
/-- One-point compactification preserves sequential discreteness for ω-bounded spaces. -/
theorem sequentiallyDiscreteSpace_onePoint_of_omegaBounded [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (OnePoint X) :=
  sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact fun v ↦
    ⟨closure (range v), isClosed_closure, hb _ (countable_range v),
      (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n)).frequently⟩

end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.OpenFamilyMetacompact
section _Consolidated_024

/-!
# Refining open families on their union

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open family whose union is metacompact has a point-finite open refinement
with the same union. -/
theorem exists_pointFinite_refinement_of_metacompact_union
    {X : Type*} [TopologicalSpace X] (U : Set (Set X))
    (hUo : ∀ u ∈ U, IsOpen u) [MetacompactSpace (⋃₀ U)] :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = ⋃₀ U ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  classical
  let O := ⋃₀ U
  let e : O → X := Subtype.val
  have hO : IsOpen O := isOpen_sUnion hUo
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp x.property
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  refine ⟨image e '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · ext x
    constructor
    · rintro ⟨_, ⟨v, hv, rfl⟩, y, hy, rfl⟩
      exact y.property
    · intro hx
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (((hVf ⟨x, hx⟩).image Subtype.val).image (image e)).subset
      rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, ⟨y, hyv, hyx⟩, rfl⟩
      have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
      exact ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply finite_empty.subset
      rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, ⟨y, _, hyx⟩, rfl⟩
      exact (hx (hyx ▸ y.property)).elim
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.MetricOpenExtensionMetacompact
section _Consolidated_025

/-!
# Metacompactness after making a subset open

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- Outside a newly opened subset the neighbourhood filter is unchanged. -/
theorem nhds_inf_generateFrom_singleton_of_notMem
    {X : Type*} (t : TopologicalSpace X) (D : Set X) {x : X} (hx : x ∉ D) :
    @nhds X (t ⊓ generateFrom {D}) x = @nhds X t x := by
  rw [nhds_inf, nhds_generateFrom]
  simp [hx]

/-- Inclusion of the newly opened subset is continuous from its original topology. -/
theorem continuous_subtypeVal_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] (D : Set X) :
    Continuous[inferInstance, t ⊓ generateFrom {D}] (Subtype.val : D → X) := by
  rw [continuous_inf_rng]
  refine ⟨continuous_subtypeVal, continuous_generateFrom_iff.mpr ?_⟩
  intro s hs
  have heq : s = D := hs
  subst s
  have he : (Subtype.val : D → X) ⁻¹' D = univ := by ext x; simp
  rw [he]
  exact isOpen_univ

/-- Inclusion of the newly opened subset is an open map. -/
theorem isOpenMap_subtypeVal_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] (D : Set X) :
    @IsOpenMap D X inferInstance (t ⊓ generateFrom {D}) Subtype.val := by
  intro s hs
  obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hs
  rw [image_preimage_eq_inter_range, Subtype.range_coe_subtype]
  exact @IsOpen.inter X (t ⊓ generateFrom {D}) _ _
    (TopologicalSpace.le_def.mp inf_le_left v hv)
    (TopologicalSpace.le_def.mp inf_le_right D (isOpen_generateFrom_of_mem rfl))

/-- Declaring a subset open preserves metacompactness when every original subspace
is metacompact. -/
theorem metacompactSpace_inf_generateFrom_singleton_of_hereditary
    {X : Type*} [t : TopologicalSpace X] (h : ∀ S : Set X, MetacompactSpace S) (D : Set X) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  classical
  refine @MetacompactSpace.mk X (t ⊓ generateFrom {D}) ?_
  intro U hUo hU
  let A := interior '' U
  have hAo : ∀ a ∈ A, IsOpen a := by
    rintro _ ⟨u, hu, rfl⟩
    exact isOpen_interior
  let : MetacompactSpace (⋃₀ A) := h _
  let : MetacompactSpace D := h _
  obtain ⟨B, hBo, hB, hBf, hBA⟩ :=
    exists_pointFinite_refinement_of_metacompact_union A hAo
  let e : D → X := Subtype.val
  obtain ⟨C, hCo, hC, hCf, hCU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact @IsOpen.preimage D X _ (t ⊓ generateFrom {D}) e
        (continuous_subtypeVal_inf_generateFrom_singleton D) u (hUo u hu)) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩)
  refine ⟨B ∪ (image e '' C), ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · exact TopologicalSpace.le_def.mp inf_le_left v (hBo v hv)
    · exact isOpenMap_subtypeVal_inf_generateFrom_singleton D c (hCo c hc)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨c, hc, hxc⟩ := mem_sUnion.mp (hC ▸ mem_univ (⟨x, hx⟩ : D))
      exact mem_sUnion.mpr ⟨e '' c, Or.inr ⟨c, hc, rfl⟩, ⟨⟨x, hx⟩, hxc, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
      have hn : u ∈ @nhds X t x := by
        rw [← nhds_inf_generateFrom_singleton_of_notMem t D hx]
        exact @IsOpen.mem_nhds X (t ⊓ generateFrom {D}) x u (hUo u hu) hxu
      have hxA : x ∈ ⋃₀ A := mem_sUnion.mpr
        ⟨interior u, ⟨u, hu, rfl⟩, mem_interior_iff_mem_nhds.mpr hn⟩
      obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp (hB ▸ hxA)
      exact mem_sUnion.mpr ⟨b, Or.inl hb, hxb⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ D
    · apply (((hBf x).image Subtype.val).union
        (((hCf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact Or.inl ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, hyc, hyx⟩ := hxv
        have hy : y = (⟨x, hx⟩ : D) := Subtype.ext hyx
        exact Or.inr ⟨c, ⟨⟨c, hc⟩, by simpa [hy] using hyc, rfl⟩, rfl⟩
    · apply ((hBf x).image Subtype.val).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, _, hyx⟩ := hxv
        exact (hx (hyx ▸ y.property)).elim
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hBA v hv
      exact ⟨u, hu, hvu.trans interior_subset⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hcu⟩ := hCU c hc
      exact ⟨u, hu, image_subset_iff.mpr hcu⟩

/-- Declaring one subset of a metrizable space open preserves metacompactness. -/
theorem metacompactSpace_inf_generateFrom_singleton
    {X : Type*} [t : TopologicalSpace X] [MetrizableSpace X] (D : Set X) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_inf_generateFrom_singleton_of_hereditary
  intro S
  let : ParacompactSpace S := paracompactSpace_of_pseudoMetrizableSpace
  infer_instance

/-- Declaring one subset of a regular hereditarily Lindelöf space open preserves
metacompactness. -/
theorem metacompactSpace_inf_generateFrom_singleton_of_regular_hereditarilyLindelof
    {X : Type*} [t : TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X]
    (D : Set X) : @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_inf_generateFrom_singleton_of_hereditary
  intro S
  let : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
  infer_instance

namespace IndiscreteExtension

/-- Each indiscrete extension of the real line is metacompact. -/
theorem metacompactSpace (D : Set ℝ) : MetacompactSpace (IndiscreteExtension D) := by
  let : TopologicalSpace (IndiscreteExtension D) := induced toReal inferInstance
  let : MetrizableSpace (IndiscreteExtension D) :=
    (IsEmbedding.mk ⟨rfl⟩ toReal.injective).metrizableSpace
  exact metacompactSpace_inf_generateFrom_singleton (toReal ⁻¹' D)

end IndiscreteExtension

namespace IndiscreteRationalExtension

/-- The indiscrete rational extension is metacompact. -/
theorem metacompactSpace : MetacompactSpace IndiscreteRationalExtension :=
  IndiscreteExtension.metacompactSpace _

end IndiscreteRationalExtension

namespace IndiscreteIrrationalExtension

/-- The indiscrete irrational extension is metacompact. -/
theorem metacompactSpace : MetacompactSpace IndiscreteIrrationalExtension :=
  IndiscreteExtension.metacompactSpace _

end IndiscreteIrrationalExtension
namespace StrongParallelLine

/-- The strong parallel line is metacompact. -/
theorem metacompactSpace : MetacompactSpace StrongParallelLine :=
  @metacompactSpace_inf_generateFrom_singleton_of_regular_hereditarilyLindelof
    DoubleArrow _ inferInstance inferInstance DoubleArrow.upperArrow

end StrongParallelLine
end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.OpenLongRayMetacompact
section _Consolidated_026

/-!
# The open long ray is not metacompact

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.OpenLongRay

/-- A closed tail obstructs metacompactness of the open long ray. -/
theorem not_metacompactSpace : ¬ MetacompactSpace OpenLongRay := by
  intro h
  let := h
  let a : OpenLongRay := Classical.choice inferInstance
  let : MetacompactSpace (Ici a) :=
    isClosed_Ici.isClosedEmbedding_subtypeVal.metacompactSpace
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.mp (isCountablyCompact_Ici a)
  exact not_compactSpace_of_noMaxOrder (X := Ici a)
    compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.OpenLongRay

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.OpenPartCompactMetacompact
section _Consolidated_027

/-!
# Metacompactness from an open part and compact remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open metacompact part with compact complement makes
its ambient space metacompact. -/
theorem metacompactSpace_of_open_of_compact_compl
    {X : Type*} [TopologicalSpace X] {O : Set X} (hO : IsOpen O)
    [MetacompactSpace O] (hK : IsCompact Oᶜ) : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCf, hKC⟩ := hK.elim_finite_subcover_image (c := id) hUo
    (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ Oᶜ))
  have hc : Oᶜ ⊆ ⋃₀ C := by simpa only [id, ← sUnion_eq_biUnion] using hKC
  let e : O → X := Subtype.val
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  let W : Set (Set X) := C ∪ (image e '' V)
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact hUo w (hCU hw)
    · exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, Or.inr ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
    · obtain ⟨c, hcC, hxc⟩ := mem_sUnion.mp (hc hx)
      exact mem_sUnion.mpr ⟨c, Or.inl hcC, hxc⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (hCf.union (((hVf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact Or.inl hw
      · obtain ⟨y, hyv, hyx⟩ := hxw
        have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
        exact Or.inr ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply hCf.subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact hw
      · obtain ⟨y, _, rfl⟩ := hxw
        exact (hx y.property).elim
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact ⟨w, hCU hw, subset_rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.OpenPartMetacompact
section _Consolidated_028

/-!
# Countable metacompactness from an open part and countably compact remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open countably metacompact part with countably compact complement makes
its ambient space countably metacompact. -/
theorem countablyMetacompactSpace_of_open_of_countablyCompact_compl
    {X : Type*} [TopologicalSpace X] {O : Set X} (hO : IsOpen O)
    [CountablyMetacompactSpace O] (hK : IsCountablyCompact Oᶜ) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCf, hKC⟩ := hK.elim_finite_subcover_image hUc (U := id) hUo
    (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ Oᶜ))
  have hc : Oᶜ ⊆ ⋃₀ C := by simpa only [id, ← sUnion_eq_biUnion] using hKC
  let e : O → X := Subtype.val
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage e '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  let W : Set (Set X) := C ∪ (image e '' V)
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact hUo w (hCU hw)
    · exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, Or.inr ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
    · obtain ⟨c, hcC, hxc⟩ := mem_sUnion.mp (hc hx)
      exact mem_sUnion.mpr ⟨c, Or.inl hcC, hxc⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (hCf.union (((hVf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact Or.inl hw
      · obtain ⟨y, hyv, hyx⟩ := hxw
        have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
        exact Or.inr ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply hCf.subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact hw
      · obtain ⟨y, _, rfl⟩ := hxw
        exact (hx y.property).elim
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact ⟨w, hCU hw, subset_rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.OpenRefinementMetacompact
section _Consolidated_029

/-!
# Metacompactness after refining the topology on an open part

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- A refinement confined to an open metacompact part preserves metacompactness
if every subspace of the original topology is metacompact. -/
theorem metacompactSpace_of_refinement_on_open_part
    {X : Type*} [t : TopologicalSpace X] (h : ∀ S : Set X, MetacompactSpace S)
    (t' : TopologicalSpace X) (hle : t' ≤ t) (D : Set X) (hDo : IsOpen[t'] D)
    (hDm : @MetacompactSpace D (induced Subtype.val t'))
    (hnhds : ∀ x ∉ D, @nhds X t' x = @nhds X t x) : @MetacompactSpace X t' := by
  classical
  let : TopologicalSpace X := t
  refine @MetacompactSpace.mk X t' ?_
  intro U hUo hU
  let A := interior '' U
  have hAo : ∀ a ∈ A, IsOpen a := by
    rintro _ ⟨u, hu, rfl⟩
    exact isOpen_interior
  let : MetacompactSpace (⋃₀ A) := h _
  obtain ⟨B, hBo, hB, hBf, hBA⟩ :=
    exists_pointFinite_refinement_of_metacompact_union A hAo
  let : TopologicalSpace D := TopologicalSpace.induced Subtype.val t'
  let : MetacompactSpace D := hDm
  let e : D → X := Subtype.val
  obtain ⟨C, hCo, hC, hCf, hCU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact @IsOpen.preimage D X _ t' e
        (@continuous_subtypeVal X t' (fun x ↦ x ∈ D)) u (hUo u hu)) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩)
  refine ⟨B ∪ (image e '' C), ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · exact TopologicalSpace.le_def.mp hle v (hBo v hv)
    · let : TopologicalSpace X := t'
      exact hDo.isOpenEmbedding_subtypeVal.isOpenMap c (hCo c hc)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨c, hc, hxc⟩ := mem_sUnion.mp (hC ▸ mem_univ (⟨x, hx⟩ : D))
      exact mem_sUnion.mpr ⟨e '' c, Or.inr ⟨c, hc, rfl⟩, ⟨⟨x, hx⟩, hxc, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
      have hn : u ∈ @nhds X t x := by
        rw [← hnhds x hx]
        exact @IsOpen.mem_nhds X t' x u (hUo u hu) hxu
      have hxA : x ∈ ⋃₀ A := mem_sUnion.mpr
        ⟨interior u, ⟨u, hu, rfl⟩, mem_interior_iff_mem_nhds.mpr hn⟩
      obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp (hB ▸ hxA)
      exact mem_sUnion.mpr ⟨b, Or.inl hb, hxb⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ D
    · apply (((hBf x).image Subtype.val).union
        (((hCf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact Or.inl ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, hyc, hyx⟩ := hxv
        have hy : y = (⟨x, hx⟩ : D) := Subtype.ext hyx
        exact Or.inr ⟨c, ⟨⟨c, hc⟩, by simpa [hy] using hyc, rfl⟩, rfl⟩
    · apply ((hBf x).image Subtype.val).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, _, hyx⟩ := hxv
        exact (hx (hyx ▸ y.property)).elim
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hBA v hv
      exact ⟨u, hu, hvu.trans interior_subset⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hcu⟩ := hCU c hc
      exact ⟨u, hu, image_subset_iff.mpr hcu⟩

end TopologyByExample

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.DenseOpenRefinement
section _Consolidated_030

/-!
# Adjoining a dense open set preserves clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
variable {X : Type*} [t : TopologicalSpace X] {D U : Set X}

/-- A neighbourhood in the refined topology contains the trace on the dense set of
an original open neighbourhood. -/
theorem exists_open_trace_of_open_refinement
    (hU : @IsOpen X (t ⊓ generateFrom {D}) U) {x : X} (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ D ⊆ U := by
  have hn : U ∈ @nhds X (t ⊓ generateFrom {D}) x :=
    @IsOpen.mem_nhds X (t ⊓ generateFrom {D}) x U hU hx
  have hle : 𝓝 x ⊓ 𝓟 D ≤ @nhds X (t ⊓ generateFrom {D}) x := by
    rw [nhds_inf, nhds_generateFrom]
    by_cases hxD : x ∈ D <;> simp [hxD, Filter.mem_inf_principal]
  have hh := Filter.mem_inf_principal.mp (hle hn)
  obtain ⟨V, hVsub, hVo, hxV⟩ := mem_nhds_iff.mp hh
  exact ⟨V, hVo, hxV, fun z hz => hVsub hz.1 hz.2⟩

/-- Outside the adjoined open set, neighbourhoods are unchanged. -/
theorem nhds_open_refinement_of_notMem {x : X} (hx : x ∉ D) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x := by
  rw [nhds_inf, nhds_generateFrom]
  simp [hx]

/-- Inside the adjoined open set, neighbourhoods are restricted to that set. -/
theorem nhds_open_refinement_of_mem {x : X} (hx : x ∈ D) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x ⊓ 𝓟 D := by
  rw [nhds_inf, nhds_generateFrom]
  simp only [mem_ofPred_eq, mem_singleton_iff, and_comm (a := x ∈ _), iInf_and, iInf_iInf_eq_left]
  exact congrArg _ (iInf_pos hx)

/-- The refinement does not change neighbourhoods where the set was already a neighbourhood. -/
theorem nhds_open_refinement_of_mem_nhds {x : X} (hx : D ∈ 𝓝 x) :
    @nhds X (t ⊓ generateFrom {D}) x = 𝓝 x := by
  rw [nhds_open_refinement_of_mem (mem_of_mem_nhds hx)]
  exact inf_eq_left.mpr (Filter.le_principal_iff.mpr hx)

/-- The added set is open in the refinement. -/
theorem isOpen_open_refinement : @IsOpen X (t ⊓ generateFrom {D}) D :=
  TopologicalSpace.le_def.mp inf_le_right D (isOpen_generateFrom_of_mem rfl)

/-- The refined closure of the dense trace of an original open set contains that open set. -/
theorem subset_closure_trace_open_refinement (hD : Dense D) {V : Set X} (hV : IsOpen V) :
    V ⊆ @closure X (t ⊓ generateFrom {D}) (V ∩ D) := by
  have hmeet := hD.inter_open_nonempty
  intro x hx
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  apply mem_closure_iff.mpr
  intro U hU hxU
  obtain ⟨W, hWo, hxW, hWU⟩ := exists_open_trace_of_open_refinement (t := t) hU hxU
  obtain ⟨z, ⟨hzW, hzV⟩, hzD⟩ := hmeet (W ∩ V)
    (@IsOpen.inter X t W V hWo hV) ⟨x, hxW, hx⟩
  exact ⟨z, hWU ⟨hzW, hzD⟩, hzV, hzD⟩

/-- Making a dense subset open creates no new clopen sets. -/
theorem isOpen_of_isClopen_dense_refinement (hD : Dense D)
    (hU : @IsClopen X (t ⊓ generateFrom {D}) U) : IsOpen U := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨V, hVo, hxV, hVU⟩ := exists_open_trace_of_open_refinement hU.2 hx
  refine ⟨V, ?_, hVo, hxV⟩
  intro y hy
  by_contra hyU
  obtain ⟨W, hWo, hyW, hWU⟩ :=
    exists_open_trace_of_open_refinement
      (@IsClosed.isOpen_compl X (t ⊓ generateFrom {D}) U hU.1) hyU
  obtain ⟨z, ⟨hzV, hzW⟩, hzD⟩ := hD.inter_open_nonempty (V ∩ W)
    (hVo.inter hWo) ⟨y, hy, hyW⟩
  exact hWU ⟨hzW, hzD⟩ (hVU ⟨hzV, hzD⟩)

/-- The clopen subsets are unchanged when a dense set is declared open. -/
theorem isClopen_dense_refinement_iff (hD : Dense D) :
    @IsClopen X (t ⊓ generateFrom {D}) U ↔ IsClopen U := by
  constructor
  · intro hU
    exact ⟨isOpen_compl_iff.mp (isOpen_of_isClopen_dense_refinement hD
      (@IsClopen.compl X (t ⊓ generateFrom {D}) U hU)),
      isOpen_of_isClopen_dense_refinement hD hU⟩
  · intro hU
    have ho : @IsOpen X (t ⊓ generateFrom {D}) U :=
      TopologicalSpace.le_def.mp inf_le_left U hU.isOpen
    have hc : @IsOpen X (t ⊓ generateFrom {D}) Uᶜ :=
      TopologicalSpace.le_def.mp inf_le_left Uᶜ hU.isClosed.isOpen_compl
    let : TopologicalSpace X := t ⊓ generateFrom {D}
    exact ⟨⟨hc⟩, ho⟩

/-- Every regular open set of the dense-open refinement was already open. -/
theorem isOpen_of_isRegularOpen_dense_refinement (hD : Dense D)
    (hU : @IsRegularOpen X (t ⊓ generateFrom {D}) U) : IsOpen U := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨V, hVo, hxV, hVU⟩ := exists_open_trace_of_open_refinement
    (@IsRegularOpen.isOpen X (t ⊓ generateFrom {D}) U hU) hx
  refine ⟨V, ?_, hVo, hxV⟩
  have hVc : V ⊆ @closure X (t ⊓ generateFrom {D}) U :=
    (subset_closure_trace_open_refinement hD hVo).trans
      (@closure_mono X (t ⊓ generateFrom {D}) _ _ hVU)
  rw [← hU]
  exact @interior_maximal X (t ⊓ generateFrom {D}) _ _ hVc
    (TopologicalSpace.le_def.mp inf_le_left V hVo)

/-- A dense-open refinement is not semiregular at an old boundary point of its added set. -/
theorem not_semiregularSpace_open_refinement (hD : Dense D) {p : X}
    (hpD : p ∈ D) (hp : p ∈ closure Dᶜ) :
    ¬ @SemiregularSpace X (t ⊓ generateFrom {D}) := by
  have hpmeet := mem_closure_iff.mp hp
  intro hsem
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  obtain ⟨U, hU, hpU, hUD⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp hsem).exists_subset_of_mem_open hpD
      (isOpen_open_refinement (t := t))
  obtain ⟨x, hxU, hxD⟩ := hpmeet U
    (isOpen_of_isRegularOpen_dense_refinement (t := t) hD hU) hpU
  exact hxD (hUD hxU)

/-- Declaring a dense subset open preserves connectedness. -/
theorem preconnectedSpace_dense_refinement [PreconnectedSpace X] (hD : Dense D) :
    @PreconnectedSpace X (t ⊓ generateFrom {D}) := by
  apply (@preconnectedSpace_iff_clopen X (t ⊓ generateFrom {D})).mpr
  intro U hU
  exact (preconnectedSpace_iff_clopen.mp inferInstance) U
    ((isClopen_dense_refinement_iff hD).mp hU)

/-- Declaring a dense set open destroys regularity at each of its old boundary points. -/
theorem not_regularSpace_open_refinement (hD : Dense D) {p : X}
    (hpD : p ∈ D) (hp : p ∈ closure Dᶜ) :
    ¬ @RegularSpace X (t ⊓ generateFrom {D}) := by
  have hpmeet := mem_closure_iff.mp hp
  intro hreg
  let : TopologicalSpace X := t ⊓ generateFrom {D}
  let : RegularSpace X := hreg
  have hDo : IsOpen D := isOpen_open_refinement (t := t)
  obtain ⟨F, hpF, hFc, hFD⟩ := exists_mem_nhds_isClosed_subset (hDo.mem_nhds hpD)
  obtain ⟨U, hUF, hUo, hpU⟩ := mem_nhds_iff.mp hpF
  obtain ⟨V, hVo, hpV, hVU⟩ := exists_open_trace_of_open_refinement (t := t) hUo hpU
  have hVF : V ⊆ F :=
    (subset_closure_trace_open_refinement (t := t) hD hVo).trans
      (closure_minimal (hVU.trans hUF) hFc)
  obtain ⟨x, hxV, hxD⟩ := hpmeet V hVo hpV
  exact hxD (hFD (hVF hxV))

/-- The induced topology on the newly open set is unchanged. -/
theorem induced_open_refinement_self :
    induced (Subtype.val : D → X) (t ⊓ generateFrom {D}) =
      induced (Subtype.val : D → X) t := by
  rw [induced_inf]
  apply inf_eq_left.mpr
  apply le_induced_generateFrom
  rintro S (rfl : S = D)
  simp

/-- A dense set remains dense when it is declared open. -/
theorem dense_open_refinement (hD : Dense D) : @Dense X (t ⊓ generateFrom {D}) D := by
  intro x
  simpa only [univ_inter] using
    subset_closure_trace_open_refinement hD isOpen_univ (mem_univ x)

/-- Declaring a dense Baire subspace open preserves the Baire property. -/
theorem baireSpace_dense_refinement (hD : Dense D) [BaireSpace D] :
    @BaireSpace X (t ⊓ generateFrom {D}) := by
  have hB : @BaireSpace D (induced (Subtype.val : D → X) (t ⊓ generateFrom {D})) := by
    rw [induced_open_refinement_self]
    infer_instance
  exact @baireSpace_of_dense X (t ⊓ generateFrom {D}) D (dense_open_refinement hD) hB

/-- Making a set open preserves metacompactness when all original subspaces are metacompact. -/
theorem metacompactSpace_open_refinement (h : ∀ S : Set X, MetacompactSpace S) :
    @MetacompactSpace X (t ⊓ generateFrom {D}) := by
  apply metacompactSpace_of_refinement_on_open_part h _ inf_le_left D
    isOpen_open_refinement
  · rw [induced_open_refinement_self]
    exact h D
  · exact fun x hx => nhds_open_refinement_of_notMem hx

end TopologyByExample

end

end _Consolidated_030

-- Source: TopologyByExample.Theorems.MichaelProductMetacompact
section _Consolidated_031

/-!
# Metacompactness of the Michael line times the Baire space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample.MichaelLineTimesIrrationals

/-- The Michael line times the Baire space is metacompact. -/
theorem metacompactSpace : MetacompactSpace (MichaelLine × (ℕ → ℕ)) := by
  let I : Set MichaelLine := {x | Irrational (MichaelLine.toReal x)}
  have hIo : IsOpen I := MichaelLine.isOpen_of_forall_irrational fun _ hx ↦ hx
  let : DiscreteTopology I := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have he : ({x} : Set I) = Subtype.val ⁻¹' ({(x : MichaelLine)} : Set MichaelLine) := by
      ext y
      simp [Subtype.ext_iff]
    rw [he]
    exact (MichaelLine.isOpen_singleton x.property).preimage continuous_subtypeVal
  let D : Set (MichaelLine × (ℕ → ℕ)) := I ×ˢ univ
  have hDo : IsOpen D := hIo.prod isOpen_univ
  have hDm : MetacompactSpace D := by
    let : ParacompactSpace (I × (univ : Set (ℕ → ℕ))) :=
      paracompactSpace_of_pseudoMetrizableSpace
    exact (TopologyByExample.Homeomorph.metacompactSpace_iff (Homeomorph.Set.prod I univ)).mpr
      inferInstance
  let f : (MichaelLine × (ℕ → ℕ)) ≃ (ℝ × (ℕ → ℕ)) :=
    MichaelLine.toReal.prodCongr (Equiv.refl _)
  have hf : Continuous f := MichaelLine.continuous_toReal.prodMap continuous_id
  let t' : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := inferInstance
  let t : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := induced f inferInstance
  have hsource : ∀ S : Set (MichaelLine × (ℕ → ℕ)),
      @MetacompactSpace S (induced Subtype.val t) := by
    let : TopologicalSpace (MichaelLine × (ℕ → ℕ)) := t
    let : MetrizableSpace (MichaelLine × (ℕ → ℕ)) :=
      (IsEmbedding.mk ⟨rfl⟩ f.injective).metrizableSpace
    intro S
    let : ParacompactSpace S := paracompactSpace_of_pseudoMetrizableSpace
    infer_instance
  apply @metacompactSpace_of_refinement_on_open_part _ t hsource t'
    (continuous_iff_le_induced.mp hf) D hDo hDm
  intro x hx
  have hxI : ¬ Irrational (MichaelLine.toReal x.1) := fun h ↦ hx ⟨h, mem_univ _⟩
  change @nhds (MichaelLine × (ℕ → ℕ)) t' x =
    @nhds _ (induced f inferInstance) x
  rw [nhds_induced]
  rw [nhds_prod_eq, MichaelLine.nhds_of_not_irrational hxI, nhds_prod_eq]
  simpa [f, Filter.comap_id] using
    (Filter.comap_prodMap_prod MichaelLine.toReal id
      (𝓝 (MichaelLine.toReal x.1)) (𝓝 x.2)).symm

end TopologyByExample.MichaelLineTimesIrrationals

end

end _Consolidated_031

-- Source: TopologyByExample.Theorems.OrderRefinement
section _Consolidated_032

/-!
# Refining a topology by principal initial sets

A reflexive transitive relation gives a refinement whose local bases are the
old local bases intersected with the principal initial set of the point.
Closed relations preserve regularity and zero-dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrderRefinement

universe u
variable {X : Type u} [t : TopologicalSpace X] (R : X → X → Prop)

/-- The principal initial set of a point for a reflexive relation. -/
def initial (x : X) : Set X := {y | R y x}

/-- The topology obtained by adjoining all principal initial sets. -/
@[instance_reducible] def topology : TopologicalSpace X := t ⊓ generateFrom (range (initial R))

/-- The refinement is finer than the original topology. -/
theorem topology_le : topology R ≤ t := inf_le_left

/-- Every original open set remains open. -/
theorem isOpen_of_isOpen {U : Set X} (hU : IsOpen U) :
    @IsOpen X (topology R) U :=
  TopologicalSpace.le_def.mp (topology_le R) U hU

/-- Every original closed set remains closed. -/
theorem isClosed_of_isClosed {U : Set X} (hU : IsClosed U) :
    @IsClosed X (topology R) U := by
  exact (@isOpen_compl_iff X U (topology R)).mp
    (isOpen_of_isOpen R hU.isOpen_compl)

/-- Principal initial sets are open in the refined topology. -/
theorem isOpen_initial (x : X) : @IsOpen X (topology R) (initial R x) :=
  TopologicalSpace.le_def.mp inf_le_right _
    (isOpen_generateFrom_of_mem (mem_range_self x))

/-- For a preorder, the refined neighbourhood filter is the trace on the initial set. -/
theorem nhds_eq (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @nhds X (topology R) x = 𝓝 x ⊓ 𝓟 (initial R x) := by
  rw [topology, nhds_inf, nhds_generateFrom]
  congr 1
  apply le_antisymm
  · exact iInf₂_le _ ⟨hrefl x, mem_range_self x⟩
  · refine le_iInf₂ fun U hU => ?_
    obtain ⟨y, rfl⟩ := hU.2
    exact principal_mono.mpr fun z hz => htrans hz hU.1

/-- Every refined neighbourhood contains the initial trace of an old neighbourhood. -/
theorem exists_nhds_trace (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {U : Set X} (hU : U ∈ @nhds X (topology R) x) :
    ∃ V ∈ 𝓝 x, V ∩ initial R x ⊆ U := by
  rw [nhds_eq R hrefl htrans, mem_inf_principal] at hU
  exact ⟨_, hU, fun _ hz => hz.1 hz.2⟩

/-- Intersecting an original local base with the initial set gives a refined local base. -/
theorem isLocalBase_image (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z)
    {x : X} {B : Set (Set X)} (hB : CardinalFunctions.IsLocalBase x B) :
    @CardinalFunctions.IsLocalBase X (topology R) x
      ((fun U => U ∩ initial R x) '' B) := by
  refine @CardinalFunctions.IsLocalBase.mk X (topology R) x _ ?_ ?_
  · rintro U ⟨V, hV, rfl⟩
    rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter (hB.mem_nhds V hV) (mem_principal_self _) Subset.rfl
  · intro U hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨W, hW, hWV⟩ := hB.cofinal V hV
    exact ⟨W ∩ initial R x, mem_image_of_mem _ hW,
      (inter_subset_inter_left _ hWV).trans hVU⟩

/-- Adjoining the initial sets of a preorder does not increase any local character. -/
theorem localCharacter_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) (x : X) :
    @CardinalFunctions.localCharacter X (topology R) x ≤
      CardinalFunctions.localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := CardinalFunctions.exists_localBase_cardinal_eq x
  exact ((@CardinalFunctions.IsLocalBase.localCharacter_le X (topology R) x _
    (isLocalBase_image R hrefl htrans hB)).trans mk_image_le).trans_eq hcard

/-- Adjoining the initial sets of a preorder does not increase the character of the space. -/
theorem character_le (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @CardinalFunctions.character X (topology R) ≤ CardinalFunctions.character X := by
  apply ciSup_le'
  intro x
  exact (localCharacter_le R hrefl htrans x).trans
    (CardinalFunctions.localCharacter_le_character x)

/-- Refining a Hausdorff topology preserves the Hausdorff property. -/
theorem t2Space [T2Space X] : @T2Space X (topology R) :=
  t2Space_antitone (topology_le R) inferInstance

variable (hclosed : IsClosed {p : X × X | R p.1 p.2})
include hclosed

/-- A closed relation has closed principal initial sets in the original topology. -/
theorem isClosed_initial (x : X) : IsClosed (initial R x) :=
  hclosed.preimage (continuous_id.prodMk continuous_const)

/-- For a closed relation every adjoined initial set is clopen. -/
theorem isClopen_initial (x : X) : @IsClopen X (topology R) (initial R x) :=
  ⟨isClosed_of_isClosed R (isClosed_initial R hclosed x), isOpen_initial R x⟩

/-- The refined closure of an initial trace lies in the old closure intersected with that trace. -/
theorem closure_inter_subset (U : Set X) (x : X) :
    @closure X (topology R) (U ∩ initial R x) ⊆ closure U ∩ initial R x := by
  apply @closure_minimal X (topology R)
  · exact inter_subset_inter_left _ subset_closure
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R isClosed_closure) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves regularity. -/
theorem regularSpace [RegularSpace X] (hrefl : ∀ x, R x x)
    (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @RegularSpace X (topology R) := by
  apply @RegularSpace.of_exists_mem_nhds_isClosed_subset X (topology R)
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
  obtain ⟨K, hK, hKc, hKV⟩ := exists_mem_nhds_isClosed_subset hV
  refine ⟨K ∩ initial R x, ?_, ?_, (inter_subset_inter_left _ hKV).trans hVU⟩
  · rw [nhds_eq R hrefl htrans]
    exact mem_inf_of_inter hK (mem_principal_self _) Subset.rfl
  · exact @IsClosed.inter X _ _ (topology R)
      (isClosed_of_isClosed R hKc) (isClopen_initial R hclosed x).1

/-- Refinement by a closed preorder preserves zero-dimensionality. -/
theorem zeroDimensionalSpace [ZeroDimensionalSpace X]
    (hrefl : ∀ x, R x x) (htrans : ∀ ⦃x y z⦄, R x y → R y z → R x z) :
    @ZeroDimensionalSpace X (topology R) := by
  rw [@zeroDimensionalSpace_iff_nhds_hasBasis_isClopen X (topology R)]
  intro x
  constructor
  intro U
  constructor
  · intro hU
    obtain ⟨V, hV, hVU⟩ := exists_nhds_trace R hrefl htrans hU
    obtain ⟨K, ⟨hK, hxK⟩, hKV⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp hV
    refine ⟨K ∩ initial R x, ⟨?_, ⟨hxK, hrefl x⟩⟩,
      (inter_subset_inter_left _ hKV).trans hVU⟩
    exact @IsClopen.inter X (topology R) _ _
      ⟨isClosed_of_isClosed R hK.isClosed, isOpen_of_isOpen R hK.isOpen⟩
      (isClopen_initial R hclosed x)
  · rintro ⟨V, ⟨hV, hxV⟩, hVU⟩
    exact mem_of_superset (@IsOpen.mem_nhds X (topology R) x V hV.2 hxV) hVU

end TopologyByExample.OrderRefinement

end

end _Consolidated_032

-- Source: TopologyByExample.Theorems.OrderSeqCompact
section _Consolidated_033

/-!
# Countably compact linearly ordered spaces are sequentially compact

Every sequence in a linear order has a monotone subsequence (the infinitary Erdős–Szekeres
theorem, `exists_increasing_or_nonincreasing_subseq`). In the order topology a monotone sequence
converges to each of its cluster points, so in a countably compact linearly ordered space every
sequence has a convergent subsequence. No separation axiom is assumed.

## Main statements

* `Monotone.tendsto_of_mapClusterPt`, `Antitone.tendsto_of_mapClusterPt`: in the order topology
  a monotone sequence converges to any cluster point of it.
* `TopologyByExample.seqCompactSpace_of_exists_linearOrder`: a countably compact space whose
  topology is the order topology of some linear order is sequentially compact.

## Tags

linearly ordered topological space, countably compact, sequentially compact, monotone subsequence

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

section Order

variable {α : Type*} [TopologicalSpace α] [LinearOrder α] [OrderTopology α] {v : ℕ → α} {x : α}

/-- In the order topology a monotone sequence converges to any cluster point of it: the cluster
point bounds the sequence above, and every point below it is eventually passed. -/
theorem Monotone.tendsto_of_mapClusterPt (hv : Monotone v) (hx : MapClusterPt x atTop v) :
    Tendsto v atTop (𝓝 x) := by
  have hle : ∀ n, v n ≤ x := fun n ↦ by
    by_contra! h
    obtain ⟨m, hm, hnm⟩ :=
      ((hx.frequently (Iio_mem_nhds h)).and_eventually (eventually_ge_atTop n)).exists
    exact (hv hnm).not_gt hm
  refine tendsto_order.2 ⟨fun a ha ↦ ?_, fun b hb ↦ .of_forall fun n ↦ (hle n).trans_lt hb⟩
  obtain ⟨m, hm⟩ := (hx.frequently (Ioi_mem_nhds ha)).exists
  exact eventually_atTop.2 ⟨m, fun k hk ↦ hm.trans_le (hv hk)⟩

/-- In the order topology an antitone sequence converges to any cluster point of it: the cluster
point bounds the sequence below, and every point above it is eventually passed. -/
theorem Antitone.tendsto_of_mapClusterPt (hv : Antitone v) (hx : MapClusterPt x atTop v) :
    Tendsto v atTop (𝓝 x) := by
  have hle : ∀ n, x ≤ v n := fun n ↦ by
    by_contra! h
    obtain ⟨m, hm, hnm⟩ :=
      ((hx.frequently (Ioi_mem_nhds h)).and_eventually (eventually_ge_atTop n)).exists
    exact (hv hnm).not_gt hm
  refine tendsto_order.2 ⟨fun a ha ↦ .of_forall fun n ↦ ha.trans_le (hle n), fun b hb ↦ ?_⟩
  obtain ⟨m, hm⟩ := (hx.frequently (Iio_mem_nhds hb)).exists
  exact eventually_atTop.2 ⟨m, fun k hk ↦ (hv hk).trans_lt hm⟩

end Order

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably compact linearly orderable space is sequentially compact: a sequence has a
monotone subsequence, which has a cluster point by countable compactness, and converges to it. -/
theorem seqCompactSpace_of_exists_linearOrder [CountablyCompactSpace X]
    (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) : SeqCompactSpace X := by
  obtain ⟨o, ho⟩ := h
  have : OrderTopology X := ho
  have hcc : IsCountablyCompact (univ : Set X) := isCountablyCompact_univ_iff.2 ‹_›
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· ≤ ·) u
  · have hmono : Monotone (u ∘ g) :=
      monotone_nat_of_le_succ fun n ↦ hg n (n + 1) n.lt_succ_self
    obtain ⟨x, -, hx⟩ := hcc.seq_clusterPt (u ∘ g) (.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, mem_univ _, g, g.strictMono, hmono.tendsto_of_mapClusterPt hx⟩
  · have hanti : Antitone (u ∘ g) :=
      antitone_nat_of_succ_le fun n ↦ (not_le.1 (hg n (n + 1) n.lt_succ_self)).le
    obtain ⟨x, -, hx⟩ := hcc.seq_clusterPt (u ∘ g) (.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, mem_univ _, g, g.strictMono, hanti.tendsto_of_mapClusterPt hx⟩

end TopologyByExample

end

end _Consolidated_033

-- Source: TopologyByExample.Theorems.OrderedCovering
section _Consolidated_034

/-!
# Covering and local connectedness in complete ccc orders

Countable cofinal and coinitial sets give a countable covering by compact
closed intervals. Completeness and order density make open intervals connected,
so they also give connected local bases. These facts apply to complete dense
Suslin lines without adding any topological profile to their existence hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [NoMinOrder X] [NoMaxOrder X]

/-- Compact intervals and the ccc give sigma compactness in a dense endpoint-free order. -/
theorem sigmaCompactSpace_of_ccc_order [CompactIccSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SigmaCompactSpace X := by
  obtain ⟨R, hRc, hR⟩ := exists_countable_cofinal_of_ccc hccc
  obtain ⟨L, hLc, hL⟩ := exists_countable_cofinal_of_ccc (X := Xᵒᵈ) hccc
  let : Countable R := hRc.to_subtype
  let : Countable L := hLc.to_subtype
  let K (p : L × R) : Set X := Icc p.1.val p.2.val
  have hc : IsSigmaCompact (⋃ p, K p) :=
    isSigmaCompact_iUnion_of_isCompact K (fun _ ↦ isCompact_Icc)
  have he : (⋃ p, K p) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨l, hl, hlx⟩ := hL x
    obtain ⟨r, hr, hxr⟩ := hR x
    exact mem_iUnion.mpr ⟨(⟨l, hl⟩, ⟨r, hr⟩), hlx, hxr⟩
  exact isSigmaCompact_univ_iff.mp (he ▸ hc)

/-- Dense complete linear orders have connected open neighbourhood bases. -/
theorem locallyConnectedSpace_of_complete_dense_order (Y : Type*)
    [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y] [TopologicalSpace Y]
    [OrderTopology Y] [NoMinOrder Y] [NoMaxOrder Y] : LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨a, b, ⟨hax, hxb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  exact ⟨Ioo a b, Ioo_mem_nhds hax hxb,
    isPreconnected_Ioo, hsub⟩

end TopologyByExample

end

end _Consolidated_034

-- Source: TopologyByExample.Theorems.OrdinalOpenRefinement
section _Consolidated_035

/-!
# Open refinements controlled by countably many ordinal ranks

In a P-space, countable common refinements remain open. If every bad local
piece strictly lowers one of countably many monotone ordinal ranks, refinement
through an uncountable regular well-order eventually reaches a good cell at
every point. Selecting the first good cell gives an open partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OrdinalOpenRefinement

universe u
variable {X : Type u} [TopologicalSpace X]

/-- An open partition represented by the cell containing each point. -/
structure OpenPartition (X : Type u) [TopologicalSpace X] where
  /-- The selected cell. -/
  cell : X → Set X
  /-- Cells are open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Each point belongs to its own cell. -/
  mem : ∀ x, x ∈ cell x
  /-- Selected cells are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)

/-- The distinct cells of an open partition form a locally finite family. -/
theorem OpenPartition.locallyFinite_cells (p : OpenPartition X) :
    LocallyFinite (fun U : range p.cell ↦ U.val) := by
  intro x
  refine ⟨p.cell x, (p.isOpen x).mem_nhds (p.mem x), ?_⟩
  apply (finite_singleton (⟨p.cell x, mem_range_self x⟩ : range p.cell)).subset
  intro U hU
  apply mem_singleton_iff.2
  apply Subtype.ext
  obtain ⟨y, hy⟩ := U.property
  rcases p.eq_or_disjoint x y with he | hd
  · exact hy ▸ he.symm
  · have hn : (p.cell y ∩ p.cell x).Nonempty := hy ▸ hU
    obtain ⟨z, hzy, hzx⟩ := hn
    exact False.elim (Set.disjoint_left.1 hd hzx hzy)

/-- The distinct cells cover the whole space. -/
theorem OpenPartition.iUnion_cells (p : OpenPartition X) :
    (⋃ U : range p.cell, U.val) = univ := by
  rw [iUnion_eq_univ_iff]
  intro x
  exact ⟨⟨p.cell x, mem_range_self x⟩, p.mem x⟩

/-- A local partition of an open set whose bad cells lower an ordinal rank. -/
structure LocalRefinement (Good : Set X → Prop) (rank : Set X → ℕ → Ordinal.{u})
    (U : Set X) where
  /-- The selected smaller cell. -/
  cell : U → Set X
  /-- Each smaller cell is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Each selecting point belongs to its cell. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Each smaller cell lies in the given open set. -/
  subset : ∀ x, cell x ⊆ U
  /-- Selected cells partition the open set. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)
  /-- Bad cells have strictly smaller rank in at least one coordinate. -/
  progress : ∀ x, ¬Good (cell x) → ∃ k, rank (cell x) k < rank U k

/-- The local data sufficient for the transfinite refinement argument. -/
structure Data (X : Type u) [TopologicalSpace X] where
  /-- The desired property of the final cells. -/
  Good : Set X → Prop
  /-- Countably many ordinal ranks. -/
  rank : Set X → ℕ → Ordinal.{u}
  /-- Inclusion cannot increase a rank. -/
  rank_mono : ∀ {U V}, U ⊆ V → ∀ k, rank U k ≤ rank V k
  /-- Every open set has a local refinement with strict progress on bad pieces. -/
  refine : ∀ U, IsOpen U → LocalRefinement Good rank U

variable [PSpace X]

/-- The common refinement of countably many open partitions. -/
def common {κ : Type*} [Countable κ] (p : κ → OpenPartition X) : OpenPartition X where
  cell x := ⋂ i, (p i).cell x
  isOpen x := PSpace.isOpen_iInter _ (fun i ↦ (p i).isOpen x)
  mem x := mem_iInter.2 (fun i ↦ (p i).mem x)
  eq_or_disjoint x y := by
    classical
    by_cases h : ∀ i, (p i).cell x = (p i).cell y
    · exact Or.inl (iInter_congr h)
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rcases (p i).eq_or_disjoint x y with he | hd
      · exact False.elim (hi he)
      · exact Or.inr (hd.mono (iInter_subset _ i) (iInter_subset _ i))

/-- A common cell lies in every constituent cell. -/
theorem common_subset {κ : Type*} [Countable κ] (p : κ → OpenPartition X) (x : X) (i : κ) :
    (common p).cell x ⊆ (p i).cell x := iInter_subset _ i

variable (D : Data X)

/-- Refine the cell containing a point by its chosen local partition. -/
def refinedCell (p : OpenPartition X) (x : X) : Set X :=
  (D.refine (p.cell x) (p.isOpen x)).cell ⟨x, p.mem x⟩

/-- Local refinement preserves the open-partition structure. -/
def refine (p : OpenPartition X) : OpenPartition X where
  cell := refinedCell D p
  isOpen x := (D.refine (p.cell x) (p.isOpen x)).isOpen _
  mem x := (D.refine (p.cell x) (p.isOpen x)).mem _
  eq_or_disjoint x y := by
    rcases p.eq_or_disjoint x y with he | hd
    · have same {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U = V)
          (a : U) (b : V) :
          (D.refine U hU).cell a = (D.refine V hV).cell b ∨
            Disjoint ((D.refine U hU).cell a) ((D.refine V hV).cell b) := by
        subst V
        exact (D.refine U hU).eq_or_disjoint a b
      exact same (p.isOpen x) (p.isOpen y) he ⟨x, p.mem x⟩ ⟨y, p.mem y⟩
    · exact Or.inr (hd.mono ((D.refine (p.cell x) (p.isOpen x)).subset _)
        ((D.refine (p.cell y) (p.isOpen y)).subset _))

omit [PSpace X] in
/-- Every refined cell lies in its original cell. -/
theorem refine_subset (p : OpenPartition X) (x : X) :
    (refine D p).cell x ⊆ p.cell x :=
  (D.refine (p.cell x) (p.isOpen x)).subset _

omit [PSpace X] in
/-- A bad refined cell strictly lowers one rank. -/
theorem refine_progress (p : OpenPartition X) (x : X)
    (hbad : ¬D.Good ((refine D p).cell x)) :
    ∃ k, D.rank ((refine D p).cell x) k < D.rank (p.cell x) k :=
  (D.refine (p.cell x) (p.isOpen x)).progress _ hbad

variable {α : Type*} [LinearOrder α] [WellFoundedLT α]
    [∀ a : α, Countable (Iio a)]

/-- Intersect all earlier cells and refine, throughout the given well-order. -/
def sequence : α → OpenPartition X :=
  wellFounded_lt.fix fun a prev ↦ refine D
    (common (fun b : Iio a ↦ prev b.val b.property))

/-- The recursion equation for the partitions. -/
theorem sequence_eq (a : α) :
    sequence D a = refine D (common (fun b : Iio a ↦ sequence D b.val)) := by
  rw [sequence, WellFounded.fix_eq]

/-- A later cell is contained in each earlier cell selected by the same point. -/
theorem sequence_subset {a b : α} (hba : b < a) (x : X) :
    (sequence D a).cell x ⊆ (sequence D b).cell x := by
  rw [sequence_eq D a]
  exact (refine_subset D (common (fun c : Iio a ↦ sequence D c.val)) x).trans
    (common_subset (fun c : Iio a ↦ sequence D c.val) x ⟨b, hba⟩)

/-- A bad later cell has strictly smaller rank than an earlier cell in one coordinate. -/
theorem sequence_progress {a b : α} (hba : b < a) (x : X)
    (hbad : ¬D.Good ((sequence D a).cell x)) :
    ∃ k, D.rank ((sequence D a).cell x) k < D.rank ((sequence D b).cell x) k := by
  rw [sequence_eq D a] at hbad ⊢
  obtain ⟨k, hk⟩ := refine_progress D (common (fun c : Iio a ↦ sequence D c.val)) x hbad
  exact ⟨k, hk.trans_le (D.rank_mono
    (common_subset (fun c : Iio a ↦ sequence D c.val) x ⟨b, hba⟩) k)⟩

variable [Nonempty α] [NoMaxOrder α]
variable (hα : ∀ a : ℕ → α, ∃ b, ∀ n, a n < b)

include hα in
/-- Countably many rank minima force an eventually good cell at each point. -/
theorem exists_good_cell (x : X) : ∃ a : α, D.Good ((sequence D a).cell x) := by
  classical
  let rank : α → ℕ → Ordinal.{u} := fun a k ↦ D.rank ((sequence D a).cell x) k
  have minima (k : ℕ) : ∃ a : α, ∀ b, rank a k ≤ rank b k := by
    obtain ⟨v, ⟨a, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      (range (fun a ↦ rank a k)) (range_nonempty _)
    exact ⟨a, fun b ↦ le_of_not_gt (hmin _ (mem_range_self b))⟩
  choose a ha using minima
  obtain ⟨b, hb⟩ := hα a
  obtain ⟨c, hbc⟩ := exists_gt b
  refine ⟨c, ?_⟩
  by_contra hbad
  obtain ⟨k, hk⟩ := sequence_progress D hbc x hbad
  have hba : rank b k ≤ rank (a k) k := D.rank_mono (sequence_subset D (hb k) x) k
  exact hk.not_ge (hba.trans (ha k c))

omit [Nonempty α] [NoMaxOrder α] in
/-- Later cells are nested in or disjoint from earlier cells. -/
theorem sequence_subset_or_disjoint {a b : α} (hab : a ≤ b) (x y : X) :
    (sequence D b).cell y ⊆ (sequence D a).cell x ∨
      Disjoint ((sequence D a).cell x) ((sequence D b).cell y) := by
  have hsub : (sequence D b).cell y ⊆ (sequence D a).cell y := by
    rcases lt_or_eq_of_le hab with hlt | rfl
    · exact sequence_subset D hlt y
    · exact subset_rfl
  rcases (sequence D a).eq_or_disjoint x y with he | hd
  · exact Or.inl (he.symm ▸ hsub)
  · exact Or.inr (hd.mono_right hsub)

/-- The first stage at which the selected cell is good. -/
def firstStage (x : X) : α :=
  wellFounded_lt.min {a : α | D.Good ((sequence D a).cell x)} (exists_good_cell D hα x)

/-- The first selected good stage is indeed good. -/
theorem firstStage_good (x : X) : D.Good ((sequence D (firstStage D hα x)).cell x) :=
  wellFounded_lt.min_mem {a : α | D.Good ((sequence D a).cell x)}
    (exists_good_cell D hα x)

/-- A first good stage is no later than any other good stage. -/
theorem firstStage_le {x : X} {a : α} (ha : D.Good ((sequence D a).cell x)) :
    firstStage D hα x ≤ a := WellFoundedLT.min_le ha

/-- First good cells are equal or disjoint. -/
theorem firstCell_eq_or_disjoint (x y : X) :
    (sequence D (firstStage D hα x)).cell x = (sequence D (firstStage D hα y)).cell y ∨
      Disjoint ((sequence D (firstStage D hα x)).cell x)
        ((sequence D (firstStage D hα y)).cell y) := by
  wlog hab : firstStage D hα x ≤ firstStage D hα y generalizing x y
  · rcases this y x (le_of_not_ge hab) with he | hd
    · exact Or.inl he.symm
    · exact Or.inr hd.symm
  rcases sequence_subset_or_disjoint D hab x y with hsub | hd
  · have hy : y ∈ (sequence D (firstStage D hα x)).cell x :=
      hsub ((sequence D (firstStage D hα y)).mem y)
    have he : (sequence D (firstStage D hα x)).cell x =
        (sequence D (firstStage D hα x)).cell y := by
      rcases (sequence D (firstStage D hα x)).eq_or_disjoint x y with he | hd
      · exact he
      · exact False.elim (Set.disjoint_left.1 hd hy ((sequence D _).mem y))
    have hgood : D.Good ((sequence D (firstStage D hα x)).cell y) :=
      he ▸ firstStage_good D hα x
    have hstage := hab.antisymm (firstStage_le D hα hgood)
    exact Or.inl (by simpa only [← hstage] using he)
  · exact Or.inr hd

/-- The first good cells form a disjoint open refinement of the entire space. -/
def goodPartition : OpenPartition X where
  cell x := (sequence D (firstStage D hα x)).cell x
  isOpen x := (sequence D _).isOpen x
  mem x := (sequence D _).mem x
  eq_or_disjoint := firstCell_eq_or_disjoint D hα

/-- Every cell of the final partition has the requested property. -/
theorem goodPartition_good (x : X) : D.Good ((goodPartition D hα).cell x) :=
  firstStage_good D hα x

end TopologyByExample.OrdinalOpenRefinement

end

end _Consolidated_035

-- Source: TopologyByExample.Theorems.PSpaceFiniteCompacta
section _Consolidated_036

/-!
# Compact subsets of P-spaces without injective convergent sequences

In a P-space with no injective convergent sequence every compact set is finite; no separation
axiom is needed. Given distinct points `a i` of a compact set, the sets
`U n = ⋂ i ≥ n, (closure {a i})ᶜ` are open and increase with `n`. A point lying in the closure of
infinitely many `{a i}` would be a limit of those `a i`, so the `U n` cover the space, and
compactness puts the whole compact set inside one `U n`, which misses `a n`.

## Main results

* `TopologyByExample.PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space with no injective convergent sequence, every compact subset is finite. -/
theorem PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence [PSpace X]
    (hseq : ¬HasNontrivialConvergentSequence X) {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding K hinf
  let a : ℕ → X := fun i ↦ (e i : X)
  have ha : Function.Injective a := fun i j h ↦ e.injective (Subtype.ext h)
  let U : ℕ → Set X := fun n ↦ ⋂ i : {i : ℕ // n ≤ i}, (closure {a i})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hUm : Monotone U := fun m n hmn ↦
    iInter_mono' fun i ↦ ⟨⟨i, hmn.trans i.property⟩, le_rfl⟩
  have hcover : K ⊆ ⋃ n, U n := by
    intro x _
    by_contra hx
    simp only [mem_iUnion, not_exists, U, mem_iInter, mem_compl_iff, not_forall,
      not_not] at hx
    have hI : {i : ℕ | x ∈ closure {a i}}.Infinite :=
      Set.infinite_of_forall_exists_gt fun n ↦ by
        obtain ⟨⟨i, hi⟩, hx⟩ := hx (n + 1)
        exact ⟨i, hx, hi⟩
    let f := hI.natEmbedding
    refine hseq ⟨fun n ↦ a (f n), x, fun i j h ↦ f.injective (Subtype.ext (ha h)), ?_⟩
    refine tendsto_nhds.2 fun V hV hxV ↦ Eventually.of_forall fun n ↦ ?_
    exact specializes_iff_mem_closure.2 (f n).property |>.mem_open hV hxV
  obtain ⟨n, hn⟩ := hK.elim_directed_cover U hUo hcover hUm.directed_le
  exact mem_iInter.1 (hn (e n).property) ⟨n, le_rfl⟩ (subset_closure rfl)

end TopologyByExample

end

end _Consolidated_036

-- Source: TopologyByExample.Theorems.PSpaceParacompact
section _Consolidated_037

/-!
# Locally relatively compact P-spaces are paracompact

No separation axiom is assumed. In a locally relatively compact space every nonempty closed set
contains a minimal nonempty closed set, and in a P-space a compact set contains only finitely many
of them: countably many would form a closed, hence compact, set partitioned into relatively open
pieces. Call two minimal closed sets inseparable when they have no disjoint open neighbourhoods.
For each minimal closed set `Z` take an open set `W Z` meeting `Z`, inside a member of the cover
and inside an open set with compact closure, and disjoint from a neighbourhood of every minimal
closed set in that closure which is separable from `Z`. Every point lies in `W Z` for a minimal
closed set `Z` in its closure. If `W Z` meets `W Z₀`, a minimal closed set in the closure of a
common point is inseparable from both, which leaves finitely many `Z` for each `Z₀`: the family
`W` is a locally finite open refinement.

This settles TBE-OP-9755 negatively.

The declarations are in the namespace `TopologyByExample.PSpaceParacompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PSpaceParacompact

variable {X : Type*} [TopologicalSpace X]

/-- A minimal nonempty closed set. -/
def IsMinClosed (Z : Set X) : Prop :=
  IsClosed Z ∧ Z.Nonempty ∧ ∀ Z', IsClosed Z' → Z'.Nonempty → Z' ⊆ Z → Z' = Z

/-- Two sets are inseparable when no open sets meeting them are disjoint. -/
def Insep (Z Z' : Set X) : Prop :=
  ∀ A B, IsOpen A → IsOpen B → (A ∩ Z).Nonempty → (B ∩ Z').Nonempty → (A ∩ B).Nonempty

/-- An open set meeting a minimal closed set contains it. -/
theorem IsMinClosed.subset_of_isOpen {Z U : Set X} (hZ : IsMinClosed Z) (hU : IsOpen U)
    (h : (U ∩ Z).Nonempty) : Z ⊆ U := by
  by_contra hsub
  have hne : (Z ∩ Uᶜ).Nonempty := by
    obtain ⟨y, hyZ, hyU⟩ := not_subset.mp hsub
    exact ⟨y, hyZ, hyU⟩
  have := hZ.right.right _ (hZ.left.inter hU.isClosed_compl) hne inter_subset_left
  obtain ⟨y, hyU, hyZ⟩ := h
  rw [← this] at hyZ
  exact hyZ.right hyU

/-- Distinct minimal closed sets are disjoint. -/
theorem IsMinClosed.eq_of_nonempty {Z Z' : Set X} (hZ : IsMinClosed Z) (hZ' : IsMinClosed Z')
    (h : (Z ∩ Z').Nonempty) : Z = Z' := by
  have h₁ := hZ.right.right _ (hZ.left.inter hZ'.left) h inter_subset_left
  have h₂ := hZ'.right.right _ (hZ.left.inter hZ'.left) h inter_subset_right
  rw [← h₁, h₂]

/-- An open set meeting a set in the closure of a point contains the point. -/
theorem mem_of_subset_closure {Z U : Set X} {w : X} (hZ : Z ⊆ closure {w}) (hU : IsOpen U)
    (h : (U ∩ Z).Nonempty) : w ∈ U := by
  obtain ⟨y, hyU, hyZ⟩ := h
  obtain ⟨v, hvU, hv⟩ := _root_.mem_closure_iff.mp (hZ hyZ) U hU hyU
  rw [mem_singleton_iff.mp hv] at hvU
  exact hvU

/-- Inseparability is symmetric. -/
theorem Insep.symm {Z Z' : Set X} (h : Insep Z Z') : Insep Z' Z :=
  fun A B hA hB hAZ hBZ ↦ by
    rw [inter_comm]
    exact h B A hB hA hBZ hAZ

/-- A set inseparable from a set meeting an open set `V` lies in the closure of `V`. -/
theorem Insep.subset_closure {Z Z' V : Set X} (h : Insep Z Z') (hV : IsOpen V)
    (hVZ : (V ∩ Z').Nonempty) : Z ⊆ closure V := by
  intro y hy
  rw [_root_.mem_closure_iff]
  intro o ho hyo
  exact h o V ho hV ⟨y, hyo, hy⟩ hVZ

/-- In a locally relatively compact space, every nonempty closed set contains a minimal nonempty
closed set. -/
theorem exists_isMinClosed [LocallyRelativelyCompactSpace X] {F : Set X} (hF : IsClosed F)
    (hne : F.Nonempty) : ∃ Z ⊆ F, IsMinClosed Z := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hU, hxU, hUc⟩ :=
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X) x
  set K := closure ({x} : Set X)
  have hKc : IsCompact K :=
    hUc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr hxU))
  have hKF : K ⊆ F := closure_minimal (singleton_subset_iff.mpr hx) hF
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKc
  obtain ⟨V, -, hVne, hVc, hVmin⟩ :=
    (isClosed_univ (X := K)).exists_minimal_nonempty_closed_subset
      ⟨⟨x, subset_closure rfl⟩, mem_univ _⟩
  have hemb := (isClosed_closure : IsClosed K).isClosedEmbedding_subtypeVal
  refine ⟨Subtype.val '' V, fun y ⟨v, _, hv⟩ ↦ hv ▸ hKF v.property,
    hemb.isClosedMap V hVc, hVne.image _, fun Z' hZ' hne' hsub ↦ ?_⟩
  have hZ'K : Z' ⊆ K := fun y hy ↦ by
    obtain ⟨v, _, rfl⟩ := hsub hy
    exact v.property
  have hpre : Subtype.val ⁻¹' Z' = V := by
    refine hVmin _ (fun v hv ↦ ?_) ?_ (hZ'.preimage continuous_subtypeVal)
    · obtain ⟨v', hv', hvv'⟩ := hsub hv
      rw [← Subtype.ext hvv']
      exact hv'
    · obtain ⟨y, hy⟩ := hne'
      exact ⟨⟨y, hZ'K hy⟩, hy⟩
  rw [← hpre, image_preimage_eq_inter_range, Subtype.range_coe]
  exact (inter_eq_left.mpr hZ'K).symm

/-- In a P-space, a compact set contains only finitely many minimal nonempty closed sets. -/
theorem finite_isMinClosed [PSpace X] {K : Set X} (hK : IsCompact K) :
    {Z : Set X | IsMinClosed Z ∧ Z ⊆ K}.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  let Z : ℕ → Set X := fun i ↦ (e i).val
  have hZ : ∀ i, IsMinClosed (Z i) := fun i ↦ (e i).property.left
  have hdisj : ∀ i j, i ≠ j → ∀ y ∈ Z i, y ∉ Z j := fun i j hij y hyi hyj ↦
    hij (e.injective (Subtype.ext ((hZ i).eq_of_nonempty (hZ j) ⟨y, hyi, hyj⟩)))
  have hclosed : ∀ p : ℕ → Prop, IsClosed (⋃ (i) (_ : p i), Z i) := fun p ↦ by
    rw [← isOpen_compl_iff, compl_iUnion]
    refine PSpace.isOpen_iInter _ fun i ↦ ?_
    rw [compl_iUnion]
    by_cases hp : p i
    · simp only [hp, iInter_true]
      exact (hZ i).left.isOpen_compl
    · simp only [hp, iInter_false, isOpen_univ]
  have hS : IsCompact (⋃ (i) (_ : True), Z i) :=
    hK.of_isClosed_subset (hclosed _) (iUnion₂_subset fun i _ ↦ (e i).property.right)
  obtain ⟨t, ht⟩ := hS.elim_finite_subcover (fun k ↦ (⋃ (i) (_ : i ≠ k), Z i)ᶜ)
    (fun k ↦ (hclosed _).isOpen_compl) (fun y hy ↦ by
      obtain ⟨i, _, hy⟩ := mem_iUnion₂.mp hy
      refine mem_iUnion.mpr ⟨i, fun hy' ↦ ?_⟩
      obtain ⟨j, hji, hyj⟩ := mem_iUnion₂.mp hy'
      exact hdisj i j (Ne.symm hji) y hy hyj)
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset t
  obtain ⟨y, hy⟩ := (hZ i).right.left
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨i, trivial, hy⟩))
  have hik : i ≠ k := fun h ↦ hi (h ▸ hk)
  exact hyk (mem_iUnion₂.mpr ⟨i, hik, hy⟩)

/-- A locally relatively compact P-space is paracompact. -/
theorem paracompactSpace [PSpace X] [LocallyRelativelyCompactSpace X] : ParacompactSpace X := by
  classical
  refine ⟨fun α s hso hsc ↦ ?_⟩
  have hcov : ∀ x, ∃ a, x ∈ s a := fun x ↦ mem_iUnion.mp (hsc ▸ mem_univ x)
  choose V hVo hxV hVc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  let β := {Z : Set X // IsMinClosed Z}
  choose z hz using fun Z : β ↦ Z.property.right.left
  let N : β → Set (Set X) := fun Z ↦ {Z' | IsMinClosed Z' ∧ Z' ⊆ closure (V (z Z))}
  have hN : ∀ Z, (N Z).Finite := fun Z ↦ finite_isMinClosed (hVc _)
  have hsep : ∀ (Z : β) (Z' : Set X), ∃ A, IsOpen A ∧ z Z ∈ A ∧
      (Insep Z.val Z' ∨ ∃ B, IsOpen B ∧ (B ∩ Z').Nonempty ∧ Disjoint A B) := by
    intro Z Z'
    by_cases h : Insep Z.val Z'
    · exact ⟨univ, isOpen_univ, mem_univ _, Or.inl h⟩
    · simp only [Insep, not_forall, exists_prop, not_nonempty_iff_eq_empty] at h
      obtain ⟨A, B, hA, hB, hAZ, hBZ, hAB⟩ := h
      exact ⟨A, hA, Z.property.subset_of_isOpen hA hAZ (hz Z),
        Or.inr ⟨B, hB, hBZ, disjoint_iff_inter_eq_empty.mpr hAB⟩⟩
  choose A hAo hzA hA using hsep
  choose a ha using fun Z : β ↦ hcov (z Z)
  let W : β → Set X := fun Z ↦ V (z Z) ∩ s (a Z) ∩ ⋂ Z' ∈ N Z, A Z Z'
  have hWo : ∀ Z, IsOpen (W Z) := fun Z ↦
    ((hVo _).inter (hso _)).inter ((hN Z).isOpen_biInter fun Z' _ ↦ hAo Z Z')
  have hzW : ∀ Z, z Z ∈ W Z := fun Z ↦
    ⟨⟨hxV _, ha Z⟩, mem_iInter₂.mpr fun Z' _ ↦ hzA Z Z'⟩
  -- a point of `W Z` sees only minimal closed sets inseparable from `Z`
  have key : ∀ (Z : β) {w : X} (D : Set X), w ∈ W Z → IsMinClosed D → D ⊆ closure {w} →
      D ∈ N Z ∧ Insep Z.val D := by
    intro Z w D hw hD hDw
    have hDN : D ∈ N Z := ⟨hD, hDw.trans (closure_minimal
      (singleton_subset_iff.mpr (subset_closure hw.left.left)) isClosed_closure)⟩
    refine ⟨hDN, ?_⟩
    rcases hA Z D with h | ⟨B, hB, hBD, hAB⟩
    · exact h
    · exfalso
      have hwA : w ∈ A Z D := mem_iInter₂.mp hw.right D hDN
      exact hAB.ne_of_mem hwA (mem_of_subset_closure hDw hB hBD) rfl
  have hmin : ∀ x : X, ∃ Z : β, Z.val ⊆ closure {x} := fun x ↦ by
    obtain ⟨Z, hZx, hZ⟩ := exists_isMinClosed isClosed_closure (singleton_nonempty x).closure
    exact ⟨⟨Z, hZ⟩, hZx⟩
  have hxW : ∀ x : X, ∃ Z : β, Z.val ⊆ closure {x} ∧ x ∈ W Z := fun x ↦ by
    obtain ⟨Z, hZx⟩ := hmin x
    exact ⟨Z, hZx, mem_of_subset_closure hZx (hWo Z) ⟨z Z, hzW Z, hz Z⟩⟩
  refine ⟨β, W, hWo, iUnion_eq_univ_iff.mpr fun x ↦ ?_, fun x ↦ ?_,
    fun Z ↦ ⟨a Z, fun y hy ↦ hy.left.right⟩⟩
  · obtain ⟨Z, -, hx⟩ := hxW x
    exact ⟨Z, hx⟩
  · obtain ⟨Z₀, -, hx⟩ := hxW x
    refine ⟨W Z₀, (hWo Z₀).mem_nhds hx, ?_⟩
    have hfin : (Subtype.val ⁻¹' ⋃ D ∈ (Subtype.val ⁻¹' N Z₀ : Set β), N D : Set β).Finite :=
      (((hN Z₀).preimage Subtype.val_injective.injOn).biUnion fun D _ ↦ hN D).preimage
        Subtype.val_injective.injOn
    refine hfin.subset fun Z hZ ↦ ?_
    obtain ⟨w, hwZ, hwZ₀⟩ := hZ
    obtain ⟨D, hDw⟩ := hmin w
    have h₀ := key Z₀ D.val hwZ₀ D.property hDw
    have h₁ := key Z D.val hwZ D.property hDw
    refine mem_preimage.mpr (mem_iUnion₂.mpr ⟨D, h₀.left, Z.property, ?_⟩)
    exact h₁.right.subset_closure (hVo _) ⟨z D, hxV _, hz D⟩

end TopologyByExample.PSpaceParacompact

end

end _Consolidated_037

-- Source: TopologyByExample.Theorems.PSpacesCompactness
section _Consolidated_038

/-!
# Countable P-spaces and core-compact T₁ P-spaces

A countable P-space is Alexandrov-discrete: an intersection of open sets is the intersection of
countably many of them, one for each point left out. Consequently it is first and second
countable, locally compact and locally path connected.

In the other direction, a core-compact T₁ P-space is discrete. (Every compact subset of a T₁
P-space is finite, by `TopologyByExample.anticompactSpace_of_pSpace_of_t1Space`.)

These are standard facts.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Countable P-spaces -/

/-- A countable P-space is Alexandrov-discrete. -/
theorem PSpace.alexandrovDiscrete_of_countable [PSpace X] [Countable X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have h : ∀ y : X, ∃ t : Set X, IsOpen t ∧ ⋂₀ S ⊆ t ∧ (y ∉ ⋂₀ S → y ∉ t) := by
      intro y
      by_cases hy : y ∈ ⋂₀ S
      · exact ⟨univ, isOpen_univ, subset_univ _, fun h ↦ absurd hy h⟩
      · obtain ⟨s, hs, hys⟩ : ∃ s ∈ S, y ∉ s := by simpa using hy
        exact ⟨s, hS s hs, sInter_subset_of_mem hs, fun _ ↦ hys⟩
    choose t hto hSt hty using h
    have heq : ⋂₀ S = ⋂ y, t y := by
      refine Subset.antisymm (subset_iInter hSt) fun x hx ↦ ?_
      by_contra hxS
      exact hty x hxS (mem_iInter.1 hx x)
    rw [heq]
    exact PSpace.isOpen_iInter t hto

/-! ### Core-compact T₁ P-spaces -/

/-- A core-compact T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_coreCompactSpace [PSpace X] [T1Space X] [CoreCompactSpace X] :
    DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
    obtain ⟨V, hVo, hxV, -, hV⟩ :=
      CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
    have hfin : V.Finite := by
      by_contra hinf
      obtain ⟨D, hDV, hDc, hDi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
      obtain ⟨ℱ, hℱ, hℱfin, hcov⟩ := hV (range fun d : X ↦ (D \ {d})ᶜ)
        (by
          rintro _ ⟨d, rfl⟩
          exact (PSpace.isClosed_of_countable (hDc.mono sdiff_subset)).isOpen_compl)
        (fun z _ ↦ ⟨_, ⟨z, rfl⟩, fun h ↦ h.2 rfl⟩)
      have : Nonempty X := ⟨x⟩
      choose! g hg using fun W (hW : W ∈ ℱ) ↦ hℱ hW
      have hsub : D ⊆ g '' ℱ := by
        intro d hd
        obtain ⟨W, hW, hdW⟩ := hcov (hDV hd)
        refine ⟨W, hW, ?_⟩
        by_contra hne
        rw [← hg W hW] at hdW
        exact hdW ⟨hd, fun h ↦ hne h.symm⟩
      exact hDi ((hℱfin.image g).subset hsub)
    exact isOpen_singleton_of_finite_mem_nhds x (hVo.mem_nhds hxV) hfin

end TopologyByExample

end

end _Consolidated_038
