/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin023

/-!
# `TopologyByExample.Theorems.OKUltrafilters`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LinkedRowFilter
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OKUltrafilters
section _Consolidated_002

/-!
# A ZFC OK ultrafilter without countable pseudointersections

The continuum-length construction is applied to every countable sequence of
subsets of the countable ground set. Its initial row filter forces the resulting
ultrafilter to have a decreasing sequence with no pseudointersection in the
ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- The combinatorial OK property for an ultrafilter. -/
def IsOKUltrafilter (ι : Type) (u : Ultrafilter α) : Prop :=
  ∀ U : ℕ → Set α, (∀ n, U n ∈ u) → ∃ V : ι → Set α,
    (∀ x, V x ∈ u) ∧ ∀ E : Finset ι, E.Nonempty →
      (finiteIntersection V E \ U E.card).Finite

/-- There are at most continuum many sequences of subsets of a countable set. -/
theorem sequences_cardinal_le [Countable α] : #(ℕ → Set α) ≤ 𝔠 := by
  let f (U : ℕ → Set α) : Set (ℕ × α) := {z | z.2 ∈ U z.1}
  have hf : Function.Injective f := by
    intro U V h
    funext n
    ext x
    exact iff_of_eq (congrArg (fun s : Set (ℕ × α) ↦ (n, x) ∈ s) h)
  calc
    #(ℕ → Set α) ≤ #(Set (ℕ × α)) := mk_le_of_injective hf
    _ = 2 ^ #(ℕ × α) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left (by norm_num) mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- Every sequence of subsets can be scheduled at a continuum-indexed stage. -/
theorem exists_sequence_schedule [Countable α] :
    ∃ e : Stage → ℕ → Set α, Function.Surjective e := by
  have h : #(ℕ → Set α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using (sequences_cardinal_le (α := α))
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix produces an OK ultrafilter. -/
theorem exists_ok_ultrafilter [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hι : #ι = 𝔠) :
    ∃ u : Ultrafilter α, (u : Filter α) ≤ F ∧ IsOKUltrafilter ι u := by
  obtain ⟨e, he⟩ := exists_sequence_schedule (α := α)
  let p : Programme ι α := ⟨A, hmono, hfinite, F, hF, hι,
    fun a ↦ decreasingSequence (e a), fun a ↦ decreasingSequence_antitone (e a)⟩
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr p.result_neBot
  refine ⟨u, hu.trans p.result_le_initial, fun U hU ↦ ?_⟩
  obtain ⟨a, ha⟩ := he U
  have hh : SequenceHandled ι (u : Filter α) (decreasingSequence U) := by
    simpa only [p, ha] using (p.result_handles a).mono hu
  rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
  · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
    intro z hz
    exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩

end TopologyByExample.LinkedFilters

namespace TopologyByExample.LinkedMatrix
open LinkedFilters

/-- The Boolean sequence indices have cardinality continuum. -/
theorem cardinal_index : #Index = 𝔠 := by simp [Index]

/-- The concrete row matrix is independent of the initial row filter. -/
theorem row_matrix_independent : Independent rowEntry rowFilter univ := by
  intro p _
  apply frequently_mem_iff_neBot.mp
  apply frequently_iff_forall_eventually_exists_and.mpr
  intro q hq
  obtain ⟨z, hzq, hzp⟩ :=
    (rowFilter_independent hq p.columns p.rows p.degree p.admissible).nonempty
  exact ⟨z, hzp, hzq⟩

/-- A concrete free OK ultrafilter extends the filter excluding row-finite sets. -/
theorem exists_row_ok_ultrafilter : ∃ u : Ultrafilter Ground,
    (u : Filter Ground) ≤ rowFilter ∧ IsOKUltrafilter Index u :=
  exists_ok_ultrafilter rowEntry (fun x y _ _ h ↦ rowEntry_mono x y h)
    row_finite_excess_intersection rowFilter row_matrix_independent cardinal_index

/-- No ultrafilter extending the row filter has a pseudointersection of all row tails. -/
theorem no_row_pseudointersection {u : Ultrafilter Ground}
    (hu : (u : Filter Ground) ≤ rowFilter) :
    ¬∃ H ∈ u, ∀ N : ℕ, (H \ {z : Ground | N ≤ z.1}).Finite := by
  rintro ⟨H, hH, hHN⟩
  exact compl_notMem hH (hu (pseudointersection_row_tails_compl_mem hHN))

end TopologyByExample.LinkedMatrix

end
end _Consolidated_002
