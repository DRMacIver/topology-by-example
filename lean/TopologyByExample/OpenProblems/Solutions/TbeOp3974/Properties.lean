/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp3974.Group

/-!
# The dihedral-valued function group is metabelian and not compact

For the group `group` of functions `ℝ → D` (with `D` the dihedral group of order six) taking
values outside `{1, t}` at only countably many points, we show that it is metabelian in the sense
of `RecentProgress3Part1.IsMetabelianGroup` (every commutator has rotation coordinates, and
rotations commute), hence solvable, and that it is not compact: it is dense in the compact
product `ℝ → D` (a function is the limit of its truncations to finite sets) but does not contain
the constant function with value a nontrivial rotation.

The group was constructed by OpenAI's Codex (GPT-6.2 Astra) for `TBE-OP-3974`; the lemmas in
this file were written by Claude and checked by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

open RecentProgress3Part1

/-- The subgroup of functions in `group` all of whose values are rotations. -/
def rotationValued : Subgroup group where
  carrier := {x | ∀ i, x.val i ∈ rotations}
  one_mem' _ := rotations.one_mem
  mul_mem' hx hy i := rotations.mul_mem (hx i) (hy i)
  inv_mem' hx i := rotations.inv_mem (hx i)

private theorem coord_commutator (a b : group) (i : ℝ) :
    (a * b * a⁻¹ * b⁻¹).val i = a.val i * b.val i * (a.val i)⁻¹ * (b.val i)⁻¹ := rfl

/-- Every element of the first derived subgroup has rotation values. -/
theorem derivedSeriesSet_one_subset :
    derivedSeriesSet 1 group ⊆ (rotationValued : Set group) := by
  change ((Subgroup.closure _ : Subgroup group) : Set group) ⊆ _
  refine (Subgroup.closure_le rotationValued).mpr ?_
  rintro _ ⟨a, -, b, -, rfl⟩ i
  rw [coord_commutator]
  exact (by decide : ∀ u v : D, ∃ j, u * v * u⁻¹ * v⁻¹ = r j) (a.val i) (b.val i)

/-- The group is metabelian: its second derived subgroup is trivial. -/
theorem group_isMetabelianGroup : IsMetabelianGroup group := by
  change ((Subgroup.closure _ : Subgroup group) : Set group) = _
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (Subgroup.one_mem _))
  have h : Subgroup.closure {g : group | ∃ a ∈ derivedSeriesSet 1 group,
      ∃ b ∈ derivedSeriesSet 1 group, g = a * b * a⁻¹ * b⁻¹} ≤ ⊥ := by
    refine (Subgroup.closure_le ⊥).mpr ?_
    rintro _ ⟨a, ha, b, hb, rfl⟩
    rw [SetLike.mem_coe, Subgroup.mem_bot]
    apply Subtype.ext
    funext i
    rw [coord_commutator]
    obtain ⟨j, hj⟩ := derivedSeriesSet_one_subset ha i
    obtain ⟨k, hk⟩ := derivedSeriesSet_one_subset hb i
    rw [hj, hk]
    exact (by decide : ∀ j k : ZMod 3, r j * r k * (r j)⁻¹ * (r k)⁻¹ = 1) j k
  intro x hx
  exact (Subgroup.mem_bot.mp (h hx) : x = 1)

/-- The group is solvable. -/
theorem group_isSolvableGroup : IsSolvableGroup group := ⟨2, group_isMetabelianGroup⟩

/-- The group is not compact. -/
theorem group_not_compactSpace : ¬ CompactSpace group := by
  classical
  intro hc
  have hk := (isCompact_univ (X := group)).image continuous_subtypeVal
  rw [image_univ, Subtype.range_coe] at hk
  have hcl : IsClosed (group : Set (ℝ → D)) := hk.isClosed
  let f : ℝ → D := fun _ ↦ r 1
  let trunc (F : Finset ℝ) : ℝ → D := fun i ↦ if i ∈ F then f i else 1
  have hmem (F : Finset ℝ) : trunc F ∈ group := by
    apply F.finite_toSet.countable.mono
    intro i hi
    by_contra h
    exact hi (by simp [trunc, show i ∉ F from h])
  have hlim : Tendsto trunc atTop (𝓝 f) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop {i}] with F hF
    simp [trunc, Finset.singleton_subset_iff.mp hF]
  have hf : f ∈ group := hcl.mem_of_tendsto hlim (Eventually.of_forall hmem)
  have hu : {i : ℝ | f i ∉ vertex} = univ := eq_univ_of_forall fun i h ↦ by
    change r 1 = 1 ∨ r 1 = t at h
    rcases h with h | h <;> exact absurd h (by decide)
  have hf' : {i : ℝ | f i ∉ vertex}.Countable := hf
  rw [hu] at hf'
  exact not_countable_univ hf'

end TopologyByExample.OpenProblems.Solutions.TbeOp3974
