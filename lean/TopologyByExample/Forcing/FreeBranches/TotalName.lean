/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Tags
public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.FreeHechler.Presentation
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.LadderRows.Poset

/-!
# Names forced to be thin

To cover all thin relations appearing in one extension, it suffices
to consider names that give thin relations in every extension.
Use the empty relation whenever the given name is unsuitable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset FreePoset

/-- The old thin relations form a set in the ground model. -/
theorem exists_relations (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ D ∈ V, ∀ S, S ∈ D ↔ FreePoset.Thin V S := by
  have hw := aleph1In_mem (M := V)
  have ht : Definable1 V (FreePoset.Thin V) := FreePoset.uniform_thin.definablePred
  refine ⟨_, sep_mem_of_definable ht (powersetIn_mem (prod_mem hw hw)), fun S ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hw hw)]
  refine and_iff_right_of_imp fun h ↦ ⟨h.mem, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, y, hy, rfl, -⟩ := h.sub p hp
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

theorem empty_thin (V : Set ZFSet.{u}) [TransitiveModel V] : Thin V ∅ := by
  refine ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ?_, fun _ _ _ α ha ↦ ?_⟩
  · intro A hm _ hb
    suffices A = ∅ from this.symm ▸ isCountableIn_empty
    refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨h, hs, hf⟩ := (mem_finSubsetsIn hm).mp (singleton_mem_finSubsetsIn hm ha)
    obtain ⟨b, -, h⟩ := hb _ h ((finitePartIn_iff h).mpr ⟨hs, hf.finite⟩)
    exact (ZFSet.notMem_empty _ (h _ (ZFSet.mem_singleton.mpr rfl)).2).elim
  obtain ⟨β, hβ, hl, -⟩ := exists_mem_aleph1In_above ha ha
  exact ⟨_, hβ, hl, fun _ _ ↦ ZFSet.notMem_empty _⟩

/-- Give a thin relation a name that always evaluates to a thin relation. -/
theorem total_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hg : IsGeneric P G) {S : ZFSet.{u}}
    (hs : Thin (M.extend _ hg).carrier S) :
    ∃ τ : P.Name, τ.eval hg = S ∧ ∀ K, ∀ hk : IsGeneric P K,
      Thin (M.extend _ hk).carrier (τ.eval hk) := by
  obtain ⟨σ, rfl⟩ := (ForcingPoset.Name.mem_extension_iff hg).mp hs.mem
  obtain ⟨τ, ht⟩ := P.witness (fun _ ↦ σ)
    (fun V _ T ρ ↦ Thin V T ∧ (Thin V (ρ 0) → T = ρ 0))
    (by uform_auto [uniform_thin]) fun K hk ↦ by
      by_cases h : Thin (M.extend _ hk).carrier (σ.eval hk)
      · exact ⟨_, h.mem, h, fun _ ↦ rfl⟩
      exact ⟨_, empty_mem _, empty_thin _, fun h' ↦ (h h').elim⟩
  exact ⟨τ, (ht G hg).2 hs, fun K hk ↦ (ht K hk).1⟩

end TopologyByExample.Forcing.FreeBranches
