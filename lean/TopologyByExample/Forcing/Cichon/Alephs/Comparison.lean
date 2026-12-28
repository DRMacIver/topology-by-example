/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Indices
public import TopologyByExample.Forcing.Cichon.Alephs.Levels
public import TopologyByExample.Forcing.Cichon.Maximum.Exact
public import TopologyByExample.Forcing.Cichon.Shift.Continuum
public import TopologyByExample.Forcing.Cichon.Shift.Ground

/-!
# The interpretation of finite indices in the two ground models

The first uncountable cardinal is unchanged. Every higher level
starts strictly above the old continuum and becomes the corresponding
finite aleph in the new ground. All formulas name the same ordinals
before and after subsequent ccc extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Cardinal Thinning Filter Reflection

namespace Indices

/-- Realise the ten positions using alephs of the indicated model. -/
def values (M : Set ZFSet.{u}) [TransitiveModel M] (r : Indices) : Fin 10 → ZFSet.{u} :=
  fun i => alephNatIn M (r.label i)

theorem gaps (M : Set ZFSet.{u}) [TransitiveModel M] (r : Indices) :
    Gaps (values M r) r.pattern := by
  intro i
  split
  next h => exact alephNatIn_mem_of_lt ((r.pattern_iff i).mp h)
  next h =>
    have he : r.label i.castSucc = r.label i.succ :=
      le_antisymm (r.mono Fin.castSucc_lt_succ.le) (not_lt.mp (mt (r.pattern_iff i).mpr h))
    exact congrArg (alephNatIn M) he

theorem values_ccc (M : CTM.{u}) (r : Indices) {P : ForcingPoset M.carrier}
    (hp : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
    values (M.extend P hg).carrier r = values M.carrier r :=
  funext fun _ => ccc_alephNatIn_eq M P hp hg _

/-- Conditions on the ground used in the transfer of the finite aleph indices. -/
structure Comparison (s : Hull.{u}) : Prop where
  /-- The old continuum. -/
  continuum : ContinuumIn s.model.carrier (s.size 𝔠)
  /-- The collapsed ordinal is uncountable in the old model. -/
  uncountable : ZFSet.omega ∈ s.size 𝔠
  /-- The first level is the old first uncountable cardinal. -/
  one : s.size ℵ₁ = aleph1In s.model.carrier
  /-- Higher levels are strictly above the old continuum. -/
  higher : ∀ n, s.size 𝔠 ∈ s.size (level (n + 2))
  /-- All levels take their intended places after the collapse. -/
  after : ∀ H, ∀ hh : IsGeneric (collapsePoset s.model.carrier) H, ∀ n : ℕ, 1 ≤ n →
    s.size (level n) = alephNatIn (s.model.extend _ hh).carrier n

theorem eventually_comparison : ∀ᶠ s in hulls.{u}, Comparison s := by
  filter_upwards [eventually_continuum, eventually_successors 𝔠, eventually_aleph]
    with s hc hs ha
  have ho : s.size ℵ₁ = aleph1In s.model.carrier := by
    simpa only [Nat.cast_one, alephNatIn_one] using (ha 1).2.1
  refine ⟨hc.2.1, hc.2.2, ho, fun n => (s.size_mem_iff hc.1).mpr (above n), ?_⟩
  rintro H hh (_ | _ | n) hn
  · contradiction
  · exact ho.trans (sigmaClosed_aleph1In_eq s.model _ collapsePoset_isSigmaClosed hh).symm
  · exact (hs (n + 1)).trans (hc.2.1.renumber hc.2.2 hh n)

theorem Comparison.away {s : Hull.{u}} (h : Comparison s) (n : ℕ) (hn : 1 ≤ n) :
    s.size (level n) = aleph1In s.model.carrier ∨ s.size 𝔠 ∈ s.size (level n) := by
  match n with
  | 0 => contradiction
  | 1 => exact Or.inl h.one
  | n + 2 => exact Or.inr (h.higher n)

end Indices

end TopologyByExample.Forcing.Cichon
