/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Equivalence of Kunen's and Arhangel'skii's homogeneous-product problems for zero-dimensional
compacta (`TBE-OP-0790` ↔ `TBE-OP-0400`)

This file proves in ZFC that Kunen's problem (`TBE-OP-0400`: every nonempty zero-dimensional
compact Hausdorff space `X` is a factor of a homogeneous compact Hausdorff product `X × Y`) is
equivalent to Arhangel'skii's problem (`TBE-OP-0790`: every nonempty zero-dimensional compact
Hausdorff space `X` is a factor of a homogeneous compact Hausdorff product `X × Z` with `Z` also
zero-dimensional).

Given a compact Hausdorff space `Y` such that `X × Y` is homogeneous, we pass to the space
`Z := ConnectedComponents Y` of connected components of `Y`:
1. By Šura-Bura's theorem (`connectedComponent_eq_iInter_isClopen`), every connected component of
   a compact Hausdorff space equals the intersection of all clopen sets containing it. Hence
   `ConnectedComponents Y` is compact, Hausdorff, and zero-dimensional (saturated clopen sets in
   `Y` descend to a clopen basis of `ConnectedComponents Y`).
2. Because `X` is zero-dimensional and Hausdorff, it is totally disconnected, so the connected
   component of `(x, y)` in `X × Y` is `{x} × connectedComponent y`. The quotient projection
   `ConnectedComponents (X × Y) → X × ConnectedComponents Y` is therefore a continuous bijection
   between compact Hausdorff spaces, hence a homeomorphism.
3. Every autohomeomorphism `h` of `X × Y` induces an autohomeomorphism of
   `ConnectedComponents (X × Y)`. Conjugating by the canonical homeomorphism shows that
   `X × ConnectedComponents Y` is homogeneous.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv10

open TopologyByExample
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open TopologyByExample.OpenProblems.QagtPartQ1

section ConnectedComponentsCompact

variable {Y : Type*} [TopologicalSpace Y]

/-- A clopen set in any topological space is saturated with respect to connected components. -/
private lemma mem_isClopen_iff_of_connectedComponent_eq {C : Set Y} (hC : IsClopen C)
    {y₁ y₂ : Y} (h : connectedComponent y₁ = connectedComponent y₂) : y₁ ∈ C ↔ y₂ ∈ C := by
  have h12 : y₂ ∈ connectedComponent y₁ := h ▸ mem_connectedComponent
  constructor
  · intro hy₁
    by_contra hy₂
    have hsub : connectedComponent y₁ ⊆ C ∪ Cᶜ := fun _ _ ↦ em _
    rcases isPreconnected_connectedComponent.subset_or_subset hC.isOpen hC.compl.isOpen
      disjoint_compl_right hsub with hle | hle
    · exact hy₂ (hle h12)
    · exact hle mem_connectedComponent hy₁
  · intro hy₂
    by_contra hy₁
    have hsub : connectedComponent y₁ ⊆ C ∪ Cᶜ := fun _ _ ↦ em _
    rcases isPreconnected_connectedComponent.subset_or_subset hC.isOpen hC.compl.isOpen
      disjoint_compl_right hsub with hle | hle
    · exact hy₁ (hle mem_connectedComponent)
    · exact hle h12 hy₂

/-- The image of a clopen set in `ConnectedComponents Y` has preimage equal to the original set,
hence is clopen in the quotient topology. -/
private lemma isClopen_image_connectedComponents {C : Set Y} (hC : IsClopen C) :
    IsClopen (ConnectedComponents.mk '' C) := by
  have hpre : ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C) = C := by
    ext y
    constructor
    · rintro ⟨z, hzC, hzy⟩
      have hcc : connectedComponent z = connectedComponent y :=
        ConnectedComponents.coe_eq_coe.mp hzy
      exact (mem_isClopen_iff_of_connectedComponent_eq hC hcc).mp hzC
    · intro hyC
      exact ⟨y, hyC, rfl⟩
  constructor
  · rw [← isOpen_compl_iff]
    change IsOpen (ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C)ᶜ)
    rw [preimage_compl, hpre]
    exact hC.compl.isOpen
  · change IsOpen (ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C))
    rw [hpre]
    exact hC.isOpen

/-- The space of connected components of a compact space is compact. -/
private lemma compactSpace_connectedComponents [CompactSpace Y] :
    CompactSpace (ConnectedComponents Y) := by
  constructor
  rw [← ConnectedComponents.surjective_coe.range_eq]
  exact isCompact_range ConnectedComponents.continuous_coe

