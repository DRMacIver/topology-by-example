/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExtension

/-!
# Homeomorphisms of incidence spaces with extra points

Every homeomorphism acts independently by a translation on the core and a
permutation on the extra points. Adding one or two points preserves countability,
commutativity and periodicity of the homeomorphism group. A single extra point
must be fixed, while a transposition of two extra points combined with a nontrivial
translation has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- Every homeomorphism acts by a translation on the core and a permutation on the
extra points. -/
private theorem translation_lift [Finite I] (e : M.Z I ≃ₜ M.Z I) :
    ∃ (a : M.G) (σ : Equiv.Perm I), e = M.lift I (M.leftY a) σ := by
  obtain ⟨f, σ, rfl⟩ := M.exists_lift I e
  obtain ⟨a, ha⟩ := M.shiftY f
  have hf : f = M.leftY a := Homeomorph.ext ha
  exact ⟨a, σ, by rw [hf]⟩

/-- The extension has only countably many homeomorphisms. -/
theorem countHomeoZ [Finite I] : CountableHomeomorphismGroup (M.Z I) := by
  have onto : Function.Surjective (fun p : M.G × Equiv.Perm I ↦ M.lift I (M.leftY p.1) p.2) := by
    intro e
    obtain ⟨a, σ, h⟩ := M.translation_lift I e
    exact ⟨(a, σ), h.symm⟩
  exact ⟨onto.countable⟩

private theorem commZ [Finite I] (h : ∀ a b : M.G, a * b = b * a)
    (hp : ∀ σ τ : Equiv.Perm I, ∀ i, σ (τ i) = τ (σ i)) :
    AbelianHomeomorphismGroup (M.Z I) := by
  constructor
  intro f g
  obtain ⟨a, σ, rfl⟩ := M.translation_lift I f
  obtain ⟨b, τ, rfl⟩ := M.translation_lift I g
  apply Homeomorph.ext
  intro z
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · simp only [Homeomorph.trans_apply, lift_core]
    apply congrArg (M.core I)
    apply Point.ext
    change b * (a * (M.old y).val) = a * (b * (M.old y).val)
    rw [← mul_assoc, h b a, mul_assoc]
  · simp only [Homeomorph.trans_apply, lift_extra, hp τ σ]

/-- With one extra point only the translation factor contributes. -/
theorem commZ1 (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup (M.Z (Fin 1)) :=
  M.commZ _ h fun _ _ _ ↦ Subsingleton.elim _ _

/-- The permutations of two extra points commute with each other. -/
theorem commZ2 (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup (M.Z (Fin 2)) :=
  M.commZ _ h (by decide)

/-- Noncommuting translations still fail to commute on the core. -/
theorem noncommZ (h : ∃ a b : M.G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup (M.Z I) := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (M.lift I (M.leftY b) 1)
    (M.lift I (M.leftY a) 1)) (M.core I (M.pt 1))
  simp only [Homeomorph.trans_apply, lift_core] at he
  have ht := congrArg (fun x ↦ (M.old x).val) (M.core_inj I he)
  change a * (b * 1) = b * (a * 1) at ht
  exact hab (by simpa using ht)

private theorem iterate_core (a : M.G) (σ : Equiv.Perm I) (n : ℕ) (x : M.Y) :
    (M.lift I (M.leftY a) σ)^[n] (M.core I x) =
      M.core I (M.pt (a ^ n * (M.old x).val)) := by
  induction n with
  | zero => rw [Function.iterate_zero_apply, pow_zero, one_mul]; rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, lift_core, pow_succ', mul_assoc]
    rfl

/-- Take a common multiple of the orders of the translation and permutation. -/
theorem periodicZ [Finite I] (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup (M.Z I) := by
  constructor
  intro f
  obtain ⟨a, σ, rfl⟩ := M.translation_lift I f
  obtain ⟨n, hn, ha⟩ := h a
  refine ⟨n * orderOf σ, Nat.mul_pos hn (orderOf_pos σ), funext fun z ↦ ?_⟩
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [iterate_core, pow_mul, ha, one_pow, one_mul]
    rfl
  · have he : Function.Semiconj (M.extra I) σ (M.lift I (M.leftY a) σ) :=
      fun j ↦ (M.lift_extra I _ _ j).symm
    rw [← he.iterate_right _ i, ← Equiv.Perm.coe_pow, Nat.mul_comm, pow_mul,
      pow_orderOf_eq_one, one_pow]
    rfl

/-- An infinite-order translation extends by the identity on extra points. -/
theorem aperiodicZ (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup (M.Z I) := by
  obtain ⟨a, ha⟩ := h
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (M.lift I (M.leftY a) 1)
  have hi := M.iterate_core I a 1 n (M.pt 1)
  rw [he] at hi
  have heq : a ^ n * 1 = 1 := congrArg (fun x ↦ (M.old x).val) (M.core_inj I hi.symm)
  exact ha n hn (by simpa using heq)

/-- A unique extra point is fixed by every homeomorphism. -/
theorem hfppZ : HomeomorphismFixedPointProperty (M.Z (Fin 1)) := by
  constructor
  intro e
  obtain ⟨f, σ, rfl⟩ := M.exists_lift (Fin 1) e
  exact ⟨M.extra _ 0, (M.lift_extra _ f σ 0).trans (congrArg _ (Subsingleton.elim _ _))⟩

/-- Combine a nonidentity translation with the transposition of two extra points. -/
theorem notHfppZ : ¬ HomeomorphismFixedPointProperty (M.Z (Fin 2)) := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : M.G)
  obtain ⟨z, hz⟩ := h.out (M.lift (Fin 2) (M.leftY a) (Equiv.swap 0 1))
  rcases M.casesZ _ z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [lift_core] at hz
    have he : a * (M.old y).val = (M.old y).val :=
      congrArg (fun x ↦ (M.old x).val) (M.core_inj _ hz)
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))
  · rw [lift_extra] at hz
    have hswap : ∀ j : Fin 2, Equiv.swap 0 1 j ≠ j := by decide
    exact hswap i (M.extra_inj _ hz)

end TopologyByExample.Spaces.Incidence.Model
