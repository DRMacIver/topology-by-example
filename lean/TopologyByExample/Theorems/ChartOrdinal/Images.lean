/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Uniform
public import TopologyByExample.Theorems.FunctionallyCountable
import Mathlib.Topology.UrysohnsLemma

/-!
# Real functions when uncountable closed sets intersect

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open UniformSpace
open scoped Uniformity

variable {X Y : Type*} [TopologicalSpace X] [T1Space X] [Uncountable X]

/-- A continuous map into a separated uniform space with a countable
uniformity base is constant off a countable set. -/
theorem ClosedIntersection.constant (h : ClosedIntersection X)
    [UniformSpace Y] [T0Space Y] [IsCountablyGenerated (𝓤 Y)]
    {f : X → Y} (hf : Continuous f) : ∃ y, {x | f x ≠ y}.Countable := by
  obtain ⟨V,hv⟩ := (𝓤 Y).exists_antitone_basis
  choose D hd he using fun n ↦ h.uniform hf (hv.mem n)
  have hc := countable_iUnion hd
  obtain ⟨a, -, ha⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨f a, hc.mono ?_⟩
  intro x hx
  by_contra hn
  exact hx (eq_of_uniformity_basis hv.toHasBasis fun {n} _ ↦ he n x
    (fun h ↦ hn (mem_iUnion.mpr ⟨n,h⟩)) a (fun h ↦ ha (mem_iUnion.mpr ⟨n,h⟩)))

/-- On a normal uncountable T₁ space, intersection of all uncountable
closed pairs is equivalent to every continuous real function being
constant off a countable set. -/
theorem closedIntersection_iff [NormalSpace X] :
    ClosedIntersection X ↔ ∀ f : X → ℝ, Continuous f → ∃ y, {x | f x ≠ y}.Countable := by
  refine ⟨fun h _ hf ↦ h.constant hf, fun h A B ha hb hA hB ↦ ?_⟩
  by_contra hn
  obtain ⟨f,h0,h1,-⟩ := exists_continuous_zero_one_of_isClosed ha hb
    (disjoint_left.mpr fun x hx hy ↦ hn ⟨x,hx,hy⟩)
  obtain ⟨y,hy⟩ := h f f.continuous
  rcases eq_or_ne y 0 with rfl | hne
  · exact hB (hy.mono fun x hx ↦ (h1 hx).trans_ne one_ne_zero)
  exact hA (hy.mono fun x hx ↦ (h0 hx).trans_ne hne.symm)

/-- In particular all continuous real images are countable. -/
theorem ClosedIntersection.functionally_countable (h : ClosedIntersection X) :
    FunctionallyCountable X := by
  intro f hf
  obtain ⟨y,hc⟩ := h.constant hf
  refine ((hc.image f).insert y).mono ?_
  rintro _ ⟨x,rfl⟩
  rcases eq_or_ne (f x) y with h | h
  · exact Or.inl h
  exact Or.inr ⟨x,h,rfl⟩

end TopologyByExample.ChartOrdinal
