/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.FewerThanContinuum

/-!
# Nonconstant paths and the cardinality of the continuum

If the coincidence relation `{(s, t) | γ s = γ t}` of a path `γ : [0, 1] → X` is closed, the
quotient of `[0, 1]` by it is a connected compact Hausdorff space with at least two points, and maps
continuously and injectively into `X`. Hence `X` has at least continuum many points. The relation
is closed when `X` has unique sequential limits (in particular when `X` is `k₂`-Hausdorff).
In a weak Hausdorff space the image of the path is itself compact Hausdorff.

* `totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum`
* `totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology
open scoped unitInterval Cardinal

namespace TopologyByExample.SatH

universe u

/-- A connected compact Hausdorff space with two distinct points receives an injective map from
the unit interval. -/
theorem exists_injective_unitInterval {Z : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] [PreconnectedSpace Z] {a b : Z} (hab : a ≠ b) :
    ∃ g : unitInterval → Z, Function.Injective g := by
  obtain ⟨F, hFa, hFb, hF⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b))
    (Set.disjoint_singleton.2 hab)
  have hFa' : F a = 0 := hFa rfl
  have hFb' : F b = 1 := hFb rfl
  have hsub := isPreconnected_univ.intermediate_value (mem_univ a) (mem_univ b)
    F.continuous.continuousOn
  have hex : ∀ θ : unitInterval, ∃ z, F z = θ := fun θ ↦ by
    have : (θ : ℝ) ∈ Icc (F a) (F b) := by rw [hFa', hFb']; exact ⟨θ.property.1, θ.property.2⟩
    obtain ⟨z, -, hz⟩ := hsub this
    exact ⟨z, hz⟩
  choose g hg using hex
  exact ⟨g, fun θ θ' h ↦ Subtype.ext (by rw [← hg θ, ← hg θ', h])⟩

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A map from a space with fewer than continuum many points cannot be injective on the unit
interval. -/
theorem false_of_injective_of_mk_lt_continuum (h : #X < 𝔠) {g : unitInterval → X}
    (hg : Function.Injective g) : False := by
  have hle : Cardinal.lift.{u} #unitInterval ≤ Cardinal.lift.{0} #X :=
    Cardinal.lift_mk_le'.2 ⟨⟨g, hg⟩⟩
  rw [Cardinal.mk_unitInterval, Cardinal.lift_continuum, Cardinal.lift_uzero] at hle
  exact hle.not_gt h

omit [TopologicalSpace X] in
/-- Identifying the fibres of a map from the interval gives a Hausdorff quotient whenever
its coincidence relation is closed. -/
theorem t2Space_of_isClosed_coincidence {γ : unitInterval → X}
    (hR : IsClosed {p : unitInterval × unitInterval | γ p.1 = γ p.2}) :
    T2Space (Quotient (Setoid.ker γ)) := by
  let s : Setoid unitInterval := Setoid.ker γ
  let Q := Quotient s
  let π : unitInterval → Q := Quotient.mk s
  have hπ_cont : Continuous π := continuous_quotient_mk'
  have hπ_surj : Function.Surjective π := Quotient.mk_surjective
  have hπ_closed : IsClosedMap π := by
    intro C hC
    rw [← isQuotientMap_quotient_mk'.isClosed_preimage]
    have hsat : π ⁻¹' (π '' C) =
        Prod.snd '' ({p : unitInterval × unitInterval | γ p.1 = γ p.2} ∩ (C ×ˢ univ)) := by
      ext t
      constructor
      · rintro ⟨c, hcC, hct⟩
        refine ⟨(c, t), ⟨?_, hcC, mem_univ t⟩, rfl⟩
        exact Quotient.exact hct
      · rintro ⟨⟨c, t'⟩, ⟨heq, hcC, -⟩, rfl⟩
        exact ⟨c, hcC, Quotient.sound heq⟩
    change IsClosed (π ⁻¹' (π '' C))
    rw [hsat]
    have hcomp : IsCompact ({p : unitInterval × unitInterval | γ p.1 = γ p.2} ∩ (C ×ˢ univ)) :=
      (hC.isCompact.prod isCompact_univ).inter_left hR
    exact (hcomp.image continuous_snd).isClosed
  have : T1Space Q := by
    refine ⟨fun q ↦ ?_⟩
    obtain ⟨t, rfl⟩ := hπ_surj q
    have : ({π t} : Set Q) = π '' {t} := by simp
    rw [this]
    exact hπ_closed _ isClosed_singleton
  have : T2Space Q := by
    refine ⟨fun a b hab ↦ ?_⟩
    have ha_cl : IsClosed (π ⁻¹' {a}) := isClosed_singleton.preimage hπ_cont
    have hb_cl : IsClosed (π ⁻¹' {b}) := isClosed_singleton.preimage hπ_cont
    have hdisj : Disjoint (π ⁻¹' {a}) (π ⁻¹' {b}) :=
      Set.disjoint_left.mpr fun t hta htb ↦ hab ((mem_singleton_iff.mp hta).symm.trans htb)
    obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := normal_separation ha_cl hb_cl hdisj
    let U' : Set Q := (π '' Uᶜ)ᶜ
    let V' : Set Q := (π '' Vᶜ)ᶜ
    have hU'o : IsOpen U' := (hπ_closed _ hUo.isClosed_compl).isOpen_compl
    have hV'o : IsOpen V' := (hπ_closed _ hVo.isClosed_compl).isOpen_compl
    have haU' : a ∈ U' := by
      rintro ⟨t, htUc, hta⟩
      exact htUc (haU hta)
    have hbV' : b ∈ V' := by
      rintro ⟨t, htVc, htb⟩
      exact htVc (hbV htb)
    have hU'V' : Disjoint U' V' := by
      rw [Set.disjoint_left]
      intro q hqU' hqV'
      obtain ⟨t, rfl⟩ := hπ_surj q
      have htU : t ∈ U := by_contra fun htUc ↦ hqU' ⟨t, htUc, rfl⟩
      have htV : t ∈ V := by_contra fun htVc ↦ hqV' ⟨t, htVc, rfl⟩
      exact Set.disjoint_left.mp hUV htU htV
    exact ⟨U', V', hU'o, hV'o, haU', hbV', hU'V'⟩
  exact this

/-- If the coincidence relation of a map from the unit interval is closed, and the map is
nonconstant, then the target receives an injective map from the unit interval. -/
theorem exists_injective_of_isClosed_coincidence {γ : unitInterval → X} (hγ : Continuous γ)
    (hR : IsClosed {p : unitInterval × unitInterval | γ p.1 = γ p.2}) (hne : γ 0 ≠ γ 1) :
    ∃ g : unitInterval → X, Function.Injective g := by
  let s : Setoid unitInterval := Setoid.ker γ
  let Q := Quotient s
  let π : unitInterval → Q := Quotient.mk s
  let f : Q → X := Quotient.lift γ fun _ _ h ↦ h
  have hπ_cont : Continuous π := continuous_quotient_mk'
  have hπ_surj : Function.Surjective π := Quotient.mk_surjective
  have hf_cont : Continuous f := Continuous.quotient_lift hγ _
  have hf_inj : Function.Injective f := by
    intro a b hab
    refine Quotient.inductionOn₂ a b (fun t₁ t₂ h ↦ ?_) hab
    exact Quotient.sound h
  have : T2Space Q := t2Space_of_isClosed_coincidence hR
  have hQ_conn : PreconnectedSpace Q := by
    have : IsPreconnected (range π) := by
      rw [← image_univ]
      exact isPreconnected_univ.image π hπ_cont.continuousOn
    rw [hπ_surj.range_eq] at this
    exact ⟨this⟩
  have hπne : π 0 ≠ π 1 := fun h ↦ hne (Quotient.exact h)
  obtain ⟨g, hg⟩ := exists_injective_unitInterval hπne
  exact ⟨f ∘ g, hf_inj.comp hg⟩

/-- In a space with unique sequential limits the coincidence relation of a path is closed. -/
theorem isClosed_coincidence_of_uniqueSequentialLimits [UniqueSequentialLimitsSpace X]
    {γ : unitInterval → X} (hγ : Continuous γ) :
    IsClosed {p : unitInterval × unitInterval | γ p.1 = γ p.2} := by
  apply IsSeqClosed.isClosed
  intro u p hu hlim
  have h1 : Tendsto (fun n ↦ γ (u n).1) atTop (𝓝 (γ p.1)) :=
    (hγ.tendsto p.1).comp (continuous_fst.tendsto p |>.comp hlim)
  have h2 : Tendsto (fun n ↦ γ (u n).2) atTop (𝓝 (γ p.2)) :=
    (hγ.tendsto p.2).comp (continuous_snd.tendsto p |>.comp hlim)
  have h1' : Tendsto (fun n ↦ γ (u n).1) atTop (𝓝 (γ p.2)) := by
    simpa only [show ∀ n, γ (u n).1 = γ (u n).2 from hu] using h2
  exact UniqueSequentialLimitsSpace.eq_of_tendsto h1 h1'

/-- A space with unique sequential limits and fewer than continuum many points is totally path
disconnected. -/
theorem totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum
    [UniqueSequentialLimitsSpace X] (h : #X < 𝔠) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_contra hxy
  have hne : (γ : unitInterval → X) 0 ≠ (γ : unitInterval → X) 1 := by
    rw [γ.source, γ.target]; exact hxy
  obtain ⟨g, hg⟩ := exists_injective_of_isClosed_coincidence γ.continuous
    (isClosed_coincidence_of_uniqueSequentialLimits γ.continuous) hne
  exact false_of_injective_of_mk_lt_continuum h hg

/-- In a weak Hausdorff space the image of a path is compact Hausdorff, so a nonconstant path
yields an injective map from the unit interval. -/
theorem exists_injective_of_weakHausdorff [WeakHausdorffSpace X] {γ : unitInterval → X}
    (hγ : Continuous γ) (hne : γ 0 ≠ γ 1) : ∃ g : unitInterval → X, Function.Injective g := by
  have hcl : IsClosedMap γ := WeakHausdorffSpace.isClosedMap hγ
  have hT1 : ∀ x : X, IsClosed ({x} : Set X) := fun x ↦ by
    have : ({x} : Set X) = range fun _ : PUnit.{u + 1} ↦ x := by simp
    rw [this]
    exact WeakHausdorffSpace.isClosed_range continuous_const
  have : T2Space (range γ) := by
    refine ⟨fun a b hab ↦ ?_⟩
    have ha_cl : IsClosed (γ ⁻¹' {a.val}) := (hT1 _).preimage hγ
    have hb_cl : IsClosed (γ ⁻¹' {b.val}) := (hT1 _).preimage hγ
    have hdisj : Disjoint (γ ⁻¹' {a.val}) (γ ⁻¹' {b.val}) :=
      Set.disjoint_left.mpr fun t hta htb ↦
        hab (Subtype.ext ((mem_singleton_iff.mp hta).symm.trans htb))
    obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := normal_separation ha_cl hb_cl hdisj
    refine ⟨Subtype.val ⁻¹' (γ '' Uᶜ)ᶜ, Subtype.val ⁻¹' (γ '' Vᶜ)ᶜ,
      (hcl _ hUo.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      (hcl _ hVo.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
    · rintro ⟨t, htUc, hta⟩
      exact htUc (haU hta)
    · rintro ⟨t, htVc, htb⟩
      exact htVc (hbV htb)
    · rw [Set.disjoint_left]
      rintro ⟨_, t, rfl⟩ hqU hqV
      have htU : t ∈ U := by_contra fun h ↦ hqU ⟨t, h, rfl⟩
      have htV : t ∈ V := by_contra fun h ↦ hqV ⟨t, h, rfl⟩
      exact Set.disjoint_left.mp hUV htU htV
  have : CompactSpace (range γ) := isCompact_iff_compactSpace.mp (isCompact_range hγ)
  have : PreconnectedSpace (range γ) :=
    Subtype.preconnectedSpace (isPreconnected_range hγ)
  obtain ⟨g, hg⟩ := exists_injective_unitInterval
    (a := (⟨γ 0, mem_range_self 0⟩ : range γ)) (b := ⟨γ 1, mem_range_self 1⟩)
    (fun h ↦ hne (congrArg Subtype.val h))
  exact ⟨Subtype.val ∘ g, Subtype.val_injective.comp hg⟩

/-- A weak Hausdorff space with fewer than continuum many points is totally path
disconnected. -/
theorem totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum
    [WeakHausdorffSpace X] (h : #X < 𝔠) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_contra hxy
  have hne : (γ : unitInterval → X) 0 ≠ (γ : unitInterval → X) 1 := by
    rw [γ.source, γ.target]; exact hxy
  obtain ⟨g, hg⟩ := exists_injective_of_weakHausdorff γ.continuous hne
  exact false_of_injective_of_mk_lt_continuum h hg

end TopologyByExample.SatH
