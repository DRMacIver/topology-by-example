/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaPrimeFanStrict
public import TopologyByExample.Spaces.LambdaPrimeFanCharacter
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Spaces.LambdaPrimeFan

/-!
# A countable strictly Fréchet–Urysohn space outside the class of W-spaces

Take an uncountable λ′-set in Cantor space as the set of tests.
The resulting space is countable and zero-dimensional. A winning
neighbourhood strategy on a countable space would give a countable
local base, contradicted by the neighbourhoods of the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LambdaPrimeFan

open OpenProblems.Solutions.TbeOp0149 Point

variable {H : Set Cantor}

/-- Shrinking radii eventually exclude any fixed code. -/
theorem t1 : T1Space (Point H) := by
  constructor
  intro p
  rw [← isOpen_compl_iff]
  cases p with
  | apex => exact fun h ↦ False.elim (h rfl)
  | ballCode m k =>
    intro _ u hu
    have hr : 0 < radius (ballCode (H := H) m k) := by
      simp only [radius]
      positivity
    filter_upwards [hu.1 _ hr] with n hn
    exact fun he ↦ (ne_of_lt hn) (congrArg radius he)

/-- Open sets through the apex are closed, and the other points are isolated. -/
theorem zeroDimensional : ZeroDimensionalSpace (Point H) := by
  let : T1Space (Point H) := t1
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsClopen.isOpen hs) ?_
  intro x U hx hu
  by_cases he : x = apex
  · subst x
    exact ⟨U, ⟨isOpen_compl_iff.mp fun h ↦ False.elim (h hx), hu⟩, hx, Subset.rfl⟩
  exact ⟨{x}, ⟨isClosed_singleton, fun h ↦ False.elim (he (Eq.symm h))⟩, rfl,
    singleton_subset_iff.mpr hx⟩

/-- Fix an uncountable λ′-set as the set of tests. -/
def tests : Set Cantor := range (Classical.choose exists_lambdaPrime)

/-- Both properties of the left side of the gap. -/
theorem tests_spec : LambdaPrime tests ∧ ¬tests.Countable := by
  obtain ⟨hi, _, hc⟩ := Classical.choose_spec exists_lambdaPrime
  refine ⟨fun C hC ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨K, hk, hd, he⟩ := hc C hC
    refine ⟨K, hk, hd, ?_⟩
    rintro _ ⟨α, rfl⟩
    exact he α
  · have : Countable (range (Classical.choose exists_lambdaPrime)) := h.to_subtype
    have hu : Countable OmegaOne := Function.Injective.countable
      (f := rangeFactorization (Classical.choose exists_lambdaPrime))
      fun x y e ↦ hi (congrArg Subtype.val e)
    exact not_countable hu

/-- The left side of a gap witnesses that Cantor space has an uncountable λ′-set. -/
theorem exists_uncountable : ∃ H : Set Cantor, LambdaPrime H ∧ ¬H.Countable :=
  ⟨tests, tests_spec⟩

/-- The fan with this set of tests. -/
abbrev Space := Point tests

/-- The λ′ condition gives the diagonal choice. -/
theorem strict_space : StrictlyFrechetUrysohn Space :=
  strict tests_spec.1

/-- Uncountability prevents a countable local base. -/
theorem not_first : ¬FirstCountableTopology Space :=
  not_firstCountable tests_spec.2

/-- The apex is the only nonisolated point. -/
theorem almost_discrete : AlmostDiscreteSpace Space := by
  have hi : ∀ x : Space, x ≠ apex → IsOpen ({x} : Set Space) :=
    fun _ hx h ↦ False.elim (hx (Eq.symm h))
  refine ⟨apex, ?_, hi⟩
  intro ho
  have : DiscreteTopology Space := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    (eq_or_ne x apex).elim (fun h ↦ h.symm ▸ ho) (hi x)
  exact not_first inferInstance

/-- A countable W-space is first countable. -/
theorem not_wSpace : ¬WSpace Space := by
  intro h
  let : LocallyCountableSpace Space := ⟨fun _ ↦ ⟨univ, univ_mem, to_countable _⟩⟩
  exact not_first WSpace.of_locally_countable

end TopologyByExample.LambdaPrimeFan
