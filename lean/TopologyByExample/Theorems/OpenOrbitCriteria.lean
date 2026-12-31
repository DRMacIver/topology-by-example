/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.NoetherianSpace
import TopologyByExample.Theorems.PseudoProperties
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Open homeomorphism orbits and specialisation

Each orbit contains a minimal point for specialisation if singleton closures are
compact. In a Noetherian space each orbit meets an irreducible open set.
Homeomorphisms then transfer the corresponding local property to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenOrbitsSpace

variable {X : Type*} [TopologicalSpace X]

private theorem exists_minimal_point [CompactSpace X] [Nonempty X] :
    ∃ x : X, ∀ y : X, x ⤳ y → y ⤳ x := by
  obtain ⟨F, -, ⟨x, hx⟩, hf, hmin⟩ :=
    isClosed_univ.exists_minimal_nonempty_closed_subset (univ_nonempty : (univ : Set X).Nonempty)
  refine ⟨x, fun y hy ↦ specializes_iff_mem_closure.mpr ?_⟩
  have hs := closure_minimal (singleton_subset_iff.mpr (hy.mem_closed hf hx)) hf
  exact (hmin _ hs ⟨y, subset_closure rfl⟩ isClosed_closure).symm.subset hx

variable [OpenOrbitsSpace X]

private theorem r0_of_compact_singleton_closures
    (h : ∀ x : X, IsCompact (closure ({x} : Set X))) : R0Space X := by
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  let K := closure ({x} : Set X)
  have : CompactSpace K := isCompact_iff_compactSpace.mp (h x)
  have : Nonempty K := ⟨⟨x, subset_closure rfl⟩⟩
  obtain ⟨p, hp⟩ := exists_minimal_point (X := K)
  have hxp : x ⤳ (p : X) := specializes_iff_mem_closure.mpr p.property
  obtain ⟨e, he⟩ := hxp.mem_open (OpenOrbitsSpace.out (p : X)) ⟨Homeomorph.refl X, rfl⟩
  have hpe : e.symm x = (p : X) := e.symm_apply_eq.mpr he.symm
  have hpy : (p : X) ⤳ e.symm y := by
    simpa only [hpe] using hxy.map e.symm.continuous
  let q : K := ⟨e.symm y, hpy.mem_closed isClosed_closure p.property⟩
  have hqp : (q : X) ⤳ (p : X) :=
    (subtype_specializes_iff q p).mp (hp q ((subtype_specializes_iff p q).mpr hpy))
  simpa only [q, e.apply_symm_apply, he] using hqp.map e.continuous

/-- An ω-bounded space with open orbits is R₀. -/
theorem r0_of_omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) : R0Space X :=
  r0_of_compact_singleton_closures fun x ↦ h _ (countable_singleton x)

private theorem partition_of_discrete_cover [BaireSpace X] [SigmaDiscreteSpace X] :
    PartitionTopologySpace X := by
  obtain ⟨D, hc, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have hdense : Dense (⋃ n, interior (closure (D n))) := by
    apply dense_iUnion_interior_of_closed (fun _ ↦ isClosed_closure)
    exact eq_univ_of_subset (iUnion_mono fun _ ↦ subset_closure) hc
  constructor
  intro U hu
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  have hop := OpenOrbitsSpace.out x
  obtain ⟨y, hy, hi⟩ := hdense.inter_open_nonempty _ hop ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  obtain ⟨_, ⟨⟨e, rfl⟩, hei⟩, hed⟩ := mem_closure_iff.mp (interior_subset hn) _
    (hop.inter isOpen_interior) ⟨hy, hn⟩
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) _ hed
  have hsmall : V ∩ interior (closure (D n)) ⊆ closure ({e x} : Set X) := by
    rw [← he]
    exact fun _ hz ↦ hv.inter_closure ⟨hz.1, interior_subset hz.2⟩
  have hec : e x ∈ interior (closure ({e x} : Set X)) :=
    interior_maximal hsmall (hv.inter isOpen_interior) ⟨(he.symm.subset rfl).1, hei⟩
  have hxc : x ∈ interior (closure ({x} : Set X)) := by
    simpa only [e.symm.image_interior, e.symm.image_closure, image_singleton,
      e.symm_apply_apply] using mem_image_of_mem e.symm hec
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp hxc)
    (closure_minimal (singleton_subset_iff.mpr hx) hu.isClosed_compl)

/-- In a σ-discrete Baire space with open orbits arbitrary intersections of open sets are open. -/
theorem alexandrov_of_baire_sigmaDiscrete [BaireSpace X] [SigmaDiscreteSpace X] :
    AlexandrovDiscrete X := by
  have : PartitionTopologySpace X := partition_of_discrete_cover
  exact PartitionTopologySpace.alexandrov

/-- Specialisation is symmetric in any σ-discrete Baire space with open orbits. -/
theorem r0_of_baire_sigmaDiscrete [BaireSpace X] [SigmaDiscreteSpace X] : R0Space X := by
  have : PartitionTopologySpace X := partition_of_discrete_cover
  have : RegularSpace X := PartitionTopologySpace.regular
  infer_instance

private theorem irreducible_open_nhds [NoetherianSpace X] (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ IsPreirreducible V := by
  have hi := (isIrreducible_irreducibleComponent (x := x)).2
  obtain ⟨V, hv, ⟨y, hy⟩, hvc⟩ :=
    NoetherianSpace.exists_isOpen_nonempty_subset_irreducibleComponent _
      (irreducibleComponent_mem_irreducibleComponents x)
  obtain ⟨_, -, ⟨e, rfl⟩, he⟩ := hi _ V (OpenOrbitsSpace.out x) hv
    ⟨x, mem_irreducibleComponent, Homeomorph.refl X, rfl⟩ ⟨y, hvc hy, hy⟩
  exact ⟨e ⁻¹' V, hv.preimage e.continuous, he, (hi.open_subset hv hvc).preimage e.isOpenEmbedding⟩

/-- Noetherian spaces with open orbits are extremally disconnected. -/
theorem extremallyDisconnected_of_noetherian [NoetherianSpace X] :
    ExtremallyDisconnected X := by
  refine ⟨fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hi⟩ := irreducible_open_nhds x
  refine ⟨V, ?_, hv, hxv⟩
  intro y hy
  refine mem_closure_iff.mpr fun W hw hyw ↦ ?_
  obtain ⟨z, -, hz⟩ := hi W U hw hu ⟨y, hy, hyw⟩ (mem_closure_iff.mp hx V hv hxv)
  exact ⟨z, hz⟩

/-- With only countably many clopen sets, an open orbit partition must be finite. -/
theorem finite_of_countablyManyClopenSets [CountablyManyClopenSets X] :
    FinitelyManyOrbitsSpace X := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  have hq : IsLocallyConstant q := by
    refine (IsLocallyConstant.iff_exists_open q).mpr fun x ↦
      ⟨_, OpenOrbitsSpace.out x, ⟨Homeomorph.refl X, rfl⟩, ?_⟩
    exact fun _ hy ↦ (Quotient.sound hy).symm
  exact ⟨CountablyManyClopenSets.finite_of_surjective hq Quotient.mk_surjective⟩

end TopologyByExample.OpenOrbitsSpace
