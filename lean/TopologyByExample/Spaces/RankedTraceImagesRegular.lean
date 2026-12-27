/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEnvelope
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.CutPoints

/-!
# The identity onto the real line

Metric images descend to the real line. Removing any one point disconnects the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem submetrizable : SubmetrizableSpace (Space r) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_out out.injective

theorem projective : ProjectivelySigmaCompact (Space r) := by
  intro Y _ _ _ f hf hs
  have hc := isSigmaCompact_range (descend hf)
  rwa [(hs.comp out.symm.surjective).range_eq, isSigmaCompact_univ_iff] at hc

theorem cut : CutPointSpace (Space r) := by
  have := connected (r := r)
  refine ⟨fun p h ↦ ?_⟩
  have hi := h.image out continuous_out.continuousOn
  obtain ⟨a, ha⟩ := exists_lt (out p)
  obtain ⟨b, hb⟩ := exists_gt (out p)
  have hleft : a ∈ out '' ({p}ᶜ : Set (Space r)) :=
    ⟨out.symm a, fun h ↦ ha.ne (congrArg out (show out.symm a = p from h)), rfl⟩
  have hright : b ∈ out '' ({p}ᶜ : Set (Space r)) :=
    ⟨out.symm b, fun h ↦ hb.ne' (congrArg out (show out.symm b = p from h)), rfl⟩
  obtain ⟨x, hx, he⟩ := hi.Icc_subset hleft hright (show out p ∈ Icc a b from ⟨ha.le, hb.le⟩)
  exact hx (out.injective he)

end TopologyByExample.RankedTrace
