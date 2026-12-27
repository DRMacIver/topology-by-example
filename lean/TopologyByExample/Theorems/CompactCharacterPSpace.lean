/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountableType
import Mathlib.Tactic.TypeStar

/-!
# A compact witness of countable character in a P-space

In a P-space a compact witness has compact open saturation. If singletons
are closed the saturation is finite and its points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HasCompactSetOfCountableCharacter

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- A compact witness of countable character in a P-space can be taken open. -/
theorem iff_compact_open : HasCompactSetOfCountableCharacter X ↔
    ∃ U : Set X, U.Nonempty ∧ IsCompact U ∧ IsOpen U := by
  refine ⟨?_, fun ⟨_, hn, hk, ho⟩ ↦ of_compact_open hn hk ho⟩
  rintro ⟨K, hn, hk, hb⟩
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  refine ⟨saturation K, hn.mono (subset_saturation K), IsCompact.saturation hk, ?_⟩
  have he : saturation K = ⋂ n, B n := by
    refine subset_antisymm (subset_iInter fun n _ hy ↦ hy _ (ho n)) ?_
    intro y hy V hv
    obtain ⟨n, -, hn⟩ := hh.toHasBasis.mem_iff.mp (hv.1.mem_nhdsSet.mpr hv.2)
    exact hn (mem_iInter.mp hy n)
  rw [he]
  exact PSpace.isOpen_iInter B fun n ↦ (ho n).1

/-- In a T₁ P-space a nonempty compact witness yields an isolated point. -/
theorem isolated [T1Space X] (h : HasCompactSetOfCountableCharacter X) :
    HasIsolatedPoint X := by
  obtain ⟨U, ⟨x, hx⟩, hk, ho⟩ := iff_compact_open.mp h
  have : CompactSpace U := isCompact_iff_compactSpace.mp hk
  have : Finite U := PSpace.finite_of_countablyCompactSpace
  have hc : IsClosed (U \ {x}) := (U.toFinite.sdiff).isClosed
  refine ⟨x, ?_⟩
  convert ho.sdiff hc using 1
  ext y
  by_cases hy : y = x <;> simp [hy, hx]

end TopologyByExample.HasCompactSetOfCountableCharacter
