/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Labelling
public import TopologyByExample.Forcing.DowCompacta.Stages
public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import all TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Cofinal scheduling of names and sets of centres

At successor stages repeat all pairs of a nice name and an ordinal
below the length. The zero tag marks places reserved for the forcing
axiom. Nonzero tags provide the earlier enumerations used to read
sets of centres. At limits we always specialise the previous rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The data chosen in the ground model before the orders are defined. -/
structure Layout (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The stages reserved for other iterands. -/
  free : ZFSet.{u}
  /-- The stages for adding blocks. -/
  block : ZFSet.{u}
  /-- The labels for potential conditions. -/
  v : ZFSet.{u}
  /-- The tag naming the earlier enumeration. -/
  m : ZFSet.{u}
  /-- The sequence of nice names. -/
  raw : ZFSet.{u}
  free_mem : free ∈ V
  block_mem : block ∈ V
  v_mem : v ∈ V
  m_mem : m ∈ V
  raw_mem : raw ∈ V
  func : ZFSet.IsFunc (aleph2In V) (fsNicePreorders V) raw
  labels : ∀ d ∈ aleph2In V, Labels V d (aleph1In V) (apply v d)
  disjoint : ∀ d ∈ block, d ∉ free
  free_not_limit : ∀ d ∈ free, ¬ IsLimitOrdinal d
  block_not_limit : ∀ d ∈ block, ¬ IsLimitOrdinal d

/-- In the original ground model every proposed order and request occurs cofinally. -/
structure Plan (V : Set ZFSet.{u}) [TransitiveModel V] extends Layout V where
  reserve : ∀ F ∈ fsNicePreorders V, ∀ a ∈ aleph2In V,
    ∃ d ∈ aleph2In V, a ∈ d ∧ d ∈ free ∧ apply raw d = F
  requests : ∀ F ∈ fsNicePreorders V, ∀ δ ∈ aleph2In V, δ ≠ ∅ → ∀ a ∈ aleph2In V,
    ∃ d ∈ aleph2In V, a ∈ d ∧ d ∈ block ∧ apply raw d = F ∧ apply m d = δ

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem exists_plan (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)) :
    Nonempty (Plan V) := by
  have h₂ := aleph2In_mem (M := V)
  have h₀ := omega_subset_alephNatIn (M := V) 2 ZFSet.omega_zero
  obtain ⟨v, hv, hs⟩ := exists_labels V
  obtain ⟨a, ha, t, ht, haf, htf, hh⟩ := exists_tagged_listing fsNicePreorders_mem
    FSBook.empty_nice (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hp) h₂ h₀
    (hasInjectionIn_refl h₂)
  obtain ⟨m, hm, -, hmt, -⟩ := Book.exists_shifted_listing h₂ ht htf ht htf
  obtain ⟨r, hr, hrf, hra, -⟩ := Book.exists_shifted_listing fsNicePreorders_mem ha haf ha haf
  let A := ZFSet.sep (fun d ↦ ¬ IsLimitOrdinal d ∧ apply m d = ∅) (aleph2In V)
  let B := ZFSet.sep (fun d ↦ ¬ IsLimitOrdinal d ∧ apply m d ≠ ∅) (aleph2In V)
  have hl : Definable1 V IsLimitOrdinal :=
    ((PureDelta0.isLimitOrdinal 0).toDefinable1 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hA : A ∈ V := sep_mem_of_definable (by zfdef [hl]) h₂
  have hB : B ∈ V := sep_mem_of_definable (by zfdef [hl]) h₂
  have hn (x : ZFSet.{u}) : ¬ IsLimitOrdinal (insert x x) :=
    fun h ↦ ZFSet.mem_irrefl _ (h.2.2 x (ZFSet.mem_insert _ _))
  refine ⟨⟨⟨A, B, v, m, r, hA, hB, hv, hm, hr, hrf, fun d hd ↦
    ⟨aleph1In_mem, apply_mem hv (trans h₂ hd), hs _ hd⟩, fun d hd h ↦
      (ZFSet.mem_sep.mp hd).2.2 (ZFSet.mem_sep.mp h).2.2, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2.1⟩, ?_, ?_⟩⟩
  · intro F hF y hy
    obtain ⟨x, hx, hyx, hf, he⟩ := hh F hF _ h₀ y hy
    have hx' := isLimitOrdinal_aleph2In.2.2 x hx
    exact ⟨_, hx', ZFSet.mem_insert_of_mem _ hyx,
      show insert x x ∈ A from ZFSet.mem_sep.mpr ⟨hx', hn x, (hmt _ hx').trans he⟩,
      (hra _ hx').trans hf⟩
  intro F hF δ hδ hne y hy
  obtain ⟨x, hx, hyx, hf, he⟩ := hh F hF _ hδ y hy
  have hx' := isLimitOrdinal_aleph2In.2.2 x hx
  have htag := (hmt _ hx').trans he
  exact ⟨_, hx', ZFSet.mem_insert_of_mem _ hyx,
    show insert x x ∈ B from ZFSet.mem_sep.mpr ⟨hx', hn x, htag ▸ hne⟩,
    (hra _ hx').trans hf, htag⟩

end TopologyByExample.Forcing.DowCompacta
