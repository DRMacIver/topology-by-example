/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness
import Mathlib.Topology.Homotopy.Product
import Mathlib.SetTheory.Cardinal.Free

/-!
# Homotopy groups of disjoint sums

At a point of a clopen retract, the inclusion induces isomorphisms of all positive
homotopy groups. Apply this to both summands, retracting the other to the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology CategoryTheory Function
open scoped unitInterval

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed {Z : Type*} [TopologicalSpace Z] [PreconnectedSpace Z]
    (i : C(X, Y)) (r : C(Y, X)) (hi : IsClopen (range i)) (hr : LeftInverse r i)
    {x : X} {f : Z → Y} (hf : Continuous f) {z : Z} (hz : f z = i x) (t : Z) :
    i (r (f t)) = f t := by
  have he : f ⁻¹' range i = univ := (hi.preimage hf).eq_univ ⟨z,x,hz.symm⟩
  obtain ⟨a,ha⟩ : f t ∈ range i := (show t ∈ f ⁻¹' range i by rw [he]; trivial)
  rw [← ha, hr a]

private noncomputable def fundamentalEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (i x) where
  toFun := FundamentalGroup.mapOfEq i (rfl : i x = i x)
  invFun := FundamentalGroup.mapOfEq r (hr x)
  left_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hr (γ t)).symm) rfl⟩
  right_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast
      (by ext t; exact (fixed i r hi hr γ.continuous γ.source t).symm) rfl⟩
  map_mul' := map_mul (FundamentalGroup.mapOfEq i (rfl : i x = i x))

private noncomputable def higherMap (n : ℕ) (i : C(X, Y)) {x : X} {y : Y} (h : i x = y) :
    HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y y :=
  Quotient.map
    (fun f ↦ ⟨i.comp f.val, fun u hu ↦ (congrArg i (f.property u hu)).trans h⟩)
    (fun _ _ ⟨H⟩ ↦ ⟨{
      toContinuousMap := i.comp H.toContinuousMap
      map_zero_left := fun u ↦ congrArg i (H.map_zero_left u)
      map_one_left := fun u ↦ congrArg i (H.map_one_left u)
      prop' := fun s u hu ↦ congrArg i (H.prop' s u hu)
    }⟩)

private theorem loop_eq {n : ℕ} {x : X} {f g : GenLoop (Fin n) X x}
    (he : ∀ u, f.val u = g.val u) : GenLoop.Homotopic f g := by
  have : f = g := Subtype.ext (ContinuousMap.ext he)
  exact this ▸ GenLoop.Homotopic.refl f

private noncomputable def higherEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) (n : ℕ) (hn : 2 ≤ n) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n Y (i x) where
  toFun := higherMap n i rfl
  invFun := higherMap n r (hr x)
  left_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    apply loop_eq
    intro u
    exact hr _
  right_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    have h0 := f.property 0 ⟨⟨0, by omega⟩, Or.inl rfl⟩
    apply loop_eq
    intro u
    exact fixed i r hi hr f.val.continuous h0 u

private noncomputable def leftFG (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (X ⊕ Y) (.inl x) :=
  fundamentalEquiv ⟨Sum.inl, continuous_inl⟩
    ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
    isClopen_range_inl (fun _ ↦ rfl) x

private noncomputable def rightFG (y : Y) :
    FundamentalGroup Y y ≃* FundamentalGroup (X ⊕ Y) (.inr y) :=
  fundamentalEquiv ⟨Sum.inr, continuous_inr⟩
    ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
    isClopen_range_inr (fun _ ↦ rfl) y


omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem sum_forall {P : X ⊕ Y → Prop} {Q : X → Prop} {R : Y → Prop}
    (l : ∀ x, Q x ↔ P (.inl x)) (r : ∀ y, R y ↔ P (.inr y)) :
    (∀ z, P z) ↔ (∀ x, Q x) ∧ (∀ y, R y) :=
  ⟨fun h ↦ ⟨fun x ↦ (l x).mpr (h _), fun y ↦ (r y).mpr (h _)⟩,
    fun h ↦ Sum.rec (fun x ↦ (l x).mp (h.1 x)) (fun y ↦ (r y).mp (h.2 y))⟩

variable {G H : Type*} [Group G] [Group H]

private theorem abelian_of_equiv (e : G ≃* H) (h : ∀ a b : G, a * b = b * a) :
    ∀ a b : H, a * b = b * a := by
  intro a b
  apply e.symm.injective
  rw [map_mul, map_mul, h]

private theorem abelian_iff (e : G ≃* H) :
    (∀ a b : G, a * b = b * a) ↔ (∀ a b : H, a * b = b * a) :=
  ⟨abelian_of_equiv e, abelian_of_equiv e.symm⟩

private theorem fg_iff (e : G ≃* H) : Group.FG G ↔ Group.FG H :=
  ⟨fun _ ↦ Group.fg_of_surjective (f := e.toMonoidHom) e.surjective,
    fun _ ↦ Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective⟩

private theorem torsionFree_of_equiv (e : G ≃* H)
    (h : ∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :
    ∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 := by
  intro a n hn ha
  apply e.symm.injective
  rw [map_one]
  exact h _ n hn (by rw [← map_pow, ha, map_one])

private theorem torsionFree_iff (e : G ≃* H) :
    (∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) ↔
    (∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :=
  ⟨torsionFree_of_equiv e, torsionFree_of_equiv e.symm⟩

private theorem higher_iff (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x)) ↔
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n Y (i x))) :=
  forall_congr' fun n ↦ forall_congr' fun hn ↦
    (higherEquiv i r hi hr x n hn).subsingleton_congr


