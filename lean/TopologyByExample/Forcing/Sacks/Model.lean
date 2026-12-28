/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.FourModels
public import TopologyByExample.Forcing.FSRandom.Model
public import TopologyByExample.Forcing.Random.AvoidanceDense
public import TopologyByExample.Forcing.Random.AvoidanceMeasure
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.ExhaustionSequence
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.Sierpinski
public import TopologyByExample.Forcing.Random.Uniformity
public import TopologyByExample.Forcing.Sacks.Cardinals
public import TopologyByExample.Forcing.Sacks.Souslin

/-!
# Model B: Iterated Sacks Forcing over `L` and Four-Model Diagonal Regrouping

This module assembles the full forcing-model theorem for **Model B** — the length-`ω₂`
countable-support iteration of Sacks forcing (`sacksIterPoset M`) over a countable transitive
model of `ZFC + GCH + ◇` — and combines it with the Cohen, Random, and Model A (finite-support
iterated random) models to prove the four-model diagonal regrouping theorem.

## Main results

- `exists_ctm_sacks`: existence of a countable transitive model `M ⊨ ZFC` satisfying
  `¬ CH`, `𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ (ℵ_ω ≤ 2^𝔠)`, `𝔡 = 𝔟 = 𝔰 = 𝔱 = cov(ℳ) = non(ℳ) = ℵ₁`,
  `ExistsLuzinSet`, `ExistsSierpinskiSet`, and `ExistsBinarySouslinTree`.
- `four_models_diagonal_regrouping`: four countable transitive models of `ZFC` sharing the
  common arithmetic `𝔠 = 2^{ℵ₁} = ℵ₂`, `2^𝔠 < ℵ_ω`, `𝔟 = 𝔰 = 𝔱 = ℵ₁` and a Souslin tree,
  realising all four corners of `(cov(ℳ) = ℵ₁, non(ℳ) = ℵ₁)` together with the corresponding
  Luzin and Sierpiński existence patterns:
  - **Cohen** (`¬ cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`, Luzin, ¬ Sierpiński),
  - **Random** (`cov(ℳ) = ℵ₁`, `¬ non(ℳ) = ℵ₁`, ¬ Luzin, Sierpiński),
  - **Model A** (`¬ cov(ℳ) = ℵ₁`, `¬ non(ℳ) = ℵ₁`, ¬ Luzin, ¬ Sierpiński),
  - **Model B** (`cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`, Luzin, Sierpiński).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
Codex (OpenAI's AI model) strengthened the common conclusions under the same direction.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open TransitiveModel

universe u

/-- **Model B (Length-`ω₂` Countable-Support Iteration of Sacks Forcing over `L`)**:
there exists a countable transitive model `M ⊨ ZFC` realising the lower-left / low-meagre
diagonal corner `(cov(ℳ) = ℵ₁, non(ℳ) = ℵ₁)` while preserving the full shared Cohen+Random core:

* **Cardinal arithmetic**: `¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ (ℵ_ω ≤ 2^𝔠)`.
* **Low Cichoń and combinatorial invariants**: `𝔡 = ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, `𝔱 = ℵ₁`,
  `cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`.
* **Luzin and Sierpiński sets**: `ExistsLuzinSet` and `ExistsSierpinskiSet` simultaneously.
* **Souslin tree**: `ExistsBinarySouslinTree`. -/
theorem exists_ctm_sacks :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hDiam⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T, hTM, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam
  let P₂ := sacksIterPoset M₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := M₀.extend P₂ hG
  have hSubMG : M₀.carrier ⊆ MG.carrier := subset_genericExtension P₂ hG.one_mem
  obtain ⟨hNotCH, hC2, hP1, hNotPowGe⟩ := sacksIter_cardinals M₀ hGCH hG
  exact ⟨MG, hNotCH, hC2, hP1, hNotPowGe,
    sacksIter_dominatingNumberEqAleph1In M₀ hCH hG,
    sacksIter_boundingNumberEqAleph1In M₀ hCH hG,
    sacksIter_splittingNumberEqAleph1In M₀ hCH hG,
    sacksIter_towerNumberEqAleph1In M₀ hCH hG,
    sacksIter_meagreCoveringEqAleph1In M₀ hCH hG,
    sacksIter_meagreUniformityEqAleph1In M₀ hCH hG,
    sacksIter_existsLuzinSetIn M₀ hCH hG,
    sacksIter_existsSierpinskiSetIn M₀ hCH hG,
    ⟨T, hSubMG hTM, sacksIter_preserves_binarySouslinTree M₀ hTM hST hG⟩⟩

/-- **Four-Model Diagonal Regrouping Theorem**: over the shared Cohen+Random core
(`𝔠 = 2^{ℵ₁} = ℵ₂`, `2^𝔠 < ℵ_ω`, `𝔟 = 𝔰 = 𝔱 = ℵ₁`, `ExistsBinarySouslinTree`), all four truth-value
combinations of `(cov(ℳ) = ℵ₁, non(ℳ) = ℵ₁)` — paired with the matching Luzin and Sierpiński
existence patterns — are realised by countable transitive models of `ZFC`:

* **Cohen** (`L[Add(ω, ω₂)]`): `¬ cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`, Luzin, ¬ Sierpiński;
* **Random** (`L[Random(ω₂)]`): `cov(ℳ) = ℵ₁`, `¬ non(ℳ) = ℵ₁`, ¬ Luzin, Sierpiński;
* **Model A** (FS random iteration): `¬ cov(ℳ) = ℵ₁`, `¬ non(ℳ) = ℵ₁`, ¬ Luzin, ¬ Sierpiński;
* **Model B** (CS Sacks iteration): `cov(ℳ) = ℵ₁`, `non(ℳ) = ℵ₁`, Luzin, Sierpiński. -/
theorem four_models_diagonal_regrouping :
    (∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧ TowerNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧ ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧ ¬ ExistsSierpinskiSetIn M.carrier) ∧
    (∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧ TowerNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧ DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧ ExistsSierpinskiSetIn M.carrier) ∧
    (∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧ TowerNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧ ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧ ¬ ExistsSierpinskiSetIn M.carrier) ∧
    (∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧ TowerNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧ DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧ ExistsSierpinskiSetIn M.carrier) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨M, hn, hc, hp, hu, hs, hST, hb, hd, hcov, hnon, hLuz, hSier⟩ :=
      exists_ctm_cohen_cichon_profile.{u}
    exact ⟨M, hn, hc, hp, hu, hs, hb, boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb,
      hST, hd, hcov, hnon, hLuz, hSier⟩
  · obtain ⟨M, hn, hc, hp, hu, hs, hST, hb, hd, hcov, hnon, hLuz, hSier⟩ :=
      exists_ctm_random_cichon_profile.{u}
    exact ⟨M, hn, hc, hp, hu, hs, hb, boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb,
      hST, hd, hcov, hnon, hLuz, hSier⟩
  · obtain ⟨M, hn, hc, hp, hu, hcov, hd, hSier, hnon, hLuz, hb, hs, ht, hST⟩ :=
      exists_ctm_finiteSupportRandom.{u}
    exact ⟨M, hn, hc, hp, hu, hs, hb, ht, hST, hd, hcov, hnon, hLuz, hSier⟩
  · obtain ⟨M, hn, hc, hp, hu, hd, hb, hs, ht, hcov, hnon, hLuz, hSier, hST⟩ :=
      exists_ctm_sacks.{u}
    exact ⟨M, hn, hc, hp, hu, hs, hb, ht, hST, hd, hcov, hnon, hLuz, hSier⟩

end TopologyByExample.Forcing
