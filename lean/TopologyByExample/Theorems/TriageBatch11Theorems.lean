/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Triage batch 11 theorems

Formalizations resolving binary operator transfer candidates from open-problem triage batch 11:

* `TopologyByExample.sum_pSpace_reflects_left` and
  `TopologyByExample.sum_pSpace_reflects_right`: disjoint sum unconditionally reflects being a
  P-space to both summands.
* `TopologyByExample.wedge_baireSpace`: the closed-point wedge sum preserves being a Baire space.
* `TopologyByExample.wedge_countableExtent`: the closed-point wedge sum preserves countable extent.
* `TopologyByExample.wedge_closedDiscreteContinuum_reflects`: the closed-point wedge sum reflects
  having a closed discrete subset of cardinality at least `𝔠` to at least one summand.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

/-! ### Disjoint sum `P`-space reflection -/

/-- Disjoint sum unconditionally reflects being a P-space to the left summand. -/
theorem sum_pSpace_reflects_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (h : PSpace (X ⊕ Y)) : PSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨S, hSo, hSc, rfl⟩ := hs
  have hG : IsGδ (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) := by
    have heq : (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) =
        (range (Sum.inl : X → X ⊕ Y)) ∩ ⋂ U ∈ S, (Sum.inl '' U) := by
      ext z
      cases z with
      | inl x => simp [Sum.inl_injective.mem_set_image]
      | inr y => simp
    rw [heq]
    refine IsOpenEmbedding.inl.isOpen_range.isGδ.inter ?_
    exact IsGδ.biInter hSc fun U hUS ↦ (IsOpenEmbedding.inl.isOpenMap U (hSo U hUS)).isGδ
  have hopen : IsOpen (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) := h.isOpen_of_isGδ _ hG
  have hpre : Sum.inl ⁻¹' (Sum.inl '' (⋂₀ S) : Set (X ⊕ Y)) = ⋂₀ S :=
    Sum.inl_injective.preimage_image _
  exact hpre ▸ hopen.preimage continuous_inl

/-- Disjoint sum unconditionally reflects being a P-space to the right summand. -/
theorem sum_pSpace_reflects_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (h : PSpace (X ⊕ Y)) : PSpace Y := by
  have h' : PSpace (Y ⊕ X) :=
    (TopologyByExample.Homeomorph.pSpace_iff (Homeomorph.sumComm X Y)).1 h
  exact sum_pSpace_reflects_left (X := Y) (Y := X) h'

/-! ### Closed-point wedge transfers -/

