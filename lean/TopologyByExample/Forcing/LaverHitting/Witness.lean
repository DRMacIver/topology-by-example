/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Tests
public import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Common parameters for two stages

To extend a condition of an earlier stage to a later stage, put both posets, the conditions and a
test name into one countable elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {N p δ β θ : ZFSet.{u}}

/-- Parameters in a common elementary submodel for the two stages. -/
structure Parameters (M : CTM.{u}) (P Q : ForcingPoset M.carrier)
    (β p δ θ N : ZFSet.{u}) : Prop where
  mem : θ ∈ M.carrier
  regular : IsRegularCardinalIn M.carrier θ
  large : aleph1In M.carrier ∈ θ
  elem : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ)
  prefixPower : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ
  power : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ
  prefixSet : P.P ∈ N
  prefixOrder : P.le ∈ N
  fullSet : Q.P ∈ N
  fullOrder : Q.le ∈ N
  index : β ∈ N
  cond : p ∈ N
  restriction : restrict p β ∈ N
  name : δ ∈ N

/-- Place all parameters in a single countable elementary submodel. -/
theorem exists_parameters (M : CTM.{u}) (P Q : ForcingPoset M.carrier)
    (hb : β ∈ M.carrier) (hp : p ∈ Q.P) (hd : δ ∈ M.carrier) :
    ∃ θ N, Parameters M P Q β p δ θ N := by
  have hm := trans Q.P_mem hp
  have hx := TransitiveModel.pair_mem
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem P.P_mem P.le_mem)
      (TransitiveModel.pair_mem Q.P_mem Q.le_mem))
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem hb hm)
      (TransitiveModel.pair_mem (restrict_mem hm hb) hd))
  have hs := singleton_mem hx
  have hy := insert_mem (powersetIn_mem P.P_mem) (insert_mem (powersetIn_mem Q.P_mem) hs)
  obtain ⟨θ, ht, hr, hl, hh⟩ := exists_regular_uncountable_cardinal_with hy
  have tr := heredCardLtIn_isTransitive ht hr.1
  have hw := tr _ hh (ZFSet.mem_insert _ _)
  have hz := tr _ hh (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  obtain ⟨N, _, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem ht) hs
    (fun _ hi ↦ tr _ hh (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hi)))
    (isCountableIn_singleton hx)
  obtain ⟨a, b⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 (hn (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨a₁, a₂⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a
  obtain ⟨b₁, b₂⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b
  obtain ⟨hP, hL⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a₁
  obtain ⟨hQ, hR⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a₂
  obtain ⟨hβ, hc⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b₁
  obtain ⟨hf, hδ⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b₂
  exact ⟨θ, N, ht, hr, hl, he, hw, hz, hP, hL, hQ, hR, hβ, hc, hf, hδ⟩

end TopologyByExample.Forcing.LaverHitting
