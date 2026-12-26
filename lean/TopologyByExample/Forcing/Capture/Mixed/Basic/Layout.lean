/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Equations

/-!
# The horizontal system for a mixed iteration

Forcing on the horizontal axis gives an increasing family of
universes. Each carries a vertical forcing, built using the
remaining pattern order as a parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}

/-- A recipe assigning an order to every pattern order. -/
def Total (Φ : Recipe.{u}) :=
  ∀ N : CTM.{u}, ∀ Q : ForcingPoset N.carrier, ∃ R : ForcingPoset N.carrier,
    Describes Φ R Q.P Q.le Q.one

/-- Every parameter has canonical two-step data. -/
theorem Total.uses (h : Total Φ) {P : ForcingPoset M.carrier}
    (ho : P.one = ∅) (Q : ForcingPoset M.carrier) : ∃ R : ForcedPosetData M P, Uses Φ Q R := by
  refine Ready.data ?_ (check_name ho Q.P_mem) (check_name ho Q.le_mem) (check_name ho Q.one_mem)
  intro G hg
  have ht : ∅ ∈ G := ho ▸ hg.one_mem
  rw [val_check ht, val_check ht, val_check ht]
  exact h (M.extend P hg) (later Q (subset_genericExtension P hg.one_mem))

/-- The data used to form the vertical orders. -/
structure Layout (M : CTM.{u}) where
  /-- Indices of the cuts, including the final cut. -/
  δ : ZFSet.{u}
  /-- The cuts are internal. -/
  mem : δ ∈ M.carrier
  /-- The cuts form an ordinal. -/
  ord : δ.IsOrdinal
  /-- Horizontal forcing. -/
  hor : ∀ {i}, i ∈ δ → ForcingPoset M.carrier
  /-- Remaining patterns. -/
  pat : ∀ {i}, i ∈ δ → ForcingPoset M.carrier
  /-- Horizontal top conditions. -/
  top : ∀ {i} (hi : i ∈ δ), (hor hi).one = ∅
  /-- Horizontal inclusions. -/
  cut : ∀ {i j} (hi : i ∈ δ) (hj : j ∈ δ), i ⊆ j → Cut (hor hi) (hor hj)
  /-- Table of horizontal orders. -/
  E : ZFSet.{u}
  /-- Table of pattern orders. -/
  T : ZFSet.{u}
  /-- The first table is internal. -/
  horizontal : E ∈ M.carrier
  /-- The second table is internal. -/
  patterns : T ∈ M.carrier
  /-- The first table is accurate. -/
  read : ∀ {i} (hi : i ∈ δ), apply E i = record (hor hi)
  /-- The second table is accurate. -/
  tail : ∀ {i} (hi : i ∈ δ), apply T i = record (pat hi)
  /-- The successor rule. -/
  recipe : Recipe.{u}
  /-- The rule applies in every model. -/
  total : Total recipe

namespace Layout

variable (L : Layout M)

/-- The construction universe at the indicated cut. -/
abbrev world {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) := M.extend _ hg

/-- The pattern order interpreted in the construction universe. -/
abbrev patternsAt {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) :
    ForcingPoset (L.world hg).carrier :=
  later (L.pat hi) (subset_genericExtension _ hg.one_mem)

/-- A name for the order at the indicated cut. -/
abbrev code := atCut L.recipe L.horizontal L.patterns

/-- The full table of names for the orders. -/
abbrev names := table L.recipe L.horizontal L.patterns L.δ

/-- Internal availability of the table of names. -/
theorem names_mem : L.names ∈ M.carrier :=
  table_mem L.recipe L.horizontal L.patterns L.mem

/-- Reading a name out of the table. -/
theorem name_at (hi : i ∈ L.δ) : apply L.names i = L.code i :=
  table_apply L.recipe L.horizontal L.patterns hi

/-- The name of an individual order is internal. -/
theorem code_mem (hi : i ∈ L.δ) : L.code i ∈ M.carrier :=
  atCut_mem L.recipe L.horizontal L.patterns (trans L.mem hi)

/-- The horizontal top belongs to each generic. -/
theorem empty {hi : i ∈ L.δ} (hg : IsGeneric (L.hor hi) G) : ∅ ∈ G :=
  L.top hi ▸ hg.one_mem

/-- The previous-cut form of the successor equation. -/
theorem next_code (hi : i ∈ L.δ) :
    Canonical (CaptureStages.next L.recipe) M.carrier (L.hor hi).P (L.hor hi).le
      (L.hor hi).one (L.code i) (check ∅ (record (L.pat hi))) (check ∅ (insert i i))
        (L.code (insert i i)) := by
  rw [← L.tail hi]
  exact successor L.recipe L.horizontal L.patterns (trans L.mem hi) (L.ord.mem hi) (L.read hi)

/-- The order name is always a name for the horizontal forcing. -/
theorem name (hi : i ∈ L.δ) : Name (L.hor hi) (L.code i) := by
  rcases CaptureStages.split (L.ord.mem hi) with rfl | ⟨j, rfl, -⟩ | h
  · unfold code
    rw [CaptureStages.zero]
    exact check_name (L.top hi) (record_mem (start M.carrier))
  · have hj := L.ord.mem_trans (ZFSet.mem_insert j j) hi
    have hn := (L.next_code hj).name (L.code_mem hi)
    exact ⟨L.code_mem hi, (CaptureStages.lift (G := ∅)
      (L.cut hj hi ((L.ord.mem hi).subset_of_mem (ZFSet.mem_insert j j))) hn).1⟩
  exact ⟨L.code_mem hi, (limit L.recipe L.horizontal L.patterns (trans L.mem hi) h
    (L.read hi)).name (L.code_mem hi)⟩

/-- Each earlier code has the same interpretation at the later cut. -/
theorem value (hi : i ∈ L.δ) (hj : j ∈ L.δ) (h : i ⊆ j) (G : Set ZFSet.{u}) :
    val (part (L.hor hi) G) (L.code i) = val G (L.code i) :=
  (CaptureStages.lift (L.cut hi hj h) (L.name hi).isName).2

end Layout

end TopologyByExample.Forcing.CaptureMixed
