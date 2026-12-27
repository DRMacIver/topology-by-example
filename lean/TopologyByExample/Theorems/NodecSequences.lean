/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecUniqueLimits
public import TopologyByExample.Theorems.Compactness
import Mathlib.Tactic.TypeStar

/-!
# Sequences in nodec spaces

A sequence with no convergent subsequence in a countably compact nodec
space would produce a sequence of distinct closed nonisolated cluster
points, each with a neighbourhood missing all subsequent points. Such a
sequence would give an infinite closed discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private def visits (u : ℕ → X) (S : Set ℕ) (x : X) : Prop :=
  ∀ U, IsOpen U → x ∈ U → {n | n ∈ S ∧ u n ∈ U}.Infinite

private def misses (u : ℕ → X) : Prop :=
  ∀ (x : X) (S : Set ℕ), S.Infinite →
    ∃ U, IsOpen U ∧ x ∈ U ∧ {n | n ∈ S ∧ u n ∉ U}.Infinite

private theorem visits_some [CountablyCompactSpace X] (u : ℕ → X) {S : Set ℕ}
    (hs : S.Infinite) : ∃ x, visits u S x := by
  obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.mpr hs)
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt (u ∘ φ)
    (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, fun U hu hxu ↦ ?_⟩
  have hi := Nat.frequently_atTop_iff_infinite.mp
    (mapClusterPt_iff_frequently.mp hx U (hu.mem_nhds hxu))
  refine (hi.image hφ.injective.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hφs n, hn⟩

private theorem interior_singleton (h : NodecSpace X) {x : X}
    (hx : ¬ IsClosed ({x} : Set X)) : x ∈ interior (closure ({x} : Set X)) := by
  rw [mem_interior_iff_mem_nhds]
  by_contra hn
  exact hx (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by
    rintro _ rfl
    exact hn)))

