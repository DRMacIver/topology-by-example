/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanLeafSizes
public import TopologyByExample.Theorems.PrivateProfile
import all TopologyByExample.Spaces.MarkedProfile

/-!
# Finite cardinal profiles of the Higman orders with private leaves

The 322 leaves give the density and spread. All 32 minimal points of the
opposite order remain minimal in the extension. At most one keeps a
singleton fibre under the choice of multiplicities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Set

namespace TopologyByExample.Cardinals.Unfloored.Examples

attribute [local instance] PointedHigman.finiteBase

private theorem baseProfile : Profile PointedHigman.Base 483 483 322 32 322 32 :=
  private_profile hop_profile

/-- The only closed singleton gives extent one. -/
public theorem pointedHigman : Profile PointedHigman.Space 233289 483 322 32 322 1 := by
  have := PointedHigman.finite
  refine profile_of_inducing PaintedCopies.inducing PaintedCopies.surjective
    baseProfile (by simpa using PointedHigman.size) ?_
  obtain ⟨p, hp⟩ := PointedHigman.hasClosedPoint.exists_isClosed
  have he : {x : PointedHigman.Space | IsClosed ({x} : Set PointedHigman.Space)} = {p} :=
    Set.ext fun x ↦ ⟨fun h ↦ PointedHigman.uniqueClosed x p h hp, fun h ↦ h.symm ▸ hp⟩
  rw [extent_eq_mk_closed, he, mk_singleton, Nat.cast_one]

/-- When every fibre has size at least three the extent is zero. -/
public theorem oddHigman : Profile OddHigman.Space 234255 483 322 32 322 0 := by
  have := OddHigman.finite
  refine profile_of_inducing PaintedCopies.inducing PaintedCopies.surjective
    baseProfile (by simpa using OddHigman.size) ?_
  rw [extent_eq_mk_closed, Nat.cast_zero, mk_eq_zero_iff]
  exact ⟨fun x ↦ OddHigman.not_hasClosedPoint ⟨x.val, x.property⟩⟩

end TopologyByExample.Cardinals.Unfloored.Examples