/-- `AbelianFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (X ⊕ Y) ↔
      AbelianFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AbelianFundamentalGroupSpace X ↔
      ∀ (x : X) (a b : FundamentalGroup X x), a * b = b * a :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ abelian_iff (leftFG (Y := Y) x))
    (fun y ↦ abelian_iff (rightFG (X := X) y))

/-- `FiniteFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finiteFundamentalGroup_iff :
    FiniteFundamentalGroupSpace (X ⊕ Y) ↔
      FiniteFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FiniteFundamentalGroupSpace X ↔
      ∀ x : X, Finite (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ Equiv.finite_iff (leftFG (Y := Y) x).toEquiv)
    (fun y ↦ Equiv.finite_iff (rightFG (X := X) y).toEquiv)

/-- `FinitelyGeneratedFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finitelyGeneratedFundamentalGroup_iff :
    FinitelyGeneratedFundamentalGroupSpace (X ⊕ Y) ↔
      FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FinitelyGeneratedFundamentalGroupSpace X ↔
      ∀ x : X, Group.FG (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ fg_iff (leftFG (Y := Y) x))
    (fun y ↦ fg_iff (rightFG (X := X) y))

/-- `TorsionFreeFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (X ⊕ Y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : TorsionFreeFundamentalGroupSpace X ↔
      ∀ (x : X) (a : FundamentalGroup X x) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ torsionFree_iff (leftFG (Y := Y) x))
    (fun y ↦ torsionFree_iff (rightFG (X := X) y))

/-- `AsphericalSpace` is preserved and reflected by disjoint sums. -/
theorem sum_aspherical_iff :
    AsphericalSpace (X ⊕ Y) ↔
      AsphericalSpace X ∧ AsphericalSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AsphericalSpace X ↔
      ∀ (x : X) (n : ℕ), 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inl, continuous_inl⟩
      ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
      isClopen_range_inl (fun _ ↦ rfl) x)
    (fun y ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inr, continuous_inr⟩
      ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
      isClopen_range_inr (fun _ ↦ rfl) y)


/-- The fundamental group of a countable power, with arbitrary basepoint. -/
noncomputable def piNatFundamentalEquiv (x : ℕ → X) :
    FundamentalGroup (ℕ → X) x ≃* ((i : ℕ) → FundamentalGroup X (x i)) where
  toFun g i := FundamentalGroup.fromPath (Path.Homotopic.proj i g.toPath)
  invFun g := FundamentalGroup.fromPath (Path.Homotopic.pi fun i ↦ (g i).toPath)
  left_inv g := congrArg FundamentalGroup.fromPath (Path.Homotopic.pi_proj g.toPath)
  right_inv g := funext fun i ↦ congrArg FundamentalGroup.fromPath
    (Path.Homotopic.proj_pi i fun j ↦ (g j).toPath)
  map_mul' g h := funext fun i ↦ map_mul
    (FundamentalGroup.map ⟨_,continuous_apply i⟩ x) g h

/-- A countable power has abelian fundamental groups exactly when its factor does. -/
theorem piNat_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (ℕ → X) ↔ AbelianFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a b ↦ ?_⟩
    have H := abelian_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) (fun _ ↦ b)) 0
  · intro h
    exact ⟨fun x ↦ abelian_of_equiv (piNatFundamentalEquiv x).symm
      (fun a b ↦ funext fun i ↦ h.out (x i) (a i) (b i))⟩

/-- A countable power has torsion-free fundamental groups exactly when its factor does. -/
theorem piNat_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (ℕ → X) ↔ TorsionFreeFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a n hn ha ↦ ?_⟩
    have H := torsionFree_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) n hn (funext fun _ ↦ ha)) 0
  · intro h
    exact ⟨fun x ↦ torsionFree_of_equiv (piNatFundamentalEquiv x).symm
      (fun a n hn ha ↦ funext fun i ↦ h.out (x i) (a i) n hn (congrFun ha i))⟩

