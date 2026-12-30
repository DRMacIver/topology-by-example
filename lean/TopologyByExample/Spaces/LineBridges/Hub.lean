/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Earring

/-!
# Approaching the common point of the Hawaiian earring

The two ends of any line go to the point at infinity in the
one-point compactification. They still do so after adding bridges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- The common point of the circles. -/
def hub : Space := row.base (HomeoGroups.earringHomeomorph OnePoint.infty)

/-- Ordinary real coordinates in the punctured circles. -/
def old (m : ℕ) (t : ℝ) : Space := row.base (coord (m, t))

/-- The nth bridge. -/
def link (n : ℕ) : Space := row.joint ((), n)

theorem old_cases (y : HawaiianEarring) :
    row.base y = hub ∨ ∃ m t, row.base y = old m t := by
  obtain ⟨p, rfl⟩ := HomeoGroups.earringHomeomorph.surjective y
  induction p using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe p => exact Or.inr ⟨p.1, p.2, rfl⟩

theorem old_eq {m k : ℕ} {t u : ℝ} (h : old m t = old k u) : m = k ∧ t = u :=
  Prod.mk.inj (coord_open.injective (row.base_injective h))

theorem old_ne (m : ℕ) (t : ℝ) : old m t ≠ hub := by
  intro h
  exact OnePoint.coe_ne_infty (m, t)
    (HomeoGroups.earringHomeomorph.injective (row.base_injective h))

theorem old_continuous (m : ℕ) : Continuous (old m) :=
  row.open_base.continuous.comp (coord_open.comp (line_open m)).continuous

/-- Escape in either direction leads to the common point. -/
theorem to_hub (m : ℕ) : Tendsto (old m) (cocompact ℝ) (𝓝 hub) := by
  have hc : IsClosedEmbedding (fun t : ℝ ↦ (m, t)) := by
    refine ⟨(line_open m).isEmbedding, ?_⟩
    have e : range (fun t : ℝ ↦ (m, t)) = Prod.fst ⁻¹' {m} := by
      ext ⟨k, t⟩
      constructor
      · rintro ⟨u, e⟩
        exact (congrArg Prod.fst e).symm
      intro h
      exact ⟨t, Prod.ext (show k = m from h).symm rfl⟩
    rw [e]
    exact isClosed_singleton.preimage continuous_fst
  have ht := OnePoint.tendsto_coe_infty.comp
    (hc.tendsto_cocompact.mono_right cocompact_le_coclosedCompact)
  exact (row.open_base.continuous.tendsto _).comp
    ((HomeoGroups.earringHomeomorph.continuous.tendsto _).comp ht)

end BridgedEarring

end TopologyByExample.LineBridges
