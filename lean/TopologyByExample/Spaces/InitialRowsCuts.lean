/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRows
public import Mathlib.Topology.UnitInterval
public import Mathlib.SetTheory.Cardinal.Cofinality.Basic

/-!
# Coding the interval by partial comparisons

Test a parameter against a dense list in the interval. At the first
equality, terminate the word immediately before that test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

/-- Increasing test positions and a dense sequence of comparison points. -/
structure Comparisons (L : Type) [LinearOrder L] where
  /-- Position of each test. -/
  e : ℕ → L
  /-- Positions increase strictly. -/
  mono : StrictMono e
  /-- There is room for a prefix reaching every test. -/
  bounded : ∃ a, ∀ n, e n < a
  /-- Cut points in the parameter interval. -/
  r : ℕ → unitInterval
  /-- Every open interval contains a cut point. -/
  dense : DenseRange r

namespace Comparisons

variable {L : Type} [LinearOrder L] [WellFoundedLT L]

/-- The comparison positions can all be taken strictly above a given prefix. -/
theorem start [NoMaxOrder L] (hl : ℵ₀ < Order.cof L) (a : L) :
    ∃ C : Comparisons L, ∀ n, a < C.e n := by
  let _ : SuccOrder L := SuccOrder.ofLinearWellFoundedLT L
  let e : ℕ → L := Nat.rec (Order.succ a) fun _ x ↦ Order.succ x
  have he : StrictMono e := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (e n)
  obtain ⟨r, hr⟩ := exists_dense_seq unitInterval
  have hn : ¬ IsCofinal (range e) := fun h ↦ hl.not_ge
    ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr (countable_range _)))
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  exact ⟨⟨e, he, ⟨b, fun n ↦ hb _ (mem_range_self n)⟩, r, hr⟩,
    fun n ↦ (Order.lt_succ a).trans_le (he.monotone (Nat.zero_le n))⟩

variable (C : Comparisons L)

/-- The position of an equality test or any strict bound on all tests. -/
def stops (t : unitInterval) : Set L :=
  {a | (∀ n, C.e n < a) ∨ ∃ n, C.e n = a ∧ t = C.r n}

omit [WellFoundedLT L] in
theorem inhabited (t : unitInterval) : (C.stops t).Nonempty :=
  C.bounded.imp fun _ h ↦ Or.inl h

/-- First equality, or the least strict upper bound in the absence of equality. -/
noncomputable def stop (t : unitInterval) : L :=
  wellFounded_lt.min (C.stops t) (C.inhabited t)

theorem stops_here (t : unitInterval) : C.stop t ∈ C.stops t :=
  wellFounded_lt.min_mem _ _

theorem later {t : unitInterval} {i : L} (h : i < C.stop t) :
    ∃ n, i < C.e n := by
  by_contra! he
  exact wellFounded_lt.not_lt_min (C.stops t)
    (show i ∈ C.stops t from Or.inl fun n ↦
      (C.mono (Nat.lt_succ_self n)).trans_le (he (n + 1))) h

theorem unequal {t : unitInterval} {n : ℕ} (h : C.e n < C.stop t) : t ≠ C.r n :=
  fun he ↦ wellFounded_lt.not_lt_min (C.stops t)
    (show C.e n ∈ C.stops t from Or.inr ⟨n, rfl, he⟩) h

theorem stop_eventually {i : L} {t : unitInterval} (hi : i < C.stop t) :
    ∀ᶠ s in 𝓝 t, i < C.stop s := by
  obtain ⟨k, hk⟩ := C.later hi
  have hn (n : Fin k) : ∀ᶠ s in 𝓝 t, C.e n ≤ i → s ≠ C.r n := by
    by_cases h : C.e n ≤ i
    · have hne := C.unequal (h.trans_lt hi)
      filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds hne] with s hs
      exact fun _ ↦ hs
    exact Eventually.of_forall fun _ he ↦ (h he).elim
  filter_upwards [eventually_all.mpr hn] with s hs
  rcases C.stops_here s with h | ⟨n, he, ht⟩
  · exact hk.trans (h k)
  rw [← he]
  exact lt_of_not_ge fun h ↦ hs ⟨n, C.mono.lt_iff_lt.mp (h.trans_lt hk)⟩ h ht

end Comparisons

end TopologyByExample.InitialRows
