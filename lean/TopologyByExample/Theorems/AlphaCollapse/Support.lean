/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Blocks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Only the selected pieces affect the quotient profile

On their complement the first property is automatic from cofinite
amalgamation on row-finite inputs, while on their union any selection
test can be carried out in the full collapse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open RowSpectrum

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X} {V : ℕ → Set X}
  {k : Kind} {L : Set ℕ}

/-- Finite inputs may be allowed in the row-finite hypothesis.
The upper bound can itself be taken row-finite. -/
theorem RowSpectrum.BaseOne.upper (h : BaseOne x V) {t : ℕ → Set X}
    (ht : ∀ n, (t n).Countable ∧ Converges x (t n)) (hf : ∀ n i, (V i ∩ t n).Finite) :
    ∃ A, Converges x A ∧ (∀ i, (V i ∩ A).Finite) ∧ ∀ n, (t n \ A).Finite := by
  let S := {n | (t n).Infinite}
  rcases S.eq_empty_or_nonempty with hh | hn
  · refine ⟨∅, fun U _ ↦ finite_empty.subset sdiff_subset,
      fun _ ↦ finite_empty.subset inter_subset_right, fun n ↦ ?_⟩
    exact (not_infinite.mp (show n ∉ S from fun he ↦ (hh.subset he).elim)).subset sdiff_subset
  obtain ⟨e, he⟩ := (to_countable S).exists_eq_range hn
  obtain ⟨A, ha, hd⟩ := h (t ∘ e) (fun n ↦ ⟨(ht _).1, he.symm.subset (mem_range_self _),
    (ht _).2⟩) (fun n ↦ hf (e n))
  obtain ⟨U, hu, hm⟩ := RowSpectrum.trim hf
  refine ⟨U ∩ A, ha.subset inter_subset_right,
    fun i ↦ (hu i).subset (inter_subset_inter Subset.rfl inter_subset_left), fun n ↦ ?_⟩
  by_cases hi : n ∈ S
  · obtain ⟨i, rfl⟩ := he.subset hi
    exact ((hm (e i)).union (hd i)).subset fun a ha ↦
      or_iff_not_imp_left.mpr fun hn ↦ ⟨ha.1, fun h' ↦ ha.2
        ⟨by_contra fun he ↦ hn ⟨ha.1, he⟩, h'⟩⟩
  exact (not_infinite.mp hi).subset sdiff_subset

namespace SequenceBlocks

open Along

variable [T2Space X]

/-- On the complement of the selected pieces all levels hold under
the row-finite hypothesis. -/
theorem complement (h : SequenceBlocks x z V) (hb : @BaseOne X (induced x z univ) x V)
    (L : Set ℕ) (k : Kind) : @SelectsOn X (induced x z L) k x (block V L)ᶜ := by
  refine @SelectsOn.weaken X (induced x z L) x _ .one k ?_ (by cases k <;> decide)
  intro t ht he _
  have hf (n i) : (V i ∩ t n).Finite := by
    by_cases hi : i ∈ L
    · exact finite_empty.subset fun a ha ↦ (he n ha.2 (row_subset hi ha.1)).elim
    exact ((h.converges_iff _).mp (ht n).2.2).2 i hi
  obtain ⟨A, ha, hu, hd⟩ := @BaseOne.upper X (induced x z univ) x V hb t
    (fun n ↦ ⟨(ht n).1, ((h.converges_iff _).mp (ht n).2.2).1⟩) hf
  exact @Rows.solution X (induced x z L) x t .one ht A
    ((h.converges_iff _).mpr ⟨ha, fun i _ ↦ hu i⟩) hd

/-- The profile of the partial collapse is the profile of one
union of rows in the full collapse. -/
theorem success_iff (h : SequenceBlocks x z V) (hb : @BaseOne X (induced x z univ) x V) :
    L ∈ Along.success x z k ↔ L ∈ @RowSpectrum.success X (induced x z univ) x V k := by
  rw [Along.selects h.tends, ← @selectsOn_univ X k x (induced x z L)]
  constructor
  · intro ht
    exact SelectsOn.congr (@SelectsOn.mono X (induced x z L) x _ _ k ht
      (subset_univ _)) (fun _ ha ↦ h.on_block ha)
  intro ht
  have hu : @SelectsOn X (induced x z L) k x (block V L) :=
    SelectsOn.congr ht (fun _ ha ↦ (h.on_block ha).symm)
  have hw := @SelectsOn.union X k x _ _ (induced x z L) hu (h.complement hb L k)
  rwa [union_compl_self] at hw

end SequenceBlocks

end TopologyByExample.Alpha
