/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNetworkTests
public import TopologyByExample.Theorems.CoreCompactCharts
import Mathlib.Logic.Relation

/-!
# Countable components of open covers

Each member of a point-countable cover by separable open sets meets only countably
many others. The components of the intersection graph give a clopen partition.
Countable families of subsets supplied by individual cover members can be grouped
into locally finite layers by numbering them within each component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Relation

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- An open cover in which each member meets at most countably many members. -/
structure StarCountableCover (U : ι → Set X) : Prop where
  /-- The members are open. -/
  isOpen : ∀ i, IsOpen (U i)
  /-- The members cover the space. -/
  cover : ⋃ i, U i = univ
  /-- The intersection graph has countable neighbourhoods. -/
  star : ∀ i, {j | (U j ∩ U i).Nonempty}.Countable

/-- A point-countable open refinement of a cover by hereditarily separable neighbourhoods
gives a star-countable cover. Any hereditary property of the neighbourhoods is retained. -/
theorem MetaLindelofSpace.exists_starCountableCover [h : MetaLindelofSpace X]
    (P : Set X → Prop) (hl : ∀ x : X, ∃ s ∈ 𝓝 x, ∀ v ⊆ s, P v ∧ SeparableSpace v) :
    ∃ V : Set (Set X), StarCountableCover (fun i : V ↦ i.val) ∧ ∀ i : V, P i.val := by
  choose s hs hp using hl
  have hc : ⋃₀ range (fun x ↦ interior (s x)) = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hs x)⟩
  obtain ⟨V, hv, ht⟩ := h.refineCover _ (forall_mem_range.mpr fun _ ↦ isOpen_interior) hc
  have good (i : V 0) : P i.val ∧ SeparableSpace i.val := by
    obtain ⟨_, ⟨x, rfl⟩, hi⟩ := (hv 0).refines _ i.property
    exact hp x _ (hi.trans interior_subset)
  refine ⟨V 0, ⟨fun i ↦ (hv 0).isOpen _ i.property, sUnion_eq_iUnion.symm.trans
    (hv 0).cover, ?_⟩, fun i ↦ (good i).1⟩
  intro i
  have : SeparableSpace i.val := (good i).2
  obtain ⟨D, hd, hD⟩ := exists_countable_dense i.val
  refine ((hd.biUnion fun y _ ↦ ht y.val).preimage Subtype.val_injective).mono ?_
  rintro j ⟨y, hy, hyi⟩
  obtain ⟨z, hz, hzD⟩ := hD.inter_open_nonempty _
    (((hv 0).isOpen _ j.property).preimage continuous_subtypeVal) ⟨⟨y, hyi⟩, hy⟩
  exact mem_iUnion₂.mpr ⟨z, hzD, j.property, hz⟩

namespace StarCountableCover

variable {U : ι → Set X}

private def component (U : ι → Set X) (i : ι) : Set ι :=
  {j | ReflTransGen (fun a b ↦ (U b ∩ U a).Nonempty) i j}

