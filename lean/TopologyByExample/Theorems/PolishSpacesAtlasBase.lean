/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Tactic.TypeStar

/-!
# Polish-space atlas base: operator transfers and general dimension engines

This file holds the general operator transfers (`ClosedPointWedge`, `OnePoint`, `ℕ → X`)
and covering-dimension engines split out from `PolishSpacesAtlasV3.lean` so downstream
theorems and open-problem resolutions compile independently of the specific classic
Polish space evaluations (`UniversalDendrite`, `DispersionDouble`, Warsaw circle).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Real unitInterval
open scoped OnePoint

namespace TopologyByExample.PolishSpaces

universe u v

/-! ### Section 1: Closed-point wedge sum (`ClosedPointWedge X Y`) -/

section WedgeTransfers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A `WedgeAt` of two spaces is punctiform iff both summands are punctiform. -/
theorem wedgeAt_punctiform_iff {x₀ : X} {y₀ : Y} :
    PunctiformSpace (WedgeAt X Y x₀ y₀) ↔ PunctiformSpace X ∧ PunctiformSpace Y := by
  constructor
  · intro _
    refine ⟨⟨fun K hKc hKconn a ha b hb ↦ ?_⟩, ⟨fun K hKc hKconn a ha b hb ↦ ?_⟩⟩
    · have hsub := PunctiformSpace.out (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' K)
        (hKc.image WedgeAt.continuous_inl)
        (hKconn.image _ WedgeAt.continuous_inl.continuousOn)
      exact WedgeAt.inl_injective (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    · have hsub := PunctiformSpace.out (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' K)
        (hKc.image WedgeAt.continuous_inr)
        (hKconn.image _ WedgeAt.continuous_inr.continuousOn)
      exact WedgeAt.inr_injective (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  · rintro ⟨_, _⟩
    refine ⟨fun K hKc hKconn z₁ hz₁ z₂ hz₂ ↦ ?_⟩
    have hL := PunctiformSpace.out (WedgeAt.retractLeft '' K)
      (hKc.image WedgeAt.continuous_retractLeft)
      (hKconn.image _ WedgeAt.continuous_retractLeft.continuousOn)
      ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩
    have hR := PunctiformSpace.out (WedgeAt.retractRight '' K)
      (hKc.image WedgeAt.continuous_retractRight)
      (hKconn.image _ WedgeAt.continuous_retractRight.continuousOn)
      ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩
    cases z₁ with
    | glue =>
      cases z₂ with
      | glue => rfl
      | left x => exact absurd hL.symm x.property
      | right y => exact absurd hR.symm y.property
    | left x₁ =>
      cases z₂ with
      | glue => exact absurd hL x₁.property
      | left x₂ => exact congrArg WedgeAt.left (Subtype.ext hL)
      | right y₂ => exact absurd hL x₁.property
    | right y₁ =>
      cases z₂ with
      | glue => exact absurd hR y₁.property
      | left x₂ => exact absurd hL.symm x₂.property
      | right y₂ => exact congrArg WedgeAt.right (Subtype.ext hR)

/-- A closed-point wedge is punctiform iff both summands are punctiform. -/
theorem wedge_punctiform_iff [HasClosedPoint X] [HasClosedPoint Y] :
    PunctiformSpace (ClosedPointWedge X Y) ↔ PunctiformSpace X ∧ PunctiformSpace Y :=
  (Homeomorph.punctiformSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    wedgeAt_punctiform_iff

/-- A `WedgeAt` at closed basepoints has a countable dispersion set iff both summands do. -/
theorem wedgeAt_hasCountableDispersionSet_iff {x₀ : X} {y₀ : Y}
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    HasCountableDispersionSet (WedgeAt X Y x₀ y₀) ↔
      HasCountableDispersionSet X ∧ HasCountableDispersionSet Y := by
  constructor
  · intro h
    obtain ⟨D, hDc, hDt⟩ := h.exists_set
    refine ⟨⟨WedgeAt.inl ⁻¹' D, hDc.preimage WedgeAt.inl_injective, ?_⟩,
      ⟨WedgeAt.inr ⁻¹' D, hDc.preimage WedgeAt.inr_injective, ?_⟩⟩
    · intro s hs hsc a ha b hb
      have himg : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' s ⊆ Dᶜ := by
        rintro _ ⟨x, hx, rfl⟩; exact hs hx
      exact WedgeAt.inl_injective (hDt _ himg
        (hsc.image _ WedgeAt.continuous_inl.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    · intro s hs hsc a ha b hb
      have himg : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' s ⊆ Dᶜ := by
        rintro _ ⟨y, hy, rfl⟩; exact hs hy
      exact WedgeAt.inr_injective (hDt _ himg
        (hsc.image _ WedgeAt.continuous_inr.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  · rintro ⟨hX, hY⟩
    obtain ⟨D₁, hD₁c, hD₁t⟩ := hX.exists_set
    obtain ⟨D₂, hD₂c, hD₂t⟩ := hY.exists_set
    let D : Set (WedgeAt X Y x₀ y₀) :=
      insert WedgeAt.glue (WedgeAt.inl '' D₁ ∪ WedgeAt.inr '' D₂)
    refine ⟨D, ((hD₁c.image _).union (hD₂c.image _)).insert _, ?_⟩
    intro s hs hsc z₁ hz₁ z₂ hz₂
    have hLopen : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' ({x₀}ᶜ : Set X)) :=
      WedgeAt.isOpen_image_inl_of_notMem hx₀.isOpen_compl (by simp)
    have hRopen : IsOpen (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' ({y₀}ᶜ : Set Y)) :=
      WedgeAt.isOpen_image_inr_of_notMem hy₀.isOpen_compl (by simp)
    have hdisj : Disjoint (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' ({x₀}ᶜ : Set X))
        (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' ({y₀}ᶜ : Set Y)) := by
      refine Set.disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ ⟨y, _, hxy⟩
      exact hx (WedgeAt.inl_eq_inr_iff.1 hxy.symm).1
    have hcov : s ⊆ WedgeAt.inl '' ({x₀}ᶜ : Set X) ∪ WedgeAt.inr '' ({y₀}ᶜ : Set Y) := by
      intro z hz
      cases z with
      | glue => exact (hs hz (Or.inl rfl)).elim
      | left x => exact Or.inl ⟨x.val, x.property, WedgeAt.inl_of_ne x.property⟩
      | right y => exact Or.inr ⟨y.val, y.property, WedgeAt.inr_of_ne y.property⟩
    have hside : s ⊆ WedgeAt.inl '' ({x₀}ᶜ : Set X) ∨ s ⊆ WedgeAt.inr '' ({y₀}ᶜ : Set Y) := by
      by_contra h
      push Not at h
      obtain ⟨a, ha, haL⟩ := not_subset.1 h.1
      obtain ⟨b, hb, hbR⟩ := not_subset.1 h.2
      have haR : a ∈ WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' ({y₀}ᶜ : Set Y) :=
        (hcov ha).resolve_left haL
      have hbL : b ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' ({x₀}ᶜ : Set X) :=
        (hcov hb).resolve_right hbR
      obtain ⟨w, _, hwL, hwR⟩ := hsc _ _ hLopen hRopen hcov ⟨b, hb, hbL⟩ ⟨a, ha, haR⟩
      exact Set.disjoint_left.1 hdisj hwL hwR
    rcases hside with hsL | hsR
    · have hsub : WedgeAt.retractLeft '' s ⊆ D₁ᶜ := by
        rintro _ ⟨z, hz, rfl⟩ hxD₁
        obtain ⟨x, hx, rfl⟩ := hsL hz
        rw [WedgeAt.retractLeft_inl] at hxD₁
        exact hs hz (Or.inr (Or.inl ⟨x, hxD₁, rfl⟩))
      have hss := hD₁t _ hsub (hsc.image _ WedgeAt.continuous_retractLeft.continuousOn)
        ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩
      obtain ⟨x₁, _, rfl⟩ := hsL hz₁
      obtain ⟨x₂, _, rfl⟩ := hsL hz₂
      simp only [WedgeAt.retractLeft_inl] at hss
      exact congrArg WedgeAt.inl hss
    · have hsub : WedgeAt.retractRight '' s ⊆ D₂ᶜ := by
        rintro _ ⟨z, hz, rfl⟩ hyD₂
        obtain ⟨y, hy, rfl⟩ := hsR hz
        rw [WedgeAt.retractRight_inr] at hyD₂
        exact hs hz (Or.inr (Or.inr ⟨y, hyD₂, rfl⟩))
      have hss := hD₂t _ hsub (hsc.image _ WedgeAt.continuous_retractRight.continuousOn)
        ⟨z₁, hz₁, rfl⟩ ⟨z₂, hz₂, rfl⟩
      obtain ⟨y₁, _, rfl⟩ := hsR hz₁
      obtain ⟨y₂, _, rfl⟩ := hsR hz₂
      simp only [WedgeAt.retractRight_inr] at hss
      exact congrArg WedgeAt.inr hss

/-- A closed-point wedge has a countable dispersion set iff both summands do. -/
theorem wedge_hasCountableDispersionSet_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    HasCountableDispersionSet (ClosedPointWedge X Y) ↔
      HasCountableDispersionSet X ∧ HasCountableDispersionSet Y :=
  (Homeomorph.hasCountableDispersionSet_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    (wedgeAt_hasCountableDispersionSet_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY))

/-- A `WedgeAt` has the fixed-point property iff both summands have the fixed-point property. -/
theorem wedgeAt_fixedPointProperty_iff {x₀ : X} {y₀ : Y} :
    FixedPointProperty (WedgeAt X Y x₀ y₀) ↔ FixedPointProperty X ∧ FixedPointProperty Y := by
  constructor
  · intro _
    refine ⟨⟨fun f hf ↦ ?_⟩, ⟨fun g hg ↦ ?_⟩⟩
    · obtain ⟨z, hz⟩ := FixedPointProperty.out
        (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ∘ f ∘ WedgeAt.retractLeft)
        (WedgeAt.continuous_inl.comp (hf.comp WedgeAt.continuous_retractLeft))
      refine ⟨WedgeAt.retractLeft z, ?_⟩
      have := congrArg WedgeAt.retractLeft hz
      simpa only [comp_apply, WedgeAt.retractLeft_inl] using this
    · obtain ⟨z, hz⟩ := FixedPointProperty.out
        (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ∘ g ∘ WedgeAt.retractRight)
        (WedgeAt.continuous_inr.comp (hg.comp WedgeAt.continuous_retractRight))
      refine ⟨WedgeAt.retractRight z, ?_⟩
      have := congrArg WedgeAt.retractRight hz
      simpa only [comp_apply, WedgeAt.retractRight_inr] using this
  · rintro ⟨_, _⟩
    refine ⟨fun f hf ↦ ?_⟩
    cases hg : f WedgeAt.glue with
    | glue => exact ⟨WedgeAt.glue, hg⟩
    | left x₁ =>
      obtain ⟨x, hx⟩ := FixedPointProperty.out
        (fun x : X ↦ WedgeAt.retractLeft (f (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x)))
        (WedgeAt.continuous_retractLeft.comp (hf.comp WedgeAt.continuous_inl))
      cases hfx : f (WedgeAt.inl x) with
      | glue =>
        have hxx₀ : x = x₀ := by simpa only [WedgeAt.retractLeft, hfx] using hx.symm
        subst hxx₀
        rw [WedgeAt.inl_base, hg] at hfx
        cases hfx
      | left x' =>
        have hxx' : x = x'.val := by simpa only [ne_eq, WedgeAt.retractLeft, hfx] using hx.symm
        subst hxx'
        refine ⟨WedgeAt.inl x'.val, ?_⟩
        rw [hfx, WedgeAt.inl_of_ne x'.property]
      | right y' =>
        have hxx₀ : x = x₀ := by simpa only [WedgeAt.retractLeft, hfx] using hx.symm
        subst hxx₀
        rw [WedgeAt.inl_base, hg] at hfx
        cases hfx
    | right y₁ =>
      obtain ⟨y, hy⟩ := FixedPointProperty.out
        (fun y : Y ↦ WedgeAt.retractRight (f (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) y)))
        (WedgeAt.continuous_retractRight.comp (hf.comp WedgeAt.continuous_inr))
      cases hfy : f (WedgeAt.inr y) with
      | glue =>
        have hyy₀ : y = y₀ := by simpa only [WedgeAt.retractRight, hfy] using hy.symm
        subst hyy₀
        rw [WedgeAt.inr_base, hg] at hfy
        cases hfy
      | left x' =>
        have hyy₀ : y = y₀ := by simpa only [WedgeAt.retractRight, hfy] using hy.symm
        subst hyy₀
        rw [WedgeAt.inr_base, hg] at hfy
        cases hfy
      | right y' =>
        have hyy' : y = y'.val := by simpa only [ne_eq, WedgeAt.retractRight, hfy] using hy.symm
        subst hyy'
        refine ⟨WedgeAt.inr y'.val, ?_⟩
        rw [hfy, WedgeAt.inr_of_ne y'.property]

/-- A closed-point wedge has the fixed-point property iff both summands do. -/
theorem wedge_fixedPointProperty_iff [HasClosedPoint X] [HasClosedPoint Y] :
    FixedPointProperty (ClosedPointWedge X Y) ↔ FixedPointProperty X ∧ FixedPointProperty Y :=
  (Homeomorph.fixedPointProperty_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    wedgeAt_fixedPointProperty_iff

/-- A retract of a contractible space is contractible. -/
private theorem contractible_of_retract {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (i : C(A, B)) (r : C(B, A)) (hri : ∀ a, r (i a) = a) [ContractibleSpace B] :
    ContractibleSpace A := by
  rw [contractible_iff_id_nullhomotopic]
  have hB : (ContinuousMap.id B).Nullhomotopic := id_nullhomotopic B
  have hcomp : (r.comp ((ContinuousMap.id B).comp i)).Nullhomotopic :=
    (hB.comp_left i).comp_right r
  have heq : r.comp ((ContinuousMap.id B).comp i) = ContinuousMap.id A := by
    ext a; exact hri a
  rwa [heq] at hcomp

/-- If a closed-point wedge is contractible, its left summand is contractible. -/
theorem wedge_contractible_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [ContractibleSpace (ClosedPointWedge X Y)] : ContractibleSpace X := by
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have _ : ContractibleSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.contractibleSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1
      inferInstance
  exact contractible_of_retract
    ⟨WedgeAt.inl (x₀ := x₀) (y₀ := y₀), WedgeAt.continuous_inl⟩
    ⟨WedgeAt.retractLeft (x₀ := x₀) (y₀ := y₀), WedgeAt.continuous_retractLeft⟩
    WedgeAt.retractLeft_inl

/-- If a closed-point wedge is contractible, its right summand is contractible. -/
theorem wedge_contractible_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [ContractibleSpace (ClosedPointWedge X Y)] : ContractibleSpace Y := by
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have _ : ContractibleSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.contractibleSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1
      inferInstance
  exact contractible_of_retract
    ⟨WedgeAt.inr (x₀ := x₀) (y₀ := y₀), WedgeAt.continuous_inr⟩
    ⟨WedgeAt.retractRight (x₀ := x₀) (y₀ := y₀), WedgeAt.continuous_retractRight⟩
    WedgeAt.retractRight_inr

/-- A closed-point wedge of two nowhere locally compact spaces is nowhere locally compact. -/
theorem wedge_nowhereLocallyCompact [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [NowhereLocallyCompactSpace X] [NowhereLocallyCompactSpace Y] :
    NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  refine (Homeomorph.nowhereLocallyCompactSpace_iff
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).2 ?_
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := ClosedPointWedge.isClosed_canonicalBasepoint hY
  have hclL : IsClosedEmbedding (WedgeAt.inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
    WedgeAt.isClosedEmbedding_inl hy₀
  have hclR : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
    WedgeAt.isClosedEmbedding_inr hx₀
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro z ⟨K, hKn, hKc⟩
  cases z with
  | glue =>
    have hpre_n : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' K ∈ 𝓝 x₀ :=
      WedgeAt.continuous_inl.continuousAt.preimage_mem_nhds
        (by rw [WedgeAt.inl_base]; exact hKn)
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) x₀
      ⟨WedgeAt.inl ⁻¹' K, hpre_n, hclL.isCompact_preimage hKc⟩
  | left x =>
    have hpre_n : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' K ∈ 𝓝 x.val :=
      WedgeAt.continuous_inl.continuousAt.preimage_mem_nhds
        (by rw [WedgeAt.inl_of_ne x.property]; exact hKn)
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) x.val
      ⟨WedgeAt.inl ⁻¹' K, hpre_n, hclL.isCompact_preimage hKc⟩
  | right y =>
    have hpre_n : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' K ∈ 𝓝 y.val :=
      WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
        (by rw [WedgeAt.inr_of_ne y.property]; exact hKn)
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) y.val
      ⟨WedgeAt.inr ⁻¹' K, hpre_n, hclR.isCompact_preimage hKc⟩

/-- If the left summand is a nontrivial locally compact space with a closed point, the
closed-point wedge is not nowhere locally compact. -/
theorem wedge_not_nowhereLocallyCompact_of_locallyCompact_left [hX : HasClosedPoint X]
    [hY : HasClosedPoint Y] [Nontrivial X] [LocallyCompactSpace X] :
    ¬NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  intro hnlc
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hnlc' : NowhereLocallyCompactSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.nowhereLocallyCompactSpace_iff
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hnlc
  obtain ⟨x, hxne⟩ := exists_ne x₀
  have hopen : IsOpen ({x₀}ᶜ : Set X) :=
    (ClosedPointWedge.isClosed_canonicalBasepoint hX).isOpen_compl
  obtain ⟨K, hKn, hKsub, hKc⟩ :=
    LocallyCompactSpace.local_compact_nhds x {x₀}ᶜ (hopen.mem_nhds hxne)
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKn
  have hx₀U : x₀ ∉ U := fun h ↦ hKsub (hUK h) rfl
  have hUo' : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' U) :=
    WedgeAt.isOpen_image_inl_of_notMem hUo hx₀U
  have hKn' : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' K ∈ 𝓝 (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x) :=
    mem_nhds_iff.2 ⟨WedgeAt.inl '' U, image_mono hUK, hUo', ⟨x, hxU, rfl⟩⟩
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 hnlc') (WedgeAt.inl x)
    ⟨WedgeAt.inl '' K, hKn', hKc.image WedgeAt.continuous_inl⟩

/-- If the right summand is a nontrivial locally compact space with a closed point, the
closed-point wedge is not nowhere locally compact. -/
theorem wedge_not_nowhereLocallyCompact_of_locallyCompact_right [hX : HasClosedPoint X]
    [hY : HasClosedPoint Y] [Nontrivial Y] [LocallyCompactSpace Y] :
    ¬NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  intro hnlc
  have hnlc' : NowhereLocallyCompactSpace (WedgeAt Y X
      (ClosedPointWedge.canonicalBasepoint hY) (ClosedPointWedge.canonicalBasepoint hX)) :=
    (Homeomorph.nowhereLocallyCompactSpace_iff
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).trans WedgeAt.swapHomeomorph)).1 hnlc
  have hnlc'' : NowhereLocallyCompactSpace (ClosedPointWedge Y X) :=
    (Homeomorph.nowhereLocallyCompactSpace_iff
      (ClosedPointWedge.equivWedgeAt (X := Y) (Y := X))).2 hnlc'
  exact wedge_not_nowhereLocallyCompact_of_locallyCompact_left (X := Y) (Y := X) hnlc''

/-- A closed-point wedge of two spaces without isolated points has no isolated points. -/
theorem wedge_not_hasIsolatedPoint [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (hXno : ¬HasIsolatedPoint X) (hYno : ¬HasIsolatedPoint Y) :
    ¬HasIsolatedPoint (ClosedPointWedge X Y) := by
  intro h
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have h' : HasIsolatedPoint (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.hasIsolatedPoint_iff
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 h
  obtain ⟨z, hz⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := WedgeAt X Y x₀ y₀)
  cases z with
  | glue =>
    have heq : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' ({WedgeAt.glue} : Set (WedgeAt X Y x₀ y₀)) =
        {x₀} := by
      ext x
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro hx; exact WedgeAt.inl_injective (hx.trans WedgeAt.inl_base.symm)
      · rintro rfl; exact WedgeAt.inl_base
    exact hXno ⟨x₀, heq ▸ hz.preimage WedgeAt.continuous_inl⟩
  | left x =>
    have heq : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' ({WedgeAt.left x} : Set (WedgeAt X Y x₀ y₀)) =
        {x.val} := by
      ext a
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro ha; exact WedgeAt.inl_injective (ha.trans (WedgeAt.inl_of_ne x.property).symm)
      · rintro rfl; exact WedgeAt.inl_of_ne x.property
    exact hXno ⟨x.val, heq ▸ hz.preimage WedgeAt.continuous_inl⟩
  | right y =>
    have heq : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' ({WedgeAt.right y} : Set (WedgeAt X Y x₀ y₀)) =
        {y.val} := by
      ext b
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro hb; exact WedgeAt.inr_injective (hb.trans (WedgeAt.inr_of_ne y.property).symm)
      · rintro rfl; exact WedgeAt.inr_of_ne y.property
    exact hYno ⟨y.val, heq ▸ hz.preimage WedgeAt.continuous_inr⟩

/-- A `WedgeAt` at closed basepoints has covering dimension at most `n` iff both summands do. -/
theorem wedgeAt_coveringDimLe_iff {x₀ : X} {y₀ : Y}
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) (n : ℕ) :
    CoveringDimLe (WedgeAt X Y x₀ y₀) n ↔ CoveringDimLe X n ∧ CoveringDimLe Y n := by
  classical
  constructor
  · intro h
    exact ⟨coveringDimLe_of_isClosedEmbedding (WedgeAt.isClosedEmbedding_inl hy₀) h,
      coveringDimLe_of_isClosedEmbedding (WedgeAt.isClosedEmbedding_inr hx₀) h⟩
  · rintro ⟨hX, hY⟩ m U hUo hUcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hUcov ▸ mem_univ (WedgeAt.glue : WedgeAt X Y x₀ y₀))
    let UX : Fin m → Set X := fun i ↦
      if i = i₀ then WedgeAt.inl ⁻¹' U i else (WedgeAt.inl ⁻¹' U i) \ {x₀}
    let UY : Fin m → Set Y := fun i ↦
      if i = i₀ then WedgeAt.inr ⁻¹' U i else (WedgeAt.inr ⁻¹' U i) \ {y₀}
    have hUXo : ∀ i, IsOpen (UX i) := fun i ↦ by
      by_cases h : i = i₀
      · simp only [UX, h, ↓reduceIte]; exact (hUo i₀).preimage WedgeAt.continuous_inl
      · simp only [UX, h, ↓reduceIte]; exact ((hUo i).preimage WedgeAt.continuous_inl).sdiff hx₀
    have hUYo : ∀ i, IsOpen (UY i) := fun i ↦ by
      by_cases h : i = i₀
      · simp only [UY, h, ↓reduceIte]; exact (hUo i₀).preimage WedgeAt.continuous_inr
      · simp only [UY, h, ↓reduceIte]; exact ((hUo i).preimage WedgeAt.continuous_inr).sdiff hy₀
    have hUXcov : (⋃ i, UX i) = univ := eq_univ_of_forall fun x ↦ by
      by_cases hx : x = x₀
      · subst hx
        exact mem_iUnion.2 ⟨i₀, by simp [UX, hi₀]⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x))
        refine mem_iUnion.2 ⟨i, ?_⟩
        by_cases h : i = i₀
        · subst h; simpa [UX] using hi
        · simp [UX, h, hi, hx]
    have hUYcov : (⋃ i, UY i) = univ := eq_univ_of_forall fun y ↦ by
      by_cases hy : y = y₀
      · subst hy
        exact mem_iUnion.2 ⟨i₀, by simp [UY, hi₀]⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) y))
        refine mem_iUnion.2 ⟨i, ?_⟩
        by_cases h : i = i₀
        · subst h; simpa [UY] using hi
        · simp [UY, h, hi, hy]
    obtain ⟨VX, hVXo, hVXU, hVXcov, hVXord⟩ := hX m UX hUXo hUXcov
    obtain ⟨VY, hVYo, hVYU, hVYcov, hVYord⟩ := hY m UY hUYo hUYcov
    have hx₀_not : ∀ i, i ≠ i₀ → x₀ ∉ VX i := fun i hne hx ↦ by
      have := hVXU i hx
      simp only [hne, ↓reduceIte, Set.mem_sdiff, mem_preimage, WedgeAt.inl_base, mem_singleton_iff,
          not_true_eq_false, and_false, UX] at this
    have hy₀_not : ∀ i, i ≠ i₀ → y₀ ∉ VY i := fun i hne hy ↦ by
      have := hVYU i hy
      simp only [hne, ↓reduceIte, Set.mem_sdiff, mem_preimage, WedgeAt.inr_base, mem_singleton_iff,
          not_true_eq_false, and_false, UY] at this
    have hx₀_mem : x₀ ∈ VX i₀ := by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hVXcov ▸ mem_univ x₀)
      by_cases h : i = i₀
      · exact h ▸ hi
      · exact (hx₀_not i h hi).elim
    have hy₀_mem : y₀ ∈ VY i₀ := by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hVYcov ▸ mem_univ y₀)
      by_cases h : i = i₀
      · exact h ▸ hi
      · exact (hy₀_not i h hi).elim
    let V : Fin m → Set (WedgeAt X Y x₀ y₀) := fun i ↦
      WedgeAt.inl '' VX i ∪ WedgeAt.inr '' VY i
    refine ⟨V, fun i ↦ ?_, ?_, ?_, ?_⟩
    · by_cases h : i = i₀
      · subst h
        exact WedgeAt.isOpen_union_image (hVXo i) (hVYo i) hx₀_mem hy₀_mem
      · exact (WedgeAt.isOpen_image_inl_of_notMem (hVXo i) (hx₀_not i h)).union
          (WedgeAt.isOpen_image_inr_of_notMem (hVYo i) (hy₀_not i h))
    · rintro i z (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
      · have hmem := hVXU i hx
        by_cases h : i = i₀
        · subst h; simpa [UX] using hmem
        · simp only [UX, h, ↓reduceIte] at hmem; exact hmem.1
      · have hmem := hVYU i hy
        by_cases h : i = i₀
        · subst h; simpa [UY] using hmem
        · simp only [UY, h, ↓reduceIte] at hmem; exact hmem.1
    · refine eq_univ_of_forall fun z ↦ ?_
      cases z with
      | glue => exact mem_iUnion.2 ⟨i₀, Or.inl ⟨x₀, hx₀_mem, WedgeAt.inl_base⟩⟩
      | left x =>
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hVXcov ▸ mem_univ x.val)
        exact mem_iUnion.2 ⟨i, Or.inl ⟨x.val, hi, WedgeAt.inl_of_ne x.property⟩⟩
      | right y =>
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hVYcov ▸ mem_univ y.val)
        exact mem_iUnion.2 ⟨i, Or.inr ⟨y.val, hi, WedgeAt.inr_of_ne y.property⟩⟩
    · intro z
      cases z with
      | glue =>
        have heq : {i : Fin m | WedgeAt.glue ∈ V i} = {i₀} := by
          ext i
          simp only [mem_ofPred_eq, mem_singleton_iff, V, mem_union, mem_image]
          constructor
          · rintro (⟨x, hx, hxeq⟩ | ⟨y, hy, hyeq⟩)
            · have hxx₀ : x = x₀ := WedgeAt.inl_injective (hxeq.trans WedgeAt.inl_base.symm)
              subst hxx₀
              by_contra hne
              exact hx₀_not i hne hx
            · have hyy₀ : y = y₀ := WedgeAt.inr_injective (hyeq.trans WedgeAt.inr_base.symm)
              subst hyy₀
              by_contra hne
              exact hy₀_not i hne hy
          · rintro rfl
            exact Or.inl ⟨x₀, hx₀_mem, WedgeAt.inl_base⟩
        rw [heq, ncard_singleton]
        exact Nat.le_add_left 1 n
      | left x =>
        have heq : {i : Fin m | WedgeAt.left x ∈ V i} = {i : Fin m | x.val ∈ VX i} := by
          ext i
          simp only [mem_ofPred_eq, V, mem_union, mem_image]
          constructor
          · rintro (⟨a, ha, haeq⟩ | ⟨b, _, hbeq⟩)
            · have hax : a = x.val :=
                WedgeAt.inl_injective (haeq.trans (WedgeAt.inl_of_ne x.property).symm)
              exact hax ▸ ha
            · exfalso
              have := WedgeAt.inl_eq_inr_iff.1 ((WedgeAt.inl_of_ne x.property).trans hbeq.symm)
              exact x.property this.1
          · intro hx
            exact Or.inl ⟨x.val, hx, WedgeAt.inl_of_ne x.property⟩
        rw [heq]
        exact hVXord x.val
      | right y =>
        have heq : {i : Fin m | WedgeAt.right y ∈ V i} = {i : Fin m | y.val ∈ VY i} := by
          ext i
          simp only [mem_ofPred_eq, V, mem_union, mem_image]
          constructor
          · rintro (⟨a, _, haeq⟩ | ⟨b, hb, hbeq⟩)
            · exfalso
              have := WedgeAt.inl_eq_inr_iff.1 (haeq.trans (WedgeAt.inr_of_ne y.property).symm)
              exact y.property this.2
            · have hby : b = y.val :=
                WedgeAt.inr_injective (hbeq.trans (WedgeAt.inr_of_ne y.property).symm)
              exact hby ▸ hb
          · intro hy
            exact Or.inr ⟨y.val, hy, WedgeAt.inr_of_ne y.property⟩
        rw [heq]
        exact hVYord y.val

/-- A closed-point wedge has covering dimension at most `n` iff both summands do. -/
theorem wedge_coveringDimLe_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] (n : ℕ) :
    CoveringDimLe (ClosedPointWedge X Y) n ↔ CoveringDimLe X n ∧ CoveringDimLe Y n :=
  ⟨fun h ↦ (wedgeAt_coveringDimLe_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
      (ClosedPointWedge.isClosed_canonicalBasepoint hY) n).1
      (Homeomorph.coveringDimLe_of_homeomorph (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)) h),
   fun h ↦ Homeomorph.coveringDimLe_of_homeomorph
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm
      ((wedgeAt_coveringDimLe_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX)
        (ClosedPointWedge.isClosed_canonicalBasepoint hY) n).2 h)⟩

/-- A closed-point wedge has dimension at most one iff both summands do. -/
theorem wedge_dimAtMostOne_iff [HasClosedPoint X] [HasClosedPoint Y] :
    DimAtMostOneSpace (ClosedPointWedge X Y) ↔ DimAtMostOneSpace X ∧ DimAtMostOneSpace Y :=
  ⟨fun ⟨h⟩ ↦ let ⟨hX, hY⟩ := (wedge_coveringDimLe_iff 1).1 h; ⟨⟨hX⟩, ⟨hY⟩⟩,
   fun ⟨⟨hX⟩, ⟨hY⟩⟩ ↦ ⟨(wedge_coveringDimLe_iff 1).2 ⟨hX, hY⟩⟩⟩

/-- A closed-point wedge is finite-dimensional iff both summands are finite-dimensional. -/
theorem wedge_finiteDimensional_iff [HasClosedPoint X] [HasClosedPoint Y] :
    FiniteDimensionalSpace (ClosedPointWedge X Y) ↔
      FiniteDimensionalSpace X ∧ FiniteDimensionalSpace Y := by
  constructor
  · rintro ⟨n, hn⟩
    obtain ⟨hX, hY⟩ := (wedge_coveringDimLe_iff n).1 hn
    exact ⟨⟨n, hX⟩, ⟨n, hY⟩⟩
  · rintro ⟨⟨n₁, hX⟩, ⟨n₂, hY⟩⟩
    exact ⟨max n₁ n₂, (wedge_coveringDimLe_iff (max n₁ n₂)).2
      ⟨hX.mono (le_max_left _ _), hY.mono (le_max_right _ _)⟩⟩

/-- A closed-point wedge is countable-dimensional iff both summands are countable-dimensional. -/
theorem wedge_countableDimensional_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    CountableDimensionalSpace (ClosedPointWedge X Y) ↔
      CountableDimensionalSpace X ∧ CountableDimensionalSpace Y := by
  rw [Homeomorph.countableDimensionalSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))]
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := ClosedPointWedge.isClosed_canonicalBasepoint hY
  have hclL := WedgeAt.isClosedEmbedding_inl (X := X) (x₀ := x₀) hy₀
  have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
  constructor
  · intro _
    exact ⟨countableDimensionalSpace_of_isEmbedding hclL.isEmbedding,
      countableDimensionalSpace_of_isEmbedding hclR.isEmbedding⟩
  · rintro ⟨hXcd, hYcd⟩
    obtain ⟨A, hAcov, hAzd⟩ := hXcd.out
    obtain ⟨B, hBcov, hBzd⟩ := hYcd.out
    let C : ℕ → Set (WedgeAt X Y x₀ y₀) := fun n ↦
      match n with
      | 0 => {WedgeAt.glue}
      | k + 1 => if k % 2 = 0 then WedgeAt.inl '' A (k / 2) else WedgeAt.inr '' B (k / 2)
    refine ⟨C, ?_, fun n ↦ ?_⟩
    · refine eq_univ_of_forall fun z ↦ ?_
      cases z with
      | glue => exact mem_iUnion.2 ⟨0, rfl⟩
      | left x =>
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hAcov ▸ mem_univ x.val)
        refine mem_iUnion.2 ⟨2 * k + 1, ?_⟩
        have hmod : (2 * k) % 2 = 0 := by omega
        have hdiv : (2 * k) / 2 = k := by omega
        change WedgeAt.left x ∈ if (2 * k) % 2 = 0 then WedgeAt.inl '' A ((2 * k) / 2) else _
        simp only [hmod, ↓reduceIte, hdiv]
        exact ⟨x.val, hk, WedgeAt.inl_of_ne x.property⟩
      | right y =>
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hBcov ▸ mem_univ y.val)
        refine mem_iUnion.2 ⟨2 * k + 2, ?_⟩
        have hmod : ¬ (2 * k + 1) % 2 = 0 := by omega
        have hdiv : (2 * k + 1) / 2 = k := by omega
        change WedgeAt.right y ∈
          if (2 * k + 1) % 2 = 0 then _ else WedgeAt.inr '' B ((2 * k + 1) / 2)
        simp only [hmod, ↓reduceIte, hdiv]
        exact ⟨y.val, hk, WedgeAt.inr_of_ne y.property⟩
    · cases n with
      | zero =>
        have _ : Subsingleton (C 0) :=
          ⟨fun a b ↦ Subtype.ext ((mem_singleton_iff.1 a.property).trans
            (mem_singleton_iff.1 b.property).symm)⟩
        infer_instance
      | succ k =>
        by_cases heven : k % 2 = 0
        · have hCeq : C (k + 1) = WedgeAt.inl '' A (k / 2) := by simp only [heven, ↓reduceIte, C]
          have _ : ZeroDimensionalSpace (A (k / 2)) := hAzd (k / 2)
          have hpre : ∀ z : C (k + 1), ∃ x ∈ A (k / 2), WedgeAt.inl x = z.val := fun ⟨z, hz⟩ ↦ by
            rw [hCeq] at hz; exact hz
          let e : A (k / 2) ≃ₜ C (k + 1) :=
            { toFun := fun x ↦ ⟨WedgeAt.inl x.val, hCeq ▸ ⟨x.val, x.property, rfl⟩⟩
              invFun := fun z ↦ ⟨(hpre z).choose, (hpre z).choose_spec.1⟩
              left_inv := fun x ↦ Subtype.ext (WedgeAt.inl_injective (hpre _).choose_spec.2)
              right_inv := fun z ↦ Subtype.ext (hpre z).choose_spec.2
              continuous_toFun :=
                (WedgeAt.continuous_inl.comp continuous_subtypeVal).subtype_mk _
              continuous_invFun := by
                rw [continuous_induced_rng, hclL.isEmbedding.continuous_iff]
                have hcomp : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ∘
                    (fun z : C (k + 1) ↦ (hpre z).choose) = Subtype.val := by
                  funext z; exact (hpre z).choose_spec.2
                change Continuous (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ∘
                  fun z : C (k + 1) ↦ (hpre z).choose)
                rw [hcomp]
                exact continuous_subtypeVal }
          exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance
        · have hCeq : C (k + 1) = WedgeAt.inr '' B (k / 2) := by simp only [heven, ↓reduceIte, C]
          have _ : ZeroDimensionalSpace (B (k / 2)) := hBzd (k / 2)
          have hpre : ∀ z : C (k + 1), ∃ y ∈ B (k / 2), WedgeAt.inr y = z.val := fun ⟨z, hz⟩ ↦ by
            rw [hCeq] at hz; exact hz
          let e : B (k / 2) ≃ₜ C (k + 1) :=
            { toFun := fun y ↦ ⟨WedgeAt.inr y.val, hCeq ▸ ⟨y.val, y.property, rfl⟩⟩
              invFun := fun z ↦ ⟨(hpre z).choose, (hpre z).choose_spec.1⟩
              left_inv := fun y ↦ Subtype.ext (WedgeAt.inr_injective (hpre _).choose_spec.2)
              right_inv := fun z ↦ Subtype.ext (hpre z).choose_spec.2
              continuous_toFun :=
                (WedgeAt.continuous_inr.comp continuous_subtypeVal).subtype_mk _
              continuous_invFun := by
                rw [continuous_induced_rng, hclR.isEmbedding.continuous_iff]
                have hcomp : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ∘
                    (fun z : C (k + 1) ↦ (hpre z).choose) = Subtype.val := by
                  funext z; exact (hpre z).choose_spec.2
                change Continuous (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ∘
                  fun z : C (k + 1) ↦ (hpre z).choose)
                rw [hcomp]
                exact continuous_subtypeVal }
          exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance

