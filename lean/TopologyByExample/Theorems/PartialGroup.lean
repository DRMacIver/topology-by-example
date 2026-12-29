/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLocal
public import TopologyByExample.Theorems.FiniteDownsets
import Mathlib.Topology.NhdsKer
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.CoveringClosures

/-!
# The compact-open group of the space of partial labels

A finite labelling has only finitely many restrictions. This property of
point closures passes through the quotient covering, and the corresponding
open principal upper sets give a basis on the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PartialLabels

variable {G : Type*}

/-- A restriction of a partial labelling is determined by the set of indices retained. -/
theorem finite_closure_of_finite {a : Total G} (ha : {n | a.val n ≠ none}.Finite) :
    (closure {a}).Finite := by
  let D (x : Total G) := {n | x.val n ≠ none}
  have agree {x : Total G} (hx : x ∈ closure {a}) {n : ℕ} (hn : n ∈ D x) :
      x.val n = a.val n := by
    obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.mp hn
    have h : a.val n = some b :=
      (specializes_iff_mem_closure.mpr hx).mem_open (open_slice n b) hb
    exact hb.trans h.symm
  refine ha.powerset.of_injOn (f := D) ?_ ?_
  · intro x hx n hn
    change a.val n ≠ none
    rw [← agree hx hn]
    exact hn
  intro x hx y hy hxy
  apply Total.ext
  funext n
  by_cases hn : n ∈ D x
  · exact (agree hx hn).trans (agree hy (hxy ▸ hn)).symm
  have hn' : n ∉ D y := hxy ▸ hn
  exact (not_not.mp hn).trans (not_not.mp hn').symm

variable [Group G]

/-- Finite restrictions supply a basis of open principal upper sets whose
generators have finite closure in the orbit space. -/
theorem basis_finite (x : Space G) (U : Set (Space G)) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ a ∈ U, x ⤳ a ∧ IsOpen (saturation {a}) ∧ (closure {a}).Finite := by
  obtain ⟨b, rfl⟩ := quotient_covering.surjective x
  have h := (quotient_covering (G := G)).continuous
  obtain ⟨a, ha, hf, hs, ho⟩ :=
    exists_finite_restriction b ((hU.preimage h).mem_nhds hx)
  refine ⟨project a, ha, hs.map h, ?_,
    quotient_covering.isCoveringMap.finite_closure (finite_closure_of_finite hf)⟩
  rw [saturation, ← nhdsKer_def]
  exact open_project_nhdsKer ho

/-- The compact-open topology makes the homeomorphism group of the space
of partial labels a topological group. -/
theorem compactOpen : CompactOpenHomeoGroup (Space G) :=
  compactOpen_of_finite_downsets basis_finite

end TopologyByExample.PartialLabels
