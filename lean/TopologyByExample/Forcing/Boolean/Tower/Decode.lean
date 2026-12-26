/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tower.Stage
public import TopologyByExample.Forcing.Cichon.System.Over

/-!
# Presenting the original order

At the chosen generic, send every inactive name to the weakest
condition. The map is onto and reflects the entire order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace OrderNames

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : OrderNames P)
  {G : Set ZFSet.{u}} (hg : IsGeneric P G)

variable (Q : ForcingPoset (M.extend P hg).carrier) {x y q : ZFSet.{u}}

/-- An interpretation requirement at just one generic. -/
structure Presents : Prop where
  /-- The carrier is as required. -/
  carrier : val G A.X = Q.P
  /-- The order is as required. -/
  order : val G A.R = Q.le
  /-- The weakest element is as required. -/
  one : val G A.o = Q.one

theorem exists_presentation : ∃ A : OrderNames P, A.Presents hg Q := by
  obtain ⟨X, hX, hn, he⟩ := Q.P_mem
  obtain ⟨R, hR, hm, hr⟩ := Q.le_mem
  obtain ⟨o, ho, ht, ha⟩ := Q.one_mem
  exact ⟨⟨X, R, o, hX, hR, ho, hn, hm, ht⟩, he, hr, ha⟩

open Classical in
/-- Read active labels, sending all others to the weakest condition. -/
def decode (x : ZFSet.{u}) : ZFSet.{u} :=
  if x ∈ A.labels.X ∧ val G x ∈ Q.P then val G x else Q.one

theorem decode_mem (x : ZFSet.{u}) : A.decode hg Q x ∈ Q.P := by
  rw [decode]
  split
  next h => exact h.2
  · exact Q.one_mem_P

namespace Presents

variable {A hg Q} (h : A.Presents hg Q)

include h

theorem decode_one : A.decode hg Q A.labels.one = Q.one := by
  change A.decode hg Q A.o = _
  rw [decode, h.one]
  exact ite_self _

theorem onto (hq : q ∈ Q.P) : ∃ x ∈ A.labels.X, A.decode hg Q x = q := by
  obtain ⟨x, p, hxp, _, rfl⟩ := mem_val.mp (h.carrier.symm ▸ hq : q ∈ val G A.X)
  have hx : x ∈ A.labels.X := ZFSet.mem_insert_of_mem _ (mem_dom.mpr ⟨p, hxp⟩)
  exact ⟨x, hx, ite_eq_left ⟨hx, hq⟩⟩

theorem read_iff (hx : x ∈ A.labels.X) (hq : q ∈ Q.P) :
    A.read G x q ↔ Q.Le q (A.decode hg Q x) := by
  rw [read, column, h.carrier, h.order, h.one, decode]
  split
  next hv =>
    refine ⟨?_, Or.inr ∘ Or.inr⟩
    rintro (he | hn | hl)
    · rw [he]
      exact Q.le_one _ hq
    · exact (hn hv.2).elim
    · exact hl
  next hv => exact iff_of_true (.inr (.inl (fun h' => hv ⟨hx, h'⟩))) (Q.le_one _ hq)

theorem le_iff (hx : x ∈ A.labels.X) (hy : y ∈ A.labels.X) :
    (A.stage.eval hg).Le x y ↔ Q.Le (A.decode hg Q x) (A.decode hg Q y) := by
  rw [A.eval_iff hg hx hy, h.carrier]
  constructor
  · intro k
    have hm := A.decode_mem hg Q x
    exact (h.read_iff hy hm).mp (k _ hm ((h.read_iff hx hm).mpr (.refl hm)))
  · intro k q hq t
    exact (h.read_iff hy hq).mpr (((h.read_iff hx hq).mp t).trans k)

end Presents

end OrderNames

end TopologyByExample.Forcing
