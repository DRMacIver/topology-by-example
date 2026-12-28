/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.DiamondLadders
import all TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.SparseTwin022

/-!
# A nonmetrizable compactum whose square is hereditarily collectionwise Hausdorff

If the square of a space is regular and hereditarily separable, its discrete subspaces are
countable, and the points of a countable closed discrete subspace of a regular space can be
separated by pairwise disjoint open sets. So the square is hereditarily collectionwise Hausdorff.
Under the principle `◇` there is a compact Hausdorff space of size greater than that of the
continuum with a hereditarily separable square, constructed by A. V. Ivanov after V. V. Fedorchuk.
It is not metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.HausdorffSquares

open PearlTopologyProceedings1

/-- In a regular Hausdorff space the points of a countable closed discrete set have pairwise
disjoint open neighbourhoods. -/
theorem exists_disjoint_open {Z : Type*} [TopologicalSpace Z] [T3Space Z] {D : Set Z}
    (hD : D.Countable) (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ U : D → Set Z, (∀ x : D, IsOpen (U x) ∧ (x : Z) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) := by
  classical
  have hsep (x : D) : ∃ V : Set Z, IsOpen V ∧ (x : Z) ∈ V ∧
      ∀ y : D, y ≠ x → (y : Z) ∉ closure V := by
    have hx : IsClosed (D \ {(x : Z)}) := by
      obtain ⟨O, hO, hOD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd x x.property
      have : D \ {(x : Z)} = D ∩ Oᶜ := by
        ext z
        constructor
        · rintro ⟨hz, hzx⟩
          exact ⟨hz, fun hzO ↦ hzx (hOD ▸ ⟨hzO, hz⟩)⟩
        · rintro ⟨hz, hzO⟩
          refine ⟨hz, fun h ↦ hzO ?_⟩
          have : (x : Z) ∈ O ∩ D := hOD ▸ mem_singleton _
          exact h ▸ this.1
      rw [this]
      exact hc.inter hO.isClosed_compl
    obtain ⟨N, ⟨hN, hNc⟩, hND⟩ := (closed_nhds_basis (x : Z)).mem_iff.1
      (hx.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
    exact ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN, fun y hy h ↦
      hND (closure_minimal interior_subset hNc h) ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩⟩
  choose V hV hxV hVD using hsep
  have : Countable D := hD.to_subtype
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat D
  refine ⟨fun x ↦ V x \ ⋃ y ∈ {y : D | n y < n x}, closure (V y), fun x ↦ ⟨?_, hxV x, ?_⟩, ?_⟩
  · refine (hV x).sdiff (Finite.isClosed_biUnion ?_ fun _ _ ↦ isClosed_closure)
    exact (finite_lt_nat (n x)).preimage hn.injOn
  · simp only [mem_iUnion, not_exists]
    intro y hy h
    exact hVD y x (fun h ↦ (ne_of_lt hy) (congrArg n h).symm) h
  · have key (x y : D) (h : n x < n y) : Disjoint
        (V x \ ⋃ z ∈ {z : D | n z < n x}, closure (V z))
        (V y \ ⋃ z ∈ {z : D | n z < n y}, closure (V z)) :=
      disjoint_left.2 fun z hx hy ↦ hy.2 (mem_iUnion₂.2 ⟨x, h, subset_closure hx.1⟩)
    intro x y hxy
    rcases lt_or_gt_of_ne (hn.ne hxy) with h | h
    · exact key x y h
    · exact (key y x h).symm

/-- All subspaces of a regular Hausdorff hereditarily separable space are collectionwise
Hausdorff. -/
theorem isCollectionwiseHausdorff {Z : Type*} [TopologicalSpace Z] [T3Space Z]
    [HereditarilySeparableSpace Z] (S : Set Z) : IsCollectionwiseHausdorff S := by
  intro D hc hd
  have : CountableSpread Z := countableSpread_of_hereditarilySeparable
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact exists_disjoint_open (CountableSpread.out D hd) hc hd

/-- The statement of TBE-OP-0590 fails under `◇`. -/
theorem op0590_of_diamond (h : OrdinalCombinatorics.Diamond) :
    ¬ PearlB32CompactHereditarilyCwhSquareMetrizable := by
  intro hall
  have hs : HereditarilySeparableSpace (IvanovZd.Space h × IvanovZd.Space h) :=
    IvanovZdSquare.hereditarilySeparableSpace (h := h)
  have hm : MetrizableSpace (IvanovZd.Space h) :=
    hall _ inferInstance inferInstance fun S ↦ isCollectionwiseHausdorff S
  let := metrizableSpaceMetric (IvanovZd.Space h)
  have : SecondCountableTopology (IvanovZd.Space h) := inferInstance
  exact IvanovZd.not_cardinalityAtMostContinuum (h := h)
    cardinal_mk_le_continuum_of_secondCountable_t0

end TopologyByExample.OpenProblems.Resolved.HausdorffSquares
