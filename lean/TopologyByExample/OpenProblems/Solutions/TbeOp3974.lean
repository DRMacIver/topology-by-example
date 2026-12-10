/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp3974.Minimal

/-!
# TBE-OP-3974: the derived subgroup of a countably compact totally minimal group

We prove `disproved :
¬ RecentProgress3Part1.CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal`, a negative
answer to the commutator half of Question 8.17(i) of Dikranjan and Megrelishvili's survey
*Minimality conditions in topological groups* (Recent Progress in General Topology III, 2014).

Let `D` be the dihedral group of order six (discrete), `t` a reflection, and `G` the group of
functions `ℝ → D` taking values outside `{1, t}` at only countably many points, with the product
topology. Every sequence of `G` lies in a compact box of `G`, so `G` is countably compact.
`G` is totally minimal: for a continuous surjective homomorphism `f` onto a Hausdorff group and
a finite set `F ⊆ ℝ`, the image of the subgroup `T_F` of functions equal to `1` on `F` is the
preimage of the compact set `f (T_F ∩ {1, t}^ℝ)` under the continuous map
`y ↦ [f k, y]⁻¹ y`, where `k` is `1` on `F` and `t` elsewhere; so it is a closed subgroup of
finite index, hence open. The derived subgroup is the group of countably supported
rotation-valued functions (it is closed in `G`, so the answer is the same for the closed derived
subgroup). It is not totally minimal: `a ↦ (a i · (a 0)⁻¹)ᵢ` is a continuous injective
homomorphism onto a subgroup of `D^ℝ` that does not map the open subgroup `{a | a 0 = 1}` onto a
neighbourhood of the identity. No published source recording this answer was found; the
argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

private abbrev derived := Subgroup.closure
  {g : group | ∃ a b : group, g = a * b * a⁻¹ * b⁻¹}

private def evalAt (i : ℝ) : group →* D := (Pi.evalMonoidHom _ i).comp group.subtype

private theorem derived_rot (x : derived) (i : ℝ) : x.val.val i ∈ rotations := by
  have le : derived ≤ rotations.comap (evalAt i) := (Subgroup.closure_le _).mpr (by
    rintro _ ⟨a, b, rfl⟩
    exact (by decide : ∀ u v : D, ∃ j, u * v * u⁻¹ * v⁻¹ = r j) (a.val i) (b.val i))
  exact le x.property

private theorem small_support (x : derived) : {i | x.val.val i ≠ 1}.Countable := by
  apply x.val.property.mono
  intro i hi h
  obtain ⟨j, hj⟩ := derived_rot x i
  rcases (show x.val.val i = 1 ∨ x.val.val i = t from h) with h | h
  · exact hi h
  · rw [hj] at h
    contradiction

private def difference : derived →* (ℝ → D) where
  toFun x i := x.val.val i * (x.val.val 0)⁻¹
  map_one' := funext fun _ ↦ by change (1 : D) * 1⁻¹ = 1; simp
  map_mul' x y := by
    funext i
    change (x.val.val i * y.val.val i) * (x.val.val 0 * y.val.val 0)⁻¹ =
      (x.val.val i * (x.val.val 0)⁻¹) * (y.val.val i * (y.val.val 0)⁻¹)
    obtain ⟨a, ha⟩ := derived_rot x i
    obtain ⟨b, hb⟩ := derived_rot y i
    obtain ⟨c, hc⟩ := derived_rot x 0
    obtain ⟨d, hd⟩ := derived_rot y 0
    simp [ha, hb, hc, hd, add_comm, add_left_comm, add_assoc]

