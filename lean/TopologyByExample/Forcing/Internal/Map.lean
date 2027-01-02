/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Definability.CountableChoice

/-!
# Functions with graphs in a model

For a total definable relation use `Map.selectWellOrdered` when the target is
well-orderable, `Map.selectCountable` for a countable domain under countable
choice, and `Map.select` in ZFC. Unique witnesses need none of these.
`Map.countable_image` forms the image of a countable set under a definable operation.
The default proof of definability uses the same parameters and uniformity
lemmas as set comprehension. A bare external function is insufficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A map with domain and codomain specified by set codes. -/
structure Map (M : Set ZFSet.{u}) (I X : ZFSet.{u}) where
  /-- Its graph, for use in formulas. -/
  graph : ZFSet.{u}
  /-- The graph is a set in the model. -/
  mem : graph ∈ M
  /-- The graph is functional with the specified domain and target. -/
  func : ZFSet.IsFunc I X graph

namespace Map

variable {M : Set ZFSet.{u}} {I X Y i x : ZFSet.{u}} (f : Map M I X)

/-- Evaluation on the domain gives a point of the target. -/
theorem maps (hi : i ∈ I) : apply f.graph i ∈ X := apply_mem_codomain f.func hi

/-- A map on the types of elements, when reasoning externally. -/
def eval (i : I) : X := ⟨_, f.maps i.property⟩

/-- The range is contained in the target. -/
theorem ran_subset : ran f.graph ⊆ X := ran_subset_of_isFunc f.func

theorem mem_ran : x ∈ ran f.graph ↔ ∃ i ∈ I, x = apply f.graph i := by
  rw [mem_ran_iff (isFunction_of_isFunc f.func), dom_eq_of_isFunc f.func]

/-- Restrict the target without changing the graph. -/
def codRestrict (hs : ran f.graph ⊆ Y) : Map M I Y where
  graph := f.graph
  mem := f.mem
  func := by
    refine ⟨?_, f.func.2⟩
    intro p hp
    obtain ⟨i, hi, x, _, rfl⟩ := ZFSet.mem_prod.mp (f.func.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hs (Forcing.mem_ran.mpr ⟨i, hp⟩)⟩

variable [TransitiveZF M]

/-- Produce the bundled function from an element of the internal function space. -/
def of_mem {g : ZFSet.{u}} (hi : I ∈ M) (hx : X ∈ M) (h : g ∈ funsIn M I X) :
    Map M I X :=
  ⟨g, ((mem_funsIn hi hx).mp h).1, ((mem_funsIn hi hx).mp h).2⟩

theorem mem_funs (hi : I ∈ M) (hx : X ∈ M) : f.graph ∈ funsIn M I X :=
  (mem_funsIn hi hx).mpr ⟨f.mem, f.func⟩

theorem ran_mem : ran f.graph ∈ M := Forcing.ran_mem f.mem

/-- The image of a countable domain is countable in the model. -/
theorem countable_ran (hi : I ∈ M) (hc : IsCountableIn M I) :
    IsCountableIn M (ran f.graph) := isCountableIn_ran hi hc f.mem f.func

/-- A well-order of just the target is sufficient, even for arbitrary domains. -/
theorem selectWellOrdered (hi : I ∈ M) (hx : X ∈ M) (hw : WellOrderableIn M X)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ I, ∃ x ∈ X, P i x) (hd : Definable2 M P := by in_model) :
    ∃ g : Map M I X, ∀ i ∈ I, P i (apply g.graph i) := by
  obtain ⟨g, hg, hf, h⟩ := hw.select hi hx hd h
  exact ⟨⟨g, hg, hf⟩, h⟩

omit [TransitiveZF M] in
/-- Countable choice suffices for a countable domain. -/
theorem selectCountable [hcc : ModelOf CountableChoiceIn M]
    (hi : I ∈ M) (hc : IsCountableIn M I) (hx : X ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ I, ∃ x ∈ X, P i x) (hd : Definable2 M P := by in_model) :
    ∃ g : Map M I X, ∀ i ∈ I, P i (apply g.graph i) := by
  obtain ⟨g, hg, hf, h⟩ := hcc.holds.select hi hc hx hd h
  exact ⟨⟨g, hg, hf⟩, h⟩

omit [TransitiveZF M] in
/-- Internal choice with a definability obligation, inferred when possible. -/
theorem select [TransitiveModel M] (hi : I ∈ M) (hx : X ∈ M) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i ∈ I, ∃ x ∈ X, P i x) (hd : Definable2 M P := by in_model) :
    ∃ g : Map M I X, ∀ i ∈ I, P i (apply g.graph i) := by
  obtain ⟨g, hg, hf, h⟩ := exists_selector_of_definable hi hx hd h
  exact ⟨⟨g, hg, hf⟩, h⟩

/-- A definable map into a specified set has an internal graph. -/
theorem graphOf (hi : I ∈ M) (hx : X ∈ M) (F : ZFSet.{u} → ZFSet.{u})
    (h : ∀ i ∈ I, F i ∈ X) (hd : Definable2 M (fun i x ↦ x = F i) := by in_model) :
    ∃ g : Map M I X, ∀ i ∈ I, apply g.graph i = F i := by
  obtain ⟨g, hg, hf, he⟩ := exists_graph_of_definable hi hx hd
    (fun i hi ↦ ⟨F i, h i hi, rfl⟩) (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)
  exact ⟨⟨g, hg, hf⟩, he⟩

/-- The exact image of a countable family under an internal operation. -/
theorem countable_image (hi : I ∈ M) (hc : IsCountableIn M I) (hx : X ∈ M)
    (F : ZFSet.{u} → ZFSet.{u}) (h : ∀ i ∈ I, F i ∈ X)
    (hd : Definable2 M (fun i x ↦ x = F i) := by in_model) :
    ∃ D ∈ powersetIn M X, IsCountableIn M D ∧ ∀ x, x ∈ D ↔ ∃ i ∈ I, x = F i := by
  obtain ⟨g, hg⟩ := graphOf hi hx F h hd
  refine ⟨_, (mem_powersetIn hx).mpr ⟨g.ran_mem, g.ran_subset⟩, g.countable_ran hi hc, ?_⟩
  exact fun x ↦ g.mem_ran.trans <| exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [hg _ hi]

end Map

end TopologyByExample.Forcing.Internal
