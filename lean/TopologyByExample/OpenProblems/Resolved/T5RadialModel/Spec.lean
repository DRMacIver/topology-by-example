/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Pic
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Evaluate
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Lookup

/-!
# A countable support specification from a table of choices

All requests outside the table use Mathias forcing, including requests
from unrelated posets. The top condition has no definability requirement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open ProperIteration

variable {M : CTM.{u}} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  {D : Presentation Φ} {E : Presentation Ψ} {α P L y : ZFSet.{u}}


/-- Both presentations give legitimate iterands. -/
theorem Meaning.forced {A : ForcingPoset M.carrier} {B σ τ : ZFSet.{u}}
    (ho : A.one = ∅) (h : Meaning M D E α A.P A.le (record B σ τ)) :
    ∃ Q : ForcedPosetData M A, Q.B = B ∧ Q.qP = σ ∧ Q.qLe = τ ∧ Q.qOne = ∅ := by
  by_cases he : α ∈ evens (aleph2In M.carrier)
  · exact (h.1 he).forced ho
  exact (h.2 he).forced ho

open Classical in
/-- The selected specification, used at both kinds of simultaneous stage. -/
def Plan.iter (d : Plan M D E) : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := d.lookup .pool (mathiasIterSpec M).stageB
  stageQP := d.lookup .carrier (mathiasIterSpec M).stageQP
  stageQle := d.lookup .order (mathiasIterSpec M).stageQle
  stageQone := fun α P L ↦ if request α P L ∈ dom d.graph then ∅
    else (mathiasIterSpec M).stageQone α P L
  stageB_mem := d.lookup_mem _ (mathiasIterSpec M).stageB_mem
  stageQP_mem := d.lookup_mem _ (mathiasIterSpec M).stageQP_mem
  stageQle_mem := d.lookup_mem _ (mathiasIterSpec M).stageQle_mem
  stageQone_mem := fun _ _ _ ha hp hl ↦ by
    split
    · exact empty_mem _
    exact (mathiasIterSpec M).stageQone_mem _ _ _ ha hp hl
  stageB_def := d.def_lookup _ (mathiasIterSpec M).stageB_def
  stageQP_def := d.def_lookup _ (mathiasIterSpec M).stageQP_def
  stageQle_def := d.def_lookup _ (mathiasIterSpec M).stageQle_def
  stage_forced := by
    intro β hb A ho
    split
    next h =>
      obtain ⟨_, hy⟩ := mem_dom.mp h
      obtain ⟨_, _, _, _, _, _, rfl, hv⟩ := d.read hy
      rw [Plan.hit hy, Plan.hit hy, Plan.hit hy]
      exact hv.forced ho
    next h =>
      rw [Plan.miss h, Plan.miss h, Plan.miss h]
      exact (mathiasIterSpec M).stage_forced β hb A ho

/-- Both components of a pair in a transitive bound are still bounded there. -/
theorem pair_parts {x y t : ZFSet.{u}} (ht : t.IsTransitive) (h : ZFSet.pair x y ∈ t) :
    x ∈ t ∧ y ∈ t := by
  have hm : ({x, y} : ZFSet.{u}) ∈ t := ht _ h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨ht _ hm (ZFSet.mem_pair.mpr (.inl rfl)), ht _ hm (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The names in a response have rank below that of the transitive closure of the table. -/
theorem Plan.carrier_rank (d : Plan M D E) {B σ τ T : ZFSet.{u}}
    (h : ZFSet.pair (request α P L) (ZFSet.pair (record B σ τ) T) ∈ d.graph) :
    σ.rank < (tc d.graph).rank := by
  have ht := isTransitive_tc d.graph
  have hh := (pair_parts ht (subset_tc _ h)).2
  exact ZFSet.rank_lt_of_mem (pair_parts ht (pair_parts ht (pair_parts ht hh).1).2).1

/-- The label bound may depend on the selected order. -/
def Guard (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  IsPicOn Q.P.rank.toZFSet Q

/-- A fixed ground set bounds the labels in every interpretation of this table. -/
theorem Plan.supplies_pic (d : Plan M D E)
    (hi : ∀ N Q, Φ N Q → Guard N Q) (hx : ∀ N Q, Ψ N Q → Guard N Q) :
    Supplies d.iter fun _ Q ↦ IsPicOn (tc d.graph).rank.toZFSet Q := by
  intro β hb A ho Q hp hl he K hk
  unfold iter at hp hl he
  dsimp only at hp hl he
  by_cases h : request β A.P A.le ∈ dom d.graph
  · obtain ⟨_, hy⟩ := mem_dom.mp h
    obtain ⟨B, _, σ, _, τ, _, rfl, hv⟩ := d.read hy
    rw [Plan.hit hy] at hp hl
    rw [ite_eq_left h] at he
    have hg : Guard (M.extend A hk) (Q.eval hk) := by
      by_cases ht : β ∈ evens (aleph2In M.carrier)
      · exact hi _ _ ((hv.1 ht).property ho Q hp hl he hk)
      exact hx _ _ ((hv.2 ht).property ho Q hp hl he hk)
    apply IsPicOn.mono hg
    rw [Ordinal.toZFSet_subset_toZFSet_iff, Q.eval_P, hp]
    exact (rank_val_le K σ).trans (d.carrier_rank hy).le
  rw [Plan.miss h] at hp hl
  rw [ite_eq_right h] at he
  rw [supplies_mathias _ hb A ho Q hp hl he K hk]
  exact isPicIn_mathias.on _

end TopologyByExample.Forcing.StageChoice
