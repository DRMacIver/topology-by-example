/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NoncompactIncidence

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

/-- A presentation of the homeomorphisms by their independent actions on the
original incidence space and on an extra set of points. -/
structure TranslationAction (M : Model) (I X : Type) [TopologicalSpace X] where
  /-- The original points. -/
  core : M.Y → X
  /-- The extra points. -/
  extra : I → X
  /-- Distinct group elements label distinct points. -/
  core_inj : Function.Injective core
  /-- Distinct extra indices label distinct points. -/
  extra_inj : Function.Injective extra
  /-- Every point has one of the two forms. -/
  cases : ∀ x, (∃ a, x = core a) ∨ (∃ i, x = extra i)
  /-- A pair of actions determines a homeomorphism. -/
  lift : (M.Y ≃ₜ M.Y) → Equiv.Perm I → X ≃ₜ X
  /-- The first action is on the original points. -/
  lift_core : ∀ f σ y, lift f σ (core y) = core (f y)
  /-- The permutation acts on the extra points. -/
  lift_extra : ∀ f σ i, lift f σ (extra i) = extra (σ i)
  /-- This list exhausts the homeomorphisms. -/
  exists_lift : ∀ e, ∃ f σ, e = lift f σ

namespace TranslationAction

variable {M : Model} {I X : Type} [TopologicalSpace X]

section
variable (A : M.TranslationAction I X)
include A

/-- Every homeomorphism acts by a translation on the core and a permutation on the
extra points. -/
private theorem translation_lift (e : X ≃ₜ X) :
    ∃ (a : M.G) (σ : Equiv.Perm I), e = A.lift (M.leftY a) σ := by
  obtain ⟨f, σ, rfl⟩ := A.exists_lift e
  obtain ⟨a, ha⟩ := M.shiftY f
  have hf : f = M.leftY a := Homeomorph.ext ha
  exact ⟨a, σ, by rw [hf]⟩

/-- The extension has only countably many homeomorphisms. -/
theorem countHomeo [Finite I] : CountableHomeomorphismGroup X := by
  have onto : Function.Surjective (fun p : M.G × Equiv.Perm I ↦ A.lift (M.leftY p.1) p.2) := by
    intro e
    obtain ⟨a, σ, h⟩ := A.translation_lift e
    exact ⟨(a, σ), h.symm⟩
  exact ⟨onto.countable⟩

private theorem comm (h : ∀ a b : M.G, a * b = b * a)
    (hp : ∀ σ τ : Equiv.Perm I, ∀ i, σ (τ i) = τ (σ i)) :
    AbelianHomeomorphismGroup X := by
  constructor
  intro f g
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  obtain ⟨b, τ, rfl⟩ := A.translation_lift g
  apply Homeomorph.ext
  intro z
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · simp only [Homeomorph.trans_apply, A.lift_core]
    apply congrArg A.core
    apply Point.ext
    change b * (a * (M.old y).val) = a * (b * (M.old y).val)
    rw [← mul_assoc, h b a, mul_assoc]
  · simp only [Homeomorph.trans_apply, A.lift_extra, hp τ σ]

/-- With at most one extra point only the translation factor contributes. -/
theorem comm01 [Subsingleton I] (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup X :=
  A.comm h fun _ _ _ ↦ Subsingleton.elim _ _

/-- Noncommuting translations still fail to commute on the core. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup X := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (A.lift (M.leftY b) 1)
    (A.lift (M.leftY a) 1)) (A.core (M.pt 1))
  simp only [Homeomorph.trans_apply, A.lift_core] at he
  have ht := congrArg (fun x ↦ (M.old x).val) (A.core_inj he)
  change a * (b * 1) = b * (a * 1) at ht
  exact hab (by simpa using ht)

private theorem iterate_core (a : M.G) (σ : Equiv.Perm I) (n : ℕ) (x : M.Y) :
    (A.lift (M.leftY a) σ)^[n] (A.core x) =
      A.core (M.pt (a ^ n * (M.old x).val)) := by
  induction n with
  | zero => rw [Function.iterate_zero_apply, pow_zero, one_mul]; rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, A.lift_core, pow_succ', mul_assoc]
    rfl

