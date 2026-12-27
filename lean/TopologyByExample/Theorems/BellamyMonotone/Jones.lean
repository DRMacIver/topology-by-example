/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sets.VietorisTopology
public import TopologyByExample.Theorems.SparseTwin017

/-!
# Jones's set function and open maps with connected fibers

For an open monotone map onto a locally connected space, assume every continuum
neighborhood contains the entire fiber through its center. Jones's set function then
acts on closed sets by taking their saturation, and is Vietoris continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Jones

variable {X B : Type*} [TopologicalSpace X] [TopologicalSpace B]

/-- Jones's set function. A point belongs to `T A` if every continuum neighborhood
of it meets `A`. -/
def T (A : Set X) : Set X :=
  {x | ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty}

/-- Jones's set function is extensive. -/
theorem subset_T (A : Set X) : A ⊆ T A :=
  fun x hx _ _ _ hi ↦ ⟨x, interior_subset hi, hx⟩

/-- Every value is closed, even on an arbitrary subset. -/
theorem isClosed_T (A : Set X) : IsClosed (T A) := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  intro x hx
  change ¬ ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty at hx
  push Not at hx
  obtain ⟨K, hc, hk, hi, hd⟩ := hx
  exact mem_of_superset (isOpen_interior.mem_nhds hi) fun _ hu h ↦
    (h K hc hk hu).ne_empty hd

/-- Jones's set function on the Vietoris hyperspace of a compact space. -/
def hyperspace [CompactSpace X] (A : NonemptyCompacts X) : NonemptyCompacts X :=
  ⟨⟨T (A : Set X), (isClosed_T _).isCompact⟩, A.nonempty.mono (subset_T _)⟩

/-- A necessary openness test on singletons for Vietoris continuity. -/
theorem isOpen_hit_singleton [CompactSpace X] (h : Continuous (hyperspace (X := X)))
    {U : Set X} (hu : IsOpen U) : IsOpen {x : X | (T {x} ∩ U).Nonempty} :=
  (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hu).preimage
    (h.comp NonemptyCompacts.continuous_singleton)

/-- Each subcontinuum contains every fiber through one of its interior points. -/
def ContainsFibers (q : X → B) : Prop :=
  ∀ ⦃K : Set X⦄, IsCompact K → IsPreconnected K → ∀ ⦃x y : X⦄,
    x ∈ interior K → q y = q x → y ∈ K

omit [TopologicalSpace B] in
/-- Fiber saturation is a lower bound for `T` under the continuum neighborhood property. -/
theorem ContainsFibers.saturation_subset {q : X → B} (h : ContainsFibers q) (A : Set X) :
    q ⁻¹' (q '' A) ⊆ T A := by
  rintro x ⟨y, hy, he⟩ K hc hk hx
  exact ⟨y, h hc hk.isPreconnected hx he, hy⟩

/-- A monotone map to a locally connected Hausdorff space bounds Jones's set function
on closed sets by saturation. -/
theorem subset_saturation [CompactSpace X] [T2Space B] [RegularSpace B]
    [LocallyConnectedSpace B] {q : X → B} (hq : Continuous q) (hs : Surjective q)
    (hf : HasConnectedFibers q) {A : Set X} (hA : IsClosed A) :
    T A ⊆ q ⁻¹' (q '' A) := by
  intro x hx
  by_contra hn
  obtain ⟨V, hv, hc, hd⟩ := exists_mem_nhds_isClosed_subset
    ((hq.isClosedMap A hA).isOpen_compl.mem_nhds (show q x ∈ (q '' A)ᶜ from hn))
  let W := closure (connectedComponentIn V (q x))
  have hw : q ⁻¹' W ∈ 𝓝 x :=
    hq.continuousAt.preimage_mem_nhds (mem_of_superset
      (connectedComponentIn_mem_nhds hv) subset_closure)
  have hp : IsPreconnected (q ⁻¹' W) :=
    isPreconnected_preimage_of_connectedFibers hq.isClosedMap hf
      isPreconnected_connectedComponentIn.closure (fun _ _ ↦ hs _)
  obtain ⟨a, ha, ha'⟩ := hx (q ⁻¹' W) (isClosed_closure.preimage hq).isCompact
    ⟨⟨x, mem_of_mem_nhds hw⟩, hp⟩ (mem_interior_iff_mem_nhds.mpr hw)
  exact hd (closure_minimal (connectedComponentIn_subset V (q x)) hc ha)
    (mem_image_of_mem q ha')

/-- In the presence of both hypotheses, Jones's set function is exactly saturation. -/
theorem ContainsFibers.T_eq [CompactSpace X] [T2Space B] [RegularSpace B]
    [LocallyConnectedSpace B] {q : X → B} (h : ContainsFibers q)
    (hq : Continuous q) (hs : Surjective q) (hf : HasConnectedFibers q)
    {A : Set X} (hA : IsClosed A) : T A = q ⁻¹' (q '' A) :=
  (subset_saturation hq hs hf hA).antisymm (h.saturation_subset A)

attribute [local instance] TopologicalSpace.vietoris

/-- Pullback on Vietoris powersets is continuous for an open and closed map. -/
theorem continuous_preimage_vietoris {q : X → B} (ho : IsOpenMap q) (hc : IsClosedMap q) :
    Continuous (preimage q : Set B → Set X) := by
  have he (U : Set X) : preimage q ⁻¹' U.powerset = (q '' Uᶜ)ᶜ.powerset := by
    ext A
    change (q ⁻¹' A ⊆ U) ↔ A ⊆ (q '' Uᶜ)ᶜ
    constructor
    · rintro h _ hb ⟨x, hx, rfl⟩
      exact hx (h hb)
    · intro h x hx
      by_contra hn
      exact h hx ⟨x, hn, rfl⟩
  rw [vietoris.continuous_iff]
  constructor
  · intro U hU
    rw [he]
    exact (hc _ hU.isClosed_compl).isOpen_compl.powerset_vietoris
  · intro U hU
    rw [he]
    exact (ho _ hU.isOpen_compl).isClosed_compl.powerset_vietoris

/-- The open monotone map criterion for continuity on all nonempty compact subsets. -/
theorem ContainsFibers.continuous_hyperspace [CompactSpace X] [T2Space X]
    [T2Space B] [RegularSpace B] [LocallyConnectedSpace B] {q : X → B}
    (h : ContainsFibers q) (hq : Continuous q) (hs : Surjective q)
    (hf : HasConnectedFibers q) (ho : IsOpenMap q) : Continuous (hyperspace (X := X)) := by
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.mpr
  have he : ((↑) : NonemptyCompacts X → Set X) ∘ hyperspace =
      (preimage q) ∘ (q '' ·) ∘ ((↑) : NonemptyCompacts X → Set X) :=
    funext fun A ↦ h.T_eq hq hs hf A.isCompact.isClosed
  rw [he]
  exact (continuous_preimage_vietoris ho hq.isClosedMap).comp
    (hq.image_vietoris.comp NonemptyCompacts.continuous_coe)

end TopologyByExample.Jones
