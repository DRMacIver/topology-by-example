/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.LiftProduct
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Vanishing of the abelian coinvariants of the surface kernel

The quotient of the triangle group by its commutators with the
kernel is a perfect central extension of the alternating group.
The signed chain computation forces the extension to be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters

theorem rigid_extension {E : Type*} [Group E] [Group.IsPerfect E] (p : E →* Perm (Fin 17))
    (hp : p.range = G) (hc : p.ker ≤ center E) (q : second.D →* E)
    (h : ∀ x, p (q x) = μ x) {g : E} (hg : p g = 1) : g = 1 := by
  have he := Extension.binary hp hc
  obtain ⟨u, hu⟩ := he.lift a_mem
  have hx : p (q (second.rot 0)) = A := (h _).trans realizes.left
  have hy : p (q (second.rot 1)) = B := (h _).trans realizes.right
  refine no_extension p hp hc u hu (killed_square he hu hx hy ?_ ?_ ?_) hg
  · rw [← map_pow, show second.rot 0 ^ 3 = 1 from second.rot_pow 0, map_one]
  · rw [← map_pow, show second.rot 1 ^ 7 = 1 from second.rot_pow 1, map_one]
  have h₀ : second.rot 2 ^ 13 = 1 := second.rot_pow 2
  rw [rot_two, inv_pow, inv_eq_one] at h₀
  rw [← map_mul, ← map_pow, h₀, map_one]

theorem relative : ⁅(⊤ : Subgroup second.D), μ.ker⁆ = μ.ker := by
  let W := ⁅(⊤ : Subgroup second.D), μ.ker⁆
  have hw : W ≤ μ.ker := commutator_le_right _ _
  let q := QuotientGroup.mk' W
  let p := QuotientGroup.lift W μ hw
  have hp : p.range = G := by
    rw [← range_label]
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective W x
      exact ⟨y, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨q x, rfl⟩
  have hc : p.ker ≤ center (second.D ⧸ W) := by
    intro x hx
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective W x
    have hx' : x ∈ μ.ker := hx
    apply mem_center_iff.mpr
    intro y
    obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective W y
    apply commutatorElement_eq_one_iff_mul_comm.mp
    rw [← map_commutatorElement]
    exact (QuotientGroup.eq_one_iff _).mpr (commutator_mem_commutator (mem_top y) hx')
  refine le_antisymm hw fun x hx ↦ (QuotientGroup.eq_one_iff _).mp ?_
  exact rigid_extension p hp hc q (fun _ ↦ rfl) (g := q x) hx

assert_standard_axioms rigid_extension
assert_standard_axioms relative

end TopologyByExample.TriangleGroups.Trifold
