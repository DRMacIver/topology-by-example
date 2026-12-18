/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Asphericity of the pseudocircle

Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

namespace TopologyByExample.Pseudocircle

/-- Every strict comparison goes from a lower point to an upper point. -/
theorem aspherical : AsphericalSpace Pseudocircle := by
  apply FinitePoset.asphericalSpace_of_heightAtMostOne
  intro x y z hxy hyz
  exact ((le_def.mp hxy.le).resolve_left hxy.ne).2 ((le_def.mp hyz.le).resolve_left hyz.ne).1

end TopologyByExample.Pseudocircle
