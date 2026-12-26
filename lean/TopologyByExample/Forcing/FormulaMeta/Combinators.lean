/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Unified combinators and bridges for `PureDelta0`, `PureFormula`, `Uniform`, and `DefinablePred`

Provides the lightweight core library for `FormulaMeta`:
1. Bridges between the four definability layers (`PureDelta0`, `PureFormula`,
   `TreePoset.Uniform`, `DefinablePred`) and closed `ZFFormula.IsSentence`
   constructors (`toSentence`) via `closeAll` and `isSentence_closeAll`.
2. Higher-arity substitution combinators `app₄`, `app₅`, `app₆` for
   `CaptureFormula` (`Uniform` + `Term`) and `DefinablePred` (`DefTerm`).
3. Pair quantifiers (`bex_pair_mem`, `ball_pair_mem`) for `PureDelta0`,
   `PureFormula`, `Uniform`, and `DefinablePred`, plus `Term.shift` helpers.
4. Standard `Term` and graph-characterization library (`∅`, `ω`, `zfNat n`,
   `ℵ₁`, `ℵ₂`, `pair`, `insert`, `singleton`, `upair`, `succ`, `union`,
   `inter`, `sdiff`, `sUnion`, `prod`, `dom`, `ran`, `restrict`, `apply`,
   `powersetIn`, `funsIn`, `cardSuccIn`).
