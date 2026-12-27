/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.ToAlephOne
public import TopologyByExample.Forcing.Model.Countable

/-!
# Forcing the continuum hypothesis

The poset of countable partial functions from `ω₁` to the power set of `ω` is countably closed and
adds a surjection, so the continuum hypothesis holds in the extension. Hence it holds in some
countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The `σ`-closed forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)`, ordered by
reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M :=
  collOmega1Poset M (powersetIn M ZFSet.omega) (powersetIn_mem omega_mem)

theorem mem_collapsePoset_P {p : ZFSet.{u}} :
    p ∈ (collapsePoset M).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) (powersetIn M ZFSet.omega) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_collOmega1Poset_P (powersetIn_mem omega_mem)

theorem collapsePoset_le_iff {p q : ZFSet.{u}} :
    (collapsePoset M).Le p q ↔
      p ∈ (collapsePoset M).P ∧ q ∈ (collapsePoset M).P ∧ q ⊆ p :=
  collOmega1Poset_le_iff (powersetIn_mem omega_mem)

/-- `collapsePoset M` is `σ`-closed in `M`: the union of any descending `ω`-sequence of countable
partial functions is a countable partial function extending all of them. -/
theorem collapsePoset_isSigmaClosed : IsSigmaClosed M (collapsePoset M) :=
  collOmega1Poset_isSigmaClosed (powersetIn_mem omega_mem)

/-- **Consistency of `CH` via `σ`-closed collapse forcing:** forcing with `collapsePoset M.carrier`
over any countable transitive model `M` produces a generic extension `M[G]` satisfying `CH`. -/
theorem collapsePoset_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapsePoset M.carrier) G) :
    CHIn (M.extend (collapsePoset M.carrier) hG).carrier := by
  unfold CHIn
  rw [sigmaClosed_powersetIn_omega_eq M _ collapsePoset_isSigmaClosed hG,
    sigmaClosed_aleph1In_eq M _ collapsePoset_isSigmaClosed hG]
  exact collOmega1Poset_hasInjectionIn M (powersetIn_mem omega_mem) hG

/-- Every countable transitive model of ZFC has a generic extension in which `CH` holds. -/
theorem exists_extension_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      CHIn (M.extend poset hG).carrier :=
  let ⟨G, hG, _⟩ := exists_generic M (collapsePoset M.carrier) (collapsePoset M.carrier).one_mem_P
  ⟨_, G, hG, collapsePoset_CH M hG⟩

end TopologyByExample.Forcing
