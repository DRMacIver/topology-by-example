/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# `TopologyByExample.Spaces.Polish.Bundle06`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BernsteinConnectedSet
section _Consolidated_001

/-!
# Properties of Bernstein's connected set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set TopologicalSpace
namespace TopologyByExample.BernsteinPlane

instance : Nonempty carrier := isConnected_carrier.nonempty.to_subtype

instance : PreconnectedSpace carrier :=
  Subtype.preconnectedSpace isPreconnected_carrier

/-- The chosen subset and its complement are both dense in the plane. -/
theorem dense_both : Dense carrier ∧ Dense carrierᶜ :=
  ⟨dense_carrier, dense_compl_carrier⟩

/-- Sigma compactness would make the chosen carrier meagre in itself. -/
theorem isMeagre_univ_of_sigmaCompactSpace (h : SigmaCompactSpace carrier) :
    IsMeagre (Set.univ : Set carrier) := by
  let := h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := carrier)
  rw [← hcover]
  apply isMeagre_iUnion
  intro n
  apply IsNowhereDense.isMeagre
  change interior (closure (K n)) = ∅
  rw [(hK n).isClosed.closure_eq]
  exact interior_compact_eq_empty (hK n)

/-- Second category would rule out sigma compactness of the chosen carrier. -/
theorem not_sigmaCompactSpace_of_secondCategory
    (h : ¬ IsMeagre (Set.univ : Set carrier)) : ¬ SigmaCompactSpace carrier := by
  intro hs
  exact h (isMeagre_univ_of_sigmaCompactSpace hs)

/-- Complete metrizability and sigma compactness cannot both hold for the carrier. -/
theorem not_completelyMetrizable_and_sigmaCompact :
    ¬ (IsCompletelyMetrizableSpace carrier ∧ SigmaCompactSpace carrier) := by
  rintro ⟨hc, hs⟩
  let := hc
  let : BaireSpace carrier := baireSpace_of_isCompletelyMetrizableSpace
  exact not_isMeagre_univ_of_baireSpace (isMeagre_univ_of_sigmaCompactSpace hs)

/-- Every compact subset of the chosen carrier is totally disconnected. -/
theorem isTotallyDisconnected_compact {K : Set carrier} (hK : IsCompact K) :
    IsTotallyDisconnected K := by
  apply isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn Subtype.val_injective
  have hJ := hK.image (continuous_subtypeVal : Continuous ((↑) : carrier → ℝ × ℝ))
  intro S hS hc x hx y hy
  have hcl : closure S ⊆ ((↑) : carrier → ℝ × ℝ) '' K :=
    closure_minimal hS hJ.isClosed
  have hcomp := hJ.of_isClosed_subset isClosed_closure hcl
  have hsub : closure S ⊆ carrier := by
    intro z hz
    obtain ⟨w, _, rfl⟩ := hcl hz
    exact w.property
  exact subsingleton_of_isCompact_of_isPreconnected hcomp hc.closure hsub
    (subset_closure hx) (subset_closure hy)

/-- Bernstein's connected set is not sigma compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace carrier := by
  intro hs
  let := hs
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := carrier)
  have hsub := CompactAvoidance.subsingleton_of_preconnected_compact_cover K hK
    (fun n ↦ isTotallyDisconnected_compact (hK n)) hcover
  obtain ⟨x, hx, hxA⟩ := meets (vertical 0)
  obtain ⟨y, hy, hyA⟩ := meets (vertical 1)
  have he : x = y := congrArg Subtype.val (hsub.elim (⟨x, hxA⟩ : carrier) ⟨y, hyA⟩)
  have hx0 : x.1 = 0 := hx
  have hy1 : y.1 = 1 := hy
  rw [he, hy1] at hx0
  norm_num at hx0

/-- Compact subsets of the complementary subspace are totally disconnected. -/
theorem isTotallyDisconnected_compact_compl {K : Set ↥carrierᶜ} (hK : IsCompact K) :
    IsTotallyDisconnected K := by
  apply isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn Subtype.val_injective
  have hJ := hK.image (continuous_subtypeVal : Continuous ((↑) : ↥carrierᶜ → ℝ × ℝ))
  apply isTotallyDisconnected_of_closed_disjoint hJ.isClosed
  apply Set.disjoint_left.mpr
  rintro x ⟨y, _, rfl⟩ hx
  exact y.property hx

/-- The complement of the chosen carrier is not sigma compact. -/
theorem not_sigmaCompactSpace_compl : ¬ SigmaCompactSpace ↥carrierᶜ := by
  intro hs
  let := hs
  let : PreconnectedSpace ↥carrierᶜ :=
    Subtype.preconnectedSpace isPreconnected_compl_carrier
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := ↥carrierᶜ)
  have hsub := CompactAvoidance.subsingleton_of_preconnected_compact_cover K hK
    (fun n ↦ isTotallyDisconnected_compact_compl (hK n)) hcover
  obtain ⟨x, hx, hxA⟩ := meets_compl (vertical 0)
  obtain ⟨y, hy, hyA⟩ := meets_compl (vertical 1)
  have he : x = y := congrArg Subtype.val (hsub.elim (⟨x, hxA⟩ : ↥carrierᶜ) ⟨y, hyA⟩)
  have hx0 : x.1 = 0 := hx
  have hy1 : y.1 = 1 := hy
  rw [he, hy1] at hx0
  norm_num at hx0

/-- The chosen carrier is not a countable intersection of open plane sets. -/
theorem not_isGδ_carrier : ¬ IsGδ carrier := by
  intro h
  obtain ⟨U, hU, he⟩ := h.eq_iInter_nat
  apply not_sigmaCompactSpace_compl
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  have hec : carrierᶜ = ⋃ n, (U n)ᶜ := by rw [he, compl_iInter]
  rw [hec]
  apply isSigmaCompact_iUnion
  intro n
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr (hU n).isClosed_compl.sigmaCompactSpace

/-- Bernstein's connected set admits no compatible complete metric. -/
theorem not_completelyMetrizableSpace : ¬ IsCompletelyMetrizableSpace carrier := by
  intro h
  let := h
  exact not_isGδ_carrier (isGδ_of_dense_of_completelyMetrizable dense_carrier)

/-- The explicit paired choices lie in the meagre plane reservoir. -/
theorem carrier_subset_reservoir : carrier ⊆ BernsteinMeagreReservoir.planeReservoir := by
  rintro x ⟨a, rfl⟩
  exact (BernsteinRecursion.pairs_spec _
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a).1.2

/-- This representative is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set carrier) :=
  BernsteinMeagreReservoir.meagre_univ_of_dense_subset dense_carrier
    BernsteinMeagreReservoir.isMeagre_planeReservoir carrier_subset_reservoir

/-- This representative is not of second category. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set carrier) :=
  not_not_intro isMeagre_univ

end TopologyByExample.BernsteinPlane

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CollapsedBernstein
section _Consolidated_002

/-!
# Collapsing a closed discrete set in Bernstein's connected set

