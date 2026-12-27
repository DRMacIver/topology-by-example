/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCarrier
public import TopologyByExample.Spaces.FibrePatchProfile
public import TopologyByExample.Theorems.Subspaces.Separation
public import TopologyByExample.Theorems.Subspaces.Closed
public import TopologyByExample.Theorems.Subspaces.LocallyClosed
public import TopologyByExample.Theorems.RealcompactFibres

/-!
# Topology of the closed carriers

The relative code topology on every sheet gives local metrizability.
Countable fibres also give hereditary realcompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Filter

variable {Y : Type} [TopologicalSpace Y] [T2Space Y]

namespace Carrier

variable (D : Carrier Y)

theorem locally_compact : LocallyCompactSpace D.Space := D.embedding.locallyCompactSpace

omit [T2Space Y] in
theorem compact_basis : PrespectralSpace D.Space := by
  have := D.system.compact_basis
  exact PrespectralSpace.of_isClosedEmbedding _ D.embedding

theorem clopen_basis : ZeroDimensionalSpace D.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (D.embedding.isInducing.isTopologicalBasis D.system.cuts_basis)
  rintro _ ⟨_, ⟨⟨x, n⟩, rfl⟩, rfl⟩
  exact (show IsClopen (D.system.cut x n) from
    ⟨(D.system.cut_compact _ _).isClosed, D.system.open_cut _ _⟩).preimage continuous_subtypeVal

omit [T2Space Y] in
theorem compact_countable {K : Set D.Space} (h : IsCompact K) : K.Countable :=
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (D.system.compact_countable (h.image continuous_subtypeVal))

theorem locally_countable : LocallyCountableSpace D.Space := by
  have := D.locally_compact
  constructor
  intro x
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
  exact ⟨K, hm, D.compact_countable hk⟩

theorem scattered : ScatteredSpace D.Space := by
  constructor
  intro S hs
  have hp : Preperfect (Subtype.val '' S) := by
    apply preperfect_iff_nhds.mpr
    rintro _ ⟨x, hx, rfl⟩ U hu
    obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := preperfect_iff_nhds.mp hs x hx _
      (continuous_subtypeVal.continuousAt hu)
    exact ⟨_, ⟨hy, ⟨y, hy', rfl⟩⟩, fun e ↦ hn (Subtype.ext e)⟩
  exact image_eq_empty.mp (D.system.scattered.eq_empty_of_preperfect _ hp)

omit [T2Space Y] in
theorem not_lindelof [Countable Y] [Nonempty Y] : ¬LindelofSpace D.Space := by
  intro h
  obtain ⟨s, hs, ht⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ (Subtype.val : D.Space → D.system.Space) ⁻¹' D.system.sheet i)
    (fun i ↦ (D.system.open_sheet i).preimage continuous_subtypeVal)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val.val, D.system.sheet_mem _⟩)
  apply D.uncountable
  refine (hs.biUnion fun i _ ↦ D.system.sheet_countable i).mono ?_
  intro x hx
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (ht (mem_univ (⟨x, hx⟩ : D.Space)))
  exact mem_iUnion₂.mpr ⟨i, hi, hh⟩

end Carrier

omit [T2Space Y] in
theorem System.small_preimage [Countable Y] (M : System Y)
    {B : Set Code} (h : B.Countable) : (M.code ⁻¹' B).Countable := by
  refine ((h.prod (countable_univ : (univ : Set Y).Countable)).image M.point).mono ?_
  intro p hp
  exact ⟨p.val, ⟨hp, mem_univ _⟩, rfl⟩

omit [T2Space Y] in
theorem System.sheet_embedding (M : System Y) (a : Point Y) :
    IsClosedEmbedding (fun x : M.sheet a ↦ M.code x.val) := by
  have : CompactSpace (M.sheet a) := isCompact_iff_compactSpace.mp (M.sheet_compact a)
  exact (M.continuous_code.comp continuous_subtypeVal).isClosedEmbedding fun x y h ↦
    Subtype.ext (M.sheet_inj a x.property y.property h)

omit [T2Space Y] in
theorem System.locally_metrizable (M : System Y) : LocallyMetrizableSpace M.Space := by
  constructor
  intro x
  obtain ⟨a, rfl⟩ := M.point.surjective x
  exact ⟨M.sheet a, (M.open_sheet a).mem_nhds (M.sheet_mem a),
    (M.sheet_embedding a).isEmbedding.metrizableSpace⟩

namespace Carrier

variable (D : Carrier Y)

omit [T2Space Y] in
theorem locally_metrizable : LocallyMetrizableSpace D.Space := by
  have := D.system.locally_metrizable
  exact LocallyMetrizableSpace.of_embedding D.embedding.isEmbedding

theorem hereditary_realcompact [Countable Y] : HereditarilyRealcompactSpace D.Space := by
  have := D.clopen_basis
  exact hereditaryRealcompact_of_countable_fibres
    (D.system.continuous_code.comp continuous_subtypeVal)
    (fun y ↦ (D.system.small_preimage (countable_singleton y)).preimage Subtype.val_injective)

/-- The carrier is the closure of countably many points of the ambient space. -/
def Sampled : Prop := ∃ A : Set D.system.Space, A.Countable ∧ closure A = D.region

omit [T2Space Y] in
theorem separable (h : D.Sampled) : SeparableSpace D.Space := by
  obtain ⟨A, ha, he⟩ := h
  have : Countable A := ha.to_subtype
  have hi := subset_closure.trans he.subset
  have hd : DenseRange (inclusion hi) := (denseRange_inclusion_iff hi).mpr he.symm.subset
  exact hd.separableSpace (continuous_inclusion _)

end Carrier

end TopologyByExample.FibrePatches
