/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchProduct
public import TopologyByExample.Theorems.ArtinianOrdinalTails
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.LeafBundle020

/-!
# Choosing branches for a prescribed separation property

Three well-orders suffice. A countable branch destroys pseudonormality.
The first uncountable ordinal, and a countable sum of copies of it,
have only uncountable nonempty closed sets. They distinguish the cases
where local countability or the Lindelöf property has to be preserved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X F Y : Type u} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Y]

private theorem countable_of_locallyFinite [ArtinianSpace X] [T0Space X]
    [LocallyFiniteSpace X] : Countable X := by
  have : CountableDimensionalSpace X := LocallyFiniteSpace.countableDimensional
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S _
  have : ArtinianSpace S := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have : Finite S := ArtinianSpace.finite
  exact to_countable S

private theorem no_closed_ordinal {a : Ordinal.{u}} (h : ¬CompactSpace (LowerOrdinal a)) :
    ¬HasClosedPoint (LowerOrdinal a) := by
  have : UltraconnectedSpace (LowerOrdinal a) := HereditarilyConnectedSpace.ultraconnectedSpace
  exact fun _ ↦ h compactSpace_of_ultraconnectedSpace_of_hasClosedPoint

private theorem choice [ArtinianSpace X] [T0Space X] [Infinite X] (h : ¬HasClosedPoint X)
    (P : Prop) (hu : P → ¬Countable X) (hc : CountablyCompactSpace X → P) :
    ∃ a : Ordinal.{u}, Nonempty (LowerOrdinal a) ∧ ¬HasClosedPoint (LowerOrdinal a) ∧
      #(LowerOrdinal a) ≤ #X ∧
      (LocallyFiniteSpace X → LocallyFiniteSpace (LowerOrdinal a)) ∧
      (LocallyCountableSpace X → LocallyCountableSpace (LowerOrdinal a)) ∧
      (CountablyCompactSpace X → CountablyCompactSpace (LowerOrdinal a)) ∧
      (LindelofSpace X → LindelofSpace (LowerOrdinal a)) ∧
      ((∀ K : Set (LowerOrdinal a), IsClosed K → K.Nonempty → ¬K.Countable) ↔ P) := by
  by_cases hp : P
  · have hn := hu hp
    have hne : (ℵ₁ : Cardinal.{u}) ≠ 0 := (aleph0_pos.trans aleph0_lt_aleph_one).ne'
    have hx : ℵ₁ ≤ #X := aleph_one_le_iff.mpr (lt_of_not_ge (mt mk_le_aleph0_iff.mp hn))
    have hf : ¬LocallyFiniteSpace X := fun _ ↦ hn countable_of_locallyFinite
    by_cases hl : LindelofSpace X
    · obtain ⟨he, _, _, hk, hll, ht⟩ :=
        LowerOrdinal.countable_sum_initial (κ := (ℵ₁ : Cardinal.{u})) le_rfl
      refine ⟨_, mk_ne_zero_iff.mp (fun hh ↦ hne (he.symm.trans hh)), no_closed_ordinal hk,
        he.le.trans hx, fun hh ↦ (hf hh).elim,
        fun _ ↦ (hn LocallyCountableSpace.countable).elim,
        fun _ ↦ ?_, fun _ ↦ hll, iff_of_true ht hp⟩
      have : CompactSpace X := LindelofSpace.compactSpace
      exact (h hasClosedPoint_of_compactSpace_t0Space).elim
    let T := LowerOrdinal (ω₁ : Ordinal.{u})
    have he : #T = ℵ₁ := (LowerOrdinal.cardinality _).trans (card_omega 1)
    have hll : ¬LindelofSpace T := by
      rw [LowerOrdinal.lindelof_iff, cof_omega_one]
      exact aleph0_lt_aleph_one.not_ge
    have ht := LowerOrdinal.uncountableClosed_of_not_lindelof _ hll
    refine ⟨ω₁, mk_ne_zero_iff.mp (fun hh ↦ hne (he.symm.trans hh)), ?_, he.le.trans hx,
      fun hh ↦ (hf hh).elim, fun _ ↦ (LowerOrdinal.locallyCountable_iff _).mpr le_rfl,
      fun _ ↦ HereditarilyConnectedSpace.countablyCompact_of_not_lindelof hll,
      fun hh ↦ (hl hh).elim, iff_of_true ht hp⟩
    exact fun h' ↦ by
      obtain ⟨t, hs⟩ := h'.exists_isClosed
      exact ht _ hs (singleton_nonempty _) (countable_singleton _)
  let T := LowerOrdinal (ω : Ordinal.{u})
  have he : #T = ℵ₀ := (LowerOrdinal.cardinality _).trans card_omega0
  have ht : Countable T := mk_le_aleph0_iff.mp he.le
  have ht' : Nonempty T := mk_ne_zero_iff.mp (he ▸ aleph0_ne_zero)
  refine ⟨ω, ht', no_closed_ordinal ?_, he.le.trans (aleph0_le_mk X),
    fun _ ↦ (LowerOrdinal.locallyFinite_iff _).mpr le_rfl,
    fun _ ↦ LocallyCountableSpace.of_countable, fun hh ↦ (hp (hc hh)).elim, fun _ ↦ ?_,
    iff_of_false (fun hh ↦ hh univ isClosed_univ univ_nonempty (to_countable _)) hp⟩
  · rw [LowerOrdinal.compact_iff, cof_omega0]
    exact lt_irrefl _
  rw [LowerOrdinal.lindelof_iff, cof_omega0]

/-- Prescribe pseudonormality while adding cut points but no closed points.
Countable compactness forces the positive choice, while each closed vertical
line with a countable nonempty closed subset forces the negative choice for
the branch construction. -/
theorem product_choice [Finite F] [Nontrivial F] [T0Space F] [PreconnectedSpace F]
    [Infinite Y] [ArtinianSpace Y] [T0Space Y] (h : InitialChain Y (Nat.card F))
    (hy : ¬HasClosedPoint Y) (P : Prop)
    (hu : P → ∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable)
    (hc : CountablyCompactSpace (F × Y) → P) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ChainAttachment.Agreement E (F × Y) ∧
      ¬HasClosedPoint E ∧ HasCutPoint E ∧ CollectionwiseHausdorffSpace E ∧
      ¬NormalSpace E ∧ ¬ExtremallyDisconnected E ∧ (PseudonormalSpace E ↔ P) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y) ∧ UltraconnectedSpace Y) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have hn : ¬HasClosedPoint (F × Y) := ChainAttachment.product_no_closed hy
  have hus (hp : P) (ht : Countable (F × Y)) : False := by
    have : Countable Y := Function.Surjective.countable (Prod.snd_surjective (α := F))
    exact hu hp univ isClosed_univ univ_nonempty (to_countable _)
  obtain ⟨a, ha, ht, hs, hf, hl, hcc, hll, hp⟩ := choice hn P hus hc
  obtain ⟨E, te, he⟩ := product_extension h hy ht hs hf hl hcc hll
  exact ⟨E, te, he.toAgreement, he.noClosed, he.cuts, he.collectionwise, he.notNormal,
    he.notExtremal, he.pseudo.trans ⟨fun hh ↦ hp.mp hh.2, fun hh ↦ ⟨hu hh, hp.mpr hh⟩⟩,
    he.dimension⟩

end TopologyByExample.Branches
