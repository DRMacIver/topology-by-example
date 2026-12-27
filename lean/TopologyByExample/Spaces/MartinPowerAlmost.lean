/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# An empty-interior Gδ in every infinite power

Forbid a single point at each of countably many coordinates.
Every nonempty open box leaves one of those coordinates free.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

theorem no_almost {I X : Type} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] [Infinite I] : ¬AlmostPSpace (I → X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let r := Infinite.natEmbedding I
  let D (n : ℕ) := {x : I → X | x (r n) ≠ b}
  have ho (n) : IsOpen (D n) := isOpen_compl_singleton.preimage (continuous_apply _)
  intro h
  obtain ⟨x, hx⟩ := h (⋂ n, D n) (IsGδ.iInter_of_isOpen ho)
    ⟨fun _ ↦ a, mem_iInter.mpr fun _ ↦ hab⟩
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp isOpen_interior _ hx
  obtain ⟨n, hn⟩ := (F.finite_toSet.preimage r.injective.injOn).exists_notMem
  have hy : update x (r n) b ∈ interior (⋂ n, D n) := by
    apply hs
    intro i hi
    rw [update_of_ne (show i ≠ r n from fun he ↦ hn (show r n ∈ F from he ▸ hi))]
    exact (hu _ hi).2
  exact (show update x (r n) b (r n) ≠ b from mem_iInter.mp (interior_subset hy) n)
    (update_self _ _ _)

theorem split_no_almost (A : SplitSet) (I : Type) [Infinite I] :
    ¬AlmostPSpace (I → A.Point) := by
  have := A.nontrivial
  exact no_almost

end TopologyByExample.MartinPower
