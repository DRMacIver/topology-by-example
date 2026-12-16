/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeProduct
public import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Batch 8 Worker 8A: Quotient transfers, Helly quotient, cones, and Fedorchuk cone variants

This file establishes five groups of results for the Compact Hausdorff spaces study:

1. **General ZFC quotient and transfer lemmas** (`TopologyByExample.CompactHausdorff`):
   * `frechetUrysohn_of_isClosedMap_surjective` and
     `frechetUrysohn_of_continuous_surjective_compact_t2`: continuous closed surjections preserve
     the Fréchet–Urysohn property.
   * `completelyNormal_of_isClosedMap_surjective` and
     `completelyNormal_of_continuous_surjective_compact_t2`: continuous closed surjections preserve
     complete normality (`T₅*`).
   * `countablyTightSpace_of_isClosedMap_surjective` and
     `countablyTightSpace_of_continuous_surjective_compact_t2`: continuous closed surjections
     preserve countable tightness.
   * `weightAtMostContinuum_of_continuous_surjective_compact_t2`: continuous surjections from
     compact spaces onto Hausdorff spaces preserve weight at most `𝔠`.
   * `hereditarilySeparable_prod_secondCountable` and `hereditarilySeparable_uniformCone`:
     products with second-countable spaces and uniform cones preserve hereditary separability.
   * `ClosedQuotient X F`: the quotient of `X` collapsing a closed subset `F` to a single point,
     with compactness, Hausdorffness, connectedness, separability, Fréchet–Urysohn, complete
     normality, cardinality `≤ 𝔠`, weight `≤ 𝔠`, open embedding of `X \ F`, and failure of first
     countability when `F` is not `G_δ`.
2. **Helly space modulo the embedded Double Arrow** (`TopologyByExample.HellyModDoubleArrow`):
   * `HellyModDoubleArrow.Space`: ZFC compact Hausdorff connected separable Fréchet–Urysohn space
     of cardinality and weight `≤ 𝔠` that is not first countable, not hereditarily separable, and
     not completely normal.
3. **Uniform cone over `OnePointTodorcevicStrongS` under `𝔟 = ℵ₁`**
   (`TopologyByExample.TodorcevicStrongSCone`):
   * `frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable`: under `𝔟 = ℵ₁`, the product
     of `OnePointTodorcevicStrongS` with any first-countable space (in particular `unitInterval`)
     is Fréchet–Urysohn.
   * `TodorcevicStrongSCone.Space`: `UniformCone OnePointTodorcevicStrongS`, which under `𝔟 = ℵ₁`
     is compact Hausdorff, connected, hereditarily separable, Fréchet–Urysohn, of cardinality and
     weight `≤ 𝔠`, not first countable, and not completely normal.
4. **Reduced cone `OnePoint (L × (0, 1])` and connected Nyikos–Bella space under `CH`**
   (`TopologyByExample.ReducedCone`, `TopologyByExample.NyikosBellaChRadialConnected`):
   * `ReducedCone L`: one-point compactification of `L × (0, 1]`, preserving radiality when `L` is
     locally compact, Hausdorff, first countable, and `OnePoint L` is radial, while embedding
     `OnePoint L` as a closed subspace.
   * `NyikosBellaChRadialConnected.Space hCH`: under `CH`, a compact Hausdorff connected separable
     radial space of cardinality and weight `≤ 𝔠` that is not countably tight and not completely
     normal.
5. **`PointedCone` transfers and Fedorchuk cone duplicate variants under `◇`**
   (`TopologyByExample.PointedCone`, `TopologyByExample.FedorchukConeDuplicate`,
   `TopologyByExample.FedorchukConePartialDuplicate`):
   * `PointedCone.countablyTightSpace`, `PointedCone.not_ccc_left`, and
     `PointedCone.not_completelyNormal_left`.
   * `FedorchukConeDuplicate.Space h` and `FedorchukConePartialDuplicate.Space h`: under `◇`,
     connected countably tight non-`ccc` non-`Conv` non-`T₅*` compacta of cardinality `> 𝔠`, with
     weight `> 𝔠` and `≤ 𝔠` respectively.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function
open scoped TopologyByExample OnePoint unitInterval

namespace TopologyByExample

universe u v

/-! ## Part 1: General ZFC quotient and transfer lemmas -/

namespace CompactHausdorff

/-- Every continuous closed surjection preserves the Fréchet–Urysohn property (ZFC). -/
theorem frechetUrysohn_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [FrechetUrysohnSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    FrechetUrysohnSpace Y := ⟨fun A y hy ↦ by
  have hex : ∃ x ∈ closure (f ⁻¹' A), f x = y := by
    by_contra hno
    push Not at hno
    have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    have hcl : IsClosed (f '' closure (f ⁻¹' A)) := hclosed _ isClosed_closure
    have hymem : y ∈ f '' closure (f ⁻¹' A) := closure_minimal hsub hcl hy
    obtain ⟨x, hxcl, hfx⟩ := hymem
    exact hno x hxcl hfx
  obtain ⟨x, hxcl, rfl⟩ := hex
  obtain ⟨u, huA, hutend⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (f ⁻¹' A) hxcl
  exact ⟨f ∘ u, huA, (hf.continuousAt.tendsto).comp hutend⟩⟩

/-- Every continuous surjection from a compact Fréchet–Urysohn space onto a Hausdorff space
produces a Fréchet–Urysohn space (ZFC). -/
theorem frechetUrysohn_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [FrechetUrysohnSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    FrechetUrysohnSpace Y :=
  frechetUrysohn_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous closed surjection preserves complete normality `T₅*` (ZFC). -/
theorem completelyNormal_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompletelyNormalSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    CompletelyNormalSpace Y where
  completely_normal {s t} hst hts := by
    have h1 : Disjoint (closure (f ⁻¹' s)) (f ⁻¹' t) :=
      (hst.preimage f).mono_left (hf.closure_preimage_subset s)
    have h2 : Disjoint (f ⁻¹' s) (closure (f ⁻¹' t)) :=
      (hts.preimage f).mono_right (hf.closure_preimage_subset t)
    obtain ⟨U', V', hU'o, hV'o, hsU', htV', hdisj'⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine separatedNhds_iff_disjoint.1 ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ,
      (hclosed _ hU'o.isClosed_compl).isOpen_compl,
      (hclosed _ hV'o.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
    · intro y hy ⟨x, hxU', hfx⟩
      exact hxU' (hsU' (by simpa [mem_preimage, hfx] using hy))
    · intro y hy ⟨x, hxV', hfx⟩
      exact hxV' (htV' (by simpa [mem_preimage, hfx] using hy))
    · rw [disjoint_left]
      intro y hyU hyV
      obtain ⟨x, rfl⟩ := hsurj y
      have hxU' : x ∈ U' := by
        by_contra h
        exact hyU ⟨x, h, rfl⟩
      have hxV' : x ∈ V' := by
        by_contra h
        exact hyV ⟨x, h, rfl⟩
      exact disjoint_left.1 hdisj' hxU' hxV'

/-- Every continuous surjection from a compact completely normal space onto a Hausdorff space
produces a completely normal space (ZFC). -/
theorem completelyNormal_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [CompletelyNormalSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    CompletelyNormalSpace Y :=
  completelyNormal_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous closed surjection preserves countable tightness (ZFC). -/
theorem countablyTightSpace_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : CountablyTightSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    CountablyTightSpace Y := ⟨fun A y hy ↦ by
  have hex : ∃ x ∈ closure (f ⁻¹' A), f x = y := by
    by_contra hno
    push Not at hno
    have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    obtain ⟨x, hxcl, hfx⟩ := closure_minimal hsub (hclosed _ isClosed_closure) hy
    exact hno x hxcl hfx
  obtain ⟨x, hxcl, rfl⟩ := hex
  obtain ⟨C, hCsub, hCcnt, hxC⟩ := hX.out (f ⁻¹' A) x hxcl
  refine ⟨f '' C, ?_, hCcnt.image f, image_closure_subset_closure_image hf ⟨x, hxC, rfl⟩⟩
  rintro _ ⟨a, ha, rfl⟩
  exact hCsub ha⟩

/-- Every continuous surjection from a compact countably tight space onto a Hausdorff space
produces a countably tight space (ZFC). -/
theorem countablyTightSpace_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [CountablyTightSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    CountablyTightSpace Y :=
  countablyTightSpace_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous surjection from a compact space of weight `≤ 𝔠` onto a Hausdorff space
produces a space of weight `≤ 𝔠` (ZFC). -/
theorem weightAtMostContinuum_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [hX : WeightAtMostContinuum X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    WeightAtMostContinuum Y := by
  classical
  obtain ⟨B, hB, hBcard⟩ := hX.out
  let mkOpen : Finset B → Set Y := fun S ↦ (f '' (⋃ b ∈ S, b.val)ᶜ)ᶜ
  let C : Set (Set Y) := range mkOpen
  refine ⟨⟨C, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨S, rfl⟩
      have hUo : IsOpen (⋃ b ∈ S, b.val) :=
        isOpen_biUnion fun b _ ↦ hB.isOpen b.property
      exact (hf.isClosedMap _ hUo.isClosed_compl).isOpen_compl
    · intro y W hyW hWo
      have hfib : IsCompact (f ⁻¹' {y}) := (isClosed_singleton.preimage hf).isCompact
      have hpre : IsOpen (f ⁻¹' W) := hWo.preimage hf
      have hcov : f ⁻¹' {y} ⊆ ⋃ b : {b : B // b.val ⊆ f ⁻¹' W}, b.val.val := by
        intro x hx
        have hxW : x ∈ f ⁻¹' W := by simpa [mem_preimage, mem_singleton_iff.1 hx] using hyW
        obtain ⟨U, hUB, hxU, hUW⟩ := hB.isOpen_iff.1 hpre x hxW
        exact mem_iUnion.2 ⟨⟨⟨U, hUB⟩, hUW⟩, hxU⟩
      obtain ⟨F, hF⟩ := hfib.elim_finite_subcover
        (fun b : {b : B // b.val ⊆ f ⁻¹' W} ↦ b.val.val)
        (fun b ↦ hB.isOpen b.val.property) hcov
      let S : Finset B := F.image Subtype.val
      refine ⟨mkOpen S, ⟨S, rfl⟩, ?_, ?_⟩
      · rintro ⟨x, hxnot, hfx⟩
        obtain ⟨b, hbF, hxb⟩ := mem_iUnion₂.1 (hF (mem_preimage.2 (mem_singleton_iff.2 hfx)))
        exact hxnot (mem_iUnion₂.2 ⟨b.val, Finset.mem_image_of_mem _ hbF, hxb⟩)
      · intro z hz
        obtain ⟨x, rfl⟩ := hsurj z
        have hxS : x ∈ ⋃ b ∈ S, b.val := by
          by_contra hnot
          exact hz ⟨x, hnot, rfl⟩
        obtain ⟨b, hbS, hxb⟩ := mem_iUnion₂.1 hxS
        obtain ⟨b', _, rfl⟩ := Finset.mem_image.1 hbS
        exact b'.property hxb
  · have hfin : #(Finset B) ≤ (𝔠 : Cardinal.{u}) := by
      rcases finite_or_infinite B with hfinB | hinfB
      · have : Finite (Finset B) := inferInstance
        exact (Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
      · rw [Cardinal.mk_finset_of_infinite]
        exact hBcard
    have h1 : Cardinal.lift.{u, v} #C ≤ Cardinal.lift.{v, u} #(Finset B) := by
      have hsurjC : Surjective (fun S : Finset B ↦ (⟨mkOpen S, ⟨S, rfl⟩⟩ : C)) := by
        rintro ⟨_, S, rfl⟩; exact ⟨S, rfl⟩
      exact Cardinal.lift_mk_le'.2 ⟨⟨Function.surjInv hsurjC, Function.injective_surjInv hsurjC⟩⟩
    have h2 : Cardinal.lift.{v, u} #(Finset B) ≤ (𝔠 : Cardinal.{max u v}) := by
      simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{v, u}.2 hfin
    have h3 := h1.trans h2
    rw [← Cardinal.lift_continuum.{u, v}] at h3
    exact Cardinal.lift_le.{u, v}.1 h3

/-- The product of a hereditarily separable space with a second-countable space is hereditarily
separable (ZFC). -/
theorem hereditarilySeparable_prod_secondCountable {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HereditarilySeparableSpace X] [SecondCountableTopology Y] :
    HereditarilySeparableSpace (X × Y) := ⟨fun S ↦ by
  classical
  obtain ⟨B, hBcnt, _, hBbas⟩ := exists_countable_basis Y
  have hslice : ∀ V : B, ∃ D : Set S, D.Countable ∧
      ∀ p : S, p.val.2 ∈ V.val → ∀ U : Set X, IsOpen U → p.val.1 ∈ U →
        ∃ d ∈ D, d.val.1 ∈ U ∧ d.val.2 ∈ V.val := by
    intro V
    let A : Set X := {x : X | ∃ y ∈ V.val, (x, y) ∈ S}
    have : SeparableSpace A := hX.out A
    obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
    have hpick : ∀ a : A, ∃ y ∈ V.val, (a.val, y) ∈ S := fun a ↦ a.property
    choose y hyV hyS using hpick
    let f : A → S := fun a ↦ ⟨(a.val, y a), hyS a⟩
    refine ⟨f '' E, hEcnt.image f, fun p hpV U hUo hpU ↦ ?_⟩
    have hpA : p.val.1 ∈ A := ⟨p.val.2, hpV, p.property⟩
    have hUsub : IsOpen ((Subtype.val : A → X) ⁻¹' U) := hUo.preimage continuous_subtypeVal
    obtain ⟨a, haU, haE⟩ := hEdense.inter_open_nonempty _ hUsub ⟨⟨p.val.1, hpA⟩, hpU⟩
    exact ⟨f a, ⟨a, haE, rfl⟩, haU, hyV a⟩
  choose D hDcnt hDprop using hslice
  have : Countable B := hBcnt.to_subtype
  let Dtot : Set S := ⋃ V : B, D V
  refine ⟨⟨Dtot, countable_iUnion hDcnt, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo ⟨p, hpW⟩
  rw [isOpen_induced_iff] at hWo
  obtain ⟨O, hOo, rfl⟩ := hWo
  obtain ⟨U, U', hUo, hU'o, hpU, hpU', hsub⟩ := isOpen_prod_iff.1 hOo p.val.1 p.val.2 hpW
  obtain ⟨V, hVB, hpV, hVU'⟩ := hBbas.isOpen_iff.1 hU'o p.val.2 hpU'
  obtain ⟨d, hdD, hdU, hdV⟩ := hDprop ⟨V, hVB⟩ p hpV U hUo hpU
  exact ⟨d, hsub ⟨hdU, hVU' hdV⟩, mem_iUnion.2 ⟨⟨V, hVB⟩, hdD⟩⟩⟩

/-- The uniform-height cone over any hereditarily separable space is hereditarily separable
(ZFC). -/
theorem hereditarilySeparable_uniformCone {X : Type u} [TopologicalSpace X]
    [HereditarilySeparableSpace X] : HereditarilySeparableSpace (UniformCone X) := ⟨fun S ↦ by
  classical
  have hprod : HereditarilySeparableSpace (X × ConeHeight) :=
    hereditarilySeparable_prod_secondCountable
  let T : Set (X × ConeHeight) := UniformCone.of ⁻¹' S
  have : SeparableSpace T := hprod.out T
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense T
  let f : T → S := fun t ↦ ⟨UniformCone.of t.val, t.property⟩
  have hf : Continuous f :=
    Continuous.subtype_mk (UniformCone.continuous_of.comp continuous_subtypeVal) _
  let D : Set S :=
    if h : UniformCone.apex ∈ S then insert ⟨UniformCone.apex, h⟩ (f '' E) else f '' E
  have hDcnt : D.Countable := by
    dsimp only [D]
    split_ifs
    · exact (hEcnt.image f).insert _
    · exact hEcnt.image f
  refine ⟨⟨D, hDcnt, ?_⟩⟩
  intro z
  rcases z with ⟨w, hwS⟩
  cases w with
  | none =>
    apply subset_closure
    have hmem : UniformCone.apex ∈ S := hwS
    change (⟨UniformCone.apex, hmem⟩ : S) ∈ D
    simp [D, hmem]
  | some p =>
    have hsub : f '' E ⊆ D := by
      dsimp only [D]
      split_ifs
      · exact subset_insert _ _
      · exact Subset.rfl
    have hcl : (⟨p, hwS⟩ : T) ∈ closure E := hEdense _
    exact closure_mono hsub (image_closure_subset_closure_image hf ⟨⟨p, hwS⟩, hcl, rfl⟩)⟩

/-! ### Collapsing a closed subset `F ⊆ X` to a single point (`ClosedQuotient`) -/

/-- The quotient of `X` obtained by collapsing a subset `F ⊆ X` to a single point,
realized as `Option {x : X // x ∉ F}`. -/
def ClosedQuotient (X : Type u) (F : Set X) : Type u :=
  Option {x : X // x ∉ F}

namespace ClosedQuotient

variable {X : Type u} {F : Set X}

/-- The collapsed point representing `F`. -/
def pt : ClosedQuotient X F := none

/-- A point outside `F`. -/
def of (x : {x : X // x ∉ F}) : ClosedQuotient X F := some x

/-- The canonical quotient map `X → ClosedQuotient X F` collapsing `F` to `pt`. -/
def quot (x : X) : ClosedQuotient X F := by
  classical
  exact if h : x ∈ F then pt else of ⟨x, h⟩

theorem of_injective : Injective (of : {x : X // x ∉ F} → ClosedQuotient X F) :=
  Option.some_injective _

theorem of_ne_pt (x : {x : X // x ∉ F}) : of x ≠ pt :=
  Option.some_ne_none x

theorem quot_eq_pt_iff (x : X) : quot (F := F) x = pt ↔ x ∈ F := by
  classical
  dsimp only [quot]
  split_ifs with h
  · simp [h]
  · exact ⟨fun heq ↦ False.elim (of_ne_pt ⟨x, h⟩ heq), fun hx ↦ False.elim (h hx)⟩

theorem quot_of_notMem {x : X} (hx : x ∉ F) : quot (F := F) x = of ⟨x, hx⟩ := by
  classical
  simp [quot, hx]

theorem quot_preimage_pt : (quot (F := F)) ⁻¹' {pt} = F := by
  ext x
  exact quot_eq_pt_iff x

theorem quot_comp_subtypeVal :
    (quot (F := F)) ∘ (Subtype.val : {x : X // x ∉ F} → X) = of := by
  funext ⟨x, hx⟩
  exact quot_of_notMem hx

theorem quot_surjective (hFne : F.Nonempty) : Surjective (quot (F := F)) := by
  intro z
  cases z with
  | none =>
    obtain ⟨x₀, hx₀⟩ := hFne
    exact ⟨x₀, (quot_eq_pt_iff x₀).2 hx₀⟩
  | some x =>
    exact ⟨x.val, quot_of_notMem x.property⟩

theorem nonempty : Nonempty (ClosedQuotient X F) := ⟨pt⟩

theorem nontrivial {x : X} (hx : x ∉ F) : Nontrivial (ClosedQuotient X F) :=
  ⟨⟨pt, of ⟨x, hx⟩, (of_ne_pt _).symm⟩⟩

section Topology

variable [TopologicalSpace X]

/-- Quotient topology on `ClosedQuotient X F` coinduced by `quot`. -/
instance instTopologicalSpace : TopologicalSpace (ClosedQuotient X F) :=
  TopologicalSpace.coinduced (quot (F := F)) inferInstance

theorem isOpen_iff (U : Set (ClosedQuotient X F)) :
    IsOpen U ↔ IsOpen ((quot (F := F)) ⁻¹' U) :=
  isOpen_coinduced

theorem isClosed_iff (C : Set (ClosedQuotient X F)) :
    IsClosed C ↔ IsClosed ((quot (F := F)) ⁻¹' C) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_quot : Continuous (quot (F := F)) :=
  continuous_coinduced_rng

theorem continuous_of : Continuous (of : {x : X // x ∉ F} → ClosedQuotient X F) := by
  rw [← quot_comp_subtypeVal]
  exact continuous_quot.comp continuous_subtypeVal

theorem isClosedMap_quot (hF : IsClosed F) : IsClosedMap (quot (F := F)) := by
  intro C hC
  rw [isClosed_iff]
  by_cases hdisj : Disjoint C F
  · have hEq : quot (F := F) ⁻¹' (quot (F := F) '' C) = C := by
      ext x
      constructor
      · rintro ⟨y, hyC, hxy⟩
        have hyF : y ∉ F := disjoint_left.1 hdisj hyC
        have hxF : x ∉ F := fun hx ↦
          hyF ((quot_eq_pt_iff y).1 (hxy.trans ((quot_eq_pt_iff x).2 hx)))
        rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
        have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
        exact hEq' ▸ hyC
      · exact fun hxC ↦ ⟨x, hxC, rfl⟩
    rw [hEq]
    exact hC
  · rw [Set.not_disjoint_iff] at hdisj
    obtain ⟨y₀, hy₀C, hy₀F⟩ := hdisj
    have hEq : quot (F := F) ⁻¹' (quot (F := F) '' C) = C ∪ F := by
      ext x
      constructor
      · rintro ⟨y, hyC, hxy⟩
        by_cases hxF : x ∈ F
        · exact Or.inr hxF
        · have hyF : y ∉ F := fun hy ↦ hxF ((quot_eq_pt_iff x).1 (hxy.symm.trans
            ((quot_eq_pt_iff y).2 hy)))
          rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
          have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
          exact Or.inl (hEq' ▸ hyC)
      · rintro (hxC | hxF)
        · exact ⟨x, hxC, rfl⟩
        · exact ⟨y₀, hy₀C, ((quot_eq_pt_iff y₀).2 hy₀F).trans ((quot_eq_pt_iff x).2 hxF).symm⟩
    rw [hEq]
    exact hC.union hF

theorem isOpen_image_of (hF : IsClosed F) {W : Set ({x : X // x ∉ F})} (hW : IsOpen W) :
    IsOpen (of '' W) := by
  rw [isOpen_iff]
  rw [isOpen_induced_iff] at hW
  obtain ⟨V, hVo, rfl⟩ := hW
  have hEq : quot (F := F) ⁻¹' (of '' (Subtype.val ⁻¹' V)) = V ∩ Fᶜ := by
    ext x
    constructor
    · rintro ⟨⟨y, hyF⟩, hyV, hxy⟩
      have hxF : x ∉ F := fun hx ↦ of_ne_pt ⟨y, hyF⟩ (hxy.trans ((quot_eq_pt_iff x).2 hx))
      rw [quot_of_notMem hxF] at hxy
      have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
      exact ⟨hEq' ▸ hyV, hxF⟩
    · rintro ⟨hxV, hxF⟩
      exact ⟨⟨x, hxF⟩, hxV, (quot_of_notMem hxF).symm⟩
  rw [hEq]
  exact hVo.inter hF.isOpen_compl

theorem isOpenEmbedding_of (hF : IsClosed F) :
    IsOpenEmbedding (of : {x : X // x ∉ F} → ClosedQuotient X F) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of hF)

theorem compactSpace [CompactSpace X] (hFne : F.Nonempty) :
    CompactSpace (ClosedQuotient X F) :=
  (quot_surjective hFne).compactSpace continuous_quot

theorem t2Space [CompactSpace X] [T2Space X] (hF : IsClosed F) :
    T2Space (ClosedQuotient X F) where
  t2 z₁ z₂ hne := by
    have hopen_disj : ∀ U : Set X, IsOpen U → Disjoint U F →
        IsOpen (quot (F := F) '' U) ∧ quot (F := F) ⁻¹' (quot (F := F) '' U) = U := by
      intro U hUo hdisj
      have hpre : quot (F := F) ⁻¹' (quot (F := F) '' U) = U := by
        ext x
        constructor
        · rintro ⟨y, hyU, hxy⟩
          have hyF : y ∉ F := disjoint_left.1 hdisj hyU
          have hxF : x ∉ F := fun hx ↦ hyF ((quot_eq_pt_iff y).1
            (hxy.trans ((quot_eq_pt_iff x).2 hx)))
          rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
          have hEq : y = x := congrArg Subtype.val (of_injective hxy)
          exact hEq ▸ hyU
        · exact fun hxU ↦ ⟨x, hxU, rfl⟩
      exact ⟨(isOpen_iff _).2 (hpre.symm ▸ hUo), hpre⟩
    have hopen_sup : ∀ V : Set X, IsOpen V → F ⊆ V →
        IsOpen (insert pt (quot (F := F) '' V)) ∧
          quot (F := F) ⁻¹' (insert pt (quot (F := F) '' V)) = V := by
      intro V hVo hFV
      have hpre : quot (F := F) ⁻¹' (insert pt (quot (F := F) '' V)) = V := by
        ext x
        constructor
        · rintro (hpt | ⟨y, hyV, hxy⟩)
          · exact hFV ((quot_eq_pt_iff x).1 hpt)
          · by_cases hxF : x ∈ F
            · exact hFV hxF
            · have hyF : y ∉ F := fun hy ↦ hxF ((quot_eq_pt_iff x).1
                (hxy.symm.trans ((quot_eq_pt_iff y).2 hy)))
              rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
              have hEq : y = x := congrArg Subtype.val (of_injective hxy)
              exact hEq ▸ hyV
        · exact fun hxV ↦ Or.inr ⟨x, hxV, rfl⟩
      exact ⟨(isOpen_iff _).2 (hpre.symm ▸ hVo), hpre⟩
    cases z₁ with
    | none =>
      cases z₂ with
      | none => exact False.elim (hne rfl)
      | some x =>
        obtain ⟨U, V, hUo, hVo, hFU, hxV, hdisj⟩ :=
          normal_separation hF isClosed_singleton (disjoint_singleton_right.2 x.property)
        have hVdisj : Disjoint V F := hdisj.symm.mono_right hFU
        obtain ⟨hVo', _⟩ := hopen_disj V hVo hVdisj
        obtain ⟨hUo', _⟩ := hopen_sup U hUo hFU
        refine ⟨insert pt (quot (F := F) '' U), quot (F := F) '' V, hUo', hVo',
          Or.inl rfl, ⟨x.val, hxV rfl, quot_of_notMem x.property⟩, ?_⟩
        rw [disjoint_left]
        rintro z (rfl | ⟨a, haU, rfl⟩) ⟨b, hbV, hba⟩
        · exact disjoint_left.1 hVdisj hbV ((quot_eq_pt_iff b).1 hba)
        · have hbF : b ∉ F := disjoint_left.1 hVdisj hbV
          have haF : a ∉ F := fun ha ↦ hbF ((quot_eq_pt_iff b).1
            (hba.trans ((quot_eq_pt_iff a).2 ha)))
          rw [quot_of_notMem hbF, quot_of_notMem haF] at hba
          have hEq : b = a := congrArg Subtype.val (of_injective hba)
          exact disjoint_left.1 hdisj haU (hEq ▸ hbV)
    | some x =>
      cases z₂ with
      | none =>
        obtain ⟨U, V, hUo, hVo, hFU, hxV, hdisj⟩ :=
          normal_separation hF isClosed_singleton (disjoint_singleton_right.2 x.property)
        have hVdisj : Disjoint V F := hdisj.symm.mono_right hFU
        obtain ⟨hVo', _⟩ := hopen_disj V hVo hVdisj
        obtain ⟨hUo', _⟩ := hopen_sup U hUo hFU
        refine ⟨quot (F := F) '' V, insert pt (quot (F := F) '' U), hVo', hUo',
          ⟨x.val, hxV rfl, quot_of_notMem x.property⟩, Or.inl rfl, ?_⟩
        rw [disjoint_left]
        rintro z ⟨b, hbV, rfl⟩ (hpt | ⟨a, haU, hab⟩)
        · exact disjoint_left.1 hVdisj hbV ((quot_eq_pt_iff b).1 hpt)
        · have hbF : b ∉ F := disjoint_left.1 hVdisj hbV
          have haF : a ∉ F := fun ha ↦ hbF ((quot_eq_pt_iff b).1
            (hab.symm.trans ((quot_eq_pt_iff a).2 ha)))
          rw [quot_of_notMem haF, quot_of_notMem hbF] at hab
          have hEq : a = b := congrArg Subtype.val (of_injective hab)
          exact disjoint_left.1 hdisj haU (hEq.symm ▸ hbV)
      | some y =>
        have hxy : x ≠ y := fun h ↦ hne (congrArg of h)
        obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
        refine ⟨of '' U, of '' V, isOpen_image_of hF hUo, isOpen_image_of hF hVo,
          mem_image_of_mem of hxU, mem_image_of_mem of hyV,
          hdisj.image of_injective.injOn (subset_univ _) (subset_univ _)⟩

theorem preconnectedSpace [PreconnectedSpace X] (hFne : F.Nonempty) :
    PreconnectedSpace (ClosedQuotient X F) := by
  refine ⟨?_⟩
  rw [← (quot_surjective hFne).range_eq, ← image_univ]
  exact isPreconnected_univ.image _ continuous_quot.continuousOn

theorem separableSpace [SeparableSpace X] (hFne : F.Nonempty) :
    SeparableSpace (ClosedQuotient X F) :=
  (quot_surjective hFne).denseRange.separableSpace continuous_quot

theorem frechetUrysohnSpace [FrechetUrysohnSpace X] (hF : IsClosed F) (hFne : F.Nonempty) :
    FrechetUrysohnSpace (ClosedQuotient X F) :=
  frechetUrysohn_of_isClosedMap_surjective continuous_quot (isClosedMap_quot hF)
    (quot_surjective hFne)

theorem completelyNormalSpace [CompletelyNormalSpace X] (hF : IsClosed F) (hFne : F.Nonempty) :
    CompletelyNormalSpace (ClosedQuotient X F) :=
  completelyNormal_of_isClosedMap_surjective continuous_quot (isClosedMap_quot hF)
    (quot_surjective hFne)

omit [TopologicalSpace X] in
theorem cardinalityAtMostContinuum (hX : #X ≤ 𝔠) (hFne : F.Nonempty) :
    #(ClosedQuotient X F) ≤ 𝔠 :=
  (Cardinal.mk_le_of_surjective (quot_surjective hFne)).trans hX

theorem weightAtMostContinuum [CompactSpace X] [T2Space X] [WeightAtMostContinuum X]
    (hF : IsClosed F) (hFne : F.Nonempty) : WeightAtMostContinuum (ClosedQuotient X F) := by
  have := t2Space hF
  exact weightAtMostContinuum_of_continuous_surjective_compact_t2 continuous_quot
    (quot_surjective hFne)

/-- If `F` is not a `G_δ` set in `X`, then `ClosedQuotient X F` is not first countable at `pt`. -/
theorem not_firstCountableTopology [CompactSpace X] [T2Space X]
    (hF : IsClosed F) (hnotGδ : ¬IsGδ F) :
    ¬FirstCountableTopology (ClosedQuotient X F) := by
  intro hfc
  have : T2Space (ClosedQuotient X F) := t2Space hF
  have hcg : (𝓝 (pt : ClosedQuotient X F)).IsCountablyGenerated := hfc.nhds_generated_countable pt
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (pt : ClosedQuotient X F))
  have hopen : ∀ n : ℕ, ∃ W : Set (ClosedQuotient X F), IsOpen W ∧ pt ∈ W ∧ W ⊆ V n := fun n ↦ by
    obtain ⟨W, hWV, hWo, hptW⟩ := mem_nhds_iff.1 (hV.mem n)
    exact ⟨W, hWo, hptW, hWV⟩
  choose W hWo hptW hWV using hopen
  have hInter : ⋂ n : ℕ, W n = {pt} := by
    ext z
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hz
      by_contra hne
      have hnhd : ({z}ᶜ : Set (ClosedQuotient X F)) ∈ 𝓝 pt :=
        isClosed_singleton.isOpen_compl.mem_nhds (fun h ↦ hne (mem_singleton_iff.1 h).symm)
      obtain ⟨n, hn⟩ := hV.mem_iff.1 hnhd
      exact hn (hWV n (hz n)) rfl
    · rintro rfl n
      exact hptW n
  have hFeq : ⋂ n : ℕ, quot (F := F) ⁻¹' W n = F := by
    rw [← preimage_iInter, hInter, quot_preimage_pt]
  apply hnotGδ
  rw [← hFeq]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hWo n).preimage continuous_quot

/-- Form of `not_firstCountableTopology` from non-representability as a countable intersection of
open sets. -/
theorem not_firstCountableTopology_of_not_iInter [CompactSpace X] [T2Space X]
    (hF : IsClosed F) (hnot : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (⋂ n, U n) ≠ F) :
    ¬FirstCountableTopology (ClosedQuotient X F) := by
  refine not_firstCountableTopology hF fun hGδ ↦ ?_
  obtain ⟨S, hSo, hScnt, rfl⟩ := hGδ
  by_cases hSe : S = ∅
  · subst hSe
    exact hnot (fun _ ↦ Set.univ) (fun _ ↦ isOpen_univ) (by simp)
  have hSne : S.Nonempty := Set.ne_empty_iff_nonempty.1 hSe
  have : Countable S := hScnt.to_subtype
  have : Nonempty S := hSne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat S
  refine hnot (fun n ↦ (e n).val) (fun n ↦ hSo _ (e n).property) ?_
  ext x
  simp only [mem_iInter, mem_sInter]
  exact ⟨fun hx U hU ↦ by
      obtain ⟨n, hn⟩ := he ⟨U, hU⟩
      have hEq : (e n).val = U := congrArg Subtype.val hn
      exact hEq ▸ hx n,
    fun hx n ↦ hx _ (e n).property⟩

end Topology

end ClosedQuotient

end CompactHausdorff

/-! ## Part 2: Helly space modulo the embedded Double Arrow (ZFC) -/

namespace HellyModDoubleArrow

/-- The closed embedded Double Arrow inside Helly space: `{0, 1}`-valued monotone functions. -/
def doubleArrow : Set Helly.Space :=
  {f : Helly.Space | ∀ t : unitInterval, f.val t = 0 ∨ f.val t = 1}

/-- The quotient of Helly space collapsing the embedded Double Arrow to a single point. -/
def Space : Type :=
  CompactHausdorff.ClosedQuotient Helly.Space doubleArrow

theorem isClosed_doubleArrow : IsClosed doubleArrow := by
  have hEq : doubleArrow = ⋂ t : unitInterval,
      (fun f : Helly.Space ↦ f.val t) ⁻¹' ({0, 1} : Set unitInterval) := by
    ext f
    simp [doubleArrow]
  rw [hEq]
  refine isClosed_iInter fun t ↦ ?_
  have hcl : IsClosed ({0, 1} : Set unitInterval) :=
    (isClosed_singleton (x := (0 : unitInterval))).union isClosed_singleton
  exact hcl.preimage ((continuous_apply t).comp continuous_subtypeVal)

theorem nonempty_doubleArrow : doubleArrow.Nonempty :=
  ⟨⟨fun _ ↦ 0, monotone_const⟩, fun _ ↦ Or.inl rfl⟩

private theorem jump_notMem_doubleArrow (t : unitInterval) : Helly.jump t ∉ doubleArrow := by
  intro h
  have hmid : (Helly.jump t).val t = Helly.mid := by
    simp [Helly.jump]
  rcases h t with h0 | h1
  · have hval : (1 / 2 : ℝ) = 0 := congrArg Subtype.val (hmid.symm.trans h0)
    norm_num at hval
  · have hval : (1 / 2 : ℝ) = 1 := congrArg Subtype.val (hmid.symm.trans h1)
    norm_num at hval

/-- Every uncountable subset `S ⊆ unitInterval` has a point `t* ∈ S` approached strictly from the
right by points of `S`. -/
private theorem exists_right_accumulation_of_uncountable {S : Set unitInterval}
    (hS : ¬S.Countable) :
    ∃ tstar ∈ S, ∀ ε : ℝ, 0 < ε → ∃ t ∈ S, tstar < t ∧ t.val < tstar.val + ε := by
  classical
  let L : Set unitInterval :=
    {s ∈ S | ∃ ε : ℝ, 0 < ε ∧ ∀ t ∈ S, s < t → s.val + ε ≤ t.val}
  have hLcnt : L.Countable := by
    have hq : ∀ s : L, ∃ q : ℚ, s.val.val < (q : ℝ) ∧
        ∀ t ∈ S, s.val < t → (q : ℝ) < t.val := fun s ↦ by
      obtain ⟨ε, hε, hsep⟩ := s.property.2
      obtain ⟨q, hsq, hqε⟩ := exists_rat_btwn (lt_add_of_pos_right s.val.val hε)
      exact ⟨q, hsq, fun t ht hst ↦ hqε.trans_le (hsep t ht hst)⟩
    choose q hsq hqt using hq
    have hqinj : Injective q := by
      intro s₁ s₂ hEq
      by_contra hne
      have hne' : s₁.val ≠ s₂.val := fun h ↦ hne (Subtype.ext h)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · have h1 : (q s₁ : ℝ) < s₂.val.val := hqt s₁ s₂.val s₂.property.1 hlt
        have h2 : s₂.val.val < (q s₂ : ℝ) := hsq s₂
        rw [hEq] at h1
        exact lt_asymm h1 h2
      · have h1 : (q s₂ : ℝ) < s₁.val.val := hqt s₂ s₁.val s₁.property.1 hgt
        have h2 : s₁.val.val < (q s₁ : ℝ) := hsq s₁
        rw [hEq] at h2
        exact lt_asymm h1 h2
    exact Set.countable_coe_iff.1 hqinj.countable
  have hne : (S \ L).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hS (hLcnt.mono hemp)
  obtain ⟨tstar, htstarS, htstarL⟩ := hne
  refine ⟨tstar, htstarS, fun ε hε ↦ ?_⟩
  by_contra hno
  push Not at hno
  exact htstarL ⟨htstarS, ε, hε, hno⟩

/-- The embedded Double Arrow is not a `G_δ` subset of Helly space. -/
theorem not_isGδ_doubleArrow : ¬IsGδ doubleArrow := by
  intro hGδ
  obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hGδ
  have hcov : (Set.univ : Set unitInterval) ⊆ ⋃ W ∈ 𝒲, {t : unitInterval | Helly.jump t ∉ W} := by
    intro t _
    have hnot : Helly.jump t ∉ ⋂₀ 𝒲 := h𝒲eq.symm ▸ jump_notMem_doubleArrow t
    simp only [mem_sInter, not_forall] at hnot
    obtain ⟨W, hW𝒲, htW⟩ := hnot
    exact mem_iUnion₂.2 ⟨W, hW𝒲, htW⟩
  have hunc : ¬(Set.univ : Set unitInterval).Countable := by
    intro hcnt
    have hle : #unitInterval ≤ ℵ₀ := by
      have : Countable unitInterval := Set.countable_univ_iff.1 hcnt
      exact Cardinal.mk_le_aleph0
    rw [mk_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hex : ∃ W ∈ 𝒲, ¬({t : unitInterval | Helly.jump t ∉ W}).Countable := by
    by_contra hall
    push Not at hall
    exact hunc ((h𝒲cnt.biUnion hall).mono hcov)
  obtain ⟨W, hW𝒲, hSunc⟩ := hex
  let S : Set unitInterval := {t : unitInterval | Helly.jump t ∉ W}
  obtain ⟨tstar, -, hacc⟩ := exists_right_accumulation_of_uncountable (S := S) hSunc
  have hpick : ∀ k : ℕ, ∃ t ∈ S, tstar < t ∧ t.val < tstar.val + 1 / ((k : ℝ) + 1) := fun k ↦
    hacc (1 / ((k : ℝ) + 1)) (by positivity)
  choose t htS htgt htlt using hpick
  -- Limit step function `g(x) = 0` for `x ≤ tstar` and `1` for `x > tstar`.
  let g : Helly.Space := ⟨fun x ↦ if x ≤ tstar then 0 else 1, by
    intro x y hxy
    dsimp only
    split_ifs with hx hy hy
    · exact le_rfl
    · exact bot_le
    · exact False.elim (hx (hxy.trans hy))
    · exact le_rfl⟩
  have hgF : g ∈ doubleArrow := fun x ↦ by
    dsimp only [g]
    split_ifs <;> simp
  have hgW : g ∈ W := (h𝒲eq ▸ hgF) W hW𝒲
  have htend : Tendsto (fun k ↦ Helly.jump (t k)) atTop (𝓝 g) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro x
    by_cases hx : x ≤ tstar
    · refine tendsto_const_nhds.congr' (Eventually.of_forall fun k ↦ ?_)
      have hxlt : x < t k := hx.trans_lt (htgt k)
      simp [g, hx, Helly.jump, hxlt]
    · have hgt : tstar.val < x.val := lt_of_not_ge hx
      have hpos : 0 < x.val - tstar.val := sub_pos.2 hgt
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
      refine tendsto_const_nhds.congr' ((eventually_ge_atTop N).mono fun k hk ↦ ?_)
      have htk_lt : (t k).val < x.val := by
        have h1 : 1 / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hk 1)
        linarith [htlt k, hN, h1]
      have hx_not_lt : ¬(x < t k) := not_lt.2 (Subtype.mk_le_mk.2 htk_lt.le)
      have hx_ne : x ≠ t k := fun h ↦ htk_lt.ne (congrArg Subtype.val h).symm
      simp [g, hx, Helly.jump, hx_not_lt, hx_ne]
  have hev : ∀ᶠ k in atTop, Helly.jump (t k) ∈ W :=
    (tendsto_nhds.1 htend) W (h𝒲o W hW𝒲) hgW
  obtain ⟨k, hk⟩ := hev.exists
  exact htS k hk

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (CompactHausdorff.ClosedQuotient Helly.Space doubleArrow))

theorem compactSpace : CompactSpace Space :=
  CompactHausdorff.ClosedQuotient.compactSpace nonempty_doubleArrow

instance instCompactSpace : CompactSpace Space := compactSpace

theorem t2Space : T2Space Space :=
  CompactHausdorff.ClosedQuotient.t2Space isClosed_doubleArrow

instance instT2Space : T2Space Space := t2Space

theorem nonempty : Nonempty Space := CompactHausdorff.ClosedQuotient.nonempty

instance instNonempty : Nonempty Space := nonempty

theorem nontrivial : Nontrivial Space :=
  CompactHausdorff.ClosedQuotient.nontrivial (jump_notMem_doubleArrow 0)

instance instNontrivial : Nontrivial Space := nontrivial

theorem preconnectedSpace : PreconnectedSpace Space := by
  have hpc : PathConnectedSpace Helly.Space :=
    { nonempty := ⟨⟨fun _ ↦ 0, monotone_const⟩⟩
      joined := fun x y ↦ by
        by_cases hxy : x = y
        · exact hxy ▸ Joined.refl x
        · obtain ⟨p, _⟩ := Helly.injectivelyPathConnectedSpace.exists_injective_path x y hxy
          exact ⟨p⟩ }
  have : PreconnectedSpace Helly.Space := inferInstance
  exact CompactHausdorff.ClosedQuotient.preconnectedSpace nonempty_doubleArrow

theorem separableSpace : SeparableSpace Space :=
  CompactHausdorff.ClosedQuotient.separableSpace nonempty_doubleArrow

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 :=
  CompactHausdorff.ClosedQuotient.cardinalityAtMostContinuum
    (le_of_eq Helly.cardinalityContinuum) nonempty_doubleArrow

theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem frechetUrysohnSpace : FrechetUrysohnSpace Space :=
  CompactHausdorff.ClosedQuotient.frechetUrysohnSpace isClosed_doubleArrow nonempty_doubleArrow

theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  CompactHausdorff.ClosedQuotient.not_firstCountableTopology isClosed_doubleArrow
    not_isGδ_doubleArrow

/-- Embedding of `unitInterval` as a discrete continuum-sized subspace of `Space`. -/
private def jumpEmb (t : unitInterval) : Space :=
  CompactHausdorff.ClosedQuotient.of ⟨Helly.jump t, jump_notMem_doubleArrow t⟩

private theorem jumpEmb_injective : Injective jumpEmb := fun t₁ t₂ h ↦ by
  have h1 : Helly.jump t₁ = Helly.jump t₂ :=
    congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective h)
  by_contra hne
  have hmid : (Helly.jump t₁).val t₁ = Helly.mid := by simp [Helly.jump]
  have hval : (Helly.jump t₂).val t₁ = Helly.mid := by rw [← h1]; exact hmid
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have : (Helly.jump t₂).val t₁ = 0 := by simp [Helly.jump, hlt]
    have h0 : (1 / 2 : ℝ) = 0 := congrArg Subtype.val (hval.symm.trans this)
    norm_num at h0
  · have : (Helly.jump t₂).val t₁ = 1 := by simp [Helly.jump, hgt.not_gt, hne]
    have h1' : (1 / 2 : ℝ) = 1 := congrArg Subtype.val (hval.symm.trans this)
    norm_num at h1'

private theorem discrete_range_jumpEmb : DiscreteTopology (range jumpEmb) := by
  let e : range jumpEmb ≃ₜ range Helly.jump :=
    { toFun := fun z ↦
        ⟨Helly.jump (Classical.choose z.property), ⟨Classical.choose z.property, rfl⟩⟩
      invFun := fun y ↦
        ⟨jumpEmb (Classical.choose y.property), ⟨Classical.choose y.property, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        have hz := Classical.choose_spec z.property
        have h1 : Helly.jump (Classical.choose
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump)) = Helly.jump (Classical.choose z.property) :=
          Classical.choose_spec
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump)
        have h2 : Classical.choose
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump) = Classical.choose z.property :=
          jumpEmb_injective (by
            dsimp only [jumpEmb]
            exact congrArg CompactHausdorff.ClosedQuotient.of (Subtype.ext h1))
        dsimp only
        rw [h2]
        exact hz
      right_inv := fun y ↦ by
        apply Subtype.ext
        have hy := Classical.choose_spec y.property
        have h1 : jumpEmb (Classical.choose
            (⟨Classical.choose y.property, rfl⟩ : jumpEmb (Classical.choose y.property) ∈
              range jumpEmb)) = jumpEmb (Classical.choose y.property) :=
          Classical.choose_spec
            (⟨Classical.choose y.property, rfl⟩ : jumpEmb (Classical.choose y.property) ∈
              range jumpEmb)
        have h2 := jumpEmb_injective h1
        dsimp only
        rw [h2]
        exact hy
      continuous_toFun := by
        have hopen := CompactHausdorff.ClosedQuotient.isOpenEmbedding_of isClosed_doubleArrow
        rw [continuous_induced_rng]
        have hcomp : ((Subtype.val : range Helly.jump → Helly.Space) ∘
            fun z : range jumpEmb ↦
              (⟨Helly.jump (Classical.choose z.property),
                ⟨Classical.choose z.property, rfl⟩⟩ : range Helly.jump)) =
            (Subtype.val : {f : Helly.Space // f ∉ doubleArrow} → Helly.Space) ∘
              (fun z : range jumpEmb ↦
                ⟨Helly.jump (Classical.choose z.property),
                  jump_notMem_doubleArrow (Classical.choose z.property)⟩) := rfl
        rw [hcomp]
        refine continuous_subtypeVal.comp ?_
        rw [hopen.isEmbedding.continuous_iff]
        have hEq : (CompactHausdorff.ClosedQuotient.of ∘
            fun z : range jumpEmb ↦
              (⟨Helly.jump (Classical.choose z.property),
                jump_notMem_doubleArrow (Classical.choose z.property)⟩ :
                {f : Helly.Space // f ∉ doubleArrow})) = Subtype.val := by
          funext z
          exact Classical.choose_spec z.property
        rw [hEq]
        exact continuous_subtypeVal
      continuous_invFun := by
        rw [continuous_induced_rng]
        have hEq : ((Subtype.val : range jumpEmb → Space) ∘
            fun y : range Helly.jump ↦
              (⟨jumpEmb (Classical.choose y.property),
                ⟨Classical.choose y.property, rfl⟩⟩ : range jumpEmb)) =
            CompactHausdorff.ClosedQuotient.of ∘
              (fun y : range Helly.jump ↦
                ⟨y.val, by
                  have hy := Classical.choose_spec y.property
                  rw [← hy]
                  exact jump_notMem_doubleArrow _⟩) := by
          funext y
          dsimp only [Function.comp_apply, jumpEmb]
          congr 1
          apply Subtype.ext
          exact Classical.choose_spec y.property
        rw [hEq]
        exact (CompactHausdorff.ClosedQuotient.continuous_of).comp
          (Continuous.subtype_mk continuous_subtypeVal _) }
  have : DiscreteTopology (range Helly.jump) := inferInstance
  exact e.discreteTopology_iff.2 inferInstance

private theorem mk_range_jumpEmb : #(range jumpEmb) = 𝔠 :=
  (Cardinal.mk_range_eq _ jumpEmb_injective).trans mk_unitInterval

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := by
  intro hhs
  have : DiscreteTopology (range jumpEmb) := discrete_range_jumpEmb
  have : SeparableSpace (range jumpEmb) := hhs.out (range jumpEmb)
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (range jumpEmb)
  have hDall : D = Set.univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨y, hyx, hyD⟩ := hDdense.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact (mem_singleton_iff.1 hyx) ▸ hyD
  have hcnt : Countable (range jumpEmb) := Set.countable_univ_iff.1 (hDall ▸ hDcnt)
  exact Cardinal.aleph0_lt_continuum.not_ge (mk_range_jumpEmb ▸ Cardinal.mk_le_aleph0)

theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  have : SeparableSpace Space := separableSpace
  have : DiscreteTopology (range jumpEmb) := discrete_range_jumpEmb
  exact not_completelyNormalSpace_of_continuum_le_mk mk_range_jumpEmb.ge

end HellyModDoubleArrow

/-! ## Part 3: Uniform cone over `OnePointTodorcevicStrongS` under `𝔟 = ℵ₁` -/

namespace CompactHausdorff

/-- Helper: if `C ⊆ TodorcevicStrongSSpace` is coordinatewise bounded by `g : ℕ → ℕ` under
`𝔟 = ℵ₁`, then `C` is countable. -/
private theorem todorcevicStrongS_countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {C : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ x ∈ C, ∀ k : ℕ, TodorcevicStrongS.chosenScale x k ≤ g k) :
    C.Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hexβ : ∃ β : OmegaOne, ¬(f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  have hsub : ∀ α : OmegaOne, α ∈ C → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge (mem_Iic.not.1 hgt)
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hg α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- Under `𝔟 = ℵ₁`, the product of `OnePointTodorcevicStrongS` with any first-countable space `Y`
is Fréchet–Urysohn. -/
theorem frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable
    {Y : Type u} [TopologicalSpace Y] [FirstCountableTopology Y]
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePointTodorcevicStrongS × Y) := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  have : T2Space X := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  have : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  refine ⟨fun A p hp ↦ ?_⟩
  rcases p with ⟨x, y⟩
  cases x with
  | some x₀ =>
    have hcgX : (𝓝 (x₀ : OnePoint X)).IsCountablyGenerated := by
      have : Filter.map ((↑) : X → OnePoint X) (𝓝 x₀) = 𝓝 (x₀ : OnePoint X) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq x₀
      rw [← this]; infer_instance
    have hcg : (𝓝 ((x₀ : OnePoint X), y)).IsCountablyGenerated := by
      rw [nhds_prod_eq]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 ((x₀ : OnePoint X), y))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hp (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨a, haA, hU.tendsto_right_iff.2 fun n _ ↦
      eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 y)
    by_cases hslice_Y : ∀ m : ℕ, ∃ w ∈ V m, ((∞ : OnePoint X), w) ∈ A
    · choose w hwV hwA using hslice_Y
      refine ⟨fun m ↦ (∞, w m), hwA, tendsto_const_nhds.prodMk_nhds ?_⟩
      exact hV.tendsto_right_iff.2 fun M _ ↦
        (eventually_ge_atTop M).mono fun m hm ↦ hV.antitone hm (hwV m)
    push Not at hslice_Y
    obtain ⟨M₀, hM₀⟩ := hslice_Y
    -- For `m : ℕ`, define `B m := {a : X | ∃ w ∈ V (max m M₀), (↑a, w) ∈ A}`.
    let B : ℕ → Set X := fun m ↦
      {a : X | ∃ w ∈ V (max m M₀), ((a : OnePoint X), w) ∈ A}
    have hB_anti : Antitone B := fun m₁ m₂ hle a ⟨w, hw, ha⟩ ↦
      ⟨w, hV.antitone (max_le_max_right M₀ hle) hw, ha⟩
    have hB_not_compact : ∀ (m : ℕ) (K : Set X), IsClosed K → IsCompact K →
        ∃ a ∈ B m, a ∉ K := by
      intro m K hKc hKk
      have hU1 : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      have hU2 : V (max m M₀) ∈ 𝓝 y := hV.mem (max m M₀)
      obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzwA⟩ := mem_closure_iff_nhds.1 hp _ (prod_mem_nhds hU1 hU2)
      rcases hz with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, ⟨w, hw, hzwA⟩, haK⟩
      · exact False.elim (hM₀ w (hV.antitone (le_max_right m M₀) hw) hzwA)
    -- Split on whether some coordinate `f · k` is unbounded on every tail `B m`.
    by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B m, m ≤ f a k
    · obtain ⟨k, hk⟩ := hunb
      choose a haB ham using hk
      have hw_ex : ∀ m : ℕ, ∃ w ∈ V (max m M₀), ((a m : OnePoint X), w) ∈ A := haB
      choose w hwV hwA using hw_ex
      refine ⟨fun m ↦ ((a m : OnePoint X), w m), hwA, ?_⟩
      refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_).prodMk_nhds ?_
      · have hcont : Continuous (fun z : X ↦ f z k) :=
          (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
        have hfin : ((fun z : X ↦ f z k) '' K).Finite :=
          (hK.2.image hcont).finite_of_discrete
        obtain ⟨M, hM⟩ := hfin.bddAbove
        filter_upwards [eventually_ge_atTop (M + 1)] with m hm
        refine Or.inl ⟨a m, fun haK ↦ ?_, rfl⟩
        have hle : f (a m) k ≤ M := hM ⟨a m, haK, rfl⟩
        have hge : m ≤ f (a m) k := ham m
        omega
      · exact hV.tendsto_right_iff.2 fun M _ ↦
          (eventually_ge_atTop M).mono fun m hm ↦
            hV.antitone (hm.trans (le_max_left m M₀)) (hwV m)
    · push Not at hunb
      choose g hg using hunb
      let C : Set X := ⋂ m : ℕ, closure (B m)
      have hC_bd : ∀ z ∈ C, ∀ k : ℕ, f z k ≤ g k := by
        intro z hz k
        have hzcl : z ∈ closure (B (g k)) := mem_iInter.1 hz (g k)
        have hcont : Continuous (fun w : X ↦ f w k) :=
          (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
        have hclosed : IsClosed {w : X | f w k ≤ g k} :=
          (isClosed_discrete {r : ℕ | r ≤ g k}).preimage hcont
        exact closure_minimal (fun a ha ↦ (hg k a ha).le) hclosed hzcl
      have hC_cnt : C.Countable := todorcevicStrongS_countable_of_coord_bounded hb hC_bd
      have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
      have hK_ex : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (∀ n, IsOpen (K n)) ∧
          Monotone K ∧ C ⊆ ⋃ n : ℕ, K n := by
        by_cases hCe : C = ∅
        · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ ↦ isOpen_empty,
            fun _ _ _ ↦ Subset.rfl, by simp [hCe]⟩
        have hCne : C.Nonempty := Set.ne_empty_iff_nonempty.1 hCe
        have : Countable C := hC_cnt.to_subtype
        have : Nonempty C := hCne.to_subtype
        obtain ⟨e, he⟩ := exists_surjective_nat C
        let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
        refine ⟨fun n ↦ ⋃ k ≤ n, U k,
          fun n ↦ (finite_le_nat n).isCompact_biUnion fun k _ ↦ (hbasis (e k).val 0).2.1,
          fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hbasis (e k).val 0).2.2.isOpen,
          fun n₁ n₂ hle z hz ↦ by
            obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 hz
            exact mem_iUnion₂.2 ⟨k, le_trans hk hle, hzk⟩,
          fun z hz ↦ ?_⟩
        obtain ⟨k, hk⟩ := he ⟨z, hz⟩
        have hval : (e k).val = z := congrArg Subtype.val hk
        exact mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨k, le_rfl,
          hval ▸ TodorcevicStrongS.self_mem_basicSet f f (e k).val 0⟩⟩
      obtain ⟨K, hKk, hKo, hKmono, hCcov⟩ := hK_ex
      have hpick : ∀ n : ℕ, ∃ a ∈ B n, a ∉ K n := fun n ↦
        hB_not_compact n (K n) (hKk n).isClosed (hKk n)
      choose a haB haK using hpick
      have hw_ex : ∀ n : ℕ, ∃ w ∈ V (max n M₀), ((a n : OnePoint X), w) ∈ A := haB
      choose w hwV hwA using hw_ex
      refine ⟨fun n ↦ ((a n : OnePoint X), w n), hwA, ?_⟩
      refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_).prodMk_nhds ?_
      · have hLC : IsCompact (L ∩ C) :=
          hL.2.inter_right (isClosed_iInter fun _ ↦ isClosed_closure)
        obtain ⟨F, hF⟩ := hLC.elim_finite_subcover K hKo (inter_subset_right.trans hCcov)
        let N : ℕ := F.sup id
        have hLCsub : L ∩ C ⊆ K N := fun z hz ↦ by
          obtain ⟨r, hrF, hzr⟩ := mem_iUnion₂.1 (hF hz)
          exact hKmono (Finset.le_sup (f := id) hrF) hzr
        have hdiff_k : IsCompact (L \ K N) := hL.2.diff (hKo N)
        have hdiff_cov : L \ K N ⊆ ⋃ m : ℕ, (closure (B m))ᶜ := fun z ⟨hzL, hzK⟩ ↦ by
          by_contra hnot
          simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
          exact hzK (hLCsub ⟨hzL, mem_iInter.2 hnot⟩)
        obtain ⟨G, hG⟩ := hdiff_k.elim_finite_subcover (fun m ↦ (closure (B m))ᶜ)
          (fun _ ↦ isClosed_closure.isOpen_compl) hdiff_cov
        let M : ℕ := G.sup id
        filter_upwards [eventually_ge_atTop (max N M)] with n hn
        refine Or.inl ⟨a n, fun haL ↦ ?_, rfl⟩
        have haKN : a n ∉ K N := fun h ↦ haK n (hKmono ((le_max_left N M).trans hn) h)
        obtain ⟨m, hmG, ham⟩ := mem_iUnion₂.1 (hG ⟨haL, haKN⟩)
        have hm_le : m ≤ n := (Finset.le_sup (f := id) hmG).trans ((le_max_right N M).trans hn)
        exact ham (subset_closure (hB_anti hm_le (haB n)))
      · exact hV.tendsto_right_iff.2 fun M _ ↦
          (eventually_ge_atTop M).mono fun n hn ↦
            hV.antitone (hn.trans (le_max_left n M₀)) (hwV n)

/-- Under `𝔟 = ℵ₁`, `OnePointTodorcevicStrongS × unitInterval` is Fréchet–Urysohn. -/
theorem frechetUrysohn_onePointTodorcevicStrongS_prod_unitInterval
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePointTodorcevicStrongS × unitInterval) :=
  frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable hb

end CompactHausdorff

namespace TodorcevicStrongSCone

/-- The uniform-height cone over `OnePointTodorcevicStrongS`, realizing a connected hereditarily
separable Fréchet–Urysohn non-`C₁` non-`T₅*` compactum under `𝔟 = ℵ₁`. -/
def Space : Type := UniformCone OnePointTodorcevicStrongS

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (UniformCone OnePointTodorcevicStrongS))

theorem compactSpace : CompactSpace Space :=
  UniformCone.compactSpace

instance instCompactSpace : CompactSpace Space := compactSpace

theorem t2Space (hb : CardinalCharacteristics.boundingNumber = aleph 1) : T2Space Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  exact inferInstanceAs (T2Space (UniformCone OnePointTodorcevicStrongS))

theorem nonempty : Nonempty Space := UniformCone.instNonempty

instance instNonempty : Nonempty Space := nonempty

theorem nontrivial : Nontrivial Space := UniformCone.nontrivial

instance instNontrivial : Nontrivial Space := nontrivial

theorem preconnectedSpace : PreconnectedSpace Space := by
  have : PathConnectedSpace (UniformCone OnePointTodorcevicStrongS) :=
    { nonempty := ⟨UniformCone.apex⟩
      joined := fun x y ↦ by
        by_cases hxy : x = y
        · exact hxy ▸ Joined.refl x
        · obtain ⟨p, _⟩ := UniformCone.injectivelyPathConnectedSpace_any.exists_injective_path x y
            hxy
          exact ⟨p⟩ }
  exact inferInstanceAs (PreconnectedSpace (UniformCone OnePointTodorcevicStrongS))

theorem hereditarilySeparableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace Space := by
  have := onePoint_todorcevicStrongS_hereditarilySeparable hb
  exact CompactHausdorff.hereditarilySeparable_uniformCone

theorem separableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    SeparableSpace Space := by
  have := hereditarilySeparableSpace hb
  exact CompactHausdorff.hereditarilySeparable_separable

theorem frechetUrysohnSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace Space := by
  have := t2Space hb
  have := CompactHausdorff.frechetUrysohn_onePointTodorcevicStrongS_prod_unitInterval hb
  exact CompactHausdorff.frechetUrysohn_of_continuous_surjective_compact_t2
    (f := (UniformCone.collapse : OnePointTodorcevicStrongS × unitInterval → Space))
    UniformCone.continuous_collapse UniformCone.surjective_collapse

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 :=
  CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff.2
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum

theorem weightAtMostContinuum (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum Space := by
  have := compactSpace
  have := t2Space hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_firstCountableTopology (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology Space := by
  intro hfc
  exact onePoint_todorcevicStrongS_not_firstCountable hb
    (CompactHausdorff.uniformCone_firstCountable_iff.1 hfc)

theorem not_completelyNormalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬CompletelyNormalSpace Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have hnpn : ¬PerfectlyNormalSpace OnePointTodorcevicStrongS := fun hpn ↦ by
    have hfc : FirstCountableTopology OnePointTodorcevicStrongS :=
      firstCountableTopology_of_regularSpace_of_isGδ_closure
        (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact hpn.closed_gdelta isClosed_singleton)
        (fun _ ↦ ⟨Set.univ, univ_mem, isCompact_univ.isCountablyCompact⟩)
    exact onePoint_todorcevicStrongS_not_firstCountable hb hfc
  exact CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnpn

end TodorcevicStrongSCone

/-! ## Part 4: Reduced cone `OnePoint (L × (0, 1])` and connected Nyikos–Bella space under `CH` -/

/-- The reduced cone over a locally compact space `L`, defined as the one-point compactification
`OnePoint (L × (0, 1])`. -/
def ReducedCone (L : Type u) : Type u :=
  OnePoint (L × ConeHeight)

namespace ReducedCone

variable {L : Type u} [TopologicalSpace L]

instance instTopologicalSpace : TopologicalSpace (ReducedCone L) :=
  inferInstanceAs (TopologicalSpace (OnePoint (L × ConeHeight)))

/-- `ConeHeight = (0, 1]` is locally compact (open in the compact interval `[0, 1]`, or locally
closed in `ℝ`). -/
private instance instLocallyCompactConeHeight : LocallyCompactSpace ConeHeight :=
  (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace

theorem compactSpace : CompactSpace (ReducedCone L) :=
  inferInstanceAs (CompactSpace (OnePoint (L × ConeHeight)))

theorem t2Space [LocallyCompactSpace L] [T2Space L] : T2Space (ReducedCone L) :=
  inferInstanceAs (T2Space (OnePoint (L × ConeHeight)))

omit [TopologicalSpace L] in
theorem nonempty : Nonempty (ReducedCone L) := ⟨(∞ : OnePoint (L × ConeHeight))⟩

omit [TopologicalSpace L] in
theorem nontrivial [Nonempty L] : Nontrivial (ReducedCone L) :=
  ⟨⟨(∞ : OnePoint (L × ConeHeight)),
    (((Classical.arbitrary L, (⟨1, zero_lt_one, le_rfl⟩ : ConeHeight)) : L × ConeHeight) :
      OnePoint (L × ConeHeight)),
    OnePoint.infty_ne_coe _⟩⟩

/-- Every compact subset of `L × (0, 1]` has heights bounded below by some `ε > 0`. -/
private theorem exists_pos_le_snd_of_isCompact {K : Set (L × ConeHeight)} (hK : IsCompact K) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ K, ε ≤ p.2.val := by
  by_cases hKne : K.Nonempty
  · have hcont : Continuous (fun p : L × ConeHeight ↦ p.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    obtain ⟨p₀, hp₀K, hp₀min⟩ := hK.exists_isMinOn hKne hcont.continuousOn
    exact ⟨p₀.2.val, p₀.2.property.1, fun p hp ↦ hp₀min hp⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hKne
    exact ⟨1, zero_lt_one, fun p hp ↦ by rw [hKne] at hp; exact hp.elim⟩

/-- Vertical ray `t ↦ (x, t)` (with `0 ↦ ∞`) in `ReducedCone L`. -/
def ray (x : L) (t : unitInterval) : ReducedCone L :=
  if ht : 0 < t.val then
    (((x, ⟨t.val, ht, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
  else
    (∞ : OnePoint (L × ConeHeight))

omit [TopologicalSpace L] in
private theorem ray_of_pos (x : L) {t : unitInterval} (ht : 0 < t.val) :
    (ray x t : OnePoint (L × ConeHeight)) =
      (((x, ⟨t.val, ht, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight)) := by
  change (if h : 0 < t.val then
    (((x, ⟨t.val, h, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
    else (∞ : OnePoint (L × ConeHeight))) = _
  rw [dite_eq_left ht]

omit [TopologicalSpace L] in
private theorem ray_of_not_pos (x : L) {t : unitInterval} (ht : ¬0 < t.val) :
    (ray x t : OnePoint (L × ConeHeight)) = (∞ : OnePoint (L × ConeHeight)) := by
  change (if h : 0 < t.val then
    (((x, ⟨t.val, h, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
    else (∞ : OnePoint (L × ConeHeight))) = _
  rw [dite_eq_right ht]

theorem continuous_ray (x : L) : Continuous (ray x) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < t.val
  · have hU : {s : unitInterval | 0 < s.val} ∈ 𝓝 t :=
      (isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht
    have hcontOn : ContinuousOn (ray x : unitInterval → OnePoint (L × ConeHeight))
        {s : unitInterval | 0 < s.val} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hmap : Continuous (fun s : {s : unitInterval | 0 < s.val} ↦
          (((x, (⟨s.val.val, s.property, s.val.property.2⟩ : ConeHeight)) : L × ConeHeight) :
            OnePoint (L × ConeHeight))) :=
        OnePoint.continuous_coe.comp
          (continuous_const.prodMk
            ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
      have hEq : Set.domRestrict {s : unitInterval | 0 < s.val}
          (ray x : unitInterval → OnePoint (L × ConeHeight)) =
          fun s : {s : unitInterval | 0 < s.val} ↦
            (((x, (⟨s.val.val, s.property, s.val.property.2⟩ : ConeHeight)) : L × ConeHeight) :
              OnePoint (L × ConeHeight)) := by
        funext s
        exact ray_of_pos x s.property
      rw [hEq]
      exact hmap
    exact hcontOn.continuousAt hU
  · have ht0 : t.val = 0 := le_antisymm (not_lt.1 ht) t.property.1
    have hray0 : (ray x t : OnePoint (L × ConeHeight)) = (∞ : OnePoint (L × ConeHeight)) :=
      ray_of_not_pos x ht
    rw [continuousAt_def, hray0]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨ε, hε, hεK⟩ := exists_pos_le_snd_of_isCompact hKk
    have hnhd : {s : unitInterval | s.val < ε} ∈ 𝓝 t :=
      (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
        (show t.val < ε by rw [ht0]; exact hε)
    refine Filter.mem_of_superset hnhd fun s hs ↦ hKU ?_
    change s.val < ε at hs
    change (if ht : 0 < s.val then
      (((x, ⟨s.val, ht, s.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
      else (∞ : OnePoint (L × ConeHeight))) ∈ _
    split_ifs with hpos
    · refine Or.inl ⟨(x, ⟨s.val, hpos, s.property.2⟩), fun hmem ↦ ?_, rfl⟩
      exact hs.not_ge (hεK _ hmem)
    · exact Or.inr rfl

theorem preconnectedSpace : PreconnectedSpace (ReducedCone L) := by
  refine ⟨?_⟩
  let ℱ : Set (Set (ReducedCone L)) :=
    { {(∞ : OnePoint (L × ConeHeight))} } ∪ range (fun x : L ↦ range (ray x))
  have hcov : (Set.univ : Set (ReducedCone L)) = ⋃₀ ℱ := by
    ext z
    simp only [mem_univ, mem_sUnion, ℱ, mem_union, mem_singleton_iff, mem_range, true_iff]
    cases z with
    | none => exact ⟨{(∞ : OnePoint (L × ConeHeight))}, Or.inl rfl, rfl⟩
    | some p =>
      refine ⟨range (ray p.1), Or.inr ⟨p.1, rfl⟩,
        ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩, ?_⟩
      simp [ray, p.2.property.1]
      rfl
  rw [hcov]
  refine isPreconnected_sUnion (∞ : OnePoint (L × ConeHeight)) ℱ ?_ ?_
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact rfl
    · exact ⟨0, by simp [ray]; rfl⟩
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact isPreconnected_singleton
    · have h1 := isPreconnected_univ.image (ray x) (continuous_ray x).continuousOn
      rwa [image_univ] at h1

theorem separableSpace [SeparableSpace L] : SeparableSpace (ReducedCone L) := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (L × ConeHeight)
  let D' : Set (ReducedCone L) :=
    insert (∞ : OnePoint (L × ConeHeight)) (((↑) : L × ConeHeight → OnePoint _) '' D)
  refine ⟨⟨D', (hDcnt.image _).insert _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  cases z with
  | none => exact ⟨(∞ : OnePoint (L × ConeHeight)), hzU, mem_insert _ _⟩
  | some p =>
    have hpre : IsOpen (((↑) : L × ConeHeight → OnePoint _) ⁻¹' U) :=
      hUo.preimage OnePoint.continuous_coe
    obtain ⟨q, hqU, hqD⟩ := hDdense.inter_open_nonempty _ hpre ⟨p, hzU⟩
    exact ⟨(q : OnePoint (L × ConeHeight)), hqU, mem_insert_of_mem _ ⟨q, hqD, rfl⟩⟩

omit [TopologicalSpace L] in
theorem cardinalityAtMostContinuum (hL : #L ≤ 𝔠) : #(ReducedCone L) ≤ 𝔠 := by
  change #(Option (L × ConeHeight)) ≤ 𝔠
  have hCH : #ConeHeight ≤ (𝔠 : Cardinal.{0}) := by
    have hle : #ConeHeight ≤ #ℝ := Cardinal.mk_subtype_le _
    exact hle.trans (le_of_eq Cardinal.mk_real)
  have hCH' : Cardinal.lift.{u, 0} #ConeHeight ≤ (𝔠 : Cardinal.{u}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, 0}.2 hCH
  have hL' : Cardinal.lift.{0, u} #L ≤ (𝔠 : Cardinal.{u}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{0, u}.2 hL
  have hprod : #(L × ConeHeight) ≤ (𝔠 : Cardinal.{u}) := by
    rw [Cardinal.mk_prod]
    exact (mul_le_mul' hL' hCH').trans (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add hprod (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum [LocallyCompactSpace L] [T2Space L]
    (hL : #L ≤ 𝔠) : WeightAtMostContinuum (ReducedCone L) := by
  have := compactSpace (L := L)
  have := t2Space (L := L)
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hL)

/-- Canonical closed embedding `OnePoint L → ReducedCone L` sending `↑x ↦ ↑(x, 1)` and `∞ ↦ ∞`. -/
def topEmb : OnePoint L → ReducedCone L
  | none => (∞ : OnePoint (L × ConeHeight))
  | some x => (((x, (⟨1, zero_lt_one, le_rfl⟩ : ConeHeight)) : L × ConeHeight) :
      OnePoint (L × ConeHeight))

omit [TopologicalSpace L] in
theorem topEmb_injective : Injective (topEmb : OnePoint L → ReducedCone L) := by
  intro a b h
  cases a with
  | infty =>
    cases b with
    | infty => rfl
    | coe y => exact False.elim (OnePoint.infty_ne_coe _ h)
  | coe x =>
    cases b with
    | infty => exact False.elim (OnePoint.coe_ne_infty _ h)
    | coe y =>
      have h1 := OnePoint.coe_injective h
      exact congrArg some (congrArg Prod.fst h1)

theorem continuous_topEmb [T2Space L] : Continuous (topEmb : OnePoint L → ReducedCone L) := by
  rw [continuous_iff_continuousAt]
  intro z
  cases z with
  | coe x =>
    have hU : range ((↑) : L → OnePoint L) ∈ 𝓝 (x : OnePoint L) :=
      OnePoint.isOpenEmbedding_coe.isOpen_range.mem_nhds ⟨x, rfl⟩
    have hcontOn : ContinuousOn (topEmb : OnePoint L → ReducedCone L)
        (range ((↑) : L → OnePoint L)) := by
      have hcomp : Continuous (fun y : L ↦ topEmb (y : OnePoint L)) :=
        OnePoint.continuous_coe.comp (continuous_id.prodMk continuous_const)
      rw [continuousOn_iff_continuous_domRestrict]
      let g : range ((↑) : L → OnePoint L) → L := fun w ↦ Classical.choose w.property
      have hg_spec : ∀ w : range ((↑) : L → OnePoint L), (g w : OnePoint L) = w.val :=
        fun w ↦ Classical.choose_spec w.property
      have hg_cont : Continuous g := by
        rw [OnePoint.isOpenEmbedding_coe.isEmbedding.continuous_iff]
        have hEq : (((↑) : L → OnePoint L) ∘ g) = Subtype.val := funext hg_spec
        rw [hEq]
        exact continuous_subtypeVal
      have hEq : Set.domRestrict (range ((↑) : L → OnePoint L))
          (topEmb : OnePoint L → ReducedCone L) =
          (fun y : L ↦ topEmb (y : OnePoint L)) ∘ g := by
        funext w
        dsimp only [Set.domRestrict_apply, Function.comp_apply]
        rw [hg_spec w]
      rw [hEq]
      exact hcomp.comp hg_cont
    exact hcontOn.continuousAt hU
  | infty =>
    rw [continuousAt_def]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    let K₁ : Set L := Prod.fst '' K
    have hK₁k : IsCompact K₁ := hKk.image continuous_fst
    have hnhd : (((↑) : L → OnePoint L) '' K₁ᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
      OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hK₁k.isClosed, hK₁k⟩
    refine Filter.mem_of_superset hnhd fun w hw ↦ hKU ?_
    rcases hw with ⟨x, hxK₁, rfl⟩ | rfl
    · refine Or.inl ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), fun hmem ↦ hxK₁ ⟨_, hmem, rfl⟩, rfl⟩
    · exact Or.inr rfl

theorem isClosedEmbedding_topEmb [LocallyCompactSpace L] [T2Space L] :
    IsClosedEmbedding (topEmb : OnePoint L → ReducedCone L) := by
  have := t2Space (L := L)
  exact continuous_topEmb.isClosedEmbedding topEmb_injective

/-- If `L` is locally compact, Hausdorff, first countable, and `OnePoint L` is radial, then
`ReducedCone L` is radial (ZFC). -/
theorem radialSpace [T2Space L] [FirstCountableTopology L]
    [hR : RadialSpace (OnePoint L)] : RadialSpace (ReducedCone L) := by
  classical
  refine RadialSpace.of_net.{u, u} fun A z hz ↦ ?_
  cases z with
  | some p =>
    have hcg : (𝓝 (p : OnePoint (L × ConeHeight))).IsCountablyGenerated := by
      have : Filter.map ((↑) : L × ConeHeight → OnePoint (L × ConeHeight)) (𝓝 p) =
          𝓝 (p : OnePoint (L × ConeHeight)) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq p
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (p : OnePoint (L × ConeHeight)))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hz (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance, fun n ↦ a n.down,
      fun n ↦ haA n.down,
      hU.tendsto_right_iff.2 fun n _ ↦
        (eventually_ge_atTop (ULift.up n)).mono fun m hm ↦ hU.antitone hm (haU m.down)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint (L × ConeHeight)) ∈ A
    · exact ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance,
        fun _ ↦ (∞ : OnePoint (L × ConeHeight)), fun _ ↦ hinf, tendsto_const_nhds⟩
    by_cases hsmall : ∀ n : ℕ, ∃ p : L × ConeHeight,
        (p : OnePoint (L × ConeHeight)) ∈ A ∧ p.2.val < 1 / ((n : ℝ) + 1)
    · choose p hpA hpSmall using hsmall
      refine ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance,
        fun n ↦ (p n.down : OnePoint (L × ConeHeight)), fun n ↦ hpA n.down, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨ε, hε, hεK⟩ := exists_pos_le_snd_of_isCompact hK.2
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop (ULift.up N)] with n hn
      refine Or.inl ⟨p n.down, fun hmem ↦ ?_, rfl⟩
      have h1 : 1 / ((n.down : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right (show N ≤ n.down from hn) 1)
      have h2 : (p n.down).2.val < ε := (hpSmall n.down).trans (h1.trans_lt hN)
      exact h2.not_ge (hεK _ hmem)
    · push Not at hsmall
      obtain ⟨N₀, hN₀⟩ := hsmall
      let ε : ℝ := 1 / ((N₀ : ℝ) + 1)
      have hε : 0 < ε := by positivity
      let B : Set (OnePoint L) :=
        {w : OnePoint L | ∃ (x : L) (t : ConeHeight),
          w = (x : OnePoint L) ∧ (((x, t) : L × ConeHeight) : OnePoint (L × ConeHeight)) ∈ A}
      have hinf_cl : (∞ : OnePoint L) ∈ closure B := by
        rw [mem_closure_iff_nhds]
        intro U hU
        obtain ⟨K₁, ⟨_, hK₁k⟩, hK₁U⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
        let J : Set ConeHeight := {t : ConeHeight | ε ≤ t.val}
        have hJk : IsCompact J := by
          have hsub : J = (fun r : Icc ε 1 ↦
              (⟨r.val, hε.trans_le r.property.1, r.property.2⟩ : ConeHeight)) '' Set.univ := by
            ext t
            simp only [J, mem_ofPred_eq, image_univ, mem_range]
            exact ⟨fun h ↦ ⟨⟨t.val, h, t.property.2⟩, rfl⟩,
              fun ⟨r, hr⟩ ↦ by rw [← hr]; exact r.property.1⟩
          rw [hsub]
          exact isCompact_univ.image (continuous_subtypeVal.subtype_mk _)
        let K : Set (L × ConeHeight) := K₁ ×ˢ J
        have hKk : IsCompact K := hK₁k.prod hJk
        have hnhd : (((↑) : L × ConeHeight → OnePoint _) '' Kᶜ ∪ {∞} :
            Set (OnePoint (L × ConeHeight))) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨a, haNhd, haA⟩ := mem_closure_iff_nhds.1 hz _ hnhd
        rcases haNhd with ⟨⟨x, t⟩, hxtK, rfl⟩ | rfl
        · have htε : ε ≤ t.val := hN₀ (x, t) haA
          have hxK₁ : x ∉ K₁ := fun hx ↦ hxtK ⟨hx, htε⟩
          exact ⟨(x : OnePoint L), hK₁U (Or.inl ⟨x, hxK₁, rfl⟩), x, t, rfl, haA⟩
        · exact False.elim (hinf haA)
      obtain ⟨S, hSne, hSlo, hSwf, hSB, hStend⟩ := hR.out B (∞ : OnePoint L) hinf_cl
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      have hpick : ∀ s : S, ∃ (x : L) (t : ConeHeight),
          s.val = (x : OnePoint L) ∧
            (((x, t) : L × ConeHeight) : OnePoint (L × ConeHeight)) ∈ A :=
        fun s ↦ hSB s.property
      choose x t hxEq hxtA using hpick
      refine ⟨S, inferInstance, inferInstance, inferInstance,
        fun s ↦ (((x s, t s) : L × ConeHeight) : OnePoint (L × ConeHeight)), hxtA, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      let K₁ : Set L := Prod.fst '' K
      have hK₁k : IsCompact K₁ := hK.2.image continuous_fst
      have hnhd : (((↑) : L → OnePoint L) '' K₁ᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hK₁k.isClosed, hK₁k⟩
      filter_upwards [hStend hnhd] with s hs
      refine Or.inl ⟨(x s, t s), fun hmem ↦ ?_, rfl⟩
      rcases hs with ⟨y, hyK₁, hyEq⟩ | hEq
      · have hyx : y = x s := OnePoint.coe_injective (hyEq.trans (hxEq s))
        exact hyK₁ (hyx ▸ ⟨(x s, t s), hmem, rfl⟩)
      · exact OnePoint.coe_ne_infty (x s) ((hxEq s).symm.trans hEq)

end ReducedCone

namespace NyikosBellaChRadialConnected

/-- The connected Nyikos–Bella `CH` radial separable non-countably-tight compactum, built as the
reduced cone `OnePoint (L × (0, 1])` over the locally compact carrier `L` of
`NyikosBellaChRadial.Space hCH`. -/
def Space (hCH : Cardinal.continuum.{0} = aleph 1) : Type :=
  ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))

instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    TopologicalSpace (Space hCH) :=
  inferInstanceAs (TopologicalSpace
    (ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))))

theorem compactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  ReducedCone.compactSpace

instance instCompactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  compactSpace hCH

theorem t2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  ReducedCone.t2Space

instance instT2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  t2Space hCH

theorem nonempty (hCH : Cardinal.continuum.{0} = aleph 1) : Nonempty (Space hCH) :=
  ReducedCone.nonempty

theorem nontrivial (hCH : Cardinal.continuum.{0} = aleph 1) : Nontrivial (Space hCH) := by
  have : Nonempty (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) :=
    ⟨NyikosBellaChRadial.LocalSpace.nat 0⟩
  exact ReducedCone.nontrivial

theorem preconnectedSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    PreconnectedSpace (Space hCH) :=
  ReducedCone.preconnectedSpace

theorem separableSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    SeparableSpace (Space hCH) := by
  have : SeparableSpace (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) :=
    ⟨⟨range NyikosBellaChRadial.LocalSpace.nat, countable_range _,
      NyikosBellaChRadial.LocalSpace.dense_range_nat _⟩⟩
  exact ReducedCone.separableSpace

private theorem cardinality_localSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) ≤ 𝔠 := by
  change #(ℕ ⊕ OmegaOne) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
  exact (add_le_add Cardinal.aleph0_lt_continuum.le (hCH ▸ le_rfl)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem cardinalityAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(Space hCH) ≤ 𝔠 :=
  ReducedCone.cardinalityAtMostContinuum (cardinality_localSpace hCH)

theorem weightAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    WeightAtMostContinuum (Space hCH) :=
  ReducedCone.weightAtMostContinuum (cardinality_localSpace hCH)

theorem radialSpace (hCH : Cardinal.continuum.{0} = aleph 1) : RadialSpace (Space hCH) := by
  have : RadialSpace (OnePoint (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) :=
    NyikosBellaChRadial.radialSpace hCH
  exact ReducedCone.radialSpace

theorem not_countablyTightSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CountablyTightSpace (Space hCH) := by
  intro hct
  let f : NyikosBellaChRadial.Space hCH → Space hCH := ReducedCone.topEmb
  have hemb : IsClosedEmbedding f := ReducedCone.isClosedEmbedding_topEmb
  have hct' : CountablyTightSpace (NyikosBellaChRadial.Space hCH) := ⟨fun S a ha ↦ by
    have ha' : f a ∈ closure (f '' S) := by
      rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image] at ha
      exact ha
    obtain ⟨C, hCsub, hCc, haC⟩ := hct.out (f '' S) (f a) ha'
    refine ⟨f ⁻¹' C, fun x hx ↦ ?_,
      hCc.preimage hemb.isEmbedding.injective, ?_⟩
    · obtain ⟨y, hyS, hyx⟩ := hCsub hx
      exact hemb.isEmbedding.injective hyx ▸ hyS
    · rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image]
      have hEq : f '' (f ⁻¹' C) = C := by
        ext b
        exact ⟨fun ⟨x, hx, hxb⟩ ↦ hxb ▸ hx,
          fun hb ↦ let ⟨x, _, hxb⟩ := hCsub hb; ⟨x, by simpa [mem_preimage, hxb] using hb, hxb⟩⟩
      change f a ∈ closure (f '' (f ⁻¹' C))
      rwa [hEq]⟩
  exact NyikosBellaChRadial.not_countablyTightSpace hCH hct'

theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CompletelyNormalSpace (Space hCH) := by
  intro hcn
  have : CompletelyNormalSpace
      (ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) := hcn
  have hemb : IsClosedEmbedding (ReducedCone.topEmb :
      NyikosBellaChRadial.Space hCH →
        ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) :=
    ReducedCone.isClosedEmbedding_topEmb
  exact NyikosBellaChRadial.not_completelyNormalSpace hCH
    hemb.isEmbedding.isInducing.completelyNormalSpace

end NyikosBellaChRadialConnected

/-! ## Part 5: `PointedCone` transfers and Fedorchuk cone duplicate variants under `◇` -/

namespace PointedCone

variable {X : Type u} {Y : Type v} {y₀ : Y} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` and `Y` are compact Hausdorff and countably tight (with `X` nonempty), then
`PointedCone X Y y₀` is countably tight (via Malykhin's theorem and closed-map transfer). -/
theorem countablyTightSpace [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    [Nonempty X] [CountablyTightSpace X] [CountablyTightSpace Y] :
    CountablyTightSpace (PointedCone X Y y₀) := by
  have : CountablyTightSpace (X × Y) := CompactHausdorff.product_countablyTight_of_compact_t2
  have : T2Space (PointedCone X Y y₀) := PointedCone.t2Space
  exact CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2
    PointedCone.continuous_quot PointedCone.quot_surjective

/-- If `X` fails the countable chain condition and `Y` has a point `y₁ ≠ y₀`, then
`PointedCone X Y y₀` fails the countable chain condition. -/
theorem not_ccc_left
    (hX : ¬∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬∀ S : Set (Set (PointedCone X Y y₀)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  apply hX
  intro S hSo hSdisj
  let lift : Set X → Set (PointedCone X Y y₀) :=
    fun U ↦ PointedCone.of '' (U ×ˢ (Set.univ : Set {y : Y // y ≠ y₀}))
  have hlift_inj : InjOn lift S := by
    intro U₁ hU₁ U₂ hU₂ hEq
    ext x
    constructor
    · intro hx
      have hmem : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ lift U₁ :=
        ⟨(x, ⟨y₁, hy₁⟩), ⟨hx, trivial⟩, rfl⟩
      rw [hEq] at hmem
      obtain ⟨p, ⟨hp1, _⟩, hpEq⟩ := hmem
      have hEq1 : p.1 = x := congrArg Prod.fst (PointedCone.of_injective hpEq)
      exact hEq1 ▸ hp1
    · intro hx
      have hmem : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ lift U₂ :=
        ⟨(x, ⟨y₁, hy₁⟩), ⟨hx, trivial⟩, rfl⟩
      rw [← hEq] at hmem
      obtain ⟨p, ⟨hp1, _⟩, hpEq⟩ := hmem
      have hEq1 : p.1 = x := congrArg Prod.fst (PointedCone.of_injective hpEq)
      exact hEq1 ▸ hp1
  have hTcnt : (lift '' S).Countable := by
    refine hccc (lift '' S) ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      obtain ⟨hUo, x, hxU⟩ := hSo U hUS
      exact ⟨PointedCone.isOpen_image_of (hUo.prod isOpen_univ),
        ⟨PointedCone.of (x, ⟨y₁, hy₁⟩), ⟨(x, ⟨y₁, hy₁⟩), ⟨hxU, trivial⟩, rfl⟩⟩⟩
    · rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
      have hUne : U₁ ≠ U₂ := fun h ↦ hne (congrArg lift h)
      have hdisj : Disjoint U₁ U₂ := hSdisj hU₁ hU₂ hUne
      change Disjoint (lift U₁) (lift U₂)
      rw [disjoint_left]
      rintro _ ⟨p₁, ⟨hp₁, _⟩, rfl⟩ ⟨p₂, ⟨hp₂, _⟩, hpEq⟩
      have hEq : p₂ = p₁ := PointedCone.of_injective hpEq
      exact disjoint_left.1 hdisj hp₁ (hEq ▸ hp₂)
  have : Countable (lift '' S) := hTcnt.to_subtype
  have hinj : Injective (fun u : S ↦ (⟨lift u.val, ⟨u.val, u.property, rfl⟩⟩ : lift '' S)) :=
    fun u₁ u₂ h ↦ Subtype.ext (hlift_inj u₁.property u₂.property (congrArg Subtype.val h))
  exact Set.countable_coe_iff.1 hinj.countable

/-- If `X` is not perfectly normal and `Y` is compact, Hausdorff, connected, and nontrivial, then
`PointedCone X Y y₀` is not completely normal (by Katětov's theorem on `X × K` for an infinite
compact neighbourhood `K ⊆ Y \ {y₀}`). -/
theorem not_completelyNormal_left
    (hX : ¬PerfectlyNormalSpace X)
    [CompactSpace Y] [T2Space Y] [PreconnectedSpace Y] [Nontrivial Y] :
    ¬CompletelyNormalSpace (PointedCone X Y y₀) := by
  intro hcn
  obtain ⟨y₁, hy₁⟩ := exists_ne y₀
  obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_singleton.isOpen_compl.mem_nhds hy₁)
  have hKinf : ¬Finite K := by
    intro hKfin
    let U : Set Y := interior K
    have hy₁U : y₁ ∈ U := mem_interior_iff_mem_nhds.2 hKnhd
    have hUfin : U.Finite := (Set.finite_coe_iff.1 hKfin).subset interior_subset
    have hUclop : IsClopen U := ⟨hUfin.isClosed, isOpen_interior⟩
    rcases isClopen_iff.1 hUclop with hUemp | hUuniv
    · exact (Set.ne_empty_iff_nonempty.2 ⟨y₁, hy₁U⟩) hUemp
    · have hy₀U : y₀ ∈ U := by rw [hUuniv]; exact mem_univ y₀
      exact hKsub (interior_subset hy₀U) rfl
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  let emb : X × K → PointedCone X Y y₀ :=
    fun p ↦ PointedCone.of (p.1, ⟨p.2.val, fun h ↦ hKsub p.2.property h⟩)
  have hemb : IsEmbedding emb := by
    have hemb1 : IsEmbedding (fun k : K ↦
        (⟨k.val, fun h ↦ hKsub k.property h⟩ : {y : Y // y ≠ y₀})) :=
      IsEmbedding.of_comp (Continuous.subtype_mk continuous_subtypeVal _) continuous_subtypeVal
        IsEmbedding.subtypeVal
    exact PointedCone.isOpenEmbedding_of.isEmbedding.comp (IsEmbedding.id.prodMap hemb1)
  have : CompletelyNormalSpace (X × K) := hemb.isInducing.completelyNormalSpace
  exact hX (CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hKinf)

/-- If `#X > 𝔠` and `y₁ ≠ y₀`, then `#(PointedCone X Y y₀) > 𝔠`. -/
theorem not_cardinalityAtMostContinuum_left
    (hX : ¬(#X ≤ (𝔠 : Cardinal.{u}))) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬(#(PointedCone X Y y₀) ≤ (𝔠 : Cardinal.{max u v})) := by
  intro hle
  apply hX
  have hinj := (PointedCone.isEmbedding_slice (X := X) (Y := Y) (y₀ := y₀) y₁ hy₁).injective
  have h1 : Cardinal.lift.{max u v, u} #X ≤ Cardinal.lift.{u, max u v} #(PointedCone X Y y₀) :=
    Cardinal.lift_mk_le'.2 ⟨⟨_, hinj⟩⟩
  have h2 : Cardinal.lift.{u, max u v} #(PointedCone X Y y₀) ≤ (𝔠 : Cardinal.{max u v}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, max u v}.2 hle
  have h3 := h1.trans h2
  rw [← Cardinal.lift_continuum.{max u v, u}] at h3
  exact Cardinal.lift_le.{max u v, u}.1 h3

end PointedCone

section FedorchukConeDuplicates

open OrdinalCombinatorics

private theorem exists_ne_fedBasePt' (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

/-! ### Fedorchuk cone over `FedorchukDuplicate.Space h` under `◇` -/

namespace FedorchukConeDuplicate

/-- Underlying type of the Fedorchuk cone over `FedorchukDuplicate.Space h`. -/
def Space (h : Diamond) : Type :=
  PointedCone (FedorchukDuplicate.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := FedorchukDuplicate.instCompactSpace h
  have := FedorchukDuplicate.instNonempty h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := FedorchukDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := FedorchukDuplicate.instNonempty h
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_weightAtMostContinuum (FedorchukDuplicate.not_weightAtMostContinuum (h := h))
    y₁ hy₁

theorem not_ccc {h : Diamond} :
    ¬∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_ccc_left (FedorchukDuplicate.not_ccc (h := h)) y₁ hy₁

theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := FedorchukDuplicate.instCompactSpace h
  have := FedorchukDuplicate.instT2Space h
  have := FedorchukDuplicate.instNonempty h
  have := FedorchukDuplicate.instCountablyTightSpace h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  PointedCone.countablyTightSpace

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := FedorchukDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    (FedorchukDuplicate.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  have hnpn : ¬PerfectlyNormalSpace (FedorchukDuplicate.Space h) := fun hpn ↦ by
    have := FedorchukDuplicate.instCompactSpace h
    have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := FedorchukDuplicate.Space h)
    exact FedorchukDuplicate.not_ccc (h := h) countableChainCondition_of_hereditarilyLindelofSpace
  exact PointedCone.not_completelyNormal_left hnpn

end FedorchukConeDuplicate

/-! ### Fedorchuk cone over `FedorchukPartialDuplicate.Space h` under `◇` -/

namespace FedorchukConePartialDuplicate

/-- Underlying type of the Fedorchuk cone over `FedorchukPartialDuplicate.Space h`. -/
def Space (h : Diamond) : Type :=
  PointedCone (FedorchukPartialDuplicate.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := FedorchukPartialDuplicate.instCompactSpace h
  have := FedorchukPartialDuplicate.instNonempty h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := FedorchukPartialDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := FedorchukPartialDuplicate.instNonempty h
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := FedorchukPartialDuplicate.weightAtMostContinuum (h := h)
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  PointedCone.weightAtMostContinuum

theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬#(Space h) ≤ 𝔠 :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_cardinalityAtMostContinuum_left
    (FedorchukPartialDuplicate.not_cardinalityAtMostContinuum (h := h)) y₁ hy₁

theorem not_ccc {h : Diamond} :
    ¬∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_ccc_left (FedorchukPartialDuplicate.not_ccc (h := h)) y₁ hy₁

theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := FedorchukPartialDuplicate.instCompactSpace h
  have := FedorchukPartialDuplicate.instT2Space h
  have := FedorchukPartialDuplicate.instNonempty h
  have := FedorchukPartialDuplicate.instCountablyTightSpace h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  PointedCone.countablyTightSpace

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := FedorchukPartialDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    (FedorchukPartialDuplicate.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  have hnpn : ¬PerfectlyNormalSpace (FedorchukPartialDuplicate.Space h) := fun hpn ↦ by
    have := FedorchukPartialDuplicate.instCompactSpace h
    have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := FedorchukPartialDuplicate.Space h)
    exact FedorchukPartialDuplicate.not_ccc (h := h)
      countableChainCondition_of_hereditarilyLindelofSpace
  exact PointedCone.not_completelyNormal_left hnpn

end FedorchukConePartialDuplicate

end FedorchukConeDuplicates

end TopologyByExample
