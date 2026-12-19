/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Contracting a wedge

A contraction of one summand that fixes its basepoint extends by the identity on the other
summand. Pasting the two maps into the space of paths proves continuity of this deformation.
If the summand is a topological group, translate each stage of an arbitrary contraction to
keep the basepoint fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set ContinuousMap

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A contractible topological group admits a contraction fixing any prescribed point. -/
theorem AdmitsTopologicalGroupStructure.homotopicRel_const
    [AdmitsTopologicalGroupStructure Y] [ContractibleSpace Y] (y₀ : Y) :
    HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y₀) {y₀} := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := Y)
  obtain ⟨p, ⟨F⟩⟩ := id_nullhomotopic Y
  refine ⟨{ toFun := fun q ↦ F q * (F (q.1, y₀))⁻¹ * y₀
            continuous_toFun := F.continuous.mul
              (F.continuous.comp (continuous_fst.prodMk continuous_const)).inv |>.mul
                continuous_const
            map_zero_left := ?_
            map_one_left := ?_
            prop' := ?_ }⟩
  · intro y
    simp
  · intro y
    simp
  · rintro t y (rfl : y = y₀)
    simp

namespace WedgeAt

/-- If the right summand contracts to its basepoint relative to that point, the wedge
of the two summands is contractible whenever the left summand is contractible. -/
theorem contractible_of_homotopicRel_const [ContractibleSpace X] {x₀ : X} {y₀ : Y}
    (h : HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y₀) {y₀}) :
    ContractibleSpace (WedgeAt X Y x₀ y₀) := by
  obtain ⟨F⟩ := h
  let i : C(X, WedgeAt X Y x₀ y₀) := ⟨inl, continuous_inl⟩
  let r : C(WedgeAt X Y x₀ y₀, X) := ⟨retractLeft, continuous_retractLeft⟩
  let f : C(X × unitInterval, WedgeAt X Y x₀ y₀) :=
    ⟨fun q ↦ inl q.1, continuous_inl.comp continuous_fst⟩
  let g : C(Y × unitInterval, WedgeAt X Y x₀ y₀) :=
    ⟨fun q ↦ inr (F (q.2, q.1)), continuous_inr.comp (F.continuous.comp continuous_swap)⟩
  have hagree : f.curry x₀ = g.curry y₀ := by
    ext t
    change inl x₀ = inr (F (t, y₀))
    rw [F.eq_fst t (mem_singleton y₀), id_apply, inl_base, inr_base]
  let H : WedgeAt X Y x₀ y₀ → C(unitInterval, WedgeAt X Y x₀ y₀) := paste f.curry g.curry
  have hH : Continuous H := continuous_paste f.curry.continuous g.curry.continuous hagree
  have hcover (w : WedgeAt X Y x₀ y₀) : w ∈ range inl ∪ range inr :=
    range_inl_union_range_inr.symm ▸ mem_univ w
  have hmove : Homotopic (ContinuousMap.id _) (i.comp r) := by
    refine ⟨{ toFun := fun q ↦ H q.2 q.1
              continuous_toFun := (hH.comp continuous_snd).eval continuous_fst
              map_zero_left := ?_
              map_one_left := ?_ }⟩
    · intro w
      rcases hcover w with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · rw [show H (inl x) = f.curry x from paste_inl _ _ _]
        rfl
      · rw [show H (inr y) = g.curry y from paste_inr _ _ hagree _]
        change inr (F (0, y)) = inr y
        rw [F.apply_zero, id_apply]
    · intro w
      rcases hcover w with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · rw [show H (inl x) = f.curry x from paste_inl _ _ _]
        change inl x = inl (retractLeft (inl x))
        rw [retractLeft_inl]
      · rw [show H (inr y) = g.curry y from paste_inr _ _ hagree _]
        change inr (F (1, y)) = inl (retractLeft (inr y))
        rw [F.apply_one, const_apply, retractLeft_inr, inl_base, inr_base]
  obtain ⟨p, hp⟩ := ((id_nullhomotopic X).comp_left r).comp_right i
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨p, hmove.trans hp⟩

end WedgeAt

/-- A closed-point wedge of two contractible spaces is contractible if the right summand
admits a topological group structure. -/
theorem ClosedPointWedge.contractible_of_group_right [HasClosedPoint X] [HasClosedPoint Y]
    [ContractibleSpace X] [ContractibleSpace Y] [AdmitsTopologicalGroupStructure Y] :
    ContractibleSpace (ClosedPointWedge X Y) :=
  (equivWedgeAt (X := X) (Y := Y)).contractibleSpace_iff.mpr
    (WedgeAt.contractible_of_homotopicRel_const
      (AdmitsTopologicalGroupStructure.homotopicRel_const _))

/-- A closed-point wedge of two contractible spaces is contractible if the left summand
admits a topological group structure. -/
theorem ClosedPointWedge.contractible_of_group_left [HasClosedPoint X] [HasClosedPoint Y]
    [ContractibleSpace X] [ContractibleSpace Y] [AdmitsTopologicalGroupStructure X] :
    ContractibleSpace (ClosedPointWedge X Y) :=
  ((equivWedgeAt (X := X) (Y := Y)).trans WedgeAt.swapHomeomorph).contractibleSpace_iff.mpr
    (WedgeAt.contractible_of_homotopicRel_const
      (AdmitsTopologicalGroupStructure.homotopicRel_const _))

end TopologyByExample
