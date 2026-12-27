/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.MatrixLift
public import TopologyByExample.Theorems.CompactUnitaryKernel

/-!
# Centralizers in compact connected groups

The representatives that centralize a closed normal subgroup modulo a
unitary kernel form a closed subset of each coset. Finite intersections
contain such a set, and the kernels separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open CompactGroup

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [ConnectedSpace G] [T2Space G]

/-- Every coset of a closed normal subgroup of a compact connected group meets
its centralizer. -/
theorem centralizer_lift (K : Subgroup G) [K.Normal] (hk : IsClosed (K : Set G))
    (g : G) : ∃ k ∈ K, ∀ b ∈ K, b * (g * k) = g * k * b := by
  let S := {N : Subgroup G // UnitaryKernel N}
  let : Nonempty S := ⟨⟨⊤, .top⟩⟩
  let e (k b : G) := (b * (g * k))⁻¹ * (g * k * b)
  let T (N : S) := (K : Set G) ∩ ⋂ b : K, {k | e k b ∈ N.val}
  have hdir : Directed (· ⊇ ·) T := by
    intro i j
    refine ⟨⟨i.val ⊓ j.val, i.property.inf j.property⟩, ?_, ?_⟩
    · exact fun k h ↦ ⟨h.1, mem_iInter.mpr fun b ↦ (mem_iInter.mp h.2 b).1⟩
    · exact fun k h ↦ ⟨h.1, mem_iInter.mpr fun b ↦ (mem_iInter.mp h.2 b).2⟩
  have hne (i : S) : (T i).Nonempty := by
    obtain ⟨n, _, _, ρ, hc, he⟩ := i.property
    obtain ⟨k, h, hm⟩ := matrix_lift hc K hk g
    refine ⟨k, h, mem_iInter.mpr fun b ↦ ?_⟩
    change e k b ∈ i.val
    rw [← he, MonoidHom.mem_ker]
    unfold e
    rw [map_mul, map_inv, map_mul, map_mul ρ _ (b : G), hm b b.property, inv_mul_cancel]
  have hcl (i : S) : IsClosed (T i) := by
    refine hk.inter (isClosed_iInter fun b ↦ i.property.isClosed.preimage
      (show Continuous fun k ↦ e k b by unfold e; fun_prop))
  obtain ⟨k, h⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    T hdir hne (fun i ↦ (hcl i).isCompact) hcl
  have ht := mem_iInter.mp h
  refine ⟨k, (ht ⟨⊤, .top⟩).1, fun b hb ↦ ?_⟩
  by_contra hne'
  have h₁ : e k b ≠ 1 := mt inv_mul_eq_one.mp hne'
  obtain ⟨N, hn, he⟩ := UnitaryKernel.exists_mem_nhds
    (compl_singleton_mem_nhds (Ne.symm h₁))
  exact he (mem_iInter.mp (ht ⟨N, hn⟩).2 ⟨b, hb⟩) rfl

end TopologyByExample.HereditaryNss
