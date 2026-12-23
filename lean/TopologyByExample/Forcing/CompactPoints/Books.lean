/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Stages
public import TopologyByExample.Forcing.UnseparatedSteps.Fillers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.PartitionQSet.Codes

/-!
# Bookkeeping beside five reserved kinds of stages

In the iterations for sequentially compact families of points the stages of five kinds are reserved.

* `IsPointBook M b`: the function `b` takes every small value at arbitrarily late stages which are
  not reserved, and it has the value `∅` at the reserved stages.
* `exists_isPointBook`: there is such a function over a model of GCH.
* `mix_comm`: two disjoint sets of stages can be filled in either order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration FarRelationRows
open BoundedQSet (tasks mem_tasks)
open FarQSetRows (IsClearBook IsFreeBook)

variable {M : CTM.{u}}

/-! ### Two sets of stages -/

open Classical in
/-- **Two disjoint sets of stages** can be filled in either order. -/
theorem mix_comm {κ s t : ZFSet.{u}} (A B C : CSIterSpec M κ) (hs : s ∈ M.carrier)
    (ht : t ∈ M.carrier) (h : ∀ β ∈ s, β ∉ t) :
    mix A (mix B C ht) hs = mix B (mix A C hs) ht := by
  have key {X : Type (u + 1)} (a b c : ZFSet.{u} → X) (β : ZFSet.{u}) :
      (if β ∈ s then a else fun β ↦ (if β ∈ t then b else c) β) β =
        (if β ∈ t then b else fun β ↦ (if β ∈ s then a else c) β) β := by
    by_cases h1 : β ∈ s
    · simp only [ite_eq_left h1, ite_eq_right (h β h1)]
    · by_cases h2 : β ∈ t
      · simp only [ite_eq_left h2, ite_eq_right h1]
      · simp only [ite_eq_right h2, ite_eq_right h1]
  unfold mix
  congr 1 <;> exact funext fun β ↦ key _ _ _ β

/-! ### The bookkeeping -/

/-- The bookkeeping function takes all small values at arbitrarily late stages of none of the five
kinds, and it has the value `∅` at the stages of these kinds. -/
structure IsPointBook (M : CTM.{u}) (b : ZFSet.{u}) : Prop where
  /-- It is a function with small values. -/
  func : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b
  /-- All small values occur late. -/
  late : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsFree M β ∧ ZFSet.pair β x ∈ b
  /-- There is nothing to do at the reserved stages. -/
  clear : ∀ β ∈ aleph2In M.carrier, ¬ IsFree M β → ZFSet.pair β ∅ ∈ b

/-- The set `x` is the largest element of `y`. -/
private def Last (y x : ZFSet.{u}) : Prop := x ∈ y ∧ ∀ w ∈ y, w = x ∨ w ∈ x

