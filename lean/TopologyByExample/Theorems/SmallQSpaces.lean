/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Theorems.SeparableCompressionSum
import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
import Mathlib.Tactic.TypeStar

/-!
# Cardinal bounds for Δ-spaces and Q-spaces

A countable network limits the number of possible sequences of open sets.
Diagonalising over these sequences bounds the cardinality of a Δ-space.
Below the pseudointersection number the converse holds for second
countable T₁ spaces, even with the stronger Q-space conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal Function

namespace TopologyByExample

open CardinalCharacteristics

universe u
variable {X : Type u} [τ : TopologicalSpace X]

/-- A countable network on a Δ-space bounds its cardinality strictly below continuum. -/
theorem DeltaSetSpace.cardinality_lt_continuum [CountableNetwork X] (h : DeltaSetSpace X) :
    #X < 𝔠 := by
  classical
  by_contra! hx
  let U := {V : Set X | IsOpen V}
  have hc : #U ≤ 𝔠 := CountableNetwork.mk_isOpen_le_continuum
  have hs : #(ℕ → U) ≤ #X := by
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    exact ((power_le_power_right hc).trans_eq continuum_power_aleph0).trans hx
  obtain ⟨e⟩ := hs
  have : Nonempty U := ⟨⟨∅, isOpen_empty⟩⟩
  let V := invFun e
  let P (x : X) (n : ℕ) := x ∉ (V x n).val
  let f (x : X) := if hp : ∃ n, P x n then Nat.find hp + 1 else 0
  obtain ⟨g, hg, hclosed⟩ := iff_majorants.mp h f
  let W (n : ℕ) : U := ⟨{x | g x ≤ n}ᶜ, (hclosed n).isOpen_compl⟩
  let x := e W
  have he (n : ℕ) : P x n ↔ g x ≤ n := by
    dsimp only [P, x, V]
    rw [leftInverse_invFun e.injective W]
    exact not_not
  have hex : ∃ n, P x n := ⟨g x, (he _).mpr le_rfl⟩
  have hle := hg x
  rw [show f x = Nat.find hex + 1 from dite_eq_left hex] at hle
  exact Nat.not_succ_le_self _ (hle.trans ((he _).mp (Nat.find_spec hex)))

private theorem everySubsetGDelta_small {Y : Type} [TopologicalSpace Y]
    [SecondCountableTopology Y] [T1Space Y] (hp : pseudoIntersectionNumber = 𝔠)
    (hs : #Y < 𝔠) : EverySubsetGDelta Y := by
  have hq : IsQSubset (univ : Set Y) :=
    isQSubset_of_lt_pseudoIntersectionNumber (by rwa [mk_univ, hp])
  intro S
  obtain ⟨F, hf, he⟩ := hq Sᶜ (subset_univ _)
  simp only [inter_univ] at he
  rw [← compl_compl S, he, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hf n).isOpen_compl

/-- Under 𝔭 = 𝔠, second countable T₁ spaces of size below continuum are Q-spaces. -/
theorem EverySubsetGDelta.of_small_of_p_eq_c (hp : pseudoIntersectionNumber = 𝔠)
    [SecondCountableTopology X] [T1Space X] (hs : #X < 𝔠) : EverySubsetGDelta X := by
  have : Small.{0} X := small_of_lift_mk_le_lift (c := (𝔠 : Cardinal.{0})) (by
    simpa only [lift_uzero, lift_continuum] using hs.le)
  let e := (equivShrink.{0} X).symm
  let : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e inferInstance
  let f := e.toHomeomorphOfIsInducing ⟨rfl⟩
  have : SecondCountableTopology (Shrink.{0} X) := f.isEmbedding.secondCountableTopology
  have : T1Space (Shrink.{0} X) := f.isEmbedding.t1Space
  apply (EverySubsetGDelta.invariant f).mp
  apply everySubsetGDelta_small hp
  apply lift_lt.{0, u}.mp
  rw [lift_mk_eq'.mpr ⟨e⟩, lift_uzero, lift_continuum]
  exact hs

/-- Under 𝔭 = 𝔠, a small submetrizable space inherits the Q-space condition
from a coarser separable metric topology. -/
theorem EverySubsetGDelta.of_small_submetrizable (hp : pseudoIntersectionNumber = 𝔠)
    [SubmetrizableSpace X] (hs : #X < 𝔠) : EverySubsetGDelta X := by
  have h : SeparableCompression X :=
    SeparableCompression.of_submetrizable_of_density (SmallDensity.of_card hs.le)
  obtain ⟨t, ht, hm, hd⟩ := h.exists_topology
  apply @EverySubsetGDelta.of_injective X X τ t id (continuous_id_of_le ht) injective_id
  let : TopologicalSpace X := t
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  exact EverySubsetGDelta.of_small_of_p_eq_c hp hs

end TopologyByExample
