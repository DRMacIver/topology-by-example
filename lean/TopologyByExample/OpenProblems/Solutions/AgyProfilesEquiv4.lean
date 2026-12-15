/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Cross-file equivalences (batch 4)

This module proves five cross-file open-problem equivalences:

- `TBE-OP-0719` ↔ `TBE-OP-0170` (continuous plane decompositions into congruent copies of a
  continuum must be into pseudo-arcs);
- `TBE-OP-1058` ↔ `TBE-OP-0800` (Michael's codimension-1 nowhere-zero continuous selection);
- `TBE-OP-2558` ↔ `¬ TBE-OP-2151` (existence vs. non-existence of a maximal nowhere dense set in
  `ℕ*`);
- `TBE-OP-4276` ↔ `TBE-OP-1307` (connectedness of the subspace of weak P-points in the
  Stone–Čech remainders of `[0, 1)` and `[0, ∞)`, via `[0, 1) ≃ₜ [0, ∞)`);
- `TBE-OP-4666` ↔ `TBE-OP-3959` (arbitrary products of C-compact subsets in Tychonoff
  paratopological groups).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv4

open TopologyByExample.OpenProblems

/-- `TBE-OP-0719` is equivalent to `TBE-OP-0170`. -/
theorem op0719_iff_op0170 :
    PearlTopologyProceedings2.Lewis18ContinuousPlaneDecompositionCongruentElementsIsPseudoArc ↔
    HoustonAndNadlerContinua.KrasinkiewiczContinuousPlaneDecompositionMustBePseudoArc :=
  Iff.rfl

/-- `TBE-OP-1058` is equivalent to `TBE-OP-0800`. -/
theorem op1058_iff_op0800 :
    QagtPartQ2.GutevMichaelCodimensionOneZeroAvoidingSelection ↔
    Opit1GeneralContinuaAlgCp.MichaelSelectionCodimensionOneNonzero :=
  Iff.rfl

/-- `TBE-OP-2558` is equivalent to the negation of `TBE-OP-2151`. -/
theorem op2558_iff_not_op2151 :
    Opit1SetTheoretic.HartVanMillMaximalNowhereDenseBetaNatRemainder ↔
    ¬ Opit2Ch18To37.VekslerNowhereDenseOrderNoMaximalBetaNatRemainder := by
  unfold Opit1SetTheoretic.HartVanMillMaximalNowhereDenseBetaNatRemainder
    Opit2Ch18To37.VekslerNowhereDenseOrderNoMaximalBetaNatRemainder
  push Not
  rfl

/-- Homeomorphism between `[0, 1)` and `[0, ∞)` given by `x ↦ x / (1 - x)`. -/
noncomputable def icoZeroOneHomeomorphIciZero :
    ↥(Set.Ico (0 : ℝ) 1) ≃ₜ ↥(Set.Ici (0 : ℝ)) where
  toFun x := ⟨x.val / (1 - x.val),
    div_nonneg x.property.1 (sub_nonneg.mpr x.property.2.le)⟩
  invFun y := ⟨y.val / (1 + y.val),
    div_nonneg y.property (by have hy : (0 : ℝ) ≤ y.val := y.property; linarith),
    (div_lt_one (by have hy : (0 : ℝ) ≤ y.val := y.property; linarith)).mpr (by linarith)⟩
  left_inv x := by
    ext
    have hx : (1 : ℝ) - x.val ≠ 0 := ne_of_gt (sub_pos.mpr x.property.2)
    have h1 : 1 + x.val / (1 - x.val) ≠ 0 := by
      have hpos : 0 ≤ x.val / (1 - x.val) :=
        div_nonneg x.property.1 (sub_nonneg.mpr x.property.2.le)
      linarith
    field_simp [hx, h1]
    ring
  right_inv y := by
    ext
    have hy0 : (0 : ℝ) ≤ y.val := y.property
    have hy : (1 : ℝ) + y.val ≠ 0 := by linarith
    have h1 : 1 - y.val / (1 + y.val) ≠ 0 := by
      have hlt : y.val / (1 + y.val) < 1 :=
        (div_lt_one (by linarith)).mpr (by linarith)
      linarith
    field_simp [hy, h1]
    ring
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal) ?_
    intro x
    exact ne_of_gt (sub_pos.mpr x.property.2)
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal) ?_
    intro y
    have hy0 : (0 : ℝ) ≤ y.val := y.property
    linarith

