/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Naturals

/-!
# Quantifiers over the natural numbers of a model

A quantifier over the elements of `ω` is a quantifier over the natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {P : ZFSet.{u} → Prop}

theorem forall_mem_omega : (∀ x ∈ ZFSet.omega, P x) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact h n⟩

theorem exists_mem_omega : (∃ x ∈ ZFSet.omega, P x) ↔ ∃ n : ℕ, P (zfNat n) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, h⟩, fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

end TopologyByExample.Forcing
