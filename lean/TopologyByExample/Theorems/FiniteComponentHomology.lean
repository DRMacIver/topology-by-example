/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.FiniteComponentRange
import all TopologyByExample.Theorems.PathComponentTorsion
import all TopologyByExample.Theorems.DispersionHomotopy
import TopologyByExample.Theorems.AsphericalBettiNumbers

/-!
# Homology with finitely many path components

Splitting off a path component preserves singular homology, since every simplex
lies wholly inside or outside the component. This gives a finite induction for
computing homology without any openness assumption on the path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set CategoryTheory

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace FiniteComponentRange

private theorem subset_compl {x : X} (y : ((pathComponent x)ᶜ : Set X)) :
    pathComponent y.val ⊆ (pathComponent x)ᶜ :=
  fun _ hz hx ↦ y.property ((mem_pathComponent_iff.mp hz).symm.mem_pathComponent hx)

private theorem joined_compl {x : X} (y z : ((pathComponent x)ᶜ : Set X))
    (h : Joined y.val z.val) : Joined y z :=
  (show JoinedIn (pathComponent x)ᶜ y.val z.val from
    isPathConnected_pathComponent.subset_pathComponentIn (mem_pathComponent_self y.val)
      (subset_compl y) h).joined_subtype

private noncomputable def component_compl {x : X} (y : ((pathComponent x)ᶜ : Set X)) :
    pathComponent y.val ≃ₜ pathComponent y where
  toFun z := ⟨⟨z.val, subset_compl y z.property⟩, joined_compl y _ z.property⟩
  invFun z := ⟨z.val.val, (mem_pathComponent_iff.mp z.property).map continuous_subtypeVal⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem of_components (P : ∀ (Y : Type u) [TopologicalSpace Y], Prop)
    (base : ∀ (Y : Type u) [TopologicalSpace Y] [IsEmpty Y], P Y)
    (homeo : ∀ {Y Z : Type u} [TopologicalSpace Y] [TopologicalSpace Z],
      (Y ≃ₜ Z) → P Y → P Z)
    (step : ∀ (Y : Type u) [TopologicalSpace Y] (y : Y),
      P (pathComponent y) → P ((pathComponent y)ᶜ : Set Y) → P Y)
    (fin : Finite (ZerothHomotopy X)) (h : ∀ x : X, P (pathComponent x)) : P X := by
  classical
  let := Fintype.ofFinite (ZerothHomotopy X)
  suffices aux : ∀ s : Finset (ZerothHomotopy X), ∀ (Y : Type u) [TopologicalSpace Y]
      (f : Y → ZerothHomotopy X), (∀ y, f y ∈ s) →
      (∀ y z, f y = f z ↔ Joined y z) → (∀ y : Y, P (pathComponent y)) → P Y by
    exact aux Finset.univ X ZerothHomotopy.mk (fun _ ↦ Finset.mem_univ _) (fun _ _ ↦
      Quotient.eq) h
  intro s
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro Y _ f hf hjoin hP
    cases isEmpty_or_nonempty Y with
    | inl he => exact base Y
    | inr hn =>
      let y := Classical.arbitrary Y
      refine step Y y (hP y) (ih _ (Finset.erase_ssubset (hf y)) _
        (fun z ↦ f z.val) ?_ ?_ (fun z ↦ homeo (component_compl z) (hP z.val)))
      · exact fun z ↦ Finset.mem_erase.mpr
          ⟨fun e ↦ z.property ((hjoin y z.val).mp e.symm), hf z.val⟩
      · exact fun z w ↦ (hjoin z.val w.val).trans
          ⟨joined_compl z w, fun hj ↦ hj.map continuous_subtypeVal⟩

