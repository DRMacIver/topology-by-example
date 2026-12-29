/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.AntichainNames
public import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FreeBranches.Order
import TopologyByExample.Forcing.LadderRows.Poset

/-!
# Tables of tests on a name

Below each countable rank we will use a countable domain for a
test on the named relation. Choose a name for its positive answers
and then a table with one positive antichain per question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {B b : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- There is a hereditarily countable table for any uniformly defined
test on a countable domain, true exactly at the positive inputs. -/
theorem test_table (he : P.P = W) (hp : HasCCC M.carrier P)
    (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B)
    (hb : B ∈ heredCardLtIn M.carrier W) (τ : P.Name) (hv : b ∈ M.carrier)
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hr : Uniform.{u} fun _ _ ρ ↦ R (ρ 0) (ρ 1) (ρ 2)) :
    ∃ d ∈ heredCardLtIn M.carrier W, d ⊆ ZFSet.prod W B ∧ ∀ x ∈ B,
      ∀ G, ∀ hg : IsGeneric P G, ∀ l,
        decodes (genericSet P G) x (ZFSet.pair d l) ↔ R x b (τ.eval hg) := by
  let names : ℕ → P.Name := fun | 0 => P.checkName hB | 1 => P.checkName hv | _ => τ
  have h : Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ ρ 1, x ∈ ρ 0 ↔ R x (ρ 2) (ρ 3) := by
    uform_auto [hr]
  obtain ⟨σ, hσ⟩ := P.witness names (fun _ _ d ρ ↦ ∀ x ∈ ρ 0, x ∈ d ↔ R x (ρ 1) (ρ 2))
    h fun G hg ↦ by
      have h₀ := (names 0).eval_mem hg
      have h₁ := (names 1).eval_mem hg
      have h₂ := (names 2).eval_mem hg
      have hdef : Definable3 (M.extend _ hg).carrier R := hr.definablePred
      exact ⟨_, sep_mem_of_definable (P := fun x ↦ R x ((names 1).eval hg)
        ((names 2).eval hg)) (by zfdef [hdef] <;> first | exact .const h₂ | exact .const h₁) h₀,
        fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  obtain ⟨d, hd, hs, ht⟩ := small_table he hp hB hc hb σ
  refine ⟨d, hd, hs, fun x hx G hg l ↦ (ht x hx G hg l).trans ?_⟩
  have h' := hσ G hg
  simp only [names, ForcingPoset.Name.eval_checkName] at h'
  exact h' x hx

end TopologyByExample.Forcing.FreeBranches
