/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Limit
public import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Preservation of hitting by Laver iteration

The full countable support iteration of Laver forcing admits master extensions
preserving the property that a given prefix name hits the infinite sets in
the generic submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

/-- Over the full Laver iteration a prefix master preserving hitting extends
to a master preserving hitting through the final stage. -/
theorem laver_extension (M : CTM.{u}) :
    Extension M (laverIterSpec M) (ZFSet.mem_insert _ _) := by
  exact extension_of_succ (laverIterSpec M) (fun γ hγ ↦ isLimitOrdinal_aleph2In.2.2 γ hγ)
    (fun _ hγ ↦ extension_succ M hγ) (ZFSet.mem_insert _ _)

end TopologyByExample.Forcing.LaverHitting
