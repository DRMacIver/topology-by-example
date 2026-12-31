/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitList.Schedule
public import TopologyByExample.Forcing.FreeBranches.TotalName
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Simultaneous names for edges and upper bounds

Give a thin relation in the final model a name which is always thin. A second name
records the finite sets admitting a common strict upper bound, as diagonal entries of
a relation on the same ordinal. Replace both names by nice names using the countable
chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitList

open TransitiveModel TreePoset CaptureFormula

private def tests (W Γ c S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ t ∈ Γ, p = ZFSet.pair (apply c t) (apply c t) ∧
    FreeBranches.Bound W S t) (ZFSet.prod W W)

private theorem tests_mem {V : Set ZFSet.{u}} [TransitiveModel V] {W Γ c S : ZFSet.{u}}
    (hw : W ∈ V) (hΓ : Γ ∈ V) (hc : c ∈ V) (hs : S ∈ V) : tests W Γ c S ∈ V :=
  sep_mem_of_definable (by unfold FreeBranches.Bound; zfdef) (prod_mem hw hw)

private theorem term_tests : Term.{u} fun _ _ ρ ↦ tests (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ tests_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [tests, ZFSet.mem_sep, FreeBranches.Bound]
  uform_auto

private theorem mem_tests {W Γ c S t : ZFSet.{u}} (hc : IsInjection Γ W c) (ht : t ∈ Γ) :
    ZFSet.pair (apply c t) (apply c t) ∈ tests W Γ c S ↔ FreeBranches.Bound W S t := by
  have hct := apply_mem_codomain hc.1 ht
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hct, hct⟩, t, ht, rfl, h⟩⟩
  obtain ⟨-, t', ht', he, hb⟩ := ZFSet.mem_sep.mp h
  exact (hc.apply_inj ht ht' (ZFSet.pair_inj.mp he).1).symm ▸ hb

variable {M : CTM.{u}} {B : Book M} {F U k c S : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "N" => fsNicePreorders M.carrier

private theorem nice (τ : (B.poset B.index_top).Name)
    (hs : ∀ K, ∀ hk : IsGeneric (B.poset B.index_top) K, τ.eval hk ⊆ ZFSet.prod W W) :
    ∃ f ∈ N, ∀ K, ∀ hk : IsGeneric (B.poset B.index_top) K,
      B.listed B.index_top f K = τ.eval hk := by
  obtain ⟨f, hf, h⟩ := FilteredBook.exists_nice B.mem B.func τ.mem τ.isName
  exact ⟨f, hf, fun K hk ↦ h K hk (hs K hk)⟩

/-- Two nice names suffice to recover both tests in every generic extension. -/
theorem Lists.exists_names (h : Lists M F U k c) (hg : IsGeneric (B.poset B.index_top) G)
    (hs : FreePoset.Thin (M.extend _ hg).carrier S) :
    ∃ f ∈ N, ∃ u ∈ N, B.listed B.index_top f G = S ∧
      ∀ K, ∀ hk : IsGeneric (B.poset B.index_top) K,
        FreePoset.Thin (M.extend _ hk).carrier (B.listed B.index_top f K) ∧
        ∀ t ∈ Γ, ZFSet.pair (apply c t) (apply c t) ∈ B.listed B.index_top u K ↔
          FreeBranches.Bound W (B.listed B.index_top f K) t := by
  obtain ⟨τ, he, ht⟩ := FreeBranches.total_name hg hs
  obtain ⟨f, hf, hf'⟩ := nice τ fun K hk p hp ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := (ht K hk).sub p hp
    rw [B.aleph1_stage B.index_top hk] at hx hy
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  let P := B.poset B.index_top
  let names : ℕ → P.Name := fun
    | 0 => P.checkName aleph1In_mem
    | 1 => P.checkName (finSubsetsIn_mem aleph1In_mem)
    | 2 => P.checkName h.code_mem
    | _ => τ
  obtain ⟨σ, hσ⟩ := P.exists_nameOfTerm names _ term_tests
  have eqn (K) (hk : IsGeneric P K) : σ.eval hk = tests W Γ c (τ.eval hk) := by
    simpa only [names, ForcingPoset.Name.eval_checkName] using hσ K hk
  obtain ⟨u, hu, hu'⟩ := nice σ fun K hk ↦ by
    rw [eqn K hk]
    exact ZFSet.sep_subset
  refine ⟨f, hf, u, hu, (hf' G hg).trans he, fun K hk ↦ ?_⟩
  rw [hf' K hk, hu' K hk, eqn K hk]
  exact ⟨ht K hk, fun _ ht ↦ mem_tests h.code ht⟩

end TopologyByExample.Forcing.OrbitList
