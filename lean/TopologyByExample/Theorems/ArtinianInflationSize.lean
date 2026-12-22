/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalProperties

/-!
# Local sizes and bases of spaces with indiscrete fibres

A neighbourhood contains the entire fibre of its centre. Conversely, a
small neighbourhood in the base lifts to a small neighbourhood whenever
the fibres satisfy the corresponding cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable (h : IndiscreteFibres m p)

include h

/-- An onto inducing map is open. -/
theorem openMap : IsOpenMap p :=
  h.inducing.isOpenMap (h.surjective.range_eq.symm ▸ isOpen_univ)

/-- A fibre is finite exactly when its prescribed size is finite. -/
theorem finite_fibre (x : X) : (p ⁻¹' {x}).Finite ↔ m x < ℵ₀ := by
  rw [← h.size, mk_lt_aleph0_iff]
  exact finite_coe_iff.symm

/-- A fibre is countable exactly when its prescribed size is countable. -/
theorem countable_fibre (x : X) : (p ⁻¹' {x}).Countable ↔ m x ≤ ℵ₀ := by
  rw [← h.size, mk_le_aleph0_iff]
  exact countable_coe_iff.symm

/-- Every neighbourhood contains its centre's fibre. -/
theorem fibre_subset {U : Set Y} {y : Y} (hU : U ∈ 𝓝 y) :
    p ⁻¹' {p y} ⊆ U := by
  intro z hz
  exact mem_of_mem_nhds ((h.inducing.inseparable_iff.mp
    (Inseparable.of_eq (show p z = p y from hz))).specializes hU)

/-- Local finiteness is tested on the base and the fibres. -/
theorem locallyFinite_iff :
    LocallyFiniteSpace Y ↔ LocallyFiniteSpace X ∧ ∀ x, m x < ℵ₀ := by
  constructor
  · intro hy
    constructor
    · refine ⟨fun x ↦ ?_⟩
      obtain ⟨y, rfl⟩ := h.surjective x
      obtain ⟨U, hu, hf⟩ := hy.out y
      exact ⟨_, h.openMap.image_mem_nhds hu, hf.image _⟩
    intro x
    obtain ⟨y, rfl⟩ := h.surjective x
    obtain ⟨U, hu, hf⟩ := hy.out y
    exact (h.finite_fibre _).mp (hf.subset (h.fibre_subset hu))
  rintro ⟨hx, hf⟩
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨U, hu, hU⟩ := hx.out (p y)
  refine ⟨_, h.inducing.continuous.continuousAt.preimage_mem_nhds hu, ?_⟩
  rw [← biUnion_of_singleton U, preimage_iUnion₂]
  exact hU.biUnion fun x _ ↦ (h.finite_fibre x).mpr (hf _)

/-- Local countability is tested on the base and the fibres. -/
theorem locallyCountable_iff :
    LocallyCountableSpace Y ↔ LocallyCountableSpace X ∧ ∀ x, m x ≤ ℵ₀ := by
  constructor
  · intro hy
    constructor
    · refine ⟨fun x ↦ ?_⟩
      obtain ⟨y, rfl⟩ := h.surjective x
      obtain ⟨U, hu, hf⟩ := hy.out y
      exact ⟨_, h.openMap.image_mem_nhds hu, hf.image _⟩
    intro x
    obtain ⟨y, rfl⟩ := h.surjective x
    obtain ⟨U, hu, hf⟩ := hy.out y
    exact (h.countable_fibre _).mp (hf.mono (h.fibre_subset hu))
  rintro ⟨hx, hf⟩
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨U, hu, hU⟩ := hx.out (p y)
  refine ⟨_, h.inducing.continuous.continuousAt.preimage_mem_nhds hu, ?_⟩
  rw [← biUnion_of_singleton U, preimage_iUnion₂]
  exact hU.biUnion fun x _ ↦ (h.countable_fibre x).mpr (hf _)

/-- The local size tests on the base and its fibres. -/
theorem local_sizes :
    (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X ∧ ∀ x, m x < ℵ₀) ∧
      (LocallyCountableSpace Y ↔ LocallyCountableSpace X ∧ ∀ x, m x ≤ ℵ₀) :=
  ⟨h.locallyFinite_iff, h.locallyCountable_iff⟩

private theorem minimal {x : X} {y : Y} (hy : p y = x) {U : Set Y}
    (ho : IsOpen U) (hu : y ∈ U) : p ⁻¹' nhdsKer {x} ⊆ U :=
  fun _ hz ↦ (h.inducing.specializes_iff.mp
    (mem_nhdsKer_singleton.mp (hy.symm ▸ (show _ ∈ nhdsKer {x} from hz)))).mem_open ho hu

variable [AlexandrovDiscrete X]

/-- The preimages of the least neighbourhoods form a basis. -/
theorem basis : IsTopologicalBasis (range fun x ↦ p ⁻¹' nhdsKer {x}) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨x, rfl⟩
    exact isOpen_nhdsKer.preimage h.inducing.continuous
  intro y U hy ho
  exact ⟨_, mem_range_self (p y), subset_nhdsKer (mem_singleton _), h.minimal rfl ho hy⟩

variable [T0Space X]

/-- Every basis has at least as many members as the base space has points. -/
theorem basis_bound {B : Set (Set Y)} (hb : IsTopologicalBasis B) : #X ≤ #B := by
  have hB (x : X) : p ⁻¹' nhdsKer {x} ∈ B := by
    obtain ⟨y, rfl⟩ := h.surjective x
    obtain ⟨U, hu, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ p ⁻¹' nhdsKer {p y} from subset_nhdsKer (mem_singleton _))
      (isOpen_nhdsKer.preimage h.inducing.continuous)
    exact hs.antisymm (h.minimal rfl (hb.isOpen hu) hy) ▸ hu
  apply mk_le_of_injective (f := fun x ↦ (⟨p ⁻¹' nhdsKer {x}, hB x⟩ : B))
  intro x z e
  have he := h.surjective.preimage_injective (congrArg Subtype.val e)
  apply Inseparable.eq
  exact (mem_nhdsKer_singleton.mp (he ▸ subset_nhdsKer (mem_singleton x))).antisymm
    (mem_nhdsKer_singleton.mp (he.symm ▸ subset_nhdsKer (mem_singleton z)))

/-- Weight at most the continuum is detected on the base. -/
theorem weight_iff : WeightAtMostContinuum Y ↔ #X ≤ 𝔠 := by
  constructor
  · rintro ⟨B, hb, hs⟩
    exact (h.basis_bound hb).trans hs
  intro hx
  exact ⟨_, h.basis, mk_range_le.trans hx⟩

/-- The number of fibres determines second countability. -/
theorem second_iff : SecondCountableTopology Y ↔ Countable X := by
  constructor
  · intro _
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Y
    exact mk_le_aleph0_iff.mp ((h.basis_bound hb).trans (mk_le_aleph0_iff.mpr hc.to_subtype))
  intro _
  exact h.basis.secondCountableTopology (countable_range _)

/-- Finite topology is equivalent to having finitely many fibres. -/
theorem finiteOpens_iff : Finite (Opens Y) ↔ Finite X := by
  constructor
  · intro _
    have hB : IsTopologicalBasis (range (fun U : Opens Y ↦ (U : Set Y))) := by
      apply isTopologicalBasis_of_isOpen_of_nhds
      · rintro _ ⟨U, rfl⟩
        exact U.isOpen
      exact fun _ U hu ho ↦ ⟨U, ⟨⟨U, ho⟩, rfl⟩, hu, subset_rfl⟩
    exact mk_lt_aleph0_iff.mp ((h.basis_bound hB).trans_lt
      (mk_range_le.trans_lt (mk_lt_aleph0_iff.mpr inferInstance)))
  intro _
  apply Finite.of_surjective (fun U : Opens X ↦
    (⟨p ⁻¹' (U : Set X), U.isOpen.preimage h.inducing.continuous⟩ : Opens Y))
  rintro ⟨V, hv⟩
  obtain ⟨U, hu, rfl⟩ := h.inducing.isOpen_iff.mp hv
  exact ⟨⟨U, hu⟩, rfl⟩

/-- On a T₀ Alexandrov base the number of fibres determines all three
size bounds on a basis. -/
theorem bases :
    (Finite (Opens Y) ↔ Finite X) ∧ (SecondCountableTopology Y ↔ Countable X) ∧
      (WeightAtMostContinuum Y ↔ #X ≤ 𝔠) :=
  ⟨h.finiteOpens_iff, h.second_iff, h.weight_iff⟩

end TopologyByExample.IndiscreteFibres
