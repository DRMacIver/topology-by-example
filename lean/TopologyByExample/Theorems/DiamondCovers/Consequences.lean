/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Partition
public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Sets.Closeds

/-!
# Discrete quotients of spaces with small relatively compact covers

If a partition into open σ-compact sets has countably many nonempty pieces,
the space is σ-compact. Finitely many clopens or pseudocompactness each
force even finiteness of the partition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open TopologicalSpace Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

variable {ι : Type*} {f : X → ι}

/-- A countable family of nonempty σ-compact fibres covers the space. -/
theorem sigmaCompact_of_countable (hc : (range f).Countable)
    (hf : ∀ i, IsSigmaCompact {x | f x = i}) : SigmaCompactSpace X := by
  have he : (⋃ i ∈ range f, {x | f x = i}) = Set.univ :=
    eq_univ_iff_forall.mpr fun x ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl⟩
  exact ⟨he ▸ isSigmaCompact_biUnion hc (fun i _ ↦ hf i)⟩

/-- Distinct values give distinct clopen fibres. -/
theorem finite_of_clopens [Finite (Clopens X)] (hl : IsLocallyConstant f) :
    (range f).Finite := by
  let g : range f → Clopens X := fun y ↦ ⟨{x | f x = y.val}, hl.isClopen_fiber y.val⟩
  have hg : Function.Injective g := by
    rintro ⟨_, x, rfl⟩ ⟨z, hz⟩ he
    have hx : x ∈ g ⟨z, hz⟩ := he ▸ (show x ∈ g ⟨f x, mem_range_self x⟩ from rfl)
    exact Subtype.ext (show f x = z from hx)
  exact @Set.toFinite _ _ (Finite.of_injective g hg)

/-- A discrete quotient of a pseudocompact space is finite. -/
theorem finite_of_pseudocompact [PseudocompactSpace X] (hl : IsLocallyConstant f) :
    (range f).Finite := by
  let : TopologicalSpace (range f) := ⊥
  have : DiscreteTopology (range f) := ⟨rfl⟩
  let g : X → range f := fun x ↦ ⟨f x, mem_range_self x⟩
  have hg : IsLocallyConstant g := by
    apply IsLocallyConstant.iff_isOpen_fiber_apply.mpr
    intro x
    have he : g ⁻¹' {g x} = f ⁻¹' {f x} := by
      ext y
      exact Subtype.ext_iff
    rw [he]
    exact hl.isOpen_fiber _
  have hs : Function.Surjective g := by
    rintro ⟨_, x, rfl⟩
    exact ⟨x, rfl⟩
  have hp := PseudocompactSpace.of_surjective hg.continuous hs
  have : Finite (range f) := by
    by_contra! hi
    exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton infinite_univ
      isClosed_univ (fun _ _ ↦ isOpen_discrete _) hp
  exact Set.toFinite _

variable [CountablyParacompactSpace X] [MetaLindelofSpace X]
  [LocallyRelativelyCompactSpace X]

/-- Small density and the guessing principle give a partition by clopen σ-compact sets. -/
theorem partition_of_density (h : AllGuesses) (hs : Cardinals.density X ≤ 𝔠) :
    ∃ f : X → Stage, IsLocallyConstant f ∧ ∀ a, IsSigmaCompact {x | f x = a} := by
  obtain ⟨V⟩ := cover_of_density h hs
  exact V.partition h

/-- In the non-Lindelöf case there are uncountably many nonempty pieces. -/
theorem uncountable_partition (h : AllGuesses) (hs : Cardinals.density X ≤ 𝔠)
    (hn : ¬ LindelofSpace X) :
    ∃ f : X → Stage, IsLocallyConstant f ∧ ¬ (range f).Countable ∧
      ∀ a, IsSigmaCompact {x | f x = a} := by
  obtain ⟨f, hl, hf⟩ := partition_of_density h hs
  refine ⟨f, hl, fun hc ↦ hn ?_, hf⟩
  have := sigmaCompact_of_countable hc hf
  infer_instance

/-- A finite clopen algebra suffices for σ-compactness. -/
theorem sigmaCompact_clopens [Finite (Clopens X)] (h : AllGuesses)
    (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X := by
  obtain ⟨f, hl, hf⟩ := partition_of_density h hs
  exact sigmaCompact_of_countable (finite_of_clopens hl).countable hf

/-- Pseudocompactness suffices for σ-compactness. -/
theorem sigmaCompact_pseudocompact [PseudocompactSpace X] (h : AllGuesses)
    (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X := by
  obtain ⟨f, hl, hf⟩ := partition_of_density h hs
  exact sigmaCompact_of_countable (finite_of_pseudocompact hl).countable hf

end TopologyByExample.DiamondCovers
