/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Bounds
public import TopologyByExample.Forcing.ProperIteration.ReflectReals

/-!
# Choosing bounds along a ground sequence of cuts

For a potential list, tuple and condition, the safety test refers
only to ground sets. Transfer this table to the model containing
the pattern. Only the test for matching the pattern remains to be
performed there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- The safety test in a uniform form at variable cuts. -/
def Check (C : Plan M.carrier wide) (f H x W n L t p : ZFSet.{u}) :=
  ∀ a ∈ H, a ∉ L → ∀ q ∈ C.pool (apply x (insert n n)),
    ZFSet.pair q p ∈ C.rel f (apply x (insert n n)) →
    At (apply (apply W (insert n n)) a) q t →
    ∀ u ∈ C.pool (apply x n), ZFSet.pair u (restrict q (apply x n)) ∈ C.rel f (apply x n) →
      ∃ v ∈ C.pool (apply x n), ZFSet.pair v u ∈ C.rel f (apply x n) ∧ At (apply (apply W n) a) v t

/-- Definability of the safety test. -/
theorem def_check (C : Plan M.carrier wide) (hf : f ∈ M.carrier)
    (hh : H ∈ M.carrier) (hx : x ∈ M.carrier) (hw : W ∈ M.carrier) :
    Def4 M.carrier (Check C f H x W) := by
  unfold Check
  bookdef [C.pool_def, C.pool_internal, C.rel_def, C.rel_internal, def_at,
    def_app, app_mem, next_def (V := M.carrier), next_mem (V := M.carrier)]

/-- A record of safety with empty prefix. -/
def Entry (C : Plan M.carrier wide) (f T H x W n L z : ZFSet.{u}) :=
  ∃ t ∈ T, ∃ p ∈ C.pool (apply x (insert n n)), z = ZFSet.pair t p ∧
    restrict p (apply x n) = ∅ ∧ Check C f H x W n L t p

/-- The table of records is first-order. -/
theorem def_entry (C : Plan M.carrier wide) (hf : f ∈ M.carrier) (ht : T ∈ M.carrier)
    (hh : H ∈ M.carrier) (hx : x ∈ M.carrier) (hw : W ∈ M.carrier) :
    Definable3 M.carrier (Entry C f T H x W) := by
  unfold Entry
  bookdef [def_check C hf hh hx hw, C.pool_def, C.pool_internal, def_app, app_mem,
    next_def (V := M.carrier), next_mem (V := M.carrier)]

/-- Read a record and check the guide. Here `A` is a fixed set of
admissible slaloms. -/
def Accepts (C : Plan M.carrier wide) (f T H x W A s n L t p : ZFSet.{u}) :=
  Matches (apply x n) (apply x (insert n n)) s p C.indices ∧
    n ∈ ZFSet.omega ∧ L ∈ A ∧ ZFSet.pair t p ∈ ZFSet.prod T C.reservoir ∧
    Entry C f T H x W n L (ZFSet.pair t p)

/-- Reading the table in a larger model. -/
theorem def_accepts (C : Plan M.carrier wide) (hf : f ∈ M.carrier) (ht : T ∈ M.carrier)
    (hh : H ∈ M.carrier) (hx : x ∈ M.carrier) (hw : W ∈ M.carrier)
    (ha : A ∈ M.carrier) (hn : M.carrier ⊆ N) (hs : s ∈ N) :
    Def4 N (Accepts C f T H x W A s) := by
  have hv := MillerReflect.lift_def hn omega_mem ha (prod_mem ht C.reservoir_mem)
    (def_entry C hf ht hh hx hw)
  have hx' := hn hx
  have hi : C.indices ∈ N := hn C.indices_mem
  unfold Accepts Matches
  bookdef [hv, def_app, app_mem, next_def (V := N), next_mem (V := N),
    guideOn_def hi, guideOn_internal hi,
    diff_def (V := N), diff_internal (V := N)]

/-- Meaning of a record at an actual step of the sequence. -/
theorem accepts_iff (I : C.Iter f (apply x n)) (J : C.Iter f (apply x (insert n n)))
    (hn : n ∈ ZFSet.omega) (hl : L ∈ A) (ht : t ∈ T) :
    Accepts C f T H x W A s n L t p ↔
    p ∈ J.poset.P ∧ restrict p (apply x n) = ∅ ∧
      Matches (apply x n) (apply x (insert n n)) s p C.indices ∧
      Safe I J H (apply W (insert n n)) (apply W n) L t p := by
  constructor
  · rintro ⟨hm, -, -, -, u, -, q, hq, eq, he, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨hq, he, hm, hc⟩
  rintro ⟨hp, he, hm, hc⟩
  change p ∈ C.pool (apply x (insert n n)) at hp
  exact ⟨hm, hn, hl, ZFSet.pair_mem_prod.mpr ⟨ht, (ZFSet.mem_sep.mp hp).1⟩,
    t, ht, p, hp, rfl, he, hc⟩

end TopologyByExample.Forcing.CaptureWords
