/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Cardinalities of the fibres

A countable modification leaves the size of each uncountable fibre
unchanged. Bijections on fibres combine into a permutation of the
coordinate set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinal

variable {X I : Type}

/-- Each fibre of the projection has size equal to that of the second factor. -/
theorem base_fibre (a : X) : #{i : X × I // i.1 = a} = #I := by
  apply Cardinal.mk_congr
  exact ⟨fun i ↦ i.val.2, fun j ↦ ⟨(a, j), rfl⟩,
    fun i ↦ Subtype.ext (Prod.ext i.property.symm rfl), fun _ ↦ rfl⟩

variable [Uncountable I]

/-- Replacing countably many entries preserves every fibre cardinality. -/
theorem fibre (u : Space X I) (a : X) : #{i // u.val i = a} = #I := by
  let D := support Prod.fst u.val
  let P := {i : X × I | i.1 = a}
  let Q := {i | u.val i = a}
  have hp : #P = #I := base_fibre a
  have hd : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr (show D.Countable from u.property).to_subtype
  have hlt : ℵ₀ < #P := hp.symm ▸ aleph0_lt_mk
  have hi : P.Infinite := Set.infinite_coe_iff.mp (aleph0_le_mk_iff.mp hlt.le)
  have h₁ : P \ D ⊆ Q := fun i h ↦
    (not_not.mp (show ¬ u.val i ≠ i.1 from h.2)).trans h.1
  have h₂ : Q ⊆ P ∪ D := by
    intro i hi
    exact or_iff_not_imp_right.mpr fun hn ↦
      (not_not.mp (show ¬ u.val i ≠ i.1 from hn)).symm.trans hi
  change #Q = #I
  rw [← hp]
  refine le_antisymm ((mk_le_mk_of_subset h₂).trans ?_) ?_
  · exact (mk_union_le P D).trans_eq (add_eq_left hlt.le (hd.trans hlt.le))
  exact (mk_sdiff_eq_left hi (hd.trans_lt hlt)).symm.le.trans (mk_le_mk_of_subset h₁)

/-- Any two tuples can be matched coordinate by coordinate. -/
theorem matching (u v : Space X I) :
    ∃ σ : Equiv.Perm (X × I), ∀ i, u.val (σ i) = v.val i := by
  let e (a : X) : {i // v.val i = a} ≃ {i // u.val i = a} :=
    Classical.choice (Cardinal.eq.mp ((fibre v a).trans (fibre u a).symm))
  let σ := (Equiv.sigmaFiberEquiv v.val).symm.trans
    ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv u.val))
  exact ⟨σ, fun i ↦ (e (v.val i) ⟨i, rfl⟩).property⟩

end TopologyByExample.HomogeneousSigma
