/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionUpper
import all TopologyByExample.Theorems.ProjectionUpper
import TopologyByExample.Theorems.ProjectionCount
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ContinuumExtent
import TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Refinements

/-!
# An upper bound for the 32 properties under CH

Under CH the absence of a closed discrete subset of cardinality continuum
implies countable extent. This gives six further implications whose conjunction
with the unconditional restrictions can be counted on the same 22 coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open Topology TopologicalSpace

/-- The unconditional restrictions together with six consequences of countable
extent when the continuum-sized closed discrete subset is absent. -/
@[expose] def CHRestrictions (p : Fin 32 → Prop) : Prop :=
  Restrictions p ∧ (¬ p 15 →
    (p 6 → p 5 ∧ p 25) ∧
    (p 4 → p 26 → p 0) ∧
    (p 4 → p 9 → p 0) ∧
    (p 6 → p 9 → p 0) ∧
    (p 4 → p 5 → p 25))

variable {X : Type} [TopologicalSpace X]

-- In the D-space case we cannot assume closed points. Use Lindelöfness to
-- count the members of the discrete family directly.
open Set in
private theorem collectionwise_of_lindelof [NormalSpace X] [LindelofSpace X] :
    CollectionwiseNormalSpace X where
  expand S hc hd := by
    have h := hd
    choose U ho hu hd' using h
    obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover U fun x ↦ (ho x).mem_nhds (hu x)
    let meets (x : X) := {s : S | (U x ∩ s.val).Nonempty}
    have hm (x : X) : (meets x).Countable :=
      (show (meets x).Subsingleton from fun i hi j hj ↦ hd' x i j hi hj).countable
    have hs : S.Countable := by
      apply (((ht.biUnion fun x _ ↦ hm x).image Subtype.val).insert ∅).mono
      intro s h
      rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact Or.inl rfl
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ y ∈ t, U y)
      exact Or.inr ⟨⟨s, h⟩, mem_iUnion₂.mpr ⟨y, hy, x, hxy, hx⟩, rfl⟩
    have := hs.to_subtype
    exact expand_countable (fun s : S ↦ s.val) (fun s ↦ hc _ s.property) hd

private theorem collectionwise_of_extent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (Filter.principal s))
    (_ : ClosedRetracts X) (_ : NormalSpace X) : CollectionwiseNormalSpace X := by
  have := t1_of_closedRetracts (X := X)
  exact collectionwiseNormal_of_countableExtent he ⟨inferInstance, inferInstance⟩

