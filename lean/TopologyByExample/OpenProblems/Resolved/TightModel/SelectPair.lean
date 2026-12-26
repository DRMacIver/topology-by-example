/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Admissible

/-!
# Choosing the open pairs for the insertion tests

The choice is made once for each pair of labels. At every
strictly higher linked label, its node reaches the bound for
the lower one.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {D} {I₀ : Index V D.allRows}

namespace Widths

variable (B₀ : D.Widths I₀)

/-- An appropriate pair at a node reaching the label bound. -/
def Pick (a e p : ZFSet.{u}) :=
  apply B₀.f e ⊆ dom (point a) →
    left p ∈ apply B₀.f e ∧ right p ∈ apply B₀.f e ∧
    D.Hit (value e (point a)) (point a) (left p) ∧ D.Shrinks (point a) (left p) (right p)

/-- Definability of the row component. -/
theorem line_def : Definable2 V (fun z l ↦ z = line l) := by
  unfold line
  zfdef [Kit.fst_def (V := V), Kit.snd_def (V := V)]
  exact fun _ ha ↦ (closed ha).2

/-- Definability of the node component. -/
theorem point_def : Definable2 V (fun z l ↦ z = point l) := by
  unfold point
  zfdef [Kit.snd_def (V := V)]
  exact fun _ ha ↦ (closed ha).2

/-- The point name at one source is a ground object. -/
theorem value_mem (hl : l ∈ V) (hd : d ∈ V) : value l d ∈ V :=
  apply_mem (closed (closed hl).2).1 (restrict_mem hd (closed hl).1)

/-- Definability of the name selected on a source. -/
theorem value_def : Definable3 V (fun z l d ↦ z = value l d) := by
  unfold value
  zfdef [line_def (V := V), Kit.fst_def (V := V), Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed (closed ha).2).1

/-- The requirement at an ordered pair of labels is definable. -/
theorem pick_def : Definable3 V B₀.Pick := by
  have hb := B₀.mem
  have hr := D.incidences
  unfold Pick Hit
  zfdef [D.shrinks_def, value_def (V := V), point_def (V := V),
    Kit.fst_def (V := V), Kit.snd_def (V := V), Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed ha).2
    | exact fun _ ha ↦ (closed (closed ha).2).2
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha _ hb ↦ value_mem ha hb

/-- The point name read on a sufficiently long source belongs to the row range. -/
theorem in_range (hl : l ∈ D.cards) (ht : t ∈ D.T) (hle : left l ⊆ dom t) :
    value l t ∈ ran (line l) := by
  obtain ⟨hd, hz, _⟩ := D.unpack hl
  exact mem_ran.mpr ⟨_, CohenSymmetry.graph (D.row_func hd hz) (D.prefix_level ht hd hle)⟩

/-- Supply two indices, with an arbitrary default on short nodes. -/
theorem pick (hi : i ∈ D.I) (ha : a ∈ D.cards) (he : e ∈ D.cards) :
    ∃ p ∈ ZFSet.prod D.I D.I, B₀.Pick a e p := by
  by_cases h : apply B₀.f e ⊆ dom (point a)
  · have hv := B₀.wide e he
    have ht := (D.unpack ha).2.2.1
    have hy := in_range he ht (fun _ h' ↦ h (hv.1 h'))
    obtain ⟨j, hj, k, hk, hh⟩ := hv.2.2.2 _ hy _ ht h
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩, fun _ ↦ ?_⟩
    rwa [left_pair, right_pair]
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, hi⟩, fun h' ↦ (h h').elim⟩

/-- The simultaneous choices at all pairs of labels. -/
structure Choices where
  /-- The choice function. -/
  g : ZFSet.{u}
  /-- It is internal. -/
  mem : g ∈ V
  /-- The values are pairs of basic indices. -/
  func : ZFSet.IsFunc (ZFSet.prod D.cards D.cards) (ZFSet.prod D.I D.I) g
  /-- At long nodes the indices meet the required test. -/
  pick : ∀ a ∈ D.cards, ∀ e ∈ D.cards, B₀.Pick a e (apply g (ZFSet.pair a e))

/-- Choose the graph internally. -/
theorem choices (hi : i ∈ D.I) : Nonempty B₀.Choices := by
  have hd : Definable2 V (fun p q ↦ B₀.Pick (left p) (right p) q) := by
    zfdef [B₀.pick_def, Kit.fst_def (V := V), Kit.snd_def (V := V)]
    all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ ha ↦ (closed ha).2
  obtain ⟨g, hg, hG, hp⟩ := Singular.select_rel (prod_mem D.cards_mem D.cards_mem)
    (prod_mem D.opens D.opens) hd (fun _ h ↦ B₀.pick hi (of_prod h).1 (of_prod h).2.1)
  refine ⟨g, hg, hG, fun a ha e he ↦ ?_⟩
  have h := hp _ _ (CohenSymmetry.graph hG (ZFSet.pair_mem_prod.mpr ⟨ha, he⟩))
  rwa [left_pair, right_pair] at h

end Widths

end Chart

end TopologyByExample.Forcing.LevelSelection
