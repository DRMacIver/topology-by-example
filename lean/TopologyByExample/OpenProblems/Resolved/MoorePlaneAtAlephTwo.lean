/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
import TopologyByExample.Spaces.NiemytzkiOver
import TopologyByExample.Theorems.Develop

/-!
# A normal nonmetrizable Moore space at continuum ℵ₂

In Model 7a, Silver's theorem gives a Q-set of size ℵ₁. Restrict the
Niemytzki plane to this set on its boundary, keeping the open upper
half-plane. The restriction is normal and inherits a development. Its
uncountable closed discrete boundary precludes separable metrizability.

This gives the negative half of TBE-OP-0069 while retaining the specified
continuum. The consistency of the positive side remains open.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.MoorePlaneAtAlephTwo

open Set Topology TopologicalSpace Cardinal SetTheory SuslinLine

private theorem moore (A : Set ℝ) : IsMooreSpace (NiemytzkiOver A) := by
  have : Develop.Developable Niemytzki := Develop.niemytzki
  have h : Develop.Developable (NiemytzkiOver A) := Develop.embedding IsEmbedding.subtypeVal
  obtain ⟨V, hopen, hstar⟩ := h.out
  refine ⟨inferInstance, inferInstance, fun n ↦ range (V n), ?_, ?_⟩
  · intro n
    refine ⟨forall_mem_range.mpr fun c ↦ (hopen n c).1, eq_univ_of_forall ?_⟩
    exact fun x ↦ mem_sUnion.mpr ⟨V n x, mem_range_self x, (hopen n x).2⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := hstar x U (hU.mem_nhds hx)
    refine ⟨n, sUnion_subset ?_⟩
    rintro _ ⟨⟨c, rfl⟩, hc⟩
    exact hn c hc

private theorem nonmetrizable {A : Set ℝ} (hA : #A = ℵ₁) :
    ¬ MetrizableSpace (NiemytzkiOver A) := by
  intro hm
  let _ := metrizableSpaceMetric (NiemytzkiOver A)
  have hc := (NiemytzkiOver.isClosed_axisOver (A := A)).isLindelof.countable_of_isDiscrete
    NiemytzkiOver.isDiscrete_axisOver
  have hc' := le_aleph0_iff_set_countable.mpr hc
  rw [NiemytzkiOver.mk_axisOver, hA] at hc'
  exact aleph0_lt_aleph_one.not_ge hc'

/-- Model 7a gives a separable counterexample at the specified value of the continuum. -/
public theorem counterexample
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    continuum.{0} = aleph 2 ∧ ∃ (X : Type) (_ : TopologicalSpace X),
      SeparableSpace X ∧ IsMooreSpace X ∧ NormalSpace X ∧ ¬ MetrizableSpace X := by
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp
    (mk_real ▸ aleph_one_le_continuum : ℵ₁ ≤ #ℝ)
  have hQ : IsRealQSet A := fun _ hS ↦
    GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch h.2.1 h.2.2.1 hA.le hS
  exact ⟨h.2.2.2, NiemytzkiOver A, inferInstance, inferInstance, moore A,
    NiemytzkiOver.normalSpace hQ, nonmetrizable hA⟩

/-- TBE-OP-0069, negative half. The counterexample concerns the Moore space conjunct. -/
public theorem not_tall_nmsc
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    ¬ SetTheoreticFlagship.TallNmscContinuumAlephTwo := by
  obtain ⟨_, X, _, _, hM, hN, hn⟩ := counterexample h
  exact fun hP ↦ hn (hP.2 X hM hN)

assert_standard_axioms counterexample
assert_standard_axioms not_tall_nmsc

end TopologyByExample.OpenProblems.Resolved.MoorePlaneAtAlephTwo
