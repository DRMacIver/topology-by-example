/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Theorems.FiniteComponentRange

/-!
# Homology equivalences with constant coefficients

This includes a degree-zero test for path connectedness and transfer of
integral acyclicity in either direction along a homology equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Module

namespace TopologyByExample

universe u

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The induced maps on singular homology over R are isomorphisms in all degrees. -/
def HomologyIso (R : Type) [CommRing R] (f : C(X, Y)) : Prop :=
  ∀ n, Bijective (singularHomologyMap R f n)

namespace HomologyIso

variable {R : Type} [CommRing R] {f : C(X, Y)} {g : C(Y, Z)}

/-- The induced linear equivalence in a given degree. -/
def equiv (h : HomologyIso R f) (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R Y n :=
  LinearEquiv.ofBijective (singularHomologyMap R f n).hom (h n)

theorem homotopyEquiv (R : Type) [CommRing R] (e : ContinuousMap.HomotopyEquiv X Y) :
    HomologyIso R e.toFun :=
  fun n ↦ (homotopyEquivSingularHomologyEquiv R e n).bijective

theorem homeomorph (R : Type) [CommRing R] (e : X ≃ₜ Y) :
    HomologyIso R e.toContinuousMap :=
  homotopyEquiv R e.toHomotopyEquiv

theorem id (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    HomologyIso R (ContinuousMap.id X) :=
  homeomorph R (Homeomorph.refl X)

theorem comp (hg : HomologyIso R g) (hf : HomologyIso R f) : HomologyIso R (g.comp f) := by
  intro n
  rw [singularHomologyMap_comp]
  exact (hg n).comp (hf n)

theorem cancel_left (hg : HomologyIso R g) (h : HomologyIso R (g.comp f)) : HomologyIso R f := by
  intro n
  have he := h n
  rw [singularHomologyMap_comp] at he
  exact ((hg n).of_comp_iff' _).mp he

theorem cancel_right (hf : HomologyIso R f) (h : HomologyIso R (g.comp f)) :
    HomologyIso R g := by
  intro n
  have he := h n
  rw [singularHomologyMap_comp] at he
  exact (Bijective.of_comp_iff _ (hf n)).mp he

/-- Infinite component sets are excluded by the finite generation of H₀.
For finite component sets, its rank counts the components. -/
theorem pathConnectedSpace_of_homologyZero (e : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ) :
    PathConnectedSpace X := by
  have := FiniteComponentRange.finite_of_finiteH0 ℤ (Module.Finite.equiv e.symm)
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  have hd : finrank ℤ (SingularHomology ℤ X 0) = 1 := e.finrank_eq.trans (finrank_self ..)
  rw [(singularHomologyZeroEquivFinsupp ℤ X).finrank_eq, finrank_finsupp_self] at hd
  obtain ⟨p, hp⟩ := Fintype.card_eq_one_iff.mp hd
  exact pathConnectedSpace_iff_zerothHomotopy.mpr
    ⟨⟨p⟩, ⟨fun a b ↦ (hp a).trans (hp b).symm⟩⟩

theorem pathConnected_iff (h : HomologyIso ℤ f) :
    PathConnectedSpace X ↔ PathConnectedSpace Y := by
  constructor
  · intro hX
    exact pathConnectedSpace_of_homologyZero ((h.equiv 0).symm.trans
      (pathConnectedSingularHomologyZeroEquiv ℤ))
  · intro hY
    exact pathConnectedSpace_of_homologyZero ((h.equiv 0).trans
      (pathConnectedSingularHomologyZeroEquiv ℤ))

/-- An integral homology equivalence preserves and reflects acyclicity. -/
theorem acyclic_iff (h : HomologyIso ℤ f) : AcyclicSpace X ↔ AcyclicSpace Y := by
  constructor
  · intro hX
    refine ⟨h.pathConnected_iff.mp hX.pathConnected, fun n hn ↦ ?_⟩
    have := hX.vanish n hn
    exact (h.equiv n).symm.toEquiv.subsingleton
  · intro hY
    refine ⟨h.pathConnected_iff.mpr hY.pathConnected, fun n hn ↦ ?_⟩
    have := hY.vanish n hn
    exact (h.equiv n).toEquiv.subsingleton

end HomologyIso

end TopologyByExample
