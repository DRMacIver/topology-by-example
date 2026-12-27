/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.MillerModels.SparseHitting
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.ProperModels.Reals
import Mathlib.Order.Interval.Finset.Nat

/-!
# Functions which avoid the thin sets of a model

A set of pairs of numbers is thin for a bound `b` if it contains at most one pair `(n, v)` with
`v < b n` for each `n`. Suppose that for any `ℵ₁` thin sets there is a function below `b` whose
graph is almost disjoint from each of them. Then some `ω`-hitting family has no hitting subfamily
of size `ℵ₁`. This holds after an iteration of proper posets of length `ω₂` in which posets adding a
function which avoids all thin sets of the previous model are used arbitrarily late.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight Filter

/-- The set contains at most one pair `(n, v)` with `v < b n` for each `n`. -/
def IsThin (b : ℕ → ℕ) (S : Set ℕ) : Prop := ∀ n, ∀ v < b n, ∀ w < b n,
  Nat.pair n v ∈ S → Nat.pair n w ∈ S → v = w

/-- The poset adds a function below `b` whose graph is almost disjoint from each set of the first
model which is thin for `b`. -/
def AvoidsThin (b : ℕ → ℕ) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ z : ℕ → ℕ,
    {k | z k.unpair.1 = k.unpair.2} ∈ reals (N.extend Q hH).carrier ∧ (∀ n, z n < b n) ∧
      ∀ S ∈ reals N.carrier, IsThin b S → ∀ᶠ n in atTop, Nat.pair n (z n) ∉ S

section Unrelated

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Functions which avoid `ℵ₁` thin sets refute the principle.** -/
theorem not_smallHittingSubfamiliesIn_of_avoiding {b : ℕ → ℕ}
    (hb : Ar (reals M) fun p : ℕ × ℕ ↦ p.2 < b p.1)
    (h : ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega → HasInjectionIn M D (aleph1In M) →
      ∃ z : ℕ → ℕ, {k | z k.unpair.1 = k.unpair.2} ∈ reals M ∧ (∀ n, z n < b n) ∧
        ∀ S : Set ℕ, natSet S ∈ D → IsThin b S → ∀ᶠ n in atTop, Nat.pair n (z n) ∉ S) :
    ¬ SmallHittingSubfamiliesIn M := by
  have h𝒩 := arithClosed_reals (V := M)
  refine not_smallHittingSubfamiliesIn_of_unrelated (E := fun i j ↦ i.unpair.1 = j.unpair.1 ∧
    i.unpair.2 < b i.unpair.1 ∧ j.unpair.2 < b i.unpair.1) ?_ (fun i ↦ ?_)
    fun D hD hDω hD1 ↦ ?_
  · have h1 := hb.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.1.unpair.1, p.1.unpair.2))
      (by arith h𝒩 [Primrec.unpair])
    have h2 := hb.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.1.unpair.1, p.2.unpair.2))
      (by arith h𝒩 [Primrec.unpair])
    arith h𝒩 [h1, h2, Primrec.unpair]
  · refine ((Set.finite_Iio (b i.unpair.1)).image (Nat.pair i.unpair.1)).subset ?_
    rintro j ⟨h1, -, h2⟩
    exact ⟨_, h2, by rw [h1, Nat.pair_unpair]⟩
  · obtain ⟨z, hz, hzl, hzS⟩ := h D hD hDω hD1
    have hinj : Function.Injective fun n ↦ Nat.pair n (z n) := fun m n h ↦
      (Nat.pair_eq_pair.mp h).1
    refine ⟨Set.range fun n ↦ Nat.pair n (z n), ?_, Set.infinite_range_of_injective hinj,
      fun S hS hSE ↦ ?_⟩
    · convert hz using 1
      ext k
      exact ⟨by rintro ⟨n, rfl⟩; simp, fun h ↦ ⟨k.unpair.1, by
        rw [Set.mem_ofPred_eq] at h
        simp only [h, Nat.pair_unpair]⟩⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hzS S hS fun n v hv w hw h1 h2 ↦ by
        rcases lt_trichotomy v w with h | h | h
        · exact (hSE _ h1 _ h2 (Nat.pair_lt_pair_right n h) (by simp [hv, hw])).elim
        · exact h
        · exact (hSE _ h2 _ h1 (Nat.pair_lt_pair_right n h) (by simp [hv, hw])).elim)
      refine ((Set.finite_Iio N).image fun n ↦ Nat.pair n (z n)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, lt_of_not_ge fun hNn ↦ hN n hNn hn, rfl⟩

end Unrelated

open ProperIteration

/-- **The principle fails after an iteration** in which posets avoiding thin sets are used
arbitrarily late. -/
theorem ProperIteration.AllPic.not_smallHittingSubfamiliesIn {M : CTM.{u}}
    {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hAll : AllPic spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    {b : ℕ → ℕ} (hb : Ar (reals M.carrier) fun p : ℕ × ℕ ↦ p.2 < b p.1)
    (h : Cofinally spec (AvoidsThin b)) : ¬ SmallHittingSubfamiliesIn (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine not_smallHittingSubfamiliesIn_of_avoiding (b := b) (hsub hb) fun D hD hDω hD1 ↦ ?_
  obtain ⟨N, Q, hQ, hN, H, hH, hle⟩ := hAll.exists_catch hCH hG h hω
    (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)) hD
    (fun X hX ↦ ((mem_powersetIn omega_mem).mp (hDω hX)).2) hD1
  obtain ⟨z, hz, hzb, hzS⟩ := hQ H hH
  exact ⟨z, hle hz, hzb, fun S hS ↦ hzS S (hN _ hS)⟩

end TopologyByExample.Forcing
