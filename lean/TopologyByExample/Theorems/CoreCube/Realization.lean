/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Parameters
public import TopologyByExample.Theorems.CoreCube.CompactOpen
public import TopologyByExample.Theorems.CoreCube.Separation
import TopologyByExample.Theorems.CoreBase.Realization
import TopologyByExample.Theorems.CoreSymmetry.Features
import TopologyByExample.Theorems.CoreFeatures.Existence
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Prescribing fourteen coordinates within a homotopy type

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open SelectionPrinciples CoverGames ContinuousMap

/-- Every path-connected countable T₀ Alexandrov homotopy type admits every
choice of the fourteen remaining coordinates. -/
theorem within_type (F : Type) [TopologicalSpace F] [Countable F] [T0Space F]
    [AlexandrovDiscrete F] [PathConnectedSpace F]
    (P C Q N p d k g l a c t o s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ PathConnectedSpace X ∧
      Nonempty (X ≃ₕ F) ∧
      (PseudocompactSpace X ↔ P = true) ∧ (CozeroComplementedSpace X ↔ C = true) ∧
      (HasCutPoint X ↔ Q = true) ∧ (NowhereLocallyCompactSpace X ↔ N = true) ∧
      (CountablePiCharacter X ↔ p = true) ∧
      (CountableDimensionalSpace X ↔ d = true) ∧ (CompactlyCoherentSpace X ↔ k = true) ∧
      (OmegaChooseGroupable X ↔ g = true) ∧ (CountableSubcover .compact X ↔ l = true) ∧
      (AbelianHomeomorphismGroup X ↔ a = true) ∧
      (CountableHomeomorphismGroup X ↔ c = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) ∧ (CompactOpenHomeoGroup X ↔ o = true) ∧
      ((∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) ↔ s = true) := by
  obtain ⟨b⟩ := CoreBase.exists_data F P C Q N
  obtain ⟨S, τS, hS, tS, sc, σ, ds, ns, ha, hc, ht, ho, hs⟩ :=
    CoreSymmetry.exists_feature a c t o s
  obtain ⟨T, τT, _, tT, rt, nt, hd, hk, hg, hl, hσ, hnet⟩ :=
    CoreFeatures.exists_space d k g l
  let A := design b p
  let X := Space A S T
  obtain ⟨e⟩ := b.homotopy
  let r : X ≃ₕ F := Space.retract.trans e
  let H : Support S X := Space.support (marking b p ns nt)
  have hn : CountableSubcover .compact T → CountableKNetwork T := by
    intro h
    obtain ⟨L, hL, hL'⟩ := hnet (hl.mp h)
    exact CountableKNetwork.of_pseudobase hL fun K hK U hU ↦ hL' K U hK hU
  exact ⟨X, inferInstance, inferInstance, pathConnectedSpace_of_homotopyEquiv r, ⟨r⟩,
    Space.pseudocompact_iff.trans b.pseudo, Space.cozero_iff.trans b.cozero, cut_iff b p,
    nowhere_iff b p, pi_iff b p, Space.dimension_iff.trans hd, Space.coherent_iff.trans hk,
    (Space.groupable_iff (hσ ∘ hg.mp)).trans hg, (Space.k_lindelof_iff hn).trans hl,
    H.abelian.trans ha, H.countable.trans hc, H.torsion.trans ht, H.compactOpen.trans ho,
    H.stabilizers.trans hs⟩

end TopologyByExample.CoreCube
