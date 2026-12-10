/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Spaces.DomainTheoryFrontierSpaces

/-!
# TBE-OP-4888: a core-compact T₁ space that is not locally compact

We prove `proved : NonHausdorffFrontierT1CoreCompactNotLocallyCompact`: there is a core-compact
T₁ space that is not locally compact (every neighbourhood of a point contains a compact
neighbourhood).

The witness replaces each point of the Hofmann–Lawson space `HofmannLawsonSpace` (core-compact,
not locally compact; already in the library) by countably many copies. On `X × ℕ` the basic open
sets are `π⁻¹' U \ F` for `U` open in `X` and `F` finite, where `π` is the first projection.

* Removing a single point from the whole space is a basic open set, so the space is T₁.
* Since fibres are infinite, `π (π⁻¹' U \ F) = U`; hence `π` is an open quotient map, and local
  compactness would descend along it to `X`.
* If `V ≪ U` in `X`, then `π⁻¹' V \ F ≪ π⁻¹' U \ F`: for an open cover of `π⁻¹' U \ F`, the open
  sets `A` of `X` such that some member of the cover contains all but finitely many points of
  `π⁻¹' A` cover `U`; finitely many of them cover `V`, and the finitely many points of
  `π⁻¹' V \ F` that the chosen members miss are covered one at a time.

Since every T₁ space is a monotone convergence space and a T_D space, the same witness settles
TBE-OP-4882 and TBE-OP-4884.

The construction and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked
by Claude agents and by Lean.
The agents know of no published source recording this example; it is not claimed to be
new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4888

/-- Countably many copies of each point of `X`. -/
private structure Copies (X : Type) where
  /-- The point of `X` that this is a copy of. -/
  base : X
  /-- The index of the copy. -/
  index : ℕ

variable {X : Type} [TopologicalSpace X]

/-- The basic open set `π⁻¹' U \ F`. -/
private def basic (U : Set X) (F : Set (Copies X)) : Set (Copies X) :=
  Copies.base ⁻¹' U \ F

/-- The basic open sets: `π⁻¹' U \ F` with `U` open and `F` finite. -/
private def cylinders (X : Type) [TopologicalSpace X] : Set (Set (Copies X)) :=
  {B | ∃ U : Set X, IsOpen U ∧ ∃ F : Set (Copies X), F.Finite ∧ B = basic U F}

private instance : TopologicalSpace (Copies X) := generateFrom (cylinders X)

private theorem cylinder_basis : IsTopologicalBasis (cylinders X) := by
  have hu : univ ∈ cylinders X := ⟨univ, isOpen_univ, ∅, finite_empty, by simp [basic]⟩
  rw [← insert_eq_of_mem hu]
  apply isTopologicalBasis_of_subbasis_of_inter rfl
  rintro _ ⟨U, hu, F, hf, rfl⟩ _ ⟨V, hv, G, hg, rfl⟩
  refine ⟨U ∩ V, hu.inter hv, F ∪ G, hf.union hg, ?_⟩
  ext p
  simp only [basic, mem_inter_iff, mem_sdiff, mem_preimage, mem_union]
  tauto

private theorem isOpen_basic {U : Set X} (hu : IsOpen U) {F : Set (Copies X)} (hf : F.Finite) :
    IsOpen (basic U F) :=
  cylinder_basis.isOpen ⟨U, hu, F, hf, rfl⟩

private instance : T1Space (Copies X) where
  t1 p := by
    rw [← isOpen_compl_iff, compl_eq_univ_sdiff]
    simpa only [basic, preimage_univ] using isOpen_basic isOpen_univ (finite_singleton p)

omit [TopologicalSpace X] in
private theorem image_basic (U : Set X) {F : Set (Copies X)} (hf : F.Finite) :
    Copies.base '' basic U F = U := by
  refine subset_antisymm (fun _ ⟨p, hp, he⟩ ↦ he ▸ hp.1) fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := (hf.image Copies.index).exists_notMem
  exact ⟨⟨x, n⟩, ⟨hx, fun h ↦ hn ⟨⟨x, n⟩, h, rfl⟩⟩, rfl⟩

