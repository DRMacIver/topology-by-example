/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Alignment
public import TopologyByExample.Theorems.TriangleGroups.Normal
public import TopologyByExample.Theorems.TriangleGroups.Endomorphisms

/-!
# Endomorphisms of the perfect triangle fibre product

Alignment of the generating rotations and the centralizer argument give
rigidity of both factors. Their finite labels then permit only inner
automorphisms and the trivial homomorphism on the fibre product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups

namespace Signature

theorem rigid (t : Signature) : t.Rigid where
  normal := no_commuting t
  torsion x _ _ hk he := atVertex_of_pow x hk he
  marked := align

end Signature

namespace Letters

theorem trivial_or_inner (F : Gamma →* Gamma) :
    F = 1 ∨ ∃ u, ∀ z, F z = u * z * u⁻¹ :=
  endomorphisms Signature.first.rigid Signature.second.rigid F

end Letters

end TopologyByExample.TriangleGroups
