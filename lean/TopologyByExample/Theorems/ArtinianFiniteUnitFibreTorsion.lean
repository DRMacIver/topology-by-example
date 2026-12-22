/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationActions
import all TopologyByExample.Theorems.ArtinianOrdinalFibresGroups
import Mathlib.Data.Finite.Perm
import Mathlib.GroupTheory.Perm.Fin

/-!
# Periodicity for arbitrary indiscrete fibres

Full cycles in the individual fibres give the uniform bound on
their sizes. A factorial of this bound kills all actions fixing the
base pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Function

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}
  (h : IndiscreteFibres m p)

include h

private theorem permutations (σ : ∀ x, Equiv.Perm {y // p y = x}) :
    ∃ e : Y ≃ₜ Y, ∀ x (a : {y // p y = x}), e a = (σ x a).val := by
  let g := Equiv.sigmaFiberEquiv p
  let e := g.symm.trans ((Equiv.sigmaCongrRight σ).trans g)
  have he (y : Y) : p (e y) = p y := (σ (p y) ⟨y, rfl⟩).property
  have hi (y : Y) : p (e.symm y) = p y := by
    simpa only [e.apply_symm_apply] using (he (e.symm y)).symm
  have hc : Continuous e := h.inducing.continuous_iff.mpr <| by
    rw [show p ∘ e = p from funext he]
    exact h.inducing.continuous
  have hs : Continuous e.symm := h.inducing.continuous_iff.mpr <| by
    rw [show p ∘ e.symm = p from funext hi]
    exact h.inducing.continuous
  refine ⟨⟨e, hc, hs⟩, ?_⟩
  rintro _ ⟨y, rfl⟩
  rfl

variable [T0Space X]

private theorem bound [ht : TorsionHomeomorphismGroup Y] : ∃ n : ℕ, ∀ x, m x ≤ n := by
  have (x : X) : Finite {y // p y = x} := mk_lt_aleph0_iff.mp (by
    rw [h.size]
    exact lt_of_not_ge fun hh ↦ (h.infinite_actions hh).2 ht)
  choose σ hσ using fun x ↦ OrdinalFibres.full_cycle {y // p y = x}
  obtain ⟨e, he⟩ := h.permutations σ
  obtain ⟨n, hn, hpow⟩ := ht.out e
  refine ⟨n, fun x ↦ ?_⟩
  rw [← h.size, ← Nat.cast_card, Nat.cast_le]
  apply (hσ x).trans
  apply orderOf_le_of_pow_eq_one hn
  refine Equiv.ext fun z ↦ Subtype.ext ?_
  have hs : Semiconj Subtype.val (σ x) e := fun a ↦ (he x a).symm
  change ((σ x ^ n) z).val = z.val
  rw [Equiv.Perm.coe_pow, hs.iterate_right n z, hpow, id_eq]

omit h [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] in
private theorem factorial {f : Equiv.Perm Y} (hf : ∀ y, p (f y) = p y) {n : ℕ}
    (hn : ∀ x, #{y // p y = x} ≤ n) : (f : Y → Y)^[n.factorial] = id := by
  funext y
  let A := {z // p z = p y}
  let σ : Equiv.Perm A := f.subtypeEquiv (fun z ↦ by
    change p z = p y ↔ p (f z) = p y
    rw [hf])
  have : Finite A := mk_lt_aleph0_iff.mp ((hn _).trans_lt natCast_lt_aleph0)
  have hs : Semiconj Subtype.val σ f := fun _ ↦ rfl
  have hh : σ ^ n.factorial = 1 := by
    apply orderOf_dvd_iff_pow_eq_one.mp
    refine (orderOf_dvd_natCard σ).trans ?_
    rw [Nat.card_perm]
    apply Nat.factorial_dvd_factorial
    rw [← Nat.cast_le (α := Cardinal.{u}), Nat.cast_card]
    exact hn _
  have he := hs.iterate_right n.factorial ⟨y, rfl⟩
  rw [← Equiv.Perm.coe_pow, hh] at he
  exact he.symm

/-- A torsion homeomorphism group requires uniformly bounded finite
fibres and periodicity of every size-preserving symmetry of the base.
These two tests also suffice. -/
theorem torsion_iff :
    TorsionHomeomorphismGroup Y ↔ (∃ n : ℕ, ∀ x, m x ≤ n) ∧
      ∀ d : X ≃ₜ X, (∀ x, m x = m (d x)) → ∃ k : ℕ, 0 < k ∧ (d : X → X)^[k] = id := by
  constructor
  · intro ht
    refine ⟨h.bound, fun d hd ↦ ?_⟩
    obtain ⟨e, he, -⟩ := h.lift d hd
    obtain ⟨k, hk, heq⟩ := ht.out e
    have hs : Semiconj p e d := he
    refine ⟨k, hk, funext fun x ↦ ?_⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    rw [← hs.iterate_right k y, heq]
    rfl
  rintro ⟨⟨n, hn⟩, ht⟩
  constructor
  intro e
  obtain ⟨d, he, hd⟩ := h.descend e
  obtain ⟨k, hk, hpow⟩ := ht d hd
  have hs : Semiconj p e d := he
  refine ⟨k * n.factorial, Nat.mul_pos hk (Nat.factorial_pos _), ?_⟩
  rw [iterate_mul]
  have hf (y : Y) : p ((e.toEquiv ^ k) y) = p y := by
    rw [Equiv.Perm.coe_pow]
    exact (hs.iterate_right k y).trans (congrFun hpow _)
  have hh := factorial hf (n := n) fun x ↦ (h.size x).trans_le (hn x)
  rw [Equiv.Perm.coe_pow] at hh
  exact hh

end TopologyByExample.IndiscreteFibres
