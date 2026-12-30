/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Action
public import TopologyByExample.Theorems.HalfLineBridges.Interior

/-!
# Homeomorphisms on quasi-regular spaces with half-line charts

A nonempty chart contains an open line. Quasi-regularity supplies the
closed segment inside this line on which to support motions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bends

variable {Y : Type*} [TopologicalSpace Y] (h : LocalModels.Charts Y (Ici (0 : ℝ)))
    (hq : QuasiRegularSpace Y)

include h hq

/-- Inside some open line, changes of coordinates on closed subintervals extend by the identity. -/
theorem motions [Nonempty Y] : ∃ f : ℝ → Y, IsOpenEmbedding f ∧ ∃ a b : ℝ, a < b ∧
    ∀ c d, a ≤ c → c < d → d ≤ b → IsClosed (f '' Icc c d) ∧
      ∀ e : ℝ ≃o ℝ, e c = c → e d = d → ∃ g : Y ≃ₜ Y,
        (∀ t ∈ Icc c d, g (f t) = f (e t)) ∧ ∀ y ∉ f '' Icc c d, g y = y := by
  obtain ⟨f, hf⟩ := interior_chart h (Classical.arbitrary Y)
  obtain ⟨a, b, hab, hk⟩ := SmallArcs.closed_interval hq hf
  refine ⟨f, hf, a, b, hab, fun c d hc _ hd ↦ ?_⟩
  have hk' := subinterval hf hk hc hd
  exact ⟨hk', fun e he he' ↦ ⟨move hf hk' e he he',
    fun _ ht ↦ move_at hf hk' e he he' ht, fun _ hy ↦ move_outside hf hk' e he he' hy⟩⟩

theorem uncountable [Nonempty Y] : ¬CountableHomeomorphismGroup Y := by
  obtain ⟨f, hf⟩ := interior_chart h (Classical.arbitrary Y)
  obtain ⟨a, b, hab, hk⟩ := SmallArcs.closed_interval hq hf
  exact many hf hk hab

theorem not_abelian [Nonempty Y] : ¬AbelianHomeomorphismGroup Y := by
  obtain ⟨f, hf⟩ := interior_chart h (Classical.arbitrary Y)
  obtain ⟨a, b, hab, hk⟩ := SmallArcs.closed_interval hq hf
  exact independent hf hk hab

theorem not_torsion [Nonempty Y] : ¬TorsionHomeomorphismGroup Y := by
  obtain ⟨f, hf⟩ := interior_chart h (Classical.arbitrary Y)
  obtain ⟨a, b, hab, hk⟩ := SmallArcs.closed_interval hq hf
  exact endless hf hk hab

theorem stabilizers : ∀ x : Y, ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl Y := by
  intro x
  obtain ⟨f, hf⟩ := interior_chart h x
  obtain ⟨a, b, hab, hk⟩ := SmallArcs.closed_interval hq hf
  exact fixing hf hk hab x

end Bends

end TopologyByExample.HalfLineBridges
