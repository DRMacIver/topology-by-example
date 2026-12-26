/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottProfiles
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DiagonalSums
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# Closed sets and covering properties of marked Scott sums

The union of two supports is a common lower bound in either summand.
A countable dense sequence in Cantor space supplies a countable open
cover of the tower with no finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)

variable {A : Set C}

/-- A common lower bound for two allowed supports is in both singleton closures. -/
theorem ultraconnected_tower : UltraconnectedSpace (Tower A) := by
  constructor
  intro p q
  obtain ⟨r, hp, hq⟩ := common_lower p q
  exact ⟨r, spec.mpr hp, spec.mpr hq⟩

/-- In the second summand use the union of the two compact sets. -/
theorem ultraconnected_compact : UltraconnectedSpace (SmythPowerdomain A) := by
  constructor
  intro p q
  exact ⟨⟨p.val ∪ q.val, p.nonempty.mono subset_union_left, p.isCompact.union q.isCompact,
    SmythPowerdomain.isSaturated_of_t1Space _⟩, SmythPowerdomain.specLE_iff.mpr subset_union_left,
    SmythPowerdomain.specLE_iff.mpr subset_union_right⟩

/-- Each summand is normal by ultraconnectedness. -/
theorem normal : NormalSpace (Space A) := by
  have := ultraconnected_tower (A := A)
  have := ultraconnected_compact (A := A)
  exact normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

/-- Strong collectionwise normality follows from that of each summand. -/
theorem stronglyCollectionwiseNormal : StronglyCollectionwiseNormalSpace (Space A) := by
  have := ultraconnected_tower (A := A)
  have := ultraconnected_compact (A := A)
  exact stronglyCollectionwiseNormalSpace_sum_iff.mpr
    ⟨SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected,
      SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected⟩

/-- Continuous real functions have at most two values. -/
theorem pseudocompact : PseudocompactSpace (Space A) := by
  have := ultraconnected_tower (A := A)
  have := ultraconnected_compact (A := A)
  exact pseudocompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

/-- Both summands are limit point compact. -/
theorem limitPointCompact : ∀ s : Set (Space A), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have := ultraconnected_tower (A := A)
  have := ultraconnected_compact (A := A)
  exact limitPointCompact_sum_iff.mpr ⟨limitPointCompact_of_ultraconnectedSpace,
    limitPointCompact_of_ultraconnectedSpace⟩

private theorem joint_support (t : Set C) (ht : t.Finite) :
    ∃ p : Tower A, t ⊆ p.val := by
  induction t, ht using Set.Finite.induction_on with
  | empty => exact ⟨Classical.arbitrary _, empty_subset _⟩
  | @insert a t _ _ ih =>
    obtain ⟨q, hq⟩ := ih
    obtain ⟨r, hr, hs⟩ := common_lower (atom A a) q
    exact ⟨r, insert_subset (le_iff.mp hr (mem_singleton a)) (hq.trans (le_iff.mp hs))⟩

/-- The opens omitting single members of a countable dense set have no finite subcover. -/
theorem not_countablyCompact_tower : ¬CountablyCompactSpace (Tower A) := by
  intro h
  obtain ⟨d, hd⟩ := exists_dense_seq C
  let U (n : ℕ) := {p : Tower A | Disjoint p.val {d n}}
  have ho (n) : IsOpen (U n) := isOpen_disjoint fun p ↦
    (p.isClosed.inter isClosed_singleton).isCompact
  have hcov : univ ⊆ ⋃ n, U n := by
    intro p _
    obtain ⟨m, x, hx⟩ := p.shape
    have hn : p.val ≠ univ := by
      intro he
      refine uncountable_branches ((countable_range fun i ↦ leaf m i x).mono fun a _ ↦ ?_)
      exact mem_support.mp ((hx.trans he).symm ▸ mem_univ a)
    obtain ⟨n, hn⟩ := hd.exists_mem_open p.isClosed.isOpen_compl (nonempty_compl.mpr hn)
    exact mem_iUnion.mpr ⟨n, disjoint_singleton_right.mpr hn⟩
  obtain ⟨t, ht, hu⟩ := isCountablyCompact_iff_countable_open_cover'.mp
    h.isCountablyCompact_univ U ho hcov
  obtain ⟨p, hp⟩ := joint_support (A := A) _ (ht.image d)
  obtain ⟨n, hn, hh⟩ := mem_iUnion₂.mp (hu (mem_univ p))
  exact disjoint_singleton_right.mp hh (hp (mem_image_of_mem d hn))

/-- Countable compactness fails even though every infinite set has a limit point. -/
theorem not_countablyCompact : ¬CountablyCompactSpace (Space A) :=
  fun h ↦ not_countablyCompact_tower (countablyCompactSpace_sum_iff.mp h).1

/-- A countably metacompact ultraconnected summand would be countably compact. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace (Space A) := by
  intro h
  have := (countablyMetacompactSpace_sum_iff.mp h).1
  have := ultraconnected_tower (A := A)
  exact not_countablyCompact_tower (A := A)
    countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace

/-- A compact neighbourhood closure on the tower would give compactness there. -/
theorem not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace (Space A) := by
  intro h
  have := (locallyRelativelyCompactSpace_sum_iff.mp h).1
  have := ultraconnected_tower (A := A)
  have : CompactSpace (Tower A) :=
    SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected
  exact not_countablyCompact_tower (A := A) inferInstance

end TopologyByExample.MarkedScottSum
