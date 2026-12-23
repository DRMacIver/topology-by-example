/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalActionsConnectedFibre

/-!
# Homeomorphism groups of products over a compact base

Suppose that every homeomorphism of a product permutes the fibres over a compact Hausdorff base.
If the fibres are locally compact, locally connected and Hausdorff, then inversion of
homeomorphisms is continuous in the compact-open topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ConnectedFibre

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem compactOpen_of_fibred [CompactSpace X] [T2Space X] [LocallyCompactSpace Y]
    [LocallyConnectedSpace Y] [T2Space Y] (hF : Fibred X Y) : CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X × Y ≃ₜ X × Y) × (X × Y ≃ₜ X × Y) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  have basic {K U : Set (X × Y)} (hc : IsCompact K) (ho : IsOpen U) :
      IsOpen {g : X × Y ≃ₜ X × Y | MapsTo g K U} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hc ho).preimage
      (show Continuous (_root_.Homeomorph.toContinuousMap : (X × Y ≃ₜ X × Y) → C(X × Y, X × Y))
        from continuous_induced_dom)
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X × Y ≃ₜ X × Y) × (X × Y) ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x, y⟩ hx
  obtain ⟨⟨a, b⟩, hab⟩ : ∃ p, f.symm (x, y) = p := ⟨_, rfl⟩
  have fab : f (a, b) = (x, y) := by rw [← hab, f.apply_symm_apply]
  have hU : (a, b) ∈ U := hab ▸ hx
  -- a compact box around the preimage
  obtain ⟨A₀, L, hA₀, hL, hbox⟩ : ∃ (A : Set X) (L : Set Y), (IsCompact A ∧ A ∈ 𝓝 a) ∧
      (IsCompact L ∧ L ∈ 𝓝 b) ∧ A ×ˢ L ⊆ U := by
    obtain ⟨O, P, ho, hp, ha, hb, hs⟩ := isOpen_prod_iff.mp hu a b hU
    obtain ⟨A, hA, hAO, hAc⟩ := LocallyCompactSpace.local_compact_nhds a O (ho.mem_nhds ha)
    obtain ⟨L, hL, hLP, hLc⟩ := LocallyCompactSpace.local_compact_nhds b P (hp.mem_nhds hb)
    exact ⟨A, L, ⟨hAc, hA⟩, ⟨hLc, hL⟩, (prod_mono hAO hLP).trans hs⟩
  have hbL : b ∈ interior L := mem_interior_iff_mem_nhds.mpr hL.2
  let D := A₀ ×ˢ (L \ interior L)
  have hD : IsCompact D := hA₀.1.prod (hL.1.inter_right isOpen_interior.isClosed_compl)
  have hzD : (x, y) ∈ (f '' D)ᶜ := by
    rintro ⟨w, hw, he⟩
    rw [f.injective (he.trans fab.symm)] at hw
    exact hw.2.2 hbL
  obtain ⟨J, hJ, hJs, hJc⟩ := LocallyCompactSpace.local_compact_nhds (x, y) _
    ((hD.image f.continuous).isClosed.isOpen_compl.mem_nhds hzD)
  obtain ⟨B₀, V₀, hB₀, hV₀, hxB, hyV, hBV⟩ :=
    isOpen_prod_iff.mp isOpen_interior x y (mem_interior_iff_mem_nhds.mpr hJ)
  obtain ⟨V, ⟨hV, hyV', hVc⟩, hVV⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hV₀.mem_nhds hyV)
  have hf₂ : Continuous fun u : X ↦ (f (u, b)).2 :=
    continuous_snd.comp (f.continuous.comp (continuous_id.prodMk continuous_const))
  have hf₁ : Continuous fun u : X ↦ (f (u, b)).1 :=
    continuous_fst.comp (f.continuous.comp (continuous_id.prodMk continuous_const))
  -- shrink the base so that the marked points stay near `y`
  obtain ⟨A, hA, hAs, hAc⟩ := LocallyCompactSpace.local_compact_nhds a
    (A₀ ∩ (fun u : X ↦ (f (u, b)).2) ⁻¹' V)
    (Filter.inter_mem hA₀.2 (hf₂.continuousAt.preimage_mem_nhds
      (hV.mem_nhds (by rwa [fab]))))
  have hC : IsCompact (interior A)ᶜ := isOpen_interior.isClosed_compl.isCompact
  have hxC : x ∈ ((fun u : X ↦ (f (u, b)).1) '' (interior A)ᶜ)ᶜ := by
    rintro ⟨u, hu', he⟩
    have h1 := hF f.symm (f (u, b)).1 (f (u, b)).2 y
    rw [Prod.mk.eta, f.symm_apply_apply] at h1
    change u = _ at h1
    rw [show (f (u, b)).1 = x from he, hab] at h1
    exact hu' (h1 ▸ mem_interior_iff_mem_nhds.mpr hA)
  obtain ⟨E, hE, hEs, hEc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((hC.image hf₁).isClosed.isOpen_compl.mem_nhds hxC)
  let N := {g : X × Y ≃ₜ X × Y | MapsTo g D Jᶜ} ∩
    {g : X × Y ≃ₜ X × Y | MapsTo g (A ×ˢ {b}) (Prod.snd ⁻¹' V)} ∩
    {g : X × Y ≃ₜ X × Y | MapsTo g ((interior A)ᶜ ×ˢ {b}) (Prod.fst ⁻¹' Eᶜ)}
  have hN : IsOpen N :=
    ((basic hD hJc.isClosed.isOpen_compl).inter
      (basic (hAc.prod isCompact_singleton) (hV.preimage continuous_snd))).inter
      (basic (hC.prod isCompact_singleton) (hEc.isClosed.isOpen_compl.preimage continuous_fst))
  refine ⟨N ×ˢ ((interior E ∩ B₀) ×ˢ V), ?_,
    hN.prod ((isOpen_interior.inter hB₀).prod hV), ⟨⟨⟨?_, ?_⟩, ?_⟩,
      ⟨mem_interior_iff_mem_nhds.mpr hE, hxB⟩, hyV'⟩⟩
  · rintro ⟨g, x', y'⟩ ⟨⟨⟨hg₁, hg₂⟩, hg₃⟩, ⟨hx₁, hx₂⟩, hy'⟩
    change g.symm (x', y') ∈ U
    let q := (g.symm (x', y')).1
    have hq (v : Y) : (g.symm (x', v)).1 = q := hF g.symm x' v y'
    have hgq : (g (q, b)).1 = x' := by
      have h := hF g q b (g.symm (x', y')).2
      rwa [Prod.mk.eta, g.apply_symm_apply] at h
    have hqA : q ∈ interior A := by
      by_contra hn
      exact hg₃ (show (q, b) ∈ (interior A)ᶜ ×ˢ {b} from ⟨hn, rfl⟩)
        (show (g (q, b)).1 ∈ E by rw [hgq]; exact interior_subset hx₁)
    have hqA' : q ∈ A := interior_subset hqA
    have hv₀ : (g (q, b)).2 ∈ V := hg₂ (show (q, b) ∈ A ×ˢ {b} from ⟨hqA', rfl⟩)
    let φ : Y → Y := fun v ↦ (g.symm (x', v)).2
    have hφ : Continuous φ :=
      continuous_snd.comp (g.symm.continuous.comp (continuous_const.prodMk continuous_id))
    have hφ₀ : φ (g (q, b)).2 = b := by
      change (g.symm (x', (g (q, b)).2)).2 = b
      rw [← hgq, Prod.mk.eta, g.symm_apply_apply]
    have hcov : V ⊆ φ ⁻¹' interior L ∪ φ ⁻¹' Lᶜ := by
      intro v hv
      by_cases h1 : φ v ∈ interior L
      · exact Or.inl h1
      by_cases h2 : φ v ∈ L
      · have hm : g.symm (x', v) ∈ D :=
          ⟨(hq v).symm ▸ (hAs hqA').1, h2, h1⟩
        have := hg₁ hm
        rw [g.apply_symm_apply] at this
        exact (this (interior_subset (hBV ⟨hx₂, hVV hv⟩))).elim
      · exact Or.inr h2
    have hdis : Disjoint (φ ⁻¹' interior L) (φ ⁻¹' Lᶜ) :=
      disjoint_left.mpr fun _ h h' ↦ h' (interior_subset h)
    have hsub := hVc.2.subset_left_of_subset_union (isOpen_interior.preimage hφ)
      (hL.1.isClosed.isOpen_compl.preimage hφ) hdis hcov
      ⟨_, hv₀, by change φ _ ∈ interior L; rwa [hφ₀]⟩
    exact hbox ⟨(hAs hqA').1, interior_subset (hsub hy')⟩
  · exact fun w hw hj ↦ hJs hj (mem_image_of_mem f hw)
  · rintro ⟨u, v⟩ ⟨hu', rfl⟩
    exact (hAs hu').2
  · rintro ⟨u, v⟩ ⟨hu', rfl⟩ he
    exact hEs he (mem_image_of_mem _ hu')

/-- The homeomorphism group of the product of a compact Hausdorff space without nonconstant paths
and a path connected, locally connected, locally compact Hausdorff space is a topological group in
the compact-open topology. -/
theorem compactOpen_of_path [TotallyPathDisconnectedSpace X] [CompactSpace X] [T2Space X]
    [PathPreconnectedSpace Y] [LocallyCompactSpace Y] [LocallyConnectedSpace Y] [T2Space Y] :
    CompactOpenHomeoGroup (X × Y) :=
  compactOpen_of_fibred fibred_of_path

/-- The corresponding statement for connected fibres over a totally disconnected base. -/
theorem compactOpen_of_connected [TotallyDisconnectedSpace X] [CompactSpace X] [T2Space X]
    [PreconnectedSpace Y] [LocallyCompactSpace Y] [LocallyConnectedSpace Y] [T2Space Y] :
    CompactOpenHomeoGroup (X × Y) :=
  compactOpen_of_fibred fibred_of_connected

end TopologyByExample.HomeoGroups.ConnectedFibre
