/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Sequential completeness for subgroups of countably compact products

The reverse implication in the proposed characterization of precompact abelian
groups follows by taking coordinate limits of Cauchy sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SequentialCompletenessProducts

private theorem converges {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CountablyCompactSpace K] (s : ℕ → K)
    (hc : Tendsto (fun p : ℕ × ℕ => (s p.1)⁻¹ * s p.2) (atTop ×ˢ atTop) (𝓝 1)) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s
    (by simp)
  refine ⟨x, tendsto_def.mpr ?_⟩
  intro U hU
  have hm : Tendsto (fun p : K × K => p.1 * p.2) (𝓝 x ×ˢ 𝓝 1) (𝓝 x) := by
    rw [← nhds_prod_eq]
    simpa only [mul_one] using (continuous_mul.tendsto (x, (1 : K)))
  obtain ⟨V, hv, W, hw, h⟩ := Filter.mem_prod_iff.mp (hm hU)
  obtain ⟨A, ha, B, hb, hd⟩ := Filter.mem_prod_iff.mp (hc hw)
  obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.mp hx V hv).and_eventually ha).exists
  refine mem_of_superset hb fun m hm' => ?_
  have hh : s n * ((s n)⁻¹ * s m) ∈ U :=
    h (a := (s n, (s n)⁻¹ * s m)) ⟨hn, hd (a := (n, m)) ⟨hn', hm'⟩⟩
  change s m ∈ U
  simpa only [mul_inv_cancel_left] using hh

/-- A closed embedding into a product of countably compact abelian groups
ensures sequential completeness in every ambient Hausdorff group. -/
public theorem sequentiallyComplete {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (hs : Opit2Ch38To55.IsInClassSAbelian G) :
    Opit2Ch38To55.IsSeqCompleteGroup G := by
  obtain ⟨ι, K, i, t, hK, f, hf⟩ := hs
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H j u e hH ht he s y hy
  have hc : Tendsto (fun p : ℕ × ℕ => (s p.1)⁻¹ * s p.2) (atTop ×ˢ atTop) (𝓝 1) := by
    apply he.tendsto_nhds_iff.mpr
    simp only [Function.comp_def, map_mul, map_inv, map_one]
    simpa only [Function.comp_def, inv_mul_cancel] using
      ((hy.comp (tendsto_fst (g := atTop))).inv.mul (hy.comp (tendsto_snd (f := atTop))))
  have hi (a : ι) : ∃ x, Tendsto (fun n => f (s n) a) atTop (𝓝 x) := by
    have := (hK a).1
    have := (hK a).2.2
    apply converges
    simpa only [Function.comp_def, map_mul, map_inv, map_one, Pi.mul_apply,
      Pi.inv_apply, Pi.one_apply] using
        (((continuous_apply a).comp hf.continuous).tendsto 1).comp hc
  choose z hz using hi
  have hlim : Tendsto (fun n => f (s n)) atTop (𝓝 z) := tendsto_pi_nhds.mpr hz
  obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto hlim
    (Eventually.of_forall fun n => mem_range_self _)
  have hx : Tendsto s atTop (𝓝 x) := hf.tendsto_nhds_iff.mpr hlim
  exact ⟨x, tendsto_nhds_unique ((he.continuous.tendsto x).comp hx) hy⟩

open ArhangelskiiTkachenkoGroups2 in
/-- The class S inclusion and the sequential completeness characterization agree. -/
public theorem dikranjanShakhmatov :
    Opit2Ch38To55.DikranjanShakhmatovPrecompactSeqCompleteInClassS ↔
      PrecompactAbelianSeqCompleteIffClosedInProductCountablyCompact := by
  constructor
  · intro h G i t hp ht
    constructor
    · intro hc
      obtain ⟨ι, K, j, u, hk, f, hf⟩ := h G hp ht hc
      exact ⟨ι, K, j, u, f, hk, hf⟩
    · rintro ⟨ι, K, j, u, f, hk, hf⟩
      have := hp.1
      exact sequentiallyComplete ⟨ι, K, j, u, hk, f, hf⟩
  · intro h G i t hp ht hc
    obtain ⟨ι, K, j, u, f, hk, hf⟩ := (h G hp ht).mp hc
    exact ⟨ι, K, j, u, hk, f, hf⟩

end TopologyByExample.OpenProblems.Resolved.SequentialCompletenessProducts
