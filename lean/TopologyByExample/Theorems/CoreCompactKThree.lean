/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.CoreCompactBaire
import TopologyByExample.Theorems.WayBelowUltrafilter

/-!
# Local compactness of core-compact k₃-spaces

If a sequence converges to each of its terms, its range meets every Hausdorff subspace
in a finite set. In a k₃-space this forces the sequence to be constant. This observation
lets us apply the maximal family argument of `CoreCompactBaire` to show that a sequence
of opens, each way below the preceding one, has compact intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X]

section
variable [KThree X]

private theorem eventually_eq_of_tendsto_range {x : ℕ → X}
    (h : ∀ n, Tendsto x atTop (𝓝 (x n))) (i : ℕ) : ∀ᶠ k in atTop, x k = x i := by
  let A := range x \ {x i}
  have hc : IsClosed A := by
    apply KThree.out
    intro K _ _
    let B := (Subtype.val : K → X) ⁻¹' A
    by_cases hb : B.Subsingleton
    · exact hb.finite.isClosed
    obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hb
    obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := t2_separation hab
    obtain ⟨P, hp, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨Q, hq, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨m, hm⟩ := ha.1
    obtain ⟨n, hn⟩ := hb.1
    have hap : ∀ᶠ k in atTop, x k ∈ P := (h m) (hp.mem_nhds (hm.symm ▸ hau))
    have hbq : ∀ᶠ k in atTop, x k ∈ Q := (h n) (hq.mem_nhds (hn.symm ▸ hbv))
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hap.and hbq)
    have hs : B ⊆ Subtype.val ⁻¹' (x '' Iio N) := by
      intro z hz
      obtain ⟨k, hk⟩ := hz.1
      refine ⟨k, mem_Iio.mpr (lt_of_not_ge fun hnk ↦ ?_), hk⟩
      have hpq := hN k hnk
      rw [hk] at hpq
      exact disjoint_left.mp hd (show z ∈ Subtype.val ⁻¹' P from hpq.1) hpq.2
    exact ((((finite_Iio N).image x).preimage Subtype.val_injective.injOn).subset hs).isClosed
  filter_upwards [(h i) (hc.isOpen_compl.mem_nhds fun hx ↦ hx.2 rfl)] with k hk
  exact Classical.byContradiction fun hki ↦ hk ⟨mem_range_self k, hki⟩

/-- A sequence converging to every point of its range is constant in a k₃-space. -/
theorem KThree.eq_of_tendsto_range {x : ℕ → X} (h : ∀ n, Tendsto x atTop (𝓝 (x n)))
    (i j : ℕ) : x i = x j := by
  obtain ⟨_, hi, hj⟩ := ((eventually_eq_of_tendsto_range h i).and
    (eventually_eq_of_tendsto_range h j)).exists
  exact hi.symm.trans hj

open CoreCompactBaire in
private theorem exists_subset_of_wayBelow {E : ℕ → Set X}
    (h : ∀ n, WayBelowOpen (E (n + 1)) (E n)) {U : Set X}
    (ho : IsOpen U) (hu : ⋂ n, E n ⊆ U) : ∃ n, E n ⊆ U := by
  by_contra! hn
  have hanti : Antitone E := antitone_nat_of_succ_le fun n ↦ (h n).1
  obtain ⟨I, hI⟩ := exists_maximal_small (E := fun n ↦ E n \ U)
    fun n ↦ Set.sdiff_nonempty.mpr (hn n)
  have pick (n : ℕ) : ∃ x ∈ E n \ U, ∀ V ∈ I, x ∉ V := by
    by_contra! he
    have cover : E n ⊆ ⋃₀ insert U I := by
      intro y hy
      by_cases hyu : y ∈ U
      · exact ⟨U, mem_insert _ _, hyu⟩
      obtain ⟨V, hv, hyv⟩ := he y ⟨hy, hyu⟩
      exact ⟨V, Or.inr hv, hyv⟩
    obtain ⟨F, hF, hf, hc⟩ := (h n).2 _ (forall_mem_insert.mpr ⟨ho, hI.prop.2.2.1⟩) cover
    apply hI.prop.2.2.2 _ (hI.prop.sUnion_mem (hf.inter_of_left I) inter_subset_right) (n + 1)
    rintro y ⟨hy, hyu⟩
    obtain ⟨V, hv, hyv⟩ := hc hy
    exact ⟨V, ⟨hv, (hF hv).resolve_left fun e ↦ hyu (e ▸ hyv)⟩, hyv⟩
  choose x hx havoid using pick
  have hlim (m : ℕ) : Tendsto x atTop (𝓝 (x m)) := by
    refine tendsto_nhds.mpr fun V hv hmv ↦ ?_
    obtain ⟨W, hw, n, hn⟩ := exists_subset_union hI hv fun he ↦ havoid m V he hmv
    filter_upwards [eventually_ge_atTop n] with k hk
    exact (hn ⟨hanti hk (hx k).1, (hx k).2⟩).resolve_left (havoid k W hw)
  exact (hx 0).2 (hu (mem_iInter.mpr fun n ↦ KThree.eq_of_tendsto_range hlim n 0 ▸ (hx n).1))

/-- In a k₃-space the intersection of a sequence of sets, each way below the preceding one,
is compact. -/
theorem KThree.isCompact_iInter_of_wayBelow {E : ℕ → Set X}
    (h : ∀ n, WayBelowOpen (E (n + 1)) (E n)) : IsCompact (⋂ n, E n) := by
  have hw : WayBelowOpen (⋂ n, E n) (⋂ n, E n) := by
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨n, hn⟩ := exists_subset_of_wayBelow h (isOpen_sUnion ho) hc
    exact (WayBelowOpen.mono (iInter_subset E (n + 1)) (h n) subset_rfl).2 𝒰 ho hn
  exact isCompact_iff_ultrafilter_le_nhds'.mpr fun _ hp ↦ hw.ultrafilter hp

end

/-- Every core-compact k₃-space is locally compact. -/
theorem locallyCompactSpace_of_coreCompact_kThree [CoreCompactSpace X] [KThree X] :
    LocallyCompactSpace X where
  local_compact_nhds x N hN := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hN
    obtain ⟨V, hv, hxv, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
    let S := {W : Set X // IsOpen W ∧ WayBelowOpen V W}
    have step (W : S) : ∃ Z : S, WayBelowOpen Z.val W.val := by
      obtain ⟨Z, hz, hvz, hzw⟩ := CoreCompactSpace.interpolate W.property.1 W.property.2
      exact ⟨⟨Z, hz, hvz⟩, hzw⟩
    choose next hnext using step
    let A (n : ℕ) : S := next^[n] ⟨U, ho, hVU⟩
    have h (n) : WayBelowOpen (A (n + 1)).val (A n).val := by
      rw [show A (n + 1) = next (A n) from Function.iterate_succ_apply' _ _ _]
      exact hnext _
    exact ⟨⋂ n, (A n).val, mem_of_superset (hv.mem_nhds hxv)
      (subset_iInter fun n ↦ (A n).property.2.1), (iInter_subset _ 0).trans hu,
      KThree.isCompact_iInter_of_wayBelow h⟩

end TopologyByExample.CompactTests
