/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# The Cao–Tomita space: definitions

We set up the space of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), 1565–1573, Example 3.3 (read directly), over an
abstract well-ordered type `K` (playing the role of the cardinal `𝔠⁺`) and an abstract family
`A : (ℕ → ℕ) → Set K` of sets (playing the role of disjoint stationary sets).

A point of the space is a pair `(y, f)` with `y : ℕ → ℕ` and `f : ℕ → K`; we store it as one
sequence `p : ℕ → Letter K` of pairs, so that the ambient space `ℕ → Letter K` is a countable
power of a discrete space, with the cylinders of `PiNat` as a basis. Write `f*` for the least
element strictly above every `f n` (`IsStar f α` says that `α` is `f*`), and
`z ∈ I_y` (`ctI y z`) when `{k | z k ≥ k}` is finite and every `n` with `y n = z n` lies below
some `k` with `z k ≥ k` (this is the paper's condition
`max {n | y n = z n} ≤ max {n | z n ≥ n} < ω`). The space is
`X = {(y, f) | f* ∈ A z for some z ∈ I_y}`.

The paper takes `A z` inside the set of ordinals of countable cofinality. We only require that
each element of `A z` is `γ*` for some sequence `γ` (`StarSet`); this set also contains the
successor ordinals, which does not affect the arguments.

The main result proved here is the density of `X` in the ambient space (`exists_mem_cylinder`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- A letter: a pair of a natural number and an element of `K`, with the discrete topology. -/
@[ext]
structure Letter (K : Type*) where
  /-- The `ℕ`-coordinate. -/
  yv : ℕ
  /-- The `K`-coordinate. -/
  fv : K

instance (K : Type*) : TopologicalSpace (Letter K) := ⊥

instance (K : Type*) : DiscreteTopology (Letter K) := ⟨rfl⟩

/-- The ambient space `ℕ → Letter K`, i.e. `ℕ^ℕ × K^ℕ` with `ℕ` and `K` discrete. -/
abbrev Amb (K : Type*) := ℕ → Letter K

variable {K : Type*} [LinearOrder K]

/-- `IsStar f α`: `α` is the least element strictly above every `f n`. -/
def IsStar (f : ℕ → K) (α : K) : Prop :=
  (∀ n, f n < α) ∧ ∀ β < α, ∃ n, β ≤ f n

theorem IsStar.unique {f : ℕ → K} {α α' : K} (h : IsStar f α) (h' : IsStar f α') : α = α' := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · obtain ⟨n, hn⟩ := h'.2 α hlt
    exact (h.1 n).not_ge hn
  · obtain ⟨n, hn⟩ := h.2 α' hlt
    exact (h'.1 n).not_ge hn

/-- The set of elements of the form `γ*`. -/
def StarSet (K : Type*) [LinearOrder K] : Set K := {α | ∃ γ : ℕ → K, IsStar γ α}

/-- The relation `z ∈ I_y` of Cao and Tomita. -/
def ctI (y z : ℕ → ℕ) : Prop :=
  (∃ N, ∀ k, N ≤ k → z k < k) ∧ ∀ n, y n = z n → ∃ k, n ≤ k ∧ k ≤ z k

/-- The `ℕ`-part `y` of a point. -/
def yOf (p : Amb K) : ℕ → ℕ := fun n => (p n).yv

/-- The `K`-part `f` of a point. -/
def fOf (p : Amb K) : ℕ → K := fun n => (p n).fv

/-- The Cao–Tomita set `X = {(y, f) | f* ∈ A z for some z ∈ I_y}`. -/
def ctSet (A : (ℕ → ℕ) → Set K) : Set (Amb K) :=
  {p | ∃ z, ctI (yOf p) z ∧ ∃ α ∈ A z, IsStar (fOf p) α}

/-- For every `y` there is a bounded `z ∈ I_y` that never agrees with `y`. -/
theorem exists_ctI (y : ℕ → ℕ) : ∃ z, ctI y z := by
  refine ⟨fun n => if y n = 0 then 1 else 0, ⟨2, fun k hk => ?_⟩, fun n hn => ?_⟩
  · dsimp only
    split_ifs <;> omega
  · dsimp only at hn
    split_ifs at hn with h <;> omega

variable [NoMaxOrder K] [Nonempty K]

/-- A finite set of elements of `K` has a strict upper bound. -/
theorem exists_gt_of_finite {s : Set K} (hs : s.Finite) : ∃ b, ∀ a ∈ s, a < b := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Classical.arbitrary K, by simp⟩
  · obtain ⟨b, hb⟩ := hs.bddAbove
    obtain ⟨c, hc⟩ := exists_gt b
    exact ⟨c, fun a ha => (hb ha).trans_lt hc⟩

/-- **Density.** If every `A z` is cofinal and consists of elements of the form `γ*`, every
cylinder of the ambient space meets `X`. -/
theorem exists_mem_cylinder {A : (ℕ → ℕ) → Set K} (hcof : ∀ z, IsCofinal (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (p : Amb K) (ℓ : ℕ) :
    ∃ x ∈ ctSet A, x ∈ PiNat.cylinder p ℓ := by
  let y : ℕ → ℕ := fun i => if i < ℓ then (p i).yv else 0
  obtain ⟨z, hz⟩ := exists_ctI y
  obtain ⟨b, hb⟩ := exists_gt_of_finite (s := (fun i => (p i).fv) '' Iio ℓ) ((finite_Iio ℓ).image _)
  obtain ⟨α, hαA, hbα⟩ := hcof z b
  obtain ⟨γ, hγ⟩ := hstar z hαA
  let f : ℕ → K := fun i => if i < ℓ then (p i).fv else γ (i - ℓ)
  refine ⟨fun i => ⟨y i, f i⟩, ⟨z, hz, α, hαA, fun i => ?_, fun β hβ => ?_⟩, fun i hi => ?_⟩
  · simp only [fOf, f]
    split_ifs with h
    · exact (hb _ ⟨i, h, rfl⟩).trans_le hbα
    · exact hγ.1 _
  · obtain ⟨n, hn⟩ := hγ.2 β hβ
    refine ⟨n + ℓ, ?_⟩
    simp only [fOf, f, show ¬ (n + ℓ < ℓ) by omega, ↓reduceIte, Nat.add_sub_cancel]
    exact hn
  · ext <;> simp [y, f, hi]

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
