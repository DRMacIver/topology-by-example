/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Expressions
public import TopologyByExample.Forcing.Boolean.NameGraphs
public import TopologyByExample.Forcing.Boolean.Reading.Catalog
public import TopologyByExample.Forcing.Boolean.Reading.NiceName
public import TopologyByExample.Forcing.Definability.ChoiceTables
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Catalogs from nice names

For ccc forcing, countable relations on P × X suffice to list names
for subsets of a countable X. More generally we only need to bound
the size of the relations occurring in nice names. This gives a
second version indexed by arbitrary subsets for use without ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.Name

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X I A : ZFSet.{u}}

/-- Any ground family containing the nice relations suffices. -/
theorem exists_power_catalog_of_cover (P : ForcingPoset M.carrier) (hx : X ∈ M.carrier)
    (ha : A ∈ M.carrier) (hne : ∃ a, a ∈ A) (hi : I ∈ M.carrier)
    (hbound : HasInjectionIn M.carrier A I)
    (hall : ∀ a : P.NiceName X, a.relation ∈ A) :
    ∃ T, (P.checkName hx).powerset.Catalog I T := by
  have hd : Definable2 M.carrier (RelationGraph M.carrier P.one X P.P) :=
    (relationGraph_def P.one_mem hx).app (.const P.P_mem) (.var 0) (.var 1)
  obtain ⟨T, ht, hs, he⟩ := hbound.cover ha hi hne hd fun _ h ↦
    ⟨_, P.relationName_mem hx (trans ha h),
      (relationGraph_iff hx (trans ha h) (P.relationName_mem hx (trans ha h))).mpr rfl⟩
  have hname (i) (h : i ∈ I) : IsName P.P (apply T i) := by
    obtain ⟨R, hr, e⟩ := hs i h
    rw [(relationGraph_iff hx (trans ha hr) (apply_mem ht (trans hi h))).mp e]
    exact P.isName_relationName X R
  let b (i) (h : i ∈ I) : P.Name := ⟨apply T i, apply_mem ht (trans hi h), hname i h⟩
  refine ⟨T, hi, ht, fun i h ↦ ⟨hname i h, ((b i h).uniformMem_iff _).mpr ?_⟩, ?_⟩
  · intro G hg
    rw [eval_powerset, eval_checkName, mem_powersetIn (M := (M.extend P hg).carrier)
      (subset_genericExtension P hg.one_mem hx)]
    refine ⟨(b i h).mem_extend hg, ?_⟩
    obtain ⟨R, hr, e⟩ := hs i h
    change val G (apply T i) ⊆ X
    rw [(relationGraph_iff hx (trans ha hr) (apply_mem ht (trans hi h))).mp e]
    rw [P.val_relationName hg]
    exact fun _ hu ↦ ((mem_readRelation hg.subset).mp hu).1
  intro t hm hn hmem
  let τ : P.Name := ⟨t, hm, hn⟩
  have hsub := (τ.uniformMem_iff _).mp hmem
  obtain ⟨a, heq⟩ := τ.exists_nice hx
  obtain ⟨i, h, e⟩ := he a.relation (hall a)
  refine ⟨i, h, ((b i h).uniformEq_iff τ).mpr fun G hg ↦ ?_⟩
  have hh := hsub G hg
  rw [eval_powerset, eval_checkName, mem_powersetIn (M := (M.extend P hg).carrier)
      (subset_genericExtension P hg.one_mem hx)] at hh
  change val G (apply T i) = _
  rw [(relationGraph_iff hx a.relation_mem (apply_mem ht (trans hi h))).mp e]
  exact (heq G hg).trans (ZFSet.ext fun _ ↦
    ZFSet.mem_inter.trans (and_iff_right_of_imp fun h ↦ hh.2 h))

/-- A list of all subsets of P × X always bounds the required number of names. -/
theorem exists_power_catalog (P : ForcingPoset M.carrier) (hx : X ∈ M.carrier)
    (hi : I ∈ M.carrier) (h : HasInjectionIn M.carrier
      (powersetIn M.carrier (ZFSet.prod P.P X)) I) :
    ∃ T, (P.checkName hx).powerset.Catalog I T := by
  have hp := prod_mem P.P_mem hx
  exact exists_power_catalog_of_cover P hx (powersetIn_mem hp)
    ⟨_, (mem_powersetIn hp).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩⟩ hi h fun a ↦
    (mem_powersetIn hp).mpr ⟨a.relation_mem, a.relation_subset⟩

/-- For a countable ground set and ccc forcing, countable relations suffice. -/
theorem exists_countable_power_catalog (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (hX : IsCountableIn M.carrier X)
    (hi : I ∈ M.carrier) (h : HasInjectionIn M.carrier
      (TreePoset.ctbl M.carrier (ZFSet.prod P.P X)) I) :
    ∃ T, (P.checkName hx).powerset.Catalog I T := by
  have hp := prod_mem P.P_mem hx
  exact exists_power_catalog_of_cover P hx (TreePoset.ctbl_mem hp)
    ⟨_, (TreePoset.mem_ctbl hp).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩⟩
    hi h fun a ↦ (TreePoset.mem_ctbl hp).mpr
      ⟨a.relation_mem, a.relation_subset, a.countable_relation hc hX⟩

end TopologyByExample.Forcing.ForcingPoset.Name
