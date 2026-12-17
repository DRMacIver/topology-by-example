/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UniformSpace.Cauchy
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.TinyBundle061`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SmallCardinalityPathDisconnected
section _Consolidated_001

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
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DieudonneRealcompact
section _Consolidated_002

/-!
# Dieudonné completeness of fully `T₄` spaces, and related implications

A fully `T₄` `R₀` space is Dieudonné complete: the open covers generate a compatible uniformity,
complete because of point-star refinements. Consequently paracompact Hausdorff spaces are Dieudonné
complete. Hereditarily realcompact spaces are strongly KC, and completely regular basically
disconnected spaces are zero-dimensional.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter

namespace TopologyByExample.SatC

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The entourage of an open cover: pairs of points lying in a common member. -/
def entourage (V : Set (Set X)) : Set (X × X) := {p | ∃ v ∈ V, p.1 ∈ v ∧ p.2 ∈ v}

/-- The open covers of a space. -/
structure OpenCover (X : Type u) [TopologicalSpace X] : Type u where
  /-- The members of the cover. -/
  sets : Set (Set X)
  /-- The members are open. -/
  isOpen : ∀ v ∈ sets, IsOpen v
  /-- The members cover the space. -/
  sUnion_eq : ⋃₀ sets = univ

/-- There is always an open cover. -/
instance : Nonempty (OpenCover X) := ⟨⟨{univ}, by simp, by simp⟩⟩

/-- The uniformity of open covers of a fully `T₄` space. -/
noncomputable def coverFilter (X : Type u) [TopologicalSpace X] : Filter (X × X) :=
  ⨅ V : OpenCover X, 𝓟 (entourage V.sets)

/-- Membership in the cover filter: some cover has its entourage inside. -/
theorem mem_coverFilter {t : Set (X × X)} :
    t ∈ coverFilter X ↔ ∃ V : OpenCover X, entourage V.sets ⊆ t := by
  have hd : Directed (· ≥ ·) fun V : OpenCover X ↦ 𝓟 (entourage V.sets) := by
    intro V W
    refine ⟨⟨{u | ∃ v ∈ V.sets, ∃ w ∈ W.sets, u = v ∩ w}, ?_, ?_⟩, ?_, ?_⟩
    · rintro u ⟨v, hv, w, hw, rfl⟩
      exact (V.isOpen v hv).inter (W.isOpen w hw)
    · ext x
      have hx := V.sUnion_eq
      have hy := W.sUnion_eq
      have hx' : x ∈ ⋃₀ V.sets := hx ▸ mem_univ x
      have hy' : x ∈ ⋃₀ W.sets := hy ▸ mem_univ x
      obtain ⟨v, hv, hxv⟩ := hx'
      obtain ⟨w, hw, hxw⟩ := hy'
      simp only [mem_sUnion, mem_univ, iff_true]
      exact ⟨v ∩ w, ⟨v, hv, w, hw, rfl⟩, hxv, hxw⟩
    · refine principal_mono.mpr ?_
      rintro p ⟨u, ⟨v, hv, w, hw, rfl⟩, h1, h2⟩
      exact ⟨v, hv, h1.1, h2.1⟩
    · refine principal_mono.mpr ?_
      rintro p ⟨u, ⟨v, hv, w, hw, rfl⟩, h1, h2⟩
      exact ⟨w, hw, h1.2, h2.2⟩
  rw [coverFilter, mem_iInf_of_directed hd]
  simp [mem_principal]

/-- Entourages contain the diagonal. -/
theorem entourage_refl (V : OpenCover X) (x : X) : (x, x) ∈ entourage V.sets := by
  have : x ∈ ⋃₀ V.sets := V.sUnion_eq ▸ mem_univ x
  obtain ⟨v, hv, hx⟩ := this
  exact ⟨v, hv, hx, hx⟩

/-- Entourages are symmetric. -/
theorem entourage_symm (V : OpenCover X) {p : X × X} (h : p ∈ entourage V.sets) :
    p.swap ∈ entourage V.sets := by
  obtain ⟨v, hv, h1, h2⟩ := h
  exact ⟨v, hv, h2, h1⟩

/-- The uniform structure of a fully `T₄` space. -/
@[instance_reducible]
noncomputable def coverUniformSpace [FullyT4Space X] : UniformSpace X :=
  UniformSpace.ofCore
    { uniformity := coverFilter X
      refl := by
        refine principal_le_iff.mpr fun t ht ↦ ?_
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        rintro ⟨x, y⟩ (rfl : x = y)
        exact hV (entourage_refl V x)
      symm := by
        intro t ht
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        refine mem_coverFilter.mpr ⟨V, fun p hp ↦ hV (entourage_symm V hp)⟩
      comp := by
        intro t ht
        obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
        obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement V.sets V.isOpen V.sUnion_eq
        rw [mem_lift'_sets (fun _ _ h ↦ SetRel.comp_subset_comp h h)]
        refine ⟨entourage W, mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩, ?_⟩
        rintro ⟨x, z⟩ hxz
        obtain ⟨y, ⟨w1, hw1, hx, hy⟩, ⟨w2, hw2, hy', hz⟩⟩ := hxz
        obtain ⟨u, hu, hsub⟩ := hstar y
        exact hV ⟨u, hu, hsub w1 hw1 hy hx, hsub w2 hw2 hy' hz⟩ }

/-- Neighbourhoods in the cover uniformity. -/
theorem nhds_coverUniformSpace [FullyT4Space X] (x : X) :
    @nhds X coverUniformSpace.toTopologicalSpace x = comap (Prod.mk x) (coverFilter X) := by
  let := (coverUniformSpace (X := X))
  rw [nhds_eq_comap_uniformity]
  rfl

/-- The open-cover uniformity of a fully `T₄` `R₀` space induces the topology. -/
theorem toTopologicalSpace_coverUniformSpace [FullyT4Space X] [R0Space X] :
    (coverUniformSpace (X := X)).toTopologicalSpace = ‹TopologicalSpace X› := by
  refine TopologicalSpace.ext_nhds fun x ↦ ?_
  rw [nhds_coverUniformSpace]
  ext s
  rw [mem_comap]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨V, hV⟩ := mem_coverFilter.mp ht
    have hopen : IsOpen (⋃₀ {v ∈ V.sets | x ∈ v}) :=
      isOpen_sUnion fun v hv ↦ V.isOpen v hv.1
    have hxmem : x ∈ ⋃₀ {v ∈ V.sets | x ∈ v} := by
      have : x ∈ ⋃₀ V.sets := V.sUnion_eq ▸ mem_univ x
      obtain ⟨v, hv, hxv⟩ := this
      exact ⟨v, ⟨hv, hxv⟩, hxv⟩
    refine mem_of_superset (hopen.mem_nhds hxmem) fun y hy ↦ hts ?_
    obtain ⟨v, ⟨hv, hxv⟩, hyv⟩ := hy
    exact hV ⟨v, hv, hxv, hyv⟩
  · intro hs
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    let C : OpenCover X :=
      ⟨{U, (closure {x})ᶜ}, by
        rintro v (rfl | rfl)
        · exact hUo
        · exact isClosed_closure.isOpen_compl, by
        ext y
        simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true]
        by_cases hy : y ∈ U
        · exact ⟨U, Or.inl rfl, hy⟩
        · refine ⟨(closure {x})ᶜ, Or.inr rfl, fun hcl ↦ hy ?_⟩
          have : x ⤳ y := specializes_iff_mem_closure.mpr hcl
          exact this.symm.mem_open hUo hxU⟩
    obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement C.sets C.isOpen C.sUnion_eq
    refine ⟨entourage W, mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩, ?_⟩
    intro y ⟨w, hw, hxw, hyw⟩
    obtain ⟨u, hu, hsub⟩ := hstar x
    have hxu : x ∈ u := hsub w hw hxw hxw
    have hyu : y ∈ u := hsub w hw hxw hyw
    rcases hu with rfl | rfl
    · exact hUs hyu
    · exact absurd (subset_closure rfl) hxu

/-- A fully `T₄` `R₀` space is Dieudonné complete. -/
theorem dieudonneComplete_of_fullyT4_r0 [FullyT4Space X] [R0Space X] :
    DieudonneCompleteSpace X := by
  have heq := toTopologicalSpace_coverUniformSpace (X := X)
  refine ⟨⟨coverUniformSpace, heq, ?_⟩⟩
  let u : UniformSpace X := coverUniformSpace
  refine ⟨fun {F} hF ↦ ?_⟩
  rw [heq]
  by_contra hno
  push Not at hno
  have hcl : ∀ x : X, ¬ ClusterPt x F := fun x hx ↦ by
    have h1 : @ClusterPt X u.toTopologicalSpace x F := by rwa [heq]
    have := @le_nhds_of_cauchy_adhp X u F x hF h1
    rw [heq] at this
    exact hno x this
  have hex : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ A ∈ F, Disjoint U A := fun x ↦ by
    have hd := hcl x
    rw [clusterPt_iff_not_disjoint, not_not, Filter.disjoint_iff] at hd
    obtain ⟨s, hs, A, hA, hsA⟩ := hd
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    exact ⟨U, hUo, hxU, A, hA, hsA.mono_left hUs⟩
  choose U hUo hxU A hA hdisj using hex
  obtain ⟨W, hWo, hW, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x, rfl⟩; exact hUo x)
    (by ext x; simp only [mem_sUnion, mem_range, mem_univ, iff_true]; exact ⟨U x, ⟨x, rfl⟩, hxU x⟩)
  have hD : entourage W ∈ coverFilter X := mem_coverFilter.mpr ⟨⟨W, hWo, hW⟩, subset_rfl⟩
  obtain ⟨B, hB, hBB⟩ := mem_prod_self_iff.mp (hF.2 hD)
  obtain ⟨b, hb⟩ := (hF.1.nonempty_of_mem hB)
  obtain ⟨u', ⟨x, rfl⟩, hsub⟩ := hstar b
  have hBU : B ⊆ U x := fun y hy ↦ by
    obtain ⟨w, hw, hbw, hyw⟩ := hBB (show (b, y) ∈ B ×ˢ B from ⟨hb, hy⟩)
    exact hsub w hw hbw hyw
  have hne : (B ∩ A x).Nonempty := hF.1.nonempty_of_mem (inter_mem hB (hA x))
  obtain ⟨z, hzB, hzA⟩ := hne
  exact Set.disjoint_left.mp (hdisj x) (hBU hzB) hzA

/-- Paracompact Hausdorff spaces are Dieudonné complete. -/
theorem dieudonneComplete_of_paracompact_t2 [ParacompactSpace X] [T2Space X] :
    DieudonneCompleteSpace X := by
  have : FullyT4Space X := fullyT4Space_of_normalSpace_of_paracompactSpace
  exact dieudonneComplete_of_fullyT4_r0

/-- Hereditarily realcompact spaces are strongly KC. -/
theorem stronglyKC_of_hereditarilyRealcompact [HereditarilyRealcompactSpace X] :
    StronglyKCSpace X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  refine ⟨fun A hA ↦ ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp hA
  have : RealcompactSpace A := HereditarilyRealcompactSpace.out A
  have : CompactSpace A := RealcompactSpace.compactSpace
  exact (isCompact_iff_compactSpace.mpr this).isClosed

/-- Completely regular basically disconnected spaces are zero-dimensional. -/
theorem zeroDimensional_of_basicallyDisconnected [BasicallyDisconnectedSpace X]
    [CompletelyRegularSpace X] : ZeroDimensionalSpace X := by
  refine ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨Set X, fun V ↦ IsClopen V ∧ x ∈ V, id, fun _ h ↦ h.1, ⟨fun s ↦ ?_⟩⟩
  refine ⟨fun hs ↦ ?_, fun ⟨_, h, hv⟩ ↦ mem_of_superset (h.1.isOpen.mem_nhds h.2) hv⟩
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨f, hf, h0, h1⟩ := completelyRegularSpace_iff_isOpen.mp
    (inferInstance : CompletelyRegularSpace X) x U hu hx
  let g : X → ℝ := fun y ↦ f y
  have hg : Continuous g := continuous_subtypeVal.comp hf
  let C : Set X := {y | g y < 1 / 2}
  have hC : ZeroSets.IsZeroSet Cᶜ := by
    refine ⟨fun y ↦ max (1 / 2 - g y) 0, (continuous_const.sub hg).max continuous_const, ?_⟩
    ext y
    simp [C, not_lt]
  have hclopen : IsClopen (closure C) :=
    ⟨isClosed_closure, BasicallyDisconnectedSpace.out C hC⟩
  refine ⟨closure C, ⟨hclopen, subset_closure ?_⟩, ?_⟩
  · have : g x = 0 := congrArg Subtype.val h0
    change g x < 1 / 2
    rw [this]; norm_num
  · have hcl : closure C ⊆ {y | g y ≤ 1 / 2} :=
      closure_minimal (fun y (hy : g y < 1 / 2) ↦ le_of_lt hy) (isClosed_le hg continuous_const)
    intro y hy
    apply hus
    by_contra hn
    have : g y = 1 := congrArg Subtype.val (h1 hn)
    have h2 : g y ≤ 1 / 2 := hcl hy
    linarith

end TopologyByExample.SatC
end

end _Consolidated_002
