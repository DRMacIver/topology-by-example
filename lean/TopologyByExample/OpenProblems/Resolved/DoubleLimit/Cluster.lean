/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DoubleLimit.Grid
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic

/-!
# Why every countably compact image supplies a limit

For an arbitrary grid in a countably compact space, choose a cluster
point of each row and then a cluster point of those points. This gives
a cluster point for the iterated Fréchet filter. For an image of the
generators under a continuous homomorphism, the grid is Cauchy along
this filter, so it actually converges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubleLimit

variable {H : Type} [TopologicalSpace H]

theorem cluster [CountablyCompactSpace H] (u : Grid → H) :
    ∃ x, MapClusterPt x rows u := by
  have h (v : ℕ → H) : ∃ x, MapClusterPt x atTop v := by
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt v
      (Eventually.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, hx⟩
  choose a ha using fun i ↦ h (fun j ↦ u (i, j))
  obtain ⟨x, hx⟩ := h a
  refine ⟨x, mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_⟩
  rw [rows, frequently_curry_iff]
  obtain ⟨V, hvu, hv, hxV⟩ := mem_nhds_iff.mp hu
  refine (mapClusterPt_iff_frequently.mp hx V (hv.mem_nhds hxV)).mono fun i hi ↦ ?_
  exact mapClusterPt_iff_frequently.mp (ha i) U (mem_of_superset (hv.mem_nhds hi) hvu)

variable [Group H] [IsTopologicalGroup H]

omit [IsTopologicalGroup H] in
private theorem cauchy (q : G →* H) (hq : Continuous q) :
    Tendsto (fun p : Grid × Grid ↦ (q (letter p.1))⁻¹ * q (letter p.2))
      (rows ×ˢ rows) (𝓝 1) := by
  have h : Tendsto (fun p : Grid × Grid ↦ (letter p.1)⁻¹ * letter p.2)
      (rows ×ˢ rows) (𝓝 1) := by
    apply embedding.tendsto_nhds_iff.mpr
    have hl := (tends_bias.comp (tendsto_fst (g := rows))).neg.add
      (tends_bias.comp (tendsto_snd (f := rows)))
    simpa only [Function.comp_def, embed, toAdd_mul, toAdd_inv, toAdd_one, map_add, map_neg,
      map_zero, neg_add_cancel] using hl
  simpa only [Function.comp_def, map_one, map_mul, map_inv] using (hq.tendsto 1).comp h

/-- Every continuous homomorphism to a countably compact group has a limit
on the generators along the row filter. -/
theorem image_limit [CountablyCompactSpace H] (q : G →* H) (hq : Continuous q) :
    ∃ x, Tendsto (q ∘ letter) rows (𝓝 x) := by
  obtain ⟨x, hx⟩ := cluster (q ∘ letter)
  refine ⟨x, tendsto_def.mpr fun U hu ↦ ?_⟩
  have ht : Tendsto (fun p : H × H ↦ p.1 * p.2) (𝓝 (x, 1)) (𝓝 x) := by
    simpa using continuous_mul.tendsto (x, (1 : H))
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp (ht hu)
  obtain ⟨A, ha, B, hb, hd⟩ := mem_prod_iff.mp (cauchy q hq hw)
  obtain ⟨i, hi, hi'⟩ := ((mapClusterPt_iff_frequently.mp hx V hv).and_eventually ha).exists
  refine mem_of_superset hb fun j hj ↦ ?_
  have hm : q (letter i) * ((q (letter i))⁻¹ * q (letter j)) ∈ U :=
    hs (a := (_, _)) ⟨hi, hd (a := (i, j)) ⟨hi', hj⟩⟩
  simpa only [mem_preimage, Function.comp_apply, mul_inv_cancel_left] using hm

/-- There is no closed embedding in any product of countably compact
Hausdorff groups, even allowing nonabelian factors. -/
theorem obstruction {ι : Type} {K : ι → Type} [∀ i, Group (K i)]
    [∀ i, TopologicalSpace (K i)]
    (hK : ∀ i, IsTopologicalGroup (K i) ∧ T2Space (K i) ∧ CountablyCompactSpace (K i))
    (f : G →* (∀ i, K i)) (hf : IsClosedEmbedding f) : False := by
  have h (i) : ∃ x, Tendsto (fun p ↦ f (letter p) i) rows (𝓝 x) := by
    have := (hK i).1
    have := (hK i).2.2
    exact image_limit ((Pi.evalMonoidHom K i).comp f) ((continuous_apply i).comp hf.continuous)
  choose z hz using h
  have ht : Tendsto (f ∘ letter) rows (𝓝 z) := tendsto_pi_nhds.mpr hz
  obtain ⟨g, rfl⟩ := hf.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  have hg := hf.isEmbedding.tendsto_nhds_iff.mpr ht
  exact bias_missing ⟨g, tendsto_nhds_unique ((embedding.continuous.tendsto _).comp hg)
    tends_bias⟩

end TopologyByExample.OpenProblems.Resolved.DoubleLimit
