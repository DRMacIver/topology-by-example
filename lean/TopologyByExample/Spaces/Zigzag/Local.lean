/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
import TopologyByExample.Operators.TwoPoleTransfers
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Neighbourhoods in the two-sided chain of mapping cylinders

At a vertex, saturate a neighbourhood in the fibre by adding the corresponding
points of the outgoing edge and their inverse images on the incoming edge.
Saturating preserves both compactness and connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Zigzag

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

/-- Extend a vertex open set to the outgoing edge and take its inverse
image on the incoming edge. -/
theorem vertex_set_open (i : ℤ) {U : Set X} (hu : IsOpen U) :
    IsOpen {z : Zigzag f | match z with
    | v j x => j = i ∧ x ∈ U
    | e j x => j = i ∧ x ∈ U ∨ j + 1 = i ∧ f x ∈ U} := by
  have cond (p : Prop) {A : Set X} (ha : IsOpen A) : IsOpen {x | p ∧ x ∈ A} := by
    by_cases h : p <;> simp [h, ha]
  exact ⟨fun j ↦ cond (j = i) hu, fun j ↦ (cond (j = i) hu).union
    (cond (j + 1 = i) (hu.preimage f.continuous)),
    fun _ _ h ↦ Or.inl h, fun _ _ h ↦ Or.inr h⟩

private theorem vertex_open (i : ℤ) {U : Set X} (hu : IsOpen U) :
    IsOpen (nhdsKer ((v i : X → Zigzag f) '' U)) := by
  let W : Set (Zigzag f) := {z | match z with
    | v j x => j = i ∧ x ∈ U
    | e j x => j = i ∧ x ∈ U ∨ j + 1 = i ∧ f x ∈ U}
  have hw : IsOpen W := vertex_set_open f i hu
  have he : nhdsKer ((v i : X → Zigzag f) '' U) = W := by
    refine Subset.antisymm (nhdsKer_minimal (image_subset_iff.mpr fun _ h ↦ ⟨rfl, h⟩) hw)
      (subset_nhdsKer_iff.mpr fun V hv hs ↦ ?_)
    have mem (j : ℤ) (x : X) (h : j = i ∧ x ∈ U) : v j x ∈ V :=
      hs ⟨x, h.2, congrArg (fun n ↦ v n x) h.1.symm⟩
    rintro (⟨j, x⟩ | ⟨j, x⟩) hx
    · exact mem j x hx
    exact Or.elim hx (fun h ↦ hv.2.2.1 j x (mem j x h))
      (fun h ↦ hv.2.2.2 j x (mem (j + 1) (f x) h))
  exact he.symm ▸ hw

private theorem edge_open (i : ℤ) {U : Set X} (hu : IsOpen U) :
    IsOpen (nhdsKer ((e i : X → Zigzag f) '' U)) := by
  have hw : IsOpen ((e i : X → Zigzag f) '' U) := by
    refine ⟨fun j ↦ ?_, fun j ↦ ?_, by simp, by simp⟩
    · simp [preimage]
    by_cases h : i = j <;> simp [preimage, h, hu]
  rwa [hw.nhdsKer_eq]

private theorem copy_at (z : Zigzag f) :
    ∃ (j : X → Zigzag f) (x : X), z = j x ∧ Continuous j ∧
      ∀ U : Set X, IsOpen U → IsOpen (nhdsKer (j '' U)) := by
  cases z with
  | v i x => exact ⟨v i, x, rfl, continuous_v f i, fun _ ↦ vertex_open f i⟩
  | e i x => exact ⟨e i, x, rfl, continuous_e f i, fun _ ↦ edge_open f i⟩

private theorem copy_basis {f : C(X, X)} {j : X → Zigzag f} (hj : Continuous j)
    (ho : ∀ U : Set X, IsOpen U → IsOpen (nhdsKer (j '' U)))
    {x : X} {ι : Type} {p : ι → Prop} {s : ι → Set X} (hb : (𝓝 x).HasBasis p s) :
    (𝓝 (j x)).HasBasis p (fun i ↦ nhdsKer (j '' s i)) := by
  refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
  · obtain ⟨W, hw, hwo, hx⟩ := mem_nhds_iff.mp hv
    obtain ⟨i, hi, hsub⟩ := hb.mem_iff.mp ((hwo.preimage hj).mem_nhds hx)
    exact ⟨i, hi, (nhdsKer_minimal (image_subset_iff.mpr hsub) hwo).trans hw⟩
  rintro ⟨i, hi, hsub⟩
  obtain ⟨U, hu, huo, hx⟩ := mem_nhds_iff.mp (hb.mem_of_mem hi)
  exact mem_nhds_iff.mpr ⟨_, (nhdsKer_mono (image_mono hu)).trans hsub, ho _ huo,
    subset_nhdsKer (mem_image_of_mem j hx)⟩

