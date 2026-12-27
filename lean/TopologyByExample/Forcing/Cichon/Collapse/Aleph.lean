/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Cardinal
public import TopologyByExample.Forcing.Preservation.CCCAlephs

/-!
# Alephs under collapse and ccc forcing

Collapsing a visible ground cardinal preserves its place in the ordering
of all visible cardinals. For the finite alephs the collapse is computed
explicitly. These same parameters still denote the corresponding alephs
after forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

open Cardinal

namespace Hull

variable (s : Hull.{u})

/-- The ordinal representing a visible cardinal in the collapsed ground. -/
def size (κ : Cardinal.{u}) : ZFSet.{u} := s.π κ.ord.toZFSet

theorem size_mem_iff {κ μ : Cardinal.{u}} (hκ : κ.ord.toZFSet ∈ s.carrier) :
    s.size κ ∈ s.size μ ↔ κ < μ := by
  rw [size, size, s.mem_iff hκ, Ordinal.toZFSet_mem_toZFSet_iff, ord_lt_ord]

theorem size_eq_iff {κ μ : Cardinal.{u}} (hκ : κ.ord.toZFSet ∈ s.carrier)
    (hμ : μ.ord.toZFSet ∈ s.carrier) : s.size κ = s.size μ ↔ κ = μ := by
  refine ⟨fun h => ?_, congrArg s.size⟩
  exact ord_injective (Ordinal.toZFSet_injective (s.inj hκ hμ h))

theorem cardSucc {a : ZFSet.{u}} (ha : a ∈ s.carrier)
    (hκ : cardSuccIn Set.univ a ∈ s.carrier) :
    s.π (cardSuccIn Set.univ a) = cardSuccIn s.model.carrier (s.π a) := by
  have hu : a ∈ Set.univ := Set.mem_univ _
  refine eq_cardSuccIn_of_char (s.mem_model ha)
    ((s.ordinal_iff hκ).mpr (isOrdinal_cardSuccIn hu)) ?_ ?_
  · exact fun h => not_hasInjectionIn_cardSuccIn hu ((s.injection_iff hκ ha).mp h)
  intro x hx
  obtain ⟨z, hz, hza, rfl⟩ := s.mem.mp hx
  exact (s.injection_iff hz ha).mpr (hasInjectionIn_of_mem_cardSuccIn hu hza)

/-- Ground cardinal and ordinal computations of the finite alephs agree. -/
theorem size_aleph (hs : ∀ n : ℕ, alephNatIn Set.univ n ∈ s.carrier) (n : ℕ) :
    s.size (ℵ_ (n : Ordinal.{u})) = alephNatIn s.model.carrier n := by
  rw [size, ord_aleph, ← alephNatIn_univ]
  induction n with
  | zero => exact s.omega
  | succ n ih =>
    rw [alephNatIn, s.cardSucc (hs n) (hs (n + 1)), ih, alephNatIn]

end Hull

/-- The collapse and every ccc extension agree on all finite alephs. -/
theorem eventually_aleph :
    ∀ᶠ s in hulls.{u}, ∀ n : ℕ,
      (ℵ_ (n : Ordinal.{u})).ord.toZFSet ∈ s.carrier ∧
      s.size (ℵ_ (n : Ordinal.{u})) = alephNatIn s.model.carrier n ∧
      ∀ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P →
        ∀ G, ∀ hG : IsGeneric P G,
          s.size (ℵ_ (n : Ordinal.{u})) = alephNatIn (s.model.extend P hG).carrier n := by
  filter_upwards [eventually_countable_forall.mpr fun n =>
    eventually_mem (alephNatIn (Set.univ : Set ZFSet.{u}) n)] with s hs n
  refine ⟨?_, s.size_aleph hs n, fun P hp G hG => ?_⟩
  · rw [ord_aleph, ← alephNatIn_univ]
    exact hs n
  rw [ccc_alephNatIn_eq s.model P hp hG n, s.size_aleph hs n]

end TopologyByExample.Forcing.Reflection