/-- A homeomorphism `X ≃ₜ Y` induces a homeomorphism `StoneCech X ≃ₜ StoneCech Y`. -/
noncomputable def stoneCechHomeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : StoneCech X ≃ₜ StoneCech Y where
  toFun := stoneCechExtend (continuous_stoneCechUnit.comp e.continuous)
  invFun := stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous)
  left_inv := by
    intro p
    have hcomp :
        (stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous) ∘
          stoneCechExtend (continuous_stoneCechUnit.comp e.continuous)) = id := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_stoneCechExtend _)) continuous_id ?_
      funext x
      simp only [Function.comp_apply, id_eq]
      have h1 := congrFun (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) x
      have h2 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.symm.continuous)) (e x)
      simp only [Function.comp_apply] at h1 h2
      rw [h1, h2, e.symm_apply_apply]
    exact congrFun hcomp p
  right_inv := by
    intro q
    have hcomp :
        (stoneCechExtend (continuous_stoneCechUnit.comp e.continuous) ∘
          stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous)) = id := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_stoneCechExtend _)) continuous_id ?_
      funext y
      simp only [Function.comp_apply, id_eq]
      have h1 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.symm.continuous)) y
      have h2 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) (e.symm y)
      simp only [Function.comp_apply] at h1 h2
      rw [h1, h2, e.apply_symm_apply]
    exact congrFun hcomp q
  continuous_toFun := continuous_stoneCechExtend _
  continuous_invFun := continuous_stoneCechExtend _

