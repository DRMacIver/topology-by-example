/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFreeCross

/-!
# Connected and disconnected witnesses from paired attachments

Attach two homology three-spheres at exchanged points of a third. Adding
two isolated points restores Euler characteristic zero and provides an
H-space structure. The involution exchanges the two new points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open FiniteT0 UpperBound FastSum SphereProduct Sum

private theorem constraints {X : Type} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Finite X] {tf : Bool} {n : ℤ} (a : Piece X tf n) :
    ¬ NormalSpace X ∧ ¬ ExtremallyDisconnected X ∧ ¬ DimAtMostOneSpace X := by
  have := t0Space_of_isUpperSet (α := X)
  have := a.connected
  have := a.homotopy.trivialFirstHomology.mpr rfl
  have na : ¬ AbelianFundamentalGroupSpace X :=
    fun h ↦ Bool.false_ne_true (a.homotopy.abelianFundamentalGroup.mp h)
  have nh : ¬ AdmitsHSpaceStructure X := fun _ ↦
    na CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
  exact ⟨fun _ ↦ nh admitsHSpaceStructure_of_normalSpace,
    fun _ ↦ nh admitsHSpaceStructure_of_extremallyDisconnected,
    fun _ ↦ na (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)⟩

theorem Free.connected_mem {tf : Bool} {n : ℤ} (f : Free tf n) (ab : Bool) :
    profile (values tf) (decide (n = 0)) ab true ∈ realisedRows := by
  obtain ⟨X, _, _, _, _, e, a, ho, hf, ht⟩ := f
  have := t0Space_of_isUpperSet (α := X)
  have := a.connected
  obtain ⟨hn, he, hd⟩ := constraints a
  exact free_mem hn he hd a.homotopy (by
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, a.number, decide_eq_true_iff])
    e ho hf ht ab

private theorem point_euler : eulerNumber pointCode.Space = 1 := by
  classical
  let := Fintype.ofFinite pointCode.Space
  let : Unique pointCode.Space := uniqueOfSubsingleton (Classical.arbitrary _)
  rw [eulerNumber_eq_sum_upHeight, Fintype.sum_unique]
  unfold upHeight
  rw [show Finset.univ.filter (default < ·) = (∅ : Finset pointCode.Space) by
    ext x
    simp [Subsingleton.elim x default], chainSum_empty]

theorem Free.isolated_mem {tf : Bool} {n : ℤ} (f : Free tf n) (ab : Bool) :
    symmetryRow false true (values tf) (decide (n + 2 = 0)) ab true ∈ realisedRows := by
  obtain ⟨X, _, _, _, _, e, a, ho, hf, ht⟩ := f
  have := t0Space_of_isUpperSet (α := X)
  have := a.connected
  obtain ⟨hn, he, hd⟩ := constraints a
  let D := pointCode.Space ⊕ pointCode.Space
  let T := X ⊕ D
  have hv : (values tf).Agrees T := by
    have p := HomotopyValues.agrees_contractible pointCode.Space
    have h := agrees_sum a.homotopy (agrees_sum p p)
    cases tf <;> exact h
  have eu : EulerCharacteristicZeroSpace T ↔ decide (n + 2 = 0) = true := by
    unfold T D
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_sum, eulerNumber_sum,
      a.number, point_euler, decide_eq_true_iff]
    norm_num
  have hs : AdmitsHSpaceStructure T :=
    hSpace_sum_iff.mpr (Or.inr (hSpace_sum_iff.mpr
      (Or.inl (admitsHSpaceStructure_of_normalSpace (α := pointCode.Space)))))
  let g : Equiv.Perm T := Equiv.sumCongr e (sumSwap pointCode.Space)
  have go : PreservesOrder g := by
    rintro (x | x) (y | y)
    · exact inl_le_inl_iff.trans ((ho _ _).trans inl_le_inl_iff.symm)
    · exact iff_of_false not_inl_le_inr not_inl_le_inr
    · exact iff_of_false not_inr_le_inl not_inr_le_inl
    · exact inr_le_inr_iff.trans ((preservesOrder_sumSwap _ _).trans inr_le_inr_iff.symm)
  have gf : ∀ z, g z ≠ z := by
    rintro (x | y) h
    · exact hf x (inl_injective h)
    · exact sumSwap_apply_ne y (inr_injective h)
  have gt : ∀ z, g (g z) = z := by
    rintro (x | (_ | _))
    · exact congrArg inl (ht x)
    · rfl
    · rfl
  exact symmetry_mem (P := T) (fun h ↦ hn (normalSpace_sum_iff.mp h).1)
    (fun h ↦ he (extremallyDisconnected_sum_iff.mp h).1)
    (fun h ↦ hd (dimAtMostOneSpace_sum_iff.mp h).1) hv eu
    (iff_of_false not_preconnectedSpace_sum Bool.false_ne_true) (iff_of_true hs rfl)
    g go gf gt ab

open HigmanAspherical.FreeSeam

theorem negative : Free true (-2) := by
  have h := freeBlock.attachPair block
  norm_num at h
  exact h

theorem connected (ab : Bool) :
    wordRow32 (if ab then 1686119552 else 1686119424) ∈ realisedRows := by
  have eq : profile (values true) false ab true =
      wordRow32 (if ab then 1686119552 else 1686119424) := by
    funext i
    cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  exact negative.connected_mem ab

theorem isolated (ab : Bool) :
    wordRow32 (if ab then 3835692160 else 3835692032) ∈ realisedRows := by
  have eq : symmetryRow false true (values true) true ab true =
      wordRow32 (if ab then 3835692160 else 3835692032) := by
    funext i
    cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  exact negative.isolated_mem ab

assert_standard_axioms connected
assert_standard_axioms isolated

end TopologyByExample.FinitePoset.PerfectWedge