/-- Helper gluing separators on `X` and `Y` into a separator on `WedgeAt X Y x₀ y₀`. -/
private theorem wedgeAt_glue_separator {x₀ : X} {y₀ : Y}
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y))
    {A B : Set (WedgeAt X Y x₀ y₀)} [Decidable (WedgeAt.glue ∈ B)] (hAB : Disjoint A B)
    {LX : Set X} {LY : Set Y}
    (hLX : IsPartitionBetween LX
      (if WedgeAt.glue ∈ B then WedgeAt.inl ⁻¹' A else insert x₀ (WedgeAt.inl ⁻¹' A))
      (WedgeAt.inl ⁻¹' B))
    (hLY : IsPartitionBetween LY
      (if WedgeAt.glue ∈ B then WedgeAt.inr ⁻¹' A else insert y₀ (WedgeAt.inr ⁻¹' A))
      (WedgeAt.inr ⁻¹' B)) :
    IsPartitionBetween (WedgeAt.inl '' LX ∪ WedgeAt.inr '' LY) A B := by
  have hclL := WedgeAt.isClosedEmbedding_inl (X := X) (x₀ := x₀) hy₀
  have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
  obtain ⟨hLXc, UX, VX, hUXo, hVXo, hUVX, hAUX, hBVX, hUVLX⟩ := hLX
  obtain ⟨hLYc, UY, VY, hUYo, hVYo, hUVY, hAUY, hBVY, hUVLY⟩ := hLY
  have hglue_side : (x₀ ∈ UX ∧ y₀ ∈ UY ∧ x₀ ∉ VX ∧ y₀ ∉ VY) ∨
      (x₀ ∈ VX ∧ y₀ ∈ VY ∧ x₀ ∉ UX ∧ y₀ ∉ UY) := by
    by_cases hB : WedgeAt.glue ∈ B
    · right
      have hxV : x₀ ∈ VX := hBVX (by change WedgeAt.inl x₀ ∈ B; rwa [WedgeAt.inl_base])
      have hyV : y₀ ∈ VY := hBVY (by change WedgeAt.inr y₀ ∈ B; rwa [WedgeAt.inr_base])
      exact ⟨hxV, hyV, fun hxU ↦ Set.disjoint_left.1 hUVX hxU hxV,
        fun hyU ↦ Set.disjoint_left.1 hUVY hyU hyV⟩
    · left
      have hxU : x₀ ∈ UX := hAUX (by simp [hB])
      have hyU : y₀ ∈ UY := hAUY (by simp [hB])
      exact ⟨hxU, hyU, fun hxV ↦ Set.disjoint_left.1 hUVX hxU hxV,
        fun hyV ↦ Set.disjoint_left.1 hUVY hyU hyV⟩
  refine ⟨(hclL.isClosedMap _ hLXc).union (hclR.isClosedMap _ hLYc),
    WedgeAt.inl '' UX ∪ WedgeAt.inr '' UY, WedgeAt.inl '' VX ∪ WedgeAt.inr '' VY,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rcases hglue_side with ⟨hxU, hyU, _, _⟩ | ⟨_, _, hxU, hyU⟩
    · exact WedgeAt.isOpen_union_image hUXo hUYo hxU hyU
    · exact (WedgeAt.isOpen_image_inl_of_notMem hUXo hxU).union
        (WedgeAt.isOpen_image_inr_of_notMem hUYo hyU)
  · rcases hglue_side with ⟨_, _, hxV, hyV⟩ | ⟨hxV, hyV, _, _⟩
    · exact (WedgeAt.isOpen_image_inl_of_notMem hVXo hxV).union
        (WedgeAt.isOpen_image_inr_of_notMem hVYo hyV)
    · exact WedgeAt.isOpen_union_image hVXo hVYo hxV hyV
  · refine Set.disjoint_left.2 ?_
    rintro z (⟨x, hxU, rfl⟩ | ⟨y, hyU, rfl⟩) (⟨x', hx'V, hEq⟩ | ⟨y', hy'V, hEq⟩)
    · exact Set.disjoint_left.1 hUVX hxU (WedgeAt.inl_injective hEq ▸ hx'V)
    · obtain ⟨rfl, rfl⟩ := WedgeAt.inl_eq_inr_iff.1 hEq.symm
      rcases hglue_side with ⟨_, _, _, hyV⟩ | ⟨_, _, hxU', _⟩
      · exact hyV hy'V
      · exact hxU' hxU
    · obtain ⟨rfl, rfl⟩ := WedgeAt.inl_eq_inr_iff.1 hEq
      rcases hglue_side with ⟨_, _, hxV, _⟩ | ⟨_, _, _, hyU'⟩
      · exact hxV hx'V
      · exact hyU' hyU
    · exact Set.disjoint_left.1 hUVY hyU (WedgeAt.inr_injective hEq ▸ hy'V)
  · intro z hz
    cases z with
    | glue =>
      have hnotB : WedgeAt.glue ∉ B := Set.disjoint_left.1 hAB hz
      exact Or.inl ⟨x₀, hAUX (by simp [hnotB]), WedgeAt.inl_base⟩
    | left x =>
      have hxA : x.val ∈ if WedgeAt.glue ∈ B then WedgeAt.inl (y₀ := y₀) ⁻¹' A
          else insert x₀ (WedgeAt.inl ⁻¹' A) := by
        by_cases hB : WedgeAt.glue ∈ B
        · simp only [hB, ↓reduceIte, ne_eq, mem_preimage, WedgeAt.inl_of_ne x.property,
            Subtype.coe_eta, hz]
        · simp only [hB, ↓reduceIte]
          exact Or.inr (by simpa [WedgeAt.inl_of_ne x.property] using hz)
      exact Or.inl ⟨x.val, hAUX hxA, WedgeAt.inl_of_ne x.property⟩
    | right y =>
      have hyA : y.val ∈ if WedgeAt.glue ∈ B then WedgeAt.inr (x₀ := x₀) ⁻¹' A
          else insert y₀ (WedgeAt.inr ⁻¹' A) := by
        by_cases hB : WedgeAt.glue ∈ B
        · simp only [hB, ↓reduceIte, ne_eq, mem_preimage, WedgeAt.inr_of_ne y.property,
            Subtype.coe_eta, hz]
        · simp only [hB, ↓reduceIte]
          exact Or.inr (by simpa [WedgeAt.inr_of_ne y.property] using hz)
      exact Or.inr ⟨y.val, hAUY hyA, WedgeAt.inr_of_ne y.property⟩
  · intro z hz
    cases z with
    | glue =>
      exact Or.inl ⟨x₀, hBVX (by change WedgeAt.inl x₀ ∈ B; rwa [WedgeAt.inl_base]),
        WedgeAt.inl_base⟩
    | left x =>
      exact Or.inl ⟨x.val, hBVX (by simpa [WedgeAt.inl_of_ne x.property] using hz),
        WedgeAt.inl_of_ne x.property⟩
    | right y =>
      exact Or.inr ⟨y.val, hBVY (by simpa [WedgeAt.inr_of_ne y.property] using hz),
        WedgeAt.inr_of_ne y.property⟩
  · ext z
    cases z with
    | glue =>
      have hxL : x₀ ∉ LX := by
        have h1 : x₀ ∈ UX ∪ VX := by
          rcases hglue_side with ⟨hxU, _, _, _⟩ | ⟨hxV, _, _, _⟩
          · exact Or.inl hxU
          · exact Or.inr hxV
        rw [hUVLX] at h1; exact h1
      have hyL : y₀ ∉ LY := by
        have h1 : y₀ ∈ UY ∪ VY := by
          rcases hglue_side with ⟨_, hyU, _, _⟩ | ⟨_, hyV, _, _⟩
          · exact Or.inl hyU
          · exact Or.inr hyV
        rw [hUVLY] at h1; exact h1
      have hmemL : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∉
          WedgeAt.inl '' LX ∪ WedgeAt.inr '' LY := by
        rintro (⟨x, hx, hEq⟩ | ⟨y, hy, hEq⟩)
        · exact hxL (WedgeAt.inl_injective (hEq.trans WedgeAt.inl_base.symm) ▸ hx)
        · exact hyL (WedgeAt.inr_injective (hEq.trans WedgeAt.inr_base.symm) ▸ hy)
      have hmemUV : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈
          (WedgeAt.inl '' UX ∪ WedgeAt.inr '' UY) ∪
            (WedgeAt.inl '' VX ∪ WedgeAt.inr '' VY) := by
        rcases hglue_side with ⟨hxU, _, _, _⟩ | ⟨hxV, _, _, _⟩
        · exact Or.inl (Or.inl ⟨x₀, hxU, WedgeAt.inl_base⟩)
        · exact Or.inr (Or.inl ⟨x₀, hxV, WedgeAt.inl_base⟩)
      exact iff_of_true hmemUV hmemL
    | left x =>
      have hmemX : x.val ∈ UX ∪ VX ↔ x.val ∉ LX := by
        simpa only [mem_compl_iff] using Set.ext_iff.1 hUVLX x.val
      have hnotR : ∀ S : Set Y, WedgeAt.left x ∉ WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' S := by
        rintro S ⟨y, _, hEq⟩
        exact x.property
          (WedgeAt.inl_eq_inr_iff.1 ((WedgeAt.inl_of_ne x.property).trans hEq.symm)).1
      have hmemI : ∀ S : Set X,
          WedgeAt.left x ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' S ↔ x.val ∈ S := fun S ↦ by
        rw [← WedgeAt.inl_of_ne x.property, WedgeAt.inl_injective.mem_set_image]
      simp only [mem_union, mem_compl_iff, hnotR, or_false, hmemI]
      exact hmemX
    | right y =>
      have hmemY : y.val ∈ UY ∪ VY ↔ y.val ∉ LY := by
        simpa only [mem_compl_iff] using Set.ext_iff.1 hUVLY y.val
      have hnotL : ∀ S : Set X, WedgeAt.right y ∉ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' S := by
        rintro S ⟨x, _, hEq⟩
        exact y.property
          (WedgeAt.inl_eq_inr_iff.1 (hEq.trans (WedgeAt.inr_of_ne y.property).symm)).2
      have hmemI : ∀ S : Set Y,
          WedgeAt.right y ∈ WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' S ↔ y.val ∈ S := fun S ↦ by
        rw [← WedgeAt.inr_of_ne y.property, WedgeAt.inr_injective.mem_set_image]
      simp only [mem_union, mem_compl_iff, hnotL, false_or, hmemI]
      exact hmemY

/-- A closed-point wedge is weakly infinite-dimensional iff both summands are. -/
theorem wedge_weaklyInfiniteDimensional_iff [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    WeaklyInfiniteDimensionalSpace (ClosedPointWedge X Y) ↔
      WeaklyInfiniteDimensionalSpace X ∧ WeaklyInfiniteDimensionalSpace Y := by
  classical
  rw [Homeomorph.weaklyInfiniteDimensionalSpace_iff
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))]
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := ClosedPointWedge.isClosed_canonicalBasepoint hY
  have hclL := WedgeAt.isClosedEmbedding_inl (X := X) (x₀ := x₀) hy₀
  have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
  constructor
  · intro _
    exact ⟨weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hclL,
      weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hclR⟩
  · rintro ⟨_, _⟩
    refine ⟨fun A B hAB ↦ ?_⟩
    let AX : ℕ → Set X := fun n ↦
      if WedgeAt.glue ∈ B n then WedgeAt.inl ⁻¹' A n else insert x₀ (WedgeAt.inl ⁻¹' A n)
    let BX : ℕ → Set X := fun n ↦ WedgeAt.inl ⁻¹' B n
    let AY : ℕ → Set Y := fun n ↦
      if WedgeAt.glue ∈ B n then WedgeAt.inr ⁻¹' A n else insert y₀ (WedgeAt.inr ⁻¹' A n)
    let BY : ℕ → Set Y := fun n ↦ WedgeAt.inr ⁻¹' B n
    have hABX : ∀ n, IsClosed (AX n) ∧ IsClosed (BX n) ∧ Disjoint (AX n) (BX n) := fun n ↦ by
      have hAc : IsClosed (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' A n) :=
        (hAB n).1.preimage WedgeAt.continuous_inl
      have hBc : IsClosed (BX n) := (hAB n).2.1.preimage WedgeAt.continuous_inl
      have hdis : Disjoint (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' A n) (BX n) :=
        (hAB n).2.2.preimage WedgeAt.inl
      by_cases hB : WedgeAt.glue ∈ B n
      · simp only [AX, hB, ↓reduceIte]
        exact ⟨hAc, hBc, hdis⟩
      · simp only [AX, hB, ↓reduceIte]
        refine ⟨hx₀.union hAc, hBc, Set.disjoint_left.2 fun x hx1 hx2 ↦ ?_⟩
        rcases hx1 with rfl | hxA
        · exact hB (by rw [← WedgeAt.inl_base (x₀ := x₀) (y₀ := y₀)]; exact hx2)
        · exact Set.disjoint_left.1 hdis hxA hx2
    have hABY : ∀ n, IsClosed (AY n) ∧ IsClosed (BY n) ∧ Disjoint (AY n) (BY n) := fun n ↦ by
      have hAc : IsClosed (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' A n) :=
        (hAB n).1.preimage WedgeAt.continuous_inr
      have hBc : IsClosed (BY n) := (hAB n).2.1.preimage WedgeAt.continuous_inr
      have hdis : Disjoint (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' A n) (BY n) :=
        (hAB n).2.2.preimage WedgeAt.inr
      by_cases hB : WedgeAt.glue ∈ B n
      · simp only [AY, hB, ↓reduceIte]
        exact ⟨hAc, hBc, hdis⟩
      · simp only [AY, hB, ↓reduceIte]
        refine ⟨hy₀.union hAc, hBc, Set.disjoint_left.2 fun y hy1 hy2 ↦ ?_⟩
        rcases hy1 with rfl | hyA
        · exact hB (by rw [← WedgeAt.inr_base (x₀ := x₀) (y₀ := y₀)]; exact hy2)
        · exact Set.disjoint_left.1 hdis hyA hy2
    obtain ⟨LX, hLX, hLXe⟩ := WeaklyInfiniteDimensionalSpace.out AX BX hABX
    obtain ⟨LY, hLY, hLYe⟩ := WeaklyInfiniteDimensionalSpace.out AY BY hABY
    refine ⟨fun n ↦ WedgeAt.inl '' LX n ∪ WedgeAt.inr '' LY n,
      fun n ↦ wedgeAt_glue_separator hx₀ hy₀ (hAB n).2.2 (hLX n) (hLY n), ?_⟩
    ext z
    simp only [mem_iInter, mem_union, mem_image, mem_empty_iff_false, iff_false, not_forall]
    cases z with
    | glue =>
      obtain ⟨_, UX, VX, _, _, _, hAUX, hBVX, hUVLX⟩ := hLX 0
      obtain ⟨_, UY, VY, _, _, _, hAUY, hBVY, hUVLY⟩ := hLY 0
      refine ⟨0, ?_⟩
      rintro (⟨x, hx, hEq⟩ | ⟨y, hy, hEq⟩)
      · have hxx₀ : x = x₀ := WedgeAt.inl_injective (hEq.trans WedgeAt.inl_base.symm)
        subst hxx₀
        by_cases hB : WedgeAt.glue ∈ B 0
        · have : x₀ ∈ UX ∪ VX :=
            Or.inr (hBVX (by change WedgeAt.inl x₀ ∈ B 0; rwa [WedgeAt.inl_base]))
          rw [hUVLX] at this; exact this hx
        · have : x₀ ∈ UX ∪ VX := Or.inl (hAUX (by simp [AX, hB]))
          rw [hUVLX] at this; exact this hx
      · have hyy₀ : y = y₀ := WedgeAt.inr_injective (hEq.trans WedgeAt.inr_base.symm)
        subst hyy₀
        by_cases hB : WedgeAt.glue ∈ B 0
        · have : y₀ ∈ UY ∪ VY :=
            Or.inr (hBVY (by change WedgeAt.inr y₀ ∈ B 0; rwa [WedgeAt.inr_base]))
          rw [hUVLY] at this; exact this hy
        · have : y₀ ∈ UY ∪ VY := Or.inl (hAUY (by simp [AY, hB]))
          rw [hUVLY] at this; exact this hy
    | left x =>
      have hnot : x.val ∉ ⋂ n, LX n := by rw [hLXe]; exact notMem_empty x.val
      simp only [mem_iInter, not_forall] at hnot
      obtain ⟨n, hn⟩ := hnot
      refine ⟨n, ?_⟩
      rintro (⟨a, ha, hEq⟩ | ⟨b, _, hEq⟩)
      · exact hn (WedgeAt.inl_injective (hEq.trans (WedgeAt.inl_of_ne x.property).symm) ▸ ha)
      · exact x.property
          (WedgeAt.inl_eq_inr_iff.1 ((WedgeAt.inl_of_ne x.property).trans hEq.symm)).1
    | right y =>
      have hnot : y.val ∉ ⋂ n, LY n := by rw [hLYe]; exact notMem_empty y.val
      simp only [mem_iInter, not_forall] at hnot
      obtain ⟨n, hn⟩ := hnot
      refine ⟨n, ?_⟩
      rintro (⟨a, _, hEq⟩ | ⟨b, hb, hEq⟩)
      · exact y.property
          (WedgeAt.inl_eq_inr_iff.1 (hEq.trans (WedgeAt.inr_of_ne y.property).symm)).2
      · exact hn (WedgeAt.inr_injective (hEq.trans (WedgeAt.inr_of_ne y.property).symm) ▸ hb)

/-- If a closed-point wedge embeds in `ℝ`, its left summand embeds in `ℝ`. -/
theorem wedge_embeddableInRealLine_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [EmbeddableInRealLine (ClosedPointWedge X Y)] : EmbeddableInRealLine X := by
  have hW : EmbeddableInRealLine (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint hX) (ClosedPointWedge.canonicalBasepoint hY)) :=
    (Homeomorph.embeddableInRealLine_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1
      inferInstance
  obtain ⟨f, hf⟩ := hW.out
  exact ⟨f ∘ WedgeAt.inl, hf.comp (WedgeAt.isClosedEmbedding_inl
    (ClosedPointWedge.isClosed_canonicalBasepoint hY)).isEmbedding⟩

/-- If a closed-point wedge embeds in `ℝ`, its right summand embeds in `ℝ`. -/
theorem wedge_embeddableInRealLine_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [EmbeddableInRealLine (ClosedPointWedge X Y)] : EmbeddableInRealLine Y := by
  have hW : EmbeddableInRealLine (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint hX) (ClosedPointWedge.canonicalBasepoint hY)) :=
    (Homeomorph.embeddableInRealLine_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1
      inferInstance
  obtain ⟨f, hf⟩ := hW.out
  exact ⟨f ∘ WedgeAt.inr, hf.comp (WedgeAt.isClosedEmbedding_inr
    (ClosedPointWedge.isClosed_canonicalBasepoint hX)).isEmbedding⟩

/-- A closed-point wedge of a nontrivial locally compact space and a nowhere locally compact
space is not homogeneous. -/
theorem wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [LocallyCompactSpace X] [NowhereLocallyCompactSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro hhom
  have hhom' : HomogeneousSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint hX) (ClosedPointWedge.canonicalBasepoint hY)) :=
    (Homeomorph.homogeneousSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hhom
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hy₀ := ClosedPointWedge.isClosed_canonicalBasepoint hY
  obtain ⟨x, hxne⟩ := exists_ne x₀
  obtain ⟨K, hKn, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds x {x₀}ᶜ
    (hx₀.isOpen_compl.mem_nhds hxne)
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKn
  have hUo' : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' U) :=
    WedgeAt.isOpen_image_inl_of_notMem hUo (fun h ↦ hKsub (hUK h) rfl)
  have hKn' : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' K ∈ 𝓝 (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x) :=
    mem_nhds_iff.2 ⟨WedgeAt.inl '' U, image_mono hUK, hUo', ⟨x, hxU, rfl⟩⟩
  obtain ⟨h, hh⟩ := hhom'.out (WedgeAt.inl x) WedgeAt.glue
  have hKglue_n : h '' (WedgeAt.inl '' K) ∈ 𝓝 (WedgeAt.glue : WedgeAt X Y x₀ y₀) := by
    rw [← hh]
    exact h.isOpenMap.image_mem_nhds hKn'
  have hKglue_c : IsCompact (h '' (WedgeAt.inl '' K)) :=
    (hKc.image WedgeAt.continuous_inl).image h.continuous
  have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) y₀
    ⟨WedgeAt.inr ⁻¹' (h '' (WedgeAt.inl '' K)),
      WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
        (by rw [WedgeAt.inr_base]; exact hKglue_n),
      hclR.isCompact_preimage hKglue_c⟩

/-- Swapped-summand local-compactness mismatch non-homogeneity for `ClosedPointWedge`. -/
theorem wedge_not_homogeneous_of_nowhereLocallyCompact_locallyCompact
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [NowhereLocallyCompactSpace X] [Nontrivial Y] [LocallyCompactSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro hhom
  have hhom' : HomogeneousSpace (ClosedPointWedge Y X) :=
    (Homeomorph.homogeneousSpace_iff
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).trans
        (WedgeAt.swapHomeomorph.trans (ClosedPointWedge.equivWedgeAt (X := Y) (Y := X)).symm))).1
      hhom
  exact wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact (X := Y) (Y := X) hhom'

/-- A closed-point wedge of a nontrivial totally disconnected space and a nontrivial connected
space is not homogeneous. -/
theorem wedge_not_homogeneous_of_totallyDisconnected_connected
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [TotallyDisconnectedSpace X] [PreconnectedSpace Y] [Nontrivial Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro hhom
  have hhom' : HomogeneousSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint hX) (ClosedPointWedge.canonicalBasepoint hY)) :=
    (Homeomorph.homogeneousSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hhom
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  obtain ⟨x, hxne⟩ := exists_ne x₀
  obtain ⟨y, hyne⟩ := exists_ne y₀
  obtain ⟨h, hh⟩ := hhom'.out WedgeAt.glue (WedgeAt.left ⟨x, hxne⟩)
  have hconn : IsPreconnected (h '' range (WedgeAt.inr (x₀ := x₀) (y₀ := y₀))) :=
    (isPreconnected_range WedgeAt.continuous_inr).image h h.continuous.continuousOn
  have hproj : IsPreconnected
      (WedgeAt.retractLeft '' (h '' range (WedgeAt.inr (x₀ := x₀) (y₀ := y₀)))) :=
    hconn.image _ WedgeAt.continuous_retractLeft.continuousOn
  have hss := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hproj
  have hmem1 : x ∈ WedgeAt.retractLeft '' (h '' range (WedgeAt.inr (x₀ := x₀) (y₀ := y₀))) :=
    ⟨WedgeAt.left ⟨x, hxne⟩, ⟨WedgeAt.glue, ⟨y₀, WedgeAt.inr_base⟩, hh⟩, rfl⟩
  have hmem2 : WedgeAt.retractLeft (h (WedgeAt.inr y)) ∈
      WedgeAt.retractLeft '' (h '' range (WedgeAt.inr (x₀ := x₀) (y₀ := y₀))) :=
    ⟨h (WedgeAt.inr y), ⟨WedgeAt.inr y, ⟨y, rfl⟩, rfl⟩, rfl⟩
  have hEq : WedgeAt.retractLeft (h (WedgeAt.inr y)) = x := hss hmem2 hmem1
  cases hhy : h (WedgeAt.inr y) with
  | glue =>
    rw [hhy] at hEq
    exact hxne hEq.symm
  | left a =>
    rw [hhy] at hEq
    have ha : a = ⟨x, hxne⟩ := Subtype.ext hEq
    have hEq2 : h (WedgeAt.inr y) = h WedgeAt.glue := by rw [hhy, ha, hh]
    exact hyne (WedgeAt.inr_injective ((h.injective hEq2).trans WedgeAt.inr_base.symm))
  | right b =>
    rw [hhy] at hEq
    exact hxne hEq.symm

/-- Swapped-summand connectedness mismatch non-homogeneity for `ClosedPointWedge`. -/
theorem wedge_not_homogeneous_of_connected_totallyDisconnected
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [PreconnectedSpace X] [Nontrivial X] [Nontrivial Y] [TotallyDisconnectedSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro hhom
  have hhom' : HomogeneousSpace (ClosedPointWedge Y X) :=
    (Homeomorph.homogeneousSpace_iff
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).trans
        (WedgeAt.swapHomeomorph.trans (ClosedPointWedge.equivWedgeAt (X := Y) (Y := X)).symm))).1
      hhom
  exact wedge_not_homogeneous_of_totallyDisconnected_connected (X := Y) (Y := X) hhom'

/-- The closed-point self-wedge of a nontrivial space with a closed point is not rigid. -/
theorem wedge_self_not_rigid [hX : HasClosedPoint X] [Nontrivial X] :
    ¬RigidSpace (ClosedPointWedge X X) := by
  intro hrig
  have hrig' : RigidSpace (WedgeAt X X
      (ClosedPointWedge.canonicalBasepoint hX) (ClosedPointWedge.canonicalBasepoint hX)) :=
    (Homeomorph.rigidSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := X))).1 hrig
  obtain ⟨x, hxne⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  have hid := hrig'.out WedgeAt.swapHomeomorph
  have hpt := congrArg (fun f : WedgeAt X X _ _ ≃ₜ WedgeAt X X _ _ ↦ f (WedgeAt.left ⟨x, hxne⟩)) hid
  cases hpt

end WedgeTransfers

/-! ### Section 2: One-point compactification (`OnePoint X`) -/

section OnePointTransfers

variable {X : Type u} [TopologicalSpace X]

/-- In a regular space, every open neighbourhood of `x` contains an open neighbourhood whose
closure lies inside it. -/
private theorem exists_open_closure_subset_of_regular [RegularSpace X] {x : X} {U : Set X}
    (hUo : IsOpen U) (hxU : x ∈ U) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ closure W ⊆ U := by
  obtain ⟨K, hKn, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hxU)
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.2 hKn,
    (closure_minimal interior_subset hKc).trans hKU⟩

/-- If `X` is Hausdorff, weakly locally compact, and has covering dimension at most `n`, then
`OnePoint X` has covering dimension at most `n`. -/
theorem onePoint_coveringDimLe [T2Space X] [WeaklyLocallyCompactSpace X] {n : ℕ}
    (hX : CoveringDimLe X n) : CoveringDimLe (OnePoint X) n := by
  classical
  have _ : T2Space (OnePoint X) := inferInstance
  have _ : CompactSpace (OnePoint X) := inferInstance
  have _ : RegularSpace (OnePoint X) := inferInstance
  intro m U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hUcov ▸ mem_univ (∞ : OnePoint X))
  obtain ⟨W, hWo, hinfW, hclW⟩ := exists_open_closure_subset_of_regular (hUo i₀) hi₀
  let UX : Fin m → Set X := fun i ↦
    if i = i₀ then ((↑) : X → OnePoint X) ⁻¹' U i
    else (((↑) : X → OnePoint X) ⁻¹' U i) ∩ ((↑) : X → OnePoint X) ⁻¹' (closure W)ᶜ
  have hUXo : ∀ i, IsOpen (UX i) := fun i ↦ by
    by_cases h : i = i₀
    · subst h; simp only [UX, ↓reduceIte]; exact (hUo i).preimage OnePoint.continuous_coe
    · simp only [UX, h, ↓reduceIte]
      exact ((hUo i).preimage OnePoint.continuous_coe).inter
        (isClosed_closure.isOpen_compl.preimage OnePoint.continuous_coe)
  have hUXcov : (⋃ i, UX i) = univ := eq_univ_of_forall fun x ↦ by
    by_cases hxcl : (x : OnePoint X) ∈ closure W
    · exact mem_iUnion.2 ⟨i₀, by simp [UX, hclW hxcl]⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ (x : OnePoint X))
      refine mem_iUnion.2 ⟨i, ?_⟩
      by_cases h : i = i₀
      · subst h; simpa [UX] using hi
      · simp [UX, h, hi, hxcl]
  obtain ⟨VX, hVXo, hVXU, hVXcov, hVXord⟩ := hX m UX hUXo hUXcov
  let V : Fin m → Set (OnePoint X) := fun i ↦
    if i = i₀ then ((↑) '' VX i) ∪ W else (↑) '' VX i
  refine ⟨V, fun i ↦ ?_, ?_, ?_, ?_⟩
  · by_cases h : i = i₀
    · subst h; simp only [V, ↓reduceIte]
      exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ (hVXo i)).union hWo
    · simp only [V, h, ↓reduceIte]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (hVXo i)
  · intro i z hz
    by_cases h : i = i₀
    · subst h
      simp only [V, ↓reduceIte] at hz
      rcases hz with ⟨x, hx, rfl⟩ | hzW
      · have := hVXU i hx
        simpa [UX] using this
      · exact hclW (subset_closure hzW)
    · simp only [V, h, ↓reduceIte] at hz
      obtain ⟨x, hx, rfl⟩ := hz
      have hmem := hVXU i hx
      simp only [UX, h, ↓reduceIte] at hmem
      exact hmem.1
  · refine eq_univ_of_forall fun z ↦ ?_
    induction z using OnePoint.rec with
    | infty => exact mem_iUnion.2 ⟨i₀, by simp [V, hinfW]⟩
    | coe x =>
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hVXcov ▸ mem_univ x)
      refine mem_iUnion.2 ⟨i, ?_⟩
      by_cases h : i = i₀
      · subst h; simp only [V, ↓reduceIte]; exact Or.inl ⟨x, hi, rfl⟩
      · simp only [V, h, ↓reduceIte]; exact ⟨x, hi, rfl⟩
  · intro z
    induction z using OnePoint.rec with
    | infty =>
      have hsub : {i : Fin m | (∞ : OnePoint X) ∈ V i} ⊆ {i₀} := by
        intro i hi
        by_contra hne
        rw [mem_singleton_iff] at hne
        have hi' : (∞ : OnePoint X) ∈ ((↑) : X → OnePoint X) '' VX i := by
          simp only [mem_ofPred_eq, V, hne, ↓reduceIte] at hi
          exact hi
        obtain ⟨x, _, hEq⟩ := hi'
        exact OnePoint.coe_ne_infty x hEq
      exact (ncard_le_ncard hsub (toFinite _)).trans (by simp)
    | coe x =>
      by_cases hxW : (x : OnePoint X) ∈ W
      · have hsub : {i : Fin m | (x : OnePoint X) ∈ V i} ⊆ {i₀} := by
          intro i hi
          by_contra hne
          rw [mem_singleton_iff] at hne
          have hi' : (x : OnePoint X) ∈ ((↑) : X → OnePoint X) '' VX i := by
            simpa only [mem_image, OnePoint.some_eq_iff, exists_eq_right, mem_ofPred_eq, hne,
                ↓reduceIte, V] using hi
          obtain ⟨x', hx', hEq⟩ := hi'
          have hxx' : x' = x := OnePoint.coe_injective hEq
          subst hxx'
          have hmem := hVXU i hx'
          simp only [UX, hne, ↓reduceIte] at hmem
          exact hmem.2 (subset_closure hxW)
        exact (ncard_le_ncard hsub (toFinite _)).trans (by simp)
      · have heq : {i : Fin m | (x : OnePoint X) ∈ V i} = {i : Fin m | x ∈ VX i} := by
          ext i
          by_cases h : i = i₀
          · simp only [h, mem_ofPred_eq, ↓reduceIte, mem_union, mem_image,
              OnePoint.coe_injective.eq_iff, exists_eq_right, hxW, or_false, V]
          · simp only [mem_ofPred_eq, h, ↓reduceIte, mem_image, OnePoint.coe_injective.eq_iff,
              exists_eq_right, V]
        rw [heq]
        exact hVXord x

