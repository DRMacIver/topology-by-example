/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.KThreeTight
import TopologyByExample.Theorems.PerfectDiagonal

/-!
# Separability of compact subsets is a three-space property under Martin's axiom

Under `MA(ℵ₁)` a compact Hausdorff space whose closed subspaces are separable is perfectly normal:
it has countable spread, so it is countably tight and hereditarily separable, and Szentmiklóssy's
theorem applies. Let `N` be a closed normal subgroup of a Hausdorff topological group `G` such that
all compact subsets of `N` and of `G/N` are separable, and let `K` be a compact subset of `G`. Then
the unit is a `G_δ`-point of the compact subsets of `N` and of `G/N`, hence of `K⁻¹K`. So `K` has a
`G_δ`-diagonal, and it is separable.

This gives a positive answer to both parts of Open Problem 9.10.2 of A. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, under `MA(ℵ₁)`. The three-space argument
for `G_δ`-points is standard.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MetrizableCompacta

/-- Under `MA(ℵ₁)` a compact Hausdorff space whose closed subspaces are separable is perfectly
normal. -/
private theorem perfectlyNormal (hMA : SetTheory.MartinsAxiomKappa ℵ₁) {X : Type}
    [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ∀ A : Set X, SeparableSpace (closure A)) : PerfectlyNormalSpace X := by
  have h1 : CountableSpread X := by
    refine ⟨fun D hD ↦ ?_⟩
    have := h D
    obtain ⟨c, hc, hd⟩ := exists_countable_dense (closure D)
    refine (hc.image Subtype.val).mono fun x hx ↦ ?_
    have : DiscreteTopology D := isDiscrete_iff_discreteTopology.1 hD
    obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 (isOpen_discrete {(⟨x, hx⟩ : D)})
    have hxU : x ∈ U := by
      have : (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' U := hUx ▸ mem_singleton _
      exact this
    have h2 : U ∩ closure D ⊆ {x} := by
      refine hU.inter_closure.trans (closure_minimal ?_ isClosed_singleton)
      intro y hy
      have : (⟨y, hy.2⟩ : D) ∈ Subtype.val ⁻¹' U := hy.1
      rw [hUx] at this
      exact congrArg Subtype.val this
    obtain ⟨y, hyU, hyc⟩ := hd.inter_open_nonempty _ (hU.preimage continuous_subtypeVal)
      ⟨⟨x, subset_closure hx⟩, hxU⟩
    exact ⟨y, hyc, h2 ⟨hyU, y.property⟩⟩
  have : CompactTests.KOneHausdorff X := CompactTests.t2_k1h
  have : CompactTests.KThree X := CompactTests.one_three
  have := CompactTests.tight_of_three_countableSpread (X := X)
  have := hereditarilySeparableSpace_of_separableSpace_closure h
  exact CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA

/-- In a space whose compact subsets are separable, the points of compact subsets are
`G_δ`-points. -/
private theorem exists_seq (hMA : SetTheory.MartinsAxiomKappa ℵ₁) {Y : Type} [TopologicalSpace Y]
    [T2Space Y] (h : ∀ K : Set Y, IsCompact K → SeparableSpace K) {L : Set Y} (hL : IsCompact L)
    (y : Y) : ∃ O : ℕ → Set Y, (∀ n, IsOpen (O n)) ∧ (∀ n, y ∈ O n) ∧ L ∩ ⋂ n, O n ⊆ {y} := by
  by_cases hy : y ∈ L
  · have : CompactSpace L := isCompact_iff_compactSpace.1 hL
    have : PerfectlyNormalSpace L := perfectlyNormal hMA fun A ↦ by
      have h1 : IsCompact (Subtype.val '' closure A) :=
        isClosed_closure.isCompact.image continuous_subtypeVal
      have := h _ h1
      let e : closure A ≃ₜ Subtype.val '' closure A := IsEmbedding.subtypeVal.homeomorphImage _
      exact e.symm.surjective.denseRange.separableSpace e.symm.continuous
    obtain ⟨V, hV, hVy⟩ := (isClosed_singleton (x := (⟨y, hy⟩ : L))).isGδ.eq_iInter_nat
    choose O hO hOV using fun n ↦ isOpen_induced_iff.1 (hV n)
    have h2 (z : L) : z ∈ ⋂ n, V n ↔ z.val ∈ ⋂ n, O n := by
      simp only [mem_iInter, ← hOV, mem_preimage]
    refine ⟨O, hO, mem_iInter.1 ((h2 ⟨y, hy⟩).1 (hVy ▸ mem_singleton _)), fun z hz ↦ ?_⟩
    have h3 := (h2 ⟨z, hz.1⟩).2 hz.2
    rw [← hVy] at h3
    exact congrArg Subtype.val h3
  · exact ⟨fun _ ↦ Lᶜ, fun _ ↦ hL.isClosed.isOpen_compl, fun _ ↦ hy,
      fun z hz ↦ (mem_iInter.1 hz.2 0 hz.1).elim⟩

/-- Under `MA(ℵ₁)` separability of all compact subsets is a three-space property of Hausdorff
topological groups. -/
public theorem op2822_of_ma (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ArhangelskiiTkachenkoGroups2.ThreeSpacePropertyCompactSubsetsSeparable := by
  intro G Q _ _ _ _ N q hG hG2 hN _ ⟨_, hQ2, hq, _, _, hqN⟩ hsN hsQ K hK
  have hL : IsCompact ((fun p : G × G ↦ p.1⁻¹ * p.2) '' K ×ˢ K) :=
    (hK.prod hK).image (by fun_prop)
  set L : Set G := (fun p : G × G ↦ p.1⁻¹ * p.2) '' K ×ˢ K
  obtain ⟨O, hO, hO1, hOs⟩ := exists_seq hMA hsQ (hL.image hq) 1
  obtain ⟨V, hV, hV1, hVs⟩ := exists_seq hMA hsN
    (hN.isClosedEmbedding_subtypeVal.isCompact_preimage hL) ⟨1, N.one_mem⟩
  choose U hU hUV using fun n ↦ isOpen_induced_iff.1 (hV n)
  have hU1 (n) : (1 : G) ∈ U n := by
    have := hV1 n
    rw [← hUV] at this
    exact this
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let W (n : ℕ) : Set (K × K) := {p | p.1.val⁻¹ * p.2.val ∈ q ⁻¹' O n ∩ U n}
  have hW (n) : IsOpen (W n) := (((hO n).preimage hq).inter (hU n)).preimage (by fun_prop)
  have hd : diagonal K = ⋂ n, W n := by
    ext ⟨x, y⟩
    simp only [mem_iInter, mem_diagonal_iff]
    constructor
    · rintro rfl n
      change x.val⁻¹ * x.val ∈ q ⁻¹' O n ∩ U n
      rw [inv_mul_cancel]
      exact ⟨by rw [mem_preimage, map_one]; exact hO1 n, hU1 n⟩
    · intro h
      have hz : x.val⁻¹ * y.val ∈ L := ⟨(x.val, y.val), ⟨x.property, y.property⟩, rfl⟩
      have h1 : q (x.val⁻¹ * y.val) = 1 :=
        hOs ⟨mem_image_of_mem q hz, mem_iInter.2 fun n ↦ (h n).1⟩
      have h2 : (⟨x.val⁻¹ * y.val, (hqN _).1 h1⟩ : (N : Set G)) ∈ ({⟨1, N.one_mem⟩} : Set _) :=
        hVs ⟨hz, mem_iInter.2 fun n ↦ by rw [← hUV]; exact (h n).2⟩
      exact Subtype.ext (inv_mul_eq_one.1 (congrArg Subtype.val h2))
  have hg : IsGδ (diagonal K) := by
    rw [hd]
    exact .iInter_of_isOpen hW
  have := GDeltaSpace.network_of_sigmaCompact_diagonal hg
  have := CountableNetwork.hereditarilySeparable (X := K)
  exact CompactHausdorff.hereditarilySeparable_separable

/-- Under `MA(ℵ₁)`, if all compact subsets of a closed normal subgroup and of the quotient are
separable, all compact subsets of the group have countable cellularity. -/
public theorem op3573_of_ma (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ArhangelskiiTkachenkoGroups2.ThreeSpacePropertyCompactSubsetsCountableCellularity := by
  intro G Q _ _ _ _ N q h1 h2 h3 h4 h5 h6 h7 K hK
  have := op2822_of_ma hMA G Q N q h1 h2 h3 h4 h5 h6 h7 K hK
  exact Solutions.TbeOp1917.topCellularity_le_aleph0 K

end TopologyByExample.OpenProblems.Resolved.MetrizableCompacta
