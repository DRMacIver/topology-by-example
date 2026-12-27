/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPlan

/-!
# Activating an additional coordinate

The master equation separates distinct matched pairs at their
source projections. Realise the vertical equations one at a time
over clopen sets avoiding the projections already treated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)
  [ZeroDimensionalSpace M] [T1Space M]

open Vertical

theorem activate (i : B) (K : Finset (D × E)) (f : (master P.c).Move)
    (h : P.root.Fits f K) : ∃ g, (P.side i).Fits g K := by
  classical
  induction K using Finset.induction_on with
  | empty => exact ⟨(P.side i).start, fun p hp ↦ False.elim (Finset.notMem_empty p hp)⟩
  | @insert p K hn ih =>
    have hk : P.root.Fits f K := fun q hq ↦ h q (Finset.mem_insert_of_mem hq)
    obtain ⟨g, hg⟩ := ih hk
    let m := (P.d p.1).1
    have hm : m ∉ P.sources K := by
      rintro ⟨q, hq, he⟩
      have ha : q.1 = p.1 := P.injD he
      have hb : q.2 = p.2 := P.injE <| (P.root_hit hk q hq).symm.trans
        ((congrArg f.map he).trans (P.root_hit h p (Finset.mem_insert_self _ _)))
      exact hn (Prod.ext ha hb ▸ hq)
    obtain ⟨U, ⟨hu, hm'⟩, hs⟩ := (nhds_basis_isClopen m).mem_iff.mp
      ((P.finite_sources K).isClosed.isOpen_compl.mem_nhds hm)
    let v : (vertical T (P.u i)).Move := g
    let z := (m, (P.d p.1).2 i)
    have hz : (v.map z).2 ∈ (P.u i).H := (core v z).mpr (P.srcAt _ _)
    obtain ⟨w, hw, hout⟩ :=
      correction T (P.u i) hu ((P.rich i).global _ hz _ (P.dstAt i p.2))
    refine ⟨post v w, fun q hq ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq
    · have he := hw m hm'
      change w.map (z.1, (v.map z).2) = (z.1, _) at he
      rw [← fst v z, Prod.mk.eta, fst v z] at he
      exact he
    exact (kept v w hs hout (show ((P.d q.1).1, (P.d q.1).2 i) ∈ Prod.fst ⁻¹' P.sources K
      from P.source_mem hq)).trans (P.side_hit i hg q hq)

end Plan

end TopologyByExample.MartinPower
