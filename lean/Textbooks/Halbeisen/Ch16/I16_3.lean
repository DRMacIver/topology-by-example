/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.3: Mostowski's collapsing theorem

At the set level, for a set model `(M, ∈)` whose membership relation is extensional, there is a map `π` on
the sets such that the image `N = π[M]` is transitive and `π` is a bijection from `M` onto `N` that preserves
and reflects membership on `M`. Such a map is unique on `M`. The statement is about the sets `M` and `N` of
Chapter 3, so it uses `ZFSet` and the local construction `collapseImage` for the image `π[M]`, and the
`IsExtensionalSetModel` notion of the glossary. The map is total, and only its values on `M` are constrained.

Not formalized (class `DEFERRED_META`): the framing relative to a model `V` of ZFC, and the hypothesis that the
set model satisfies a finite fragment `ZFC*` of ZFC. Only the consequence of that hypothesis that the proof uses,
the extensionality of membership on `M`, is assumed directly. The collapsing map and its uniqueness are stated
inside `ZFSet`, which is a model of ZFC, and not in a model `V` of ZFC.

Degenerate case: when `M` is empty the statement holds with `π` the empty map, since the image is empty and so
transitive; no extra hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 16.3 (local construction): the set `π[M]` of the images of the members of `M` under a map
`π`, which is the set `N` of the theorem. -/
noncomputable def collapseImage (M : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun x : ↥M => π x)

/-- Halbeisen 16.3 (local definition): the map `π` is a Mostowski collapse of `M` when its image
`N = π[M]` is transitive, and `π` maps `M` bijectively onto `N` with `y ∈ x` if and only if `π y ∈ π x`
for all `x, y ∈ M`. -/
def IsCollapseOf (M : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) : Prop :=
  (collapseImage M π).IsTransitive ∧
    Set.BijOn π (M : Set ZFSet.{u}) ((collapseImage M π : ZFSet.{u}) : Set ZFSet.{u}) ∧
    ∀ x ∈ M, ∀ y ∈ M, (y ∈ x ↔ π y ∈ π x)

/-- Halbeisen 16.3 (Mostowski's collapsing theorem). Let `M` be a set whose membership relation is
extensional. Then there is a map `π` such that `π[M]` is transitive and `π` is an isomorphism of `(M, ∈)`
onto `(π[M], ∈)`. Any two such maps agree on `M`. -/
theorem exists_unique_mostowski_collapse (M : ZFSet.{u}) (hM : IsExtensionalSetModel M) :
    ∃ π : ZFSet.{u} → ZFSet.{u}, IsCollapseOf M π ∧
      ∀ π' : ZFSet.{u} → ZFSet.{u}, IsCollapseOf M π' → ∀ x ∈ M, π' x = π x := by
  sorry

end Halbeisen