/-- The one-point compactification of a Hausdorff weakly locally compact space of dimension at most
one has dimension at most one. -/
theorem onePoint_dimAtMostOne [T2Space X] [WeaklyLocallyCompactSpace X] [DimAtMostOneSpace X] :
    DimAtMostOneSpace (OnePoint X) :=
  ⟨onePoint_coveringDimLe DimAtMostOneSpace.out⟩

/-- The one-point compactification of a Hausdorff weakly locally compact finite-dimensional space is
finite-dimensional. -/
theorem onePoint_finiteDimensional [T2Space X] [WeaklyLocallyCompactSpace X]
    [FiniteDimensionalSpace X] : FiniteDimensionalSpace (OnePoint X) :=
  let ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  ⟨n, onePoint_coveringDimLe hn⟩

/-- The one-point compactification of a Hausdorff weakly locally compact weakly
infinite-dimensional space is weakly infinite-dimensional. -/
theorem onePoint_weaklyInfiniteDimensional [T2Space X] [WeaklyLocallyCompactSpace X]
    [WeaklyInfiniteDimensionalSpace X] : WeaklyInfiniteDimensionalSpace (OnePoint X) := by
  classical
  have _ : T2Space (OnePoint X) := inferInstance
  have _ : CompactSpace (OnePoint X) := inferInstance
  have _ : RegularSpace (OnePoint X) := inferInstance
  refine ⟨fun A B hAB ↦ ?_⟩
  have hW_ex : ∀ n, ∃ W : Set (OnePoint X), IsOpen W ∧ (∞ : OnePoint X) ∈ W ∧
      (if (∞ : OnePoint X) ∈ B n then Disjoint (closure W) (A n)
       else Disjoint (closure W) (B n)) := fun n ↦ by
    by_cases hB : (∞ : OnePoint X) ∈ B n
    · have hnotA : (∞ : OnePoint X) ∉ A n := fun hA ↦ Set.disjoint_left.1 (hAB n).2.2 hA hB
      obtain ⟨W, hWo, hinfW, hclW⟩ :=
        exists_open_closure_subset_of_regular (hAB n).1.isOpen_compl hnotA
      refine ⟨W, hWo, hinfW, ?_⟩
      simp only [hB, ↓reduceIte]
      exact Set.disjoint_left.2 fun _ hx hA ↦ hclW hx hA
    · obtain ⟨W, hWo, hinfW, hclW⟩ :=
        exists_open_closure_subset_of_regular (hAB n).2.1.isOpen_compl hB
      refine ⟨W, hWo, hinfW, ?_⟩
      simp only [hB, ↓reduceIte]
      exact Set.disjoint_left.2 fun _ hx hBn ↦ hclW hx hBn
  choose W hWo hinfW hWdisj using hW_ex
  let AX : ℕ → Set X := fun n ↦
    if (∞ : OnePoint X) ∈ B n then ((↑) : X → OnePoint X) ⁻¹' A n
    else ((↑) : X → OnePoint X) ⁻¹' (A n ∪ closure (W n))
  let BX : ℕ → Set X := fun n ↦
    if (∞ : OnePoint X) ∈ B n then ((↑) : X → OnePoint X) ⁻¹' (B n ∪ closure (W n))
    else ((↑) : X → OnePoint X) ⁻¹' B n
  have hABX : ∀ n, IsClosed (AX n) ∧ IsClosed (BX n) ∧ Disjoint (AX n) (BX n) := fun n ↦ by
    have hdisW := hWdisj n
    by_cases hB : (∞ : OnePoint X) ∈ B n
    · simp only [AX, BX, hB, ↓reduceIte] at hdisW ⊢
      exact ⟨(hAB n).1.preimage OnePoint.continuous_coe,
        ((hAB n).2.1.union isClosed_closure).preimage OnePoint.continuous_coe,
        ((hAB n).2.2.union_right hdisW.symm).preimage _⟩
    · simp only [AX, BX, hB, ↓reduceIte] at hdisW ⊢
      exact ⟨((hAB n).1.union isClosed_closure).preimage OnePoint.continuous_coe,
        (hAB n).2.1.preimage OnePoint.continuous_coe,
        ((hAB n).2.2.union_left hdisW).preimage _⟩
  obtain ⟨LX, hLX, hLXe⟩ := WeaklyInfiniteDimensionalSpace.out AX BX hABX
  refine ⟨fun n ↦ (↑) '' LX n, fun n ↦ ?_, ?_⟩
  · obtain ⟨hLXc, UX, VX, hUXo, hVXo, hUVX, hAUX, hBVX, hUVLX⟩ := hLX n
    let U : Set (OnePoint X) :=
      if (∞ : OnePoint X) ∈ B n then (↑) '' UX else ((↑) '' UX) ∪ W n
    let V : Set (OnePoint X) :=
      if (∞ : OnePoint X) ∈ B n then ((↑) '' VX) ∪ W n else (↑) '' VX
    have hUo : IsOpen U := by
      by_cases hB : (∞ : OnePoint X) ∈ B n
      · simp only [U, hB, ↓reduceIte]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ hUXo
      · simp only [U, hB, ↓reduceIte]
        exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ hUXo).union (hWo n)
    have hVo : IsOpen V := by
      by_cases hB : (∞ : OnePoint X) ∈ B n
      · simp only [V, hB, ↓reduceIte]
        exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ hVXo).union (hWo n)
      · simp only [V, hB, ↓reduceIte]; exact OnePoint.isOpenEmbedding_coe.isOpenMap _ hVXo
    have hUV : Disjoint U V := by
      refine Set.disjoint_left.2 fun z hzU hzV ↦ ?_
      by_cases hB : (∞ : OnePoint X) ∈ B n
      · simp only [U, V, hB, ↓reduceIte] at hzU hzV
        obtain ⟨x, hxU, rfl⟩ := hzU
        rcases hzV with ⟨x', hx'V, hEq⟩ | hxW
        · exact Set.disjoint_left.1 hUVX hxU (OnePoint.coe_injective hEq ▸ hx'V)
        · have hxB : x ∈ BX n := by simp only [preimage_union, hB, ↓reduceIte, mem_union,
            mem_preimage, subset_closure hxW, or_true, BX]
          exact Set.disjoint_left.1 hUVX hxU (hBVX hxB)
      · simp only [U, V, hB, ↓reduceIte] at hzU hzV
        obtain ⟨x, hxV, rfl⟩ := hzV
        rcases hzU with ⟨x', hx'U, hEq⟩ | hxW
        · exact Set.disjoint_left.1 hUVX (OnePoint.coe_injective hEq ▸ hx'U) hxV
        · have hxA : x ∈ AX n := by simp only [preimage_union, hB, ↓reduceIte, mem_union,
            mem_preimage, subset_closure hxW, or_true, AX]
          exact Set.disjoint_left.1 hUVX (hAUX hxA) hxV
    have hUVL : U ∪ V = (((↑) : X → OnePoint X) '' LX n)ᶜ := by
      ext z
      induction z using OnePoint.rec with
      | infty =>
        have hnotL : (∞ : OnePoint X) ∉ (↑) '' LX n := by
          rintro ⟨x, _, hEq⟩; exact OnePoint.coe_ne_infty x hEq
        have hmemUV : (∞ : OnePoint X) ∈ U ∪ V := by
          by_cases hB : (∞ : OnePoint X) ∈ B n
          · exact Or.inr (by simp [V, hB, hinfW n])
          · exact Or.inl (by simp [U, hB, hinfW n])
        simp only [hmemUV, mem_compl_iff, hnotL, not_false_eq_true]
      | coe x =>
        have hmemX : x ∈ UX ∪ VX ↔ x ∉ LX n := by
          simpa only [mem_compl_iff] using Set.ext_iff.1 hUVLX x
        have hWsub : (x : OnePoint X) ∈ W n → x ∈ UX ∪ VX := fun hxW ↦ by
          by_cases hB : (∞ : OnePoint X) ∈ B n
          · exact Or.inr (hBVX (by simp [BX, hB, subset_closure hxW]))
          · exact Or.inl (hAUX (by simp [AX, hB, subset_closure hxW]))
        by_cases hB : (∞ : OnePoint X) ∈ B n
        · simp only [U, V, hB, ↓reduceIte, mem_union, mem_compl_iff,
            OnePoint.coe_injective.mem_set_image]
          constructor
          · rintro (hxU | (hxV | hxW))
            · exact hmemX.1 (Or.inl hxU)
            · exact hmemX.1 (Or.inr hxV)
            · exact hmemX.1 (hWsub hxW)
          · intro hxL
            rcases hmemX.2 hxL with hxU | hxV
            · exact Or.inl hxU
            · exact Or.inr (Or.inl hxV)
        · simp only [U, V, hB, ↓reduceIte, mem_union, mem_compl_iff,
            OnePoint.coe_injective.mem_set_image]
          constructor
          · rintro ((hxU | hxW) | hxV)
            · exact hmemX.1 (Or.inl hxU)
            · exact hmemX.1 (hWsub hxW)
            · exact hmemX.1 (Or.inr hxV)
          · intro hxL
            rcases hmemX.2 hxL with hxU | hxV
            · exact Or.inl (Or.inl hxU)
            · exact Or.inr hxV
    have hLc : IsClosed (((↑) : X → OnePoint X) '' LX n) := by
      rw [← isOpen_compl_iff, ← hUVL]
      exact hUo.union hVo
    refine ⟨hLc, U, V, hUo, hVo, hUV, ?_, ?_, hUVL⟩
    · intro z hzA
      induction z using OnePoint.rec with
      | infty =>
        have hnotB : (∞ : OnePoint X) ∉ B n := Set.disjoint_left.1 (hAB n).2.2 hzA
        simp only [hnotB, ↓reduceIte, mem_union, mem_image, OnePoint.coe_ne_infty, and_false,
            exists_false, hinfW n, or_true, U]
      | coe x =>
        by_cases hB : (∞ : OnePoint X) ∈ B n
        · simp only [U, hB, ↓reduceIte]
          exact ⟨x, hAUX (by simp [AX, hB, hzA]), rfl⟩
        · simp only [U, hB, ↓reduceIte]
          exact Or.inl ⟨x, hAUX (by simp [AX, hB, hzA]), rfl⟩
    · intro z hzB
      induction z using OnePoint.rec with
      | infty => simp only [hzB, ↓reduceIte, mem_union, mem_image, OnePoint.coe_ne_infty,
          and_false, exists_false, hinfW n, or_true, V]
      | coe x =>
        by_cases hB : (∞ : OnePoint X) ∈ B n
        · simp only [V, hB, ↓reduceIte]
          exact Or.inl ⟨x, hBVX (by simp [BX, hB, hzB]), rfl⟩
        · simp only [V, hB, ↓reduceIte]
          exact ⟨x, hBVX (by simp [BX, hB, hzB]), rfl⟩
  · ext z
    simp only [mem_iInter, mem_image, mem_empty_iff_false, iff_false, not_forall]
    induction z using OnePoint.rec with
    | infty => exact ⟨0, fun ⟨x, _, hEq⟩ ↦ OnePoint.coe_ne_infty x hEq⟩
    | coe x =>
      have hnot : x ∉ ⋂ n, LX n := by rw [hLXe]; exact notMem_empty x
      simp only [mem_iInter, not_forall] at hnot
      obtain ⟨n, hn⟩ := hnot
      exact ⟨n, fun ⟨x', hx', hEq⟩ ↦ hn (OnePoint.coe_injective hEq ▸ hx')⟩

/-- The one-point compactification is countable-dimensional iff `X` is. -/
theorem onePoint_countableDimensional_iff :
    CountableDimensionalSpace (OnePoint X) ↔ CountableDimensionalSpace X :=
  ⟨fun _ ↦ countableDimensionalSpace_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding,
   fun _ ↦ onePoint_countableDimensional⟩

/-- If `OnePoint X` is punctiform, then `X` is punctiform. -/
theorem onePoint_punctiform_of_onePoint [PunctiformSpace (OnePoint X)] : PunctiformSpace X := by
  refine ⟨fun K hKc hKconn a ha b hb ↦ ?_⟩
  have hsub := PunctiformSpace.out (((↑) : X → OnePoint X) '' K)
    (hKc.image OnePoint.continuous_coe) (hKconn.image _ OnePoint.continuous_coe.continuousOn)
  exact OnePoint.coe_injective (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- If `OnePoint X` embeds in `ℝ`, then `X` embeds in `ℝ`. -/
theorem onePoint_embeddableInRealLine_of_onePoint [EmbeddableInRealLine (OnePoint X)] :
    EmbeddableInRealLine X :=
  let ⟨f, hf⟩ := EmbeddableInRealLine.out (X := OnePoint X)
  ⟨f ∘ ((↑) : X → OnePoint X), hf.comp OnePoint.isOpenEmbedding_coe.isEmbedding⟩

end OnePointTransfers

/-! ### Section 3: Countable power (`ℕ → X`) -/

section PiNatTransfers

variable {X : Type u} [TopologicalSpace X]

/-- A countable power `ℕ → X` is contractible iff `X` is contractible. -/
theorem piNat_contractible_iff : ContractibleSpace (ℕ → X) ↔ ContractibleSpace X :=
  ⟨fun _ ↦ contractible_of_retract
      ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩
      ⟨fun f ↦ f 0, continuous_apply 0⟩ (fun _ ↦ rfl),
   fun _ ↦ piNat_contractible⟩

/-- A countable power `ℕ → X` is punctiform iff `X` is punctiform. -/
theorem piNat_punctiform_iff : PunctiformSpace (ℕ → X) ↔ PunctiformSpace X := by
  refine ⟨fun _ ↦ ⟨fun K hKc hKconn a ha b hb ↦ ?_⟩, fun _ ↦ piNat_punctiform⟩
  have hsub := PunctiformSpace.out ((fun x : X ↦ fun _ : ℕ ↦ x) '' K)
    (hKc.image isEmbedding_const_pi_nat.continuous)
    (hKconn.image _ isEmbedding_const_pi_nat.continuous.continuousOn)
  exact congrFun (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩) 0

/-- Covering dimension passes from `ℕ → X` down to `X` (via the constant-sequence retraction). -/
theorem piNat_coveringDimLe_of_piNat {n : ℕ} (h : CoveringDimLe (ℕ → X) n) : CoveringDimLe X n := by
  intro m U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := h m (fun i ↦ (fun f : ℕ → X ↦ f 0) ⁻¹' U i)
    (fun i ↦ (hUo i).preimage (continuous_apply 0))
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  let diag : X → (ℕ → X) := fun x _ ↦ x
  have hdiag : Continuous diag := continuous_pi fun _ ↦ continuous_id
  refine ⟨fun i ↦ diag ⁻¹' V i, fun i ↦ (hVo i).preimage hdiag, fun i x hx ↦ hVU i hx,
    by rw [← preimage_iUnion, hVcov, preimage_univ], fun x ↦ hVord (diag x)⟩

/-- If `ℕ → X` has dimension at most one, then `X` has dimension at most one. -/
theorem piNat_dimAtMostOne_of_piNat [DimAtMostOneSpace (ℕ → X)] : DimAtMostOneSpace X :=
  ⟨piNat_coveringDimLe_of_piNat DimAtMostOneSpace.out⟩

/-- If `ℕ → X` is finite-dimensional, then `X` is finite-dimensional. -/
theorem piNat_finiteDimensional_of_piNat [FiniteDimensionalSpace (ℕ → X)] :
    FiniteDimensionalSpace X :=
  let ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := ℕ → X)
  ⟨n, piNat_coveringDimLe_of_piNat hn⟩

/-- If `ℕ → X` is countable-dimensional, then `X` is countable-dimensional. -/
theorem piNat_countableDimensional_of_piNat [CountableDimensionalSpace (ℕ → X)] :
    CountableDimensionalSpace X :=
  countableDimensionalSpace_of_isEmbedding isEmbedding_const_pi_nat

/-- If `ℕ → X` is weakly infinite-dimensional, then `X` is weakly infinite-dimensional. -/
theorem piNat_weaklyInfiniteDimensional_of_piNat [WeaklyInfiniteDimensionalSpace (ℕ → X)] :
    WeaklyInfiniteDimensionalSpace X := by
  refine ⟨fun A B hAB ↦ ?_⟩
  let e0 : (ℕ → X) → X := fun f ↦ f 0
  have he0 : Continuous e0 := continuous_apply 0
  let diag : X → (ℕ → X) := fun x _ ↦ x
  have hdiag : Continuous diag := continuous_pi fun _ ↦ continuous_id
  have hAB' : ∀ n, IsClosed (e0 ⁻¹' A n) ∧ IsClosed (e0 ⁻¹' B n) ∧
      Disjoint (e0 ⁻¹' A n) (e0 ⁻¹' B n) := fun n ↦
    ⟨(hAB n).1.preimage he0, (hAB n).2.1.preimage he0, (hAB n).2.2.preimage e0⟩
  obtain ⟨L, hL, hLe⟩ := WeaklyInfiniteDimensionalSpace.out _ _ hAB'
  refine ⟨fun n ↦ diag ⁻¹' L n, fun n ↦ ?_, by rw [← preimage_iInter, hLe]; rfl⟩
  obtain ⟨hLc, U, V, hUo, hVo, hUV, hAU, hBV, hUVL⟩ := hL n
  refine ⟨hLc.preimage hdiag, diag ⁻¹' U, diag ⁻¹' V, hUo.preimage hdiag, hVo.preimage hdiag,
    hUV.preimage diag, fun x hx ↦ hAU hx, fun x hx ↦ hBV hx, ?_⟩
  rw [← preimage_union, hUVL, preimage_compl]

/-- If `ℕ → X` embeds in `ℝ`, then `X` embeds in `ℝ`. -/
theorem piNat_embeddableInRealLine_of_piNat [EmbeddableInRealLine (ℕ → X)] :
    EmbeddableInRealLine X :=
  let ⟨f, hf⟩ := EmbeddableInRealLine.out (X := ℕ → X)
  ⟨f ∘ (fun x : X ↦ fun _ : ℕ ↦ x), hf.comp isEmbedding_const_pi_nat⟩

/-- If `ℕ → X` has a countable dispersion set, then `X` has a countable dispersion set. -/
theorem piNat_hasCountableDispersionSet_of_piNat [HasCountableDispersionSet (ℕ → X)] :
    HasCountableDispersionSet X := by
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := ℕ → X)
  let diag : X → (ℕ → X) := fun x _ ↦ x
  refine ⟨diag ⁻¹' D, hDc.preimage isEmbedding_const_pi_nat.injective, ?_⟩
  intro s hs hsc a ha b hb
  have himg : diag '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact isEmbedding_const_pi_nat.injective
    (hDt _ himg (hsc.image _ isEmbedding_const_pi_nat.continuous.continuousOn)
      ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A Hausdorff space that is not totally path-disconnected admits a closed embedding of the
Hilbert cube into its countable power `ℕ → X`. -/
private theorem exists_closedEmbedding_hilbertCube_piNat [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) :
    ∃ φ : (ℕ → unitInterval) → (ℕ → X), IsClosedEmbedding φ := by
  have hex : ∃ (x y : X), x ≠ y ∧ Joined x y := by
    by_contra hall
    push Not at hall
    exact h ⟨fun x y hxy ↦ by_contra fun hne ↦ hall x y hne hxy⟩
  obtain ⟨x, y, hxy, ⟨p⟩⟩ := hex
  obtain ⟨r, hr_inj, -⟩ := PathLoopErasure.path_contains_injective p hxy
  let φ : (ℕ → unitInterval) → (ℕ → X) := fun f n ↦ r (f n)
  have hφ_cont : Continuous φ := continuous_pi fun n ↦ r.continuous.comp (continuous_apply n)
  have hφ_inj : Injective φ := fun f g hfg ↦ funext fun n ↦ hr_inj (congrFun hfg n)
  exact ⟨φ, hφ_cont.isClosedEmbedding hφ_inj⟩

/-- If `X` is Hausdorff and not totally path-disconnected, then `ℕ → X` is not weakly
infinite-dimensional (the Hilbert cube embeds as a closed subspace). -/
theorem piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) : ¬WeaklyInfiniteDimensionalSpace (ℕ → X) := by
  intro _
  obtain ⟨φ, hφ⟩ := exists_closedEmbedding_hilbertCube_piNat h
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hφ)

/-- If `X` is Hausdorff and not totally path-disconnected, then `ℕ → X` is not
finite-dimensional. -/
theorem piNat_not_finiteDimensional_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) : ¬FiniteDimensionalSpace (ℕ → X) := by
  intro _
  obtain ⟨φ, hφ⟩ := exists_closedEmbedding_hilbertCube_piNat h
  exact not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding hφ)

