/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Assembly
public import TopologyByExample.Theorems.NoetherianBase.Density

/-!
# Two disjoint regions and an antichain of π-weight size

In each of two disjoint regions choose a sequence in which no earlier member
lies inside a later one. Complementing the second sequence reverses this
obstruction to inclusion, so the two sequences together give an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] {U V W : Set X}

/-- Until we reach π-weight, the earlier choices fail to refine some region. -/
theorem decreasing_choices (κ : Cardinal.{0}) (hκ : κ ≤ piSize U) :
    ∃ f : κ.ord.ToType → Set X, (∀ i, f i ∈ RO U) ∧ ∀ i j, i < j → ¬f i ⊆ f j := by
  let D := {V // Region V ∧ V ⊆ U}
  have step (i : κ.ord.ToType) (g : Iio i → D) :
      ∃ V : D, ∀ j, ¬(g j).val ⊆ V.val := by
    by_contra! h
    let F := range (fun j ↦ (g j).val)
    have hf : HasPiBase U F := by
      refine ⟨?_, fun W hw hs ↦ ?_⟩
      · rintro _ ⟨j, rfl⟩
        exact (g j).property
      · obtain ⟨j, hj⟩ := h ⟨W, hw, hs⟩
        exact ⟨_, mem_range_self j, hj⟩
    have hi := mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    exact (hi.trans_eq (mk_ord_toType κ)).not_ge (hκ.trans (hf.bound.trans mk_range_le))
  choose next hn using step
  let f : κ.ord.ToType → D :=
    wellFounded_lt.fix fun i rec ↦ next i (fun j ↦ rec j j.property)
  have he (i) : f i = next i (fun j ↦ f j) := WellFounded.fix_eq _ _ _
  refine ⟨fun i ↦ (f i).val, fun i ↦ ⟨(f i).property.1.1, (f i).property.2⟩, ?_⟩
  intro i j hij
  change ¬(f i).val ⊆ (f j).val
  rw [he j]
  exact hn j (fun t ↦ f t) ⟨i, hij⟩

theorem relative_complement_le {A B : Set X} (ha : A ∈ RO W) (hb : B ∈ RO W)
    (h : W \ closure B ⊆ W \ closure A) : A ⊆ B := by
  apply regular_le_of_closure ha.1.isOpen hb.1
  intro x hx
  by_contra hn
  exact (h ⟨ha.2 hx, hn⟩).2 (subset_closure hx)

/-- The two regions need only have π-weight at least as large as the requested
index set. -/
theorem antichain_of_split (hu : IsRegularOpen U) (hv : IsRegularOpen V)
    (hw : IsRegularOpen W) (hvu : V ⊆ U) (hwu : W ⊆ U) (hd : Disjoint V W)
    (Y : Type) (hy : #Y ≤ piSize V) (hy' : #Y ≤ piSize W) :
    HasAntichain U Y := by
  obtain ⟨f, hf, ht⟩ := decreasing_choices #Y hy
  obtain ⟨g, hg, hs⟩ := decreasing_choices #Y hy'
  let G (i) := W \ closure (g i)
  have hG (i) : G i ∈ RO W := ⟨regular_sdiff hw (hg i).1.isOpen, sdiff_subset⟩
  suffices HasAntichain U (#Y).ord.ToType from this.smaller (mk_ord_toType #Y).ge
  refine ⟨fun i ↦ interior (closure (f i ∪ G i)), fun i ↦ combine_mem hu
    ((hf i).2.trans hvu) ((hG i).2.trans hwu), fun i j h ↦ ?_⟩
  rcases lt_trichotomy i j with hij | hij | hij
  · exact (ht i j hij (combine_subset hv.isOpen hd (hf i) (hf j) (hG j).2 h)).elim
  · exact hij
  · dsimp only at h
    rw [union_comm (f i), union_comm (f j)] at h
    exact (hs j i hij (relative_complement_le (hg j) (hg i)
      (combine_subset hw.isOpen hd.symm (hG i) (hG j) (hf j).2 h))).elim

end TopologyByExample.NoetherianBase