private theorem wedgeAt_baireSpace {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y))
    [BaireSpace X] [BaireSpace Y] : BaireSpace (WedgeAt X Y x₀ y₀) := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo hVne
  let L : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inl '' ({x₀}ᶜ : Set X)
  let R : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inr '' ({y₀}ᶜ : Set Y)
  have hL_open_map : ∀ W : Set X, IsOpen W → x₀ ∉ W → IsOpen (WedgeAt.inl '' W :
      Set (WedgeAt X Y x₀ y₀)) := by
    intro W hWo hxW
    rw [WedgeAt.isOpen_iff]
    refine ⟨by simpa [WedgeAt.inl_injective.preimage_image] using hWo, ?_⟩
    simp [WedgeAt.inr_preimage_image_inl, hxW]
  have hR_open_map : ∀ W : Set Y, IsOpen W → y₀ ∉ W → IsOpen (WedgeAt.inr '' W :
      Set (WedgeAt X Y x₀ y₀)) := by
    intro W hWo hyW
    rw [WedgeAt.isOpen_iff]
    refine ⟨?_, by simpa [WedgeAt.inr_injective.preimage_image] using hWo⟩
    have hpre : WedgeAt.inl ⁻¹' (WedgeAt.inr '' W : Set (WedgeAt X Y x₀ y₀)) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y hyW' hxy
      have ⟨_, hy0⟩ := WedgeAt.inl_eq_inr_iff.1 hxy.symm
      exact hyW (hy0 ▸ hyW')
    rw [hpre]
    exact isOpen_empty
  by_cases hVL : (V ∩ L).Nonempty
  · have hopen_n : ∀ n, IsOpen ((WedgeAt.inl ⁻¹' U n) ∩ ({x₀}ᶜ : Set X)) := fun n ↦
      ((hUo n).preimage WedgeAt.continuous_inl).inter hx₀.isOpen_compl
    have hdense_n : ∀ n, Dense ((WedgeAt.inl ⁻¹' U n) ∩ ({x₀}ᶜ : Set X) ∪ {x₀}) := by
      intro n
      rw [dense_iff_inter_open]
      intro W hWo hWne
      by_cases hxW : x₀ ∈ W
      · exact ⟨x₀, hxW, Or.inr rfl⟩
      · have hW' : IsOpen (WedgeAt.inl '' W : Set (WedgeAt X Y x₀ y₀)) := hL_open_map W hWo hxW
        obtain ⟨z, ⟨x, hxW', rfl⟩, hzU⟩ :=
          (dense_iff_inter_open.1 (hUd n)) _ hW' (hWne.image _)
        exact ⟨x, hxW', Or.inl ⟨hzU, fun h ↦ hxW (h ▸ hxW')⟩⟩
    have hopen_n' : ∀ n, IsOpen (WedgeAt.inl ⁻¹' U n ∪ {x₀}) ∨ True := fun _ ↦ Or.inr trivial
    -- Apply Baire property directly on the open subspace `{x₀}ᶜ ⊆ X`
    have : BaireSpace ({x₀}ᶜ : Set X) := hx₀.isOpen_compl.baireSpace
    let fL : ({x₀}ᶜ : Set X) → WedgeAt X Y x₀ y₀ := fun x ↦ WedgeAt.inl x.val
    have hfL_cont : Continuous fL := WedgeAt.continuous_inl.comp continuous_subtypeVal
    have hfL_open : ∀ W : Set ({x₀}ᶜ : Set X), IsOpen W → IsOpen (fL '' W) := by
      intro W hWo
      obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.1 hWo
      have hsub_eq : fL '' (Subtype.val ⁻¹' W₀) = WedgeAt.inl '' (W₀ ∩ {x₀}ᶜ) := by
        ext z
        simp only [mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
          Subtype.exists, fL]
        tauto
      rw [hsub_eq]
      exact hL_open_map (W₀ ∩ {x₀}ᶜ) (hW₀o.inter hx₀.isOpen_compl) (fun h ↦ h.2 rfl)
    have hpre_open : ∀ n, IsOpen (fL ⁻¹' U n) := fun n ↦ (hUo n).preimage hfL_cont
    have hpre_dense : ∀ n, Dense (fL ⁻¹' U n) := by
      intro n
      rw [dense_iff_inter_open]
      intro W hWo hWne
      obtain ⟨z, ⟨x, hxW, rfl⟩, hzU⟩ :=
        (dense_iff_inter_open.1 (hUd n)) _ (hfL_open W hWo) (hWne.image _)
      exact ⟨x, hxW, hzU⟩
    have hd := dense_iInter_of_isOpen hpre_open hpre_dense
    have hVpre_ne : (fL ⁻¹' V).Nonempty := by
      obtain ⟨_, hv, x, hx0, rfl⟩ := hVL
      exact ⟨⟨x, hx0⟩, hv⟩
    obtain ⟨x, hxV, hxU⟩ := (dense_iff_inter_open.1 hd) _ (hVo.preimage hfL_cont) hVpre_ne
    exact ⟨fL x, hxV, by simpa using hxU⟩
  · by_cases hVR : (V ∩ R).Nonempty
    · have : BaireSpace ({y₀}ᶜ : Set Y) := hy₀.isOpen_compl.baireSpace
      let fR : ({y₀}ᶜ : Set Y) → WedgeAt X Y x₀ y₀ := fun y ↦ WedgeAt.inr y.val
      have hfR_cont : Continuous fR := WedgeAt.continuous_inr.comp continuous_subtypeVal
      have hfR_open : ∀ W : Set ({y₀}ᶜ : Set Y), IsOpen W → IsOpen (fR '' W) := by
        intro W hWo
        obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.1 hWo
        have hsub_eq : fR '' (Subtype.val ⁻¹' W₀) = WedgeAt.inr '' (W₀ ∩ {y₀}ᶜ) := by
          ext z
          simp only [mem_image, mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
            Subtype.exists, fR]
          tauto
        rw [hsub_eq]
        exact hR_open_map (W₀ ∩ {y₀}ᶜ) (hW₀o.inter hy₀.isOpen_compl) (fun h ↦ h.2 rfl)
      have hpre_open : ∀ n, IsOpen (fR ⁻¹' U n) := fun n ↦ (hUo n).preimage hfR_cont
      have hpre_dense : ∀ n, Dense (fR ⁻¹' U n) := by
        intro n
        rw [dense_iff_inter_open]
        intro W hWo hWne
        obtain ⟨z, ⟨y, hyW, rfl⟩, hzU⟩ :=
          (dense_iff_inter_open.1 (hUd n)) _ (hfR_open W hWo) (hWne.image _)
        exact ⟨y, hyW, hzU⟩
      have hd := dense_iInter_of_isOpen hpre_open hpre_dense
      have hVpre_ne : (fR ⁻¹' V).Nonempty := by
        obtain ⟨_, hv, y, hy0, rfl⟩ := hVR
        exact ⟨⟨y, hy0⟩, hv⟩
      obtain ⟨y, hyV, hyU⟩ := (dense_iff_inter_open.1 hd) _ (hVo.preimage hfR_cont) hVpre_ne
      exact ⟨fR y, hyV, by simpa using hyU⟩
    · have hVeq : V = {WedgeAt.glue} := by
        ext z
        cases z with
        | glue =>
          simp only [mem_singleton_iff, iff_true]
          obtain ⟨w, hw⟩ := hVne
          cases w with
          | glue => exact hw
          | left x =>
            exact (hVL ⟨WedgeAt.left x, hw, x.val, x.property, WedgeAt.inl_of_ne x.property⟩).elim
          | right y =>
            exact (hVR ⟨WedgeAt.right y, hw, y.val, y.property, WedgeAt.inr_of_ne y.property⟩).elim
        | left x =>
          simp only [mem_singleton_iff, reduceCtorEq, iff_false]
          intro hx
          exact hVL ⟨WedgeAt.left x, hx, x.val, x.property, WedgeAt.inl_of_ne x.property⟩
        | right y =>
          simp only [mem_singleton_iff, reduceCtorEq, iff_false]
          intro hy
          exact hVR ⟨WedgeAt.right y, hy, y.val, y.property, WedgeAt.inr_of_ne y.property⟩
      have hglue : ∀ n, (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈ U n := by
        intro n
        obtain ⟨z, hzV, hzU⟩ := (dense_iff_inter_open.1 (hUd n)) V hVo hVne
        rw [hVeq, mem_singleton_iff] at hzV
        exact hzV ▸ hzU
      exact ⟨WedgeAt.glue, hVeq ▸ rfl, mem_iInter.2 hglue⟩

/-- The closed-point wedge sum unconditionally preserves being a Baire space. -/
theorem wedge_baireSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : BaireSpace X) (hY : BaireSpace Y) : BaireSpace (ClosedPointWedge X Y) := by
  let _ := hX
  let _ := hY
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    have hb : BaireSpace (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) :=
      wedgeAt_baireSpace (ClosedPointWedge.isClosed_canonicalBasepoint h.1)
        (ClosedPointWedge.isClosed_canonicalBasepoint h.2)
    exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.baireSpace
  · refine ⟨fun U hUo hUd ↦ ?_⟩
    rw [dense_iff_inter_open]
    intro V hVo ⟨w, hwV⟩
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    have hwU : ∀ n, w ∈ U n := fun n ↦ by
      obtain ⟨z, _, hzU⟩ := (dense_iff_inter_open.1 (hUd n)) V hVo ⟨w, hwV⟩
      exact Subsingleton.elim z w ▸ hzU
    exact ⟨w, hwV, mem_iInter.2 hwU⟩

/-- The closed-point wedge sum unconditionally preserves countable extent. -/
theorem wedge_countableExtent {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hY : ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set (ClosedPointWedge X Y), ¬ s.Countable → ∃ z, AccPt z (𝓟 s) := by
  intro s hs
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
    let s' : Set (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) := e '' s
    have hs' : ¬ s'.Countable := fun hc ↦ hs (hc.preimage e.injective |> fun h1 ↦
      h1.mono (subset_preimage_image e s))
    have hcov : s' ⊆ WedgeAt.inl '' (WedgeAt.inl ⁻¹' s') ∪
        WedgeAt.inr '' (WedgeAt.inr ⁻¹' s') := by
      intro z hz
      have h1 : z ∈ Set.univ := trivial
      rw [← WedgeAt.range_inl_union_range_inr] at h1
      rcases h1 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact Or.inl ⟨x, hz, rfl⟩
      · exact Or.inr ⟨y, hz, rfl⟩
    have hor : ¬ (WedgeAt.inl ⁻¹' s').Countable ∨ ¬ (WedgeAt.inr ⁻¹' s').Countable := by
      by_contra hboth
      push Not at hboth
      exact hs' (((hboth.1.image _).union (hboth.2.image _)).mono hcov)
    rcases hor with hL | hR
    · obtain ⟨x, hx⟩ := hX _ hL
      refine ⟨e.symm (WedgeAt.inl x), ?_⟩
      rw [accPt_iff_nhds] at hx ⊢
      intro U hU
      have hU' : (e.symm ∘ WedgeAt.inl) ⁻¹' U ∈ 𝓝 x :=
        (e.symm.continuous.comp WedgeAt.continuous_inl).continuousAt.preimage_mem_nhds hU
      obtain ⟨x', ⟨hx'U, hx's⟩, hx'ne⟩ := hx _ hU'
      have hmem : e.symm (WedgeAt.inl x') ∈ s := by
        obtain ⟨z, hzs, hz⟩ := hx's
        simpa [← hz] using hzs
      refine ⟨e.symm (WedgeAt.inl x'), ⟨hx'U, hmem⟩, fun heq ↦ ?_⟩
      exact hx'ne (WedgeAt.inl_injective (e.symm.injective heq))
    · obtain ⟨y, hy⟩ := hY _ hR
      refine ⟨e.symm (WedgeAt.inr y), ?_⟩
      rw [accPt_iff_nhds] at hy ⊢
      intro U hU
      have hU' : (e.symm ∘ WedgeAt.inr) ⁻¹' U ∈ 𝓝 y :=
        (e.symm.continuous.comp WedgeAt.continuous_inr).continuousAt.preimage_mem_nhds hU
      obtain ⟨y', ⟨hy'U, hy's⟩, hy'ne⟩ := hy _ hU'
      have hmem : e.symm (WedgeAt.inr y') ∈ s := by
        obtain ⟨z, hzs, hz⟩ := hy's
        simpa [← hz] using hzs
      refine ⟨e.symm (WedgeAt.inr y'), ⟨hy'U, hmem⟩, fun heq ↦ ?_⟩
      exact hy'ne (WedgeAt.inr_injective (e.symm.injective heq))
  · exfalso
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    exact hs (Set.to_countable s)

/-- The closed-point wedge sum unconditionally reflects having a closed discrete subset of
cardinality at least `𝔠` to at least one summand. -/
theorem wedge_closedDiscreteContinuum_reflects {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hW : ∃ s : Set (ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ∨
      (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) := by
  obtain ⟨s, hscl, hsdisc, hscard⟩ := hW
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
    let s' : Set (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
        (ClosedPointWedge.canonicalBasepoint h.2)) := e '' s
    have hs'cl : IsClosed s' := e.isClosedMap s hscl
    have hs'disc : IsDiscrete s' := by
      rw [isDiscrete_iff_discreteTopology] at hsdisc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro z
      let f : ↥s' → ↥s := fun w ↦ ⟨e.symm w.val, by
        obtain ⟨a, ha, hwa⟩ := w.property
        simpa [← hwa] using ha⟩
      have hfc : Continuous f := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f z} : Set s) := isOpen_discrete _
      have hpre : f ⁻¹' {f z} = {z} := by
        ext w
        simp [f, Subtype.ext_iff]
      exact hpre ▸ hopen.preimage hfc
    have hs'card : (Cardinal.continuum : Cardinal.{max u v}) ≤ #s' := by
      rwa [Cardinal.mk_image_eq e.injective]
    let sL : Set X := WedgeAt.inl ⁻¹' s'
    let sR : Set Y := WedgeAt.inr ⁻¹' s'
    have hcov : s' ⊆ WedgeAt.inl '' sL ∪ WedgeAt.inr '' sR := by
      intro z hz
      have h1 : z ∈ Set.univ := trivial
      rw [← WedgeAt.range_inl_union_range_inr] at h1
      rcases h1 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact Or.inl ⟨x, hz, rfl⟩
      · exact Or.inr ⟨y, hz, rfl⟩
    have hcard_or : (Cardinal.continuum : Cardinal.{u}) ≤ #sL ∨
        (Cardinal.continuum : Cardinal.{v}) ≤ #sR := by
      by_contra hlt
      push Not at hlt
      have hL_lift : Cardinal.lift.{v, u} #sL < (Cardinal.continuum : Cardinal.{max u v}) := by
        simpa [Cardinal.lift_continuum] using (Cardinal.lift_lt.{u, v} (a := #sL) (b := 𝔠)).2 hlt.1
      have hR_lift : Cardinal.lift.{u, v} #sR < (Cardinal.continuum : Cardinal.{max u v}) := by
        simpa [Cardinal.lift_continuum] using (Cardinal.lift_lt.{v, u} (a := #sR) (b := 𝔠)).2 hlt.2
      have hle : #s' ≤ Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR := by
        let W := WedgeAt X Y (ClosedPointWedge.canonicalBasepoint h.1)
          (ClosedPointWedge.canonicalBasepoint h.2)
        have hL_eq : #(WedgeAt.inl '' sL : Set W) = Cardinal.lift.{v, u} #sL := by
          rw [← Cardinal.mk_uLift]
          exact Cardinal.mk_congr
            ((Equiv.Set.image _ sL WedgeAt.inl_injective).symm.trans Equiv.ulift.symm)
        have hR_eq : #(WedgeAt.inr '' sR : Set W) = Cardinal.lift.{u, v} #sR := by
          rw [← Cardinal.mk_uLift]
          exact Cardinal.mk_congr
            ((Equiv.Set.image _ sR WedgeAt.inr_injective).symm.trans Equiv.ulift.symm)
        calc #s' ≤ #(WedgeAt.inl '' sL ∪ WedgeAt.inr '' sR : Set W) :=
              Cardinal.mk_le_mk_of_subset hcov
          _ ≤ #(WedgeAt.inl '' sL : Set W) + #(WedgeAt.inr '' sR : Set W) :=
              Cardinal.mk_union_le _ _
          _ = Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR := by rw [hL_eq, hR_eq]
      have hsum : Cardinal.lift.{v, u} #sL + Cardinal.lift.{u, v} #sR <
          (Cardinal.continuum : Cardinal.{max u v}) :=
        Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hL_lift hR_lift
      exact not_lt_of_ge (hs'card.trans hle) hsum
    rcases hcard_or with hL | hR
    · refine Or.inl ⟨sL, hs'cl.preimage WedgeAt.continuous_inl, ?_, hL⟩
      rw [isDiscrete_iff_discreteTopology] at hs'disc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro x
      let f : ↥sL → ↥s' := fun w ↦ ⟨WedgeAt.inl w.val, w.property⟩
      have hfc : Continuous f := (WedgeAt.continuous_inl.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f x} : Set s') := isOpen_discrete _
      have hpre : f ⁻¹' {f x} = {x} := by
        ext w
        simp [f, Subtype.ext_iff, WedgeAt.inl_injective.eq_iff]
      exact hpre ▸ hopen.preimage hfc
    · refine Or.inr ⟨sR, hs'cl.preimage WedgeAt.continuous_inr, ?_, hR⟩
      rw [isDiscrete_iff_discreteTopology] at hs'disc ⊢
      rw [discreteTopology_iff_isOpen_singleton]
      intro y
      let f : ↥sR → ↥s' := fun w ↦ ⟨WedgeAt.inr w.val, w.property⟩
      have hfc : Continuous f := (WedgeAt.continuous_inr.comp continuous_subtypeVal).subtype_mk _
      have hopen : IsOpen ({f y} : Set s') := isOpen_discrete _
      have hpre : f ⁻¹' {f y} = {y} := by
        ext w
        simp [f, Subtype.ext_iff, WedgeAt.inr_injective.eq_iff]
      exact hpre ▸ hopen.preimage hfc
  · exfalso
    have hsub : Subsingleton (ClosedPointWedge X Y) := by
      refine ⟨fun a b ↦ ?_⟩
      cases a with
      | ofWedge h' _ => exact (h h').elim
      | fallback _ =>
        cases b with
        | ofWedge h' _ => exact (h h').elim
        | fallback _ => rfl
    have hle : #s ≤ 1 :=
      Cardinal.mk_le_one_iff_set_subsingleton.2 Set.subsingleton_of_subsingleton
    have h1lt : (1 : Cardinal.{max u v}) < Cardinal.continuum.{max u v} :=
      lt_of_lt_of_le (by simp [Cardinal.one_lt_aleph0]) Cardinal.aleph0_le_continuum
    exact not_lt_of_ge (hscard.trans hle) h1lt

end TopologyByExample
