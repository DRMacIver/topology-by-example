/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.OldParts
public import TopologyByExample.Forcing.Internal.Compacta.SmallSets
public import TopologyByExample.Forcing.Preservation.Choice

/-!
# Reductions that use Choice in an upper model

A reduction to spaces of size at most the continuum can use a model of
Choice above the test model. This includes the case when the two models
are identical. Both the ground and the symmetric extension have such a
comparison, using the same bound on the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An identity comparison with a bound chosen large enough for a given set. -/
theorem Agreement.identity {M : Set ZFSet.{u}} [TransitiveModel M]
    {D : ZFSet.{u}} (hd : D ∈ M) : ∃ e : Agreement M M, e.Protects D := by
  have hp := powersetIn_mem hd
  obtain ⟨κ, hi⟩ := InfiniteCardinalIn.exists_above hp
  have hw := (mem_cardSuccIn_iff κ.mem omega_mem isOrdinal_omega).mpr
    (hasInjectionIn_of_subset omega_mem κ.infinite)
  let e : Agreement M M :=
    ⟨_, ⟨cardSuccIn_mem κ.mem, Set.Subset.refl M, fun _ _ hf _ ↦ hf⟩, hw⟩
  exact ⟨e, protects_of_parts hd ⟨hp, κ.val, mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1, hi⟩⟩

namespace Internal

variable {P : ZFProperty.{u}}

/-- A size bound which can be read in either model of a comparison. -/
structure TestBound where
  /-- The bound as computed in each model. -/
  val (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u}
  mem {M : Set ZFSet.{u}} [TransitiveZF M] : val M ∈ M
  same {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {e : Agreement M N} :
    e.Protects (val M) → val N = val M

/-- Test on spaces of size at most the continuum. -/
noncomputable def TestBound.reals : TestBound.{u} where
  val M _ := powersetIn M ZFSet.omega
  mem := powersetIn_mem omega_mem
  same {_ _ _ _ e} _ := e.reals

/-- The assertion reduces to bounded tests whenever a sufficiently close
upper model has Choice. -/
def SpaceLaw.Reduces (L : SpaceLaw P) (d : TestBound.{u}) : Prop :=
  ∀ {M N} [TransitiveZF M] [TransitiveModel N] {e : Agreement M N},
    e.Protects (d.val M) → L.Tests M (d.val M) → P M

namespace SpaceLaw.Reduces

variable {L : SpaceLaw P} {d : TestBound.{u}} (r : L.Reduces d)
include r

theorem of_tests {M : Set ZFSet.{u}} [TransitiveModel M]
    (hp : L.Tests M (d.val M)) : P M := by
  obtain ⟨_, h⟩ := Agreement.identity (d.mem (M := M))
  exact r h hp

theorem agrees {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveModel N]
    {e : Agreement M N} (h : e.Protects (d.val M)) : P N ↔ P M :=
  L.compare h (d.same h) (r h) r.of_tests

theorem middle {G : CTM.{u}} {E : Symmetric.Interval G}
    (h : E.Protects (d.val G.carrier)) : P E.middle.carrier ↔ P G.carrier := by
  have he : E.higher.Protects (d.val E.middle.carrier) := (d.same h.1).symm ▸ h.2
  exact L.compare h.1 (d.same h.1) r.of_tests (r he)

end SpaceLaw.Reduces

end Internal

end TopologyByExample.Forcing
