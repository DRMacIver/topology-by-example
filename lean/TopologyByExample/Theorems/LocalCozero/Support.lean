/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Continuous functions supported in small open sets

Local complete regularity and quasi-regularity together supply
nonempty cozero sets inside arbitrary nonempty open sets. No
separation property of the ambient space is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Functions

variable {X : Type*} [TopologicalSpace X]

/-- Every point has a completely regular neighbourhood. -/
def Local (X : Type*) [TopologicalSpace X] := ∀ x : X, ∃ W ∈ 𝓝 x, CompletelyRegularSpace W

theorem local_metric [LocallyPseudoMetrizableSpace X] : Local X := by
  intro x
  obtain ⟨W, hw, hm⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨W, hw, inferInstance⟩

theorem local_compact [LocallyCompactSpace X] [LocallyHausdorffSpace X] : Local X := by
  intro x
  obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x W hw
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : T2Space K := (IsEmbedding.inclusion hs).t2Space
  exact ⟨K, hk, inferInstance⟩

theorem supported {V : Set X} (hv : IsOpen V) [CompletelyRegularSpace (closure V)]
    {x : X} (hx : x ∈ V) : ∃ f : C(X, ℝ), f x ≠ 0 ∧ ∀ y ∉ V, f y = 0 := by
  classical
  let z : closure V := ⟨x, subset_closure hx⟩
  obtain ⟨g, hg, h0, h1⟩ := CompletelyRegularSpace.completely_regular z
    (((↑) : closure V → X) ⁻¹' Vᶜ) (hv.isClosed_compl.preimage continuous_subtypeVal)
    (fun h ↦ h hx)
  let f (y : X) := if h : y ∈ closure V then (g ⟨y, h⟩ : ℝ) - 1 else 0
  have hzero (y : X) (hy : y ∉ V) : f y = 0 := by
    unfold f
    split
    · next h =>
      have he : g ⟨y, h⟩ = 1 := h1 hy
      simp [he]
    rfl
  have hfc : ContinuousOn f (closure V) := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine ((continuous_subtypeVal.comp hg).sub (continuous_const (y := (1 : ℝ)))).congr ?_
    intro y
    simp [f, y.property]
  have hfo : ContinuousOn f Vᶜ :=
    continuousOn_const.congr (fun y hy ↦ hzero y hy)
  have hf := hfc.union_of_isClosed hfo isClosed_closure hv.isClosed_compl
  have he : closure V ∪ Vᶜ = univ := eq_univ_of_forall fun y ↦ by
    by_cases h : y ∈ V
    · exact .inl (subset_closure h)
    exact .inr h
  rw [he, continuousOn_univ] at hf
  refine ⟨⟨f, hf⟩, ?_, hzero⟩
  change f x ≠ 0
  have hge : g ⟨x, subset_closure hx⟩ = 0 := h0
  simp [f, subset_closure hx, hge]

theorem inside (hl : Local X) (hq : QuasiRegularSpace X)
    {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ f : C(X, ℝ), (∃ x, f x ≠ 0) ∧ ∀ y ∉ U, f y = 0 := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨W, hw, hc⟩ := hl x
  obtain ⟨V, hv, ⟨z, hz⟩, hs⟩ := hq _ (hu.inter isOpen_interior)
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hw⟩
  have ht : closure V ⊆ W := hs.trans (inter_subset_right.trans interior_subset)
  have : CompletelyRegularSpace (closure V) :=
    (IsEmbedding.inclusion ht).isInducing.completelyRegularSpace
  obtain ⟨f, hf, hf'⟩ := supported hv hz
  exact ⟨f, ⟨z, hf⟩, fun y hy ↦ hf' y (fun h ↦ hy (hs (subset_closure h)).1)⟩

theorem indiscrete (hl : Local X) (hq : QuasiRegularSpace X)
    [StronglyConnectedSpace X] : IndiscreteTopology X := by
  have key (U : Set X) (hu : IsOpen U) (x y : X) (hx : x ∈ U) : y ∈ U := by
    obtain ⟨f, ⟨z, hz⟩, hf⟩ := inside hl hq hu ⟨x, hx⟩
    by_contra hn
    exact hz ((StronglyConnectedSpace.apply_eq_apply f z y).trans (hf y hn))
  exact .of_forall_inseparable fun x y ↦ inseparable_iff_forall_isOpen.mpr fun U hu ↦
    ⟨key U hu x y, key U hu y x⟩

end Functions

end TopologyByExample.HalfLineBridges
