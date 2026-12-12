/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCrossMV
public import TopologyByExample.Wip.FiniteT0FastSixProduct
public import TopologyByExample.Wip.FiniteT0FastCross

/-!
# Homology spheres from acyclic spaces with a six-point open circle

Take the pairs with at least one coordinate on the circle. The two cylinders
have the homology of a circle and meet in a homology torus. The two axes
map independently to the cylinders, so the only surviving positive homology
comes from the top class of the torus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set

namespace TopologyByExample.FinitePoset.HigmanAspherical

open CrossMV AsphericalUnion

variable {R : Type} [CommRing R]

private def dropZero {M N : Type} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N] [Subsingleton M] (e : N ≃ₗ[R] R) :
    (M × N) ≃ₗ[R] R where
  toFun p := e p.2
  map_add' _ _ := by simp
  map_smul' _ _ := by simp
  invFun r := (0, e.symm r)
  left_inv p := Prod.ext (Subsingleton.elim _ _) (e.symm_apply_apply _)
  right_inv r := e.apply_symm_apply r

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] {A : Set X}

private def cylinderOne {Y : Type} [TopologicalSpace Y]
    (hz : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R X n)) (e : Y ≃ₜ circle6Code.Space × X) :
    SingularHomology R Y 1 ≃ₗ[R] R := by
  have := hz 1 le_rfl
  exact (homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv 1).trans
    ((sixProdEquiv R X 0).trans (dropZero (pathConnectedSingularHomologyZeroEquiv R)))

omit [PathConnectedSpace X] in
private theorem cylinderHigher {Y : Type} [TopologicalSpace Y]
    (hz : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R X n))
    (e : Y ≃ₜ circle6Code.Space × X) (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R Y (n + 1)) := by
  have := hz n hn
  have := hz (n + 1) (by omega)
  exact ((homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv (n + 1)).trans
    (sixProdEquiv R X n)).toEquiv.subsingleton

