/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemProfile
public import TopologyByExample.Spaces.LadderSystemMaximalChoice
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.StationaryPsi
public import TopologyByExample.Theorems.Pracompactness
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A ladder space of finite rank which is not countably metacompact

Take a maximal almost disjoint family of strictly increasing ω-sequences
of countable ordinals. A stationary colouring at the suprema witnesses
the failure of countable metacompactness. Its one-point compactification
is a compact Hausdorff space of finite rank without the Δ-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StationaryLadders

open StationaryPsi LadderSystems LadderSystems.Data LadderSystems.Data.Space

/-- A strictly increasing sequence of countable ordinals. -/
abbrev Ladder := ℕ ↪o OmegaOne

/-- A maximal almost disjoint family of increasing ladders meets every infinite
set of nodes infinitely often on one of the ladders. -/
theorem exists_system :
    ∃ S : Set Ladder, S.Pairwise (fun u v ↦ (range u ∩ range v).Finite) ∧
      ∀ B : Set OmegaOne, B.Infinite → ∃ u ∈ S, (B ∩ range u).Infinite := by
  let R (u v : Ladder) := (range u ∩ range v).Finite
  obtain ⟨S, hp, hm⟩ := zorn_subset {S : Set Ladder | S.Pairwise R} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro u ⟨A, hA, hu⟩ v ⟨B, hB, hv⟩ hne
    rcases hchain.total hA hB with hab | hba
    · exact hc hB (hab hu) hv hne
    exact hc hA hu (hba hv) hne)
  refine ⟨S, hp, fun B hb ↦ ?_⟩
  let t : ℕ ↪ OmegaOne := (hb.natEmbedding B).trans (Function.Embedding.subtype _)
  obtain ⟨g, hg⟩ := (wellQuasiOrdered_le (α := OmegaOne)).exists_monotone_subseq t
  have hs : StrictMono (t ∘ g) := by
    intro i j hij
    exact lt_of_le_of_ne (hg i j hij.le)
      (fun he ↦ hij.ne (g.injective (t.injective he)))
  let u : Ladder := OrderEmbedding.ofStrictMono _ hs
  have hu : range u ⊆ B := range_subset_iff.mpr fun n ↦ (hb.natEmbedding B (g n)).property
  by_contra! hf
  have ha (v) (hv : v ∈ S) : R u v := (hf v hv).subset (inter_subset_inter_left _ hu)
  have hS : (insert u S).Pairwise R := by
    rintro v (rfl | hv) w (rfl | hw) hne
    · exact (hne rfl).elim
    · exact ha w hw
    · unfold R
      rw [inter_comm]
      exact ha v hv
    exact hp hv hw hne
  have hmem : u ∈ S := hm hS (subset_insert _ _) (mem_insert _ _)
  exact infinite_range_of_injective u.injective
    ((hf u hmem).subset fun _ h ↦ ⟨hu h, h⟩)

/-- The tips are indexed by a maximal family of increasing ladders. -/
abbrev Tip := exists_system.choose

/-- The selected ladders form an almost disjoint system. -/
def system : Data Tip OmegaOne where
  s i := i.val
  inj i := i.val.injective
  apart {i j} h := by
    have hf := exists_system.choose_spec.1 i.property j.property (mt Subtype.ext h)
    obtain ⟨k, hk⟩ := (hf.preimage i.val.injective.injOn).bddAbove
    exact ⟨k + 1, fun n hn he ↦ Nat.not_succ_le_self k
      (hn.trans (hk (show i.val n ∈ range i.val ∩ range j.val from ⟨mem_range_self _, he⟩)))⟩

/-- Every infinite set of nodes meets some ladder infinitely often. -/
theorem maximal : system.Maximal := by
  intro B hb
  obtain ⟨u, hu, hi⟩ := exists_system.choose_spec.2 B hb
  exact ⟨⟨u, hu⟩, hi⟩

/-- The ladder space before adding a point at infinity. -/
abbrev Ground := system.Space

/-- A ladder space has a Hausdorff topology. -/
theorem hausdorff : T2Space Ground := system.t2

/-- The ground space has distinct nodes. -/
theorem nontrivial : Nontrivial Ground := by
  obtain ⟨u, v, huv⟩ := exists_pair_ne OmegaOne
  exact ⟨node u, node v, fun he ↦ huv (node.inj he)⟩

