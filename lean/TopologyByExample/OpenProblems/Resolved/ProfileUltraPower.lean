/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# An obstruction from powers of cluster points

Let a precompact abelian group admit a sequence such that for each
free ultrafilter the corresponding limit, taken in an ambient group,
has prescribed powers tending to one fixed point outside the subgroup.
Countable compactness, applied twice, forces convergence at the missing
point in every coordinate of any proposed closed product embedding.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.UltraWords


variable {G K : Type} [CommGroup G] [TopologicalSpace G]
    [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]

theorem approaching {A B : Type} [TopologicalSpace B] (f : A → B) {z : B}
    (h : z ∈ closure (range f)) : ∃ u : Ultrafilter A, Tendsto f u (𝓝 z) := by
  rw [mem_closure_iff_clusterPt, ← Filter.map_top] at h
  obtain ⟨u, _, hu⟩ := mapClusterPt_iff_ultrafilter.mp h
  exact ⟨u, hu⟩

theorem transfer {H : Type} [CommGroup H] [TopologicalSpace H]
    [IsTopologicalGroup H]
    (j : G →* K) (hj : IsEmbedding j) (φ : G →* H) (hc : Continuous φ)
    {k : K} {z : H} (h : (k, z) ∈ closure (range (fun x => (j x, φ x)))) :
    Tendsto φ (comap j (𝓝 k)) (𝓝 z) := by
  obtain ⟨L, h₂⟩ := approaching _ h
  have hk : Tendsto j L (𝓝 k) := (continuous_fst.tendsto (k, z)).comp h₂
  have hz : Tendsto φ L (𝓝 z) := (continuous_snd.tendsto (k, z)).comp h₂
  let R := comap j (𝓝 k)
  have hw : Tendsto (fun v : G × G => v.1 * v.2⁻¹) (R ×ˢ (L : Filter G)) (𝓝 (1 : G)) := by
    apply hj.tendsto_nhds_iff.mpr
    have ht : Tendsto j R (𝓝 k) := tendsto_comap
    simpa only [Function.comp_def, map_mul, map_inv, map_one, mul_inv_cancel] using
      (ht.comp (tendsto_fst (g := (L : Filter G)))).mul (hk.comp (tendsto_snd (f := R))).inv
  have hp : Tendsto (φ ∘ Prod.fst) (R ×ˢ (L : Filter G)) (𝓝 z) := by
    simpa only [Function.comp_def, map_mul, map_inv, map_one, mul_assoc, inv_mul_cancel, mul_one,
      one_mul] using ((hc.tendsto _).comp hw).mul (hz.comp (tendsto_snd (f := R)))
  rw [Tendsto, ← map_map, map_fst_prod] at hp
  exact hp

theorem factor {H : Type} [CommGroup H] [TopologicalSpace H]
    [IsTopologicalGroup H] [CountablyCompactSpace H]
    (j : G →* K) (hj : IsEmbedding j) (s : ℕ → G)
    (m : ℕ → ℕ) (k : K)
    (hlim : ∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop →
      ∃ x, Tendsto (j ∘ s) p (𝓝 x) ∧ Tendsto (fun n => x ^ m n) atTop (𝓝 k))
    (φ : G →* H) (hc : Continuous φ) :
    ∃ z, Tendsto φ (comap j (𝓝 k)) (𝓝 z) := by
  obtain ⟨a, _, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (φ ∘ s) (by simp)
  obtain ⟨p, hp, hp'⟩ := mapClusterPt_iff_ultrafilter.mp ha
  obtain ⟨x, hx, ht⟩ := hlim p hp
  obtain ⟨z, _, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n => a ^ m n) (by simp)
  obtain ⟨q, hq, hq'⟩ := mapClusterPt_iff_ultrafilter.mp hz
  refine ⟨z, transfer j hj φ hc ?_⟩
  apply isClosed_closure.mem_of_tendsto ((ht.mono_left hq).prodMk_nhds hq')
  refine Eventually.of_forall fun n => ?_
  apply isClosed_closure.mem_of_tendsto ((hx.pow (m n)).prodMk_nhds (hp'.pow (m n)))
  exact Eventually.of_forall fun l => subset_closure ⟨s l ^ m n, by simp⟩

/-- If all free limits of a sequence lead to one omitted point by
taking the indicated powers, then the group does not belong to class S. -/
public theorem power_obstruction [T2Space K]
    (j : G →* K) (hj : IsEmbedding j) (s : ℕ → G)
    (m : ℕ → ℕ) (k : K) (hout : k ∉ range j)
    (hlim : ∀ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop →
      ∃ x, Tendsto (j ∘ s) p (𝓝 x) ∧ Tendsto (fun n => x ^ m n) atTop (𝓝 k)) :
    ¬ Opit2Ch38To55.IsInClassSAbelian G := by
  rintro ⟨ι, H, g, t, hh, φ, he⟩
  obtain ⟨x, hx, ht⟩ := hlim (Ultrafilter.of atTop) (Ultrafilter.of_le _)
  have hk : k ∈ closure (range j) := by
    apply isClosed_closure.mem_of_tendsto ht
    refine Eventually.of_forall fun n => ?_
    apply isClosed_closure.mem_of_tendsto (hx.pow (m n))
    exact Eventually.of_forall fun l => subset_closure ⟨s l ^ m n, by simp⟩
  obtain ⟨u, hu⟩ := approaching _ hk
  have hi (i) : ∃ z : H i, Tendsto (fun y => φ y i) u (𝓝 z) := by
    have := (hh i).1
    have := (hh i).2.2
    obtain ⟨z, hz⟩ := factor j hj s m k hlim ((Pi.evalMonoidHom H i).comp φ)
      ((continuous_apply _).comp he.continuous)
    exact ⟨z, hz.mono_left (map_le_iff_le_comap.mp hu)⟩
  choose z hz using hi
  have hz' : Tendsto φ u (𝓝 z) := tendsto_pi_nhds.mpr hz
  obtain ⟨a, rfl⟩ := he.isClosed_range.mem_of_tendsto hz'
    (Eventually.of_forall fun _ => mem_range_self _)
  have ha : Tendsto id u (𝓝 a) := he.tendsto_nhds_iff.mpr hz'
  exact hout ⟨a, tendsto_nhds_unique ((hj.continuous.tendsto _).comp ha) hu⟩

end TopologyByExample.OpenProblems.Resolved.UltraWords