/-- If `X` is Hausdorff and not totally path-disconnected, then `ℕ → X` does not have dimension at
most one. -/
theorem piNat_not_dimAtMostOne_of_not_totallyPathDisconnected [T2Space X]
    (h : ¬TotallyPathDisconnectedSpace X) : ¬DimAtMostOneSpace (ℕ → X) := by
  intro _
  obtain ⟨φ, hφ⟩ := exists_closedEmbedding_hilbertCube_piNat h
  exact not_dimAtMostOneSpace_hilbertCube (dimAtMostOneSpace_of_isClosedEmbedding hφ)

/-- If `X` is not totally disconnected, then `ℕ → X` does not embed into `ℝ`. -/
theorem piNat_not_embeddableInRealLine_of_not_totallyDisconnected
    (h : ¬TotallyDisconnectedSpace X) : ¬EmbeddableInRealLine (ℕ → X) := by
  intro ⟨f, hf⟩
  have hex : ∃ s : Set X, IsPreconnected s ∧ ¬s.Subsingleton := by
    by_contra hall
    push Not at hall
    exact h ⟨fun s _ hs ↦ hall s hs⟩
  obtain ⟨s, hs, hsnt⟩ := hex
  obtain ⟨x₀, _⟩ := (not_subsingleton_iff.1 hsnt).imp fun _ h ↦ h.1
  let e : X × X → (ℕ → X) := fun p n ↦ match n with
    | 0 => p.1
    | 1 => p.2
    | _ + 2 => x₀
  have he_cont : Continuous e := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ k =>
      cases k with
      | zero => exact continuous_snd
      | succ _ => exact continuous_const
  let r : (ℕ → X) → X × X := fun g ↦ (g 0, g 1)
  have hr_cont : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have he_emb : IsEmbedding e := Function.LeftInverse.isEmbedding (fun ⟨_, _⟩ ↦ rfl) hr_cont he_cont
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.1 hsnt
  let g : X × X → ℝ := f ∘ e
  have hg : IsEmbedding g := hf.comp he_emb
  -- Pick three points in `s ×ˢ s`: `(a, a)`, `(a, b)`, `(b, b)` and use intermediate value on the
  -- complement of the middle value in `s ×ˢ s`.
  have hconn_diff : ∀ v : X × X, IsPreconnected ((s ×ˢ s) \ {v}) := by
    intro ⟨vx, vy⟩
    have ha_ne : a ≠ vx ∨ b ≠ vx := by
      by_contra h1; push Not at h1; exact hab (h1.1.trans h1.2.symm)
    have hb_ne : a ≠ vy ∨ b ≠ vy := by
      by_contra h1; push Not at h1; exact hab (h1.1.trans h1.2.symm)
    obtain ⟨x₁, hx₁s, hx₁ne⟩ : ∃ x₁ ∈ s, x₁ ≠ vx := by
      rcases ha_ne with h1 | h1
      · exact ⟨a, ha, h1⟩
      · exact ⟨b, hb, h1⟩
    obtain ⟨y₁, hy₁s, hy₁ne⟩ : ∃ y₁ ∈ s, y₁ ≠ vy := by
      rcases hb_ne with h1 | h1
      · exact ⟨a, ha, h1⟩
      · exact ⟨b, hb, h1⟩
    have hV : IsPreconnected ({x₁} ×ˢ s) := isPreconnected_singleton.prod hs
    have hH : IsPreconnected (s ×ˢ {y₁}) := hs.prod isPreconnected_singleton
    have hVH : IsPreconnected ({x₁} ×ˢ s ∪ s ×ˢ {y₁}) :=
      hV.union (x₁, y₁) ⟨rfl, hy₁s⟩ ⟨hx₁s, rfl⟩ hH
    have hVH_sub : {x₁} ×ˢ s ∪ s ×ˢ {y₁} ⊆ (s ×ˢ s) \ {(vx, vy)} := by
      rintro ⟨u, w⟩ (⟨rfl, hw⟩ | ⟨hu, rfl⟩)
      · exact ⟨⟨hx₁s, hw⟩, fun hEq ↦ hx₁ne (congrArg Prod.fst hEq)⟩
      · exact ⟨⟨hu, hy₁s⟩, fun hEq ↦ hy₁ne (congrArg Prod.snd hEq)⟩
    have hpt_conn : ∀ p ∈ (s ×ˢ s) \ {(vx, vy)}, ∃ T : Set (X × X),
        IsPreconnected T ∧ (x₁, y₁) ∈ T ∧ p ∈ T ∧
          T ⊆ (s ×ˢ s) \ {(vx, vy)} := by
      rintro ⟨u, w⟩ ⟨⟨hu, hw⟩, hne⟩
      by_cases hux : u ≠ vx
      · refine ⟨({u} ×ˢ s) ∪ ({x₁} ×ˢ s ∪ s ×ˢ {y₁}), ?_, Or.inr (Or.inl ⟨rfl, hy₁s⟩),
          Or.inl ⟨rfl, hw⟩, union_subset ?_ hVH_sub⟩
        · exact (isPreconnected_singleton.prod hs).union (u, y₁)
            ⟨rfl, hy₁s⟩ (Or.inr ⟨hu, rfl⟩) hVH
        · rintro ⟨u', w'⟩ ⟨rfl, hw'⟩
          exact ⟨⟨hu, hw'⟩, fun hEq ↦ hux (congrArg Prod.fst hEq)⟩
      · push Not at hux
        have hwy : w ≠ vy := fun h ↦ hne (Prod.ext hux h)
        refine ⟨(s ×ˢ {w}) ∪ ({x₁} ×ˢ s ∪ s ×ˢ {y₁}), ?_, Or.inr (Or.inl ⟨rfl, hy₁s⟩),
          Or.inl ⟨hu, rfl⟩, union_subset ?_ hVH_sub⟩
        · exact (hs.prod isPreconnected_singleton).union (x₁, w)
            ⟨hx₁s, rfl⟩ (Or.inl ⟨rfl, hw⟩) hVH
        · rintro ⟨u', w'⟩ ⟨hu', rfl⟩
          exact ⟨⟨hu', hw⟩, fun hEq ↦ hwy (congrArg Prod.snd hEq)⟩
    have hunion : (s ×ˢ s) \ {(vx, vy)} =
        ⋃ p : ((s ×ˢ s) \ {(vx, vy)} : Set (X × X)), (hpt_conn p.val p.property).choose := by
      ext q
      simp only [mem_iUnion]
      constructor
      · intro hq
        exact ⟨⟨q, hq⟩, (hpt_conn q hq).choose_spec.2.2.1⟩
      · rintro ⟨p, hqp⟩
        exact (hpt_conn p.val p.property).choose_spec.2.2.2 hqp
    rw [hunion]
    exact isPreconnected_iUnion
      ⟨(x₁, y₁), mem_iInter.2 fun p ↦ (hpt_conn p.val p.property).choose_spec.2.1⟩
      fun p ↦ (hpt_conn p.val p.property).choose_spec.1
  -- Three distinct points in `s ×ˢ s`
  let p₁ : X × X := (a, a)
  let p₂ : X × X := (a, b)
  let p₃ : X × X := (b, b)
  have hp12 : g p₁ ≠ g p₂ := fun hEq ↦ hab (congrArg Prod.snd (hg.injective hEq))
  have hp13 : g p₁ ≠ g p₃ := fun hEq ↦ hab (congrArg Prod.fst (hg.injective hEq))
  have hp23 : g p₂ ≠ g p₃ := fun hEq ↦ hab (congrArg Prod.fst (hg.injective hEq))
  have hmid : ∃ u v w : X × X, u ∈ s ×ˢ s ∧ v ∈ s ×ˢ s ∧ w ∈ s ×ˢ s ∧
      g u < g v ∧ g v < g w := by
    have h1 : p₁ ∈ s ×ˢ s := ⟨ha, ha⟩
    have h2 : p₂ ∈ s ×ˢ s := ⟨ha, hb⟩
    have h3 : p₃ ∈ s ×ˢ s := ⟨hb, hb⟩
    rcases lt_or_gt_of_ne hp12 with h12 | h21 <;>
    rcases lt_or_gt_of_ne hp13 with h13 | h31 <;>
    rcases lt_or_gt_of_ne hp23 with h23 | h32
    · exact ⟨p₁, p₂, p₃, h1, h2, h3, h12, h23⟩
    · exact ⟨p₁, p₃, p₂, h1, h3, h2, h13, h32⟩
    · linarith
    · exact ⟨p₃, p₁, p₂, h3, h1, h2, h31, h12⟩
    · exact ⟨p₂, p₁, p₃, h2, h1, h3, h21, h13⟩
    · linarith
    · exact ⟨p₂, p₃, p₁, h2, h3, h1, h23, h31⟩
    · exact ⟨p₃, p₂, p₁, h3, h2, h1, h32, h21⟩
  obtain ⟨u, v, w, hu, hv, hw, huv, hvw⟩ := hmid
  have himg : IsPreconnected (g '' ((s ×ˢ s) \ {v})) :=
    (hconn_diff v).image g hg.continuous.continuousOn
  have hv_mem : g v ∈ g '' ((s ×ˢ s) \ {v}) :=
    himg.ordConnected.out ⟨u, ⟨hu, fun hEq ↦ huv.ne (congrArg g hEq)⟩, rfl⟩
      ⟨w, ⟨hw, fun hEq ↦ hvw.ne' (congrArg g hEq)⟩, rfl⟩ ⟨huv.le, hvw.le⟩
  obtain ⟨z, ⟨_, hzv⟩, hgz⟩ := hv_mem
  exact hzv (hg.injective hgz)

