/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reply

/-!
# Definable lookup of the stage data

Unanswered requests use a fixed fallback. All requests in the actual
iteration will be answered.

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

/-- Each of the three fields for which an iteration needs a defining formula. -/
inductive Field where
  /-- Ambient name pool. -/
  | pool
  /-- Name for the underlying set. -/
  | carrier
  /-- Name for the order relation. -/
  | order

/-- Projection on the selected field. -/
def Field.get : Field → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  | .pool, B, _, _ => B
  | .carrier, _, σ, _ => σ
  | .order, _, _, τ => τ

/-- A field on a coded response. -/
def Field.decode (i : Field) (y : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ B σ τ T, y = ZFSet.pair (record B σ τ) T then
    i.get h.choose h.choose_spec.choose h.choose_spec.choose_spec.choose else ∅

/-- Decoding a well-formed response recovers the indicated field. -/
theorem Field.decode_pair (i : Field) (B σ τ T : ZFSet.{u}) :
    i.decode (ZFSet.pair (record B σ τ) T) = i.get B σ τ := by
  unfold decode
  split
  next h =>
    have he := h.choose_spec.choose_spec.choose_spec.choose_spec
    have hh := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1
    have ht := ZFSet.pair_inj.mp hh.2
    cases i
    exacts [hh.1.symm, ht.1.symm, ht.2.symm]
  next h => exact (h ⟨B, σ, τ, T, rfl⟩).elim

/-- A field lookup with an arbitrary fallback. -/
def Plan.lookup (d : Plan M D E) (i : Field) (f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (α P L : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if request α P L ∈ dom d.graph then i.decode (apply d.graph (request α P L)) else f α P L

variable {d : Plan M D E} {i : Field} {f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- An unanswered request uses the fallback. -/
theorem Plan.miss (h : request α P L ∉ dom d.graph) :
    d.lookup i f α P L = f α P L := ite_eq_right h

/-- An answered request uses the chosen field. -/
theorem Plan.hit {B σ τ T : ZFSet.{u}}
    (h : ZFSet.pair (request α P L) (ZFSet.pair (record B σ τ) T) ∈ d.graph) :
    d.lookup i f α P L = i.get B σ τ := by
  unfold lookup
  rw [ite_eq_left (mem_dom.mpr ⟨_, h⟩), apply_eq_of_mem d.func h, Field.decode_pair]

/-- Every field belongs to the ground. -/
theorem Plan.lookup_mem (d : Plan M D E) (i : Field)
    (hf : ∀ α P L, α ∈ M.carrier → P ∈ M.carrier → L ∈ M.carrier → f α P L ∈ M.carrier)
    (α P L : ZFSet.{u}) (ha : α ∈ M.carrier) (hp : P ∈ M.carrier) (hl : L ∈ M.carrier) :
    d.lookup i f α P L ∈ M.carrier := by
  by_cases h : request α P L ∈ dom d.graph
  · obtain ⟨y, hy⟩ := mem_dom.mp h
    obtain ⟨_, hb, _, hs, _, ht, rfl, _⟩ := d.read hy
    rw [Plan.hit hy]
    cases i
    exacts [hb, hs, ht]
  rw [Plan.miss h]
  exact hf _ _ _ ha hp hl

/-- The graph of the lookup operation is definable over the ground. -/
theorem Plan.def_lookup (d : Plan M D E) (i : Field)
    (hf : DefinablePred M.carrier fun ρ ↦ ρ 3 = f (ρ 0) (ρ 1) (ρ 2)) :
    DefinablePred M.carrier fun ρ ↦ ρ 3 = d.lookup i f (ρ 0) (ρ 1) (ρ 2) := by
  have hm := d.mem
  have hd : DefinablePred M.carrier fun ρ ↦
      (request (ρ 0) (ρ 1) (ρ 2) ∉ dom d.graph ∧ ρ 3 = f (ρ 0) (ρ 1) (ρ 2)) ∨
      ∃ B ∈ M.carrier, ∃ σ ∈ M.carrier, ∃ τ ∈ M.carrier, ∃ T ∈ M.carrier,
        ZFSet.pair (request (ρ 0) (ρ 1) (ρ 2)) (ZFSet.pair (record B σ τ) T) ∈ d.graph ∧
        ρ 3 = i.get B σ τ := by
    unfold request record
    cases i <;> simp only [Field.get] <;> zfdef [hf]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro (⟨h, he⟩ | ⟨_, _, _, _, _, _, _, _, h, he⟩)
    · exact he.trans (Plan.miss h).symm
    exact he.trans (Plan.hit h).symm
  intro he
  by_cases h : request (ρ 0) (ρ 1) (ρ 2) ∈ dom d.graph
  · obtain ⟨y, hy⟩ := mem_dom.mp h
    obtain ⟨_, hb, _, hs, _, ht, rfl, _⟩ := d.read hy
    have hT := (mathiasIterSpec M).stageB_mem _ _ _ (hρ 0) (hρ 1) (hρ 2)
    exact .inr ⟨_, hb, _, hs, _, ht, _, hT, hy, he.trans (Plan.hit hy)⟩
  exact .inl ⟨h, he.trans (Plan.miss h)⟩

end TopologyByExample.Forcing.StageChoice