/-- Homology in all positive degrees of the union of the cylinders. -/
theorem sixUnion [IsNoetherianRing R] (ha : IsOpen A) (e : circle6Code.Space ≃ₜ A)
    (hz : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R X n)) :
    let T := A ×ˢ (univ : Set X) ∪ (univ : Set X) ×ˢ A
    Nonempty (SingularHomology R T 3 ≃ₗ[R] R) ∧
      ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology R T n) := by
  intro T
  let U : Set T := Subtype.val ⁻¹' (A ×ˢ (univ : Set X))
  let V : Set T := Subtype.val ⁻¹' ((univ : Set X) ×ˢ A)
  have hu : IsOpen U := (ha.prod isOpen_univ).preimage continuous_subtypeVal
  have hv : IsOpen V := (isOpen_univ.prod ha).preimage continuous_subtypeVal
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ x.property
  let eu : U ≃ₜ circle6Code.Space × X :=
    (nested subset_union_left).trans ((Homeomorph.Set.prod A univ).trans
      (e.symm.prodCongr (Homeomorph.Set.univ X)))
  let ev : V ≃ₜ circle6Code.Space × X :=
    (nested subset_union_right).trans ((Homeomorph.Set.prod univ A).trans
      ((Homeomorph.prodComm _ _).trans (e.symm.prodCongr (Homeomorph.Set.univ X))))
  let ew : (U ∩ V : Set T) ≃ₜ circle6Code.Space × circle6Code.Space := by
    have h : U ∩ V = (Subtype.val ⁻¹' (A ×ˢ A) : Set T) := by
      ext x
      simp [U, V]
    exact (Homeomorph.setCongr h).trans ((nested (show A ×ˢ A ⊆ T from
      fun _ hx ↦ Or.inl ⟨hx.1, trivial⟩)).trans
      ((Homeomorph.Set.prod A A).trans (e.symm.prodCongr e.symm)))
  have : PathConnectedSpace (U ∩ V : Set T) :=
    ew.symm.surjective.pathConnectedSpace ew.symm.continuous
  let a := e ⟨0, by decide⟩
  let f : C(circle6Code.Space, X) := ⟨fun x ↦ (e x).val, continuous_subtypeVal.comp e.continuous⟩
  let i : C(circle6Code.Space, (U ∩ V : Set T)) :=
    ⟨fun x ↦ ⟨⟨(f x, a.val), Or.inl ⟨(e x).property, trivial⟩⟩,
      ⟨(e x).property, trivial⟩, ⟨trivial, a.property⟩⟩,
      ((f.continuous.prodMk continuous_const).subtype_mk _).subtype_mk _⟩
  let j : C(circle6Code.Space, (U ∩ V : Set T)) :=
    ⟨fun x ↦ ⟨⟨(a.val, f x), Or.inr ⟨trivial, (e x).property⟩⟩,
      ⟨a.property, trivial⟩, ⟨trivial, (e x).property⟩⟩,
      ((continuous_const.prodMk f.continuous).subtype_mk _).subtype_mk _⟩
  let g : C(X, V) := ⟨fun y ↦ ⟨⟨(y, a.val), Or.inr ⟨trivial, a.property⟩⟩,
    trivial, a.property⟩, ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _⟩
  let k : C(X, U) := ⟨fun y ↦ ⟨⟨(a.val, y), Or.inl ⟨a.property, trivial⟩⟩,
    a.property, trivial⟩, ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _⟩
  have := hz 1 le_rfl
  have h1 := axes i j (ContinuousMap.fst.comp eu.toContinuousMap)
    (ContinuousMap.fst.comp ev.toContinuousMap)
    (ContinuousMap.ext fun x ↦ e.symm_apply_apply x)
    (ContinuousMap.ext fun x ↦ e.symm_apply_apply x)
    (axis_zero f g) (axis_zero f k) (sixH1 R) (cylinderOne hz eu) (cylinderOne hz ev)
    ((homotopyEquivSingularHomologyEquiv R ew.toHomotopyEquiv 1).trans
      ((sixProdEquiv R _ 0).trans ((sixH1 R).prodCongr (pathConnectedSingularHomologyZeroEquiv R))))
  have := cylinderHigher hz eu 1 le_rfl
  have := cylinderHigher hz ev 1 le_rfl
  have := sixHigher R 1 le_rfl
  have high (m : ℕ) (hm : 1 ≤ m) :
      Nonempty (SingularHomology R T (m + 2) ≃ₗ[R]
        (SingularHomology R circle6Code.Space (m + 1) ×
          SingularHomology R circle6Code.Space m)) := by
    have := cylinderHigher hz eu m (by omega)
    have := cylinderHigher hz ev m (by omega)
    have := cylinderHigher hz eu (m + 1) (by omega)
    have := cylinderHigher hz ev (m + 1) (by omega)
    exact ⟨(shift hu hv hc (m + 1)).trans
      ((homotopyEquivSingularHomologyEquiv R ew.toHomotopyEquiv (m + 1)).trans
        (sixProdEquiv R _ m))⟩
  constructor
  · exact ⟨(high 1 le_rfl).some.trans (dropZero (sixH1 R))⟩
  intro n hn hn3
  by_cases h : n = 1
  · subst n
    exact vanish hu hv hc 0 (injective_zero R) h1.2
  by_cases h' : n = 2
  · subst n
    exact vanish hu hv hc 1 h1.1 (fun y ↦ ⟨0, Subsingleton.elim _ y⟩)
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 3 := ⟨n - 3, by omega⟩
  have := sixHigher R (m + 1) (by omega)
  have := sixHigher R m (by omega)
  exact (high (m + 1) (by omega)).some.toEquiv.subsingleton

assert_standard_axioms sixUnion

end TopologyByExample.FinitePoset.HigmanAspherical
