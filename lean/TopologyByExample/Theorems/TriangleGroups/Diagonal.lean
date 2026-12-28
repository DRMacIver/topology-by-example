/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.FibreMap
import Mathlib.Tactic.Group

/-!
# The diagonal form over the identity

For an endomorphism over the identity the point stabilizer argument
forces each restriction to use its own input coordinate. Transitivity
forces the choice between the trivial and inner cases to be uniform.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

variable (f : G →* G) (hb : base f = MonoidHom.id _)

include hb

theorem uniform (j) : entry f j = 1 ↔ entry f 1 = 1 := by
  obtain ⟨g, hg⟩ := transitive j
  have h (x) := skew_equivariance f 1 g x
  simp only [hb, MonoidHom.id_apply, Equiv.Perm.inv_eq_iff_eq.mpr hg.symm] at h
  constructor
  · intro he
    apply MonoidHom.ext
    intro y
    obtain ⟨x, rfl⟩ := (φ g).surjective y
    rw [h, he, MonoidHom.one_apply, mul_one, mul_inv_cancel, MonoidHom.one_apply]
  · intro he
    apply MonoidHom.ext
    intro x
    have hh := h x
    rw [he, MonoidHom.one_apply, eq_comm, mul_inv_eq_one, mul_eq_left] at hh
    exact hh

theorem entry_diagonal (j : Fin 17) (x) :
    entry f j x = entry f j (slot j (x j)) := by
  let ev : N →* Gamma := {
    toFun := fun v ↦ v j
    map_one' := rfl
    map_mul' := fun _ _ ↦ rfl }
  let a := ((entry f j).comp (slot j)).comp ev
  suffices h : entry f j = a from DFunLike.congr_fun h x
  apply entry_ext
  intro i
  apply MonoidHom.ext
  intro y
  change _ = entry f j (slot j (slot i y j))
  rw [slot_apply]
  by_cases hi : i = j
  · subst i; rw [ite_eq_left rfl]; rfl
  rw [ite_eq_right (Ne.symm hi), map_one, map_one, off_diagonal f hb i j hi]
  rfl

theorem all_inner (h : entry f 1 ≠ 1) :
    ∃ a : N, ∀ x : N, f (inl x) = inl (a * x * a⁻¹) := by
  have he (j : Fin 17) : ∃ u, ∀ z, entry f j (slot j z) = u * z * u⁻¹ := by
    rcases Letters.trivial_or_inner ((entry f j).comp (slot j)) with h' | h'
    · exfalso
      apply h
      apply (uniform f hb j).mp
      apply MonoidHom.ext
      intro x
      rw [entry_diagonal f hb j x]
      exact DFunLike.congr_fun h' (x j)
    exact h'
  choose a ha using he
  refine ⟨a, fun x ↦ SemidirectProduct.ext (funext fun j ↦ ?_) (normal _ _)⟩
  exact (entry_diagonal f hb j x).trans (ha _ _)

end PermutedPower

end TopologyByExample.TriangleGroups
