/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsFactor
public import TopologyByExample.Spaces.ThinBranchStability

/-!
# A small Hausdorff image and a large network obstruction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


open Cardinals

open Classical in
/-- Forget the tag coordinates and retain ordinary product convergence. -/
def ordinaryMap (x : A.Space) (i : I) : Bool := decide (Sum.inl i ∈ x.val)

theorem continuous_ordinary : Continuous A.ordinaryMap := by
  apply continuous_pi
  intro i
  apply continuous_def.mpr
  intro U _
  apply RankedP.isOpen_iff.mpr
  intro x hx
  refine ⟨{Sum.inl i}, countable_singleton _, fun y h ↦ ?_⟩
  change A.ordinaryMap y i ∈ U
  change A.ordinaryMap x i ∈ U at hx
  have he : A.ordinaryMap y i = A.ordinaryMap x i := by
    rw [ordinaryMap, ordinaryMap, decide_eq_decide]
    exact h _ rfl
  rwa [he]

theorem ordinary_injective [Nonempty I] : Function.Injective A.ordinaryMap := by
  intro x y he
  apply A.unique
  intro i
  simpa only [ordinaryMap, decide_eq_decide] using congrFun he i

theorem light [Infinite I] : Light A.Space #I := by
  have hw : weight (I → Bool) ≤ #I :=
    Standard.weight_power_le le_rfl
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk I))
  exact ⟨range A.ordinaryMap, inferInstance, Set.rangeFactorization A.ordinaryMap, inferInstance,
    A.continuous_ordinary.subtype_mk _,
    ⟨fun _ _ h ↦ A.ordinary_injective (congrArg Subtype.val h), rangeFactorization_surjective⟩,
    (weight_subtype_le _).trans hw⟩

theorem density_lower : #D ≤ density A.Space := by
  obtain ⟨B, hd, hc⟩ := exists_dense_mk_le_density A.Space
  have he : ⋃ x : B, A.tags x.val = Set.univ := by
    refine eq_univ_of_forall fun d ↦ ?_
    obtain ⟨x, hx, hm⟩ := mem_closure_iff.mp (hd (A.point d)) _
      (test_clopen (Sum.inr d)).isOpen (A.inr.mpr rfl)
    exact mem_iUnion.mpr ⟨⟨x, hm⟩, hx⟩
  rw [← mk_univ, ← he]
  apply (mk_iUnion_le _).trans
  exact (mul_le_mul' hc (ciSup_le' fun x : B ↦
    (A.tags_finite x.val).countable.le_aleph0)).trans_eq
    (mul_aleph0_eq (aleph0_le_density _))

theorem obstruction [Infinite I] [WellFoundedLT I] (hl : OrdinalTail.Long I) (hd : #I < #D) :
    RFactorizableGroup A.Space ∧ Light A.Space #I ∧ #I < networkWeight A.Space :=
  ⟨A.factor hl, A.light, hd.trans_le (A.density_lower.trans (density_le_networkWeight _))⟩

end Data

end TopologyByExample.TaggedRows
