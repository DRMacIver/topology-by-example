/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Large
public import TopologyByExample.Theorems.Transversal.Embedding
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The product obstruction at a prescribed point

At a coordinate admitting a proper neighbourhood, one can encode a
Boolean value by choosing a point outside that neighbourhood. At the
other coordinates there is no convergence condition. This realises
the convergence of sets at any prescribed point of the Boolean cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Each coordinate at which the given point has a proper neighbourhood
can simulate a discrete bit for convergence of sets to that point. -/
theorem cube_at (x : ∀ i, Y i) (d : {i | 𝓝 (x i) ≠ ⊤} → Bool) :
    ∃ p : ({i | 𝓝 (x i) ≠ ⊤} → Bool) → ∀ i, Y i,
      Injective p ∧ ∀ A, Converges x (p '' A) ↔ Converges d A := by
  classical
  let R := {i | 𝓝 (x i) ≠ ⊤}
  have ex (i : R) : ∃ V ∈ 𝓝 (x i), ∃ a, a ∉ V := by
    by_contra! hn
    apply i.property
    exact top_unique fun U hu ↦ mem_top.mpr (eq_univ_of_forall (hn U hu))
  choose V hv a ha using ex
  let p (z : R → Bool) (i : I) :=
    if h : i ∈ R then if z ⟨i, h⟩ = d ⟨i, h⟩ then x i else a ⟨i, h⟩ else x i
  have val (z : R → Bool) (i : R) : p z i = if z i = d i then x i else a i :=
    dite_eq_left i.property
  have test (z : R → Bool) (i : R) : p z i ∈ V i ↔ z i = d i := by
    rw [val]
    split
    · exact iff_of_true (mem_of_mem_nhds (hv i)) (by assumption)
    exact iff_of_false (ha i) (by assumption)
  have hp : Injective p := by
    have bit : ∀ b c u : Bool, (b = u ↔ c = u) → b = c := by decide
    intro z w he
    funext i
    refine bit _ _ (d i) ((test z i).symm.trans ?_)
    rw [he, test]
  refine ⟨p, hp, fun A ↦ ⟨?_, ?_⟩⟩
  · intro h
    refine converges_pi fun i U hu ↦ ?_
    have hm : eval i.val ⁻¹' V i ∈ 𝓝 x :=
      (continuous_apply i.val).continuousAt.preimage_mem_nhds (hv i)
    refine ((h _ hm).preimage hp.injOn).subset fun z hz ↦
      ⟨mem_image_of_mem p hz.1, fun hv' ↦ hz.2 ?_⟩
    change z i ∈ U
    rw [(test z i).mp hv']
    exact mem_of_mem_nhds hu
  intro h
  refine converges_pi fun i U hu ↦ ?_
  by_cases hi : i ∈ R
  · let j : R := ⟨i, hi⟩
    have hs : {d j} ∈ 𝓝 (d j) := (isOpen_discrete _).mem_nhds rfl
    have hm : (eval j : (R → Bool) → Bool) ⁻¹' {d j} ∈ 𝓝 d :=
      (continuous_apply j).continuousAt.preimage_mem_nhds hs
    refine ((h _ hm).image p).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    refine ⟨z, ⟨hz, fun he ↦ hn ?_⟩, rfl⟩
    change p z j ∈ U
    rw [val, ite_eq_left (show z j = d j from he)]
    exact mem_of_mem_nhds hu
  rw [show 𝓝 (x i) = ⊤ from not_not.mp hi, mem_top] at hu
  simp only [hu, preimage_univ, sdiff_univ, finite_empty]

/-- At 𝔟 coordinates with a proper neighbourhood both dichotomies
already fail at this very point of the product. -/
theorem failure_pi_at (x : ∀ i, Y i) (hc : boundingNumber ≤ #{i | 𝓝 (x i) ≠ ⊤}) :
    ¬FullAt x ∧ ¬PartialAt x := by
  constructor
  · intro h
    refine (failure_cube hc).1 ⟨fun d ↦ ?_⟩
    obtain ⟨p, hp, he⟩ := cube_at x d
    exact h.restrict hp he
  intro h
  refine (failure_cube hc).2 ⟨fun d ↦ ?_⟩
  obtain ⟨p, hp, he⟩ := cube_at x d
  exact h.restrict hp he

end TopologyByExample.Alpha.Transversal.Grid
