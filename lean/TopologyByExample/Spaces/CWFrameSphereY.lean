/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameSphereCover

/-!
# The five sphere classes in the nine-point order

The four threshold maps give coordinates dual to the first four sphere
inclusions. The long edge from zero to four then represents their sum.
A further map which singles out point one shows that reversing the long
edge negates its class, without a choice of orientation on the sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFrame

open Set CategoryTheory FinitePoset FinitePoset.DoubleCylinder

variable (R : Type) [CommRing R]

private theorem fixes (p : Y →o S) (u : S →o Y) (h : ∀ t, p (u t) = t)
    (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap p) 2
      (singularHomologyMap R (continuousMap u) 2 x) = x := by
  have e : (continuousMap p).comp (continuousMap u) = ContinuousMap.id S :=
    ContinuousMap.ext h
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, e, singularHomologyMap_id]
  rfl

private theorem kills (p : Y →o S) (u : S →o Y) (h : ∃ a : S, ∀ t, a ≤ p (u t))
    (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap p) 2
      (singularHomologyMap R (continuousMap u) 2 x) = 0 := by
  obtain ⟨a, ha⟩ := h
  let f : C(S, Ici a) := ⟨fun t ↦ ⟨p (u t), ha t⟩,
    ((continuousMap p).comp (continuousMap u)).continuous.subtype_mk _⟩
  have := contractibleSpace_Ici a
  have : Subsingleton (SingularHomology R (Ici a) 2) :=
    contractible_singularHomology_subsingleton R (by decide)
  have e : (continuousMap p).comp (continuousMap u) = (mvInclUToX (Ici a)).comp f := rfl
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, e, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, Subsingleton.elim (singularHomologyMap R f 2 x) 0, map_zero]

private def readCuts :
    SingularHomology R Y 2 →ₗ[R] (Fin 4 → SingularHomology R S 2) :=
  LinearMap.pi fun j ↦ (singularHomologyMap R (continuousMap (cut j)) 2).hom

private theorem read_edge (i : Fin 4) (x : SingularHomology R S 2) :
    readCuts R (singularHomologyMap R (continuousMap (edge i.castSucc)) 2 x) =
      Pi.single i x := by
  funext j
  by_cases h : j = i
  · subst j
    rw [Pi.single_eq_same]
    exact fixes R _ _ (cut_edge i) x
  rw [Pi.single_eq_of_ne h]
  have hj : ∀ i j : Fin 4, j ≠ i → ∃ a : S, ∀ t : S, a ≤ cut j (edge i.castSucc t) := by
    decide +kernel
  exact kills R _ _ (hj i j h) x

private theorem read_sum (c : Fin 4 → SingularHomology R S 2) :
    readCuts R (∑ i : Fin 4, singularHomologyMap R (continuousMap (edge i.castSucc)) 2 (c i)) =
      c := by
  rw [map_sum]
  simp_rw [read_edge]
  funext j
  simp [Finset.sum_apply, Pi.single_apply]

private theorem read_bijective : Function.Bijective (readCuts R) := by
  refine ⟨?_, fun c ↦ ⟨_, read_sum R c⟩⟩
  intro x y h
  obtain ⟨c, rfl⟩ := generatedY R 2 (by decide) x
  obtain ⟨d, rfl⟩ := generatedY R 2 (by decide) y
  rw [read_sum, read_sum] at h
  rw [h]

/-- The four threshold maps identify second homology with four copies of that of the sphere. -/
public def secondY : SingularHomology R Y 2 ≃ₗ[R] (Fin 4 → SingularHomology R S 2) :=
  LinearEquiv.ofBijective _ (read_bijective R)

/-- Each of the first four sphere inclusions is a summand inclusion. -/
public theorem secondY_edge (i : Fin 4) (x : SingularHomology R S 2) :
    secondY R (singularHomologyMap R (continuousMap (edge i.castSucc)) 2 x) =
      Pi.single i x :=
  read_edge R i x

private theorem long_edge (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (E 0 4)) 2 x =
      ∑ i : Fin 4, singularHomologyMap R (continuousMap (edge i.castSucc)) 2 x := by
  apply (read_bijective R).injective
  rw [read_sum R (fun _ ↦ x)]
  funext j
  have h : ∀ j : Fin 4, ∀ t : S, cut j (E 0 4 t) = t := by decide +kernel
  exact fixes R _ _ (h j) x

private def isolatePoint (x : Y) : S :=
  ⟨if x.val = 1 then 1 else if x.val < 5 then 0 else x.val - 3, by
    have hx : x.val < 9 := x.lt
    change _ < 6
    split_ifs <;> omega⟩

private def isolate : Y →o S where
  toFun := isolatePoint
  monotone' x y := (show ∀ x y : Y, x ≤ y → isolatePoint x ≤ isolatePoint y by decide +kernel) x y

/-- The last cyclic edge is the negative of the sum of the first four. -/
public theorem secondY_last (x : SingularHomology R S 2) :
    secondY R (singularHomologyMap R (continuousMap (edge 4)) 2 x) = fun _ ↦ -x := by
  have h := congrArg (singularHomologyMap R (continuousMap isolate) 2) (long_edge R x)
  rw [map_sum, Fin.sum_univ_four] at h
  have h₀ := kills R isolate (E 0 4) (by decide +kernel) x
  have h₁ := fixes R isolate (edge 0) (by decide +kernel) x
  have h₂ := kills R isolate (edge 2) (by decide +kernel) x
  have h₃ := kills R isolate (edge 3) (by decide +kernel) x
  rw [h₀, show (0 : Fin 4).castSucc = 0 from rfl, show (1 : Fin 4).castSucc = 1 from rfl,
    show (2 : Fin 4).castSucc = 2 from rfl, show (3 : Fin 4).castSucc = 3 from rfl,
    h₁, h₂, h₃, add_zero, add_zero] at h
  funext j
  have he : (continuousMap (cut j)).comp (continuousMap (edge 4)) =
      (continuousMap isolate).comp (continuousMap (edge 1)) :=
    ContinuousMap.ext ((show ∀ j : Fin 4, ∀ t : S, cut j (edge 4 t) = isolate (edge 1 t) by
      decide +kernel) j)
  change singularHomologyMap R (continuousMap (cut j)) 2
      (singularHomologyMap R (continuousMap (edge 4)) 2 x) = -x
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he,
    singularHomologyMap_comp, ConcreteCategory.comp_apply]
  exact eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact h.symm)

end TopologyByExample.CWFrame
