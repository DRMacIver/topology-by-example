/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ComponentCozero
public import TopologyByExample.Theorems.GridProperties

/-!
# Finite real images from degree zero homology

Pathwise constancy forces a finite image as soon as the zeroth homology has finite
rank over a field or is finitely generated over the integers. Each cozero set is
then closed, even if individual path components are not open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.FiniteComponentRange

variable {X : Type*} [TopologicalSpace X]

/-- Continuous real functions on an F-space are constant along paths. -/
theorem alongPath [FSpace X] (f : C(X, ℝ)) {x y : X} (p : Path x y) : f x = f y :=
  le_antisymm (le_of_not_gt fun h ↦ SatH.false_of_joined_lt f h ⟨p.symm⟩)
    (le_of_not_gt fun h ↦ SatH.false_of_joined_lt f h ⟨p⟩)

/-- A function constant along paths factors through the finite set of path components. -/
theorem finiteRange (h : Finite (ZerothHomotopy X)) (f : X → ℝ)
    (hp : ∀ ⦃x y⦄, Path x y → f x = f y) : (range f).Finite := by
  apply (finite_range (ZerothHomotopy.lift f hp)).subset
  rintro _ ⟨x, rfl⟩
  exact ⟨.mk x, rfl⟩

/-- The cozero sets of an F-space with finitely many path components are clopen. -/
theorem basicallyDisconnected [FSpace X] (h : Finite (ZerothHomotopy X)) :
    BasicallyDisconnectedSpace X := by
  apply SatF.basicallyDisconnected_of_locallyConstant
  intro f hf s
  have hfin := finiteRange h f (fun _ _ p ↦ alongPath ⟨f, hf⟩ p)
  have heq : f ⁻¹' s = f ⁻¹' (range f \ s)ᶜ := by
    ext x
    simp
  rw [heq]
  exact (hfin.sdiff.isClosed.isOpen_compl).preimage hf

/-- Clopen separation of zero sets bounds every real function if there are only
finitely many path components. -/
theorem pseudocompact [StronglyZeroDimensionalSpace X] (h : Finite (ZerothHomotopy X)) :
    PseudocompactSpace X := by
  constructor
  intro f
  have hfin := finiteRange h f fun x y p ↦
    eq_on_preconnected_of_stronglyZeroDimensional f.continuous
      (isPathConnected_pathComponent (x := x)).isConnected.isPreconnected
      (mem_pathComponent_self x) (show y ∈ pathComponent x from ⟨p⟩)
  exact ⟨hfin.bddAbove, hfin.bddBelow⟩

/-- Degree zero alone suffices, over any nontrivial coefficient ring. -/
theorem finite_of_finiteH0 (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 0)) : Finite (ZerothHomotopy X) :=
  (Module.finite_finsupp_self_iff.mp
    (Module.Finite.equiv (singularHomologyZeroEquivFinsupp R X))).resolve_left (not_subsingleton R)

/-- Only finiteness of the zeroth Betti number is used. -/
theorem basicallyDisconnected_of_euler [FSpace X] [h : EulerCharacteristicZeroSpace X] :
    BasicallyDisconnectedSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact basicallyDisconnected (finite_of_finiteH0 ℚ (hf 0))

/-- The same finiteness bounds all real functions in the strongly zero-dimensional case. -/
theorem pseudocompact_of_euler [StronglyZeroDimensionalSpace X]
    [h : EulerCharacteristicZeroSpace X] : PseudocompactSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact pseudocompact (finite_of_finiteH0 ℚ (hf 0))

/-- Finitely generated integral homology suffices in the F-space case. -/
theorem basicallyDisconnected_of_fg [FSpace X] [FinitelyGeneratedHomologySpace X] :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology

/-- Finitely generated integral homology suffices in the strongly zero-dimensional case. -/
theorem pseudocompact_of_fg [StronglyZeroDimensionalSpace X] [FinitelyGeneratedHomologySpace X] :
    PseudocompactSpace X :=
  pseudocompact SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology

end TopologyByExample.FiniteComponentRange
