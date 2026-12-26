/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Substitute

/-!
# Projecting tuples along a change of prefix

At v the projection along w reads the entry at the node obtained
from w by changing its prefix to v.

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

/-- The tuple read on the indicated coordinates. -/
def view (W w z : ZFSet.{u}) :=
  relation W D.Y (fun v y ↦ y = apply z (replacePrefix v w))

/-- The diagram of a projection is in the model. -/
theorem view_mem (hw : W ∈ V) (hn : w ∈ V) (hz : z ∈ V) : D.view W w z ∈ V := by
  apply relation_mem hw D.names
  zfdef [Deck.def_apply (V := V), def_subst (V := V)]
  exact fun _ ha _ hb ↦ subst_mem ha hb

/-- The diagram is definable with two free arguments. -/
theorem def_view (hw : W ∈ V) : Definable3 V (fun x w z ↦ x = D.view W w z) := by
  have hy := D.names
  have h : DefinablePred V (fun ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
      ∃ v ∈ W, ∃ y ∈ D.Y, p = ZFSet.pair v y ∧ y = apply (ρ 2) (replacePrefix v (ρ 1))) := by
    zfdef [Deck.def_apply (V := V), def_subst (V := V)]
    exact fun _ ha _ hb ↦ subst_mem ha hb
  refine h.of_iff fun ρ hv ↦ ?_
  have he (p : ZFSet.{u}) : (∃ v ∈ W, ∃ y ∈ D.Y, p = ZFSet.pair v y ∧
      y = apply (ρ 2) (replacePrefix v (ρ 1))) ↔ p ∈ D.view W (ρ 1) (ρ 2) := by
    refine ⟨?_, fun h ↦ by unfold view relation at h; exact (ZFSet.mem_sep.mp h).2⟩
    rintro ⟨v, hv, y, hy, rfl, he⟩
    exact mem_relation.mpr ⟨hv, hy, he⟩
  constructor
  · intro hh
    exact ZFSet.ext fun w ↦ ⟨fun h ↦ (he w).mp ((hh _ (trans (hv 0) h)).mp h),
      fun h ↦ (hh _ (trans (D.view_mem hw (hv 1) (hv 2)) h)).mpr ((he w).mpr h)⟩
  · intro hh w _
    rw [he w, hh]

/-- Equality of functions with the same domain by their values. -/
theorem ext_func (hf : ZFSet.IsFunc W X f) (hg : ZFSet.IsFunc W Y g)
    (he : ∀ i ∈ W, apply f i = apply g i) : f = g := by
  apply ZFSet.ext
  intro p
  constructor
  · intro hp
    obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hp, he i hi]
    exact CohenSymmetry.graph hg hi
  intro hp
  obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hp)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hg) hp, ← he i hi]
  exact CohenSymmetry.graph hf hi

/-- A functional relation given by specifying the value at each argument. -/
theorem relation_func {u : ZFSet.{u} → ZFSet.{u}} (h : ∀ i ∈ W, u i ∈ Y) :
    ZFSet.IsFunc W Y (relation W Y (fun i y ↦ y = u i)) := by
  refine ⟨by unfold relation; exact ZFSet.sep_subset, fun i hi ↦
    ⟨u i, mem_relation.mpr ⟨hi, h i hi, rfl⟩, fun y hy ↦ (mem_relation.mp hy).2.2⟩⟩

/-- The spaces of tuples on tree levels. -/
abbrev rows (α : ZFSet.{u}) := D.tuples (level D.T α)

/-- Each space is a ground set. -/
theorem rows_mem (ha : α ∈ aleph1In V) : D.rows α ∈ V :=
  funsIn_mem (level_mem D.tree ha) D.names

/-- A tuple on a level is a function there. -/
theorem row_func (ha : α ∈ aleph1In V) (hz : z ∈ D.rows α) :
    ZFSet.IsFunc (level D.T α) D.Y z :=
  ((mem_funsIn (level_mem D.tree ha) D.names).mp hz).2

/-- The height of a nonempty level is countable in the model. -/
theorem ht_level (hw : w ∈ level D.T α) : α ∈ aleph1In V :=
  (ZFSet.mem_sep.mp hw).2 ▸ D.souslin.isOrdinal_dom (ZFSet.mem_sep.mp hw).1

/-- Change of coordinates yields a tuple at the earlier level. -/
theorem view_row (hm : Merging D.T) (ha : α ∈ aleph1In V) (hab : α ⊆ β)
    (hw : w ∈ level D.T β) (hz : z ∈ D.rows β) : D.view (level D.T α) w z ∈ D.rows α := by
  have hb := D.ht_level hw
  have hv := level_mem D.tree ha
  refine (mem_funsIn hv D.names).mpr ⟨D.view_mem hv (trans (level_mem D.tree hb) hw)
    (trans (D.rows_mem hb) hz), relation_func fun i hi ↦ ?_⟩
  exact apply_mem_codomain (D.row_func hb hz) (D.change_level hm hi hw hab)

/-- Computation at one coordinate. -/
theorem view_spec (hm : Merging D.T) (hab : α ⊆ β) (hw : w ∈ level D.T β)
    (hz : z ∈ D.rows β) (hv : v ∈ level D.T α) :
    apply (D.view (level D.T α) w z) v = apply z (replacePrefix v w) :=
  (mem_relation.mp (CohenSymmetry.graph
    (D.row_func (D.ht_level hv) (D.view_row hm (D.ht_level hv) hab hw hz)) hv)).2.2

end Chart

end TopologyByExample.Forcing.LevelSelection
