/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Basic

/-!
# Cocountable coarsening at a set of marks

An open set meeting the marks must be cocountable. Off their closure the
neighbourhoods are unchanged. In an uncountable space with Gδ points one
recovers that closure as exactly the set of points which cease to be Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample

universe u

/-- The cocountable coarsening of a space at a set of marked points. -/
structure MarkedCoarsening {X : Type u} (A : Set X) where
  /-- The point in the original space. -/
  val : X

namespace MarkedCoarsening

variable {X Y : Type*} {A : Set X} {B : Set Y}

/-- The coarsening keeps the underlying set. -/
def of (A : Set X) : X ≃ MarkedCoarsening A :=
  ⟨mk, val, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance [h : Nonempty X] : Nonempty (MarkedCoarsening A) := h.map mk

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (MarkedCoarsening A) where
  IsOpen s := IsOpen (mk ⁻¹' s) ∧ ∀ a ∈ A, mk a ∈ s → (mk ⁻¹' s)ᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun a ha h ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hs.2 a ha h.1).union (ht.2 a ha h.2)
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro a ha h
      obtain ⟨s, hs, hm⟩ := mem_sUnion.mp h
      exact ((hS s hs).2 a ha hm).mono (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hs)))

/-- The identity from the original space is continuous. -/
theorem continuous_of : Continuous (of A) := continuous_def.mpr fun _ h ↦ h.1

/-- Compactness is preserved. -/
theorem compact [CompactSpace X] : CompactSpace (MarkedCoarsening A) :=
  (of A).surjective.compactSpace continuous_of

