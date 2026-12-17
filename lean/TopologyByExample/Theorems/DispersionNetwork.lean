/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalPathlessCompactness

public import TopologyByExample.Theorems.LeafBundle029
public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Cardinals.LeafBundle001
public import TopologyByExample.Cardinals.LeafBundle002
public import TopologyByExample.Cardinals.LeafBundle003
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardFanReduction
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.TinyBundle005
public import TopologyByExample.Cardinals.TinyBundle006
public import TopologyByExample.Cardinals.TinyBundle007
public import TopologyByExample.Cardinals.TinyBundle008
public import TopologyByExample.Cardinals.TinyBundle009

/-!
# Countable dispersion sets and compact neighbourhoods

We form a network from components of compact neighbourhoods, much as in
the light map argument of Banakh, Fedorchuk, Nikiel and Tuncali.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem small {C D : Set X} (hc : IsCompact C) (hp : IsPreconnected C)
    (hd : IsTotallyDisconnected Dᶜ) (hs : (C ∩ D).Subsingleton) : C.Subsingleton := by
  by_cases h : (C ∩ D).Nonempty
  · obtain ⟨x,hx⟩ := h
    let z : C := ⟨x,hx.1⟩
    have : CompactSpace C := isCompact_iff_compactSpace.mp hc
    have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hp
    have : HasDispersionPoint C := by
      refine ⟨⟨z, isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn
        Subtype.val_injective ?_⟩⟩
      intro s ht
      apply hd
      intro y hy hyD
      obtain ⟨u,hu,rfl⟩ := ht hy
      exact hu (Subtype.ext (hs ⟨u.property,hyD⟩ hx))
    have := subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace (X := C)
    exact fun x hx y hy ↦ congrArg Subtype.val (this.elim ⟨x,hx⟩ ⟨y,hy⟩)
  exact hd C (fun x hx hxD ↦ h ⟨x,hx,hxD⟩) hp