Identifying the points of an infinite closed discrete subset produces a nonmetrizable,
perfectly normal space. Connectedness, local connectedness, and total path disconnectedness
survive the quotient. The quotient is Lindelöf but not compact: a compact collapse of a closed
σ-compact set in a metric space forces the space to be σ-compact
(`TopologyByExample.Collapse.sigmaCompactSpace_of_compactSpace`), and Bernstein's set is not.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Collapsing a nonempty closed subset of a totally path-disconnected T₁ space
preserves total path disconnectedness. Off the collapsed point every path is locally constant,
and the fibre of any point reached there is both open and closed in the interval. -/
theorem Collapse.totallyPathDisconnectedSpace {X : Type*} [TopologicalSpace X] [T1Space X]
    [TotallyPathDisconnectedSpace X] {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) :
    TotallyPathDisconnectedSpace (Collapse A) where
  eq_of_joined a b hab := by
    obtain ⟨p, hp⟩ := hne
    let := t1Space hA
    let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    obtain ⟨γ⟩ := hab
    let e := (isOpenEmbedding_compl hA).isEmbedding.toHomeomorph
    let V := range (fun x : ↥(Aᶜ) ↦ mk A x.val)
    have hV : IsOpen V := (isOpenEmbedding_compl hA).isOpen_range
    by_cases h : ∃ s : unitInterval, γ s ∈ V
    · obtain ⟨s, hs⟩ := h
      let K := γ ⁻¹' ({γ s} : Set (Collapse A))
      have hclosed : IsClosed K := isClosed_singleton.preimage γ.continuous
      have hopen : IsOpen K := by
        rw [isOpen_iff_mem_nhds]
        intro t ht
        have ht' : γ t = γ s := ht
        have htV : t ∈ γ ⁻¹' V := show γ t ∈ V from ht'.symm ▸ hs
        refine Filter.mem_of_superset
          (pathComponentIn_mem_nhds ((hV.preimage γ.continuous).mem_nhds htV)) ?_
        intro u hu
        have huV := pathComponentIn_subset hu
        let lift : ↥(γ ⁻¹' V) → X := fun v ↦ (e.symm ⟨γ v.val, v.property⟩).val
        have hlift : Continuous lift := continuous_subtypeVal.comp (e.symm.continuous.comp
          ((γ.continuous.comp continuous_subtypeVal).subtype_mk _))
        have hj : JoinedIn (γ ⁻¹' V) t u := hu
        have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.joined_subtype.map hlift)
        have hinj : e.symm ⟨γ t, htV⟩ = e.symm ⟨γ u, huV⟩ := Subtype.ext he
        have heq : γ t = γ u := congrArg Subtype.val (e.symm.injective hinj)
        exact heq.symm.trans ht'
      have hall := IsClopen.eq_univ ⟨hclosed, hopen⟩ (show K.Nonempty from ⟨s, rfl⟩)
      have hzero : γ 0 = γ s := (hall ▸ Set.mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ K)
      have hone : γ 1 = γ s := (hall ▸ Set.mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ K)
      simpa using hzero.trans hone.symm
    · have hconst (s : unitInterval) : γ s = mk A p := by
        by_contra hs
        exact h ⟨s, by rw [show V = _ from range_compl hp]; exact hs⟩
      simpa using (hconst 0).trans (hconst 1).symm

/-- If collapsing a nonempty closed σ-compact subset `A` of a pseudometric space gives a compact
space, then the space itself is σ-compact. For each `n`, the points at distance at least
`1 / (n + 1)` from `A` form a closed set missing `A`; its image is closed in the compact quotient,
and the quotient map is an embedding away from `A`, so the set is compact. These sets and `A`
cover the space. -/
theorem Collapse.sigmaCompactSpace_of_compactSpace {X : Type*} [PseudoMetricSpace X]
    {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) (hσ : IsSigmaCompact A)
    [CompactSpace (Collapse A)] : SigmaCompactSpace X := by
  let F : ℕ → Set X := fun n ↦ {x | 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A}
  have hFA (n : ℕ) : F n ⊆ Aᶜ := fun x hx hxA ↦ by
    have hx : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A := hx
    rw [Metric.infDist_zero_of_mem hxA] at hx
    exact (not_le.2 (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hx
  have hFc (n : ℕ) : IsCompact (F n) := by
    have hFcl : IsClosed (F n) := isClosed_le continuous_const (Metric.continuous_infDist_pt A)
    have hsat : Collapse.mk A ⁻¹' (Collapse.mk A '' F n) = F n := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro y ⟨x, hx, hxy⟩
      exact Collapse.eq_of_mk_eq_mk_of_notMem hxy (hFA n hx) ▸ hx
    have himg : IsCompact (Collapse.mk A '' F n) := by
      refine (Collapse.isQuotientMap_mk.isClosed_preimage.mp ?_).isCompact
      rwa [hsat]
    have hsub : Collapse.mk A '' F n ⊆ range fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨⟨x, hFA n hx⟩, rfl⟩
    have hpre := ((Collapse.isOpenEmbedding_compl hA).isInducing.isCompact_preimage_iff
      hsub).mpr himg
    refine (hpre.image continuous_subtypeVal).of_isClosed_subset hFcl fun x hx ↦ ?_
    exact ⟨⟨x, hFA n hx⟩, ⟨x, hx, rfl⟩, rfl⟩
  have hU : ⋃ o : Option ℕ, o.elim A F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((hA.notMem_iff_infDist_pos hne).1 hx)
      exact mem_iUnion.2 ⟨some n, hn.le⟩
  rw [← isSigmaCompact_univ_iff, ← hU]
  exact isSigmaCompact_iUnion _ fun
    | none => hσ
    | some n => (hFc n).isSigmaCompact

namespace CollapsedBernstein

/-- The Bernstein set contains an infinite closed discrete subset. -/
theorem exists_set :
    ∃ A : Set BernsteinPlane.carrier, A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  obtain ⟨A, _, _, hi, hc, hd⟩ := exists_countable_infinite_closed_discrete_containing
    (X := BernsteinPlane.carrier) (fun h ↦ by
      let := h
      exact BernsteinPlane.not_sigmaCompactSpace inferInstance) (Classical.arbitrary _)
  exact ⟨A, hi, hc, hd⟩

/-- An infinite closed discrete subset of the planar Bernstein set. -/
def collapsedSet : Set BernsteinPlane.carrier := exists_set.choose

private theorem spec :
    collapsedSet.Infinite ∧ IsClosed collapsedSet ∧ IsDiscrete collapsedSet :=
  exists_set.choose_spec

/-- Bernstein's connected set with the chosen subset identified to a point. -/
abbrev Space := Collapse collapsedSet

instance : T1Space Space := Collapse.t1Space spec.2.1
instance : PerfectlyNormalSpace Space := Collapse.perfectlyNormalSpace spec.2.1
instance : ConnectedSpace Space := by
  let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
  exact Collapse.surjective_mk.connectedSpace Collapse.continuous_mk
instance : LocallyConnectedSpace Space := by
  let := BernsteinPlane.locallyConnectedSpace
  exact Collapse.isQuotientMap_mk.isCoinducing.locallyConnectedSpace
instance : TotallyPathDisconnectedSpace Space := by
  let := BernsteinPlane.totally_path_disconnected
  exact Collapse.totallyPathDisconnectedSpace spec.2.1 spec.1.nonempty

/-- The collapsed set is countable, being closed and discrete in a Lindelöf space. -/
theorem countable_collapsedSet : collapsedSet.Countable :=
  spec.2.1.isLindelof.countable_of_isDiscrete spec.2.2

/-- The quotient is Lindelöf, as a continuous image of a second-countable space. -/
theorem lindelofSpace : LindelofSpace Space :=
  inferInstance

/-- The quotient is not compact: otherwise Bernstein's set would be σ-compact. -/
theorem not_compactSpace : ¬CompactSpace Space := fun _ ↦ by
  let : Countable collapsedSet := countable_collapsedSet.to_subtype
  have hσ : IsSigmaCompact collapsedSet := by
    simpa using isSigmaCompact_iUnion_of_isCompact (fun x : collapsedSet ↦ {x.val})
      fun _ ↦ isCompact_singleton
  exact BernsteinPlane.not_sigmaCompactSpace
    (Collapse.sigmaCompactSpace_of_compactSpace spec.2.1 spec.1.nonempty hσ)

/-- The collapsed point has no countable local base, so the quotient is nonmetrizable. -/
theorem not_metrizableSpace : ¬ MetrizableSpace Space := by
  intro h
  let := h
  let : Infinite BernsteinPlane.carrier :=
    Cardinal.infinite_iff.mpr (BernsteinPlane.cardinal_carrier ▸ Cardinal.aleph0_lt_continuum.le)
  let : ConnectedSpace BernsteinPlane.carrier := ⟨inferInstance⟩
  apply Collapse.not_firstCountableTopology spec.2.1 (Set.Subset.refl collapsedSet)
    spec.1 spec.2.1 spec.2.2 _ (inferInstance : FirstCountableTopology Space)
  rw [interior_eq_empty_of_isDiscrete spec.2.2]
  exact Set.disjoint_empty _

end CollapsedBernstein
end TopologyByExample

end
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompactCantorBiconnected
section _Consolidated_003

/-!
# Compact T₁ and T₀ non-strongly-connected biconnected spaces

This file constructs three pure-ZFC compact, paracompact, non-normal, non-strongly-connected
biconnected spaces settling the remaining compact biconnected rows of the 30-property study:

1. `TopologyByExample.CantorFiberSpace`: an auxiliary compact, T₁, totally disconnected topology
   on `C × C` (where `C = ℕ → Bool`) admitting a continuous surjection onto `[0, 1]` whose fibres
   over `1` are hit by every nonempty clopen subset.
2. `TopologyByExample.CompactDispersionCantor`: the quotient of `CantorFiberSpace` collapsing the
   height-`1` fibre to a single apex. It is compact, T₁, has a dispersion point, and is not
   strongly connected.
3. `TopologyByExample.AttachedCompactDispersionCantor`: `PointAttachment` at the apex of
   `CompactDispersionCantor`. It is compact, T₀, not T₁, has a dispersion point, and is neither
   strongly connected, path connected, nor locally connected.
4. `TopologyByExample.CompactUltrafilterCantor`: `(ℕ ∪ {∞}) ⊔ CantorFiberSpace`, attaching the
   height-`1` fibre to `hyperfilter ℕ`. It is compact, T₁, biconnected, dispersion-free, and not
   strongly connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Binary surjection from the Cantor space onto `[0, 1]` -/

section CantorSurjection

/-- The all-`true` point of the Cantor space `ℕ → Bool`. -/
def cantorTop : ℕ → Bool := fun _ ↦ true

/-- The all-`false` point of the Cantor space `ℕ → Bool`. -/
def cantorBot : ℕ → Bool := fun _ ↦ false

/-- Standard binary expansion map `ℕ → Bool → ℝ`, mapping onto `[0, 1]`. -/
def cantorToUnit (c : ℕ → Bool) : ℝ :=
  ∑' n : ℕ, if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0

private theorem hasSum_half_pow_succ : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
  have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
    simpa [one_div] using hasSum_geometric_two
  have h1 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) * ((1 : ℝ) / 2) ^ n) ((1 / 2) * 2) :=
    h0.mul_left (1 / 2)
  simpa [pow_succ', mul_comm] using h1

private theorem summable_half_pow_succ : Summable (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) :=
  hasSum_half_pow_succ.summable

private theorem summable_cantorToUnit (c : ℕ → Bool) :
    Summable (fun n : ℕ ↦ if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
  Summable.of_nonneg_of_le
    (fun n ↦ by split_ifs <;> positivity)
    (fun n ↦ by split_ifs <;> [exact le_rfl; positivity])
    summable_half_pow_succ

/-- `cantorToUnit` is continuous on the Cantor space `ℕ → Bool`. -/
theorem continuous_cantorToUnit : Continuous cantorToUnit := by
  refine continuous_tsum (f := fun (n : ℕ) (c : ℕ → Bool) ↦
      if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0)
    (u := fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1))
    (fun n ↦ ?_) summable_half_pow_succ (fun n c ↦ ?_)
  · exact (continuous_of_discreteTopology (f := fun b : Bool ↦
      if b then ((1 : ℝ) / 2) ^ (n + 1) else 0)).comp (continuous_apply n)
  · split_ifs
    · rw [Real.norm_of_nonneg (by positivity)]
    · rw [norm_zero]; positivity

theorem cantorToUnit_nonneg (c : ℕ → Bool) : 0 ≤ cantorToUnit c :=
  tsum_nonneg fun n ↦ by split_ifs <;> positivity

theorem cantorToUnit_le_one (c : ℕ → Bool) : cantorToUnit c ≤ 1 := by
  calc cantorToUnit c
      ≤ ∑' n : ℕ, ((1 : ℝ) / 2) ^ (n + 1) :=
        (summable_cantorToUnit c).tsum_le_tsum
          (fun n ↦ by split_ifs <;> [exact le_rfl; positivity])
          summable_half_pow_succ
    _ = 1 := hasSum_half_pow_succ.tsum_eq

theorem cantorToUnit_bot : cantorToUnit cantorBot = 0 := by
  simp [cantorToUnit, cantorBot]

theorem cantorToUnit_top : cantorToUnit cantorTop = 1 := by
  simpa [cantorToUnit, cantorTop] using hasSum_half_pow_succ.tsum_eq

theorem cantorToUnit_eq_one_iff {c : ℕ → Bool} : cantorToUnit c = 1 ↔ c = cantorTop := by
  constructor
  · intro hc
    funext k
    by_contra hck
    have hck_false : c k = false := by cases h : c k <;> simp_all [cantorTop]
    have hlt : cantorToUnit c < 1 := by
      rw [← hasSum_half_pow_succ.tsum_eq]
      exact (summable_cantorToUnit c).tsum_lt_tsum (i := k)
        (fun n ↦ by split_ifs <;> [exact le_rfl; positivity])
        (by simp [hck_false])
        summable_half_pow_succ
    linarith
  · rintro rfl
    exact cantorToUnit_top

private def binaryRem (t : ℝ) : ℕ → ℝ
  | 0 => t
  | n + 1 => if (1 : ℝ) / 2 ≤ binaryRem t n then 2 * binaryRem t n - 1 else 2 * binaryRem t n

private def binaryDigits (t : ℝ) (n : ℕ) : Bool :=
  decide ((1 : ℝ) / 2 ≤ binaryRem t n)

private theorem binaryRem_mem_Icc {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ∀ n : ℕ, 0 ≤ binaryRem t n ∧ binaryRem t n ≤ 1 := by
  intro n
  induction n with
  | zero => exact ⟨ht0, ht1⟩
  | succ n ih =>
    simp only [binaryRem]
    split_ifs with h <;> constructor <;> linarith

private theorem binary_expansion_step (t : ℝ) :
    ∀ N : ℕ, t =
      (∑ n ∈ Finset.range N, if binaryDigits t n then ((1 : ℝ) / 2) ^ (n + 1) else 0) +
      binaryRem t N * ((1 : ℝ) / 2) ^ N := by
  intro N
  induction N with
  | zero => simp [binaryRem]
  | succ N ih =>
    rw [Finset.sum_range_succ, add_assoc]
    have hstep :
        (if binaryDigits t N then ((1 : ℝ) / 2) ^ (N + 1) else 0) +
          binaryRem t (N + 1) * ((1 : ℝ) / 2) ^ (N + 1) =
        binaryRem t N * ((1 : ℝ) / 2) ^ N := by
      simp only [binaryDigits, binaryRem, decide_eq_true_eq]
      split_ifs <;> ring
    rw [hstep]
    exact ih

/-- Every `t ∈ [0, 1]` lies in the range of `cantorToUnit`. -/
theorem range_cantorToUnit : range cantorToUnit = Icc (0 : ℝ) 1 := by
  ext t
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨cantorToUnit_nonneg c, cantorToUnit_le_one c⟩
  · rintro ⟨ht0, ht1⟩
    refine ⟨binaryDigits t, ?_⟩
    have hsum : HasSum (fun n : ℕ ↦ if binaryDigits t n then ((1 : ℝ) / 2) ^ (n + 1) else 0) t := by
      rw [hasSum_iff_tendsto_nat_of_nonneg (fun n ↦ by split_ifs <;> positivity)]
      have hrem : Tendsto (fun N : ℕ ↦ binaryRem t N * ((1 : ℝ) / 2) ^ N) atTop (𝓝 0) := by
        refine squeeze_zero (fun N ↦ mul_nonneg (binaryRem_mem_Icc ht0 ht1 N).1 (by positivity))
          (fun N ↦ ?_)
          (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 : ℝ) / 2) (by norm_num) (by norm_num))
        calc binaryRem t N * ((1 : ℝ) / 2) ^ N
            ≤ 1 * ((1 : ℝ) / 2) ^ N :=
              mul_le_mul_of_nonneg_right (binaryRem_mem_Icc ht0 ht1 N).2 (by positivity)
          _ = ((1 : ℝ) / 2) ^ N := one_mul _
      have hsub : Tendsto (fun N : ℕ ↦ t - binaryRem t N * ((1 : ℝ) / 2) ^ N) atTop (𝓝 t) := by
        simpa using tendsto_const_nhds.sub hrem
      refine hsub.congr fun N ↦ ?_
      linarith [binary_expansion_step t N]
    exact hsum.tsum_eq

/-- `ℕ → Bool` has no isolated points. -/
private theorem cantor_exists_ne_of_isOpen {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {c : ℕ → Bool} (hcW : c ∈ W) : ∃ c' ∈ W, c' ≠ c := by
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have : N ≤ I.sup id := Finset.le_sup (f := id) h
    omega
  let c' : ℕ → Bool := Function.update c N (!c N)
  refine ⟨c', hsub ?_, fun h ↦ ?_⟩
  · intro i hi
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c', hiN] using (hUo i hi).2
  · have := congrFun h N
    simp [c'] at this

end CantorSurjection

/-! ### Auxiliary compact T₁ totally disconnected space `CantorFiberSpace` -/

/-- `(ℕ → Bool) × (ℕ → Bool)` equipped with a coarser compact T₁ totally disconnected topology
in which pairs `(x, y₁)` and `(x, y₂)` with `cantorToUnit y₁ = cantorToUnit y₂` cannot be separated
by disjoint open sets. -/
structure CantorFiberSpace : Type where
  /-- First (horizontal) Cantor coordinate. -/
  fst : ℕ → Bool
  /-- Second (vertical) Cantor coordinate. -/
  snd : ℕ → Bool

namespace CantorFiberSpace

/-- Topology on `CantorFiberSpace`. -/
instance instTopologicalSpace : TopologicalSpace CantorFiberSpace where
  IsOpen U :=
    ∀ p ∈ U,
      ∃ (A B : Set (ℕ → Bool)) (J : Set ℝ),
        IsOpen A ∧ p.fst ∈ A ∧
        IsOpen B ∧ p.snd ∈ B ∧
        IsOpen J ∧ cantorToUnit p.snd ∈ J ∧
        (∀ y' ∈ B, (⟨p.fst, y'⟩ : CantorFiberSpace) ∈ U) ∧
        (∀ x' ∈ A, x' ≠ p.fst → ∀ y' : ℕ → Bool,
          cantorToUnit y' ∈ J → (⟨x', y'⟩ : CantorFiberSpace) ∈ U)
  isOpen_univ _ _ :=
    ⟨univ, univ, univ, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _,
      fun _ _ ↦ mem_univ _, fun _ _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ p hp := by
    obtain ⟨A₁, B₁, J₁, hA₁o, hpA₁, hB₁o, hpB₁, hJ₁o, hpJ₁, hV₁, hH₁⟩ := h₁ p hp.1
    obtain ⟨A₂, B₂, J₂, hA₂o, hpA₂, hB₂o, hpB₂, hJ₂o, hpJ₂, hV₂, hH₂⟩ := h₂ p hp.2
    exact ⟨A₁ ∩ A₂, B₁ ∩ B₂, J₁ ∩ J₂,
      hA₁o.inter hA₂o, ⟨hpA₁, hpA₂⟩,
      hB₁o.inter hB₂o, ⟨hpB₁, hpB₂⟩,
      hJ₁o.inter hJ₂o, ⟨hpJ₁, hpJ₂⟩,
      fun y' hy' ↦ ⟨hV₁ y' hy'.1, hV₂ y' hy'.2⟩,
      fun x' hx' hne y' hy' ↦ ⟨hH₁ x' hx'.1 hne y' hy'.1, hH₂ x' hx'.2 hne y' hy'.2⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hUS, hpU⟩ := hp
    obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ := hS U hUS p hpU
    exact ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ,
      fun y' hy' ↦ ⟨U, hUS, hV y' hy'⟩,
      fun x' hx' hne y' hy' ↦ ⟨U, hUS, hH x' hx' hne y' hy'⟩⟩

theorem isOpen_iff {U : Set CantorFiberSpace} :
    IsOpen U ↔
      ∀ p ∈ U,
        ∃ (A B : Set (ℕ → Bool)) (J : Set ℝ),
          IsOpen A ∧ p.fst ∈ A ∧
          IsOpen B ∧ p.snd ∈ B ∧
          IsOpen J ∧ cantorToUnit p.snd ∈ J ∧
          (∀ y' ∈ B, (⟨p.fst, y'⟩ : CantorFiberSpace) ∈ U) ∧
          (∀ x' ∈ A, x' ≠ p.fst → ∀ y' : ℕ → Bool,
            cantorToUnit y' ∈ J → (⟨x', y'⟩ : CantorFiberSpace) ∈ U) :=
  Iff.rfl

/-- The identity map from the product Cantor space `(ℕ → Bool) × (ℕ → Bool)` onto
`CantorFiberSpace` is continuous. -/
theorem continuous_ofProd :
    Continuous (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ (⟨p.1, p.2⟩ : CantorFiberSpace)) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ := hUo ⟨p.1, p.2⟩ hp
  refine ⟨A ×ˢ (B ∩ cantorToUnit ⁻¹' J), ?_,
    hAo.prod (hBo.inter (hJo.preimage continuous_cantorToUnit)), ⟨hpA, hpB, hpJ⟩⟩
  rintro ⟨x', y'⟩ ⟨hx'A, hy'B, hy'J⟩
  by_cases hxx : x' = p.1
  · subst hxx
    exact hV y' hy'B
  · exact hH x' hx'A hxx y' hy'J

/-- `CantorFiberSpace` is compact, being a continuous image of `(ℕ → Bool) × (ℕ → Bool)`. -/
instance compactSpace : CompactSpace CantorFiberSpace := by
  rw [← isCompact_univ_iff]
  have hrange : range (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ (⟨p.1, p.2⟩ : CantorFiberSpace)) = univ :=
    eq_univ_of_forall fun ⟨x, y⟩ ↦ ⟨(x, y), rfl⟩
  rw [← hrange, ← image_univ]
  exact isCompact_univ.image continuous_ofProd

/-- The first projection `CantorFiberSpace → (ℕ → Bool)` is continuous. -/
theorem continuous_fst : Continuous (fun p : CantorFiberSpace ↦ p.fst) := by
  rw [continuous_def]
  intro A hAo p hpA
  exact ⟨A, univ, univ, hAo, hpA, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _,
    fun _ _ ↦ hpA, fun _ hx' _ _ _ ↦ hx'⟩

/-- The height map `p ↦ cantorToUnit p.snd` is continuous on `CantorFiberSpace`. -/
theorem continuous_height : Continuous (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) := by
  rw [continuous_def]
  intro J hJo p hpJ
  exact ⟨univ, cantorToUnit ⁻¹' J, J, isOpen_univ, mem_univ _,
    hJo.preimage continuous_cantorToUnit, hpJ, hJo, hpJ,
    fun _ hy' ↦ hy', fun _ _ _ _ hy' ↦ hy'⟩

/-- For any fixed `x : ℕ → Bool` and open `B ⊆ ℕ → Bool`, the set `{p | p.fst = x → p.snd ∈ B}` is
open in `CantorFiberSpace`. -/
theorem isOpen_slice_imp (x : ℕ → Bool) {B : Set (ℕ → Bool)} (hBo : IsOpen B) :
    IsOpen {p : CantorFiberSpace | p.fst = x → p.snd ∈ B} := by
  intro p hp
  by_cases hpx : p.fst = x
  · refine ⟨univ, B, univ, isOpen_univ, mem_univ _, hBo, hp hpx, isOpen_univ, mem_univ _,
      fun y' hy' _ ↦ hy', fun x' _ hne _ _ hx' ↦ (hne (hx'.trans hpx.symm)).elim⟩
  · refine ⟨{x}ᶜ, univ, univ, isClosed_singleton.isOpen_compl, hpx, isOpen_univ, mem_univ _,
      isOpen_univ, mem_univ _, fun _ _ h ↦ (hpx h).elim, fun x' hx' _ _ _ h ↦ (hx' h).elim⟩

/-- `CantorFiberSpace` is T₁. -/
instance t1Space : T1Space CantorFiberSpace := by
  refine ⟨fun ⟨x, y⟩ ↦ isOpen_compl_iff.mp ?_⟩
  have heq : ({⟨x, y⟩}ᶜ : Set CantorFiberSpace) =
      {p : CantorFiberSpace | p.fst = x → p.snd ∈ ({y}ᶜ : Set (ℕ → Bool))} := by
    ext ⟨x', y'⟩
    simp only [mem_compl_iff, mem_singleton_iff, mem_ofPred_eq, CantorFiberSpace.mk.injEq, not_and]
  rw [heq]
  exact isOpen_slice_imp x isClosed_singleton.isOpen_compl

/-- `CantorFiberSpace` is totally disconnected. -/
instance totallyDisconnectedSpace : TotallyDisconnectedSpace CantorFiberSpace := by
  refine ⟨fun S _ hS p hp q hq ↦ ?_⟩
  have hfst : p.fst = q.fst := by
    have himg : IsPreconnected ((fun r : CantorFiberSpace ↦ r.fst) '' S) :=
      hS.image _ continuous_fst.continuousOn
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) himg
      (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  cases p with | mk xp yp =>
  cases q with | mk xq yq =>
  dsimp only at hfst
  subst hfst
  congr 1
  funext k
  by_contra hne
  let B₁ : Set (ℕ → Bool) := {y | y k = yp k}
  let B₂ : Set (ℕ → Bool) := {y | y k ≠ yp k}
  have hB₁o : IsOpen B₁ :=
    (isOpen_discrete ({yp k} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
  have hB₂o : IsOpen B₂ :=
    (isOpen_discrete ({yp k}ᶜ : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
  let U₁ : Set CantorFiberSpace := {r | r.fst = xp → r.snd ∈ B₁}
  let U₂ : Set CantorFiberSpace := {r | r.fst = xp → r.snd ∈ B₂}
  have hU₁o : IsOpen U₁ := isOpen_slice_imp xp hB₁o
  have hU₂o : IsOpen U₂ := isOpen_slice_imp xp hB₂o
  have hcov : S ⊆ U₁ ∪ U₂ := fun r _ ↦ by
    by_cases h : r.snd k = yp k
    · exact Or.inl fun _ ↦ h
    · exact Or.inr fun _ ↦ h
  obtain ⟨r, hrS, hr₁, hr₂⟩ := hS U₁ U₂ hU₁o hU₂o hcov
    ⟨⟨xp, yp⟩, hp, fun _ ↦ rfl⟩ ⟨⟨xp, yq⟩, hq, fun _ ↦ Ne.symm hne⟩
  have hrfst : r.fst = xp := by
    have himg : IsPreconnected ((fun r : CantorFiberSpace ↦ r.fst) '' S) :=
      hS.image _ continuous_fst.continuousOn
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) himg
      (mem_image_of_mem _ hrS) (mem_image_of_mem _ hp)
  exact hr₂ hrfst (hr₁ hrfst)

/-- Two points on the same vertical slice with equal `cantorToUnit` values cannot be separated by
disjoint open sets in `CantorFiberSpace`. -/
theorem not_disjoint_open_of_height_eq {x y₁ y₂ : ℕ → Bool}
    (h : cantorToUnit y₁ = cantorToUnit y₂) {U₁ U₂ : Set CantorFiberSpace}
    (hU₁o : IsOpen U₁) (hU₂o : IsOpen U₂)
    (h1 : (⟨x, y₁⟩ : CantorFiberSpace) ∈ U₁) (h2 : (⟨x, y₂⟩ : CantorFiberSpace) ∈ U₂) :
    (U₁ ∩ U₂).Nonempty := by
  obtain ⟨A₁, _, J₁, hA₁o, hxA₁, _, _, hJ₁o, hy₁J₁, _, hH₁⟩ := hU₁o ⟨x, y₁⟩ h1
  obtain ⟨A₂, _, J₂, hA₂o, hxA₂, _, _, hJ₂o, hy₂J₂, _, hH₂⟩ := hU₂o ⟨x, y₂⟩ h2
  obtain ⟨x', hx'A, hne⟩ := cantor_exists_ne_of_isOpen (hA₁o.inter hA₂o) ⟨hxA₁, hxA₂⟩
  exact ⟨⟨x', y₁⟩, hH₁ x' hx'A.1 hne y₁ hy₁J₁, hH₂ x' hx'A.2 hne y₁ (h ▸ hy₂J₂)⟩

/-- Every clopen subset of `CantorFiberSpace` is saturated along every vertical slice; in
particular, if it meets slice `x` then it contains `⟨x, cantorTop⟩`. -/
theorem mem_top_of_isClopen {W : Set CantorFiberSpace} (hW : IsClopen W) {x y : ℕ → Bool}
    (hxy : (⟨x, y⟩ : CantorFiberSpace) ∈ W) : (⟨x, cantorTop⟩ : CantorFiberSpace) ∈ W := by
  let ι : (ℕ → Bool) → CantorFiberSpace := fun z ↦ ⟨x, z⟩
  have hι : Continuous ι := continuous_ofProd.comp (continuous_const.prodMk continuous_id)
  let S₁ : Set (ℕ → Bool) := ι ⁻¹' W
  let S₂ : Set (ℕ → Bool) := ι ⁻¹' Wᶜ
  have hS₁c : IsClosed S₁ := hW.isClosed.preimage hι
  have hS₂c : IsClosed S₂ := hW.isOpen.isClosed_compl.preimage hι
  have hK₁c : IsClosed (cantorToUnit '' S₁) :=
    (hS₁c.isCompact.image continuous_cantorToUnit).isClosed
  have hK₂c : IsClosed (cantorToUnit '' S₂) :=
    (hS₂c.isCompact.image continuous_cantorToUnit).isClosed
  have hcov : Icc (0 : ℝ) 1 ⊆ cantorToUnit '' S₁ ∪ cantorToUnit '' S₂ := by
    intro t ht
    obtain ⟨z, rfl⟩ := range_cantorToUnit.symm ▸ ht
    by_cases hz : (⟨x, z⟩ : CantorFiberSpace) ∈ W
    · exact Or.inl ⟨z, hz, rfl⟩
    · exact Or.inr ⟨z, hz, rfl⟩
  have hdisj : Icc (0 : ℝ) 1 ∩ (cantorToUnit '' S₁ ∩ cantorToUnit '' S₂) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro t ⟨_, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩
    obtain ⟨p, hpW, hpWc⟩ := not_disjoint_open_of_height_eq hyeq.symm
      hW.isOpen hW.isClosed.isOpen_compl hy₁ hy₂
    exact hpWc hpW
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_Icc _ _
      hK₁c hK₂c hcov hdisj with hsub1 | hsub2
  · have htop : (1 : ℝ) ∈ cantorToUnit '' S₁ := hsub1 (right_mem_Icc.mpr zero_le_one)
    obtain ⟨z, hz, hzg⟩ := htop
    rw [cantorToUnit_eq_one_iff.mp hzg] at hz
    exact hz
  · exfalso
    have hyIcc : cantorToUnit y ∈ Icc (0 : ℝ) 1 := ⟨cantorToUnit_nonneg y, cantorToUnit_le_one y⟩
    obtain ⟨y₂, hy₂, hyeq⟩ := hsub2 hyIcc
    obtain ⟨p, hpW, hpWc⟩ := not_disjoint_open_of_height_eq hyeq.symm
      hW.isOpen hW.isClosed.isOpen_compl hxy hy₂
    exact hpWc hpW

end CantorFiberSpace

/-! ### 1. `CompactDispersionCantor` (Row 1) -/

/-- Equivalence relation on `CantorFiberSpace` collapsing the height-`1` fibre
`{p | p.snd = cantorTop}` to a single point. -/
def cantorDispersionSetoid : Setoid CantorFiberSpace where
  r p q := p = q ∨ (p.snd = cantorTop ∧ q.snd = cantorTop)
  iseqv :=
    ⟨fun _ ↦ Or.inl rfl,
     fun h ↦ h.elim (fun e ↦ Or.inl e.symm) fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩,
     fun h1 h2 ↦ h1.elim (fun e ↦ e ▸ h2) fun ⟨hp, hq⟩ ↦
       h2.elim (fun e ↦ e ▸ Or.inr ⟨hp, hq⟩) fun ⟨_, hr⟩ ↦ Or.inr ⟨hp, hr⟩⟩

/-- Quotient of `CantorFiberSpace` collapsing the height-`1` fibre to a single apex. -/
abbrev CompactDispersionCantor : Type := Quotient cantorDispersionSetoid

namespace CompactDispersionCantor

/-- The quotient projection from `CantorFiberSpace`. -/
def mk (p : CantorFiberSpace) : CompactDispersionCantor :=
  Quotient.mk cantorDispersionSetoid p

/-- The collapsed apex (height `1`). -/
def apex : CompactDispersionCantor := mk ⟨cantorBot, cantorTop⟩

/-- A point at height `0`. -/
def basePt : CompactDispersionCantor := mk ⟨cantorBot, cantorBot⟩

theorem mk_eq_apex_iff (p : CantorFiberSpace) : mk p = apex ↔ p.snd = cantorTop := by
  change Quotient.mk cantorDispersionSetoid p =
    Quotient.mk cantorDispersionSetoid ⟨cantorBot, cantorTop⟩ ↔ _
  rw [Quotient.eq]
  change (p = ⟨cantorBot, cantorTop⟩ ∨ (p.snd = cantorTop ∧ cantorTop = cantorTop)) ↔
    p.snd = cantorTop
  constructor
  · rintro (rfl | ⟨h, _⟩)
    · rfl
    · exact h
  · intro h
    exact Or.inr ⟨h, rfl⟩

theorem mk_eq_mk_of_ne_top {p q : CantorFiberSpace} (hp : p.snd ≠ cantorTop) :
    mk p = mk q ↔ p = q := by
  change Quotient.mk cantorDispersionSetoid p = Quotient.mk cantorDispersionSetoid q ↔ _
  rw [Quotient.eq]
  change (p = q ∨ (p.snd = cantorTop ∧ q.snd = cantorTop)) ↔ p = q
  exact ⟨fun h ↦ h.elim id fun ⟨h1, _⟩ ↦ (hp h1).elim, Or.inl⟩

theorem continuous_mk : Continuous mk := continuous_quotient_mk'

instance : Nonempty CompactDispersionCantor := ⟨apex⟩

/-- The height map `CompactDispersionCantor → ℝ`, descending from `cantorToUnit p.snd`. -/
def height : CompactDispersionCantor → ℝ :=
  Quotient.lift (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) fun _ _ h ↦
    h.elim (fun e ↦ e ▸ rfl) fun ⟨h1, h2⟩ ↦ by rw [h1, h2]

theorem continuous_height : Continuous height :=
  CantorFiberSpace.continuous_height.quotient_lift _

theorem height_apex : height apex = 1 := cantorToUnit_top

theorem height_basePt : height basePt = 0 := cantorToUnit_bot

instance : Nontrivial CompactDispersionCantor :=
  ⟨⟨basePt, apex, fun h ↦ by
    have := congrArg height h
    rw [height_basePt, height_apex] at this
    norm_num at this⟩⟩

/-- `CompactDispersionCantor` is compact. -/
instance compactSpace : CompactSpace CompactDispersionCantor :=
  Quotient.compactSpace

/-- `CompactDispersionCantor` is T₁. -/
instance t1Space : T1Space CompactDispersionCantor := by
  refine ⟨fun q ↦ ?_⟩
  refine Quotient.inductionOn q fun p ↦ ?_
  rw [isClosed_coinduced]
  by_cases htop : p.snd = cantorTop
  · have hpre : mk ⁻¹' {mk p} = (fun r : CantorFiberSpace ↦ cantorToUnit r.snd) ⁻¹' {1} := by
      ext r
      simp only [mem_preimage, mem_singleton_iff]
      have hpa : mk p = apex := (mk_eq_apex_iff p).mpr htop
      rw [hpa, mk_eq_apex_iff, cantorToUnit_eq_one_iff]
    change IsClosed (mk ⁻¹' {mk p})
    rw [hpre]
    exact isClosed_singleton.preimage CantorFiberSpace.continuous_height
  · have hpre : mk ⁻¹' {mk p} = {p} := by
      ext r
      simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun h ↦ ((mk_eq_mk_of_ne_top htop).mp h.symm).symm, fun h ↦ h ▸ rfl⟩
    change IsClosed (mk ⁻¹' {mk p})
    rw [hpre]
    exact isClosed_singleton

/-- `CompactDispersionCantor` is connected. -/
instance preconnectedSpace : PreconnectedSpace CompactDispersionCantor := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases ha : apex ∈ U
  · right
    have hUc : IsClopen (mk ⁻¹' Uᶜ) := ⟨hU.isOpen.isClosed_compl.preimage continuous_mk,
      hU.isClosed.isOpen_compl.preimage continuous_mk⟩
    have hemp : mk ⁻¹' Uᶜ = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
      have htop : (⟨p.fst, cantorTop⟩ : CantorFiberSpace) ∈ mk ⁻¹' Uᶜ :=
        CantorFiberSpace.mem_top_of_isClopen hUc hp
      have hmk : mk ⟨p.fst, cantorTop⟩ = apex := (mk_eq_apex_iff _).mpr rfl
      exact htop (hmk ▸ ha)
    refine eq_univ_of_forall fun q ↦ Quotient.inductionOn q fun p ↦ ?_
    by_contra hp
    exact (hemp ▸ hp : p ∈ (∅ : Set CantorFiberSpace))
  · left
    have hUm : IsClopen (mk ⁻¹' U) := ⟨hU.isClosed.preimage continuous_mk,
      hU.isOpen.preimage continuous_mk⟩
    have hemp : mk ⁻¹' U = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
      have htop : (⟨p.fst, cantorTop⟩ : CantorFiberSpace) ∈ mk ⁻¹' U :=
        CantorFiberSpace.mem_top_of_isClopen hUm hp
      have hmk : mk ⟨p.fst, cantorTop⟩ = apex := (mk_eq_apex_iff _).mpr rfl
      exact ha (hmk ▸ htop)
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ Quotient.inductionOn q (fun p hp ↦ ?_) hq
    exact (hemp ▸ hp : p ∈ (∅ : Set CantorFiberSpace))

/-- The complement of `apex` in `CompactDispersionCantor` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex :
    IsTotallyDisconnected ({apex}ᶜ : Set CompactDispersionCantor) := by
  intro S hScompl hSc
  let T : Set CantorFiberSpace := mk ⁻¹' S
  have hT_ne_top : ∀ p ∈ T, p.snd ≠ cantorTop := fun p hp htop ↦
    hScompl hp ((mk_eq_apex_iff p).mpr htop)
  have hTc : IsPreconnected T := by
    intro V₁ V₂ hV₁o hV₂o hTcov ⟨p₁, hp₁T, hp₁V₁⟩ ⟨p₂, hp₂T, hp₂V₂⟩
    let nonTop : Set CantorFiberSpace := {p | p.snd ≠ cantorTop}
    have hnonTop_open : IsOpen nonTop := by
      have heq : nonTop = (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
        ext p; simp [nonTop, cantorToUnit_eq_one_iff]
      rw [heq]
      exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
    let U₁ : Set CompactDispersionCantor := mk '' (V₁ ∩ nonTop)
    let U₂ : Set CompactDispersionCantor := mk '' (V₂ ∩ nonTop)
    have hpre_eq : ∀ V : Set CantorFiberSpace, mk ⁻¹' (mk '' (V ∩ nonTop)) = V ∩ nonTop := by
      intro V
      ext p
      constructor
      · rintro ⟨q, ⟨hqV, hqnt⟩, hqp⟩
        have hEq : q = p := (mk_eq_mk_of_ne_top hqnt).mp hqp
        exact hEq ▸ ⟨hqV, hqnt⟩
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    have hU₁o : IsOpen U₁ := by
      change IsOpen (mk ⁻¹' U₁)
      rw [hpre_eq V₁]
      exact hV₁o.inter hnonTop_open
    have hU₂o : IsOpen U₂ := by
      change IsOpen (mk ⁻¹' U₂)
      rw [hpre_eq V₂]
      exact hV₂o.inter hnonTop_open
    have hScov : S ⊆ U₁ ∪ U₂ := fun z hzS ↦ Quotient.inductionOn z (fun p hpS ↦ by
      have hpnt : p ∈ nonTop := hT_ne_top p hpS
      rcases hTcov hpS with h1 | h2
      · exact Or.inl ⟨p, ⟨h1, hpnt⟩, rfl⟩
      · exact Or.inr ⟨p, ⟨h2, hpnt⟩, rfl⟩) hzS
    obtain ⟨z, hzS, hz₁, hz₂⟩ := hSc U₁ U₂ hU₁o hU₂o hScov
      ⟨mk p₁, hp₁T, p₁, ⟨hp₁V₁, hT_ne_top p₁ hp₁T⟩, rfl⟩
      ⟨mk p₂, hp₂T, p₂, ⟨hp₂V₂, hT_ne_top p₂ hp₂T⟩, rfl⟩
    obtain ⟨p, ⟨hpV₁, hpnt⟩, rfl⟩ := hz₁
    have hpV₂ : p ∈ V₂ := by
      obtain ⟨q, ⟨hqV₂, hqnt⟩, hqp⟩ := hz₂
      exact (mk_eq_mk_of_ne_top hqnt).mp hqp ▸ hqV₂
    exact ⟨p, hzS, hpV₁, hpV₂⟩
  have hTsub : T.Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ T (subset_univ _) hTc
  intro z₁ hz₁ z₂ hz₂
  exact Quotient.inductionOn₂ z₁ z₂ (fun p₁ p₂ hp₁ hp₂ ↦ congrArg mk (hTsub hp₁ hp₂)) hz₁ hz₂

/-- `CompactDispersionCantor` has a dispersion point (`apex`). -/
instance hasDispersionPoint : HasDispersionPoint CompactDispersionCantor where
  exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩

/-- `CompactDispersionCantor` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace CompactDispersionCantor := by
  intro h
  have heq : height basePt = height apex :=
    StronglyConnectedSpace.apply_eq_apply ⟨height, continuous_height⟩ basePt apex
  rw [height_basePt, height_apex] at heq
  norm_num at heq

/-- `CompactDispersionCantor` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CompactDispersionCantor := by
  intro hLC
  have : BiconnectedSpace CompactDispersionCantor := inferInstance
  have : PreirreducibleSpace CompactDispersionCantor :=
    preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
  exact not_stronglyConnectedSpace inferInstance

/-- `CompactDispersionCantor` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace CompactDispersionCantor := by
  intro hPC
  have : BiconnectedSpace CompactDispersionCantor := inferInstance
  have hsub : Subsingleton CompactDispersionCantor :=
    BiconnectedSpace.subsingleton_of_t1Space_of_pathPreconnectedSpace
  exact false_of_nontrivial_of_subsingleton CompactDispersionCantor

end CompactDispersionCantor

/-! ### 2. `AttachedCompactDispersionCantor` (Row 2) -/

/-- `CompactDispersionCantor` with an open point attached above its dispersion point `apex`. -/
abbrev AttachedCompactDispersionCantor := PointAttachment CompactDispersionCantor.apex

namespace AttachedCompactDispersionCantor

instance nonempty : Nonempty AttachedCompactDispersionCantor :=
  ⟨PointAttachment.point CompactDispersionCantor.apex⟩

instance nontrivial : Nontrivial AttachedCompactDispersionCantor :=
  ⟨⟨PointAttachment.point CompactDispersionCantor.apex,
    PointAttachment.base CompactDispersionCantor.apex CompactDispersionCantor.apex,
    fun h ↦ by
      have := congrArg (fun z : AttachedCompactDispersionCantor ↦ z.val.2) h
      exact true_ne_false this⟩⟩

/-- `AttachedCompactDispersionCantor` is T₀. -/
theorem t0Space : T0Space AttachedCompactDispersionCantor := inferInstance

/-- `AttachedCompactDispersionCantor` is not T₁. -/
theorem not_t1Space : ¬T1Space AttachedCompactDispersionCantor :=
  PointAttachment.not_t1Space _

/-- `AttachedCompactDispersionCantor` is compact. -/
instance compactSpace : CompactSpace AttachedCompactDispersionCantor := by
  rw [← isCompact_univ_iff]
  have huniv : (univ : Set AttachedCompactDispersionCantor) =
      range (PointAttachment.base CompactDispersionCantor.apex) ∪
        {PointAttachment.point CompactDispersionCantor.apex} := by
    ext z
    simp only [mem_univ, mem_union, mem_range, mem_singleton_iff, true_iff]
    rcases PointAttachment.eq_base_or_point CompactDispersionCantor.apex z with ⟨x, rfl⟩ | rfl
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr rfl
  rw [huniv]
  have hbase_comp : IsCompact (range (PointAttachment.base CompactDispersionCantor.apex)) := by
    rw [← image_univ]
    exact isCompact_univ.image (PointAttachment.continuous_base CompactDispersionCantor.apex)
  exact hbase_comp.union isCompact_singleton

/-- `AttachedCompactDispersionCantor` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedCompactDispersionCantor :=
  PointAttachment.hasDispersionPoint _ CompactDispersionCantor.isTotallyDisconnected_compl_apex

/-- `AttachedCompactDispersionCantor` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace AttachedCompactDispersionCantor := by
  intro _
  exact CompactDispersionCantor.not_stronglyConnectedSpace
    (PointAttachment.stronglyConnectedSpace_base CompactDispersionCantor.apex)

/-- `AttachedCompactDispersionCantor` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace AttachedCompactDispersionCantor := by
  intro _
  exact CompactDispersionCantor.not_pathPreconnectedSpace
    (PointAttachment.pathPreconnectedSpace_base CompactDispersionCantor.apex)

/-- `AttachedCompactDispersionCantor` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AttachedCompactDispersionCantor := by
  intro _
  exact CompactDispersionCantor.not_locallyConnectedSpace
    (PointAttachment.locallyConnectedSpace_base CompactDispersionCantor.apex)

end AttachedCompactDispersionCantor

/-! ### 3. `CompactUltrafilterCantor` (Row 3) -/

/-- `(ℕ ∪ {∞}) ⊔ CantorFiberSpace`, attaching the height-`1` fibre of `CantorFiberSpace` to
`hyperfilter ℕ`, giving a pure-ZFC compact, T₁, biconnected, dispersion-free, non-strongly-connected
space. -/
inductive CompactUltrafilterCantor : Type where
  /-- The compactifying point for the ultrafilter piece `ℕ`. -/
  | infty
  /-- A point of the free-ultrafilter copy of `ℕ`. -/
  | nat (n : ℕ)
  /-- A point of `CantorFiberSpace`. -/
  | pt (p : CantorFiberSpace)

namespace CompactUltrafilterCantor

/-- Topology on `CompactUltrafilterCantor`. -/
instance instTopologicalSpace : TopologicalSpace CompactUltrafilterCantor where
  IsOpen U :=
    ((∃ n : ℕ, nat n ∈ U) → {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
    (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite) ∧
    IsOpen (pt ⁻¹' U) ∧
    (∀ x : ℕ → Bool, pt ⟨x, cantorTop⟩ ∈ U →
      {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ))
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, fun _ ↦ by simp, isOpen_univ, fun _ _ ↦ Filter.univ_mem⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨n, hn⟩ ↦ Filter.inter_mem (h₁.1 ⟨n, hn.1⟩) (h₂.1 ⟨n, hn.2⟩),
      fun hinf ↦ ?_, h₁.2.2.1.inter h₂.2.2.1,
      fun x hx ↦ Filter.inter_mem (h₁.2.2.2 x hx.1) (h₂.2.2.2 x hx.2)⟩
    have hsub : {n : ℕ | nat n ∉ U₁ ∩ U₂} ⊆
        {n : ℕ | nat n ∉ U₁} ∪ {n : ℕ | nat n ∉ U₂} := fun n hn ↦
      or_iff_not_imp_left.mpr fun h1 h2 ↦ hn ⟨not_not.mp h1, h2⟩
    exact ((h₁.2.1 hinf.1).union (h₂.2.1 hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨n, U, hUS, hnU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨n, hnU⟩) fun k hk ↦ ⟨U, hUS, hk⟩,
      fun ⟨U, hUS, hinfU⟩ ↦ ((hS U hUS).2.1 hinfU).subset fun k hk hkU ↦ hk ⟨U, hUS, hkU⟩,
      by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.2.1,
      fun x ⟨U, hUS, hxU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).2.2.2 x hxU) fun k hk ↦ ⟨U, hUS, hk⟩⟩

theorem isOpen_iff {U : Set CompactUltrafilterCantor} :
    IsOpen U ↔
      ((∃ n : ℕ, nat n ∈ U) → {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
      (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite) ∧
      IsOpen (pt ⁻¹' U) ∧
      (∀ x : ℕ → Bool, pt ⟨x, cantorTop⟩ ∈ U →
        {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) :=
  Iff.rfl

instance : Nonempty CompactUltrafilterCantor := ⟨infty⟩

instance : Nontrivial CompactUltrafilterCantor := ⟨⟨infty, nat 0, fun h ↦ by cases h⟩⟩

/-- `pt : CantorFiberSpace → CompactUltrafilterCantor` is continuous. -/
theorem continuous_pt : Continuous pt :=
  continuous_def.mpr fun _ hU ↦ hU.2.2.1

/-- The inclusion of `CompactUltrafilterTopology` into `CompactUltrafilterCantor`. -/
private def ofUltrafilter : CompactUltrafilterTopology → CompactUltrafilterCantor
  | ⟨none⟩ => infty
  | ⟨some n⟩ => nat n

private theorem continuous_ofUltrafilter : Continuous ofUltrafilter := by
  rw [continuous_def]
  intro U hUo
  by_cases hemp : ofUltrafilter ⁻¹' U = ∅
  · exact Or.inl hemp
  · obtain ⟨⟨o⟩, ho⟩ := ne_empty_iff_nonempty.mp hemp
    refine Or.inr ⟨?_, fun hinf ↦ hUo.2.1 hinf⟩
    cases o with
    | none =>
      exact hyperfilter_le_cofinite (mem_cofinite.mpr (hUo.2.1 ho))
    | some n =>
      exact hUo.1 ⟨n, ho⟩

/-- `CompactUltrafilterCantor` is compact. -/
instance compactSpace : CompactSpace CompactUltrafilterCantor := by
  rw [← isCompact_univ_iff]
  have huniv : (univ : Set CompactUltrafilterCantor) = range ofUltrafilter ∪ range pt := by
    ext x
    simp only [mem_univ, mem_union, mem_range, true_iff]
    cases x with
    | infty => exact Or.inl ⟨⟨none⟩, rfl⟩
    | nat n => exact Or.inl ⟨⟨some n⟩, rfl⟩
    | pt p => exact Or.inr ⟨p, rfl⟩
  rw [huniv]
  have h1 : IsCompact (range ofUltrafilter) := by
    rw [← image_univ]
    exact isCompact_univ.image continuous_ofUltrafilter
  have h2 : IsCompact (range pt) := by
    rw [← image_univ]
    exact isCompact_univ.image continuous_pt
  exact h1.union h2

/-- `CompactUltrafilterCantor` is T₁. -/
instance t1Space : T1Space CompactUltrafilterCantor := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    have hnat : {n : ℕ | nat n ∈ ({infty}ᶜ : Set CompactUltrafilterCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hpt : pt ⁻¹' ({infty}ᶜ : Set CompactUltrafilterCantor) = univ := by ext p; simp
    exact ⟨fun _ ↦ hnat, fun h ↦ (h rfl).elim, hpt ▸ isOpen_univ, fun _ _ ↦ hnat⟩
  | nat m =>
    have hcof : ({n : ℕ | nat n ∉ ({nat m}ᶜ : Set CompactUltrafilterCantor)}).Finite := by
      refine (finite_singleton m).subset fun n hn ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, nat.injEq] at hn
      exact hn
    have hmem : {n : ℕ | nat n ∈ ({nat m}ᶜ : Set CompactUltrafilterCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
    have hpt : pt ⁻¹' ({nat m}ᶜ : Set CompactUltrafilterCantor) = univ := by ext p; simp
    exact ⟨fun _ ↦ hmem, fun _ ↦ hcof, hpt ▸ isOpen_univ, fun _ _ ↦ hmem⟩
  | pt p₀ =>
    have hnat : {n : ℕ | nat n ∈ ({pt p₀}ᶜ : Set CompactUltrafilterCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hpt : pt ⁻¹' ({pt p₀}ᶜ : Set CompactUltrafilterCantor) =
        ({p₀}ᶜ : Set CantorFiberSpace) := by
      ext p; simp
    exact ⟨fun _ ↦ hnat, fun _ ↦ by simp, hpt ▸ isClosed_singleton.isOpen_compl, fun _ _ ↦ hnat⟩

/-- The continuous height map `CompactUltrafilterCantor → ℝ`. -/
def height : CompactUltrafilterCantor → ℝ
  | infty => 1
  | nat _ => 1
  | pt p => cantorToUnit p.snd

theorem continuous_height : Continuous height := by
  rw [continuous_def]
  intro G hGo
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨n, hn⟩
    exact Filter.mem_of_superset Filter.univ_mem fun _ _ ↦ hn
  · intro hinf
    exact finite_empty.subset fun _ hn ↦ hn hinf
  · exact hGo.preimage CantorFiberSpace.continuous_height
  · intro x hx
    have h1 : (1 : ℝ) ∈ G := by simpa [height, cantorToUnit_top] using hx
    exact Filter.mem_of_superset Filter.univ_mem fun _ _ ↦ h1

/-- `CompactUltrafilterCantor` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace CompactUltrafilterCantor := by
  intro _
  have heq : height (pt ⟨cantorBot, cantorBot⟩) = height infty :=
    StronglyConnectedSpace.apply_eq_apply ⟨height, continuous_height⟩
      (pt ⟨cantorBot, cantorBot⟩) infty
  simp only [height, cantorToUnit_bot] at heq
  norm_num at heq

/-- `CompactUltrafilterCantor` is connected. -/
instance preconnectedSpace : PreconnectedSpace CompactUltrafilterCantor := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  have helper : ∀ V : Set CompactUltrafilterCantor, IsClopen V →
      {n : ℕ | nat n ∈ V} ∉ (hyperfilter ℕ : Filter ℕ) → V = ∅ := by
    intro V hV hnot
    refine eq_empty_iff_forall_notMem.mpr fun z hzV ↦ ?_
    cases z with
    | infty =>
      exact hnot (hyperfilter_le_cofinite (mem_cofinite.mpr (hV.isOpen.2.1 hzV)))
    | nat n =>
      exact hnot (hV.isOpen.1 ⟨n, hzV⟩)
    | pt p =>
      have hVpt : IsClopen (pt ⁻¹' V) :=
        ⟨hV.isClosed.preimage continuous_pt, hV.isOpen.preimage continuous_pt⟩
      have htop : pt ⟨p.fst, cantorTop⟩ ∈ V :=
        CantorFiberSpace.mem_top_of_isClopen hVpt hzV
      exact hnot (hV.isOpen.2.2.2 p.fst htop)
  rcases (hyperfilter ℕ).mem_or_compl_mem {n : ℕ | nat n ∈ U} with hmem | hcmem
  · right
    have hnot : {n : ℕ | nat n ∈ Uᶜ} ∉ (hyperfilter ℕ : Filter ℕ) := by
      intro hc
      obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hmem hc)
      exact hn2 hn1
    have hce : Uᶜ = ∅ := helper Uᶜ hU.compl hnot
    exact compl_empty_iff.mp hce
  · left
    have hnot : {n : ℕ | nat n ∈ U} ∉ (hyperfilter ℕ : Filter ℕ) := by
      intro h
      obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem h hcmem)
      exact hn2 hn1
    exact helper U hU hnot

/-- Combining an open subset of `CantorFiberSpace` with a hyperfilter subset of `ℕ` yields an open
subset of `CompactUltrafilterCantor`. -/
private theorem isOpen_pt_union_nat {V : Set CantorFiberSpace} (hVo : IsOpen V)
    {A : Set ℕ} (hA : A ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsOpen (pt '' V ∪ nat '' A) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset hA fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
    (fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, h⟩ <;> cases h), ?_,
    fun _ _ ↦ Filter.mem_of_superset hA fun n hn ↦ Or.inr ⟨n, hn, rfl⟩⟩
  have heq : pt ⁻¹' (pt '' V ∪ nat '' A) = V := by
    ext p
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨q, hq, hqp⟩ | ⟨_, _, h⟩)
      · exact pt.inj hqp ▸ hq
      · cases h
    · exact fun hp ↦ Or.inl ⟨p, hp, rfl⟩
  rw [heq]
  exact hVo

/-- Every nondegenerate connected subset of `CompactUltrafilterCantor` meets `ℕ` in a member of
`hyperfilter ℕ`. -/
private theorem nat_trace_mem_hyperfilter {S : Set CompactUltrafilterCantor}
    (hS : IsPreconnected S) (hnt : ¬S.Subsingleton) :
    {n : ℕ | nat n ∈ S} ∈ (hyperfilter ℕ : Filter ℕ) := by
  by_contra hnot
  have hA : {n : ℕ | nat n ∉ S} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hyperfilter ℕ).mem_or_compl_mem {n : ℕ | nat n ∈ S} |>.resolve_left hnot
  have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hno_iso : ∀ x ∈ S, ∀ U : Set CompactUltrafilterCantor,
      IsOpen U → U ∩ S = {x} → False := by
    intro x hxS U hUo hUS
    have hclopen : IsClopen ((Subtype.val : S → CompactUltrafilterCantor) ⁻¹' {x}) := by
      refine ⟨isClosed_singleton.preimage continuous_subtypeVal, ?_⟩
      have heq : (Subtype.val : S → CompactUltrafilterCantor) ⁻¹' {x} =
          (Subtype.val : S → CompactUltrafilterCantor) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun h ↦ h ▸ (hUS ▸ mem_singleton x).1, fun h ↦ mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)⟩
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · have : (⟨x, hxS⟩ : S) ∈ (∅ : Set S) := by rw [← hemp]; rfl
      exact this
    · apply hnt
      intro a ha b hb
      have ha' : a = x := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set CompactUltrafilterCantor) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = x := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set CompactUltrafilterCantor) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  -- Step 1: S ∩ range nat = ∅
  have hno_nat : ∀ k : ℕ, nat k ∉ S := by
    intro k hkS
    let U : Set CompactUltrafilterCantor := nat '' ({n : ℕ | nat n ∉ S} ∪ {k})
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun n hn ↦ ⟨n, Or.inl hn, rfl⟩,
        (fun ⟨_, _, h⟩ ↦ by cases h), by
          have : pt ⁻¹' U = ∅ := by ext p; simp [U]
          rw [this]; exact isOpen_empty,
        (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    refine hno_iso (nat k) hkS U hUo ?_
    ext x
    simp only [U, mem_inter_iff, mem_image, mem_union, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨⟨n, hn | rfl, rfl⟩, hxS⟩
      · exact (hn hxS).elim
      · rfl
    · rintro rfl; exact ⟨⟨k, Or.inr rfl, rfl⟩, hkS⟩
  -- Step 2: infty ∉ S
  have hno_infty : infty ∉ S := by
    intro hinfS
    let U : Set CompactUltrafilterCantor := insert infty (range nat)
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩,
        fun _ ↦ finite_empty.subset fun n hn ↦ (hn (Or.inr ⟨n, rfl⟩)).elim,
        by
          have : pt ⁻¹' U = ∅ := by ext p; simp [U]
          rw [this]; exact isOpen_empty,
        (fun _ h ↦ by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
    refine hno_iso infty hinfS U hUo ?_
    ext x
    simp only [U, mem_inter_iff, mem_insert_iff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨rfl | ⟨n, rfl⟩, hxS⟩
      · rfl
      · exact (hno_nat n hxS).elim
    · rintro rfl; exact ⟨Or.inl rfl, hinfS⟩
  -- Step 3: S ⊆ range pt, so `pt ⁻¹' S` is preconnected in the totally disconnected space
  -- `CantorFiberSpace`, forcing `S` to be a subsingleton.
  have hS_pt : ∀ x ∈ S, ∃ p : CantorFiberSpace, x = pt p := fun x hxS ↦ by
    cases x with
    | infty => exact (hno_infty hxS).elim
    | nat n => exact (hno_nat n hxS).elim
    | pt p => exact ⟨p, rfl⟩
  let S₀ : Set CantorFiberSpace := pt ⁻¹' S
  have hS₀_pc : IsPreconnected S₀ := by
    intro V₁ V₂ hV₁o hV₂o hcov ⟨p₁, hp₁S, hp₁V₁⟩ ⟨p₂, hp₂S, hp₂V₂⟩
    let U₁ : Set CompactUltrafilterCantor := pt '' V₁ ∪ nat '' {n : ℕ | nat n ∉ S}
    let U₂ : Set CompactUltrafilterCantor := pt '' V₂ ∪ nat '' {n : ℕ | nat n ∉ S}
    have hU₁o : IsOpen U₁ := isOpen_pt_union_nat hV₁o hA
    have hU₂o : IsOpen U₂ := isOpen_pt_union_nat hV₂o hA
    have hScov : S ⊆ U₁ ∪ U₂ := fun x hxS ↦ by
      obtain ⟨p, rfl⟩ := hS_pt x hxS
      rcases hcov hxS with h1 | h2
      · exact Or.inl (Or.inl ⟨p, h1, rfl⟩)
      · exact Or.inr (Or.inl ⟨p, h2, rfl⟩)
    obtain ⟨x, hxS, hx₁, hx₂⟩ := hS U₁ U₂ hU₁o hU₂o hScov
      ⟨pt p₁, hp₁S, Or.inl ⟨p₁, hp₁V₁, rfl⟩⟩ ⟨pt p₂, hp₂S, Or.inl ⟨p₂, hp₂V₂, rfl⟩⟩
    obtain ⟨p, rfl⟩ := hS_pt x hxS
    have hp₁ : p ∈ V₁ := by
      rcases hx₁ with ⟨q, hq, hqp⟩ | ⟨_, _, h⟩
      · exact pt.inj hqp ▸ hq
      · cases h
    have hp₂ : p ∈ V₂ := by
      rcases hx₂ with ⟨q, hq, hqp⟩ | ⟨_, _, h⟩
      · exact pt.inj hqp ▸ hq
      · cases h
    exact ⟨p, hxS, hp₁, hp₂⟩
  have hS₀_sub : S₀.Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ S₀ (subset_univ _) hS₀_pc
  apply hnt
  intro x hx y hy
  obtain ⟨p, rfl⟩ := hS_pt x hx
  obtain ⟨q, rfl⟩ := hS_pt y hy
  exact congrArg pt (hS₀_sub hx hy)

/-- `CompactUltrafilterCantor` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CompactUltrafilterCantor := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra h
  push Not at h
  have hSm := nat_trace_mem_hyperfilter hS (not_subsingleton_iff.mpr h.1)
  have hTm := nat_trace_mem_hyperfilter hT (not_subsingleton_iff.mpr h.2)
  obtain ⟨n, hnS, hnT⟩ := Filter.nonempty_of_mem (Filter.inter_mem hSm hTm)
  exact Set.disjoint_left.mp hdisj hnS hnT

/-- `CompactUltrafilterCantor` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint CompactUltrafilterCantor := by
  intro ⟨p, hp⟩
  let A : Set CompactUltrafilterCantor := nat '' {n : ℕ | nat n ≠ p}
  have hAsub : A ⊆ {p}ᶜ := by
    rintro _ ⟨n, hnp, rfl⟩
    exact hnp
  have hne_p : {n : ℕ | nat n ≠ p} ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat m =>
      have hcof : ({n : ℕ | nat n ≠ nat m}ᶜ : Set ℕ).Finite := by
        refine (finite_singleton m).subset fun n hn ↦ ?_
        simp only [mem_compl_iff, mem_ofPred_eq, not_not, nat.injEq] at hn
        exact hn
      exact hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
    | _ =>
      exact Filter.mem_of_superset Filter.univ_mem fun n _ h ↦ by cases h
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, ⟨n₁, _, rfl⟩, hU₁⟩ ⟨_, ⟨n₂, _, rfl⟩, hV₂⟩
    have huU := hUo.1 ⟨n₁, hU₁⟩
    have huV := hVo.1 ⟨n₂, hV₂⟩
    obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
      Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem huU huV) hne_p)
    exact ⟨nat n, ⟨n, hnp, rfl⟩, hnU, hnV⟩
  have hAnt : ¬A.Subsingleton := by
    intro hs
    have hinf : ({n : ℕ | nat n ≠ p}).Infinite := by
      cases p with
      | nat m =>
        have : {n : ℕ | nat n ≠ nat m} = ({m}ᶜ : Set ℕ) := by ext n; simp
        rw [this]
        exact (finite_singleton m).infinite_compl
      | _ =>
        exact infinite_univ.mono fun n _ h ↦ by cases h
    obtain ⟨n₁, hn₁⟩ := hinf.nonempty
    obtain ⟨n₂, hn₂, hne⟩ := (hinf.sdiff (finite_singleton n₁)).nonempty
    exact hne (nat.inj (hs ⟨n₂, hn₂, rfl⟩ ⟨n₁, hn₁, rfl⟩))
  exact hAnt (hp A hAsub hApc)

end CompactUltrafilterCantor

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
section _Consolidated_004

/-!
# The complete Bernstein space over the irregular lattice topology

Applying `CompleteBernsteinSpace` to `IrregularLattice` yields a ZFC example of a functionally
Hausdorff, countably metacompact, connected, locally connected, totally path disconnected space
that is not regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample

/-- The complete Bernstein space over the irregular lattice topology. -/
abbrev IrregularLatticeBernsteinSpace : Type := CompleteBernsteinSpace IrregularLattice

namespace IrregularLatticeBernsteinSpace

private instance nonempty_base : Nonempty IrregularLattice :=
  ⟨IrregularLattice.corner⟩

private instance nontrivial_base : Nontrivial IrregularLattice :=
  ⟨⟨IrregularLattice.corner, IrregularLattice.base 0, fun h ↦ by cases h⟩⟩

private theorem countablyMetacompactSpace_base : CountablyMetacompactSpace IrregularLattice := by
  obtain ⟨f, hf⟩ := exists_surjective_nat IrregularLattice
  refine countablyMetacompactSpace_of_closed_countablyCompact_cover (fun n ↦ {f n})
    (fun _ ↦ isClosed_singleton) (fun _ ↦ isCompact_singleton.isCountablyCompact) ?_
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, rfl⟩ := hf x
  exact mem_iUnion.2 ⟨n, rfl⟩

/-- `IrregularLatticeBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace :
    FunctionallyHausdorffSpace IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is not regular. -/
theorem not_regularSpace : ¬RegularSpace IrregularLatticeBernsteinSpace :=
  CompleteBernsteinSpace.not_regularSpace_of_not fun h ↦
    let _ : RegularSpace IrregularLattice := h
    IrregularLattice.not_semiregularSpace inferInstance

/-- `IrregularLatticeBernsteinSpace` is countably metacompact. -/
theorem countablyMetacompactSpace :
    CountablyMetacompactSpace IrregularLatticeBernsteinSpace := by
  let _ : CountablyMetacompactSpace IrregularLattice := countablyMetacompactSpace_base
  exact inferInstance

/-- `IrregularLatticeBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace IrregularLatticeBernsteinSpace :=
  inferInstance

/-- `IrregularLatticeBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace IrregularLatticeBernsteinSpace := inferInstance

/-- `IrregularLatticeBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace IrregularLatticeBernsteinSpace :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `IrregularLatticeBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace IrregularLatticeBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end IrregularLatticeBernsteinSpace

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KnasterKuratowskiSheets
section _Consolidated_005

/-!
# Rationally tilted sheets of the Knaster–Kuratowski fan

Let `F ⊆ ℝ²` be the Knaster–Kuratowski fan with apex `p`. For each rational `q` let the sheet
`F_q ⊆ ℝ² × ℝ` be the graph over `F` of `z ↦ q · |z - p|`, and let `S` be the union of the sheets.
All sheets are connected and contain `(p, 0)`, so `S` is connected. Off `(p, 0)` the point `(z, h)`
of `S` determines `z` in the punctured fan and the rational slope `h / |z - p|`, continuously;
both sets are totally disconnected, so `(p, 0)` is a dispersion point of `S`, which is therefore
biconnected. Every sheet is closed in `S` and has empty interior, since changing the slope moves
a point by an arbitrarily small amount; hence `S` is a countable union of closed nowhere dense
sets and is not a Baire space. Finally `S` is a second countable metric space, hence Lindelöf
and Tychonoff, hence realcompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.KnasterKuratowskiSheets

open TopologyByExample.KnasterKuratowski

/-- The point of the sheet of slope `q` over a point `z` of the fan. -/
def sheetPt (z : KnasterKuratowskiFan) (q : ℚ) : (ℝ × ℝ) × ℝ :=
  (z.val, (q : ℝ) * dist z.val apex)

/-- The union of the rationally tilted sheets over the fan. -/
def sheets : Set ((ℝ × ℝ) × ℝ) := range fun zq : KnasterKuratowskiFan × ℚ ↦ sheetPt zq.1 zq.2

/-- The space of the sheets. -/
abbrev Sheets : Type := sheets

/-- The common point `(p, 0)` of all sheets. -/
def base : Sheets := ⟨sheetPt apexPt 0, ⟨(apexPt, 0), rfl⟩⟩

/-- Over the apex every sheet passes through `(p, 0)`. -/
theorem sheetPt_apexPt (q : ℚ) : sheetPt apexPt q = base.val := by
  simp [sheetPt, base, apexPt]

/-- The fan without its apex is totally disconnected, as a subset of the plane. -/
theorem isTotallyDisconnected_puncturedFan : IsTotallyDisconnected puncturedFan :=
  totallyDisconnectedSpace_subtype_iff.1 PuncturedKnasterKuratowskiFan.totallyDisconnectedSpace

/-- A preconnected set of reals consisting of rationals has at most one point. -/
theorem subsingleton_of_subset_range_rat {A : Set ℝ} (hA : IsPreconnected A)
    (hQ : A ⊆ range ((↑) : ℚ → ℝ)) : A.Subsingleton := by
  have key : ∀ a ∈ A, ∀ b ∈ A, ¬ a < b := by
    intro a ha b hb hab
    obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hab
    exact hr (hQ (hA.Icc_subset ha hb ⟨har.le, hrb.le⟩))
  intro a ha b hb
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- Every point of the sheets has a slope: it lies over a point `z` of the fan at height
`q · |z - p|` for a rational `q`. -/
theorem exists_eq (x : Sheets) : ∃ (z : KnasterKuratowskiFan) (q : ℚ), x.val = sheetPt z q := by
  obtain ⟨⟨z, q⟩, h⟩ := x.property
  exact ⟨z, q, h.symm⟩

/-- A point of the sheets other than `(p, 0)` lies over the punctured fan. -/
theorem fst_mem_puncturedFan {x : Sheets} (hx : x ≠ base) : x.val.1 ∈ puncturedFan := by
  obtain ⟨z, q, h⟩ := exists_eq x
  rcases z.property with hz | hz
  · refine absurd (Subtype.ext ?_) hx
    rw [h, ← sheetPt_apexPt q]
    exact congrArg (sheetPt · q) (Subtype.ext hz)
  · rw [h]
    exact hz

/-- A point of the sheets other than `(p, 0)` lies at positive distance from the apex. -/
theorem dist_apex_pos {x : Sheets} (hx : x ≠ base) : 0 < dist x.val.1 apex :=
  _root_.dist_pos.2 fun h ↦ apex_not_mem_puncturedFan (h ▸ fst_mem_puncturedFan hx)

/-- The slope of a point of the sheets other than `(p, 0)` is rational. -/
theorem slope_mem_range {x : Sheets} (hx : x ≠ base) :
    x.val.2 / dist x.val.1 apex ∈ range ((↑) : ℚ → ℝ) := by
  obtain ⟨z, q, h⟩ := exists_eq x
  have hd := dist_apex_pos hx
  rw [h] at hd ⊢
  exact ⟨q, by simp only [sheetPt] at hd ⊢; field_simp⟩

/-- The sheets form a connected set. -/
theorem isPreconnected_sheets : IsPreconnected sheets := by
  have hU : sheets = ⋃ q : ℚ, range fun z : KnasterKuratowskiFan ↦ sheetPt z q := by
    ext x
    simp only [sheets, mem_range, mem_iUnion, Prod.exists]
    exact ⟨fun ⟨z, q, h⟩ ↦ ⟨q, z, h⟩, fun ⟨q, z, h⟩ ↦ ⟨z, q, h⟩⟩
  rw [hU]
  refine isPreconnected_iUnion ⟨base.val, mem_iInter.2 fun q ↦ ⟨apexPt, sheetPt_apexPt q⟩⟩
    fun q ↦ ?_
  have := KnasterKuratowskiFan.preconnectedSpace
  exact isPreconnected_range (by unfold sheetPt; fun_prop)

/-- `(p, 0)` is a dispersion point of the sheets. -/
instance hasDispersionPoint : HasDispersionPoint Sheets where
  toPreconnectedSpace := Subtype.preconnectedSpace isPreconnected_sheets
  exists_point := by
    refine ⟨base, fun T hT hTc ↦ ?_⟩
    have hne : ∀ x ∈ T, x ≠ base := fun x hx ↦ hT hx
    have h1 : ((fun x : Sheets ↦ x.val.1) '' T).Subsingleton :=
      isTotallyDisconnected_puncturedFan _
        (fun _ ⟨x, hx, e⟩ ↦ e ▸ fst_mem_puncturedFan (hne x hx))
        (hTc.image _ (by fun_prop : Continuous fun x : Sheets ↦ x.val.1).continuousOn)
    have hcont : ContinuousOn (fun x : Sheets ↦ x.val.2 / dist x.val.1 apex) T :=
      ((by fun_prop : Continuous fun x : Sheets ↦ x.val.2).continuousOn).div
        ((by fun_prop : Continuous fun x : Sheets ↦ dist x.val.1 apex).continuousOn)
        fun x hx ↦ (dist_apex_pos (hne x hx)).ne'
    have h2 := subsingleton_of_subset_range_rat (hTc.image _ hcont)
      (fun _ ⟨x, hx, e⟩ ↦ e ▸ slope_mem_range (hne x hx))
    intro x hx y hy
    have e1 : x.val.1 = y.val.1 := h1 ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    have e2 : x.val.2 / dist x.val.1 apex = y.val.2 / dist y.val.1 apex :=
      h2 ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    rw [e1] at e2
    have hd := (dist_apex_pos (hne y hy)).ne'
    have e3 : x.val.2 = y.val.2 := by
      have := congrArg (· * dist y.val.1 apex) e2
      simpa [div_mul_cancel₀ _ hd] using this
    exact Subtype.ext (Prod.ext e1 e3)

/-- The sheets are biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Sheets := inferInstance

/-- The sheets are realcompact: a second countable metric space is Lindelöf and Tychonoff. -/
theorem realcompactSpace : RealcompactSpace Sheets := realcompactSpace_of_lindelofSpace

/-- The sheet of slope `q`, as a subset of the space. -/
def sheet (q : ℚ) : Set Sheets := {x | x.val.2 = (q : ℝ) * dist x.val.1 apex}

/-- Every sheet is closed. -/
theorem isClosed_sheet (q : ℚ) : IsClosed (sheet q) :=
  isClosed_eq (by fun_prop) (by fun_prop)

/-- The sheets cover the space. -/
theorem iUnion_sheet : ⋃ q, sheet q = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
  obtain ⟨z, q, h⟩ := exists_eq x
  exact ⟨q, by simp only [sheet, mem_ofPred_eq, h, sheetPt]⟩

/-- Every sheet has empty interior. -/
theorem interior_sheet (q : ℚ) : interior (sheet q) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hx)
  have hxq : x.val.2 = (q : ℝ) * dist x.val.1 apex := interior_subset hx
  obtain ⟨z, r, hz⟩ := exists_eq x
  by_cases hb : x = base
  · -- near the apex, use a point of the sheet of slope `q + 1`
    obtain ⟨w, -, hw⟩ := exists_toFan_near_apex baseParam
      (by positivity : (0 : ℝ) < ε / (|(q : ℝ)| + 2))
    have hwne : toFan w ≠ apexPt := fun h ↦ (range_toFan.subset ⟨w, rfl⟩) h
    have hd : 0 < dist (toFan w).val apex :=
      _root_.dist_pos.2 fun h ↦ hwne (Subtype.ext h)
    rw [Subtype.dist_eq] at hw
    let y : Sheets := ⟨sheetPt (toFan w) (q + 1), ⟨(toFan w, q + 1), rfl⟩⟩
    have hy : y ∈ ball x ε := by
      rw [mem_ball, Subtype.dist_eq, hb, Prod.dist_eq]
      simp only [y, base, sheetPt, apexPt, dist_self, mul_zero, Real.dist_eq, sub_zero]
      refine max_lt (lt_of_lt_of_le hw (div_le_self hε.le (by linarith [abs_nonneg (q : ℝ)]))) ?_
      rw [abs_mul, abs_of_pos hd]
      have h1 : |((q + 1 : ℚ) : ℝ)| ≤ |(q : ℝ)| + 1 := by
        push_cast; exact (abs_add_le _ _).trans (by simp)
      calc |((q + 1 : ℚ) : ℝ)| * dist (toFan w).val apex
          ≤ (|(q : ℝ)| + 2) * dist (toFan w).val apex := by gcongr; linarith
        _ < (|(q : ℝ)| + 2) * (ε / (|(q : ℝ)| + 2)) := by gcongr; exact hw
        _ = ε := by field_simp
    have := hball hy
    simp only [sheet, mem_ofPred_eq, y, sheetPt] at this
    push_cast at this
    nlinarith
  · -- elsewhere, change the slope a little
    have hd := dist_apex_pos hb
    obtain ⟨δ, hδ0, hδ⟩ := exists_rat_btwn (by positivity : (0 : ℝ) < ε / (dist x.val.1 apex + 1))
    have hzx : (z : ℝ × ℝ) = x.val.1 := by rw [hz]; rfl
    let y : Sheets := ⟨sheetPt z (q + δ), ⟨(z, q + δ), rfl⟩⟩
    have hy : y ∈ ball x ε := by
      rw [mem_ball, Subtype.dist_eq, Prod.dist_eq]
      simp only [y, sheetPt, hzx, dist_self, Real.dist_eq, hxq]
      refine max_lt hε ?_
      push_cast
      have hδ0' : (0 : ℝ) < δ := by exact_mod_cast hδ0
      rw [show ((q : ℝ) + δ) * dist x.val.1 apex - q * dist x.val.1 apex
          = δ * dist x.val.1 apex by ring, abs_of_pos (by positivity)]
      calc (δ : ℝ) * dist x.val.1 apex < ε / (dist x.val.1 apex + 1) * (dist x.val.1 apex + 1) := by
            gcongr; linarith
        _ = ε := by field_simp
    have := hball hy
    simp only [sheet, mem_ofPred_eq, y, sheetPt, hzx] at this
    push_cast at this
    have hδ0' : (0 : ℝ) < δ := by exact_mod_cast hδ0
    nlinarith

/-- The sheets do not form a Baire space: they are a countable union of closed sets with empty
interior. -/
theorem not_baireSpace : ¬ BaireSpace Sheets := by
  intro h
  have : Nonempty Sheets := ⟨base⟩
  obtain ⟨q, hq⟩ := nonempty_interior_of_iUnion_of_closed isClosed_sheet iUnion_sheet
  rw [interior_sheet] at hq
  exact not_nonempty_empty hq

end TopologyByExample.KnasterKuratowskiSheets

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.KnasterNonUrysohnBouquet
section _Consolidated_006

/-!
# The Knaster–Kuratowski bouquet over the countable non-Urysohn space

Applying `KnasterDowkerBouquet` to the countable Hausdorff non-Urysohn space `NonUrysohn` yields a
ZFC example of a Hausdorff, countably metacompact space with a dispersion point that is neither
Urysohn, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over `NonUrysohn`. -/
abbrev KnasterNonUrysohnBouquet : Type := KnasterDowkerBouquet NonUrysohn

namespace KnasterNonUrysohnBouquet

private theorem nonempty_base : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩

/-- `KnasterNonUrysohnBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterNonUrysohnBouquet := inferInstance

/-- `KnasterNonUrysohnBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterNonUrysohnBouquet :=
  have := nonempty_base
  inferInstance

/-- `KnasterNonUrysohnBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterNonUrysohnBouquet := inferInstance

/-- `KnasterNonUrysohnBouquet` is not Urysohn (`T25Space`). -/
theorem not_t25Space : ¬T25Space KnasterNonUrysohnBouquet :=
  KnasterDowkerBouquet.not_t25Space_of_not NonUrysohn.not_t25Space

/-- `KnasterNonUrysohnBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterNonUrysohnBouquet := by
  have : MetacompactSpace NonUrysohn := metacompactSpace_of_countable_of_t1Space
  exact inferInstance

/-- `KnasterNonUrysohnBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterNonUrysohnBouquet := inferInstance

/-- `KnasterNonUrysohnBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterNonUrysohnBouquet :=
  have := nonempty_base
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterNonUrysohnBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterNonUrysohnBouquet :=
  have := nonempty_base
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterNonUrysohnBouquet

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
section _Consolidated_007

/-!
# The open-natural extension of Bernstein's connected set times the two-point indiscrete space

Applying `OpenNatExtension` to `BernsteinPlane.carrier × WithTopology Bool ⊤` yields a ZFC example
of a non-T₀, completely normal, ultraconnected (hence strongly connected and path connected),
locally connected space that is not arc connected, not locally path connected, not biconnected,
and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of Bernstein's connected set times the two-point indiscrete
space. -/
abbrev OpenNatBernsteinIndiscrete : Type :=
  OpenNatExtension (BernsteinPlane.carrier × WithTopology Bool ⊤)

namespace OpenNatBernsteinIndiscrete

private instance nonempty_bernstein : Nonempty BernsteinPlane.carrier :=
  BernsteinPlane.isConnected_carrier.nonempty.to_subtype

/-- `OpenNatBernsteinIndiscrete` is nonempty. -/
theorem nonempty : Nonempty OpenNatBernsteinIndiscrete := inferInstance

/-- `OpenNatBernsteinIndiscrete` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatBernsteinIndiscrete := inferInstance

/-- `OpenNatBernsteinIndiscrete` is not T₀. -/
theorem not_t0Space : ¬T0Space OpenNatBernsteinIndiscrete :=
  OpenNatExtension.not_t0Space_of_not fun h ↦
    IndiscretePair.not_t0Space (t0Space_prod_iff.1 h).2

/-- `OpenNatBernsteinIndiscrete` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatBernsteinIndiscrete := inferInstance

/-- `OpenNatBernsteinIndiscrete` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace OpenNatBernsteinIndiscrete := by
  have hind : Topology.IsInducing
      (Prod.fst : BernsteinPlane.carrier × WithTopology Bool ⊤ → BernsteinPlane.carrier) := by
    refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      refine ⟨Prod.fst '' U, ?_, ?_⟩
      · rw [isOpen_iff_mem_nhds]
        rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
        obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x y hxy
        exact Filter.mem_of_superset (hu.mem_nhds hxu) fun x' hx' ↦ ⟨(x', y), huv ⟨hx', hyv⟩, rfl⟩
      · ext ⟨x, y⟩
        constructor
        · rintro ⟨⟨x', y'⟩, hmem, hx'⟩
          have hxx' : x' = x := hx'
          subst hxx'
          obtain ⟨u, v, _, hv, hxu, hy'v, huv⟩ := isOpen_prod_iff.1 hU x' y' hmem
          rcases (IndiscretePair.isOpen_iff v).1 hv with rfl | rfl
          · exact False.elim hy'v
          · exact huv ⟨hxu, trivial⟩
        · intro hxy
          exact ⟨(x, y), hxy, rfl⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV.preimage continuous_fst
  let _ : CompletelyNormalSpace (BernsteinPlane.carrier × WithTopology Bool ⊤) :=
    hind.completelyNormalSpace
  exact inferInstance

/-- `OpenNatBernsteinIndiscrete` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace
    OpenNatBernsteinIndiscrete := by
  let _ : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  refine OpenNatExtension.not_injectivelyPathConnectedSpace_of_tpd_map Prod.fst continuous_fst fun x
      ↦ ?_
  have hsub : (Prod.fst ⁻¹' {x} : Set (BernsteinPlane.carrier × WithTopology Bool ⊤)) ⊆
      Set.range (fun b : WithTopology Bool ⊤ ↦ (x, b)) := by
    rintro ⟨a, b⟩ hab
    change a = x at hab
    subst hab
    exact ⟨b, rfl⟩
  exact (Set.countable_range _).mono hsub

/-- `OpenNatBernsteinIndiscrete` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace OpenNatBernsteinIndiscrete := by
  let _ : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  let _ : LocallyConnectedSpace (BernsteinPlane.carrier × WithTopology Bool ⊤) := inferInstance
  exact OpenNatExtension.locallyConnectedSpace_iff.2 inferInstance

/-- `OpenNatBernsteinIndiscrete` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace OpenNatBernsteinIndiscrete := fun h ↦ by
  let _ : LocallyPathConnectedSpace (BernsteinPlane.carrier × WithTopology Bool ⊤) :=
    OpenNatExtension.locallyPathConnectedSpace_iff.1 h
  let _ : LocallyPathConnectedSpace BernsteinPlane.carrier :=
    (locallyPathConnectedSpace_prod_iff (X := BernsteinPlane.carrier)
      (Y := WithTopology Bool ⊤)).1 inferInstance |>.1
  let _ : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  let _ : DiscreteTopology BernsteinPlane.carrier :=
    TotallyPathDisconnectedSpace.discreteTopology
  let _ : PreconnectedSpace BernsteinPlane.carrier :=
    Subtype.preconnectedSpace BernsteinPlane.isPreconnected_carrier
  have hsub : Subsingleton BernsteinPlane.carrier :=
    subsingleton_of_discreteTopology_of_preconnectedSpace
  obtain ⟨x, hx0, hx⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 0)
  obtain ⟨y, hy1, hy⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 1)
  have heq : (⟨x, hx⟩ : BernsteinPlane.carrier) = ⟨y, hy⟩ := hsub.elim _ _
  have hfst : x.1 = y.1 := congrArg (fun p : BernsteinPlane.carrier ↦ p.val.1) heq
  change x.1 = 0 at hx0
  change y.1 = 1 at hy1
  linarith

/-- `OpenNatBernsteinIndiscrete` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatBernsteinIndiscrete :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatBernsteinIndiscrete` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatBernsteinIndiscrete :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatBernsteinIndiscrete

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.OpenNatCantorIndiscrete
section _Consolidated_008

/-!
# The open-natural extension of the Cantor set times the two-point indiscrete space

Applying `OpenNatExtension` to `(ℕ → Bool) × WithTopology Bool ⊤` yields a ZFC example of a
non-T₀, completely normal, ultraconnected (hence strongly connected and path connected) space
that is not arc connected, not locally connected, not biconnected, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Cantor set times the two-point indiscrete space. -/
abbrev OpenNatCantorIndiscrete : Type := OpenNatExtension ((ℕ → Bool) × WithTopology Bool ⊤)

namespace OpenNatCantorIndiscrete

/-- `OpenNatCantorIndiscrete` is nonempty. -/
theorem nonempty : Nonempty OpenNatCantorIndiscrete := inferInstance

/-- `OpenNatCantorIndiscrete` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatCantorIndiscrete := inferInstance

/-- `OpenNatCantorIndiscrete` is not T₀. -/
theorem not_t0Space : ¬T0Space OpenNatCantorIndiscrete :=
  OpenNatExtension.not_t0Space_of_not fun h ↦
    IndiscretePair.not_t0Space (t0Space_prod_iff.1 h).2

/-- `OpenNatCantorIndiscrete` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatCantorIndiscrete := inferInstance

/-- `OpenNatCantorIndiscrete` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace OpenNatCantorIndiscrete := by
  let _ : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable (ℕ → Bool)
  have hind : Topology.IsInducing (Prod.fst : (ℕ → Bool) × WithTopology Bool ⊤ → ℕ → Bool) := by
    refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      refine ⟨Prod.fst '' U, ?_, ?_⟩
      · rw [isOpen_iff_mem_nhds]
        rintro _ ⟨⟨x, y⟩, hxy, rfl⟩
        obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x y hxy
        exact Filter.mem_of_superset (hu.mem_nhds hxu) fun x' hx' ↦ ⟨(x', y), huv ⟨hx', hyv⟩, rfl⟩
      · ext ⟨x, y⟩
        constructor
        · rintro ⟨⟨x', y'⟩, hmem, hx'⟩
          have hxx' : x' = x := hx'
          subst hxx'
          obtain ⟨u, v, _, hv, hxu, hy'v, huv⟩ := isOpen_prod_iff.1 hU x' y' hmem
          rcases (IndiscretePair.isOpen_iff v).1 hv with rfl | rfl
          · exact False.elim hy'v
          · exact huv ⟨hxu, trivial⟩
        · intro hxy
          exact ⟨(x, y), hxy, rfl⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV.preimage continuous_fst
  let _ : CompletelyNormalSpace ((ℕ → Bool) × WithTopology Bool ⊤) := hind.completelyNormalSpace
  exact inferInstance

/-- `OpenNatCantorIndiscrete` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace OpenNatCantorIndiscrete
    := by
  refine OpenNatExtension.not_injectivelyPathConnectedSpace_of_tpd_map Prod.fst continuous_fst fun x
      ↦ ?_
  have hsub : (Prod.fst ⁻¹' {x} : Set ((ℕ → Bool) × WithTopology Bool ⊤)) ⊆
      Set.range (fun b : WithTopology Bool ⊤ ↦ (x, b)) := by
    rintro ⟨a, b⟩ hab
    change a = x at hab
    subst hab
    exact ⟨b, rfl⟩
  exact (Set.countable_range _).mono hsub

/-- `OpenNatCantorIndiscrete` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace OpenNatCantorIndiscrete := fun h ↦ by
  let _ : LocallyConnectedSpace ((ℕ → Bool) × WithTopology Bool ⊤) :=
    OpenNatExtension.locallyConnectedSpace_iff.1 h
  let _ : LocallyConnectedSpace (ℕ → Bool) :=
    (locallyConnectedSpace_prod_iff (X := ℕ → Bool) (Y := WithTopology Bool ⊤)).1 inferInstance
      |>.1
  have hpre : PreconnectedSpace Bool := (locallyConnectedSpace_pi_nat_iff.1 inferInstance).2
  exact not_subsingleton Bool subsingleton_of_discreteTopology_of_preconnectedSpace

/-- `OpenNatCantorIndiscrete` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatCantorIndiscrete :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatCantorIndiscrete` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatCantorIndiscrete :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatCantorIndiscrete

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.ParacompactCantorChains
section _Consolidated_009

/-!
# Paracompact non-compact strongly connected biconnected spaces

This file constructs three ZFC examples of non-compact, paracompact, strongly connected,
biconnected spaces (all non-Hausdorff and non-locally-connected):

1. `TopologyByExample.DispersionCantorChain`: `{apex} ⊔ (ℕ × C)` where `C = ℕ → Bool` is the
   Cantor space. Even layers `2n` are open copies of `C`; neighbourhoods of `apex` omit only
   finitely many points of layer `0`; and neighbourhoods of `(2n + 1, c)` contain an open
   neighbourhood `W` of `c` in layer `2n + 1` together with punctured neighbourhoods `W \ {c}` in
   layers `2n` and `2n + 2`. This space is T₁, not Hausdorff, not compact, paracompact, strongly
   connected, totally path disconnected, not locally connected, and has `apex` as a dispersion
   point.
2. `TopologyByExample.AttachedDispersionCantorChain`: `PointAttachment DispersionCantorChain.apex`,
   attaching an open point specializing to `apex`. This space is T₀, not T₁, not normal, not
   compact, paracompact, strongly connected, not path connected, not locally connected, not totally
   path disconnected, and has `PointAttachment.base apex apex` as a dispersion point.
3. `TopologyByExample.UltrafilterCantorChain`: `(ℕ ∪ {∞}) ⊔ (ℕ × C)` built from `hyperfilter ℕ`
   and an infinite alternating chain of Cantor sets. This space is T₁, not Hausdorff, not compact,
   paracompact, strongly connected, biconnected, dispersion-free, totally path disconnected, and
   not locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Shared helpers for the Cantor space `ℕ → Bool` -/

section CantorHelpers

/-- Every nonempty open subset of `ℕ → Bool` contains a point different from a given point. -/
private theorem cantor_exists_ne_of_isOpen_m009 {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {c : ℕ → Bool} (hcW : c ∈ W) : ∃ c' ∈ W, c' ≠ c := by
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have : N ≤ I.sup id := Finset.le_sup (f := id) h
    omega
  let c' : ℕ → Bool := Function.update c N (!c N)
  refine ⟨c', hsub ?_, fun h ↦ ?_⟩
  · intro i hi
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c', hiN] using (hUo i hi).2
  · have := congrFun h N
    simp [c'] at this

/-- Every nonempty open subset of `ℕ → Bool` is infinite. -/
private theorem cantor_infinite_of_isOpen {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    (hWne : W.Nonempty) : W.Infinite := by
  intro hfin
  obtain ⟨c, hcW⟩ := hWne
  have hopen : IsOpen (W \ (W \ {c})) :=
    hWo.sdiff ((hfin.sdiff).isClosed)
  have hsing : W \ (W \ {c}) = {c} := by
    ext x
    simp only [Set.mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨hxW, h⟩
      by_contra hne
      exact h ⟨hxW, hne⟩
    · rintro rfl
      exact ⟨hcW, fun h ↦ h.2 rfl⟩
  rw [hsing] at hopen
  obtain ⟨c', hc', hne⟩ := cantor_exists_ne_of_isOpen_m009 hopen (mem_singleton c)
  exact hne (mem_singleton_iff.mp hc')

/-- Coordinate slices of `ℕ → Bool` are open. -/
private theorem isOpen_coord_eq (k : ℕ) (b : Bool) : IsOpen {c : ℕ → Bool | c k = b} :=
  (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Complements of coordinate slices of `ℕ → Bool` are open. -/
private theorem isOpen_coord_ne (k : ℕ) (b : Bool) : IsOpen {c : ℕ → Bool | c k ≠ b} :=
  (isOpen_discrete ({b}ᶜ : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Every strongly connected space is preconnected. -/
private theorem preconnectedSpace_of_stronglyConnected {X : Type*} [TopologicalSpace X]
    [StronglyConnectedSpace X] : PreconnectedSpace X := by
  refine preconnectedSpace_iff_clopen.mpr fun U hcl ↦ ?_
  classical
  let f : C(X, ℝ) :=
    ⟨fun x ↦ if x ∈ U then (1 : ℝ) else 0, by
      rw [continuous_def]
      intro V _
      have hEq : (fun x ↦ if x ∈ U then (1 : ℝ) else 0) ⁻¹' V =
          (if (1 : ℝ) ∈ V then U else ∅) ∪ (if (0 : ℝ) ∈ V then Uᶜ else ∅) := by
        ext x
        by_cases hx : x ∈ U <;> simp [hx]
      rw [hEq]
      apply IsOpen.union
      · split_ifs
        · exact hcl.isOpen
        · exact isOpen_empty
      · split_ifs
        · exact hcl.isClosed.isOpen_compl
        · exact isOpen_empty⟩
  rcases U.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact Or.inl rfl
  · right
    refine eq_univ_of_forall fun x ↦ ?_
    have heq := StronglyConnectedSpace.apply_eq_apply f x x₀
    by_contra hx
    simp [f, hx, hx₀] at heq

end CantorHelpers

/-! ### 1. `DispersionCantorChain` -/

/-- `{apex} ⊔ (ℕ × C)` (`C = ℕ → Bool`), giving a ZFC non-compact, paracompact, T₁, non-Hausdorff,
strongly connected, totally path disconnected space with a dispersion point. -/
inductive DispersionCantorChain : Type where
  /-- The global dispersion point. -/
  | apex
  /-- A point of layer `m` indexed by `c : ℕ → Bool`. -/
  | layer (m : ℕ) (c : ℕ → Bool)

namespace DispersionCantorChain

/-- Topology on `DispersionCantorChain`. -/
instance instTopologicalSpace : TopologicalSpace DispersionCantorChain where
  IsOpen U :=
    (∀ m : ℕ, IsOpen {c : ℕ → Bool | layer m c ∈ U}) ∧
    (apex ∈ U → {c : ℕ → Bool | layer 0 c ∉ U}.Finite) ∧
    (∀ n : ℕ, ∀ c : ℕ → Bool, layer (2 * n + 1) c ∈ U →
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
        ∀ c' ∈ W, c' ≠ c → layer (2 * n) c' ∈ U ∧ layer (2 * n + 2) c' ∈ U)
  isOpen_univ :=
    ⟨fun _ ↦ isOpen_univ, fun _ ↦ by simp,
      fun _ _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ ⟨mem_univ _, mem_univ _⟩⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun m ↦ (h₁.1 m).inter (h₂.1 m), fun hap ↦ ?_, fun n c hc ↦ ?_⟩
    · have hsub : {c : ℕ → Bool | layer 0 c ∉ U₁ ∩ U₂} ⊆
          {c : ℕ → Bool | layer 0 c ∉ U₁} ∪ {c : ℕ → Bool | layer 0 c ∉ U₂} := fun c hc ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ hc ⟨not_not.mp h1, h2⟩
      exact ((h₁.2.1 hap.1).union (h₂.2.1 hap.2)).subset hsub
    · obtain ⟨W₁, hW₁o, hcW₁, hW₁⟩ := h₁.2.2 n c hc.1
      obtain ⟨W₂, hW₂o, hcW₂, hW₂⟩ := h₂.2.2 n c hc.2
      exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩, fun c' hc' hne ↦
        ⟨⟨(hW₁ c' hc'.1 hne).1, (hW₂ c' hc'.2 hne).1⟩,
          ⟨(hW₁ c' hc'.1 hne).2, (hW₂ c' hc'.2 hne).2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun m ↦ ?_, fun ⟨U, hUS, hapU⟩ ↦ ?_, fun n c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    · have heq : {c : ℕ → Bool | layer m c ∈ ⋃₀ S} =
          ⋃ U ∈ S, {c : ℕ → Bool | layer m c ∈ U} := by
        ext c; simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 m
    · exact ((hS U hUS).2.1 hapU).subset fun c hc hcU ↦ hc ⟨U, hUS, hcU⟩
    · obtain ⟨W, hWo, hcW, hW⟩ := (hS U hUS).2.2 n c hcU
      exact ⟨W, hWo, hcW, fun c' hc' hne ↦
        ⟨⟨U, hUS, (hW c' hc' hne).1⟩, ⟨U, hUS, (hW c' hc' hne).2⟩⟩⟩

/-- Open sets in `DispersionCantorChain`. -/
theorem isOpen_iff {U : Set DispersionCantorChain} :
    IsOpen U ↔
      (∀ m : ℕ, IsOpen {c : ℕ → Bool | layer m c ∈ U}) ∧
      (apex ∈ U → {c : ℕ → Bool | layer 0 c ∉ U}.Finite) ∧
      (∀ n : ℕ, ∀ c : ℕ → Bool, layer (2 * n + 1) c ∈ U →
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
          ∀ c' ∈ W, c' ≠ c → layer (2 * n) c' ∈ U ∧ layer (2 * n + 2) c' ∈ U) :=
  Iff.rfl

instance : Nonempty DispersionCantorChain := ⟨apex⟩

instance : Nontrivial DispersionCantorChain :=
  ⟨⟨apex, layer 0 (fun _ ↦ false), fun h ↦ by cases h⟩⟩

/-- `DispersionCantorChain` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton DispersionCantorChain :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Each layer map `c ↦ layer m c` is continuous. -/
theorem continuous_layer (m : ℕ) : Continuous (layer m) :=
  continuous_def.mpr fun _ hU ↦ hU.1 m

/-- `DispersionCantorChain` is T₁. -/
instance t1Space : T1Space DispersionCantorChain := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | apex =>
    refine ⟨fun m ↦ by
        have heq : {c : ℕ → Bool | layer m c ∈ ({apex}ᶜ : Set DispersionCantorChain)} = univ := by
          ext c; simp
        rw [heq]; exact isOpen_univ,
      fun h ↦ (h rfl).elim,
      fun n c _ ↦ ⟨univ, isOpen_univ, mem_univ c, fun _ _ _ ↦ ⟨by simp, by simp⟩⟩⟩
  | layer k c₀ =>
    refine ⟨fun m ↦ ?_, fun _ ↦ ?_, fun n c _ ↦ ?_⟩
    · by_cases hmk : m = k
      · subst hmk
        have heq : {c : ℕ → Bool | layer m c ∈ ({layer m c₀}ᶜ : Set DispersionCantorChain)} =
            {c₀}ᶜ := by
          ext c; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have heq : {c : ℕ → Bool | layer m c ∈ ({layer k c₀}ᶜ : Set DispersionCantorChain)} =
            univ := by
          ext c; simp [hmk]
        rw [heq]; exact isOpen_univ
    · refine (finite_singleton c₀).subset fun c hc ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, layer.injEq] at hc
      exact hc.2
    · by_cases hcc : c = c₀
      · subst hcc
        refine ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne ↦ ⟨?_, ?_⟩⟩
        · intro h; exact hne (layer.inj h).2
        · intro h; exact hne (layer.inj h).2
      · refine ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' _ ↦ ⟨?_, ?_⟩⟩
        · intro h; exact hc' (layer.inj h).2
        · intro h; exact hc' (layer.inj h).2

/-- The open star of `apex`: `{apex} ∪ layer 0 '' univ`. -/
def apexStar : Set DispersionCantorChain :=
  {x | x = apex ∨ ∃ c : ℕ → Bool, x = layer 0 c}

/-- `apexStar` is open. -/
theorem isOpen_apexStar : IsOpen apexStar := by
  refine ⟨fun m ↦ ?_, fun _ ↦ ?_, fun n c hc ↦ ?_⟩
  · by_cases hm : m = 0
    · subst hm
      have heq : {c : ℕ → Bool | layer 0 c ∈ apexStar} = univ := by
        ext c; simp [apexStar]
      rw [heq]; exact isOpen_univ
    · have heq : {c : ℕ → Bool | layer m c ∈ apexStar} = ∅ := by
        ext c; simp [apexStar, hm]
      rw [heq]; exact isOpen_empty
  · exact finite_empty.subset fun c hc ↦ (hc (Or.inr ⟨c, rfl⟩)).elim
  · rcases hc with h | ⟨_, h⟩
    · cases h
    · have := (layer.inj h).1; omega

/-- Even layer `2 * n`: `{layer (2 * n) c | c : ℕ → Bool}`. -/
def evenLayer (n : ℕ) : Set DispersionCantorChain :=
  range (layer (2 * n))

/-- `evenLayer n` is open. -/
theorem isOpen_evenLayer (n : ℕ) : IsOpen (evenLayer n) := by
  refine ⟨fun m ↦ ?_, (fun ⟨_, h⟩ ↦ by cases h), fun k c ⟨_, h⟩ ↦ ?_⟩
  · by_cases hm : m = 2 * n
    · subst hm
      have heq : {c : ℕ → Bool | layer (2 * n) c ∈ evenLayer n} = univ := by
        ext c; simp [evenLayer]
      rw [heq]; exact isOpen_univ
    · have heq : {c : ℕ → Bool | layer m c ∈ evenLayer n} = ∅ := by
        ext c
        simp only [evenLayer, mem_ofPred_eq, mem_range, layer.injEq, mem_empty_iff_false,
          iff_false, not_exists]
        intro _ h; exact hm h.1.symm
      rw [heq]; exact isOpen_empty
  · have := (layer.inj h).1; omega

/-- The open star of odd layer `2 * n + 1`: layers `2 * n`, `2 * n + 1`, and `2 * n + 2`. -/
def oddStar (n : ℕ) : Set DispersionCantorChain :=
  {x | ∃ c : ℕ → Bool, x = layer (2 * n) c ∨ x = layer (2 * n + 1) c ∨ x = layer (2 * n + 2) c}

/-- `oddStar n` is open. -/
theorem isOpen_oddStar (n : ℕ) : IsOpen (oddStar n) := by
  refine ⟨fun m ↦ ?_, ?_, fun k c hc ↦ ?_⟩
  · by_cases hm : m = 2 * n ∨ m = 2 * n + 1 ∨ m = 2 * n + 2
    · have heq : {c : ℕ → Bool | layer m c ∈ oddStar n} = univ := by
        ext c
        simp only [oddStar, mem_ofPred_eq, mem_univ, iff_true]
        rcases hm with rfl | rfl | rfl
        · exact ⟨c, Or.inl rfl⟩
        · exact ⟨c, Or.inr (Or.inl rfl)⟩
        · exact ⟨c, Or.inr (Or.inr rfl)⟩
      rw [heq]; exact isOpen_univ
    · have heq : {c : ℕ → Bool | layer m c ∈ oddStar n} = ∅ := by
        ext c
        simp only [oddStar, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
        rintro _ (h | h | h)
        · exact hm (Or.inl (layer.inj h).1)
        · exact hm (Or.inr (Or.inl (layer.inj h).1))
        · exact hm (Or.inr (Or.inr (layer.inj h).1))
      rw [heq]; exact isOpen_empty
  · rintro ⟨_, h | h | h⟩ <;> cases h
  · have hkn : k = n := by
      rcases hc with ⟨_, h | h | h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
    subst hkn
    exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ _ ↦
      ⟨⟨c', Or.inl rfl⟩, ⟨c', Or.inr (Or.inr rfl)⟩⟩⟩

/-- `DispersionCantorChain` is not compact: `{apexStar} ∪ {oddStar n | n : ℕ}` has no finite
subcover. -/
theorem not_compactSpace : ¬CompactSpace DispersionCantorChain := by
  intro hc
  let U : Option ℕ → Set DispersionCantorChain := fun
    | none => apexStar
    | some n => oddStar n
  have hUo : ∀ i, IsOpen (U i) := fun
    | none => isOpen_apexStar
    | some n => isOpen_oddStar n
  have hcov : (univ : Set DispersionCantorChain) ⊆ ⋃ i, U i := fun x _ ↦ by
    cases x with
    | apex => exact mem_iUnion.mpr ⟨none, Or.inl rfl⟩
    | layer m c =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · exact mem_iUnion.mpr ⟨some k, ⟨c, Or.inl (by ring_nf)⟩⟩
      · exact mem_iUnion.mpr ⟨some k, ⟨c, Or.inr (Or.inl rfl)⟩⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let M : ℕ := s.sup (fun i ↦ i.getD 0) + 1
  obtain ⟨i, his, hiM⟩ := mem_iUnion₂.mp (hs (mem_univ (layer (2 * M + 1) (fun _ ↦ false))))
  cases i with
  | none =>
    rcases hiM with h | ⟨_, h⟩
    · cases h
    · have := (layer.inj h).1; omega
  | some n =>
    have hle : n ≤ s.sup (fun j ↦ j.getD 0) :=
      Finset.le_sup (f := fun j : Option ℕ ↦ j.getD 0) his
    rcases hiM with ⟨_, h | h | h⟩
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega

/-- `DispersionCantorChain` is paracompact. -/
instance paracompactSpace : ParacompactSpace DispersionCantorChain := by
  classical
  refine paracompactSpace_iff_sets.mpr fun 𝒰 h𝒰o h𝒰cov ↦ ?_
  have hpick : ∀ x : DispersionCantorChain, ∃ U ∈ 𝒰, x ∈ U :=
    fun x ↦ mem_sUnion.mp (h𝒰cov ▸ mem_univ x)
  choose U_of hU_mem hU_in using hpick
  let W_apex : Set DispersionCantorChain := U_of apex ∩ apexStar
  have hW_apex_o : IsOpen W_apex := (h𝒰o _ (hU_mem apex)).inter isOpen_apexStar
  let F₀ : Set (ℕ → Bool) := {c | layer 0 c ∉ W_apex}
  have hF₀_fin : F₀.Finite := by
    refine ((h𝒰o _ (hU_mem apex)).2.1 (hU_in apex)).subset fun c hc hcU ↦ ?_
    exact hc ⟨hcU, Or.inr ⟨c, rfl⟩⟩
  let W₀ : (ℕ → Bool) → Set DispersionCantorChain := fun c ↦ U_of (layer 0 c) ∩ evenLayer 0
  have hW₀_o (c : ℕ → Bool) : IsOpen (W₀ c) :=
    (h𝒰o _ (hU_mem (layer 0 c))).inter (isOpen_evenLayer 0)
  have hodd_cov : ∀ n : ℕ, ∃ t : Set (Set DispersionCantorChain),
      t ⊆ 𝒰 ∧ t.Finite ∧ range (layer (2 * n + 1)) ⊆ ⋃₀ t := by
    intro n
    have hcomp : IsCompact (range (layer (2 * n + 1))) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_layer (2 * n + 1))
    obtain ⟨t, ht𝒰, htfin, htcov⟩ := hcomp.elim_finite_subcover_image (c := id)
      (fun u hu ↦ h𝒰o u hu) (by simp only [id, ← sUnion_eq_biUnion, h𝒰cov, subset_univ])
    exact ⟨t, ht𝒰, htfin, by simpa only [sUnion_eq_biUnion, id] using htcov⟩
  choose t_odd ht_odd_sub ht_odd_fin ht_odd_cov using hodd_cov
  have heven_cov : ∀ n : ℕ, ∃ t : Set (Set DispersionCantorChain),
      t ⊆ 𝒰 ∧ t.Finite ∧ range (layer (2 * (n + 1))) ⊆ ⋃₀ t := by
    intro n
    have hcomp : IsCompact (range (layer (2 * (n + 1)))) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_layer (2 * (n + 1)))
    obtain ⟨t, ht𝒰, htfin, htcov⟩ := hcomp.elim_finite_subcover_image (c := id)
      (fun u hu ↦ h𝒰o u hu) (by simp only [id, ← sUnion_eq_biUnion, h𝒰cov, subset_univ])
    exact ⟨t, ht𝒰, htfin, by simpa only [sUnion_eq_biUnion, id] using htcov⟩
  choose t_even ht_even_sub ht_even_fin ht_even_cov using heven_cov
  let 𝒱_top : Set (Set DispersionCantorChain) := insert W_apex (W₀ '' F₀)
  let 𝒱_odd (n : ℕ) : Set (Set DispersionCantorChain) := (fun U ↦ U ∩ oddStar n) '' t_odd n
  let 𝒱_even (n : ℕ) : Set (Set DispersionCantorChain) :=
    (fun U ↦ U ∩ evenLayer (n + 1)) '' t_even n
  let 𝒱 : Set (Set DispersionCantorChain) :=
    𝒱_top ∪ (⋃ n : ℕ, 𝒱_odd n) ∪ (⋃ n : ℕ, 𝒱_even n)
  have h𝒱_top_fin : 𝒱_top.Finite := (hF₀_fin.image W₀).insert W_apex
  have h𝒱_odd_fin (n : ℕ) : (𝒱_odd n).Finite := (ht_odd_fin n).image _
  have h𝒱_even_fin (n : ℕ) : (𝒱_even n).Finite := (ht_even_fin n).image _
  refine ⟨𝒱, ?_, ?_, locallyFinite_subtype_iff.mpr ?_, ?_⟩
  · rintro V (((rfl | ⟨c, -, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩)
    · exact hW_apex_o
    · exact hW₀_o c
    · exact (h𝒰o U (ht_odd_sub n hU)).inter (isOpen_oddStar n)
    · exact (h𝒰o U (ht_even_sub n hU)).inter (isOpen_evenLayer (n + 1))
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | apex =>
      exact mem_sUnion.mpr ⟨W_apex, Or.inl (Or.inl (mem_insert _ _)), hU_in apex, Or.inl rfl⟩
    | layer m c =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · rcases k with _ | k
        · by_cases h0 : layer 0 c ∈ W_apex
          · exact mem_sUnion.mpr ⟨W_apex, Or.inl (Or.inl (mem_insert _ _)), h0⟩
          · exact mem_sUnion.mpr ⟨W₀ c, Or.inl (Or.inl (mem_insert_of_mem _ ⟨c, h0, rfl⟩)),
              hU_in (layer 0 c), c, rfl⟩
        · have heq : k + 1 + (k + 1) = 2 * (k + 1) := by ring
          rw [heq]
          obtain ⟨U, hUt, hcU⟩ := mem_sUnion.mp (ht_even_cov k ⟨c, rfl⟩)
          exact mem_sUnion.mpr ⟨U ∩ evenLayer (k + 1),
            Or.inr (mem_iUnion.mpr ⟨k, U, hUt, rfl⟩), hcU, c, rfl⟩
      · obtain ⟨U, hUt, hcU⟩ := mem_sUnion.mp (ht_odd_cov k ⟨c, rfl⟩)
        exact mem_sUnion.mpr ⟨U ∩ oddStar k,
          Or.inl (Or.inr (mem_iUnion.mpr ⟨k, U, hUt, rfl⟩)), hcU, c, Or.inr (Or.inl rfl)⟩
  · have hbound : ∀ (N : Set DispersionCantorChain) (B : ℕ),
        (∀ y ∈ N, y = apex ∨ ∃ m ≤ B, ∃ c, y = layer m c) →
        {V ∈ 𝒱 | (V ∩ N).Nonempty}.Finite := by
      intro N B hB
      have hsub : {V ∈ 𝒱 | (V ∩ N).Nonempty} ⊆
          𝒱_top ∪ (⋃ n ∈ Iic B, 𝒱_odd n) ∪ (⋃ n ∈ Iic B, 𝒱_even n) := by
        rintro V ⟨(hVtop | hVodd) | hVeven, y, hyV, hyN⟩
        · exact Or.inl (Or.inl hVtop)
        · obtain ⟨_, ⟨n, rfl⟩, U, hUt, rfl⟩ := hVodd
          have hnB : n ≤ B := by
            rcases hB y hyN with rfl | ⟨m, hmB, c, rfl⟩
            · rcases hyV.2 with ⟨_, h | h | h⟩ <;> cases h
            · rcases hyV.2 with ⟨_, h | h | h⟩
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
          exact Or.inl (Or.inr (mem_biUnion (mem_Iic.mpr hnB) ⟨U, hUt, rfl⟩))
        · obtain ⟨_, ⟨n, rfl⟩, U, hUt, rfl⟩ := hVeven
          have hnB : n ≤ B := by
            rcases hB y hyN with rfl | ⟨m, hmB, c, rfl⟩
            · obtain ⟨_, h⟩ := hyV.2; cases h
            · obtain ⟨_, h⟩ := hyV.2
              have := (layer.inj h).1; omega
          exact Or.inr (mem_biUnion (mem_Iic.mpr hnB) ⟨U, hUt, rfl⟩)
      exact ((h𝒱_top_fin.union ((finite_Iic B).biUnion fun n _ ↦ h𝒱_odd_fin n)).union
        ((finite_Iic B).biUnion fun n _ ↦ h𝒱_even_fin n)).subset hsub
    intro x
    cases x with
    | apex =>
      refine ⟨apexStar, isOpen_apexStar.mem_nhds (Or.inl rfl), hbound apexStar 0 ?_⟩
      rintro y (rfl | ⟨c, rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr ⟨0, le_rfl, c, rfl⟩
    | layer m c =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k = 2 * k := by ring
        rw [heq]
        refine ⟨evenLayer k, (isOpen_evenLayer k).mem_nhds ⟨c, rfl⟩,
          hbound (evenLayer k) (2 * k) ?_⟩
        rintro _ ⟨c', rfl⟩
        exact Or.inr ⟨2 * k, le_rfl, c', rfl⟩
      · refine ⟨oddStar k, (isOpen_oddStar k).mem_nhds ⟨c, Or.inr (Or.inl rfl)⟩,
          hbound (oddStar k) (2 * k + 2) ?_⟩
        rintro _ ⟨c', rfl | rfl | rfl⟩
        · exact Or.inr ⟨2 * k, by omega, c', rfl⟩
        · exact Or.inr ⟨2 * k + 1, by omega, c', rfl⟩
        · exact Or.inr ⟨2 * k + 2, le_rfl, c', rfl⟩
  · rintro V (((rfl | ⟨c, -, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩)
    · exact ⟨U_of apex, hU_mem apex, inter_subset_left⟩
    · exact ⟨U_of (layer 0 c), hU_mem (layer 0 c), inter_subset_left⟩
    · exact ⟨U, ht_odd_sub n hU, inter_subset_left⟩
    · exact ⟨U, ht_even_sub n hU, inter_subset_left⟩

/-- `DispersionCantorChain` is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace DispersionCantorChain := by
  refine ⟨fun f x y ↦ ?_⟩
  have h0 : ∀ c : ℕ → Bool, f (layer 0 c) = f apex := by
    intro c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfc, hfa, hdisj⟩ := t2_separation hne
    have hinf : ({c' : ℕ → Bool | f (layer 0 c') ∈ U}).Infinite :=
      cantor_infinite_of_isOpen ((hUo.preimage f.continuous).1 0) ⟨c, hfc⟩
    have hfin : ({c' : ℕ → Bool | f (layer 0 c') ∉ V}).Finite :=
      (hVo.preimage f.continuous).2.1 hfa
    obtain ⟨c', hc'U, hc'V⟩ := (hinf.sdiff hfin).nonempty
    exact Set.disjoint_left.mp hdisj hc'U (not_not.mp hc'V)
  have hstep_left : ∀ n : ℕ, ∀ c : ℕ → Bool, f (layer (2 * n + 1) c) = f (layer (2 * n) c) := by
    intro n c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hne
    obtain ⟨W, hWo, hcW, hW⟩ := (hUo.preimage f.continuous).2.2 n c h1
    have hV0 : IsOpen {c' : ℕ → Bool | f (layer (2 * n) c') ∈ V} :=
      (hVo.preimage f.continuous).1 (2 * n)
    obtain ⟨c', ⟨hc'W, hc'V⟩, hne'⟩ := cantor_exists_ne_of_isOpen_m009 (hWo.inter hV0) ⟨hcW, h2⟩
    exact Set.disjoint_left.mp hdisj (hW c' hc'W hne').1 hc'V
  have hstep_right : ∀ n : ℕ, ∀ c : ℕ → Bool,
      f (layer (2 * n + 2) c) = f (layer (2 * n + 1) c) := by
    intro n c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hne
    have hU2 : IsOpen {c' : ℕ → Bool | f (layer (2 * n + 2) c') ∈ U} :=
      (hUo.preimage f.continuous).1 (2 * n + 2)
    obtain ⟨W, hWo, hcW, hW⟩ := (hVo.preimage f.continuous).2.2 n c h2
    obtain ⟨c', ⟨hc'U, hc'W⟩, hne'⟩ := cantor_exists_ne_of_isOpen_m009 (hU2.inter hWo) ⟨h1, hcW⟩
    exact Set.disjoint_left.mp hdisj hc'U (hW c' hc'W hne').2
  have hlayer : ∀ m : ℕ, ∀ c : ℕ → Bool, f (layer m c) = f apex := by
    intro m
    induction m with
    | zero => exact h0
    | succ m ih =>
      intro c
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k + 1 = 2 * k + 1 := by ring
        rw [heq, hstep_left k c]
        simpa [show k + k = 2 * k by ring] using ih c
      · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
        rw [heq, hstep_right k c]
        exact ih c
  have hall : ∀ z : DispersionCantorChain, f z = f apex := fun z ↦ by
    cases z with
    | apex => rfl
    | layer m c => exact hlayer m c
  exact (hall x).trans (hall y).symm

/-- `DispersionCantorChain` is connected. -/
instance connectedSpace : ConnectedSpace DispersionCantorChain :=
  have : PreconnectedSpace DispersionCantorChain :=
    preconnectedSpace_of_stronglyConnected
  ⟨inferInstance⟩

/-- `DispersionCantorChain` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space DispersionCantorChain := by
  intro _
  let c₀ : ℕ → Bool := fun _ ↦ false
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ :=
    t2_separation (show layer 0 c₀ ≠ apex from fun h ↦ by cases h)
  have hinf : ({c : ℕ → Bool | layer 0 c ∈ U}).Infinite :=
    cantor_infinite_of_isOpen (hUo.1 0) ⟨c₀, h1⟩
  have hfin : ({c : ℕ → Bool | layer 0 c ∉ V}).Finite := hVo.2.1 h2
  obtain ⟨c', hc'U, hc'V⟩ := (hinf.sdiff hfin).nonempty
  exact Set.disjoint_left.mp hdisj hc'U (not_not.mp hc'V)

/-- `DispersionCantorChain` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionCantorChain := by
  intro _
  let c₀ : ℕ → Bool := fun _ ↦ false
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := normal_separation
    (isClosed_singleton (x := layer 0 c₀)) (isClosed_singleton (x := apex))
    (disjoint_singleton.mpr (fun h ↦ by cases h))
  have hinf : ({c : ℕ → Bool | layer 0 c ∈ U}).Infinite :=
    cantor_infinite_of_isOpen (hUo.1 0) ⟨c₀, h1 rfl⟩
  have hfin : ({c : ℕ → Bool | layer 0 c ∉ V}).Finite := hVo.2.1 (h2 rfl)
  obtain ⟨c', hc'U, hc'V⟩ := (hinf.sdiff hfin).nonempty
  exact Set.disjoint_left.mp hdisj hc'U (not_not.mp hc'V)

/-- Removing `apex` from `DispersionCantorChain` leaves a totally disconnected subspace. -/
theorem isTotallyDisconnected_compl_apex :
    IsTotallyDisconnected ({apex}ᶜ : Set DispersionCantorChain) := by
  intro S hSsub hSpc
  have hno_iso : ∀ x ∈ S, ∀ U : Set DispersionCantorChain,
      IsOpen U → U ∩ S = {x} → S.Subsingleton := by
    intro x hxS U hUo hUS
    have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hSpc
    have hclopen : IsClopen ((Subtype.val : S → DispersionCantorChain) ⁻¹' {x}) := by
      refine ⟨isClosed_singleton.preimage continuous_subtypeVal, ?_⟩
      have heq : (Subtype.val : S → DispersionCantorChain) ⁻¹' {x} =
          (Subtype.val : S → DispersionCantorChain) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun h ↦ h ▸ (hUS ▸ mem_singleton x).1, fun h ↦ mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)⟩
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · exfalso
      have : (⟨x, hxS⟩ : S) ∈ (∅ : Set S) := hemp ▸ rfl
      exact this
    · intro a ha b hb
      have ha' : a = x := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set DispersionCantorChain) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = x := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set DispersionCantorChain) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  have hopen_cyl : ∀ W : Set (ℕ → Bool), IsOpen W →
      IsOpen ({x : DispersionCantorChain | ∃ m c, c ∈ W ∧ x = layer m c}) := by
    intro W hWo
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, _, h⟩ ↦ by cases h), fun n c ⟨m, c', hc'W, h⟩ ↦ ?_⟩
    · have heq : {c : ℕ → Bool | layer m c ∈
          {x : DispersionCantorChain | ∃ m' c', c' ∈ W ∧ x = layer m' c'} } = W := by
        ext c
        simp only [mem_ofPred_eq]
        constructor
        · rintro ⟨_, c', hc', h⟩; exact (layer.inj h).2 ▸ hc'
        · intro hc; exact ⟨m, c, hc, rfl⟩
      rw [heq]; exact hWo
    · have hcW : c ∈ W := (layer.inj h).2 ▸ hc'W
      exact ⟨W, hWo, hcW, fun c'' hc'' _ ↦ ⟨⟨2 * n, c'', hc'', rfl⟩, ⟨2 * n + 2, c'', hc'', rfl⟩⟩⟩
  let coord : DispersionCantorChain → (ℕ → Bool) := fun
    | .layer _ c => c
    | .apex => fun _ ↦ false
  have hcoord : ∀ x ∈ S, ∀ y ∈ S, coord x = coord y := by
    intro x hxS y hyS
    funext k
    by_contra hne
    let U₁ : Set DispersionCantorChain :=
      {z | ∃ m c, c k = coord x k ∧ z = layer m c}
    let U₂ : Set DispersionCantorChain :=
      {z | ∃ m c, c k ≠ coord x k ∧ z = layer m c}
    have hU₁o : IsOpen U₁ := hopen_cyl _ (isOpen_coord_eq k (coord x k))
    have hU₂o : IsOpen U₂ := hopen_cyl _ (isOpen_coord_ne k (coord x k))
    have hcov : S ⊆ U₁ ∪ U₂ := fun z hzS ↦ by
      cases z with
      | apex => exact (hSsub hzS rfl).elim
      | layer m c =>
        by_cases h : c k = coord x k
        · exact Or.inl ⟨m, c, h, rfl⟩
        · exact Or.inr ⟨m, c, h, rfl⟩
    have hxU₁ : x ∈ U₁ := by
      cases x with
      | apex => exact (hSsub hxS rfl).elim
      | layer m c => exact ⟨m, c, rfl, rfl⟩
    have hyU₂ : y ∈ U₂ := by
      cases y with
      | apex => exact (hSsub hyS rfl).elim
      | layer m c => exact ⟨m, c, Ne.symm hne, rfl⟩
    obtain ⟨z, -, ⟨_, c₁, h1, hz1⟩, ⟨_, c₂, h2, hz2⟩⟩ :=
      hSpc U₁ U₂ hU₁o hU₂o hcov ⟨x, hxS, hxU₁⟩ ⟨y, hyS, hyU₂⟩
    have hc : c₁ = c₂ := (layer.inj (hz1.symm.trans hz2)).2
    exact h2 (hc ▸ h1)
  rcases S.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀S⟩
  · exact subsingleton_empty
  cases x₀ with
  | apex => exact (hSsub hx₀S rfl).elim
  | layer m₀ c₀ =>
    have hS_fibre : ∀ z ∈ S, ∃ m : ℕ, z = layer m c₀ := by
      intro z hzS
      cases z with
      | apex => exact (hSsub hzS rfl).elim
      | layer m c =>
        have hcc : c = c₀ := hcoord (layer m c) hzS (layer m₀ c₀) hx₀S
        exact ⟨m, hcc ▸ rfl⟩
    rcases Nat.even_or_odd m₀ with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have heq : k + k = 2 * k := by ring
      rw [heq] at hx₀S
      refine hno_iso (layer (2 * k) c₀) hx₀S (evenLayer k) (isOpen_evenLayer k) ?_
      ext z
      simp only [evenLayer, mem_inter_iff, mem_range, mem_singleton_iff]
      constructor
      · rintro ⟨⟨c, rfl⟩, hzS⟩
        obtain ⟨m, hm⟩ := hS_fibre _ hzS
        have hc : c = c₀ := (layer.inj hm).2
        rw [hc]
      · rintro rfl; exact ⟨⟨c₀, rfl⟩, hx₀S⟩
    · let U : Set DispersionCantorChain :=
        {z | (∃ c, z = layer (2 * k + 1) c) ∨
          (∃ c ≠ c₀, z = layer (2 * k) c ∨ z = layer (2 * k + 2) c)}
      have hUo : IsOpen U := by
        refine ⟨fun m ↦ ?_, ?_, fun n c hc ↦ ?_⟩
        · by_cases h1 : m = 2 * k + 1
          · subst h1
            have heq : {c : ℕ → Bool | layer (2 * k + 1) c ∈ U} = univ := by
              ext c; simp [U]
            rw [heq]; exact isOpen_univ
          · by_cases h2 : m = 2 * k ∨ m = 2 * k + 2
            · have heq : {c : ℕ → Bool | layer m c ∈ U} = {c₀}ᶜ := by
                ext c
                simp only [U, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
                constructor
                · rintro (⟨_, h⟩ | ⟨c', hc', h | h⟩)
                  · exact (h1 (layer.inj h).1).elim
                  · exact (layer.inj h).2 ▸ hc'
                  · exact (layer.inj h).2 ▸ hc'
                · intro hc
                  rcases h2 with rfl | rfl
                  · exact Or.inr ⟨c, hc, Or.inl rfl⟩
                  · exact Or.inr ⟨c, hc, Or.inr rfl⟩
              rw [heq]; exact isClosed_singleton.isOpen_compl
            · have heq : {c : ℕ → Bool | layer m c ∈ U} = ∅ := by
                ext c
                simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                rintro (⟨_, h⟩ | ⟨_, _, h | h⟩)
                · exact h1 (layer.inj h).1
                · exact h2 (Or.inl (layer.inj h).1)
                · exact h2 (Or.inr (layer.inj h).1)
              rw [heq]; exact isOpen_empty
        · rintro (⟨_, h⟩ | ⟨_, _, h | h⟩) <;> cases h
        · have hnk : n = k := by
            rcases hc with ⟨_, h⟩ | ⟨_, _, h | h⟩
            · have := (layer.inj h).1; omega
            · have := (layer.inj h).1; omega
            · have := (layer.inj h).1; omega
          subst hnk
          by_cases hcc : c = c₀
          · subst hcc
            exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne ↦
              ⟨Or.inr ⟨c', hne, Or.inl rfl⟩, Or.inr ⟨c', hne, Or.inr rfl⟩⟩⟩
          · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' _ ↦
              ⟨Or.inr ⟨c', hc', Or.inl rfl⟩, Or.inr ⟨c', hc', Or.inr rfl⟩⟩⟩
      refine hno_iso (layer (2 * k + 1) c₀) hx₀S U hUo ?_
      ext z
      simp only [U, mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨⟨c, rfl⟩ | ⟨c, hcne, rfl | rfl⟩, hzS⟩
        · obtain ⟨m, hm⟩ := hS_fibre _ hzS
          rw [(layer.inj hm).2]
        · obtain ⟨m, hm⟩ := hS_fibre _ hzS
          exact (hcne (layer.inj hm).2).elim
        · obtain ⟨m, hm⟩ := hS_fibre _ hzS
          exact (hcne (layer.inj hm).2).elim
      · rintro rfl; exact ⟨Or.inl ⟨c₀, rfl⟩, hx₀S⟩

/-- `DispersionCantorChain` has `apex` as a dispersion point. -/
instance hasDispersionPoint : HasDispersionPoint DispersionCantorChain where
  exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩

/-- `DispersionCantorChain` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace DispersionCantorChain := inferInstance

/-- `DispersionCantorChain` is totally path disconnected, being T₁ and biconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace DispersionCantorChain :=
  totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace

/-- `DispersionCantorChain` is not locally connected: `evenLayer 0` is an open Cantor subspace. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionCantorChain := by
  intro hLC
  let c₀ : ℕ → Bool := fun _ ↦ false
  obtain ⟨V, ⟨hVo, hc₀V, hVconn⟩, hVsub⟩ :=
    (hLC.open_connected_basis (layer 0 c₀)).mem_iff.mp
      ((isOpen_evenLayer 0).mem_nhds ⟨c₀, rfl⟩)
  obtain ⟨c₁, hc₁V, hc₁ne⟩ := cantor_exists_ne_of_isOpen_m009 (hVo.1 0) hc₀V
  obtain ⟨k, hk⟩ : ∃ k : ℕ, c₁ k ≠ c₀ k := by
    by_contra h; push Not at h; exact hc₁ne (funext h)
  let G : Set DispersionCantorChain := layer 0 '' {c : ℕ → Bool | c k = c₀ k}
  let H : Set DispersionCantorChain := layer 0 '' {c : ℕ → Bool | c k ≠ c₀ k}
  have hopen_sub : ∀ W : Set (ℕ → Bool), IsOpen W → IsOpen (layer 0 '' W) := by
    intro W hWo
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun n c ⟨_, _, h⟩ ↦ ?_⟩
    · by_cases hm : m = 0
      · subst hm
        have heq : {c : ℕ → Bool | layer 0 c ∈ layer 0 '' W} = W := by
          ext c; simp
        rw [heq]; exact hWo
      · have heq : {c : ℕ → Bool | layer m c ∈ layer 0 '' W} = ∅ := by
          ext c
          simp only [mem_ofPred_eq, mem_image, layer.injEq, mem_empty_iff_false, iff_false,
            not_exists]
          intro _ h; exact hm h.2.1.symm
        rw [heq]; exact isOpen_empty
    · have := (layer.inj h).1; omega
  have hGo : IsOpen G := hopen_sub _ (isOpen_coord_eq k (c₀ k))
  have hHo : IsOpen H := hopen_sub _ (isOpen_coord_ne k (c₀ k))
  have hcov : V ⊆ G ∪ H := fun x hxV ↦ by
    obtain ⟨c, rfl⟩ := hVsub hxV
    by_cases h : c k = c₀ k
    · exact Or.inl ⟨c, h, rfl⟩
    · exact Or.inr ⟨c, h, rfl⟩
  obtain ⟨x, -, ⟨c, hc1, rfl⟩, ⟨c', hc2, heq⟩⟩ := hVconn.isPreconnected G H hGo hHo hcov
    ⟨layer 0 c₀, hc₀V, c₀, rfl, rfl⟩ ⟨layer 0 c₁, hc₁V, c₁, hk, rfl⟩
  exact hc2 ((layer.inj heq).2 ▸ hc1)

end DispersionCantorChain

/-! ### 2. `AttachedDispersionCantorChain` -/

/-- `DispersionCantorChain` with an attached open point specializing to `apex`. -/
abbrev AttachedDispersionCantorChain : Type :=
  PointAttachment DispersionCantorChain.apex

namespace AttachedDispersionCantorChain

open PointAttachment

/-- `AttachedDispersionCantorChain` is nonempty. -/
instance nonempty : Nonempty AttachedDispersionCantorChain :=
  ⟨point DispersionCantorChain.apex⟩

/-- `AttachedDispersionCantorChain` is nontrivial. -/
instance nontrivial : Nontrivial AttachedDispersionCantorChain :=
  ⟨⟨point DispersionCantorChain.apex, base DispersionCantorChain.apex DispersionCantorChain.apex,
    fun h ↦ true_ne_false (congrArg (fun z : AttachedDispersionCantorChain ↦ z.val.2) h)⟩⟩

/-- `AttachedDispersionCantorChain` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton AttachedDispersionCantorChain :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `AttachedDispersionCantorChain` is T₀. -/
theorem t0Space : T0Space AttachedDispersionCantorChain := inferInstance

/-- `AttachedDispersionCantorChain` is not T₁. -/
theorem not_t1Space : ¬T1Space AttachedDispersionCantorChain :=
  PointAttachment.not_t1Space DispersionCantorChain.apex

/-- `AttachedDispersionCantorChain` is not normal, since `DispersionCantorChain` embeds as a closed
subspace. -/
theorem not_normalSpace : ¬NormalSpace AttachedDispersionCantorChain := by
  intro _
  exact DispersionCantorChain.not_normalSpace
    (isClosedEmbedding_base DispersionCantorChain.apex).normalSpace

/-- `AttachedDispersionCantorChain` is not compact, since `DispersionCantorChain` is a continuous
image via `retract`. -/
theorem not_compactSpace : ¬CompactSpace AttachedDispersionCantorChain := by
  intro _
  have hcomp : IsCompact (univ : Set DispersionCantorChain) := by
    rw [← (retract_surjective DispersionCantorChain.apex).range_eq]
    exact isCompact_range (continuous_retract DispersionCantorChain.apex)
  exact DispersionCantorChain.not_compactSpace ⟨hcomp⟩

/-- `AttachedDispersionCantorChain` is paracompact. -/
theorem paracompactSpace : ParacompactSpace AttachedDispersionCantorChain := inferInstance

/-- `AttachedDispersionCantorChain` is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace AttachedDispersionCantorChain := by
  refine ⟨fun f x y ↦ ?_⟩
  let g : C(DispersionCantorChain, ℝ) :=
    f.comp ⟨base DispersionCantorChain.apex, continuous_base DispersionCantorChain.apex⟩
  have hbase : ∀ u : DispersionCantorChain,
      f (base DispersionCantorChain.apex u) =
        f (base DispersionCantorChain.apex DispersionCantorChain.apex) :=
    fun u ↦ StronglyConnectedSpace.apply_eq_apply g u DispersionCantorChain.apex
  have hpt : f (point DispersionCantorChain.apex) =
      f (base DispersionCantorChain.apex DispersionCantorChain.apex) :=
    ((point_specializes_base DispersionCantorChain.apex).map f.continuous).eq
  have hall : ∀ z : AttachedDispersionCantorChain,
      f z = f (base DispersionCantorChain.apex DispersionCantorChain.apex) := fun z ↦ by
    rcases eq_base_or_point DispersionCantorChain.apex z with ⟨u, rfl⟩ | rfl
    · exact hbase u
    · exact hpt
  exact (hall x).trans (hall y).symm

/-- `AttachedDispersionCantorChain` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedDispersionCantorChain :=
  PointAttachment.hasDispersionPoint DispersionCantorChain.apex
    DispersionCantorChain.isTotallyDisconnected_compl_apex

/-- `AttachedDispersionCantorChain` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace AttachedDispersionCantorChain := by
  intro _
  have : PathPreconnectedSpace DispersionCantorChain :=
    pathPreconnectedSpace_base DispersionCantorChain.apex
  have hss : Subsingleton DispersionCantorChain :=
    BiconnectedSpace.subsingleton_of_t1Space_of_pathPreconnectedSpace
  exact DispersionCantorChain.not_subsingleton hss

/-- `AttachedDispersionCantorChain` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AttachedDispersionCantorChain := by
  intro _
  exact DispersionCantorChain.not_locallyConnectedSpace
    (locallyConnectedSpace_base DispersionCantorChain.apex)

/-- `AttachedDispersionCantorChain` is not totally path disconnected: the attached point and base
apex are joined by a nonconstant path along the Sierpiński fibre. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace AttachedDispersionCantorChain := by
  intro hTPD
  let : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hj : Joined (True : Prop) False := PathPreconnectedSpace.joined True False
  have hj' : Joined (point DispersionCantorChain.apex)
      (base DispersionCantorChain.apex DispersionCantorChain.apex) :=
    hj.map (continuous_fibre DispersionCantorChain.apex)
  have heq := hTPD.eq_of_joined _ _ hj'
  exact true_ne_false (congrArg (fun z : AttachedDispersionCantorChain ↦ z.val.2) heq)

end AttachedDispersionCantorChain

/-! ### 3. `UltrafilterCantorChain` -/

/-- `(ℕ ∪ {∞}) ⊔ (ℕ × C)` (`C = ℕ → Bool`), giving a ZFC non-compact, paracompact, T₁,
non-Hausdorff, strongly connected, dispersion-free biconnected space. -/
inductive UltrafilterCantorChain : Type where
  /-- The compactifying point for the ultrafilter copy of `ℕ`. -/
  | infty
  /-- A point of the free-ultrafilter copy of `ℕ`. -/
  | nat (k : ℕ)
  /-- A point of layer `m` indexed by `c : ℕ → Bool`. -/
  | layer (m : ℕ) (c : ℕ → Bool)

namespace UltrafilterCantorChain

/-- Topology on `UltrafilterCantorChain`. -/
instance instTopologicalSpace : TopologicalSpace UltrafilterCantorChain where
  IsOpen U :=
    ((∃ k : ℕ, nat k ∈ U) → {k : ℕ | nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
    (infty ∈ U → {k : ℕ | nat k ∉ U}.Finite) ∧
    (∀ m : ℕ, IsOpen {c : ℕ → Bool | layer m c ∈ U}) ∧
    (∀ c : ℕ → Bool, layer 0 c ∈ U →
      {k : ℕ | nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) ∧
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧ ∀ c' ∈ W, c' ≠ c → layer 1 c' ∈ U) ∧
    (∀ n : ℕ, ∀ c : ℕ → Bool, layer (2 * n + 2) c ∈ U →
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
        ∀ c' ∈ W, c' ≠ c → layer (2 * n + 1) c' ∈ U ∧ layer (2 * n + 3) c' ∈ U)
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, fun _ ↦ by simp, fun _ ↦ isOpen_univ,
      fun _ _ ↦ ⟨Filter.univ_mem, univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩,
      fun _ _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ ⟨mem_univ _, mem_univ _⟩⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨k, hk⟩ ↦ Filter.inter_mem (h₁.1 ⟨k, hk.1⟩) (h₂.1 ⟨k, hk.2⟩),
      fun hinf ↦ ?_, fun m ↦ (h₁.2.2.1 m).inter (h₂.2.2.1 m),
      fun c hc ↦ ?_, fun n c hc ↦ ?_⟩
    · have hsub : {k : ℕ | nat k ∉ U₁ ∩ U₂} ⊆
          {k : ℕ | nat k ∉ U₁} ∪ {k : ℕ | nat k ∉ U₂} := fun k hk ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ hk ⟨not_not.mp h1, h2⟩
      exact ((h₁.2.1 hinf.1).union (h₂.2.1 hinf.2)).subset hsub
    · obtain ⟨hu₁, W₁, hW₁o, hcW₁, hW₁⟩ := h₁.2.2.2.1 c hc.1
      obtain ⟨hu₂, W₂, hW₂o, hcW₂, hW₂⟩ := h₂.2.2.2.1 c hc.2
      exact ⟨Filter.inter_mem hu₁ hu₂, W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩,
        fun c' hc' hne ↦ ⟨hW₁ c' hc'.1 hne, hW₂ c' hc'.2 hne⟩⟩
    · obtain ⟨W₁, hW₁o, hcW₁, hW₁⟩ := h₁.2.2.2.2 n c hc.1
      obtain ⟨W₂, hW₂o, hcW₂, hW₂⟩ := h₂.2.2.2.2 n c hc.2
      exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩, fun c' hc' hne ↦
        ⟨⟨(hW₁ c' hc'.1 hne).1, (hW₂ c' hc'.2 hne).1⟩,
          ⟨(hW₁ c' hc'.1 hne).2, (hW₂ c' hc'.2 hne).2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨k, U, hUS, hkU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨k, hkU⟩) fun j hj ↦ ⟨U, hUS, hj⟩,
      fun ⟨U, hUS, hinfU⟩ ↦ ((hS U hUS).2.1 hinfU).subset fun j hj hjU ↦ hj ⟨U, hUS, hjU⟩,
      fun m ↦ ?_, fun c ⟨U, hUS, hcU⟩ ↦ ?_, fun n c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    · have heq : {c : ℕ → Bool | layer m c ∈ ⋃₀ S} =
          ⋃ U ∈ S, {c : ℕ → Bool | layer m c ∈ U} := by
        ext c; simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.2.1 m
    · obtain ⟨hu, W, hWo, hcW, hW⟩ := (hS U hUS).2.2.2.1 c hcU
      exact ⟨Filter.mem_of_superset hu fun j hj ↦ ⟨U, hUS, hj⟩,
        W, hWo, hcW, fun c' hc' hne ↦ ⟨U, hUS, hW c' hc' hne⟩⟩
    · obtain ⟨W, hWo, hcW, hW⟩ := (hS U hUS).2.2.2.2 n c hcU
      exact ⟨W, hWo, hcW, fun c' hc' hne ↦
        ⟨⟨U, hUS, (hW c' hc' hne).1⟩, ⟨U, hUS, (hW c' hc' hne).2⟩⟩⟩

/-- Open sets in `UltrafilterCantorChain`. -/
theorem isOpen_iff {U : Set UltrafilterCantorChain} :
    IsOpen U ↔
      ((∃ k : ℕ, nat k ∈ U) → {k : ℕ | nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
      (infty ∈ U → {k : ℕ | nat k ∉ U}.Finite) ∧
      (∀ m : ℕ, IsOpen {c : ℕ → Bool | layer m c ∈ U}) ∧
      (∀ c : ℕ → Bool, layer 0 c ∈ U →
        {k : ℕ | nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) ∧
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧ ∀ c' ∈ W, c' ≠ c → layer 1 c' ∈ U) ∧
      (∀ n : ℕ, ∀ c : ℕ → Bool, layer (2 * n + 2) c ∈ U →
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
          ∀ c' ∈ W, c' ≠ c → layer (2 * n + 1) c' ∈ U ∧ layer (2 * n + 3) c' ∈ U) :=
  Iff.rfl

instance : Nonempty UltrafilterCantorChain := ⟨infty⟩

instance : Nontrivial UltrafilterCantorChain := ⟨⟨infty, nat 0, fun h ↦ by cases h⟩⟩

/-- `UltrafilterCantorChain` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton UltrafilterCantorChain :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Each layer map `c ↦ layer m c` is continuous. -/
theorem continuous_layer (m : ℕ) : Continuous (layer m) :=
  continuous_def.mpr fun _ hU ↦ hU.2.2.1 m

/-- `UltrafilterCantorChain` is T₁. -/
instance t1Space : T1Space UltrafilterCantorChain := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    have hnat : {k : ℕ | nat k ∈ ({infty}ᶜ : Set UltrafilterCantorChain)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hnat, fun h ↦ (h rfl).elim, fun m ↦ by
        have heq : {c : ℕ → Bool | layer m c ∈ ({infty}ᶜ : Set UltrafilterCantorChain)} = univ := by
          ext c; simp
        rw [heq]; exact isOpen_univ,
      fun c _ ↦ ⟨hnat, univ, isOpen_univ, mem_univ c, fun _ _ _ ↦ by simp⟩,
      fun _ c _ ↦ ⟨univ, isOpen_univ, mem_univ c, fun _ _ _ ↦ ⟨by simp, by simp⟩⟩⟩
  | nat k₀ =>
    have hcof : ({k : ℕ | nat k ∉ ({nat k₀}ᶜ : Set UltrafilterCantorChain)}).Finite := by
      refine (finite_singleton k₀).subset fun k hk ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, nat.injEq] at hk
      exact hk
    have hnat : {k : ℕ | nat k ∈ ({nat k₀}ᶜ : Set UltrafilterCantorChain)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
    refine ⟨fun _ ↦ hnat, fun _ ↦ hcof, fun m ↦ by
        have heq : {c : ℕ → Bool | layer m c ∈ ({nat k₀}ᶜ : Set UltrafilterCantorChain)} =
            univ := by
          ext c; simp
        rw [heq]; exact isOpen_univ,
      fun c _ ↦ ⟨hnat, univ, isOpen_univ, mem_univ c, fun _ _ _ ↦ by simp⟩,
      fun _ c _ ↦ ⟨univ, isOpen_univ, mem_univ c, fun _ _ _ ↦ ⟨by simp, by simp⟩⟩⟩
  | layer k₀ c₀ =>
    have hnat : {k : ℕ | nat k ∈ ({layer k₀ c₀}ᶜ : Set UltrafilterCantorChain)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hnat, fun _ ↦ by simp, fun m ↦ ?_, fun c _ ↦ ?_, fun n c _ ↦ ?_⟩
    · by_cases hm : m = k₀
      · subst hm
        have heq : {c : ℕ → Bool | layer m c ∈ ({layer m c₀}ᶜ : Set UltrafilterCantorChain)} =
            {c₀}ᶜ := by
          ext c; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have heq : {c : ℕ → Bool | layer m c ∈ ({layer k₀ c₀}ᶜ : Set UltrafilterCantorChain)} =
            univ := by
          ext c; simp [hm]
        rw [heq]; exact isOpen_univ
    · refine ⟨hnat, ?_⟩
      by_cases hcc : c = c₀
      · subst hcc
        exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne h ↦ hne (layer.inj h).2⟩
      · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
          fun c' hc' _ h ↦ hc' (layer.inj h).2⟩
    · by_cases hcc : c = c₀
      · subst hcc
        exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne ↦
          ⟨fun h ↦ hne (layer.inj h).2, fun h ↦ hne (layer.inj h).2⟩⟩
      · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' _ ↦
          ⟨fun h ↦ hc' (layer.inj h).2, fun h ↦ hc' (layer.inj h).2⟩⟩

/-- `range nat` is open. -/
theorem isOpen_natRange : IsOpen (range nat) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun k _ ↦ ⟨k, rfl⟩,
    (fun ⟨_, h⟩ ↦ by cases h),
    fun m ↦ by
      have heq : {c : ℕ → Bool | layer m c ∈ range nat} = ∅ := by ext c; simp
      rw [heq]; exact isOpen_empty,
    (fun _ ⟨_, h⟩ ↦ by cases h),
    (fun _ _ ⟨_, h⟩ ↦ by cases h)⟩

/-- `{infty} ∪ range nat` is open. -/
theorem isOpen_inftyNat : IsOpen (insert infty (range nat)) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun k _ ↦ Or.inr ⟨k, rfl⟩,
    fun _ ↦ finite_empty.subset fun k hk ↦ (hk (Or.inr ⟨k, rfl⟩)).elim,
    fun m ↦ by
      have heq : {c : ℕ → Bool | layer m c ∈ insert infty (range nat)} = ∅ := by ext c; simp
      rw [heq]; exact isOpen_empty,
    (fun _ h ↦ by rcases h with h | ⟨_, h⟩ <;> cases h),
    (fun _ _ h ↦ by rcases h with h | ⟨_, h⟩ <;> cases h)⟩

/-- The top open region `{infty} ∪ range nat ∪ layer 0 ∪ layer 1`. -/
def topStar : Set UltrafilterCantorChain :=
  {x | x = infty ∨ (∃ k : ℕ, x = nat k) ∨ (∃ c : ℕ → Bool, x = layer 0 c ∨ x = layer 1 c)}

/-- `topStar` is open. -/
theorem isOpen_topStar : IsOpen topStar := by
  have hnat : {k : ℕ | nat k ∈ topStar} ∈ (hyperfilter ℕ : Filter ℕ) :=
    Filter.mem_of_superset Filter.univ_mem fun k _ ↦ Or.inr (Or.inl ⟨k, rfl⟩)
  refine ⟨fun _ ↦ hnat,
    fun _ ↦ finite_empty.subset fun k hk ↦ (hk (Or.inr (Or.inl ⟨k, rfl⟩))).elim,
    fun m ↦ ?_,
    fun c _ ↦ ⟨hnat, univ, isOpen_univ, mem_univ c, fun c' _ _ ↦ Or.inr (Or.inr ⟨c', Or.inr rfl⟩)⟩,
    fun n c hc ↦ ?_⟩
  · by_cases hm : m = 0 ∨ m = 1
    · have heq : {c : ℕ → Bool | layer m c ∈ topStar} = univ := by
        ext c
        simp only [topStar, mem_ofPred_eq, mem_univ, iff_true]
        rcases hm with rfl | rfl
        · exact Or.inr (Or.inr ⟨c, Or.inl rfl⟩)
        · exact Or.inr (Or.inr ⟨c, Or.inr rfl⟩)
      rw [heq]; exact isOpen_univ
    · have heq : {c : ℕ → Bool | layer m c ∈ topStar} = ∅ := by
        ext c
        simp only [topStar, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro (h | ⟨_, h⟩ | ⟨_, h | h⟩)
        · cases h
        · cases h
        · exact hm (Or.inl (layer.inj h).1)
        · exact hm (Or.inr (layer.inj h).1)
      rw [heq]; exact isOpen_empty
  · rcases hc with h | ⟨_, h⟩ | ⟨_, h | h⟩
    · cases h
    · cases h
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega

/-- Odd layer `2 * n + 1`: `{layer (2 * n + 1) c | c : ℕ → Bool}`. -/
def oddLayer (n : ℕ) : Set UltrafilterCantorChain :=
  range (layer (2 * n + 1))

/-- `oddLayer n` is open. -/
theorem isOpen_oddLayer (n : ℕ) : IsOpen (oddLayer n) := by
  refine ⟨(fun ⟨_, _, h⟩ ↦ by cases h), (fun ⟨_, h⟩ ↦ by cases h), fun m ↦ ?_,
    (fun _ ⟨_, h⟩ ↦ by have := (layer.inj h).1; omega),
    (fun _ _ ⟨_, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
  by_cases hm : m = 2 * n + 1
  · subst hm
    have heq : {c : ℕ → Bool | layer (2 * n + 1) c ∈ oddLayer n} = univ := by
      ext c; simp [oddLayer]
    rw [heq]; exact isOpen_univ
  · have heq : {c : ℕ → Bool | layer m c ∈ oddLayer n} = ∅ := by
      ext c
      simp only [oddLayer, mem_ofPred_eq, mem_range, layer.injEq, mem_empty_iff_false,
        iff_false, not_exists]
      intro _ h; exact hm h.1.symm
    rw [heq]; exact isOpen_empty

/-- The open star of even layer `2 * n + 2`: layers `2 * n + 1`, `2 * n + 2`, and `2 * n + 3`. -/
def evenStar (n : ℕ) : Set UltrafilterCantorChain :=
  {x | ∃ c : ℕ → Bool, x = layer (2 * n + 1) c ∨ x = layer (2 * n + 2) c ∨ x = layer (2 * n + 3) c}

/-- `evenStar n` is open. -/
theorem isOpen_evenStar (n : ℕ) : IsOpen (evenStar n) := by
  refine ⟨?_, ?_, fun m ↦ ?_, ?_, fun k c hc ↦ ?_⟩
  · rintro ⟨_, _, h | h | h⟩ <;> cases h
  · rintro ⟨_, h | h | h⟩ <;> cases h
  · by_cases hm : m = 2 * n + 1 ∨ m = 2 * n + 2 ∨ m = 2 * n + 3
    · have heq : {c : ℕ → Bool | layer m c ∈ evenStar n} = univ := by
        ext c
        simp only [evenStar, mem_ofPred_eq, mem_univ, iff_true]
        rcases hm with rfl | rfl | rfl
        · exact ⟨c, Or.inl rfl⟩
        · exact ⟨c, Or.inr (Or.inl rfl)⟩
        · exact ⟨c, Or.inr (Or.inr rfl)⟩
      rw [heq]; exact isOpen_univ
    · have heq : {c : ℕ → Bool | layer m c ∈ evenStar n} = ∅ := by
        ext c
        simp only [evenStar, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
        rintro _ (h | h | h)
        · exact hm (Or.inl (layer.inj h).1)
        · exact hm (Or.inr (Or.inl (layer.inj h).1))
        · exact hm (Or.inr (Or.inr (layer.inj h).1))
      rw [heq]; exact isOpen_empty
  · rintro _ ⟨_, h | h | h⟩ <;> (have := (layer.inj h).1; omega)
  · have hkn : k = n := by
      rcases hc with ⟨_, h | h | h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
    subst hkn
    exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ _ ↦
      ⟨⟨c', Or.inl rfl⟩, ⟨c', Or.inr (Or.inr rfl)⟩⟩⟩

/-- `UltrafilterCantorChain` is not compact: `{topStar} ∪ {evenStar n | n : ℕ}` has no finite
subcover. -/
theorem not_compactSpace : ¬CompactSpace UltrafilterCantorChain := by
  intro hc
  let U : Option ℕ → Set UltrafilterCantorChain := fun
    | none => topStar
    | some n => evenStar n
  have hUo : ∀ i, IsOpen (U i) := fun
    | none => isOpen_topStar
    | some n => isOpen_evenStar n
  have hcov : (univ : Set UltrafilterCantorChain) ⊆ ⋃ i, U i := fun x _ ↦ by
    cases x with
    | infty => exact mem_iUnion.mpr ⟨none, Or.inl rfl⟩
    | nat k => exact mem_iUnion.mpr ⟨none, Or.inr (Or.inl ⟨k, rfl⟩)⟩
    | layer m c =>
      cases m with
      | zero => exact mem_iUnion.mpr ⟨none, Or.inr (Or.inr ⟨c, Or.inl rfl⟩)⟩
      | succ m =>
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · exact mem_iUnion.mpr ⟨some k, ⟨c, Or.inl (by ring_nf)⟩⟩
        · exact mem_iUnion.mpr ⟨some k, ⟨c, Or.inr (Or.inl (by ring_nf))⟩⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let M : ℕ := s.sup (fun i ↦ i.getD 0) + 1
  obtain ⟨i, his, hiM⟩ := mem_iUnion₂.mp (hs (mem_univ (layer (2 * M + 2) (fun _ ↦ false))))
  cases i with
  | none =>
    rcases hiM with h | ⟨_, h⟩ | ⟨_, h | h⟩
    · cases h
    · cases h
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega
  | some n =>
    have hle : n ≤ s.sup (fun j ↦ j.getD 0) :=
      Finset.le_sup (f := fun j : Option ℕ ↦ j.getD 0) his
    rcases hiM with ⟨_, h | h | h⟩
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega
    · have := (layer.inj h).1; omega

/-- `UltrafilterCantorChain` is paracompact. -/
instance paracompactSpace : ParacompactSpace UltrafilterCantorChain := by
  classical
  refine paracompactSpace_iff_sets.mpr fun 𝒰 h𝒰o h𝒰cov ↦ ?_
  have hpick : ∀ x : UltrafilterCantorChain, ∃ U ∈ 𝒰, x ∈ U :=
    fun x ↦ mem_sUnion.mp (h𝒰cov ▸ mem_univ x)
  choose U_of hU_mem hU_in using hpick
  let W_inf : Set UltrafilterCantorChain := U_of infty ∩ insert infty (range nat)
  have hW_inf_o : IsOpen W_inf := (h𝒰o _ (hU_mem infty)).inter isOpen_inftyNat
  let F_nat : Set ℕ := {k : ℕ | nat k ∉ W_inf}
  have hF_nat_fin : F_nat.Finite := by
    refine ((h𝒰o _ (hU_mem infty)).2.1 (hU_in infty)).subset fun k hk hkU ↦ ?_
    exact hk ⟨hkU, Or.inr ⟨k, rfl⟩⟩
  let W_nat : ℕ → Set UltrafilterCantorChain := fun k ↦ U_of (nat k) ∩ range nat
  have hW_nat_o (k : ℕ) : IsOpen (W_nat k) := (h𝒰o _ (hU_mem (nat k))).inter isOpen_natRange
  have h0_cov : ∃ t : Set (Set UltrafilterCantorChain),
      t ⊆ 𝒰 ∧ t.Finite ∧ range (layer 0) ⊆ ⋃₀ t := by
    have hcomp : IsCompact (range (layer 0)) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_layer 0)
    obtain ⟨t, ht𝒰, htfin, htcov⟩ := hcomp.elim_finite_subcover_image (c := id)
      (fun u hu ↦ h𝒰o u hu) (by simp only [id, ← sUnion_eq_biUnion, h𝒰cov, subset_univ])
    exact ⟨t, ht𝒰, htfin, by simpa only [sUnion_eq_biUnion, id] using htcov⟩
  obtain ⟨t₀, ht₀_sub, ht₀_fin, ht₀_cov⟩ := h0_cov
  have hodd_cov : ∀ n : ℕ, ∃ t : Set (Set UltrafilterCantorChain),
      t ⊆ 𝒰 ∧ t.Finite ∧ range (layer (2 * n + 1)) ⊆ ⋃₀ t := by
    intro n
    have hcomp : IsCompact (range (layer (2 * n + 1))) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_layer (2 * n + 1))
    obtain ⟨t, ht𝒰, htfin, htcov⟩ := hcomp.elim_finite_subcover_image (c := id)
      (fun u hu ↦ h𝒰o u hu) (by simp only [id, ← sUnion_eq_biUnion, h𝒰cov, subset_univ])
    exact ⟨t, ht𝒰, htfin, by simpa only [sUnion_eq_biUnion, id] using htcov⟩
  choose t_odd ht_odd_sub ht_odd_fin ht_odd_cov using hodd_cov
  have heven_cov : ∀ n : ℕ, ∃ t : Set (Set UltrafilterCantorChain),
      t ⊆ 𝒰 ∧ t.Finite ∧ range (layer (2 * n + 2)) ⊆ ⋃₀ t := by
    intro n
    have hcomp : IsCompact (range (layer (2 * n + 2))) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_layer (2 * n + 2))
    obtain ⟨t, ht𝒰, htfin, htcov⟩ := hcomp.elim_finite_subcover_image (c := id)
      (fun u hu ↦ h𝒰o u hu) (by simp only [id, ← sUnion_eq_biUnion, h𝒰cov, subset_univ])
    exact ⟨t, ht𝒰, htfin, by simpa only [sUnion_eq_biUnion, id] using htcov⟩
  choose t_even ht_even_sub ht_even_fin ht_even_cov using heven_cov
  let 𝒱_top : Set (Set UltrafilterCantorChain) :=
    insert W_inf (W_nat '' F_nat ∪ (fun U ↦ U ∩ topStar) '' t₀)
  let 𝒱_odd (n : ℕ) : Set (Set UltrafilterCantorChain) := (fun U ↦ U ∩ oddLayer n) '' t_odd n
  let 𝒱_even (n : ℕ) : Set (Set UltrafilterCantorChain) := (fun U ↦ U ∩ evenStar n) '' t_even n
  let 𝒱 : Set (Set UltrafilterCantorChain) :=
    𝒱_top ∪ (⋃ n : ℕ, 𝒱_odd n) ∪ (⋃ n : ℕ, 𝒱_even n)
  have h𝒱_top_fin : 𝒱_top.Finite :=
    ((hF_nat_fin.image W_nat).union (ht₀_fin.image _)).insert W_inf
  have h𝒱_odd_fin (n : ℕ) : (𝒱_odd n).Finite := (ht_odd_fin n).image _
  have h𝒱_even_fin (n : ℕ) : (𝒱_even n).Finite := (ht_even_fin n).image _
  refine ⟨𝒱, ?_, ?_, locallyFinite_subtype_iff.mpr ?_, ?_⟩
  · rintro V (((rfl | ⟨k, -, rfl⟩ | ⟨U, hU, rfl⟩) |
        ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩)
    · exact hW_inf_o
    · exact hW_nat_o k
    · exact (h𝒰o U (ht₀_sub hU)).inter isOpen_topStar
    · exact (h𝒰o U (ht_odd_sub n hU)).inter (isOpen_oddLayer n)
    · exact (h𝒰o U (ht_even_sub n hU)).inter (isOpen_evenStar n)
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | infty =>
      exact mem_sUnion.mpr ⟨W_inf, Or.inl (Or.inl (mem_insert _ _)), hU_in infty, Or.inl rfl⟩
    | nat k =>
      by_cases hk : nat k ∈ W_inf
      · exact mem_sUnion.mpr ⟨W_inf, Or.inl (Or.inl (mem_insert _ _)), hk⟩
      · exact mem_sUnion.mpr ⟨W_nat k,
          Or.inl (Or.inl (mem_insert_of_mem _ (Or.inl ⟨k, hk, rfl⟩))), hU_in (nat k), k, rfl⟩
    | layer m c =>
      cases m with
      | zero =>
        obtain ⟨U, hUt, hcU⟩ := mem_sUnion.mp (ht₀_cov ⟨c, rfl⟩)
        exact mem_sUnion.mpr ⟨U ∩ topStar,
          Or.inl (Or.inl (mem_insert_of_mem _ (Or.inr ⟨U, hUt, rfl⟩))),
          hcU, Or.inr (Or.inr ⟨c, Or.inl rfl⟩)⟩
      | succ m =>
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · have heq : k + k + 1 = 2 * k + 1 := by ring
          rw [heq]
          obtain ⟨U, hUt, hcU⟩ := mem_sUnion.mp (ht_odd_cov k ⟨c, rfl⟩)
          exact mem_sUnion.mpr ⟨U ∩ oddLayer k,
            Or.inl (Or.inr (mem_iUnion.mpr ⟨k, U, hUt, rfl⟩)), hcU, c, rfl⟩
        · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
          rw [heq]
          obtain ⟨U, hUt, hcU⟩ := mem_sUnion.mp (ht_even_cov k ⟨c, rfl⟩)
          exact mem_sUnion.mpr ⟨U ∩ evenStar k,
            Or.inr (mem_iUnion.mpr ⟨k, U, hUt, rfl⟩), hcU, c, Or.inr (Or.inl rfl)⟩
  · have hbound : ∀ (N : Set UltrafilterCantorChain) (B : ℕ),
        (∀ y ∈ N, y = infty ∨ (∃ k, y = nat k) ∨ ∃ m ≤ B, ∃ c, y = layer m c) →
        {V ∈ 𝒱 | (V ∩ N).Nonempty}.Finite := by
      intro N B hB
      have hsub : {V ∈ 𝒱 | (V ∩ N).Nonempty} ⊆
          𝒱_top ∪ (⋃ n ∈ Iic B, 𝒱_odd n) ∪ (⋃ n ∈ Iic B, 𝒱_even n) := by
        rintro V ⟨(hVtop | hVodd) | hVeven, y, hyV, hyN⟩
        · exact Or.inl (Or.inl hVtop)
        · obtain ⟨_, ⟨n, rfl⟩, U, hUt, rfl⟩ := hVodd
          have hnB : n ≤ B := by
            rcases hB y hyN with rfl | ⟨_, rfl⟩ | ⟨m, hmB, c, rfl⟩
            · obtain ⟨_, h⟩ := hyV.2; cases h
            · obtain ⟨_, h⟩ := hyV.2; cases h
            · obtain ⟨_, h⟩ := hyV.2
              have := (layer.inj h).1; omega
          exact Or.inl (Or.inr (mem_biUnion (mem_Iic.mpr hnB) ⟨U, hUt, rfl⟩))
        · obtain ⟨_, ⟨n, rfl⟩, U, hUt, rfl⟩ := hVeven
          have hnB : n ≤ B := by
            rcases hB y hyN with rfl | ⟨_, rfl⟩ | ⟨m, hmB, c, rfl⟩
            · rcases hyV.2 with ⟨_, h | h | h⟩ <;> cases h
            · rcases hyV.2 with ⟨_, h | h | h⟩ <;> cases h
            · rcases hyV.2 with ⟨_, h | h | h⟩
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
          exact Or.inr (mem_biUnion (mem_Iic.mpr hnB) ⟨U, hUt, rfl⟩)
      exact ((h𝒱_top_fin.union ((finite_Iic B).biUnion fun n _ ↦ h𝒱_odd_fin n)).union
        ((finite_Iic B).biUnion fun n _ ↦ h𝒱_even_fin n)).subset hsub
    intro x
    cases x with
    | infty =>
      refine ⟨topStar, isOpen_topStar.mem_nhds (Or.inl rfl), hbound topStar 1 ?_⟩
      rintro y (rfl | ⟨k, rfl⟩ | ⟨c, rfl | rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl ⟨k, rfl⟩)
      · exact Or.inr (Or.inr ⟨0, by omega, c, rfl⟩)
      · exact Or.inr (Or.inr ⟨1, le_rfl, c, rfl⟩)
    | nat k =>
      refine ⟨topStar, isOpen_topStar.mem_nhds (Or.inr (Or.inl ⟨k, rfl⟩)), hbound topStar 1 ?_⟩
      rintro y (rfl | ⟨j, rfl⟩ | ⟨c, rfl | rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl ⟨j, rfl⟩)
      · exact Or.inr (Or.inr ⟨0, by omega, c, rfl⟩)
      · exact Or.inr (Or.inr ⟨1, le_rfl, c, rfl⟩)
    | layer m c =>
      cases m with
      | zero =>
        refine ⟨topStar, isOpen_topStar.mem_nhds (Or.inr (Or.inr ⟨c, Or.inl rfl⟩)),
          hbound topStar 1 ?_⟩
        rintro y (rfl | ⟨j, rfl⟩ | ⟨c', rfl | rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inl ⟨j, rfl⟩)
        · exact Or.inr (Or.inr ⟨0, by omega, c', rfl⟩)
        · exact Or.inr (Or.inr ⟨1, le_rfl, c', rfl⟩)
      | succ m =>
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · have heq : k + k + 1 = 2 * k + 1 := by ring
          rw [heq]
          refine ⟨oddLayer k, (isOpen_oddLayer k).mem_nhds ⟨c, rfl⟩,
            hbound (oddLayer k) (2 * k + 1) ?_⟩
          rintro _ ⟨c', rfl⟩
          exact Or.inr (Or.inr ⟨2 * k + 1, le_rfl, c', rfl⟩)
        · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
          rw [heq]
          refine ⟨evenStar k, (isOpen_evenStar k).mem_nhds ⟨c, Or.inr (Or.inl rfl)⟩,
            hbound (evenStar k) (2 * k + 3) ?_⟩
          rintro _ ⟨c', rfl | rfl | rfl⟩
          · exact Or.inr (Or.inr ⟨2 * k + 1, by omega, c', rfl⟩)
          · exact Or.inr (Or.inr ⟨2 * k + 2, by omega, c', rfl⟩)
          · exact Or.inr (Or.inr ⟨2 * k + 3, le_rfl, c', rfl⟩)
  · rintro V (((rfl | ⟨k, -, rfl⟩ | ⟨U, hU, rfl⟩) |
        ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩) | ⟨_, ⟨n, rfl⟩, U, hU, rfl⟩)
    · exact ⟨U_of infty, hU_mem infty, inter_subset_left⟩
    · exact ⟨U_of (nat k), hU_mem (nat k), inter_subset_left⟩
    · exact ⟨U, ht₀_sub hU, inter_subset_left⟩
    · exact ⟨U, ht_odd_sub n hU, inter_subset_left⟩
    · exact ⟨U, ht_even_sub n hU, inter_subset_left⟩

/-- `UltrafilterCantorChain` is not Hausdorff: `nat 0` and `nat 1` cannot be separated. -/
theorem not_t2Space : ¬T2Space UltrafilterCantorChain := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ := t2_separation (show nat 0 ≠ nat 1 by simp)
  obtain ⟨k, hkU, hkV⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hUo.1 ⟨0, h0⟩) (hVo.1 ⟨1, h1⟩))
  exact Set.disjoint_left.mp hdisj hkU hkV

/-- `UltrafilterCantorChain` is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace UltrafilterCantorChain := by
  refine ⟨fun f x y ↦ ?_⟩
  have hnat : ∀ k : ℕ, f (nat k) = f (nat 0) := by
    intro k
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hf1, hf2, hdisj⟩ := t2_separation hne
    obtain ⟨j, hj1, hj2⟩ := Filter.nonempty_of_mem
      (Filter.inter_mem ((hUo.preimage f.continuous).1 ⟨k, hf1⟩)
        ((hVo.preimage f.continuous).1 ⟨0, hf2⟩))
    exact Set.disjoint_left.mp hdisj hj1 hj2
  have hinfty : f infty = f (nat 0) := by
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfi, hf0, hdisj⟩ := t2_separation hne
    have hfin : ({k : ℕ | f (nat k) ∈ U}ᶜ : Set ℕ).Finite := (hUo.preimage f.continuous).2.1 hfi
    have hcof : {k : ℕ | f (nat k) ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hfin)
    have hu := (hVo.preimage f.continuous).1 ⟨0, hf0⟩
    obtain ⟨j, hj1, hj2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hcof hu)
    exact Set.disjoint_left.mp hdisj hj1 hj2
  have h0 : ∀ c : ℕ → Bool, f (layer 0 c) = f (nat 0) := by
    intro c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfc, hf0, hdisj⟩ := t2_separation hne
    have huU := ((hUo.preimage f.continuous).2.2.2.1 c hfc).1
    have huV := (hVo.preimage f.continuous).1 ⟨0, hf0⟩
    obtain ⟨j, hj1, hj2⟩ := Filter.nonempty_of_mem (Filter.inter_mem huU huV)
    exact Set.disjoint_left.mp hdisj hj1 hj2
  have h1 : ∀ c : ℕ → Bool, f (layer 1 c) = f (layer 0 c) := by
    intro c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hf1, hf0, hdisj⟩ := t2_separation hne
    have hU1 : IsOpen {c' : ℕ → Bool | f (layer 1 c') ∈ U} :=
      (hUo.preimage f.continuous).2.2.1 1
    obtain ⟨-, W, hWo, hcW, hW⟩ := (hVo.preimage f.continuous).2.2.2.1 c hf0
    obtain ⟨c', ⟨hc'U, hc'W⟩, hne'⟩ := cantor_exists_ne_of_isOpen_m009 (hU1.inter hWo) ⟨hf1, hcW⟩
    exact Set.disjoint_left.mp hdisj hc'U (hW c' hc'W hne')
  have hstep_left : ∀ n : ℕ, ∀ c : ℕ → Bool,
      f (layer (2 * n + 2) c) = f (layer (2 * n + 1) c) := by
    intro n c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hf1, hf2, hdisj⟩ := t2_separation hne
    obtain ⟨W, hWo, hcW, hW⟩ := (hUo.preimage f.continuous).2.2.2.2 n c hf1
    have hV1 : IsOpen {c' : ℕ → Bool | f (layer (2 * n + 1) c') ∈ V} :=
      (hVo.preimage f.continuous).2.2.1 (2 * n + 1)
    obtain ⟨c', ⟨hc'W, hc'V⟩, hne'⟩ := cantor_exists_ne_of_isOpen_m009 (hWo.inter hV1) ⟨hcW, hf2⟩
    exact Set.disjoint_left.mp hdisj (hW c' hc'W hne').1 hc'V
  have hstep_right : ∀ n : ℕ, ∀ c : ℕ → Bool,
      f (layer (2 * n + 3) c) = f (layer (2 * n + 2) c) := by
    intro n c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hf1, hf2, hdisj⟩ := t2_separation hne
    have hU3 : IsOpen {c' : ℕ → Bool | f (layer (2 * n + 3) c') ∈ U} :=
      (hUo.preimage f.continuous).2.2.1 (2 * n + 3)
    obtain ⟨W, hWo, hcW, hW⟩ := (hVo.preimage f.continuous).2.2.2.2 n c hf2
    obtain ⟨c', ⟨hc'U, hc'W⟩, hne'⟩ := cantor_exists_ne_of_isOpen_m009 (hU3.inter hWo) ⟨hf1, hcW⟩
    exact Set.disjoint_left.mp hdisj hc'U (hW c' hc'W hne').2
  have hlayer : ∀ m : ℕ, ∀ c : ℕ → Bool, f (layer m c) = f (nat 0) := by
    intro m
    induction m with
    | zero => exact h0
    | succ m ih =>
      intro c
      cases m with
      | zero => exact (h1 c).trans (h0 c)
      | succ m =>
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · have heq : k + k + 1 + 1 = 2 * k + 2 := by ring
          rw [heq, hstep_left k c]
          simpa [show k + k + 1 = 2 * k + 1 by ring] using ih c
        · have heq : 2 * k + 1 + 1 + 1 = 2 * k + 3 := by ring
          rw [heq, hstep_right k c]
          simpa [show 2 * k + 1 + 1 = 2 * k + 2 by ring] using ih c
  have hall : ∀ z : UltrafilterCantorChain, f z = f (nat 0) := fun z ↦ by
    cases z with
    | infty => exact hinfty
    | nat k => exact hnat k
    | layer m c => exact hlayer m c
  exact (hall x).trans (hall y).symm

/-- `UltrafilterCantorChain` is connected. -/
instance connectedSpace : ConnectedSpace UltrafilterCantorChain :=
  have : PreconnectedSpace UltrafilterCantorChain :=
    preconnectedSpace_of_stronglyConnected
  ⟨inferInstance⟩

/-- Lifting an open subset of the Cantor space across all layers together with a hyperfilter
subset of `ℕ` is open. -/
private theorem isOpen_cantorCyl_union_nat {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {A : Set ℕ} (hA : A ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsOpen ({z : UltrafilterCantorChain | ∃ m c, c ∈ W ∧ z = layer m c} ∪ nat '' A) := by
  have hnat : {k : ℕ | nat k ∈ {z : UltrafilterCantorChain | ∃ m c, c ∈ W ∧ z = layer m c} ∪
      nat '' A} ∈ (hyperfilter ℕ : Filter ℕ) :=
    Filter.mem_of_superset hA fun k hk ↦ Or.inr ⟨k, hk, rfl⟩
  refine ⟨fun _ ↦ hnat,
    (fun h ↦ by rcases h with ⟨_, _, _, h⟩ | ⟨_, _, h⟩ <;> cases h),
    fun m ↦ ?_, fun c hc ↦ ?_, fun n c hc ↦ ?_⟩
  · have heq : {c : ℕ → Bool | layer m c ∈
        {z : UltrafilterCantorChain | ∃ m' c', c' ∈ W ∧ z = layer m' c'} ∪ nat '' A} = W := by
      ext c
      simp only [mem_ofPred_eq, mem_union, mem_image]
      constructor
      · rintro (⟨_, c', hc', h⟩ | ⟨_, _, h⟩)
        · exact (layer.inj h).2 ▸ hc'
        · cases h
      · intro hc; exact Or.inl ⟨m, c, hc, rfl⟩
    rw [heq]; exact hWo
  · have hcW : c ∈ W := by
      rcases hc with ⟨_, c', hc', h⟩ | ⟨_, _, h⟩
      · exact (layer.inj h).2 ▸ hc'
      · cases h
    exact ⟨hnat, W, hWo, hcW, fun c' hc' _ ↦ Or.inl ⟨1, c', hc', rfl⟩⟩
  · have hcW : c ∈ W := by
      rcases hc with ⟨_, c', hc', h⟩ | ⟨_, _, h⟩
      · exact (layer.inj h).2 ▸ hc'
      · cases h
    exact ⟨W, hWo, hcW, fun c' hc' _ ↦
      ⟨Or.inl ⟨2 * n + 1, c', hc', rfl⟩, Or.inl ⟨2 * n + 3, c', hc', rfl⟩⟩⟩

/-- Punctured open neighbourhood isolating `layer 0 c₀` within the fibre over `c₀`. -/
private theorem isOpen_layer0_punctured (c₀ : ℕ → Bool) {A : Set ℕ}
    (hA : A ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsOpen ({z : UltrafilterCantorChain |
      (∃ c, z = layer 0 c) ∨ (∃ c ≠ c₀, z = layer 1 c)} ∪ nat '' A) := by
  let U : Set UltrafilterCantorChain :=
    {z | (∃ c, z = layer 0 c) ∨ (∃ c ≠ c₀, z = layer 1 c)} ∪ nat '' A
  have hnat : {k : ℕ | nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
    Filter.mem_of_superset hA fun k hk ↦ Or.inr ⟨k, hk, rfl⟩
  refine ⟨fun _ ↦ hnat,
    (fun h ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    fun m ↦ ?_, fun c _ ↦ ?_,
    (fun _ _ h ↦ by
      rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · cases h)⟩
  · cases m with
    | zero =>
      have heq : {c : ℕ → Bool | layer 0 c ∈ U} = univ := by ext c; simp [U]
      rw [heq]; exact isOpen_univ
    | succ m =>
      cases m with
      | zero =>
        have heq : {c : ℕ → Bool | layer 1 c ∈ U} = {c₀}ᶜ := by
          ext c
          simp only [U, mem_ofPred_eq, mem_union, mem_image, mem_compl_iff, mem_singleton_iff]
          constructor
          · rintro ((⟨_, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩)
            · have := (layer.inj h).1; omega
            · exact (layer.inj h).2 ▸ hc'
            · cases h
          · intro hc; exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
        rw [heq]; exact isClosed_singleton.isOpen_compl
      | succ m =>
        have heq : {c : ℕ → Bool | layer (m + 2) c ∈ U} = ∅ := by
          ext c
          simp only [U, mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false, iff_false]
          rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩)
          · have := (layer.inj h).1; omega
          · have := (layer.inj h).1; omega
          · cases h
        rw [heq]; exact isOpen_empty
  · refine ⟨hnat, ?_⟩
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne ↦ Or.inl (Or.inr ⟨c', hne, rfl⟩)⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
        fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩)⟩

/-- Punctured open neighbourhood isolating `layer (2 * k + 2) c₀` within the fibre over `c₀`. -/
private theorem isOpen_evenLayer_punctured (k : ℕ) (c₀ : ℕ → Bool) :
    IsOpen ({z : UltrafilterCantorChain | (∃ c, z = layer (2 * k + 2) c) ∨
      (∃ c ≠ c₀, z = layer (2 * k + 1) c ∨ z = layer (2 * k + 3) c)}) := by
  let U : Set UltrafilterCantorChain :=
    {z | (∃ c, z = layer (2 * k + 2) c) ∨
      (∃ c ≠ c₀, z = layer (2 * k + 1) c ∨ z = layer (2 * k + 3) c)}
  refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;> cases h),
    (fun h ↦ by rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;> cases h),
    fun m ↦ ?_,
    (fun _ h ↦ by
      rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;> (have := (layer.inj h).1; omega)),
    fun n c hc ↦ ?_⟩
  · by_cases h1 : m = 2 * k + 2
    · subst h1
      have heq' : {c : ℕ → Bool | layer (2 * k + 2) c ∈ U} = univ := by ext c; simp [U]
      rw [heq']; exact isOpen_univ
    · by_cases h2 : m = 2 * k + 1 ∨ m = 2 * k + 3
      · have heq' : {c : ℕ → Bool | layer m c ∈ U} = {c₀}ᶜ := by
          ext c
          simp only [U, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
          constructor
          · rintro (⟨_, h⟩ | ⟨c', hc', h | h⟩)
            · exact (h1 (layer.inj h).1).elim
            · exact (layer.inj h).2 ▸ hc'
            · exact (layer.inj h).2 ▸ hc'
          · intro hc
            rcases h2 with rfl | rfl
            · exact Or.inr ⟨c, hc, Or.inl rfl⟩
            · exact Or.inr ⟨c, hc, Or.inr rfl⟩
        rw [heq']; exact isClosed_singleton.isOpen_compl
      · have heq' : {c : ℕ → Bool | layer m c ∈ U} = ∅ := by
          ext c
          simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨_, _, h | h⟩)
          · exact h1 (layer.inj h).1
          · exact h2 (Or.inl (layer.inj h).1)
          · exact h2 (Or.inr (layer.inj h).1)
        rw [heq']; exact isOpen_empty
  · have hnk : n = k := by
      rcases hc with ⟨_, h⟩ | ⟨_, _, h | h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
    subst hnk
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨univ, isOpen_univ, mem_univ c, fun c' _ hne ↦
        ⟨Or.inr ⟨c', hne, Or.inl rfl⟩, Or.inr ⟨c', hne, Or.inr rfl⟩⟩⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' _ ↦
        ⟨Or.inr ⟨c', hc', Or.inl rfl⟩, Or.inr ⟨c', hc', Or.inr rfl⟩⟩⟩

/-- Every nondegenerate connected subset of `UltrafilterCantorChain` meets `range nat` in a member
of `hyperfilter ℕ`. -/
private theorem nat_trace_mem_hyperfilter {S : Set UltrafilterCantorChain}
    (hS : IsPreconnected S) (hnt : ¬S.Subsingleton) :
    {k : ℕ | nat k ∈ S} ∈ (hyperfilter ℕ : Filter ℕ) := by
  by_contra hnot
  have hA : {k : ℕ | nat k ∉ S} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hyperfilter ℕ).mem_or_compl_mem {k : ℕ | nat k ∈ S} |>.resolve_left hnot
  have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hno_iso : ∀ x ∈ S, ∀ U : Set UltrafilterCantorChain,
      IsOpen U → U ∩ S = {x} → False := by
    intro x hxS U hUo hUS
    have hclopen : IsClopen ((Subtype.val : S → UltrafilterCantorChain) ⁻¹' {x}) := by
      refine ⟨isClosed_singleton.preimage continuous_subtypeVal, ?_⟩
      have heq : (Subtype.val : S → UltrafilterCantorChain) ⁻¹' {x} =
          (Subtype.val : S → UltrafilterCantorChain) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun h ↦ h ▸ (hUS ▸ mem_singleton x).1, fun h ↦ mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)⟩
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · have : (⟨x, hxS⟩ : S) ∈ (∅ : Set S) := hemp ▸ rfl
      exact this
    · apply hnt
      intro a ha b hb
      have ha' : a = x := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set UltrafilterCantorChain) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = x := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set UltrafilterCantorChain) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  -- Step 1: S ∩ range nat = ∅
  have hno_nat : ∀ k : ℕ, nat k ∉ S := by
    intro k hkS
    let U : Set UltrafilterCantorChain := nat '' ({j : ℕ | nat j ∉ S} ∪ {k})
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun j hj ↦ ⟨j, Or.inl hj, rfl⟩,
        (fun ⟨_, _, h⟩ ↦ by cases h),
        fun m ↦ by
          have heq : {c : ℕ → Bool | layer m c ∈ U} = ∅ := by
            ext c; simp [U]
          rw [heq]; exact isOpen_empty,
        (fun _ ⟨_, _, h⟩ ↦ by cases h),
        (fun _ _ ⟨_, _, h⟩ ↦ by cases h)⟩
    refine hno_iso (nat k) hkS U hUo ?_
    ext z
    simp only [U, mem_inter_iff, mem_image, mem_union, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨⟨j, hj | rfl, rfl⟩, hzS⟩
      · exact (hj hzS).elim
      · rfl
    · rintro rfl; exact ⟨⟨k, Or.inr rfl, rfl⟩, hkS⟩
  -- Step 2: infty ∉ S
  have hno_infty : infty ∉ S := by
    intro hinfS
    refine hno_iso infty hinfS (insert infty (range nat)) isOpen_inftyNat ?_
    ext z
    simp only [mem_inter_iff, mem_insert_iff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨rfl | ⟨k, rfl⟩, hzS⟩
      · rfl
      · exact (hno_nat k hzS).elim
    · rintro rfl; exact ⟨Or.inl rfl, hinfS⟩
  -- Step 3: S ⊆ range layer, and coordinate c is constant on S
  let coord : UltrafilterCantorChain → (ℕ → Bool) := fun
    | .layer _ c => c
    | _ => fun _ ↦ false
  have hcoord : ∀ x ∈ S, ∀ y ∈ S, coord x = coord y := by
    intro x hxS y hyS
    funext k
    by_contra hne
    let U₁ : Set UltrafilterCantorChain :=
      {z | ∃ m c, c k = coord x k ∧ z = layer m c} ∪ nat '' {j : ℕ | nat j ∉ S}
    let U₂ : Set UltrafilterCantorChain :=
      {z | ∃ m c, c k ≠ coord x k ∧ z = layer m c} ∪ nat '' {j : ℕ | nat j ∉ S}
    have hU₁o : IsOpen U₁ := isOpen_cantorCyl_union_nat (isOpen_coord_eq k (coord x k)) hA
    have hU₂o : IsOpen U₂ := isOpen_cantorCyl_union_nat (isOpen_coord_ne k (coord x k)) hA
    have hcov : S ⊆ U₁ ∪ U₂ := fun z hzS ↦ by
      cases z with
      | infty => exact (hno_infty hzS).elim
      | nat j => exact (hno_nat j hzS).elim
      | layer m c =>
        by_cases h : c k = coord x k
        · exact Or.inl (Or.inl ⟨m, c, h, rfl⟩)
        · exact Or.inr (Or.inl ⟨m, c, h, rfl⟩)
    have hxU₁ : x ∈ U₁ := by
      cases x with
      | infty => exact (hno_infty hxS).elim
      | nat j => exact (hno_nat j hxS).elim
      | layer m c => exact Or.inl ⟨m, c, rfl, rfl⟩
    have hyU₂ : y ∈ U₂ := by
      cases y with
      | infty => exact (hno_infty hyS).elim
      | nat j => exact (hno_nat j hyS).elim
      | layer m c => exact Or.inl ⟨m, c, Ne.symm hne, rfl⟩
    obtain ⟨z, hzS, hz₁, hz₂⟩ := hS U₁ U₂ hU₁o hU₂o hcov ⟨x, hxS, hxU₁⟩ ⟨y, hyS, hyU₂⟩
    cases z with
    | infty => exact (hno_infty hzS).elim
    | nat j => exact (hno_nat j hzS).elim
    | layer m c =>
      have h1 : c k = coord x k := by
        rcases hz₁ with ⟨_, c', hc', h⟩ | ⟨_, _, h⟩
        · exact (layer.inj h).2 ▸ hc'
        · cases h
      have h2 : c k ≠ coord x k := by
        rcases hz₂ with ⟨_, c', hc', h⟩ | ⟨_, _, h⟩
        · exact (layer.inj h).2 ▸ hc'
        · cases h
      exact h2 h1
  -- Step 4: Every point in S is isolated in S
  have hSne : S.Nonempty := by
    by_contra hemp
    exact hnt (not_nonempty_iff_eq_empty.mp hemp ▸ subsingleton_empty)
  obtain ⟨x₀, hx₀S⟩ := hSne
  cases x₀ with
  | infty => exact hno_infty hx₀S
  | nat k => exact hno_nat k hx₀S
  | layer m₀ c₀ =>
    have hS_fibre : ∀ z ∈ S, ∃ m : ℕ, z = layer m c₀ := fun z hzS ↦ by
      cases z with
      | infty => exact (hno_infty hzS).elim
      | nat j => exact (hno_nat j hzS).elim
      | layer m c =>
        have hcc : c = c₀ := hcoord (layer m c) hzS (layer m₀ c₀) hx₀S
        exact ⟨m, hcc ▸ rfl⟩
    cases m₀ with
    | zero =>
      refine hno_iso (layer 0 c₀) hx₀S _ (isOpen_layer0_punctured c₀ hA) ?_
      ext z
      simp only [mem_inter_iff, mem_union, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨(⟨c, rfl⟩ | ⟨c, hcne, rfl⟩) | ⟨j, hj, rfl⟩, hzS⟩
        · obtain ⟨_, hm⟩ := hS_fibre _ hzS; rw [(layer.inj hm).2]
        · obtain ⟨_, hm⟩ := hS_fibre _ hzS; exact (hcne (layer.inj hm).2).elim
        · exact (hj hzS).elim
      · rintro rfl; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hx₀S⟩
    | succ m₀ =>
      rcases Nat.even_or_odd m₀ with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k + 1 = 2 * k + 1 := by ring
        rw [heq] at hx₀S
        refine hno_iso (layer (2 * k + 1) c₀) hx₀S (oddLayer k) (isOpen_oddLayer k) ?_
        ext z
        simp only [oddLayer, mem_inter_iff, mem_range, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c, rfl⟩, hzS⟩
          obtain ⟨_, hm⟩ := hS_fibre _ hzS; rw [(layer.inj hm).2]
        · rintro rfl; exact ⟨⟨c₀, rfl⟩, hx₀S⟩
      · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
        rw [heq] at hx₀S
        refine hno_iso (layer (2 * k + 2) c₀) hx₀S _ (isOpen_evenLayer_punctured k c₀) ?_
        ext z
        simp only [mem_inter_iff, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c, rfl⟩ | ⟨c, hcne, rfl | rfl⟩, hzS⟩
          · obtain ⟨_, hm⟩ := hS_fibre _ hzS; rw [(layer.inj hm).2]
          · obtain ⟨_, hm⟩ := hS_fibre _ hzS; exact (hcne (layer.inj hm).2).elim
          · obtain ⟨_, hm⟩ := hS_fibre _ hzS; exact (hcne (layer.inj hm).2).elim
        · rintro rfl; exact ⟨Or.inl ⟨c₀, rfl⟩, hx₀S⟩

/-- `UltrafilterCantorChain` is biconnected. -/
instance biconnectedSpace : BiconnectedSpace UltrafilterCantorChain where
  partition_subsingleton S T hS hT hdisj _ := by
    by_contra h
    push Not at h
    have hSm := nat_trace_mem_hyperfilter hS (not_subsingleton_iff.mpr h.1)
    have hTm := nat_trace_mem_hyperfilter hT (not_subsingleton_iff.mpr h.2)
    obtain ⟨k, hkS, hkT⟩ := Filter.nonempty_of_mem (Filter.inter_mem hSm hTm)
    exact Set.disjoint_left.mp hdisj hkS hkT

/-- `UltrafilterCantorChain` has no dispersion point: for any `p`, `range nat \ {p}` is an infinite
connected subset of `{p}ᶜ`. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterCantorChain := by
  intro ⟨p, hp⟩
  let A : Set UltrafilterCantorChain := {x | (∃ k : ℕ, x = nat k) ∧ x ≠ p}
  have hAsub : A ⊆ {p}ᶜ := fun _ hx ↦ hx.2
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, ⟨⟨k₁, rfl⟩, _⟩, hxU⟩ ⟨_, ⟨⟨k₂, rfl⟩, _⟩, hyV⟩
    have huU := hUo.1 ⟨k₁, hxU⟩
    have huV := hVo.1 ⟨k₂, hyV⟩
    have hne_p : {k : ℕ | nat k ≠ p} ∈ (hyperfilter ℕ : Filter ℕ) := by
      cases p with
      | nat m =>
        have hcof : ({k : ℕ | nat k ≠ nat m}ᶜ : Set ℕ).Finite := by
          refine (finite_singleton m).subset fun k hk ↦ ?_
          simp only [mem_compl_iff, mem_ofPred_eq, not_not, nat.injEq] at hk
          exact hk
        exact hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
      | infty => exact Filter.mem_of_superset Filter.univ_mem fun k _ h ↦ by cases h
      | layer _ _ => exact Filter.mem_of_superset Filter.univ_mem fun k _ h ↦ by cases h
    obtain ⟨k, ⟨hkU, hkV⟩, hkp⟩ :=
      Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem huU huV) hne_p)
    exact ⟨nat k, ⟨⟨k, rfl⟩, hkp⟩, hkU, hkV⟩
  have hAnt : ¬A.Subsingleton := by
    intro hs
    have hinf : ({k : ℕ | nat k ≠ p}).Infinite := by
      cases p with
      | nat m =>
        have heq : {k : ℕ | nat k ≠ nat m} = ({m}ᶜ : Set ℕ) := by ext k; simp
        rw [heq]; exact (finite_singleton m).infinite_compl
      | infty => exact infinite_univ.mono fun k _ h ↦ by cases h
      | layer _ _ => exact infinite_univ.mono fun k _ h ↦ by cases h
    obtain ⟨k₁, hk₁⟩ := hinf.nonempty
    obtain ⟨k₂, hk₂, hne⟩ := (hinf.sdiff (finite_singleton k₁)).nonempty
    exact hne (nat.inj (hs ⟨⟨k₂, rfl⟩, hk₂⟩ ⟨⟨k₁, rfl⟩, hk₁⟩))
  exact hAnt (hp A hAsub hApc)

/-- `UltrafilterCantorChain` is totally path disconnected, being T₁ and biconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace UltrafilterCantorChain :=
  totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace

/-- `UltrafilterCantorChain` is not locally connected: `oddLayer 0` is an open Cantor subspace. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UltrafilterCantorChain := by
  intro hLC
  let c₀ : ℕ → Bool := fun _ ↦ false
  obtain ⟨V, ⟨hVo, hc₀V, hVconn⟩, hVsub⟩ :=
    (hLC.open_connected_basis (layer 1 c₀)).mem_iff.mp
      ((isOpen_oddLayer 0).mem_nhds ⟨c₀, rfl⟩)
  obtain ⟨c₁, hc₁V, hc₁ne⟩ := cantor_exists_ne_of_isOpen_m009 (hVo.2.2.1 1) hc₀V
  obtain ⟨k, hk⟩ : ∃ k : ℕ, c₁ k ≠ c₀ k := by
    by_contra h; push Not at h; exact hc₁ne (funext h)
  let G : Set UltrafilterCantorChain := layer 1 '' {c : ℕ → Bool | c k = c₀ k}
  let H : Set UltrafilterCantorChain := layer 1 '' {c : ℕ → Bool | c k ≠ c₀ k}
  have hopen_sub : ∀ W : Set (ℕ → Bool), IsOpen W → IsOpen (layer 1 '' W) := by
    intro W hWo
    refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
      (fun _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega),
      (fun _ _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
    by_cases hm : m = 1
    · subst hm
      have heq : {c : ℕ → Bool | layer 1 c ∈ layer 1 '' W} = W := by ext c; simp
      rw [heq]; exact hWo
    · have heq : {c : ℕ → Bool | layer m c ∈ layer 1 '' W} = ∅ := by
        ext c
        simp only [mem_ofPred_eq, mem_image, layer.injEq, mem_empty_iff_false, iff_false,
          not_exists]
        intro _ h; exact hm h.2.1.symm
      rw [heq]; exact isOpen_empty
  have hGo : IsOpen G := hopen_sub _ (isOpen_coord_eq k (c₀ k))
  have hHo : IsOpen H := hopen_sub _ (isOpen_coord_ne k (c₀ k))
  have hcov : V ⊆ G ∪ H := fun x hxV ↦ by
    obtain ⟨c, rfl⟩ := hVsub hxV
    by_cases h : c k = c₀ k
    · exact Or.inl ⟨c, h, rfl⟩
    · exact Or.inr ⟨c, h, rfl⟩
  obtain ⟨x, -, ⟨c, hc1, rfl⟩, ⟨c', hc2, heq⟩⟩ := hVconn.isPreconnected G H hGo hHo hcov
    ⟨layer 1 c₀, hc₀V, c₀, rfl, rfl⟩ ⟨layer 1 c₁, hc₁V, c₁, hk, rfl⟩
  exact hc2 ((layer.inj heq).2 ▸ hc1)

end UltrafilterCantorChain

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.PositiveDispersionCantor
section _Consolidated_010

/-!
# A σ-locally compact space with a dispersion point that is not pseudocompact

The witness is the part of positive height of `CompactDispersionCantor`. Removing the apex leaves
a subspace of the totally disconnected complement of the apex. The sets of height at least
`1 / (n + 1)` are closed in the compact space `CompactDispersionCantor`, hence compact, and give
both σ-compactness and compact neighbourhoods. The reciprocal of the height is an unbounded
continuous function. Connectedness follows the proof for `CompactDispersionCantor`, restricted to
the slab of heights in `[h, 1]`: on a fixed vertical slice, the heights of the points on the two
sides of a separation form disjoint compact sets covering `[h, 1]`, so a side containing a point
of height `h` contains the apex.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

open CantorFiberSpace CompactDispersionCantor

/-- If two disjoint open sets of `CantorFiberSpace` cover the points of positive height, the one
containing a point `(x, y)` of positive height also contains `(x, cantorTop)`. -/
theorem cantorFiberTopOfOpenCover {U₁ U₂ : Set CantorFiberSpace} (h₁ : IsOpen U₁)
    (h₂ : IsOpen U₂) (hd : Disjoint U₁ U₂)
    (hcov : ∀ p : CantorFiberSpace, 0 < cantorToUnit p.snd → p ∈ U₁ ∪ U₂)
    {x y : ℕ → Bool} (hy : 0 < cantorToUnit y) (hxy : (⟨x, y⟩ : CantorFiberSpace) ∈ U₁) :
    (⟨x, cantorTop⟩ : CantorFiberSpace) ∈ U₁ := by
  set h := cantorToUnit y with hh
  let ι : (ℕ → Bool) → CantorFiberSpace := fun z ↦ ⟨x, z⟩
  have hι : Continuous ι := continuous_ofProd.comp (continuous_const.prodMk continuous_id)
  set T : Set (ℕ → Bool) := {z | h ≤ cantorToUnit z}
  have hT : IsClosed T := isClosed_le continuous_const continuous_cantorToUnit
  have hTY : ∀ z ∈ T, ι z ∈ U₁ ∪ U₂ := fun z hz ↦ hcov _ (hy.trans_le hz)
  have hS : ∀ {V W : Set CantorFiberSpace}, IsOpen W → Disjoint V W →
      (∀ z ∈ T, ι z ∈ V ∪ W) → IsClosed (T ∩ ι ⁻¹' V) := by
    intro V W hW hVW hTVW
    have heq : T ∩ ι ⁻¹' V = T ∩ (ι ⁻¹' W)ᶜ := by
      ext z
      constructor
      · rintro ⟨hz, h1⟩
        exact ⟨hz, fun h2 ↦ hVW.ne_of_mem h1 h2 rfl⟩
      · rintro ⟨hz, h2⟩
        exact ⟨hz, (hTVW z hz).resolve_right h2⟩
    rw [heq]
    exact hT.inter (hW.preimage hι).isClosed_compl
  have hS₁ : IsClosed (T ∩ ι ⁻¹' U₁) := hS h₂ hd hTY
  have hS₂ : IsClosed (T ∩ ι ⁻¹' U₂) := hS h₁ hd.symm fun z hz ↦ (hTY z hz).symm
  have hK₁ : IsClosed (cantorToUnit '' (T ∩ ι ⁻¹' U₁)) :=
    (hS₁.isCompact.image continuous_cantorToUnit).isClosed
  have hK₂ : IsClosed (cantorToUnit '' (T ∩ ι ⁻¹' U₂)) :=
    (hS₂.isCompact.image continuous_cantorToUnit).isClosed
  have hsep : ∀ y₁ ∈ T ∩ ι ⁻¹' U₁, ∀ y₂ ∈ T ∩ ι ⁻¹' U₂,
      cantorToUnit y₁ ≠ cantorToUnit y₂ := by
    intro y₁ hy₁ y₂ hy₂ heq
    obtain ⟨p, hp1, hp2⟩ := not_disjoint_open_of_height_eq heq h₁ h₂ hy₁.2 hy₂.2
    exact hd.ne_of_mem hp1 hp2 rfl
  have hh1 : h ≤ 1 := cantorToUnit_le_one y
  have hcovI : Icc h 1 ⊆ cantorToUnit '' (T ∩ ι ⁻¹' U₁) ∪ cantorToUnit '' (T ∩ ι ⁻¹' U₂) := by
    intro t ht
    obtain ⟨z, rfl⟩ : t ∈ range cantorToUnit :=
      range_cantorToUnit.symm ▸ ⟨hy.le.trans ht.1, ht.2⟩
    rcases hTY z ht.1 with h1 | h2
    · exact Or.inl ⟨z, ⟨ht.1, h1⟩, rfl⟩
    · exact Or.inr ⟨z, ⟨ht.1, h2⟩, rfl⟩
  have hdisj : Icc h 1 ∩ (cantorToUnit '' (T ∩ ι ⁻¹' U₁) ∩
      cantorToUnit '' (T ∩ ι ⁻¹' U₂)) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro t ⟨_, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, hyeq⟩⟩
    exact hsep y₁ hy₁ y₂ hy₂ hyeq.symm
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_Icc _ _ hK₁ hK₂ hcovI
      hdisj with hsub | hsub
  · obtain ⟨z, hz, hzg⟩ := hsub (right_mem_Icc.mpr hh1)
    rw [cantorToUnit_eq_one_iff.mp hzg] at hz
    exact hz.2
  · exfalso
    obtain ⟨y₂, hy₂, hyeq⟩ := hsub (left_mem_Icc.mpr hh1)
    exact hsep y ⟨show y ∈ T from hh.le, hxy⟩ y₂ hy₂ hyeq.symm

/-- The points of positive height of `CompactDispersionCantor`. -/
abbrev PositiveDispersionCantor : Type := {q : CompactDispersionCantor // 0 < height q}

namespace PositiveDispersionCantor

/-- The apex, of height `1`. -/
def top : PositiveDispersionCantor := ⟨apex, by rw [height_apex]; exact one_pos⟩

/-- The height of a point of `CompactDispersionCantor` given by a representative. -/
theorem heightMk (p : CantorFiberSpace) : height (mk p) = cantorToUnit p.snd := rfl

/-- A point of `CantorFiberSpace` at height `1` maps to the apex. -/
theorem mkTop (x : ℕ → Bool) : mk ⟨x, cantorTop⟩ = apex := (mk_eq_apex_iff _).mpr rfl

/-- If a relatively open set and its relative complement are described by open sets `O₁` and
`O₂`, a point of positive height lying in `O₁` has the apex in `O₁`. -/
theorem apexMem {U : Set PositiveDispersionCantor} {O₁ O₂ : Set CompactDispersionCantor}
    (hO₁ : IsOpen O₁) (hO₂ : IsOpen O₂) (hU₁ : Subtype.val ⁻¹' O₁ = U)
    (hU₂ : Subtype.val ⁻¹' O₂ = Uᶜ) {q : PositiveDispersionCantor} (hq : q ∈ U) :
    top ∈ U := by
  let V : Set CompactDispersionCantor → Set CantorFiberSpace :=
    fun O ↦ mk ⁻¹' O ∩ {p | 0 < cantorToUnit p.snd}
  have hV : ∀ {O}, IsOpen O → IsOpen (V O) := fun hO ↦
    (hO.preimage continuous_mk).inter
      (isOpen_lt continuous_const CantorFiberSpace.continuous_height)
  have hmem : ∀ {O} (p : CantorFiberSpace) (hp : 0 < cantorToUnit p.snd),
      p ∈ V O ↔ (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ Subtype.val ⁻¹' O :=
    fun p hp ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, hp⟩⟩
  have hd : Disjoint (V O₁) (V O₂) := by
    rw [Set.disjoint_left]
    rintro p ⟨h1, hp⟩ ⟨h2, -⟩
    have a : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ U := hU₁ ▸ h1
    have b : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ Uᶜ := hU₂ ▸ h2
    exact b a
  have hcov : ∀ p : CantorFiberSpace, 0 < cantorToUnit p.snd → p ∈ V O₁ ∪ V O₂ := by
    intro p hp
    by_cases h : (⟨mk p, hp⟩ : PositiveDispersionCantor) ∈ U
    · exact Or.inl ((hmem p hp).2 (hU₁ ▸ h))
    · exact Or.inr ((hmem p hp).2 (hU₂ ▸ h))
  obtain ⟨q', hq'⟩ := q
  obtain ⟨p, rfl⟩ := Quotient.exists_rep q'
  rw [← hU₁] at hq
  have hp : 0 < cantorToUnit p.snd := hq'
  have hpV : (⟨p.fst, p.snd⟩ : CantorFiberSpace) ∈ V O₁ := ⟨hq, hp⟩
  have htop := cantorFiberTopOfOpenCover (hV hO₁) (hV hO₂) hd hcov hp hpV
  have : top ∈ Subtype.val ⁻¹' O₁ := by
    change apex ∈ O₁
    rw [← mkTop p.fst]
    exact htop.1
  exact hU₁ ▸ this

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace PositiveDispersionCantor := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  obtain ⟨O₁, hO₁, hU₁⟩ := isOpen_induced_iff.1 hU.isOpen
  obtain ⟨O₂, hO₂, hU₂⟩ := isOpen_induced_iff.1 hU.isClosed.isOpen_compl
  by_cases ha : top ∈ U
  · right
    refine eq_univ_of_forall fun q ↦ ?_
    by_contra hq
    exact apexMem hO₂ hO₁ hU₂ (by rw [hU₁, compl_compl]) hq ha
  · left
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
    exact ha (apexMem hO₁ hO₂ hU₁ hU₂ hq)

/-- The apex is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint PositiveDispersionCantor where
  toPreconnectedSpace := preconnectedSpace
  exists_point := ⟨top, fun s hs hsc ↦ by
    have h1 : IsPreconnected (Subtype.val '' s) :=
      hsc.image _ continuous_subtypeVal.continuousOn
    have h2 : Subtype.val '' s ⊆ {apex}ᶜ := by
      rintro _ ⟨x, hx, rfl⟩ h
      exact hs hx (Subtype.ext h)
    have h3 := isTotallyDisconnected_compl_apex _ h2 h1
    intro a ha b hb
    exact Subtype.ext (h3 ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)⟩

/-- The points of height at least `c > 0` form a compact set. -/
theorem isCompactSlab {c : ℝ} (hc : 0 < c) :
    IsCompact {r : PositiveDispersionCantor | c ≤ height r.val} := by
  rw [Subtype.isCompact_iff]
  have heq : Subtype.val '' {r : PositiveDispersionCantor | c ≤ height r.val} =
      {q | c ≤ height q} := by
    ext q
    exact ⟨by rintro ⟨r, hr, rfl⟩; exact hr, fun h ↦ ⟨⟨q, hc.trans_le h⟩, h, rfl⟩⟩
  rw [heq]
  exact (isClosed_le continuous_const CompactDispersionCantor.continuous_height).isCompact

/-- The slabs of height at least `1 / (n + 1)` cover the space. -/
theorem sigmaCompactSpace : SigmaCompactSpace PositiveDispersionCantor := by
  refine ⟨⟨fun n ↦ {r : PositiveDispersionCantor | 1 / ((n : ℝ) + 1) ≤ height r.val},
    fun n ↦ isCompactSlab (by positivity), eq_univ_of_forall fun r ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt r.property
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- Slabs are compact neighbourhoods. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace PositiveDispersionCantor := by
  refine ⟨fun q ↦ ⟨_, isCompactSlab (half_pos q.property), Filter.mem_of_superset
    ((isOpen_lt continuous_const
      (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal)).mem_nhds
      (half_lt_self q.property)) fun r hr ↦ le_of_lt hr⟩⟩

/-- The reciprocal of the height is an unbounded continuous function. -/
theorem notPseudocompactSpace : ¬ PseudocompactSpace PositiveDispersionCantor := by
  rintro ⟨h⟩
  let f : C(PositiveDispersionCantor, ℝ) :=
    ⟨fun q ↦ (height q.val)⁻¹,
      (CompactDispersionCantor.continuous_height.comp continuous_subtypeVal).inv₀
      fun q ↦ q.property.ne'⟩
  obtain ⟨M, hM⟩ := (h f).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  obtain ⟨z, hz⟩ : 1 / ((n : ℝ) + 1) ∈ range cantorToUnit := by
    rw [range_cantorToUnit]
    refine ⟨hpos.le, ?_⟩
    rw [div_le_one (by positivity)]
    linarith [n.cast_nonneg (α := ℝ)]
  have hq : 0 < height (mk ⟨cantorBot, z⟩) := by rw [heightMk, hz]; exact hpos
  have := hM ⟨⟨mk ⟨cantorBot, z⟩, hq⟩, rfl⟩
  change (height (mk ⟨cantorBot, z⟩))⁻¹ ≤ M at this
  rw [heightMk, hz, one_div, inv_inv] at this
  linarith

end PositiveDispersionCantor

end TopologyByExample

end

end _Consolidated_010
