/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Small families and cardinal assumptions

Every MAD family has size at least ℵ₁. Every discrete cover of a nonempty crowded
Baire T₁ space has size at least ℵ₁, since each discrete subset is nowhere dense.
Under CH these lower bounds exclude examples of size strictly below the continuum.
The bounding and dominating number questions use the respective strict lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.CardinalObstructions

open BetaNatAndUltrafilters Opit1SetTheoretic Opit2Ch18To37 RecentProgress3Part2

/-- TBE-OP-2148 has false premise under CH. -/
theorem chain (h : (𝔠 : Cardinal.{0}) = ℵ₁) : UnboundedRfChainOfLengthContinuumWithoutCh :=
  fun hn => (hn h).elim

/-- TBE-OP-2560 has false premise when the bounding number exceeds ℵ₁. -/
theorem gap (h : CardinalCharacteristics.boundingNumber ≠ ℵ₁) :
    NyikosBoundingAlephOneImpliesTightGapNatNat :=
  fun hb => (h hb).elim

/-- TBE-OP-3416 contradicts the lower bound for the size of a MAD family under CH. -/
theorem katetov (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ HrusakKatetovMaximalMadSizeLtContinuumConsistent := by
  rintro ⟨A, hA, hlt⟩
  exact hlt.not_ge (h.le.trans (CardinalCharacteristics.aleph_one_le_almostDisjointNumber.trans
    (CardinalCharacteristics.almostDisjointNumber_le_of_witness hA.1)))

private theorem dominating_eq :
    OpenProblems.dominatingNumber = CardinalCharacteristics.dominatingNumber := by
  unfold OpenProblems.dominatingNumber CardinalCharacteristics.dominatingNumber
  congr 1
  ext κ
  simp only [mem_ofPred_eq, CardinalCharacteristics.IsDominating, EventuallyLeNat,
    Filter.EventuallyLE, eventually_atTop]
  exact exists_congr fun _ => and_comm

/-- TBE-OP-3423 requires dominating number ℵ₁. -/
theorem oval (h : CardinalCharacteristics.dominatingNumber ≠ ℵ₁) :
    ¬ NyikosDominatingAlephOneStrongQSeqDenseOvalNoPPoint :=
  fun hp => h (dominating_eq.symm.trans hp.1)

private theorem discrete_nowhere_dense {X : Type} [TopologicalSpace X] [T1Space X]
    (hc : IsCrowdedSpace X) {D : Set X} (hd : IsDiscrete D) : IsNowhereDense D := by
  rw [isNowhereDense_iff_disjoint, Set.disjoint_left]
  intro x hx hi
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxu : x ∈ U := ((show x ∈ U ∩ D by rw [he]; exact rfl)).1
  have hsub : U ∩ closure D ⊆ {x} := by
    have hs := hu.inter_closure (t := D)
    rwa [he, isClosed_singleton.closure_eq] at hs
  apply hc x
  have hEq : U ∩ interior (closure D) = {x} :=
    (inter_subset_inter_right _ interior_subset |>.trans hsub).antisymm
      (singleton_subset_iff.mpr ⟨hxu, hi⟩)
  exact hEq ▸ hu.inter isOpen_interior

/-- TBE-OP-3855 fails under CH by the Baire property. -/
theorem discreteCover (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BellaZfcBaireGDeltaDiagonalDiscreteCoverLtContinuum := by
  rintro ⟨X, t, hne, _, ht, hb, hc, _, hlt⟩
  have hmem : ∃ (ι : Type) (D : ι → Set X),
      #ι = discreteCoverNum X ∧ (∀ i, IsDiscrete (D i)) ∧ ⋃ i, D i = Set.univ := by
    unfold discreteCoverNum
    apply csInf_mem (s := {κ : Cardinal.{0} | ∃ (ι : Type) (D : ι → Set X),
      #ι = κ ∧ (∀ i, IsDiscrete (D i)) ∧ ⋃ i, D i = Set.univ})
    refine ⟨#X, X, fun x => {x}, rfl, fun x => (Set.finite_singleton x).isDiscrete, ?_⟩
    exact iUnion_of_singleton X
  obtain ⟨ι, D, hι, hd, hu⟩ := hmem
  have hsmall : #ι < ℵ₁ := hι.trans_lt (hlt.trans_eq h)
  rw [← succ_aleph0, Order.lt_succ_iff, mk_le_aleph0_iff] at hsmall
  have hm := isMeagre_iUnion (fun i => (discrete_nowhere_dense hc (hd i)).isMeagre)
  rw [hu] at hm
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

/-- TBE-OP-4077 has no pair of eligible cardinals under CH. -/
theorem monotonicity (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    WatsonBaEuclideanCardinalMonotonicity :=
  fun _ _ _ _ hk hlt hm => (hlt.not_ge (hm.trans (h.le.trans hk))).elim

end TopologyByExample.OpenProblems.Resolved.CardinalObstructions
