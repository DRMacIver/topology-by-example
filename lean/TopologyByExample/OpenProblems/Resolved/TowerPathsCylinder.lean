/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Theorems.QuotientFiniteDimension

/-!
# Images of cylinders with constant fibres

Let K be compact, radial and completely normal. A map from K × [0,1] constant on
the fibres outside a perfectly normal first countable open subspace has radial
and completely normal Hausdorff image.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths

open Set Filter Topology TopologicalSpace Function

variable {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y]
  {U : Set K} {f : K × unitInterval → Y}

private theorem separate_full [CompletelyNormalSpace K] {s t : Set (K × unitInterval)}
    (hst : Disjoint (closure s) t) (hts : Disjoint s (closure t))
    (hs : ∀ x ∈ s, x.1 ∉ U → ∀ r, (x.1, r) ∈ s) :
    SeparatedNhds (s \ Prod.fst ⁻¹' U) t := by
  let A := Prod.fst '' (s \ Prod.fst ⁻¹' U)
  have hsub : Prod.fst ⁻¹' A ⊆ s := by
    rintro ⟨x, r⟩ ⟨y, ⟨hy, hU⟩, e⟩
    change y.1 = x at e
    exact e ▸ hs y hy hU r
  have h₁ : Disjoint (closure A) (Prod.fst '' t) := by
    rw [Set.disjoint_left]
    rintro _ ha ⟨x, hx, rfl⟩
    exact Set.disjoint_left.mp hst (closure_mono hsub
      (isOpenMap_fst.preimage_closure_subset_closure_preimage ha)) hx
  have h₂ : Disjoint A (closure (Prod.fst '' t)) := by
    rw [isClosedMap_fst_of_compactSpace.closure_image_eq_of_continuous continuous_fst,
      Set.disjoint_left]
    rintro _ ha ⟨x, hx, rfl⟩
    exact Set.disjoint_left.mp hts (hsub ha) hx
  exact ((separatedNhds_iff_disjoint.mpr (completely_normal h₁ h₂)).preimage
    continuous_fst).mono (subset_preimage_image _ _) (subset_preimage_image _ _)

private theorem separate_open {D X : Type} [TopologicalSpace D] [TopologicalSpace X]
    [CompletelyNormalSpace D] {g : D → X} (hg : IsOpenEmbedding g) {s t : Set X}
    (hst : Disjoint (closure s) t) (hts : Disjoint s (closure t)) :
    SeparatedNhds (s ∩ range g) (t ∩ range g) := by
  obtain ⟨V, W, hv, hw, hsv, htw, hd⟩ := separatedNhds_iff_disjoint.mpr (completely_normal
    ((hst.preimage g).mono_left (hg.continuous.closure_preimage_subset s))
    ((hts.preimage g).mono_right (hg.continuous.closure_preimage_subset t)))
  refine ⟨g '' V, g '' W, hg.isOpenMap _ hv, hg.isOpenMap _ hw, ?_, ?_,
    hd.image hg.injective.injOn (subset_univ _) (subset_univ _)⟩
  · rintro _ ⟨h, x, rfl⟩
    exact mem_image_of_mem _ (hsv h)
  rintro _ ⟨h, x, rfl⟩
  exact mem_image_of_mem _ (htw h)

/-- Separation descends from the open cylinder and from the base of the constant fibres. -/
theorem cylinder_normal [CompactSpace K] [CompletelyNormalSpace K] [T2Space Y]
    (hu : IsOpen U) [PerfectlyNormalSpace U] (hf : Continuous f) (ho : Surjective f)
    (hc : ∀ x ∉ U, ∀ r t, f (x, r) = f (x, t)) : CompletelyNormalSpace Y where
  completely_normal {a b} hab hba := by
    rw [← Filter.disjoint_comap_iff ho, hf.isClosedMap.comap_nhdsSet_eq hf,
      hf.isClosedMap.comap_nhdsSet_eq hf]
    apply separatedNhds_iff_disjoint.mp
    have h₁ := (hab.preimage f).mono_left (hf.closure_preimage_subset a)
    have h₂ := (hba.preimage f).mono_right (hf.closure_preimage_subset b)
    have hs (s : Set Y) : ∀ x ∈ f ⁻¹' s, x.1 ∉ U → ∀ r, (x.1, r) ∈ f ⁻¹' s := by
      rintro ⟨x, t⟩ h hx r
      exact (show f (x, r) ∈ s by rw [hc x hx r t]; exact h)
    let g := Prod.map (Subtype.val : U → K) (id : unitInterval → unitInterval)
    have hg : IsOpenEmbedding g := hu.isOpenEmbedding_subtypeVal.prodMap .id
    have he : range g = Prod.fst ⁻¹' U := by
      ext ⟨x, r⟩
      constructor
      · rintro ⟨⟨y, t⟩, e⟩
        exact (show x ∈ U from (show y.val = x from congrArg Prod.fst e) ▸ y.property)
      exact fun hx ↦ ⟨(⟨x, hx⟩, r), rfl⟩
    have : PerfectlyNormalSpace (U × unitInterval) := perfectlyNormalSpace_prod_unitInterval
    have hsep := separate_open hg h₁ h₂
    rw [he] at hsep
    have hl := separate_full h₁ h₂ (hs a)
    have hr := (separate_full h₂.symm h₁.symm (hs b)).symm
    have h := (hsep.union_right (hr.mono inter_subset_left Subset.rfl))
    rw [inter_union_sdiff] at h
    simpa only [inter_union_sdiff] using h.union_left hl

/-- At a collapsed fibre a radial net in the base suffices. Inside the open cylinder
a sequence suffices. -/
theorem cylinder_radial [CompactSpace K] [RadialSpace K] [T2Space Y]
    (hu : IsOpen U) [FirstCountableTopology U] (hf : Continuous f) (ho : Surjective f)
    (hc : ∀ x ∉ U, ∀ r t, f (x, r) = f (x, t)) : RadialSpace Y := by
  refine ⟨fun A y hy ↦ ?_⟩
  have he := hf.isClosedMap.closure_image_eq_of_continuous hf (f ⁻¹' A)
  rw [image_preimage_eq _ ho] at he
  obtain ⟨⟨x, t⟩, hx, rfl⟩ := he.subset hy
  by_cases h : x ∈ U
  · let g := Prod.map (Subtype.val : U → K) (id : unitInterval → unitInterval)
    have hg : IsOpenEmbedding g := hu.isOpenEmbedding_subtypeVal.prodMap .id
    have hx' : (⟨x, h⟩, t) ∈ closure (g ⁻¹' (f ⁻¹' A)) :=
      hg.isOpenMap.preimage_closure_subset_closure_preimage hx
    obtain ⟨u, huA, hut⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx'
    exact exists_wellOrdered_subset_of_net (f := f ∘ g ∘ u) huA
      (((hf.comp hg.continuous).tendsto _).comp hut)
  have hp : x ∈ closure (Prod.fst '' (f ⁻¹' A)) :=
    image_closure_subset_closure_image continuous_fst (mem_image_of_mem _ hx)
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out _ _ hp
  choose v hv hvx using fun s : S ↦ hs s.property
  have hv' : Tendsto (Prod.fst ∘ v) atTop (𝓝 x) := ht.congr fun i ↦ (hvx i).symm
  refine exists_wellOrdered_subset_of_net (f := f ∘ v) hv (tendsto_def.mpr fun V hV ↦ ?_)
  have hnear := isClosedMap_fst_of_compactSpace.eventually_nhds_fiber
    (p := fun z : K × unitInterval ↦ f z ∈ V) x (by
      rintro ⟨w, r⟩ (e : w = x)
      subst w
      exact (hf.tendsto (x, r)).eventually (show ∀ᶠ z in 𝓝 (f (x, r)), z ∈ V by
        rw [hc x h r t]; exact hV))
  exact (hv'.eventually hnear).mono fun i hi ↦ hi (v i) rfl

end TopologyByExample.OpenProblems.Resolved.TowerPaths
