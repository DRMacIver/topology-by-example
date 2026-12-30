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
