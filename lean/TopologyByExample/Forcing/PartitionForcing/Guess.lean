/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepReflect
public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# Guessing subsets at closed stages

A stationary book can guess an arbitrary subset of a ground element of
`H(ℵ₂)` at a stage satisfying a prescribed closure test. This packages
the support bound for a nice name and the additional closure test needed
to exceed the bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC
open SymmetricSystems (card_hered)

/-- Every small set is entered at some stage in `U` of uncountable cofinality
closed for any prescribed test. -/
@[expose]
def GuessesAtClosedStages (N : Set ZFSet.{u}) [TransitiveModel N] (b : ZFSet.{u})
    (U : ZFSet.{u} := aleph2In N) : Prop :=
  ∀ F ∈ Small N, ∀ P, ClosureTest N P →
    ∃ α ∈ aleph2In N, CountablyBounded N α ∧ ClosedFor P α ∧ α ∈ U ∧ entry b α = F

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {b U : ZFSet.{u}}

/-- At a closed stage in `U` the entry of the book reads the required subset
using only conditions of the prefix. -/
theorem GuessesAtClosedStages.guess (hb : GuessesAtClosedStages M.carrier b U)
    (hcc : HasAleph2CC M.carrier (full S)) (hs : (full S).P ⊆ Small M.carrier)
    (hG : IsGeneric (full S) G) {Z X : ZFSet.{u}} (hZ : Z ∈ Small M.carrier)
    (hX : X ∈ (finalModel hG).carrier) {P} (hP : ClosureTest M.carrier P) :
    ∃ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧ α ∈ U ∧
      ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := S) α G, ZFSet.pair p z ∈ entry b α := by
  obtain ⟨F, hF, -, β, hβ, hf⟩ := exists_smallName_of_small hcc hs hG
    (trans small_mem hZ) (fun _ hx ↦ small_trans hZ hx) (card_hered hZ) hX
  have hm := trans (M := M.carrier) aleph2In_mem hβ
  have hQ : ClosureTest M.carrier (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, β ∈ j) :=
    .of_bound (R := fun _ j ↦ β ∈ j) (by zfdef) fun _ _ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  obtain ⟨α, hα, hcb, hc, hu, he⟩ := hb F hF _ (hP.and hQ)
  have ho := isOrdinal_aleph2In.mem hα
  obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hcb
  obtain ⟨δ, -, hγδ, -, h⟩ := hc γ hγ
  obtain ⟨j, hj, hβj⟩ := h γ hγδ
  refine ⟨α, hα, hcb, hc.mono fun _ _ h ↦ h.1, hu, ?_⟩
  rw [he]
  exact hf α hα (ho.isTransitive _ (ho.isTransitive _ hj hβj))

end TopologyByExample.Forcing.PartitionForcing
