/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStonePowers
public import TopologyByExample.Theorems.BanachCK.LipschitzRank
public import TopologyByExample.Theorems.BanachCK.TensorPower

/-!
# Isomorphisms and isometries at finite Cantor–Bendixson rank

The real spaces of continuous functions on countably infinite compacta
of finite rank are isomorphic to their squares but cannot be isometric
to them. Even without countability, all positive
finite powers are bi-Lipschitz equivalent and have linearly isometric
duals, while isometric embeddings still detect the number of factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.BanachCK

open Banach

variable (K : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [Infinite K] [FiniteCantorBendixsonRankSpace K]

/-- Positive powers share their Lipschitz type and dual isometry type, but the
existence of linear isometric embeddings recovers the order of the exponents. -/
theorem compare_powers_of_finiteRank (I J : Type*) [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] :
    let E := I → C(K, ℝ)
    let F := J → C(K, ℝ)
    BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) ∧
      (Nonempty (E →ₗᵢ[ℝ] F) ↔ Fintype.card I ≤ Fintype.card J) := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  exact ⟨(biLipschitzEquivalent_power_of_finiteRank K I).trans
    (biLipschitzEquivalent_power_of_finiteRank K J).symm,
    ⟨(dualPowerEquiv I K ℝ).trans (dualPowerEquiv J K ℝ).symm⟩,
    nonempty_linearIsometry_powers_iff⟩

variable [Countable K]

/-- Positive powers are linearly isomorphic, but isometric exactly at equal exponents. -/
theorem compare_powers_of_countable_finiteRank (I J : Type*) [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] :
    let E := I → C(K, ℝ)
    let F := J → C(K, ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ (Nonempty (E ≃ᵢ F) ↔ Fintype.card I = Fintype.card J) := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  obtain ⟨e⟩ := nonempty_equiv_selfC0_of_countable_finiteRank K
  let a := (doubleSelf e).symm
  exact ⟨⟨(nonempty_power_equiv_of_square a I).some.trans
    (nonempty_power_equiv_of_square a J).some.symm⟩, nonempty_isometryEquiv_powers_iff⟩

end TopologyByExample.BanachCK
