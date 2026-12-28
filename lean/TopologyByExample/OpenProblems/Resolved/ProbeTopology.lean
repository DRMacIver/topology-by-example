/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeSequence
public import TopologyByExample.OpenProblems.Resolved.ProbePressure
public import TopologyByExample.OpenProblems.Resolved.ProbeEscape

/-!
# No coarser Hausdorff zero-dimensional group topology

Any continuous injection into a Hausdorff group separates the identity
from a fixed central generator. Continuity of the commutator then
forces a bounded neighbourhood on the lattice rows. In a zero-dimensional
target this would contain a clopen neighbourhood of zero, which is
impossible in the lattice.

The construction uses the Heisenberg strategy of Dikranjan and
Megrelishvili, *Minimality Conditions in Topological Groups*, Example
8.30. The new choice of row, column and central groups provides
sequential completeness and answers Question 8.28(a).

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

open scoped commutatorElement

/-- The constructed group admits no continuous injective homomorphism
into a Hausdorff zero-dimensional topological group. -/
theorem no_injection {M : Type} [Group M] [TopologicalSpace M] [IsTopologicalGroup M]
    [T2Space M] [ZeroDimensionalSpace M] (φ : G →* M) (hi : Injective φ)
    (hc : Continuous φ) : False := by
  let z : Z := Finsupp.single I.leaf 1
  have hz : z ≠ 0 := by simp [z]
  have hn : (1 : M) ≠ φ (central z) := by
    intro h
    exact hz (congrArg G.z (hi (h.symm.trans (map_one φ).symm)))
  obtain ⟨U, V, hu, hv, h1, hzv, hdis⟩ := t2_separation hn
  let c := fun p : M × F ↦ ⁅p.1, φ (col p.2)⁆
  have hcomm : Continuous c := by
    have ha : Continuous (fun p : M × F ↦ φ (col p.2)) :=
      (hc.comp col_cont).comp continuous_snd
    exact (((continuous_fst.mul ha).mul continuous_fst.inv).mul ha.inv)
  have hm : c ⁻¹' U ∈ 𝓝 (1, 0) := by
    apply (hu.preimage hcomm).mem_nhds
    change ⁅(1 : M), φ (col 0)⁆ ∈ U
    rw [commutatorElement_one_left]
    exact h1
  obtain ⟨S, hs, T, ht, hst⟩ := mem_nhds_prod_iff.mp hm
  obtain ⟨W, hw, ho, h0⟩ := mem_nhds_iff.mp ht
  obtain ⟨R, hR⟩ := pressure (hv.preimage (hc.comp central_cont)) (z := z) hzv ho h0
  obtain ⟨A, ha, ha1, has⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace M)).mem_nhds_iff.mp hs
  have he : (0 : E) ∈ (φ ∘ row) ⁻¹' A := by
    change φ 1 ∈ A
    rwa [map_one]
  obtain ⟨x, hx, hxR⟩ := unbounded_clopen ((show IsClopen A from ha).preimage
    (hc.comp row_cont)) he R
  obtain ⟨y, hy, hxy⟩ := hR x hxR
  have hom : ⁅φ (row x), φ (col y)⁆ ∈ U :=
    @hst (φ (row x), y) ⟨has hx, hw hy⟩
  rw [← map_commutatorElement, comm_pair] at hom
  exact disjoint_left.mp hdis hom hxy

/-- TBE-OP-2439. The answer to Question 8.28(a) is negative in ZFC. -/
theorem op2439 :
    ¬ RecentProgress3Part1.TotallyDisconnectedSeqCompleteGroupHasCoarserZeroDimTopology := by
  intro h
  obtain ⟨t, hle, ht, h2, hz⟩ := h G seq_complete trivial_quasi
  exact @no_injection G _ t ht h2 hz (MonoidHom.id G) injective_id (continuous_id_iff_le.mpr hle)

end TopologyByExample.OpenProblems.Resolved.Probe