/-- By Šura-Bura's theorem, the space of connected components of a compact Hausdorff space is
Hausdorff. -/
private lemma t2Space_connectedComponents [CompactSpace Y] [T2Space Y] :
    T2Space (ConnectedComponents Y) := by
  refine ⟨fun c₁ c₂ hne ↦ ?_⟩
  obtain ⟨y₁, rfl⟩ := ConnectedComponents.surjective_coe c₁
  obtain ⟨y₂, rfl⟩ := ConnectedComponents.surjective_coe c₂
  have hnotmem : y₂ ∉ connectedComponent y₁ := fun h ↦
    hne (ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq h))
  rw [connectedComponent_eq_iInter_isClopen y₁] at hnotmem
  simp only [mem_iInter, not_forall] at hnotmem
  rcases hnotmem with ⟨C, hy₂C⟩
  have hUcl : IsClopen (ConnectedComponents.mk '' C.val) :=
    isClopen_image_connectedComponents C.prop.1
  refine ⟨ConnectedComponents.mk '' C.val, (ConnectedComponents.mk '' C.val)ᶜ,
    hUcl.isOpen, hUcl.compl.isOpen, ⟨y₁, C.prop.2, rfl⟩, ?_, disjoint_compl_right⟩
  rintro ⟨z, hzC, hzy⟩
  have hcc : connectedComponent z = connectedComponent y₂ :=
    ConnectedComponents.coe_eq_coe.mp hzy
  exact hy₂C ((mem_isClopen_iff_of_connectedComponent_eq C.prop.1 hcc).mp hzC)

