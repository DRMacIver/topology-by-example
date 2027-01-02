/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.CayleyStoneCech

/-!
# Stone–Čech compactifications with the same homeomorphisms

Let `X` be a separable metrizable space that is not compact. The points of `X` have countable
neighbourhood bases in `βX`, and the points of the remainder do not. So every homeomorphism of `βX`
is the extension of a homeomorphism of `X`. A countable dense subset of `X` and the same set with
one point of the remainder added are not equivalent, so `βX` is not countable dense homogeneous.

We apply this to a connected network whose homeomorphism group has two elements. Its
compactification is a nonmetrizable continuum with a homeomorphism group of order two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CompactifiedNetworks

/-- **TBE-OP-11530**: some nonmetrizable continuum has a nontrivial periodic homeomorphism group
and is not countable dense homogeneous. -/
theorem op11530 : FrontierMined.HomeomorphismObstructionRowMUA11530 := by
  have := CayleyStoneCech.preconnectedSpace 0
  have := (CayleyStoneCech.finiteHomeo 0).out
  refine ⟨CayleyStoneCech 0, inferInstance, inferInstance, CayleyStoneCech.not_rigid 0,
    ⟨fun f ↦ ?_⟩, CayleyStoneCech.not_cdh 0, inferInstance, inferInstance, inferInstance,
    CayleyStoneCech.not_metrizable 0⟩
  let e : (CayleyStoneCech 0 ≃ₜ CayleyStoneCech 0) →* Equiv.Perm (CayleyStoneCech 0) :=
    { toFun := Homeomorph.toEquiv
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  refine ⟨orderOf f, orderOf_pos f, funext fun x ↦ ?_⟩
  have h := congrArg (fun g ↦ e g x) (pow_orderOf_eq_one f)
  simp only [map_pow, map_one] at h
  rw [← Equiv.Perm.iterate_eq_pow] at h
  exact h

/-- **TBE-OP-11549**: some nonmetrizable continuum has a nontrivial countable homeomorphism group
and is not countable dense homogeneous. -/
theorem op11549 : FrontierMined.HomeomorphismObstructionRowMUA11549 := by
  have := CayleyStoneCech.preconnectedSpace 0
  have := (CayleyStoneCech.finiteHomeo 0).out
  exact ⟨CayleyStoneCech 0, inferInstance, inferInstance, CayleyStoneCech.not_rigid 0,
    ⟨inferInstance⟩, CayleyStoneCech.not_cdh 0, inferInstance, inferInstance, inferInstance,
    CayleyStoneCech.not_metrizable 0⟩

end TopologyByExample.OpenProblems.Resolved.CompactifiedNetworks