/-- Nodes are isolated, and the tips are discrete in the remainder. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace Ground := by
  let D := cbDerivedSet (univ : Set Ground)
  have hn (u : OmegaOne) : node u ∉ D := by
    intro h
    obtain ⟨_, h1, _, h2⟩ := mem_closure_iff.mp h.2 _ (system.isOpen_node u) rfl
    exact h2 h1
  refine ⟨2, eq_empty_of_forall_notMem ?_⟩
  rintro (i | u) h
  · change tip i ∈ cbDerivedSet D at h
    obtain ⟨p, hp, hd, hne⟩ := mem_closure_iff.mp h.2 _ (system.isOpen_basic i 0) rfl
    cases p with
    | tip j => exact hne (congrArg tip (tip_mem_basic.mp hp))
    | node u => exact hn u hd
  exact hn u h.1

private def rank (i : Tip) : ℕ := colour (⨆ n, system.s i n)

/-- The colour classes cannot be separated by decreasing open expansions. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Ground := by
  intro _
  let F (n : ℕ) : Set Ground := tip '' {i : Tip | n < rank i}
  have hf (n : ℕ) : IsClosed (F n) := isClosed_of_subset_discrete_closed
    (image_subset_range _ _) system.isDiscrete_tips system.isClosed_tips
  have ha : Antitone F := fun _ _ h ↦ image_mono fun _ hi ↦ lt_of_le_of_lt h hi
  have he : (⋂ n, F n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨j, hj, he⟩ := mem_iInter.mp hx (rank i)
    obtain rfl := tip.inj he
    exact lt_irrefl (rank j) hj
  obtain ⟨V, ho, hs, hv⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf ha he
  let B (k : ℕ) := {u : OmegaOne | node u ∉ V k}
  have hun : (⋃ k, B k) = univ := eq_univ_of_forall fun u ↦ by
    by_contra h
    exact (hv.subset (mem_iInter.mpr fun k ↦ by_contra fun he' ↦
      h (mem_iUnion.mpr ⟨k, he'⟩)) : node u ∈ (∅ : Set Ground))
  obtain ⟨k, hk⟩ : ∃ k, ¬(B k).Countable := by
    by_contra! h
    exact not_countable_univ (α := OmegaOne) (hun ▸ countable_iUnion h)
  obtain ⟨δ, hδ, s, hsm, hb, hl⟩ := existsLadderIn hk (statTStationary k)
  obtain ⟨i, hi⟩ := maximal _ (infinite_range_of_injective hsm.injective)
  have hδ' : δ = ⨆ n, system.s i n := by
    have hm : StrictMono (system.s i) := i.val.strictMono
    exact by_contra fun h ↦ hi (finiteInterOfLadder hl (isLadderRange hm.monotone
      (fun n ↦ ⟨n + 1, hm (Nat.lt_succ_self n)⟩)) h)
  have hr : k < rank i := by rw [rank, ← hδ', colourEq hδ]; exact Nat.lt_succ_self _
  obtain ⟨m, hm⟩ := basic_of_open (ho k) (hs k ⟨i, hr, rfl⟩)
  apply hi
  refine ((finite_Iio m).image (system.s i)).subset ?_
  rintro _ ⟨⟨a, ha⟩, n, rfl⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun h ↦ ?_), rfl⟩
  exact hb a (hm (node_mem_basic.mpr ⟨n, h, ha.symm⟩))

/-- The uncountable family of open singleton nodes witnesses the failure of ccc. -/
theorem not_ccc :
    ¬ ∀ T : Set (Set Ground), (∀ U ∈ T, IsOpen U ∧ U.Nonempty) →
      T.PairwiseDisjoint id → T.Countable := system.not_ccc not_countable

/-- Sequences of nodes always have a cluster point. -/
theorem countablyPracompact : CountablyPracompactSpace Ground := by
  refine ⟨_, system.dense_nodes, fun u hu ↦ ?_⟩
  choose f hf using hu
  by_cases hfin : (range f).Finite
  · have hc : IsCompact ((node : OmegaOne → Ground) '' range f) :=
      (hfin.image _).isCompact
    obtain ⟨x, _, hx⟩ := hc.isCountablyCompact.seq_clusterPt u
      (.of_forall fun n ↦ ⟨_, mem_range_self n, hf n⟩)
    exact ⟨x, hx⟩
  obtain ⟨i, hi⟩ := maximal _ hfin
  refine ⟨tip i, mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
  obtain ⟨m, _, hm⟩ := (system.cell_basis (tip i)).mem_iff.mp hU
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  apply hi
  refine (((finite_Iio N).image f).union ((finite_Iio m).image (system.s i))).subset ?_
  rintro _ ⟨⟨n, rfl⟩, k, hk⟩
  by_cases hn : n < N
  · exact Or.inl ⟨n, hn, rfl⟩
  by_cases hkm : k < m
  · exact Or.inr ⟨k, hkm, hk⟩
  apply (hN n (not_lt.mp hn)).elim
  rw [← hf n]
  exact hm (node_mem_basic.mpr ⟨k, not_lt.mp hkm, hk⟩)

end TopologyByExample.StationaryLadders