private theorem component_countable (h : StarCountableCover U) (i : ι) :
    (component U i).Countable := by
  let step (s : Set ι) := ⋃ j ∈ s, {k | (U k ∩ U j).Nonempty}
  have hc (n : ℕ) : (step^[n] {i}).Countable := by
    induction n with
    | zero => exact countable_singleton i
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ih.biUnion fun j _ ↦ h.star j
  refine (countable_iUnion hc).mono fun j hj ↦ ?_
  apply mem_iUnion.mpr
  change ReflTransGen (fun a b ↦ (U b ∩ U a).Nonempty) i j at hj
  induction hj with
  | refl => exact ⟨0, rfl⟩
  | tail _ he ih =>
    obtain ⟨n, hn⟩ := ih
    exact ⟨n + 1, by rw [Function.iterate_succ_apply']; exact mem_iUnion₂.mpr ⟨_, hn, he⟩⟩

/-- A connected space has a countable subcover of any star-countable open cover. -/
theorem countable_subcover [PreconnectedSpace X] (h : StarCountableCover U) :
    ∃ S : Set ι, S.Countable ∧ ⋃ i ∈ S, U i = univ := by
  rcases isEmpty_or_nonempty X with he | hne
  · exact ⟨∅, countable_empty, eq_univ_of_forall isEmptyElim⟩
  let x := Classical.choice hne
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h.cover.ge (mem_univ x))
  let A := ⋃ j ∈ component U i, U j
  have ho : IsOpen A := isOpen_biUnion fun j _ ↦ h.isOpen j
  have hc : IsClosed A := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp (h.cover.ge (mem_univ y))
    refine ⟨U j, fun z hz hza ↦ hy ?_, h.isOpen j, hj⟩
    obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.mp hza
    exact mem_iUnion₂.mpr ⟨j, ReflTransGen.tail hk ⟨z, hz, hzk⟩, hj⟩
  exact ⟨_, h.component_countable i, (show IsClopen A from ⟨hc, ho⟩).eq_univ
    ⟨x, mem_iUnion₂.mpr ⟨i, ReflTransGen.refl, hi⟩⟩⟩

/-- Number the sets in each component independently. A neighbourhood from the cover
meets sets from only one component, so each layer is locally finite. -/
theorem locallyFinite_layers (h : StarCountableCover U) (B : ι → Set (Set X))
    (hc : ∀ i, (B i).Countable) (hs : ∀ i, ∀ b ∈ B i, b ⊆ U i) :
    ∃ L : ℕ → Set (Set X), (⋃ n, L n) = ⋃ i, B i ∧
      ∀ n, LocallyFinite (fun b : L n ↦ b.val) := by
  let block (i : ι) : {s : Set (Set X) // s.Countable} :=
    ⟨⋃ j ∈ component U i, B j, (h.component_countable i).biUnion fun j _ ↦ hc j⟩
  have same {i j} (hij : (U j ∩ U i).Nonempty) : block i = block j := by
    have he : component U i = component U j := by
      ext k
      exact ⟨fun hk ↦ ReflTransGen.head (inter_comm _ _ ▸ hij) hk,
        fun hk ↦ ReflTransGen.head hij hk⟩
    exact Subtype.ext (by simp only [block, he])
  choose F he hf using fun s : {s : Set (Set X) // s.Countable} ↦ finite_layers s.property
  let L (n : ℕ) := ⋃ i, B i ∩ F (block i) n
  refine ⟨L, Subset.antisymm ?_ ?_, fun n x ↦ ?_⟩
  · exact iUnion_subset fun _ ↦ iUnion_mono fun _ ↦ inter_subset_left
  · intro b hb
    obtain ⟨i, hi⟩ := mem_iUnion.mp hb
    have hm : b ∈ (block i).val := mem_iUnion₂.mpr ⟨i, ReflTransGen.refl, hi⟩
    rw [← he] at hm
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, hi, hn⟩⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (h.cover.ge (mem_univ x))
    refine ⟨U i, (h.isOpen i).mem_nhds hi,
      ((hf (block i) n).preimage Subtype.val_injective.injOn).subset ?_⟩
    rintro b ⟨y, hy, hyi⟩
    obtain ⟨j, hj, hb⟩ := mem_iUnion.mp b.property
    rw [same (show (U j ∩ U i).Nonempty from ⟨y, hs j _ hj hy, hyi⟩)]
    exact hb

end StarCountableCover

variable [MetaLindelofSpace X]

private theorem countablePieces [LocallyCountableSpace X] :
    ∃ V : Set (Set X), StarCountableCover (fun i : V ↦ i.val) ∧ ∀ i : V, i.val.Countable := by
  refine MetaLindelofSpace.exists_starCountableCover Set.Countable fun x ↦ ?_
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
  refine ⟨s, hs, fun v hv ↦ ?_⟩
  have : Countable v := hc.mono hv
  exact ⟨hc.mono hv, inferInstance⟩

/-- A connected locally countable meta-Lindelöf space is countable. -/
theorem countable_of_connected_locallyCountable_metaLindelof [PreconnectedSpace X]
    [LocallyCountableSpace X] : Countable X := by
  obtain ⟨V, h, hc⟩ := countablePieces (X := X)
  obtain ⟨S, hs, he⟩ := h.countable_subcover
  rw [← countable_univ_iff, ← he]
  exact hs.biUnion fun i _ ↦ hc i

/-- A locally countable meta-Lindelöf space has a σ-locally finite network of singletons. -/
theorem sigmaLocallyFiniteNetwork_of_locallyCountable_metaLindelof
    [LocallyCountableSpace X] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨V, h, hc⟩ := countablePieces (X := X)
  let B (i : V) := (fun x ↦ ({x} : Set X)) '' i.val
  obtain ⟨L, he, hf⟩ := h.locallyFinite_layers B (fun i ↦ (hc i).image _)
    (fun _ _ hb ↦ by obtain ⟨x, hx, rfl⟩ := hb; exact singleton_subset_iff.mpr hx)
  refine ⟨L, ?_, hf⟩
  rw [he]
  intro x U _ hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h.cover.ge (mem_univ x))
  exact ⟨{x}, mem_iUnion.mpr ⟨i, x, hi, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- In a core-compact locally pseudometrizable meta-Lindelöf space the second countable
charts have a star-countable refinement, yielding a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_coreCompact_locallyPseudoMetrizable_metaLindelof
    [CoreCompactSpace X] [LocallyPseudoMetrizableSpace X] : SigmaLocallyFiniteBase X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, SecondCountableTopology v ∧ SeparableSpace v := by
    obtain ⟨s, ho, hx, hm⟩ := exists_open_secondCountable_of_coreCompact_locallyPseudoMetrizable x
    refine ⟨s, ho.mem_nhds hx, fun v hv ↦ ?_⟩
    have := (IsEmbedding.inclusion hv).secondCountableTopology
    exact ⟨this, inferInstance⟩
  obtain ⟨V, h, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ SecondCountableTopology v) hl
  let B (i : V) := Set.image ((↑) : i.val → X) '' countableBasis i.val
  obtain ⟨L, he, hf⟩ := h.locallyFinite_layers B (fun i ↦ (countable_countableBasis i.val).image _)
    (by rintro i _ ⟨s, _, rfl⟩ _ ⟨x, _, rfl⟩; exact x.property)
  refine ⟨L, ?_, hf⟩
  rw [he]
  exact isTopologicalBasis_of_cover h.isOpen h.cover fun i ↦ isBasis_countableBasis i.val

