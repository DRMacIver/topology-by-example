/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Sentence
public import TopologyByExample.Forcing.Forces.Truth
public import TopologyByExample.Forcing.Names.Check
public import TopologyByExample.Forcing.Extension.Model

/-!
# One condition forcing failure of a prediction

Keep the three offending names fixed when passing to a different generic filter.
The other parameters, including the table of predictions, are ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {A H R γ T g D Φ : ZFSet.{u}}

/-- A single condition suffices for uniform failure in every extension containing it. -/
theorem forces_miss (hG : IsGeneric P G) (hA : A ∈ M.carrier) (hH : H ∈ M.carrier)
    (hR : R ∈ M.carrier) (hγ : γ ∈ M.carrier) (hT : T ∈ M.carrier)
    (hg : g ∈ M.carrier) (hgn : IsName P.P g) (hD : D ∈ M.carrier) (hDn : IsName P.P D)
    (hΦ : Φ ∈ M.carrier) (hΦn : IsName P.P Φ)
    (h : Misses (M.extend _ hG).carrier A H R γ T (val G g) (val G D) (val G Φ)) :
    ∃ p ∈ G, ∀ F, ∀ hF : IsGeneric P F, p ∈ F →
      Misses (M.extend _ hF).carrier A H R γ T (val F g) (val F D) (val F Φ) := by
  let ρ : ℕ → ZFSet.{u}
    | 0 => check P.one A
    | 1 => check P.one H
    | 2 => check P.one R
    | 3 => check P.one γ
    | 4 => check P.one T
    | 5 => g
    | 6 => D
    | _ => Φ
  have hm : ∀ i, ρ i ∈ M.carrier
    | 0 => check_mem P.one_mem hA
    | 1 => check_mem P.one_mem hH
    | 2 => check_mem P.one_mem hR
    | 3 => check_mem P.one_mem hγ
    | 4 => check_mem P.one_mem hT
    | 5 => hg
    | 6 => hD
    | _ + 7 => hΦ
  have hn : ∀ i, IsName P.P (ρ i)
    | 0 => isName_check P.one_mem_P _
    | 1 => isName_check P.one_mem_P _
    | 2 => isName_check P.one_mem_P _
    | 3 => isName_check P.one_mem_P _
    | 4 => isName_check P.one_mem_P _
    | 5 => hgn
    | 6 => hDn
    | _ + 7 => hΦn
  obtain ⟨φ, hφ⟩ := misses_uniform.{u}
  have ht {F} (hF : IsGeneric P F) :
      Misses (M.extend _ hF).carrier A H R γ T (val F g) (val F D) (val F Φ) ↔
        ∃ p ∈ F, Forces P φ p ρ := by
    have he := (hφ (M.extend _ hF).carrier (val F ∘ ρ)
      (fun i ↦ ⟨_, hm i, hn i, rfl⟩)).symm.trans (truth_lemma hF φ hm hn)
    simpa only [Function.comp_apply, ρ, val_check hF.one_mem] using he
  obtain ⟨p, hp, hf⟩ := (ht hG).mp h
  exact ⟨p, hp, fun _ hF hp' ↦ (ht hF).mpr ⟨p, hp', hf⟩⟩

end TopologyByExample.Forcing.FanIteration