/-- If `X` is not totally disconnected, then `ℕ → X` has no countable dispersion set. -/
theorem piNat_not_hasCountableDispersionSet_of_not_totallyDisconnected
    (h : ¬TotallyDisconnectedSpace X) : ¬HasCountableDispersionSet (ℕ → X) := by
  intro hcds
  obtain ⟨D, hDc, hDt⟩ := hcds.exists_set
  have hex : ∃ s : Set X, IsPreconnected s ∧ ¬s.Subsingleton := by
    by_contra hall
    push Not at hall
    exact h ⟨fun s _ hs ↦ hall s hs⟩
  obtain ⟨s, hs, hsnt⟩ := hex
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.1 hsnt
  let code : (ℕ → Bool) → (ℕ → X) := fun c n ↦ if c n then a else b
  have hcode_inj : Injective code := fun c₁ c₂ hEq ↦ funext fun n ↦ by
    have hn := congrFun hEq n
    cases h1 : c₁ n <;> cases h2 : c₂ n
    · rfl
    · simp only [code, h1, h2, Bool.false_eq_true, ↓reduceIte] at hn
      exact absurd hn.symm hab
    · simp only [code, h1, h2, ↓reduceIte, Bool.false_eq_true] at hn
      exact absurd hn hab
    · rfl
  have hunc : ¬(univ : Set (ℕ → Bool)).Countable := by
    intro hc
    obtain ⟨g, hg⟩ := hc.exists_eq_range ⟨fun _ ↦ false, trivial⟩
    let d : ℕ → Bool := fun n ↦ !(g n n)
    have hd : d ∈ range g := hg ▸ trivial
    obtain ⟨k, hk⟩ := hd
    have hkk : g k k = !g k k := congrFun hk k
    cases h : g k k <;> simp [h] at hkk
  let tail : (ℕ → X) → (ℕ → X) := fun f n ↦ f (n + 1)
  have hDtail : (tail '' D).Countable := hDc.image tail
  have hex_c : ∃ c : ℕ → Bool, code c ∉ tail '' D := by
    by_contra hall
    push Not at hall
    exact hunc ((hDtail.preimage hcode_inj).mono fun c _ ↦ hall c)
  obtain ⟨c, hc⟩ := hex_c
  let ι : X → (ℕ → X) := fun x n ↦ match n with
    | 0 => x
    | k + 1 => code c k
  have hι_cont : Continuous ι := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_id
    | succ _ => exact continuous_const
  have hsub : ι '' s ⊆ Dᶜ := by
    rintro _ ⟨x, _, rfl⟩ hmem
    exact hc ⟨ι x, hmem, funext fun k ↦ rfl⟩
  have hss := hDt _ hsub (hs.image ι hι_cont.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
  exact hab (congrFun hss 0)

end PiNatTransfers

/-! ### Section 4: General covering-dimension engines -/

section DimensionEngines

open TopologyByExample.SequentialInverseLimit

/-- Iterated bonding map `Y m → Y n` for `n ≤ m` in a sequential inverse system. -/
private def bondMap {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    (f : ∀ n, C(Y (n + 1), Y n)) (n m : ℕ) (hnm : n ≤ m) : C(Y m, Y n) :=
  Nat.leRecOn hnm (fun {k} g ↦ g.comp (f k)) (ContinuousMap.id (Y n))

private theorem bondMap_projection {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    (f : ∀ n, C(Y (n + 1), Y n)) (n m : ℕ) (hnm : n ≤ m) (x : Limit f) :
    bondMap f n m hnm (projection f m x) = projection f n x := by
  induction m, hnm using Nat.le_induction with
  | base =>
    simp only [bondMap, Nat.leRecOn_self, ContinuousMap.id_apply]
  | succ m hnm ih =>
    simp only [bondMap, Nat.leRecOn_succ hnm, ContinuousMap.comp_apply, bonding_projection]
    exact ih

/-- Helper: in a sequential inverse limit, every finite open cylinder is equal to the preimage of
an open set at a single coordinate `N`. -/
private theorem cylinder_eq_preimage_projection {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    (f : ∀ n, C(Y (n + 1), Y n)) (s : Finset ℕ) (U : ∀ n, Set (Y n))
    (hU : ∀ n ∈ s, IsOpen (U n)) :
    ∃ (N : ℕ) (W : Set (Y N)), IsOpen W ∧ cylinder f s U = projection f N ⁻¹' W := by
  let N : ℕ := s.sup id
  let W : Set (Y N) := ⋂ n : s, bondMap f n.val N (Finset.le_sup (f := id) n.property) ⁻¹' U n.val
  have hWo : IsOpen W := isOpen_iInter_of_finite fun n : s ↦
    (hU n.val n.property).preimage
      (bondMap f n.val N (Finset.le_sup (f := id) n.property)).continuous
  refine ⟨N, W, hWo, ?_⟩
  ext x
  simp only [mem_cylinder, mem_preimage, W, mem_iInter]
  constructor
  · intro hx ⟨n, hn⟩
    rw [bondMap_projection f n N (Finset.le_sup (f := id) hn) x]
    exact hx n hn
  · intro hx n hn
    have := hx ⟨n, hn⟩
    rwa [bondMap_projection f n N (Finset.le_sup (f := id) hn) x] at this

/-- A sequential inverse limit of compact Hausdorff spaces of covering dimension at most `d` has
covering dimension at most `d`. -/
theorem sequentialInverseLimit_coveringDimLe {Y : ℕ → Type*} [∀ n, TopologicalSpace (Y n)]
    [∀ n, CompactSpace (Y n)] [∀ n, T2Space (Y n)]
    (f : ∀ n, C(Y (n + 1), Y n)) {d : ℕ} (hdim : ∀ n, CoveringDimLe (Y n) d) :
    CoveringDimLe (Limit f) d := by
  classical
  have _ : CompactSpace (Limit f) := inferInstance
  intro m U hUo hUcov
  have hpt : ∀ x : Limit f, ∃ (i : Fin m) (n : ℕ) (W : Set (Y n)),
      IsOpen W ∧ x ∈ projection f n ⁻¹' W ∧ projection f n ⁻¹' W ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ x)
    obtain ⟨S, ⟨s, G, hGo, rfl⟩, hxS, hSU⟩ :=
      (isTopologicalBasis_cylinders f).exists_subset_of_mem_open hi (hUo i)
    obtain ⟨n, W, hWo, hSeq⟩ := cylinder_eq_preimage_projection f s G hGo
    rw [hSeq] at hxS hSU
    exact ⟨i, n, W, hWo, hxS, hSU⟩
  choose idx npt Wpt hWpto hxWpt hWptU using hpt
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Limit f ↦ projection f (npt x) ⁻¹' Wpt x)
    (fun x ↦ (hWpto x).preimage (projection f (npt x)).continuous)
    (fun x _ ↦ mem_iUnion.2 ⟨x, hxWpt x⟩)
  let N : ℕ := t.sup npt
  let O : Fin m → Set (Y N) := fun i ↦
    ⋃ (x : t) (_ : idx x.val = i),
      bondMap f (npt x.val) N (Finset.le_sup (f := npt) x.property) ⁻¹' Wpt x.val
  have hOo : ∀ i, IsOpen (O i) := fun i ↦
    isOpen_iUnion fun x : t ↦ isOpen_iUnion fun _ ↦
      (hWpto x.val).preimage
        (bondMap f (npt x.val) N (Finset.le_sup (f := npt) x.property)).continuous
  have hOsub : ∀ i, projection f N ⁻¹' O i ⊆ U i := by
    intro i z hz
    simp only [mem_preimage, O, mem_iUnion, exists_prop] at hz
    obtain ⟨x, rfl, hzx⟩ := hz
    rw [bondMap_projection] at hzx
    exact hWptU x.val hzx
  let K : Set (Y N) := range (projection f N)
  have hKc : IsClosed K := by
    dsimp only [K]
    rw [← image_univ]
    exact (isCompact_univ.image (projection f N).continuous).isClosed
  have hKcov : (⋃ i : Fin m, (Subtype.val ⁻¹' O i : Set K)) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨z, hz⟩ := y.property
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (ht (mem_univ z))
    refine mem_iUnion.2 ⟨idx x, ?_⟩
    change y.val ∈ O (idx x)
    rw [← hz]
    simp only [O, mem_iUnion, exists_prop]
    refine ⟨⟨x, hxt⟩, rfl, ?_⟩
    change bondMap f (npt x) N (Finset.le_sup (f := npt) hxt) (projection f N z) ∈ Wpt x
    rwa [bondMap_projection]
  have hKdim : CoveringDimLe K d :=
    coveringDimLe_of_isClosedEmbedding hKc.isClosedEmbedding_subtypeVal (hdim N)
  obtain ⟨VK, hVKo, hVKsub, hVKcov, hVKord⟩ :=
    hKdim m (fun i ↦ Subtype.val ⁻¹' O i) (fun i ↦ (hOo i).preimage continuous_subtypeVal) hKcov
  let q : Limit f → K := fun z ↦ ⟨projection f N z, ⟨z, rfl⟩⟩
  have hq : Continuous q := (projection f N).continuous.subtype_mk _
  refine ⟨fun i ↦ q ⁻¹' VK i, fun i ↦ (hVKo i).preimage hq, fun i z hz ↦ hOsub i (hVKsub i hz),
    by rw [← preimage_iUnion, hVKcov, preimage_univ], fun z ↦ hVKord (q z)⟩

/-- Private structure for the inductive countable sum theorem for zero-dimensionality. -/
private structure ClosedPair (X : Type u) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

/-- Inductive extension step across a closed zero-dimensional Lindelöf subset of a normal space. -/
private theorem extend_closedPair_zd {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (p : ClosedPair X) {D : Set X} (hDc : IsClosed D) [LindelofSpace D] [ZeroDimensionalSpace D] :
    ∃ q : ClosedPair X, p.left ⊆ interior q.left ∧ p.right ⊆ interior q.right ∧
      D ⊆ interior q.left ∪ interior q.right := by
  let U : Fin 2 → Set D := ![Subtype.val ⁻¹' p.rightᶜ, Subtype.val ⁻¹' p.leftᶜ]
  have hUo : ∀ i, IsOpen (U i) := by
    intro i; fin_cases i
    · exact p.closed_right.isOpen_compl.preimage continuous_subtypeVal
    · exact p.closed_left.isOpen_compl.preimage continuous_subtypeVal
  have hUcov : (⋃ i, U i) = univ := eq_univ_of_forall fun y ↦ by
    by_cases hy : y.val ∈ p.right
    · exact mem_iUnion.2 ⟨1, fun hyL ↦ Set.disjoint_left.1 p.disjoint hyL hy⟩
    · exact mem_iUnion.2 ⟨0, hy⟩
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := zeroDimensional_lindelof_coveringDimLe_zero (X := D)
    2 U hUo hUcov
  have hdisj01 : Disjoint (V 0) (V 1) := by
    refine Set.disjoint_left.2 fun y hy0 hy1 ↦ ?_
    have hsub : ({0, 1} : Set (Fin 2)) ⊆ {i : Fin 2 | y ∈ V i} := by
      rintro i (rfl | rfl) <;> assumption
    have h2 : ({0, 1} : Set (Fin 2)).ncard = 2 := ncard_pair (by decide)
    have hle := hVord y
    have hge := ncard_le_ncard hsub (toFinite _)
    omega
  have hV0c : IsClosed (V 0) := by
    have heq : (V 0)ᶜ = V 1 := by
      ext y
      constructor
      · intro hy0
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov ▸ mem_univ y)
        fin_cases i
        · exact (hy0 hi).elim
        · exact hi
      · intro hy1 hy0
        exact Set.disjoint_left.1 hdisj01 hy0 hy1
    rw [← isOpen_compl_iff, heq]
    exact hVo 1
  have hV1c : IsClosed (V 1) := by
    have heq : (V 1)ᶜ = V 0 := by
      ext y
      constructor
      · intro hy1
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov ▸ mem_univ y)
        fin_cases i
        · exact hi
        · exact (hy1 hi).elim
      · intro hy0 hy1
        exact Set.disjoint_left.1 hdisj01 hy0 hy1
    rw [← isOpen_compl_iff, heq]
    exact hVo 0
  let L : Set X := p.left ∪ (Subtype.val '' V 0)
  let R : Set X := p.right ∪ (Subtype.val '' V 1)
  have hL : IsClosed L := p.closed_left.union (hDc.isClosedEmbedding_subtypeVal.isClosedMap _ hV0c)
  have hR : IsClosed R := p.closed_right.union (hDc.isClosedEmbedding_subtypeVal.isClosedMap _ hV1c)
  have hdisLR : Disjoint L R := by
    refine Set.disjoint_left.2 fun x hxL hxR ↦ ?_
    rcases hxL with hxL | ⟨y, hy0, rfl⟩ <;> rcases hxR with hxR | ⟨z, hz1, hEq⟩
    · exact Set.disjoint_left.1 p.disjoint hxL hxR
    · have hzU : z ∈ U 1 := hVU 1 hz1
      exact hzU (hEq ▸ hxL)
    · have hyU : y ∈ U 0 := hVU 0 hy0
      exact hyU hxR
    · exact Set.disjoint_left.1 hdisj01 hy0 (Subtype.ext hEq ▸ hz1)
  obtain ⟨G, H, hGo, hHo, hLG, hRH, hGH⟩ := normal_separation hL hR hdisLR
  obtain ⟨G', hG'o, hLG', hG'G⟩ := normal_exists_closure_subset hL hGo hLG
  obtain ⟨H', hH'o, hRH', hH'H⟩ := normal_exists_closure_subset hR hHo hRH
  refine ⟨⟨closure G', closure H', isClosed_closure, isClosed_closure,
    hGH.mono hG'G hH'H⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLG'.trans hG'o.subset_interior_closure)
  · exact subset_union_left.trans (hRH'.trans hH'o.subset_interior_closure)
  · intro x hxD
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov ▸ mem_univ (⟨x, hxD⟩ : D))
    fin_cases i
    · exact Or.inl (hG'o.subset_interior_closure (hLG' (Or.inr ⟨⟨x, hxD⟩, hi, rfl⟩)))
    · exact Or.inr (hH'o.subset_interior_closure (hRH' (Or.inr ⟨⟨x, hxD⟩, hi, rfl⟩)))

/-- Countable sum theorem for zero-dimensionality in a second-countable regular `T₁` space:
a countable union of closed zero-dimensional subspaces is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable_isClosed_union {X : Type u} [TopologicalSpace X]
    [SecondCountableTopology X] [RegularSpace X] [T1Space X]
    (D : ℕ → Set X) (hDc : ∀ n, IsClosed (D n)) (hDcov : (⋃ n, D n) = univ)
    (hDzd : ∀ n, ZeroDimensionalSpace (D n)) : ZeroDimensionalSpace X := by
  classical
  have _ : LindelofSpace X := inferInstance
  have _ : NormalSpace X := inferInstance
  have hsep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
    intro A B hA hB hAB
    choose next hnext using fun (n : ℕ) (p : ClosedPair X) ↦
      have _ : ZeroDimensionalSpace (D n) := hDzd n
      extend_closedPair_zd p (hDc n)
    let S : ℕ → ClosedPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
    have hstep : ∀ n : ℕ, (S n).left ⊆ interior (S (n + 1)).left ∧
        (S n).right ⊆ interior (S (n + 1)).right ∧
        D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := fun n ↦ hnext n (S n)
    have hmonoL : Monotone (fun n ↦ (S n).left) :=
      monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
    have hmonoR : Monotone (fun n ↦ (S n).right) :=
      monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
    let U : Set X := ⋃ n, interior (S n).left
    let V : Set X := ⋃ n, interior (S n).right
    have hUV : Disjoint U V := by
      refine Set.disjoint_left.2 fun x hxU hxV ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.1 hxU
      obtain ⟨m, hm⟩ := mem_iUnion.1 hxV
      exact (S (max n m)).disjoint.le_bot
        ⟨hmonoL (le_max_left _ _) (interior_subset hn),
          hmonoR (le_max_right _ _) (interior_subset hm)⟩
    have hfull : U ∪ V = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hDcov ▸ mem_univ x)
      rcases (hstep n).2.2 hn with h | h
      · exact Or.inl (mem_iUnion.2 ⟨n + 1, h⟩)
      · exact Or.inr (mem_iUnion.2 ⟨n + 1, h⟩)
    have hcomp : Uᶜ = V := by
      ext x
      have hf : x ∈ U ∪ V := hfull ▸ mem_univ x
      exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
    have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.2 ⟨1, (hstep 0).2.1 hx⟩
    refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩,
      fun x hx ↦ mem_iUnion.2 ⟨1, (hstep 0).1 hx⟩, hUV.mono_right hBU⟩
    rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hU ↦ ?_
  obtain ⟨V, hV, hxV, hVU⟩ := hsep {x} Uᶜ isClosed_singleton hU.isClosed_compl (by simpa using hx)
  refine ⟨V, hV, hxV rfl, fun y hy ↦ by_contra fun hyU ↦ hVU.le_bot ⟨hy, hyU⟩⟩

