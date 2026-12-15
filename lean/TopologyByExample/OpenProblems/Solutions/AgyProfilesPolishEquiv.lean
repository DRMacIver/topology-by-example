/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.PolishProfiles
import TopologyByExample.Operators.WedgeAt
import TopologyByExample.Spaces.HighDimDispersionPolishSpace
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Polish-profile equivalences (`TBE-OP-4947` ↔ `TBE-OP-6547`, `TBE-OP-5395` ↔ `TBE-OP-0169`)

This file proves two ZFC equivalences linking Polish frontier problems:

1. **`TBE-OP-4947` ↔ `TBE-OP-6547`**:
   `PolishSpacesFrontierDispersionPointNotFpp` ↔ `PolishProfile1001110000011000001000000000000`.
   Given any Polish space `X` with dispersion point `p` and fixed-point-free continuous self-map
   `f : X → X`, wedging `X` at `p` with the double `H₂ = H ∨_q H` of
   `HighDimDispersionPolishSpace.Space` at its dispersion point `q` produces a Polish, connected,
   biconnected, punctiform space with dispersion point `glue`, a countable dispersion set, no
   fixed-point property (retract `H₂` to `f p` and apply `f` on `X`), non-rigidity (swap the two
   copies of `H` while fixing `X`), failure of homogeneity/bihomogeneity/CDH/group structure
   (every autohomeomorphism must fix the unique dispersion point `glue`), and strong infinite
   dimensionality (via the closed embedding of `RSWSpace` into `H ↪ H₂ ↪ W`).

2. **`TBE-OP-5395` ↔ `TBE-OP-0169`**:
   `PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint` ↔
   `LiphamPolishBiconnectedNoDispersion`.
   Every nontrivial Hausdorff biconnected space is totally path-disconnected and hence not
   path-connected, while any non-path-connected space is nontrivial.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesPolishEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.PolishProfiles
open TopologyByExample.Spaces

private theorem wedgeAt_separableSpace {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace X] [SeparableSpace Y] {x₀ : X} {y₀ : Y} :
    SeparableSpace (WedgeAt X Y x₀ y₀) := by
  obtain ⟨DX, hDXc, hDXd⟩ := exists_countable_dense X
  obtain ⟨DY, hDYc, hDYd⟩ := exists_countable_dense Y
  refine ⟨⟨WedgeAt.inl '' DX ∪ WedgeAt.inr '' DY,
    (hDXc.image _).union (hDYc.image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  cases z with
  | glue =>
    have hx₀ : x₀ ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by simpa using hzU
    obtain ⟨x, hxU, hxD⟩ :=
      hDXd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inl) ⟨x₀, hx₀⟩
    exact ⟨WedgeAt.inl x, hxU, Or.inl ⟨x, hxD, rfl⟩⟩
  | left x =>
    have hx : x.val ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by
      simpa [WedgeAt.inl_of_ne x.property] using hzU
    obtain ⟨a, haU, haD⟩ :=
      hDXd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inl) ⟨x.val, hx⟩
    exact ⟨WedgeAt.inl a, haU, Or.inl ⟨a, haD, rfl⟩⟩
  | right y =>
    have hy : y.val ∈ WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by
      simpa [WedgeAt.inr_of_ne y.property] using hzU
    obtain ⟨b, hbU, hbD⟩ :=
      hDYd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inr) ⟨y.val, hy⟩
    exact ⟨WedgeAt.inr b, hbU, Or.inr ⟨b, hbD, rfl⟩⟩

private theorem punctiformSpace_of_t2_biconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [BiconnectedSpace X] : PunctiformSpace X := by
  refine ⟨fun K hKcmp hKconn ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKcmp
  have : BiconnectedSpace K := biconnectedSpace_of_isPreconnected hKconn
  have hsub : Subsingleton K := subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  intro x hx y hy
  exact congrArg Subtype.val (hsub.elim ⟨x, hx⟩ ⟨y, hy⟩)

