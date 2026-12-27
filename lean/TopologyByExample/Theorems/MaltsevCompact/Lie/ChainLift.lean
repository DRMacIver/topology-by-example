/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integration
public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainScalar

/-!
# Lifting a chain of simple roots to an equivariant map

An integral parameter on a unit chain determines a central element and
a special unitary map that intertwines translation by the scalar with
translation by this element.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

namespace Model

variable {H : Type} [TopologicalSpace H] [Group H] [CompactSpace H]
  (R : Model H ι) {T : Cartan R.group} {m : ℕ}

theorem chain_lift (F : Cartan.Family T (Fin m)) (hc : F.Chain)
    (a : Fin m → ℝ) (ha : F.Integral (F.sum a))
    (hcent : ∀ g ∈ R.group, Commute (rotation (F.sum a).val) g) :
    ∃ (z : Circle) (c : H) (b : specialUnitaryGroup (Fin (m + 1)) ℂ → H),
      z ^ (m + 1) = 1 ∧ R.ρ c = rotation (F.sum a).val ∧ (∀ g, c * g = g * c) ∧
      Continuous b ∧ ∀ U V, V.val = (z : ℂ) • U.val → b V = c * b U := by
  obtain ⟨z, hz, he⟩ := F.scalar_parameter hc a ha
  obtain ⟨b, hcont, hb⟩ :=
    R.lift (F.action hc).continuous_integrate (F.action hc).integrate_mem
  obtain ⟨c, hc'⟩ : ∃ c, R.ρ c = rotation (F.sum a).val :=
    rotation_mem (T.le (F.sum a).property)
  refine ⟨z, c, b, hz, hc', fun g ↦ ?_, hcont, fun U V hv ↦ ?_⟩
  · apply R.inj
    rw [map_mul, map_mul, hc']
    exact hcent _ (R.mem g)
  · apply R.inj
    rw [map_mul, hc', hb, hb, (F.action hc).integrate_scalar U V (Standard.param_herm a)
      (Standard.param_trace a) he hv, F.param_action hc]

end Model

end TopologyByExample.MaltsevCompact.Lie
