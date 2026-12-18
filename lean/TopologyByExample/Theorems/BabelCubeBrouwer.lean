/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle026
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.FinitePosetRefinement.Arbitrary
public import TopologyByExample.Theorems.FinitePosetRefinement.BabelTail

/-!
# Intrinsic Brouwer-type characterisations of the Babel cubes

This module proves intrinsic Brouwer-type characterisations of the Babel cube `BabelCube` and the
connected Babel cube `ConnectedBabelCube` among all nonempty second-countable spectral spaces,
without assuming a priori that the space is given as a product of finite spaces.

## Main results

* `DependsOnFiniteFactor`: every finite collection of compact open subsets of `X` depends on some
  finite T₀ direct factor of `X`.
* `SpectralMapFactors`: every spectral map from `X` to a finite T₀ space factors through a finite
  T₀ direct-factor projection of `X`.
* `dependsOnFiniteFactor_iff_spectralMapFactors`: the two conditions are equivalent for every
  compact quasi-separated space (in particular every spectral space).
* `dependsOnFiniteFactor_iff_exists_pi_nat`: a nonempty second-countable spectral space is
  homeomorphic to a countable product of nonempty finite T₀ spaces if and only if it satisfies
  `DependsOnFiniteFactor` (and when connected, all factors are connected).
* `babelCube_nonempty_homeomorph_iff_brouwer` and
  `connectedBabelCube_nonempty_homeomorph_iff_brouwer`: a nonempty second-countable spectral space
  is homeomorphic to `BabelCube` (respectively `ConnectedBabelCube`) if and only if (it is
  connected, in the connected case,) it satisfies `DependsOnFiniteFactor` and every nonempty
  (respectively nonempty connected) finite T₀ space is a direct factor of it.
* `ScottNat`, `connectedBabelCube_prod_scottNat_counterexample`, and
  `babelCube_prod_scottNat_counterexample`: sharpness counterexamples showing that
  `DependsOnFiniteFactor` cannot be dropped among second-countable (connected) spectral spaces,
  even when every finite T₀ direct factor occurs and every point has a base of open copies of the
  whole space.
* `connectedBabelCube_exists_retract_counterexample` and `babelCube_exists_retract_counterexample`:
  sharpness counterexamples (from `FinitePoset.Babel.Tail`) showing that direct factors cannot be
  weakened to retracts even on every nonempty open subset of a countable product of finite T₀
  spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open TopologyByExample.FinitePoset.Refinement

namespace TopologyByExample

namespace BabelCubeBrouwer

/-! ### Finite-factor exhaustion and spectral-map factorisation -/

/-- Every finite collection of compact open subsets of `X` depends on some finite T₀ direct factor
of `X`. -/
def DependsOnFiniteFactor (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Finset (Set X), (∀ U ∈ S, IsCompact U ∧ IsOpen U) →
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : Finite G) (_ : T0Space G)
      (Y : Type) (_ : TopologicalSpace Y) (e : X ≃ₜ G × Y),
      ∀ U ∈ S, ∃ V : Set G, IsOpen V ∧ U = e ⁻¹' (V ×ˢ Set.univ)