/-- Helper: in a separable metric space `X`, any zero-dimensional subspace `S ⊆ ⋃ i, U i` is
covered by pairwise-disjoint open sets `G i ⊆ U i` of `X`. -/
private theorem metric_open_disjoint_cover_of_zd_subset {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] {m : ℕ} {S : Set X} [ZeroDimensionalSpace S]
    (U : Fin m → Set X) (hUo : ∀ i, IsOpen (U i)) (hSU : S ⊆ ⋃ i, U i) :
    ∃ G : Fin m → Set X, (∀ i, IsOpen (G i)) ∧ Pairwise (Disjoint on G) ∧
      (∀ i, G i ⊆ U i) ∧ S ⊆ ⋃ i, G i := by
  classical
  have hcovS : (⋃ i : Fin m, (Subtype.val ⁻¹' U i : Set S)) = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hSU y.property)
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨W', hW'o, hW'sub, hW'cov, hW'ord⟩ := zeroDimensional_lindelof_coveringDimLe_zero (X := S)
    m (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_subtypeVal) hcovS
  have hW'disj : Pairwise (Disjoint on W') := by
    intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
    have hsub : ({i₁, i₂} : Set (Fin m)) ⊆ {i : Fin m | y ∈ W' i} := by
      rintro i (rfl | rfl) <;> assumption
    have h2 : ({i₁, i₂} : Set (Fin m)).ncard = 2 := ncard_pair hne
    have hle := hW'ord y
    have hge := ncard_le_ncard hsub (toFinite _)
    omega
  let W : Fin m → Set X := fun i ↦ Subtype.val '' W' i
  let G : Fin m → Set X := fun i ↦
    if (W i).Nonempty then
      U i ∩ ⋂ (j : Fin m) (_ : j ≠ i) (_ : (W j).Nonempty),
        {x : X | Metric.infDist x (W i) < Metric.infDist x (W j)}
    else ∅
  refine ⟨G, fun i ↦ ?_, ?_, fun i ↦ ?_, ?_⟩
  · by_cases hne : (W i).Nonempty
    · simp only [G, hne, ↓reduceIte]
      exact (hUo i).inter (isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun _ ↦
        isOpen_iInter_of_finite fun _ ↦
          isOpen_lt (Metric.continuous_infDist_pt _) (Metric.continuous_infDist_pt _))
    · simp only [ne_eq, hne, ↓reduceIte, isOpen_empty, G]
  · intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    by_cases h1 : (W i₁).Nonempty
    · by_cases h2 : (W i₂).Nonempty
      · simp only [G, h1, h2, ↓reduceIte] at hx₁ hx₂
        have hlt1 : Metric.infDist x (W i₁) < Metric.infDist x (W i₂) :=
          mem_iInter.1 (mem_iInter.1 (mem_iInter.1 hx₁.2 i₂) hne.symm) h2
        have hlt2 : Metric.infDist x (W i₂) < Metric.infDist x (W i₁) :=
          mem_iInter.1 (mem_iInter.1 (mem_iInter.1 hx₂.2 i₁) hne) h1
        exact lt_asymm hlt1 hlt2
      · simp only [ne_eq, h2, ↓reduceIte, mem_empty_iff_false, G] at hx₂
    · simp only [ne_eq, h1, ↓reduceIte, mem_empty_iff_false, G] at hx₁
  · by_cases hne : (W i).Nonempty
    · simp only [G, hne, ↓reduceIte]; exact inter_subset_left
    · simp only [ne_eq, hne, ↓reduceIte, empty_subset, G]
  · intro x hxS
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hW'cov ▸ mem_univ (⟨x, hxS⟩ : S))
    have hxWi : x ∈ W i := ⟨⟨x, hxS⟩, hi, rfl⟩
    have hWine : (W i).Nonempty := ⟨x, hxWi⟩
    refine mem_iUnion.2 ⟨i, ?_⟩
    simp only [G, hWine, ↓reduceIte]
    refine ⟨hW'sub i hi, mem_iInter.2 fun j ↦ mem_iInter.2 fun hji ↦ mem_iInter.2 fun hWjne ↦ ?_⟩
    have hzero : Metric.infDist x (W i) = 0 := Metric.infDist_zero_of_mem hxWi
    change Metric.infDist x (W i) < Metric.infDist x (W j)
    rw [hzero]
    obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 (hW'o i)
    have hxO : x ∈ O := by
      have : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hi
      exact this
    have hnotcl : x ∉ closure (W j) := by
      intro hcl
      obtain ⟨z, hzO, ⟨y, hyj, rfl⟩⟩ := mem_closure_iff.1 hcl O hOo hxO
      have hyi : y ∈ W' i := by rw [← hOpre]; exact hzO
      exact Set.disjoint_left.1 (hW'disj hji.symm) hyi hyj
    exact (Metric.infDist_pos_iff_notMem_closure hWjne).1 hnotcl

/-- If a separable metric space is a union of two zero-dimensional subspaces, it has covering
dimension at most `1`. -/
theorem dimAtMostOne_of_union_two_zeroDimensional {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] (S₁ S₂ : Set X) (hcov : S₁ ∪ S₂ = univ)
    [ZeroDimensionalSpace S₁] [ZeroDimensionalSpace S₂] : DimAtMostOneSpace X := by
  classical
  refine ⟨fun m U hUo hUcov ↦ ?_⟩
  obtain ⟨G₁, hG₁o, hG₁disj, hG₁U, hS₁G₁⟩ :=
    metric_open_disjoint_cover_of_zd_subset (S := S₁) U hUo (by rw [hUcov]; exact subset_univ _)
  obtain ⟨G₂, hG₂o, hG₂disj, hG₂U, hS₂G₂⟩ :=
    metric_open_disjoint_cover_of_zd_subset (S := S₂) U hUo (by rw [hUcov]; exact subset_univ _)
  refine ⟨fun i ↦ G₁ i ∪ G₂ i, fun i ↦ (hG₁o i).union (hG₂o i),
    fun i ↦ union_subset (hG₁U i) (hG₂U i), ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases (show x ∈ S₁ ∪ S₂ by rw [hcov]; trivial) with hx1 | hx2
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hS₁G₁ hx1)
      exact mem_iUnion.2 ⟨i, Or.inl hi⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hS₂G₂ hx2)
      exact mem_iUnion.2 ⟨i, Or.inr hi⟩
  · intro x
    have hsub : {i : Fin m | x ∈ G₁ i ∪ G₂ i} ⊆ {i : Fin m | x ∈ G₁ i} ∪ {i : Fin m | x ∈ G₂ i} :=
      fun _ h ↦ h
    have h1 : {i : Fin m | x ∈ G₁ i}.ncard ≤ 1 := by
      refine (Set.ncard_le_one_iff (hs := toFinite _)).2 fun {i₁ i₂} h₁ h₂ ↦ ?_
      by_contra hne
      exact Set.disjoint_left.1 (hG₁disj hne) h₁ h₂
    have h2 : {i : Fin m | x ∈ G₂ i}.ncard ≤ 1 := by
      refine (Set.ncard_le_one_iff (hs := toFinite _)).2 fun {i₁ i₂} h₁ h₂ ↦ ?_
      by_contra hne
      exact Set.disjoint_left.1 (hG₂disj hne) h₁ h₂
    exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_union_le _ _).trans (by omega))

