/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AvoidingFibreRecursion
public import TopologyByExample.Theorems.ParovicenkoCH

/-!
# Surjections from the remainder with a nowhere dense fibre

Under CH a compact zero-dimensional space of weight at most continuum is an
image of the remainder. At a nonisolated P-point the surjection can be chosen
with nowhere dense fibre, by the additional requirements in the clopen recursion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhausting just the target clopens recovers a continuous surjection. -/
theorem SamePatterns.exists_surjection_signature [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [T1Space X]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      ∀ y, signature A (f y) = signature B y := by
  classical
  choose f hf using h.symm.exists_signature
  refine ⟨f, continuous_of_signature hA hf, ?_, hf⟩
  intro x
  obtain ⟨y, hy⟩ := h.exists_signature x
  exact ⟨y, signature_injective hA ((hf y).trans hy)⟩

/-- Exhaustive source coordinates and avoidance requirements give the desired surjection. -/
theorem exists_surjection_thin_fibre_of_enumerations
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  classical
  let R := ⋃ a, (AvoidingFibre.stages hS hG hp hni A B a).pairs
  have hR : Corresponds R := AvoidingFibre.corresponds_union hS hG hp hni A B
  have he : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (AvoidingFibre.stages_spec hS hG hp hni A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  obtain ⟨f, hf, hsur, hsig⟩ := hR.samePatterns.exists_surjection_signature he
  refine ⟨f, hf, hsur, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro y hy
  obtain ⟨O, hO, hyO, hOs⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hy
  obtain ⟨a, ha⟩ := hB ⟨O, hO⟩
  have hBnon : (B a : Set Y).Nonempty := by simpa only [ha] using ⟨y, hyO⟩
  obtain ⟨U, V, hUV, hpU, z, hzV, hzB⟩ :=
    (AvoidingFibre.stages_spec hS hG hp hni A B a).2.2 hBnon
  have hpz : f z = p := interior_subset (hOs (by simpa only [ha, Clopens.coe_mk] using hzB))
  have ht := congrFun (hsig z) ⟨(U, V), mem_iUnion.mpr ⟨a, hUV⟩⟩
  have ht' : f z ∈ U ↔ z ∈ V := by
    simpa only [signature, decide_eq_decide] using ht
  have hfz : f z ∈ U := ht'.mpr hzV
  exact hpU (hpz ▸ hfz)

end ClopenPatterns

namespace StoneCechRemainder
open ClopenPatterns

/-- CH provides a remainder surjection whose fibre over a nonisolated P-point is nowhere dense. -/
theorem exists_surjection_thin_fibre_of_ch {X : Type} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) :
    ∃ f : StoneCechRemainder → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH weightAtMost_continuum
  exact exists_surjection_thin_fibre_of_enumerations countableSeparation
    infiniteGdeltaInterior hp hni A B hA hB

end StoneCechRemainder
end TopologyByExample
