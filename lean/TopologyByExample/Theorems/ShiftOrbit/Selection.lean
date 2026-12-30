/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Codes
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# A long sequence of free ultrafilters avoiding earlier obstructions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Free)
open Cardinal hiding univ

/-- The full supply of free ultrafilters on the shell indices. -/
theorem mk_free : #Free = 2 ^ 𝔠 := by
  apply le_antisymm
  · refine (mk_subtype_le _).trans_eq ?_
    rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  let f : Free ⊕ ℕ → Ultrafilter ℕ := Sum.elim Subtype.val pure
  have hs : Surjective f := by
    intro u
    rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
    · exact ⟨.inl ⟨u, Nat.cofinite_eq_atTop ▸ hu⟩, rfl⟩
    exact ⟨.inr n, rfl⟩
  have hk := mk_le_of_surjective hs
  have hi := aleph0_le_continuum.trans RigidTraces.many_free.le
  rwa [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_sum, lift_id, lift_id,
    mk_nat, add_eq_left hi hi] at hk

/-- The initial ordinal of the number of topologies on a countable set. -/
abbrev Stage := (2 ^ 𝔠 : Cardinal.{0}).ord.ToType

theorem mk_stage : #Stage = 2 ^ 𝔠 := mk_ord_toType _

/-- At each stage avoid a prescribed exceptional set and a small
set of forbidden choices determined by the previous selections. -/
theorem select {D : Set Free} (hd : #D < 2 ^ 𝔠)
    (B : (j : Stage) → (∀ i, i < j → Free) → Set Free)
    (hb : ∀ j g, #(B j g) < 2 ^ 𝔠) :
    ∃ f : Stage → Free, (∀ i, f i ∉ D) ∧ ∀ j, f j ∉ B j (fun i _ ↦ f i) := by
  classical
  have hi := aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have step (j : Stage) (g : ∀ i, i < j → Free) :
      ∃ r, r ∉ D ∧ r ∉ B j g := by
    have hm := (mk_union_le D (B j g)).trans_lt (Cardinal.add_lt_of_lt hi hd (hb j g))
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp (show D ∪ B j g ≠ univ from
      fun h ↦ by rw [h, mk_univ, mk_free] at hm; exact lt_irrefl _ hm)
    exact ⟨r, fun h ↦ hr (.inl h), fun h ↦ hr (.inr h)⟩
  choose next hn using step
  let f := wellFounded_lt.fix next
  have he (j : Stage) : f j = next j fun i _ ↦ f i := wellFounded_lt.fix_eq _ _
  refine ⟨f, fun i ↦ ?_, fun j ↦ ?_⟩
  · rw [he]
    exact (hn i _).1
  rw [he j]
  exact (hn j (fun k _ ↦ f k)).2

/-- At each stage the finite lists of earlier indices still form a
small family. -/
theorem mk_words (j : Stage) : #(Σ n : ℕ, Fin n → Iio j) < 2 ^ 𝔠 := by
  have he : #(Σ n : ℕ, Fin n → Iio j) = #(List (Iio j)) := by
    rw [mk_sigma, mk_list_eq_sum_pow]
    congr 1
    funext n
    rw [mk_arrow, lift_id, lift_id, mk_fintype (Fin n), Fintype.card_fin, power_natCast]
  rw [he]
  have hj := mk_Iio_lt j (by rw [mk_stage, Ordinal.type_toType])
  exact (mk_list_le_max _).trans_lt (max_lt
    (aleph0_le_continuum.trans_lt (Cardinal.cantor _)) (hj.trans_eq mk_stage))

/-- A family of fewer than two to the continuum many countable spaces
cannot exhaust the free ultrafilters with its filter images. -/
theorem mk_small_union {I : Type} (hI : #I < 2 ^ 𝔠)
    (F : I → Set Free) (hF : ∀ i, #(F i) ≤ 𝔠) : #(⋃ i, F i) < 2 ^ 𝔠 := by
  have hi := aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hs : (⨆ i, #(F i)) ≤ 𝔠 := ciSup_le' hF
  exact (mk_iUnion_le F).trans_lt
    (Cardinal.mul_lt_of_lt hi hI (hs.trans_lt (Cardinal.cantor 𝔠)))

end TopologyByExample.ShiftOrbit
