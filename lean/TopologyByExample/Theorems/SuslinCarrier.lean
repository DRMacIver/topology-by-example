/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.NowhereSeparable
public import TopologyByExample.Theorems.SparseTwin083

/-!
# `TopologyByExample.Theorems.SuslinCarrier`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrderedCovering
section _Consolidated_001

/-!
# Covering and local connectedness in complete ccc orders

Countable cofinal and coinitial sets give a countable covering by compact
closed intervals. Completeness and order density make open intervals connected,
so they also give connected local bases. These facts apply to complete dense
Suslin lines without adding any topological profile to their existence hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [NoMinOrder X] [NoMaxOrder X]

/-- Compact intervals and the ccc give sigma compactness in a dense endpoint-free order. -/
theorem sigmaCompactSpace_of_ccc_order [CompactIccSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SigmaCompactSpace X := by
  obtain ⟨R, hRc, hR⟩ := exists_countable_cofinal_of_ccc hccc
  obtain ⟨L, hLc, hL⟩ := exists_countable_cofinal_of_ccc (X := Xᵒᵈ) hccc
  let : Countable R := hRc.to_subtype
  let : Countable L := hLc.to_subtype
  let K (p : L × R) : Set X := Icc p.1.val p.2.val
  have hc : IsSigmaCompact (⋃ p, K p) :=
    isSigmaCompact_iUnion_of_isCompact K (fun _ ↦ isCompact_Icc)
  have he : (⋃ p, K p) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨l, hl, hlx⟩ := hL x
    obtain ⟨r, hr, hxr⟩ := hR x
    exact mem_iUnion.mpr ⟨(⟨l, hl⟩, ⟨r, hr⟩), hlx, hxr⟩
  exact isSigmaCompact_univ_iff.mp (he ▸ hc)

/-- Dense complete linear orders have connected open neighbourhood bases. -/
theorem locallyConnectedSpace_of_complete_dense_order (Y : Type*)
    [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y] [TopologicalSpace Y]
    [OrderTopology Y] [NoMinOrder Y] [NoMaxOrder Y] : LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨a, b, ⟨hax, hxb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  exact ⟨Ioo a b, Ioo_mem_nhds hax hxb,
    isPreconnected_Ioo, hsub⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderedPerfectNormal
section _Consolidated_002

/-!
# Perfect normality of complete dense ccc orders

Every open order-connected set is a countable union of compact intervals.
Open connected components give a countable decomposition of an arbitrary
open set, so all open sets are sigma compact. Taking complements proves
that closed sets are G-delta.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [NoMinOrder X] [NoMaxOrder X]
  [CompactIccSpace X]

/-- An open order-connected subset of a ccc order is sigma compact. -/
theorem isSigmaCompact_open_ordConnected_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U : Set X} (ho : IsOpen U) (hc : U.OrdConnected) : IsSigmaCompact U := by
  have hright : ∀ b ∈ U, ∃ d ∈ U, b < d := by
    intro b hb
    obtain ⟨l, r, ⟨hlb, hbr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hb)
    obtain ⟨d, hbd, hdr⟩ := exists_between hbr
    exact ⟨d, hsub ⟨hlb.trans hbd, hdr⟩, hbd⟩
  have hleft : ∀ b ∈ U, ∃ d ∈ U, d < b := by
    intro b hb
    obtain ⟨l, r, ⟨hlb, hbr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hb)
    obtain ⟨d, hld, hdb⟩ := exists_between hlb
    exact ⟨d, hsub ⟨hld, hdb.trans hbr⟩, hdb⟩
  obtain ⟨R, hRU, hRc, hR⟩ := exists_countable_cofinal_subset_of_ccc hccc U hright
  obtain ⟨L, hLU, hLc, hL⟩ :=
    exists_countable_cofinal_subset_of_ccc (X := Xᵒᵈ) hccc U hleft
  let : Countable R := hRc.to_subtype
  let : Countable L := hLc.to_subtype
  let K (p : L × R) : Set X := Icc p.1.val p.2.val
  have he : (⋃ p, K p) = U := by
    apply Subset.antisymm
    · exact iUnion_subset fun p ↦ hc.out (hLU p.1.property) (hRU p.2.property)
    · intro x hx
      obtain ⟨l, hl, hlx⟩ := hL x hx
      obtain ⟨r, hr, hxr⟩ := hR x hx
      exact mem_iUnion.mpr ⟨(⟨l, hl⟩, ⟨r, hr⟩), hlx, hxr⟩
  exact he ▸ isSigmaCompact_iUnion_of_isCompact K (fun _ ↦ isCompact_Icc)