private theorem visits_closed [CountablyCompactSpace X] (h : NodecSpace X) {u : ℕ → X}
    (hm : misses u) (S : Set ℕ) (hs : S.Infinite) :
    ∃ x, IsClosed ({x} : Set X) ∧ visits u S x := by
  obtain ⟨x, hx⟩ := visits_some u hs
  by_cases hc : IsClosed ({x} : Set X)
  · exact ⟨x, hc, hx⟩
  obtain ⟨U, hu, hxu, hi⟩ := hm x _ (hx _ isOpen_interior (h.interior_singleton hc))
  obtain ⟨n, ⟨_, hn⟩, hnu⟩ := hi.nonempty
  have he : x ⤳ u n := specializes_iff_mem_closure.mpr (interior_subset hn)
  refine ⟨u n, ?_, fun V hv hnv ↦ hx V hv (he.mem_open hv hnv)⟩
  by_contra hn'
  have hxy : u n ⤳ x := specializes_iff_mem_closure.mpr
    (interior_subset (he.mem_open isOpen_interior (h.interior_singleton hn')))
  exact hnu (hxy.mem_open hu hxu)

private theorem visits_not_isolated {u : ℕ → X} (hm : misses u) {S : Set ℕ} {x : X}
    (hx : visits u S x) : ¬ IsOpen ({x} : Set X) := by
  intro ho
  obtain ⟨_, _, hxv, hi⟩ := hm x _ (hx _ ho (mem_singleton x))
  obtain ⟨n, ⟨_, hn⟩, hnv⟩ := hi.nonempty
  exact hnv ((mem_singleton_iff.mp hn).symm ▸ hxv)

private theorem closed_discrete_of_closed_points (h : NodecSpace X) {D : Set X}
    (hd : IsDiscrete D) (hc : ∀ x ∈ D, IsClosed ({x} : Set X))
    (hi : ∀ x ∈ D, ¬ IsOpen ({x} : Set X)) : IsClosed D := by
  refine h _ (isNowhereDense_iff_forall_notMem_nhds.mpr fun x hx hn ↦ hi x hx ?_)
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hux : x ∈ U := (show x ∈ U ∩ D from he.symm ▸ mem_singleton x).1
  have hcl : closure ({x} : Set X) ∈ 𝓝 x := by
    rw [← he]
    exact mem_of_superset (inter_mem (hu.mem_nhds hux) hn) hu.inter_closure
  rw [(hc x hx).closure_eq] at hcl
  exact isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hcl)

private theorem no_misses [CountablyCompactSpace X] (h : NodecSpace X)
    {u : ℕ → X} (hm : misses u) : False := by
  have : Nonempty X := ⟨u 0⟩
  choose! p hc hp using h.visits_closed hm
  choose! U ho hu hi using (fun (S : Set ℕ) (hs : S.Infinite) ↦ hm (p S) S hs)
  let S : ℕ → Set ℕ :=
    Nat.rec univ (fun _ s ↦ {n | n ∈ s ∧ u n ∉ U s})
  have hs (k : ℕ) : (S k).Infinite := by
    induction k with
    | zero => exact infinite_univ
    | succ k ih => exact hi _ ih
  have ha : Antitone S := antitone_nat_of_succ_le fun _ _ hn ↦ hn.1
  let a : ℕ → X := fun k ↦ p (S k)
  have hne {i j : ℕ} (hij : i < j) : a j ∉ U (S i) := by
    intro hh
    obtain ⟨n, hn, hnu⟩ := (hp _ (hs j) _ (ho _ (hs i)) hh).nonempty
    have hn' : n ∈ S (i + 1) := ha hij hn
    exact hn'.2 hnu
  have hai : Function.Injective a := by
    intro i j he
    rcases lt_trichotomy i j with hij | hij | hji
    · exact (hne hij (he ▸ (show a i ∈ U (S i) from hu _ (hs i)))).elim
    · exact hij
    exact (hne hji (he.symm ▸ (show a j ∈ U (S j) from hu _ (hs j)))).elim
  have hd : IsDiscrete (range a) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨i, rfl⟩
    let F := ⋃ j ∈ Iio i, ({a j} : Set X)
    have hf : IsClosed F := (finite_Iio i).isClosed_biUnion fun j _ ↦ hc _ (hs j)
    refine ⟨U (S i) \ F, (ho _ (hs i)).sdiff hf, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨⟨hj, hjf⟩, j, rfl⟩
      rcases lt_trichotomy j i with hji | hji | hij
      · exact (hjf (mem_iUnion₂.mpr ⟨j, hji, rfl⟩)).elim
      · rw [hji]
        rfl
      exact (hne hij hj).elim
    rintro _ rfl
    refine ⟨⟨hu _ (hs i), ?_⟩, mem_range_self _⟩
    intro hh
    obtain ⟨j, hji, he⟩ := mem_iUnion₂.mp hh
    exact (ne_of_lt hji) (hai he.symm)
  have hcl : IsClosed (range a) := by
    refine h.closed_discrete_of_closed_points hd ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact hc _ (hs i)
    rintro _ ⟨i, rfl⟩
    exact visits_not_isolated hm (hp _ (hs i))
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) (infinite_range_of_injective hai)
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hcl, hd⟩ x hx

/-- Every countably compact nodec space is sequentially compact. -/
theorem seqCompact [CountablyCompactSpace X] (h : NodecSpace X) : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  by_contra! hno
  refine h.no_misses (u := u) fun x S hs ↦ ?_
  by_contra! hm
  obtain ⟨φ, hφ, ht⟩ := exists_strictMono_tendsto_of_finite hs hm
  exact hno x (mem_univ x) φ hφ ht

/-- Every countably compact subset of a nodec space is sequentially compact. -/
theorem isSeqCompact (h : NodecSpace X) {K : Set X} (hk : IsCountablyCompact K) :
    IsSeqCompact K := by
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp hk
  exact isSeqCompact_iff_seqCompactSpace.mpr (h.of_isEmbedding IsEmbedding.subtypeVal).seqCompact

/-- In a nodec space with unique sequential limits, compact sets have compact intersections. -/
theorem coherent_of_unique [UniqueSequentialLimitsSpace X] (h : NodecSpace X) :
    CoherentSpace X := by
  constructor
  intro K L hk _ hl _
  have hs : IsSeqCompact (K ∩ L) := by
    intro u hu
    obtain ⟨a, ha, φ, hφ, ht⟩ := h.isSeqCompact hk.isCountablyCompact (fun n ↦ (hu n).1)
    obtain ⟨b, hb, ψ, hψ, ht'⟩ :=
      h.isSeqCompact hl.isCountablyCompact (x := u ∘ φ) (fun n ↦ (hu (φ n)).2)
    have he := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hψ.tendsto_atTop) ht'
    exact ⟨a, ⟨ha, he.symm ▸ hb⟩, φ, hφ, ht⟩
  classical
  refine isCompact_of_finite_subcover fun U ho hcov ↦ ?_
  let F := {x ∈ K ∩ L | ¬ IsOpen ({x} : Set X)}
  have hf : F.Finite :=
    h.finite_nonisolated_of_unique hk (fun _ hx ↦ hx.1.1) fun _ hx ↦ hx.2
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U ho (fun _ hx ↦ hcov hx.1)
  let V := ⋃ i ∈ t, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have hr : ((K ∩ L) \ V).Finite := by
    by_contra hi
    obtain ⟨x, hx, hacc⟩ := hs.isCountablyCompact.exists_accPt_of_infinite sdiff_subset hi
    have hno : ¬ IsOpen ({x} : Set X) := by
      intro hh
      obtain ⟨_, ⟨hy, _⟩, hyx⟩ :=
        accPt_iff_nhds.mp hacc _ (hh.mem_nhds (mem_singleton x))
      exact hyx hy
    obtain ⟨_, ⟨hy, _, hyn⟩, _⟩ :=
      accPt_iff_nhds.mp hacc _ (hv.mem_nhds (ht ⟨hx, hno⟩))
    exact hyn hy
  obtain ⟨s, hst⟩ := hr.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨t ∪ s, fun x hx ↦ ?_⟩
  by_cases hvx : x ∈ V
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hvx
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hxi⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hst ⟨hx, hvx⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hxi⟩

end TopologyByExample.NodecSpace
