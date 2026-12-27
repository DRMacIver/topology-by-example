/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.SierpinskiRationals

/-!
# Countable subspaces with perfect closure

A countable nonempty subset of a metrizable space is a copy
of the rationals if its closure is perfect. This is useful when
density, rather than a direct description of neighbourhoods
in the subset, is what the construction provides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S : Set X}

/-- A preperfect subset has no isolated point in the induced topology. -/
theorem not_isOpen_singleton_of_preperfect (hs : Preperfect S) (x : S) :
    ¬IsOpen ({x} : Set S) := by
  intro ho
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have hx : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rw [he]; exact rfl
  obtain ⟨y, ⟨hy, hys⟩, hn⟩ :=
    preperfect_iff_nhds.mp hs x.val x.property U (hu.mem_nhds hx)
  have hy' : (⟨y, hys⟩ : S) ∈ Subtype.val ⁻¹' U := hy
  rw [he] at hy'
  exact hn (congrArg Subtype.val (mem_singleton_iff.mp hy'))

/-- In a metrizable space a nonempty countable subset with perfect
closure is homeomorphic to the rationals. -/
theorem nonempty_homeomorph_rat_of_perfect_closure [MetrizableSpace X] (hn : S.Nonempty)
    (hc : S.Countable) (hp : Perfect (closure S)) : Nonempty (S ≃ₜ ℚ) := by
  have := hn.to_subtype
  have := hc.to_subtype
  exact SierpinskiRationals.nonempty_homeomorph_rat
    (not_isOpen_singleton_of_preperfect (preperfect_iff_perfect_closure.mpr hp))

/-- In particular a countable subset whose closure is connected and
nondegenerate is homeomorphic to the rationals. -/
theorem nonempty_homeomorph_rat_of_preconnected_closure [MetrizableSpace X] (hc : S.Countable)
    (hp : IsPreconnected (closure S)) (ht : (closure S).Nontrivial) : Nonempty (S ≃ₜ ℚ) :=
  nonempty_homeomorph_rat_of_perfect_closure (closure_nonempty_iff.mp ht.nonempty) hc
    ⟨isClosed_closure, hp.preperfect_of_nontrivial ht⟩


/-- A continuous injection from a perfect space has preperfect range. -/
theorem preperfect_range_of_injective {A : Type*} [TopologicalSpace A] [PerfectSpace A]
    {f : A → X} (hf : Continuous f) (hi : Function.Injective f) : Preperfect (range f) := by
  rw [preperfect_iff_nhds]
  rintro _ ⟨x, rfl⟩ U hu
  obtain ⟨y, ⟨hy, _⟩, hn⟩ := preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := A))
    x (mem_univ _) _ (hf.continuousAt.preimage_mem_nhds hu)
  exact ⟨f y, ⟨hy, mem_range_self _⟩, hi.ne hn⟩

end TopologyByExample
