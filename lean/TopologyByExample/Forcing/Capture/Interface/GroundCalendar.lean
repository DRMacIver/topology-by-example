/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Size
public import TopologyByExample.Forcing.Capture.Iteration.Wide.TaskBounds
public import TopologyByExample.Forcing.Cardinals.CofinalRepetitions
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
import TopologyByExample.Forcing.Capture.Iteration.Schedule.Size
import TopologyByExample.Forcing.Definability.Choice

/-!
# Scheduling the two-step readings in the original ground

Both orders have a common ground bound on the size of their condition
sets. Under the two power assumptions, schedule each small relation
cofinally. Thus every relation is scheduled arbitrarily late beyond a
cut containing both its supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T d i R : ZFSet.{u}} {wide : Bool}

/-- The size bound on the possible conditions of the second forcing. -/
theorem candidates_size (hCH : CHIn V) (wide : Bool) :
    HasInjectionIn V (candidates V wide) (aleph2In V) := by
  have hκ := aleph2In_mem (M := V)
  have he := entries_mem (V := V) wide
  have hm := prod_mem hκ he
  have hb := hasInjectionIn_trans he aleph1In_mem hκ (size_entries wide)
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  refine hasInjectionIn_trans (candidates_mem wide) (ctbl_mem hm) hκ
    (hasInjectionIn_of_subset (candidates_mem wide) ?_)
    (size_countable_subsets 1 hCH hm (size_product 2 hκ he (hasInjectionIn_refl hκ) hb))
  intro p hp
  obtain ⟨hp, hs, hf, hc⟩ := (mem_cntPartialFunsIn hκ he).mp hp
  exact (mem_ctbl hm).mpr ⟨hp, hs,
    CaptureStart.graph_countable (dom_mem hp) hc hp hf.isFunc_dom_ran⟩

/-- The task set can be enumerated within the length of the iteration. -/
theorem tasks_size (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (ht : T ∈ V) (hs : SmallIn V T) (wide : Bool) :
    HasInjectionIn V (tasks V T wide) (aleph2In V) := by
  have hκ := aleph2In_mem (M := V)
  have hq := (prep hκ wide).P_mem
  have hx := candidates_mem (V := V) wide
  have ht' := hasInjectionIn_trans ht aleph1In_mem hκ hs
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  exact hasInjectionIn_smallSubsetsIn hκ (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2)
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp) (prod_mem hq (prod_mem hx ht))
    (size_product 2 hq (prod_mem hx ht) (size_prep 1 hCH hκ (hasInjectionIn_refl hκ) wide)
      (size_product 2 hx ht (candidates_size hCH wide) ht'))

/-- A ground table repeating each code cofinally. -/
structure GroundCalendar (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u})
    (wide : Bool) (d : ZFSet.{u}) : Prop where
  labels : T ∈ V
  small : SmallIn V T
  mem : d ∈ V
  hits : ∀ R ∈ tasks V T wide, ∀ i ∈ aleph2In V,
    ∃ j ∈ aleph2In V, i ⊆ j ∧ apply d j = R

/-- Choose a timetable before either generic filter is chosen. -/
theorem ground_calendar (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (ht : T ∈ V) (hs : SmallIn V T) (wide : Bool) :
    ∃ d, GroundCalendar V T wide d := by
  obtain ⟨d, hd, hh⟩ :=
    exists_cofinal_repetitions (tasks_mem ht wide) (tasks_size hCH hp ht hs wide)
  exact ⟨d, ht, hs, hd, hh⟩

/-- Find a later occurrence encompassing both supports of a given task. -/
theorem GroundCalendar.after (h : GroundCalendar V T wide d)
    (hr : R ∈ tasks V T wide) (hi : i ∈ aleph2In V) :
    ∃ j, ∃ hj : j ∈ aleph2In V, i ⊆ j ∧ apply d j = R ∧
      dom R ⊆ (prep (trans aleph2In_mem hj) wide).P ∧ ∀ p ∈ dom (ran R), dom p ⊆ j := by
  obtain ⟨k, hk, hb⟩ := task_bound h.labels hr
  rcases (isOrdinal_aleph2In.mem hi).mem_or_subset (isOrdinal_aleph2In.mem hk) with e | e
  · obtain ⟨j, hj, hs, hd⟩ := h.hits _ hr _ hk
    exact ⟨j, hj, fun _ h ↦ hs ((isOrdinal_aleph2In.mem hk).isTransitive _ e h), hd, hb j hj hs⟩
  obtain ⟨j, hj, hs, hd⟩ := h.hits _ hr _ hi
  exact ⟨j, hj, hs, hd, hb j hj (fun _ h ↦ hs (e h))⟩

end TopologyByExample.Forcing.CaptureWide
