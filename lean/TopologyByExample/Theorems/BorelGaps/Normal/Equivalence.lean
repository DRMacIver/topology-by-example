/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Normal.Columns

/-!
# Equivalence of the conventions for generation from FIN

On infinite ground sets, allowing finite summands and finite direct
sums gives exactly the class obtained by starting with FIN on the
natural numbers and taking only sequence sums, bijections and orthogonals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {I : Set (Set X)}

/-- Normalise every direct sum in a generation proof, keeping only
countably infinite ground types and sums indexed by the natural numbers. -/
theorem Generated.fromFinOmega_of_infinite (h : Generated I) :
    Infinite X → FromFinOmega I := by
  induction h with
  | fin X =>
    intro hi
    exact FromFinOmega.finite_sets X
  | dual _ ih => exact fun hi ↦ .dual (ih hi)
  | sum h ih =>
    intro hi
    exact fromFinOmega_directSum h ih
  | iso e _ ih =>
    intro hi
    exact .iso e (ih (Infinite.of_injective e e.injective))

/-- On any infinite ground set it suffices to start with FIN on ℕ and
to use only sums indexed by ℕ, bijections and orthogonals. -/
theorem fromFinOmega_iff_generated [Infinite X] : FromFinOmega I ↔ Generated I :=
  ⟨fun h ↦ h.fromFin.generated, fun h ↦ h.fromFinOmega_of_infinite inferInstance⟩

/-- On an infinite ground set, generation using arbitrary countable
carriers is equivalent to generation from FIN by bijections, orthogonals
and nonempty finite or countably infinite sums. -/
theorem fromFin_iff_generated [Infinite X] : FromFin I ↔ Generated I :=
  ⟨FromFin.generated, fun h ↦ (fromFinOmega_iff_generated.mpr h).fromFin⟩

/-- Without any size hypothesis the only extra requirement is infinitude. -/
theorem fromFin_iff_infinite_and_generated : FromFin I ↔ Infinite X ∧ Generated I :=
  ⟨fun h ↦ ⟨h.infinite, h.generated⟩,
    fun h ↦ (h.2.fromFinOmega_of_infinite h.1).fromFin⟩

/-- The two conventions starting with FIN on ℕ agree on all ground sets. -/
theorem fromFinOmega_iff_fromFin : FromFinOmega I ↔ FromFin I :=
  ⟨FromFinOmega.fromFin, fun h ↦ h.generated.fromFinOmega_of_infinite h.infinite⟩

/-- Nonempty finite sums are available even with only the sequence sum rule. -/
theorem FromFinOmega.sum_nonempty {ι : Type} [Countable ι] [Nonempty ι]
    {Y : ι → Type} {J : ∀ i, Set (Set (Y i))} (h : ∀ i, FromFinOmega (J i)) :
    FromFinOmega (directSum J) :=
  fromFinOmega_iff_fromFin.mpr (.sum fun i ↦ (h i).fromFin)

end TopologyByExample.Alpha.Transversal.Separation
