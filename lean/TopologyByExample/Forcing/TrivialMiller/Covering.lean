/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialMiller.Systems
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.StringMeasure.Guesses
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.RandomGuess.Uniformity

/-!
# Points of the ground model which are random over submodels give a small covering number

Let `V ⊆ W` be transitive models with the same `ℵ₁`, and let `V` satisfy the continuum hypothesis.
If each element of `W` belongs to a countable elementary submodel over which one of the chosen
points of `V` is random, then the nowhere dense trees of `V` cover the Cantor space of `W`. So
`cov(ℳ) = ℵ₁` in `W`.

The main result is `meagreCovering_of_points`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open CreatureQSet Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- Each set of strings of finite weight in `W` is passed by a point in `V`. -/
theorem exists_passes (h : IsGround V ι r U) (hs : Supplied W (pointSystems V U))
    {T : Set Str} (hT : Ar (reals W) fun s ↦ s ∈ T) (hw : weight T ≠ ∞) :
    ∃ y : ℕ → Bool, (Ar (reals V) fun i ↦ y i = true) ∧ Passes y T := by
  have h𝒱 := arithClosed_reals (V := V)
  have hTW : natSet.{u} {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ W := image_mem hT
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, hTN, hG⟩ :=
    hs _ (pair_mem hTW primSet_mem)
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxN
  have hma : ArithModel W θ N := ⟨hm, h2⟩
  refine ⟨ptY (U δ), ?_, passes_of_good hma hTN hG ?_ hw⟩
  · have h1 := ar_mem (h.real δ hδ).1
    have : Ar (reals V) fun n : ℕ ↦ n ∈ RandomGuess.row (U δ) 0 := by
      simp only [RandomGuess.row, Set.mem_ofPred_eq]
      arith h𝒱 [h1, Primrec₂.natPair]
    exact this.of_iff fun n ↦ by simp [ptY, pt]
  · have h3 : {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ reals N := h1
    have hA := hma.arithClosed
    refine ((ar_mem h3).comp hA (f := fun s : Str ↦ encode s) (by arith hA)).of_iff fun s ↦ ?_
    constructor
    · rintro ⟨s', he, h⟩
      exact encode_injective he ▸ h
    · exact fun h ↦ ⟨s, rfl, h⟩

/-- **The covering number.** -/
theorem meagreCovering_of_points (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : Supplied W (pointSystems V U)) (h1 : aleph1In V = aleph1In W) :
    MeagreCoveringEqAleph1In W :=
  meagreCoveringEqAleph1In_of_trees h hVW h1 fun _ ↦
    exists_tree_of_pass arithClosed_reals arithClosed_reals fun _ ↦ exists_passes h hs

end TopologyByExample.Forcing.TrivialMiller
