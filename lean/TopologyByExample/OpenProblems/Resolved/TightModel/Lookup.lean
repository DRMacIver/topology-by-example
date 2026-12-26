/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Portfolio

/-!
# Reading the selected response from a table of simultaneous choices

For a prefix in the domain of the table read the three fields from
the entry of the selected name. Outside the domain use the fields
of a fixed iteration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

namespace Portfolio

variable {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ) (t : Target M Ω)
  {i : StageChoice.Field} {g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- The function and the additional bound stored at this request. -/
theorem unpack (h : ZFSet.pair (request α C L) (ZFSet.pair F U) ∈ d₀.graph) :
    α ∈ M.carrier ∧ C ∈ M.carrier ∧ L ∈ M.carrier ∧ ∅ ∈ C ∧
    F ∈ M.carrier ∧ U ∈ M.carrier ∧ U = (mathiasIterSpec M).stageB α C L ∧
    IsFunction F ∧ ∀ ξ ∈ niceNamePool M.carrier C (check ∅ Ω),
      ∃ z ∈ M.carrier, ZFSet.pair ξ z ∈ F ∧ Response φ M.carrier C L ξ z := by
  obtain ⟨_, ha, _, hc, _, hl, he, h₀, _, hf, _, hu, he', hh⟩ := (d₀.spec _ _ h).1
  simp only [request, ZFSet.pair_inj] at he he'
  rcases he with ⟨rfl, rfl, rfl⟩
  rcases he' with ⟨rfl, rfl⟩
  exact ⟨ha, hc, hl, h₀, hf, hu, hh⟩

/-- The selected name has an answer at every request in the table. -/
theorem find (h : request α C L ∈ dom d₀.graph) :
    ∃ F ∈ M.carrier, ∃ U ∈ M.carrier, ∃ B ∈ M.carrier, ∃ σ ∈ M.carrier, ∃ τ ∈ M.carrier,
    ZFSet.pair (request α C L) (ZFSet.pair F U) ∈ d₀.graph ∧
    ZFSet.pair (t.pick α C) (record B σ τ) ∈ F ∧
    U = (mathiasIterSpec M).stageB α C L ∧ t.pick α C ∈ M.carrier ∧ IsName C (t.pick α C) ∧
    Response φ M.carrier C L (t.pick α C) (record B σ τ) := by
  obtain ⟨y, hy⟩ := mem_dom.mp h
  obtain ⟨_, _, _, _, _, _, _, _, F, hf, U, hu, rfl, _⟩ := (d₀.spec _ _ hy).1
  obtain ⟨ha, hc, _, h₀, _, _, he, _, hs⟩ := d₀.unpack hy
  have hx := t.inside _ ha _ hc h₀
  obtain ⟨hm, _, hn⟩ := (mem_niceNamePool hc (check_mem (empty_mem _) hΩ)).mp hx
  obtain ⟨z, _, hz, hr⟩ := hs _ hx
  obtain ⟨_, hb, _, hσ, _, hτ, rfl, hr'⟩ := hr
  exact ⟨F, hf, U, hu, _, hb, _, hσ, _, hτ, hy, hz, he, hm, hn,
    ⟨_, hb, _, hσ, _, hτ, rfl, hr'⟩⟩

/-- First component of an answer. -/
def front (y : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ F U, y = ZFSet.pair F U then h.choose else ∅

private theorem front_pair : front (ZFSet.pair F U) = F := by
  have h : ∃ A B, ZFSet.pair F U = ZFSet.pair A B := ⟨F, U, rfl⟩
  rw [front, dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).1.symm

/-- A field with fallback. -/
def get (i : StageChoice.Field) (g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (α C L : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if request α C L ∈ dom d₀.graph then
    i.decode (ZFSet.pair (apply (front (apply d₀.graph (request α C L))) (t.pick α C)) ∅)
  else g α C L

/-- The field is read from the selected record. -/
theorem hit (h : ZFSet.pair (request α C L) (ZFSet.pair F U) ∈ d₀.graph)
    (hy : ZFSet.pair (t.pick α C) (record B σ τ) ∈ F) :
    d₀.get t i g α C L = i.get B σ τ := by
  obtain ⟨_, _, _, _, _, _, _, hf, _⟩ := d₀.unpack h
  unfold get
  rw [ite_eq_left (mem_dom.mpr ⟨_, h⟩), apply_eq_of_mem d₀.func h, front_pair,
    apply_eq_of_mem hf hy, Field.decode_pair]

/-- A missing entry uses the fallback. -/
theorem miss (h : request α C L ∉ dom d₀.graph) :
    d₀.get t i g α C L = g α C L := ite_eq_right h

/-- The decoded fields are internal. -/
theorem get_mem (i : StageChoice.Field)
    (hg : ∀ α C L, α ∈ M.carrier → C ∈ M.carrier → L ∈ M.carrier → g α C L ∈ M.carrier)
    (α C L) (ha : α ∈ M.carrier) (hc : C ∈ M.carrier) (hl : L ∈ M.carrier) :
    d₀.get t i g α C L ∈ M.carrier := by
  by_cases h : request α C L ∈ dom d₀.graph
  · obtain ⟨_, _, _, _, _, hb, _, hs, _, ht, hp, hy, _⟩ := d₀.find t h
    rw [d₀.hit t hp hy]
    cases i
    exacts [hb, hs, ht]
  rw [d₀.miss t h]
  exact hg _ _ _ ha hc hl

end Portfolio

end TopologyByExample.Forcing.TightIteration