private theorem sub_fg_power (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  obtain ⟨α,hα,f,hf⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp
    (h.out (fun _ ↦ x))
  have : Countable (FundamentalGroup (ℕ → X) (fun _ ↦ x)) := hf.countable
  have : Countable (ℕ → FundamentalGroup X x) :=
    (piNatFundamentalEquiv (fun _ ↦ x)).surjective.countable
  obtain ⟨g,hg⟩ := exists_surjective_nat (ℕ → FundamentalGroup X x)
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨n,hn⟩ := hg (fun i ↦ if g i i = a then b else a)
  have he := congrFun hn n
  split at he
  next h => exact h.symm.trans he
  next h => exact (h he).elim

/-- Finite generation in the power forces trivial fundamental groups at all basepoints. -/
theorem piNat_fg_trivial (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) :
    FiniteFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace X ∧
      TorsionFreeFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace (ℕ → X) := by
  have hs (x : ℕ → X) : Subsingleton (FundamentalGroup (ℕ → X) x) := by
    have : ∀ i : ℕ, Subsingleton (FundamentalGroup X (x i)) := fun i ↦ sub_fg_power h _
    exact (piNatFundamentalEquiv x).injective.subsingleton
  exact ⟨⟨fun x ↦ by have := sub_fg_power h x; infer_instance⟩,
    ⟨fun x _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x _ _ _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x ↦ by have := hs x; infer_instance⟩⟩

/-- For a nonempty path connected factor, finite generation in its countable power
forces simple connectedness of the factor. -/
theorem piNat_fg_simplyConnected [Nonempty X] (hp : PathPreconnectedSpace X)
    (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨⟨inferInstance,hp.joined⟩, fun x p ↦ ?_⟩
  exact Quotient.exact (congrArg FundamentalGroup.toPath
    ((sub_fg_power h x).elim (FundamentalGroup.fromPath ⟦p⟧)
      (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is simply connected exactly when its factor is. -/
theorem piNat_simplyConnected_iff :
    SimplyConnectedSpace (ℕ → X) ↔ SimplyConnectedSpace X := by
  constructor
  · intro h
    have : PathConnectedSpace X :=
      (show Surjective (fun z : ℕ → X ↦ z 0) from fun a ↦ ⟨fun _ ↦ a,rfl⟩).pathConnectedSpace
        (continuous_apply 0)
    have := PathConnectedSpace.nonempty (X := X)
    apply piNat_fg_simplyConnected ⟨PathConnectedSpace.joined⟩
    exact ⟨fun x ↦ inferInstance⟩
  · intro h
    rw [simply_connected_iff_loops_nullhomotopic]
    refine ⟨⟨inferInstance,fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
      fun x p ↦ ?_⟩
    have : Subsingleton (FundamentalGroup (ℕ → X) x) :=
      (piNatFundamentalEquiv x).injective.subsingleton
    exact Quotient.exact (congrArg FundamentalGroup.toPath
      (Subsingleton.elim (FundamentalGroup.fromPath ⟦p⟧)
        (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is aspherical exactly when its factor is. -/
theorem piNat_aspherical_iff :
    AsphericalSpace (ℕ → X) ↔ AsphericalSpace X := by
  constructor
  · intro h
    refine ⟨fun x n hn ↦ ?_⟩
    let i : C(X,ℕ → X) := ⟨fun a _ ↦ a,continuous_pi fun _ ↦ continuous_id⟩
    let r : C(ℕ → X,X) := ⟨fun z ↦ z 0,continuous_apply 0⟩
    have := h.out (i x) n hn
    have hl : LeftInverse (higherMap n r (rfl : r (i x) = x))
        (higherMap n i (rfl : i x = i x)) := by
      intro q
      exact Quotient.inductionOn q fun _ ↦ rfl
    exact hl.injective.subsingleton
  · intro h
    refine ⟨fun x n hn ↦ ⟨fun p q ↦ ?_⟩⟩
    refine Quotient.inductionOn₂ p q fun f g ↦ ?_
    let proj (f : GenLoop (Fin n) (ℕ → X) x) (i : ℕ) : GenLoop (Fin n) X (x i) :=
      ⟨⟨fun u ↦ f.val u i, (continuous_apply i).comp f.val.continuous⟩,
        fun u hu ↦ congrFun (f.property u hu) i⟩
    have hh (i : ℕ) : GenLoop.Homotopic (proj f i) (proj g i) :=
      Quotient.exact ((h.out (x i) n hn).elim ⟦proj f i⟧ ⟦proj g i⟧)
    exact Quotient.sound ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (hh i).some⟩

end TopologyByExample.CWComplexes
