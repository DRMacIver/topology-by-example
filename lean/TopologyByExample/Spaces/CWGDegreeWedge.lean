/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeHomology

/-!
# The fold map on the homology of a wedge

For a pointed space with a pointedly contractible open neighbourhood of its
basepoint, the inclusions of the two summands generate homology in degrees at
least two by the open cover from WedgeHomology. Thus the map induced by folding
the wedge is the sum of the two retraction maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGDegree

open Set WedgeAt

variable {X : Type} [TopologicalSpace X] (w : X)

/-- The identification of both summands with the common space. -/
def fold : C(WedgeAt X X w w, X) :=
  ⟨paste id id, continuous_paste continuous_id continuous_id rfl⟩

/-- Retraction onto the first copy. -/
def first : C(WedgeAt X X w w, X) := ⟨retractLeft, continuous_retractLeft⟩

/-- Retraction onto the second copy. -/
def second : C(WedgeAt X X w w, X) := ⟨retractRight, continuous_retractRight⟩

private def inclL : C(X, WedgeAt X X w w) := ⟨inl, continuous_inl⟩

private def inclR : C(X, WedgeAt X X w w) := ⟨inr, continuous_inr⟩

/-- Composition applied to a class. -/
theorem push_comp {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (f : C(Y, Z)) (g : C(X, Y)) (n : ℕ) (z : SingularHomology ℤ X n) :
    singularHomologyMap ℤ f n (singularHomologyMap ℤ g n z) =
      singularHomologyMap ℤ (f.comp g) n z := by
  rw [singularHomologyMap_comp]
  rfl

private theorem const_zero (n : ℕ) (z : SingularHomology ℤ X (n + 1)) :
    singularHomologyMap ℤ (ContinuousMap.const X w) (n + 1) z = 0 := by
  let p : C(X, Unit) := ContinuousMap.const X ()
  let q : C(Unit, X) := ContinuousMap.const Unit w
  have : Subsingleton (SingularHomology ℤ Unit (n + 1)) :=
    totallyDisconnected_singularHomology_subsingleton ℤ (by omega)
  rw [show ContinuousMap.const X w = q.comp p from rfl, ← push_comp,
    Subsingleton.elim (singularHomologyMap ℤ p (n + 1) z) 0, map_zero]

variable [T1Space X] {w} {A : Set X}

private theorem decompose (hA : IsOpen A) (hw : w ∈ A)
    (c : PointedContraction (⟨w, hw⟩ : A)) (n : ℕ)
    (z : SingularHomology ℤ (WedgeAt X X w w) (n + 2)) :
    ∃ a b, z = singularHomologyMap ℤ (inclL w) (n + 2) a +
      singularHomologyMap ℤ (inclR w) (n + 2) b := by
  let U := wedgeRegion w w univ A
  let V := wedgeRegion w w A univ
  have hu : IsOpen U := isOpen_univ.inter (hA.preimage continuous_retractRight)
  have hv : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have hi : U ∩ V = wedgeRegion w w A A := region_inter
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X X w w)) :=
    hi.symm ▸ regionContractible hw hw c c
  have : Subsingleton (SingularHomology ℤ (U ∩ V : Set (WedgeAt X X w w)) (n + 1)) :=
    contractible_singularHomology_subsingleton ℤ (by omega)
  obtain ⟨⟨a, b⟩, hab⟩ :=
    (mayerVietoris_exact_right ℤ hu hv (region_cover hw hw) (n + 1) z).mp (Subsingleton.elim _ _)
  let l : ContinuousMap.HomotopyEquiv U X := regionHomotopyEquivLeft hw c
  let r : ContinuousMap.HomotopyEquiv V X :=
    regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft hw c)
  obtain ⟨a', ha⟩ := (homotopyEquivSingularHomologyEquiv ℤ l.symm (n + 2)).surjective a
  obtain ⟨b', hb⟩ := (homotopyEquivSingularHomologyEquiv ℤ r.symm (n + 2)).surjective b
  change singularHomologyMap ℤ l.invFun (n + 2) a' = a at ha
  change singularHomologyMap ℤ r.invFun (n + 2) b' = b at hb
  have hr : (mvInclVToX V).comp r.invFun = inclR w :=
    ContinuousMap.ext fun x ↦ swap_inl x
  refine ⟨a', b', ?_⟩
  rw [← hab, mayerVietorisOut_apply, ← ha, ← hb, push_comp, push_comp, hr]
  rfl

/-- The homology map induced by folding a wedge is the sum of the two projections. -/
theorem fold_sum (hA : IsOpen A) (hw : w ∈ A) (c : PointedContraction (⟨w, hw⟩ : A))
    (n : ℕ) (z : SingularHomology ℤ (WedgeAt X X w w) (n + 2)) :
    singularHomologyMap ℤ (fold w) (n + 2) z =
      singularHomologyMap ℤ (first w) (n + 2) z + singularHomologyMap ℤ (second w) (n + 2) z := by
  have fl : (fold w).comp (inclL w) = (first w).comp (inclL w) :=
    ContinuousMap.ext fun x ↦ (paste_inl id id x).trans (retractLeft_inl x).symm
  have fr : (fold w).comp (inclR w) = (second w).comp (inclR w) :=
    ContinuousMap.ext fun x ↦ (paste_inr id id rfl x).trans (retractRight_inr x).symm
  have lr : (first w).comp (inclR w) = ContinuousMap.const X w :=
    ContinuousMap.ext retractLeft_inr
  have rl : (second w).comp (inclL w) = ContinuousMap.const X w :=
    ContinuousMap.ext retractRight_inl
  obtain ⟨a, b, rfl⟩ := decompose hA hw c n z
  simp only [map_add, push_comp, fl, fr, lr, rl, const_zero, zero_add, add_zero]

end TopologyByExample.CWGDegree