private theorem stoneCechHomeomorph_mem_range {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (p : StoneCech X) :
    stoneCechHomeomorph e p ∈ range (stoneCechUnit : Y → StoneCech Y) ↔
    p ∈ range (stoneCechUnit : X → StoneCech X) := by
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨e.symm y, ?_⟩
    apply (stoneCechHomeomorph e).injective
    have h1 := congrFun
      (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) (e.symm y)
    simp only [Function.comp_apply] at h1
    calc
      stoneCechHomeomorph e (stoneCechUnit (e.symm y))
          = stoneCechUnit (e (e.symm y)) := h1
      _ = stoneCechUnit y := by rw [e.apply_symm_apply]
      _ = stoneCechHomeomorph e p := hy
  · rintro ⟨x, rfl⟩
    refine ⟨e x, ?_⟩
    have h1 := congrFun (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) x
    simp only [Function.comp_apply] at h1
    exact h1.symm

/-- A homeomorphism preserves weak P-points. -/
private theorem isWeakPPoint_homeomorph_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : IsWeakPPoint (e x) ↔ IsWeakPPoint x := by
  constructor
  · intro h C hC hx hmem
    have hC' : (e '' C).Countable := hC.image e
    have hx' : e x ∉ e '' C := by
      rintro ⟨z, hz, heq⟩
      exact hx (e.injective heq ▸ hz)
    have hmem' : e x ∈ closure (e '' C) := by
      rw [← e.image_closure]
      exact ⟨x, hmem, rfl⟩
    exact h (e '' C) hC' hx' hmem'
  · intro h C hC hx hmem
    have hC' : (e.symm '' C).Countable := hC.image e.symm
    have hx' : x ∉ e.symm '' C := by
      rintro ⟨z, hz, heq⟩
      have : e x = z := by rw [← heq, e.apply_symm_apply]
      exact hx (this ▸ hz)
    have hmem' : x ∈ closure (e.symm '' C) := by
      rw [← e.symm.image_closure]
      exact ⟨e x, hmem, e.symm_apply_apply x⟩
    exact h (e.symm '' C) hC' hx' hmem'

/-- `TBE-OP-4276` is equivalent to `TBE-OP-1307`. -/
theorem op4276_iff_op1307 :
    PearlTopologyProceedings1.PearlP31WeakPPointsHalfOpenRemainderConnected ↔
    Opit2Ch57To70.GeorgeMasonWeakPPointsRayRemainderConnected := by
  unfold PearlTopologyProceedings1.PearlP31WeakPPointsHalfOpenRemainderConnected
    Opit2Ch57To70.GeorgeMasonWeakPPointsRayRemainderConnected
  dsimp only
  rw [isConnected_iff_connectedSpace]
  let eβ := stoneCechHomeomorph icoZeroOneHomeomorphIciZero
  let eRem :
      {p : StoneCech ↥(Set.Ico (0 : ℝ) 1) //
        p ∉ range (stoneCechUnit : ↥(Set.Ico (0 : ℝ) 1) → _)} ≃ₜ
      {p : StoneCech ↥(Set.Ici (0 : ℝ)) //
        p ∉ range (stoneCechUnit : ↥(Set.Ici (0 : ℝ)) → _)} :=
    { toFun := fun p ↦ ⟨eβ p.val, by
        rw [stoneCechHomeomorph_mem_range icoZeroOneHomeomorphIciZero]
        exact p.property⟩
      invFun := fun q ↦ ⟨eβ.symm q.val, by
        intro hmem
        apply q.property
        have := (stoneCechHomeomorph_mem_range icoZeroOneHomeomorphIciZero (eβ.symm q.val)).mpr hmem
        simpa [eβ] using this⟩
      left_inv := fun p ↦ Subtype.ext (eβ.symm_apply_apply p.val)
      right_inv := fun q ↦ Subtype.ext (eβ.apply_symm_apply q.val)
      continuous_toFun := by exact (eβ.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by exact (eβ.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  let eWP :
      ↥{p : {p : StoneCech ↥(Set.Ico (0 : ℝ) 1) //
          p ∉ range (stoneCechUnit : ↥(Set.Ico (0 : ℝ) 1) → _)} | IsWeakPPoint p} ≃ₜ
      ↥{p : {p : StoneCech ↥(Set.Ici (0 : ℝ)) //
          p ∉ range (stoneCechUnit : ↥(Set.Ici (0 : ℝ)) → _)} | IsWeakPPoint p} :=
    { toFun := fun p ↦ ⟨eRem p.val, (isWeakPPoint_homeomorph_iff eRem p.val).mpr p.property⟩
      invFun := fun q ↦ ⟨eRem.symm q.val, by
        have hq := q.property
        rw [← eRem.apply_symm_apply q.val] at hq
        exact (isWeakPPoint_homeomorph_iff eRem (eRem.symm q.val)).mp hq⟩
      left_inv := fun p ↦ Subtype.ext (eRem.symm_apply_apply p.val)
      right_inv := fun q ↦ Subtype.ext (eRem.apply_symm_apply q.val)
      continuous_toFun := by exact (eRem.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        exact (eRem.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  exact ⟨fun _ ↦ eWP.surjective.connectedSpace eWP.continuous,
    fun _ ↦ eWP.symm.surjective.connectedSpace eWP.symm.continuous⟩

/-- `TBE-OP-4666` is equivalent to `TBE-OP-3959`. -/
theorem op4666_iff_op3959 :
    ArhangelskiiTkachenkoGroups2.ArbitraryProductCCompactSetsParatopologicalGroups ↔
    QagtPartQ1.SanchisParatopGroupProductCCompactSubsets := by
  constructor
  · intro h ι G _ _ B hB
    exact h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩
  · intro h ι G _ _ B hB
    exact h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv4