/-- A finite family of path components with finitely generated total integral
homology gives finitely generated total integral homology for the whole space. -/
theorem fg_of_components (fin : Finite (ZerothHomotopy X))
    (h : ∀ x : X, FinitelyGeneratedHomologySpace (pathComponent x)) :
    FinitelyGeneratedHomologySpace X := by
  refine of_components FinitelyGeneratedHomologySpace
    (fun _ ↦ CWComplexes.subsingleton_finitelyGeneratedHomology)
    (fun e ↦ (Homeomorph.finitelyGeneratedHomologySpace_iff e).mp) ?_ fin h
  intro Y _ y hl hr
  have hs := CWComplexes.sum_finitelyGeneratedHomology_iff.mpr ⟨hl, hr⟩
  let e (n : ℕ) := (BiconnectedSpace.sumIso y ℤ n).toLinearEquiv
  obtain ⟨N, hN⟩ := hs.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (e n).toEquiv.symm.subsingleton
  · have := hs.fg n
    exact Module.Finite.equiv (e n)

/-- A pseudocompact space has finitely many path components if all are open. -/
theorem finite_of_open [PseudocompactSpace X] (ho : LocalHomotopy.OpenPathComponents X) :
    Finite (ZerothHomotopy X) := by
  classical
  by_contra! h
  let e := Infinite.natEmbedding (ZerothHomotopy X)
  let f (x : X) : ℝ := ↑(Function.invFun e (ZerothHomotopy.mk x) : ℕ)
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_const (y := f x)).congr ?_
    filter_upwards [(LocalHomotopy.paths_iff.mp ho x).mem_nhds (mem_pathComponent_self x)]
      with y hy
    rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent] at hy
    exact congrArg (fun z ↦ (↑(Function.invFun e z : ℕ) : ℝ)) (mem_singleton_iff.mp hy).symm
  obtain ⟨b, hb⟩ :=
    (PseudocompactSpace.bddAbove_and_bddBelow_range (⟨f, hf⟩ : C(X, ℝ))).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  obtain ⟨x, hx⟩ := ZerothHomotopy.mk_surjective (e n)
  apply hn.not_ge
  have hle : f x ≤ b := hb ⟨x, rfl⟩
  rwa [show f x = n by unfold f; rw [hx, Function.leftInverse_invFun e.injective n]] at hle

end FiniteComponentRange

/-- Finite generation of fundamental groups passes to path components. -/
theorem fgFundamentalGroupSpace_pathComponent [h : FinitelyGeneratedFundamentalGroupSpace X]
    (x : X) : FinitelyGeneratedFundamentalGroupSpace (pathComponent x) := by
  refine ⟨fun y ↦ ?_⟩
  have := h.out x
  let e := (pathComponentEquiv x y).symm
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

namespace AveragedCones

open FiniteComponentRange

variable [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
  [FinitelyGeneratedFundamentalGroupSpace X]

/-- The free abelian calculation applies to any finite number of components. -/
theorem fg_finite_paths [TorsionFreeFundamentalGroupSpace X]
    (fin : Finite (ZerothHomotopy X)) : FinitelyGeneratedHomologySpace X := by
  apply fg_of_components fin
  intro x
  have := asphericalSpace_pathComponent x
  have := abelianFundamentalGroupSpace_pathComponent x
  have := fgFundamentalGroupSpace_pathComponent x
  have := torsionFreeFundamentalGroupSpace_pathComponent x
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact fg_homology

/-- Euler characteristic zero supplies the finite component bound. -/
theorem fg_of_euler [TorsionFreeFundamentalGroupSpace X] [h : EulerCharacteristicZeroSpace X] :
    FinitelyGeneratedHomologySpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact fg_finite_paths (finite_of_finiteH0 ℚ (hf 0))

/-- Pseudocompactness supplies the component bound for open path components. -/
theorem fg_of_open [TorsionFreeFundamentalGroupSpace X] [PseudocompactSpace X]
    (ho : LocalHomotopy.OpenPathComponents X) : FinitelyGeneratedHomologySpace X :=
  fg_finite_paths (finite_of_open ho)

end AveragedCones

end TopologyByExample