private theorem exists_ne_of_rsw :
    ∃ a b : HighDimDispersionPolishSpace.Space, a ≠ b := by
  have : Nontrivial RSWSpace := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact rswSpace_not_weaklyInfiniteDimensional ⟨fun A B hAB ↦
      ⟨fun _ ↦ ∅, fun n ↦ ⟨isClosed_empty, A n, (A n)ᶜ,
        by
          by_cases hAne : (A n).Nonempty
          · obtain ⟨x, hx⟩ := hAne
            have hAeq : A n = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hx
            rw [hAeq]; exact isOpen_univ
          · rw [not_nonempty_iff_eq_empty.mp hAne]; exact isOpen_empty,
        by
          by_cases hAne : (A n).Nonempty
          · obtain ⟨x, hx⟩ := hAne
            have hAeq : A n = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hx
            rw [hAeq, compl_univ]; exact isOpen_empty
          · rw [not_nonempty_iff_eq_empty.mp hAne, compl_empty]; exact isOpen_univ,
        disjoint_compl_right, Subset.rfl, (hAB n).2.2.subset_compl_left, by simp⟩,
        iInter_const ∅⟩⟩
  obtain ⟨u, v, huv⟩ := exists_pair_ne RSWSpace
  exact ⟨HighDimDispersionPolishSpace.rswEmbedding u,
    HighDimDispersionPolishSpace.rswEmbedding v,
    fun h ↦ huv (HighDimDispersionPolishSpace.isClosedEmbedding_rswEmbedding.injective h)⟩

