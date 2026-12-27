/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.TraceBounds
public import TopologyByExample.Theorems.NoetherianBase.TraceColors
public import TopologyByExample.Theorems.NoetherianBase.Compression

/-!
# Neighborhood minima for trace and regular open cardinalities

The trace size and the size of the regular open algebra can be minimised at
once inside any given neighborhood. At nonisolated points of the ambient space
the local regular open algebra is always infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


variable {X : Type} [TopologicalSpace X] {x : X} {U : Set X}

/-- Local minimum of a set function on regular open neighborhoods. -/
def atPoint (m : Set X → Cardinal.{0}) (x : X) :=
  sInf {κ | ∃ U, IsRegularOpen U ∧ x ∈ U ∧ m U = κ}

theorem atPoint_le (m : Set X → Cardinal.{0}) (hu : IsRegularOpen U) (hx : x ∈ U) :
    atPoint m x ≤ m U :=
  csInf_le (OrderBot.bddBelow _) ⟨U, hu, hx, rfl⟩

theorem atPoint_attained (m : Set X → Cardinal.{0}) (x : X) :
    ∃ U, IsRegularOpen U ∧ x ∈ U ∧ m U = atPoint m x :=
  csInf_mem (s := {κ | ∃ U, IsRegularOpen U ∧ x ∈ U ∧ m U = κ})
    ⟨_, univ, isRegularOpen_univ, mem_univ _, rfl⟩

namespace Decomposition

variable (G : Decomposition X) {κ μ : Cardinal.{0}} {F : Set (Set X)}

/-- Least number of cells meeting a regular open neighborhood of the point. -/
def traceAt (x : X) := atPoint (fun U ↦ #(G.trace U)) x

/-- Nonisolated points of fixed local trace size. -/
def level (κ : Cardinal.{0}) := {x | x ∉ isolated univ ∧ G.traceAt x = κ}

/-- A level further restricted to one local regular open cardinal. -/
def band (κ μ : Cardinal.{0}) := {x ∈ G.level κ | atPoint rho x = μ}

/-- A family restricted to fixed trace and regular open cardinals. -/
def restrict (F : Set (Set X)) (κ μ : Cardinal.{0}) :=
  {U ∈ F | #(G.trace U) = κ ∧ rho U = μ}

theorem traceAt_le (hu : IsRegularOpen U) (hx : x ∈ U) : G.traceAt x ≤ #(G.trace U) :=
  atPoint_le (fun V ↦ #(G.trace V)) hu hx

theorem restrict_outer (hf : Outer (G.band κ μ) F) :
    Outer (G.band κ μ) (G.restrict F κ μ) := by
  refine ⟨fun _ h ↦ hf.1 _ h.1, ?_⟩
  intro x hx U hxu hu
  obtain ⟨A, ha, hxa, ht⟩ := atPoint_attained (fun V ↦ #(G.trace V)) x
  obtain ⟨B, hb, hxb, hr⟩ := atPoint_attained rho x
  obtain ⟨D, hd, hxd, hs⟩ := hf.2 x hx (U ∩ (A ∩ B))
    ⟨hxu, hxa, hxb⟩ (hu.inter (ha.isOpen.inter hb.isOpen))
  refine ⟨D, ⟨hd, ?_, ?_⟩, hxd, hs.trans inter_subset_left⟩
  · rw [← hx.1.2]
    exact ((mk_le_mk_of_subset (G.trace_mono
      (hs.trans (inter_subset_right.trans inter_subset_left)))).trans_eq ht).antisymm
        (G.traceAt_le (hf.1 D hd) hxd)
  · rw [← hx.2]
    exact ((rho_mono (hs.trans (inter_subset_right.trans inter_subset_right))).trans_eq
      hr).antisymm (atPoint_le rho (hf.1 D hd) hxd)

theorem rich_band (κ μ : Cardinal.{0}) : Rich (G.band κ μ) μ := by
  rintro U hu ⟨x, hx, hb⟩
  exact hb.2.symm.trans_le (atPoint_le rho hu hx)

variable [RegularSpace X] [T1Space X]

theorem rich_level (κ : Cardinal.{0}) : Rich (G.level κ) (colorSize κ) := by
  rintro U hu ⟨x, hx, hn, he⟩
  have hi : U.Infinite := fun h ↦ hn
    ⟨mem_univ x, U, hx, hu.isOpen, h.inter_of_left _⟩
  exact max_le (infinite_rho hu.isOpen hi)
    ((power_le_power_left two_ne_zero (he.symm.trans_le (G.traceAt_le hu hx))).trans
      (G.power_trace_le hu))

theorem band_bound (h : (G.band κ μ).Nonempty) : colorSize κ ≤ μ := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨U, hu, hxu, he⟩ := atPoint_attained rho x
  exact (G.rich_level κ U hu ⟨x, hxu, hx.1⟩).trans_eq (he.trans hx.2)

end Decomposition


end TopologyByExample.NoetherianBase