/-- Take a common multiple of the orders of the translation and permutation. -/
theorem periodic [Finite I] (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup X := by
  constructor
  intro f
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  obtain ⟨n, hn, ha⟩ := h a
  refine ⟨n * orderOf σ, Nat.mul_pos hn (orderOf_pos σ), funext fun z ↦ ?_⟩
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [A.iterate_core, pow_mul, ha, one_pow, one_mul]
    rfl
  · have he : Function.Semiconj (A.extra) σ (A.lift (M.leftY a) σ) :=
      fun j ↦ (A.lift_extra _ _ j).symm
    rw [← he.iterate_right _ i, ← Equiv.Perm.coe_pow, Nat.mul_comm, pow_mul,
      pow_orderOf_eq_one, one_pow]
    rfl

/-- An infinite-order translation extends by the identity on extra points. -/
theorem aperiodic (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup X := by
  obtain ⟨a, ha⟩ := h
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (A.lift (M.leftY a) 1)
  have hi := A.iterate_core a 1 n (M.pt 1)
  rw [he] at hi
  have heq : a ^ n * 1 = 1 := congrArg (fun x ↦ (M.old x).val) (A.core_inj hi.symm)
  exact ha n hn (by simpa using heq)

/-- A single core point and the finitely many extra points meet all orbits. -/
theorem finiteOrbits [Finite I] : FinitelyManyOrbitsSpace X := by
  let rep : Option I → X
    | none => A.core (M.pt 1)
    | some i => A.extra i
  refine ⟨Finite.of_surjective (fun i ↦ Quotient.mk (homeoOrbitSetoid X) (rep i)) ?_⟩
  intro q
  obtain ⟨z, rfl⟩ := Quotient.exists_rep q
  rcases A.cases z with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨f, hf, _⟩ := M.sharpY.out (M.pt 1) x
    refine ⟨none, Quotient.sound ⟨A.lift f (Equiv.refl I), ?_⟩⟩
    change A.lift f _ (A.core (M.pt 1)) = _
    rw [A.lift_core, hf]
  · exact ⟨some i, rfl⟩

/-- The orbit of any extra point is the nonopen set of all extra points. -/
theorem notOpenOrbits [Nonempty I] (ho : ¬ IsOpen (Set.range A.extra)) :
    ¬ OpenOrbitsSpace X := by
  classical
  intro h
  let i := Classical.arbitrary I
  apply ho
  convert h.out (A.extra i) using 1
  ext z
  constructor
  · rintro ⟨j, rfl⟩
    exact ⟨A.lift (Homeomorph.refl _) (Equiv.swap i j), by simp [A.lift_extra]⟩
  · rintro ⟨e, rfl⟩
    obtain ⟨f, σ, rfl⟩ := A.exists_lift e
    exact ⟨σ i, (A.lift_extra f σ i).symm⟩

private theorem core_surjective [IsEmpty I] : Function.Surjective A.core := by
  intro x
  rcases A.cases x with ⟨a, rfl⟩ | ⟨i, _⟩
  · exact ⟨a, rfl⟩
  exact isEmptyElim i

/-- With no extra points the action is sharply transitive. -/
theorem sharp [IsEmpty I] : UniquelyHomogeneousSpace X where
  out x y := by
    obtain ⟨a, rfl⟩ := A.core_surjective x
    obtain ⟨b, rfl⟩ := A.core_surjective y
    obtain ⟨f, hf, hu⟩ := M.sharpY.out a b
    refine ⟨A.lift f 1, (A.lift_core f 1 a).trans (congrArg A.core hf), ?_⟩
    intro e he
    obtain ⟨g, σ, rfl⟩ := A.exists_lift e
    rw [A.lift_core] at he
    rw [hu g (A.core_inj he), Subsingleton.elim σ 1]

/-- In a Boolean group the translation from one point to another interchanges them. -/
theorem bihomogeneous [IsEmpty I] (h : ∀ a : M.G, a⁻¹ = a) : BihomogeneousSpace X where
  out x y := by
    obtain ⟨a, rfl⟩ := A.core_surjective x
    obtain ⟨b, rfl⟩ := A.core_surjective y
    let g := (M.old b).val * (M.old a).val⁻¹
    refine ⟨A.lift (M.leftY g) 1, ?_, ?_⟩
    · rw [A.lift_core]
      exact congrArg A.core (Point.ext (inv_mul_cancel_right _ _))
    rw [A.lift_core]
    apply congrArg A.core
    apply Point.ext
    change g * (M.old b).val = (M.old a).val
    rw [← h g]
    simp [g, mul_assoc]

/-- A noninvolutory element cannot be interchanged with the identity. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace X := by
  intro hb
  apply M.nonbool h
  constructor
  intro x y
  obtain ⟨f, hf, hg⟩ := hb.out (A.core x) (A.core y)
  obtain ⟨a, σ, rfl⟩ := A.translation_lift f
  have hx := A.core_inj ((A.lift_core (M.leftY a) σ x).symm.trans hf)
  have hy := A.core_inj ((A.lift_core (M.leftY a) σ y).symm.trans hg)
  exact ⟨left M.S a, hx, hy⟩

end

/-- The permutations of two extra points commute with each other. -/
theorem comm2 (A : M.TranslationAction (Fin 2) X) (h : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup X :=
  A.comm h (by decide)

/-- A unique extra point is fixed by every homeomorphism. -/
theorem hfpp (A : M.TranslationAction (Fin 1) X) : HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  obtain ⟨f, σ, rfl⟩ := A.exists_lift e
  exact ⟨A.extra 0, (A.lift_extra f σ 0).trans (congrArg _ (Subsingleton.elim _ _))⟩

/-- Combine a nonidentity translation with the transposition of two extra points. -/
theorem notHfpp (A : M.TranslationAction (Fin 2) X) : ¬ HomeomorphismFixedPointProperty X := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (1 : M.G)
  obtain ⟨z, hz⟩ := h.out (A.lift (M.leftY a) (Equiv.swap 0 1))
  rcases A.cases z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · rw [A.lift_core] at hz
    have he : a * (M.old y).val = (M.old y).val :=
      congrArg (fun x ↦ (M.old x).val) (A.core_inj hz)
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))
  · rw [A.lift_extra] at hz
    have hswap : ∀ j : Fin 2, Equiv.swap 0 1 j ≠ j := by decide
    exact hswap i (A.extra_inj hz)

end TranslationAction

end TopologyByExample.Spaces.Incidence.Model
