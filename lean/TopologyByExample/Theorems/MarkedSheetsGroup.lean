/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.LocallyConstant.Algebra
public import Mathlib.GroupTheory.Exponent
public import Mathlib.Data.Fintype.Perm

/-!
# Groups of locally constant actions

An abstract group of locally constant maps into a finite group has the same
exponent as the target when the base is nonempty. It is residually finite
and locally finite. The last assertion uses the finite partition on which
a given finite family of functions is simultaneously constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MarkedSheets

variable {X G H : Type*} [TopologicalSpace X] [Group G] [Group H]

/-- Evaluations separate points and each is split onto the target group. -/
theorem separating_retractions (e : H ≃* LocallyConstant X G) {a b : H} (hab : a ≠ b) :
    ∃ (π : H →* G) (s : G →* H), LeftInverse π s ∧ π a ≠ π b := by
  obtain ⟨x, hx⟩ : ∃ x, e a x ≠ e b x := by
    by_contra! h
    exact hab (e.injective (LocallyConstant.ext h))
  exact ⟨(LocallyConstant.evalMonoidHom x).comp e.toMonoidHom,
    e.symm.toMonoidHom.comp LocallyConstant.constMonoidHom,
    fun g ↦ congrArg (fun f : LocallyConstant X G ↦ f x)
      (e.apply_symm_apply (LocallyConstant.const X g)), hx⟩

/-- Every power identity of the target gives a power identity of the full group. -/
theorem pow_eq_one (e : H ≃* LocallyConstant X G) {m : ℕ} (h : ∀ a : G, a ^ m = 1)
    (g : H) : g ^ m = 1 := by
  apply e.injective
  apply LocallyConstant.ext
  intro x
  let π := (LocallyConstant.evalMonoidHom x).comp e.toMonoidHom
  change π (g ^ m) = π 1
  rw [map_pow, h, map_one]

/-- On a nonempty base this determines the precise exponent. -/
theorem exponent_eq [Nonempty X] (e : H ≃* LocallyConstant X G) :
    Monoid.exponent H = Monoid.exponent G := by
  apply Nat.dvd_antisymm
  · exact Monoid.exponent_dvd_of_forall_pow_eq_one (pow_eq_one e Monoid.pow_exponent_eq_one)
  apply Monoid.exponent_dvd_of_forall_pow_eq_one
  intro g
  let f := LocallyConstant.const X g
  let x := Classical.arbitrary X
  let π := (LocallyConstant.evalMonoidHom x).comp e.toMonoidHom
  have he : π (e.symm f) = g :=
    congrArg (fun u : LocallyConstant X G ↦ u x) (e.apply_symm_apply f)
  rw [← he, ← map_pow, Monoid.pow_exponent_eq_one, map_one]

/-- A subgroup of a power of a finite group is locally finite. -/
theorem finite_closure_of_power {Y : Type*} [Finite G] (φ : H →* Y → G) (hφ : Injective φ)
    (S : Set H) (hS : S.Finite) : Finite (Subgroup.closure S) := by
  let := hS.to_subtype
  let v (y : Y) : S → G := fun s ↦ φ s.val y
  have hv (x y : Y) (h : v x = v y) (g : H) (hg : g ∈ Subgroup.closure S) :
      φ g x = φ g y := by
    induction hg using Subgroup.closure_induction with
    | mem g hmem => exact congrFun h ⟨g, hmem⟩
    | one => rw [map_one, Pi.one_apply, Pi.one_apply]
    | mul g k _ _ ih ik => rw [map_mul, Pi.mul_apply, Pi.mul_apply, ih, ik]
    | inv g _ ih => rw [map_inv, Pi.inv_apply, Pi.inv_apply, ih]
  let r (w : range v) := w.property.choose
  let t (g : Subgroup.closure S) (w : range v) := φ g.val (r w)
  apply Finite.of_injective t
  intro g k he
  apply Subtype.ext
  apply hφ
  funext y
  let w : range v := ⟨v y, mem_range_self y⟩
  have hw : v (r w) = v y := w.property.choose_spec
  exact (hv _ _ hw _ g.property).symm.trans ((congrFun he w).trans (hv _ _ hw _ k.property))

/-- Local finiteness for the groups parametrised by locally constant maps. -/
theorem finite_closure [Finite G] (e : H ≃* LocallyConstant X G)
    (S : Set H) (hS : S.Finite) : Finite (Subgroup.closure S) :=
  finite_closure_of_power (LocallyConstant.coeFnMonoidHom.comp e.toMonoidHom)
    (fun _ _ h ↦ e.injective (LocallyConstant.ext (congrFun h))) S hS

/-- A uniform power identity for any full action on finitely many sheets. -/
theorem pow_factorial {n : ℕ} (e : H ≃* LocallyConstant X (Equiv.Perm (Fin n))) (g : H) :
    g ^ n.factorial = 1 := by
  apply pow_eq_one e _ g
  intro a
  simpa only [Fintype.card_perm, Fintype.card_fin] using pow_card_eq_one (x := a)

end TopologyByExample.MarkedSheets

/-!
## Consequences of a full group of sheet permutations

Each degree has a uniform period. The abelian threshold is two.
A countable discrete retract of the parameter space gives a split copy of
the full direct product, implying uncountability from degree two onwards.
-/

open Set Function

namespace TopologyByExample.MarkedSheets

