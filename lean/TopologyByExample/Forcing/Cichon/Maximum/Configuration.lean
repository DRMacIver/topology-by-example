/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Maximum.Exact
public import TopologyByExample.Forcing.Cichon.Maximum.Strict

/-!
# Families of intermediate models with prescribed inclusions

Each model contains a new real which belongs to exactly the models
above it. A single real can thus certify many missing inclusions,
even when all the models have the same ten cardinal characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

variable {I : Type} [PartialOrder I]

/-- Models over one ground with fixed internal values and a separating
real at every index. -/
structure Configuration (M : CTM.{u}) (N : I → CTM.{u}) (v : I → Fin 10 → ZFSet.{u}) : Prop where
  /-- All models contain the same ground. -/
  ground : ∀ i, M.carrier ⊆ (N i).carrier
  /-- Inclusions follow the order on the indices. -/
  mono : Monotone fun i => (N i).carrier
  /-- The ten prescribed cardinals in the individual models. -/
  exactIn : ∀ i, ExactIn (N i).carrier (v i)
  /-- One new real at each index detects its entire upper set. -/
  marker : ∀ i, ∃ f ∈ omegaFunsIn (N i).carrier, f ∉ M.carrier ∧
    ∀ j, f ∈ (N j).carrier ↔ i ≤ j

namespace Configuration

variable {M : CTM.{u}} {N : I → CTM.{u}} {v : I → Fin 10 → ZFSet.{u}}

/-- It suffices to find a new real and a separating real independently.
Only a bottom element can be separated by an old real. -/
theorem of_witness (ground : ∀ i, M.carrier ⊆ (N i).carrier)
    (mono : Monotone fun i => (N i).carrier)
    (values : ∀ i, ExactIn (N i).carrier (v i))
    (adds : ∀ i, AddsReal M.carrier (N i).carrier)
    (witness : ∀ i, ∃ f ∈ omegaFunsIn (N i).carrier, ∀ j, f ∈ (N j).carrier → i ≤ j) :
    Configuration M N v := by
  refine ⟨ground, mono, values, fun i => ?_⟩
  obtain ⟨f, hf, he⟩ := witness i
  by_cases hm : f ∈ M.carrier
  · obtain ⟨g, hg, hn⟩ := adds i
    exact ⟨g, hg, hn, fun j => ⟨fun _ => he j (ground j hm),
      fun hij => mono hij (mem_omegaFunsIn.mp hg).1⟩⟩
  · exact ⟨f, hf, hm, fun j => ⟨he j, fun hij => mono hij (mem_omegaFunsIn.mp hf).1⟩⟩

variable (h : Configuration M N v) (i j : I)

include h in
theorem adds : AddsReal M.carrier (N i).carrier := by
  obtain ⟨f, hf, hm, -⟩ := h.marker i
  exact ⟨f, hf, hm⟩

include h in
theorem le_iff : (N i).carrier ⊆ (N j).carrier ↔ i ≤ j := by
  obtain ⟨f, hf, -, he⟩ := h.marker i
  exact ⟨fun hle => (he j).mp (hle (mem_omegaFunsIn.mp hf).1), fun hij => h.mono hij⟩

include h in
theorem adds_iff : AddsReal (N j).carrier (N i).carrier ↔ ¬ i ≤ j := by
  constructor
  · rintro ⟨f, hf, hn⟩ hij
    exact hn (h.mono hij (mem_omegaFunsIn.mp hf).1)
  · intro hij
    obtain ⟨f, hf, -, he⟩ := h.marker i
    exact ⟨f, hf, fun hmem => hij ((he j).mp hmem)⟩

/-- The original order is recovered by inclusion of countable transitive models. -/
def embedding (h : Configuration M N v) : I ↪o Set ZFSet.{u} where
  toFun i := (N i).carrier
  inj' i j e := le_antisymm ((h.le_iff i j).mp e.le) ((h.le_iff j i).mp e.ge)
  map_rel_iff' := h.le_iff _ _

end Configuration

end TopologyByExample.Forcing.Cichon
