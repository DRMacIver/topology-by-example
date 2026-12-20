/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Miller.ForcesFaultTruth

/-!
# Names for subsets of ground sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

/-- A subset of a ground set in a generic extension has a name in the
fixed ground pool for that set. -/
theorem exists_subname (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} {A x : ZFSet.{u}} (hG : IsGeneric P G) (hA : A ∈ M.carrier)
    (hx : x ∈ (M.extend _ hG).carrier) (hs : x ⊆ A) :
    ∃ τ ∈ subCheckPool P A, val G τ = x := by
  obtain ⟨σ, hm, hn, rfl⟩ := hx
  let ρ : ℕ → ZFSet.{u} := fun | 0 => σ | _ => check P.one A
  have hρm : ∀ j, ρ j ∈ M.carrier
    | 0 => hm
    | _ + 1 => check_mem P.one_mem hA
  have hρn : ∀ j, IsName P.P (ρ j)
    | 0 => hn
    | _ + 1 => isName_check P.one_mem_P A
  have hs' : (val G ∘ ρ) 0 ⊆ (val G ∘ ρ) 1 := by
    simpa only [Function.comp_apply, ρ, val_check hG.one_mem] using hs
  obtain ⟨r, hr, hh⟩ := (bounded_truth M P (PureDelta0.subset 0 1) hρm hρn hG).mp hs'
  have he (K) (hK : IsGeneric P K) (hrk : r ∈ K) : val K σ ⊆ A := by
    simpa only [Function.comp_apply, ρ, val_check hK.one_mem] using hh K hK hrk
  obtain ⟨τ, ht, hf⟩ := exists_subCheckPool_eq M P hA (hG.subset hr) hm hn he
  exact ⟨τ, ht, (truth_eq hG (trans (subCheckPool_mem P hA) ht) hm
    (isName_of_mem_subCheckPool P hA ht) hn).mpr ⟨r, hr, hf⟩⟩

end TopologyByExample.Forcing.MillerApprox
