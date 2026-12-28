/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.RigidCountableHomotopy
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PairLoops

/-!
# Retracts of discrete tail extensions

Discrete tail extensions are quasi-regular. Homotopy and homology groups
of the original space are retracts of the corresponding groups of the
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

theorem quasiRegular : QuasiRegularSpace (DiscreteTailExtension X) := by
  intro U hu hn
  obtain ⟨x, n, hx⟩ := exists_leaf hu hn
  exact ⟨_, open_leaf x n, singleton_nonempty _, closure_minimal Subset.rfl
    (clopen_leaf x n).isClosed |>.trans (singleton_subset_iff.mpr hx)⟩

/-- Reflection of homotopy and homology along the retraction to the roots. -/
theorem groups :
    (AbelianFundamentalGroupSpace (DiscreteTailExtension X) → AbelianFundamentalGroupSpace X) ∧
    (FiniteFundamentalGroupSpace (DiscreteTailExtension X) → FiniteFundamentalGroupSpace X) ∧
    (FinitelyGeneratedFundamentalGroupSpace (DiscreteTailExtension X) →
      FinitelyGeneratedFundamentalGroupSpace X) ∧
    (TorsionFreeFundamentalGroupSpace (DiscreteTailExtension X) →
      TorsionFreeFundamentalGroupSpace X) ∧
    (AsphericalSpace (DiscreteTailExtension X) → AsphericalSpace X) ∧
    (LocalHomotopy.SemiSimple (DiscreteTailExtension X) → LocalHomotopy.SemiSimple X) ∧
    (TrivialFirstHomologySpace (DiscreteTailExtension X) → TrivialFirstHomologySpace X) ∧
    (TorsionFreeHomologySpace (DiscreteTailExtension X) → TorsionFreeHomologySpace X) ∧
    (FinitelyGeneratedHomologySpace (DiscreteTailExtension X) →
      FinitelyGeneratedHomologySpace X) := by
  let i : C(X, DiscreteTailExtension X) := ⟨root, embedding.continuous⟩
  let r : C(DiscreteTailExtension X, X) := ⟨proj, continuous_proj⟩
  have h : LeftInverse r i := leftInverse
  refine ⟨fun _ ↦ abelianFundamentalGroupSpace_of_retract i r h, ?_,
    fun _ ↦ fgFundamentalGroup_of_retract i r h,
    fun _ ↦ torsionFreeFundamentalGroupSpace_of_retract i r h,
    fun _ ↦ asphericalSpace_of_retract i r h,
    fun k ↦ k.of_retract i r h, trivialFirstHomology_of_retract i r h,
    torsionFreeHomology_of_retract i r h, fgHomology_of_retract i r h⟩
  intro k
  refine ⟨fun x ↦ ?_⟩
  have := k.out (i x)
  exact Finite.of_injective _ (fundamental_leftInverse i r h x).injective

end TopologyByExample.DiscreteTailExtension