5. Standard predicate library (`∈`, `=`, `≠`, `⊆`, `IsOrdinal`,
   `IsLimitOrdinal`, `IsFunction`, `IsFunc`, `IsInjection`, `HasInjectionIn`,
   `IsCountableIn`, `IsFiniteIn`, `CHIn`, `ExistsBinarySouslinTreeIn`,
   `cardSuccIn`, `aleph1In`, `aleph2In`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel TreePoset CaptureFormula

/-! ### Bridges between definability layers -/

/-- Lift a `PureDelta0` predicate to `TreePoset.Uniform`. -/
theorem pureDelta0_toUniform {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    Uniform fun _ _ ρ ↦ P ρ :=
  Uniform.bounded h

/-- Lift a `PureFormula` predicate to `TreePoset.Uniform`. -/
theorem pureFormula_toUniform {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : PureFormula P) : Uniform fun V _ ρ ↦ P V ρ := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨φ, fun V _ ρ hρ ↦ hφ V trans ρ hρ⟩

/-- Specialize a `TreePoset.Uniform` predicate to `DefinablePred V`. -/
theorem uniform_toDefinablePred
    {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) (V : Set ZFSet.{u}) [TransitiveModel V] :
    DefinablePred V (P V) := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨φ.reindex (2 * ·), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have heq : (interleave ρ (fun _ ↦ ∅) ∘ (2 * ·)) = ρ := funext fun k ↦ interleave_even _ _ k
  rw [heq]
  exact (hφ V ρ hρ).symm

/-- Specialize a `PureDelta0` predicate to `DefinablePred V`. -/
theorem pureDelta0_toDefinablePred {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P)
    (V : Set ZFSet.{u}) [TransitiveModel V] : DefinablePred V P :=
  uniform_toDefinablePred (Uniform.bounded h) V

/-- Convert a parameter-free `PureFormula` into a closed `ZFFormula.IsSentence`. -/
theorem pureFormula_toSentence {P : Set ZFSet.{u} → Prop}
    (h : PureFormula fun T _ ↦ P T) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (T : Set ZFSet.{u}), IsTransitiveClass T → T.Nonempty →
        ∀ (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ T) → (Realize T φ ρ ↔ P T) := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨closeAll φ.freeBound φ, isSentence_closeAll φ,
    fun T hT hne ρ hρ ↦ realize_closeAll hne φ.freeBound φ (P T) (hφ T hT) ρ hρ⟩

/-- Convert a parameter-free `Uniform` predicate into a closed `ZFFormula.IsSentence`. -/
theorem uniform_toSentence {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Prop}
    (h : Uniform fun V _ _ ↦ P V) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ P V) := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨closeAll φ.freeBound φ, isSentence_closeAll φ,
    fun V _ ρ hρ ↦ realize_closeAll TransitiveModel.nonempty φ.freeBound φ (P V) (hφ V) ρ hρ⟩

/-! ### Helper lemmas for `envCons` and shifting -/

/-- `True` is `PureDelta0`. -/
theorem d0_true : PureDelta0 (fun _ : ℕ → ZFSet.{u} ↦ True) :=
  (PureDelta0.eq 0 0).of_iff fun _ ↦ by simp

/-- `False` is `PureDelta0`. -/
theorem d0_false : PureDelta0 (fun _ : ℕ → ZFSet.{u} ↦ False) :=
  d0_true.not.of_iff fun _ ↦ by simp

/-- `True` is `Uniform`. -/
theorem u_true : Uniform.{u} fun _ _ _ ↦ True := .bounded d0_true

/-- `False` is `Uniform`. -/
theorem u_false : Uniform.{u} fun _ _ _ ↦ False := .bounded d0_false

/-- `True` is `PureFormula`. -/
theorem pf_true : PureFormula (fun _ (_ : ℕ → ZFSet.{u}) ↦ True) := d0_true.toPureFormula

/-- `False` is `PureFormula`. -/
theorem pf_false : PureFormula (fun _ (_ : ℕ → ZFSet.{u}) ↦ False) := d0_false.toPureFormula

/-- Shift a `Term` across `n` bound variables. -/
theorem term_shiftN {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) (n : ℕ) :
    Term fun V _ ρ ↦ t V (fun i ↦ ρ (i + n)) := by
  induction n with
  | zero => exact ht
  | succ n ih => exact ih.shift

/-- Shift a `Uniform` predicate across one bound variable. -/
theorem u_shift {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) : Uniform fun V _ ρ ↦ P V (fun i ↦ ρ (i + 1)) :=
  (h.reindex (· + 1)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Shift a `Uniform` predicate across `n` bound variables. -/
theorem u_shiftN {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) (n : ℕ) : Uniform fun V _ ρ ↦ P V (fun i ↦ ρ (i + n)) :=
  (h.reindex (· + n)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Shift a `PureDelta0` predicate across `n` bound variables. -/
theorem d0_shiftN {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) (n : ℕ) :
    PureDelta0 fun ρ ↦ P (fun i ↦ ρ (i + n)) :=
  (h.reindex (· + n)).of_iff fun _ ↦ Iff.rfl

/-- Shift a `PureFormula` predicate across `n` bound variables. -/
theorem pf_shiftN {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (h : PureFormula P) (n : ℕ) :
    PureFormula fun T ρ ↦ P T (fun i ↦ ρ (i + n)) :=
  (h.reindex (· + n)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-! ### Higher-arity `app₄`, `app₅`, `app₆` for `CaptureFormula` -/

/-- Substitute four `Term`s into a 4-ary `Uniform` relation. -/
theorem app₄ {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ t₃ t₄ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (h₁ : Term t₁) (h₂ : Term t₂) (h₃ : Term t₃) (h₄ : Term t₄) :
    Uniform fun V _ ρ ↦ R V (t₁ V ρ) (t₂ V ρ) (t₃ V ρ) (t₄ V ρ) := by
  have q₃ : Uniform fun V _ ρ ↦ ∃ x₄ ∈ V,
      x₄ = t₄ V (fun i ↦ ρ (i + 3)) ∧ R V (ρ 2) (ρ 1) (ρ 0) x₄ :=
    ex ((term_shiftN h₄ 3).graph.and
      ((h.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl))
  have q₂ : Uniform fun V _ ρ ↦ ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 2)) ∧ R V (ρ 1) (ρ 0) x₃ x₄ :=
    ex ((term_shiftN h₃ 2).graph.and q₃)
  have q₁ : Uniform fun V _ ρ ↦ ∃ x₂ ∈ V, x₂ = t₂ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 1)) ∧ R V (ρ 0) x₂ x₃ x₄ :=
    ex (h₂.shift.graph.and q₂)
  have q₀ : Uniform fun V _ ρ ↦ ∃ x₁ ∈ V, x₁ = t₁ V ρ ∧ ∃ x₂ ∈ V, x₂ = t₂ V ρ ∧
      ∃ x₃ ∈ V, x₃ = t₃ V ρ ∧ ∃ x₄ ∈ V, x₄ = t₄ V ρ ∧ R V x₁ x₂ x₃ x₄ :=
    ex (h₁.graph.and q₁)
  exact q₀.of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, _, _, e₃, _, _, e₄, hr⟩ ↦ e₁ ▸ e₂ ▸ e₃ ▸ e₄ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem V ρ hρ, rfl, _, h₂.mem V ρ hρ, rfl,
       _, h₃.mem V ρ hρ, rfl, _, h₄.mem V ρ hρ, rfl, hr⟩⟩

/-- Substitute five `Term`s into a 5-ary `Uniform` relation. -/
theorem app₅ {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ t₃ t₄ t₅ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))
    (h₁ : Term t₁) (h₂ : Term t₂) (h₃ : Term t₃) (h₄ : Term t₄) (h₅ : Term t₅) :
    Uniform fun V _ ρ ↦ R V (t₁ V ρ) (t₂ V ρ) (t₃ V ρ) (t₄ V ρ) (t₅ V ρ) := by
  have q₄ : Uniform fun V _ ρ ↦ ∃ x₅ ∈ V,
      x₅ = t₅ V (fun i ↦ ρ (i + 4)) ∧ R V (ρ 3) (ρ 2) (ρ 1) (ρ 0) x₅ :=
    ex ((term_shiftN h₅ 4).graph.and
      ((h.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl))
  have q₃ : Uniform fun V _ ρ ↦ ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 3)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 3)) ∧ R V (ρ 2) (ρ 1) (ρ 0) x₄ x₅ :=
    ex ((term_shiftN h₄ 3).graph.and q₄)
  have q₂ : Uniform fun V _ ρ ↦ ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 2)) ∧ R V (ρ 1) (ρ 0) x₃ x₄ x₅ :=
    ex ((term_shiftN h₃ 2).graph.and q₃)
  have q₁ : Uniform fun V _ ρ ↦ ∃ x₂ ∈ V, x₂ = t₂ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 1)) ∧ R V (ρ 0) x₂ x₃ x₄ x₅ :=
    ex (h₂.shift.graph.and q₂)
  have q₀ : Uniform fun V _ ρ ↦ ∃ x₁ ∈ V, x₁ = t₁ V ρ ∧ ∃ x₂ ∈ V, x₂ = t₂ V ρ ∧
      ∃ x₃ ∈ V, x₃ = t₃ V ρ ∧ ∃ x₄ ∈ V, x₄ = t₄ V ρ ∧
      ∃ x₅ ∈ V, x₅ = t₅ V ρ ∧ R V x₁ x₂ x₃ x₄ x₅ :=
    ex (h₁.graph.and q₁)
  exact q₀.of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, _, _, e₃, _, _, e₄, _, _, e₅, hr⟩ ↦
      e₁ ▸ e₂ ▸ e₃ ▸ e₄ ▸ e₅ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem V ρ hρ, rfl, _, h₂.mem V ρ hρ, rfl,
       _, h₃.mem V ρ hρ, rfl, _, h₄.mem V ρ hρ, rfl, _, h₅.mem V ρ hρ, rfl, hr⟩⟩