/-- Every spectral map from `X` to a finite T₀ space factors through a finite T₀ direct-factor
projection of `X`. -/
def SpectralMapFactors (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (F : Type) [TopologicalSpace F] [Finite F] [T0Space F] (f : X → F),
    IsSpectralMap f →
      ∃ (G : Type) (_ : TopologicalSpace G) (_ : Finite G) (_ : T0Space G)
        (Y : Type) (_ : TopologicalSpace Y) (e : X ≃ₜ G × Y) (g : G → F),
        Continuous g ∧ ∀ x, f x = g (e x).1

/-- Finite intersections of compact open sets in a compact quasi-separated space are compact and
open. -/
private theorem isCompact_biInter_finset {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [QuasiSeparatedSpace X] {ι : Type*} (I : Finset ι) {f : ι → Set X}
    (hf : ∀ i ∈ I, IsCompact (f i) ∧ IsOpen (f i)) :
    IsCompact (⋂ i ∈ I, f i) ∧ IsOpen (⋂ i ∈ I, f i) := by
  classical
  induction I using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ, isCompact_univ,
      isOpen_univ, and_self]
  | @insert a s ha ih =>
    have ha' := hf a (Finset.mem_insert_self a s)
    have hs' := ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    rw [Finset.set_biInter_insert]
    exact ⟨QuasiSeparatedSpace.inter_isCompact _ _ ha'.2 ha'.1 hs'.2 hs'.1, ha'.2.inter hs'.2⟩

/-- For any compact quasi-separated space (in particular any spectral space),
`DependsOnFiniteFactor` is equivalent to `SpectralMapFactors`. -/
theorem dependsOnFiniteFactor_iff_spectralMapFactors (X : Type) [TopologicalSpace X]
    [CompactSpace X] [QuasiSeparatedSpace X] :
    DependsOnFiniteFactor X ↔ SpectralMapFactors X := by
  classical
  constructor
  · intro h F _ _ _ f hf
    rcases isEmpty_or_nonempty X with hX | hX
    · let e : X ≃ₜ Empty × Empty :=
        { toFun := fun x ↦ (hX.false x).elim
          invFun := fun p ↦ p.1.elim
          left_inv := fun x ↦ (hX.false x).elim
          right_inv := fun p ↦ p.1.elim
          continuous_toFun := continuous_of_discreteTopology
          continuous_invFun := continuous_of_discreteTopology }
      exact ⟨Empty, inferInstance, inferInstance, inferInstance, Empty, inferInstance, e,
        fun a ↦ a.elim, continuous_of_discreteTopology, fun x ↦ (hX.false x).elim⟩
    · obtain ⟨x₀⟩ := hX
      have hfin : ({V : Set F | IsOpen V}).Finite := Set.toFinite _
      let opens : Finset (Set F) := hfin.toFinset
      let S : Finset (Set X) := opens.image (fun V ↦ f ⁻¹' V)
      have hS : ∀ U ∈ S, IsCompact U ∧ IsOpen U := by
        intro U hU
        obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hU
        have hVo : IsOpen V := hfin.mem_toFinset.mp hV
        exact ⟨hf.isCompact_preimage_of_isOpen hVo V.toFinite.isCompact, hVo.preimage hf.continuous⟩
      obtain ⟨G, _, _, _, Y, _, e, hG⟩ := h S hS
      let y₀ : Y := (e x₀).2
      have hindep : ∀ (g : G) (y₁ y₂ : Y), f (e.symm (g, y₁)) = f (e.symm (g, y₂)) := by
        intro g y₁ y₂
        apply Inseparable.eq
        rw [inseparable_iff_forall_isOpen]
        intro V hVo
        have hmem : f ⁻¹' V ∈ S := Finset.mem_image.mpr ⟨V, hfin.mem_toFinset.mpr hVo, rfl⟩
        obtain ⟨W, _, hW⟩ := hG (f ⁻¹' V) hmem
        have h1 : f (e.symm (g, y₁)) ∈ V ↔ g ∈ W := by
          change e.symm (g, y₁) ∈ f ⁻¹' V ↔ g ∈ W
          rw [hW]
          simp only [mem_preimage, Homeomorph.apply_symm_apply, mem_prod, mem_univ, and_true]
        have h2 : f (e.symm (g, y₂)) ∈ V ↔ g ∈ W := by
          change e.symm (g, y₂) ∈ f ⁻¹' V ↔ g ∈ W
          rw [hW]
          simp only [mem_preimage, Homeomorph.apply_symm_apply, mem_prod, mem_univ, and_true]
        exact h1.trans h2.symm
      let g : G → F := fun a ↦ f (e.symm (a, y₀))
      refine ⟨G, inferInstance, inferInstance, inferInstance, Y, inferInstance, e, g, ?_, ?_⟩
      · exact hf.continuous.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const))
      · intro x
        have h1 := hindep (e x).1 (e x).2 y₀
        simpa only [Prod.mk.eta, Homeomorph.symm_apply_apply] using h1
  · intro h S hS
    let _ : TopologicalSpace (Fin 2) := Topology.upperSet (Fin 2)
    have : Topology.IsUpperSet (Fin 2) := ⟨rfl⟩
    have : T0Space (Fin 2) := by
      rw [t0Space_iff_inseparable]
      intro a b hab
      exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes')
        (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)
    let f : X → (S → Fin 2) := fun x u ↦ if x ∈ u.val then (1 : Fin 2) else 0
    have hf_cont : Continuous f := by
      refine continuous_pi fun u ↦ continuous_def.mpr fun V hV ↦ ?_
      have hVu : IsUpperSet V := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV
      by_cases h0 : (0 : Fin 2) ∈ V
      · have hVuniv : V = Set.univ := by
          ext a
          simp only [Set.mem_univ, iff_true]
          exact hVu (Fin.zero_le a) h0
        rw [hVuniv]
        exact isOpen_univ
      · by_cases h1 : (1 : Fin 2) ∈ V
        · have hpre : (fun x ↦ f x u) ⁻¹' V = u.val := by
            ext x
            by_cases hx : x ∈ u.val <;> simp [f, hx, h0, h1]
          rw [hpre]
          exact (hS u.val u.property).2
        · have hVempty : V = ∅ := by
            ext a
            fin_cases a <;> simp [h0, h1]
          rw [hVempty]
          exact isOpen_empty
    have hf_spec : IsSpectralMap f := by
      refine ⟨hf_cont, fun W hW _ ↦ ?_⟩
      have hdecomp : W = ⋃ p ∈ W, Set.Ici p := by
        ext q
        simp only [Set.mem_iUnion, Set.mem_Ici]
        refine ⟨fun hq ↦ ⟨q, hq, le_rfl⟩, ?_⟩
        rintro ⟨p, hp, hpq⟩
        have hspec : q ⤳ p := specializes_pi.mpr fun u ↦
          Topology.IsUpperSet.specializes_iff_le.mpr (hpq u)
        exact hspec.mem_open hW hp
      rw [hdecomp, Set.preimage_iUnion₂]
      refine W.toFinite.isCompact_biUnion fun p _ ↦ ?_
      have hpre : f ⁻¹' Set.Ici p =
          ⋂ u ∈ (Finset.univ.filter fun u : S ↦ p u = (1 : Fin 2)), u.val := by
        ext x
        simp only [Set.mem_preimage, Set.mem_Ici, Pi.le_def, Set.mem_iInter, Finset.mem_filter,
          Finset.mem_univ, true_and]
        constructor
        · intro hx u hu
          have h1 := hx u
          rw [hu] at h1
          by_contra hnx
          simp only [Fin.isValue, hnx, ↓reduceIte, nonpos_iff_eq_zero, one_ne_zero, f] at h1
        · intro hx u
          have h01 : p u = 0 ∨ p u = 1 := by
            have := (p u).isLt
            omega
          rcases h01 with h0 | h1
          · rw [h0]
            exact Fin.zero_le _
          · rw [h1]
            have hxu : x ∈ u.val := hx u h1
            simp only [Fin.isValue, hxu, ↓reduceIte, Std.le_refl, f]
      rw [hpre]
      exact (isCompact_biInter_finset _ fun u _ ↦ hS u.val u.property).1
    obtain ⟨G, _, _, _, Y, _, e, g, hg, hfg⟩ := h (S → Fin 2) f hf_spec
    refine ⟨G, inferInstance, inferInstance, inferInstance, Y, inferInstance, e, ?_⟩
    intro U hU
    have h1open : IsOpen ({(1 : Fin 2)} : Set (Fin 2)) := by
      rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro a b hab ha
      rw [Set.mem_singleton_iff] at ha ⊢
      subst ha
      exact le_antisymm (Fin.le_last b) hab
    refine ⟨((fun p : S → Fin 2 ↦ p ⟨U, hU⟩) ∘ g) ⁻¹' {(1 : Fin 2)},
      h1open.preimage ((continuous_apply ⟨U, hU⟩).comp hg), ?_⟩
    ext x
    simp only [Set.mem_preimage, Set.mem_prod, Set.mem_univ, and_true, Function.comp_apply,
      Set.mem_singleton_iff]
    rw [← hfg x]
    by_cases hx : x ∈ U <;> simp [f, hx]

/-! ### Hereditary properties for complementary direct factors -/

/-- Every nonempty finite T₀ space contains a closed point (minimal in the specialisation order). -/
private theorem exists_isClosed_singleton_of_finite_t0 (G : Type*) [TopologicalSpace G] [Finite G]
    [Nonempty G] [T0Space G] : ∃ g₀ : G, IsClosed ({g₀} : Set G) := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨g₀, _, hmin⟩ :=
    Finset.univ.exists_min_image (fun g : G ↦ (Finset.univ.filter fun h : G ↦ g ⤳ h).card)
      Finset.univ_nonempty
  refine ⟨g₀, ?_⟩
  rw [← closure_eq_iff_isClosed]
  ext h
  simp only [← specializes_iff_mem_closure, Set.mem_singleton_iff]
  refine ⟨fun hh ↦ ?_, fun hh ↦ hh ▸ specializes_rfl⟩
  have hsub : (Finset.univ.filter fun k : G ↦ h ⤳ k) ⊆ Finset.univ.filter fun k : G ↦ g₀ ⤳ k := by
    intro k hk
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
    exact hh.trans hk
  have heq := Finset.eq_of_subset_of_card_le hsub (hmin h (Finset.mem_univ h))
  have hg₀ : g₀ ∈ Finset.univ.filter fun k : G ↦ h ⤳ k := by
    rw [heq]
    simp only [Finset.mem_filter, Finset.mem_univ, specializes_rfl, and_self]
  have hh' : h ⤳ g₀ := (Finset.mem_filter.mp hg₀).2
  exact (hh'.antisymm hh).eq

/-- The slice inclusion `y ↦ (g₀, y)` into `G × Y` is a closed embedding when `{g₀}` is closed. -/
private theorem isClosedEmbedding_prodMk_right {G Y : Type*} [TopologicalSpace G]
    [TopologicalSpace Y] {g₀ : G} (hg₀ : IsClosed ({g₀} : Set G)) :
    IsClosedEmbedding (fun y : Y ↦ (g₀, y)) := by
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ (Prod.mk.inj h).2⟩, ?_⟩
  · ext s
    constructor
    · intro hs
      exact ⟨Set.univ ×ˢ s, isOpen_univ.prod hs, by ext y; simp⟩
    · rintro ⟨U, hU, rfl⟩
      exact hU.preimage (continuous_const.prodMk continuous_id)
  · have hrange : Set.range (fun y : Y ↦ (g₀, y)) = ({g₀} : Set G) ×ˢ Set.univ := by
      ext ⟨g, y⟩
      simp only [mem_range, Prod.mk.injEq, eq_comm, exists_and_left, ↓existsAndEq, and_true,
          mem_prod, mem_singleton_iff, mem_univ]
    rw [hrange]
    exact hg₀.prod isClosed_univ

/-- A closed subspace of a quasi-sober space is quasi-sober. -/
private theorem quasiSober_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [QuasiSober Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    QuasiSober X where
  sober {S} hSirr hScl := by
    have himg_irr : IsIrreducible (f '' S) := hSirr.image f hf.continuous.continuousOn
    have himg_cl : IsClosed (f '' S) := hf.isClosedMap S hScl
    obtain ⟨y, hy⟩ := QuasiSober.sober himg_irr himg_cl
    have hy_mem : y ∈ f '' S := hy.mem
    obtain ⟨x, hxS, rfl⟩ := hy_mem
    refine ⟨x, ?_⟩
    rw [isGenericPoint_iff_specializes]
    intro z
    rw [← hf.isInducing.specializes_iff]
    have hz : f x ⤳ f z ↔ f z ∈ f '' S := (isGenericPoint_iff_specializes.mp hy) (f z)
    rw [hz, hf.injective.mem_set_image]

/-- If `X ≃ₜ G × Y` with `X` spectral and `G` nonempty finite T₀, then `Y` is also spectral. -/
private theorem spectralSpace_of_homeomorph_prod_finite {X G Y : Type*} [TopologicalSpace X]
    [TopologicalSpace G] [TopologicalSpace Y] [SpectralSpace X] [Finite G] [Nonempty G]
    [T0Space G] (e : X ≃ₜ G × Y) : SpectralSpace Y := by
  obtain ⟨g₀, hg₀⟩ := exists_isClosed_singleton_of_finite_t0 G
  have hcl : IsClosedEmbedding (fun y : Y ↦ e.symm (g₀, y)) :=
    e.symm.isClosedEmbedding.comp (isClosedEmbedding_prodMk_right hg₀)
  have : T0Space Y := hcl.isEmbedding.t0Space
  have : CompactSpace Y := by
    have hsurj : Surjective (fun x : X ↦ (e x).2) := fun y ↦ ⟨e.symm (g₀, y), by simp⟩
    rw [← isCompact_univ_iff, ← hsurj.range_eq]
    exact isCompact_range (continuous_snd.comp e.continuous)
  have : QuasiSober Y := quasiSober_of_isClosedEmbedding hcl
  have : PrespectralSpace Y := PrespectralSpace.of_isClosedEmbedding _ hcl
  have : QuasiSeparatedSpace Y := by
    refine ⟨fun U V hUo hUc hVo hVc ↦ ?_⟩
    have h1 : IsCompact (e ⁻¹' ((Set.univ : Set G) ×ˢ U)) :=
      e.isCompact_preimage.mpr (isCompact_univ.prod hUc)
    have h2 : IsCompact (e ⁻¹' ((Set.univ : Set G) ×ˢ V)) :=
      e.isCompact_preimage.mpr (isCompact_univ.prod hVc)
    have h1o : IsOpen (e ⁻¹' ((Set.univ : Set G) ×ˢ U)) :=
      (isOpen_univ.prod hUo).preimage e.continuous
    have h2o : IsOpen (e ⁻¹' ((Set.univ : Set G) ×ˢ V)) :=
      (isOpen_univ.prod hVo).preimage e.continuous
    have hinter : IsCompact (e ⁻¹' ((Set.univ : Set G) ×ˢ U) ∩ e ⁻¹' ((Set.univ : Set G) ×ˢ V)) :=
      QuasiSeparatedSpace.inter_isCompact _ _ h1o h1 h2o h2
    have himg : (fun x ↦ (e x).2) ''
        (e ⁻¹' ((Set.univ : Set G) ×ˢ U) ∩ e ⁻¹' ((Set.univ : Set G) ×ˢ V)) = U ∩ V := by
      ext y
      simp only [Set.mem_image, Set.mem_inter_iff, Set.mem_preimage, Set.mem_prod, Set.mem_univ,
        true_and]
      refine ⟨?_, fun ⟨hyU, hyV⟩ ↦ ⟨e.symm (g₀, y), by simp [hyU, hyV]⟩⟩
      rintro ⟨x, ⟨hxU, hxV⟩, rfl⟩
      exact ⟨hxU, hxV⟩
    rw [← himg]
    exact hinter.image (continuous_snd.comp e.continuous)
  exact {}

/-- `DependsOnFiniteFactor` passes from `X` to the complementary factor `Y` in any splitting
`X ≃ₜ G × Y` with `G` nonempty finite T₀ and `X` compact. -/
private theorem dependsOnFiniteFactor_of_homeomorph_prod_finite {X G Y : Type} [TopologicalSpace X]
    [TopologicalSpace G] [TopologicalSpace Y] [Nonempty X] [CompactSpace X] [Finite G]
    [T0Space G] (hX : DependsOnFiniteFactor X) (e : X ≃ₜ G × Y) :
    DependsOnFiniteFactor Y := by
  classical
  have : Nonempty G := ⟨(e (Classical.arbitrary X)).1⟩
  have : Nonempty Y := ⟨(e (Classical.arbitrary X)).2⟩
  have : CompactSpace Y := by
    have hsurj : Surjective (fun x : X ↦ (e x).2) := fun y ↦
      ⟨e.symm (Classical.arbitrary G, y), by simp⟩
    rw [← isCompact_univ_iff, ← hsurj.range_eq]
    exact isCompact_range (continuous_snd.comp e.continuous)
  intro T hT
  have hfinG : ({V : Set G | IsOpen V}).Finite := Set.toFinite _
  let S₁ : Finset (Set X) := T.image (fun W ↦ e ⁻¹' ((Set.univ : Set G) ×ˢ W))
  let S₂ : Finset (Set X) := hfinG.toFinset.image (fun V ↦ e ⁻¹' (V ×ˢ (Set.univ : Set Y)))
  have hS : ∀ U ∈ S₁ ∪ S₂, IsCompact U ∧ IsOpen U := by
    intro U hU
    rcases Finset.mem_union.mp hU with hU1 | hU2
    · obtain ⟨W, hW, rfl⟩ := Finset.mem_image.mp hU1
      exact ⟨e.isCompact_preimage.mpr (isCompact_univ.prod (hT W hW).1),
        (isOpen_univ.prod (hT W hW).2).preimage e.continuous⟩
    · obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hU2
      have hVo : IsOpen V := hfinG.mem_toFinset.mp hV
      exact ⟨e.isCompact_preimage.mpr (V.toFinite.isCompact.prod isCompact_univ),
        (hVo.prod isOpen_univ).preimage e.continuous⟩
  obtain ⟨H, _, _, _, Z, _, f, hf⟩ := hX (S₁ ∪ S₂) hS
  let φ : G × Y ≃ₜ H × Z := e.symm.trans f
  have : Nonempty Z := ⟨(f (Classical.arbitrary X)).2⟩
  let z₀ : Z := Classical.arbitrary Z
  have hindep : ∀ (h : H) (z₁ z₂ : Z), (φ.symm (h, z₁)).1 = (φ.symm (h, z₂)).1 := by
    intro h z₁ z₂
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro V hVo
    have hmem : e ⁻¹' (V ×ˢ (Set.univ : Set Y)) ∈ S₁ ∪ S₂ :=
      Finset.mem_union_right _ (Finset.mem_image.mpr ⟨V, hfinG.mem_toFinset.mpr hVo, rfl⟩)
    obtain ⟨A, _, hA⟩ := hf _ hmem
    have hcheck : ∀ z : Z, (φ.symm (h, z)).1 ∈ V ↔ h ∈ A := fun z ↦ by
      have hx : f.symm (h, z) ∈ e ⁻¹' (V ×ˢ (Set.univ : Set Y)) ↔
          f.symm (h, z) ∈ f ⁻¹' (A ×ˢ Set.univ) := by rw [hA]
      simpa only [Homeomorph.symm_trans_apply, Homeomorph.symm_symm, mem_preimage, mem_prod,
          mem_univ, and_true, Homeomorph.apply_symm_apply, φ] using hx
    exact (hcheck z₁).trans (hcheck z₂).symm
  let α : H → G := fun h ↦ (φ.symm (h, z₀)).1
  have hα : ∀ (h : H) (z : Z), (φ.symm (h, z)).1 = α h := fun h z ↦ hindep h z z₀
  let g₀ : G := Classical.arbitrary G
  let G' : Type := {h : H // α h = g₀}
  have hmem_G' : ∀ y : Y, α (φ (g₀, y)).1 = g₀ := fun y ↦ by
    have := hα (φ (g₀, y)).1 (φ (g₀, y)).2
    simpa only [Prod.mk.eta, Homeomorph.symm_apply_apply] using this.symm
  let ψ : Y ≃ₜ G' × Z :=
    { toFun := fun y ↦ (⟨(φ (g₀, y)).1, hmem_G' y⟩, (φ (g₀, y)).2)
      invFun := fun p ↦ (φ.symm (p.1.val, p.2)).2
      left_inv := fun y ↦ by simp only [Prod.mk.eta, Homeomorph.symm_apply_apply]
      right_inv := fun ⟨⟨h, hh⟩, z⟩ ↦ by
        have h1 : (φ.symm (h, z)).1 = g₀ := (hα h z).trans hh
        have h2 : (g₀, (φ.symm (h, z)).2) = φ.symm (h, z) := Prod.ext h1.symm rfl
        ext <;> simp [h2]
      continuous_toFun := by
        have hφ : Continuous (fun y : Y ↦ φ (g₀, y)) :=
          φ.continuous.comp (continuous_const.prodMk continuous_id)
        exact ((continuous_fst.comp hφ).subtype_mk _).prodMk (continuous_snd.comp hφ)
      continuous_invFun :=
        continuous_snd.comp (φ.symm.continuous.comp
          ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)) }
  refine ⟨G', inferInstance, inferInstance, inferInstance, Z, inferInstance, ψ, ?_⟩
  intro W hW
  have hmem : e ⁻¹' ((Set.univ : Set G) ×ˢ W) ∈ S₁ ∪ S₂ :=
    Finset.mem_union_left _ (Finset.mem_image.mpr ⟨W, hW, rfl⟩)
  obtain ⟨A, hAo, hA⟩ := hf _ hmem
  refine ⟨Subtype.val ⁻¹' A, hAo.preimage continuous_subtypeVal, ?_⟩
  ext y
  have hy : e.symm (g₀, y) ∈ e ⁻¹' ((Set.univ : Set G) ×ˢ W) ↔
      e.symm (g₀, y) ∈ f ⁻¹' (A ×ˢ Set.univ) := by rw [hA]
  simpa [ψ, φ] using hy

/-! ### Spectral product characterisation -/

/-- Every slice `{y | (p, y) ∈ U}` of a compact open subset of `P × Y` (with `P` finite and `Y`
prespectral) is compact and open in `Y`. -/
private theorem isCompact_isOpen_slice {P Y : Type*} [TopologicalSpace P] [TopologicalSpace Y]
    [PrespectralSpace Y] {U : Set (P × Y)} (hUc : IsCompact U) (hUo : IsOpen U) (p : P) :
    IsCompact {y : Y | (p, y) ∈ U} ∧ IsOpen {y : Y | (p, y) ∈ U} := by
  classical
  refine ⟨?_, hUo.preimage (continuous_const.prodMk continuous_id)⟩
  have hcover : ∀ q ∈ U, ∃ (A : Set P) (B : Set Y),
      IsOpen A ∧ IsOpen B ∧ IsCompact B ∧ q ∈ A ×ˢ B ∧ A ×ˢ B ⊆ U := by
    intro ⟨a, y⟩ hq
    obtain ⟨A, B, hAo, hBo, ha, hy, hAB⟩ := isOpen_prod_iff.mp hUo a y hq
    obtain ⟨B', ⟨hB'o, hB'c⟩, hyB', hB'B⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy hBo
    exact ⟨A, B', hAo, hB'o, hB'c, ⟨ha, hyB'⟩, (Set.prod_mono Subset.rfl hB'B).trans hAB⟩
  choose A B hAo hBo hBc hmem hsub using hcover
  have hcov : U ⊆ ⋃ q : U, A q.val q.property ×ˢ B q.val q.property := fun q hq ↦
    Set.mem_iUnion.mpr ⟨⟨q, hq⟩, hmem q hq⟩
  obtain ⟨I, hI⟩ := hUc.elim_finite_subcover (fun q : U ↦ A q.val q.property ×ˢ B q.val q.property)
    (fun q ↦ (hAo q.val q.property).prod (hBo q.val q.property)) hcov
  have hslice : {y : Y | (p, y) ∈ U} =
      ⋃ q ∈ I.filter (fun q : U ↦ p ∈ A q.val q.property), B q.val q.property := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, Finset.mem_filter]
    constructor
    · intro hy
      obtain ⟨q, hqI, hqp, hqy⟩ := Set.mem_iUnion₂.mp (hI hy)
      exact ⟨q, ⟨hqI, hqp⟩, hqy⟩
    · rintro ⟨q, ⟨_, hqp⟩, hqy⟩
      exact hsub q.val q.property ⟨hqp, hqy⟩
  rw [hslice]
  exact Finset.isCompact_biUnion _ fun q _ ↦ hBc q.val q.property

/-- In a second-countable space, the compact open subsets can be enumerated by `ℕ`. -/
private theorem exists_enum_compact_open (X : Type*) [TopologicalSpace X]
    [SecondCountableTopology X] :
    ∃ U : ℕ → Set X, (∀ n, IsCompact (U n) ∧ IsOpen (U n)) ∧
      ∀ s : Set X, IsCompact s → IsOpen s → ∃ n, U n = s := by
  classical
  obtain ⟨B, hBcount, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis X
  have hKOcount : {s : Set X | IsCompact s ∧ IsOpen s}.Countable := by
    have : Countable B := hBcount.to_subtype
    let f : Finset B → Set X := fun F ↦ ⋃ b ∈ F, b.val
    refine (Set.countable_range f).mono fun s ⟨hsc, hso⟩ ↦ ?_
    have hcov : s ⊆ ⋃ b : {b : B // b.val ⊆ s}, b.val.val := by
      intro x hx
      obtain ⟨b, hbB, hxb, hbs⟩ := hBbasis.exists_subset_of_mem_open hx hso
      exact Set.mem_iUnion.mpr ⟨⟨⟨b, hbB⟩, hbs⟩, hxb⟩
    obtain ⟨I, hI⟩ := hsc.elim_finite_subcover (fun b : {b : B // b.val ⊆ s} ↦ b.val.val)
      (fun b ↦ hBbasis.isOpen b.val.property) hcov
    refine ⟨I.image Subtype.val, ?_⟩
    ext x
    simp only [f, Set.mem_iUnion, Finset.mem_image, exists_prop]
    constructor
    · rintro ⟨b, ⟨c, _, rfl⟩, hxb⟩
      exact c.property hxb
    · intro hx
      obtain ⟨c, hcI, hxc⟩ := Set.mem_iUnion₂.mp (hI hx)
      exact ⟨c.val, ⟨c, hcI, rfl⟩, hxc⟩
  have hne : {s : Set X | IsCompact s ∧ IsOpen s}.Nonempty := ⟨∅, isCompact_empty, isOpen_empty⟩
  obtain ⟨U, hU⟩ := hKOcount.exists_eq_range hne
  refine ⟨U, fun n ↦ ?_, fun s hsc hso ↦ ?_⟩
  · have : U n ∈ {s : Set X | IsCompact s ∧ IsOpen s} := by rw [hU]; exact Set.mem_range_self n
    exact this
  · have : s ∈ Set.range U := by rw [← hU]; exact ⟨hsc, hso⟩
    exact this

/-- A stage in the inductive extraction of finite direct factors from a spectral space `X`. -/
private structure Stage (X : Type) [TopologicalSpace X] where
  P : Type
  [tP : TopologicalSpace P]
  [finP : Finite P]
  [neP : Nonempty P]
  [t0P : T0Space P]
  Y : Type
  [tY : TopologicalSpace Y]
  [neY : Nonempty Y]
  [specY : SpectralSpace Y]
  depY : DependsOnFiniteFactor Y
  e : X ≃ₜ P × Y

private instance {X : Type} [TopologicalSpace X] {st : Stage X} : TopologicalSpace st.P := st.tP
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : Finite st.P := st.finP
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : Nonempty st.P := st.neP
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : T0Space st.P := st.t0P
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : TopologicalSpace st.Y := st.tY
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : Nonempty st.Y := st.neY
private instance {X : Type} [TopologicalSpace X] {st : Stage X} : SpectralSpace st.Y := st.specY

/-- One step of the extraction: splits off a new finite T₀ factor `G` from `st.Y` so that `U`
depends only on `st.P × G`. -/
private structure NextStage {X : Type} [TopologicalSpace X] (st : Stage X) (U : Set X) where
  G : Type
  [tG : TopologicalSpace G]
  [finG : Finite G]
  [neG : Nonempty G]
  [t0G : T0Space G]
  Y' : Type
  [tY' : TopologicalSpace Y']
  [neY' : Nonempty Y']
  [specY' : SpectralSpace Y']
  depY' : DependsOnFiniteFactor Y'
  step : st.Y ≃ₜ G × Y'
  covers : ∃ V : Set (st.P × G), IsOpen V ∧
    U = ((st.e.trans ((Homeomorph.refl st.P).prodCongr step)).trans
      (Homeomorph.prodAssoc st.P G Y').symm) ⁻¹' (V ×ˢ Set.univ)

private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : TopologicalSpace ns.G := ns.tG
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : Finite ns.G := ns.finG
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : Nonempty ns.G := ns.neG
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : T0Space ns.G := ns.t0G
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : TopologicalSpace ns.Y' := ns.tY'
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : Nonempty ns.Y' := ns.neY'
private instance {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    {ns : NextStage st U} : SpectralSpace ns.Y' := ns.specY'

/-- The resulting `Stage X` after a `NextStage` step; its finite prefix is definitionally
`st.P × ns.G`. -/
private def NextStage.toStage {X : Type} [TopologicalSpace X] {st : Stage X} {U : Set X}
    (ns : NextStage st U) : Stage X where
  P := st.P × ns.G
  Y := ns.Y'
  depY := ns.depY'
  e := (st.e.trans ((Homeomorph.refl st.P).prodCongr ns.step)).trans
    (Homeomorph.prodAssoc st.P ns.G ns.Y').symm

/-- The coordinate map `X → ns.G` extracted at one step is continuous. -/
private theorem NextStage.continuous_coord {X : Type} [TopologicalSpace X] {st : Stage X}
    {U : Set X} (ns : NextStage st U) : Continuous (fun x : X ↦ (ns.step (st.e x).2).1) :=
  continuous_fst.comp (ns.step.continuous.comp (continuous_snd.comp st.e.continuous))

/-- Every prefix value in `st.P` is realised by a point of `X`. -/
private theorem Stage.exists_fst_eq {X : Type} [TopologicalSpace X] (st : Stage X) (p : st.P) :
    ∃ x : X, (st.e x).1 = p :=
  ⟨st.e.symm (p, Classical.arbitrary st.Y), by simp⟩

/-- The preimage of any subset of `ns.G` under the extracted coordinate map is compact. -/
private theorem NextStage.isCompact_preimage_coord {X : Type} [TopologicalSpace X] {st : Stage X}
    {U : Set X} (ns : NextStage st U) (V : Set ns.G) :
    IsCompact ((fun x : X ↦ (ns.step (st.e x).2).1) ⁻¹' V) := by
  have hWeq : (fun x : X ↦ (ns.step (st.e x).2).1) ⁻¹' V =
      st.e ⁻¹' ((Set.univ : Set st.P) ×ˢ (ns.step ⁻¹' (V ×ˢ Set.univ))) := by
    ext y
    simp only [mem_preimage, mem_prod, mem_univ, and_true, true_and]
  rw [hWeq]
  exact st.e.isCompact_preimage.mpr
    (isCompact_univ.prod (ns.step.isCompact_preimage.mpr
      (V.toFinite.isCompact.prod isCompact_univ)))

/-- Perform one extraction step for a compact open set `U`. -/
private def mkNextStage {X : Type} [TopologicalSpace X] (st : Stage X) (U : Set X)
    (hUc : IsCompact U) (hUo : IsOpen U) : NextStage st U := by
  classical
  letI : Fintype st.P := Fintype.ofFinite st.P
  let U' : Set (st.P × st.Y) := st.e.symm ⁻¹' U
  have hU'c : IsCompact U' := st.e.symm.isCompact_preimage.mpr hUc
  have hU'o : IsOpen U' := hUo.preimage st.e.symm.continuous
  let W : st.P → Set st.Y := fun p ↦ {y : st.Y | (p, y) ∈ U'}
  have hW : ∀ p, IsCompact (W p) ∧ IsOpen (W p) := fun p ↦ isCompact_isOpen_slice hU'c hU'o p
  let T : Finset (Set st.Y) := Finset.univ.image W
  have hT : ∀ s ∈ T, IsCompact s ∧ IsOpen s := by
    intro s hs
    obtain ⟨p, _, rfl⟩ := Finset.mem_image.mp hs
    exact hW p
  have hsplit := st.depY T hT
  let G : Type := Classical.choose hsplit
  have h1 := Classical.choose_spec hsplit
  letI : TopologicalSpace G := Classical.choose h1
  have h2 := Classical.choose_spec h1
  haveI : Finite G := Classical.choose h2
  have h3 := Classical.choose_spec h2
  haveI : T0Space G := Classical.choose h3
  have h4 := Classical.choose_spec h3
  let Y' : Type := Classical.choose h4
  have h5 := Classical.choose_spec h4
  letI : TopologicalSpace Y' := Classical.choose h5
  have h6 := Classical.choose_spec h5
  let step : st.Y ≃ₜ G × Y' := Classical.choose h6
  have hstep : ∀ s ∈ T, ∃ V : Set G, IsOpen V ∧ s = step ⁻¹' (V ×ˢ Set.univ) :=
    Classical.choose_spec h6
  haveI : Nonempty G := ⟨(step (Classical.arbitrary st.Y)).1⟩
  haveI : Nonempty Y' := ⟨(step (Classical.arbitrary st.Y)).2⟩
  haveI : SpectralSpace Y' := spectralSpace_of_homeomorph_prod_finite step
  have hdepY' : DependsOnFiniteFactor Y' :=
    dependsOnFiniteFactor_of_homeomorph_prod_finite st.depY step
  let e' : X ≃ₜ (st.P × G) × Y' :=
    (st.e.trans ((Homeomorph.refl st.P).prodCongr step)).trans (Homeomorph.prodAssoc st.P G Y').symm
  have hcov : ∃ V : Set (st.P × G), IsOpen V ∧ U = e' ⁻¹' (V ×ˢ Set.univ) := by
    have hchoose : ∀ p : st.P, ∃ S : Set G, IsOpen S ∧ W p = step ⁻¹' (S ×ˢ Set.univ) :=
      fun p ↦ hstep (W p) (Finset.mem_image.mpr ⟨p, Finset.mem_univ p, rfl⟩)
    choose S hSo hS using hchoose
    let V : Set (st.P × G) := {pg | pg.2 ∈ S pg.1}
    have hVeq : U = e' ⁻¹' (V ×ˢ Set.univ) := by
      ext x
      have hx : x ∈ U ↔ (st.e x).2 ∈ W (st.e x).1 := by simp only [mem_preimage, mem_ofPred_eq,
          Prod.mk.eta, Homeomorph.symm_apply_apply, W, U']
      rw [hx, hS (st.e x).1]
      rfl
    have hVo : IsOpen V := by
      have hVU : IsOpen (V ×ˢ (Set.univ : Set Y')) := by
        have hpreU : V ×ˢ (Set.univ : Set Y') = e'.symm ⁻¹' U := by
          ext z
          rw [hVeq]
          simp only [mem_prod, mem_univ, and_true, mem_preimage, Homeomorph.apply_symm_apply]
        rw [hpreU]
        exact hUo.preimage e'.symm.continuous
      let y₀ : Y' := Classical.arbitrary Y'
      have hpre : V = (fun pg : st.P × G ↦ (pg, y₀)) ⁻¹' (V ×ˢ (Set.univ : Set Y')) := by
        ext pg; simp only [mem_univ, mk_preimage_prod_left]
      rw [hpre]
      exact hVU.preimage (continuous_id.prodMk continuous_const)
    exact ⟨V, hVo, hVeq⟩
  exact
    { G := G
      Y' := Y'
      depY' := hdepY'
      step := step
      covers := hcov }

/-- The ultrafilter-sobriety limit lemma: in a spectral space, every ultrafilter `𝒰` has a point `x`
whose compact open neighbourhoods are precisely the compact open members of `𝒰`. -/
private theorem exists_point_mem_compact_open_iff {X : Type*} [TopologicalSpace X]
    [SpectralSpace X] (𝒰 : Ultrafilter X) :
    ∃ x : X, ∀ U : Set X, IsCompact U → IsOpen U → (x ∈ U ↔ U ∈ 𝒰) := by
  let bad : Set (Set X) := {U : Set X | IsCompact U ∧ IsOpen U ∧ U ∉ 𝒰}
  let K : Set X := (⋃ U ∈ bad, U)ᶜ
  have hKcl : IsClosed K :=
    (isOpen_biUnion fun U (hU : U ∈ bad) ↦ hU.2.1).isClosed_compl
  have hmeets : ∀ V : Set X, IsCompact V → IsOpen V → V ∈ 𝒰 → (K ∩ V).Nonempty := by
    intro V hVc _ hV𝒰
    by_contra hdisj
    rw [Set.not_nonempty_iff_eq_empty] at hdisj
    have hsub : V ⊆ ⋃ U ∈ bad, U := by
      intro y hy
      by_contra hnb
      have hyK : y ∈ K := hnb
      exact Set.eq_empty_iff_forall_notMem.mp hdisj y ⟨hyK, hy⟩
    obtain ⟨I, hIsub, hIfin, hIcov⟩ :=
      hVc.elim_finite_subcover_image (fun U (hU : U ∈ bad) ↦ hU.2.1) hsub
    let Ifin : Finset (Set X) := hIfin.toFinset
    have hmem : (⋃ U ∈ Ifin, U) ∈ 𝒰 := Filter.mem_of_superset hV𝒰 fun y hy ↦ by
      obtain ⟨U, hUI, hyU⟩ := Set.mem_iUnion₂.mp (hIcov hy)
      exact Set.mem_iUnion₂.mpr ⟨U, hIfin.mem_toFinset.mpr hUI, hyU⟩
    have hnot : ∀ F : Finset (Set X), (∀ U ∈ F, U ∈ bad) → (⋃ U ∈ F, U) ∉ 𝒰 := by
      intro F
      induction F using Finset.induction_on with
      | empty => intro _; simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
          Ultrafilter.empty_notMem, not_false_eq_true]
      | @insert A s hA ih =>
        intro hsub'
        rw [Finset.set_biUnion_insert]
        intro hunion
        rcases Ultrafilter.union_mem_iff.mp hunion with hA𝒰 | hs𝒰
        · exact (hsub' A (Finset.mem_insert_self A s)).2.2 hA𝒰
        · exact ih (fun U hU ↦ hsub' U (Finset.mem_insert_of_mem hU)) hs𝒰
    exact hnot Ifin (fun U hU ↦ hIsub (hIfin.mem_toFinset.mp hU)) hmem
  have hKne : K.Nonempty := by
    obtain ⟨y, hyK, _⟩ := hmeets Set.univ isCompact_univ isOpen_univ Filter.univ_mem
    exact ⟨y, hyK⟩
  have hKpreirr : IsPreirreducible K := by
    intro W₁ W₂ hW₁o hW₂o ⟨y₁, hy₁K, hy₁W₁⟩ ⟨y₂, hy₂K, hy₂W₂⟩
    obtain ⟨V₁, ⟨hV₁o, hV₁c⟩, hy₁V₁, hV₁W₁⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy₁W₁ hW₁o
    obtain ⟨V₂, ⟨hV₂o, hV₂c⟩, hy₂V₂, hV₂W₂⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy₂W₂ hW₂o
    have hV₁𝒰 : V₁ ∈ 𝒰 := by
      by_contra hnot
      exact hy₁K (Set.mem_iUnion₂.mpr ⟨V₁, ⟨hV₁c, hV₁o, hnot⟩, hy₁V₁⟩)
    have hV₂𝒰 : V₂ ∈ 𝒰 := by
      by_contra hnot
      exact hy₂K (Set.mem_iUnion₂.mpr ⟨V₂, ⟨hV₂c, hV₂o, hnot⟩, hy₂V₂⟩)
    have hV₁₂c : IsCompact (V₁ ∩ V₂) :=
      QuasiSeparatedSpace.inter_isCompact V₁ V₂ hV₁o hV₁c hV₂o hV₂c
    obtain ⟨z, hzK, hzV₁, hzV₂⟩ :=
      hmeets (V₁ ∩ V₂) hV₁₂c (hV₁o.inter hV₂o) (Filter.inter_mem hV₁𝒰 hV₂𝒰)
    exact ⟨z, hzK, hV₁W₁ hzV₁, hV₂W₂ hzV₂⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober ⟨hKne, hKpreirr⟩ hKcl
  refine ⟨x, fun U hUc hUo ↦ ⟨fun hxU ↦ ?_, fun hU𝒰 ↦ ?_⟩⟩
  · by_contra hnot
    exact hx.mem (Set.mem_iUnion₂.mpr ⟨U, ⟨hUc, hUo, hnot⟩, hxU⟩)
  · obtain ⟨y, hyK, hyU⟩ := hmeets U hUc hUo hU𝒰
    have hxy : x ⤳ y := (isGenericPoint_iff_specializes.mp hx y).mpr hyK
    exact hxy.mem_open hUo hyU

/-- **Spectral product decomposition.** A nonempty second-countable spectral space satisfying
`DependsOnFiniteFactor` is homeomorphic to a countable product of nonempty finite T₀ spaces. -/
theorem nonempty_homeomorph_pi_nat_of_dependsOnFiniteFactor (X : Type) [TopologicalSpace X]
    [Nonempty X] [SecondCountableTopology X] [SpectralSpace X]
    (h : DependsOnFiniteFactor X) :
    ∃ (G : ℕ → Type) (_ : ∀ n, TopologicalSpace (G n)) (_ : ∀ n, Finite (G n))
      (_ : ∀ n, Nonempty (G n)) (_ : ∀ n, T0Space (G n)),
      Nonempty (X ≃ₜ ∀ n, G n) := by
  obtain ⟨U, hU, hUenum⟩ := exists_enum_compact_open X
  let st₀ : Stage X :=
    { P := Unit
      Y := X
      depY := h
      e := (Homeomorph.uniqueProd Unit X).symm }
  let stages : ℕ → Stage X :=
    Nat.rec st₀ fun n st ↦ (mkNextStage st (U n) (hU n).1 (hU n).2).toStage
  let ns (n : ℕ) : NextStage (stages n) (U n) :=
    mkNextStage (stages n) (U n) (hU n).1 (hU n).2
  let G : ℕ → Type := fun n ↦ (ns n).G
  let π (n : ℕ) (x : X) : G n := ((ns n).step ((stages n).e x).2).1
  have hπ_cont (n : ℕ) : Continuous (π n) := (ns n).continuous_coord
  let Φ : X → ∀ n, G n := fun x n ↦ π n x
  have hΦ_cont : Continuous Φ := continuous_pi hπ_cont
  let proj : ∀ n, (∀ k, G k) → (stages n).P :=
    Nat.rec (fun _ ↦ ()) fun n ih g ↦ (ih g, g n)
  have hproj_cont : ∀ n : ℕ, @Continuous _ _ Pi.topologicalSpace (stages n).tP (proj n) := by
    intro n
    induction n with
    | zero => exact @continuous_const _ _ Pi.topologicalSpace (stages 0).tP ()
    | succ n ih =>
      exact @Continuous.prodMk (stages n).P (G n) (∀ k, G k) (stages n).tP (ns n).tG
        Pi.topologicalSpace _ _ ih (@continuous_apply ℕ G (fun k ↦ (ns k).tG) n)
  have hproj_Φ : ∀ n x, proj n (Φ x) = ((stages n).e x).1 := by
    intro n x
    induction n with
    | zero => exact rfl
    | succ n ih =>
      change (proj n (Φ x), π n x) = (((stages n).e x).1, π n x)
      rw [ih]
  have hΦ_ind : IsInducing Φ := by
    refine ⟨le_antisymm hΦ_cont.le_induced ?_⟩
    intro s hs
    have hs' : s = ⋃ (W : Set X) (_ : IsCompact W ∧ IsOpen W ∧ W ⊆ s), W := by
      ext x
      simp only [Set.mem_iUnion, exists_prop]
      refine ⟨fun hx ↦ ?_, fun ⟨W, ⟨_, _, hWs⟩, hxW⟩ ↦ hWs hxW⟩
      obtain ⟨W, ⟨hWo, hWc⟩, hxW, hWs⟩ :=
        PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hs
      exact ⟨W, ⟨hWc, hWo, hWs⟩, hxW⟩
    rw [hs']
    have hpre_each : ∀ W : Set X, IsCompact W → IsOpen W →
        ∃ V : Set (∀ n, G n), IsOpen V ∧ W = Φ ⁻¹' V := by
      intro W hWc hWo
      obtain ⟨n, rfl⟩ := hUenum W hWc hWo
      obtain ⟨V, hVo, hVeq⟩ := (ns n).covers
      refine ⟨proj (n + 1) ⁻¹' V, hVo.preimage (hproj_cont (n + 1)), ?_⟩
      ext x
      rw [hVeq]
      change x ∈ (stages (n + 1)).e ⁻¹' (V ×ˢ Set.univ) ↔ proj (n + 1) (Φ x) ∈ V
      rw [hproj_Φ (n + 1) x]
      exact ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, trivial⟩⟩
    choose V hVo hVeq using fun W : {W : Set X // IsCompact W ∧ IsOpen W ∧ W ⊆ s} ↦
      hpre_each W.val W.property.1 W.property.2.1
    refine ⟨⋃ W : {W : Set X // IsCompact W ∧ IsOpen W ∧ W ⊆ s}, V W, isOpen_iUnion hVo, ?_⟩
    ext x
    simp only [Set.mem_preimage, Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨W, hxV⟩
      refine ⟨W.val, W.property, ?_⟩
      rw [hVeq W]
      exact hxV
    · rintro ⟨W, hW, hxW⟩
      refine ⟨⟨W, hW⟩, ?_⟩
      have hW_eq : W = Φ ⁻¹' V ⟨W, hW⟩ := hVeq ⟨W, hW⟩
      rw [hW_eq] at hxW
      exact hxW
  have hΦ_inj : Injective Φ := by
    intro x y hxy
    apply Inseparable.eq
    rw [← hΦ_ind.inseparable_iff, hxy]
  have hΦ_surj : Surjective Φ := by
    intro g
    let F : ℕ → Set X := fun n ↦ {x | ((stages n).e x).1 = proj n g}
    have hFne : ∀ n, (F n).Nonempty := fun n ↦ (stages n).exists_fst_eq (proj n g)
    have hFanti : Antitone F := by
      refine antitone_nat_of_succ_le fun n x hx ↦ ?_
      exact congrArg Prod.fst hx
    have hneBot : (⨅ n, Filter.principal (F n)).NeBot := by
      refine Filter.neBot_iff.mpr fun hbot ↦ ?_
      have hempty : (∅ : Set X) ∈ ⨅ n, Filter.principal (F n) := by
        rw [hbot]; exact Filter.mem_bot
      have hdir : Directed (· ≥ ·) (fun n ↦ Filter.principal (F n)) := fun m n ↦
        ⟨max m n, Filter.principal_mono.mpr (hFanti (le_max_left m n)),
          Filter.principal_mono.mpr (hFanti (le_max_right m n))⟩
      obtain ⟨n, hn⟩ := (Filter.mem_iInf_of_directed hdir _).mp hempty
      obtain ⟨x, hx⟩ := hFne n
      exact Set.notMem_empty x (Filter.mem_principal.mp hn hx)
    let 𝒰 : Ultrafilter X := Ultrafilter.of (⨅ n, Filter.principal (F n))
    have hFmem : ∀ n, F n ∈ 𝒰 := fun n ↦
      Ultrafilter.of_le _ (Filter.mem_iInf_of_mem n (Filter.mem_principal_self (F n)))
    obtain ⟨x, hx⟩ := exists_point_mem_compact_open_iff 𝒰
    refine ⟨x, funext fun n ↦ ?_⟩
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro V hVo
    let W : Set X := π n ⁻¹' V
    have hWc : IsCompact W := (ns n).isCompact_preimage_coord V
    have hWo : IsOpen W := hVo.preimage (hπ_cont n)
    have hstep1 : π n x ∈ V ↔ W ∈ 𝒰 := hx W hWc hWo
    rw [hstep1]
    have hproj_on : ∀ y ∈ F (n + 1), π n y = g n := fun y hy ↦ congrArg Prod.snd hy
    constructor
    · intro hW𝒰
      obtain ⟨y, hyF, hyW⟩ := 𝒰.nonempty_of_mem (Filter.inter_mem (hFmem (n + 1)) hW𝒰)
      simpa [W, hproj_on y hyF] using hyW
    · intro hgn
      exact Filter.mem_of_superset (hFmem (n + 1)) fun y hyF ↦ by
        change π n y ∈ V
        rw [hproj_on y hyF]
        exact hgn
  exact ⟨G, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨(Equiv.ofBijective Φ ⟨hΦ_inj, hΦ_surj⟩).toHomeomorphOfIsInducing hΦ_ind⟩⟩

/-- Connected variant of `nonempty_homeomorph_pi_nat_of_dependsOnFiniteFactor`: if `X` is also
connected, all finite factors are connected. -/
theorem nonempty_homeomorph_pi_nat_connected_of_dependsOnFiniteFactor (X : Type)
    [TopologicalSpace X] [ConnectedSpace X] [SecondCountableTopology X] [SpectralSpace X]
    (h : DependsOnFiniteFactor X) :
    ∃ (G : ℕ → Type) (_ : ∀ n, TopologicalSpace (G n)) (_ : ∀ n, Finite (G n))
      (_ : ∀ n, ConnectedSpace (G n)) (_ : ∀ n, T0Space (G n)),
      Nonempty (X ≃ₜ ∀ n, G n) := by
  obtain ⟨G, _, _, _, _, ⟨e⟩⟩ := nonempty_homeomorph_pi_nat_of_dependsOnFiniteFactor X h
  have hconn : ∀ n, ConnectedSpace (G n) := fun n ↦ by
    have hsurj : Surjective (fun x : X ↦ e x n) := fun a ↦ by
      let g : ∀ k, G k := fun k ↦ Classical.arbitrary (G k)
      exact ⟨e.symm (Function.update g n a), by simp⟩
    exact @ConnectedSpace.mk _ _
      ⟨by
        simpa [hsurj.range_eq] using
          isPreconnected_range ((continuous_apply n).comp e.continuous)⟩
      ⟨Classical.arbitrary (G n)⟩
  exact ⟨G, inferInstance, inferInstance, hconn, inferInstance, ⟨e⟩⟩

/-- Every product of finite T₀ spaces satisfies `DependsOnFiniteFactor`. -/
theorem dependsOnFiniteFactor_pi {ι : Type} (G : ι → Type) [∀ i, TopologicalSpace (G i)]
    [∀ i, Finite (G i)] [∀ i, T0Space (G i)] :
    DependsOnFiniteFactor (∀ i, G i) := by
  classical
  intro S hS
  have hcyl : ∀ U ∈ S, ∃ I : Finset ι,
      ∀ x y : ∀ i, G i, (∀ i ∈ I, x i = y i) → (x ∈ U ↔ y ∈ U) := by
    intro U hU
    have hU' := hS U hU
    have hpoint : ∀ x ∈ U, ∃ (I : Finset ι) (u : ∀ i, Set (G i)),
        (∀ i ∈ I, IsOpen (u i) ∧ x i ∈ u i) ∧ Set.pi (↑I) u ⊆ U :=
      fun x hx ↦ isOpen_pi_iff.mp hU'.2 x hx
    choose I u hu hsub using hpoint
    have hcov : U ⊆ ⋃ x : U, Set.pi (↑(I x.val x.property)) (u x.val x.property) := fun x hx ↦
      Set.mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (hu x hx i hi).2⟩
    obtain ⟨F, hF⟩ := hU'.1.elim_finite_subcover
      (fun x : U ↦ Set.pi (↑(I x.val x.property)) (u x.val x.property))
      (fun x ↦ isOpen_set_pi (I x.val x.property).finite_toSet
        fun i hi ↦ (hu x.val x.property i hi).1) hcov
    refine ⟨F.biUnion (fun x ↦ I x.val x.property), fun a b hab ↦ ?_⟩
    have hdir : ∀ x y : ∀ i, G i, (∀ i ∈ F.biUnion (fun z ↦ I z.val z.property), x i = y i) →
        x ∈ U → y ∈ U := by
      intro x y hxy hxU
      obtain ⟨z, hzF, hxz⟩ := Set.mem_iUnion₂.mp (hF hxU)
      refine hsub z.val z.property fun i hi ↦ ?_
      rw [← hxy i (Finset.mem_biUnion.mpr ⟨z, hzF, hi⟩)]
      exact hxz i hi
    exact ⟨hdir a b hab, hdir b a fun i hi ↦ (hab i hi).symm⟩
  choose I hI using hcyl
  let J : Finset ι := S.attach.biUnion (fun U ↦ I U.val U.property)
  let e : (∀ i, G i) ≃ₜ (∀ i : {i // i ∈ J}, G i.val) × (∀ i : {i // i ∉ J}, G i.val) :=
    Homeomorph.piEquivPiSubtypeProd (· ∈ J) G
  refine ⟨∀ i : {i // i ∈ J}, G i.val, inferInstance, inferInstance, inferInstance,
    ∀ i : {i // i ∉ J}, G i.val, inferInstance, e, ?_⟩
  intro U hU
  rcases isEmpty_or_nonempty (∀ i : {i // i ∉ J}, G i.val) with hY | hY
  · refine ⟨∅, isOpen_empty, ?_⟩
    ext x
    exact (hY.false (e x).2).elim
  · obtain ⟨y₀⟩ := hY
    let V : Set (∀ i : {i // i ∈ J}, G i.val) := {p | e.symm (p, y₀) ∈ U}
    have hVo : IsOpen V :=
      (hS U hU).2.preimage (e.symm.continuous.comp (continuous_id.prodMk continuous_const))
    refine ⟨V, hVo, ?_⟩
    ext x
    simp only [Set.mem_preimage, Set.mem_prod, Set.mem_univ, and_true, V, Set.mem_ofPred_eq]
    refine hI U hU x (e.symm ((e x).1, y₀)) fun i hi ↦ ?_
    have hiJ : i ∈ J := Finset.mem_biUnion.mpr ⟨⟨U, hU⟩, Finset.mem_attach _ _, hi⟩
    change x i = e.symm ((e x).1, y₀) i
    simp only [Homeomorph.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd,
        Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Homeomorph.homeomorph_mk_coe_symm,
        Equiv.symm_mk, hiJ, ↓reduceDIte, e]

/-- `DependsOnFiniteFactor` is preserved under homeomorphisms. -/
theorem DependsOnFiniteFactor.of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : DependsOnFiniteFactor X) (e : X ≃ₜ Y) : DependsOnFiniteFactor Y := by
  intro S hS
  classical
  let T : Finset (Set X) := S.image (fun U ↦ e ⁻¹' U)
  have hT : ∀ W ∈ T, IsCompact W ∧ IsOpen W := by
    intro W hW
    obtain ⟨U, hU, rfl⟩ := Finset.mem_image.mp hW
    exact ⟨e.isCompact_preimage.mpr (hS U hU).1, (hS U hU).2.preimage e.continuous⟩
  obtain ⟨G, _, _, _, Z, _, f, hf⟩ := h T hT
  refine ⟨G, inferInstance, inferInstance, inferInstance, Z, inferInstance, e.symm.trans f, ?_⟩
  intro U hU
  obtain ⟨V, hVo, hV⟩ := hf (e ⁻¹' U) (Finset.mem_image.mpr ⟨U, hU, rfl⟩)
  refine ⟨V, hVo, ?_⟩
  ext y
  have hy : e.symm y ∈ e ⁻¹' U ↔ e.symm y ∈ f ⁻¹' (V ×ˢ Set.univ) := by rw [hV]
  simpa only [mem_preimage, Homeomorph.trans_apply, mem_prod, mem_univ, and_true,
      Homeomorph.apply_symm_apply] using hy

/-- **Spectral product characterisation.** A nonempty second-countable spectral space is
homeomorphic to a countable product of nonempty finite T₀ spaces if and only if every finite
collection of compact open subsets depends on a finite T₀ direct factor. -/
theorem dependsOnFiniteFactor_iff_exists_pi_nat (X : Type) [TopologicalSpace X]
    [Nonempty X] [SecondCountableTopology X] [SpectralSpace X] :
    DependsOnFiniteFactor X ↔
      ∃ (G : ℕ → Type) (_ : ∀ n, TopologicalSpace (G n)) (_ : ∀ n, Finite (G n))
        (_ : ∀ n, Nonempty (G n)) (_ : ∀ n, T0Space (G n)),
        Nonempty (X ≃ₜ ∀ n, G n) := by
  refine ⟨nonempty_homeomorph_pi_nat_of_dependsOnFiniteFactor X, ?_⟩
  rintro ⟨G, _, _, _, _, ⟨e⟩⟩
  exact (dependsOnFiniteFactor_pi G).of_homeomorph e.symm

/-! ### Intrinsic Brouwer-type characterisations of `BabelCube` and `ConnectedBabelCube` -/

/-- `BabelCube.Index` is infinite (for instance, the finite chains `Chain n` have distinct
cardinalities). -/
private theorem infinite_babelIndex : Infinite BabelCube.Index := by
  have hinf := BabelCube.infinite_of_card (Y := fun n ↦ BabelCube.Chain n)
    (fun m n h ↦ by
      dsimp only at h
      have hm : Nat.card (BabelCube.Chain m) = m + 1 := by
        rw [Nat.card_eq_fintype_card]
        exact Fintype.card_fin (m + 1)
      have hn : Nat.card (BabelCube.Chain n) = n + 1 := by
        rw [Nat.card_eq_fintype_card]
        exact Fintype.card_fin (n + 1)
      omega)
    (p := fun _ ↦ True) (fun _ _ _ ↦ trivial)
  exact Set.infinite_univ_iff.mp hinf

/-- `BabelCube` reindexed as a product over `ℕ`. -/
private theorem babelCube_reindexed :
    ∃ e : ℕ ≃ BabelCube.Index, Nonempty (BabelCube ≃ₜ ∀ n : ℕ, BabelCube.Factor (e n)) := by
  have : Infinite BabelCube.Index := infinite_babelIndex
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := BabelCube.Index)
  exact ⟨e, ⟨(Homeomorph.piCongrLeft (Y := BabelCube.Factor) e).symm⟩⟩

/-- Every nonempty finite T₀ space is a direct factor of `BabelCube`. -/
theorem babelCube_allFactors : AllFactors BabelCube := by
  intro F _ _ _ _
  obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph F
  classical
  exact ⟨∀ j : {j : BabelCube.Index // j ≠ i}, BabelCube.Factor j.val, inferInstance,
    ⟨(Homeomorph.piSplitAt i BabelCube.Factor).trans (e.symm.prodCongr (Homeomorph.refl _))⟩⟩

/-- Every nonempty connected finite T₀ space is a direct factor of `ConnectedBabelCube`. -/
theorem connectedBabelCube_universalFactors : UniversalFactors ConnectedBabelCube := by
  intro F _ _ _ _
  obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph F
  have hconn : ConnectedSpace (BabelCube.Factor i) := BabelCube.connectedSpace_of_homeomorph e
  let j : BabelCube.ConnectedIndex := ⟨i, hconn⟩
  classical
  exact ⟨∀ k : {k : BabelCube.ConnectedIndex // k ≠ j}, BabelCube.Factor k.val.val, inferInstance,
    ⟨(Homeomorph.piSplitAt j (fun k : BabelCube.ConnectedIndex ↦ BabelCube.Factor k.val)).trans
      (e.symm.prodCongr (Homeomorph.refl _))⟩⟩

/-- Direct-factor characterisation of `ConnectedBabelCube` among countable products of nonempty
connected finite T₀ spaces. -/
theorem connectedBabelCube_nonempty_homeomorph_pi_iff {I : Type} [Countable I] (X : I → Type)
    [∀ i, TopologicalSpace (X i)] [∀ i, Finite (X i)] [∀ i, T0Space (X i)]
    [∀ i, ConnectedSpace (X i)] :
    Nonempty ((∀ i, X i) ≃ₜ ConnectedBabelCube) ↔ UniversalFactors (∀ i, X i) :=
  (connected_classification X (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val)
    connectedBabelCube_universalFactors).symm

/-- Direct-factor characterisation of `BabelCube` among countable products of nonempty finite T₀
spaces. -/
theorem babelCube_nonempty_homeomorph_pi_nat_iff (X : ℕ → Type)
    [∀ n, TopologicalSpace (X n)] [∀ n, Nonempty (X n)] [∀ n, Finite (X n)] [∀ n, T0Space (X n)] :
    Nonempty ((∀ n, X n) ≃ₜ BabelCube) ↔ AllFactors (∀ n, X n) := by
  obtain ⟨e, ⟨he⟩⟩ := babelCube_reindexed
  have hz : AllFactors (∀ n : ℕ, BabelCube.Factor (e n)) := by
    intro F _ _ _ _
    obtain ⟨R, _, ⟨g⟩⟩ := babelCube_allFactors F
    exact ⟨R, inferInstance, ⟨he.symm.trans g⟩⟩
  have h := (arbitrary_classification X (fun n : ℕ ↦ BabelCube.Factor (e n)) hz).symm
  exact ⟨fun ⟨f⟩ ↦ h.mp ⟨f.trans he⟩, fun hf ↦
    let ⟨f⟩ := h.mpr hf
    ⟨f.trans he.symm⟩⟩

/-- **Intrinsic Brouwer-type characterisation of the connected Babel cube.**
A second-countable spectral space `X` is homeomorphic to `ConnectedBabelCube` if and only if `X` is
nonempty and connected (`ConnectedSpace X`), every finite collection of compact open subsets of `X`
depends on a finite T₀ direct factor of `X`, and every nonempty connected finite T₀ space is a
direct factor of `X`. -/
theorem connectedBabelCube_nonempty_homeomorph_iff_brouwer (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] [SpectralSpace X] :
    Nonempty (X ≃ₜ ConnectedBabelCube) ↔
      ConnectedSpace X ∧ DependsOnFiniteFactor X ∧ UniversalFactors X := by
  constructor
  · rintro ⟨e⟩
    have : ConnectedSpace ConnectedBabelCube := inferInstance
    refine ⟨BabelCube.connectedSpace_of_homeomorph e.symm,
      (dependsOnFiniteFactor_pi
        (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val)).of_homeomorph e.symm,
      connectedBabelCube_universalFactors.transport e.symm⟩
  · rintro ⟨hconn, hdep, huniv⟩
    obtain ⟨G, _, _, _, _, ⟨e⟩⟩ :=
      nonempty_homeomorph_pi_nat_connected_of_dependsOnFiniteFactor X hdep
    obtain ⟨f⟩ := (connectedBabelCube_nonempty_homeomorph_pi_iff G).mpr (huniv.transport e)
    exact ⟨e.trans f⟩

/-- Spectral-map formulation of `connectedBabelCube_nonempty_homeomorph_iff_brouwer`. -/
theorem connectedBabelCube_nonempty_homeomorph_iff_brouwer_spectralMap (X : Type)
    [TopologicalSpace X] [SecondCountableTopology X] [SpectralSpace X] :
    Nonempty (X ≃ₜ ConnectedBabelCube) ↔
      ConnectedSpace X ∧ SpectralMapFactors X ∧ UniversalFactors X := by
  rw [connectedBabelCube_nonempty_homeomorph_iff_brouwer,
    dependsOnFiniteFactor_iff_spectralMapFactors]

/-- **Intrinsic Brouwer-type characterisation of the Babel cube.**
A nonempty second-countable spectral space `X` is homeomorphic to `BabelCube` if and only if every
finite collection of compact open subsets of `X` depends on a finite T₀ direct factor of `X` and
every nonempty finite T₀ space is a direct factor of `X`. -/
theorem babelCube_nonempty_homeomorph_iff_brouwer (X : Type) [TopologicalSpace X]
    [Nonempty X] [SecondCountableTopology X] [SpectralSpace X] :
    Nonempty (X ≃ₜ BabelCube) ↔ DependsOnFiniteFactor X ∧ AllFactors X := by
  constructor
  · rintro ⟨e⟩
    refine ⟨(dependsOnFiniteFactor_pi BabelCube.Factor).of_homeomorph e.symm, ?_⟩
    intro F _ _ _ _
    obtain ⟨R, _, ⟨g⟩⟩ := babelCube_allFactors F
    exact ⟨R, inferInstance, ⟨e.trans g⟩⟩
  · rintro ⟨hdep, hall⟩
    obtain ⟨G, _, _, _, _, ⟨e⟩⟩ := nonempty_homeomorph_pi_nat_of_dependsOnFiniteFactor X hdep
    have hallG : AllFactors (∀ n, G n) := by
      intro F _ _ _ _
      obtain ⟨R, _, ⟨g⟩⟩ := hall F
      exact ⟨R, inferInstance, ⟨e.symm.trans g⟩⟩
    obtain ⟨f⟩ := (babelCube_nonempty_homeomorph_pi_nat_iff G).mpr hallG
    exact ⟨e.trans f⟩

/-- Spectral-map formulation of `babelCube_nonempty_homeomorph_iff_brouwer`. -/
theorem babelCube_nonempty_homeomorph_iff_brouwer_spectralMap (X : Type) [TopologicalSpace X]
    [Nonempty X] [SecondCountableTopology X] [SpectralSpace X] :
    Nonempty (X ≃ₜ BabelCube) ↔ SpectralMapFactors X ∧ AllFactors X := by
  rw [babelCube_nonempty_homeomorph_iff_brouwer, dependsOnFiniteFactor_iff_spectralMapFactors]

/-! ### Sharpness: why neither hypothesis can be dropped -/

/-- `ω + 1` equipped with the Scott topology (open sets are `∅` and `[n, ∞]` for `n : ℕ`). -/
inductive ScottNat : Type
  | nat (n : ℕ)
  | top
  deriving DecidableEq

namespace ScottNat

/-- The linear order `0 < 1 < 2 < ⋯ < top` on `ScottNat`. -/
def le : ScottNat → ScottNat → Prop
  | _, top => True
  | top, nat _ => False
  | nat m, nat n => m ≤ n

instance : LE ScottNat := ⟨le⟩

/-- The upward ray `{x : ScottNat | nat n ≤ x}`. -/
def ray (n : ℕ) : Set ScottNat := {x | nat n ≤ x}

instance : Nonempty ScottNat := ⟨top⟩

/-- Reflexivity of `≤` on `ScottNat`. -/
theorem le_refl' (x : ScottNat) : x ≤ x := by
  cases x with
  | nat n => exact Nat.le_refl n
  | top => trivial

/-- Transitivity of `≤` on `ScottNat`. -/
theorem le_trans' {x y z : ScottNat} (h1 : x ≤ y) (h2 : y ≤ z) : x ≤ z := by
  cases x <;> cases y <;> cases z
  · exact Nat.le_trans h1 h2
  · trivial
  · exact False.elim h2
  · trivial
  · exact False.elim h1
  · exact False.elim h1
  · exact False.elim h2
  · trivial

/-- Antisymmetry of `≤` on `ScottNat`. -/
theorem le_antisymm' {x y : ScottNat} (h1 : x ≤ y) (h2 : y ≤ x) : x = y := by
  cases x <;> cases y
  · exact congrArg nat (Nat.le_antisymm h1 h2)
  · exact False.elim h2
  · exact False.elim h1
  · rfl

/-- Totality of `≤` on `ScottNat`. -/
theorem le_total' (x y : ScottNat) : x ≤ y ∨ y ≤ x := by
  cases x <;> cases y
  · exact Nat.le_total _ _
  · exact Or.inl trivial
  · exact Or.inr trivial
  · exact Or.inl trivial

/-- `top` is the greatest element of `ScottNat`. -/
theorem nat_le_top (n : ℕ) : nat n ≤ top := trivial

/-- `nat 0` is the least element of `ScottNat`. -/
theorem zero_le' (x : ScottNat) : nat 0 ≤ x := by
  cases x with
  | nat n => exact Nat.zero_le n
  | top => trivial

/-- Membership of `nat k` in `ray n`. -/
theorem mem_ray_nat (n k : ℕ) : nat k ∈ ray n ↔ n ≤ k := Iff.rfl

/-- Membership of `top` in `ray n`. -/
theorem mem_ray_top (n : ℕ) : top ∈ ray n := trivial

instance : TopologicalSpace ScottNat where
  IsOpen s := s = ∅ ∨ ∃ n : ℕ, s = ray n
  isOpen_univ := Or.inr ⟨0, by ext x; simp [ray, zero_le']⟩
  isOpen_inter := by
    rintro s t (rfl | ⟨m, rfl⟩) (rfl | ⟨n, rfl⟩)
    · exact Or.inl (Set.empty_inter _)
    · exact Or.inl (Set.empty_inter _)
    · exact Or.inl (Set.inter_empty _)
    · refine Or.inr ⟨max m n, ?_⟩
      ext x
      cases x with
      | top => simp only [mem_inter_iff, mem_ray_top, and_self]
      | nat k => simp only [mem_inter_iff, mem_ray_nat, max_le_iff]
  isOpen_sUnion := by
    classical
    intro S hS
    by_cases hall : ∀ s ∈ S, s = ∅
    · refine Or.inl ?_
      ext x
      simp only [Set.mem_sUnion, Set.mem_empty_iff_false, iff_false, not_exists, not_and]
      intro s hs
      rw [hall s hs]
      exact Set.notMem_empty x
    · push Not at hall
      have hex : ∃ n : ℕ, ray n ∈ S := by
        obtain ⟨s, hsS, hsne⟩ := hall
        rcases hS s hsS with rfl | ⟨n, rfl⟩
        · exact (hsne.ne_empty rfl).elim
        · exact ⟨n, hsS⟩
      let m : ℕ := Nat.find hex
      have hm : ray m ∈ S := Nat.find_spec hex
      refine Or.inr ⟨m, ?_⟩
      ext x
      simp only [Set.mem_sUnion]
      constructor
      · rintro ⟨s, hsS, hxs⟩
        rcases hS s hsS with rfl | ⟨n, rfl⟩
        · exact (Set.notMem_empty x hxs).elim
        · have hmn : m ≤ n := Nat.find_min' hex hsS
          exact le_trans' (show nat m ≤ nat n from hmn) hxs
      · intro hxm
        exact ⟨ray m, hm, hxm⟩

/-- Every upward ray `ray n` is open in `ScottNat`. -/
theorem isOpen_ray (n : ℕ) : IsOpen (ray n) := Or.inr ⟨n, rfl⟩

/-- Every open subset of `ScottNat` is compact. -/
theorem isCompact_of_isOpen {s : Set ScottNat} (hs : IsOpen s) : IsCompact s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact isCompact_empty
  · refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hcov ((mem_ray_nat n n).mpr le_rfl))
    refine ⟨{i}, ?_⟩
    rcases hUo i with hUi | ⟨k, hUi⟩
    · rw [hUi] at hi
      exact (Set.notMem_empty _ hi).elim
    · rw [hUi] at hi
      have hkn : nat k ≤ nat n := hi
      intro x hx
      exact Set.mem_iUnion₂.mpr
        ⟨i, Finset.mem_singleton_self i, by rw [hUi]; exact le_trans' hkn hx⟩

/-- Specialisation in `ScottNat` is the reverse of the linear order `≤`. -/
theorem specializes_iff (x y : ScottNat) : x ⤳ y ↔ y ≤ x := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    cases y with
    | top =>
      cases x with
      | top => trivial
      | nat m =>
        have hm := h (ray (m + 1)) (isOpen_ray (m + 1)) (nat_le_top (m + 1))
        have hlt : ¬ (m + 1 ≤ m) := by omega
        exact (hlt hm).elim
    | nat k =>
      exact h (ray k) (isOpen_ray k) (le_refl' (nat k))
  · intro hyx U hUo hyU
    rcases hUo with rfl | ⟨n, rfl⟩
    · exact hyU
    · exact le_trans' hyU hyx

instance : T0Space ScottNat := by
  rw [t0Space_iff_inseparable]
  intro x y h
  exact le_antisymm' ((specializes_iff y x).mp h.specializes')
    ((specializes_iff x y).mp h.specializes)

instance : CompactSpace ScottNat := ⟨isCompact_of_isOpen isOpen_univ⟩

instance : PrespectralSpace ScottNat :=
  PrespectralSpace.of_isTopologicalBasis TopologicalSpace.isTopologicalBasis_opens
    fun _ hU ↦ isCompact_of_isOpen hU

instance : QuasiSeparatedSpace ScottNat :=
  ⟨fun _ _ hUo _ hVo _ ↦ isCompact_of_isOpen (hUo.inter hVo)⟩

instance : QuasiSober ScottNat where
  sober {K} hKirr hKcl := by
    rcases hKcl.isOpen_compl with hcompl | ⟨n, hcompl⟩
    · have hKuniv : K = Set.univ := by rw [← compl_compl K, hcompl, compl_empty]
      refine ⟨top, ?_⟩
      rw [hKuniv, isGenericPoint_iff_specializes]
      intro y
      simp only [specializes_iff, Set.mem_univ, iff_true]
      cases y <;> trivial
    · cases n with
      | zero =>
        have hKempty : K = ∅ := by
          rw [← compl_compl K, hcompl]
          ext x
          simp only [ray, zero_le', ofPred_true, compl_univ, mem_empty_iff_false]
        exact (hKirr.nonempty.ne_empty hKempty).elim
      | succ k =>
        refine ⟨nat k, ?_⟩
        rw [isGenericPoint_iff_specializes]
        intro y
        rw [specializes_iff]
        have hyK : y ∈ K ↔ y ∉ ray (k + 1) := by
          rw [← compl_compl K, hcompl, Set.mem_compl_iff]
        rw [hyK]
        cases y with
        | top => simp only [LE.le, le, mem_ray_top, not_true_eq_false]
        | nat m =>
          rw [mem_ray_nat]
          change m ≤ k ↔ ¬ (k + 1 ≤ m)
          omega

instance : SpectralSpace ScottNat := {}

instance : SecondCountableTopology ScottNat := by
  refine ⟨⟨Set.range ray, Set.countable_range ray, ?_⟩⟩
  refine (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (by rintro _ ⟨n, rfl⟩; exact isOpen_ray n) fun x U hx hU ↦ ?_).eq_generateFrom
  change U = ∅ ∨ ∃ n : ℕ, U = ray n at hU
  rcases hU with rfl | ⟨n, rfl⟩
  · exact (Set.notMem_empty x hx).elim
  · exact ⟨ray n, Set.mem_range_self n, hx, Subset.rfl⟩

instance : ConnectedSpace ScottNat := by
  have hpre : PreirreducibleSpace ScottNat := ⟨fun U V hUo hVo hUne hVne ↦ by
    simp only [Set.univ_inter] at hUne hVne ⊢
    change U = ∅ ∨ ∃ m : ℕ, U = ray m at hUo
    change V = ∅ ∨ ∃ n : ℕ, V = ray n at hVo
    rcases hUo with rfl | ⟨m, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    rcases hVo with rfl | ⟨n, rfl⟩
    · exact (hVne.ne_empty rfl).elim
    exact ⟨top, mem_ray_top m, mem_ray_top n⟩⟩
  exact ⟨⟨top⟩⟩

/-- Every nonempty open subset `ray n` of `ScottNat` is homeomorphic to `ScottNat`. -/
def rayHomeomorph (n : ℕ) : (ray n) ≃ₜ ScottNat where
  toFun x :=
    match x.val with
    | top => top
    | nat k => nat (k - n)
  invFun y :=
    match y with
    | top => ⟨top, mem_ray_top n⟩
    | nat k => ⟨nat (k + n), (mem_ray_nat n (k + n)).mpr (Nat.le_add_left n k)⟩
  left_inv := by
    rintro ⟨x, hx⟩
    cases x with
    | top => rfl
    | nat k =>
      have hnk : n ≤ k := (mem_ray_nat n k).mp hx
      apply Subtype.ext
      change nat (k - n + n) = nat k
      rw [Nat.sub_add_cancel hnk]
  right_inv := by
    intro y
    cases y with
    | top => rfl
    | nat k =>
      change nat (k + n - n) = nat k
      rw [Nat.add_sub_cancel]
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo
    change U = ∅ ∨ ∃ m : ℕ, U = ray m at hUo
    rcases hUo with rfl | ⟨m, rfl⟩
    · exact isOpen_empty
    · have hpre : (fun x : ray n ↦ match x.val with | top => top | nat k => nat (k - n)) ⁻¹'
          ray m = Subtype.val ⁻¹' ray (m + n) := by
        ext ⟨x, hx⟩
        cases x with
        | top => simp only [mem_preimage, mem_ray_top]
        | nat k =>
          have hnk : n ≤ k := (mem_ray_nat n k).mp hx
          change nat (k - n) ∈ ray m ↔ nat k ∈ ray (m + n)
          rw [mem_ray_nat, mem_ray_nat]
          omega
      rw [hpre]
      exact (isOpen_ray (m + n)).preimage continuous_subtypeVal
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    change W = ∅ ∨ ∃ m : ℕ, W = ray m at hWo
    rcases hWo with rfl | ⟨m, rfl⟩
    · exact isOpen_empty
    · have hpre : (fun y : ScottNat ↦ match y with
          | top => (⟨top, mem_ray_top n⟩ : ray n)
          | nat k => ⟨nat (k + n), (mem_ray_nat n (k + n)).mpr (Nat.le_add_left n k)⟩) ⁻¹'
            (Subtype.val ⁻¹' ray m) = ray (m - n) := by
        ext y
        cases y with
        | top => simp only [mem_preimage, mem_ray_top]
        | nat k =>
          change nat (k + n) ∈ ray m ↔ nat k ∈ ray (m - n)
          rw [mem_ray_nat, mem_ray_nat]
          omega
      rw [hpre]
      exact isOpen_ray (m - n)

end ScottNat

/-- The product of two spectral spaces is spectral. -/
theorem spectralSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SpectralSpace X] [SpectralSpace Y] : SpectralSpace (X × Y) := by
  have : QuasiSober (X × Y) := by
    rcases isEmpty_or_nonempty X with hX | _
    · exact ⟨fun h _ ↦ (h.nonempty.elim fun p _ ↦ (hX.false p.1).elim)⟩
    rcases isEmpty_or_nonempty Y with hY | _
    · exact ⟨fun h _ ↦ (h.nonempty.elim fun p _ ↦ (hY.false p.2).elim)⟩
    have : SoberSpace X := {}
    have : SoberSpace Y := {}
    exact (soberSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩).toQuasiSober
  have : QuasiSeparatedSpace (X × Y) := by
    refine ⟨fun U V hUo hUc hVo hVc ↦ ?_⟩
    have hfin : ∀ W : Set (X × Y), IsOpen W → IsCompact W →
        ∃ (I : Finset W) (A : W → Set X) (B : W → Set Y),
          (∀ i, IsOpen (A i) ∧ IsCompact (A i) ∧ IsOpen (B i) ∧ IsCompact (B i)) ∧
          W = ⋃ i ∈ I, A i ×ˢ B i := by
      intro W hWo hWc
      have hpt : ∀ p ∈ W, ∃ (A : Set X) (B : Set Y),
          IsOpen A ∧ IsCompact A ∧ IsOpen B ∧ IsCompact B ∧ p ∈ A ×ˢ B ∧ A ×ˢ B ⊆ W := by
        intro ⟨x, y⟩ hp
        obtain ⟨A, B, hAo, hBo, hxA, hyB, hAB⟩ := isOpen_prod_iff.mp hWo x y hp
        obtain ⟨A', ⟨hA'o, hA'c⟩, hxA', hA'A⟩ :=
          PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxA hAo
        obtain ⟨B', ⟨hB'o, hB'c⟩, hyB', hB'B⟩ :=
          PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hyB hBo
        exact ⟨A', B', hA'o, hA'c, hB'o, hB'c, ⟨hxA', hyB'⟩,
          (Set.prod_mono hA'A hB'B).trans hAB⟩
      choose A B hAo hAc hBo hBc hmem hsub using hpt
      have hcov : W ⊆ ⋃ p : W, A p.val p.property ×ˢ B p.val p.property := fun p hp ↦
        Set.mem_iUnion.mpr ⟨⟨p, hp⟩, hmem p hp⟩
      obtain ⟨F, hF⟩ := hWc.elim_finite_subcover
        (fun p : W ↦ A p.val p.property ×ˢ B p.val p.property)
        (fun p ↦ (hAo p.val p.property).prod (hBo p.val p.property)) hcov
      refine ⟨F, fun p ↦ A p.val p.property, fun p ↦ B p.val p.property,
        fun p ↦ ⟨hAo _ _, hAc _ _, hBo _ _, hBc _ _⟩, ?_⟩
      ext z
      refine ⟨fun hz ↦ hF hz, fun hz ↦ ?_⟩
      obtain ⟨p, _, hzp⟩ := Set.mem_iUnion₂.mp hz
      exact hsub p.val p.property hzp
    obtain ⟨I, A₁, B₁, h₁, hUeq⟩ := hfin U hUo hUc
    obtain ⟨J, A₂, B₂, h₂, hVeq⟩ := hfin V hVo hVc
    rw [hUeq, hVeq]
    have hinter : (⋃ i ∈ I, A₁ i ×ˢ B₁ i) ∩ (⋃ j ∈ J, A₂ j ×ˢ B₂ j) =
        ⋃ p ∈ I ×ˢ J, (A₁ p.1 ∩ A₂ p.2) ×ˢ (B₁ p.1 ∩ B₂ p.2) := by
      ext ⟨x, y⟩
      simp only [Set.mem_inter_iff, Set.mem_iUnion, Set.mem_prod, Finset.mem_product, Prod.exists]
      tauto
    rw [hinter]
    refine Finset.isCompact_biUnion _ fun ⟨i, j⟩ _ ↦ ?_
    exact (QuasiSeparatedSpace.inter_isCompact _ _ (h₁ i).1 (h₁ i).2.1 (h₂ j).1 (h₂ j).2.1).prod
      (QuasiSeparatedSpace.inter_isCompact _ _ (h₁ i).2.2.1 (h₁ i).2.2.2 (h₂ j).2.2.1 (h₂ j).2.2.2)
  exact {}

/-- In any product of finite T₀ spaces, every interval `{u | a ⤳ u ∧ u ⤳ b}` that is totally
ordered by specialisation varies in at most one coordinate and is therefore finite. -/
theorem finite_specializes_interval_pi {ι : Type*} (F : ι → Type*)
    [∀ i, TopologicalSpace (F i)] [∀ i, Finite (F i)] [∀ i, T0Space (F i)] (a b : ∀ i, F i)
    (htot : ∀ u v, a ⤳ u → u ⤳ b → a ⤳ v → v ⤳ b → u ⤳ v ∨ v ⤳ u) :
    {u : ∀ i, F i | a ⤳ u ∧ u ⤳ b}.Finite := by
  classical
  by_cases hab : a ⤳ b
  · have hsubsing : {i : ι | a i ≠ b i}.Subsingleton := by
      intro i hi j hj
      by_contra hij
      let u : ∀ k, F k := Function.update b i (a i)
      let v : ∀ k, F k := Function.update b j (a j)
      have hau : a ⤳ u := specializes_pi.mpr fun k ↦ by
        simp only [u]
        by_cases hk : k = i
        · subst hk; simp only [update_self, specializes_rfl]
        · rw [Function.update_of_ne hk]; exact specializes_pi.mp hab k
      have hub : u ⤳ b := specializes_pi.mpr fun k ↦ by
        simp only [u]
        by_cases hk : k = i
        · subst hk; simpa only [update_self] using specializes_pi.mp hab k
        · rw [Function.update_of_ne hk]
      have hav : a ⤳ v := specializes_pi.mpr fun k ↦ by
        simp only [v]
        by_cases hk : k = j
        · subst hk; simp only [update_self, specializes_rfl]
        · rw [Function.update_of_ne hk]; exact specializes_pi.mp hab k
      have hvb : v ⤳ b := specializes_pi.mpr fun k ↦ by
        simp only [v]
        by_cases hk : k = j
        · subst hk; simpa only [update_self] using specializes_pi.mp hab k
        · rw [Function.update_of_ne hk]
      rcases htot u v hau hub hav hvb with huv | hvu
      · have h1 : b j ⤳ a j := by
          have := specializes_pi.mp huv j
          simpa [u, v, Ne.symm hij] using this
        have h2 : a j ⤳ b j := specializes_pi.mp hab j
        exact hj (h2.antisymm h1).eq
      · have h1 : b i ⤳ a i := by
          have := specializes_pi.mp hvu i
          simpa [u, v, hij] using this
        have h2 : a i ⤳ b i := specializes_pi.mp hab i
        exact hi (h2.antisymm h1).eq
    rcases Set.Subsingleton.eq_empty_or_singleton hsubsing with hempty | ⟨i₀, hi₀⟩
    · refine (Set.finite_singleton a).subset fun u ⟨hau, hub⟩ ↦ ?_
      rw [Set.mem_singleton_iff]
      funext k
      have hkeq : a k = b k := by
        by_contra hne
        exact Set.eq_empty_iff_forall_notMem.mp hempty k hne
      have h1 : a k ⤳ u k := specializes_pi.mp hau k
      have h2 : u k ⤳ a k := hkeq ▸ specializes_pi.mp hub k
      exact (h2.antisymm h1).eq
    · refine Set.Finite.of_finite_image (f := fun u : ∀ k, F k ↦ u i₀) (Set.toFinite _) ?_
      intro u ⟨hau, hub⟩ v ⟨hav, hvb⟩ huv
      funext k
      by_cases hk : k = i₀
      · subst hk; exact huv
      · have hkeq : a k = b k := by
          by_contra hne
          have : k ∈ ({i₀} : Set ι) := hi₀ ▸ hne
          exact hk (Set.mem_singleton_iff.mp this)
        have huk : u k = a k :=
          ((hkeq ▸ specializes_pi.mp hub k).antisymm (specializes_pi.mp hau k)).eq
        have hvk : v k = a k :=
          ((hkeq ▸ specializes_pi.mp hvb k).antisymm (specializes_pi.mp hav k)).eq
        exact huk.trans hvk.symm
  · have hempty : {u : ∀ i, F i | a ⤳ u ∧ u ⤳ b} = ∅ := by
      ext u
      simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and]
      exact fun hau hub ↦ hab (hau.trans hub)
    rw [hempty]
    exact Set.finite_empty

/-- For any T₀ nonempty space `A`, `A × ScottNat` is not homeomorphic to any product of finite T₀
spaces. -/
theorem not_nonempty_homeomorph_prod_scottNat_pi_finite (A : Type*) [TopologicalSpace A]
    [Nonempty A] [T0Space A] {ι : Type*} (F : ι → Type*) [∀ i, TopologicalSpace (F i)]
    [∀ i, Finite (F i)] [∀ i, T0Space (F i)] :
    ¬ Nonempty ((A × ScottNat) ≃ₜ ∀ i, F i) := by
  rintro ⟨e⟩
  let a₀ : A := Classical.arbitrary A
  let pTop : A × ScottNat := (a₀, ScottNat.top)
  let pBot : A × ScottNat := (a₀, ScottNat.nat 0)
  have hinterval : ∀ u : A × ScottNat, pTop ⤳ u → u ⤳ pBot → u.1 = a₀ := fun u h1 h2 ↦
    (h2.fst.antisymm h1.fst).eq
  have htot : ∀ u v : ∀ i, F i,
      e pTop ⤳ u → u ⤳ e pBot → e pTop ⤳ v → v ⤳ e pBot → u ⤳ v ∨ v ⤳ u := by
    intro u v h1 h2 h3 h4
    have hu1 : pTop ⤳ e.symm u := by
      have := e.symm.isInducing.specializes_iff.mpr h1
      simpa only [Homeomorph.symm_apply_apply] using this
    have hu2 : e.symm u ⤳ pBot := by
      have := e.symm.isInducing.specializes_iff.mpr h2
      simpa only [Homeomorph.symm_apply_apply] using this
    have hv1 : pTop ⤳ e.symm v := by
      have := e.symm.isInducing.specializes_iff.mpr h3
      simpa only [Homeomorph.symm_apply_apply] using this
    have hv2 : e.symm v ⤳ pBot := by
      have := e.symm.isInducing.specializes_iff.mpr h4
      simpa only [Homeomorph.symm_apply_apply] using this
    have huA : (e.symm u).1 = a₀ := hinterval _ hu1 hu2
    have hvA : (e.symm v).1 = a₀ := hinterval _ hv1 hv2
    rcases ScottNat.le_total' (e.symm u).2 (e.symm v).2 with hle | hle
    · right
      have hspec1 : (e.symm v).1 ⤳ (e.symm u).1 := by rw [hvA, huA]
      have hspec : e.symm v ⤳ e.symm u :=
        specializes_prod.mpr ⟨hspec1, (ScottNat.specializes_iff _ _).mpr hle⟩
      simpa only [specializes_pi,
          Homeomorph.apply_symm_apply] using e.isInducing.specializes_iff.mpr hspec
    · left
      have hspec1 : (e.symm u).1 ⤳ (e.symm v).1 := by rw [huA, hvA]
      have hspec : e.symm u ⤳ e.symm v :=
        specializes_prod.mpr ⟨hspec1, (ScottNat.specializes_iff _ _).mpr hle⟩
      simpa only [specializes_pi,
          Homeomorph.apply_symm_apply] using e.isInducing.specializes_iff.mpr hspec
  have hfin := finite_specializes_interval_pi F (e pTop) (e pBot) htot
  have hinf : Set.Infinite {u : ∀ i, F i | e pTop ⤳ u ∧ u ⤳ e pBot} := by
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ ↦ e (a₀, ScottNat.nat n)) ?_ fun n ↦ ?_
    · intro m n hmn
      have h := congrArg Prod.snd (e.injective hmn)
      exact ScottNat.nat.inj h
    · constructor
      · exact e.isInducing.specializes_iff.mpr
          (specializes_prod.mpr ⟨specializes_rfl,
            (ScottNat.specializes_iff _ _).mpr (ScottNat.nat_le_top n)⟩)
      · exact e.isInducing.specializes_iff.mpr
          (specializes_prod.mpr ⟨specializes_rfl,
            (ScottNat.specializes_iff _ _).mpr (ScottNat.zero_le' (ScottNat.nat n))⟩)
  exact hinf hfin

/-- `ConnectedBabelCube × ScottNat` is a nonempty connected second-countable spectral space in
which every nonempty connected finite T₀ space is a direct factor and every point has a base of
open copies of the whole space, yet it is not homeomorphic to `ConnectedBabelCube`. -/
theorem connectedBabelCube_prod_scottNat_counterexample :
    ConnectedSpace (ConnectedBabelCube × ScottNat) ∧
    SecondCountableTopology (ConnectedBabelCube × ScottNat) ∧
    SpectralSpace (ConnectedBabelCube × ScottNat) ∧
    UniversalFactors (ConnectedBabelCube × ScottNat) ∧
    (∀ (x : ConnectedBabelCube × ScottNat) (U : Set (ConnectedBabelCube × ScottNat)),
      U ∈ 𝓝 x → ∃ V : Set (ConnectedBabelCube × ScottNat),
        IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Nonempty (V ≃ₜ ConnectedBabelCube × ScottNat)) ∧
    ¬ DependsOnFiniteFactor (ConnectedBabelCube × ScottNat) ∧
    ¬ Nonempty ((ConnectedBabelCube × ScottNat) ≃ₜ ConnectedBabelCube) := by
  have : SecondCountableTopology ConnectedBabelCube := ConnectedBabelCube.secondCountableTopology
  have : SpectralSpace ConnectedBabelCube := ConnectedBabelCube.spectralSpace
  have hspec : SpectralSpace (ConnectedBabelCube × ScottNat) := spectralSpace_prod
  have huniv : UniversalFactors (ConnectedBabelCube × ScottNat) := by
    intro F _ _ _ _
    obtain ⟨R, _, ⟨e⟩⟩ := connectedBabelCube_universalFactors F
    exact ⟨R × ScottNat, inferInstance,
      ⟨(e.prodCongr (Homeomorph.refl _)).trans (Homeomorph.prodAssoc F R ScottNat)⟩⟩
  have hopen : ∀ (x : ConnectedBabelCube × ScottNat) (U : Set (ConnectedBabelCube × ScottNat)),
      U ∈ 𝓝 x → ∃ V : Set (ConnectedBabelCube × ScottNat),
        IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Nonempty (V ≃ₜ ConnectedBabelCube × ScottNat) := by
    intro ⟨c, z⟩ U hU
    obtain ⟨U₁, hU₁, U₂, hU₂, hsub⟩ := mem_nhds_prod_iff.mp hU
    obtain ⟨V₁, hV₁U₁, hV₁o, hcV₁, ⟨e₁⟩⟩ := ConnectedBabelCube.exists_open_homeomorph c hU₁
    obtain ⟨W₂, hW₂U₂, hW₂o, hzW₂⟩ := mem_nhds_iff.mp hU₂
    rcases hW₂o with rfl | ⟨n, rfl⟩
    · exact (Set.notMem_empty z hzW₂).elim
    refine ⟨V₁ ×ˢ ScottNat.ray n, hV₁o.prod (ScottNat.isOpen_ray n), ⟨hcV₁, hzW₂⟩,
      (Set.prod_mono hV₁U₁ hW₂U₂).trans hsub,
      ⟨(Homeomorph.Set.prod V₁ (ScottNat.ray n)).trans
        (e₁.prodCongr (ScottNat.rayHomeomorph n))⟩⟩
  have hnot : ¬ Nonempty ((ConnectedBabelCube × ScottNat) ≃ₜ ConnectedBabelCube) :=
    not_nonempty_homeomorph_prod_scottNat_pi_finite ConnectedBabelCube
      (fun i : BabelCube.ConnectedIndex ↦ BabelCube.Factor i.val)
  have hnotdep : ¬ DependsOnFiniteFactor (ConnectedBabelCube × ScottNat) := fun hdep ↦
    hnot ((connectedBabelCube_nonempty_homeomorph_iff_brouwer _).mpr ⟨inferInstance, hdep, huniv⟩)
  exact ⟨inferInstance, inferInstance, hspec, huniv, hopen, hnotdep, hnot⟩

/-- `BabelCube × ScottNat` is a nonempty second-countable spectral space in which every nonempty
finite T₀ space is a direct factor and every point has a base of open copies of the whole space,
yet it is not homeomorphic to `BabelCube`. -/
theorem babelCube_prod_scottNat_counterexample :
    SecondCountableTopology (BabelCube × ScottNat) ∧
    SpectralSpace (BabelCube × ScottNat) ∧
    AllFactors (BabelCube × ScottNat) ∧
    (∀ (x : BabelCube × ScottNat) (U : Set (BabelCube × ScottNat)),
      U ∈ 𝓝 x → ∃ V : Set (BabelCube × ScottNat),
        IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Nonempty (V ≃ₜ BabelCube × ScottNat)) ∧
    ¬ DependsOnFiniteFactor (BabelCube × ScottNat) ∧
    ¬ Nonempty ((BabelCube × ScottNat) ≃ₜ BabelCube) := by
  have : SecondCountableTopology BabelCube := BabelCube.secondCountableTopology
  have : SpectralSpace BabelCube := BabelCube.spectralSpace
  have hspec : SpectralSpace (BabelCube × ScottNat) := spectralSpace_prod
  have hall : AllFactors (BabelCube × ScottNat) := by
    intro F _ _ _ _
    obtain ⟨R, _, ⟨e⟩⟩ := babelCube_allFactors F
    exact ⟨R × ScottNat, inferInstance,
      ⟨(e.prodCongr (Homeomorph.refl _)).trans (Homeomorph.prodAssoc F R ScottNat)⟩⟩
  have hopen : ∀ (x : BabelCube × ScottNat) (U : Set (BabelCube × ScottNat)),
      U ∈ 𝓝 x → ∃ V : Set (BabelCube × ScottNat),
        IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ Nonempty (V ≃ₜ BabelCube × ScottNat) := by
    intro ⟨b, z⟩ U hU
    obtain ⟨U₁, hU₁, U₂, hU₂, hsub⟩ := mem_nhds_prod_iff.mp hU
    obtain ⟨V₁, hV₁U₁, hV₁o, hbV₁, ⟨e₁⟩⟩ := BabelCube.exists_open_homeomorph b hU₁
    obtain ⟨W₂, hW₂U₂, hW₂o, hzW₂⟩ := mem_nhds_iff.mp hU₂
    rcases hW₂o with rfl | ⟨n, rfl⟩
    · exact (Set.notMem_empty z hzW₂).elim
    refine ⟨V₁ ×ˢ ScottNat.ray n, hV₁o.prod (ScottNat.isOpen_ray n), ⟨hbV₁, hzW₂⟩,
      (Set.prod_mono hV₁U₁ hW₂U₂).trans hsub,
      ⟨(Homeomorph.Set.prod V₁ (ScottNat.ray n)).trans
        (e₁.prodCongr (ScottNat.rayHomeomorph n))⟩⟩
  have hnot : ¬ Nonempty ((BabelCube × ScottNat) ≃ₜ BabelCube) :=
    not_nonempty_homeomorph_prod_scottNat_pi_finite BabelCube BabelCube.Factor
  have hnotdep : ¬ DependsOnFiniteFactor (BabelCube × ScottNat) := fun hdep ↦
    hnot ((babelCube_nonempty_homeomorph_iff_brouwer _).mpr ⟨hdep, hall⟩)
  exact ⟨inferInstance, hspec, hall, hopen, hnotdep, hnot⟩

/-! ### Retract counterexamples for both cubes -/

/-- A countable product of nonempty connected finite T₀ spaces (hence connected, second-countable,
spectral, and satisfying `DependsOnFiniteFactor`) in which every nonempty connected finite T₀
space is a retract of every nonempty open subset, yet not homeomorphic to `ConnectedBabelCube`. -/
theorem connectedBabelCube_exists_retract_counterexample :
    ∃ (W : Type) (_ : TopologicalSpace W),
      ConnectedSpace W ∧ SecondCountableTopology W ∧ SpectralSpace W ∧
      DependsOnFiniteFactor W ∧
      (∀ (Q : Type) [TopologicalSpace Q] [Finite Q] [T0Space Q] [ConnectedSpace Q]
        (U : Set W), IsOpen U → U.Nonempty →
          ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s) ∧
      ¬ Nonempty (W ≃ₜ ConnectedBabelCube) := by
  let _ : ∀ i : BabelCube.Index, PartialOrder (BabelCube.Factor i) :=
    fun i ↦ specializationOrder (BabelCube.Factor i)
  have : ∀ i : BabelCube.Index, Topology.IsUpperSet (BabelCube.Factor i) := by
    intro i
    constructor
    ext s
    rw [isOpen_iff_forall_specializes]
    change _ ↔ IsUpperSet s
    exact ⟨fun h x y hxy ↦ h y x hxy, fun h y x hyx ↦ h hyx⟩
  let m : ∀ i : BabelCube.ConnectedIndex, BabelCube.Factor i.val :=
    fun i ↦ Classical.arbitrary (BabelCube.Factor i.val)
  let W : Type := ∀ p : BabelCube.ConnectedIndex × ℕ, FinitePoset.Babel.Tail (m p.1)
  have : ∀ p : BabelCube.ConnectedIndex × ℕ, T0Space (FinitePoset.Babel.Tail (m p.1)) := by
    intro p
    rw [t0Space_iff_inseparable]
    intro x y h
    exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)
  have : ConnectedSpace W := inferInstance
  have : SecondCountableTopology W := inferInstance
  have : SpectralSpace W := BabelCube.spectralSpace_pi_of_finite
  have hdep : DependsOnFiniteFactor W := dependsOnFiniteFactor_pi _
  have hret : ∀ (Q : Type) [TopologicalSpace Q] [Finite Q] [T0Space Q] [ConnectedSpace Q]
      (U : Set W), IsOpen U → U.Nonempty →
        ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s := by
    intro Q _ _ _ _ U hUo hUne
    obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph Q
    have hconn : ConnectedSpace (BabelCube.Factor i) := BabelCube.connectedSpace_of_homeomorph e
    exact FinitePoset.Babel.retract_open_repeated m ⟨i, hconn⟩ e hUo hUne
  have hnot : ¬ Nonempty (W ≃ₜ ConnectedBabelCube) := by
    rintro ⟨e⟩
    let _ : TopologicalSpace (Fin 2) := Topology.upperSet (Fin 2)
    have : Topology.IsUpperSet (Fin 2) := ⟨rfl⟩
    have : T0Space (Fin 2) := by
      rw [t0Space_iff_inseparable]
      intro a b h
      exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
        (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)
    have : ConnectedSpace (Fin 2) := by
      have : PreconnectedSpace (Fin 2) := by
        rw [preconnectedSpace_iff_clopen]
        intro s hs
        by_cases h0 : (0 : Fin 2) ∈ s
        · right
          ext a
          simp only [Set.mem_univ, iff_true]
          exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.isOpen (Fin.zero_le a) h0
        · left
          ext a
          simp only [Set.mem_empty_iff_false, iff_false]
          intro ha
          have hspec : a ⤳ (0 : Fin 2) :=
            Topology.IsUpperSet.specializes_iff_le.mpr (Fin.zero_le a)
          exact h0 (hspec.mem_closed hs.isClosed ha)
      exact ⟨⟨0⟩⟩
    obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (Fin 2)
    have hconnS : ConnectedSpace (BabelCube.Factor iS) := BabelCube.connectedSpace_of_homeomorph eS
    let jS : BabelCube.ConnectedIndex := ⟨iS, hconnS⟩
    let oS : Fin 2 ≃o BabelCube.Factor jS.val :=
      { toEquiv := eS.toEquiv
        map_rel_iff' := fun {a b} ↦ by
          change (eS a : BabelCube.Factor iS) ≤ eS b ↔ a ≤ b
          rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
          exact eS.isInducing.specializes_iff }
    obtain ⟨enorm⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm
    exact (FinitePoset.Babel.no_homeomorph_repeated m jS oS).false (e.trans enorm)
  exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, hdep, hret, hnot⟩

/-- A countable product of nonempty finite T₀ spaces (hence second-countable, spectral, and
satisfying `DependsOnFiniteFactor`) in which every nonempty finite T₀ space is a retract of every
nonempty open subset, yet not homeomorphic to `BabelCube`. -/
theorem babelCube_exists_retract_counterexample :
    ∃ (W : Type) (_ : TopologicalSpace W),
      Nonempty W ∧ SecondCountableTopology W ∧ SpectralSpace W ∧
      DependsOnFiniteFactor W ∧
      (∀ (Q : Type) [TopologicalSpace Q] [Finite Q] [Nonempty Q] [T0Space Q]
        (U : Set W), IsOpen U → U.Nonempty →
          ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s) ∧
      ¬ Nonempty (W ≃ₜ BabelCube) := by
  let _ : ∀ i : BabelCube.Index, PartialOrder (BabelCube.Factor i) :=
    fun i ↦ specializationOrder (BabelCube.Factor i)
  have : ∀ i : BabelCube.Index, Topology.IsUpperSet (BabelCube.Factor i) := by
    intro i
    constructor
    ext s
    rw [isOpen_iff_forall_specializes]
    change _ ↔ IsUpperSet s
    exact ⟨fun h x y hxy ↦ h y x hxy, fun h y x hyx ↦ h hyx⟩
  let m : ∀ i : BabelCube.Index, BabelCube.Factor i :=
    fun i ↦ Classical.arbitrary (BabelCube.Factor i)
  let W : Type := ∀ p : BabelCube.Index × ℕ, FinitePoset.Babel.Tail (m p.1)
  have : ∀ p : BabelCube.Index × ℕ, T0Space (FinitePoset.Babel.Tail (m p.1)) := by
    intro p
    rw [t0Space_iff_inseparable]
    intro x y h
    exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)
  have : Nonempty W := ⟨fun _ ↦ FinitePoset.Babel.Tail.tip⟩
  have : SecondCountableTopology W := inferInstance
  have : SpectralSpace W := BabelCube.spectralSpace_pi_of_finite
  have hdep : DependsOnFiniteFactor W := dependsOnFiniteFactor_pi _
  have hret : ∀ (Q : Type) [TopologicalSpace Q] [Finite Q] [Nonempty Q] [T0Space Q]
      (U : Set W), IsOpen U → U.Nonempty →
        ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s := by
    intro Q _ _ _ _ U hUo hUne
    obtain ⟨i, ⟨e⟩⟩ := BabelCube.exists_homeomorph Q
    exact FinitePoset.Babel.retract_open_repeated m i e hUo hUne
  have hnot : ¬ Nonempty (W ≃ₜ BabelCube) := by
    rintro ⟨e⟩
    let _ : TopologicalSpace (Fin 2) := Topology.upperSet (Fin 2)
    have : Topology.IsUpperSet (Fin 2) := ⟨rfl⟩
    have : T0Space (Fin 2) := by
      rw [t0Space_iff_inseparable]
      intro a b h
      exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
        (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)
    obtain ⟨iS, ⟨eS⟩⟩ := BabelCube.exists_homeomorph (Fin 2)
    let oS : Fin 2 ≃o BabelCube.Factor iS :=
      { toEquiv := eS.toEquiv
        map_rel_iff' := fun {a b} ↦ by
          change (eS a : BabelCube.Factor iS) ≤ eS b ↔ a ≤ b
          rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
          exact eS.isInducing.specializes_iff }
    obtain ⟨enorm⟩ := BabelCube.nonempty_homeomorph_normalForm
    exact (FinitePoset.Babel.no_homeomorph_repeated m iS oS).false (e.trans enorm)
  exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, hdep, hret, hnot⟩

assert_standard_axioms dependsOnFiniteFactor_iff_spectralMapFactors
assert_standard_axioms dependsOnFiniteFactor_iff_exists_pi_nat
assert_standard_axioms connectedBabelCube_nonempty_homeomorph_iff_brouwer
assert_standard_axioms babelCube_nonempty_homeomorph_iff_brouwer
assert_standard_axioms connectedBabelCube_prod_scottNat_counterexample
assert_standard_axioms babelCube_prod_scottNat_counterexample
assert_standard_axioms connectedBabelCube_exists_retract_counterexample
assert_standard_axioms babelCube_exists_retract_counterexample

end BabelCubeBrouwer

end TopologyByExample
