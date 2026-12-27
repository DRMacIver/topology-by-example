/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Step
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Bound
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Name
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Size
public import TopologyByExample.Forcing.Cardinals.CofinalRepetitions
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Scheduling every subset cofinally often

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f A T Z d y a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- A schedule of names in which every possible code recurs cofinally. -/
structure Calendar (C : Plan V) (T d : ZFSet.{u}) : Prop where
  domain : T ∈ V
  small : HasInjectionIn V T (aleph1In V)
  slots : d ∈ V
  names : ∀ j ∈ C.κ, IsName (C.pool j) (apply d j)
  hits : ∀ a ∈ C.catalog T, ∀ i ∈ C.κ, ∃ j ∈ C.κ, i ⊆ j ∧ apply d j = C.slotName T j a

/-- Repeat all codes on an arbitrary domain with the required size bounds. -/
theorem calendar (C : Plan V) (hκ : C.κ = aleph2In V) (h : C.Room T) :
    ∃ d, C.Calendar T d := by
  obtain ⟨b, hb, hh⟩ := exists_cofinal_repetitions (C.catalog_mem h.mem) h.size
  have hd : Definable2 V (fun j y ↦ y = C.slotName T j (apply b j)) := by
    zfdef [C.slotName_def h.mem]
  obtain ⟨d, hd, -, -, he⟩ := mkFuncIn_mem C.sys.coords
    (fun _ hj ↦ C.slotName_mem h.mem (trans C.sys.coords hj)
      (apply_mem hb (trans C.sys.coords hj))) hd
  refine ⟨d, h.mem, h.small, hd, fun j hj ↦ ?_, fun a ha i hi ↦ ?_⟩
  · rw [he j hj]
    exact C.slotName_isName _ _ _
  obtain ⟨j, hj, hij, hbj⟩ := hh a ha i (hκ ▸ hi)
  have hj' : j ∈ C.κ := hκ.symm ▸ hj
  exact ⟨j, hj', hij, by rw [he j hj', hbj]⟩

/-- The function schedule uses only CH. -/
theorem speed_schedule (C : Plan V) (hκ : C.κ = aleph2In V) (hCH : CHIn V) :
    ∃ d, C.Calendar natPairs d :=
  C.calendar hκ (C.countable_room hκ hCH natPairs_mem isCountableIn_natPairs)

/-- With the next power fixed, also schedule every subset of the graph indices. -/
theorem graph_schedule (C : Plan V) (hκ : C.κ = aleph2In V) (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)) :
    ∃ d, C.Calendar (requests V) d :=
  C.calendar hκ (C.uncountable_room hκ hCH hp (union_mem natPairs_mem aleph1In_mem) requests_small)

section CTM

variable {M : CTM.{u}} {C : Plan M.carrier}

/-- A calendar with any fixed parameter is suitable for the iteration recursion. -/
theorem Calendar.schedule (K : C.Calendar T d) (hZ : Z ∈ M.carrier) :
    C.Schedule Z d := ⟨hZ, K.slots, K.names⟩

/-- Every actual subset of the domain is the value of a cofinally repeated name. -/
theorem Calendar.exhaust (K : C.Calendar T d) (I : C.Iter f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hc : HasCCC M.carrier I.poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) (hA : A ∈ (M.extend _ hG).carrier)
    (hs : A ⊆ T) (i : ZFSet.{u}) (hi : i ∈ C.κ) :
    ∃ j ∈ C.κ, i ⊆ j ∧ val (C.project j G) (apply d j) = A := by
  obtain ⟨a, ha, rfl⟩ := I.catalog_read hc hG K.domain hA hs
  obtain ⟨k, hk, hb⟩ := C.catalog_bound hκ K.domain K.small ha
  obtain ⟨l, hl, hil, hkl⟩ : ∃ l ∈ C.κ, i ⊆ l ∧ k ⊆ l := by
    rcases (C.ord.mem hi).mem_or_subset (C.ord.mem hk) with h | h
    · exact ⟨k, hk, (C.ord.mem hk).isTransitive _ h, fun _ h ↦ h⟩
    exact ⟨i, hi, fun _ h ↦ h, h⟩
  obtain ⟨j, hj, hlj, he⟩ := K.hits a ha l hl
  refine ⟨j, hj, fun _ h ↦ hlj (hil h), ?_⟩
  rw [he, C.slotName_val T j a (show ∅ ∈ G from hG.one_mem)]
  exact C.decoded_project (hb j hj fun _ h ↦ hlj (hkl h))

end CTM

end Plan

end TopologyByExample.Forcing.CaptureIteration
