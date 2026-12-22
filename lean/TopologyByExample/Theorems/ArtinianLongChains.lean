/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianContractions
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.SetTheory.Cardinal.Aleph
import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.TriageBatch4Theorems
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions along the first uncountable ordinal

In an ultraconnected countably compact space every nonempty countable
set of points has a common specialisation. This permits a recursion
along the countable ordinals constructing a chain of principal open
sets that covers an Alexandrov space of cardinality at most aleph one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousMap Function
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.PointedContractions

universe u

variable {X : Type u} [TopologicalSpace X] [CountablyCompactSpace X]

section Ultra

variable [UltraconnectedSpace X]

/-- A nonempty countable family of points in a countably compact ultraconnected
space has a common specialisation. -/
theorem countable_common_specialization {S : Set X} (hs : S.Countable) (hne : S.Nonempty) :
    ∃ z : X, ∀ x ∈ S, x ⤳ z := by
  classical
  have := hs.to_subtype
  let U (x : S) := (closure ({x.val} : Set X))ᶜ
  by_contra hn
  have hcover : univ ⊆ ⋃ x : S, U x := by
    intro z _
    by_contra h
    refine hn ⟨z, fun x hx ↦ specializes_iff_mem_closure.mpr (by_contra fun he ↦ h ?_)⟩
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, he⟩
  obtain ⟨F, hF⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover
    (U := U) (fun _ ↦ isClosed_closure.isOpen_compl) hcover
  have bound (G : Finset S) : ∃ z : X, ∀ x ∈ G, x.val ⤳ z := by
    induction G using Finset.induction_on with
    | empty => exact ⟨hne.choose, fun _ hx ↦ (Finset.notMem_empty _ hx).elim⟩
    | @insert x G _ ih =>
      obtain ⟨y, hy⟩ := ih
      obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x.val y
      refine ⟨z, fun t ht ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht'
      · exact hxz
      exact (hy t ht').trans hyz
  obtain ⟨z, hz⟩ := bound F
  obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp (hF (mem_univ z))
  exact hx' (specializes_iff_mem_closure.mp (hz x hx))

variable [AlexandrovDiscrete X]

private theorem of_countable_initial_segments {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]
    (hi : ∀ i : ι, Countable (Iio i)) (a : ι → X) (ha : Surjective a) (e : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  have step (i : ι) (old : Iio i → X) : ∃ z : X,
      e ⤳ z ∧ a i ⤳ z ∧ ∀ j, old j ⤳ z := by
    have := hi i
    obtain ⟨z, hz⟩ := countable_common_specialization
      (((countable_range old).insert (a i)).insert e) (insert_nonempty _ _)
    exact ⟨z, hz _ (mem_insert _ _), hz _ (mem_insert_of_mem _ (mem_insert _ _)),
      fun j ↦ hz _ (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_range_self j)))⟩
  choose next hn using step
  let c : ι → X := wellFounded_lt.fix fun i old ↦ next i (fun j ↦ old j.val j.property)
  have he (i : ι) : c i = next i (fun j ↦ c j.val) := by
    unfold c
    rw [WellFounded.fix_eq]
  have hc (i : ι) : e ⤳ c i ∧ a i ⤳ c i ∧ ∀ j, j < i → c j ⤳ c i := by
    have h := hn i (fun j ↦ c j.val)
    rw [← he] at h
    exact ⟨h.1, h.2.1, fun j hj ↦ h.2.2 ⟨j, hj⟩⟩
  let d : WithBot ι → X := WithBot.recBotCoe e c
  refine of_specialization_chain d ?_ ?_
  · intro i j h
    induction i using WithBot.recBotCoe with
    | bot =>
      induction j using WithBot.recBotCoe with
      | bot => exact specializes_rfl
      | coe j => exact (hc j).1
    | coe i =>
      induction j using WithBot.recBotCoe with
      | bot => exact (WithBot.not_coe_le_bot i h).elim
      | coe j =>
        rcases (WithBot.coe_le_coe.mp h).eq_or_lt with rfl | hlt
        · exact specializes_rfl
        exact (hc j).2.2 i hlt
  · intro x
    obtain ⟨i, rfl⟩ := ha x
    exact ⟨i, (hc i).2.1⟩

/-- The first uncountable ordinal suffices to obtain pointed contractions
of a countably compact ultraconnected Alexandrov space of size at most aleph one. -/
theorem of_le_aleph_one (h : #X ≤ ℵ₁) (e : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  let ι := (aleph.{u} 1).ord.ToType
  have hi : #ι = ℵ₁ := mk_ord_toType _
  have hs (i : ι) : Countable (Iio i) := by
    have ho : Cardinal.ord #ι = typeLT ι := by
      rw [hi]
      exact (Ordinal.type_toType _).symm
    exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((Cardinal.mk_Iio_lt i ho).trans_eq hi))
  have : Nonempty X := ⟨e⟩
  obtain ⟨g⟩ := (show #X ≤ #ι from h.trans_eq hi.symm)
  exact of_countable_initial_segments hs (invFun g) (invFun_surjective g.injective) e

/-- A countably compact ultraconnected Alexandrov space of size aleph one
admits pointed contractions at all points. -/
theorem of_aleph_one (h : #X = ℵ₁) (e : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} :=
  of_le_aleph_one h.le e

end Ultra

/-- A countably compact normal Alexandrov space of size aleph one has a homotopy unit. -/
theorem admitsHSpace_of_aleph_one [AlexandrovDiscrete X] [NormalSpace X] (h : #X = ℵ₁) :
    AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := mk_ne_zero_iff.mp (h.trans_ne (aleph_pos _).ne')
  have : PSpace X := alexandrov_pSpace
  have := PSpace.ultraconnected_connectedComponent x
  have : CountablyCompactSpace (connectedComponent x) :=
    isCountablyCompact_iff_countablyCompactSpace.mp isClosed_connectedComponent.isCountablyCompact
  have hc : IsClopen (connectedComponent x) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  have hs : #(connectedComponent x) ≤ ℵ₁ := (mk_set_le _).trans_eq h
  exact admitsHSpace_of_clopen hc ⟨x, mem_connectedComponent⟩ (of_le_aleph_one hs _)

end TopologyByExample.PointedContractions