/-- Every separable metric space with small inductive dimension at most `1` decomposes as a union
of two zero-dimensional subspaces. -/
theorem exists_two_zeroDimensional_cover_of_ind_le_one {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] [hdim : HasSmallInductiveDimensionLE X 1] :
    ∃ S₁ S₂ : Set X, S₁ ∪ S₂ = univ ∧ ZeroDimensionalSpace S₁ ∧ ZeroDimensionalSpace S₂ := by
  classical
  cases hdim with
  | succ _ B hBbas hBfr =>
    obtain ⟨B₁, hB₁c, -, hB₁bas⟩ := TopologicalSpace.exists_countable_basis X
    let P : Set (Set X × Set X) :=
      {p | p.1 ∈ B₁ ∧ p.2 ∈ B₁ ∧ ∃ U ∈ B, p.1 ⊆ U ∧ U ⊆ p.2}
    have hPc : P.Countable :=
      (hB₁c.prod hB₁c).mono (show P ⊆ B₁ ×ˢ B₁ from fun _ hp ↦ ⟨hp.1, hp.2.1⟩)
    have _ : Countable P := hPc.to_subtype
    let pick : P → Set X := fun p ↦ p.property.2.2.choose
    have hpick_spec : ∀ p : P, pick p ∈ B ∧ p.val.1 ⊆ pick p ∧ pick p ⊆ p.val.2 :=
      fun p ↦ p.property.2.2.choose_spec
    let B₀ : Set (Set X) := range pick
    have hB₀sub : B₀ ⊆ B := by rintro _ ⟨p, rfl⟩; exact (hpick_spec p).1
    have hB₀c : B₀.Countable := countable_range pick
    have hB₀bas : IsTopologicalBasis B₀ :=
      isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hBbas.isOpen (hB₀sub hU))
        fun x W hxW hWo ↦ by
        obtain ⟨V₂, hV₂B₁, hxV₂, hV₂W⟩ := hB₁bas.exists_subset_of_mem_open hxW hWo
        obtain ⟨U, hUB, hxU, hUV₂⟩ :=
          hBbas.exists_subset_of_mem_open hxV₂ (hB₁bas.isOpen hV₂B₁)
        obtain ⟨V₁, hV₁B₁, hxV₁, hV₁U⟩ :=
          hB₁bas.exists_subset_of_mem_open hxU (hBbas.isOpen hUB)
        let p : P := ⟨(V₁, V₂), hV₁B₁, hV₂B₁, U, hUB, hV₁U, hUV₂⟩
        exact ⟨pick p, ⟨p, rfl⟩, (hpick_spec p).2.1 hxV₁, (hpick_spec p).2.2.trans hV₂W⟩
    let F : Set X := ⋃ U ∈ B₀, frontier U
    let Z : Set X := Fᶜ
    have hZzd : ZeroDimensionalSpace Z := by
      rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
      refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun z W hzW hWo ↦ ?_
      obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hWo
      have hzO : z.val ∈ O := by
        have : z ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hzW
        exact this
      obtain ⟨U, hUB₀, hzU, hUO⟩ := hB₀bas.exists_subset_of_mem_open hzO hOo
      have hUo : IsOpen U := hB₀bas.isOpen hUB₀
      refine ⟨Subtype.val ⁻¹' U, ⟨?_, hUo.preimage continuous_subtypeVal⟩, hzU,
        fun y hy ↦ hOpre ▸ hUO hy⟩
      have heq : (Subtype.val ⁻¹' U : Set Z) = Subtype.val ⁻¹' (closure U) := by
        ext y
        simp only [mem_preimage]
        refine ⟨fun hy ↦ subset_closure hy, fun hy ↦ ?_⟩
        by_contra hnot
        have hfr : y.val ∈ frontier U := ⟨hy, by rwa [hUo.interior_eq]⟩
        exact y.property (mem_iUnion₂.2 ⟨U, hUB₀, hfr⟩)
      rw [heq]
      exact isClosed_closure.preimage continuous_subtypeVal
    have hFzd : ZeroDimensionalSpace F := by
      rcases B₀.eq_empty_or_nonempty with hB₀e | hB₀ne
      · have hFe : F = ∅ := by simp only [hB₀e, mem_empty_iff_false, iUnion_of_empty, iUnion_empty,
          F]
        have _ : IsEmpty F := ⟨fun ⟨y, hy⟩ ↦ by rw [hFe] at hy; exact hy⟩
        infer_instance
      · obtain ⟨enum, henum⟩ := hB₀c.exists_eq_range hB₀ne
        let D : ℕ → Set F := fun n ↦ Subtype.val ⁻¹' frontier (enum n)
        refine zeroDimensionalSpace_of_countable_isClosed_union D
          (fun n ↦ isClosed_frontier.preimage continuous_subtypeVal) ?_ fun n ↦ ?_
        · refine eq_univ_of_forall fun y ↦ ?_
          obtain ⟨U, hUB₀, hyU⟩ := mem_iUnion₂.1 y.property
          rw [henum] at hUB₀
          obtain ⟨n, rfl⟩ := hUB₀
          exact mem_iUnion.2 ⟨n, hyU⟩
        · have hmem : enum n ∈ B := hB₀sub (henum.symm ▸ mem_range_self n)
          have _ : ZeroDimensionalSpace (frontier (enum n)) := hBfr (enum n) hmem
          let ι : D n → frontier (enum n) := fun y ↦ ⟨y.val.val, y.property⟩
          have hι : IsInducing ι := by
            have hcomp : (Subtype.val : frontier (enum n) → X) ∘ ι =
                (Subtype.val : F → X) ∘ (Subtype.val : D n → F) := rfl
            exact (IsInducing.subtypeVal (t := frontier (enum n))).of_comp_iff.1
              (by rw [hcomp]; exact IsInducing.subtypeVal.comp IsInducing.subtypeVal)
          exact zeroDimensionalSpace_of_isInducing hι
    exact ⟨F, Z, union_compl_self F, hFzd, hZzd⟩

/-- Every separable metric space with small inductive dimension at most `1` has covering dimension
at most `1`. -/
theorem dimAtMostOne_of_smallInductiveDimensionLE_one {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] [HasSmallInductiveDimensionLE X 1] : DimAtMostOneSpace X := by
  obtain ⟨S₁, S₂, hcov, h1, h2⟩ := exists_two_zeroDimensional_cover_of_ind_le_one (X := X)
  exact dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ hcov

/-- Adjoining a single closed point to a separable metric space that is a union of two
zero-dimensional subspaces yields a union of two zero-dimensional subspaces. -/
theorem exists_two_zeroDimensional_cover_insert_point {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] (p : X)
    (hcompl : ∃ S₁ S₂ : Set ({x : X // x ≠ p}),
      S₁ ∪ S₂ = univ ∧ ZeroDimensionalSpace S₁ ∧ ZeroDimensionalSpace S₂) :
    ∃ T₁ T₂ : Set X, T₁ ∪ T₂ = univ ∧ ZeroDimensionalSpace T₁ ∧ ZeroDimensionalSpace T₂ := by
  obtain ⟨S₁, S₂, hcov, h1, h2⟩ := hcompl
  let T₁ : Set X := insert p (Subtype.val '' S₁)
  let T₂ : Set X := Subtype.val '' S₂
  have hTcov : T₁ ∪ T₂ = univ := eq_univ_of_forall fun x ↦ by
    by_cases hxp : x = p
    · subst hxp; exact Or.inl (Or.inl rfl)
    · rcases (show (⟨x, hxp⟩ : {z : X // z ≠ p}) ∈ S₁ ∪ S₂ by rw [hcov]; trivial) with h | h
      · exact Or.inl (Or.inr ⟨⟨x, hxp⟩, h, rfl⟩)
      · exact Or.inr ⟨⟨x, hxp⟩, h, rfl⟩
  have hT₂ : ZeroDimensionalSpace T₂ := by
    have hmem : ∀ y : T₂, ∃ z ∈ S₂, z.val = y.val := fun y ↦ y.property
    let ι : T₂ → S₂ := fun y ↦ ⟨(hmem y).choose, (hmem y).choose_spec.1⟩
    have hι : IsInducing ι := by
      have hcomp : ((Subtype.val : {z : X // z ≠ p} → X) ∘ (Subtype.val : S₂ → _)) ∘ ι =
          Subtype.val := by
        funext y; exact (hmem y).choose_spec.2
      have hind : IsInducing ((Subtype.val : {z : X // z ≠ p} → X) ∘ (Subtype.val : S₂ → _)) :=
        (IsInducing.induced _).comp IsInducing.subtypeVal
      exact (hind.of_comp_iff (f := ι)).1 (by rw [hcomp]; exact IsInducing.subtypeVal)
    exact zeroDimensionalSpace_of_isInducing hι
  have hT₁ : ZeroDimensionalSpace T₁ := by
    let D : ℕ → Set T₁ := fun n ↦
      match n with
      | 0 => {y : T₁ | y.val = p}
      | k + 1 => {y : T₁ | (1 : ℝ) / ((k : ℝ) + 1) ≤ dist y.val p}
    refine zeroDimensionalSpace_of_countable_isClosed_union D (fun n ↦ ?_) ?_ fun n ↦ ?_
    · cases n with
      | zero => exact isClosed_eq continuous_subtypeVal continuous_const
      | succ k => exact isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const)
    · refine eq_univ_of_forall fun y ↦ ?_
      by_cases hyp : y.val = p
      · exact mem_iUnion.2 ⟨0, hyp⟩
      · obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.2 hyp)
        exact mem_iUnion.2 ⟨k + 1, hk.le⟩
    · cases n with
      | zero =>
        have _ : Subsingleton (D 0) :=
          ⟨fun a b ↦ Subtype.ext (Subtype.ext (a.property.trans b.property.symm))⟩
        infer_instance
      | succ k =>
        have hne : ∀ y : D (k + 1), y.val.val ≠ p := fun y hp ↦ by
          have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
          have hle : 1 / ((k : ℝ) + 1) ≤ dist y.val.val p := y.property
          rw [hp, dist_self] at hle
          linarith
        have hmemS₁ : ∀ y : D (k + 1), ∃ z ∈ S₁, z.val = y.val.val := fun y ↦ by
          rcases y.val.property with hp | ⟨z, hz, hEq⟩
          · exact (hne y hp).elim
          · exact ⟨z, hz, hEq⟩
        let ι : D (k + 1) → S₁ := fun y ↦ ⟨(hmemS₁ y).choose, (hmemS₁ y).choose_spec.1⟩
        have hι : IsInducing ι := by
          have hcomp : ((Subtype.val : {z : X // z ≠ p} → X) ∘ (Subtype.val : S₁ → _)) ∘ ι =
              (Subtype.val : T₁ → X) ∘ (Subtype.val : D (k + 1) → T₁) := by
            funext y; exact (hmemS₁ y).choose_spec.2
          have hind : IsInducing ((Subtype.val : {z : X // z ≠ p} → X) ∘ (Subtype.val : S₁ → _)) :=
            (IsInducing.induced _).comp IsInducing.subtypeVal
          exact (hind.of_comp_iff (f := ι)).1
            (by rw [hcomp]; exact IsInducing.subtypeVal.comp IsInducing.subtypeVal)
        exact zeroDimensionalSpace_of_isInducing hι
  exact ⟨T₁, T₂, hTcov, hT₁, hT₂⟩

/-- A union of two closed subspaces of a separable metric space, each decomposing into two
zero-dimensional subspaces, also decomposes into two zero-dimensional subspaces. -/
theorem exists_two_zeroDimensional_cover_union_two_isClosed {X : Type u} [MetricSpace X]
    [SecondCountableTopology X] {A B : Set X} (hBc : IsClosed B) (hAB : A ∪ B = univ)
    (hA : ∃ A₁ A₂ : Set A, A₁ ∪ A₂ = univ ∧ ZeroDimensionalSpace A₁ ∧ ZeroDimensionalSpace A₂)
    (hB : ∃ B₁ B₂ : Set B, B₁ ∪ B₂ = univ ∧ ZeroDimensionalSpace B₁ ∧ ZeroDimensionalSpace B₂) :
    ∃ T₁ T₂ : Set X, T₁ ∪ T₂ = univ ∧ ZeroDimensionalSpace T₁ ∧ ZeroDimensionalSpace T₂ := by
  obtain ⟨A₁, A₂, hAcov, hA1, hA2⟩ := hA
  obtain ⟨B₁, B₂, hBcov, hB1, hB2⟩ := hB
  have hmerge : ∀ (P : Set A) (Q : Set B), ZeroDimensionalSpace P → ZeroDimensionalSpace Q →
      ZeroDimensionalSpace (((Subtype.val '' P) \ B) ∪ (Subtype.val '' Q) : Set X) := by
    intro P Q _ _
    let S : Set X := ((Subtype.val '' P) \ B) ∪ (Subtype.val '' Q)
    by_cases hBne : B.Nonempty
    · let D : ℕ → Set S := fun n ↦
        match n with
        | 0 => {y : S | y.val ∈ B}
        | k + 1 => {y : S | (1 : ℝ) / ((k : ℝ) + 1) ≤ Metric.infDist y.val B}
      refine zeroDimensionalSpace_of_countable_isClosed_union D (fun n ↦ ?_) ?_ fun n ↦ ?_
      · cases n with
        | zero => exact hBc.preimage continuous_subtypeVal
        | succ k =>
          exact isClosed_le continuous_const
            (Metric.continuous_infDist_pt B |>.comp continuous_subtypeVal)
      · refine eq_univ_of_forall fun y ↦ ?_
        by_cases hyB : y.val ∈ B
        · exact mem_iUnion.2 ⟨0, hyB⟩
        · have hpos : 0 < Metric.infDist y.val B := (hBc.notMem_iff_infDist_pos hBne).1 hyB
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
          exact mem_iUnion.2 ⟨k + 1, hk.le⟩
      · cases n with
        | zero =>
          have hmemQ : ∀ y : D 0, ∃ q ∈ Q, q.val = y.val.val := fun y ↦ by
            rcases y.val.property with ⟨_, hnotB⟩ | ⟨q, hq, hEq⟩
            · exact (hnotB y.property).elim
            · exact ⟨q, hq, hEq⟩
          let ι : D 0 → Q := fun y ↦ ⟨(hmemQ y).choose, (hmemQ y).choose_spec.1⟩
          have hι : IsInducing ι := by
            have hcomp : ((Subtype.val : B → X) ∘ (Subtype.val : Q → B)) ∘ ι =
                (Subtype.val : S → X) ∘ (Subtype.val : D 0 → S) := by
              funext y; exact (hmemQ y).choose_spec.2
            have hind : IsInducing ((Subtype.val : B → X) ∘ (Subtype.val : Q → B)) :=
              IsInducing.subtypeVal.comp IsInducing.subtypeVal
            exact (hind.of_comp_iff (f := ι)).1
              (by rw [hcomp]; exact IsInducing.subtypeVal.comp IsInducing.subtypeVal)
          exact zeroDimensionalSpace_of_isInducing hι
        | succ k =>
          have hmemP : ∀ y : D (k + 1), ∃ p ∈ P, p.val = y.val.val := fun y ↦ by
            have hnotB : y.val.val ∉ B := fun hyB ↦ by
              have h0 : Metric.infDist y.val.val B = 0 := Metric.infDist_zero_of_mem hyB
              have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ Metric.infDist y.val.val B := y.property
              have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
              linarith
            rcases y.val.property with ⟨⟨p, hp, hEq⟩, _⟩ | ⟨q, _, hEq⟩
            · exact ⟨p, hp, hEq⟩
            · exact (hnotB (hEq ▸ q.property)).elim
          let ι : D (k + 1) → P := fun y ↦ ⟨(hmemP y).choose, (hmemP y).choose_spec.1⟩
          have hι : IsInducing ι := by
            have hcomp : ((Subtype.val : A → X) ∘ (Subtype.val : P → A)) ∘ ι =
                (Subtype.val : S → X) ∘ (Subtype.val : D (k + 1) → S) := by
              funext y; exact (hmemP y).choose_spec.2
            have hind : IsInducing ((Subtype.val : A → X) ∘ (Subtype.val : P → A)) :=
              IsInducing.subtypeVal.comp IsInducing.subtypeVal
            exact (hind.of_comp_iff (f := ι)).1
              (by rw [hcomp]; exact IsInducing.subtypeVal.comp IsInducing.subtypeVal)
          exact zeroDimensionalSpace_of_isInducing hι
    · have hmemP : ∀ y : S, ∃ p ∈ P, p.val = y.val := fun y ↦ by
        rcases y.property with ⟨⟨p, hp, hEq⟩, _⟩ | ⟨q, _, _⟩
        · exact ⟨p, hp, hEq⟩
        · exact (hBne ⟨q.val, q.property⟩).elim
      let ι : S → P := fun y ↦ ⟨(hmemP y).choose, (hmemP y).choose_spec.1⟩
      have hι : IsInducing ι := by
        have hcomp : ((Subtype.val : A → X) ∘ (Subtype.val : P → A)) ∘ ι = Subtype.val := by
          funext y; exact (hmemP y).choose_spec.2
        have hind : IsInducing ((Subtype.val : A → X) ∘ (Subtype.val : P → A)) :=
          IsInducing.subtypeVal.comp IsInducing.subtypeVal
        exact (hind.of_comp_iff (f := ι)).1 (by rw [hcomp]; exact IsInducing.subtypeVal)
      exact zeroDimensionalSpace_of_isInducing hι
  refine ⟨((Subtype.val '' A₁) \ B) ∪ (Subtype.val '' B₁),
    ((Subtype.val '' A₂) \ B) ∪ (Subtype.val '' B₂), ?_, hmerge A₁ B₁ hA1 hB1, hmerge A₂ B₂ hA2 hB2⟩
  refine eq_univ_of_forall fun x ↦ ?_
  by_cases hxB : x ∈ B
  · rcases (show (⟨x, hxB⟩ : B) ∈ B₁ ∪ B₂ by rw [hBcov]; trivial) with h1 | h2
    · exact Or.inl (Or.inr ⟨⟨x, hxB⟩, h1, rfl⟩)
    · exact Or.inr (Or.inr ⟨⟨x, hxB⟩, h2, rfl⟩)
  · have hxA : x ∈ A := (show x ∈ A ∪ B by rw [hAB]; trivial).resolve_right hxB
    rcases (show (⟨x, hxA⟩ : A) ∈ A₁ ∪ A₂ by rw [hAcov]; trivial) with h1 | h2
    · exact Or.inl (Or.inl ⟨⟨⟨x, hxA⟩, h1, rfl⟩, hxB⟩)
    · exact Or.inr (Or.inl ⟨⟨⟨x, hxA⟩, h2, rfl⟩, hxB⟩)

end DimensionEngines

end TopologyByExample.PolishSpaces
