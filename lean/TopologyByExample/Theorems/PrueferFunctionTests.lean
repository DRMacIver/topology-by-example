/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpInterpolation
public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Cardinals.Basic

/-!
# Finite injectivity tests for real-valued functions

Injectivity on a fixed finite set is an open dense condition on the
pointwise function space of a Tychonoff domain. Indexing these tests
by points of the domain gives a criterion for point-countable π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open PointwiseFunctionSpace Cardinals

/-- The pointwise space of continuous real functions. -/
abbrev Cp (X : Type) [TopologicalSpace X] := PointwiseFunctionSpace X ℝ

/-- A π-base with at most countably many members containing any given point. -/
def PointCountablePiBase (Z : Type) [TopologicalSpace Z] : Prop :=
  ∃ B : Set (Set Z), IsPiBase B ∧ ∀ z, {U ∈ B | z ∈ U}.Countable

/-- Finite sets at the points of X on which each continuous real function
is injective only countably often. -/
def FiniteTests (X : Type) [TopologicalSpace X] : Prop :=
  ∃ F : X → Set X, (∀ x, (F x).Finite) ∧ (∀ x, x ∈ F x) ∧
    ∀ f : Cp X, {x | InjOn f.toFun (F x)}.Countable

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] [T1Space X]

omit [CompletelyRegularSpace X] [T1Space X] in
/-- A finite-coordinate restriction suffices for membership in a
neighbourhood. -/
theorem finite_support {U : Set (Cp X)} {f : Cp X} (h : U ∈ 𝓝 f) :
    ∃ S : Set X, S.Finite ∧ ∀ g : Cp X, EqOn g.toFun f.toFun S → g ∈ U := by
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds h
  exact ⟨s, s.finite_toSet, fun g he ↦
    hs g fun x hx ↦ (he hx).symm ▸ mem_of_mem_nhds (hv x)⟩

private theorem dense_pair {x y : X} (hxy : x ≠ y) :
    Dense {f : Cp X | f.toFun x ≠ f.toFun y} := by
  classical
  intro f
  refine mem_closure_iff.mpr fun U ho hf ↦ ?_
  by_cases h : f.toFun x = f.toFun y
  · obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds (ho.mem_nhds hf)
    obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (hv x)
    let z := f.toFun x + ε / 2
    have hz : z ∈ V x := he (by
      rw [Metric.mem_ball, Real.dist_eq, show z - f.toFun x = ε / 2 by unfold z; ring,
        abs_of_pos (half_pos hε)]
      exact half_lt_self hε)
    let v := Function.update f.toFun x z
    obtain ⟨g, hg⟩ := exists_interpolant ((s.finite_toSet.insert y).insert x) v
    refine ⟨g, hs g fun i hi ↦ ?_, ?_⟩
    · rw [hg i (by simp [hi])]
      by_cases hi' : i = x
      · subst i
        simpa [v] using hz
      simpa [v, hi'] using mem_of_mem_nhds (hv i)
    change g.toFun x ≠ g.toFun y
    rw [hg x (by simp), hg y (by simp)]
    simp only [v, Function.update_self, Function.update_of_ne hxy.symm, z, h]
    exact ne_of_gt (lt_add_of_pos_right _ (half_pos hε))
  exact ⟨f, hf, h⟩

theorem injectivity_tests {S : Set X} (h : S.Finite) :
    IsOpen {f : Cp X | InjOn f.toFun S} ∧ Dense {f : Cp X | InjOn f.toFun S} := by
  let D := {p ∈ S ×ˢ S | p.1 ≠ p.2}
  let U (p : X × X) := {f : Cp X | f.toFun p.1 ≠ f.toFun p.2}
  have he : {f : Cp X | InjOn f.toFun S} = ⋂ p ∈ D, U p := by
    ext f
    refine ⟨fun hf ↦ mem_iInter₂.mpr fun p hp ↦ fun h' ↦
      hp.2 (hf hp.1.1 hp.1.2 h'), fun hf x hx y hy hxy ↦ by_contra fun hne ↦ ?_⟩
    exact mem_iInter₂.mp hf (x, y) ⟨⟨hx, hy⟩, hne⟩ hxy
  rw [he]
  have hd : D.Finite := (h.prod h).sep _
  have ho (p : X × X) : IsOpen (U p) :=
    isOpen_ne_fun (continuous_eval _) (continuous_eval _)
  suffices ∀ E : Set (X × X), E.Finite → E ⊆ D →
      IsOpen (⋂ p ∈ E, U p) ∧ Dense (⋂ p ∈ E, U p) from this D hd Subset.rfl
  intro E hE
  induction E, hE using Set.Finite.induction_on with
  | empty => simp
  | @insert p E hp _ ih =>
    intro hs
    rw [biInter_insert]
    obtain ⟨h₁, h₂⟩ := ih ((subset_insert _ _).trans hs)
    exact ⟨(ho p).inter h₁, (dense_pair (hs (mem_insert p E)).2).inter_of_isOpen_left h₂ (ho p)⟩

end TopologyByExample.PrueferFunction
