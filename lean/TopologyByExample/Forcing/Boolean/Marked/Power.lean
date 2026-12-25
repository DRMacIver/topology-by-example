/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic
public import TopologyByExample.Forcing.Miller.ForcesFaultSubname

/-!
# Marking a set and its power set

The ground pool of nice names for subsets gives one name for
the power set in the first extension. Its later translations continue
to denote precisely that collection of subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open TransitiveModel

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) {A : ZFSet.{u}}

/-- Name the full power set of a ground set in the extension. -/
def powerName (A : ZFSet.{u}) : ZFSet.{u} := prod (subCheckPool P A) {P.one}

theorem powerName_mem (ha : A ∈ M.carrier) : powerName P A ∈ M.carrier :=
  prod_mem (subCheckPool_mem P ha) (singleton_mem P.one_mem)

theorem powerName_valid (ha : A ∈ M.carrier) : IsName P.P (powerName P A) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hσ, t, ht, rfl⟩ := mem_prod.mp hz
  obtain rfl := mem_singleton.mp ht
  exact ⟨σ, P.one, rfl, P.one_mem_P, isName_of_mem_subCheckPool P ha hσ⟩

theorem val_powerName (ha : A ∈ M.carrier) {G} (hg : IsGeneric P G) :
    val G (powerName P A) = powersetIn (M.extend P hg).carrier A := by
  ext x
  rw [mem_powersetIn (hg.base_subset ha)]
  constructor
  · intro hx
    obtain ⟨σ, p, hσ, _, rfl⟩ := mem_val.mp hx
    have ht := (pair_mem_prod.mp hσ).1
    refine ⟨⟨σ, trans (subCheckPool_mem P ha) ht, isName_of_mem_subCheckPool P ha ht, rfl⟩, ?_⟩
    have hs : σ ⊆ prod (dom (check P.one A)) P.P :=
      ((mem_powersetIn (prod_mem (dom_mem (check_mem P.one_mem ha)) P.P_mem)).mp ht).2
    intro y hy
    obtain ⟨τ, q, he, _, rfl⟩ := mem_val.mp hy
    obtain ⟨a, h, rfl⟩ := mem_dom_check_iff.mp (pair_mem_prod.mp (hs he)).1
    rwa [val_check hg.one_mem]
  · rintro ⟨hx, hs⟩
    obtain ⟨σ, hσ, rfl⟩ := MillerApprox.exists_subname M P hg ha hx hs
    exact mem_val.mpr ⟨σ, P.one, pair_mem_prod.mpr ⟨hσ, mem_singleton.mpr rfl⟩, hg.one_mem, rfl⟩

/-- Mark a ground set and the family of all its subsets after forcing. -/
def withPower (ha : A ∈ M.carrier) : Marked M where
  poset := P
  Label := Bool
  name
    | false => check P.one A
    | true => powerName P A
  mem
    | false => check_mem P.one_mem ha
    | true => powerName_mem P ha
  valid
    | false => isName_check P.one_mem_P A
    | true => powerName_valid P ha

end TopologyByExample.Forcing.Marked
