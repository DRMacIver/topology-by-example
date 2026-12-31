/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadIntersections
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Density and countable dispersion sets

A countable set can be deleted before applying the countable intersection
test for density to a totally disconnected subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SpreadDensity

open Set Cardinals Topology
open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A space of countable spread with a countable dispersion set has density
at most the continuum. -/
theorem dispersion [CountableSpread X] [HasCountableDispersionSet X] : density X ≤ 𝔠 := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine of_countable_intersections fun S hn hi ↦ ?_
  by_contra! h
  have miss (x : X) : (S ∩ (closure {x})ᶜ).Nonempty := by
    obtain ⟨y, hy, hyx⟩ := not_subset.mp (h x)
    exact ⟨y, hy, hyx⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, hs⟩ := (hc.insert x).exists_eq_range (insert_nonempty _ _)
  let T := S ∩ Dᶜ
  have pair (U V : Set X) (hu : IsOpen U) (hv : IsOpen V)
      (hU : (S ∩ U).Nonempty) (hV : (S ∩ V).Nonempty) : (T ∩ (U ∩ V)).Nonempty := by
    obtain ⟨y, hy, hm⟩ := hi (fun n ↦ if n = 0 then U else
      if n = 1 then V else (closure {s (n - 2)})ᶜ)
      (fun _ ↦ by split_ifs <;> first | assumption | exact isClosed_closure.isOpen_compl)
      (fun _ ↦ by split_ifs <;> first | assumption | apply miss)
    refine ⟨y, ⟨hy, fun hdy ↦ ?_⟩, hm 0, hm 1⟩
    obtain ⟨n, rfl⟩ := show y ∈ range s from hs ▸ mem_insert_of_mem x hdy
    exact (show s n ∈ (closure {s n})ᶜ from hm (n + 2)) (subset_closure rfl)
  have ht : T.Subsingleton := hd T inter_subset_right fun U V hu hv _ hU hV ↦
    pair U V hu hv (hU.mono (inter_subset_inter inter_subset_left (Subset.refl _)))
      (hV.mono (inter_subset_inter inter_subset_left (Subset.refl _)))
  have hu : (S ∩ univ).Nonempty := ⟨x, hx, mem_univ _⟩
  obtain ⟨y, hy, _⟩ := pair _ _ isOpen_univ isOpen_univ hu hu
  obtain ⟨z, hz, hzy, _⟩ := pair _ _ isClosed_closure.isOpen_compl isOpen_univ (miss y) hu
  exact hzy (subset_closure (ht hz hy))

end TopologyByExample.SpreadDensity
