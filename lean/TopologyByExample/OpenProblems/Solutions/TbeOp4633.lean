/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.OpenProblems.Solutions.TbeOp1917
import TopologyByExample.OpenProblems.Solutions.TbeOp4634.CardinalFunctions
import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Basic
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Resolution of TBE-OP-4633

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4633

open Set TopologicalSpace Cardinal TopologyByExample TopologyByExample.OpenProblems

instance : SeparableSpace (Ultrafilter ℕ) :=
  ⟨⟨range pure, countable_range _, denseRange_pure⟩⟩

theorem isOpen_singleton_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have : ({pure n} : Set (Ultrafilter ℕ)) = {u | ({n} : Set ℕ) ∈ u} := by
    ext u
    simp only [mem_singleton_iff]
    constructor
    · rintro rfl; simp
    · intro h
      obtain ⟨m, hm, rfl⟩ :=
        Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) (show {n} ∈ u from h)
      rw [mem_singleton_iff.1 hm]
  rw [this]
  exact ultrafilter_isOpen_basic _

theorem topPiCharacter_le : topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀ := by
  refine ciSup_le' fun x => ?_
  have hb : Sapirovskii.IsLocalPiBase x (range fun n : ℕ => ({pure n} : Set (Ultrafilter ℕ))) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact ⟨isOpen_singleton_pure n, singleton_nonempty _⟩
    · intro V hV hxV
      obtain ⟨_, hy, ⟨n, rfl⟩⟩ := denseRange_pure.inter_open_nonempty V hV ⟨x, hxV⟩
      exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.2 hy⟩
  refine (Sapirovskii.topPiCharacterAt_le_mk hb).trans ?_
  exact Cardinal.mk_range_le.trans (by simp)

/-- Verified resolution of TBE-OP-4633. -/
public theorem proved : FrontierMined.PolytopeChStrictPicharLtTightnessCcc := by
  refine ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
    Solutions.TbeOp1917.topCellularity_le_aleph0 _, ?_⟩
  refine topPiCharacter_le.trans_lt (lt_of_not_ge fun h => ?_)
  exact CompactHausdorff.not_countablyTight_ultrafilter_nat
    (Solutions.TbeOp4634.topTightness_le_aleph0_iff.1 h)

end TopologyByExample.OpenProblems.Solutions.TbeOp4633
