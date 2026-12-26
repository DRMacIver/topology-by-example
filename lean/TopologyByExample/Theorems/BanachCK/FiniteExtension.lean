/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.ClampMap
public import TopologyByExample.Theorems.BanachCK.LipschitzExtension

/-!
# Homogeneous Lipschitz extension at finite rank

Every Lipschitz extension operator on a compact pair can be replaced
by a Lipschitz operator which also preserves norms and commutes with
real scalars. This applies to all compact subspaces of finite rank
and arbitrary real normed spaces, including incomplete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped NNReal

namespace TopologyByExample.BanachCK

open Banach

variable {X Y E : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y]
  [CompactSpace Y] [NormedAddCommGroup E] [NormedSpace ℝ E] {e : Y → X}

/-- Improve a Lipschitz extension map by homogenizing and then truncating. -/
theorem exists_homogeneous_lipschitz_extension (he : Continuous e)
    {s : C(Y, E) → C(X, E)} {c : ℝ≥0} (hl : LipschitzWith c s) (hs : ∀ f y, s f (e y) = f y) :
    ∃ t : C(Y, E) → C(X, E), LipschitzWith (3 * max 1 (3 * c)) t ∧
      (∀ (r : ℝ) f, t (r • f) = r • t f) ∧ (∀ f, ‖t f‖ = ‖f‖) ∧ ∀ f y, t f (e y) = f y := by
  let q : C(X, E) →L[ℝ] C(Y, E) := ContinuousMap.compCLM ℝ E ⟨e, he⟩
  have hr : RightInverse s q := fun f ↦ ContinuousMap.ext (hs f)
  obtain ⟨t, ht, hq, hm⟩ := exists_lipschitz_homogeneous_section q hl hr
  have h (f : C(Y, E)) (y : Y) : t f (e y) = f y := DFunLike.congr_fun (hq f) y
  exact ⟨clampExtension t, lipschitz_clampExtension ht, clampExtension_smul hm,
    norm_clampExtension h, clampExtension_extend h⟩

variable (E)

/-- If the compact subspace has finite Cantor–Bendixson rank, extension
can be made Lipschitz, homogeneous and norm preserving simultaneously. -/
theorem exists_homogeneous_lipschitz_extension_of_finiteRank [T2Space X] [T2Space Y]
    [FiniteCantorBendixsonRankSpace Y] (he : Continuous e) (hi : Injective e) :
    ∃ s : C(Y, E) → C(X, E), (∃ c : ℝ≥0, LipschitzWith c s) ∧
      (∀ (r : ℝ) f, s (r • f) = r • s f) ∧ (∀ f, ‖s f‖ = ‖f‖) ∧ ∀ f y, s f (e y) = f y := by
  obtain ⟨s, c, hl, hr⟩ := exists_vector_lipschitz_extension_of_finiteRank (E := E) he hi
  obtain ⟨t, ht, hm, hn, h⟩ := exists_homogeneous_lipschitz_extension he hl hr
  exact ⟨t, ⟨_, ht⟩, hm, hn, h⟩

end TopologyByExample.BanachCK
