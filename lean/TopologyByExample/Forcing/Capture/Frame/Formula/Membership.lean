/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Terms

/-!
# Defining a uniform term by membership

Once we know an operation takes values in the model it suffices to
define membership, with no restriction on the number of arguments.
The graph of the operation follows by extensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel

open TreePoset

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Uniformity of equality from a test for the members of the right-hand side. -/
theorem eq_of_mem (hs : Term s)
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] ρ, (∀ i, ρ i ∈ V) → t V ρ ∈ V)
    (h : Uniform fun V _ ρ ↦ ρ 0 ∈ t V (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ s V ρ = t V ρ := by
  have he : Uniform fun V _ ρ ↦ ∀ x ∈ V, x ∈ s V ρ ↔ x ∈ t V ρ :=
    all ((mem (.var 0) hs.shift).iff h)
  refine he.of_iff fun V _ ρ hρ ↦ ⟨fun hh ↦ ?_, fun e _ _ ↦ e ▸ Iff.rfl⟩
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (hh x (trans (hs.mem V ρ hρ) hx)).mp hx,
    fun hx ↦ (hh x (trans (hm V ρ hρ) hx)).mpr hx⟩

/-- The first variable in the membership test denotes the proposed member. -/
theorem Term.of_mem
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] ρ, (∀ i, ρ i ∈ V) → t V ρ ∈ V)
    (h : Uniform fun V _ ρ ↦ ρ 0 ∈ t V (fun i ↦ ρ (i + 1))) : Term t :=
  ⟨hm, eq_of_mem (t := fun V _ ρ ↦ t V (fun i ↦ ρ (i + 1))) (.var 0)
    (fun V _ _ hρ ↦ hm V _ fun i ↦ hρ (i + 1))
    (h.reindex (fun | 0 => 0 | i + 1 => i + 2))⟩

end TopologyByExample.Forcing.CaptureFormula
