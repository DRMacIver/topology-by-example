/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.PolishSmallContinuum
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A local connectedness criterion using countable dense homogeneity

If each point lies on a nondegenerate continuum, one can close a countable
dense set under the choice of nearby points in small connected pieces.
A component of an open set with empty interior then contradicts countable
dense homogeneity, by choosing a second dense set with just one point on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
  [CountableDenseHomogeneousSpace X] [HomogeneousSpace X]

omit [CountableDenseHomogeneousSpace X] in
private theorem dense_with_companions (hn : ¬PunctiformSpace X) :
    ∃ E : Set X, E.Countable ∧ Dense E ∧ ∀ x ∈ E, ∀ U ∈ 𝓝 x,
      ∃ y ∈ E, y ≠ x ∧ y ∈ connectedComponentIn U x := by
  classical
  obtain ⟨K,hk,hc,hne⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨a,ha,b,hb,hab⟩ := not_subsingleton_iff.mp hne
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hB.to_subtype
  have step (x : X) (V : B) : ∃ y : X, x ∈ V.val → y ≠ x ∧ y ∈ connectedComponentIn V.val x := by
    by_cases hx : x ∈ V.val
    · obtain ⟨e,he⟩ := HomogeneousSpace.out a x
      obtain ⟨S,hsv,hxs,hs,hsn⟩ := exists_small_preconnected (hk.image e.continuous)
        (IsConnected.image ⟨⟨a,ha⟩,hc⟩ e e.continuous.continuousOn)
        (fun h ↦ hab (e.injective (h (mem_image_of_mem e ha) (mem_image_of_mem e hb))))
        (show x ∈ e '' K from ⟨a,ha,he⟩) ((hbase.isOpen V.property).mem_nhds hx)
      obtain ⟨y,hy,hne⟩ := (show ∃ y ∈ S, y ≠ x by
        by_contra! h
        exact hsn fun p hp q hq ↦ (h p hp).trans (h q hq).symm)
      exact ⟨y,fun _ ↦ ⟨hne,hs.subset_connectedComponentIn hxs hsv hy⟩⟩
    exact ⟨x,fun h ↦ (hx h).elim⟩
  choose f hf using step
  let A : ℕ → Set X := Nat.rec D (fun _ S ↦ ⋃ x ∈ S, range (f x))
  have count (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hd
    | succ n ih => exact ih.biUnion fun x _ ↦ countable_range (f x)
  refine ⟨⋃ n, A n,countable_iUnion count,hd'.mono (subset_iUnion A 0),?_⟩
  intro x hx U hu
  obtain ⟨n,hx⟩ := mem_iUnion.mp hx
  obtain ⟨V,hV,hxV,hvu⟩ := hbase.mem_nhds_iff.mp hu
  let i : B := ⟨V,hV⟩
  obtain ⟨hne,hmem⟩ := hf x i hxV
  exact ⟨f x i, mem_iUnion.mpr ⟨n+1,mem_iUnion₂.mpr ⟨x,hx,mem_range_self i⟩⟩,
    hne,connectedComponentIn_mono x hvu hmem⟩

/-- Every component of every open set has nonempty interior under the hypotheses. -/
theorem component_interior_of_homogeneous_cdh (hn : ¬PunctiformSpace X) {V : Set X}
    (hv : IsOpen V) {x : X} (hx : x ∈ V) :
    (interior (connectedComponentIn V x)).Nonempty := by
  obtain ⟨E,he,hd,hw⟩ := dense_with_companions hn
  by_contra h
  have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp h)
  obtain ⟨D,hs,hD,hdD⟩ := hc.exists_countable_dense_subset
  obtain ⟨f,hf⟩ := CountableDenseHomogeneousSpace.out E (insert x D) he hd (hD.insert x)
    (hdD.mono (subset_insert _ _))
  obtain ⟨a,ha,rfl⟩ := (show x ∈ f '' E by rw [hf]; exact mem_insert _ _)
  obtain ⟨b,hb,hne,hb'⟩ := hw a ha _ ((hv.preimage f.continuous).mem_nhds hx)
  have hm : f b ∈ connectedComponentIn V (f a) := by
    have hh := f.continuous.continuousOn.image_connectedComponentIn_subset
      (show a ∈ f ⁻¹' V from hx) (mem_image_of_mem f hb')
    rwa [image_preimage_eq _ f.surjective] at hh
  have hbD : f b ∈ insert (f a) D := hf ▸ mem_image_of_mem f hb
  exact hs (hbD.resolve_left fun h ↦ hne (f.injective h)) hm

