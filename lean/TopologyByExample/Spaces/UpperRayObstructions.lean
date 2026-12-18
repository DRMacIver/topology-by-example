/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Analysis.Real.Cardinality

/-!
# Two obstructions from the specialisation order

A second countable space injecting continuously into a T₀ P-space
is countable. On a dense chain the Alexandrov topology is strictly finer
than the Scott topology as soon as the chain has two distinct points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A continuous map from a first countable space into a P-space is continuous
even for the Alexandrov refinement of the target. Each principal upper set
in the specialisation preorder has open preimage. -/
theorem isOpen_preimage_nhdsKer_of_pSpace {X Y : Type*}
    [TopologicalSpace X] [FirstCountableTopology X] [TopologicalSpace Y]
    [PSpace Y] {f : X → Y} (hf : Continuous f) (y : Y) :
    IsOpen (f ⁻¹' nhdsKer {y}) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hxy := mem_nhdsKer_singleton.mp (show f x ∈ nhdsKer {y} from hx)
  obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
  by_contra h
  have bad (n : ℕ) : ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ ¬ B n ⊆ f ⁻¹' U := by
    by_contra! hn
    apply h
    refine Filter.mem_of_superset (hb.mem n) fun z hz ↦ ?_
    exact mem_nhdsKer_singleton.mpr
      (specializes_iff_forall_open.mpr fun U ho hy ↦ hn U ho hy hz)
  choose U ho hy hbad using bad
  have hh : f x ∈ ⋂ n, U n :=
    specializes_iff_forall_open.mp hxy _ (PSpace.isOpen_iInter U ho) (mem_iInter.mpr hy)
  obtain ⟨n, hn⟩ := hb.mem_iff.mp
    (((PSpace.isOpen_iInter U ho).preimage hf).mem_nhds hh)
  exact hbad n (hn.trans (preimage_mono (iInter_subset U n)))

/-- Index a point by a basic neighbourhood mapping into the neighbourhood kernel
of its image. Antisymmetry of specialisation makes this indexing injective. -/
theorem countable_of_injective_into_pSpace_t0 {X Y : Type*}
    [TopologicalSpace X] [SecondCountableTopology X] [TopologicalSpace Y]
    [PSpace Y] [T0Space Y] {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) : Countable X := by
  have hB := isBasis_countableBasis X
  have hb (x : X) : ∃ b ∈ countableBasis X, x ∈ b ∧ b ⊆ f ⁻¹' nhdsKer {f x} :=
    hB.exists_subset_of_mem_open (subset_nhdsKer (mem_singleton _))
      (isOpen_preimage_nhdsKer_of_pSpace hf (f x))
  choose b hmem hx hs using hb
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  refine Function.Injective.countable (f := fun x ↦ (⟨b x, hmem x⟩ : countableBasis X)) ?_
  intro x y h
  have he : b x = b y := congrArg Subtype.val h
  have hxy : f x ⤳ f y := mem_nhdsKer_singleton.mp (hs y (he ▸ hx x))
  have hyx : f y ⤳ f x := mem_nhdsKer_singleton.mp (hs x (he.symm ▸ hx y))
  exact hi (hxy.antisymm hyx).eq

/-- In a T₀ P-space each injectively path connected open set
has at most one point. -/
theorem discrete_of_pSpace_t0_locallyInjectivelyPathConnected {X : Type*}
    [TopologicalSpace X] [PSpace X] [T0Space X]
    [h : LocallyInjectivelyPathConnectedSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨U, hU, hx, -, ha⟩ := h.exists_open x univ isOpen_univ trivial
  have hs : U ⊆ {x} := by
    intro y hy
    by_contra hne
    obtain ⟨p, hp⟩ := ha.exists_injective_path (⟨y, hy⟩ : U) ⟨x, hx⟩
      (fun e ↦ hne (congrArg Subtype.val e))
    have : Countable unitInterval := countable_of_injective_into_pSpace_t0
      (continuous_subtypeVal.comp p.continuous) (Subtype.val_injective.comp hp)
    have hc := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [Cardinal.mk_unitInterval] at hc
    exact Cardinal.aleph0_lt_continuum.not_ge hc
  rwa [← hs.antisymm (singleton_subset_iff.mpr hx)]

/-- In a nontrivial dense chain a principal final segment is open in the upper set
topology but inaccessible by directed suprema only when its endpoint is least. -/
theorem not_scott_withUpperSet_of_dense {X : Type*}
    [LinearOrder X] [Nontrivial X] [DenselyOrdered X] :
    ¬ ScottTopologySpace (WithUpperSet X) := by
  intro h
  let : LinearOrder (WithUpperSet X) := inferInstanceAs (LinearOrder X)
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  let x : WithUpperSet X := WithUpperSet.toUpperSet b
  have hle {u v : WithUpperSet X} : SpecLE u v ↔ u ≤ v :=
    specLE_iff_specializes.trans Topology.IsUpperSet.specializes_iff_le
  have ho : IsOpen (Ici x) := Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)
  have hdir : DirectedOn SpecLE (Iio x) := fun u hu v hv ↦
    ⟨max u v, max_lt hu hv, hle.2 (le_max_left _ _), hle.2 (le_max_right _ _)⟩
  have hlub : IsSpecLUB (Iio x) x := by
    refine ⟨fun _ hd ↦ hle.2 (le_of_lt hd), fun u hu ↦ hle.2 (le_of_not_gt fun hu' ↦ ?_)⟩
    obtain ⟨m, hum, hmb⟩ := exists_between (show WithUpperSet.ofUpperSet u < b from hu')
    exact hum.not_ge (hle.1 (hu (WithUpperSet.toUpperSet m) hmb))
  obtain ⟨d, hd, hdx⟩ := ((h.isOpen_iff_isScottOpenSpec _).1 ho).2 (Iio x)
    ⟨WithUpperSet.toUpperSet a, hab⟩ hdir x hlub (mem_Ici.2 le_rfl)
  exact not_lt_of_ge hdx hd

/-- The closed-ray topology on the open long ray is not Scott. -/
theorem not_scott_openLongRayUpper : ¬ ScottTopologySpace (WithUpperSet OpenLongRay) :=
  not_scott_withUpperSet_of_dense

end TopologyByExample
