/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HittingRows.AvoidRows
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
public import TopologyByExample.Forcing.UnseparatedSteps.HechlerSteps
public import TopologyByExample.Forcing.FarRelationRows.AtStages
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps

/-!
# Copies of Hechler forcing and of the avoiding posets

A countable family of tests for the infinite sets with names in a poset gives such a family for each
copy of the poset. So every copy of Hechler forcing and of an avoiding poset preserves the sets
which meet all infinite sets of a countable elementary submodel, and has a colouring by natural
numbers in which conditions of the same colour are compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration ProperPreservation FarRelationRows RowHitting AvoidCoding
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q R : ForcingPoset V} {e r π : ZFSet.{u}}

/-- **Tests pass to copies.** -/
theorem hasTests_of_isCopy (h : HasTests V Q e r) (C : NamedOrder.IsCopy R Q π) :
    HasTests V R e r := by
  intro D hD ht
  have hπ := C.mem
  have hR := R.P_mem
  let D' := ZFSet.pairSep (fun q i ↦ ∃ a ∈ R.P, ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ D)
    Q.P ZFSet.omega
  have hD' : D' ∈ V := pairSep_mem (by zfdef) Q.P_mem omega_mem
  have hm {q i : ZFSet.{u}} : ZFSet.pair q i ∈ D' ↔ q ∈ Q.P ∧ i ∈ ZFSet.omega ∧
      ∃ a ∈ R.P, ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ D := Filling.pair_mem_pairSep
  obtain ⟨I, hI, hIc, U, hU, h⟩ := h D' hD' fun q hq m hmω ↦ by
    obtain ⟨a₀, ha₀, rfl⟩ := C.onto q hq
    obtain ⟨i, hi, hmi, a, ha, haa, haD⟩ := ht a₀ ha₀ m hmω
    exact ⟨i, hi, hmi, _, C.map_mem ha, (C.le_iff a ha a₀ ha₀).mp haa,
      hm.mpr ⟨C.map_mem ha, hi, a, ha, (C.pair_iff ha).mpr rfl, haD⟩⟩
  refine ⟨I, hI, hIc, U, hU, fun H hH hcl hit ξ hξ ↦ ?_⟩
  obtain ⟨q, hq, t, ht, h1, h2⟩ := h H hH hcl hit _ (C.map_mem hξ)
  obtain ⟨-, i, hiH, hqi⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨-, -, a, ha, haq, haD⟩ := hm.mp hqi
  obtain rfl := (C.pair_iff ha).mp haq
  obtain ⟨t, htR, rfl⟩ := C.onto t ht
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hiH, haD⟩, t, htR, (C.le_iff t htR ξ hξ).mpr h1,
    (C.le_iff t htR a ha).mpr h2⟩

/-- All copies of a poset with tests and a colouring preserve the sets which meet all infinite sets
of a countable model. -/
theorem copiesHave_tailRows {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : HasTests N.carrier Q tailRows ∅) (hQ : HasLinkedColouring N.carrier Q) :
    CopiesHave (fun N Q ↦ RowPreservingFor N.carrier Q tailRows) N Q := fun _ _ C ↦
  ((hasTests_of_isCopy h C).rowPreservingOn (hQ.of_isCopy C).hasCCC).rowPreservingFor

/-- A dominating real is added by each copy. -/
theorem passesToCopies_addsDominating : PassesToCopies.{u} AddsDominating := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  obtain ⟨f, hf, h⟩ := h H' hH'
  obtain ⟨hfN, hff⟩ := mem_omegaFunsIn.mp hf
  exact ⟨f, mem_omegaFunsIn.mpr ⟨he ▸ hfN, hff⟩, h⟩

section Hechler

variable {M : CTM.{u}}

/-- All copies of the Hechler iterands preserve the sets which meet all infinite sets of a countable
model. -/
theorem supplies_hechler_copiesHave {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho)
      (CopiesHave fun N Q ↦ RowPreservingFor N.carrier Q tailRows) := by
  have h : Supplies (hechlerSpec M hκ ho) fun N Q ↦ HasTests N.carrier Q tailRows ∅ :=
    (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ by
      obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
      exact hasTests_hechler he hc
  exact fun β hβ P hP Q h₁ h₂ h₃ K hK ↦ copiesHave_tailRows (h β hβ P hP Q h₁ h₂ h₃ K hK)
    (supplies_hechler_hasLinkedColouring hκ ho β hβ P hP Q h₁ h₂ h₃ K hK)

/-- The conditions of the Hechler iterands are small. -/
theorem supplies_hechler_small {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  (hechlerBounded M _ _).supplies hκ ho fun N hN x hx ↦ by
    obtain ⟨hxN, hs, -⟩ := (BoundedPoset.mem_poset hN).mp hx
    have hr := PartitionForcing.aleph2_regular (V := N.carrier)
    have hω := PartitionForcing.omega_mem_aleph2 (V := N.carrier)
    have hs' := PartitionForcing.omega_small (V := N.carrier)
    exact subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In hxN
      (union_mem_heredCardLtIn aleph2In_mem hr hω
        (prod_mem_heredCardLtIn aleph2In_mem hr hω hs' hs') hs') hs

variable {B b : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The avoiding posets have a colouring in which conditions of the same colour are compatible. -/
theorem supplies_avoid_hasLinkedColouring :
    Supplies (avoidSpec hB hb) fun N Q ↦ HasLinkedColouring N.carrier Q :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦
    (isSigmaCentredIn_poset (hN aleph1In_mem) (hN hB) hc hg).hasLinkedColouring

/-- All copies of the avoiding posets preserve the sets which meet all infinite sets of a countable
model. -/
theorem supplies_avoid_copiesHave : Supplies (avoidSpec hB hb)
    (CopiesHave fun N Q ↦ RowPreservingFor N.carrier Q tailRows) :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg ↦ by
    obtain ⟨e, he, h⟩ := exists_isCopy (hW := hN aleph1In_mem) (hB := hN hB) (hc := hc) (hg := hg)
    exact copiesHave_tailRows (hasTests_avoid (hN hB) (rel_mem (hN aleph1In_mem) hc hg) he h)
      (isSigmaCentredIn_poset (hN aleph1In_mem) (hN hB) hc hg).hasLinkedColouring

/-- The conditions of the avoiding posets are small. -/
theorem supplies_avoid_small :
    Supplies (avoidSpec hB hb) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  (avoidData hB).supplies_spec hb fun _ hN _ _ hc hg _ hx ↦
    subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In
      (trans (ForcingPoset.P_mem _) hx) (cells_small aleph2In_mem PartitionForcing.aleph2_regular
        PartitionForcing.omega_mem_aleph2)
      (poset_subset (hW := hN aleph1In_mem) (hB := hN hB) (hc := hc) (hg := hg) hx)

end Hechler

end TopologyByExample.Forcing.FarQSetRows
