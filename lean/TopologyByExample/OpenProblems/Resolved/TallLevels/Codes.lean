/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Amalgamation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small sets of codes under GCH

A code at x records the order on its labels together with at
most D assignments of labels to points below x. For any fixed
x below the length there are at most W such codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable (c : Params M) {x r A B : ZFSet.{u}}

/-- A possible code for a labelled order. -/
def Code (x r : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, ∃ B ∈ M, r = pair A B ∧ A ⊆ prod c.D c.D ∧
    B ⊆ prod x c.D ∧ HasInjectionIn M B c.D

theorem code_def : Definable2 M c.Code := by
  have hd := c.mem
  have hi := definable_hasInjectionIn (V := M)
  unfold Code
  zfdef [hi]

/-- The small partial assignments on x. -/
def assignments (x : ZFSet.{u}) :=
  ZFSet.sep (fun B ↦ HasInjectionIn M B c.D) (powersetIn M (prod x c.D))

/-- The set of codes at x. -/
def codes (x : ZFSet.{u}) := prod (powersetIn M (prod c.D c.D)) (c.assignments x)

theorem assignments_mem (hx : x ∈ M) : c.assignments x ∈ M := by
  have hd := c.mem
  have hi := definable_hasInjectionIn (V := M)
  exact sep_mem_of_definable (by zfdef [hi]) (powersetIn_mem (prod_mem hx hd))

theorem codes_mem (hx : x ∈ M) : c.codes x ∈ M :=
  prod_mem (powersetIn_mem (prod_mem c.mem c.mem)) (c.assignments_mem hx)

theorem mem_codes (hx : x ∈ M) : r ∈ c.codes x ↔ c.Code x r := by
  constructor
  · intro h
    obtain ⟨A, ha, B, hb, rfl⟩ := mem_prod.mp h
    obtain ⟨hA, hs⟩ := (mem_powersetIn (prod_mem c.mem c.mem)).mp ha
    obtain ⟨hb, hi⟩ := mem_sep.mp hb
    obtain ⟨hB, ht⟩ := (mem_powersetIn (prod_mem hx c.mem)).mp hb
    exact ⟨A, hA, B, hB, rfl, hs, ht, hi⟩
  rintro ⟨A, ha, B, hb, rfl, hs, ht, hi⟩
  exact pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem c.mem c.mem)).mpr ⟨ha, hs⟩,
    mem_sep.mpr ⟨(mem_powersetIn (prod_mem hx c.mem)).mpr ⟨hb, ht⟩, hi⟩⟩

theorem codes_size (hg : GCHIn M) (hx : x ∈ c.K) : HasInjectionIn M (c.codes x) c.W := by
  have hxM := c.kmem hx
  have hm := prod_mem c.mem c.mem
  have ha := powersetIn_mem hm
  have hb := c.assignments_mem hxM
  refine hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 ha hb ?_ ?_
  · exact hasInjectionIn_trans ha (powersetIn_mem c.mem) c.wm
      (hasInjectionIn_powersetIn_of_hasInjectionIn hm c.mem
        (hasInjectionIn_card_prod_self c.mem c.card c.inf)) (hg _ c.mem c.card c.inf)
  have hs : HasInjectionIn M (prod x c.D) c.W :=
    hasInjectionIn_prod_of_bounds c.wm c.wr.1 c.wr.2.1 hxM c.mem
      (hasInjectionIn_of_mem_cardSuccIn c.wm hx)
      (hasInjectionIn_of_subset c.mem (c.wr.1.1.subset_of_mem c.dw))
  exact hasInjectionIn_subsets_of_gch_regular hg c.wm c.wr c.ow c.dw hb (prod_mem hxM c.mem)
    hs (fun _ h ↦ ((mem_powersetIn (prod_mem hxM c.mem)).mp (mem_sep.mp h).1).2)
    fun _ h ↦ (mem_sep.mp h).2

/-- The code r occurs before y in the sequence F, on a support contained in y. -/
def Hit (F r y : ZFSet.{u}) : Prop :=
  ∃ i ∈ y, dom (apply F i) ⊆ y ∧ ∃ A ∈ M, ∃ B ∈ M, ∃ f ∈ M,
    r = pair A B ∧ B ⊆ f ∧ Table c.D (apply F i) f A

theorem hit_def {F} (hf : F ∈ M) : Definable2 M (c.Hit F) := by
  have hd := c.mem
  unfold Hit Table IsInjection Rel
  zfdef

theorem hit_mono {F y : ZFSet.{u}} (h : c.Hit F r x) (hs : x ⊆ y) : c.Hit F r y := by
  obtain ⟨i, hi, hd, h⟩ := h
  exact ⟨i, hs hi, hd.trans hs, h⟩

end Params

end TopologyByExample.Forcing.TallOrder
