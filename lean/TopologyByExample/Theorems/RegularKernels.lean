/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Regular open neighbourhoods in ccc P-spaces

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- Every point of a ccc P-space has an open neighbourhood contained in every
regular open neighbourhood of that point. -/
theorem regular_kernel_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      ∀ U : Set X, IsOpen U → x ∈ U → W ⊆ interior (closure U) := by
  let S := {V : Set X | IsOpen V ∧ x ∉ closure V}
  obtain ⟨C, hC, hc, hd⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily_b9
    hccc (𝒰 := S) (fun _ h ↦ h.1)
  have : Countable C := hc.to_subtype
  let W := ⋂ V : C, (closure V.val)ᶜ
  have ho : IsOpen W := PSpace.isOpen_iInter _ (fun _ ↦ isClosed_closure.isOpen_compl)
  have dis : Disjoint W (closure (⋃₀ C)) := by
    apply disjoint_left.mpr
    intro y hy hy'
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy' W ho hy
    obtain ⟨V, hv, h⟩ := mem_sUnion.mp hz'
    exact (mem_iInter.mp hz ⟨V, hv⟩) (subset_closure h)
  refine ⟨W, ho, mem_iInter.mpr (fun V ↦ (hC V.property).2), fun U hu hx ↦ ?_⟩
  apply interior_maximal _ ho
  have hV : (closure U)ᶜ ∈ S := by
    refine ⟨isClosed_closure.isOpen_compl, ?_⟩
    rw [closure_compl]
    exact not_not.mpr (interior_maximal subset_closure hu hx)
  intro y hy
  by_contra h
  exact disjoint_left.mp dis hy (hd (mem_sUnion.mpr ⟨_, hV, h⟩))