/-- Under the continuum hypothesis, every space satisfies the extra implications. -/
theorem chRestrictions (hc : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (X : Type) [TopologicalSpace X] : CHRestrictions (property X) := by
  refine ⟨restrictions X, fun h ↦ ?_⟩
  have he := Classical.byContradiction
    (mt (closedDiscreteContinuum_of_not_countableExtent_of_ch (X := X) hc) h)
  have lindelof (hd : VanDouwenDSpace X) : LindelofSpace X :=
    Classical.byContradiction (ForbiddenTriples.k5_1 X he hd)
  refine ⟨fun d ↦ ?_, fun r cn ↦ ?_, fun r sh ↦ ?_, fun d sh ↦ ?_, fun r m ↦ ?_⟩
  · have := lindelof d
    have := para_of_lindelof (X := X)
    exact ⟨meta_of_para, WeaklyLindelofSpace.of_lindelof⟩
  · exact collectionwise_of_extent he r (@CompletelyNormalSpace.toNormalSpace X _ cn)
  · exact collectionwise_of_extent he r (@normal_of_shrinking X _ sh)
  · exact @collectionwise_of_lindelof X _ (@normal_of_shrinking X _ sh) (lindelof d)
  · have := @HighLeverage.countableExtent_t1_metaLindelof_implies_lindelof X _
      (@t1_of_closedRetracts X _ r) m he
    exact WeaklyLindelofSpace.of_lindelof

namespace Upper

-- Column 12 is property 15 in the zero-based indexing. It disables all six
-- additional implications when the space has a large closed discrete subset.
private def permittedCH : ℕ :=
  table (through 7) &&& (col 12 ||| (
    implies (col 6) (col 5 &&& col 19) &&&
    implies (col 4 &&& col 20) (col 0) &&&
    implies (col 4 &&& col 9) (col 0) &&&
    implies (col 6 &&& col 9) (col 0) &&&
    implies (col 4 &&& col 5) (col 19)))

set_option maxRecDepth 4096 in
private theorem count_permittedCH : Table.count 17 permittedCH = 1515743 := by decide +kernel

private theorem permittedCH_iff (p : Fin 32 → Bool) :
    permittedCH.testBit (code p) = true ↔ CHRestrictions (fun i ↦ p i = true) := by
  rw [permittedCH, Nat.testBit_and, Bool.and_eq_true, bit_table, CHRestrictions,
    ← allowsThrough_seven]
  simp only [Nat.testBit_and, Nat.testBit_or, Bool.and_eq_true, Bool.or_eq_true,
    bit_implies (code_lt p), bit_col p, and_assoc, and_imp, or_iff_not_imp_left]
  rfl

open Finset

set_option maxRecDepth 4096 in
open Classical in
private theorem count_ch_rows (rows : Finset ℕ)
    (hr : ∀ j, j ∈ rows ↔ j < 2 ^ 22 ∧ permittedCH.testBit j = true) :
    #{p : Fin 32 → Bool | CHRestrictions (fun i ↦ p i = true)} = #rows * 1024 := by
  suffices #{p : Fin 32 → Bool | CHRestrictions (fun i ↦ p i = true)} =
      #(rows ×ˢ (univ : Finset (Fin 10 → Bool))) by simpa using this
  refine card_bij (fun p _ ↦ (code p, p ∘ free)) ?_ (fun _ _ _ _ h ↦ encode_injective h) ?_
  · intro p hp
    exact mem_product.mpr ⟨(hr _).mpr ⟨code_lt p,
      (permittedCH_iff p).mpr (mem_filter.mp hp).2⟩, mem_univ _⟩
  · rintro ⟨j, q⟩ hj
    obtain ⟨hlt, hbit⟩ := (hr j).mp (mem_product.mp hj).1
    obtain ⟨p, hp⟩ := decode j hlt q
    refine ⟨p, mem_filter.mpr ⟨mem_univ _, (permittedCH_iff p).mp ?_⟩, hp⟩
    rw [show code p = j from congrArg Prod.fst hp]
    exact hbit

end Upper

open Upper Finset

open Classical in
/-- Exact count for the conjunction of the unconditional and CH restrictions. -/
theorem card_chRestricted :
    #{p : Fin 32 → Bool | CHRestrictions (fun i ↦ p i = true)} = 1552120832 := by
  let rows := (range (32 * 2 ^ 17)).filter fun j ↦ permittedCH.testBit j
  have count : #rows = 1515743 :=
    (Table.count_eq (k := 17) (by decide) permittedCH).symm.trans count_permittedCH
  have hr (j) : j ∈ rows ↔ j < 2 ^ 22 ∧ permittedCH.testBit j = true := by
    simp only [rows, mem_filter, mem_range, show 32 * 2 ^ 17 = 2 ^ 22 by decide]
  exact (count_ch_rows rows hr).trans (congrArg (· * 1024) count)

set_option maxRecDepth 4096 in
open Classical in
/-- Under CH at most 1,552,120,832 profiles are realised by topological spaces. -/
theorem card_occurs_le_of_ch (hc : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #{p : Fin 32 → Bool | Occurs p} ≤ 1552120832 := by
  rw [← card_chRestricted]
  apply card_le_card
  intro p hp
  obtain ⟨_, X, t, h⟩ := mem_filter.mp hp
  refine mem_filter.mpr ⟨mem_univ _, ?_⟩
  rw [show (fun i ↦ p i = true) = property X from funext fun i ↦ propext (h i)]
  exact chRestrictions hc X

end TopologyByExample.IndependentProjection
