/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Products with the Fixed-Point Property and Retract Reflection of Homotopy Properties

This module establishes:

* `TopologyByExample.fixedPointProperty_prod_of_hyperconnected`: if `X` is a Hausdorff space with
  the fixed-point property and `Y` is a nonempty hyperconnected space (every two nonempty open sets
  intersect) with the fixed-point property, then `X × Y` has the fixed-point property.
* `TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract`: a retract of a space with
  torsion-free fundamental group has torsion-free fundamental group.
* `TopologyByExample.asphericalSpace_of_retract`: a retract of an aspherical space is aspherical.
* Product corollaries `not_torsionFreeFundamentalGroupSpace_prod_left` and
  `not_asphericalSpace_prod_left`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

universe u v

/-- A continuous map from a hyperconnected space into a Hausdorff space is constant. -/
theorem continuous_const_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty)
    {g : Y → X} (hg : Continuous g) (y₁ y₂ : Y) : g y₁ = g y₂ := by
  by_contra hne
  obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
  obtain ⟨y, hyU, hyV⟩ := hhyp (g ⁻¹' U) (g ⁻¹' V) (hUo.preimage hg) (hVo.preimage hg)
    ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
  exact Set.disjoint_left.mp hdisj hyU hyV

/-- If `X` is Hausdorff with the fixed-point property and `Y` is nonempty, hyperconnected, and has
the fixed-point property, then `X × Y` has the fixed-point property. -/
theorem fixedPointProperty_prod_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [hX : FixedPointProperty X] [Nonempty Y] [hY : FixedPointProperty Y]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x ↦
    continuous_const_of_hyperconnected hhyp
      (continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id)))
  have hfst : Continuous (fun x : X ↦ (f (x, y₀)).1) :=
    continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const))
  obtain ⟨x₀, hx₀⟩ := hX.out _ hfst
  have hsnd : Continuous (fun y : Y ↦ (f (x₀, y)).2) :=
    continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id))
  obtain ⟨y₁, hy₁⟩ := hY.out _ hsnd
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, y₀)).1 := hconst x₀ y₁ y₀
    _ = x₀ := hx₀

/-- A retract of a space with torsion-free fundamental group has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : TorsionFreeFundamentalGroupSpace Y] : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let φ₁ : FundamentalGroup X x →* FundamentalGroup Y (i x) :=
    FundamentalGroup.mapOfEq i rfl
  let φ₂ : FundamentalGroup Y (i x) →* FundamentalGroup X x :=
    FundamentalGroup.mapOfEq r (hri x)
  have hcomp : ∀ h : FundamentalGroup X x, φ₂ (φ₁ h) = h := fun h ↦ by
    have h1 := FundamentalGroup.mapOfEq_apply i (rfl : i x = i x) h
    have h2 := FundamentalGroup.mapOfEq_apply r (hri x) (φ₁ h)
    change φ₂ (φ₁ h) = h
    rw [h2, h1]
    rcases h with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hri (γ t)).symm) rfl⟩
  have hφ₁_inj : Function.Injective φ₁ := fun a b hab ↦ by
    have := congrArg φ₂ hab
    rwa [hcomp, hcomp] at this
  apply hφ₁_inj
  rw [map_one]
  refine hY.out (i x) (φ₁ g) n hn ?_
  rw [← map_pow, hgn, map_one]

/-- A retract of an aspherical space is aspherical. -/
theorem asphericalSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : AsphericalSpace Y] : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp [f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ by
          change i (H (s, t)) = i (f t)
          exact congrArg i (H.prop' s t ht)
      }⟩)
  let mapR : HomotopyGroup.Pi n Y (i x) → HomotopyGroup.Pi n X x :=
    Quotient.map'
      (fun f ↦ ⟨r.comp f.val, fun t ht ↦ by simp [f.property t ht, hri x]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := r.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp
        map_one_left := fun t ↦ by simp
        prop' := fun s t ht ↦ by
          change r (H (s, t)) = r (f t)
          exact congrArg r (H.prop' s t ht)
      }⟩)
  have hleft : ∀ q : HomotopyGroup.Pi n X x, mapR (mapI q) = q := fun q ↦ by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    refine ⟨{
      toContinuousMap := ContinuousMap.comp f.val ContinuousMap.snd
      map_zero_left := fun t ↦ by simp [hri]
      map_one_left := fun t ↦ by simp
      prop' := fun s t ht ↦ by
        change f t = r (i (f t))
        exact (hri (f t)).symm
    }⟩
  have hsub := hY.out (i x) n hn
  refine ⟨fun a b ↦ ?_⟩
  rw [← hleft a, ← hleft b]
  exact congrArg mapR (Subsingleton.elim (mapI a) (mapI b))

/-- If `X` does not have torsion-free fundamental group and `Y` is nonempty, then `X × Y` does not
have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬TorsionFreeFundamentalGroupSpace X) :
    ¬TorsionFreeFundamentalGroupSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (torsionFreeFundamentalGroupSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

/-- If `X` is not aspherical and `Y` is nonempty, then `X × Y` is not aspherical. -/
theorem not_asphericalSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬AsphericalSpace X) :
    ¬AsphericalSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (asphericalSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

end TopologyByExample
