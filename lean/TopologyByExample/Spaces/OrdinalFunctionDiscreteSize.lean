/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDomain
public import TopologyByExample.Spaces.OrdinalFunctionSeparation

/-!
# Cardinality for discrete targets

Code a continuous map into a countable discrete space by its finite
list of values and their clopen fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G]

theorem size_lower [Zero G] [T1Space G] [Nontrivial G] : aleph α ≤ #(Space α G) := by
  obtain ⟨D, -, -, he⟩ := closed_discrete G α
  exact he.symm.trans_le (mk_set_le _)

theorem discrete_size_upper [DiscreteTopology G] [Countable G] :
    #(Space α G) ≤ aleph α := by
  classical
  let C (f : Space α G) (y : G) : G × Clopens (Domain α) :=
    (y, ⟨f.toFun ⁻¹' {y}, (isClopen_discrete _).preimage f.toContinuousMap.continuous⟩)
  have hfin (f : Space α G) : (C f '' range f.toFun).Finite :=
    (isCompact_range f.toContinuousMap.continuous).finite_of_discrete.image _
  let L (f : Space α G) := (hfin f).toFinset
  have hinj : Function.Injective L := by
    intro f g he
    apply PointwiseFunctionSpace.isEmbedding_toFun.injective
    funext x
    have hm : C f (f.toFun x) ∈ L f :=
      (hfin f).mem_toFinset.mpr (mem_image_of_mem _ (mem_range_self _))
    rw [he] at hm
    obtain ⟨y, -, hy⟩ := (hfin g).mem_toFinset.mp hm
    have hy' : y = f.toFun x := congrArg Prod.fst hy
    have h : x ∈ (C g y).2 := by
      rw [hy]
      exact mem_singleton _
    exact hy'.symm.trans (show g.toFun x = y from h).symm
  refine (mk_le_of_injective hinj).trans
    ((mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max _).trans (max_le (aleph0_le_aleph _) ?_)))
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans (aleph0_le_aleph _)) (domain_clopens α)).trans_eq
    (mul_eq_self (aleph0_le_aleph _))

/-- For nontrivial separable discrete targets the space has size ℵ_α. -/
theorem discrete_size [Zero G] [Nontrivial G] [DiscreteTopology G] [SeparableSpace G] :
    #(Space α G) = aleph α := by
  have : Countable G := separableSpace_iff_countable.mp inferInstance
  exact le_antisymm (discrete_size_upper _ _) (size_lower _ _)

end TopologyByExample.OrdinalFunction
