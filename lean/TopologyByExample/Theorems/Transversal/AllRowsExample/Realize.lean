/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.AllRowsExample.Bound
public import TopologyByExample.Theorems.AlphaTiming.Transfer
public import TopologyByExample.Theorems.Transversal.Tests
import TopologyByExample.Theorems.AlphaTimingTests.Dual
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Realising full hits with sublinear section sizes

In the matrix recursion protect a full hit whenever the input rows are
thinnings of the standard columns. One representative per column is
small. On other inputs we may restrict a sequence of representatives
to infinitely many lying over a set outside the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function
open scoped Cardinal

namespace TopologyByExample.Alpha.Transversal.AllRowsExample

open TopologyByExample.Alpha.Matrix SetTheory Triple Timing PowerMatrices CardinalCharacteristics

variable {q : Ultrafilter ℕ}

private def hits (s : ℕ → Set D) (A : Set D) : Prop :=
  (∀ n, s n ⊆ row n) → ∀ n, (s n ∩ A).Nonempty

private theorem thin (hq : IsFreeUltrafilter q) (s : ℕ → Set D) {U : Set D}
    (hs : ∀ n, (s n ∩ U).Infinite) :
    ∃ A ⊆ U, A.Infinite ∧ Small q A ∧ Captures s A .four ∧ hits s A := by
  obtain ⟨u, hu, hm⟩ := choose_distinct _ hs
  have sub := range_subset_iff.mpr fun n ↦ (hm n).2
  by_cases h : ∀ n, s n ⊆ row n
  · have he (n) : (u n).1 = n := h n (hm n).1
    have hit (n) : (s n ∩ range u).Nonempty := ⟨u n, (hm n).1, mem_range_self n⟩
    refine ⟨range u, sub, infinite_range_of_injective hu, Small.of_graph hq ?_,
      infinite_univ.mono fun n _ ↦ hit n, fun _ ↦ hit⟩
    intro i
    rintro _ ⟨ha, n, rfl⟩ _ ⟨hb, m, rfl⟩
    exact congrArg u (((he n).symm.trans (show (u n).1 = i from ha)).trans
      ((show (u m).1 = i from hb).symm.trans (he m)))
  obtain ⟨E, hi, hl⟩ := (Ultra.weak hq).thin (Ultra.tall q) (Prod.fst ∘ u)
  have hL : Small q (Prod.fst ⁻¹' ((Prod.fst ∘ u) '' E)) := Small.columns hl
  refine ⟨u '' E, (image_subset_range _ _).trans sub, hi.image hu.injOn, hL.mono ?_,
    hi.mono fun i hi ↦ ⟨u i, (hm i).1, mem_image_of_mem u hi⟩, fun he ↦ (h he).elim⟩
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨i, hi, rfl⟩

private def plan (hq : IsFreeUltrafilter q) : Plan where
  yes := .four
  no := .two
  small := Small q
  mono hs h := h.mono hs
  union := Small.union
  rows n := Small.columns (Ultra.notMem_finite hq (finite_singleton n))
  thin s hs := by
    obtain ⟨A, he, hi, ha, hc, -⟩ := thin hq s (U := ⋃ i, s i)
      fun i ↦ (hs.1 i).mono fun _ hz ↦ ⟨hz, mem_iUnion.mpr ⟨i, hz⟩⟩
    exact ⟨A, he, hi, ha, hc⟩
  block _ ha := ha.not_two

private theorem feasible (hq : IsFreeUltrafilter q) : Feasible (plan hq) hits := by
  intro s hs U _ hu
  apply thin hq
  intro n
  simpa only [_root_.sdiff_sdiff_right_self] using (hs n).sdiff (hu n)

/-- The two implications needed from the matrix bound, together with
the protected full transversals of the standard columns. -/
structure Witness (q : Ultrafilter ℕ) (m : Data) : Prop where
  /-- Precisely the sets with sublinear sections are allowed in the plan. -/
  bound : ∀ A, m.plan.small A ↔ Small q A
  /-- Every allowed set can be approximated on a converging array. -/
  merge : Amalgamates m
  /-- All thinnings of the standard array admit full transversals. -/
  hits : HasFull (corner m) row

/-- Realise the bound and the additional hits simultaneously. -/
theorem exists_witness (h : pseudoIntersectionNumber = 𝔠) (hq : IsFreeUltrafilter q) :
    ∃ m : Data, Witness q m := by
  obtain ⟨m, he, hm, hr⟩ := Timing.realize h (plan hq) rfl hits (feasible hq)
  refine ⟨m, fun _ ↦ by rw [he]; rfl, hm, ?_⟩
  intro t ht hi
  have ht' : Rows (corner m) t := fun i ↦
    ⟨to_countable _, hi i, ((rows m i).2.2).subset (ht i)⟩
  obtain ⟨A, ha, hc⟩ := hr t ht'
  exact ⟨A, ha, fun i _ ↦ hc ht i⟩

/-- Every converging set at the corner has sublinear section sizes. -/
theorem Witness.small {m : Data} (h : Witness q m) {A : Set D}
    (ha : Converges (corner m) A) : Small q A :=
  (h.bound A).mp (m.bound _ ((converges_iff _ _).mp ha))

end TopologyByExample.Alpha.Transversal.AllRowsExample
