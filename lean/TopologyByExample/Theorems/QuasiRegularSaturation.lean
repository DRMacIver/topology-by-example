/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingletonSaturations
public import TopologyByExample.Theorems.QuasiRegular

/-!
# Quasi-regularity and singleton saturations

In a quasi-regular space, if each singleton has saturation with
nonempty interior, then specialization is symmetric. First countable
almost P-spaces satisfy the saturation condition, as do almost P-spaces
with a σ-locally finite π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Nonempty interiors of singleton saturations force symmetry of
specialization in a quasi-regular space. -/
theorem QuasiRegularSpace.r0_of_saturations (hq : QuasiRegularSpace X)
    (hs : ∀ x : X, (interior (saturation ({x} : Set X))).Nonempty) : R0Space X where
  specializes_symm.symm x y hxy := by
    obtain ⟨V, -, ⟨z, hz⟩, hv⟩ := hq _ isOpen_interior (hs x)
    have sat : closure V ⊆ saturation ({x} : Set X) := hv.trans interior_subset
    have hx : x ∈ closure V := by
      obtain ⟨_, rfl, hm⟩ := mem_saturation_iff.mp (sat (subset_closure hz))
      exact closure_mono (singleton_subset_iff.mpr hz) hm
    have hy := closure_minimal (singleton_subset_iff.mpr hx) isClosed_closure hxy.mem_closure
    obtain ⟨_, rfl, hm⟩ := mem_saturation_iff.mp (sat hy)
    exact specializes_iff_mem_closure.mpr hm

namespace AlmostPSpace

/-- An almost P-space with a σ-locally finite π-base is R₀ if quasi-regular. -/
theorem r0_of_quasiRegular_piBase (h : AlmostPSpace X) (hq : QuasiRegularSpace X)
    (hb : SigmaLocallyFinitePiBase X) : R0Space X :=
  hq.r0_of_saturations (hb.almostP_iff.mp h)

variable [FirstCountableTopology X]

/-- The intersection of a countable neighbourhood base is a nonempty Gδ
and is contained in the saturation. -/
theorem interior_saturation (h : AlmostPSpace X) (x : X) :
    (interior (saturation ({x} : Set X))).Nonempty := by
  obtain ⟨B, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hi := h _ (IsGδ.iInter_of_isOpen fun n ↦ (ho n).2)
    ⟨x, mem_iInter.mpr fun n ↦ (ho n).1⟩
  refine hi.mono (interior_mono ?_)
  rintro y hy U ⟨hu, hx⟩
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (hu.mem_nhds (singleton_subset_iff.mp hx))
  exact hn (mem_iInter.mp hy n)

/-- A first countable quasi-regular almost P-space is R₀. -/
theorem r0_of_quasiRegular_firstCountable (h : AlmostPSpace X)
    (hq : QuasiRegularSpace X) : R0Space X :=
  hq.r0_of_saturations h.interior_saturation

/-- The singleton closures in a first countable R₀ almost P-space are open. -/
theorem partition_of_firstCountable [R0Space X] (h : AlmostPSpace X) :
    PartitionTopologySpace X := by
  refine PartitionTopologySpace.of_no_nowhereDense_singletons fun x hx ↦ ?_
  have hs : saturation ({x} : Set X) ⊆ closure {x} := by
    intro y hy
    obtain ⟨_, rfl, hm⟩ := mem_saturation_iff.mp hy
    exact (specializes_iff_mem_closure.mpr hm).symm.mem_closure
  exact ((h.interior_saturation x).mono (interior_mono hs)).ne_empty hx

end AlmostPSpace

end TopologyByExample