/-- Every countable closed subset stays closed. -/
theorem isClosed_val_preimage {D : Set X} (hc : D.Countable) (hd : IsClosed D) :
    IsClosed (val ⁻¹' D : Set (MarkedCoarsening A)) := by
  apply isOpen_compl_iff.mp
  refine ⟨hd.isOpen_compl, fun _ _ _ ↦ ?_⟩
  change (Dᶜ)ᶜ.Countable
  rwa [compl_compl]

instance [T1Space X] : T1Space (MarkedCoarsening A) where
  t1 x := by
    convert isClosed_val_preimage (A := A) (countable_singleton x.val) isClosed_singleton using 1
    ext y
    exact ⟨fun h ↦ congrArg val h, fun h ↦ congrArg mk h⟩

/-- The original neighbourhoods survive off the closure of the marks. -/
theorem nhds_eq {x : MarkedCoarsening A} (hx : x.val ∉ closure A) :
    𝓝 x = map (of A) (𝓝 x.val) := by
  refine le_antisymm (fun s hs ↦ ?_) (continuous_of.tendsto x.val)
  obtain ⟨U, hU, ho, hu⟩ := mem_nhds_iff.mp (show of A ⁻¹' s ∈ 𝓝 x.val from hs)
  have hopen : IsOpen (val ⁻¹' (U \ closure A) : Set (MarkedCoarsening A)) :=
    ⟨ho.sdiff isClosed_closure, fun _ ha hm ↦ (hm.2 (subset_closure ha)).elim⟩
  exact mem_of_superset (hopen.mem_nhds ⟨hu, hx⟩) fun _ h ↦ hU h.1

/-- An open neighbourhood of any point in the closure of the marks is cocountable. -/
theorem countable_compl {a : X} (ha : a ∈ closure A) {U : Set (MarkedCoarsening A)}
    (ho : IsOpen U) (hu : mk a ∈ U) : (mk ⁻¹' U)ᶜ.Countable := by
  obtain ⟨x, hx, hxA⟩ := mem_closure_iff.mp ha _ ho.1 hu
  exact ho.2 x hxA hx

/-- The constraint on neighbourhoods persists under countable intersections. -/
theorem countable_compl_of_isGδ {a : X} (ha : a ∈ closure A) {U : Set (MarkedCoarsening A)}
    (hg : IsGδ U) (hu : mk a ∈ U) : (mk ⁻¹' U)ᶜ.Countable := by
  obtain ⟨V, ho, rfl⟩ := hg.eq_iInter_nat
  rw [preimage_iInter, compl_iInter]
  exact countable_iUnion fun i ↦ countable_compl ha (ho i) (mem_iInter.mp hu i)

/-- A Gδ singleton remains Gδ away from the closure of the marks. -/
theorem isGδ_singleton {x : X} (hg : IsGδ ({x} : Set X)) (hx : x ∉ closure A) :
    IsGδ ({mk x} : Set (MarkedCoarsening A)) := by
  obtain ⟨U, ho, hu⟩ := hg.eq_iInter_nat
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun i ↦ val ⁻¹' (U i \ closure A),
    fun i ↦ ⟨(ho i).sdiff isClosed_closure, fun _ ha hm ↦ (hm.2 (subset_closure ha)).elim⟩, ?_⟩
  apply Subset.antisymm
  · exact singleton_subset_iff.mpr (mem_iInter.mpr fun i ↦
      ⟨mem_iInter.mp (hu ▸ mem_singleton _) i, hx⟩)
  intro y hy
  have h : y.val ∈ ⋂ i, U i := mem_iInter.mpr fun i ↦ (mem_iInter.mp hy i).1
  rw [← hu] at h
  exact congrArg mk h

/-- In an uncountable space a point in the closure of the marks cannot be Gδ. -/
theorem not_isGδ_singleton [Uncountable X] {x : X} (hx : x ∈ closure A) :
    ¬ IsGδ ({mk x} : Set (MarkedCoarsening A)) := by
  intro hg
  have hc := countable_compl_of_isGδ hx hg (mem_singleton _)
  apply not_countable_univ (α := X)
  refine (hc.insert x).mono fun y _ ↦ ?_
  exact or_iff_not_imp_left.mpr fun h he ↦ h (congrArg val he)

/-- Among old Gδ points one recovers the closure of the marks. -/
theorem isGδ_singleton_iff [Uncountable X] {x : X} (hg : IsGδ ({x} : Set X)) :
    IsGδ ({mk x} : Set (MarkedCoarsening A)) ↔ x ∉ closure A :=
  ⟨fun h hx ↦ not_isGδ_singleton hx h, isGδ_singleton hg⟩

/-- A continuous injection into a marked space with old Gδ points must send
the closure of the marks into the closure of the target marks. -/
theorem mapsTo_of_injective [Uncountable X] (hg : ∀ y : Y, IsGδ ({y} : Set Y))
    {f : X → Y} (hf : Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)))
    (hi : Injective f) : MapsTo f (closure A) (closure B) := by
  intro x hx
  by_contra h
  apply not_isGδ_singleton hx
  convert (isGδ_singleton (hg (f x)) h).preimage hf using 1
  ext y
  exact ⟨fun he ↦ congrArg (fun z : MarkedCoarsening A ↦ (mk (f z.val) : MarkedCoarsening B)) he,
    fun he ↦ congrArg mk (hi (congrArg val he))⟩

/-- A continuous injection preserving the marks remains continuous after coarsening. -/
theorem continuous_of_injective {f : X → Y} (hf : Continuous f) (hi : Injective f)
    (hm : MapsTo f A (closure B)) :
    Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)) := by
  refine continuous_def.mpr fun U ho ↦ ⟨ho.1.preimage hf, fun _ ha hu ↦ ?_⟩
  exact (countable_compl (hm ha) ho hu).preimage hi

/-- The order of the topologies detects exactly the order of the closures. -/
theorem continuous_id_iff [Uncountable X] (hg : ∀ x : X, IsGδ ({x} : Set X)) {D : Set X} :
    Continuous (fun x : MarkedCoarsening A ↦ (mk x.val : MarkedCoarsening D)) ↔
      closure A ⊆ closure D :=
  ⟨fun h ↦ mapsTo_of_injective hg h injective_id,
    fun h ↦ continuous_of_injective continuous_id injective_id (subset_closure.trans h)⟩

section Connected

variable (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable)

include large in
/-- In the absence of nonempty countable opens, an open set meeting the marks
is connected. -/
theorem isConnected_of_mem {U : Set (MarkedCoarsening A)} (ho : IsOpen U)
    {a : X} (ha : a ∈ A) (hu : mk a ∈ U) : IsConnected U := by
  refine ⟨⟨_, hu⟩, fun V W hv hw hs hv' hw' ↦ ?_⟩
  by_contra hn
  rcases hs hu with h | h
  · obtain ⟨y, hy⟩ := hw'
    refine large _ (ho.1.inter hw.1) ⟨y.val, hy⟩ ((hv.2 a ha h).mono ?_)
    exact fun x hx hxv ↦ hn ⟨mk x, hx.1, hxv, hx.2⟩
  · obtain ⟨y, hy⟩ := hv'
    refine large _ (ho.1.inter hv.1) ⟨y.val, hy⟩ ((hw.2 a ha h).mono ?_)
    exact fun x hx hxw ↦ hn ⟨mk x, hx.1, hx.2, hxw⟩

include large in
/-- A single mark suffices for connectedness. -/
theorem connected (ha : A.Nonempty) : ConnectedSpace (MarkedCoarsening A) := by
  obtain ⟨a, ha⟩ := ha
  exact connectedSpace_iff_univ.mpr (isConnected_of_mem large isOpen_univ ha (mem_univ _))

include large in
/-- Local connectedness survives arbitrary markings. -/
theorem locallyConnected [LocallyConnectedSpace X] :
    LocallyConnectedSpace (MarkedCoarsening A) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
  by_cases h : ∃ a ∈ A, mk a ∈ V
  · obtain ⟨a, ha, hv⟩ := h
    exact ⟨V, hs, ho, hx, isConnected_of_mem large ho ha hv⟩
  obtain ⟨W, hw, hw', hx', hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X) x.val _ (ho.1.mem_nhds hx)
  refine ⟨val ⁻¹' W, fun _ hy ↦ hs (hw hy), ⟨hw', fun a ha hy ↦ (h ⟨a, ha, hw hy⟩).elim⟩,
    hx', ?_⟩
  convert hc.image (of A) continuous_of.continuousOn using 1
  ext y
  exact ⟨fun hy ↦ ⟨y.val, hy, rfl⟩, by rintro ⟨z, hz, rfl⟩; exact hz⟩

end Connected

end MarkedCoarsening

end TopologyByExample
