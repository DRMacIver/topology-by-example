/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Matrix
public import TopologyByExample.Forcing.Cichon.Preparation.Roots
public import TopologyByExample.Forcing.Cichon.Preparation.Long

/-!
# Locating witnesses in the preparatory matrix

A small family of final names lifts from a common bounded rectangle. At the
next task on its boundary there is a bookkeeping slot for this family. For
escape witnesses we have Cohen coordinates in every row and round and
arbitrarily many distinct ones in the first round, up to the tag bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Construction

open Thinning

variable {p : Targets.{u} 4} (h : Heights p)

/-- The complete Boolean algebra of the entire preparatory iteration. -/
abbrev Algebra := (matrix h).Val ⊤

/-- A Cohen coordinate at the indicated round, row and tag. -/
def cohen (a : (h.hi 3).ord.ToType) (r : h.top.ord.ToType) (k : Tag h) :
    (matrix h).Cohen ⟨a, r, none, k⟩ where
  word := Letter.word
  onto := Letter.onto
  order _ _ := rfl

/-- The earliest round. -/
def first : (h.hi 3).ord.ToType := Ordinal.ToType.mk ⟨0, (h.hi_regular 3).ord_pos⟩

/-- A fixed row. -/
def baseRow : h.top.ord.ToType := Ordinal.ToType.mk ⟨0, h.top_regular.ord_pos⟩

/-- A fixed tag. -/
def baseTag : Tag h := Classical.choice
  (mk_ne_zero_iff.mp ((aleph0_pos.trans_le (tag_infinite h)).ne'))

theorem first_le (a : (h.hi 3).ord.ToType) : first h ≤ a := by
  obtain ⟨b, rfl⟩ := Ordinal.ToType.mk.surjective a
  exact Ordinal.ToType.mk.monotone (show (0 : Ordinal.{u}) ≤ b.val from bot_le)

/-- The initial empty-dependency coordinates give mutually independent
Cohen reals indexed by any type of cardinality at most the row height. -/
theorem roots (ι : Type u) (hι : #ι ≤ h.top) : Nonempty ((matrix h).Roots ι) := by
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp (hι.trans (tag_large h))
  refine ⟨fun j => ⟨first h, baseRow h, none, f j⟩, ?_, ?_,
    fun j => cohen h _ _ (f j)⟩
  · exact fun _ _ he => f.injective (congrArg Index.tag he)
  · intro j
    refine bot_unique fun i hi => ?_
    exact ((first_le h i.time).not_gt hi.1).elim

theorem escape_rounds (i : Fin 4) :
    Escape (escape i) (h.hi 3) (Set.univ : Set (RealName (Algebra h))) :=
  (matrix h).escape_rounds (ccc h ⊤) (h.hi_regular 3) (uncountable h 3)
    h.top_regular (h.below 3).le
    (fun a => ⟨a, baseRow h, none, baseTag h⟩) (fun _ => rfl)
    (fun a => cohen h a _ _) i

theorem escape_rows (i : Fin 4) :
    Escape (escape i) h.top (Set.univ : Set (RealName (Algebra h))) :=
  (matrix h).escape_rows (ccc h ⊤) (h.hi_regular 3) (uncountable h 3)
    h.top_regular (h.below 3).le
    (fun r => ⟨first h, r, none, baseTag h⟩) (fun _ => rfl)
    (fun r => cohen h _ r _) i

theorem bounds (i : Fin 4) :
    Bounds (bound i) (h.hi i) (Set.univ : Set (RealName (Algebra h))) Set.univ := by
  intro s _ hs
  obtain ⟨a, r, t, ht, hsub⟩ := (matrix h).bound_support (ccc h ⊤) (h.hi_regular 3)
    (uncountable h 3) h.top_regular (h.below 3).le s (hs.trans_le
      (hi_mono h (show i ≤ 3 by omega)))
  let v := (schedule h).box a r
  let e := (matrix h).emb (show v ≤ ⊤ from le_top)
  obtain ⟨k, hk⟩ := instruction_bounds h (names_fit h v) e i t (ht.trans_lt hs)
  let q : Index h := ⟨a, r, some i, k⟩
  have hgen := (matrix h).cell_generic (show q ∈ (⊤ : Window (schedule h).layout) from trivial)
  obtain ⟨y, hy⟩ := hk ((matrix h).cell ⊤ q) hgen
  refine ⟨y, trivial, fun x hx => ?_⟩
  obtain ⟨z, hz, rfl⟩ := hsub hx
  exact hy z hz

end TopologyByExample.Forcing.Preparation.Construction