private theorem Last.unique {y x x' : ZFSet.{u}} (h : Last y x) (h' : Last y x') : x = x' := by
  rcases h.2 x' h'.1 with h1 | h1
  · exact h1.symm
  · rcases h'.2 x h.1 with h2 | h2
    exacts [h2, (ZFSet.mem_asymm h1 h2).elim]

private theorem last_succ (x : ZFSet.{u}) : Last (insert x x) x :=
  ⟨ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩

/-- The stage `β` comes five steps after `γ`. -/
private def Fifth (β γ : ZFSet.{u}) : Prop := ∃ v ∈ β, Last β v ∧ ∃ w ∈ v, Last v w ∧
  ∃ x ∈ w, Last w x ∧ ∃ y ∈ x, Last x y ∧ Last y γ

private theorem Fifth.unique {β γ γ' : ZFSet.{u}} (h : Fifth β γ) (h' : Fifth β γ') : γ = γ' := by
  obtain ⟨v, -, h1, w, -, h2, x, -, h3, y, -, h4, h5⟩ := h
  obtain ⟨v', -, h1', w', -, h2', x', -, h3', y', -, h4', h5'⟩ := h'
  obtain rfl := h1.unique h1'
  obtain rfl := h2.unique h2'
  obtain rfl := h3.unique h3'
  obtain rfl := h4.unique h4'
  exact h5.unique h5'

private theorem fifth_succ (x : ZFSet.{u}) {y z : ZFSet.{u}}
    (hy : y = insert (insert x x) (insert x x)) (hz : z = insert (insert y y) (insert y y)) :
    Fifth (insert z z) x := by
  subst hz hy
  exact ⟨_, ZFSet.mem_insert _ _, last_succ _, _, ZFSet.mem_insert _ _, last_succ _, _,
    ZFSet.mem_insert _ _, last_succ _, _, ZFSet.mem_insert _ _, last_succ _, last_succ _⟩

/-- **There is a bookkeeping function of this kind** over a model of GCH. -/
theorem exists_isPointBook (hGCH : GCHIn M.carrier) : ∃ b ∈ M.carrier, IsPointBook M b := by
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have e1 := limits_mem (M := M)
  have e2 := nexts_mem (M := M)
  have e3 := thirds_mem (M := M)
  have e4 := fourths_mem (M := M)
  have e5 := fifths_mem (M := M)
  let F (β γ : ZFSet.{u}) : Prop := IsFree M β ∧ Fifth β γ
  let R (β z : ZFSet.{u}) : Prop := (∃ γ ∈ aleph2In M.carrier, F β γ ∧ ZFSet.pair γ z ∈ b) ∨
    ((∀ γ ∈ aleph2In M.carrier, ¬ F β γ) ∧ z = ∅)
  let b' := ZFSet.pairSep R (aleph2In M.carrier) (PartitionForcing.Small M.carrier)
  have hF : Definable2 M.carrier F := by unfold F IsFree Fifth Last; zfdef
  have hb' : b' ∈ M.carrier :=
    pairSep_mem (by unfold R; zfdef [hF]) h2 PartitionForcing.small_mem
  have hm {β z : ZFSet.{u}} : ZFSet.pair β z ∈ b' ↔ β ∈ aleph2In M.carrier ∧
      z ∈ PartitionForcing.Small M.carrier ∧ R β z := Filling.pair_mem_pairSep
  refine ⟨b', hb', ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩, fun x hx α hα ↦ ?_, fun β hβ h ↦
    hm.mpr ⟨hβ, PartitionForcing.small_empty, .inr ⟨fun _ _ h' ↦ h h'.1, rfl⟩⟩⟩
  · obtain ⟨β, hβ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩
  · by_cases h : ∃ γ ∈ aleph2In M.carrier, F β γ
    · obtain ⟨γ, hγ, h⟩ := h
      obtain ⟨z, hz, hu⟩ := hbf.2 γ hγ
      refine ⟨z, hm.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hbf.1 hz)).2, .inl ⟨γ, hγ, h, hz⟩⟩,
        fun z' hz' ↦ ?_⟩
      rcases (hm.mp hz').2.2 with ⟨γ', -, h', hz'⟩ | ⟨h', -⟩
      · exact hu z' (h.2.unique h'.2 ▸ hz')
      · exact (h' γ hγ h).elim
    · push Not at h
      refine ⟨∅, hm.mpr ⟨hβ, PartitionForcing.small_empty, .inr ⟨h, rfl⟩⟩, fun z' hz' ↦ ?_⟩
      rcases (hm.mp hz').2.2 with ⟨γ', hγ', h', -⟩ | ⟨-, h'⟩
      exacts [(h γ' hγ' h').elim, h']
  · obtain ⟨γ, hγ, hαγ, hγx⟩ := hbs x hx α hα
    have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have h1 := succ_mem hγ
    have h2 := succ_mem h1
    have h3 := succ_mem h2
    have h4 := succ_mem h3
    have h5 := succ_mem h4
    exact ⟨_, h5, hαγ.trans ((hsub _).trans ((hsub _).trans ((hsub _).trans ((hsub _).trans
      (hsub _))))), isFree_of_five h2 rfl h3 h4 rfl h5,
        hm.mpr ⟨h5, hx, .inl ⟨γ, hγ, ⟨isFree_of_five h2 rfl h3 h4 rfl h5, fifth_succ γ rfl rfl⟩,
          hγx⟩⟩⟩

namespace IsPointBook

variable {b : ZFSet.{u}} (hB : IsPointBook M b)

include hB

/-- The function is a bookkeeping function for the iterations with three reserved kinds. -/
theorem isClearBook : IsClearBook M b where
  free := ⟨hB.func, fun x hx α hα ↦
    let ⟨β, hβ, hαβ, hf, h⟩ := hB.late x hx α hα
    ⟨β, hβ, hαβ, hf.1, h⟩⟩
  clear β hβ h := hB.clear β hβ fun hf ↦ h.elim hf.1.1 hf.1.2.1

/-- There are no tasks at the reserved stages. -/
theorem isFree_of_mem_tasks {β : ZFSet.{u}} (h : β ∈ tasks M b) : IsFree M β := by
  by_contra hf
  have hβ := (ZFSet.mem_sep.mp h).1
  exact ((mem_tasks (isFunction_of_isFunc hB.func) hβ (hB.clear β hβ hf)).mp h).1 rfl

/-- There are no sets to be coded at the reserved stages. -/
theorem isFree_of_mem_codes {β : ZFSet.{u}} (h : β ∈ PartitionQSet.codes M b) : IsFree M β := by
  by_contra hf
  have hβ := (ZFSet.mem_sep.mp h).1
  exact ZFSet.notMem_empty _ ((PartitionQSet.mem_codes (isFunction_of_isFunc hB.func) hβ
    (hB.clear β hβ hf)).mp h).1

end IsPointBook

/-- The iterands for free sequences and other iterands at a set of free stages can be inserted in
either order. -/
theorem mix_withPoints (F : FarRelationRows.Book M) {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (h : ∀ β ∈ s, IsFree M β) (C A : CSIterSpec M (aleph2In M.carrier)) :
    mix C (withPoints F A) hs = withPoints F (mix C A hs) := by
  unfold withPoints
  rw [mix_comm _ _ _ _ _ fun β hβ ↦ (h β hβ).2.1, mix_comm _ _ _ _ _ fun β hβ ↦ (h β hβ).2.2]

/-- At the free stages nothing is changed. -/
theorem withPoints_of_isFree (F : FarRelationRows.Book M) (A : CSIterSpec M (aleph2In M.carrier))
    {β : ZFSet.{u}} (h : IsFree M β) : FarQSetRows.SameStage (withPoints F A) A β := by
  simp only [FarQSetRows.SameStage, withPoints, mix, ite_eq_right h.2.1, ite_eq_right h.2.2,
    and_self]

end TopologyByExample.Forcing.CompactPoints