/-- Homogeneous countable dense homogeneous second-countable regular Hausdorff Baire spaces
are locally connected as soon as they contain a nondegenerate continuum. -/
theorem homogeneous_cdh_not_punctiform_locallyConnected [RegularSpace X] [BaireSpace X]
    (hn : ¬PunctiformSpace X) : LocallyConnectedSpace X := by
  obtain ⟨D,hd,ht⟩ := exists_countable_dense X
  obtain ⟨B,hB,_,hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hB.to_subtype
  let F (i : B × D) := closure (connectedComponentIn i.1.val i.2.val)
  have hdense : Dense (⋂ i, (frontier (F i))ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl) fun i ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact interior_frontier isClosed_closure
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  have : Nonempty X := ⟨y⟩
  obtain ⟨x,hx⟩ := hdense.nonempty
  obtain ⟨f,hf⟩ := HomogeneousSpace.out x y
  obtain ⟨V,hv,hxv,hsub⟩ := hbase.exists_closure_subset
    (show f ⁻¹' U ∈ 𝓝 x from f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hU))
  obtain ⟨d,hdd,hds⟩ := ht.exists_mem_open isOpen_interior
    (component_interior_of_homogeneous_cdh hn (hbase.isOpen hv) hxv)
  let i : B × D := (⟨V,hv⟩,⟨d,hdd⟩)
  have hxi : x ∈ F i := by
    apply subset_closure
    change x ∈ connectedComponentIn V d
    rw [← connectedComponentIn_eq (interior_subset hds)]
    exact mem_connectedComponentIn hxv
  have hmem : x ∈ interior (F i) := by
    by_contra h
    exact mem_iInter.mp hx i ⟨subset_closure hxi,h⟩
  refine ⟨f '' F i,?_,isPreconnected_connectedComponentIn.closure.image f
    f.continuous.continuousOn,image_subset_iff.mpr ?_⟩
  · rw [← hf]
    exact f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hmem)
  exact (closure_mono (connectedComponentIn_subset V d)).trans hsub

end TopologyByExample.PolishSpaces

namespace TopologyByExample.PolishSpaces

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- A totally path disconnected Polish CDH space is punctiform. -/
theorem punctiform_of_polish_cdh_tpd [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [CountableDenseHomogeneousSpace X]
    [TotallyPathDisconnectedSpace X] : PunctiformSpace X := by
  let _ := upgradeIsCompletelyMetrizable X
  refine ⟨fun K hk hc x hx y hy ↦ ?_⟩
  obtain ⟨ho, hhom, hcdh⟩ := (CdhOrbits.decomposition X).2 x
  have hsub := hc.subset_isClopen ho ⟨x, hx, mem_orbit_self x⟩
  have hp : PunctiformSpace (orbit x) := by
    by_contra hn
    have : IsCompletelyMetrizableSpace (orbit x) := ho.isClosed.isCompletelyMetrizableSpace
    have : TotallyPathDisconnectedSpace (orbit x) :=
      TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := homogeneous_cdh_not_punctiform_locallyConnected hn
    have : DiscreteTopology (orbit x) :=
      locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete
    exact hn totallyDisconnected_punctiform
  let T := (Subtype.val : orbit x → X) ⁻¹' K
  have he : Subtype.val '' T = K := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have htk : IsCompact T := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  have htc : IsPreconnected T := IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  exact congrArg Subtype.val (hp.out T htk htc (x := ⟨x, hsub hx⟩) hx (y := ⟨y, hsub hy⟩) hy)

end TopologyByExample.PolishSpaces