/-- Substitute six `Term`s into a 6-ary `Uniform` relation. -/
theorem app₆ {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ t₃ t₄ t₅ t₆ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5))
    (h₁ : Term t₁) (h₂ : Term t₂) (h₃ : Term t₃) (h₄ : Term t₄) (h₅ : Term t₅) (h₆ : Term t₆) :
    Uniform fun V _ ρ ↦ R V (t₁ V ρ) (t₂ V ρ) (t₃ V ρ) (t₄ V ρ) (t₅ V ρ) (t₆ V ρ) := by
  have q₅ : Uniform fun V _ ρ ↦ ∃ x₆ ∈ V,
      x₆ = t₆ V (fun i ↦ ρ (i + 5)) ∧ R V (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) x₆ :=
    ex ((term_shiftN h₆ 5).graph.and
      ((h.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0)).of_iff
        fun _ _ _ _ ↦ Iff.rfl))
  have q₄ : Uniform fun V _ ρ ↦ ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 4)) ∧
      ∃ x₆ ∈ V, x₆ = t₆ V (fun i ↦ ρ (i + 4)) ∧ R V (ρ 3) (ρ 2) (ρ 1) (ρ 0) x₅ x₆ :=
    ex ((term_shiftN h₅ 4).graph.and q₅)
  have q₃ : Uniform fun V _ ρ ↦ ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 3)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 3)) ∧
      ∃ x₆ ∈ V, x₆ = t₆ V (fun i ↦ ρ (i + 3)) ∧ R V (ρ 2) (ρ 1) (ρ 0) x₄ x₅ x₆ :=
    ex ((term_shiftN h₄ 3).graph.and q₄)
  have q₂ : Uniform fun V _ ρ ↦ ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 2)) ∧
      ∃ x₆ ∈ V, x₆ = t₆ V (fun i ↦ ρ (i + 2)) ∧ R V (ρ 1) (ρ 0) x₃ x₄ x₅ x₆ :=
    ex ((term_shiftN h₃ 2).graph.and q₃)
  have q₁ : Uniform fun V _ ρ ↦ ∃ x₂ ∈ V, x₂ = t₂ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₃ ∈ V, x₃ = t₃ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₄ ∈ V, x₄ = t₄ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₅ ∈ V, x₅ = t₅ V (fun i ↦ ρ (i + 1)) ∧
      ∃ x₆ ∈ V, x₆ = t₆ V (fun i ↦ ρ (i + 1)) ∧ R V (ρ 0) x₂ x₃ x₄ x₅ x₆ :=
    ex (h₂.shift.graph.and q₂)
  have q₀ : Uniform fun V _ ρ ↦ ∃ x₁ ∈ V, x₁ = t₁ V ρ ∧ ∃ x₂ ∈ V, x₂ = t₂ V ρ ∧
      ∃ x₃ ∈ V, x₃ = t₃ V ρ ∧ ∃ x₄ ∈ V, x₄ = t₄ V ρ ∧
      ∃ x₅ ∈ V, x₅ = t₅ V ρ ∧ ∃ x₆ ∈ V, x₆ = t₆ V ρ ∧ R V x₁ x₂ x₃ x₄ x₅ x₆ :=
    ex (h₁.graph.and q₁)
  exact q₀.of_iff fun V _ ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, _, _, e₃, _, _, e₄, _, _, e₅, _, _, e₆, hr⟩ ↦
      e₁ ▸ e₂ ▸ e₃ ▸ e₄ ▸ e₅ ▸ e₆ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem V ρ hρ, rfl, _, h₂.mem V ρ hρ, rfl, _, h₃.mem V ρ hρ, rfl,
       _, h₄.mem V ρ hρ, rfl, _, h₅.mem V ρ hρ, rfl, _, h₆.mem V ρ hρ, rfl, hr⟩⟩

/-! ### Pair-membership quantifiers -/

/-- Helper: `ZFSet.pair x y` is transitive-bounded in `p` via Kuratowski encoding. -/
private theorem pair_mem_witness {p x y : ZFSet.{u}} (he : p = ZFSet.pair x y) :
    ∃ u ∈ p, x ∈ u ∧ ∃ v ∈ p, y ∈ v := by
  subst he
  exact ⟨{x}, ZFSet.mem_insert _ _, ZFSet.mem_singleton.mpr rfl,
    {x, y}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩

