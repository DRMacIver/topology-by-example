/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Escape
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.PairAlternativeAlpha

/-!
# Two slices of a maximal almost disjoint family

Use the van Douwen labelling on a positive restriction. Every set
orthogonal to one slice then has finite support in the entire family.
Two different slices give the orthogonal pair for the fourth gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

open MADSlicing Orthogonal

variable {M A : Set (Set ℕ)}

/-- A set orthogonal to a capturing slice has only finitely many supporting generators. -/
theorem finite_support (hc : MADSlicing.Captures M A univ) {S : Set ℕ}
    (hs : Avoids A S) : (support M S).Finite := by
  by_contra h
  obtain ⟨B, hb, hi⟩ := (hc S (subset_univ S) h).nonempty
  exact hi (by rw [inter_comm]; exact hs B hb)

/-- Restrict to a positive set and label the surviving family. Two different
labels give an orthogonal pair and the ambient family still has the thinning
property. -/
theorem exists_pair (hm : IsMaximalAlmostDisjointFamily M) (hi : M.Infinite)
    (ht : Escapes M) :
    ∃ F A B : Set (Set ℕ), IsMaximalAlmostDisjointFamily F ∧ Escapes F ∧
      A ⊆ F ∧ MADSlicing.Captures F A univ ∧ Pair A B := by
  obtain ⟨Y, hy, L, hc⟩ := exists_slicing hm hi
  let : Infinite Y := hy.infinite.to_subtype
  let p : ℕ ≃ Y := Classical.choice inferInstance
  let e (n : ℕ) := (p n).val
  have he : Injective e := Subtype.val_injective.comp p.injective
  have hr : range e = Y := by
    refine Subset.antisymm (range_subset_iff.mpr fun n ↦ (p n).property) ?_
    intro y hy'
    exact ⟨p.symm ⟨y, hy'⟩, congrArg Subtype.val (p.apply_symm_apply ⟨y, hy'⟩)⟩
  let C (n : ℕ) := {E ∈ M | L E = n}
  let F := pullbackFamily M Y e
  let D (n : ℕ) := pullbackFamily (C n) Y e
  have hF : IsMaximalAlmostDisjointFamily F := maximal_pullbackFamily hm he hr
  have pos : Positive F univ :=
    (positive_pullbackFamily_iff hm.toIsAlmostDisjointFamily he hr univ).mpr
      (by rwa [image_univ, hr])
  have sub (n : ℕ) : D n ⊆ F := by
    rintro _ ⟨E, hE, rfl⟩
    exact ⟨E, ⟨hE.1.1, hE.2⟩, rfl⟩
  have cap (n : ℕ) : MADSlicing.Captures F (D n) univ := by
    have had : IsAlmostDisjointFamily (C n) :=
      ⟨fun _ h ↦ hm.infinite_members _ h.1, fun _ h _ h' ↦ hm.finite_inter h.1 h'.1⟩
    intro S _ hs
    exact (positive_pullbackFamily_iff had he hr S).mpr
      (hc n _ (hr ▸ image_subset_range e S)
        ((positive_pullbackFamily_iff hm.toIsAlmostDisjointFamily he hr S).mp hs))
  have hesc : Escapes F := by
    apply ht.pullback he
    rintro _ ⟨E, hE, rfl⟩
    exact ⟨E, hE.1, rfl⟩
  have few (i j : ℕ) (S : Set ℕ) (h : Avoids (D i) S) :
      (trace (D j) S).Finite :=
    (finite_support (cap i) h).subset fun _ hs ↦ ⟨sub j hs.1, hs.2⟩
  refine ⟨F, D 0, D 1, hF, hesc, sub 0, cap 0,
    (cap 1 univ Subset.rfl pos).mono (support_subset _ _),
    fun _ hb ↦ hF.infinite_members _ (sub 1 hb), ?_, few 1 0, few 0 1⟩
  rintro _ ⟨E, hE, rfl⟩ _ ⟨G, hG, rfl⟩
  have ne : E ≠ G := fun eq ↦ one_ne_zero (hE.1.2.symm.trans ((congrArg L eq).trans hG.1.2))
  rw [← preimage_inter]
  exact (hm.finite_inter hE.1.1 hG.1.1 ne).preimage he.injOn

end TopologyByExample.Alpha.Transversal.Sliced
