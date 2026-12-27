/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphEquivalence
public import TopologyByExample.Spaces.MooreGraphBranchProfile
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.MooreGraphStationaryProfile
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Spaces.MooreGraphSquareProfile
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Reflection of separation and metrizability

The universal reflection questions are equivalent in ZFC. Their
common negation and the failure of weak reflection both follow from
the closure-free square principle on ω₂. A split coherent graph
separates stationary subfamilies in ZFC. A branch graph is perfectly
normal under Martin's axiom at ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MooreGraphSolution

open Set Topology TopologicalSpace Cardinal
open SetTheoreticFlagship CardinalInvariantsAndPartitions EncyclopediaAndHandbook
open Opit1SetTheoretic MooreGraphs SquareSequence

private theorem cwh_iff (X : Type) [TopologicalSpace X] :
    IsCollectionwiseHausdorff X ↔ CollectionwiseHausdorffSpace X := by
  constructor
  · intro h
    refine ⟨fun D hc hd ↦ ?_⟩
    obtain ⟨U, hu, hp⟩ := h D hc hd
    exact ⟨U, fun i ↦ (hu i).1, fun i ↦ (hu i).2, hp⟩
  intro h D hc hd
  obtain ⟨U, hu, hx, hp⟩ := h.expand D hc hd
  exact ⟨U, fun i ↦ ⟨hu i, hx i⟩, hp⟩

private theorem moore_iff (X : Type) [TopologicalSpace X] :
    IsMooreSpace X ↔ Develop.Moore X := by
  constructor
  · rintro ⟨hr, ht, G, hg, hb⟩
    have hc (n : ℕ) (x : X) : ∃ U ∈ G n, x ∈ U :=
      mem_sUnion.mp ((hg n).2.symm ▸ mem_univ x)
    choose U hu hx using hc
    refine ⟨⟨hr, inferInstance⟩, ⟨U, fun n x ↦ ⟨(hg n).1 _ (hu n x), hx n x⟩, ?_⟩⟩
    intro x V hv
    obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp hv
    obtain ⟨n, hn⟩ := hb x W ho hw
    exact ⟨n, fun y hy _ h ↦ hW (hn (mem_sUnion.mpr ⟨_, ⟨hu n y, hy⟩, h⟩))⟩
  rintro ⟨⟨hr, ht⟩, ⟨V, hv, hs⟩⟩
  refine ⟨hr, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hv n p).1
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.mpr ⟨_, mem_range_self p, (hv n p).2⟩
  intro p U hu hp
  obtain ⟨n, hn⟩ := hs p U (hu.mem_nhds hp)
  refine ⟨n, ?_⟩
  rintro q ⟨W, ⟨⟨x, rfl⟩, hx⟩, hq⟩
  exact hn x hx hq

private theorem reflection_iff : FleissnerAlephOneCwhReflection ↔ Reflection ℵ₁ := by
  exact ⟨fun h X t ht hf hs ↦ (cwh_iff X).mp (h X ht hf hs),
    fun h X t ht hf hs ↦ (cwh_iff X).mpr (h X hs)⟩

/-- Hamburger's question is equivalent to Fleissner's. -/
theorem op0131_iff_op0098 :
    HamburgerMetrizabilityReflection ↔ FleissnerAlephOneCwhReflection :=
  (firstMetricReflection_iff aleph0_lt_aleph_one.le).trans reflection_iff.symm

/-- The countably tight variant is equivalent as well. -/
theorem op2947_iff_op0098 :
    CountablyTightMetrizabilityReflection ↔ FleissnerAlephOneCwhReflection :=
  (tightMetricReflection_iff aleph0_lt_aleph_one.le).trans reflection_iff.symm

/-- Moore spaces already witness failure of the separation principle. -/
theorem op2552_iff_not_op0098 :
    ZfcOmegaOneCwhNonCwhMooreSpace ↔ ¬FleissnerAlephOneCwhReflection := by
  rw [reflection_iff, ← mooreFailure_iff aleph0_lt_aleph_one.le]
  exact ⟨fun ⟨X, t, hm, hn, hs⟩ ↦
    ⟨X, t, (moore_iff X).mp hm, mt (cwh_iff X).mpr hn, hs⟩,
    fun ⟨X, t, hm, hn, hs⟩ ↦ ⟨X, t, (moore_iff X).mpr hm, mt (cwh_iff X).mp hn, hs⟩⟩

/-- The walk graph gives a counterexample under square. -/
theorem op0098 (h : SquareOmegaOne) : ¬FleissnerAlephOneCwhReflection := by
  obtain ⟨_, hc⟩ := h
  have := (Walks.graph hc).t2
  have := (Walks.graph hc).firstCountable
  exact fun hn ↦ Walks.not_collectionwiseHausdorff hc
    (reflection_iff.mp hn _ (Walks.expandsUpTo hc))

