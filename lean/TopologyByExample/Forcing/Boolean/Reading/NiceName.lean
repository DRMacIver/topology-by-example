/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Relation
public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Nice names and their ground relations

For `X` in the ground model, `τ.exists_nice hX` reads the part of a name
lying in `X`. One ground table works in every generic extension. A table
can be used as a relation between conditions and labels (`relation`) or as
a forcing name (`asName`). For ccc forcing the relation is countable when
`X` is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {X p x : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A table assigning a ground antichain to each element of a ground set. -/
structure NiceName (P : ForcingPoset V) (X : ZFSet.{u}) where
  /-- The set of labels belongs to the ground model. -/
  index : X ∈ V
  /-- The set-coded function on labels. -/
  table : ZFSet.{u}
  /-- Each row is an antichain and the whole table belongs to the ground model. -/
  spec : table ∈ funsIn V X (antichainsIn V P)

namespace NiceName

variable (a : P.NiceName X)

theorem mem : a.table ∈ V :=
  ((mem_funsIn a.index (antichainsIn_mem P)).mp a.spec).1

theorem func : ZFSet.IsFunc X (antichainsIn V P) a.table :=
  ((mem_funsIn a.index (antichainsIn_mem P)).mp a.spec).2

theorem antichain (hx : x ∈ X) : P.IsAntichain (apply a.table x) :=
  ((mem_antichainsIn P).mp (apply_mem_codomain a.func hx)).2

/-- The inverse incidence relation, with conditions in the first coordinate. -/
def relation : ZFSet.{u} :=
  ZFSet.pairSep (fun p x ↦ ∃ C ∈ antichainsIn V P, ZFSet.pair x C ∈ a.table ∧ p ∈ C) P.P X

theorem relation_mem : a.relation ∈ V :=
  pairSep_mem (P := fun p x ↦ ∃ C ∈ antichainsIn V P, ZFSet.pair x C ∈ a.table ∧ p ∈ C)
    (Delta0Pred.bex_const trans (antichainsIn_mem P)
      ((Delta0Pred.pair_mem_const trans nonempty a.mem 2 0).and
        (Delta0Pred.mem nonempty 1 0))).toDefinable P.P_mem a.index

theorem mem_relation : ZFSet.pair p x ∈ a.relation ↔ x ∈ X ∧ p ∈ apply a.table x := by
  constructor
  · intro h
    obtain ⟨_, -, _, hx, he, C, -, hC, hp⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, (apply_eq_of_mem (isFunction_of_isFunc a.func) hC).symm ▸ hp⟩
  · rintro ⟨hx, hp⟩
    exact ZFSet.mem_pairSep.mpr ⟨p, (a.antichain hx).1 hp, x, hx, rfl, _,
      apply_mem_codomain a.func hx, pair_apply_mem (isFunction_of_isFunc a.func)
        ((dom_eq_of_isFunc a.func).symm ▸ hx), hp⟩

theorem relation_subset : a.relation ⊆ ZFSet.prod P.P X := by
  intro z hz
  obtain ⟨p, hp, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩

theorem countable_relation (hc : HasCCC V P) (hx : IsCountableIn V X) :
    IsCountableIn V a.relation := by
  have hr := ran_mem a.mem
  have hu : IsCountableIn V (ZFSet.sUnion (ran a.table)) :=
    isCountableIn_sUnion_of_isCountableIn hr
      (hasInjectionIn_trans hr a.index omega_mem
        (hasInjectionIn_ran_of_func a.index a.mem a.func) hx) fun A hA ↦ by
      have h := (mem_antichainsIn P).mp
        (ZFSet.pair_mem_prod.mp (a.func.1 (mem_ran.mp hA).choose_spec)).2
      exact hc A h.1 h.2
  refine isCountableIn_of_subset a.relation_mem (prod_mem (sUnion_mem hr) a.index)
    (fun _ hz ↦ ?_) (isCountableIn_prod (sUnion_mem hr) a.index hu hx)
  obtain ⟨p, -, x, h, rfl, C, -, hp, hm⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨C, mem_ran.mpr ⟨x, hp⟩, hm⟩, h⟩

/-- Interpret the table as a set-coded forcing name. -/
def asName : P.Name :=
  ⟨P.relationName X a.relation, P.relationName_mem a.index a.relation_mem,
    P.isName_relationName X a.relation⟩

theorem eval_asName (hg : IsGeneric P G) :
    a.asName.eval hg = P.readRelation G X a.relation :=
  val_relationName hg X a.relation

theorem mem_eval (hg : IsGeneric P G) :
    x ∈ a.asName.eval hg ↔ x ∈ X ∧ ∃ p ∈ G, p ∈ apply a.table x := by
  rw [eval_asName, mem_readRelation hg.subset]
  exact and_congr_right fun hx ↦ exists_congr fun p ↦ and_congr_right fun _ ↦
    a.mem_relation.trans (and_iff_right hx)

theorem mem_asName {τ : ZFSet.{u}} :
    ZFSet.pair τ p ∈ a.asName.code ↔ ∃ x ∈ X, τ = check P.one x ∧ p ∈ apply a.table x := by
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, x, hx, hτ, hp⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨x, hx, hτ, (a.mem_relation.mp hp).2⟩
  · rintro ⟨x, hx, rfl, hp⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, mem_dom_check_iff.mpr ⟨x, hx, rfl⟩, _,
      (a.antichain hx).1 hp, rfl, x, hx, rfl, a.mem_relation.mpr ⟨hx, hp⟩⟩

theorem asName_subset : a.asName.code ⊆ ZFSet.prod (dom (check P.one X)) P.P := by
  intro z hz
  obtain ⟨_, hτ, _, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hτ, hp⟩

theorem incompatible {τ q : ZFSet.{u}} (hp : ZFSet.pair τ p ∈ a.asName.code)
    (hq : ZFSet.pair τ q ∈ a.asName.code) (hne : p ≠ q) : ¬ P.Compat p q := by
  obtain ⟨x, hx, rfl, hpx⟩ := a.mem_asName.mp hp
  obtain ⟨y, -, he, hqy⟩ := a.mem_asName.mp hq
  have h : P.one ∈ ({P.one} : Set ZFSet.{u}) := rfl
  have he' := congrArg (val {P.one}) he
  rw [val_check h, val_check h] at he'
  subst y
  exact (a.antichain hx).2 p hpx q hqy hne

end NiceName

/-- A single nice name reads the trace of an arbitrary name on a ground set. -/
theorem Name.exists_nice {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (τ : Q.Name) (hX : X ∈ M.carrier) :
    ∃ a : Q.NiceName X, ∀ G (hg : IsGeneric Q G), a.asName.eval hg = X ∩ τ.eval hg := by
  obtain ⟨f, hf, -, he⟩ := ccc_nice_antichain_map M Q hX τ.mem τ.isName
  let a : Q.NiceName X := ⟨hX, f, hf⟩
  refine ⟨a, fun G hg ↦ ZFSet.ext fun x ↦ ?_⟩
  rw [a.mem_eval hg, ZFSet.mem_inter]
  refine and_congr_right fun hx ↦ (Iff.trans ?_ (he x hx G hg).symm)
  exact exists_congr fun _ ↦ and_comm

end TopologyByExample.Forcing.ForcingPoset
