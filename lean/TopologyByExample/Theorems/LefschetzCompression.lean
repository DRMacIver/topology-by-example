/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AcyclicFactor
public import TopologyByExample.Theorems.LefschetzParity
import TopologyByExample.Theorems.SparseTwin031

/-!
# Lefschetz numbers for products with a rationally acyclic factor

For a retraction inducing an isomorphism on rational homology, compression
of a self-map along the section and retraction preserves every trace and
hence the Lefschetz number. Moreover every endomorphism of the retract
arises by compression. Apply this to projection away from a rationally
acyclic factor. For compact CW complexes the parity criterion also passes
to such products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function CategoryTheory

namespace TopologyByExample

universe u

namespace Lefschetz

variable {X Z : Type u} [TopologicalSpace X] [TopologicalSpace Z]

/-- When a retraction induces an injection on homology, restricting to the
section and projecting back preserves the trace in that degree. -/
theorem trace_compression (R : Type) [CommRing R] (p : C(Z, X)) (i : C(X, Z))
    (hi : LeftInverse p i) (n : ℕ) (hp : Injective (singularHomologyMap R p n))
    (f : C(Z, Z)) :
    LinearMap.trace R _ (singularHomologyMap R f n).hom =
      LinearMap.trace R _ (singularHomologyMap R (p.comp (f.comp i)) n).hom := by
  have he : p.comp i = ContinuousMap.id X := ContinuousMap.ext hi
  have hs (a : SingularHomology R X n) :
      singularHomologyMap R p n (singularHomologyMap R i n a) = a := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he, singularHomologyMap_id]
    rfl
  let e := LinearEquiv.ofBijective (singularHomologyMap R p n).hom
    ⟨hp, fun a ↦ ⟨_, hs a⟩⟩
  have hm : e.conj (singularHomologyMap R f n).hom =
      (singularHomologyMap R (p.comp (f.comp i)) n).hom := by
    apply LinearMap.ext
    intro a
    have ha : e.symm a = singularHomologyMap R i n a := e.injective
      ((e.apply_symm_apply _).trans (hs a).symm)
    rw [LinearEquiv.conj_apply_apply, ha, singularHomologyMap_comp, singularHomologyMap_comp]
    rfl
  rw [← hm, LinearMap.trace_conj']

/-- Compression along a rational homology retraction preserves the Lefschetz number. -/
theorem number_compression (p : C(Z, X)) (i : C(X, Z)) (hi : LeftInverse p i)
    (hp : ∀ n, Injective (singularHomologyMap ℚ p n)) (f : C(Z, Z)) :
    number f = number (p.comp (f.comp i)) := by
  apply finsum_congr
  intro n
  rw [trace_compression ℚ p i hi n (hp n) f]

/-- The spaces have the same set of Lefschetz numbers. -/
theorem range_number_of_retract (p : C(Z, X)) (i : C(X, Z)) (hi : LeftInverse p i)
    (hp : ∀ n, Injective (singularHomologyMap ℚ p n)) :
    range (number (X := Z)) = range (number (X := X)) := by
  apply Subset.antisymm
  · rintro _ ⟨f, rfl⟩
    exact ⟨_, (number_compression p i hi hp f).symm⟩
  · rintro _ ⟨g, rfl⟩
    refine ⟨i.comp (g.comp p), (number_compression p i hi hp _).trans (congrArg number ?_)⟩
    exact ContinuousMap.ext fun x ↦ (hi _).trans (congrArg g (hi x))

variable {Y : Type u} [TopologicalSpace Y] [h : RationallyAcyclicSpace Y]

/-- For a rationally acyclic second factor, the Lefschetz number of a map
of the product can be computed on any horizontal copy of the first factor. -/
theorem number_prod (y : Y) (f : C(X × Y, X × Y)) :
    number f = number (ContinuousMap.fst.comp (f.comp (AcyclicFactor.incl X y))) := by
  have := h.pathConnected
  exact number_compression _ _ (fun _ ↦ rfl)
    (fun n ↦ (AcyclicFactor.bijective ℚ X h.vanish n).injective) f

/-- Multiplication by a rationally acyclic space preserves the entire set
of Lefschetz numbers. -/
theorem range_number_prod (X : Type u) [TopologicalSpace X] (Y : Type u) [TopologicalSpace Y]
    [hr : RationallyAcyclicSpace Y] :
    range (number (X := X × Y)) = range (number (X := X)) := by
  have := hr.pathConnected
  let y : Y := Classical.arbitrary _
  exact range_number_of_retract ContinuousMap.fst (AcyclicFactor.incl X y) (fun _ ↦ rfl)
    (fun n ↦ (AcyclicFactor.bijective ℚ X hr.vanish n).injective)

/-- A compact CW product with a rationally acyclic factor has the fixed-point
property if every self-map of the other factor has nonzero Lefschetz number. -/
theorem fixedPoint_prod [CompactSpace (X × Y)] [CWComplexSpace (X × Y)]
    (hz : ∀ g : C(X, X), number g ≠ 0) : FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ lefschetz ⟨f, hf⟩ ?_⟩
  obtain ⟨y⟩ := h.pathConnected.nonempty
  rw [number_prod y]
  exact hz _

/-- For compact CW complexes the possible Lefschetz numbers agree and
nonvanishing on the first factor forces fixed points on the product. -/
theorem compactCW_prod (X : Type u) [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] :
    range (number (X := X × Y)) = range (number (X := X)) ∧
      ((∀ g : C(X, X), number g ≠ 0) → FixedPointProperty (X × Y)) := by
  have : T2Space X := CWComplexSpace.t2
  have : CWComplexSpace (X × Y) := CWComplexes.prod_cwComplex_of_locallyCompact_left
  exact ⟨range_number_prod X Y, fixedPoint_prod⟩

end Lefschetz

namespace CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [h : RationallyAcyclicSpace Y] {z : ℤ}

/-- The Euler characteristic is unchanged by a rationally acyclic factor. -/
theorem HasEulerOver.prod_of_rationallyAcyclic (hx : HasEuler X z) : HasEuler (X × Y) z := by
  have := h.pathConnected
  exact HasEulerOver.of_equiv (AcyclicFactor.equiv ℚ X h.vanish) hx

/-- A rationally acyclic factor preserves the odd-Euler fixed-point criterion. -/
theorem fixedPoint_prod_of_odd_euler [CompactSpace X] [CWComplexSpace X]
    [CompactSpace Y] [CWComplexSpace Y] (hz : HasEuler X z) (ho : Odd z)
    (hd : ∀ n, Module.finrank ℚ (SingularHomology ℚ X n) ≤ 1) (f g : C(X × Y, X × Y))
    (hg : (g.comp f).Homotopic (ContinuousMap.id _)) : ∃ x, f x = x := by
  have := h.pathConnected
  have : T2Space X := CWComplexSpace.t2
  have : CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left
  refine fixedPoint_of_odd_euler hz.prod_of_rationallyAcyclic ho (fun n ↦ ?_) f g hg
  exact (AcyclicFactor.equiv ℚ X h.vanish n).finrank_eq.trans_le (hd n)

/-- The corresponding homeomorphism fixed-point property of the product. -/
theorem homeomorphismFixedPoint_prod_of_odd_euler [CompactSpace X] [CWComplexSpace X]
    [CompactSpace Y] [CWComplexSpace Y] (hz : HasEuler X z) (ho : Odd z)
    (hd : ∀ n, Module.finrank ℚ (SingularHomology ℚ X n) ≤ 1) :
    HomeomorphismFixedPointProperty (X × Y) :=
  ⟨fun e ↦ fixedPoint_prod_of_odd_euler hz ho hd e.toContinuousMap e.symm.toContinuousMap
    e.toHomotopyEquiv.left_inv⟩

end CWComplexes

end TopologyByExample
