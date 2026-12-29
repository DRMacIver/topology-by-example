/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Character
public import TopologyByExample.Spaces.MarkedTriangle.Derived

/-!
# Relative commutators for the marked label map

Force the kernel of the label map to become central by quotienting
out its commutators with the whole group. The test using the first
rotation shows that this central kernel misses the derived group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Marked

theorem relative :
    commutator H ⊓ markedLabels.ker ≤ ⁅(⊤ : Subgroup H), markedLabels.ker⁆ := by
  let N := ⁅(⊤ : Subgroup H), markedLabels.ker⁆
  let p := QuotientGroup.mk' N
  let q := QuotientGroup.lift N markedLabels (commutator_le_right _ _)
  have hp (x : H) : q (p x) = markedLabels x := rfl
  have hq : q.range = Letters.G := by
    rw [← range_marked]
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective N x
      exact ⟨x, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨p x, rfl⟩
  have hc : q.ker ≤ center (H ⧸ N) := by
    intro x hx
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective N x
    have hx' : x ∈ markedLabels.ker := hx
    apply mem_center_iff.mpr
    intro y
    obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective N y
    apply commutatorElement_eq_one_iff_mul_comm.mp
    rw [← map_commutatorElement]
    exact (QuotientGroup.eq_one_iff _).mpr (commutator_mem_commutator (mem_top _) hx')
  have image {x : H} (hx : x ∈ commutator H) : p x ∈ commutator (H ⧸ N) := by
    rw [← map_commutator_of_surjective (QuotientGroup.mk'_surjective N)]
    exact ⟨x, hx, rfl⟩
  intro x hx
  apply (QuotientGroup.eq_one_iff x).mp
  exact derived_kernel q hq hc (p firstTurn) ((hp _).trans firstTurn_labels)
    (by rw [← map_pow, firstTurn_sq, map_one]) (image firstTurn_mem) (x := p x) hx.2 (image hx.1)

end TopologyByExample.TriangleGroups.Marked