private theorem hit [PreconnectedSpace X] [Nontrivial X]
    {D C : Set X} (hd : IsTotallyDisconnected Dᶜ) (hc : IsCompact C)
    {x : X} (hx : C ∈ 𝓝 x) : (connectedComponentIn C x ∩ D).Nonempty := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  let z : C := ⟨x,mem_of_mem_nhds hx⟩
  by_contra hn
  have hsub := hd (connectedComponentIn C x) (fun y hy h ↦ hn ⟨y,hy,h⟩)
    isPreconnected_connectedComponentIn
  have hz : (connectedComponent z) ⊆ Subtype.val ⁻¹' interior C := by
    intro y hy
    have h : y.val ∈ connectedComponentIn C x := by
      rw [connectedComponentIn_eq_image z.property]
      exact mem_image_of_mem _ hy
    change y.val ∈ interior C
    rw [hsub h (mem_connectedComponentIn z.property)]
    exact mem_interior_iff_mem_nhds.mpr hx
  rw [connectedComponent_eq_iInter_isClopen] at hz
  let B := (Subtype.val : C → X) ⁻¹' (interior C)ᶜ
  have hb : IsCompact B := (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal).isCompact
  let I := {s : Set C // IsClopen s ∧ z ∈ s}
  obtain ⟨F,hF⟩ := hb.elim_finite_subfamily_closed (fun i : I ↦ i.val)
    (fun i ↦ i.property.1.1) (disjoint_left.mpr fun _ h h' ↦ h (hz h'))
  let V := ⋂ i ∈ F, (i : I).val
  have hv : IsClopen V := isClopen_biInter_finset fun i _ ↦ i.property.1
  have hV : z ∈ V := mem_iInter₂.mpr fun i _ ↦ i.property.2
  obtain ⟨W,hw,he⟩ := isOpen_induced_iff.mp hv.isOpen
  have heq : Subtype.val '' V = W ∩ interior C := by
    refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦ ⟨?_,?_⟩) ?_
    · exact show y ∈ Subtype.val ⁻¹' W from he.symm ▸ hy
    · exact Classical.byContradiction fun h ↦ disjoint_left.mp hF (show y ∈ B from h) hy
    · exact fun y hy ↦ ⟨⟨y,interior_subset hy.2⟩, he ▸ hy.1,rfl⟩
  have cl : IsClopen (Subtype.val '' V) :=
    ⟨hc.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hv.1,
     heq.symm ▸ hw.inter isOpen_interior⟩
  have he' := cl.eq_univ ⟨_,mem_image_of_mem _ hV⟩
  have hu : C = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨w,_,rfl⟩ := show y ∈ Subtype.val '' V by rw [he']; trivial
    exact w.property
  rw [hu,connectedComponentIn_univ,PreconnectedSpace.connectedComponent_eq_univ] at hsub
  exact not_subsingleton X (subsingleton_univ_iff.mp hsub)

private theorem cuts [RegularSpace X] {D : Set X} (hc : D.Countable) :
    ∃ V : ℕ → Set X, (∀ n, IsClosed (V n)) ∧
      ∀ x y z : X, y ∈ D → z ∈ D → y ≠ z →
      ∃ n, x ∈ interior (V n) ∧ (y ∉ V n ∨ z ∉ V n) := by
  classical
  have : Countable D := hc.to_subtype
  let I := {p : D × D // p.1 ≠ p.2}
  have h (p : I) := exists_nhds_disjoint_closure
    (show p.val.1.val ≠ p.val.2.val from fun he ↦ p.property (Subtype.ext he))
  choose U hu W hw hd using h
  let f : Option (I × Bool) → Set X
    | none => univ
    | some (p,true) => (interior (closure (U p)))ᶜ
    | some (p,false) => (interior (closure (W p)))ᶜ
  obtain ⟨g,hg⟩ := exists_surjective_nat (Option (I × Bool))
  refine ⟨f ∘ g, ?_, ?_⟩
  · intro n
    simp only [Function.comp_apply]
    cases g n with
    | none => exact isClosed_univ
    | some p =>
      rcases p with ⟨p,_|_⟩ <;> exact isOpen_interior.isClosed_compl
  intro x y z hy hz hne
  let p : I := ⟨(⟨y,hy⟩,⟨z,hz⟩), fun he ↦ hne (congrArg Subtype.val he)⟩
  by_cases hx : x ∈ closure (U p)
  · obtain ⟨n,hn⟩ := hg (some (p,false))
    refine ⟨n,?_⟩
    rw [Function.comp_apply,hn]
    exact ⟨interior_maximal (compl_subset_compl.mpr interior_subset) isClosed_closure.isOpen_compl
      (show x ∉ closure (W p) from disjoint_left.mp (hd p) hx),
      Or.inr fun h' ↦ h' (mem_interior_iff_mem_nhds.mpr
        (Filter.mem_of_superset (hw p) subset_closure))⟩
  obtain ⟨n,hn⟩ := hg (some (p,true))
  refine ⟨n,?_⟩
  rw [Function.comp_apply,hn]
  exact ⟨interior_maximal (compl_subset_compl.mpr interior_subset) isClosed_closure.isOpen_compl hx,
    Or.inl fun h' ↦ h' (mem_interior_iff_mem_nhds.mpr
      (Filter.mem_of_superset (hu p) subset_closure))⟩

variable [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] [PreconnectedSpace X]
  [HasCountableDispersionSet X]

/-- Components of a countable family of compact neighbourhoods furnish a network. -/
theorem network [Nontrivial X] : CountableNetwork X := by
  classical
  obtain ⟨D,hc,hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : Countable D := hc.to_subtype
  obtain ⟨V,hv,hsep⟩ := cuts hc
  let K := CompactExhaustion.choice X
  let L := fun (n : ℕ) (F : Finset ℕ) ↦ K n ∩ ⋂ i ∈ F, V i
  let N := fun p : ℕ × Finset ℕ × D ↦ connectedComponentIn (L p.1 p.2.1) p.2.2.val
  refine ⟨⟨range N, countable_range _, fun x U ho hx ↦ ?_⟩⟩
  obtain ⟨n,hn⟩ := K.exists_mem_nhds x
  let F := fun m ↦ (Finset.range m).filter fun i ↦ x ∈ interior (V i)
  let C := fun m ↦ connectedComponentIn (L n (F m)) x
  have hm (m) : L n (F m) ∈ 𝓝 x := by
    refine Filter.inter_mem hn ((Filter.biInter_mem (F m).finite_toSet).mpr ?_)
    exact fun i hi ↦ mem_interior_iff_mem_nhds.mp (Finset.mem_filter.mp hi).2
  have hcL (m) : IsCompact (L n (F m)) :=
    (K.isCompact n).inter_right (isClosed_biInter fun i _ ↦ hv i)
  have hC (m) : IsClosed (C m) := by
    rw [show C m = _ from connectedComponentIn_eq_image (mem_of_mem_nhds (hm m))]
    exact (hcL m).isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_connectedComponent
  have hck (m) : IsCompact (C m) :=
    (hcL m).of_isClosed_subset (hC m) (connectedComponentIn_subset _ _)
  have ha : Antitone C := by
    intro i j hij
    refine connectedComponentIn_mono _ (inter_subset_inter_right _ ?_)
    exact fun y hy ↦ mem_iInter₂.mpr fun k hk ↦ mem_iInter₂.mp hy k
      (Finset.filter_subset_filter _ (Finset.range_mono hij) hk)
  have hs : ((⋂ m, C m) ∩ D).Subsingleton := by
    rintro y ⟨hy,hyD⟩ z ⟨hz,hzD⟩
    by_contra hne
    obtain ⟨i,hi,he⟩ := hsep x y z hyD hzD hne
    have aux : (⋂ m, C m) ⊆ V i := by
      intro t ht
      have ht' := connectedComponentIn_subset _ _ (mem_iInter.mp ht (i+1))
      exact mem_iInter₂.mp ht'.2 i (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr (Nat.lt_succ_self _), hi⟩)
    exact he.elim (fun h ↦ h (aux hy)) (fun h ↦ h (aux hz))
  have hp := CompactLimits.isPreconnected_iInter C ha hck hC
    (fun _ ↦ isPreconnected_connectedComponentIn)
  have hsub := small ((hck 0).of_isClosed_subset (isClosed_iInter hC) (iInter_subset C 0))
    hp hd hs
  have hmem (m) : x ∈ C m := mem_connectedComponentIn (mem_of_mem_nhds (hm m))
  have hU : (⋂ m, C m) ⊆ U := fun y hy ↦ hsub (mem_iInter.mpr hmem) hy ▸ hx
  obtain ⟨m,hmU⟩ := exists_subset_nhds_of_isCompact' ha.directed_ge hck hC
    (ho.mem_nhdsSet.mpr hU)
  obtain ⟨d,hD,hdD⟩ := hit hd (hcL m) (hm m)
  exact ⟨C m, ⟨(n,F m,⟨d,hdD⟩), (connectedComponentIn_eq hD).symm⟩, hmem m, hmU⟩

/-- In a connected locally compact σ-compact Hausdorff space a countable dispersion set
forces second countability. -/
theorem second : SecondCountableTopology X := by
  cases subsingleton_or_nontrivial X with
  | inl h => infer_instance
  | inr h =>
    have : CountableNetwork X := network
    let K := CompactExhaustion.choice X
    have (n : ℕ) : SecondCountableTopology (interior (K n)) := by
      have : CountableNetwork (K n) := CountableNetwork.of_isInducing IsInducing.subtypeVal
      have : CompactSpace (K n) := isCompact_iff_compactSpace.mp (K.isCompact n)
      have : SecondCountableTopology (K n) := Cardinals.Standard.secondCountable_of_compact
      exact (IsEmbedding.inclusion (interior_subset (s := K n))).secondCountableTopology
    refine secondCountableTopology_of_countable_cover (U := fun n ↦ interior (K n))
      (fun _ ↦ isOpen_interior) (iUnion_eq_univ_iff.mpr fun x ↦ ?_)
    exact (K.exists_mem_nhds x).imp fun _ ↦ mem_interior_iff_mem_nhds.mpr

end TopologyByExample.DispersionNetwork

namespace TopologyByExample.DispersionNetwork

private theorem componentMetric {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    [HasCountableDispersionSet Y] {K : Set Y} (hk : IsCompact K) {y : Y} (hy : K ∈ 𝓝 y) :
    MetrizableSpace (connectedComponentIn K y) := by
  let C := connectedComponentIn K y
  have hC : IsClosed C := by
    rw [show C = _ from connectedComponentIn_eq_image (mem_of_mem_nhds hy)]
    exact hk.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.mp
    (hk.of_isClosed_subset hC (connectedComponentIn_subset _ _))
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponentIn
  obtain ⟨D,hD,hd⟩ := HasCountableDispersionSet.exists_set (X := Y)
  have : HasCountableDispersionSet C := by
    refine ⟨⟨Subtype.val ⁻¹' D,hD.preimage Subtype.val_injective,?_⟩⟩
    exact isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn
      Subtype.val_injective (fun s hs ↦ hd s (hs.trans (image_preimage_subset Subtype.val Dᶜ)))
  have : SecondCountableTopology C := second
  exact inferInstanceAs (MetrizableSpace C)

/-- In a locally connected space, the components of compact neighbourhoods are
themselves compact neighbourhoods. -/
theorem localMetric {Y : Type*} [TopologicalSpace Y] [T2Space Y] [LocallyConnectedSpace Y]
    [WeaklyLocallyCompactSpace Y] [HasCountableDispersionSet Y] : LocallyMetrizableSpace Y := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨K,hk,hy⟩ := exists_compact_mem_nhds y
  exact ⟨_, connectedComponentIn_mem_nhds hy, componentMetric hk hy⟩

/-- With a countable dispersion set and no isolated points, local connectedness and
total path disconnectedness rule out compact neighbourhoods. -/
theorem nowhere {Y : Type*} [TopologicalSpace Y] [T2Space Y] [LocallyConnectedSpace Y]
    [HasCountableDispersionSet Y] [TotallyPathDisconnectedSpace Y] (hi : ¬ HasIsolatedPoint Y) :
    NowhereLocallyCompactSpace Y := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  have hy := mem_interior_iff_mem_nhds.mp hx
  let C := connectedComponentIn K x
  have hm : x ∈ interior C := mem_interior_iff_mem_nhds.mpr (connectedComponentIn_mem_nhds hy)
  have hC : IsClosed C := by
    rw [show C = _ from connectedComponentIn_eq_image (mem_of_mem_nhds hy)]
    exact hk.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.mp
    (hk.of_isClosed_subset hC (connectedComponentIn_subset _ _))
  have : MetrizableSpace C := componentMetric hk hy
  have : SecondCountableTopology C := inferInstance
  have : SecondCountableTopology (interior C) :=
    (IsEmbedding.inclusion (interior_subset (s := C))).secondCountableTopology
  have he : IsOpenEmbedding (Set.inclusion (interior_subset (s := C))) :=
    .inclusion _ (isOpen_interior.preimage continuous_subtypeVal)
  have : LocallyCompactSpace (interior C) := he.locallyCompactSpace
  have : IsCompletelyMetrizableSpace (interior C) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have : LocallyConnectedSpace (interior C) := isOpen_interior.locallyConnectedSpace
  have : TotallyPathDisconnectedSpace (interior C) :=
    TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
  have : DiscreteTopology (interior C) :=
    PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
  refine hi ⟨x, ?_⟩
  simpa using isOpen_interior.isOpenEmbedding_subtypeVal.isOpenMap
    _ (isOpen_discrete ({⟨x, hm⟩} : Set (interior C)))

end TopologyByExample.DispersionNetwork
