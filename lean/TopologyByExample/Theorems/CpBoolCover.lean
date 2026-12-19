/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpGamma
public import TopologyByExample.Theorems.CpTransfers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Piecewise

/-!
# Pointwise convergence on zero-dimensional domains

Clopen interpolation replaces interpolation along paths in the covering
criteria for countable tightness and the Fréchet–Urysohn property. In
particular an uncountable discrete domain gives a compact Boolean function
space without countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open CoverGames SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem const_mem_closure_of_zeroDimensional [ZeroDimensionalSpace X]
    {a b : Y} {U : Set (Set X)} (hu : Legal .omega U) :
    (⟨ContinuousMap.const X a⟩ : PointwiseFunctionSpace X Y) ∈
      closure {g : PointwiseFunctionSpace X Y | ∃ u ∈ U, ∀ x ∉ u, g.toFun x = b} := by
  classical
  refine mem_closure_iff.mpr fun N hN ha ↦ ?_
  obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hN.mem_nhds ha)
  obtain ⟨u, hm, hs⟩ := hu.2.2.2 F F.finite_toSet
  choose W hw hx hU using fun x : F ↦
    exists_isClopen_mem_of_isOpen (hu.2.1 _ hm) (hs x.property)
  let D := ⋃ x, W x
  have hd : IsClopen D := isClopen_iUnion_of_finite hw
  let g (x : X) := if x ∈ D then a else b
  have hg : Continuous g :=
    continuous_if (fun x hx ↦ by simp [hd.frontier_eq] at hx) continuousOn_const continuousOn_const
  let f : PointwiseFunctionSpace X Y := ⟨⟨g, hg⟩⟩
  refine ⟨f, hF f (fun x h ↦ ?_), u, hm, fun x h ↦ ?_⟩
  · have hdx : x ∈ D := mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩
    change g x ∈ V x
    rw [show g x = a from ite_eq_left hdx]
    exact mem_of_mem_nhds (hv x)
  exact ite_eq_right (fun hd' ↦ h (iUnion_subset hU hd'))

/-- On a zero-dimensional domain, countable tightness of pointwise
convergence with a nontrivial T₁ target implies the ω-Lindelöf property. -/
theorem omega_of_zeroDimensional (hx : ZeroDimensionalSpace X) (hy : T1Space Y)
    (h : CountablyTightSpace (PointwiseFunctionSpace X Y)) :
    CountableSubcover .omega X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial Y with ht | ht
  · exact Or.inr ht
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  refine Or.inl ⟨fun U hu ↦ ?_⟩
  obtain ⟨B, hB, hc, hz⟩ := h.out _ _
    (const_mem_closure_of_zeroDimensional (a := a) (b := b) hu)
  choose u hU he using fun g : B ↦ hB g.property
  have : Countable B := hc.to_subtype
  refine ⟨range u, range_subset_iff.mpr hU, countable_range _, fun s hs ↦ ?_⟩
  obtain ⟨g, hg, hn⟩ := exists_mem_of_mem_closure hz hs
    (fun _ ↦ {b}ᶜ) (fun _ ↦ isClosed_singleton.isOpen_compl) (fun _ ↦ hab)
  exact ⟨_, mem_range_self (f := u) ⟨g, hg⟩, fun x hx ↦
    by_contra fun hxu ↦ hn x hx (he ⟨g, hg⟩ x hxu)⟩

/-- For zero-dimensional T₁ domains and nontrivial metrizable targets,
the Fréchet–Urysohn property is equivalent to the γ-property of the domain. -/
theorem frechet_iff_gerlitsNagy_of_zeroDimensional [ZeroDimensionalSpace X] [T1Space X]
    [MetrizableSpace Y] [Nontrivial Y] :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) ↔ GerlitsNagy X := by
  classical
  refine ⟨fun h ↦ selectionS1_of_omegaGamma ?_, frechet_of_gerlitsNagy⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  intro U hu
  have hw : Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    have hs' : s.Finite := hs
    simpa only [hs'.coe_toFinset] using hu.2.finite_subset hs'.toFinset
  obtain ⟨f, hf, ht⟩ := h.closure_subset_seqClosure _
    (const_mem_closure_of_zeroDimensional (a := a) (b := b) hw)
  choose u hm he using hf
  refine ⟨range u, range_subset_iff.mpr hm, range_mem_gammaCovers_of_eventually _
    (fun n ↦ hu.1.isOpen _ (hm n)) (fun n heq ↦ hu.1.not_univ (heq ▸ hm n)) ?_⟩
  intro x
  have hev : ∀ᶠ n in atTop, (f n).toFun x ∈ ({b}ᶜ : Set Y) :=
    ((continuous_eval x).tendsto _ |>.comp ht).eventually
      (isClosed_singleton.isOpen_compl.mem_nhds hab)
  exact hev.mono fun n hn ↦ by_contra fun hx ↦ hn (he n x hx)

/-- A discrete domain and a compact target give a compact pointwise space. -/
theorem compact_of_discrete (hx : DiscreteTopology X) (hy : CompactSpace Y) :
    CompactSpace (PointwiseFunctionSpace X Y) :=
  discreteHomeomorph.symm.compactSpace

/-- On an uncountable discrete domain, a nontrivial T₁ target gives
a pointwise function space without countable tightness. -/
theorem not_countablyTight_of_discrete [DiscreteTopology X] [Uncountable X]
    [T1Space Y] [Nontrivial Y] : ¬ CountablyTightSpace (PointwiseFunctionSpace X Y) := by
  intro h
  have hw := (omega_of_zeroDimensional inferInstance inferInstance h).resolve_right
    (not_subsingleton_iff_nontrivial.mpr inferInstance)
  have := countableSubcover_omega_iff_lindelof_fin.mp hw 1
  have : Countable (Fin 1 → X) := countable_of_Lindelof_of_discrete
  exact not_countable (Function.Injective.countable
    (f := fun x : X ↦ fun _ : Fin 1 ↦ x) fun _ _ he ↦ congrFun he 0)

end TopologyByExample.PointwiseFunctionSpace
