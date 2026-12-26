/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Sound
public import TopologyByExample.Forcing.Cichon.InternalNull.Increments
public import TopologyByExample.Forcing.Cichon.InternalNull.Laws

/-!
# The conventional null ideal in the generic extension

The two codings have the same downward closure on the model's Cantor
space. This identifies all four cardinal characteristics on actual
subsets with their values for the conventional Gδ codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B] {p : Thinning.Targets.{u} 4}

namespace NullTrees

theorem complete (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ A, TreeNullIn t.N A → NullIn t.N A := by
  filter_upwards [chart_fixed.in_extension B, eventually_inside_map hc backward readable_backward]
    with t ht hi A hA
  obtain ⟨hs, c, _, hc, he⟩ := hA
  obtain ⟨z, hz, hr⟩ := read_real ht hc.1
  refine ⟨hs, _, hi z hz, fun a ha => ?_⟩
  exact (hr.valid hc).visits (hr.uncovered (mem_cantorRealsIn.mp (hs ha)).2 (he a ha))

end NullTrees

/-- The ideal definitions agree even on externally chosen subsets of the internal
point space. Only the witnessing codes have to belong to the model. -/
theorem eventually_null_eq (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, NullIn t.N = TreeNullIn t.N := by
  filter_upwards [NullTrees.sound hc, NullTrees.complete hc] with _ h k
  exact funext fun A => propext ⟨h A, k A⟩

theorem reflect_null_codes (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ A ∈ t.N, NullIn t.N A ↔ A ⊆ cantorRealsIn t.N ∧
      ∃ c ∈ t.N, IsNullCodeIn t.N c ∧ ∀ a ∈ A, InNullCode a c := by
  filter_upwards [eventually_null_eq hc] with _ h A _ using by rw [h]; rfl

/-- The four invariants using the original internal code and membership predicates. -/
structure TreeNullValues (N : Set ZFSet.{u}) [TransitiveModel N] (π : ZFSet.{u} → ZFSet.{u})
    (p : Thinning.Targets.{u} 4) : Prop where
  /-- Internal countable closure and properness. -/
  laws : SigmaIdealIn N (cantorRealsIn N) (TreeNullIn N)
  /-- Additivity. -/
  add : LeastSizeIn N (AdditiveIn N (TreeNullIn N)) (π (p.b 0).ord.toZFSet)
  /-- Covering number. -/
  cov : LeastSizeIn N (CoveringIn (cantorRealsIn N) (TreeNullIn N)) (π (p.b 1).ord.toZFSet)
  /-- Uniformity. -/
  non : LeastSizeIn N (NonIn (cantorRealsIn N) (TreeNullIn N)) (π (p.d 1).ord.toZFSet)
  /-- Cofinality. -/
  cof : LeastSizeIn N (CofinalIn N (TreeNullIn N)) (π (p.d 0).ord.toZFSet)

theorem reflect_tree_null_values (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, TreeNullValues t.N t.s.π p := by
  filter_upwards [eventually_null_eq hc, reflect_null h hc] with _ he hv
  constructor <;> rw [← he]
  · exact hv.laws
  · exact hv.add
  · exact hv.cov
  · exact hv.non
  · exact hv.cof

end TopologyByExample.Forcing.Reflection