variable {X Y G H : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]

/-- A discrete retract gives an unrestricted direct product as a split subgroup. -/
theorem split_product {I : Type*} (e : H ≃* LocallyConstant X G) (p : LocallyConstant X I)
    (s : I → X) (hs : LeftInverse p s) :
    ∃ (π : H →* I → G) (u : (I → G) →* H), LeftInverse π u := by
  let π : LocallyConstant X G →* I → G :=
    { toFun f i := f (s i)
      map_one' := rfl
      map_mul' _ _ := rfl }
  let u : (I → G) →* LocallyConstant X G :=
    { toFun f := ⟨f ∘ p, p.isLocallyConstant.comp f⟩
      map_one' := rfl
      map_mul' _ _ := rfl }
  refine ⟨π.comp e.toMonoidHom, e.symm.toMonoidHom.comp u, ?_⟩
  intro f
  change π (e (e.symm (u f))) = f
  rw [e.apply_symm_apply]
  funext i
  exact congrArg f (hs i)

/-- A split countably infinite product of a nontrivial group forces uncountability. -/
theorem uncountable_of_split [Nontrivial G] (π : H →* ℕ → G) (u : (ℕ → G) →* H)
    (h : LeftInverse π u) : ¬Countable H := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  let t (A : Set ℕ) (k : ℕ) := if k ∈ A then a else b
  have hi : Injective t := by
    intro A B he
    ext k
    have hk := congrFun he k
    by_cases ha : k ∈ A <;> by_cases hb : k ∈ B <;>
      simp [t, ha, hb, hab, hab.symm] at hk ⊢
  intro hc
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat H
  exact cantor_injective _ (hf.comp (h.injective.comp hi))

variable {n : ℕ}

/-- Finite sheet actions have a common positive period. -/
theorem torsion_of_action
    (e : (Y ≃ₜ Y) ≃* LocallyConstant X (Equiv.Perm (Fin n))) : TorsionHomeomorphismGroup Y := by
  refine ⟨fun f ↦ ⟨n.factorial, Nat.factorial_pos n, ?_⟩⟩
  have hc (m : ℕ) : (f : Y → Y)^[m] = ⇑(f ^ m) := by
    induction m with
    | zero => rfl
    | succ m ih =>
      funext y
      rw [Function.iterate_succ_apply', ih, pow_succ', Homeomorph.mul_apply]
  rw [hc, pow_factorial e f]
  rfl

private theorem perm_comm_le_two (hn : n ≤ 2) (σ τ : Equiv.Perm (Fin n)) : σ * τ = τ * σ := by
  have comm : ∀ a b : Fin 2 → Fin 2, Injective a → Injective b → ∀ i, a (b i) = b (a i) := by
    unfold Injective
    decide
  rcases (show n = 0 ∨ n = 1 ∨ n = 2 by omega) with rfl | rfl | rfl
  · exact Subsingleton.elim _ _
  · exact Subsingleton.elim _ _
  · exact Equiv.ext (comm σ τ σ.injective τ.injective)

private theorem perm_not_comm (hn : 2 < n) : ∃ σ τ : Equiv.Perm (Fin n), σ * τ ≠ τ * σ := by
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  let k : Fin n := ⟨2, hn⟩
  have hij : i ≠ j := by simp [i, j]
  have hik : i ≠ k := by simp [i, k]
  have hjk : j ≠ k := by simp [j, k]
  refine ⟨Equiv.swap i j, Equiv.swap j k, fun he ↦ hjk ?_⟩
  have h : Equiv.swap i j (Equiv.swap j k i) = Equiv.swap j k (Equiv.swap i j i) :=
    DFunLike.congr_fun he i
  rwa [Equiv.swap_apply_of_ne_of_ne hij hik, Equiv.swap_apply_left,
    Equiv.swap_apply_left] at h

/-- Locally constant permutations on a nonempty base commute exactly in degrees at most two. -/
theorem locallyConstant_abelian_iff [Nonempty X] :
    (∀ f g : LocallyConstant X (Equiv.Perm (Fin n)), f * g = g * f) ↔ n ≤ 2 := by
  constructor
  · intro h
    by_contra! hn
    obtain ⟨σ, τ, hστ⟩ := perm_not_comm hn
    exact hστ (congrArg (fun f : LocallyConstant X (Equiv.Perm (Fin n)) ↦
      f (Classical.arbitrary X)) (h (LocallyConstant.const X σ) (LocallyConstant.const X τ)))
  · intro hn f g
    exact LocallyConstant.ext fun x ↦ perm_comm_le_two hn (f x) (g x)

/-- For a nonempty parameter space the full group is abelian exactly in degrees at most two. -/
theorem abelian_iff [Nonempty X]
    (e : (Y ≃ₜ Y) ≃* LocallyConstant X (Equiv.Perm (Fin n))) :
    AbelianHomeomorphismGroup Y ↔ n ≤ 2 := by
  rw [← locallyConstant_abelian_iff (X := X)]
  constructor
  · intro ha a b
    apply e.symm.injective
    rw [map_mul, map_mul]
    exact ha.out _ _
  · intro hn
    refine ⟨fun f g ↦ e.injective ?_⟩
    change e (g * f) = e (f * g)
    rw [map_mul, map_mul]
    exact hn (e g) (e f)

end TopologyByExample.MarkedSheets