/-- No subset of the full cardinality of the vertices can be separated.
This gives the negative consistency direction of Tall's weak reflection question. -/
theorem op3682 (h : SquareOmegaOne) : ¬TallFirstCountableWeaklyAlephOneCwhReflection := by
  obtain ⟨_, hc⟩ := h
  let A := Walks.graph hc
  intro hn
  have hlarge : (ℵ₁ : Cardinal.{0}) < Cardinal.aleph 2 := by
    rw [aleph_two_eq_succ_aleph_one]
    exact Order.lt_succ _
  obtain ⟨D, hd, he, hm, hf⟩ := Walks.weak_failure hc
  have hi : D.Infinite := Set.infinite_coe_iff.mp (aleph0_le_mk_iff.mp
    ((aleph0_lt_aleph_one.trans hlarge).le.trans_eq hm.symm))
  obtain ⟨E, hs, hp, hex⟩ := hn A.Space A.t2 A.firstCountable
    (fun Y hy hz hy' ↦ ⟨Y, Subset.rfl, hy', Walks.expandsUpTo hc Y hy hz hy'.le⟩)
    D hd he hi
  exact hlarge.not_ge ((hp.trans hm).symm.le.trans (hf E hs hex))

private theorem club_iff {C : Set OrdinalCombinatorics.OmegaOne} :
    IsClub C ↔
      (∀ α, (∃ β, β < α) → (∀ β < α, ∃ γ ∈ C, β < γ ∧ γ < α) → α ∈ C) ∧
      ∀ α, ∃ β ∈ C, α ≤ β := by
  constructor
  · intro h
    refine ⟨fun α h₀ hu ↦ ?_, h.isCofinal⟩
    obtain ⟨β, hβ⟩ := h₀
    obtain ⟨γ, hc, _, hγ⟩ := hu β hβ
    refine h.isLUB_mem (t := C ∩ Iio α) inter_subset_left ⟨γ, hc, hγ⟩
      ⟨fun _ h ↦ le_of_lt h.2, ?_⟩
    intro b hb
    by_contra! ht
    obtain ⟨g, hg, hbg, hga⟩ := hu b ht
    exact hbg.not_ge (hb ⟨hg, hga⟩)
  rintro ⟨hc, hu⟩
  refine ⟨?_, hu⟩
  intro S hs hn _ α ha
  by_cases h : α ∈ C
  · exact h
  have hlt (b) (hb : b ∈ S) : b < α :=
    lt_of_le_of_ne (ha.1 hb) (ne_of_mem_of_not_mem (hs hb) h)
  obtain ⟨b, hb⟩ := hn
  refine hc α ⟨b, hlt _ hb⟩ fun β hβ ↦ ?_
  by_contra! ht
  exact hβ.not_ge (ha.2 (show β ∈ upperBounds S from fun x hx ↦
    le_of_not_gt fun he ↦ (hlt x hx).not_ge (ht x (hs hx) he)))

/-- The two colours of the split coherent graph witness the required
stationary separation property in ZFC. -/
theorem op3411 : Opit2Ch18To37.TallStationarilyAlephOneCwhNotAlephOneCwh := by
  let A := Coherent.graph.split
  obtain ⟨hc, hd, hm, he⟩ := Coherent.split_vertices
  refine ⟨A.Space, inferInstance, A.t2, A.firstCountable, ?_,
    A.vertices, hc, hd, hm, fun U hu hp ↦ he ⟨U, hu, hp⟩⟩
  intro x hx _ _ S hs
  have hs' : IsStationary S := fun C h ↦ hs C (club_iff.mp h).1 (club_iff.mp h).2
  obtain ⟨T, ht, hs, hex⟩ := Coherent.graph.split_bipartite.stationary x hx S hs'
  exact ⟨T, ht, fun _ h₁ h₂ ↦ hs (club_iff.mpr ⟨h₁, h₂⟩), hex⟩

private theorem cwn_of_disjoint {X : Type} [TopologicalSpace X] (h : IsCollectionwiseNormal X) :
    CollectionwiseNormalSpace X := by
  refine ⟨fun S hc hd ↦ ?_⟩
  obtain ⟨U, hu, hv⟩ := h S (fun p ↦ p.val) (fun p ↦ hc _ p.property) hd
  exact ⟨U, fun p ↦ (hu p).1, fun p ↦ (hu p).2, hv⟩

/-- The perfectly normal graph of the tips has a point-countable basis but
fails even collectionwise Hausdorffness. -/
theorem op0365 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬PearlTopologyProceedings1.PearlClassic2PerfectlyNormalPcbIsCwn := by
  obtain ⟨_, hp, _, _, hc, _, hb⟩ := Branches.example_of_ma h
  intro hn
  have := cwn_of_disjoint (hn _ hp inferInstance hb)
  exact hc collectionwiseHausdorff_of_collectionwise

/-- The same graph supplies the consequent without using the premise. -/
theorem op0758 (h : SetTheory.MartinsAxiomKappa ℵ₁) : TallNormalMooreMetacompactReduction := by
  obtain ⟨_, hp, hm, hc, _, hn, _⟩ := Branches.example_of_ma h
  intro _
  exact ⟨_, inferInstance, (moore_iff _).mpr hm, hp.toNormalSpace, hc, hn⟩

/-- Any failure of the metacompact reduction gives a perfectly normal
collectionwise Hausdorff space which is not collectionwise normal. -/
theorem op0964_of_not_op0758 (h : ¬TallNormalMooreMetacompactReduction) :
    PearlTopologyProceedings1.PearlE09PerfectlyNormalCwhNonCwnZfc := by
  by_contra he
  apply h
  rintro ⟨X, t, hm, hn, hx⟩
  have := (moore_iff X).mp hm
  rcases normal_moore_alternative hx with ⟨V, A, hp, hM, hc, hbad⟩ | ⟨hp, hc, hbad⟩
  · exact ⟨_, inferInstance, (moore_iff _).mpr hM, hp.toNormalSpace, hc, hbad⟩
  have := this.out.1.2
  exact (he ⟨X, t, hp, inferInstance, (cwh_iff X).mpr hc,
    mt cwn_of_disjoint hbad⟩).elim

end TopologyByExample.OpenProblems.Resolved.MooreGraphSolution
