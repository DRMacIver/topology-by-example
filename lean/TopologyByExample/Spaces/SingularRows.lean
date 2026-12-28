/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.StarCovering
public import Mathlib.Analysis.Real.Cardinality

/-!
# Strong star-Lindelöfness for rows of singular cardinality

The labels are a countable union of successively larger sets. Each
nonempty open set contains a tail of rows apart from continuum many
labels. We can avoid the exceptional sets of one stage of labels at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.SingularRows

/-- A sequence of successively larger sets. -/
def Stage : ℕ → Type
  | 0 => ℝ
  | n + 1 => Set (Stage n)

/-- The disjoint union of all stages. -/
abbrev Label := Σ n, Stage n

private theorem stage_lt (n : ℕ) : #(Stage n) < #(Stage (n + 1)) := by
  change #(Stage n) < #(Set (Stage n))
  rw [mk_set]
  exact cantor _

private theorem lower (n : ℕ) : 𝔠 ≤ #(Stage n) := by
  induction n with
  | zero => exact mk_real.ge
  | succ n ih => exact ih.trans (stage_lt n).le

private theorem upper (n : ℕ) : #(Stage n) < #Label :=
  (stage_lt n).trans_le (mk_le_of_injective (f := Sigma.mk (n + 1)) sigma_mk_injective)

private theorem fresh {D : Set Label} (h : #D < #Label) : ∃ t, t ∉ D := by
  by_contra! he
  rw [eq_univ_of_forall he, mk_univ] at h
  exact lt_irrefl _ h

/-- A point consists of a row number and a label. -/
structure Space where
  /-- Row number. -/
  row : ℕ
  /-- Label within the row. -/
  tag : Label

instance : Nontrivial Space :=
  ⟨⟨0, ⟨0, (0 : ℝ)⟩⟩, ⟨1, ⟨0, (0 : ℝ)⟩⟩, by simp⟩

/-- A full tail apart from at most continuum many labels. -/
def Large (U : Set Space) : Prop :=
  ∃ n : ℕ, ∃ E : Set Label, #E ≤ 𝔠 ∧ ∀ i ≥ n, ∀ t ∉ E, Space.mk i t ∈ U

variable {U V : Set Space}

theorem Large.mono (h : Large U) (hs : U ⊆ V) : Large V := by
  obtain ⟨n, E, he, h⟩ := h
  exact ⟨n, E, he, fun i hi t ht ↦ hs (h i hi t ht)⟩

theorem Large.inter (h : Large U) (k : Large V) : Large (U ∩ V) := by
  obtain ⟨n, E, he, h⟩ := h
  obtain ⟨m, F, hf, k⟩ := k
  refine ⟨max n m, E ∪ F, (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum he hf), ?_⟩
  exact fun i hi t ht ↦
    ⟨h i (le_of_max_le_left hi) t (fun he ↦ ht (.inl he)),
      k i (le_of_max_le_right hi) t (fun hf ↦ ht (.inr hf))⟩

private theorem Large.nonempty (h : Large U) : U.Nonempty := by
  obtain ⟨n, E, he, hn⟩ := h
  obtain ⟨t, ht⟩ := fresh ((he.trans (lower 0)).trans_lt (upper 0))
  exact ⟨_, hn n le_rfl t ht⟩

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Large U
  isOpen_univ _ := ⟨0, ∅, by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv h :=
    Large.inter (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (hs _ hu ⟨x, hx⟩).mono (subset_sUnion_of_mem hu)

instance : PreirreducibleSpace Space where
  isPreirreducible_univ U V hu hv hn hm := by
    have h := (hu (hn.mono inter_subset_right)).inter (hv (hm.mono inter_subset_right))
    obtain ⟨x, hx⟩ := h.nonempty
    exact ⟨x, trivial, hx⟩

private def row (i : ℕ) := {z : Space | z.row = i}

private theorem row_closed (i : ℕ) : IsClosed (row i) ∧ IsDiscrete (row i) := by
  have h : Large (row i)ᶜ := by
    refine ⟨i + 1, ∅, by simp, fun j hj _ _ ↦ ?_⟩
    exact Nat.ne_of_gt hj
  refine ⟨isOpen_compl_iff.mp fun _ ↦ h, ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (row i)ᶜ, fun _ ↦ h.mono (subset_insert _ _), ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

instance : SigmaClosedDiscreteSpace Space where
  out := ⟨row, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.row, rfl⟩, row_closed⟩

theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨row 0, (row_closed 0).1, (row_closed 0).2, ?_⟩
  exact ((lower 0).trans (upper 0).le).trans
    (mk_le_of_injective (f := fun t : Label ↦ (⟨⟨0, t⟩, rfl⟩ : row 0))
      fun _ _ h ↦ congrArg (fun z : row 0 ↦ z.val.tag) h)

private theorem small_compl {D : Set Space} (h : #D ≤ 𝔠) : Large Dᶜ := by
  refine ⟨0, Space.tag '' D, mk_image_le.trans h, fun i _ t ht hd ↦ ?_⟩
  exact ht ⟨⟨i, t⟩, hd, rfl⟩

instance : CountableSetsClosed Space where
  out _ hd := isOpen_compl_iff.mp fun _ ↦
    small_compl ((le_aleph0_iff_set_countable.mpr hd).trans aleph0_le_continuum)

theorem not_density : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have ho := small_compl hc
  obtain ⟨x, hx, hm⟩ := hd.inter_open_nonempty Dᶜ (fun _ ↦ ho) ho.nonempty
  exact hx hm

theorem stronglyStarLindelof : StarCover.StronglyStarLindelof Space := by
  intro 𝒰 ho hc
  choose U hu hm using StarCover.covered hc
  choose k D hs ht using fun x ↦ ho _ (hu x) ⟨x, hm x⟩
  let bad (n : ℕ) := ⋃ i : ℕ, ⋃ v : Stage n, D ⟨i, ⟨n, v⟩⟩
  have bound (n : ℕ) : #(bad n) ≤ #(Stage n) := by
    have ha := aleph0_le_continuum.trans (lower n)
    refine (mk_iUnion_le _).trans (mul_le_of_le ha (mk_nat.le.trans ha) (ciSup_le' fun i ↦ ?_))
    exact (mk_iUnion_le _).trans (mul_le_of_le ha le_rfl
      (ciSup_le' fun _ ↦ (hs _).trans (lower n)))
  choose t ht' using fun n ↦ fresh ((bound n).trans_lt (upper n))
  let f (p : ℕ × ℕ) := Space.mk p.1 (t p.2)
  refine ⟨range f, countable_range _, eq_univ_of_forall ?_⟩
  intro x
  let n := x.tag.1
  refine StarCover.mem_star.mpr ⟨U x, hu x, hm x, f (k x, n), mem_range_self _,
    ht x _ le_rfl _ ?_⟩
  exact fun h ↦ ht' n (mem_iUnion.mpr ⟨x.row, mem_iUnion.mpr ⟨x.tag.2, h⟩⟩)

end TopologyByExample.SingularRows
