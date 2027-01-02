/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowGrowth
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Two tests between α₁ and α₁.₅

Between finite multiplicity at every point and a uniform bound on
multiplicity there are two natural intermediate requirements. One
bounds multiplicity separately on each row. The other extends finite
multiplicity to all ultrafilters. Both are hereditary under restriction
to a subsequence, giving tallness on every eligible array.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} {s : ℕ → Set X} {g b : ℕ → ℕ}

/-- Restricting a row bound to a subsequence. -/
theorem RowBound.reindex (h : RowBound g s) (hb : Injective b) :
    RowBound (g ∘ b) (s ∘ b) := by
  intro n z hz I hi
  rw [← Finset.card_image_of_injective I hb]
  apply h (b n) z hz
  intro i hm
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hm
  exact hi j hj

/-- Restricting the compact incidence condition to a subsequence. -/
theorem CompactIncidence.reindex (h : CompactIncidence s) (hb : Injective b) :
    CompactIncidence (s ∘ b) :=
  fun u ↦ show (b ⁻¹' {n | s n ∈ u}).Finite from (h u).preimage hb.injOn

/-- Any bound per row rules out an infinite centered subarray. -/
theorem RowBounded.compactIncidence (h : RowBounded s) : CompactIncidence s := by
  obtain ⟨_, hg⟩ := h
  exact hg.compactIncidence

variable [TopologicalSpace X] {x : X} {P : (ℕ → Set X) → Prop}

/-- α₁ implies the selection condition for compact incidence. -/
theorem Selects.compactIncidence (h : Selects .one x) : HalfFor x CompactIncidence :=
  h.halfFor

/-- Allowing compact incidence implies selection under any row bounds. -/
theorem HalfFor.rowBounded (h : HalfFor x CompactIncidence) : HalfFor x RowBounded :=
  h.mono fun _ hs ↦ hs.compactIncidence

/-- The selection condition with individual row bounds implies α₁.₅. -/
theorem HalfFor.half_of_rowBounded (h : HalfFor x RowBounded) : Selects .half x :=
  (h.mono (Q := RowBound (fun _ ↦ 1)) fun _ hs ↦ ⟨_, hs⟩).half fun _ ↦ Nat.one_pos

/-- For a class of arrays stable under subsequences, selection on
infinitely many rows is equivalent to a tall cofinite-capture ideal. -/
theorem halfFor_iff_tall (hp : ∀ s, P s → ∀ b : ℕ → ℕ, Injective b → P (s ∘ b)) :
    HalfFor x P ↔ ∀ s, Rows x s → P s → Tall (rowIdeal .cofinite x s) := by
  constructor
  · intro h s hs he I hi
    let e := hi.natEmbedding _
    let b i := (e i).val
    have hb : Injective b := Subtype.val_injective.comp e.injective
    obtain ⟨A, ha, hj⟩ := h _ (hs.reindex b) (hp _ he b hb)
    refine ⟨_, image_subset_iff.mpr fun i _ ↦ (e i).property,
      hj.image hb.injOn, A, ha, ?_⟩
    rintro _ ⟨i, hm, rfl⟩
    exact hm
  intro h s hs he
  obtain ⟨J, -, hj, A, ha, hc⟩ := h s hs he _ infinite_univ
  exact ⟨A, ha, hj.mono fun i hm ↦ hc i hm⟩

/-- Cofinite selection with compact incidence in terms of the row ideal. -/
theorem compactIncidence_iff_tall :
    HalfFor x CompactIncidence ↔
      ∀ s, Rows x s → CompactIncidence s → Tall (rowIdeal .cofinite x s) :=
  halfFor_iff_tall fun _ h _ hb ↦ h.reindex hb

/-- Cofinite selection with arbitrary individual row bounds in terms of
the row ideal. -/
theorem rowBounded_iff_tall :
    HalfFor x RowBounded ↔
      ∀ s, Rows x s → RowBounded s → Tall (rowIdeal .cofinite x s) := by
  apply halfFor_iff_tall
  rintro s ⟨g, hg⟩ b hb
  exact ⟨_, hg.reindex hb⟩

end TopologyByExample.Alpha
