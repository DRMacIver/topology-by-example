/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceCompact

/-!
# Finite and compact tests in compact columns

Compactness gives a single threshold over each closed portion of a column.
Separation from the tips then becomes an eventual avoidance condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- Each sequence eventually avoids the high part of the chosen bands. -/
def Avoids (U : ∀ n, Set (Cube n)) (g : ℕ → ℕ) : Prop :=
  ∀ i, ∀ᶠ n in atTop, A.pos i n ∈ U n → A.height i n ≤ g n

/-- Avoidance for arbitrary finite portions of the columns. -/
def FiniteTest : Prop :=
  ∀ D : ∀ n, Set (Cube n), (∀ n, (D n).Finite) →
    ∃ (U : ∀ n, Set (Cube n)) (g : ℕ → ℕ),
      (∀ n, IsClopen (U n) ∧ D n ⊆ U n) ∧ A.Avoids U g

/-- A common eventual bound for the heights. -/
def Bounded : Prop := ∃ g : ℕ → ℕ, ∀ i, ∀ᶠ n in atTop, A.height i n ≤ g n

/-- The union of all the chosen bands. -/
def bands (U : ∀ n, Set (Cube n)) (g : ℕ → ℕ) : Set A.Space :=
  ⋃ n, A.band n (U n) (g n)

variable {A} {W : Set A.Space} {n : ℕ}

/-- Compactness supplies one clopen band for the whole chosen portion. -/
theorem compact_band {F : Set (Cube n)} (hc : IsCompact F) (ho : IsOpen W)
    (h : ∀ x ∈ F, base n x ∈ W) :
    ∃ (U : Set (Cube n)) (k : ℕ), IsClopen U ∧ F ⊆ U ∧ A.band n U k ⊆ W := by
  have h₁ (p : F) : ∃ V : Set (Cube n), IsClopen V ∧ p.val ∈ V ∧ ∃ k, A.band n V k ⊆ W := by
    obtain ⟨U, hu, hx, k, hk⟩ := band_of_open ho (h _ p.property)
    have := clopen_cube n
    obtain ⟨V, ⟨hv, hv'⟩, hs⟩ := (nhds_basis_isClopen p.val).mem_iff.mp (hu.mem_nhds hx)
    exact ⟨V, hv, hv', k, (band_mono hs le_rfl).trans hk⟩
  choose V hv hp k hk using h₁
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover V (fun p ↦ (hv p).isOpen)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hp ⟨x, hx⟩⟩)
  obtain ⟨l, hl⟩ := (s.finite_toSet.image k).bddAbove
  refine ⟨_, l, s.finite_toSet.isClopen_biUnion (fun p _ ↦ hv p), hs, ?_⟩
  rintro _ (⟨x, hx, rfl⟩ | ⟨i, ⟨hi, hh⟩, rfl⟩)
  · obtain ⟨p, _, h⟩ := mem_iUnion₂.mp hx
    exact hk p (base_mem_band.mpr h)
  obtain ⟨p, hps, h⟩ := mem_iUnion₂.mp hi
  exact hk p (term_mem_band.mpr ⟨h, (hl (mem_image_of_mem _ hps)).trans_lt hh⟩)

variable {U : ∀ n, Set (Cube n)} {g : ℕ → ℕ} {D : ∀ n, Set (Cube n)}

@[simp] theorem base_mem_bands {x : Cube n} :
    base n x ∈ A.bands U g ↔ x ∈ U n := by
  constructor
  · intro h
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    obtain rfl := column_of_base_mem hm
    exact base_mem_band.mp hm
  exact fun h ↦ mem_iUnion.mpr ⟨n, base_mem_band.mpr h⟩

@[simp] theorem term_mem_bands {i : I} :
    term i n ∈ A.bands U g ↔ A.pos i n ∈ U n ∧ g n < A.height i n := by
  constructor
  · intro h
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    obtain rfl := column_of_term_mem hm
    exact term_mem_band.mp hm
  exact fun h ↦ mem_iUnion.mpr ⟨n, term_mem_band.mpr h⟩

@[simp] theorem tip_notMem_bands {i : I} : tip i ∉ A.bands U g := by
  simp [bands]


/-- Avoidance at the tips makes the union of clopen bands clopen. -/
theorem isClopen_bands (hu : ∀ n, IsClopen (U n)) (h : A.Avoids U g) :
    IsClopen (A.bands U g) := by
  refine ⟨?_, isOpen_iUnion fun n ↦ A.isOpen_band (hu n).isOpen _⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro m y hy
    refine ⟨(U m)ᶜ, (hu m).compl.isOpen, mt base_mem_bands.mpr hy, 0, ?_⟩
    rintro _ (⟨x, hx, rfl⟩ | ⟨_, ⟨hx, _⟩, rfl⟩)
    · exact mt base_mem_bands.mp hx
    exact fun h ↦ hx (term_mem_bands.mp h).1
  intro i _
  obtain ⟨k, hk⟩ := eventually_atTop.1 (h i)
  refine ⟨k, ?_⟩
  rintro _ (rfl | ⟨m, hm, rfl⟩)
  · exact tip_notMem_bands
  intro h
  obtain ⟨hx, hh⟩ := term_mem_bands.mp h
  exact hh.not_ge (hk m hm hx)

/-- Separation for arbitrary compact portions of the columns. -/
theorem separated_iff (A : Data I) (hc : ∀ n, IsCompact (D n)) :
    SeparatedNhds (A.portions D) A.tips ↔
      ∃ (U : ∀ n, Set (Cube n)) (g : ℕ → ℕ),
        (∀ n, IsClopen (U n) ∧ D n ⊆ U n) ∧ A.Avoids U g := by
  constructor
  · rintro ⟨W, V, hw, hv, hs, ht, hd⟩
    choose U g hu hd' hsub using fun n ↦ compact_band (hc n) hw
      (fun _ hx ↦ hs (base_mem_portions.mpr hx))
    refine ⟨U, g, fun n ↦ ⟨hu n, hd' n⟩, fun i ↦ ?_⟩
    obtain ⟨k, hk⟩ := tail_of_open hv (ht (tip_mem_tips (i := i)))
    filter_upwards [eventually_ge_atTop k] with n hn hx
    exact le_of_not_gt fun h ↦ disjoint_left.mp hd
      (hsub n (term_mem_band.mpr ⟨hx, h⟩)) (hk (term_mem_tail.mpr ⟨rfl, hn⟩))
  rintro ⟨U, g, hu, ha⟩
  have ho := isClopen_bands (fun n ↦ (hu n).1) ha
  refine ⟨_, _, ho.isOpen, ho.compl.isOpen, ?_, ?_, disjoint_compl_right⟩
  · intro p hp
    obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hp
    exact base_mem_bands.mpr ((hu n).2 hx)
  rintro _ ⟨_, rfl⟩
  exact tip_notMem_bands

/-- The entire bottom separates from the tips exactly for bounded heights. -/
theorem bottom_separated_iff (A : Data I) : SeparatedNhds A.bottom A.tips ↔ A.Bounded := by
  rw [bottom, A.separated_iff (fun _ ↦ isCompact_univ)]
  constructor
  · rintro ⟨U, g, hu, ha⟩
    refine ⟨g, fun i ↦ ?_⟩
    filter_upwards [ha i] with n hn using hn ((hu n).2 (mem_univ _))
  rintro ⟨g, hg⟩
  exact ⟨fun _ ↦ univ, g, fun _ ↦ ⟨isClopen_univ, Subset.rfl⟩,
    fun i ↦ (hg i).mono fun _ hi _ ↦ hi⟩

end TopologyByExample.ColumnSequences.Data
