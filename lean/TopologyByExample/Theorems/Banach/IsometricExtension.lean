/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Operator.LinearIsometry

/-!
# Extension of bounded functionals along linear isometries

The Hahn–Banach extension is stated for an arbitrary isometric
embedding, with no closed range or completeness hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

/-- Hahn–Banach in a form that avoids replacing the source by a submodule. -/
theorem exists_extension_norm_eq_of_isometry {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (i : E →ₗᵢ[𝕜] F) (L : StrongDual 𝕜 E) :
    ∃ R : StrongDual 𝕜 F, (∀ x, R (i x) = L x) ∧ ‖R‖ = ‖L‖ := by
  obtain ⟨R, hR, he⟩ := exists_extension_norm_eq (LinearMap.range i.toLinearMap)
    (L.comp (i.equivRange.symm : _ →L[𝕜] E))
  exact ⟨R, fun x ↦ (hR (i.equivRange x)).trans (congrArg L (i.equivRange.symm_apply_apply x)),
    he.trans (L.opNorm_comp_linearIsometryEquiv i.equivRange.symm)⟩

end TopologyByExample.Banach
