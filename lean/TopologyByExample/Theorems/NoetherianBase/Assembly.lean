/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Regular

/-!
# Combining incomparable families in disjoint regions

Regularising a union of regular open subsets of disjoint open regions preserves
each part inside its own region. We use this to encode products by antichains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {U V W : Set X}

/-- The regular open join of a family. -/
def assemble (A : I → Set X) : Set X := interior (closure (⋃ i, A i))

theorem assemble_mem (hu : IsRegularOpen U) {A : I → Set X} (ha : ∀ i, A i ⊆ U) :
    assemble A ∈ RO U :=
  ⟨isRegularOpen_interior_closure _, regular_mono (iUnion_subset ha) hu⟩

theorem assemble_trace {P A : I → Set X}
    (ho : ∀ i, IsOpen (P i)) (hd : Pairwise (fun i j ↦ Disjoint (P i) (P j)))
    (ha : ∀ i, A i ∈ RO (P i)) (i : I) : assemble A ∩ P i = A i := by
  refine (local_regular_mono (ho i) ?_ (ha i).1).antisymm
    (subset_inter ((ha i).1.isOpen.subset_interior_closure.trans
      (interior_mono (closure_mono (subset_iUnion _ i)))) (ha i).2)
  rintro x ⟨hx, hxi⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hx
  by_cases hij : i = j
  · exact hij ▸ hj
  · exact (disjoint_left.mp (hd hij) hxi ((ha j).2 hj)).elim

theorem combine_mem (hu : IsRegularOpen U) {A B : Set X} (ha : A ⊆ U) (hb : B ⊆ U) :
    interior (closure (A ∪ B)) ∈ RO U :=
  ⟨isRegularOpen_interior_closure _, regular_mono (union_subset ha hb) hu⟩

theorem combine_subset {A B C D : Set X} (hv : IsOpen V) (hd : Disjoint V W)
    (ha : A ∈ RO V) (hc : C ∈ RO V) (ht : D ⊆ W)
    (h : interior (closure (A ∪ B)) ⊆ interior (closure (C ∪ D))) : A ⊆ C := by
  refine subset_trans (subset_inter
    (((ha.1.isOpen.subset_interior_closure.trans
      (interior_mono (closure_mono subset_union_left))).trans h)) ha.2)
    (local_regular_mono hv ?_ hc.1)
  rintro x ⟨hx, hvx⟩
  exact hx.elim id fun hx' ↦ (disjoint_left.mp hd hvx (ht hx')).elim

/-- An inclusion antichain indexed by `Y` in the regular open sets below `U`. -/
def HasAntichain (U : Set X) (Y : Type) : Prop :=
  ∃ f : Y → Set X, (∀ y, f y ∈ RO U) ∧ ∀ x y, f x ⊆ f y → x = y

theorem HasAntichain.smaller {Y Z : Type} (h : HasAntichain U Y) (hZ : #Z ≤ #Y) :
    HasAntichain U Z := by
  obtain ⟨e⟩ := (Cardinal.le_def Z Y).mp hZ
  obtain ⟨f, hf, hg⟩ := h
  exact ⟨f ∘ e, fun _ ↦ hf _, fun _ _ h ↦ e.injective (hg _ _ h)⟩

theorem HasAntichain.product {Y : I → Type} {P : I → Set X} (hu : IsRegularOpen U)
    (ho : ∀ i, IsOpen (P i)) (hs : ∀ i, P i ⊆ U)
    (hd : Pairwise (fun i j ↦ Disjoint (P i) (P j)))
    (h : ∀ i, HasAntichain (P i) (Y i)) : HasAntichain U (∀ i, Y i) := by
  choose f hf hg using h
  let F (y : ∀ i, Y i) (i : I) := f i (y i)
  refine ⟨fun y ↦ assemble (F y), fun y ↦ assemble_mem hu (fun i ↦
    (hf i _).2.trans (hs i)), fun x y hxy ↦ funext fun i ↦ hg i _ _ ?_⟩
  have he (y : ∀ i, Y i) : assemble (F y) ∩ P i = f i (y i) :=
    assemble_trace ho hd (fun j ↦ hf j (y j)) i
  rw [← he x, ← he y]
  exact inter_subset_inter_left _ hxy

end TopologyByExample.NoetherianBase
