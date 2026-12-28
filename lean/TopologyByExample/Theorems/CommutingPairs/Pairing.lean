/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommutingPairs.Square
import TopologyByExample.Theorems.CWHopfProjection

/-!
# Evaluating two-dimensional classes

A group cocycle gives a linear functional on rational singular homology
in degree two. On the class from a commuting pair, the functional reads
the alternating part of the cocycle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CWComplexes.Hopf CWComplexes.Hopf.Splitting

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]

/-- Rational functionals obtained from group cocycles and their values
on the classes coming from commuting pairs. -/
theorem pairings (x : X) :
    ∃ E : ∀ C : Loops x → Loops x → ℚ, Cocycle C → SingularHomology ℚ X 2 →ₗ[ℚ] ℚ,
      ∀ g h : Loops x, Commute g h → ∃ z : SingularHomology ℚ X 2,
        ∀ (f : C(X, X)) (C : Loops x → Loops x → ℚ) (hc : Cocycle C),
          E C hc (singularHomologyMap ℚ f 2 z) =
            C (induced x f g) (induced x f h) - C (induced x f h) (induced x f g) := by
  let : ChainCoefficients := ⟨ℚ, inferInstance⟩
  let L (C : Loops x → Loops x → ℚ) : Z X 2 →ₗ[ℚ] ℚ :=
    (onChains C).comp (Z X 2).subtype
  have k (C : Loops x → Loops x → ℚ) (hc : Cocycle C) :
      LinearMap.ker (q X 2) ≤ LinearMap.ker (L C) := by
    intro z hz
    obtain ⟨b, hb⟩ := (boundary X 2 z).mp hz
    change onChains C z.val = 0
    rw [← hb]
    exact onChains_boundary hc b
  let E (C) (hc : Cocycle C) := (q X 2).liftOfSurjective (onto X 2) ⟨L C, k C hc⟩
  have e (C) (hc : Cocycle C) (z : Z X 2) : E C hc (q X 2 z) = onChains C z.val :=
    LinearMap.equivOfSurjective_apply (onto X 2) (k C hc)
  refine ⟨E, fun g h gh ↦ ?_⟩
  obtain ⟨z, hz, hz'⟩ := square_cycle gh
  let u : Z X 2 := ⟨z, (cycle X 1 z).mpr hz⟩
  refine ⟨q X 2 u, fun f C hc ↦ ?_⟩
  obtain ⟨y, hy, hq⟩ := map_cycle X f 2 u
  exact (congrArg (E C hc) hq.symm).trans ((e C hc y).trans
    ((congrArg (onChains C) hy).trans (hz' f C)))

end TopologyByExample.PolygonCover
