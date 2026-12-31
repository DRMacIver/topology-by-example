/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Integral
import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Aspherical spaces from two hyperbolic triangle groups

A perfect group acting freely on a product of triangle tilings with
finitely many chamber orbits has torsion-free integral homology.
Its top group is infinite cyclic and its odd groups vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

/-- The integral groups of a quotient of a product of two tilings by
a perfect group with trivial cell stabilizers. -/
structure Homology (X : Type) [TopologicalSpace X] : Prop where
  /-- The first group is zero. -/
  first : TrivialFirstHomologySpace X
  /-- All groups are torsion-free. -/
  torsionFree : TorsionFreeHomologySpace X
  /-- The third group is zero. -/
  third : Subsingleton (SingularHomology ℤ X 3)
  /-- The top group is infinite cyclic. -/
  fourth : Nonempty (SingularHomology ℤ X 4 ≃ₗ[ℤ] ℤ)
  /-- Higher groups vanish. -/
  high : ∀ n, 4 < n → Subsingleton (SingularHomology ℤ X n)

variable {G : Type} [Group G] [Group.IsPerfect G]
  {X : Type} [TopologicalSpace X] [PathConnectedSpace X]

theorem first_homology (x : X) (iso : G ≃* FundamentalGroup X x) :
    TrivialFirstHomologySpace X := by
  have h : Group.IsPerfect (FundamentalGroup X x) :=
    Group.IsPerfect.ofSurjective (f := iso.toMonoidHom) iso.surjective
  have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
    Group.subsingleton_abelianization_iff_isPerfect.mpr h
  have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
    (hurewiczH1 x).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton Multiplicative.ofAdd⟩

private theorem cancel_integer {M : Type} [AddCommGroup M] (e : M ≃+ ℤ)
    (a : M) (n : ℕ) (hn : n ≠ 0) (h : n • a = 0) : a = 0 := by
  have hz := congrArg e h
  rw [map_nsmul, nsmul_eq_mul, map_zero] at hz
  apply e.injective
  rw [map_zero]
  exact (mul_eq_zero.mp hz).resolve_left (Int.ofNat_ne_zero.mpr hn)

variable {t u : Signature} [Infinite t.W] [Infinite u.W] [AsphericalSpace X]

theorem Diagram.homology (R : Diagram t u G)
    (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ i, orderOf (u.rot i) = u.n i)
    (fin : R.Cocompact) (x : X) (iso : G ≃* FundamentalGroup X x) : Homology X := by
  have one := first_homology x iso
  have three := R.third x iso ht hu fin
  obtain ⟨four⟩ := R.fourth x iso fin
  have high := R.high x iso
  refine ⟨one, ⟨?_⟩, three, ⟨four⟩, high⟩
  intro n
  match n with
  | 0 => exact cancel_integer (pathConnectedSingularHomologyZeroEquiv (X := X) ℤ).toAddEquiv
  | 1 => exact fun a _ _ _ ↦ one.out.elim a 0
  | 2 => exact R.second x iso ht hu fin
  | 3 => exact fun a _ _ _ ↦ three.elim a 0
  | 4 => exact cancel_integer four.toAddEquiv
  | m + 5 => exact fun a _ _ _ ↦ (high (m + 5) (by omega)).elim a 0

/-- Two triangle-group actions determine torsion-free integral homology
with positive-degree groups concentrated in degrees two and four. -/
theorem homology (x : X) (iso : G ≃* FundamentalGroup X x)
    (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ i, orderOf (u.rot i) = u.n i)
    (a : G →* t.W) (b : G →* u.W)
    (ha : ∀ g, t.parity (a g) = 1) (hb : ∀ g, u.parity (b g) = 1)
    (free : ∀ {g i j}, (∃ k : ℤ, IsConj ((t.rot i).val ^ k) (a g)) →
      (∃ l : ℤ, IsConj ((u.rot j).val ^ l) (b g)) → g = 1)
    (fin : ∃ S : Set (t.W × u.W), S.Finite ∧ ∀ w, ∃ y ∈ S, ∃ g, (a g, b g) * y = w) :
    Homology X := by
  let R : Diagram t u G := {
    a := a.codRestrict t.D ha
    b := b.codRestrict u.D hb
    free := fun _ ⟨_, h⟩ ⟨_, k⟩ ↦ free h k }
  exact R.homology ht hu fin x iso

assert_standard_axioms homology

end TopologyByExample.TriangleGroups.Dual