private theorem isOpenQuotientMap_base : IsOpenQuotientMap (Copies.base : Copies X → X) where
  surjective x := ⟨⟨x, 0⟩, rfl⟩
  continuous := continuous_def.mpr fun U hU ↦ by
    simpa [basic] using isOpen_basic hU finite_empty
  isOpenMap := cylinder_basis.isOpenMap_iff.mpr <| by
    rintro _ ⟨U, hu, F, hf, rfl⟩
    rwa [image_basic U hf]

private theorem wayBelowOpen_basic {V U : Set X} (hVU : WayBelowOpen V U)
    {F : Set (Copies X)} (hF : F.Finite) : WayBelowOpen (basic V F) (basic U F) := by
  classical
  have hsub : basic V F ⊆ basic U F := fun _ hp ↦ ⟨hVU.1 hp.1, hp.2⟩
  refine ⟨hsub, ?_⟩
  intro 𝒰 hopen hcov
  -- The open sets `O` of `X` such that one member of the cover contains `π⁻¹' O` up to a finite
  -- set cover `U`.
  let 𝒜 : Set (Set X) := {O | IsOpen O ∧ ∃ W ∈ 𝒰, ∃ E : Set (Copies X),
    E.Finite ∧ basic O E ⊆ W}
  have cover : U ⊆ ⋃₀ 𝒜 := by
    intro x hx
    rw [← image_basic U hF] at hx
    obtain ⟨p, hp, rfl⟩ := hx
    obtain ⟨W, hw, hpW⟩ := hcov hp
    obtain ⟨_, ⟨O, ho, E, he, rfl⟩, hpO, hOW⟩ :=
      cylinder_basis.exists_subset_of_mem_open hpW (hopen _ hw)
    exact ⟨O, ⟨ho, W, hw, E, he, hOW⟩, hpO.1⟩
  obtain ⟨B, hBA, hB, hVB⟩ := hVU.2 𝒜 (fun _ h ↦ h.1) cover
  have : Finite B := hB.to_subtype
  choose W hw E he hEW using fun O : B ↦ (hBA O.property).2
  -- The finitely many points that the chosen members may miss are covered one at a time.
  let R := basic V F ∩ ⋃ i : B, E i
  have hR : R.Finite := (finite_iUnion he).subset inter_subset_right
  have : Finite R := hR.to_subtype
  choose extra hExtra hxExtra using fun p : R ↦ hcov (hsub p.property.1)
  refine ⟨range W ∪ range extra, union_subset ?_ ?_,
    (finite_range W).union (finite_range extra), fun p hp ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hw i
  · rintro _ ⟨i, rfl⟩
    exact hExtra i
  · by_cases hr : p ∈ R
    · exact ⟨extra ⟨p, hr⟩, Or.inr (mem_range_self _), hxExtra ⟨p, hr⟩⟩
    · obtain ⟨O, hO, hpO⟩ := hVB hp.1
      let i : B := ⟨O, hO⟩
      exact ⟨W i, Or.inl (mem_range_self _), hEW i ⟨hpO, fun h ↦ hr ⟨hp, mem_iUnion.2 ⟨i, h⟩⟩⟩⟩

private instance [CoreCompactSpace X] : CoreCompactSpace (Copies X) where
  exists_wayBelowOpen U hU p hp := by
    obtain ⟨_, ⟨O, ho, F, hf, rfl⟩, hpO, hOU⟩ :=
      cylinder_basis.exists_subset_of_mem_open hp hU
    obtain ⟨V, hv, hx, hVO⟩ := CoreCompactSpace.exists_wayBelowOpen O ho p.base hpO.1
    exact ⟨basic V F, isOpen_basic hv hf, ⟨hx, hpO.2⟩,
      WayBelowOpen.mono Subset.rfl (wayBelowOpen_basic hVO hf) hOU⟩

/-- There is a core-compact T₁ space that is not locally compact: countably many copies of each
point of the Hofmann–Lawson space, with basic open sets the preimages of open sets minus finite
sets. -/
public theorem proved : FrontierMined.NonHausdorffFrontierT1CoreCompactNotLocallyCompact :=
  ⟨Copies HofmannLawsonSpace, inferInstance, inferInstance,
    fun _ ↦ HofmannLawsonSpace.not_locallyCompactSpace isOpenQuotientMap_base.locallyCompactSpace,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4888
