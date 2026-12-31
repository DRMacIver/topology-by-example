/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Tags
public import TopologyByExample.Forcing.Boolean.Name
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.FreeBranches.Order

/-!
# Hereditarily countable names for countable tests

For a name over a ccc order on the first uncountable ordinal, store
only a maximal antichain of positive decisions at each possible input.
For a countable domain the conditions used in the table form a countable
set of countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

/-- Read the table in the first coordinate. The other coordinate
is reserved for the restriction of the order. -/
@[expose] def decodes (g x c : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ZFSet.pair p x ∈ fst c

theorem definable_decodes {V : Set ZFSet.{u}} [TransitiveModel V] {g : ZFSet.{u}} (hg : g ∈ V) :
    Definable2 V (decodes g) := by
  unfold decodes
  zfdef [definable_fst (V := V)]
  exact fun _ h ↦ fst_mem h

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {B : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "HC" => heredCardLtIn M.carrier W

/-- One hereditarily countable table reads the restriction of the name
to a countable domain in every generic extension. -/
theorem small_table (he : P.P = W) (hp : HasCCC M.carrier P)
    (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) (hb : B ∈ HC) (τ : P.Name) :
    ∃ d ∈ HC, d ⊆ ZFSet.prod W B ∧ ∀ x ∈ B, ∀ G, ∀ hg : IsGeneric P G,
      ∀ l, decodes (genericSet P G) x (ZFSet.pair d l) ↔ x ∈ τ.eval hg := by
  have hw := aleph1In_mem (M := M.carrier)
  obtain ⟨F, hF, -, hval⟩ := ccc_nice_antichain_map M P hB τ.mem τ.isName
  obtain ⟨hfm, hf⟩ := (mem_funsIn hB (antichainsIn_mem P)).mp hF
  have ha (a) (ha : a ∈ ran F) : a ∈ M.carrier ∧ P.IsAntichain a := by
    obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hf.1 hx)).2
  let A := ZFSet.sUnion (ran F)
  have hm : A ∈ M.carrier := sUnion_mem (ran_mem hfm)
  have hs : A ⊆ W := by
    intro p h
    obtain ⟨a, h₁, h₂⟩ := ZFSet.mem_sUnion.mp h
    exact he ▸ (ha a h₁).2.1 h₂
  have hct : IsCountableIn M.carrier A :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfm) (isCountableIn_ran hB hc hfm hf)
      fun a h ↦ hp a (ha a h).1 (ha a h).2
  have hah : A ∈ HC := mem_heredCardLtIn_of_subset hw isRegularCardinalIn_aleph1In
    omega_mem_aleph1In hm (fun p h ↦ ordinal_mem_heredCardLtIn hw isCardinalIn_aleph1In (hs h))
    ⟨_, omega_mem_aleph1In, hct⟩
  let d := ZFSet.pairSep (fun p x ↦ ∃ a ∈ ran F, ZFSet.pair x a ∈ F ∧ p ∈ a) A B
  have hr := ran_mem hfm
  have hd : d ∈ M.carrier := pairSep_mem (by zfdef) hm hB
  have hs' : d ⊆ ZFSet.prod A B := by
    intro z hz
    obtain ⟨p, hp, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩
  refine ⟨d, subset_mem_heredCardLtIn_of_mem hw isCardinalIn_aleph1In hd
    (prod_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In hah hb) hs',
    fun z hz ↦ ?_, fun x hx G hg l ↦ ?_⟩
  · obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hs hp, hy⟩
  rw [decodes, fst_pair, ForcingPoset.Name.eval, hval x hx G hg]
  have hfn := isFunction_of_isFunc hf
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨-, -, a, -, ha, hpa⟩ := pair_mem_pairSep.mp h
    exact ⟨p, (apply_eq_of_mem hfn ha).symm ▸ hpa, (mem_genericSet hg.subset).mp hp⟩
  rintro ⟨p, hp, hpg⟩
  have hx' := pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ hx)
  have hax := mem_ran.mpr ⟨_, hx'⟩
  exact ⟨p, (mem_genericSet hg.subset).mpr hpg, pair_mem_pairSep.mpr
    ⟨ZFSet.mem_sUnion.mpr ⟨_, hax, hp⟩, hx, _, hax, hx', hp⟩⟩

end TopologyByExample.Forcing.FreeBranches
