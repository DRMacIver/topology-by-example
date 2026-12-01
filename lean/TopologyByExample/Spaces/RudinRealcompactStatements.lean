/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactLindelof

/-!
# Exact statements for Rudin's realcompactification

This module packages the unique extension and point-preserving identification,
and imports the complete profile of the unrestricted original carrier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RudinRealcompactification

/-- Every original real-valued continuous function extends uniquely. -/
theorem exists_unique_real_extension (f : C(RudinDowker.Space, ℝ)) :
    ∃! g : C(Space, ℝ), ∀ x, g (inclusion x) = f x :=
  ⟨realExtension f, realExtension_inclusion f, fun g hg ↦ real_extension_unique f g hg⟩

/-- The actual Hewitt identification preserves every original point. -/
theorem hewitt_identification :
    ∃ e : Space ≃ₜ HewittRealcompactification RudinDowker.Space,
      ∀ x, e (inclusion x) = HewittRealcompactification.unit x :=
  ⟨hewittHomeomorph, hewittHomeomorph_inclusion⟩

end TopologyByExample.RudinRealcompactification
