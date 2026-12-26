/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PatternModel

/-!
# Rows read on the upper labels of a candidate

A label has the form (height, (row, node)). For fixed b and
source d we look at the row projected to the height of b
along the initial part of d at the label's height.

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

/-- Row component of a label. -/
abbrev line (l : ZFSet.{u}) := left (right l)

/-- Node component of a label. -/
abbrev point (l : ZFSet.{u}) := right (right l)

/-- Every supplied label admits a projection into X. -/
def Reads (c X Y : ZFSet.{u}) :=
  ∀ l ∈ Y, ∃ w ∈ D.T, dom w = left l ∧ w ⊆ right c ∧
    D.view (level D.T (dom (left c))) w (line l) ∈ X

/-- Definability of the test on all the supplied labels. -/
theorem reads_def : Definable3 V D.Reads := by
  have ht := D.tree
  unfold Reads line
  simp only [D.view_restrict]
  zfdef [Kit.fst_def (V := V), Kit.snd_def (V := V), D.def_level, D.def_view ht]
  all_goals first
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed ha).2
    | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
    | exact fun _ ha ↦ D.level_at ha

/-- Preserve the witnesses when the source is extended. -/
theorem reads_mono (h : d ⊆ e) (hr : D.Reads (ZFSet.pair b d) X Y) :
    D.Reads (ZFSet.pair b e) X Y := by
  simp only [Reads, left_pair, right_pair] at hr ⊢
  intro l hl
  obtain ⟨w, hw, he, hs, hx⟩ := hr l hl
  exact ⟨w, hw, he, fun _ h' ↦ h (hs h'), hx⟩

/-- Diagram of translations restricted to prefixes no longer than the source. -/
def switches := relation D.T (ZFSet.prod D.T D.T) fun b p ↦
  ∃ t ∈ D.T, ∃ d ∈ D.T, p = ZFSet.pair t d ∧ dom b ⊆ dom t ∧ d = replacePrefix b t

/-- The translation diagram is a ground set. -/
theorem switches_mem : D.switches ∈ V := by
  have ht := D.tree
  apply relation_mem ht (prod_mem ht ht)
  zfdef [def_subst (V := V)]

/-- Read the translation diagram. -/
theorem mem_switches : ZFSet.pair b (ZFSet.pair t d) ∈ D.switches ↔
    b ∈ D.T ∧ t ∈ D.T ∧ d ∈ D.T ∧ dom b ⊆ dom t ∧ d = replacePrefix b t := by
  rw [switches, mem_relation]
  constructor
  · rintro ⟨hb, _, _, ht, _, hd, he, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hb, ht, hd, h, h'⟩
  rintro ⟨hb, ht, hd, h, h'⟩
  exact ⟨hb, ZFSet.pair_mem_prod.mpr ⟨ht, hd⟩, t, ht, d, hd, rfl, h, h'⟩

/-- Precompute the test on all possible blocks and sets of labels. -/
def diagram (L : ZFSet.{u}) :=
  relation (ZFSet.prod D.T D.T) (ZFSet.prod (b3FinSubsetsIn V D.partials) (powersetIn V L))
    fun c p ↦ D.Reads c (left p) (right p)

/-- This diagram too belongs to the model. -/
theorem diagram_mem (hl : L ∈ V) : D.diagram L ∈ V := by
  apply relation_mem (prod_mem D.tree D.tree)
    (prod_mem (b3FinSubsetsIn_mem D.partials_mem) (powersetIn_mem hl))
  zfdef [D.reads_def, Kit.fst_def (V := V), Kit.snd_def (V := V)]
  all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ ha ↦ (closed ha).2

/-- Read the precomputed test. -/
theorem mem_diagram (hc : c ∈ ZFSet.prod D.T D.T) (ha : α ∈ aleph1In V)
    (hx : X ∈ D.blocks α) (hy : Y ∈ powersetIn V L) :
    ZFSet.pair c (ZFSet.pair X Y) ∈ D.diagram L ↔ D.Reads c X Y := by
  rw [diagram, mem_relation, left_pair, right_pair, and_iff_right hc,
    and_iff_right (ZFSet.pair_mem_prod.mpr ⟨D.block_sub ha hx, hy⟩)]

end Chart

end TopologyByExample.Forcing.LevelSelection
