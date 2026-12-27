/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FirstPage

/-!
# Coefficient classes in the second calculation

A whole array of normalized closed base coefficients represents zero
exactly when every coefficient class vanishes. A change of coefficients
by coboundaries can be made with primitives just one filtration lower.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {p q : ℕ} {f : E ⟶ B} {C : Charts f X}
  {I : Type*} [Fintype I] {a : Co E}

theorem EqF.elementary_zero {u : Co B} {b : Co E} (hu : Normal p u)
    (hd : d u = 0) (hz : cl u = 0) (hw : W f 2 (d b)) :
    EqF f p (p - 1) (cup (pull f u) b) 0 := by
  cases p with
  | zero =>
    rw [hu.degree_zero_exact hd hz, map_zero, map_zero, LinearMap.zero_apply]
    exact refl _
  | succ p =>
    obtain ⟨t, ht, he⟩ := hu.primitive hd hz
    have hv := weight_pull f ht.pure ht.nrm
    refine ⟨_, hv.rel.cup_right b, ?_⟩
    rw [add_zero, d_cup, d_pull, he, cancel_left]
    exact hv.on_cup hw

theorem EqF.elementary {u v : Co B} {b : Co E} (hu : Normal p u) (hv : Normal p v)
    (hd : d u = 0) (he : d v = 0) (hc : cl u = cl v) (hw : W f 2 (d b)) :
    EqF f p (p - 1) (cup (pull f u) b) (cup (pull f v) b) := by
  have h := elementary_zero (hu.add hv) (by rw [map_add, hd, he, add_zero])
    (by rw [map_add, hc, twice_zero]) hw
  rw [map_add, map_add, LinearMap.add_apply] at h
  exact h.uncancel

namespace FibreBasis

variable (G : FibreBasis C q I) {s t : I → Co B}

theorem second_eq (hs : ∀ i, Normal p (s i)) (ht : ∀ i, Normal p (t i))
    (hd : ∀ i, d (s i) = 0) (he : ∀ i, d (t i) = 0) :
    EqF f p (p - 1) (G.combine s) (G.combine t) ↔ ∀ i, cl (s i) = cl (t i) := by
  constructor
  · intro h i
    have hz := h.cancel
    rw [← G.combine_add] at hz
    have e := G.second_zero (fun j ↦ (hs j).add (ht j)) hz i
    rw [map_add] at e
    exact eq_of_sum_zero e
  · intro h
    exact EqF.sum fun i _ ↦ EqF.elementary (hs i) (ht i) (hd i) (he i) (h i) (G.weight i)

/-- Each second-page class has a unique array of base cohomology classes. -/
theorem second_classes (ha : Pure (p + q) a) (hw : W f p a) (hd : W f (p + 2) (d a)) :
    ∃! t : I → H B, (∀ i, Pure p (t i).val) ∧
      EqF f p (p - 1) a (G.combine (fun i ↦ (t i).val)) := by
  obtain ⟨t, ht, hdt, he⟩ := G.second ha hw hd
  have hp (i : I) : Pure p (cl (t i)).val := (ht i).pure.on_cl
  have h : EqF f p (p - 1) a (G.combine (fun i ↦ (cl (t i)).val)) :=
    (he.weaken le_rfl (Nat.sub_le _ _)).trans
      ((G.second_eq ht (fun i ↦ Normal.from_class (hp i)) hdt (fun _ ↦ H.d_val _)).mpr
        (fun _ ↦ (H.cl_val_eq _).symm))
  refine ⟨fun i ↦ cl (t i), ⟨hp, h⟩, ?_⟩
  rintro s ⟨hs, he'⟩
  funext i
  have e := (G.second_eq (fun i ↦ Normal.from_class (hs i))
    (fun i ↦ Normal.from_class (hp i)) (fun _ ↦ H.d_val _) (fun _ ↦ H.d_val _)).mp
      (he'.symm.trans h) i
  rwa [H.cl_val_eq, H.cl_val_eq] at e

end FibreBasis

end TopologyByExample.CellLike
