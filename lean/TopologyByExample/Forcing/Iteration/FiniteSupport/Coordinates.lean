/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport
import Mathlib.Data.Set.Finite.Lattice

/-!
# Fresh coordinates of a finite support iteration

A condition uses only finitely many places of an injective sequence of coordinates. At any
unused place one can insert an arbitrary value from the domain of the iterand. The result
extends the old condition and the singleton condition specifying this value.

The statements originated in `FSRandom.Cichon`, written by Gemini (Google's AI model) under
the direction of David R. MacIver. Codex (OpenAI's AI model) generalized the statements and
rewrote the proofs under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The ground sequence `α, α + 1, …` of consecutive stages below `ω₂`. -/
theorem exists_aleph2In_succSeq {α : ZFSet.{u}} (hα : α ∈ aleph2In M) :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega (aleph2In M) s ∧ apply s (zfNat 0) = α ∧
      (∀ n : ℕ, apply s (zfNat (n + 1)) = insert (apply s (zfNat n)) (apply s (zfNat n))) ∧
      (∀ m n : ℕ, m < n → apply s (zfNat m) ∈ apply s (zfNat n)) ∧
      ∀ n : ℕ, α ⊆ apply s (zfNat n) := by
  obtain ⟨s, hs, hsf, h₀, hstep⟩ := exists_sequence_of_definable aleph2In_mem hα
    (R := fun _ x y ↦ y = insert x x) (by zfdef)
    (fun _ _ _ hx ↦ ⟨_, succ_mem_aleph2In hx, rfl⟩)
  have he (n : ℕ) : apply s (zfNat (n + 1)) = insert (apply s (zfNat n)) (apply s (zfNat n)) :=
    hstep _ (zfNat_mem_omega n)
  refine ⟨s, hs, hsf, h₀, he, ?_, ?_⟩
  · intro m n hmn
    induction n with
    | zero => exact (Nat.not_lt_zero m hmn).elim
    | succ n ih =>
      rw [he]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with h | rfl
      · exact ZFSet.mem_insert_of_mem _ (ih h)
      · exact ZFSet.mem_insert _ _
  · intro n
    induction n with
    | zero => exact fun _ h ↦ h₀.symm ▸ h
    | succ n ih =>
      rw [he]
      exact fun _ h ↦ ZFSet.mem_insert_of_mem _ (ih h)

/-- Every injective list of coordinates eventually avoids a given support. -/
theorem fsDomain_avoids_tail {p : ZFSet.{u}} {s : ℕ → ZFSet.{u}} (hs : Function.Injective s)
    (hp : p ∈ fsDomain M (aleph2In M)) :
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → s k ∉ dom p := by
  have hf := IsFiniteIn.finite ((mem_fsDomain aleph2In_mem).mp hp).2.2.2
  obtain ⟨m, hm⟩ := (hf.preimage hs.injOn).bddAbove
  exact ⟨m + 1, fun k hk h ↦ Nat.not_le_of_lt hk (hm (show k ∈ s ⁻¹' {x | x ∈ dom p} from h))⟩

/-- A strictly increasing sequence of stages eventually avoids a given support. -/
theorem fsDomain_avoids_increasing {s p : ZFSet.{u}}
    (hs : ∀ m n : ℕ, m < n → apply s (zfNat m) ∈ apply s (zfNat n))
    (hp : p ∈ fsDomain M (aleph2In M)) :
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → apply s (zfNat k) ∉ dom p := by
  refine fsDomain_avoids_tail (s := fun k ↦ apply s (zfNat k)) ?_ hp
  intro i j h
  change apply s (zfNat i) = apply s (zfNat j) at h
  rcases lt_trichotomy i j with hij | hij | hij
  · exact (ZFSet.mem_irrefl _ (h ▸ hs i j hij)).elim
  · exact hij
  · exact (ZFSet.mem_irrefl _ (h ▸ hs j i hij)).elim

/-- Literal extension of functions implies extension in the iteration order. -/
theorem fsIterLe_of_subset {book α p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M))
    (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M α) (hpq : p ⊆ q) :
    ZFSet.pair q p ∈ fsIterLe M book α := by
  have hαM := (fsFrame M).stage_mem hα
  have hqq := (fsIterLe_preorder_and_restrict (book := book) _ hα).1 q hq
  have hd := finSeqs_subset_dom_of_subset hpq
  refine (mem_fsIterLe_iff ((fsFrame M).stage_subset hα) hαM).mpr ⟨hq, hp, hd, fun β hβ ↦ ?_⟩
  have hf := ((mem_fsDomain hαM).mp hp).2.2.1
  have hfg := ((mem_fsDomain hαM).mp hq).2.2.1
  rw [← apply_eq_of_mem hfg (hpq (pair_apply_mem hf hβ))]
  exact ((mem_fsIterLe_iff ((fsFrame M).stage_subset hα) hαM).mp hqq).2.2.2 β (hd hβ)

/-- A fresh pair extends a condition with a single new coordinate. -/
theorem insert_mem_fsDomain {α r γ ξ : ZFSet.{u}} (hα : α ∈ M) (hr : r ∈ fsDomain M α)
    (hγ : γ ∈ α) (hξ : ξ ∈ aleph1In M) (h : γ ∉ dom r) :
    insert (ZFSet.pair γ ξ) r ∈ fsDomain M α := by
  obtain ⟨hrM, hrs, hrf, hrfin⟩ := (mem_fsDomain hα).mp hr
  have hγM := trans hα hγ
  refine (mem_fsDomain hα).mpr ⟨insert_mem (pair_mem hγM (trans aleph1In_mem hξ))
    hrM, ?_, isFunction_insert_pair hrf h, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨hγ, hξ⟩
    · exact hrs hz
  · rw [dom_insert_pair]
    exact isFiniteIn_insert hγM (dom_mem hrM) hrfin

/-- The condition specifying only the value `ξ` at the coordinate `γ`. -/
theorem singleton_mem_fsDomain {α γ ξ : ZFSet.{u}} (hα : α ∈ M)
    (hγ : γ ∈ α) (hξ : ξ ∈ aleph1In M) :
    ({ZFSet.pair γ ξ} : ZFSet.{u}) ∈ fsDomain M α :=
  insert_mem_fsDomain hα (empty_mem_fsDomain hα) hγ hξ
    (by rw [dom_empty]; exact ZFSet.notMem_empty _)

/-- A fresh pair extends both the old condition and the condition giving only that pair.
No assumption on the names in `book` is needed. -/
theorem fsIter_insert_fresh_le {book p γ ξ : ZFSet.{u}}
    (hp : p ∈ fsDomain M (aleph2In M)) (hγ : γ ∈ aleph2In M)
    (hξ : ξ ∈ aleph1In M) (hfree : γ ∉ dom p) :
    let q := insert (ZFSet.pair γ ξ) p
    q ∈ fsDomain M (aleph2In M) ∧ ZFSet.pair q p ∈ fsIterLe M book (aleph2In M) ∧
      ZFSet.pair q {ZFSet.pair γ ξ} ∈ fsIterLe M book (aleph2In M) := by
  have hq := insert_mem_fsDomain aleph2In_mem hp hγ hξ hfree
  have hsingle := singleton_mem_fsDomain aleph2In_mem hγ hξ
  exact ⟨hq, fsIterLe_of_subset (ZFSet.mem_insert _ _) hp hq fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
    fsIterLe_of_subset (ZFSet.mem_insert _ _) hsingle hq fun _ h ↦
      ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp h))⟩

end TopologyByExample.Forcing