/-- Bounded existential quantifier over ordered pairs `ZFSet.pair x y ∈ ρ r`. -/
theorem d0_bex_pair (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ x y, ZFSet.pair x y ∈ ρ r ∧ P (envCons y (envCons x ρ)) := by
  have h := PureDelta0.bex r (PureDelta0.bex 0 (PureDelta0.bex 0
    (PureDelta0.bex 2 (PureDelta0.bex 0
      ((PureDelta0.isPair 2 0 4).and
        (hP.reindex fun | 0 => 0 | 1 => 2 | n + 2 => n + 5))))))
  refine h.of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨p, hp, u, -, x, -, v, -, y, -, heq, hp'⟩
    refine ⟨x, y, heq ▸ hp, ?_⟩
    have : (envCons y (envCons v (envCons x (envCons u (envCons p ρ)))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 5) = envCons y (envCons x ρ) :=
      funext fun i ↦ by rcases i with _ | _ | i <;> rfl
    exact this ▸ hp'
  · rintro ⟨x, y, hp, hp'⟩
    obtain ⟨u, hu, hx, v, hv, hy⟩ := pair_mem_witness (p := ZFSet.pair x y) rfl
    refine ⟨ZFSet.pair x y, hp, u, hu, x, hx, v, hv, y, hy, rfl, ?_⟩
    have : (envCons y (envCons v (envCons x (envCons u (envCons (ZFSet.pair x y) ρ)))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 5) = envCons y (envCons x ρ) :=
      funext fun i ↦ by rcases i with _ | _ | i <;> rfl
    exact this ▸ hp'

/-- Bounded universal quantifier over ordered pairs `ZFSet.pair x y ∈ ρ r`. -/
theorem d0_ball_pair (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ x y, ZFSet.pair x y ∈ ρ r → P (envCons y (envCons x ρ)) :=
  (d0_bex_pair r hP.not).not.of_iff fun _ ↦ by push Not; rfl

/-- Bounded existential quantifier over ordered pairs `ZFSet.pair x y ∈ ρ r` for `PureFormula`. -/
theorem pf_bex_pair (r : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) :
    PureFormula fun T ρ ↦ ∃ x y, ZFSet.pair x y ∈ ρ r ∧ P T (envCons y (envCons x ρ)) := by
  have h := PureFormula.bex r (PureFormula.bex 0 (PureFormula.bex 0
    (PureFormula.bex 2 (PureFormula.bex 0
      ((PureDelta0.isPair 2 0 4).toPureFormula.and
        (hP.reindex fun | 0 => 0 | 1 => 2 | n + 2 => n + 5))))))
  refine h.of_iff fun T _ ρ _ ↦ ?_
  constructor
  · rintro ⟨p, hp, u, -, x, -, v, -, y, -, heq, hp'⟩
    refine ⟨x, y, heq ▸ hp, ?_⟩
    have : (envCons y (envCons v (envCons x (envCons u (envCons p ρ)))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 5) = envCons y (envCons x ρ) :=
      funext fun i ↦ by rcases i with _ | _ | i <;> rfl
    exact this ▸ hp'
  · rintro ⟨x, y, hp, hp'⟩
    obtain ⟨u, hu, hx, v, hv, hy⟩ := pair_mem_witness (p := ZFSet.pair x y) rfl
    refine ⟨ZFSet.pair x y, hp, u, hu, x, hx, v, hv, y, hy, rfl, ?_⟩
    have : (envCons y (envCons v (envCons x (envCons u (envCons (ZFSet.pair x y) ρ)))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 5) = envCons y (envCons x ρ) :=
      funext fun i ↦ by rcases i with _ | _ | i <;> rfl
    exact this ▸ hp'

/-- Bounded universal quantifier over ordered pairs `ZFSet.pair x y ∈ ρ r` for `PureFormula`. -/
theorem pf_ball_pair (r : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) :
    PureFormula fun T ρ ↦ ∀ x y, ZFSet.pair x y ∈ ρ r → P T (envCons y (envCons x ρ)) :=
  (pf_bex_pair r hP.not).not.of_iff fun _ _ _ _ ↦ by push Not; rfl

/-- Bounded existential quantifier over ordered pairs in a `Term` for `Uniform`. -/
theorem u_bex_pair {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (ht : Term t) (hP : Uniform P) :
    Uniform fun V _ ρ ↦ ∃ x y, ZFSet.pair x y ∈ t V ρ ∧ P V (envCons y (envCons x ρ)) := by
  have h := ((CaptureFormula.mem (.pair (.var 1) (.var 0)) ht.shift.shift).and hP).ex.ex
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨x, _, y, _, hp, hp'⟩; exact ⟨x, y, hp, hp'⟩
  · rintro ⟨x, y, hp, hp'⟩
    have hpt : ZFSet.pair x y ∈ V := trans (ht.mem V ρ hρ) hp
    obtain ⟨u, hu, hx, v, hv, hy⟩ := pair_mem_witness (p := ZFSet.pair x y) rfl
    exact ⟨x, trans (trans hpt hu) hx, y, trans (trans hpt hv) hy, hp, hp'⟩

/-- Bounded universal quantifier over ordered pairs in a `Term` for `Uniform`. -/
theorem u_ball_pair {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (ht : Term t) (hP : Uniform P) :
    Uniform fun V _ ρ ↦ ∀ x y, ZFSet.pair x y ∈ t V ρ → P V (envCons y (envCons x ρ)) :=
  (u_bex_pair ht hP.not).not.of_iff fun _ _ _ _ ↦ by push Not; rfl

/-! ### Standard `Term` library -/

section TermLib

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Constant `Term` for `zfNat n`. -/
theorem term_zfNat (n : ℕ) : Term.{u} fun _ _ _ ↦ zfNat.{u} n := by
  induction n with
  | zero => exact Term.empty
  | succ n ih => exact Term.insert ih ih

/-- Unary `Term` for cardinal successor `cardSuccIn V t`. -/
theorem term_cardSuccIn (ht : Term t) : Term fun V _ ρ ↦ cardSuccIn V (t V ρ) := by
  have hord : Uniform.{u} fun _ _ ρ ↦ ZFSet.IsOrdinal (ρ 0) := .bounded (PureDelta0.isOrdinal 0)
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = cardSuccIn V (ρ 1) := by
    have hspec : Uniform.{u} fun V _ ρ ↦
        ZFSet.IsOrdinal (ρ 0) ∧ ¬ HasInjectionIn V (ρ 0) (ρ 1) ∧
        ∀ b ∈ ρ 0, HasInjectionIn V b (ρ 1) :=
      hord.and (has_injection.not.and
        (ball (.var 0) (has_injection.reindex (fun | 0 => 0 | _ => 2))))
    refine hspec.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · rintro ⟨ho, hnot, hlt⟩
      rcases lt_trichotomy (ρ 0).rank (cardSuccIn V (ρ 1)).rank with hl | he | hg
      · have hm : ρ 0 ∈ cardSuccIn V (ρ 1) := by
          have := Ordinal.toZFSet_mem_toZFSet_iff.mpr hl
          rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn (hρ 1)).toZFSet_rank_eq] at this
        exact (hnot (hasInjectionIn_of_mem_cardSuccIn (hρ 1) hm)).elim
      · have := congrArg Ordinal.toZFSet he
        rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn (hρ 1)).toZFSet_rank_eq] at this
      · have hm : cardSuccIn V (ρ 1) ∈ ρ 0 := by
          have := Ordinal.toZFSet_mem_toZFSet_iff.mpr hg
          rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn (hρ 1)).toZFSet_rank_eq] at this
        exact (not_hasInjectionIn_cardSuccIn (hρ 1) (hlt _ hm)).elim
    · rintro he
      rw [he]
      exact ⟨isOrdinal_cardSuccIn (hρ 1), not_hasInjectionIn_cardSuccIn (hρ 1),
        fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn (hρ 1) hb⟩
  exact ⟨fun V _ ρ hρ ↦ cardSuccIn_mem (ht.mem V ρ hρ),
    app₂ (R := fun V _ y a ↦ y = cardSuccIn V a) h (.var 0) ht.shift⟩

/-- Constant `Term` for `aleph2In V`. -/
theorem term_aleph2 : Term.{u} fun V _ _ ↦ aleph2In V :=
  term_cardSuccIn Term.aleph1

/-- Rewrite a `Term` along a pointwise equality valid in every transitive model. -/
theorem term_of_eq
    {t₁ t₂ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : Term t₁) (he : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] ρ, (∀ i, ρ i ∈ V) →
      t₁ V ρ = t₂ V ρ) : Term t₂ :=
  ⟨fun V _ ρ hρ ↦ he V ρ hρ ▸ h.mem V ρ hρ,
    h.graph.of_iff fun V _ ρ hρ ↦ by rw [he V _ fun i ↦ hρ (i + 1)]⟩

/-- Unary `Term` for singleton `{t}`. -/
theorem term_singleton (ht : Term t) : Term fun V _ ρ ↦ ({t V ρ} : ZFSet.{u}) :=
  term_of_eq (Term.insert ht Term.empty) fun _ _ _ _ ↦ by ext x; simp

/-- Binary `Term` for unordered pair `{t, s}`. -/
theorem term_upair (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ({t V ρ, s V ρ} : ZFSet.{u}) :=
  Term.insert ht (term_singleton hs)

/-- Unary `Term` for ordinal successor `insert t t`. -/
theorem term_succ (ht : Term t) : Term fun V _ ρ ↦ insert (t V ρ) (t V ρ) :=
  Term.insert ht ht

/-- Binary `Term` for set union `t ∪ s`. -/
theorem term_union (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ t V ρ ∪ s V ρ := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ρ 1 ∪ ρ 2 := by
    have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 ∪ ρ 2 :=
      PureDelta0.isUnion 1 2 0
    exact .bounded hd
  exact ⟨fun V _ ρ hρ ↦ union_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = a ∪ b) h (.var 0) ht.shift hs.shift⟩

/-- Binary `Term` for set intersection `t ∩ s`. -/
theorem term_inter (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ t V ρ ∩ s V ρ := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 ∩ ρ 2 := by
    refine ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3))).and
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 1)))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]
      exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
    · intro he; rw [he]
      exact ⟨fun _ hz ↦ ZFSet.mem_inter.mp hz,
        fun _ ha hb ↦ ZFSet.mem_inter.mpr ⟨ha, hb⟩⟩
  exact ⟨fun V _ ρ hρ ↦ inter_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = a ∩ b) (.bounded h) (.var 0) ht.shift hs.shift⟩