private theorem difference_injective : Injective difference := by
  intro x y h
  have hex : ∃ i, i ∉ {i | x.val.val i ≠ 1} ∪ {i | y.val.val i ≠ 1} := by
    by_contra! h
    apply not_countable_univ (α := ℝ)
    exact ((small_support x).union (small_support y)).mono (fun i _ ↦ h i)
  obtain ⟨i, hi⟩ := hex
  have hxi : x.val.val i = 1 := by_contra fun hh ↦ hi (Or.inl hh)
  have hyi : y.val.val i = 1 := by_contra fun hh ↦ hi (Or.inr hh)
  have he : x.val.val 0 = y.val.val 0 := by
    have eqi := congrFun h i
    change x.val.val i * (x.val.val 0)⁻¹ = y.val.val i * (y.val.val 0)⁻¹ at eqi
    simpa [hxi, hyi] using eqi
  apply Subtype.ext
  apply Subtype.ext
  funext j
  have eqj := congrFun h j
  change x.val.val j * (x.val.val 0)⁻¹ = y.val.val j * (y.val.val 0)⁻¹ at eqj
  exact mul_right_cancel (he ▸ eqj)

private def mask (F : Finset ℝ) : group := by
  classical
  refine ⟨fun i ↦ if i ∈ F then r 1 else 1, ?_⟩
  apply F.finite_toSet.countable.mono
  intro i hi
  by_contra h
  change i ∉ F at h
  exact hi (by simpa only [ite_eq_right h] using vertex.one_mem)

private def reflect : group :=
  ⟨fun _ ↦ t, by
    change {i : ℝ | t ∉ vertex}.Countable
    simp [show t ∈ vertex from Or.inr rfl]⟩

private def test (F : Finset ℝ) : derived :=
  ⟨reflect * mask F * reflect⁻¹ * (mask F)⁻¹,
    Subgroup.subset_closure ⟨reflect, mask F, rfl⟩⟩

private theorem test_at (F : Finset ℝ) {i : ℝ} (hi : i ∈ F) :
    (test F).val.val i = r 1 := by
  classical
  change t * (if i ∈ F then r 1 else 1) * t⁻¹ * (if i ∈ F then r 1 else 1)⁻¹ = r 1
  simp only [ite_eq_left hi]
  decide

private theorem derived_not_minimal : ¬ IsTotallyMinimalGroup derived := by
  intro hm
  let f := difference.rangeRestrict
  have ev (i : ℝ) : Continuous (fun x : derived ↦ x.val.val i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hf : Continuous difference := continuous_pi fun i ↦ (ev i).mul (ev 0).inv
  have ho := hm.2.2 _ f inferInstance inferInstance (hf.subtype_mk _)
    difference.rangeRestrict_surjective
  let U := {x : derived | x.val.val 0 = 1}
  have ou : IsOpen U := (isOpen_discrete ({1} : Set D)).preimage (ev 0)
  have hmem : f '' U ∈ 𝓝 (1 : difference.range) :=
    (ho U ou).mem_nhds ⟨1, rfl, map_one f⟩
  obtain ⟨O, hO, hoU⟩ := (mem_nhds_subtype _ _ _).mp hmem
  simp only [nhds_pi, Filter.mem_pi'] at hO
  obtain ⟨F, V, hV, hsub⟩ := hO
  let z := test (insert 0 F)
  have hzero : z.val.val 0 = r 1 := test_at _ (Finset.mem_insert_self ..)
  have hfz : f z ∈ f '' U := hoU (hsub (by
    intro i hi
    change difference z i ∈ V i
    change z.val.val i * (z.val.val 0)⁻¹ ∈ V i
    rw [test_at _ (Finset.mem_insert_of_mem hi), hzero, mul_inv_cancel]
    exact mem_of_mem_nhds (hV i)))
  obtain ⟨w, hw, he⟩ := hfz
  have heq : w = z := difference_injective (congrArg Subtype.val he)
  have hbad : (r 1 : D) = 1 := hzero.symm.trans (heq ▸ hw)
  exact (by decide : (r 1 : D) ≠ 1) hbad

/-- The group of dihedral-valued functions with countably many exceptions is countably
compact and totally minimal, but its commutator subgroup is not totally minimal. -/
theorem disproved :
    ¬ RecentProgress3Part1.CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal :=
  fun h ↦ derived_not_minimal (h group group_countablyCompact group_totallyMinimal)

end TopologyByExample.OpenProblems.Solutions.TbeOp3974
