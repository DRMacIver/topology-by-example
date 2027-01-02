/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.High
public import TopologyByExample.Forcing.Preservation.Protected

/-!
# A symmetric model between two models of ZFC

Use the lower comparison to keep examples from the ground. Use the
upper one to read proofs in a model of full Choice. Both comparisons
can be chosen to agree on a prescribed set and its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric

open TransitiveModel

/-- A symmetric extension and a full extension with a common ground. -/
structure Interval (M : CTM.{u}) where
  /-- The symmetric extension, a model of ZF with dependent choice. -/
  middle : CTMOf.{u} DependentChoiceIn
  /-- The full extension, a model of ZFC. -/
  upper : CTM.{u}
  /-- The symmetric extension adds no short sequences of ground sets. -/
  lower : Agreement M.carrier middle.carrier
  /-- The full extension adds no short sequences of sets in the symmetric extension. -/
  higher : Agreement middle.carrier upper.carrier
  no_choice : ¬ ChoiceIn middle.carrier

namespace Interval

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-- Both extensions agree on the domains needed for a space with this carrier. -/
def Protects (E : Interval M) (X : ZFSet.{u}) : Prop :=
  E.lower.Protects X ∧ E.higher.Protects X

/-- The comparison attached to one high symmetric extension. -/
def ofGeneric (κ : InfiniteCardinalIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (High.forcing κ) G) : Interval M where
  middle := High.model κ hG
  upper := M.extend (High.forcing κ) hG
  lower := High.agreement κ hG (High.system κ)
  higher := ⟨High.side κ, High.sequences_to_full κ hG, (mem_cardSuccIn_iff κ.mem omega_mem
    isOrdinal_omega).mpr (hasInjectionIn_of_subset omega_mem κ.infinite)⟩
  no_choice := High.no_choice κ hG

/-- An explicit bound on the size of the ground power set suffices for
every generic filter on the same forcing. -/
theorem protects_of_bound (hx : X ∈ M.carrier) {κ : InfiniteCardinalIn M.carrier}
    (hi : HasInjectionIn M.carrier (powersetIn M.carrier X) κ.val)
    {G : Set ZFSet.{u}} (hg : IsGeneric (High.forcing κ) G) :
    (ofGeneric (M := M) κ hg).Protects X := by
  have hp := powersetIn_mem hx
  let E := ofGeneric (M := M) κ hg
  have hk := mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1
  have h : E.lower.Protects X := Agreement.protects_of_parts hx ⟨hp, κ.val, hk, hi⟩
  refine ⟨h, Agreement.protects_of_parts (E.lower.subset hx) ?_⟩
  rw [h.carrier.powerset]
  exact ⟨E.lower.subset hp, κ.val, hk, hi.mono E.lower.subset⟩

/-- Protect one ground set, or a whole family by taking its union. -/
theorem exists_protecting (hx : X ∈ M.carrier) : ∃ E : Interval M, E.Protects X := by
  obtain ⟨κ, hi⟩ := InfiniteCardinalIn.exists_above (powersetIn_mem hx)
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (High.forcing κ)
    (High.forcing κ).one_mem_P
  exact ⟨_, protects_of_bound hx hi hg⟩

theorem Protects.of_injection {E : Interval M} {Y : ZFSet.{u}} (h : E.Protects X)
    (hy : Y ∈ M.carrier) (hi : HasInjectionIn M.carrier Y X) : E.Protects Y :=
  ⟨h.1.of_injection hy hi, h.2.of_injection (E.lower.subset hy) (hi.mono E.lower.subset)⟩

theorem Protects.of_subset {E : Interval M} {Y : ZFSet.{u}} (h : E.Protects X)
    (hy : Y ∈ M.carrier) (hs : Y ⊆ X) : E.Protects Y :=
  ⟨h.1.of_subset hy hs, h.2.of_subset (E.lower.subset hy) hs⟩

theorem Protects.left {E : Interval M} {Y : ZFSet.{u}} (hx : X ∈ M.carrier)
    (h : E.Protects (X ∪ Y)) : E.Protects X :=
  h.of_subset hx fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)

theorem Protects.right {E : Interval M} {Y : ZFSet.{u}} (hy : Y ∈ M.carrier)
    (h : E.Protects (X ∪ Y)) : E.Protects Y :=
  h.of_subset hy fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)

theorem ch (E : Interval M) (hc : CHIn M.carrier) :
    CHIn E.middle.carrier ∧ CHIn E.upper.carrier :=
  ⟨E.lower.ch_up hc, E.higher.ch_up (E.lower.ch_up hc)⟩

end Interval

end TopologyByExample.Forcing.Symmetric
