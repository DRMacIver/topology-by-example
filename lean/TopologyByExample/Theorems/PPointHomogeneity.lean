/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedClopenBackAndForth
public import TopologyByExample.Theorems.ParovicenkoCH

/-!
# P-point homogeneity under CH

The Parovičenko homeomorphism can preserve any prescribed pair of P-points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhaustive matching clopen signatures reconstruct a homeomorphism
taking one point to another. -/
theorem SamePatterns.exists_homeomorph_pointed [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B)
    {p : X} {q : Y} (hpq : signature A p = signature B q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨e, he⟩ := h.exists_homeomorph_signature hA hB
  exact ⟨e, signature_injective hB ((he p).trans hpq)⟩

/-- Omega-one clopen enumerations give a homeomorphism preserving
any prescribed pair of P-points. -/
theorem exists_pointed_homeomorph_of_enumerations [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ e : X ≃ₜ Y, e p = q := by
  let : Nonempty X := ⟨p⟩
  let : Nonempty Y := ⟨q⟩
  let R := ⋃ a, (PointedBackAndForth.stages hSX hGX hSY hGY hp hq A B a).pairs
  have hr : Corresponds R := PointedBackAndForth.corresponds_union hSX hGX hSY hGY hp hq A B
  have hpoint : PreservesPoint R p q :=
    PointedBackAndForth.preservesPoint_union hSX hGX hSY hGY hp hq A B
  have hleft : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  have hright : Function.Surjective (fun i : R ↦ i.val.2) := by
    intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (PointedBackAndForth.stages_spec hSX hGX hSY hGY hp hq A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩
  exact hr.samePatterns.exists_homeomorph_pointed hleft hright hpoint.signature

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, the homeomorphism between Parovičenko spaces can carry a chosen P-point
onto any chosen P-point. -/
theorem exists_pointed_homeomorph_of_ch [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    [PerfectSpace X] [PerfectSpace Y] (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum)
    {p : X} {q : Y} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : X ≃ₜ Y, e p = q := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact exists_pointed_homeomorph_of_enumerations hSX hGX hSY hGY hp hq A B hA hB

end TopologyByExample.ClopenPatterns
namespace TopologyByExample.StoneCechRemainder

/-- Assuming CH, any two P-points of the canonical remainder are related by a homeomorphism. -/
theorem exists_homeomorph_pPoints (hCH : continuum.{0} = aleph 1)
    {p q : StoneCechRemainder} (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q) :
    ∃ e : StoneCechRemainder ≃ₜ StoneCechRemainder, e p = q :=
  ClopenPatterns.exists_pointed_homeomorph_of_ch hCH
    countableSeparation infiniteGdeltaInterior countableSeparation infiniteGdeltaInterior
    weightAtMost_continuum weightAtMost_continuum hp hq

end TopologyByExample.StoneCechRemainder
