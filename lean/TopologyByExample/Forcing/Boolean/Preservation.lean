/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Boolean.Joint.ConeExtension
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Old antichains in forcing extensions

If two models have the same first uncountable ordinal, countability of
old sets is absolute. In particular an old uncountable antichain remains
uncountable, even if the new model has more subsets of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


variable {V W U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  [TransitiveModel U] {P : ForcingPoset V} {X : ZFSet.{u}}

/-- Old sets have the same countability in extensions with the same `ω₁`. -/
theorem isCountableIn_iff_of_aleph1In_eq (hs : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (hx : X ∈ V) : IsCountableIn W X ↔ IsCountableIn V X := by
  constructor
  · intro hc
    by_contra hn
    obtain ⟨f, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hx hn
    refine not_isCountableIn_aleph1In (M := W) ?_
    rw [ho]
    exact hasInjectionIn_trans (hs aleph1In_mem) (hs hx) omega_mem ⟨f, hs hf, hi⟩ hc
  · rintro ⟨f, hf, hi⟩
    exact ⟨f, hs hf, hi⟩

/-- The chain condition descends along an extension preserving `ω₁`. -/
theorem HasCCC.of_lift {hs : V ⊆ W} (h : HasCCC W (P.lift hs))
    (ho : aleph1In W = aleph1In V) : HasCCC V P :=
  fun _ ha ht ↦ (isCountableIn_iff_of_aleph1In_eq hs ho ha).mp (h _ (hs ha) ht)

namespace ForcingPoset

/-- The larger model contains an uncountable antichain of the original order.
Bundling inclusion lets us quantify over extensions without mentioning a
particular presentation of the extension. -/
def FailsCCCIn (P : ForcingPoset V) (W : Set ZFSet.{u}) [TransitiveModel W] : Prop :=
  ∃ hs : V ⊆ W, ¬ HasCCC W (P.lift hs)

theorem failsCCCIn_iff (hs : V ⊆ W) : P.FailsCCCIn W ↔ ¬ HasCCC W (P.lift hs) :=
  ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨hs, h⟩⟩

theorem FailsCCCIn.mono (h : P.FailsCCCIn W) (hs : W ⊆ U)
    (ho : aleph1In U = aleph1In W) : P.FailsCCCIn U := by
  obtain ⟨h₀, hn⟩ := h
  exact ⟨h₀.trans hs, fun hc ↦ hn (HasCCC.of_lift (P := P.lift h₀) (hs := hs) hc ho)⟩

/-- Universal statements about extensions below a condition can be proved
by forcing with the cone, and conversely. -/
theorem forall_below_iff {M : CTM.{u}} {Q : ForcingPoset M.carrier} {p : ZFSet.{u}}
    (hp : p ∈ Q.P) (R : CTM.{u} → Prop) :
    (∀ G, ∀ hg : IsGeneric (Q.below hp) G, R (M.extend _ hg)) ↔
      ∀ H, ∀ hh : IsGeneric Q H, p ∈ H → R (M.extend _ hh) := by
  constructor
  · intro h H hh he
    rw [← extend_belowTrace hp hh he]
    exact h _ _
  · intro h G hg
    rw [extend_belowLift hp hg]
    exact h _ _ (belowLift_mem hp hg)

end ForcingPoset

end TopologyByExample.Forcing
