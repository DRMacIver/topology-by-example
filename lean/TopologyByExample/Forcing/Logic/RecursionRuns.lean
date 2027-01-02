/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Restrictions
public import TopologyByExample.Forcing.Logic.OrdinalComparison

/-!
# Partial solutions of a transfinite recursion

The input to the step relation is the ordered pair of a stage and the
graph of all earlier values. A partial solution has a set as its graph.
Its range may have no prescribed bound. Induction is always internal
and only applied to formulas with definability proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace RecursionRun

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]

variable {A B f g i x : M.Domain} {R : M.Domain → M.Domain → Prop}

/-- A solution through the open segment A. -/
abbrev Run (R : M.Domain → M.Domain → Prop) (A f : M.Domain) : Prop :=
  (∃ B, M.Maps A B f) ∧
    ∀ i ∈ A, ∀ x, M.Edge f i x → R (M.pair i (M.restrictTo f i)) x

/-- A possible next value certified by a solution on the previous segment. -/
abbrev Value (R : M.Domain → M.Domain → Prop) (i x : M.Domain) : Prop :=
  ∃ f, Run R i f ∧ R (M.pair i f) x

theorem Run.restrict (hf : Run R A f) (ho : M.Ordinal i) (hs : i ⊆ A) :
    Run R i (M.restrictTo f i) := by
  obtain ⟨⟨B, h⟩, hr⟩ := hf
  refine ⟨⟨B, h.restrict hs⟩, fun j hj y e => ?_⟩
  rw [restrict_restrict (ho.1 _ hj)]
  exact hr j (hs _ hj) y (edge_restrict.mp e).2

theorem Run.value (hf : Run R A f) (ho : M.Ordinal A) (e : M.Edge f i x) : Value R i x := by
  obtain ⟨_, h⟩ := hf.1
  have hi := h.source e
  exact ⟨_, hf.restrict (ho.mem hi) (ho.1 _ hi), hf.2 i hi x e⟩

theorem Run.ext (hf : Run R A f) (hg : Run R A g) (ho : M.Ordinal A)
    (hu : ∀ i ∈ A, ∀ x y, Value R i x → Value R i y → x = y) : f = g := by
  obtain ⟨_, h⟩ := hf.1
  obtain ⟨_, k⟩ := hg.1
  apply h.ext k
  intro i hi x e
  obtain ⟨y, _, d⟩ := k.total hi
  exact (hu i hi x y (hf.value ho e) (hg.value ho d)).symm ▸ d

theorem Value.unique (h : M.Ordinal A) (hd : M.RelDef R)
    (hu : ∀ i ∈ A, ∀ f, Run R i f → ∀ x y, R (M.pair i f) x → R (M.pair i f) y → x = y) :
    ∀ i ∈ A, ∀ x y, Value R i x → Value R i y → x = y := by
  apply h.induction (P := fun i => ∀ x y, Value R i x → Value R i y → x = y)
  rintro i hi ih x y ⟨f, hf, hx⟩ ⟨g, hg, hy⟩
  obtain rfl := hf.ext hg (h.mem hi) ih
  exact hu i hi f hf x y hx hy

variable [M.Has .union] [M.Has .powerset]

/-- The only range assumption. Bounded recursions supply a fixed set.
Unbounded recursions can use functional Replacement. -/
abbrev Bounded (A : M.Domain) (R : M.Domain → M.Domain → Prop) : Prop :=
  ∀ B, B ⊆ A → M.FunctionOn B (Value R) → ∃ X : M.Domain, ∀ i ∈ B, ∀ x, Value R i x → x ∈ X

theorem assemble (ho : M.Ordinal B) (hd : M.RelDef R)
    (ht : ∀ i ∈ B, ∃ x, Value R i x)
    (hu : ∀ i ∈ B, ∀ x y, Value R i x → Value R i y → x = y)
    (bound : M.FunctionOn B (Value R) → ∃ X : M.Domain, ∀ i ∈ B, ∀ x, Value R i x → x ∈ X) :
    ∃ f, Run R B f := by
  have hv : M.FunctionOn B (Value R) :=
    ⟨by set_definable, ht, fun {i x y} hi => hu i hi x y⟩
  obtain ⟨X, hb⟩ := bound hv
  obtain ⟨f, hf', ef⟩ := hv.graph hb
  have hf := maps_iff.mpr hf'
  refine ⟨f, ⟨X, hf⟩, fun i hi x hx => ?_⟩
  obtain ⟨g, hg, hstep⟩ := (ef i hi x).mp (edge_iff.mp hx)
  have eq : M.restrictTo f i = g := by
    obtain ⟨_, h⟩ := hg.1
    apply (hf.restrict (ho.1 _ hi)).ext h
    intro j hj y e
    obtain ⟨z, _, d⟩ := h.total hj
    have hj' := ho.1 _ hi j hj
    have hy := (ef j hj' y).mp (edge_iff.mp (edge_restrict.mp e).2)
    exact (hu j hj' y z hy (hg.value (ho.mem hi) d)).symm ▸ d
  exact eq.symm ▸ hstep

theorem solution (h : M.Ordinal A) (hd : M.RelDef R)
    (ht : ∀ i ∈ A, ∀ f, Run R i f → ∃ x, R (M.pair i f) x)
    (hu : ∀ i ∈ A, ∀ f, Run R i f → ∀ x y, R (M.pair i f) x → R (M.pair i f) y → x = y)
    (bound : Bounded A R) :
    ∃ f, Run R A f ∧ ∀ g, Run R A g → g = f := by
  have uniq := Value.unique h hd hu
  have total : ∀ i ∈ A, ∃ x, Value R i x := by
    apply h.induction (P := fun i => ∃ x, Value R i x)
    intro i hi ih
    obtain ⟨f, hf⟩ := assemble (h.mem hi) hd ih
      (fun j hj => uniq _ (h.1 i hi j hj)) (bound i (h.1 _ hi))
    obtain ⟨x, hx⟩ := ht i hi f hf
    exact ⟨x, f, hf, hx⟩
  obtain ⟨f, hf⟩ := assemble h hd total uniq (bound A (subset_refl A))
  exact ⟨f, hf, fun _ hg => hg.ext hf h uniq⟩

end RecursionRun

end TopologyByExample.Forcing.MembershipModel
