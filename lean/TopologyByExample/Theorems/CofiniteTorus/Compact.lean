/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Transfers
import Mathlib.Topology.NoetherianSpace

/-!
# Compact sets in products with a cofinite factor

An ultrafilter can concentrate at a single height. Otherwise it converges
to every height in the cofinite factor, and compactness of the projection
onto the base is enough to produce a limit in the set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} [TopologicalSpace X] {ι : Type v}

/-- A subset of a product with a cofinite factor is compact exactly when its
projection onto the other factor and every slice at a fixed height are compact. -/
theorem compact_prod_iff (K : Set (X × _root_.CofiniteTopology ι)) :
    IsCompact K ↔ IsCompact (Prod.fst '' K) ∧ ∀ t, IsCompact {x | (x, t) ∈ K} := by
  constructor
  · intro hk
    refine ⟨hk.image continuous_fst, fun t ↦ ?_⟩
    have he : IsClosedEmbedding (fun x : X ↦ (x, t)) := by
      refine ⟨isEmbedding_prodMkLeft t, ?_⟩
      have hr : range (fun x : X ↦ (x, t)) = Prod.snd ⁻¹' {t} := by ext ⟨x, u⟩; simp [eq_comm]
      rw [hr]
      exact isClosed_singleton.preimage continuous_snd
    exact he.isProperMap.isCompact_preimage hk
  rintro ⟨hp, hs⟩
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro F hF
  have hm : K ∈ F := le_principal_iff.mp hF
  rcases (Ultrafilter.map Prod.snd F).le_cofinite_or_eq_pure with ht | ⟨t, ht⟩
  · obtain ⟨x, ⟨⟨z, t⟩, hz, rfl⟩, hx⟩ :=
      hp.ultrafilter_le_nhds (Ultrafilter.map Prod.fst F)
        (le_principal_iff.mpr (image_mem_map (m := Prod.fst) hm))
    refine ⟨(z, t), hz, ?_⟩
    rw [nhds_prod_eq, le_prod]
    exact ⟨hx, by rw [_root_.CofiniteTopology.nhds_eq]; exact ht.trans le_sup_right⟩
  · have hm' : Prod.snd ⁻¹' {t} ∈ F := by
      change {t} ∈ Ultrafilter.map Prod.snd F
      rw [ht]
      exact mem_singleton _
    have ht' : {x | (x, t) ∈ K} ∈ Ultrafilter.map Prod.fst F := by
      change Prod.fst ⁻¹' {x | (x, t) ∈ K} ∈ F
      refine mem_of_superset (inter_mem hm hm') ?_
      rintro ⟨x, z⟩ ⟨hx, hz⟩
      change z = t at hz
      subst z
      exact hx
    obtain ⟨x, hx, h⟩ := (hs t).ultrafilter_le_nhds (Ultrafilter.map Prod.fst F)
      (le_principal_iff.mpr ht')
    refine ⟨(x, t), hx, ?_⟩
    rw [nhds_prod_eq, le_prod]
    refine ⟨h, ?_⟩
    change (Ultrafilter.map Prod.snd F : Filter _) ≤ 𝓝 t
    rw [ht]
    exact pure_le_nhds _

variable (g : X ≃ₜ X) (ι : Type v)

/-- A compactness test in the mapping torus. For the projection, a marked
point contributes both labels in its preimage. -/
theorem compact_iff (K : Set (Space g ι)) :
    IsCompact K ↔ IsCompact (Prod.fst '' (fold g ι ⁻¹' K)) ∧
      ∀ t, IsCompact {x | fold g ι (x, t) ∈ K} := by
  refine Iff.trans ?_ (compact_prod_iff (fold g ι ⁻¹' K))
  refine ⟨(proper_fold g ι).isCompact_preimage, fun h ↦ ?_⟩
  simpa only [image_preimage_eq _ (surjective_fold g ι)] using h.image (proper_fold g ι).continuous

/-- With at least one unmarked height, nowhere local compactness is equivalent
to that of the base. -/
theorem nowhere_iff [Nonempty ι] :
    NowhereLocallyCompactSpace (Space g ι) ↔ NowhereLocallyCompactSpace X := by
  refine ⟨fun h ↦ ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩,
    fun _ ↦ inferInstance⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  let U := (Prod.fst ⁻¹' interior K : Set (X × Height ι))
  let L := fold g ι '' (K ×ˢ univ)
  have hl : IsCompact L := (hk.prod isCompact_univ).image (proper_fold g ι).continuous
  have ho : IsOpen (kernImage (fold g ι) U) :=
    isClosedMap_iff_kernImage.mp (closed_fold g ι) (isOpen_interior.preimage continuous_fst)
  have hs : kernImage (fold g ι) U ⊆ L := by
    intro y hy
    obtain ⟨p, rfl⟩ := surjective_fold g ι y
    exact ⟨p, ⟨interior_subset (hy rfl), trivial⟩, rfl⟩
  have hm : fold g ι (x, middle i) ∈ interior L := by
    apply interior_maximal hs ho
    intro z hz
    have he := (fold_eq g ι (x, middle i) z).mp hz.symm
    have hz' : (x, middle i) = z := by simpa [middle, start, stop] using he
    subst z
    exact hx
  rwa [h.out _ hl] at hm

/-- The basic properties of the cofinite mapping torus. -/
theorem mapping_torus [Nonempty ι] :
    IsClosedMap (fold g ι) ∧ (∀ y, (fold g ι ⁻¹' {y}).Finite) ∧
      (ParacompactSpace (Space g ι) ↔ ParacompactSpace X) ∧
      (NowhereLocallyCompactSpace (Space g ι) ↔ NowhereLocallyCompactSpace X) ∧
      (T1Space X → T1Space (Space g ι)) ∧
      (Countable ι →
        (FirstCountableTopology X → FirstCountableTopology (Space g ι)) ∧
        (SecondCountableTopology X → SecondCountableTopology (Space g ι))) :=
  ⟨closed_fold g ι, finite_fibre g ι, paracompact_iff g ι, nowhere_iff g ι,
    fun _ ↦ inferInstance, fun _ ↦ ⟨fun _ ↦ inferInstance, fun _ ↦ inferInstance⟩⟩

end TopologyByExample.CofiniteTorus
