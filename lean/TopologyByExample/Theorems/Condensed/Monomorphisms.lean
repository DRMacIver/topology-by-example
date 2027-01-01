/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
import Mathlib.CategoryTheory.Limits.FunctorCategory.EpiMono
import Mathlib.CategoryTheory.Sites.Limits

/-!
# Monomorphisms from continuous injections

Ordinary condensation carries exactly the continuous injections to monomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Monomorphisms of condensed sets are exactly the maps injective on sections over every
compact Hausdorff space. -/
theorem mono_iff_injective_app {S T : CondensedSet.{u}} (f : S ⟶ T) :
    Mono f ↔ ∀ K : CompHaus.{u}, Function.Injective (f.hom.app (op K)) := by
  rw [← (sheafToPresheaf _ _).mono_map_iff_mono f, NatTrans.mono_iff_mono_app,
    op_surjective.forall]
  exact forall_congr' fun K ↦ mono_iff_injective _

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map induces a monomorphism of ordinary condensed sets if and only if it is
injective on points. -/
theorem mono_map_iff (e : C(Y, X)) : Mono (map e) ↔ Function.Injective e := by
  rw [mono_iff_injective_app]
  constructor
  · intro h y z hyz
    apply (pointEquiv Y).injective
    apply h (CompHaus.of PUnit.{u + 1})
    exact congrArg point hyz
  · intro he K a b hab
    obtain ⟨f, rfl⟩ := (sectionEquiv Y K).surjective a
    obtain ⟨g, rfl⟩ := (sectionEquiv Y K).surjective b
    rw [map_sectionEquiv, map_sectionEquiv] at hab
    have hfg := (sectionEquiv X K).injective hab
    exact congrArg (sectionEquiv Y K)
      (ContinuousMap.ext fun k ↦ he (DFunLike.congr_fun hfg k))

end TopologyByExample.CondensedTopology.Ordinary