/-- Semiregularity turns the regular neighbourhood kernel into a least neighbourhood. -/
theorem alexandrov_of_semiregular_ccc_pSpace [SemiregularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : AlexandrovDiscrete X := by
  refine ⟨fun S hs ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨W, ho, hw, hk⟩ := regular_kernel_of_ccc hccc x
  refine ⟨W, ?_, ho, hw⟩
  intro y hy
  refine mem_sInter.mpr fun V hv ↦ ?_
  obtain ⟨U, hU, hxU, hUV⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (mem_sInter.mp hx V hv) (hs _ hv)
  have hr : IsRegularOpen U := hU
  exact hUV (show y ∈ U from isRegularOpen_iff.mp hr ▸ hk _ hr.isOpen hxU hy)

/-- In an R₁ space disjoint neighbourhoods separate all distinguishable pairs. -/
theorem alexandrov_of_r1_ccc_pSpace [R1Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : AlexandrovDiscrete X := by
  refine ⟨fun S hs ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨W, ho, hw, hk⟩ := regular_kernel_of_ccc hccc x
  refine ⟨W, ?_, ho, hw⟩
  intro y hy
  refine mem_sInter.mpr fun V hv ↦ ?_
  by_contra h
  have hn : ¬ Inseparable x y := fun hxy ↦
    h ((inseparable_iff_forall_isOpen.mp hxy V (hs _ hv)).mp (mem_sInter.mp hx V hv))
  obtain ⟨A, B, hA, hB, hxA, hyB, hd⟩ := r1_separation hn
  obtain ⟨z, hzB, hzA⟩ := mem_closure_iff.mp (interior_subset (hk _ hA hxA hy)) B hB hyB
  exact disjoint_left.mp hd hzA hzB

/-- A regular open separator for every ordered pair makes the kernel a singleton. -/
theorem discrete_of_semiHausdorff_ccc_pSpace [SemiHausdorffSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨W, ho, hw, hk⟩ := regular_kernel_of_ccc hccc x
  have he : W = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hw)
    suffices x = y from this.symm
    by_contra hn
    obtain ⟨U, hu, hx, hny⟩ := SemiHausdorffSpace.out hn
    exact hny (isRegularOpen_iff.mp hu ▸ hk _ hu.isOpen hx hy)
  exact he ▸ ho

omit [PSpace X] in
/-- Taking saturations turns an arbitrary network into a base in an Alexandrov space. -/
theorem secondCountable_of_alexandrov_countableNetwork
    [AlexandrovDiscrete X] [CountableNetwork X] : SecondCountableTopology X := by
  obtain ⟨N, hn, hN⟩ := CountableNetwork.out (X := X)
  refine IsTopologicalBasis.secondCountableTopology ?_ (hn.image nhdsKer)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨U, _, rfl⟩
    exact isOpen_nhdsKer
  intro x U hx ho
  obtain ⟨V, hv, h, hs⟩ := hN x U ho hx
  exact ⟨_, mem_image_of_mem _ hv, subset_nhdsKer h, nhdsKer_minimal hs ho⟩

omit [PSpace X] in
/-- In an Alexandrov R₀ space the least neighbourhoods are either disjoint or equal.
The countable chain condition makes them a countable network. -/
theorem countableNetwork_of_r0_alexandrov_ccc [R0Space X] [AlexandrovDiscrete X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CountableNetwork X := by
  let B := fun x : X ↦ nhdsKer {x}
  have he {x z : X} (hz : z ∈ B x) : B z = B x := by
    have h := mem_nhdsKer_singleton.mp hz
    exact Subset.antisymm (specializes_iff_nhdsKer_subset.mp h)
      (specializes_iff_nhdsKer_subset.mp h.symm)
  refine ⟨range B, hccc _ ?_ ?_, fun x U ho hx ↦
    ⟨_, mem_range_self x, subset_nhdsKer rfl, nhdsKer_minimal (singleton_subset_iff.mpr hx) ho⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_nhdsKer, x, subset_nhdsKer rfl⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact disjoint_left.mpr fun z hz hz' ↦ h ((he hz).symm.trans (he hz'))

/-- The zero-dimensional pieces are R₁ P-spaces with countable spread, so they
carry countable networks of least neighbourhoods. Together these form a network. -/
theorem countableNetwork_of_pSpace_countableSpread_countableDimensional
    [CountableSpread X] [CountableDimensionalSpace X] : CountableNetwork X := by
  obtain ⟨Z, hcov, hz⟩ := CountableDimensionalSpace.out (X := X)
  have piece (i : ℕ) : CountableNetwork (Z i) := by
    have : ZeroDimensionalSpace (Z i) := hz i
    have : CountableSpread (Z i) := countableSpread_of_embedding IsEmbedding.subtypeVal
    have : AlexandrovDiscrete (Z i) := alexandrov_of_r1_ccc_pSpace ccc_of_countableSpread
    exact countableNetwork_of_r0_alexandrov_ccc ccc_of_countableSpread
  choose N hc hN using fun i ↦ (piece i).out
  refine ⟨⋃ i, Set.image (Subtype.val : Z i → X) '' N i,
    countable_iUnion fun i ↦ (hc i).image _, ?_⟩
  intro x U ho hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, Z i from hcov.symm ▸ mem_univ _)
  obtain ⟨V, hv, h, hs⟩ := hN i ⟨x, hi⟩ _ (ho.preimage continuous_subtypeVal) hx
  exact ⟨_, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hv⟩, ⟨⟨x, hi⟩, h, rfl⟩,
    image_subset_iff.mpr hs⟩

/-- In a regular P-space a countable family of closed neighbourhoods covering a dense
set already covers the entire space. -/
theorem lindelof_of_regular_weaklyLindelof_pSpace [RegularSpace X] [WeaklyLindelofSpace X] :
    LindelofSpace X := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U ho hc
  choose i hi using fun x : X ↦ mem_iUnion.mp (hc (mem_univ x))
  choose F hF hclosed hs using fun x ↦
    exists_mem_nhds_isClosed_subset ((ho (i x)).mem_nhds (hi x))
  obtain ⟨S, hS, hd⟩ := WeaklyLindelofSpace.elim (fun x ↦ interior (F x))
    (fun _ ↦ isOpen_interior) (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hF x)⟩)
  have : Countable S := hS.to_subtype
  have hw : IsOpen (⋂ x : S, (F x.val)ᶜ) :=
    PSpace.isOpen_iInter _ fun x ↦ (hclosed x.val).isOpen_compl
  refine ⟨i '' S, hS.image i, fun y _ ↦ ?_⟩
  by_contra hy
  have hw' : y ∈ ⋂ x : S, (F x.val)ᶜ := mem_iInter.mpr fun x h ↦
    hy (mem_iUnion₂.mpr ⟨_, mem_image_of_mem i x.property, hs _ h⟩)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hd y) _ hw hw'
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp hz'
  exact (mem_iInter.mp hz ⟨x, hx⟩) (interior_subset h)

end TopologyByExample
