/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tasks
public import TopologyByExample.Forcing.OneSidedCoding.QSet
public import TopologyByExample.Forcing.OneSidedCoding.Tasks

/-!
# The last model of an iteration with one-sided codes

Consider a countable support iteration of length `ω₂` with small conditions and a bookkeeping
function. Suppose that each small set which describes a task is given by the function at arbitrarily
late stages at which the iterand adds a generic filter for the forcing of this task. The iterand
itself may be this forcing or a copy of it. Then point-countable families of closed sets omit points
in the last model. If new functions are also dominated by functions of the ground model, then there
is an uncountable `Q`-set in the last model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PartitionForcing.Different
open BoundedQSet (AddsCodes Codes Ground target_mem)

/-- The generic object of the one-sided coding gives a set which codes `Y`, if the index set is the
first uncountable ordinal. -/
theorem exists_codes_of_eq (M : CTM.{u}) {B A e Y : ZFSet.{u}} {d : BoundedQSet.GapDemand}
    (S : BoundedQSet.Setting M.carrier B A e Y d) {I : ZFSet.{u}} (hI : I = aleph1In M.carrier)
    {hIM : I ∈ M.carrier} {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (codePoset M.carrier hIM hB hA he hY) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Codes I A Y P := by
  subst hI
  exact Setting.exists_codes M ⟨{ S with tower := S.tower.unbounded }⟩ hH

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

section Stage

variable {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) {β : ZFSet.{u}}
  (hβ : β ∈ M.carrier)

/-- The forcing at a stage at which the bookkeeping gives a set to be coded. -/
theorem stagePoset_code (h : ∅ ∈ entry b β) : (taskData D).stagePoset P hK hb hβ =
    codePoset (M.extend P hK).carrier (subset_genericExtension P hK.one_mem aleph1In_mem)
      (subset_genericExtension P hK.one_mem D.memB) (subset_genericExtension P hK.one_mem D.memA)
      (subset_genericExtension P hK.one_mem D.meme)
      (target_mem (subset_genericExtension P hK.one_mem aleph1In_mem)
        (subset_genericExtension P hK.one_mem (entry_mem hb hβ))
        (genericSet_mem_genericExtension P hK.toIsFilter)) :=
  taskPoset_code (W := (M.extend P hK).carrier)
    (hc := subset_genericExtension P hK.one_mem (entry_mem hb hβ))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) h

end Stage

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Each nonempty small set without the tag is given by the bookkeeping function at arbitrarily late
stages, at which the iterand adds a generic filter for the forcing of the task described by the
set. -/
abbrev TasksOccur (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  BoundedQSet.TasksOccur (taskData D) hb S (· ≠ ∅)

/-- Each small set which contains the empty set and not the tag is given by the bookkeeping function
at arbitrarily late stages, at which the iterand adds a generic filter for the forcing of the task
described by the set. The tasks for partitions are not mentioned. -/
abbrev CodesOccur (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  BoundedQSet.TasksOccur (taskData D) hb S (∅ ∈ ·)

/-- If all tasks occur, then those for one-sided codes do. -/
theorem TasksOccur.codesOccur (h : TasksOccur D hb S) : CodesOccur D hb S :=
  fun x hx h0 ↦ h x hx fun he ↦ ZFSet.notMem_empty ∅ (he ▸ h0)

/-- **Partitions.** If all tasks occur, then point-countable families of closed sets omit points in
the last model. -/
theorem avoiding_of_tasksOccur (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier :=
  BoundedQSet.avoiding_of_tasksOccur hb (fun _ _ _ _ _ hc hg h ↦
    taskPoset_thin (hc := hc) (hg := hg) h) hprop hcc hPs hbf hst hG

/-- The one-sided coding forcings add codes. -/
theorem addsCodes_taskData (d : BoundedQSet.GapDemand := .rapid) : AddsCodes (taskData D) D d := by
  intro N hN c g hc hg h0 h1 hS H
  rw [show (taskData D).poset N.carrier hN hc hg = _ from taskPoset_code (hc := hc) (hg := hg) h0]
  exact fun hH ↦ exists_codes_of_eq N (hS _ (target_mem (hN aleph1In_mem) hc hg)) h1.symm hH

/-- **An uncountable `Q`-set.** If all tasks for one-sided codes occur and new functions are
dominated by old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_codesOccur (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : CodesOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  BoundedQSet.existsQSetIn_of_tasksOccur D hb (addsCodes_taskData D) hD hdom hprop hcc hPs hbf hst
    hG

/-- **An uncountable `Q`-set.** If all tasks occur and new functions are dominated by old ones, then
there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_tasksOccur (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  existsQSetIn_of_codesOccur D hb hD hdom hprop hcc hPs hbf hst.codesOccur hG

end TopologyByExample.Forcing.OneSidedCoding
