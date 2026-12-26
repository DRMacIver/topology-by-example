/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase

/-!
# When Mayer–Vietoris gives a direct sum

Vanishing on the intersection in adjacent degrees identifies homology of
a union with the sum of the homologies of the two open sets. For degree
one we use path connectedness in place of vanishing in degree zero. The
sum map may be computed on any homotopy equivalent models of the two sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample

universe u

variable (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X] {U V : Set X}
  (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)

include hU hV hc in
/-- Vanishing on the intersection gives injectivity of the sum map. -/
theorem mayerVietorisOut_injective_of_subsingleton_inter (n : ℕ)
    [Subsingleton (SingularHomology R (U ∩ V : Set X) n)] :
    Injective (mayerVietorisOut R U V n) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  obtain ⟨b, rfl⟩ := (mayerVietoris_exact_mid R hU hV hc n a).mp ha
  rw [Subsingleton.elim b 0, map_zero]

include hU hV hc in
/-- Vanishing on the intersection gives surjectivity one degree higher. -/
theorem mayerVietorisOut_surjective_of_subsingleton_inter (n : ℕ)
    [Subsingleton (SingularHomology R (U ∩ V : Set X) n)] :
    Surjective (mayerVietorisOut R U V (n + 1)) :=
  fun a ↦ (mayerVietoris_exact_right R hU hV hc n a).mp (Subsingleton.elim _ _)

/-- With zero homology on the two sides in degree `n + 1` and an injective
sum map in degree `n`, the boundary map is an isomorphism. -/
theorem mayerVietorisBoundary_bijective_of_injective_out (n : ℕ)
    [Subsingleton (SingularHomology R U (n + 1))]
    [Subsingleton (SingularHomology R V (n + 1))]
    (hi : Injective (mayerVietorisOut R U V n)) :
    Bijective (mayerVietorisBoundary R hU hV hc n) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨b, rfl⟩ := (mayerVietoris_exact_right R hU hV hc n a).mp ha
    rw [Subsingleton.elim b 0, map_zero]
  · intro a
    refine (mayerVietoris_exact_left R hU hV hc n a).mp (hi ?_)
    rw [map_zero]
    exact (mayerVietoris_exact_mid R hU hV hc n _).mpr ⟨a, rfl⟩

include hU hV hc in
/-- For two open sets covering the space with contractible intersection,
the Mayer–Vietoris sum map is bijective in positive degrees. -/
theorem mayerVietorisOut_bijective_of_contractible_inter
    [ContractibleSpace (U ∩ V : Set X)] (n : ℕ) :
    Bijective (mayerVietorisOut R U V (n + 1)) := by
  have vanish (m : ℕ) : Subsingleton (SingularHomology R (U ∩ V : Set X) (m + 1)) :=
    contractible_singularHomology_subsingleton R (Nat.succ_pos _)
  have := vanish n
  refine ⟨mayerVietorisOut_injective_of_subsingleton_inter R hU hV hc _, ?_⟩
  cases n with
  | zero => exact CWManifolds.mayerVietorisOut_one_surjective_of_pathConnected_inter R hU hV hc
  | succ n =>
    have := vanish n
    exact mayerVietorisOut_surjective_of_subsingleton_inter R hU hV hc _

/-- The sum map stays bijective after precomposing both inclusions with
homotopy equivalences. -/
theorem bijective_coprod_homology_of_mayerVietorisOut {Y Z : Type u}
    [TopologicalSpace Y] [TopologicalSpace Z] {n : ℕ}
    (hm : Bijective (mayerVietorisOut R U V n))
    (e : ContinuousMap.HomotopyEquiv Y U) (f : ContinuousMap.HomotopyEquiv Z V)
    {i : C(Y, X)} {j : C(Z, X)}
    (hi : i = (mvInclUToX U).comp e.toFun) (hj : j = (mvInclVToX V).comp f.toFun) :
    Bijective ((singularHomologyMap R i n).hom.coprod (singularHomologyMap R j n).hom) := by
  let g := LinearEquiv.prodCongr (homotopyEquivSingularHomologyEquiv R e n)
    (homotopyEquivSingularHomologyEquiv R f n)
  rw [hi, hj, singularHomologyMap_comp, singularHomologyMap_comp]
  exact hm.comp g.bijective

end TopologyByExample
