/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import all TopologyByExample.OpenProblems.Resolved.NoSSpaces

/-!
# Hereditarily separable spaces under the Proper Forcing Axiom

Under the Proper Forcing Axiom every hereditarily separable regular space is Lindelöf, a theorem of
Todorčević which is formalised in the library. Such a space is then normal and countably
paracompact. Realcompact spaces, completely regular spaces and perfectly normal spaces are regular,
also without a separation axiom for points. This gives the consistency of the negations of five
existence statements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NoSSpaces

open SetTheory

variable {X : Type} [TopologicalSpace X]

/-- In a perfectly normal space the closure of a point misses each closed set that does not contain
the point, so the space is regular. -/
private theorem regular_of_perfectlyNormal [PerfectlyNormalSpace X] : RegularSpace X := by
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.mp hU
  have hd : Disjoint (closure {x}) Vᶜ := by
    refine disjoint_left.mpr fun y hy hyV ↦ ?_
    obtain ⟨S, hS, -, he⟩ := PerfectlyNormalSpace.closed_gdelta hV.isClosed_compl
    have : x ∈ Vᶜ := by
      rw [he]
      intro G hG
      obtain ⟨z, hz, rfl⟩ := mem_closure_iff.mp hy G (hS G hG)
        (mem_sInter.mp (he ▸ hyV) G hG)
      exact hz
    exact this hx
  obtain ⟨A, B, hA, hB, hxA, hVB, hAB⟩ :=
    normal_separation isClosed_closure hV.isClosed_compl hd
  refine ⟨Bᶜ, Filter.mem_of_superset (hA.mem_nhds (hxA (subset_closure rfl)))
    fun z hz hzB ↦ disjoint_left.mp hAB hz hzB, hB.isClosed_compl, ?_⟩
  exact (compl_subset_comm.mp hVB).trans hVU

/-- Under the Proper Forcing Axiom every hereditarily separable perfectly normal space is
Lindelöf. -/
public theorem op7079_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7079 := by
  rintro ⟨X, _, _, _, hn⟩
  have := regular_of_perfectlyNormal (X := X)
  exact hn (lindelof h)

/-- Under the Proper Forcing Axiom every hereditarily separable realcompact space is Lindelöf. -/
public theorem op7086_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7086 := by
  rintro ⟨X, _, _, _, hn⟩
  have := regular_of_realcompact (X := X)
  exact hn (lindelof h)

/-- Under the Proper Forcing Axiom every hereditarily separable regular space is countably
metacompact. -/
public theorem op8407_not (h : PFA) : ¬ FrontierMined.Curated100Frontier8407 := by
  rintro ⟨X, _, _, _, hn⟩
  have := countablyParacompact (X := X) h
  exact hn inferInstance

/-- Under the Proper Forcing Axiom every hereditarily separable completely regular space is
countably metacompact. -/
public theorem op7834_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7834 := by
  rintro ⟨X, _, _, _, hn⟩
  have := countablyParacompact (X := X) h
  exact hn inferInstance

/-- Under the Proper Forcing Axiom every hereditarily separable realcompact space is normal. -/
public theorem op7763_not (h : PFA) : ¬ FrontierMined.Curated100Frontier7763 := by
  rintro ⟨X, _, _, _, hn⟩
  have := regular_of_realcompact (X := X)
  have := lindelof (X := X) h
  exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved.NoSSpaces
