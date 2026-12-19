/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Properties

/-!
# Side conditions of library spaces

The large rigid dyadic continuum is nonempty (it is path connected).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.RigidCubeQuotient.Continuum

/-- The large rigid dyadic continuum is nonempty. -/
theorem nonempty : Nonempty Continuum :=
  have := pathConnected
  inferInstance

end TopologyByExample.RigidCubeQuotient.Continuum