/-- By Šura-Bura's theorem, the space of connected components of a compact Hausdorff space is
zero-dimensional (saturated clopen sets form a clopen basis). -/
private lemma zeroDimensionalSpace_connectedComponents [CompactSpace Y] [T2Space Y] :
    ZeroDimensionalSpace (ConnectedComponents Y) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro c
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hUs, hUo, hcU⟩ := mem_nhds_iff.mp hs
    obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe c
    let W : Set Y := ConnectedComponents.mk ⁻¹' U
    have hWo : IsOpen W := hUo.preimage ConnectedComponents.continuous_coe
    have hcc_sub : connectedComponent y ⊆ W := by
      intro z hz
      change ConnectedComponents.mk z ∈ U
      rw [← ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq hz)]
      exact hcU
    have hWc_compact : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
    let 𝒞 := {C : Set Y // IsClopen C ∧ y ∈ C}
    have hcov : Wᶜ ⊆ ⋃ C : 𝒞, C.valᶜ := by
      intro z hzW
      have hz_not : z ∉ connectedComponent y := fun hz ↦ hzW (hcc_sub hz)
      rw [connectedComponent_eq_iInter_isClopen y] at hz_not
      simp only [mem_iInter, not_forall] at hz_not
      rcases hz_not with ⟨C, hzC⟩
      exact mem_iUnion.mpr ⟨C, hzC⟩
    obtain ⟨F, hFcov⟩ := hWc_compact.elim_finite_subcover (fun C : 𝒞 ↦ C.valᶜ)
      (fun C ↦ C.prop.1.compl.isOpen) hcov
    let K : Set Y := ⋂ C ∈ F, C.val
    have hyK : y ∈ K := mem_iInter₂.mpr fun C _ ↦ C.prop.2
    have hKcl : IsClopen K := isClopen_biInter_finset fun C _ ↦ C.prop.1
    have hKW : K ⊆ W := by
      intro z hzK
      by_contra hzW
      obtain ⟨C, hCF, hzCc⟩ := mem_iUnion₂.mp (hFcov hzW)
      exact hzCc (mem_iInter₂.mp hzK C hCF)
    refine ⟨ConnectedComponents.mk '' K,
      ⟨isClopen_image_connectedComponents hKcl, ⟨y, hyK, rfl⟩⟩, ?_⟩
    rintro _ ⟨z, hzK, rfl⟩
    exact hUs (hKW hzK)
  · rintro ⟨V, ⟨hVcl, hcV⟩, hVs⟩
    exact Filter.mem_of_superset (hVcl.isOpen.mem_nhds hcV) hVs

/-- Functorial action of a homeomorphism on `ConnectedComponents`. -/
private def connectedComponentsHomeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (h : A ≃ₜ B) : ConnectedComponents A ≃ₜ ConnectedComponents B where
  toFun := Quotient.lift (fun a ↦ ConnectedComponents.mk (h a)) fun a₁ a₂ hab ↦ by
    apply ConnectedComponents.coe_eq_coe.mpr
    have ha₂ : a₂ ∈ connectedComponent a₁ := by
      have : connectedComponent a₁ = connectedComponent a₂ := hab
      rw [this]
      exact mem_connectedComponent
    exact connectedComponent_eq (h.continuous.mapsTo_connectedComponent a₁ ha₂)
  invFun := Quotient.lift (fun b ↦ ConnectedComponents.mk (h.symm b)) fun b₁ b₂ hbb ↦ by
    apply ConnectedComponents.coe_eq_coe.mpr
    have hb₂ : b₂ ∈ connectedComponent b₁ := by
      have : connectedComponent b₁ = connectedComponent b₂ := hbb
      rw [this]
      exact mem_connectedComponent
    exact connectedComponent_eq (h.symm.continuous.mapsTo_connectedComponent b₁ hb₂)
  left_inv c := by
    obtain ⟨a, rfl⟩ := ConnectedComponents.surjective_coe c
    change ConnectedComponents.mk (h.symm (h a)) = ConnectedComponents.mk a
    simp
  right_inv c := by
    obtain ⟨b, rfl⟩ := ConnectedComponents.surjective_coe c
    change ConnectedComponents.mk (h (h.symm b)) = ConnectedComponents.mk b
    simp
  continuous_toFun := continuous_quot_lift _ (ConnectedComponents.continuous_coe.comp h.continuous)
  continuous_invFun :=
    continuous_quot_lift _ (ConnectedComponents.continuous_coe.comp h.symm.continuous)

/-- For a zero-dimensional compact Hausdorff space `X` and any compact Hausdorff space `Y`, the
canonical map `ConnectedComponents (X × Y) → X × ConnectedComponents Y` is a homeomorphism. -/
private noncomputable def connectedComponentsProdHomeomorph
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    [CompactSpace Y] [T2Space Y] :
    ConnectedComponents (X × Y) ≃ₜ X × ConnectedComponents Y := by
  have : CompactSpace (ConnectedComponents Y) := compactSpace_connectedComponents
  have : T2Space (ConnectedComponents Y) := t2Space_connectedComponents
  have : CompactSpace (ConnectedComponents (X × Y)) := compactSpace_connectedComponents
  have hX_td : TotallyDisconnectedSpace X := by
    refine ⟨fun S _ hS x₁ hx₁ x₂ hx₂ ↦ ?_⟩
    by_contra hne
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace X) x₁).mem_iff.mp
        ((isClosed_singleton (x := x₂)).isOpen_compl.mem_nhds (by simpa using hne))
    rcases hS.subset_or_subset hUcl.isOpen hUcl.compl.isOpen disjoint_compl_right
      (fun _ _ ↦ em _) with hle | hle
    · exact hUsub (hle hx₂) rfl
    · exact hle hx₁ hx₁U
  let fwd : ConnectedComponents (X × Y) → X × ConnectedComponents Y :=
    Quotient.lift (fun p : X × Y ↦ (p.1, ConnectedComponents.mk p.2)) fun p₁ p₂ hp ↦ by
      have hp₂ : p₂ ∈ connectedComponent p₁ := by
        have : connectedComponent p₁ = connectedComponent p₂ := hp
        rw [this]
        exact mem_connectedComponent
      have h1 : p₁.1 = p₂.1 := by
        have hpre : IsPreconnected (Prod.fst '' connectedComponent p₁) :=
          isPreconnected_connectedComponent.image Prod.fst continuous_fst.continuousOn
        exact hX_td.isTotallyDisconnected_univ _ (subset_univ _) hpre
          ⟨p₁, mem_connectedComponent, rfl⟩ ⟨p₂, hp₂, rfl⟩
      have h2 : ConnectedComponents.mk p₁.2 = ConnectedComponents.mk p₂.2 := by
        apply ConnectedComponents.coe_eq_coe.mpr
        exact connectedComponent_eq (continuous_snd.mapsTo_connectedComponent p₁ hp₂)
      exact Prod.ext h1 h2
  let bwd : X × ConnectedComponents Y → ConnectedComponents (X × Y) :=
    fun q ↦ Quotient.liftOn q.2 (fun y ↦ ConnectedComponents.mk (q.1, y)) fun y₁ y₂ hy ↦ by
      apply ConnectedComponents.coe_eq_coe.mpr
      have hy₂ : y₂ ∈ connectedComponent y₁ := by
        have : connectedComponent y₁ = connectedComponent y₂ := hy
        rw [this]
        exact mem_connectedComponent
      have hconn : IsPreconnected ((fun y : Y ↦ (q.1, y)) '' connectedComponent y₁) :=
        isPreconnected_connectedComponent.image _
          (continuous_const.prodMk continuous_id).continuousOn
      have hsub : (fun y : Y ↦ (q.1, y)) '' connectedComponent y₁ ⊆
          connectedComponent (q.1, y₁) :=
        hconn.subset_connectedComponent ⟨y₁, mem_connectedComponent, rfl⟩
      exact connectedComponent_eq (hsub ⟨y₂, hy₂, rfl⟩)
  let eqv : ConnectedComponents (X × Y) ≃ X × ConnectedComponents Y :=
    { toFun := fwd
      invFun := bwd
      left_inv := fun c ↦ by
        obtain ⟨⟨x, y⟩, rfl⟩ := ConnectedComponents.surjective_coe c
        rfl
      right_inv := fun ⟨x, cy⟩ ↦ by
        obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe cy
        rfl }
  have hcont : Continuous eqv :=
    continuous_quot_lift _ (continuous_fst.prodMk (ConnectedComponents.continuous_coe.comp
      continuous_snd))
  exact Continuous.homeoOfEquivCompactToT2 (f := eqv) hcont

