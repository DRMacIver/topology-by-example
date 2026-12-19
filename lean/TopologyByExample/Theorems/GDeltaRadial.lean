/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoradialSequences
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.PseudoradialSequences
import Mathlib.Tactic.TypeStar

/-!
# Pseudoradial spaces with Gδ closed sets

Singleton closures are Gδ sets, so a well-ordered net converging outside
a sequentially closed set has a countable cofinal sequence of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.GDeltaSpace

/-- A pseudoradial Gδ space is sequential. -/
theorem sequential {X : Type*} [TopologicalSpace X] [GDeltaSpace X] [RadialMore.Pseudo X] :
    SequentialSpace X := by
  have : R0Space X := r0
  constructor
  intro A ha
  apply RadialMore.Pseudo.out
  intro S _ _ _ hs x ht
  by_contra hx
  obtain ⟨U, ho, he⟩ := (GDeltaSpace.out (isClosed_closure (s := ({x} : Set X)))).eq_iInter_nat
  have hU (n) : x ∈ U n := mem_iInter.mp (he.subset (subset_closure rfl)) n
  choose b hb using fun n ↦ eventually_atTop.mp (ht ((ho n).mem_nhds (hU n)))
  have hc (i : S) : ∃ n, i < b n := by
    by_contra! hn
    have hy : i.val ∈ closure ({x} : Set X) :=
      he.symm.subset (mem_iInter.mpr fun n ↦ hb n i (hn n))
    have h : i.val ⤳ x := (specializes_iff_mem_closure.mpr hy).symm
    exact hx (ha (fun _ ↦ hs i.property) (tendsto_const_nhds.mono_right h))
  obtain ⟨s, -, htop⟩ := SequenceLimits.strictCofinal hc
  exact hx (ha (fun n ↦ hs (s n).property) (ht.comp htop))

end TopologyByExample.GDeltaSpace
