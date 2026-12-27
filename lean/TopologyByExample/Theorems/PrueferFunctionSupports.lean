/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionTests
public import TopologyByExample.Theorems.CpSeparable

/-!
# Finite supports of a π-base

Every point of the domain can be assigned to a π-basic set whose
finite support must contain it. A support on which a function is
injective allows arbitrary prescriptions by postcomposition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open PointwiseFunctionSpace Cardinals

/-- A finite set of coordinates on which matching one function suffices
for membership in the given set. -/
def Supports {X : Type} [TopologicalSpace X] (S : Set X) (U : Set (Cp X)) : Prop :=
  S.Finite ∧ ∃ f : Cp X, ∀ g : Cp X, EqOn g.toFun f.toFun S → g ∈ U

variable {X : Type} [TopologicalSpace X] {S : Set X} {U : Set (Cp X)}

theorem support_exists (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ S, Supports S U := by
  obtain ⟨f, hf⟩ := hn
  obtain ⟨S, hs, hh⟩ := finite_support (ho.mem_nhds hf)
  exact ⟨S, hs, f, hh⟩

theorem Supports.postcompose [Nonempty X] (h : Supports S U) {f : Cp X}
    (hi : InjOn f.toFun S) :
    ∃ g : Cp ℝ, precomp f.toContinuousMap g ∈ U := by
  obtain ⟨hs, p, hp⟩ := h
  let t (y : ℝ) := p.toFun (Function.invFunOn f.toFun S y)
  obtain ⟨g, hg⟩ := exists_interpolant (hs.image f.toFun) t
  refine ⟨g, hp _ fun x hx ↦ ?_⟩
  change g.toFun (f.toFun x) = p.toFun x
  rw [hg _ (mem_image_of_mem _ hx)]
  exact congrArg p.toFun (hi.leftInvOn_invFunOn hx)

variable [CompletelyRegularSpace X] [T1Space X]

theorem Supports.contains (h : Supports S U) {x : X}
    (hu : U ⊆ {f : Cp X | f.toFun x ≠ 0}) : x ∈ S := by
  classical
  obtain ⟨hs, p, hp⟩ := h
  by_contra hn
  obtain ⟨g, hg⟩ := exists_interpolant (hs.insert x) (Function.update p.toFun x 0)
  have hm : g ∈ U := hp _ fun i hi ↦
    (hg i (mem_insert_of_mem _ hi)).trans (Function.update_of_ne (ne_of_mem_of_not_mem hi hn) ..)
  exact hu hm ((hg x (mem_insert _ _)).trans (Function.update_self ..))

theorem supports_of_piBase {B : Set (Set (Cp X))} (hb : IsPiBase B) :
    ∃ S : B → Set X, (∀ U, Supports (S U) U.val) ∧ ∀ x, ∃ U, x ∈ S U := by
  choose S hs using fun U : B ↦
    support_exists (hb.1 _ U.property).1 (hb.1 _ U.property).2
  refine ⟨S, hs, fun x ↦ ?_⟩
  obtain ⟨U, hU, hu⟩ := hb.2 _
    (isOpen_ne_fun (continuous_eval x) (continuous_const (y := (0 : ℝ))))
    ⟨⟨ContinuousMap.const _ 1⟩, one_ne_zero⟩
  exact ⟨⟨U, hU⟩, (hs ⟨U, hU⟩).contains hu⟩

end TopologyByExample.PrueferFunction
