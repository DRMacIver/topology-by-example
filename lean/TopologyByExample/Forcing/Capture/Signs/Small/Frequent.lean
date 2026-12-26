/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Big
import all TopologyByExample.Forcing.Capture.Signs.Small.Big

/-!
# Recurrence at a fixed order

For the sign estimates keep the order fixed while thinning the set of
letters. Any non-recurrent part can be deleted at a cost of one root step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter

variable {L : ZFSet.{u}} {R T U : ZFSet.{u} → Prop} {q d j : ℕ}

/-- Certificates recur on arbitrarily late blocks at this fixed order. -/
def Recurs (L : ZFSet.{u}) (q : ℕ) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ d, ∃ᶠ j in atTop, Has L R q d j

theorem Recurs.nonempty (h : Recurs L q R) : ∃ l, R l := by
  obtain ⟨_, hj⟩ := h
  obtain ⟨_, u, hu, he⟩ := hj.exists
  obtain ⟨i, hi⟩ := hu.good.nonempty
  exact ⟨_, he i hi⟩

theorem Recurs.mono (h : Recurs L q R) (hr : ∀ l, R l → T l) : Recurs L q T := by
  obtain ⟨d, hd⟩ := h
  refine ⟨d, hd.mono ?_⟩
  rintro j ⟨u, hu, he⟩
  exact ⟨u, hu, fun i hi ↦ hr _ (he i hi)⟩

theorem recurrent_split (h : ∃ᶠ j in atTop, Has L R q d j)
    (hr : ∀ l, R l → T l ∨ U l) :
    (∃ᶠ j in atTop, Has L T q (d + 1) j) ∨ ∃ᶠ j in atTop, Has L U q (d + 1) j := by
  apply frequently_or_distrib.mp
  refine (h.and_eventually (eventually_ge_atTop (d + 1))).mono ?_
  rintro j ⟨⟨u, hu, he⟩, hj⟩
  have hk : 2 ≤ w (d + 1) j := le_trans (by omega) (add_two_le_w hj)
  exact (dichotomy u.live (fun i ↦ T (letter L j (u.row i)))
    (fun i ↦ U (letter L j (u.row i))) (fun i hi ↦ hr _ (he i hi))).imp
    (hu.has_of_many hj hk) (hu.has_of_many hj hk)

theorem Recurs.split (h : Recurs L q R) (hr : ∀ l, R l → T l ∨ U l) :
    Recurs L q T ∨ Recurs L q U := by
  obtain ⟨_, hj⟩ := h
  exact (recurrent_split hj hr).imp (fun h ↦ ⟨_, h⟩) (fun h ↦ ⟨_, h⟩)

theorem Recurs.finite {β : Type*} {s : Finset β} {P : β → ZFSet.{u} → Prop}
    (h : Recurs L q fun l ↦ ∃ i ∈ s, P i l) :
    ∃ i ∈ s, Recurs L q (P i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨_, _, hi, -⟩ := h.nonempty
    exact (Finset.notMem_empty _ hi).elim
  | @insert i s hi ih =>
    have ht : Recurs L q (P i) ∨ Recurs L q (fun l ↦ ∃ j ∈ s, P j l) :=
      h.split fun l hl ↦ by simpa using hl
    rcases ht with ht | ht
    · exact ⟨i, Finset.mem_insert_self .., ht⟩
    obtain ⟨j, hj, hh⟩ := ih ht
    exact ⟨j, Finset.mem_insert_of_mem hj, hh⟩

theorem recurrent_delete (h : ∃ᶠ j in atTop, Has L R q d j)
    (ht : ¬ Recurs L q (fun l ↦ R l ∧ T l)) :
    ∃ᶠ j in atTop, Has L (fun l ↦ R l ∧ ¬ T l) q (d + 1) j := by
  refine (recurrent_split (T := fun l ↦ R l ∧ T l) h ?_).resolve_left
    (fun hh ↦ ht ⟨_, hh⟩)
  exact fun l hl ↦ (Classical.em (T l)).imp (And.intro hl) (And.intro hl)

end TopologyByExample.Forcing.CaptureSmall
