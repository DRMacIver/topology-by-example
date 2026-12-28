/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalPiWeight
public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.ConvergentFreeSequence
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# Countable tightness of compact spaces with small diagonal

The countable π-weight theorem for ccc images excludes surjections from
closed subspaces onto the Cantor cube of weight ℵ₁. The convergent free
sequence theorem now applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

private theorem not_countablePiWeight_cube : ¬ CountablePiWeight (OmegaOne → Bool) := by
  classical
  rintro ⟨B, hb, hc⟩
  choose x hx using fun b : B ↦ (hb.1 _ b.property).2
  let E (b : B) := {a : OmegaOne | update (x b) a false ∉ b.val}
  have he (b : B) : (E b).Countable :=
    mem_cocountable.mp ((tendsto_update (A := fun _ : OmegaOne ↦ Bool)
      injective_id (x b) (fun _ ↦ false)) ((hb.1 _ b.property).1.mem_nhds (hx b)))
  have := hc.to_subtype
  apply not_countable_univ (α := OmegaOne)
  refine (countable_iUnion he).mono fun a _ ↦ ?_
  obtain ⟨V, hv, hs⟩ := hb.2 ((fun f : OmegaOne → Bool ↦ f a) ⁻¹' {true})
    ((isOpen_discrete _).preimage (continuous_apply a)) ⟨fun _ ↦ true, rfl⟩
  refine mem_iUnion.mpr ⟨⟨V, hv⟩, fun h ↦ ?_⟩
  have hh : update (x ⟨V, hv⟩) a false a = true := hs h
  exact Bool.false_ne_true ((update_self _ _ _).symm.trans hh)

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [CompactSpace X]

/-- No closed subspace maps continuously onto the Cantor cube of weight ℵ₁. -/
theorem no_cantorCube_image (h : SmallDiagonal X) :
    ¬ ∃ Y : Set X, IsClosed Y ∧ ∃ f : Y → OmegaOne → Bool, Continuous f ∧ Surjective f := by
  rintro ⟨Y, hy, f, hf, hs⟩
  have : CompactSpace Y := isCompact_iff_compactSpace.mp hy.isCompact
  have := CantorCubeOmegaOne.separableSpace
  exact not_countablePiWeight_cube (countablePiWeight_image
    (of_injective continuous_subtypeVal Subtype.val_injective h) hf hs
    countableChainCondition_of_separableSpace)

open CardinalFunctions.SuccessorStages Sapirovskii in
private theorem exists_countable_local (h : SmallDiagonal X) {F : Set X} (hc : IsClosed F)
    (hn : F.Nonempty) :
    ∃ x : F, ∃ B : Set (Set F), IsLocalPiBase x B ∧ B.Countable := by
  let I := Stage (ℵ₀ : Cardinal.{u})
  have hI : #I = ℵ₁ := by rw [show I = _ from rfl, cardinal_stage, succ_aleph0]
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ I) := lift_mk_eq'.mp (by
    rw [OrdinalCardinalities.omegaOne, hI, lift_aleph, lift_aleph, Ordinal.lift_one,
      Ordinal.lift_one])
  have hm : ¬ ∃ Y : Set X, IsClosed Y ∧ ∃ f : Y → I → Bool, Continuous f ∧ Surjective f := by
    rintro ⟨Y, hy, f, hf, hs⟩
    refine no_cantorCube_image h ⟨Y, hy, fun y ↦ f y ∘ e,
      continuous_pi fun a ↦ (continuous_apply (e a)).comp hf, ?_⟩
    exact e.injective.surjective_comp_right.comp hs
  obtain ⟨x, B, hb, hs⟩ := exists_isLocalPiBase_mk_lt_of_not_surjective_cube
    (isRegularIndex_stage le_rfl) (not_surjective_cube_of_not_isClosed_surjective_cantorCube hm)
    hc hn
  exact ⟨x, B, hb, le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (hs.trans_eq hI))⟩

/-- Compact Hausdorff spaces with a small diagonal have countable tightness. -/
theorem countablyTight (h : SmallDiagonal X) : CountablyTightSpace X := by
  by_contra hn
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  obtain ⟨y, p, hy, ht⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_freeSequence x hx
      (fun _ hc hn ↦ exists_countable_local h hc hn)
  have he (a b : OmegaOne) (hab : a < b) : y a ≠ y b := fun h ↦
    disjoint_left.mp (hy b) (subset_closure ⟨a, hab, h⟩)
      (subset_closure ⟨b, mem_Ici.mpr le_rfl, rfl⟩)
  have hi : Injective y := fun a b h ↦ le_antisymm
    (le_of_not_gt fun hba ↦ he _ _ hba h.symm) (le_of_not_gt fun hab ↦ he _ _ hab h)
  refine not_countable (countable_of_tendsto h (ht.mono_left ?_) hi)
  intro S hs
  obtain ⟨b, hb⟩ := eventually_atTop.mp hs
  exact mem_cocountable.mpr ((OmegaOne.countable_Iio b).mono fun a ha ↦
    lt_of_not_ge fun hba ↦ ha (hb a hba))

end TopologyByExample.SmallDiagonal
