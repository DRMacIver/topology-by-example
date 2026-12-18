/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Homogeneous spaces with finite neighbourhoods

The least neighbourhoods of points form a partition into equally sized finite blocks.
Equivalently the space is a product of a discrete space with a finite indiscrete space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Comparable points have the same finite least neighbourhood by homogeneity. -/
theorem LocallyFiniteSpace.partition_of_homogeneous [hl : LocallyFiniteSpace X]
    [hh : HomogeneousSpace X] : PartitionTopologySpace X := by
  have : AlexandrovDiscrete X := alexandrov
  suffices R0Space X from PartitionTopologySpace.of_alexandrov_r0
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  obtain ⟨s, hs, hf⟩ := hl.out y
  have hfin : (nhdsKer {y}).Finite := hf.subset (nhdsKer_singleton_subset_iff_mem_nhds.mpr hs)
  have hsub : nhdsKer {x} ⊆ nhdsKer {y} := fun _ hz ↦
    mem_nhdsKer_singleton.mpr ((mem_nhdsKer_singleton.mp hz).trans hxy)
  obtain ⟨e, rfl⟩ := hh.out x y
  have he : e '' nhdsKer {x} = nhdsKer {e x} := by
    ext z
    obtain ⟨w, rfl⟩ := e.surjective z
    rw [e.injective.mem_set_image, mem_nhdsKer_singleton, mem_nhdsKer_singleton,
      e.isEmbedding.isInducing.specializes_iff]
  have heq := eq_of_subset_of_ncard_le hsub
    (he ▸ ncard_image_of_injective (nhdsKer {x}) e.injective).le hfin
  exact mem_nhdsKer_singleton.mp (by rw [heq]; exact mem_nhdsKer_singleton.mpr specializes_rfl)

/-- A homogeneous locally finite space consists of equally sized finite indiscrete blocks
indexed by its discrete Kolmogorov quotient. The description includes the empty space. -/
theorem locallyFinite_homogeneous_iff :
    LocallyFiniteSpace X ∧ HomogeneousSpace X ↔
      DiscreteTopology (SeparationQuotient X) ∧
        ∃ n : ℕ, Nonempty (X ≃ₜ SeparationQuotient X × WithTopology (Fin n) ⊤) := by
  classical
  constructor
  · rintro ⟨hl, hh⟩
    have := LocallyFiniteSpace.partition_of_homogeneous (X := X)
    have := PartitionTopologySpace.regular (X := X)
    have := LocallyFiniteSpace.alexandrov (X := X)
    have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
      (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
    refine ⟨inferInstance, ?_⟩
    let B (q : SeparationQuotient X) := {z : X // mk z = q}
    have blocks : ∃ n : ℕ, ∀ q, Nonempty (B q ≃ Fin n) := by
      cases isEmpty_or_nonempty X with
      | inl h =>
        refine ⟨0, fun q ↦ ?_⟩
        obtain ⟨x, -⟩ := surjective_mk q
        exact isEmptyElim x
      | inr h =>
        obtain ⟨x⟩ := h
        obtain ⟨s, hs, hf⟩ := hl.out x
        have hfin : {z : X | mk z = mk x}.Finite :=
          hf.subset fun z hz ↦ mem_of_mem_nhds ((mk_eq_mk.mp hz).specializes hs)
        have : Finite (B (mk x)) := hfin.to_subtype
        let _ := Fintype.ofFinite (B (mk x))
        refine ⟨Fintype.card (B (mk x)), fun q ↦ ?_⟩
        obtain ⟨y, rfl⟩ := surjective_mk q
        obtain ⟨e, he⟩ := hh.out y x
        refine ⟨Equiv.trans ?_ (Fintype.equivFin (B (mk x)))⟩
        refine e.toEquiv.subtypeEquiv fun z ↦ ?_
        rw [← he, mk_eq_mk, mk_eq_mk]
        exact ⟨fun hz ↦ hz.map e.continuous, fun hz ↦ by simpa using hz.map e.symm.continuous⟩
    obtain ⟨n, hn⟩ := blocks
    let g := (Equiv.sigmaFiberEquiv (mk : X → SeparationQuotient X)).symm.trans
      (Equiv.sigmaEquivProdOfEquiv fun q ↦ (hn q).some.trans (WithTopology.equiv (Fin n) ⊤).symm)
    have hfst (x : X) : (g x).1 = mk x := rfl
    have hi : Continuous g.symm := by
      rw [isInducing_mk.continuous_iff]
      have he : mk ∘ g.symm = Prod.fst := by
        ext z
        rw [Function.comp_apply, ← hfst, g.apply_symm_apply]
      rw [he]
      exact continuous_fst
    exact ⟨n, ⟨⟨g, continuous_mk.prodMk continuous_of_indiscreteTopology, hi⟩⟩⟩
  · rintro ⟨hd, n, ⟨e⟩⟩
    have : LocallyFiniteSpace (SeparationQuotient X) := LocallyFiniteSpace.of_discrete
    have : Finite (WithTopology (Fin n) ⊤) := (WithTopology.equiv _ _).finite_iff.mpr inferInstance
    have : LocallyFiniteSpace (WithTopology (Fin n) ⊤) := LocallyFiniteSpace.of_finite
    refine ⟨(Homeomorph.locallyFiniteSpace_iff e).mpr LocallyFiniteSpace.prod,
      (Homeomorph.homogeneousSpace_iff e).mpr ⟨fun x y ↦ ?_⟩⟩
    let f : SeparationQuotient X ≃ₜ SeparationQuotient X :=
      ⟨Equiv.swap x.1 y.1, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
    let g : WithTopology (Fin n) ⊤ ≃ₜ WithTopology (Fin n) ⊤ :=
      ⟨Equiv.swap x.2 y.2, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩
    exact ⟨f.prodCongr g, Prod.ext (Equiv.swap_apply_left _ _) (Equiv.swap_apply_left _ _)⟩

end TopologyByExample
