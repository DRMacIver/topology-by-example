/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Sheet
public import TopologyByExample.Spaces.UniversalHI.Covers

/-!
# A three-set fold adapted to prescribed neighbourhoods

Disjoint closed sets A and B give a fold whose first turn lies near A and whose
second turn lies near B. This lets us join three partial choices at their turns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X ι : Type*} [TopologicalSpace X]

/-- The three sheets of a fold. Left and middle miss A and can meet only in U.
Right and middle miss B and can meet only in V. -/
structure Fold (A B U V : Set X) where
  /-- The closed sheet containing B. -/
  left : Set X
  /-- The connecting sheet avoiding both A and B. -/
  middle : Set X
  /-- The closed sheet containing A. -/
  right : Set X
  hl : IsClosed left
  hm : IsClosed middle
  hr : IsClosed right
  cover : left ∪ middle ∪ right = univ
  leRight : A ⊆ right
  leLeft : B ⊆ left
  separate : Disjoint left right
  first : left ∩ middle ⊆ U
  second : middle ∩ right ⊆ V
  leftMiss : Disjoint (left ∪ middle) A
  rightMiss : Disjoint (middle ∪ right) B

/-- Produce a fold from the Krasinkiewicz–Minc criterion with independently prescribed
open neighbourhoods for its two turns. -/
theorem exists_fold [CompactSpace X] [T2Space X] (hn : HasNestedSubcontinua X)
    {A B U V : Set X} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    (hu : IsOpen U) (hv : IsOpen V) (hau : A ⊆ U) (hbv : B ⊆ V) :
    Nonempty (Fold A B U V) := by
  obtain ⟨W, hw, haw, hwu⟩ := normal_exists_closure_subset ha (hu.inter hb.isOpen_compl)
    (subset_inter hau (subset_compl_iff_disjoint_right.mpr hd))
  obtain ⟨Z, hz, hbz, hzv⟩ := normal_exists_closure_subset hb (hv.inter ha.isOpen_compl)
    (subset_inter hbv (subset_compl_iff_disjoint_right.mpr hd.symm))
  have hba : B ⊆ interior Wᶜ := by
    rw [interior_compl]
    exact fun _ h h' ↦ (hwu h').2 h
  have hab : A ⊆ interior Zᶜ := by
    rw [interior_compl]
    exact fun _ h h' ↦ (hzv h').2 h
  obtain ⟨L, M, N, hl, hm, hr, hc, hbl, han, hlw, hnz, hlr, hlm, hmn, hmb, hma⟩ :=
    UniversalHI.three_set_fold hn hw.isClosed_compl hz.isClosed_compl hb ha hba hab
      (disjoint_compl_right.mono_left hbz) (disjoint_compl_right.mono_left haw)
  simp only [interior_compl, compl_compl] at hlm hmn
  exact ⟨⟨L, M, N, hl, hm, hr, hc, han, hbl, hlr, hlm.trans (hwu.trans inter_subset_left),
    hmn.trans (hzv.trans inter_subset_left),
    disjoint_union_left.mpr ⟨hlr.mono_right han, hma⟩,
    disjoint_union_left.mpr ⟨hmb, hlr.symm.mono_right hbl⟩⟩⟩

namespace Sheet

variable {P : ι → Set X} {R : ι → ι → Prop} {A B D : Set X}
  (S T W : Sheet P R) (F : Fold A B (S.compatible T) (T.compatible W ∩ Dᶜ))

/-- Take the indicated choice on each of the three pieces of a fold. -/
def stitch : Sheet P R :=
  let left := (S.restrict F.hl).join (T.restrict F.hm)
    (fun _ _ _ hi hj ↦ F.first ⟨hi.2, hj.2⟩ hi.1 hj.1)
  left.join (W.restrict F.hr) (by
    rintro x i j (hi | hi) hj
    · exact (disjoint_left.mp F.separate hi.2 hj.2).elim
    · exact (F.second ⟨hi.2, hj.2⟩).1 hi.1 hj.1)

/-- The three closed occurrences of each label in the joined choice. -/
theorem region_stitch (i : ι) :
    (S.stitch T W F).region i =
      S.region i ∩ F.left ∪ T.region i ∩ F.middle ∪ W.region i ∩ F.right :=
  rfl

end Sheet

end TopologyByExample.HISpanZero
