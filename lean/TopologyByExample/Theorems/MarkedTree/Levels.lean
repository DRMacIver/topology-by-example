/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Words
import TopologyByExample.Spaces.LadderSystemStationary

/-!
# Levels selected by marks

A tip at a limit height visits one level per record. At each visited level we retain
the record position, its value and the corresponding prefix of the binary code.
Any choice of one level per tip has an infinite fibre, by diagonal intersection of
clubs on the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MarkedTree

open Set Order Cardinal MrowkaQSetConstruction

/-- Only limit heights are used as tips. -/
abbrev Tip := {e : Height // IsSuccLimit e}

/-- A level records a height, a rank and a word. -/
abbrev Level := Height × ℕ × List Bool

/-- The rank of a level. -/
def rank (l : Level) : ℕ := l.2.1

namespace Labels

variable (T : Labels)

/-- The levels visited by a tip. -/
def ladder (a : Tip) : Set Level :=
  {l | T.Mark a.val l.1 (rank l) ∧ l.2.2 = branchPrefix (T.code a.val) (rank l)}

theorem ladder_inj (a : Tip) : InjOn rank (T.ladder a) := by
  rintro ⟨i, n, v⟩ ⟨h, hv⟩ ⟨j, m, w⟩ ⟨h', hw⟩ (he : n = m)
  change T.Mark a.val i n at h
  change T.Mark a.val j m at h'
  subst m
  exact Prod.ext (h.unique h') (Prod.ext rfl (hv.trans hw.symm))

theorem ladder_low (a : Tip) (k : ℕ) : {l | l ∈ T.ladder a ∧ rank l < k}.Finite := by
  refine Set.Finite.of_finite_image (f := rank) ((finite_lt_nat k).subset ?_)
    ((T.ladder_inj a).mono fun _ h ↦ h.1)
  rintro _ ⟨l, hl, rfl⟩
  exact hl.2

theorem ladder_unbounded (a : Tip) (k : ℕ) : ∃ l ∈ T.ladder a, k ≤ rank l := by
  obtain ⟨n, hn, i, hi⟩ := T.unbounded_marks a.property k
  exact ⟨(i, n, branchPrefix (T.code a.val) n), ⟨hi, rfl⟩, hn⟩

theorem ladder_crowded (g : Tip → Level) (hg : ∀ a, g a ∈ T.ladder a) :
    ∃ l, {a | g a = l}.Infinite := by
  by_contra! hfin
  let A (i : Height) := (Subtype.val : Tip → Height) '' (⋃ w, {a | g a = (i, w)})
  have hc (i) : (A i).Countable :=
    (countable_iUnion fun w ↦ (hfin (i, w)).countable).image _
  choose b hb using fun i ↦ OrdinalCombinatorics.exists_bound_of_countable (hc i)
  have hco : ℵ₀ < Order.cof Height := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using aleph0_lt_aleph_one.{0}
  have hd : IsClub {a : Height | ∀ i < a, a ∈ Ioi (b i)} :=
    IsClub.diag hco.ne' fun i ↦ isClub_Ioi _
  obtain ⟨a, ⟨L⟩, ha⟩ := LadderSystems.limits_stationary hco hd
  have hl : IsSuccLimit a := by
    refine ⟨fun h ↦ h.not_lt (L.below 0), isSuccPrelimit_iff_forall_lt_nonempty_Ioo.mpr ?_⟩
    intro i hi
    obtain ⟨n, hn⟩ := L.cofinal _ hi
    exact ⟨_, hn, L.below n⟩
  let e : Tip := ⟨a, hl⟩
  have hie : (g e).1 < a := (hg e).1.1
  have he : a ∈ A (g e).1 := ⟨e, mem_iUnion.mpr ⟨(g e).2, rfl⟩, rfl⟩
  exact (show b (g e).1 < a from ha _ hie).not_ge (le_of_lt (hb _ he))

end Labels

end TopologyByExample.MarkedTree