/-- If `X` is zero-dimensional compact Hausdorff, `Y` is compact Hausdorff, and `X × Y` is
homogeneous, then `X × ConnectedComponents Y` is homogeneous. -/
theorem isHomogeneous_prod_connectedComponents
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    [CompactSpace Y] [T2Space Y] (hHom : IsHomogeneousSpace (X × Y)) :
    IsHomogeneousSpace (X × ConnectedComponents Y) := by
  intro p₁ p₂
  obtain ⟨x₁, c₁⟩ := p₁
  obtain ⟨x₂, c₂⟩ := p₂
  obtain ⟨y₁, rfl⟩ := ConnectedComponents.surjective_coe c₁
  obtain ⟨y₂, rfl⟩ := ConnectedComponents.surjective_coe c₂
  obtain ⟨h, hh⟩ := hHom (x₁, y₁) (x₂, y₂)
  let φ : ConnectedComponents (X × Y) ≃ₜ X × ConnectedComponents Y :=
    connectedComponentsProdHomeomorph
  refine ⟨φ.symm.trans ((connectedComponentsHomeomorph h).trans φ), ?_⟩
  change φ (connectedComponentsHomeomorph h (φ.symm (x₁, ConnectedComponents.mk y₁))) =
    (x₂, ConnectedComponents.mk y₂)
  have hsym : φ.symm (x₁, ConnectedComponents.mk y₁) = ConnectedComponents.mk (x₁, y₁) := rfl
  rw [hsym]
  have hmap : connectedComponentsHomeomorph h (ConnectedComponents.mk (x₁, y₁)) =
      ConnectedComponents.mk (x₂, y₂) := by
    change ConnectedComponents.mk (h (x₁, y₁)) = ConnectedComponents.mk (x₂, y₂)
    rw [hh]
  rw [hmap]
  rfl

end ConnectedComponentsCompact

/-- Equivalence `TBE-OP-0790` ↔ `TBE-OP-0400`: Kunen's problem on whether every zero-dimensional
compact Hausdorff space is a factor of a homogeneous compactum is equivalent in ZFC to
Arhangel'skii's problem requiring the cofactor to be zero-dimensional as well. -/
theorem op0790_iff_op0400 :
    ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct ↔
      KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ hne hK hT2 hZD
    obtain ⟨Z, tZ, hZne, hZK, hZT2, _, hHom⟩ := h X hne hK hT2 hZD
    exact ⟨Z, tZ, hZne, hZK, hZT2, hHom⟩
  · intro h X _ hne hK hT2 hZD
    obtain ⟨Y, tY, hYne, hYK, hYT2, hHom⟩ := h X hne hK hT2 hZD
    let : TopologicalSpace Y := tY
    have : Nonempty Y := hYne
    have : CompactSpace Y := hYK
    have : T2Space Y := hYT2
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : ZeroDimensionalSpace X := hZD
    refine ⟨ConnectedComponents Y, inferInstance,
      ⟨ConnectedComponents.mk (Classical.arbitrary Y)⟩,
      compactSpace_connectedComponents, t2Space_connectedComponents,
      zeroDimensionalSpace_connectedComponents,
      isHomogeneous_prod_connectedComponents hHom⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv10