/-- Binary `Term` for set difference `t \ s`. -/
theorem term_sdiff (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ t V ρ \ s V ρ := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 \ ρ 2 := by
    refine ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3).not)).and
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).not.imp (PureDelta0.mem 0 1)))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sdiff]
      exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
    · intro he; rw [he]
      exact ⟨fun _ hz ↦ ZFSet.mem_sdiff.mp hz,
        fun _ ha hb ↦ ZFSet.mem_sdiff.mpr ⟨ha, hb⟩⟩
  exact ⟨fun V _ ρ hρ ↦ sdiff_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = a \ b) (.bounded h) (.var 0) ht.shift hs.shift⟩

/-- Binary `Term` for Cartesian product `ZFSet.prod t s`. -/
theorem term_prod (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ZFSet.prod (t V ρ) (s V ρ) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2) := by
    refine ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4
      (PureDelta0.isPair 1 0 2)))).and
      (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.bex 2
        (PureDelta0.isPair 2 1 0))))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_prod]
      exact ⟨h1 z, fun ⟨a, ha, b, hb, hz⟩ ↦ let ⟨w, hw, he⟩ := h2 a ha b hb; hz ▸ he ▸ hw⟩
    · intro he; rw [he]
      exact ⟨fun _ hz ↦ by
          obtain ⟨a, ha, b, hb, h⟩ := ZFSet.mem_prod.mp hz; exact ⟨a, ha, b, hb, h⟩,
        fun a ha b hb ↦ ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, rfl⟩⟩
  exact ⟨fun V _ ρ hρ ↦ prod_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = ZFSet.prod a b) (.bounded h) (.var 0) ht.shift hs.shift⟩

