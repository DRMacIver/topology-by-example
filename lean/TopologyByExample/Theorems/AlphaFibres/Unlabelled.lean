/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Deletion
public import TopologyByExample.Theorems.AlphaFibres.Moving
import all TopologyByExample.Theorems.AlphaQuotients.DeleteTips
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Deletion and separation without a labelling of the tips

Pseudonormality is unchanged by adding finitely many traces.
For families of size less than the bounding number even the first
property passes to every proper image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.PsiPartitions.Data

variable {I J : Type} (A : Data I) (B : Data J)

/-- A partitioner may be changed on a finite union of traces without
affecting its action on any remaining trace. -/
theorem pseudonormal_of_finite_extension (hp : PseudonormalSpace A.Space)
    (he : range A.trace ⊆ range B.trace) (hd : (range B.trace \ range A.trace).Finite) :
    PseudonormalSpace B.Space := by
  classical
  choose e hb using fun i ↦ he (mem_range_self i)
  have hi : Injective e := fun i j h ↦ A.injective
    ((hb i).symm.trans ((congrArg B.trace h).trans (hb j)))
  let D := (range e)ᶜ
  have hf : D.Finite := by
    refine (hd.preimage B.injective.injOn).subset fun j hj ↦ ⟨mem_range_self _, ?_⟩
    rintro ⟨i, he⟩
    exact hj ⟨i, B.injective ((hb i).trans he)⟩
  apply B.pseudonormalSpace_iff.mpr
  intro S hs
  obtain ⟨Z, hz, ht⟩ := A.pseudonormalSpace_iff.mp hp _ (hs.preimage hi)
  let U (T : Set J) := ⋃ j ∈ T, B.trace j
  have small (j : J) {T : Set J} (h : T ⊆ D) (hn : j ∉ T) : (B.trace j ∩ U T).Finite := by
    apply ((hf.subset h).biUnion fun k hk ↦ B.finite (show j ≠ k by
      rintro rfl; exact hn hk)).subset
    rintro a ⟨ha, he⟩
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp he
    exact mem_iUnion₂.mpr ⟨k, hk, ha, hm⟩
  refine ⟨Z \ U D ∪ U (D ∩ S), fun j hj ↦ ?_, fun j hj ↦ ?_⟩
  · by_cases h : j ∈ D
    · exact finite_empty.subset fun a ha ↦ (ha.2 (.inr
        (mem_iUnion₂.mpr ⟨j, ⟨h, hj⟩, ha.1⟩))).elim
    obtain ⟨i, rfl⟩ := not_not.mp h
    have ht := hz i hj
    rw [← hb] at ht
    exact (ht.union (small _ Subset.rfl h)).subset fun a ha ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨ha.1, fun he ↦ ha.2 (.inl
        ⟨he, fun hm ↦ hn ⟨ha.1, hm⟩⟩)⟩
  have hv := small j (T := D ∩ S) inter_subset_left fun h ↦ hj h.2
  by_cases h : j ∈ D
  · exact hv.subset fun a ha ↦ ⟨ha.1,
      ha.2.resolve_left fun h' ↦ h'.2 (mem_iUnion₂.mpr ⟨j, h, ha.1⟩)⟩
  obtain ⟨i, rfl⟩ := not_not.mp h
  have ht := ht i hj
  rw [← hb] at ht
  exact (ht.union hv).subset fun a ha ↦ ha.2.imp (fun h ↦ ⟨ha.1, h.1⟩) (fun h ↦ ⟨ha.1, h⟩)

end TopologyByExample.PsiPartitions.Data

namespace TopologyByExample.Alpha.Psi

open CardinalCharacteristics PsiPartitions

variable {A B : Set (Set ℕ)} {k : Kind}

theorem allProper_iff (ha : IsAlmostDisjointFamily A) :
    AllProperImages k (OnePoint (PsiSpace A)) ↔
      ∀ B ⊆ A, Space k (OnePoint (PsiSpace B)) := by
  have he := (labelled ha).allProper_iff_subfamily (k := k)
  unfold Data.compactum Data.Space at he
  rwa [show range (labelled ha).trace = A from Subtype.range_coe] at he

theorem small_allProper (ha : IsAlmostDisjointFamily A) (hs : #A < boundingNumber) :
    AllProperImages .one (OnePoint (PsiSpace A)) := by
  apply (allProper_iff ha).mpr
  intro B hb
  have ht : IsAlmostDisjointFamily B :=
    ⟨fun b h ↦ ha.infinite_members b (hb h), ha.finite_inter.mono hb⟩
  exact (space_iff ht).mpr (Orthogonal.one_of_small ((mk_le_mk_of_subset hb).trans_lt hs))

theorem moving_one (ha : IsAlmostDisjointFamily A) :
    Motion.Level (OnePoint (PsiSpace A)) .one ↔
      Space .one (OnePoint (PsiSpace A)) ∧ PseudonormalSpace (PsiSpace A) := by
  have he := (labelled ha).moving_one_iff
  unfold Data.compactum Data.Space at he
  rwa [show range (labelled ha).trace = A from Subtype.range_coe] at he

theorem pseudonormal_moving (ha : IsAlmostDisjointFamily A) :
    [PseudonormalSpace (PsiSpace A), MovingOpen (∞ : OnePoint (PsiSpace A)),
      MovingTails (∞ : OnePoint (PsiSpace A))].TFAE := by
  have he := (labelled ha).pseudonormal_moving
  unfold Data.compactum Data.Space at he
  rwa [show range (labelled ha).trace = A from Subtype.range_coe] at he

theorem pseudonormal_extend (ha : IsAlmostDisjointFamily A) (hb : IsAlmostDisjointFamily B)
    (hp : PseudonormalSpace (PsiSpace A)) (hs : A ⊆ B) (hd : (B \ A).Finite) :
    PseudonormalSpace (PsiSpace B) := by
  have he := (labelled ha).pseudonormal_of_finite_extension (labelled hb)
  unfold Data.Space at he
  rw [show range (labelled ha).trace = A from Subtype.range_coe,
    show range (labelled hb).trace = B from Subtype.range_coe] at he
  exact he hp hs hd

theorem subtraces (ha : IsAlmostDisjointFamily A)
    (h : MovingRows (∞ : OnePoint (PsiSpace A))) {e : ℕ → Set ℕ}
    (he : Injective e) (hm : ∀ n, e n ∈ A) (b : ℕ → Set ℕ)
    (hs : ∀ i, b i ⊆ e i) (hi : ∀ i, (b i).Infinite) :
    ∃ D, Orthogonal.Avoids (A \ range e) D ∧ {i | (b i ∩ D).Infinite}.Infinite := by
  have ht : (labelled ha).Subtraces := by
    have hh := (labelled ha).subtraces_of_movingRows
    unfold Data.compactum Data.Space at hh
    rw [show range (labelled ha).trace = A from Subtype.range_coe] at hh
    exact hh h
  let t (n) : A := ⟨e n, hm n⟩
  obtain ⟨D, hd, hf⟩ := ht t (fun _ _ h ↦ he (congrArg Subtype.val h)) b hs hi
  refine ⟨D, fun a ha ↦ hd a ⟨⟨a, ha.1⟩, ?_, rfl⟩, hf⟩
  rintro ⟨i, he⟩
  exact ha.2 ⟨i, congrArg Subtype.val he⟩

end TopologyByExample.Alpha.Psi