/-- Neighbourhoods in the fibre give countable local bases along the chain. -/
theorem firstCountable_of_fibre [FirstCountableTopology X] : FirstCountableTopology (Zigzag f) := by
  constructor
  intro z
  obtain ⟨j, x, rfl, hj, ho⟩ := copy_at f z
  obtain ⟨U, hU⟩ := (𝓝 x).exists_antitone_basis
  exact (copy_basis hj ho hU.toHasBasis).isCountablyGenerated

/-- Saturating compact neighbourhoods in each copy yields compact neighbourhoods
in the chain for any continuous attaching map. -/
theorem locallyCompact_of_fibre [LocallyCompactSpace X] : LocallyCompactSpace (Zigzag f) := by
  constructor
  intro z V hv
  obtain ⟨j, x, rfl, hj, ho⟩ := copy_at f z
  have hb := copy_basis hj ho (compact_basis_nhds x)
  obtain ⟨K, hk, hsub⟩ := hb.mem_iff.mp hv
  exact ⟨_, hb.mem_of_mem hk, hsub, (hk.2.image hj).nhdsKer⟩

private theorem connected_kernel {Y : Type} [TopologicalSpace Y] {A : Set Y}
    (ha : IsConnected A) : IsConnected (nhdsKer A) := by
  refine ⟨ha.nonempty.mono subset_nhdsKer, isPreconnected_iff_subset_of_disjoint.mpr ?_⟩
  intro U V hu hv hsub hd
  have h : A ∩ (U ∩ V) = ∅ :=
    eq_empty_of_subset_empty ((inter_subset_inter_left _ subset_nhdsKer).trans_eq hd)
  exact (isPreconnected_iff_subset_of_disjoint.mp ha.2 U V hu hv
    (subset_nhdsKer.trans hsub) h).imp hu.nhdsKer_subset.mpr hv.nhdsKer_subset.mpr

/-- A connected open set in a copy has connected open saturation. -/
theorem locallyConnected_of_fibre [LocallyConnectedSpace X] :
    LocallyConnectedSpace (Zigzag f) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun z V hv ↦ ?_
  obtain ⟨j, x, rfl, hj, ho⟩ := copy_at f z
  have hb := copy_basis hj ho (LocallyConnectedSpace.open_connected_basis x)
  obtain ⟨U, ⟨hu, hx, hc⟩, hsub⟩ := hb.mem_iff.mp hv
  exact ⟨_, hsub, ho U hu, subset_nhdsKer (mem_image_of_mem j hx),
    connected_kernel (hc.image j hj.continuousOn)⟩

open TwoPoleExtension

private theorem compact_poles [LocallyCompactSpace X] :
    LocallyCompactSpace (TwoPoleExtension X) := by
  constructor
  rintro (x | b) V hv
  · obtain ⟨K, hk, hsub, hc⟩ := local_compact_nhds
      (openEmbedding.continuous.continuousAt.preimage_mem_nhds hv)
    exact ⟨_, openEmbedding.isOpenMap.image_mem_nhds hk, image_subset_iff.mpr hsub,
      hc.image openEmbedding.continuous⟩
  obtain ⟨U, hu, huo, hb⟩ := mem_nhds_iff.mp hv
  refine ⟨nhdsKer {pole b}, ?_, (nhdsKer_minimal (singleton_subset_iff.mpr hb) huo).trans hu,
    isCompact_singleton.nhdsKer⟩
  have ho := (isClosed_singleton_pole (X := X) (!b)).isOpen_compl
  refine mem_of_superset (ho.mem_nhds (by cases b <;> simp)) ?_
  rintro (x | c) hc
  · exact mem_nhdsKer.mpr fun U hu hs ↦ hu.2 b (hs rfl) x
  have he : c = b := by cases b <;> cases c <;> simp_all
  exact subset_nhdsKer (congrArg pole he)

/-- The twice suspended circle gives a first countable zigzag. -/
theorem firstCountable : FirstCountableTopology Space := by
  have : FirstCountableTopology Fibre := firstCountableTopology_iff.mpr
    (firstCountableTopology_iff.mpr inferInstance)
  exact firstCountable_of_fibre dyadic

/-- The circle is locally connected by the exponential covering, and both
suspensions and the mapping cylinders preserve local connectedness. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have hq := Circle.isCoveringMap_exp.isQuotientMap (fun z ↦ ⟨_, Circle.exp_arg z⟩)
  have : LocallyConnectedSpace Circle := hq.locallyConnectedSpace
  have : LocallyConnectedSpace Fibre := locallyConnectedSpace_iff.mpr
    (locallyConnectedSpace_iff.mpr inferInstance)
  exact locallyConnected_of_fibre dyadic

/-- Both suspensions and the mapping cylinders preserve local compactness. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have : LocallyCompactSpace (TwoPoleExtension Circle) := compact_poles
  have : LocallyCompactSpace Fibre := compact_poles
  exact locallyCompact_of_fibre dyadic

end TopologyByExample.Zigzag
