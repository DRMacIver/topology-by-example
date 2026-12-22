/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderFinite
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Order generators with infinite lower parts

The upper set topology of a reverse well-order without a last ordinal
has no closed points. In the uncountable case the principal upper sets
are countable, which rules out Lindelöfness. The forward well-order has
a least element and is compact. In both orientations every zero-dimensional
subspace of the ordinal chain has at most one point.

The remaining generator uses an antichain of cardinality continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open OrderAttach PolishSpaces

section Chains

variable {P : Type} [LinearOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

private theorem strict (e : P ≃ₜ P) : StrictMono e := by
  intro x y hx
  have h := (Topology.IsUpperSet.specializes_iff_le.mpr hx.le).map e.continuous
  exact lt_of_le_of_ne (Topology.IsUpperSet.specializes_iff_le.mp h) (e.injective.ne hx.ne)

private theorem orbit (h : WellFoundedLT P ∨ WellFoundedGT P)
    (e : P ≃ₜ P) (x : P) (_ : e x ⤳ x) : x ⤳ e x := by
  apply Topology.IsUpperSet.specializes_iff_le.mpr
  rcases h with h | h
  · simpa using (show e x ≤ e.symm (e x) from (strict e.symm).le_apply)
  exact (strict e).apply_le

private theorem chain_t0 : T0Space P where
  t0 _ _ h := le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

private theorem no_focal [NoMinOrder P] : ¬ HasFocalPoint P := by
  rintro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_lt x
  exact hy.not_ge (Topology.IsUpperSet.specializes_iff_le.mp (hx y))

private theorem no_kernel [NoMinOrder P] [Nonempty P] : ¬ VanDouwenDSpace P := by
  intro h
  obtain ⟨D, hc, hd, hD⟩ := h (fun _ ↦ Set.univ) fun x ↦ ⟨Set.mem_univ x, isOpen_univ⟩
  let x := Classical.arbitrary P
  obtain ⟨p, hp, _⟩ := Set.mem_iUnion₂.mp
    (hD.symm ▸ Set.mem_univ x : x ∈ ⋃ _ ∈ D, Set.univ)
  obtain ⟨q, hq⟩ := exists_lt p
  have hs : p ⤳ q := Topology.IsUpperSet.specializes_iff_le.mpr hq.le
  exact hq.ne' (hd.eq_of_specializes hs hp (hs.mem_closed hc hp))

private theorem uncountable_chain (h : #P = aleph 1) : ¬ CountableDimensionalSpace P := by
  have : T0Space P := chain_t0
  have : HereditarilyConnectedSpace P := Topology.IsUpperSet.hereditarilyConnectedSpace
  intro _
  exact aleph0_lt_aleph_one.not_ge (h.ge.trans (mk_le_aleph0_iff.mpr
    (countable_of_countableDimensional_hereditarilyConnected (X := P))))

end Chains

/-- A reversed countable chain defeats shrinking and closed discrete kernels. -/
theorem inputs_order_reverse_nat : Inputs (Generators.changes [5,7,10]) := by
  let P := WithUpperSet ℕᵒᵈ
  have : Countable P := inferInstanceAs (Countable ℕᵒᵈ)
  have : NoMinOrder P := inferInstanceAs (NoMinOrder ℕᵒᵈ)
  have : WellFoundedGT P := inferInstanceAs (WellFoundedGT ℕᵒᵈ)
  have : SecondCountableTopology P := ClosedRayTopologies.secondCountableTopology
  have hh : HereditarilyConnectedSpace P := ClosedRayTopologies.hereditarilyConnectedSpace
  have hu : UltraconnectedSpace P := inferInstance
  have hl : LindelofSpace P := inferInstance
  have hf : ¬ HasFocalPoint P := no_focal
  have hd : ¬ VanDouwenDSpace P := no_kernel
  have hc : CountableDimensionalSpace P := countableDimensionalSpace_of_countable
  suffices pattern P = Generators.changes [5,7,10] by
    rw [← this]
    exact small (cardinal_small _) (orbit (.inr inferInstance)) (.inl ⟨hu, .inl hh⟩)
  funext i
  apply propext
  simp only [pattern, hu, hh, hl, hd, hf, hc, (cardinal_small P).trans_lt (cantor _)]
  simp [Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff]

/-- The countable ordinals in their usual order give a compact chain
which cannot be a countable union of zero-dimensional sets. -/
theorem inputs_order_ordinal : Inputs (Generators.changes [5,31]) := by
  let P := WithUpperSet OmegaOne
  have : WellFoundedLT P := inferInstanceAs (WellFoundedLT OmegaOne)
  have : T0Space P := chain_t0
  have : CompactSpace P := ClosedRayTopologies.compactSpace ⟨⊥, isBot_bot⟩
  have hh : HereditarilyConnectedSpace P := ClosedRayTopologies.hereditarilyConnectedSpace
  have hu : UltraconnectedSpace P := inferInstance
  have hl : LindelofSpace P := inferInstance
  have hf : HasFocalPoint P := HasFocalPoint.of_compact
  have hd : VanDouwenDSpace P := VanDouwenDSpace.of_compact_t0
  have hc : ¬ CountableDimensionalSpace P := uncountable_chain OrdinalCardinalities.closedRay
  have hs : #P ≤ 𝔠 := OrdinalCardinalities.closedRay.le.trans aleph_one_le_continuum
  suffices pattern P = Generators.changes [5,31] by
    rw [← this]
    exact small hs (orbit (.inl inferInstance)) (.inl ⟨hu, .inl hh⟩)
  funext i
  apply propext
  simp only [pattern, hu, hh, hl, hd, hf, hc, hs.trans_lt (cantor _)]
  simp [Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff]

/-- Reversing the countable ordinals also destroys Lindelöfness. -/
theorem inputs_order_reverse_ordinal : Inputs (Generators.changes [5,6,7,10,31]) := by
  let P := WithUpperSet OmegaOneᵒᵈ
  have : NoMinOrder P := inferInstanceAs (NoMinOrder OmegaOneᵒᵈ)
  have : WellFoundedGT P := inferInstanceAs (WellFoundedGT OmegaOneᵒᵈ)
  have hh : HereditarilyConnectedSpace P := ClosedRayTopologies.hereditarilyConnectedSpace
  have hu : UltraconnectedSpace P := inferInstance
  have hm : #P = aleph 1 := OrdinalCardinalities.omegaOne
  have hl : ¬ LindelofSpace P := by
    intro _
    have : LocallyCountableSpace P := by
      refine ⟨fun x ↦ ⟨Set.Ici x, ?_, ?_⟩⟩
      · exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
          (_root_.IsUpperSet.Ici x)).mem_nhds Set.self_mem_Ici
      exact OmegaOne.countable_Iic x
    exact aleph0_lt_aleph_one.not_ge
      (hm.ge.trans (mk_le_aleph0_iff.mpr LocallyCountableSpace.countable))
  have hf : ¬ HasFocalPoint P := no_focal
  have hd : ¬ VanDouwenDSpace P := no_kernel
  have hc : ¬ CountableDimensionalSpace P := uncountable_chain hm
  have hs : #P ≤ 𝔠 := hm.le.trans aleph_one_le_continuum
  suffices pattern P = Generators.changes [5,6,7,10,31] by
    rw [← this]
    exact small hs (orbit (.inr inferInstance)) (.inl ⟨hu, .inl hh⟩)
  funext i
  apply propext
  simp only [pattern, hu, hh, hl, hd, hf, hc, hs.trans_lt (cantor _)]
  simp [Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff]

/-- A continuum-sized antichain of minimal points provides a closed
discrete kernel and prevents any uniform finite bound on cover order. -/
theorem inputs_order_antichain : Inputs (Generators.changes [1,2,5,6,10,16,27]) := by
  let : TopologicalSpace ℝ := ⊥
  have : DiscreteTopology ℝ := ⟨rfl⟩
  have hu : ¬ UltraconnectedSpace ℝ := by
    intro _
    obtain ⟨_, h0, h1⟩ := UltraconnectedSpace.exists_specializes (0 : ℝ) 1
    exact zero_ne_one (h0.eq.trans h1.eq.symm)
  have hh : ¬ HereditarilyConnectedSpace ℝ := fun h ↦ hu inferInstance
  have hf : ¬ HasFocalPoint ℝ := fun _ ↦ hu HasFocalPoint.ultraconnected
  have hl : ¬ LindelofSpace ℝ := by
    intro _
    exact aleph0_lt_continuum.not_ge (mk_real.ge.trans (mk_le_aleph0_iff.mpr
      (Set.countable_univ_iff.mp (isLindelof_univ.countable_of_isDiscrete IsDiscrete.univ))))
  have hd : VanDouwenDSpace ℝ := fun N hn ↦
    ⟨Set.univ, isClosed_univ, IsDiscrete.univ, Set.eq_univ_of_forall fun x ↦
      Set.mem_iUnion₂.mpr ⟨x, Set.mem_univ _, (hn x).1⟩⟩
  have hc : CountableDimensionalSpace ℝ := zeroDimensional_countableDimensional
  suffices pattern ℝ = Generators.changes [1,2,5,6,10,16,27] by
    rw [← this]
    refine small mk_real.le (fun _ _ h ↦ Specializes.of_eq h.eq.symm)
      (.inr ⟨Set.univ, isClosed_univ, IsDiscrete.univ, ?_⟩)
    rw [mk_univ, mk_real]
  funext i
  apply propext
  simp only [pattern, hu, hh, hl, hd, hf, hc, mk_real.le.trans_lt (cantor _)]
  simp [Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff, or_assoc, or_left_comm, or_comm]

end TopologyByExample.IndependentProjection
