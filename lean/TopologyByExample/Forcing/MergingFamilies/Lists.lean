/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.MergingFamilies.Pointed

/-!
# Pointed families with a list of closed sets

Only the closed sets need to be indexed by the first uncountable ordinal.
The family of points may have arbitrary size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

/-- The row of a relation on an ordinal and `ω`, decoded as a set of pairs. -/
def traceOf (v a : ZFSet.{u}) : Set (ℕ × ℕ) :=
  {z | ZFSet.pair a (en z) ∈ v}

/-- The codes of all the rows, independently of their listing. -/
def listed (o v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ a ∈ o, x = st (traceOf v a)) (ZFSet.powerset ZFSet.omega)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {o v w a : ZFSet.{u}}

omit [TransitiveModel N] in
theorem st_traceOf (v a : ZFSet.{u}) :
    st (traceOf v a) = ZFSet.sep (fun x ↦ ZFSet.pair a x ∈ v) ZFSet.omega := by
  ext x
  rw [st, ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun hx ↦ by simp [traceOf, en_de hx]

theorem real_traceOf (hv : v ∈ N) (ha : a ∈ N) : Real N (traceOf v a) := by
  rw [Real, st_traceOf]
  exact sep_mem_of_definable (by zfdef) omega_mem

omit [TransitiveModel N] in
theorem mem_listed {x : ZFSet.{u}} : x ∈ listed o v ↔ ∃ a ∈ o, x = st (traceOf v a) := by
  rw [listed, ZFSet.mem_sep, ZFSet.mem_powerset]
  exact and_iff_right_of_imp fun ⟨_, _, h⟩ ↦ h.symm ▸ st_subset _

theorem listed_mem (ho : o ∈ N) (hv : v ∈ N) : listed o v ∈ N := by
  have hd : Definable1 N fun x ↦ ∃ a ∈ o, x = st (traceOf v a) := by
    simp only [st_traceOf]
    zfdef
  refine Eq.mp (congrArg (· ∈ N) ?_) (sep_mem_of_definable hd (powersetIn_mem omega_mem))
  ext x
  rw [ZFSet.mem_sep, mem_listed, mem_powersetIn omega_mem]
  exact and_iff_right_of_imp fun ⟨a, ha, h⟩ ↦
    h.symm ▸ And.intro (real_traceOf hv (trans ho ha)) (st_subset _)

omit [TransitiveModel N] in
theorem listed_congr (h : ∀ z ∈ ZFSet.prod o ZFSet.omega, z ∈ v ↔ z ∈ w) :
    listed o v = listed o w := by
  have he (a) (ha : a ∈ o) : traceOf v a = traceOf w a :=
    Set.ext fun _ ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨ha, en_mem_omega _⟩)
  ext x
  rw [mem_listed, mem_listed]
  exact exists_congr fun a ↦ and_congr_right fun ha ↦ by rw [he a ha]

/-- Every pointed family with its closed sets listed in length `ω₁` has an
infinite set almost contained in every neighbourhood of each closed set. -/
def PointedFilledIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ v ∈ N, ∀ T, IsPointed N T (listed (aleph1In N) v) →
    ∃ B : Set ℕ, Real N B ∧ B.Infinite ∧ ∀ a : Set (ℕ × ℕ), st a ∈ listed (aleph1In N) v →
      ∀ n, ∃ m, ∀ k ∈ B, m ≤ k → (n, k) ∈ a

end TopologyByExample.Forcing.MergeTree
