/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiPartition
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Group structures and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A homogeneous partition space is a product of a discrete and an indiscrete space. -/
theorem group_of_partition [PartitionTopologySpace X] [HomogeneousSpace X] (h : ¬ IsEmpty X) :
    AdmitsTopologicalGroupStructure X := by
  classical
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  let B (q : SeparationQuotient X) := {z : X // mk z = q}
  let F := WithTopology (B (mk x)) ⊤
  have : IndiscreteTopology F := by infer_instance
  have : Nonempty F := ⟨(WithTopology.equiv _ _).symm ⟨x, rfl⟩⟩
  have step (q : SeparationQuotient X) : Nonempty (B q ≃ F) := by
    obtain ⟨y, rfl⟩ := surjective_mk q
    obtain ⟨e, he⟩ := HomogeneousSpace.out y x
    refine ⟨Equiv.trans ?_ (WithTopology.equiv _ _).symm⟩
    refine e.toEquiv.subtypeEquiv fun z ↦ ?_
    rw [← he, mk_eq_mk, mk_eq_mk]
    exact ⟨fun hz ↦ hz.map e.continuous, fun hz ↦ by simpa using hz.map e.symm.continuous⟩
  let f := (Equiv.sigmaFiberEquiv (mk : X → SeparationQuotient X)).symm.trans
    (Equiv.sigmaEquivProdOfEquiv fun q ↦ Classical.choice (step q))
  have hf (z : X) : (f z).1 = mk z := rfl
  have hi : Continuous f.symm := by
    rw [isInducing_mk.continuous_iff]
    have he : mk ∘ f.symm = Prod.fst := by
      ext z
      rw [Function.comp_apply, ← hf, f.apply_symm_apply]
    rw [he]
    exact continuous_fst
  let e : X ≃ₜ SeparationQuotient X × F :=
    ⟨f, continuous_mk.prodMk continuous_of_indiscreteTopology, hi⟩
  have := PartitionTopologySpace.regular (X := X)
  have := PartitionTopologySpace.alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : Nonempty (SeparationQuotient X) := ⟨mk x⟩
  have : AdmitsTopologicalGroupStructure (SeparationQuotient X) :=
    discrete_nonempty_admitsTopologicalGroupStructure
  have : AdmitsTopologicalGroupStructure F := indiscrete_nonempty_admitsTopologicalGroupStructure
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
    PolishSpaces.prod_admitsTopologicalGroupStructure

/-- Translate a local π-base to a neighbourhood basis in a topological group. -/
theorem first_of_group_pi [h : AdmitsTopologicalGroupStructure X] [CountablePiCharacter X] :
    FirstCountableTopology X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out (1 : X)
  have := hc.to_subtype
  choose a ha using fun V : B ↦ (ho V V.property).2
  constructor
  intro x
  let W (V : B) := (fun y ↦ x * ((a V)⁻¹ * y)) '' V.val
  suffices hh : (𝓝 x).HasBasis (fun _ : B ↦ True) W from hh.isCountablyGenerated
  apply hasBasis_iff.mpr
  intro U
  constructor
  · intro hu
    have hf : Continuous (fun p : X × X ↦ x * (p.1⁻¹ * p.2)) :=
      continuous_const.mul (continuous_fst.inv.mul continuous_snd)
    have hm := hf.continuousAt (x := ((1 : X), 1)) |>.preimage_mem_nhds
      (t := U) (by simpa using hu)
    obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp hm
    obtain ⟨R, hr, hro, hr1⟩ := mem_nhds_iff.mp (inter_mem hp hq)
    obtain ⟨V, hv, hs⟩ := hb R hro hr1
    refine ⟨⟨V, hv⟩, trivial, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hpq (mk_mem_prod (hr (hs (ha ⟨V, hv⟩))).1 (hr (hs hy)).2)
  · rintro ⟨V, -, hs⟩
    have hop : IsOpen (W V) :=
      ((isOpenMap_mul_left x).comp (isOpenMap_mul_left (a V)⁻¹)) _ (ho _ V.property).1
    exact mem_of_superset (hop.mem_nhds ⟨a V, ha V, by simp⟩) hs

end TopologyByExample