/-- Open sets in locally connected ccc orders with compact intervals are sigma compact. -/
theorem isSigmaCompact_open_of_ccc_order [LocallyConnectedSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U : Set X} (ho : IsOpen U) : IsSigmaCompact U := by
  let C : Set (Set X) := {V | ∃ x ∈ U, V = connectedComponentIn U x}
  have hCo : ∀ V ∈ C, IsOpen V ∧ V.Nonempty := by
    rintro V ⟨x, hx, rfl⟩
    exact ⟨ho.connectedComponentIn, ⟨x, mem_connectedComponentIn hx⟩⟩
  have hCd : C.PairwiseDisjoint id := by
    rintro V ⟨x, hx, rfl⟩ W ⟨y, hy, rfl⟩ hne
    apply Set.disjoint_left.mpr
    intro z hxz hyz
    exact hne ((connectedComponentIn_eq hxz).trans (connectedComponentIn_eq hyz).symm)
  have hCc := hccc C hCo hCd
  have he : ⋃₀ C = U := by
    apply Subset.antisymm
    · rintro x ⟨V, ⟨y, hy, rfl⟩, hx⟩
      exact connectedComponentIn_subset U y hx
    · intro x hx
      exact ⟨connectedComponentIn U x, ⟨x, hx, rfl⟩, mem_connectedComponentIn hx⟩
  rw [← he]
  apply isSigmaCompact_sUnion C hCc
  rintro ⟨V, x, hx, rfl⟩
  exact isSigmaCompact_open_ordConnected_of_ccc hccc ho.connectedComponentIn
    isPreconnected_connectedComponentIn.ordConnected

/-- A complete dense endpoint-free ccc order is perfectly normal. -/
theorem perfectlyNormalSpace_of_ccc_complete_order (Y : Type*)
    [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y] [TopologicalSpace Y]
    [OrderTopology Y] [NoMinOrder Y] [NoMaxOrder Y]
    (hccc : ∀ S : Set (Set Y), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : PerfectlyNormalSpace Y := by
  let : LocallyConnectedSpace Y := locallyConnectedSpace_of_complete_dense_order Y
  refine ⟨?_⟩
  intro F hF
  obtain ⟨K, hK, he⟩ := isSigmaCompact_open_of_ccc_order hccc hF.isOpen_compl
  have hf : F = ⋂ n, (K n)ᶜ := by rw [← compl_iUnion, he, compl_compl]
  rw [hf]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hK n).isClosed.isOpen_compl

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderedPaths
section _Consolidated_003

/-!
# Paths in orders with no separable interval

An open set contained in the closure of a countable ambient set is separable
in its own topology. A nonconstant connected separable image in a linear
order contains a nonempty separable interval. Thus a line whose nonempty
open intervals are nonseparable has only constant paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Ambient separability of an open set gives separability in its subspace topology. -/
theorem separableSpace_of_isOpen_isSeparable {X : Type*} [TopologicalSpace X]
    {S : Set X} (ho : IsOpen S) (hs : IsSeparable S) : SeparableSpace S := by
  obtain ⟨C, hCc, hSC⟩ := hs
  refine ⟨Subtype.val ⁻¹' C, hCc.preimage Subtype.val_injective, ?_⟩
  apply Subtype.dense_iff.mpr
  intro x hx
  apply mem_closure_iff.mpr
  intro U hU hxU
  obtain ⟨y, hyUS, hyC⟩ := mem_closure_iff.mp (hSC hx) (U ∩ S)
    (hU.inter ho) ⟨hxU, hx⟩
  exact ⟨y, hyUS.1, ⟨⟨y, hyUS.2⟩, hyC, rfl⟩⟩

