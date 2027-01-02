/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Cutoffs
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Excluding chosen supports from the fourth property

For each set orthogonal to the intended fourth ideal, require that
only finitely many labels meet their designated high tails. This
is expressible by orthogonality tests. It puts no restrictions on a
union of visible rows in the intended ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple

/-- Forbid selectors of infinitely many high tails along any
orthogonal set of groups. -/
def extraTests (E : Set (Set ℕ)) (f : Set ℕ → ℕ → ℕ) : Set (Set D) :=
  {C | (∀ i, (row i ∩ C).Finite) ∧ ∃ R, Triple.Orthogonal E R ∧ C ⊆ high f R}

variable {E : Set (Set ℕ)} {f : Set ℕ → ℕ → ℕ} {T : Set (Set D)} {L : Set ℕ}

/-- The only obstruction is visiting high tails at infinitely many labels. -/
theorem avoids_iff (A : Set D) :
    Avoids (extraTests E f) A ↔
      ∀ R, Triple.Orthogonal E R → (used (A ∩ high f R)).Finite := by
  constructor
  · intro ha R hr
    let S := used (A ∩ high f R)
    choose u hu using fun i : S ↦ (mem_used (i := i.val) (A := A ∩ high f R)).mp i.property
    let g (i : S) : D := (i.val, u i)
    have he : range g ∈ extraTests E f := by
      refine ⟨fun i ↦ Set.Subsingleton.finite ?_, R, hr, range_subset_iff.mpr fun i ↦ (hu i).2⟩
      rintro _ ⟨ha, i, rfl⟩ _ ⟨hb, j, rfl⟩
      exact congrArg g (Subtype.ext ((show i.val = _ from ha).trans (Eq.symm hb)))
    apply ((ha _ he).image Prod.fst).subset
    exact fun i hi ↦ ⟨g ⟨i, hi⟩, ⟨(hu _).1, mem_range_self _⟩, rfl⟩
  rintro h C ⟨hc, R, hr, ht⟩
  apply ((h R hr).biUnion fun i _ ↦ hc i).subset
  intro a ha
  exact mem_iUnion₂.mpr ⟨a.1, mem_image_of_mem _ ⟨ha.1, ht ha.2⟩, rfl, ha.2⟩

/-- All the old rows are still convergent. -/
theorem extra_rows (ht : ∀ i, Avoids T (row i)) (i : ℕ) :
    Avoids (T ∪ extraTests E f) (row i) := by
  rintro C (hc | hc)
  · exact ht i _ hc
  exact hc.1 i

/-- On a positive answer for the fourth property, the extra tests
are invisible to every level. -/
theorem same (hl : L ∈ E) {A : Set D} (ha : A ⊆ block visible L) :
    Converges (Raw.origin (T ∪ extraTests E f)) A ↔ Converges (Raw.origin T) A := by
  rw [Raw.converges, Raw.converges]
  refine ⟨fun h C hc ↦ h C (.inl hc), fun h ↦ ?_⟩
  suffices Avoids (extraTests E f) A from fun C hc ↦ hc.elim (h C) (this C)
  rw [visible_block] at ha
  apply (avoids_iff A).mpr
  intro R hr
  apply ((hr _ hl).biUnion fun i _ ↦ finite_part i).subset
  rintro _ ⟨a, ⟨hm, he, -⟩, rfl⟩
  exact mem_iUnion₂.mpr ⟨_, ⟨used_subset ha (mem_image_of_mem _ hm), he⟩, rfl⟩

/-- On all other supports the chosen tails witness failure. -/
theorem fails (ht : ∀ i, Avoids T (row i)) (he : Frechet E) (hl : L ∉ E) :
    L ∉ success (Raw.origin (T ∪ extraTests E f)) visible .four := by
  intro h
  obtain ⟨R, hr, hi, ho⟩ := he L hl
  let e := hi.natEmbedding _
  let g (n) := primary (e n).val
  have hg : Injective g := primary_injective.comp (Subtype.val_injective.comp e.injective)
  have hm (n) : group (g n) ∈ R := by
    unfold g
    rw [group_primary]
    exact (e n).property
  let s (n) := row (g n) ∩ high f R
  have hs (n) : (s n).Infinite := by
    apply ((Ici_infinite (f R (g n))).image (Prod.mk_right_injective (g n)).injOn).mono
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨rfl, hm _, hj⟩
  have hd (n) : s n ⊆ block visible L :=
    fun a ha ↦ row_subset (hr (hm n)) (mem_visible.mpr (congrArg group ha.1))
  obtain ⟨A, -, -, -, ha, hh⟩ := h s (fun n ↦ ⟨to_countable _, hs n,
    (Raw.rows _ (extra_rows ht) (g n)).2.2.subset inter_subset_left⟩) hd (by simp)
  have hf := (avoids_iff A).mp
    (show Avoids (extraTests E f) A from fun C hc ↦
      (Raw.converges _ A).mp ha C (.inr hc)) R ho
  apply hh
  apply (hf.preimage hg.injOn).subset
  rintro n ⟨a, ⟨hg, ht⟩, ha⟩
  exact ⟨a, ⟨ha, ht⟩, hg⟩

end TopologyByExample.Alpha.RowSpectrum
