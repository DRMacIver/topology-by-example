/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Principle
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic

/-!
# The condition on the omitted point

Every countable relation must have a suitable refinement belonging to
the omitted ultrafilter. This condition survives the countably closed
preparation. The thinning condition itself reflects down to intermediate
models with the same reals and first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows

/-- The omitted ultrafilter is free and contains a suitable refinement for
every countable relation. -/
def Guard (V : Set ZFSet.{u}) [TransitiveModel V] (B R k z : ZFSet.{u}) : Prop :=
  (∀ A ∈ z, A ∈ realsIn V ∧ ∀ m ∈ ZFSet.omega, ∃ n ∈ A, m ∈ n) ∧
  ∀ d ∈ V, d ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → IsCountableIn V d →
    ∃ r ∈ z, Refines V B R k d r

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {B R k z : ZFSet.{u}} {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

theorem Thinnable.reflect (h : Thinnable W B R) (hs : V ⊆ W)
    (ho : aleph1In W = aleph1In V) (hr : realsIn W = realsIn V) : Thinnable V B R := by
  intro k hk hu d hd hd' hc
  obtain ⟨f, hf, hfi⟩ := hc
  have hh : IsCountableIn W d := ⟨f, hs hf, hfi⟩
  have hp := h k (hs hk) (by rw [ho, hr]; exact hu) d (hs hd) (by rw [ho]; exact hd') hh
  unfold Refines Covers at hp
  rw [hr, ho] at hp
  exact hp

theorem Guard.extend (h : Guard M.carrier B R k z) (hc : IsCountablyClosedIn M.carrier P)
    (hG : IsGeneric P G) : Guard (M.extend _ hG).carrier B R k z := by
  have ho := countablyClosed_aleph1In_eq M P hc hG
  have hr : realsIn (M.extend _ hG).carrier = realsIn M.carrier :=
    countablyClosed_powersetIn_omega_eq M P hc hG
  refine ⟨by rw [hr]; exact h.1, fun d hd hs hcnt ↦ ?_⟩
  rw [ho] at hs
  obtain ⟨hd', hc'⟩ := CapturePatterns.old_countable hc hG
    (prod_mem aleph1In_mem aleph1In_mem) hd hs hcnt
  unfold Refines Covers
  rw [hr, ho]
  exact h.2 _ hd' hs hc'

end TopologyByExample.Forcing.Tracked.Selections
