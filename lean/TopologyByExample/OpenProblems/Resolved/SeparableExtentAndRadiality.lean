/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
import TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsCH

/-!
# Two examples with countable cellularity

The Niemytzki plane over an uncountable Q-set is normal with uncountable extent,
and a countable dense set meets every nonempty open member of any cover.
The Nyikos–Bella compactum supplies the radial example under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SeparableExtentAndRadiality

open SuslinLine SetTheory

/-- Model 7a supplies the example in TBE-OP-1374. -/
public theorem op1374 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    GeneralAndOrdered.BonanzingaMatveevNormalStarLindelofUncountableExtent := by
  obtain ⟨A, hQ, ha⟩ := Solutions.NiemytzkiQSet.exists_qSet h
  refine ⟨NiemytzkiOver A, inferInstance, NiemytzkiOver.normalSpace hQ, inferInstance, ?_, ?_⟩
  · obtain ⟨D, hD, hd⟩ := exists_countable_dense (NiemytzkiOver A)
    intro S ho hs
    refine ⟨D, hD, eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ S by rw [hs]; trivial)
    obtain ⟨y, hy, hyD⟩ := mem_closure_iff.mp (hd x) U (ho U hu) hx
    exact mem_sUnion.mpr ⟨U, ⟨hu, y, hyD, hy⟩, hx⟩
  · refine aleph0_lt_aleph_one.trans_le (le_csSup ⟨#(NiemytzkiOver A), ?_⟩
      ⟨_, NiemytzkiOver.isClosed_axisOver, NiemytzkiOver.isDiscrete_axisOver,
        (NiemytzkiOver.mk_axisOver (A := A)).trans ha⟩)
    rintro _ ⟨D, -, -, rfl⟩
    exact mk_set_le D

/-- The stronger compact example for TBE-OP-4820 also gives TBE-OP-3080 under CH. -/
public theorem op3080 (h : continuum.{0} = ℵ₁) :
    PearlTopologyProceedings2.ArhangelskiiS13P5HausdorffCccRadialNotFrechetZfc := by
  obtain ⟨X, t, -, ht, hccc, hf, hr⟩ := QueryEngineHalfAwardsCH.tbe_op_4820 h
  refine ⟨X, t, ht, csSup_le' ?_, hr, hf⟩
  rintro _ ⟨S, ho, hd, rfl⟩
  exact le_aleph0_iff_set_countable.mpr (hccc S ho hd)

end TopologyByExample.OpenProblems.Resolved.SeparableExtentAndRadiality
