/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases

/-!
# Countable automorphism groups and isolated points

In an R₀ space all isolated points are clopen singletons.
Transpositions put them into a single orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] [R0Space X]

private theorem isolated_closed {x : X} (hx : IsOpen ({x} : Set X)) :
    IsClosed ({x} : Set X) := by
  have he : closure ({x} : Set X) = {x} := Subset.antisymm (fun _ h ↦
    (specializes_iff_mem_closure.mpr h).symm.mem_open hx (mem_singleton x)) subset_closure
  exact he ▸ isClosed_closure

/-- Any two isolated points can be exchanged in an R₀ space. -/
theorem exchange {x y : X} (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set X)) :
    ∃ e : X ≃ₜ X, e x = y := by
  classical
  let f := Equiv.swap x y
  have hc : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    by_cases he : z = x
    · subst z
      exact mem_of_superset (hx.mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hz)
    by_cases he' : z = y
    · subst z
      exact mem_of_superset (hy.mem_nhds (mem_singleton y)) (singleton_subset_iff.mpr hz)
    have hne : f z = z := Equiv.swap_apply_of_ne_of_ne he he'
    have hz' : z ∈ U := hne ▸ (show f z ∈ U from hz)
    refine mem_of_superset (inter_mem (hu.mem_nhds hz') (inter_mem
      ((isolated_closed hx).isOpen_compl.mem_nhds he)
      ((isolated_closed hy).isOpen_compl.mem_nhds he'))) fun w hw ↦ ?_
    change f w ∈ U
    exact (show f w = w from Equiv.swap_apply_of_ne_of_ne hw.2.1 hw.2.2).symm ▸ hw.1
  exact ⟨⟨f,hc,hc⟩,Equiv.swap_apply_left _ _⟩

/-- Countably many self-homeomorphisms force the isolated set to be countable. -/
theorem countable_isolated [h : CountableHomeomorphismGroup X] :
    {x : X | IsOpen ({x} : Set X)}.Countable := by
  have := h.out
  rcases eq_empty_or_nonempty {x : X | IsOpen ({x} : Set X)} with e | ⟨x,hx⟩
  · rw [e]
    exact countable_empty
  exact (countable_range fun f : X ≃ₜ X ↦ f x).mono fun _ hy ↦ exchange hx hy

/-- With dense isolated points, the isolated singletons are a countable π-base. -/
theorem piWeight_of_countable_homeo [CountableHomeomorphismGroup X]
    (hd : DenseIsolatedPoints X) : CountablePiWeight X := by
  refine CountablePiWeight.of_isolated countable_isolated fun U hu hn ↦ ?_
  obtain ⟨x,hx,he⟩ := dense_iff_inter_open.mp hd U hu hn
  exact ⟨x,he,hx,he⟩

end TopologyByExample.SpreadClosure