private theorem autohomeo_fixes_glue_of_wedge_dispersion
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} [PreconnectedSpace X] [PreconnectedSpace Y]
    (hXn : Nontrivial X) (hYn : Nontrivial Y)
    (hdx : IsTotallyDisconnected ({x₀}ᶜ : Set X))
    (hdy : IsTotallyDisconnected ({y₀}ᶜ : Set Y))
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y))
    (h : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀) :
    h WedgeAt.glue = WedgeAt.glue := by
  have hdisp : HasDispersionPoint (WedgeAt X Y x₀ y₀) :=
    WedgeAt.hasDispersionPoint_of_dispersion hx₀ hy₀ hdx hdy
  have htd_glue : IsTotallyDisconnected ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
    obtain ⟨p, hp⟩ := hdisp.exists_point
    cases p with
    | glue => exact hp
    | left x =>
      have hsub : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ ⊆
          ({WedgeAt.left x}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
        rintro _ ⟨y, _, rfl⟩ heq
        by_cases hy : y = y₀
        · subst hy; simp at heq
        · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
      have hconn : IsPreconnected (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ) :=
        isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn
      have hsing := hp _ hsub hconn
      obtain ⟨y₁, y₂, hy₁₂⟩ := hYn
      exact False.elim (hy₁₂ (WedgeAt.inr_injective (hsing ⟨y₁, trivial, rfl⟩ ⟨y₂, trivial, rfl⟩)))
    | right y =>
      have hsub : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ ⊆
          ({WedgeAt.right y}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
        rintro _ ⟨x, _, rfl⟩ heq
        by_cases hx : x = x₀
        · subst hx; simp at heq
        · rw [WedgeAt.inl_of_ne hx] at heq; cases heq
      have hconn : IsPreconnected (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ) :=
        isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
      have hsing := hp _ hsub hconn
      obtain ⟨x₁, x₂, hx₁₂⟩ := hXn
      exact False.elim (hx₁₂ (WedgeAt.inl_injective (hsing ⟨x₁, trivial, rfl⟩ ⟨x₂, trivial, rfl⟩)))
  have htd_img : IsTotallyDisconnected ({h WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
    have heq : h '' ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) = {h WedgeAt.glue}ᶜ := by
      ext z
      simp [h.image_eq_preimage_symm, h.symm_apply_eq]
    rw [← heq]
    exact h.isEmbedding.isTotallyDisconnected_image.mpr htd_glue
  cases hEq : h WedgeAt.glue with
  | glue => rfl
  | left x =>
    rw [hEq] at htd_img
    have hsub : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ ⊆
        ({WedgeAt.left x}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
      rintro _ ⟨y, _, rfl⟩ heq
      by_cases hy : y = y₀
      · subst hy; simp at heq
      · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
    have hconn : IsPreconnected (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ) :=
      isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn
    have hsing := htd_img _ hsub hconn
    obtain ⟨y₁, y₂, hy₁₂⟩ := hYn
    exact False.elim (hy₁₂ (WedgeAt.inr_injective (hsing ⟨y₁, trivial, rfl⟩ ⟨y₂, trivial, rfl⟩)))
  | right y =>
    rw [hEq] at htd_img
    have hsub : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ ⊆
        ({WedgeAt.right y}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
      rintro _ ⟨x, _, rfl⟩ heq
      by_cases hx : x = x₀
      · subst hx; simp at heq
      · rw [WedgeAt.inl_of_ne hx] at heq; cases heq
    have hconn : IsPreconnected (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ) :=
      isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
    have hsing := htd_img _ hsub hconn
    obtain ⟨x₁, x₂, hx₁₂⟩ := hXn
    exact False.elim (hx₁₂ (WedgeAt.inl_injective (hsing ⟨x₁, trivial, rfl⟩ ⟨x₂, trivial, rfl⟩)))

/-- `TBE-OP-4947` ↔ `TBE-OP-6547`: a Polish space with a dispersion point failing the fixed-point
property exists iff a strongly infinite-dimensional nonhomogeneous nonrigid one exists. -/
theorem op4947_iff_op6547 :
    PolishSpacesFrontierDispersionPointNotFpp ↔
      PolishProfile1001110000011000001000000000000 := by
  constructor
  · rintro ⟨X, tX, hXcm, hXsep, hXdisp, hXnfpp⟩
    let : TopologicalSpace X := tX
    have : IsCompletelyMetrizableSpace X := hXcm
    have : SeparableSpace X := hXsep
    have : PreconnectedSpace X := hXdisp.toPreconnectedSpace
    let := upgradeIsCompletelyMetrizable X
    obtain ⟨p, hp⟩ := hXdisp.exists_point
    have hXnfpp' : ∃ f : X → X, Continuous f ∧ ∀ x : X, f x ≠ x := by
      by_contra hall
      push Not at hall
      exact hXnfpp ⟨hall⟩
    obtain ⟨f, hfcont, hfnfix⟩ := hXnfpp'
    have hXn : Nontrivial X := ⟨⟨p, f p, (hfnfix p).symm⟩⟩
    -- Build the double of `HighDimDispersionPolishSpace.Space` at its dispersion point.
    let H := HighDimDispersionPolishSpace.Space
    have : IsCompletelyMetrizableSpace H :=
      HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
    have : SeparableSpace H := HighDimDispersionPolishSpace.separableSpace
    have hHdisp : HasDispersionPoint H := HighDimDispersionPolishSpace.hasDispersionPoint
    have : PreconnectedSpace H := hHdisp.toPreconnectedSpace
    let := upgradeIsCompletelyMetrizable H
    obtain ⟨q, hq⟩ := hHdisp.exists_point
    obtain ⟨ha, hb, hab⟩ := exists_ne_of_rsw
    have hHn : Nontrivial H := ⟨⟨ha, hb, hab⟩⟩
    let H2 := WedgeAt H H q q
    have : IsCompletelyMetrizableSpace H2 :=
      (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩
    have : SeparableSpace H2 := wedgeAt_separableSpace
    have : T2Space H2 :=
      (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
    have hH2disp : HasDispersionPoint H2 :=
      WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton hq hq
    have : PreconnectedSpace H2 := hH2disp.toPreconnectedSpace
    have hH2td : IsTotallyDisconnected ({WedgeAt.glue}ᶜ : Set H2) := by
      obtain ⟨r, hr⟩ := hH2disp.exists_point
      have hfix : r = WedgeAt.glue := by
        cases r with
        | glue => rfl
        | left u =>
          have hsub : WedgeAt.inr (x₀ := q) (y₀ := q) '' univ ⊆ ({WedgeAt.left u}ᶜ : Set H2) := by
            rintro _ ⟨y, _, rfl⟩ heq
            by_cases hy : y = q
            · subst hy; simp at heq
            · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
          have hsing := hr _ hsub (isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn)
          exact False.elim
            (hab (WedgeAt.inr_injective (hsing ⟨ha, trivial, rfl⟩ ⟨hb, trivial, rfl⟩)))
        | right u =>
          have hsub : WedgeAt.inl (x₀ := q) (y₀ := q) '' univ ⊆ ({WedgeAt.right u}ᶜ : Set H2) := by
            rintro _ ⟨y, _, rfl⟩ heq
            by_cases hy : y = q
            · subst hy; simp at heq
            · rw [WedgeAt.inl_of_ne hy] at heq; cases heq
          have hsing := hr _ hsub (isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn)
          exact False.elim
            (hab (WedgeAt.inl_injective (hsing ⟨ha, trivial, rfl⟩ ⟨hb, trivial, rfl⟩)))
      exact hfix ▸ hr
    have hH2n : Nontrivial H2 :=
      ⟨⟨WedgeAt.inl ha, WedgeAt.inl hb, fun h ↦ hab (WedgeAt.inl_injective h)⟩⟩
    -- Wedge `X` with `H2` at their dispersion points.
    let W := WedgeAt X H2 p WedgeAt.glue
    have : IsCompletelyMetrizableSpace W :=
      (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩
    have : SeparableSpace W := wedgeAt_separableSpace
    have : T2Space W :=
      (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
    have hWdisp : HasDispersionPoint W :=
      WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton hp hH2td
    have : PreconnectedSpace W := hWdisp.toPreconnectedSpace
    have : BiconnectedSpace W := HasDispersionPoint.biconnectedSpace
    have : PunctiformSpace W := punctiformSpace_of_t2_biconnected
    have : HasCountableDispersionSet W := HasDispersionPoint.hasCountableDispersionSet
    have hWfix : ∀ h : W ≃ₜ W, h WedgeAt.glue = WedgeAt.glue := fun h ↦
      autohomeo_fixes_glue_of_wedge_dispersion hXn hH2n hp hH2td
        isClosed_singleton isClosed_singleton h
    have hWnfpp : ¬ FixedPointProperty W := by
      intro hFPP
      let g : W → W := WedgeAt.paste (WedgeAt.inl ∘ f) (fun _ ↦ WedgeAt.inl (f p))
      have hgcont : Continuous g :=
        WedgeAt.continuous_paste (WedgeAt.continuous_inl.comp hfcont) continuous_const rfl
      obtain ⟨w, hw⟩ := hFPP.out g hgcont
      cases w with
      | glue =>
        change WedgeAt.inl (f p) = WedgeAt.glue at hw
        rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hw
        exact hfnfix p (WedgeAt.inl_injective hw)
      | left x =>
        change WedgeAt.inl (f x.val) = WedgeAt.left x at hw
        rw [← WedgeAt.inl_of_ne x.property] at hw
        exact hfnfix x.val (WedgeAt.inl_injective hw)
      | right y =>
        change WedgeAt.inl (f p) = WedgeAt.right y at hw
        rw [← WedgeAt.inr_of_ne y.property] at hw
        exact y.property (WedgeAt.inl_eq_inr_iff.mp hw).2
    have hWnHom : ¬ HomogeneousSpace W := by
      intro hHom
      obtain ⟨h, hh⟩ := hHom.out WedgeAt.glue (WedgeAt.inl (f p))
      have hEq : WedgeAt.inl (f p) = (WedgeAt.glue : W) := hh.symm.trans (hWfix h)
      rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hEq
      exact hfnfix p (WedgeAt.inl_injective hEq)
    have hWnBiH : ¬ BihomogeneousSpace W := fun hBiH ↦
      hWnHom ⟨fun x y ↦ let ⟨h, hh, _⟩ := hBiH.out x y; ⟨h, hh⟩⟩
    have hWnGrp : ¬ AdmitsTopologicalGroupStructure W := by
      rintro ⟨_, _⟩
      refine hWnHom ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
    have hWnCdh : ¬ CountableDenseHomogeneousSpace W := by
      intro hCdh
      obtain ⟨D, hDc, hDd⟩ := exists_countable_dense W
      let D₁ : Set W := insert WedgeAt.glue D
      let D₂ : Set W := D \ {WedgeAt.glue}
      have hD₁c : D₁.Countable := hDc.insert _
      have hD₁d : Dense D₁ := hDd.mono (subset_insert _ _)
      have hD₂c : D₂.Countable := hDc.mono sdiff_subset
      have hD₂d : Dense D₂ := by
        rw [dense_iff_inter_open]
        intro U hUo ⟨w, hwU⟩
        have hnotiso : ¬ IsOpen ({WedgeAt.glue} : Set W) := fun hopen ↦ by
          have hmem : WedgeAt.inl (f p) ∈ ({WedgeAt.glue} : Set W) :=
            (IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ ⟨WedgeAt.glue, rfl⟩) ▸ mem_univ _
          rw [mem_singleton_iff, ← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hmem
          exact hfnfix p (WedgeAt.inl_injective hmem)
        have hne : (U \ {WedgeAt.glue}).Nonempty := by
          by_contra hem
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
          exact hnotiso ((Subset.antisymm hem fun _ h ↦ h ▸ hem hwU ▸ hwU) ▸ hUo)
        obtain ⟨z, ⟨hzU, hzng⟩, hzD⟩ :=
          hDd.inter_open_nonempty _ (hUo.sdiff isClosed_singleton) hne
        exact ⟨z, hzU, hzD, hzng⟩
      obtain ⟨h, hh⟩ := hCdh.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
      have hmem : h WedgeAt.glue ∈ D₂ := hh ▸ mem_image_of_mem h (mem_insert _ _)
      rw [hWfix h] at hmem
      exact hmem.2 rfl
    have hWnRig : ¬ RigidSpace W := by
      intro hRig
      let sH2 : H2 ≃ₜ H2 := WedgeAt.swapHomeomorph
      have hsglue : sH2 WedgeAt.glue = WedgeAt.glue := rfl
      let fwd : W → W := WedgeAt.paste WedgeAt.inl (fun y ↦ WedgeAt.inr (sH2 y))
      have hfwd_cont : Continuous fwd :=
        WedgeAt.continuous_paste WedgeAt.continuous_inl
          (WedgeAt.continuous_inr.comp sH2.continuous) (by simp [hsglue])
      have hinv : ∀ w : W, fwd (fwd w) = w := by
        intro w
        cases w with
        | glue =>
          dsimp only [fwd]
          rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2)),
            WedgeAt.paste_inl, WedgeAt.paste_inl, WedgeAt.inl_base]
        | left x =>
          change fwd (WedgeAt.inl x.val) = WedgeAt.left x
          dsimp only [fwd]
          rw [WedgeAt.paste_inl, WedgeAt.inl_of_ne x.property]
        | right y =>
          change fwd (WedgeAt.inr (sH2 y.val)) = WedgeAt.right y
          dsimp only [fwd]
          rw [WedgeAt.paste_inr _ _ (by simp [hsglue])]
          have hss : sH2 (sH2 y.val) = y.val := by
            change sH2 (sH2.symm y.val) = y.val
            exact sH2.apply_symm_apply y.val
          rw [hss]
          exact WedgeAt.inr_of_ne y.property
      let eW : W ≃ₜ W :=
        { toFun := fwd, invFun := fwd, left_inv := hinv, right_inv := hinv,
          continuous_toFun := hfwd_cont, continuous_invFun := hfwd_cont }
      have heq := hRig.out eW
      have hpt : ∃ u : H, u ≠ q := by
        by_cases h1 : ha = q
        · exact ⟨hb, h1 ▸ hab.symm⟩
        · exact ⟨ha, h1⟩
      obtain ⟨u, hu⟩ := hpt
      have hne : (WedgeAt.left ⟨u, hu⟩ : H2) ≠ WedgeAt.glue := by intro h; cases h
      have hval := congrArg (fun k : W ≃ₜ W ↦ k (WedgeAt.right ⟨WedgeAt.left ⟨u, hu⟩, hne⟩)) heq
      change WedgeAt.inr (WedgeAt.right ⟨u, hu⟩) =
        WedgeAt.right ⟨WedgeAt.left ⟨u, hu⟩, hne⟩ at hval
      have hne2 : (WedgeAt.right ⟨u, hu⟩ : H2) ≠ WedgeAt.glue := by intro h; cases h
      rw [WedgeAt.inr_of_ne hne2] at hval
      cases hval
    have hWnWid : ¬ WeaklyInfiniteDimensionalSpace W := by
      intro _
      have hemb1 : IsClosedEmbedding HighDimDispersionPolishSpace.rswEmbedding :=
        HighDimDispersionPolishSpace.isClosedEmbedding_rswEmbedding
      have hemb2 : IsClosedEmbedding (WedgeAt.inl (X := H) (Y := H) (x₀ := q) (y₀ := q)) :=
        WedgeAt.isClosedEmbedding_inl isClosed_singleton
      have hemb3 : IsClosedEmbedding
          (WedgeAt.inr (X := X) (Y := H2) (x₀ := p) (y₀ := WedgeAt.glue)) :=
        WedgeAt.isClosedEmbedding_inr isClosed_singleton
      exact rswSpace_not_weaklyInfiniteDimensional
        (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
          (hemb3.comp (hemb2.comp hemb1)))
    exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      hWdisp, inferInstance, inferInstance, hWnfpp, hWnHom, hWnBiH, hWnCdh, hWnGrp, hWnRig, hWnWid⟩
  · rintro ⟨X, tX, hcm, hsep, _, _, hdisp, _, _, hnfpp, _, _, _, _, _, _⟩
    exact ⟨X, tX, hcm, hsep, hdisp, hnfpp⟩

/-- `TBE-OP-5395` ↔ `TBE-OP-0169`: a Polish biconnected space without a dispersion point is
automatically totally path-disconnected (hence not path-connected when nontrivial), and any
non-path-connected space is nontrivial. -/
theorem op5395_iff_op0169 :
    PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint ↔
      LiphamPolishBiconnectedNoDispersion := by
  constructor
  · rintro ⟨X, tX, hbic, hcm, hndisp, hnpc, hsep⟩
    let : TopologicalSpace X := tX
    have hnt : Nontrivial X := by
      by_contra h
      rw [not_nontrivial_iff_subsingleton] at h
      exact hnpc ⟨fun x y ↦ Subsingleton.elim x y ▸ Joined.refl x⟩
    exact ⟨X, tX, hnt, hsep, hcm, hbic, hndisp⟩
  · rintro ⟨X, tX, hnt, hsep, hcm, hbic, hndisp⟩
    let : TopologicalSpace X := tX
    have : IsCompletelyMetrizableSpace X := hcm
    let := upgradeIsCompletelyMetrizable X
    have : BiconnectedSpace X := hbic
    have hnpc : ¬ PathPreconnectedSpace X := by
      intro hpc
      have htpd : TotallyPathDisconnectedSpace X := BiconnectedSpace.totallyPathDisconnectedSpace
      obtain ⟨x, y, hxy⟩ := hnt
      exact hxy (htpd.eq_of_joined x y (hpc.joined x y))
    exact ⟨X, tX, hbic, hcm, hndisp, hnpc, hsep⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesPolishEquiv
