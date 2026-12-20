/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact-open groups for products with a regular factor

Taking products of homeomorphisms is continuous in the compact-open
topology when one factor is regular. If all homeomorphisms of the product
act coordinatewise, restricting to fixed slices recovers both factors
continuously. Thus the topological group property passes to the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ProductAction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Taking products of homeomorphisms is jointly continuous in the
compact-open topologies when the second factor is regular. -/
theorem continuous_prodCongr (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [RegularSpace Y] :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
    Continuous (fun u : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ u.1.prodCongr u.2) := by
  classical
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
  intro K hK U hu
  change IsOpen {u : (X ≃ₜ X) × (Y ≃ₜ Y) | MapsTo (u.1.prodCongr u.2) K U}
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨f, g⟩ hfg
  have boxes (p : K) : ∃ A : Set X, ∃ B : Set Y,
      IsOpen A ∧ IsOpen B ∧ f p.val.1 ∈ A ∧ g p.val.2 ∈ B ∧ A ×ˢ B ⊆ U :=
    isOpen_prod_iff.mp hu _ _ (hfg p.property)
  choose A B ha hb hx hy hsub using boxes
  choose W hw hcl using fun i : K ↦ (hasBasis_opens_closure i.val.2).mem_iff.mp
    (((hb i).preimage g.continuous).mem_nhds (hy i))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun i ↦ (f ⁻¹' A i) ×ˢ W i)
    (fun i ↦ ((ha i).preimage f.continuous).prod (hw i).2)
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hx _, (hw _).1⟩)
  -- A closed shrink in the second coordinate gives a compact test for each box.
  let D (i : s) := (Prod.snd '' K) ∩ closure (W i.val)
  have hg : ∀ᶠ g' : Y ≃ₜ Y in 𝓝 g, ∀ i : s, MapsTo g' (D i) (B i.val) := by
    refine eventually_all.mpr fun i ↦ ?_
    have hd : IsCompact (D i) := (hK.image continuous_snd).inter_right isClosed_closure
    have ho : IsOpen {g' : Y ≃ₜ Y | MapsTo g' (D i) (B i.val)} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo hd (hb i)).preimage continuous_induced_dom
    exact ho.mem_nhds (fun _ h ↦ hcl i h.2)
  -- For the first coordinate use one compact test for each choice of available boxes.
  let C (J : Set s) :=
    Prod.fst '' (K ∩ (Prod.snd ⁻¹' (⋃ i : s, ⋃ _ : i ∉ J, W i.val)ᶜ))
  let V (J : Set s) := ⋃ i : s, ⋃ _ : i ∈ J, A i.val
  have hc (J : Set s) : IsCompact (C J) := by
    have ho : IsOpen (⋃ i : s, ⋃ _ : i ∉ J, W i.val) :=
      isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hw i).2
    exact (hK.inter_right (ho.isClosed_compl.preimage continuous_snd)).image continuous_fst
  have hv (J : Set s) : IsOpen (V J) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ha i
  have hm (J : Set s) : MapsTo f (C J) (V J) := by
    rintro _ ⟨p, ⟨hp, hn⟩, rfl⟩
    obtain ⟨i, hi, hk, hl⟩ := mem_iUnion₂.mp (hs hp)
    have hij : (⟨i, hi⟩ : s) ∈ J := by
      by_contra h
      exact hn (mem_iUnion₂.mpr ⟨⟨i, hi⟩, h, hl⟩)
    exact mem_iUnion₂.mpr ⟨⟨i, hi⟩, hij, hk⟩
  have hf : ∀ᶠ f' : X ≃ₜ X in 𝓝 f, ∀ J, MapsTo f' (C J) (V J) := by
    refine eventually_all.mpr fun J ↦ ?_
    have ho : IsOpen {f' : X ≃ₜ X | MapsTo f' (C J) (V J)} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hc J) (hv J)).preimage continuous_induced_dom
    exact ho.mem_nhds (hm J)
  filter_upwards [continuous_fst.continuousAt.eventually hf,
    continuous_snd.continuousAt.eventually hg] with u hu₁ hu₂ p hp
  let J : Set s := {i | p.2 ∈ W i.val}
  have hmem : p.1 ∈ C J := by
    refine ⟨p, ⟨hp, ?_⟩, rfl⟩
    intro h
    obtain ⟨i, hi, hin⟩ := mem_iUnion₂.mp h
    exact hi hin
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hu₁ J hmem)
  exact hsub i ⟨hxi, hu₂ i ⟨mem_image_of_mem _ hp, subset_closure hi⟩⟩

variable [Nonempty X] [Nonempty Y] [RegularSpace Y]

/-- For products whose homeomorphisms act coordinatewise, the product
operation identifies the two compact-open topologies. -/
theorem isHomeomorph_prodCongr
    (h : ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
    IsHomeomorph (fun u : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ u.1.prodCongr u.2) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  let H := X × Y ≃ₜ X × Y
  choose f g he using h
  have hf : Continuous f := by
    let i : C(X, X × Y) := ⟨fun x ↦ (x, b), continuous_id.prodMk continuous_const⟩
    let p : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun x ↦ ?_)
    exact congrArg (fun u : H ↦ (u (x, b)).1) (he e)
  have hg : Continuous g := by
    let i : C(Y, X × Y) := ⟨Prod.mk a, continuous_const.prodMk continuous_id⟩
    let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun y ↦ ?_)
    exact congrArg (fun u : H ↦ (u (a, y)).2) (he e)
  let E : ((X ≃ₜ X) × (Y ≃ₜ Y)) ≃ₜ H :=
    { toFun := fun u ↦ u.1.prodCongr u.2
      invFun := fun e ↦ (f e, g e)
      left_inv := fun u ↦ Prod.ext
        (Homeomorph.ext fun x ↦ congrArg (fun v : H ↦ (v (x, b)).1)
          (he (u.1.prodCongr u.2)).symm)
        (Homeomorph.ext fun y ↦ congrArg (fun v : H ↦ (v (a, y)).2)
          (he (u.1.prodCongr u.2)).symm)
      right_inv := fun e ↦ (he e).symm
      continuous_toFun := continuous_prodCongr X Y
      continuous_invFun := hf.prodMk hg }
  exact E.isHomeomorph

/-- If all product homeomorphisms split and the second factor is regular,
the compact-open group property passes from the factors to the product. -/
theorem compactOpen_of_split [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y]
    (h : ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g) :
    CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  let E := (isHomeomorph_prodCongr h).homeomorph
  have hf := continuous_fst.comp E.symm.continuous
  have hg := continuous_snd.comp E.symm.continuous
  constructor
  · refine (E.continuous.comp ((CompactOpenHomeoGroup.continuous_comp.comp
      (hf.prodMap hf)).prodMk (CompactOpenHomeoGroup.continuous_comp.comp
        (hg.prodMap hg)))).congr ?_
    rintro ⟨u, v⟩
    exact congrArg₂ Homeomorph.trans (E.apply_symm_apply u) (E.apply_symm_apply v)
  · exact (E.continuous.comp ((CompactOpenHomeoGroup.continuous_symm.comp hf).prodMk
      (CompactOpenHomeoGroup.continuous_symm.comp hg))).congr
      fun e ↦ congrArg Homeomorph.symm (E.apply_symm_apply e)

end TopologyByExample.HomeoGroups.ProductAction
