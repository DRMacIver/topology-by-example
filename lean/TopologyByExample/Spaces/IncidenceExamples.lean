/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceActions
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Fintype.Perm
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.Perm.Basic

/-!
# Five incidence spaces

The examples use two elementary abelian groups, the infinite cyclic group,
and two products with the symmetric group on three letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

/-- A group with incidence labels and one of three rigidity hypotheses. -/
structure Model where
  /-- Underlying group. -/
  G : Type
  /-- The group law. -/
  [group : Group G]
  /-- The group is countable. -/
  [countable : Countable G]
  /-- The group is infinite. -/
  [infinite : Infinite G]
  /-- Conjugacy classes are finite. -/
  fc : FC G
  /-- Set defining the blocks. -/
  S : Set G
  /-- Distinguishing difference counts. -/
  labels : Labels S
  /-- Boolean groups, asymmetric labels on abelian groups, or noncommuting involutions. -/
  rigidity : (∀ g : G, g⁻¹ = g) ∨
    ((∀ a b : G, a * b = b * a) ∧ ∀ a : G, ∃ x ∈ S, a * x⁻¹ ∉ S) ∨
    ∃ a b : G, a⁻¹ = a ∧ b⁻¹ = b ∧ a * b ≠ b * a

attribute [instance] Model.group Model.countable Model.infinite

namespace Model

variable (M : Model)

/-- The incidence space associated with the model. -/
abbrev X := Point M.S

/-- The point stabilizer is trivial. -/
theorem sharp : Sharp M.S := by
  rcases M.rigidity with hi | ⟨hc, ha⟩ | ⟨a, b, ha, hb, hn⟩
  · exact sharp_boolean M.labels M.fc hi
  · let : CommGroup M.G := { M.group with mul_comm := hc }
    exact sharp_asymmetric M.labels ha
  · exact sharp_involutions M.labels M.fc ha hb hn

/-- Commutativity transfers to the whole homeomorphism group. -/
theorem comm (hc : ∀ a b : M.G, a * b = b * a) : AbelianHomeomorphismGroup M.X := by
  let : CommGroup M.G := { M.group with mul_comm := hc }
  exact abelian M.sharp

/-- Noncommuting translations persist. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup M.X := by
  obtain ⟨a, b, hn⟩ := h
  exact not_abelian hn

/-- Non-Boolean groups fail to interchange a pair. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace M.X := by
  obtain ⟨a, ha⟩ := h
  exact not_bihomogeneous M.sharp ha

/-- An element of infinite order rules out torsion. -/
theorem aperiodic (h : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup M.X := by
  obtain ⟨g, hg⟩ := h
  exact not_torsion hg

/-- Incidence spaces here have infinitely many points. -/
theorem not_finite : ¬ Finite M.X := not_finite_iff_infinite.mpr inferInstance

end Model

local instance multCountable {A : Type} [Countable A] : Countable (Multiplicative A) :=
  Multiplicative.toAdd.countable_iff.mpr inferInstance

local instance multInfinite {A : Type} [Infinite A] : Infinite (Multiplicative A) :=
  Multiplicative.toAdd.infinite_iff.mpr inferInstance

/-- Direct sum of countably many cyclic groups of order n. -/
abbrev V (n : ℕ) := Multiplicative (ℕ →₀ ZMod n)

/-- Every vector over the field with two elements is its own inverse. -/
theorem neg_two (g : V 2) : g⁻¹ = g := by
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_inv, Finsupp.neg_apply]
  exact (by decide : ∀ a : ZMod 2, -a = a) _

/-- The countable elementary abelian 2-group incidence example. -/
noncomputable def boolean : Model where
  G := V 2
  fc := fc_comm _
  S := (exists_labels (V 2)).choose
  labels := (exists_labels (V 2)).choose_spec
  rigidity := Or.inl neg_two

/-- Every element is its own inverse. -/
theorem boolean_inv : ∀ a : boolean.G, a⁻¹ = a := neg_two

/-- A seed with one horizontal and one vertical generator in the ternary group. -/
theorem ternary_seed : ∃ S : Set (V 3), Labels S ∧ ∀ a : V 3, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let p : V 3 := Multiplicative.ofAdd (Finsupp.single 0 1)
  let q : V 3 := Multiplicative.ofAdd (Finsupp.single 1 1)
  apply exists_asymmetric p q
  all_goals
    intro he
    have h₀ := congrArg (fun g : V 3 ↦ g.toAdd 0) he
    have h₁ := congrArg (fun g : V 3 ↦ g.toAdd 1) he
    simp [p, q, show (1 : ZMod 3) + 1 ≠ 0 by decide] at h₀ h₁

/-- The countable elementary abelian 3-group incidence example. -/
noncomputable def ternary : Model where
  G := V 3
  fc := fc_comm _
  S := ternary_seed.choose
  labels := ternary_seed.choose_spec.1
  rigidity := Or.inr (Or.inl ⟨mul_comm, ternary_seed.choose_spec.2⟩)

/-- Ternary translations commute. -/
theorem ternary_comm : ∀ a b : ternary.G, a * b = b * a := mul_comm (G := V 3)

