/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentColumn
public import Mathlib.Data.Nat.Pairing

/-!
# Decoding prescribed values from a trivialization

A trivializer recovers every prescribed sequence after finitely many errors.
Repeating each bit infinitely often turns eventual agreement into equality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order Filter

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

/-- A binary sequence. -/
abbrev Bits := ℕ → Fin 2

/-- Repeat every bit infinitely often. -/
def repeatBits (p : Bits) (m : ℕ) : Fin 2 := p (Nat.unpair m).1

/-- A tail of the repeated sequence determines the original sequence. -/
theorem decode {p q : Bits} (h : ∀ᶠ m in atTop, repeatBits p m = repeatBits q m) :
    p = q := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 h
  funext i
  simpa [repeatBits] using hn _ (Nat.right_le_pair i n)

/-- Triviality of every coherent family, expressed with total functions. -/
def Vanishes (V : Type) [AddCommGroup V] : Prop :=
  ∀ f : K → K → K → V, Coherent f →
    ∃ g : K → K → V, ∀ b a, b ≤ a → ∀ᶠ x in cofinite, x < b → f a b x = g b x + g a x

/-- Binary coefficients have exponent two. -/
theorem cancel_bit (x : Fin 2) : x + x = 0 := by decide +revert

/-- Translate the negation of the catalogue statement to the total-function convention. -/
theorem binary_vanishes (hn : ¬NontrivialBinaryTwoCoherentOmegaTwo) : Vanishes (Fin 2) := by
  classical
  intro f hf
  let F : BinaryPairFamily K := fun b a _ x ↦ f a b x
  have hc : IsBinaryTwoCoherent F := by
    intro a b c hab hbc
    have ht := (Subtype.val_injective (p := (· ∈ Iio a))).tendsto_cofinite
    have he := ht.eventually (hf.2 a b c hab.le hbc.le)
    exact (eventually_cofinite.mp (he.mono fun x hx ↦ hx x.property))
  have ht : IsBinaryTwoTrivial F := by
    by_contra h
    exact hn ⟨F, hc, h⟩
  obtain ⟨g, hg⟩ := ht
  let G (a x : K) := if h : x < a then g a ⟨x, h⟩ else 0
  refine ⟨G, fun b a hba ↦ ?_⟩
  rcases hba.eq_or_lt with rfl | h
  · exact Eventually.of_forall fun x _ ↦ by simp [hf.1, cancel_bit]
  filter_upwards [((hg b a h).image Subtype.val).eventually_cofinite_notMem] with x hx hxb
  rw [show G b x = g b ⟨x, hxb⟩ from dite_eq_left hxb,
    show G a x = g a ⟨x, hxb.trans h⟩ from dite_eq_left (hxb.trans h)]
  exact of_not_not fun he ↦ hx ⟨⟨x, hxb⟩, he, rfl⟩

/-- Under vanishing, one family of vertex labels realizes all the prescribed
sequences with a cutoff that may depend on the two endpoints. -/
theorem uniformize {V : Type} [AddCommGroup V] (hv : Vanishes V)
    (data : K → T → ℕ → V) :
    ∃ g : K → K → V, ∀ a, Tall a → ∀ i, Lim i → ∀ᶠ m in atTop,
      data a i m = g (row a i) (point a i m) + g a (point a i m) := by
  obtain ⟨f, hf, hp⟩ := prescription data
  obtain ⟨g, hg⟩ := hv f hf
  refine ⟨g, fun a ha i hi ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  have he := (points ha hi).1.injective.tendsto_cofinite.eventually
    (hg _ _ (row_lt ha i).le)
  exact he.mono fun m hm ↦ (hp a ha i hi m).symm.trans (hm ((points ha hi).2.1 m))

/-- A family of binary labels decodes the given array of reals. -/
def Reads (p : K → T → Bits) (g : K → K → Fin 2) : Prop :=
  ∀ a, Tall a → ∀ b, Tall b → ∀ i, Lim i →
    (∀ t < i, c a t = c b t ∧ g a (c a t) = g b (c b t)) → p a i = p b i

/-- The common lower label cancels when the upper labels agree on the shared ladder. -/
theorem reading (hv : Vanishes (Fin 2)) (p : K → T → Bits) :
    ∃ g, Reads p g := by
  obtain ⟨g, hg⟩ := uniformize hv fun a i ↦ repeatBits (p a i)
  refine ⟨g, fun a ha b hb i hi h ↦ decode ?_⟩
  have hr : row a i = row b i := by
    have h₁ := row_spec ha i
    have h₂ := row_spec hb i
    exact le_antisymm (h₁.le fun t ↦ ((h t t.property).1).trans_lt (h₂.1 t))
      (h₂.le fun t ↦ ((h t t.property).1).symm.trans_lt (h₁.1 t))
  filter_upwards [hg a ha i hi, hg b hb i hi] with m h₁ h₂
  have he := h _ ((seq hi).2.1 m)
  exact h₁.trans ((congrArg₂ (· + ·) (congrArg₂ g hr he.1) he.2).trans h₂.symm)

end TopologyByExample.OpenProblems.CondensedTopology.Ladders
