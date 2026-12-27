/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Products
public import TopologyByExample.Theorems.PointGames

/-!
# Countable supports and convergence in every finite power

Each finite tuple embeds by evaluation into the Σ-product of real lines. The winning
strategy of the ambient group restricts to its subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PengWuPowers

open Set Cardinal Topology TopologicalSpace

variable {n k : ℕ}

/-- Every finite tuple has only countably many nonzero evaluations. -/
theorem countable_support (x : Power n k) :
    {p : Fin k × OmegaOne | (x p.1).val p.2 ≠ 0}.Countable := by
  choose b hb using fun i ↦ (blocks n).bounded (x i)
  have h := countable_iUnion fun i ↦ (OmegaOne.countable_Iio (b i)).image (Prod.mk i)
  apply h.mono
  intro p hp
  apply mem_iUnion.mpr
  refine ⟨p.1, p.2, ?_, rfl⟩
  exact lt_of_not_ge fun hle ↦ hp (hb p.1 _ hle)

theorem embeds_power : EmbedsInWGroup (Power n k) := by
  let f (x : Power n k) (p : Fin k × OmegaOne) := (x p.1).val p.2
  have hf : IsEmbedding f :=
    Homeomorph.piCurry.symm.isEmbedding.comp (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal)
  obtain ⟨g, hg⟩ := PointGames.lift_sigma hf countable_support
  have : EmbedsInWGroup (PointGames.sigmaGroup (Fin k × OmegaOne)) :=
    PointGames.sigma_wgroup
  exact EmbedsInWGroup.of_embedding hg

theorem frechet_power : FrechetUrysohnSpace (Power n k) := by
  have : EmbedsInWGroup (Power n k) := embeds_power
  have : WSpace (Power n k) := EmbedsInWGroup.wSpace
  exact WSpace.frechet

end TopologyByExample.PengWuPowers
