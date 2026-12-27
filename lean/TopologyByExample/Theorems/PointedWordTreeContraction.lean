/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointedWordTree
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# A contraction of the tree of pointed spaces

A contraction fixing the basepoint gives a contraction of the tree
fixing its root. Run the homotopy backwards. From time zero until
time `1 - 1/(n+1)` each point at depth `n+1` follows its predecessor.
It then moves in its own copy of the base until time `1 - 1/(n+2)`.
At each stage the basepoint stays fixed, so the prescriptions on
the two branches through a point agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PointedWordTree

private noncomputable def stage (n : ℕ) : ℝ := 1 - 1 / (n + 1 : ℝ)

private theorem stage_nonneg (n : ℕ) : 0 ≤ stage n :=
  sub_nonneg.mpr (one_div_le_one_div_of_le (by norm_num)
    (show (1 : ℝ) ≤ n + 1 by simp) |>.trans (by norm_num))

private theorem stage_le (n : ℕ) : stage n ≤ 1 :=
  sub_le_self _ (by positivity)

private theorem stage_lt (n : ℕ) : stage n < stage (n + 1) := by
  unfold stage
  exact sub_lt_sub_left (one_div_lt_one_div_of_lt (by positivity)
    (by exact_mod_cast Nat.add_lt_add_right (Nat.lt_succ_self n) 1)) _

private noncomputable def progress (n : ℕ) (t : I) : I :=
  Set.projIcc 0 1 zero_le_one ((t.val - stage n) / (stage (n + 1) - stage n))

private theorem continuous_progress (n : ℕ) : Continuous (progress n) :=
  continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)

private theorem progress_zero {n : ℕ} {t : I} (h : t.val = stage n) : progress n t = 0 := by
  apply Set.projIcc_of_le_left
  rw [h, sub_self, zero_div]

private theorem progress_one {n : ℕ} {t : I} (h : stage (n + 1) ≤ t.val) :
    progress n t = 1 := by
  apply Set.projIcc_of_right_le
  rw [le_div_iff₀ (sub_pos.mpr (stage_lt n)), one_mul]
  exact sub_le_sub h le_rfl

variable {X : Type*} [TopologicalSpace X] {o : X}
  (H : (ContinuousMap.const X o).HomotopyRel (ContinuousMap.id X) {o})

private noncomputable def grow : PointedWordTree o → I → PointedWordTree o
  | root, _ => root
  | snoc p a, t => if t.val ≤ stage p.depth then grow p t
      else branch p (H (progress p.depth t, a.val))

private theorem grow_zero (p : PointedWordTree o) : grow H p 0 = root := by
  induction p with
  | root => rfl
  | snoc p a ih =>
    rw [grow, Icc.coe_zero, ite_eq_left (stage_nonneg _), ih]

private theorem grow_done (p : PointedWordTree o) {t : I} (h : stage p.depth ≤ t.val) :
    grow H p t = p := by
  cases p with
  | root => rfl
  | snoc p a =>
    rw [depth] at h
    rw [grow, ite_eq_right ((stage_lt _).trans_le h).not_ge, progress_one h,
      H.apply_one, ContinuousMap.id_apply, branch_ne _ a.property]

private theorem grow_branch (p : PointedWordTree o) (a : X) (t : I) :
    grow H (branch p a) t = if t.val ≤ stage p.depth then grow H p t
      else branch p (H (progress p.depth t, a)) := by
  by_cases h : a = o
  · subst a
    rw [branch_base]
    split
    · rfl
    · next ht =>
      rw [grow_done H p (le_of_not_ge ht), H.eq_fst _ (mem_singleton o),
        ContinuousMap.const_apply, branch_base]
  rw [branch_ne p h, grow]

private theorem agree (p : PointedWordTree o) (a : X) (t : I) (ht : t.val = stage p.depth) :
    grow H p t = branch p (H (progress p.depth t, a)) := by
  rw [grow_done H p ht.ge, progress_zero ht, H.apply_zero, ContinuousMap.const_apply, branch_base]

private theorem continuous_grow (p : PointedWordTree o) : Continuous (grow H p) := by
  induction p with
  | root => exact continuous_const
  | snoc p a ih =>
    change Continuous (fun t : I ↦ grow H (snoc p a) t)
    simp only [grow]
    exact Continuous.if_le ih ((continuous_branch p).comp
      (H.continuous.comp ((continuous_progress _).prodMk continuous_const)))
      continuous_subtypeVal continuous_const (agree H p a.val)

private theorem continuous_grow_uncurry :
    Continuous (fun z : I × PointedWordTree o ↦ grow H z.2 z.1) := by
  let g : PointedWordTree o → C(I, PointedWordTree o) := fun p ↦ ⟨_, continuous_grow H p⟩
  have hg : Continuous g := by
    refine continuous_iff.mpr fun p ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_
    change Continuous (fun z : X × I ↦ grow H (branch p z.1) z.2)
    simp only [grow_branch]
    exact Continuous.if_le ((continuous_grow H p).comp continuous_snd)
      ((continuous_branch p).comp (H.continuous.comp
        (((continuous_progress _).comp continuous_snd).prodMk continuous_fst)))
      (continuous_subtypeVal.comp continuous_snd) continuous_const
      (fun z ↦ agree H p z.1 z.2)
  exact (ContinuousMap.continuous_uncurry_of_continuous
    (⟨g, hg⟩ : C(PointedWordTree o, C(I, PointedWordTree o)))).comp continuous_swap

/-- Extend a basepoint-preserving contraction to one fixing the root of the tree. -/
noncomputable def contraction :
    (ContinuousMap.const (PointedWordTree o) root).HomotopyRel (ContinuousMap.id _) {root} where
  toFun z := grow H z.2 z.1
  continuous_toFun := continuous_grow_uncurry H
  map_zero_left := grow_zero H
  map_one_left p := grow_done H p (stage_le _)
  prop' := by rintro _ _ rfl; rfl

include H in
/-- A space contractible relative to its basepoint gives a contractible tree. -/
theorem contractible : ContractibleSpace (PointedWordTree o) :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨root, ⟨(contraction H).toHomotopy.symm⟩⟩

include H in
/-- A constant multiplication at the root gives an H-space structure. -/
theorem admitsHSpaceStructure : AdmitsHSpaceStructure (PointedWordTree o) :=
  CWComplexes.admitsHSpaceStructure_of_strongContractible root (contraction H)

private noncomputable def realContraction :
    (ContinuousMap.const ℝ 0).HomotopyRel (ContinuousMap.id ℝ) {0} :=
  {
    toFun := fun z ↦ z.1.val * z.2
    continuous_toFun := (continuous_subtypeVal.comp continuous_fst).mul continuous_snd
    map_zero_left := fun a ↦ zero_mul a
    map_one_left := fun a ↦ one_mul a
    prop' := by rintro _ _ rfl; exact mul_zero _ }

/-- The tree formed by iterating the attachment of pointed real lines is contractible. -/
theorem contractible_real : ContractibleSpace (PointedWordTree (0 : ℝ)) :=
  contractible realContraction

/-- The tree of real lines carries an H-space structure with unit the root. -/
theorem hSpace_real : AdmitsHSpaceStructure (PointedWordTree (0 : ℝ)) :=
  admitsHSpaceStructure realContraction

end TopologyByExample.PointedWordTree