/-- A generator of order three differs from its inverse. -/
theorem ternary_nonbool : ∃ a : ternary.G, a⁻¹ ≠ a := by
  change ∃ a : V 3, a⁻¹ ≠ a
  refine ⟨Multiplicative.ofAdd (Finsupp.single 0 1), fun h ↦ ?_⟩
  have he := congrArg (fun g : V 3 ↦ g.toAdd 0) h
  simp only [toAdd_inv, toAdd_ofAdd, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_eq_same] at he
  revert he
  decide

/-- Cubing annihilates the ternary group. -/
theorem ternary_torsion : ∀ g : ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  change ∀ g : V 3, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  intro g
  refine ⟨3, by decide, ?_⟩
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_pow, Finsupp.smul_apply, toAdd_one, Finsupp.zero_apply]
  exact (by decide : ∀ a : ZMod 3, (3 : ℕ) • a = 0) _

/-- The points 0, 1 and 3 give a seed on the integers. -/
theorem cyclic_seed : ∃ S : Set (Multiplicative ℤ), Labels S ∧
    ∀ a : Multiplicative ℤ, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  apply exists_asymmetric (Multiplicative.ofAdd 1) (Multiplicative.ofAdd 3) <;> decide

/-- Infinite cyclic incidence example. -/
noncomputable def cyclic : Model where
  G := Multiplicative ℤ
  fc := fc_comm _
  S := cyclic_seed.choose
  labels := cyclic_seed.choose_spec.1
  rigidity := Or.inr (Or.inl ⟨mul_comm, cyclic_seed.choose_spec.2⟩)

/-- Integer translations commute. -/
theorem cyclic_comm : ∀ a b : cyclic.G, a * b = b * a := mul_comm (G := Multiplicative ℤ)

private theorem generator (n : ℕ) (hn : 0 < n) :
    (Multiplicative.ofAdd (1 : ℤ)) ^ n ≠ 1 := by
  intro h
  have he := congrArg Multiplicative.toAdd h
  simp at he
  omega

/-- Integer translation by one has infinite order. -/
theorem cyclic_order : ∃ g : cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 :=
  ⟨Multiplicative.ofAdd (1 : ℤ), generator⟩

/-- Permutations of three letters. -/
abbrev D := Equiv.Perm (Fin 3)
/-- The first adjacent transposition. -/
def a : D := Equiv.swap 0 1
/-- The second adjacent transposition. -/
def b : D := Equiv.swap 1 2
private theorem noncomm : a * b ≠ b * a := by
  intro h
  have := DFunLike.congr_fun h 0
  exact (by decide : (a * b) 0 ≠ (b * a) 0) this

/-- All conjugates have the same second component. -/
theorem fc_prod (A : Type) [CommGroup A] : FC (D × A) := by
  intro g
  apply ((finite_univ (α := D)).prod (finite_singleton g.2)).subset
  rintro _ ⟨x, rfl⟩
  simp [mul_assoc]

/-- Adjacent transpositions do not commute. -/
theorem noncomm_prod (A : Type) [CommGroup A] :
    (a, (1 : A)) * (b, 1) ≠ (b, 1) * (a, 1) :=
  fun he ↦ noncomm (congrArg Prod.fst he)

/-- Product of the permutation group with an infinite countable abelian group. -/
noncomputable def product (A : Type) [CommGroup A] [Countable A] [Infinite A] : Model where
  G := D × A
  fc := fc_prod A
  S := (exists_labels (D × A)).choose
  labels := (exists_labels (D × A)).choose_spec
  rigidity := Or.inr (Or.inr ⟨(a, 1), (b, 1), by simp [a], by simp [b], noncomm_prod A⟩)

/-- A nonabelian torsion incidence example. -/
noncomputable def periodic : Model := product (V 2)

/-- A nonabelian incidence example with an element of infinite order. -/
noncomputable def mixed : Model := product (Multiplicative ℤ)

/-- Transpositions in the finite factor fail to commute. -/
theorem periodic_noncomm : ∃ x y : periodic.G, x * y ≠ y * x :=
  ⟨(a, 1), (b, 1), noncomm_prod (V 2)⟩

/-- Transpositions in the finite factor fail to commute. -/
theorem mixed_noncomm : ∃ x y : mixed.G, x * y ≠ y * x :=
  ⟨(a, 1), (b, 1), noncomm_prod (Multiplicative ℤ)⟩

/-- Every element of the product with the Boolean group has finite order. -/
theorem periodic_order : ∀ g : periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  change ∀ g : D × V 2, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  intro g
  refine ⟨Fintype.card D * 2, Nat.mul_pos Fintype.card_pos (by decide), ?_⟩
  apply Prod.ext
  · simp [pow_mul, pow_card_eq_one]
  · rw [Nat.mul_comm, pow_mul]
    have he : g.2 ^ 2 = 1 := by
      rw [pow_two]
      exact (congrArg (· * g.2) (neg_two g.2).symm).trans (inv_mul_cancel _)
    simp [he]

/-- Translation by one on the integer factor has infinite order. -/
theorem mixed_order : ∃ g : mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  change ∃ g : D × Multiplicative ℤ, ∀ n : ℕ, 0 < n → g ^ n ≠ 1
  exact ⟨(1, Multiplicative.ofAdd 1), fun n hn h ↦
    generator n hn (by simpa using congrArg Prod.snd h)⟩

end TopologyByExample.Spaces.Incidence
