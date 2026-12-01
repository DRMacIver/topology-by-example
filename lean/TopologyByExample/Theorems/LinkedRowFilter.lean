/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import Mathlib.Order.Filter.Cofinite

/-!
# A linked matrix compatible with a non-P-point filter

The ground set consists of rows of finite-function nodes. Restricting row indices
to the node level makes excess intersections globally finite, while every
admissible finite pattern is infinite in every row. The iterated cofinite filter
contains row tails and excludes every set finite in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedMatrix

/-- Countably many rows of finite-function nodes. -/
abbrev Ground := ℕ × Node

/-- The lifted entry is supported only on rows below the node level. -/
def rowEntry (x y : Index) (n : ℕ) : Set Ground :=
  {z | z.1 ≤ z.2.1 ∧ z.2 ∈ entry x y n}

/-- Lifted matrix entries increase with their linking degree. -/
theorem rowEntry_mono (x y : Index) {n m : ℕ} (h : n ≤ m) :
    rowEntry x y n ⊆ rowEntry x y m :=
  fun _ hz ↦ ⟨hz.1, entry_mono x y h hz.2⟩

/-- Each finite collection of nodes permits only finitely many bounded row indices. -/
theorem finite_rows_over {s : Set Node} (hs : s.Finite) :
    {z : Ground | z.2 ∈ s ∧ z.1 ≤ z.2.1}.Finite := by
  apply (hs.biUnion fun z _ ↦ (finite_Iic z.1).image (fun r ↦ (r, z))).subset
  rintro ⟨r, z⟩ ⟨hz, hr⟩
  exact mem_biUnion hz (mem_image_of_mem _ hr)

/-- Excess intersections remain finite after the row lift. -/
theorem row_finite_excess_intersection (y : Index) (n : ℕ) (E : Finset Index)
    (hE : E.card = n + 1) : (⋂ x ∈ E, rowEntry x y n).Finite := by
  apply (finite_rows_over (finite_excess_intersection y n E hE)).subset
  intro z hz
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < E.card by omega)
  exact ⟨mem_iInter₂.mpr fun a ha ↦ (mem_iInter₂.mp hz a ha).2,
    (mem_iInter₂.mp hz x hx).1⟩

/-- Every admissible finite pattern is infinite in each row. -/
theorem row_pattern_infinite (r : ℕ) (C : Finset Index) (R : Index → Finset Index)
    (n : Index → ℕ) (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    {z : Node | ∀ y ∈ C, ∀ x ∈ R y, (r, z) ∈ rowEntry x y (n y)}.Infinite := by
  obtain ⟨K, hK⟩ := realizes_finite_pattern C R n hRn
  let f (k : ℕ) : Node := (hK (k + max K r) (by omega)).choose
  have hf (k : ℕ) := (hK (k + max K r) (by omega)).choose_spec
  have hinj : Function.Injective f := by
    intro i j hij
    have he := congrArg Sigma.fst hij
    change (f i).1 = (f j).1 at he
    rw [(hf i).1, (hf j).1] at he
    omega
  apply (infinite_range_of_injective hinj).mono
  rintro z ⟨k, rfl⟩ y hy x hx
  exact ⟨by rw [(hf k).1]; omega, (hf k).2 y hy x hx⟩

/-- The iterated cofinite filter: almost every row has a cofinite section. -/
def rowFilter : Filter Ground :=
  (cofinite : Filter ℕ).bind fun r ↦ map (Prod.mk r) (cofinite : Filter Node)

/-- Membership in the initial filter is the iterated cofinite condition. -/
theorem mem_rowFilter {s : Set Ground} :
    s ∈ rowFilter ↔ ∀ᶠ r in cofinite, (Prod.mk r ⁻¹' s)ᶜ.Finite := Iff.rfl

/-- The initial filter contains all cofinite sets. -/
theorem rowFilter_le_cofinite : rowFilter ≤ cofinite := by
  intro s hs
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ (mem_cofinite.mp hs).preimage
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)

/-- Every final segment of rows belongs to the initial filter. -/
theorem row_tail_mem (N : ℕ) : {z : Ground | N ≤ z.1} ∈ rowFilter := by
  apply mem_rowFilter.mpr
  filter_upwards [(finite_Iio N).compl_mem_cofinite] with r hr
  have hNr : N ≤ r := by simpa using hr
  simp [hNr]

/-- A set finite in every row has its complement in the initial filter. -/
theorem row_finite_compl_mem {s : Set Ground}
    (hs : ∀ r, (Prod.mk r ⁻¹' s).Finite) : sᶜ ∈ rowFilter := by
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ by simpa using hs r

/-- Every admissible pattern meets every initial-filter member infinitely often. -/
theorem rowFilter_independent {s : Set Ground} (hs : s ∈ rowFilter)
    (C : Finset Index) (R : Index → Finset Index) (n : Index → ℕ)
    (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    (s ∩ {z | ∀ y ∈ C, ∀ x ∈ R y, z ∈ rowEntry x y (n y)}).Infinite := by
  obtain ⟨r, hr⟩ := (mem_rowFilter.mp hs).exists
  have hi := (row_pattern_infinite r C R n hRn).sdiff hr
  apply (hi.image (f := Prod.mk r) (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).mono
  rintro z ⟨a, ⟨ha, hsa⟩, rfl⟩
  exact ⟨by simpa using hsa, ha⟩

/-- A pseudointersection of all row tails is excluded by the initial filter. -/
theorem pseudointersection_row_tails_compl_mem {s : Set Ground}
    (hs : ∀ N, (s \ {z | N ≤ z.1}).Finite) : sᶜ ∈ rowFilter := by
  apply row_finite_compl_mem
  intro r
  apply ((hs (r + 1)).preimage (f := Prod.mk r)
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).subset
  intro z hz
  exact ⟨hz, by simp⟩

end TopologyByExample.LinkedMatrix
