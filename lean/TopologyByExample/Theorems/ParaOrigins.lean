/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LinesWithOrigins
import Mathlib.Topology.Metrizable.Basic

/-!
# Paracompact powers of spaces with finitely many origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- If a compact parameter space continuously enumerates the fibres over a
paracompact base, the total space is paracompact. -/
theorem paracompact_of_compact_parameter {X Y K : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace K] [ParacompactSpace X] [CompactSpace K]
    (p : Y → X) (hp : Continuous p) (f : X × K → Y) (hf : Continuous f)
    (he : ∀ y, ∃ k, f (p y, k) = y) : ParacompactSpace Y := by
  classical
  constructor
  intro ι U ho hc
  have step (x : X) : ∃ F : Finset ι, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      p ⁻¹' W ⊆ ⋃ i ∈ F, U i := by
    have hcov : {x} ×ˢ (univ : Set K) ⊆ ⋃ i, f ⁻¹' U i := by
      rw [← preimage_iUnion,hc,preimage_univ]; exact subset_univ _
    obtain ⟨F,hF⟩ := (isCompact_singleton.prod isCompact_univ).elim_finite_subcover _
      (fun i ↦ (ho i).preimage hf) hcov
    obtain ⟨A,B,ha,_,hx,hb,hs⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
      (isOpen_biUnion fun i _ ↦ (ho i).preimage hf) hF
    refine ⟨F,A,ha,hx (mem_singleton _),fun y hy ↦ ?_⟩
    obtain ⟨k,hk⟩ := he y
    obtain ⟨i,hi,hmem⟩ := mem_iUnion₂.mp (hs (show (p y, k) ∈ A ×ˢ B from ⟨hy,hb trivial⟩))
    exact mem_iUnion₂.mpr ⟨i,hi,hk ▸ (show f (p y, k) ∈ U i from hmem)⟩
  choose F W hw hx hs using step
  obtain ⟨V,hvo,hv,hf',hsub⟩ := precise_refinement W hw
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,hx x⟩)
  let G (i : ι) := U i ∩ p ⁻¹' (⋃ x, ⋃ (_ : i ∈ F x), V x)
  refine ⟨ι,G,fun i ↦ (ho i).inter ((isOpen_iUnion fun x ↦
    isOpen_iUnion fun _ ↦ hvo x).preimage hp), ?_, ?_, fun i ↦ ⟨i, inter_subset_left⟩⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x,hx⟩ := iUnion_eq_univ_iff.mp hv (p y)
    obtain ⟨i,hi,hyi⟩ := mem_iUnion₂.mp (hs x (show y ∈ p ⁻¹' W x from hsub x hx))
    exact mem_iUnion.mpr ⟨i,hyi,mem_iUnion₂.mpr ⟨x,hi,hx⟩⟩
  intro y
  obtain ⟨A,ha,hfin⟩ := hf' (p y)
  refine ⟨p ⁻¹' A,hp.continuousAt.preimage_mem_nhds ha,
    (hfin.biUnion fun x _ ↦ (F x).finite_toSet).subset ?_⟩
  rintro i ⟨z,⟨_,hz⟩,hza⟩
  obtain ⟨x,hi,hv⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨x,⟨p z,hv,hza⟩,hi⟩

namespace WithOrigins

/-- Splitting a point finitely many times preserves paracompactness of a power. -/
theorem paracompact_power {X : Type*} [TopologicalSpace X] {I J : Type*} [Finite I]
    {p : X} [ParacompactSpace (J → X)] : ParacompactSpace (J → WithOrigins X p I) := by
  let _ : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  let P (y : J → WithOrigins X p I) := fun j ↦ proj (y j)
  let g (z : X × I) : WithOrigins X p I := mk z.1 z.2
  have hg : Continuous g := continuous_prod_of_discrete_right.mpr fun i ↦ continuous_chart i
  let f (z : (J → X) × (J → I)) := fun j ↦ g (z.1 j,z.2 j)
  have hp : Continuous P := continuous_pi fun j ↦ continuous_proj.comp (continuous_apply j)
  have hf : Continuous f := continuous_pi fun j ↦ hg.comp
    (((continuous_apply j).comp continuous_fst).prodMk ((continuous_apply j).comp continuous_snd))
  refine paracompact_of_compact_parameter P hp f hf fun y ↦ ?_
  choose x i h using fun j ↦ exists_mk (y j)
  refine ⟨i,funext fun j ↦ ?_⟩
  change mk (proj (y j)) (i j) = y j
  rw [← h j,proj_mk]

end WithOrigins

/-- The countable product of the line with two origins is paracompact. -/
theorem LineWithOrigins.paracompact_countable_power : ParacompactSpace (ℕ → LineWithOrigins Bool) :=
  have : ParacompactSpace (ℕ → ℝ) := paracompactSpace_of_pseudoMetrizableSpace
  WithOrigins.paracompact_power

end TopologyByExample
