/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Partition
public import Mathlib.Data.Finset.Union

/-!
# Minimal walks between countable sets of indices

The next step and its stability proof are adapted from
`Theorems.DowkerAlephTwo.Ordinals`. The codes now range over the second
successor of the continuum. The labels of the points visited by each walk
form a finite set even when the blocks of endpoints are countable.

The source was written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was adapted by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838
noncomputable section

/-- The next step of the walk from `η` towards `ξ < η`: the point of `[ξ, η)` with least code.
(Defined to be `η` when `η ≤ ξ`.) -/
def nxt (ξ η : Index) : Index :=
  if h : ξ < η then
    (Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩ :
      Iio η).val
  else η

theorem nxt_spec {ξ η : Index} (h : ξ < η) :
    ∃ hy : nxt ξ η < η, ξ ≤ nxt ξ η ∧
      ∀ y (hy' : y < η), ξ ≤ y → code η ⟨nxt ξ η, hy⟩ ≤ code η ⟨y, hy'⟩ := by
  have hne : ({y : Iio η | ξ ≤ y.val} : Set (Iio η)).Nonempty := ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩
  set m := Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} hne with hm
  have hval : nxt ξ η = m.val := by simp only [nxt, h, ↓reduceDIte, hm]
  have hmem : ξ ≤ m.val := Function.argminOn_mem (code η) _ hne
  refine ⟨hval ▸ m.property, hval ▸ hmem, fun y hy' hξy ↦ ?_⟩
  have hc : code η ⟨nxt ξ η, hval ▸ m.property⟩ = code η m := by
    congr 1
    exact Subtype.ext hval
  rw [hc]
  exact not_lt.mp (Function.not_lt_argminOn (code η) {y : Iio η | ξ ≤ y.val}
    (a := ⟨y, hy'⟩) hξy)

theorem nxt_lt {ξ η : Index} (h : ξ < η) : nxt ξ η < η := (nxt_spec h).1

theorem le_nxt {ξ η : Index} (h : ξ < η) : ξ ≤ nxt ξ η := (nxt_spec h).2.1

/-- A point of `[ξ, η)` whose code is least is `nxt ξ η`. -/
theorem nxt_eq_of {ξ η y₀ : Index} (h : ξ < η) (hy₀ : y₀ < η) (hξy₀ : ξ ≤ y₀)
    (hmin : ∀ y (hy : y < η), ξ ≤ y → code η ⟨y₀, hy₀⟩ ≤ code η ⟨y, hy⟩) :
    nxt ξ η = y₀ := by
  obtain ⟨hy, hξ, hmin'⟩ := nxt_spec h
  have h1 := hmin' y₀ hy₀ hξy₀
  have h2 := hmin (nxt ξ η) hy hξ
  have := (code η).injective (le_antisymm h1 h2)
  exact congrArg Subtype.val this

/-- At a point `δ` of cofinality `M` below `η`, the first step of the walk from `η` is the same
for all `ξ` in a left neighbourhood of `δ`. -/
theorem nxt_stable {δ η : Index} (hδ : δ ∈ E M) (hδη : δ < η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → nxt ξ η = nxt δ η := by
  obtain ⟨hy0, hδy0, hmin⟩ := nxt_spec hδη
  set y₀ := nxt δ η with hy₀def
  let S : Set Index := {y | ∃ hy : y < η, code η ⟨y, hy⟩ < code η ⟨y₀, hy0⟩}
  have hSc : #S < M := by
    have hsub : S ⊆ Subtype.val '' (code η ⁻¹' Iio (code η ⟨y₀, hy0⟩)) := by
      rintro y ⟨hy, hc⟩
      exact ⟨⟨y, hy⟩, hc, rfl⟩
    exact (mk_le_mk_of_subset hsub).trans_lt (mk_image_le.trans_lt
      ((mk_preimage_of_injective _ _ (code η).injective).trans_lt (mk_Iio_ix_lt _)))
  have hSδ : ∀ s ∈ S, s < δ := by
    rintro s ⟨hs, hc⟩
    by_contra hle
    push Not at hle
    exact absurd (hmin s hs hle) (not_le.mpr hc)
  obtain ⟨γ, hγδ, hγ⟩ := bound_E hδ hSc hSδ
  refine ⟨γ, hγδ, fun ξ hγξ hξδ ↦ ?_⟩
  refine nxt_eq_of (hξδ.trans_lt hδη) hy0 (hξδ.trans hδy0) fun y hy hξy ↦ ?_
  by_contra hlt
  push Not at hlt
  exact absurd ((hγ y ⟨hy, hlt⟩).trans hγξ) (not_lt.mpr hξy)

/-- The finite collection of labels on the walk from the second argument down
to the first, excluding the endpoint. -/
def labels (h : Index → Ix M) (x : Index) : Index → Finset (Ix M) :=
  wellFounded_lt.fix fun y rec ↦
    if lt : x < y then insert (h y) (rec (nxt x y) (nxt_lt lt)) else ∅

variable (h : Index → Ix M)

private theorem labels_step {x y : Index} (lt : x < y) :
    labels h x y = insert (h y) (labels h x (nxt x y)) := by
  rw [labels, WellFounded.fix_eq, dite_eq_left lt]

/-- Every nontrivial walk records its initial label. -/
theorem label_start {x y : Index} (lt : x < y) : h y ∈ labels h x y := by
  rw [labels_step h lt]
  exact Finset.mem_insert_self _ _

private theorem labels_factor {δ : Index} (hδ : δ ∈ E M) (y : Index) (hy : δ ≤ y) :
    ∃ γ < δ, ∀ x, γ < x → x < δ →
      labels h x y = labels h x δ ∪ labels h δ y := by
  induction y using WellFoundedLT.induction with
  | _ y ih =>
  rcases hy.eq_or_lt with rfl | lt
  · obtain ⟨γ, hγ⟩ := show ∃ γ, γ < δ from by
      obtain ⟨γ, hγ, -⟩ := countable_bound_E hδ countable_empty (by simp)
      exact ⟨γ, hγ⟩
    have he : labels h δ δ = ∅ := by
      rw [labels, WellFounded.fix_eq, dite_eq_right (lt_irrefl _)]
    exact ⟨γ, hγ, fun x _ _ ↦ by rw [he, Finset.union_empty]⟩
  obtain ⟨s, hs, hs'⟩ := nxt_stable hδ lt
  obtain ⟨t, ht, ht'⟩ := ih _ (nxt_lt lt) (le_nxt lt)
  refine ⟨max s t, max_lt hs ht, fun x hx hx' ↦ ?_⟩
  rw [labels_step h (hx'.trans lt), labels_step h lt,
    hs' x ((le_max_left _ _).trans_lt hx) hx'.le, ht' x ((le_max_right _ _).trans_lt hx) hx']
  ext
  simp

/-- Split every walk from a countable block at a common point of uncountable
cofinality, for all endpoints sufficiently close to it from below. -/
theorem labels_cutoff {δ : Index} (hδ : δ ∈ E M) (B : Set Index) (hc : B.Countable)
    (hb : ∀ y ∈ B, δ < y) :
    ∃ θ < δ, ∀ x, θ < x → x < δ → ∀ y ∈ B,
      labels h x y = labels h x δ ∪ labels h δ y := by
  have := hc.to_subtype
  choose f hf hf' using fun y : B ↦ labels_factor h hδ y.val (hb _ y.property).le
  obtain ⟨θ, ht, ht'⟩ := countable_bound_E hδ (countable_range f)
    (by rintro _ ⟨y, rfl⟩; exact hf y)
  refine ⟨θ, ht, fun x hx hx' y hy ↦ ?_⟩
  exact hf' ⟨y, hy⟩ x ((ht' _ (mem_range_self (⟨y, hy⟩ : B))).trans hx) hx'

/-- All labels on all walks between two blocks. -/
def blockLabels (A B : Set Index) : Set (Ix M) :=
  ⋃ x ∈ A, ⋃ y ∈ B, (labels h x y : Set (Ix M))

theorem countable_labels {A B : Set Index} (ha : A.Countable) (hb : B.Countable) :
    (blockLabels h A B).Countable :=
  ha.biUnion fun _ _ ↦ hb.biUnion fun _ _ ↦ (Finset.finite_toSet _).countable

theorem labels_sub {A B : Set Index} {x y} (hx : x ∈ A) (hy : y ∈ B) :
    (labels h x y : Set (Ix M)) ⊆ blockLabels h A B :=
  fun _ hz ↦ mem_biUnion hx (mem_biUnion hy hz)

end
end TopologyByExample.OpenProblems.Solutions.TbeOp0838