/-- A connected separable domain has only constant continuous maps into such an order. -/
theorem continuous_apply_eq_of_no_separable_interval {X Y : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [TopologicalSpace Y] [PreconnectedSpace Y] [SeparableSpace Y]
    (hns : ∀ a b : X, a < b → ¬SeparableSpace (Ioo a b))
    {f : Y → X} (hf : Continuous f) (u v : Y) : f u = f v := by
  have hnot (s t : Y) : ¬f s < f t := by
    intro hst
    have hi : Ioo (f s) (f t) ⊆ range f :=
      Ioo_subset_Icc_self.trans ((isPreconnected_range hf).Icc_subset
        (mem_range_self s) (mem_range_self t))
    exact hns _ _ hst (separableSpace_of_isOpen_isSeparable isOpen_Ioo
      ((isSeparable_range hf).mono hi))
  exact le_antisymm (le_of_not_gt (hnot v u)) (le_of_not_gt (hnot u v))

/-- A line with no nonempty separable interval is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_no_separable_interval {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    (hns : ∀ a b : X, a < b → ¬SeparableSpace (Ioo a b)) :
    TotallyPathDisconnectedSpace X where
  eq_of_joined x y h := by
    obtain ⟨p⟩ := h
    simpa using continuous_apply_eq_of_no_separable_interval hns p.continuous 0 1

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.SuslinCarrier
section _Consolidated_004

/-!
# A nowhere-separable interval of a standard Suslin line

The existence hypothesis uses only the usual complete dense endpoint-free
nonseparable ccc linear order. A nowhere-separable interval is chosen by
the maximal disjoint-family argument, rather than imposed as an additional
existence assumption. Its order and topology are inherited from that line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SuslinLine

/-- The standard order-theoretic data of a Suslin line. -/
structure StandardLine where
  /-- The underlying set. -/
  Carrier : Type
  /-- Conditional completeness of the linear order. -/
  order : ConditionallyCompleteLinearOrder Carrier
  /-- Density of the order. -/
  dense : @DenselyOrdered Carrier order.toLT
  /-- There is no least point. -/
  noMin : @NoMinOrder Carrier order.toLT
  /-- There is no greatest point. -/
  noMax : @NoMaxOrder Carrier order.toLT
  /-- There are at least two points. -/
  nontrivial : Nontrivial Carrier
  /-- The topology. -/
  topology : TopologicalSpace Carrier
  /-- The topology is the order topology. -/
  orderTopology : @OrderTopology Carrier topology order.toPreorder
  /-- Pairwise disjoint nonempty open families are countable. -/
  ccc : ∀ S : Set (Set Carrier), (∀ U ∈ S, @IsOpen Carrier topology U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable
  /-- The line is nonseparable. -/
  nonseparable : ¬@SeparableSpace Carrier topology

attribute [instance] StandardLine.order StandardLine.dense StandardLine.noMin
  StandardLine.noMax StandardLine.nontrivial StandardLine.topology StandardLine.orderTopology

/-- The standard existence of a Suslin line, without any added profile assumptions. -/
def ExistsSuslinLine : Prop := Nonempty StandardLine

namespace StandardLine

variable (L : StandardLine)

/-- The nonseparable interval reduction applied to the given line. -/
theorem exists_interval : ∃ a b : L.Carrier, a < b ∧
    ∀ c d : L.Carrier, c < d → Ioo c d ⊆ Ioo a b → ¬SeparableSpace (Ioo c d) :=
  exists_nowhere_separable_interval_of_ccc L.ccc L.nonseparable

/-- Left endpoint of the selected interval. -/
def left : L.Carrier := L.exists_interval.choose

/-- Right endpoint of the selected interval. -/
def right : L.Carrier := L.exists_interval.choose_spec.choose

/-- The selected interval has distinct ordered endpoints. -/
theorem left_lt_right : L.left < L.right := L.exists_interval.choose_spec.choose_spec.1

/-- Every nonempty open interval inside the selected interval is nonseparable. -/
theorem interval_nonseparable (c d : L.Carrier) (hcd : c < d)
    (hsub : Ioo c d ⊆ Ioo L.left L.right) : ¬SeparableSpace (Ioo c d) :=
  L.exists_interval.choose_spec.choose_spec.2 c d hcd hsub

/-- The actual selected open interval, with its inherited topology. -/
abbrev Reduced := Ioo L.left L.right

instance : Inhabited L.Reduced :=
  ⟨⟨(exists_between L.left_lt_right).choose,
    (exists_between L.left_lt_right).choose_spec⟩⟩

/-- The selected line retains the countable chain condition. -/
theorem reduced_ccc : ∀ S : Set (Set L.Reduced),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isOpenEmbedding isOpen_Ioo.isOpenEmbedding_subtypeVal L.ccc

/-- The selected interval is nonseparable. -/
theorem reduced_nonseparable : ¬SeparableSpace L.Reduced :=
  L.interval_nonseparable _ _ L.left_lt_right subset_rfl

/-- Every nonempty open subinterval of the selected line is nonseparable. -/
theorem reduced_interval_nonseparable (c d : L.Reduced) (hcd : c < d) :
    ¬SeparableSpace (Ioo c d) := by
  intro hsep
  let : SeparableSpace (Ioo c d) := hsep
  have hs : IsSeparable (Ioo c d : Set L.Reduced) := IsSeparable.of_subtype _
  have him : IsSeparable (Ioo c.val d.val : Set L.Carrier) := by
    rw [← image_subtypeVal_Ioo c d]
    exact hs.image continuous_subtypeVal
  apply L.interval_nonseparable c.val d.val hcd
    (fun x hx ↦ ⟨c.property.1.trans hx.1, hx.2.trans d.property.2⟩)
  exact separableSpace_of_isOpen_isSeparable isOpen_Ioo him

instance : FirstCountableTopology L.Reduced :=
  firstCountableTopology_of_ccc_dense_order L.reduced_ccc

instance : SigmaCompactSpace L.Reduced := sigmaCompactSpace_of_ccc_order L.reduced_ccc

instance : LocallyConnectedSpace L.Reduced :=
  locallyConnectedSpace_of_complete_dense_order L.Reduced

instance : PerfectlyNormalSpace L.Reduced :=
  perfectlyNormalSpace_of_ccc_complete_order L.Reduced L.reduced_ccc

instance : TotallyPathDisconnectedSpace L.Reduced :=
  totallyPathDisconnectedSpace_of_no_separable_interval L.reduced_interval_nonseparable

end StandardLine

end TopologyByExample.SuslinLine

end
end _Consolidated_004