/-- Connectedness turns the local countable networks into a global countable network. -/
theorem countableNetwork_of_connected_coreCompact_metaLindelof_network
    [PreconnectedSpace X] [CoreCompactSpace X] [SigmaLocallyFiniteNetwork X] :
    CountableNetwork X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, CountableNetwork v ∧ SeparableSpace v := by
    obtain ⟨s, hs, hc⟩ := exists_countableNetwork_nhds_of_coreCompact_network x
    refine ⟨s, hs, fun v hv ↦ ?_⟩
    have hn := CountableNetwork.of_isInducing (IsEmbedding.inclusion hv).isInducing
    have := CountableNetwork.hereditarilySeparable (X := v)
    exact ⟨hn, CompactHausdorff.hereditarilySeparable_separable⟩
  obtain ⟨V, h, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ CountableNetwork v) hl
  obtain ⟨S, hs, he⟩ := h.countable_subcover
  have : LindelofSpace X := by
    rw [← isLindelof_univ_iff, ← he]
    refine hs.isLindelof_biUnion fun i _ ↦ isLindelof_iff_lindelofSpace.mpr ?_
    have := CountableNetwork.hereditarilyLindelof (X := i.val)
    infer_instance
  exact SigmaLocallyFiniteNetwork.countable_of_lindelof

end TopologyByExample
