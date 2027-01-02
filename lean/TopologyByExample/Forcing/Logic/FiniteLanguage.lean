/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Quantifiers
public import TopologyByExample.Forcing.Logic.Operations
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reading functions and finite sets in a transitive model

The model's finite subsets and graph values explain how to translate
families of finite samples. The same operations are used in the
topological interpretation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace Language

open TransitiveModel ZFFormula
open scoped MembershipModel
open MembershipModel.Topology

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X Y D n f : Obj M}

/-- The value of a graph, with its membership in the model. -/
abbrev value (hf : (view M).Maps X Y f) (hn : n ∈ X) : Obj M :=
  ⟨apply f.val n.val, trans Y.property (apply_mem_codomain (maps.mp hf) hn)⟩

theorem value_mem (hf : (view M).Maps X Y f) (hn : n ∈ X) :
    value hf hn ∈ Y := apply_mem_codomain (maps.mp hf) hn

theorem at_iff (hf : (view M).Maps X Y f) (hn : n ∈ X) {P : Obj M → Prop} :
    At (view M) f n P ↔ P (value hf hn) := by
  constructor
  · rintro ⟨y, hy, hp⟩
    have e : value hf hn = y := Subtype.ext
      (apply_eq_of_mem (isFunction_of_isFunc (maps.mp hf)) (edge_iff.mp hy))
    exact e.symm ▸ hp
  exact fun h ↦ ⟨value hf hn, edge_iff.mpr (pair_apply_mem_of_isFunc (maps.mp hf) hn), h⟩

theorem finite : Finite (view M) (omega M) X ↔ IsFiniteIn M X.val := by
  rw [isFiniteIn_iff_exists_hasInjectionIn_omega X.property]
  exact ex_mem (a := omega M) fun _ _ ↦ bounded

theorem finitePart : FinitePart (view M) (omega M) X D ↔ D.val ∈ finSubsetsIn M X.val :=
  (and_congr included finite).trans ((mem_finSubsetsIn X.property).trans
    (and_iff_right D.property)).symm

theorem ex_finite {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ D, FinitePart (view M) (omega M) X D → (P D ↔ Q D.val)) :
    (∃ D, FinitePart (view M) (omega M) X D ∧ P D) ↔ ∃ D ∈ finSubsetsIn M X.val, Q D :=
  ex_in (finSubsetsIn_mem X.property) (fun _ ↦ finitePart) h

theorem nonempty : (∃ x, x ∈ X) ↔ X.val ≠ ∅ := by
  constructor
  · rintro ⟨x, hx⟩ he
    exact ZFSet.notMem_empty _ (he ▸ mem.mp hx)
  intro h
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left h
  exact ⟨⟨_, trans X.property hx⟩, hx⟩

end Language

end TopologyByExample.Forcing
