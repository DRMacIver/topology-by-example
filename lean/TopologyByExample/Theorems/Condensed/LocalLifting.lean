/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Yoneda
import Mathlib.Condensed.Epi

/-!
# Local lifting of compact Hausdorff probes

Ordinary condensation sends a continuous map to an epimorphism exactly when every
compact Hausdorff probe lifts along a compact Hausdorff surjection. Every epimorphism
from a compact Hausdorff object arises this way.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map induces an epimorphism precisely if every compact Hausdorff probe
lifts through it after precomposition with a surjection of compact Hausdorff spaces. -/
theorem epi_map_iff (f : C(Y, X)) :
    Epi (map f) ↔ ∀ (S : CompHaus.{u}) (h : C(S, X)),
      ∃ (T : CompHaus.{u}) (r : C(T, S)) (g : C(T, Y)),
        Function.Surjective r ∧ ∀ t, f (g t) = h (r t) := by
  rw [CondensedSet.epi_iff_locallySurjective_on_compHaus]
  constructor
  · intro he S h
    obtain ⟨T, r, hr, g, hg⟩ := he S (sectionEquiv X S h)
    refine ⟨T, r.hom.hom, (sectionEquiv Y T).symm g, hr, ?_⟩
    exact fun t ↦ DFunLike.congr_fun (congrArg (sectionEquiv X T).symm hg) t
  · intro he S h
    obtain ⟨T, r, g, hr, hg⟩ := he S ((sectionEquiv X S).symm h)
    refine ⟨T, CompHausLike.ofHom _ r, hr, sectionEquiv Y T g, ?_⟩
    exact (sectionEquiv X T).symm.injective (ContinuousMap.ext hg)

/-- Every epimorphism from a compact Hausdorff object supplies a single probe
through which all probes factor locally. -/
theorem exists_universal_probe {K : CompHaus.{u}} (e : obj K ⟶ obj X) [Epi e] :
    ∃ f : C(K, X), ∀ (S : CompHaus.{u}) (h : C(S, X)),
      ∃ (T : CompHaus.{u}) (r : C(T, S)) (g : C(T, K)),
        Function.Surjective r ∧ ∀ t, f (g t) = h (r t) := by
  let f := (sectionEquiv X K).symm (homEquiv K (obj X) e)
  have h : map f = e := (homEquiv K (obj X)).injective rfl
  refine ⟨f, (epi_map_iff f).mp ?_⟩
  rw [h]
  infer_instance

end TopologyByExample.CondensedTopology.Ordinary
