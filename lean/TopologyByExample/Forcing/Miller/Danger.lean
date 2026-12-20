/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Hits
public import TopologyByExample.Forcing.Miller.ForcesFault
public import TopologyByExample.Forcing.Miller.PrefixBits

/-!
# A criterion for successful approximation at a fixed node

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

variable (a : Site.{u}) (x : ZFSet.{u})

/-- A successor condition predicts an error for a possible value in a
specified continuation. -/
def Danger (s U V l t c : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ z ∈ powersetIn a.M.carrier ZFSet.omega,
    z ⊆ k ∧ a.Hits s i t ∧ Possible a.R x k z c ∧
      ForcesFault a.P U V l i k z (restrict t a.α)

/-- Every further restriction of the successor condition is safe for c. -/
def Safe (s U V l t c : ZFSet.{u}) : Prop :=
  ∀ u ∈ a.Q.P, a.Q.Le u t → ¬ a.Danger x s U V l u c

/-- Densely many extensions avoid errors for the actual continuation. -/
def Quiet (s U V l q : ZFSet.{u}) : Prop :=
  ∀ v ∈ a.R.P, a.R.Le v q → ∃ w ∈ a.R.P, a.R.Le w v ∧
    ¬ a.Danger x s U V l (restrict w a.δ) w

/-- A set of names sufficient for both codes. -/
def pool := subCheckPool a.P (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem pool_mem : a.pool ∈ a.M.carrier :=
  subCheckPool_mem a.P (prod_mem omega_mem omega_mem)

/-- A finite approximation with a threshold at the node s. -/
def Success (s q : ZFSet.{u}) : Prop :=
  ∃ U ∈ a.pool, ∃ V ∈ a.pool, ∃ l ∈ ZFSet.omega, l ≠ ∅ ∧ a.Quiet x s U V l q

variable {a x} {s U V l q v t c : ZFSet.{u}}

theorem Success.mono (h : a.Success x s q) (hv : a.R.Le v q) : a.Success x s v := by
  obtain ⟨U, hU, V, hV, l, hl, hn, hq⟩ := h
  exact ⟨U, hU, V, hV, l, hl, hn, fun _ hw hle ↦ hq _ hw (hle.trans hv)⟩

theorem Danger.mono (h : a.Danger x s U V l t v) (hv : a.R.Le v c) :
    a.Danger x s U V l t c := by
  obtain ⟨i, hi, k, hk, z, hz, hs, hh, ⟨G, hG, hg, hm⟩, hf⟩ := h
  exact ⟨i, hi, k, hk, z, hz, hs, hh, ⟨G, hG, hG.upward hg hv.mem_right hv, hm⟩, hf⟩

end Site

end MillerApprox

end TopologyByExample.Forcing
