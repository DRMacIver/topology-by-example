/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.NameChain
public import TopologyByExample.Forcing.NoNewReals.Run
public import TopologyByExample.Forcing.NoNewReals.Eval
public import TopologyByExample.Forcing.NoNewReals.Transfer
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Codes for the refinements of a promise

Let `K` be a countable elementary submodel of the ground model, of height `δ`. In a generic
extension without new countable sets of ordinals, a finite set of nodes of level `δ` in trees with
names in `K` is coded by a finite set of pairs `(τ, x)` in the ground model, where `τ ∈ K` is a
name for the tree. The set of all codes of members of level `δ` of promises with names in `K` is
countable, so it belongs to the ground model, and to all submodels `N` containing `K` for which
the generic filter has a generic condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
variable {θ θ' B C K N U Z a c d g s t x y α δ ζ 𝒴 : ZFSet.{u}}

/-- The set `C` is a name for the set of conditions of the tree poset, and the forcing adds no
countable subsets of sets of the ground model. -/
structure Setting (P : ForcingPoset M.carrier) (C : ZFSet.{u}) : Prop where
  name : IsName P.P C
  val_eq : ∀ G (hG : IsGeneric P G), val G C = conds (M.extend P hG).carrier
  aleph1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier
  countable : ∀ G (hG : IsGeneric P G), ∀ A ∈ M.carrier, ∀ x ∈ (M.extend P hG).carrier, x ⊆ A →
    IsCountableIn (M.extend P hG).carrier x → x ∈ M.carrier

/-- A submodel with the parameters of the poset. -/
structure Base (P : ForcingPoset M.carrier) (C θ K : ZFSet.{u}) : Prop where
  model : Model M.carrier θ K
  P_mem : P.P ∈ K
  le_mem : P.le ∈ K
  one_mem : P.one ∈ K
  pow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ
  name_mem : C ∈ K
  pairs : binPairs M.carrier ∈ K

/-- The filter `G` contains a condition which is generic for `K`. -/
@[expose] def GenFor (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∃ q ∈ G, IsNGenericIn M.carrier P K q

/-- The set of names in `K`. -/
@[expose] def names (P : ForcingPoset M.carrier) (K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsName P.P) K

section Extension

variable (hS : Setting P C) (hG : IsGeneric P G) (hK : Base P C θ K) (hqK : GenFor P K G)

include hS hG hK hqK

/-- The generic extension of the submodel. -/
theorem Base.extend : Model (M.extend P hG).carrier θ (genericSubmodel P K G) := by
  obtain ⟨q, hq, h⟩ := hqK
  exact model_extend hG (hS.aleph1 G hG) hK.model hK.P_mem hK.le_mem hK.pow h hq

omit hS in
/-- Elements of the extension of the submodel in a set of the submodel are in the submodel. -/
theorem Base.ground {A : ZFSet.{u}} (hx : x ∈ genericSubmodel P K G) (hA : A ∈ K) (hxA : x ∈ A) :
    x ∈ K := by
  obtain ⟨q, hq, h⟩ := hqK
  obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hx
  have hm := hK.model
  exact genericSubmodel_val_mem_ground M P hm.mem hm.regular hm.omega hK.pow hm.elem hK.P_mem
    hK.le_mem hK.one_mem hA hτ hτn h hG hq hxA

omit hS hqK in
/-- The submodel is contained in its extension. -/
theorem Base.sub (hx : x ∈ K) : x ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hK.model.check_mem hK.one_mem hx,
    isName_check P.one_mem_P x, val_check hG.one_mem x⟩

omit hqK in
/-- The set of conditions belongs to the extension of the submodel. -/
theorem Base.conds_mem : conds (M.extend P hG).carrier ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨C, hK.name_mem, hS.name, hS.val_eq G hG⟩

/-- The extension of the submodel has the same height. -/
theorem Base.height : Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
    Model.height M.carrier K := by
  ext x
  constructor
  · intro h
    obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp h
    rw [hS.aleph1 G hG] at h'
    exact ZFSet.mem_inter.mpr ⟨hK.ground hG hqK h (hK.model.aleph1 hK.P_mem) h', h'⟩
  · intro h
    obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp h
    exact ZFSet.mem_inter.mpr ⟨hK.sub hG h, by rwa [hS.aleph1 G hG]⟩

omit hK hqK in
/-- The elements of trees belong to the ground model. -/
theorem Setting.tree_mem {T : ZFSet.{u}} (hT : T ∈ trees (M.extend P hG).carrier) (hx : x ∈ T) :
    x ∈ binPairs M.carrier := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  obtain ⟨hTV, hTt⟩ := mem_trees.mp hT
  obtain ⟨α, hα, hf⟩ := hTt.1 x hx
  have hxV := TransitiveModel.trans hTV hx
  have hA : ZFSet.prod (aleph1In M.carrier) (zfNat 2) ∈ M.carrier :=
    prod_mem aleph1In_mem (TreePoset.zfNat_mem 2)
  have hs : x ⊆ ZFSet.prod (aleph1In M.carrier) (zfNat 2) := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hb⟩
    rw [← hS.aleph1 G hG]
    exact isOrdinal_aleph1In.isTransitive _ hα ha
  refine (mem_powersetIn hA).mpr ⟨hS.countable G hG _ hA x hxV hs ?_, hs⟩
  have hαc := isCountableIn_of_mem_aleph1In hα
  refine isCountableIn_of_subset hxV (prod_mem (TransitiveModel.trans aleph1In_mem hα)
    (TreePoset.zfNat_mem 2)) (fun z hz ↦ hf.1 hz) (isCountableIn_prod
      (TransitiveModel.trans aleph1In_mem hα) (TreePoset.zfNat_mem 2) hαc
        (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega 2))))

/-- Nodes in the extension of the submodel consist of a tree in the extension and a sequence in
the submodel. -/
theorem Base.node {T : ZFSet.{u}} (hc : ZFSet.pair T x ∈ nodes (M.extend P hG).carrier)
    (hcK : ZFSet.pair T x ∈ genericSubmodel P K G) : T ∈ genericSubmodel P K G ∧ x ∈ K := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  obtain ⟨hT, hx⟩ := (hK.extend hS hG hqK).unpair hcK
  exact ⟨hT, hK.ground hG hqK hx hK.pairs (hS.tree_mem hG (pair_mem_nodes.mp hc).1
    (pair_mem_nodes.mp hc).2)⟩

end Extension

end TopologyByExample.Forcing.NoNewReals
