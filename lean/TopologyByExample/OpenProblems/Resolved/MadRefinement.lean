/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# Almost disjoint refinements of positive sets

For TBE-OP-0191 we choose a fresh member of the given maximal almost disjoint family
at each stage of an enumeration of the positive sets. The assumption that the almost
disjointness number equals the continuum ensures that earlier choices are never maximal
on the current positive set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.MadRefinement

open Solutions.TbeOp0201 BetaNatAndUltrafilters

/-- Under `𝔞 = 𝔠` every maximal almost disjoint family has an almost disjoint refinement
of the family of its positive sets. -/
theorem refinement_of_almostDisjointNumber_eq_continuum (ha : almostDisjointNumber = 𝔠) :
    EveryMadFamilyIplusAdRefinement := by
  classical
  intro 𝒜 h𝒜
  let P : Set (Set ℕ) := {X | ¬ InIdeal 𝒜 X}
  let I := (#P).ord.ToType
  have hI : #I = #P := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hI
  have step (i : I) (prev : ∀ j < i, 𝒜) :
      ∃ A : 𝒜, ((e i).val ∩ A.val).Infinite ∧ ∀ j (h : j < i), A ≠ prev j h := by
    let D := range fun j : Iio i => (prev j.val j.property).val
    have hD : D ⊆ 𝒜 := by
      rintro _ ⟨j, rfl⟩
      exact (prev j.val j.property).property
    have hcard : #D < almostDisjointNumber := by
      rw [ha]
      calc
        #D ≤ #(Iio i) := mk_range_le
        _ < #I := mk_Iio_lt i (by rw [hI, Ordinal.type_toType])
        _ ≤ 𝔠 := hI.le.trans ((mk_set_le P).trans_eq mk_set_nat)
    have hpos : ¬ InIdeal D (e i).val := fun h => (e i).property (h.mono_family hD)
    obtain ⟨Y, hY, hinf, hfin⟩ :=
      exists_ad_subset_of_card_lt ((mad_pairwiseAD h𝒜).mono hD) hcard hpos
    obtain ⟨A, hA, hYA⟩ := mad_exists_infinite_inter h𝒜 hinf
    refine ⟨⟨A, hA⟩, hYA.mono (inter_subset_inter hY (Subset.refl _)), ?_⟩
    intro j hj h
    apply hYA
    exact hfin A ⟨⟨j, hj⟩, congrArg Subtype.val h.symm⟩
  choose f hf using step
  let a : I → 𝒜 := WellFoundedLT.fix f
  have spec (i : I) : ((e i).val ∩ (a i).val).Infinite ∧ ∀ j < i, a i ≠ a j := by
    have he : a i = f i (fun j _ => a j) := by
      conv_lhs => unfold a; rw [WellFoundedLT.fix_eq]
    rw [he]
    exact hf i _
  have inj : Function.Injective a := by
    intro i j h
    rcases lt_trichotomy i j with lt | eq | gt
    · exact ((spec j).2 i lt h.symm).elim
    · exact eq
    · exact ((spec i).2 j gt h).elim
  refine ⟨range fun i => (e i).val ∩ (a i).val, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (spec i).1
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    have hneq : (a i).val ≠ (a j).val := by
      intro h
      exact hne (by rw [inj (Subtype.ext h)])
    exact (mad_pairwiseAD h𝒜 _ (a i).property _ (a j).property hneq).subset
      (inter_subset_inter inter_subset_right inter_subset_right)
  · intro X hX
    have hx : X ∈ P := by
      rintro ⟨F, hF, hfin⟩
      exact hX F hF hfin
    obtain ⟨i, hi⟩ := e.surjective ⟨X, hx⟩
    refine ⟨(e i).val ∩ (a i).val, ⟨i, rfl⟩, ?_⟩
    rw [hi]
    exact inter_subset_left

/-- The positive consistency side of TBE-OP-0191 under CH. -/
theorem refinement_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    EveryMadFamilyIplusAdRefinement :=
  refinement_of_almostDisjointNumber_eq_continuum
    ((almostDisjointNumber_eq_aleph_one_of_ch h).trans h.symm)

end TopologyByExample.OpenProblems.Resolved.MadRefinement
