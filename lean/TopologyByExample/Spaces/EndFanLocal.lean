/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Order.SuccPred.Int

/-!
# Neighbourhoods in the fan with one end

Tails are preconnected because consecutive spine vertices share an
incident edge and the end lies in the closure of the union of the levels.
Every tail contains an infinite closed discrete set of pendant vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.EndFan

open Space

private theorem near_preconnected (z : Space) : IsPreconnected (near z) := by
  rintro U V hu hv hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  rcases hc (mem_near z) with h | h
  · exact ⟨y, hy, near_sub hu h hy, hyv⟩
  · exact ⟨x, hx, hxu, near_sub hv h hx⟩

private def level (n : ℤ) := ⋃ k, near (v n) ∪ near (w n k)

private theorem level_preconnected (n : ℤ) : IsPreconnected (level n) := by
  refine isPreconnected_iUnion ⟨v n, mem_iInter.mpr fun _ ↦ Or.inl (mem_near _)⟩ fun k ↦ ?_
  exact IsPreconnected.union (s n k) (by simp [near]) (by simp [near])
    (near_preconnected _) (near_preconnected _)

private theorem spine (n : ℤ) : near (v n) ⊆ level n :=
  fun _ h ↦ mem_iUnion.mpr ⟨0, Or.inl h⟩

/-- Each tail is the union of an overlapping chain of preconnected sets
with one point in its closure. -/
theorem tail_preconnected (m : ℤ) : IsPreconnected (tail m) := by
  let S := ⋃ n ∈ Ici m, level n
  have hc : IsPreconnected S := by
    refine IsPreconnected.biUnion_of_chain ordConnected_Ici (fun n _ ↦ level_preconnected n)
      fun n _ _ ↦ ⟨e n, spine n (by simp [near]), spine _ ?_⟩
    change e n ∈ near (v (n + 1))
    simp [near]
  have h (n : ℤ) (hn : m ≤ n) : near (v n) ⊆ S :=
    fun _ hz ↦ mem_iUnion₂.mpr ⟨n, hn, spine n hz⟩
  apply hc.subset_closure
  · refine iUnion₂_subset fun n hn ↦ iUnion_subset fun k ↦ union_subset ?_ ?_
    · exact near_sub (tail_open m) (show v n ∈ tail m from hn)
    · exact near_sub (tail_open m) (show w n k ∈ tail m from hn)
  · rintro (n | n | ⟨n, k⟩ | ⟨n, k⟩ | _) hz
    · exact subset_closure (h n hz (mem_near _))
    · exact subset_closure (h (n + 1) hz (by simp [near]))
    · exact subset_closure (mem_iUnion₂.mpr ⟨n, hz, mem_iUnion.mpr ⟨k, Or.inr (mem_near _)⟩⟩)
    · exact subset_closure (h n hz (by simp [near]))
    · refine mem_closure_iff.mpr fun U ho ht ↦ ?_
      obtain ⟨n, hn⟩ := ho.2 ht
      exact ⟨v (max m n), hn (show v (max m n) ∈ tail n from le_max_right m n),
        h _ (le_max_left _ _) (mem_near _)⟩

private theorem local_basis (z : Space) : ∃ B : ℤ → Set Space,
    (𝓝 z).HasBasis (fun _ ↦ True) B ∧ ∀ n, IsPreconnected (B n) := by
  by_cases hz : z = tip
  · subst z
    refine ⟨tail, hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩, tail_preconnected⟩
    · obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := ho.2 ht
      exact ⟨n, trivial, hn.trans hv⟩
    · rintro ⟨n, _, hn⟩
      exact mem_of_superset ((tail_open n).mem_nhds (tip_tail _)) hn
  · refine ⟨fun _ ↦ near z, hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩,
      fun _ ↦ near_preconnected z⟩
    · obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
      exact ⟨0, trivial, (near_sub ho ht).trans hv⟩
    · rintro ⟨_, _, hn⟩
      exact mem_of_superset ((near_open hz).mem_nhds (mem_near _)) hn

/-- Tails form a countable basis at the end, and other points have least neighbourhoods. -/
theorem firstCountable : FirstCountableTopology Space :=
  ⟨fun z ↦ (local_basis z).choose_spec.1.isCountablyGenerated⟩

/-- Each point has a basis of preconnected neighbourhoods. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun z U hu ↦ ?_
  obtain ⟨B, hb, hc⟩ := local_basis z
  obtain ⟨n, hn, hs⟩ := hb.mem_iff.mp hu
  exact ⟨B n, hb.mem_of_mem hn, hc n, hs⟩

private theorem pendants_closed (n : ℤ) : IsClosed (range (w n)) := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ ⟨n + 1, ?_⟩⟩
  · rintro z hz _ hy ⟨k, rfl⟩
    have he : z = w n k := by cases z <;> simp_all [near, eq_comm]
    exact hz ⟨k, he.symm⟩
  · rintro _ hx ⟨k, rfl⟩
    exact (show ¬ n + 1 ≤ n by omega) hx

private theorem pendants_discrete (n : ℤ) : IsDiscrete (range (w n)) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨k, rfl⟩
  refine ⟨near (w n k), near_open (by simp), Set.ext fun z ↦ ?_⟩
  constructor
  · rintro ⟨h, i, rfl⟩
    simpa [near] using h
  · rintro rfl
    exact ⟨mem_near _, mem_range_self _⟩

/-- Every neighbourhood of the end contains an infinite closed discrete
set of pendant vertices at a single level. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds tip
  obtain ⟨U, hu, ho, ht⟩ := mem_nhds_iff.mp hm
  obtain ⟨n, hn⟩ := ho.2 ht
  have hs : range (w n) ⊆ K := by
    rintro _ ⟨k, rfl⟩
    exact hu (hn (show w n k ∈ tail n from le_refl n))
  exact infinite_range_of_injective (fun _ _ h ↦ (w.inj h).2)
    ((hk.of_isClosed_subset (pendants_closed n) hs).finite (pendants_discrete n))

end TopologyByExample.EndFan