/-- Unary `Term` for relation domain `dom t`. -/
theorem term_dom (ht : Term t) : Term fun V _ ρ ↦ dom (t V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = dom (ρ 1) := by
    have he : Uniform.{u} fun V _ ρ ↦
        ∀ z ∈ V, z ∈ ρ 0 ↔ ∃ y ∈ V, ZFSet.pair z y ∈ ρ 1 :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        (ex (CaptureFormula.mem (.pair (.var 1) (.var 0)) (.var 3))))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext z; constructor
      · intro hz; obtain ⟨y, -, hy⟩ := (h z (trans (hρ 0) hz)).mp hz; exact mem_dom.mpr ⟨y, hy⟩
      · intro hz; obtain ⟨y, hy⟩ := mem_dom.mp hz
        have hpy := trans (hρ 1) hy
        obtain ⟨u, hu, hz', v, hv, hy'⟩ := pair_mem_witness (p := ZFSet.pair z y) rfl
        exact (h z (trans (trans hpy hu) hz')).mpr ⟨y, trans (trans hpy hv) hy', hy⟩
    · intro he z _; rw [he]
      constructor
      · intro hz; obtain ⟨y, hy⟩ := mem_dom.mp hz
        obtain ⟨_, _, _, v, hv, hy'⟩ := pair_mem_witness (p := ZFSet.pair z y) rfl
        exact ⟨y, trans (trans (trans (hρ 1) hy) hv) hy', hy⟩
      · rintro ⟨y, -, hy⟩; exact mem_dom.mpr ⟨y, hy⟩
  exact ⟨fun V _ ρ hρ ↦ dom_mem (ht.mem V ρ hρ),
    app₂ (R := fun _ _ y a ↦ y = dom a) h (.var 0) ht.shift⟩

/-- Unary `Term` for relation range `ran t`. -/
theorem term_ran (ht : Term t) : Term fun V _ ρ ↦ ran (t V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ran (ρ 1) := by
    have he : Uniform.{u} fun V _ ρ ↦
        ∀ z ∈ V, z ∈ ρ 0 ↔ ∃ x ∈ V, ZFSet.pair x z ∈ ρ 1 :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        (ex (CaptureFormula.mem (.pair (.var 0) (.var 1)) (.var 3))))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext z; constructor
      · intro hz; obtain ⟨x, -, hx⟩ := (h z (trans (hρ 0) hz)).mp hz; exact mem_ran.mpr ⟨x, hx⟩
      · intro hz; obtain ⟨x, hx⟩ := mem_ran.mp hz
        have hpx := trans (hρ 1) hx
        obtain ⟨u, hu, hx', v, hv, hz'⟩ := pair_mem_witness (p := ZFSet.pair x z) rfl
        exact (h z (trans (trans hpx hv) hz')).mpr ⟨x, trans (trans hpx hu) hx', hx⟩
    · intro he z _; rw [he]
      constructor
      · intro hz; obtain ⟨x, hx⟩ := mem_ran.mp hz
        obtain ⟨u, hu, hx', _, _, _⟩ := pair_mem_witness (p := ZFSet.pair x z) rfl
        exact ⟨x, trans (trans (trans (hρ 1) hx) hu) hx', hx⟩
      · rintro ⟨x, -, hx⟩; exact mem_ran.mpr ⟨x, hx⟩
  exact ⟨fun V _ ρ hρ ↦ ran_mem (ht.mem V ρ hρ),
    app₂ (R := fun _ _ y a ↦ y = ran a) h (.var 0) ht.shift⟩

/-- Binary `Term` for relation restriction `restrict t s`. -/
theorem term_restrict (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ restrict (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = restrict (ρ 1) (ρ 2) := by
    have he : Uniform.{u} fun V _ ρ ↦
        ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ ρ 1 ∧ ∃ a ∈ ρ 2, ∃ b ∈ V, z = ZFSet.pair a b :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        ((CaptureFormula.mem (.var 0) (.var 2)).and
          (bex (.var 3) (ex (CaptureFormula.eq (.var 2) (.pair (.var 1) (.var 0)))))))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext z; rw [mem_restrict]; constructor
      · intro hz
        obtain ⟨hz1, a, ha, b, -, heq⟩ := (h z (trans (hρ 0) hz)).mp hz
        exact ⟨hz1, a, ha, b, heq⟩
      · rintro ⟨hz1, a, ha, b, heq⟩
        have hzV := trans (hρ 1) hz1
        obtain ⟨_, _, _, v, hv, hb⟩ := pair_mem_witness heq
        exact (h z hzV).mpr ⟨hz1, a, ha, b, trans (trans hzV hv) hb, heq⟩
    · intro he z _; rw [he, mem_restrict]
      refine and_congr_right fun hz1 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦ ?_
      constructor
      · rintro ⟨b, heq⟩
        have hzV := trans (hρ 1) hz1
        obtain ⟨_, _, _, v, hv, hb⟩ := pair_mem_witness heq
        exact ⟨b, trans (trans hzV hv) hb, heq⟩
      · rintro ⟨b, -, heq⟩; exact ⟨b, heq⟩
  exact ⟨fun V _ ρ hρ ↦ restrict_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = restrict a b) h (.var 0) ht.shift hs.shift⟩

/-- Binary `Term` for function evaluation `apply t s`. -/
theorem term_apply (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ apply (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 1) (ρ 2) := by
    have he : Uniform.{u} fun V _ ρ ↦
        ∀ z ∈ V, z ∈ ρ 0 ↔ ∃ y ∈ V, ZFSet.pair (ρ 2) y ∈ ρ 1 ∧ z ∈ y :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff
        (ex ((CaptureFormula.mem (.pair (.var 4) (.var 0)) (.var 3)).and
          (CaptureFormula.mem (.var 1) (.var 0)))))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
      · intro hz; obtain ⟨y, -, hy, hzy⟩ := (h z (trans (hρ 0) hz)).mp hz
        exact ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hy⟩, hy⟩, hzy⟩
      · rintro ⟨y, hy, hzy⟩
        have hmem := (ZFSet.mem_sep.mp hy).2
        have hpy := trans (hρ 1) hmem
        obtain ⟨_, _, _, v, hv, hy'⟩ := pair_mem_witness (p := ZFSet.pair (ρ 2) y) rfl
        have hyV : y ∈ V := trans (trans hpy hv) hy'
        exact (h z (trans hyV hzy)).mpr ⟨y, hyV, hmem, hzy⟩
    · intro he z _; rw [he, apply, ZFSet.mem_sUnion]; constructor
      · rintro ⟨y, hy, hzy⟩
        have hmem := (ZFSet.mem_sep.mp hy).2
        have hpy := trans (hρ 1) hmem
        obtain ⟨_, _, _, v, hv, hy'⟩ := pair_mem_witness (p := ZFSet.pair (ρ 2) y) rfl
        exact ⟨y, trans (trans hpy hv) hy', hmem, hzy⟩
      · rintro ⟨y, -, hy, hzy⟩
        exact ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hy⟩, hy⟩, hzy⟩
  exact ⟨fun V _ ρ hρ ↦ apply_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = apply a b) h (.var 0) ht.shift hs.shift⟩

/-- Unary `Term` for relativized powerset `powersetIn V t`. -/
theorem term_powersetIn (ht : Term t) : Term fun V _ ρ ↦ powersetIn V (t V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = powersetIn V (ρ 1) := by
    have he : Uniform.{u} fun V _ ρ ↦ ∀ z ∈ V, z ∈ ρ 0 ↔ z ⊆ ρ 1 :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff (sub (.var 0) (.var 2)))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext z; constructor
      · intro hz; exact (mem_powersetIn (hρ 1)).mpr
          ⟨trans (hρ 0) hz, (h z (trans (hρ 0) hz)).mp hz⟩
      · intro hz; obtain ⟨hzV, hsub⟩ := (mem_powersetIn (hρ 1)).mp hz
        exact (h z hzV).mpr hsub
    · intro he z hzV; rw [he]
      exact (mem_powersetIn (hρ 1)).trans (and_iff_right hzV)
  exact ⟨fun V _ ρ hρ ↦ powersetIn_mem (ht.mem V ρ hρ),
    app₂ (R := fun V _ y a ↦ y = powersetIn V a) h (.var 0) ht.shift⟩

/-- Binary `Term` for relativized function space `funsIn V t s`. -/
theorem term_funsIn (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ funsIn V (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = funsIn V (ρ 1) (ρ 2) := by
    have he : Uniform.{u} fun V _ ρ ↦ ∀ f ∈ V, f ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 1) (ρ 2) f :=
      all ((CaptureFormula.mem (.var 0) (.var 1)).iff (func (.var 2) (.var 3) (.var 0)))
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    constructor
    · intro h; ext f; constructor
      · intro hf; exact (mem_funsIn (hρ 1) (hρ 2)).mpr
          ⟨trans (hρ 0) hf, (h f (trans (hρ 0) hf)).mp hf⟩
      · intro hf; obtain ⟨hfV, hfn⟩ := (mem_funsIn (hρ 1) (hρ 2)).mp hf
        exact (h f hfV).mpr hfn
    · intro he f hfV; rw [he]
      exact (mem_funsIn (hρ 1) (hρ 2)).trans (and_iff_right hfV)
  exact ⟨fun V _ ρ hρ ↦ funsIn_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun V _ y a b ↦ y = funsIn V a b) h (.var 0) ht.shift hs.shift⟩

end TermLib

/-! ### Standard predicate library -/

/-- `ZFSet.IsOrdinal` is `Uniform`. -/
theorem u_isOrdinal : Uniform.{u} fun _ _ ρ ↦ ZFSet.IsOrdinal (ρ 0) :=
  .bounded (PureDelta0.isOrdinal 0)

/-- `IsCountableIn` is `Uniform`. -/
theorem u_isCountableIn : Uniform.{u} fun V _ ρ ↦ IsCountableIn V (ρ 0) :=
  uniform_countable

/-- `IsFiniteIn` is `Uniform`. -/
theorem u_isFiniteIn : Uniform.{u} fun V _ ρ ↦ IsFiniteIn V (ρ 0) :=
  uniform_finite

/-- `ExistsBinarySouslinTreeIn` is `Uniform` (parameter-free). -/
theorem u_existsBinarySouslinTreeIn :
    Uniform.{u} fun V _ _ ↦ ExistsBinarySouslinTreeIn V := by
  have h : Uniform.{u} fun V _ _ ↦ ∃ T ∈ V, IsBinarySouslinTreeIn V T :=
    ex uniform_tree
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `IsCardinalIn` is `Uniform`. -/
theorem u_isCardinalIn : Uniform.{u} fun V _ ρ ↦ IsCardinalIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ZFSet.IsOrdinal (ρ 0) ∧ ∀ α ∈ ρ 0, ¬ HasInjectionIn V (ρ 0) α :=
    u_isOrdinal.and (ball (.var 0) (has_injection.reindex (fun | 0 => 1 | _ => 0)).not)
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `GCHIn` is `Uniform` (parameter-free). -/
theorem u_gchIn : Uniform.{u} fun V _ _ ↦ GCHIn V := by
  have h : Uniform.{u} fun V _ _ ↦
      ∀ κ ∈ V, IsCardinalIn V κ → ZFSet.omega ⊆ κ →
        HasInjectionIn V (powersetIn V κ) (cardSuccIn V κ) :=
    all (imp u_isCardinalIn (imp (sub Term.omega (.var 0))
      (app₂ has_injection (term_powersetIn (.var 0)) (term_cardSuccIn (.var 0)))))
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `IsClubIn` is `Uniform`. -/
theorem u_isClubIn : Uniform.{u} fun V _ ρ ↦ IsClubIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ⊆ aleph1In V ∧
      (∀ α ∈ aleph1In V, ∃ β ∈ ρ 0, α ∈ β) ∧
      ∀ α ∈ aleph1In V, α ≠ ∅ →
        (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0 :=
    (sub (.var 0) Term.aleph1).and
      ((ball Term.aleph1 (bex (.var 1) (CaptureFormula.mem (.var 1) (.var 0)))).and
       (ball Term.aleph1 (imp (CaptureFormula.eq (.var 0) Term.empty).not
         (imp (ball (.var 0) (bex (.var 2)
           ((CaptureFormula.mem (.var 1) (.var 0)).and
            (CaptureFormula.mem (.var 0) (.var 2)))))
           (CaptureFormula.mem (.var 0) (.var 1))))))
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `IsStationaryIn` is `Uniform`. -/
theorem u_isStationaryIn : Uniform.{u} fun V _ ρ ↦ IsStationaryIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ⊆ aleph1In V ∧ ∀ C ∈ V, IsClubIn V C → ∃ α ∈ ρ 0, α ∈ C :=
    (sub (.var 0) Term.aleph1).and
      (all (imp u_isClubIn (bex (.var 1) (CaptureFormula.mem (.var 0) (.var 1)))))
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `DiamondIn` is `Uniform` (parameter-free). -/
theorem u_diamondIn : Uniform.{u} fun V _ _ ↦ DiamondIn V := by
  have h : Uniform.{u} fun V _ _ ↦
      ∃ D ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V (aleph1In V)) D ∧
        (∀ α ∈ aleph1In V, apply D α ⊆ α) ∧
        ∀ A ∈ powersetIn V (aleph1In V),
          ∃ S ∈ V, (∀ α ∈ V, α ∈ S ↔ α ∈ aleph1In V ∧ apply D α = A ∩ α) ∧
            IsStationaryIn V S :=
    ex ((func Term.aleph1 (term_powersetIn Term.aleph1) (.var 0)).and
      ((ball Term.aleph1 (sub (term_apply (.var 1) (.var 0)) (.var 0))).and
       (ball (term_powersetIn Term.aleph1) (ex
         ((all ((CaptureFormula.mem (.var 0) (.var 1)).iff
           ((CaptureFormula.mem (.var 0) Term.aleph1).and
            (CaptureFormula.eq (term_apply (.var 3) (.var 0))
              (term_inter (.var 2) (.var 0)))))).and u_isStationaryIn)))))
  refine h.of_iff fun V _ _ _ ↦ ?_
  unfold DiamondIn
  refine exists_congr fun D ↦ and_congr_right fun hD ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun A hA ↦ ?_
  have hAm := (mem_powersetIn aleph1In_mem).mp hA |>.1
  constructor
  · rintro ⟨S, hS, hdef, hstat⟩
    have heq : S = ZFSet.sep (fun α ↦ apply D α = A ∩ α) (aleph1In V) := by
      ext α; rw [ZFSet.mem_sep]
      constructor
      · intro hα; exact (hdef α (trans hS hα)).mp hα
      · intro hα; exact (hdef α (trans aleph1In_mem hα.1)).mpr hα
    exact heq ▸ hstat
  · intro hstat
    have h_app : Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 1) (ρ 2) :=
      (term_apply (.var 0) (.var 1)).graph.of_iff fun _ _ _ _ ↦ Iff.rfl
    have h_inter : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ρ 1 ∩ ρ 2 :=
      (term_inter (.var 0) (.var 1)).graph.of_iff fun _ _ _ _ ↦ Iff.rfl
    have hd : Definable1 V fun α ↦ apply D α = A ∩ α := by
      have happ : Definable3 V fun y f a ↦ y = apply f a := uniform_toDefinablePred h_app V
      have hint : Definable3 V fun y a b ↦ y = a ∩ b := uniform_toDefinablePred h_inter V
      have hDt : DefTerm V (fun ρ ↦ apply D (ρ 0)) :=
        DefTerm.app2 happ (fun _ hf _ ha ↦ apply_mem hf ha) (DefTerm.const hD) (DefTerm.var 0)
      have hIt : DefTerm V (fun ρ ↦ A ∩ ρ 0) :=
        DefTerm.app2 hint (fun _ ha _ hb ↦ inter_mem ha hb) (DefTerm.const hAm) (DefTerm.var 0)
      exact DefinablePred.eq' hDt hIt
    refine ⟨ZFSet.sep (fun α ↦ apply D α = A ∩ α) (aleph1In V),
      sep_mem_of_definable hd aleph1In_mem, fun α _ ↦ ZFSet.mem_sep, hstat⟩

/-- `IsLimitOrdinal` is `Uniform`. -/
theorem u_isLimitOrdinal : Uniform.{u} fun _ _ ρ ↦ IsLimitOrdinal (ρ 0) :=
  .bounded (PureDelta0.isLimitOrdinal 0)

/-- `IsFunction` is `Uniform`. -/
theorem u_isFunction : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ z ∈ ρ 0, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
      ∀ a ∈ V, ∀ b₁ ∈ V, ∀ b₂ ∈ V,
        ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂ := by
    exact (ball (.var 0) (ex (ex (CaptureFormula.eq (.var 2) (.pair (.var 1) (.var 0)))))).and
      (all (all (all (imp (CaptureFormula.mem (.pair (.var 2) (.var 1)) (.var 3))
        (imp (CaptureFormula.mem (.pair (.var 2) (.var 0)) (.var 3))
          (CaptureFormula.eq (.var 1) (.var 0)))))))
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  unfold IsFunction
  refine and_congr ?_ ?_
  · refine forall₂_congr fun z hz ↦ ⟨fun ⟨a, _, b, _, he⟩ ↦ ⟨a, b, he⟩, fun ⟨a, b, he⟩ ↦ ?_⟩
    obtain ⟨u, hu, ha, v, hv, hb⟩ := pair_mem_witness he
    have hzV := trans (hρ 0) hz
    exact ⟨a, trans (trans hzV hu) ha, b, trans (trans hzV hv) hb, he⟩
  · exact ⟨fun hf a b₁ b₂ h1 h2 ↦ by
      have hp1 := trans (hρ 0) h1; have hp2 := trans (hρ 0) h2
      obtain ⟨u, hu, ha, v1, hv1, hb1⟩ := pair_mem_witness (p := ZFSet.pair a b₁) rfl
      obtain ⟨_, _, _, v2, hv2, hb2⟩ := pair_mem_witness (p := ZFSet.pair a b₂) rfl
      exact hf a (trans (trans hp1 hu) ha) b₁ (trans (trans hp1 hv1) hb1)
        b₂ (trans (trans hp2 hv2) hb2) h1 h2,
      fun hf a _ b₁ _ b₂ _ h1 h2 ↦ hf a b₁ b₂ h1 h2⟩

/-- `CHIn` is `Uniform` (parameter-free). -/
theorem u_chIn : Uniform.{u} fun V _ _ ↦ CHIn V := by
  have h : Uniform.{u} fun V _ _ ↦
      HasInjectionIn V (powersetIn V ZFSet.omega) (aleph1In V) :=
    app₂ has_injection (term_powersetIn Term.omega) Term.aleph1
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `ForcingPoset.Le` is `Uniform` when specialized to a fixed poset `Q` on `V`,
or `Definable2 V Q.Le` directly. -/
theorem definable_poset_le {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Definable2 V Q.Le :=
  definable_le Q

end TopologyByExample.Forcing.FormulaMeta
