/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Graph
public import TopologyByExample.Forcing.Cichon.Reflection.Points

/-!
# Boolean truth values from a ground relation

A visible ambient relation can be read even when its behavior away
from the hull is unknown. In a ccc algebra the join of the codes in
a visible output has a visible witness whenever it is true.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open BooleanForcing
open Filter hiding map_bot

open Classical in
/-- A chosen output from a relation, with an arbitrary default off the domain. -/
def output (A z : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ y, ZFSet.pair z y ∈ A then h.choose else ∅

theorem output_spec {A z : ZFSet.{u}} (h : ∃ y, ZFSet.pair z y ∈ A) :
    ZFSet.pair z (output A z) ∈ A := by
  rw [output, dite_eq_left h]
  exact h.choose_spec

theorem Hull.output_eq (s : Hull.{u}) {A z X Y : ZFSet.{u}}
    (hA : A ∈ s.carrier) (hz : z ∈ s.carrier) (hv : output A z ∈ s.carrier)
    (hf : ZFSet.IsFunc X Y (s.π A)) (hx : s.π z ∈ X) :
    s.π (output A z) = apply (s.π A) (s.π z) := by
  have hg := isFunction_of_isFunc hf
  have hp := pair_apply_mem hg ((dom_eq_of_isFunc hf).symm ▸ hx)
  have hy : apply (s.π A) (s.π z) ∈ s.model.carrier :=
    apply_mem (s.mem_model hA) (s.mem_model hz)
  obtain ⟨y, hy', he⟩ := hy
  rw [← he, s.pair_iff hz hy'] at hp
  exact (apply_eq_of_mem hg ((s.pair_iff hz hv).mpr (output_spec ⟨y, hp⟩))).symm

open Classical in
/-- Use the value of q just when it is among the codes in the output. -/
def term {B : Type u} [CompleteBooleanAlgebra B] (A z : ZFSet.{u}) (q : Positive B) : B :=
  if code q ∈ output A z then BooleanForcing.val q else ⊥

/-- Join the values of all conditions listed at this entry. -/
def cell (B : Type u) [CompleteBooleanAlgebra B] (A z : ZFSet.{u}) : B :=
  ⨆ q : Positive B, term A z q

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem eventually_cell (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ A ∈ t.s.carrier, ∀ z ∈ t.s.carrier,
      t.w (cell B A z) ↔ ∃ p ∈ t.s.π (output A z), p ∈ t.G := by
  have hj := eventually_join_visible hc pairCode code
    (fun a (q : Positive B) => term a.1 a.2 q)
  filter_upwards [hj, eventually_generic (B := B)] with t hjoin hg A hA z hz
  have h := hjoin (A, z) (t.s.pair_mem hA hz)
  refine h.trans ⟨?_, ?_⟩
  · rintro ⟨q, hq, hw⟩
    change t.w (term A z q) at hw
    by_cases hm : code q ∈ output A z
    · rw [term, ite_eq_left hm] at hw
      exact ⟨_, (t.s.mem_iff hq).mpr hm, (hg _ hq).mp hw⟩
    · rw [term, ite_eq_right hm, map_bot] at hw
      exact False.elim hw
  · rintro ⟨p, hp, hpg⟩
    obtain ⟨q, hq, rfl⟩ := Frame.lift (t := t) (t.generic.subset hpg)
    refine ⟨q, hq, ?_⟩
    change t.w (term A z q)
    rw [term, ite_eq_left ((t.s.mem_iff hq).mp hp)]
    exact t.extendsGeneric q hq hpg

end TopologyByExample.Forcing.Reflection
