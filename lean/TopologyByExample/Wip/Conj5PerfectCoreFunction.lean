/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas

/-!
# A bounded real function separating a countable subset

Baire's theorem in the complete space of bounded continuous real functions
allows every pair from a countable subset of a normal T₁ space to be separated
simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.Conj5PerfectCore

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] [T1Space X]

/-- Functions separating two fixed distinct points form a dense open set. -/
theorem dense_isOpen_separating_functions {x y : X} (hxy : x ≠ y) :
    Dense {f : X →ᵇ ℝ | f x ≠ f y} ∧ IsOpen {f : X →ᵇ ℝ | f x ≠ f y} := by
  refine ⟨?_, isOpen_ne_fun (by fun_prop) (by fun_prop)⟩
  let l : (X →ᵇ ℝ) →L[ℝ] ℝ :=
    BoundedContinuousFunction.evalCLM ℝ x - BoundedContinuousFunction.evalCLM ℝ y
  have he : {f : X →ᵇ ℝ | f x ≠ f y} = (l.ker : Set (X →ᵇ ℝ))ᶜ := by
    ext f
    simp [l, sub_eq_zero]
  rw [he, ← interior_eq_empty_iff_dense_compl]
  by_contra hn
  have ht := l.ker.eq_top_of_nonempty_interior' (Set.ne_empty_iff_nonempty.mp hn)
  obtain ⟨g, hgx, hgy, hgb⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton : IsClosed ({x} : Set X)) isClosed_singleton
    (disjoint_singleton.mpr hxy)
  let u : X →ᵇ ℝ := BoundedContinuousFunction.ofNormedAddCommGroup g g.continuous 1 (by
    intro z
    simpa only [Real.norm_eq_abs, abs_of_nonneg (hgb z).1] using (hgb z).2)
  have hu : u ∈ l.ker := ht ▸ Submodule.mem_top
  have hx : g x = 0 := hgx (mem_singleton x)
  have hy : g y = 1 := hgy (mem_singleton y)
  change g x - g y = 0 at hu
  linarith

/-- Every countable subset of a normal T₁ space is separated by one bounded continuous
real function. -/
theorem exists_boundedContinuous_injOn_countable {D : Set X} (hD : D.Countable) :
    ∃ f : X →ᵇ ℝ, InjOn f D := by
  classical
  let : Countable D := hD.to_subtype
  let ι := {p : D × D // p.1 ≠ p.2}
  let U (i : ι) : Set (X →ᵇ ℝ) := {f | f i.val.1.val ≠ f i.val.2.val}
  have hU (i : ι) : Dense (U i) ∧ IsOpen (U i) :=
    dense_isOpen_separating_functions (fun h ↦ i.property (Subtype.ext h))
  have hd : Dense (⋂ i, U i) := dense_iInter_of_isOpen (fun i ↦ (hU i).2) (fun i ↦ (hU i).1)
  obtain ⟨f, hf⟩ := hd.nonempty
  refine ⟨f, ?_⟩
  intro x hx y hy hxy
  by_contra hn
  exact (mem_iInter.mp hf ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun h ↦ hn (congrArg Subtype.val h)⟩) hxy

end TopologyByExample.Conj5PerfectCore
