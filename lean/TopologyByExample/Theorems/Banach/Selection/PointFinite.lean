/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Local
public import TopologyByExample.Theorems.CollectionwiseNormal
import Mathlib.Data.Set.Card

/-!
# Point-finite covers on collectionwise normal spaces

A closed set covered point-finitely by open sets with countable
selection covers has such a cover itself. At a fixed multiplicity the
membership patterns form a discrete family. Expand them to disjoint
open sets, combining even uncountably many local choices into countably
many. Handle lower multiplicities first and remove open neighborhoods
of them, so all expansions start from closed families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.HasSelectionCover

variable {X E ι : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]
  [TopologicalSpace E] [Nonempty E] {F : X → Set E} {s : Set X}

/-- Collectionwise normality combines choices given on the members of
a partition of a closed set into relatively open pieces. -/
theorem of_locally_constant_labels (hs : IsClosed s) (l : X → ι)
    (hl : ∀ x ∈ s, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ s, y ∈ W → l y = l x)
    (hc : ∀ i, HasSelectionCover F {x | x ∈ s ∧ l x = i}) : HasSelectionCover F s := by
  let A (i : ι) := {x | x ∈ s ∧ l x = i}
  have hlocal (x : X) :
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ s, y ∈ W → l y = l x := by
    by_cases hx : x ∈ s
    · exact hl x hx
    · exact ⟨sᶜ, hs.isOpen_compl, hx, fun _ hy hn ↦ (hn hy).elim⟩
  have hclosed (i : ι) : IsClosed (A i) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases h : x ∈ s
    · obtain ⟨W, ho, hw, he⟩ := hlocal x
      exact ⟨W, fun y hy h' ↦ hx ⟨h, (he y h'.1 hy).symm.trans h'.2⟩, ho, hw⟩
    · exact ⟨sᶜ, fun _ hy h' ↦ hy h'.1, hs.isOpen_compl, h⟩
  have hd : IsDiscreteFamily A := by
    intro x
    obtain ⟨W, ho, hw, he⟩ := hlocal x
    refine ⟨W, ho, hw, ?_⟩
    rintro i j ⟨y, hy, hys, rfl⟩ ⟨z, hz, hzs, rfl⟩
    exact (he y hys hy).trans (he z hzs hz).symm
  obtain ⟨U, hu, hsub, hdis⟩ :=
    CollectionwiseNormalSpace.disjoint_open_expansion A hclosed hd
  choose V hv hVsub hvg using fun i ↦ (hc i).exists_open
  have hh := disjoint_iUnion (U := fun i ↦ U i ∩ V i) (fun i ↦ (hu i).inter (hv i))
    (fun _ _ h ↦ (hdis h).mono inter_subset_left inter_subset_left)
    (fun i ↦ (hvg i).mono inter_subset_right)
  exact hh.mono fun x hx ↦ mem_iUnion.mpr
    ⟨l x, hsub _ ⟨hx, rfl⟩, hVsub _ ⟨hx, rfl⟩⟩

omit [CollectionwiseNormalSpace X] in
/-- The labels in a point-finite open cover persist on a neighborhood
of each point. -/
theorem exists_labels_subset {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) {x : X}
    (hf : {i | x ∈ U i}.Finite) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, {i | x ∈ U i} ⊆ {i | y ∈ U i} :=
  ⟨_, hf.isOpen_biInter (f := U) (fun i _ ↦ ho i),
    mem_iInter₂.mpr (fun _ hi ↦ hi), fun _ hy _ hi ↦ mem_iInter₂.mp hy _ hi⟩

/-- Point-finite families suffice on a closed piece. No finiteness
condition is imposed on the family outside this piece. -/
theorem of_pointFinite {U : ι → Set X} (hs : IsClosed s) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ i, HasSelectionCover F (U i)) (hcov : s ⊆ ⋃ i, U i)
    (hf : ∀ x ∈ s, {i | x ∈ U i}.Finite) : HasSelectionCover F s := by
  let l (x : X) := {i | x ∈ U i}
  let A (n : ℕ) := {x | x ∈ s ∧ (l x).ncard ≤ n}
  have hne (x : X) (hx : x ∈ s) : (l x).Nonempty := mem_iUnion.mp (hcov hx)
  have hclosed (n : ℕ) : IsClosed (A n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases h : x ∈ s
    · obtain ⟨W, hW, hw, hsub⟩ := exists_labels_subset ho (hf x h)
      exact ⟨W, fun y hy h' ↦ hx ⟨h, (ncard_le_ncard (hsub y hy)
        (hf y h'.1)).trans h'.2⟩, hW, hw⟩
    · exact ⟨sᶜ, fun _ hy h' ↦ hy h'.1, hs.isOpen_compl, h⟩
  have hh (n : ℕ) : HasSelectionCover F (A n) := by
    induction n with
    | zero =>
      refine (empty _).mono fun x hx ↦ ?_
      exact ((hne x hx.1).ncard_pos (hf x hx.1)).not_ge hx.2 |>.elim
    | succ n ih =>
      obtain ⟨V, hV, hsub, hgood⟩ := ih.exists_open
      let B := A (n + 1) \ V
      have hcard (x : X) (hx : x ∈ B) : (l x).ncard = n + 1 :=
        hx.1.2.antisymm (Nat.succ_le_of_lt (not_le.mp fun h ↦ hx.2 (hsub ⟨hx.1.1, h⟩)))
      have hloc (x : X) (hx : x ∈ B) :
          ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ B, y ∈ W → l y = l x := by
        obtain ⟨W, hW, hw, hle⟩ := exists_labels_subset ho (hf x hx.1.1)
        exact ⟨W, hW, hw, fun y hy hyw ↦ (eq_of_subset_of_ncard_le (hle y hyw)
          ((hcard y hy).trans (hcard x hx).symm).le (hf y hy.1.1)).symm⟩
      have hh : HasSelectionCover F B := by
        refine of_locally_constant_labels ((hclosed _).sdiff hV) l hloc fun t ↦ ?_
        rcases t.eq_empty_or_nonempty with ht | ⟨i, hi⟩
        · refine (empty _).mono fun x hx ↦ ?_
          exact ((hne x hx.1.1.1).ne_empty (hx.2.trans ht)).elim
        · exact (hc i).mono fun x hx ↦ (show i ∈ l x from hx.2.symm ▸ hi)
      exact (hh.union hgood).mono fun _ hx ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hx, h⟩
  exact (iUnion hh).mono fun x hx ↦ mem_iUnion.mpr ⟨(l x).ncard, hx, le_rfl⟩

end TopologyByExample.Banach.HasSelectionCover
