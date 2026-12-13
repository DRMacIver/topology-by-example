/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Face-preserving maps of a finite simplex

The fixed point theorem for the cube gives surjectivity by adding each coordinate's
deficit and renormalizing. This uses the face argument of Filippov's Example
(Comment. Math. Univ. Carolin. 45 (2004), pp. 735–736), also used for a product of
simplices in the solution to TBE-OP-0153.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.PolishSpaces
open scoped BigOperators
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

/-- Probability vectors on an arbitrary finite set. -/
def Delta (I : Type) [Fintype I] : Set (I → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1}

variable {I : Type} [Fintype I]

theorem coord_mem (x : Delta I) (i : I) : x.val i ∈ unitInterval := by
  refine ⟨x.property.1 i, ?_⟩
  rw [← x.property.2]
  exact Finset.single_le_sum (fun j _ => x.property.1 j) (Finset.mem_univ _)

instance : CompactSpace (Delta I) := by
  apply isCompact_iff_compactSpace.mp
  apply (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
  · have h : IsClosed {x : I → ℝ | ∀ i, 0 ≤ x i} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
    exact h.inter (isClosed_eq (continuous_finsetSum _ fun i _ => continuous_apply i)
      continuous_const)
  · exact fun x hx => mem_univ_pi.mpr (coord_mem ⟨x, hx⟩)

private def normalize (w : I → ℝ) (hw : ∀ i, 0 ≤ w i) (hs : 1 ≤ ∑ i, w i) :
    Delta I :=
  ⟨fun i => w i / ∑ j, w j, fun i => div_nonneg (hw i) (zero_le_one.trans hs),
    by rw [← Finset.sum_div, div_self (zero_lt_one.trans_le hs).ne']⟩

private theorem continuous_normalize {A : Type} [TopologicalSpace A]
    (w : A → I → ℝ) (hw : ∀ a i, 0 ≤ w a i) (hs : ∀ a, 1 ≤ ∑ i, w a i)
    (hc : ∀ i, Continuous fun a => w a i) :
    Continuous fun a => normalize (w a) (hw a) (hs a) :=
  continuous_induced_rng.mpr (continuous_pi fun i =>
    (hc i).div (continuous_finsetSum _ fun j _ => hc j) fun a =>
      (zero_lt_one.trans_le (hs a)).ne')

private theorem simplex_fixed (b : Delta I) (g : Delta I → Delta I) (hg : Continuous g) :
    ∃ x, g x = x := by
  let c : Delta I → I → unitInterval := fun x i => ⟨x.val i, coord_mem x i⟩
  have hc : Continuous c := continuous_pi fun i =>
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  let w (p : I → unitInterval) (i : I) :=
    (p i : ℝ) + max 0 (1 - ∑ j, (p j : ℝ)) * b.val i
  have hw (p : I → unitInterval) (i : I) : 0 ≤ w p i :=
    add_nonneg (p i).property.1 (mul_nonneg (le_max_left _ _) (b.property.1 i))
  have hs (p : I → unitInterval) : 1 ≤ ∑ i, w p i := by
    dsimp [w]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, b.property.2, mul_one]
    exact sub_le_iff_le_add'.mp (le_max_right _ _)
  let r (p : I → unitInterval) := normalize (w p) (hw p) (hs p)
  have hr : Continuous r := by
    apply continuous_normalize
    intro i
    unfold w
    fun_prop
  have hrc (x : Delta I) : r (c x) = x := by
    have h : w (c x) = x.val := by
      funext i
      simp [w, c, x.property.2]
    apply Subtype.ext
    funext i
    change w (c x) i / (∑ j, w (c x) j) = x.val i
    rw [h, x.property.2, div_one]
  let e := Homeomorph.piCongrLeft (Y := fun _ => unitInterval) (Fintype.equivFin I)
  obtain ⟨p, hp⟩ := (fixedPointProperty_fin_unitInterval (Fintype.card I)).out
    (e ∘ c ∘ g ∘ r ∘ e.symm)
    (e.continuous.comp (hc.comp (hg.comp (hr.comp e.symm.continuous))))
  refine ⟨r (e.symm p), ?_⟩
  have h := congrArg (r ∘ e.symm) hp
  simpa only [Function.comp_apply, Homeomorph.symm_apply_apply, hrc] using h

/-- A simplex self-map taking each face into itself hits every prescribed point. -/
theorem hits_target (b : Delta I) (f : Delta I → Delta I) (hf : Continuous f)
    (hface : ∀ x : Delta I, ∀ i, x.val i = 0 → (f x).val i = 0) :
    ∃ x, f x = b := by
  let w (x : Delta I) (i : I) := max 0 (x.val i + b.val i - (f x).val i)
  have hw (x : Delta I) (i : I) : 0 ≤ w x i := le_max_left _ _
  have hs (x : Delta I) : 1 ≤ ∑ i, w x i := by
    calc
      1 = ∑ i, (x.val i + b.val i - (f x).val i) := by
        rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, x.property.2, b.property.2,
          (f x).property.2]
        norm_num
      _ ≤ _ := Finset.sum_le_sum fun _ _ => le_max_right _ _
  have hc : ∀ i, Continuous fun x => w x i := by
    intro i
    unfold w
    exact continuous_const.max ((((continuous_apply i).comp continuous_subtypeVal).add
      continuous_const).sub ((continuous_apply i).comp (continuous_subtypeVal.comp hf)))
  obtain ⟨x, hx⟩ := simplex_fixed b _ (continuous_normalize w hw hs hc)
  have hle (i : I) : (f x).val i ≤ b.val i := by
    by_cases hi : x.val i = 0
    · rw [hface x i hi]
      exact b.property.1 i
    have h : w x i / (∑ j, w x j) = x.val i := congrFun (congrArg Subtype.val hx) i
    have hxw : x.val i ≤ w x i := by
      rw [(div_eq_iff (zero_lt_one.trans_le (hs x)).ne').mp h]
      exact le_mul_of_one_le_right (x.property.1 i) (hs x)
    rcases le_max_iff.mp hxw with h₀ | h₁
    · exact (hi (le_antisymm h₀ (x.property.1 i))).elim
    · linarith
  refine ⟨x, Subtype.ext (funext fun i => ?_)⟩
  exact (Finset.sum_eq_sum_iff_of_le (fun j _ => hle j)).mp
    ((f x).property.2.trans b.property.2.symm) i (Finset.mem_univ _)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction
