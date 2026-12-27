/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactDualAction
public import TopologyByExample.Theorems.Banach.CompactAction.StairAction
import TopologyByExample.Theorems.Banach.CompactAction.EberleinFactor

/-!
# A compact factor of an Eberlein group space

The class of reflexively representable compact actions fails to be
closed under factors. The example even has a Hilbert representation,
and its factor has no Asplund representation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.CompactAction

variable {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X] {a : G → X → X}

/-- Characterization of the catalogue's Eberlein actions via weak-star models. -/
theorem eberlein_iff :
    IsEberleinGSpace a ↔ CompactSpace X ∧ T2Space X ∧ IsContinuousAction a ∧
      HasReflexiveModel a := by
  constructor
  · rintro ⟨V, _, _, hV, h⟩
    obtain ⟨hc, ht, ha, π, α, hα⟩ := repOnBanach_iff.mp h
    exact ⟨hc, ht, ha, V, inferInstance, inferInstance, π, α,
      isReflexive_iff_forall_exists.mpr hV.2, hα⟩
  · rintro ⟨hc, ht, ha, V, _, _, π, α, hV, hα⟩
    exact ⟨V, inferInstance, inferInstance,
      ⟨hV.completeSpace, isReflexive_iff_forall_exists.mp hV⟩,
      repOnBanach_iff.mpr ⟨hc, ht, ha, π, α, hα⟩⟩

/-- Characterization of the catalogue's Radon–Nikodým actions via weak-star models. -/
theorem radonNikodym_iff :
    IsRadonNikodymGSpace a ↔ CompactSpace X ∧ T2Space X ∧ IsContinuousAction a ∧
      HasAsplundModel a := by
  constructor
  · rintro ⟨V, _, _, hV, h⟩
    obtain ⟨hc, ht, ha, π, α, hα⟩ := repOnBanach_iff.mp h
    exact ⟨hc, ht, ha, V, inferInstance, inferInstance, π, α, hV.1, hV.2, hα⟩
  · rintro ⟨hc, ht, ha, V, _, _, π, α, h₁, h₂, hα⟩
    exact ⟨V, inferInstance, inferInstance, ⟨h₁, h₂⟩,
      repOnBanach_iff.mpr ⟨hc, ht, ha, π, α, hα⟩⟩

/-- TBE-OP-1546. A continuous equivariant surjection between compact
Hausdorff actions need not preserve Eberlein representability. -/
theorem op1546 : ¬ MegrelishviliEberleinCompactGSpacesClosedUnderFactors := by
  intro h
  obtain ⟨G, X, Y, _, _, _, _, a, b, q, hg, ht, hx, tx, hy, ty, ha, hm, hb, hq, hs, he, hn⟩ :=
    EberleinFactor.exists_factor
  have hX : IsEberleinGSpace a := eberlein_iff.mpr ⟨hx, tx, ha, hm.hasReflexiveModel⟩
  have hY := h G X Y a b q hg ht hy ty hX hb hq hs he
  exact hn (eberlein_iff.mp hY).2.2.2.hasAsplundModel

end TopologyByExample.OpenProblems.Resolved.CompactAction
