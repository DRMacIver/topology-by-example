/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DominatingScale
public import TopologyByExample.Theorems.GammaImplications
public import Mathlib.Logic.Equiv.Nat

/-!
# Single gamma-cover selections for concentrated spaces

A set d-concentrated on a nonempty countable core has S1(Gamma,O).
One subsequence covers the core, leaving fewer than d points outside the
resulting open set. On the other subsequence, a missed domination target
selects members covering those remaining points. In particular every actual
d-scale with finite supports is Menger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Concentration on a countable core gives single gamma-to-open selections. -/
theorem sOne_gamma_open_of_concentrated {A Q : Set (ℕ → Bool)}
    (hA : ConcentratedOn A Q dominatingNumber) (hQ : Q.Countable) (hQn : Q.Nonempty)
    (hQA : Q ⊆ A) : SOne (gammaCovers A) (openCovers A) := by
  classical
  intro 𝒰 h𝒰
  let E := Equiv.natSumNatEquivNat
  obtain ⟨q, hq⟩ := hQ.exists_eq_range hQn
  have hqQ (n : ℕ) : q n ∈ Q := hq ▸ mem_range_self n
  let qa (n : ℕ) : A := ⟨q n, hQA (hqQ n)⟩
  choose V hV hqV using fun n ↦ (h𝒰 (E (Sum.inl n))).1.covers (qa n)
  have hVo : IsOpen (⋃ n, V n) := isOpen_iUnion fun n ↦
    (h𝒰 (E (Sum.inl n))).1.isOpen _ (hV n)
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.mp hVo
  have hQW : Q ⊆ W := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq ▸ hx
    have hm : qa n ∈ ⋃ k, V k := mem_iUnion.mpr ⟨n, hqV n⟩
    rw [← hWV] at hm
    exact hm
  let R := A \ W
  have hR : #R < dominatingNumber := hA W hWo hQW
  choose U hU hi using fun n ↦ (h𝒰 (E (Sum.inr n))).2.exists_injective_sequence
  let ra (x : R) : A := ⟨x.val, x.property.1⟩
  have he (x : R) (n : ℕ) : ∃ k, ∀ m ≥ k, ra x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 (E (Sum.inr n))).2.eventually_mem_of_injective
      (hU n) (hi n) (ra x))
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt hR : #(range f) < dominatingNumber)
  let T : ℕ ⊕ ℕ → Set A := Sum.elim V (fun n ↦ U n (g n))
  have hT (s : ℕ ⊕ ℕ) : T s ∈ 𝒰 (E s) := by
    cases s with
    | inl n => exact hV n
    | inr n => exact hU n (g n)
  let S (n : ℕ) := T (E.symm n)
  have hS (n : ℕ) : S n ∈ 𝒰 n := by
    simpa only [S, E.apply_symm_apply] using hT (E.symm n)
  refine ⟨S, hS, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    by_cases hx : x ∈ ⋃ n, V n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      refine ⟨S (E (Sum.inl n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inl] using hn
    · have hxW : x.val ∉ W := by
        intro h
        exact hx (hWV ▸ h)
      let r : R := ⟨x.val, x.property, hxW⟩
      obtain ⟨n, hn⟩ : ∃ n, f r n ≤ g n := by
        by_contra! h
        exact hg (f r) (mem_range_self r) (Eventually.of_forall fun n ↦ (h n).le)
      refine ⟨S (E (Sum.inr n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inr] using hf r n (g n) hn
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hS n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hS n)

/-- The finite-support core is nonempty. -/
theorem finiteSupport_nonempty : finiteSupport.Nonempty := by
  refine ⟨fun _ ↦ false, ?_⟩
  change (support (fun _ ↦ false)).Finite
  simp [support]

/-- Every d-scale with finite supports has S1(Gamma,O). -/
theorem sOne_gamma_open_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) :
    SOne (gammaCovers (withFiniteSupport f)) (openCovers (withFiniteSupport f)) :=
  sOne_gamma_open_of_concentrated (concentrated_dominatingScale f hf hi hd)
    countable_finiteSupport finiteSupport_nonempty (finiteSupport_subset_withFiniteSupport f)

/-- Every d-scale with finite supports is Menger. -/
theorem menger_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) : Menger (withFiniteSupport f) :=
  menger_of_sOne_gamma_open (sOne_gamma_open_dominatingScale f hf hi hd)

end TopologyByExample.ScaleSets
