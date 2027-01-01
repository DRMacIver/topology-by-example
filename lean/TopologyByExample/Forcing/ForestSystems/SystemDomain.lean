/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Reflecting
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Domains of generic system conditions

The fusion has exactly the points of the tree that belong to the submodel. The same property
can be expressed through the submodel's trace on the poset, so it remains available when the
submodel does not contain the reflection parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p x θ K : ZFSet.{u}}

private def Occurs (p x : ZFSet.{u}) : Prop :=
  ∃ i E a, ZFSet.pair i (ZFSet.pair E a) ∈ p ∧ x ∈ E

private theorem occurs_iff (hp : IsSys T R p) : Occurs p x ↔ InDom p x := by
  refine ⟨?_, fun ⟨j, E, a, hn, hx⟩ ↦ ⟨zfNat j, E, a, hn, hx⟩⟩
  rintro ⟨i, E, a, hi, hx⟩
  obtain ⟨j, _, _, he⟩ := hp.shape _ hi
  refine ⟨j, E, a, ?_, hx⟩
  unfold Nd
  rwa [← (ZFSet.pair_inj.mp he).1]

private theorem pure_occurs : PureDelta0 fun (ρ : ℕ → ZFSet.{u}) ↦ Occurs (ρ 0) (ρ 1) :=
  (PureDelta0.bex_pair_mem 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 5 1))).of_iff fun ρ ↦ by
    refine ⟨?_, ?_⟩
    · rintro ⟨i, w, hi, E, a, rfl, hx⟩
      exact ⟨i, E, a, hi, hx⟩
    · rintro ⟨i, E, a, hi, hx⟩
      exact ⟨i, ZFSet.pair E a, hi, E, a, rfl, hx⟩

/-- Read the domain of `q` as the union of the domains of the conditions of `P` in `X`. -/
private def DomainTrace (X P q : ZFSet.{u}) : Prop :=
  (∀ i w, ZFSet.pair i w ∈ q → ∀ E a, w = ZFSet.pair E a → ∀ x ∈ E,
    ∃ r ∈ X, r ∈ P ∧ Occurs r x) ∧
  ∀ r ∈ X, r ∈ P → ∀ i w, ZFSet.pair i w ∈ r → ∀ E a, w = ZFSet.pair E a →
    ∀ x ∈ E, Occurs q x

private theorem pure_domainTrace : PureDelta0 fun (ρ : ℕ → ZFSet.{u}) ↦
    DomainTrace (ρ 0) (ρ 1) (ρ 2) :=
  (PureDelta0.ball_pair_mem 2 (PureDelta0.ball_pair 0 (PureDelta0.ball 1
    (PureDelta0.bex 5 ((PureDelta0.mem 0 7).and pure_occurs))))).and
  (PureDelta0.ball 0 ((PureDelta0.mem 0 2).imp (PureDelta0.ball_pair_mem 0
    (PureDelta0.ball_pair 0 (PureDelta0.ball 1 (pure_occurs.reindex fun | 0 => 8 | _ => 0))))))

private theorem domainTrace_iff {X P q : ZFSet.{u}} : DomainTrace X P q ↔
    ∀ x, Occurs q x ↔ ∃ r ∈ X, r ∈ P ∧ Occurs r x := by
  constructor
  · intro h x
    refine ⟨fun ⟨i, E, a, hi, hx⟩ ↦ h.1 i _ hi E a rfl x hx, ?_⟩
    rintro ⟨r, hrX, hrP, i, E, a, hi, hx⟩
    exact h.2 r hrX hrP i _ hi E a rfl x hx
  · intro h
    exact ⟨fun i _ hi E a he x hx ↦ (h x).mp ⟨i, E, a, he ▸ hi, hx⟩,
      fun r hrX hrP i _ hi E a he x hx ↦ (h x).mpr ⟨r, hrX, hrP, i, E, a, he ▸ hi, hx⟩⟩

/-- Every point of the thin tree occurs in the domain of some condition. -/
private theorem IsThinTree.exists_system_of_mem (ht : IsThinTree V T R) (hx : x ∈ T) :
    ∃ p ∈ conds V T R, InDom p x := by
  have hxV := TransitiveModel.trans ht.mem hx
  obtain ⟨D, hDV, hDc, hxD, hDT, hd⟩ := ht.exists_down (singleton_mem hxV)
    (isCountableIn_singleton hxV) (fun y hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hx)
  have hp : oneSys ∈ conds V T R := (mem_conds ht.mem).mpr ⟨oneSys_mem, isSys_oneSys⟩
  obtain ⟨q, hq, _, hdom, _⟩ := exists_fill (e₀ := ∅) ht hp
    (nd_oneSys.mpr ⟨rfl, rfl⟩ : Nd oneSys 0 ∅ ∅) ⟨hDV, hDc, hDT, hd⟩
    (fun _ h ↦ (not_inDom_oneSys h).elim) (by simp) (ZFSet.empty_subset _)
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) 0
  exact ⟨q, hq, (hdom x).mpr (hxD (ZFSet.mem_singleton.mpr rfl))⟩

private theorem pair_components_in_double_union {A a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ A) :
    a ∈ ZFSet.sUnion (ZFSet.sUnion A) ∧ b ∈ ZFSet.sUnion (ZFSet.sUnion A) := by
  have hw : ({a, b} : ZFSet.{u}) ∈ ZFSet.sUnion A :=
    ZFSet.mem_sUnion_of_mem (ZFSet.mem_pair.mpr (.inr rfl)) h
  exact ⟨ZFSet.mem_sUnion_of_mem (ZFSet.mem_pair.mpr (.inl rfl)) hw,
    ZFSet.mem_sUnion_of_mem (ZFSet.mem_pair.mpr (.inr rfl)) hw⟩

/-- The tree is the union of the domains of the system conditions, so it belongs to any
submodel containing the set of conditions. -/
theorem tree_mem_of_conds_mem {N : ZFSet.{u}} (ht : IsThinTree V T R) (hm : Model V θ N)
    (hP : conds V T R ∈ N) : T ∈ N := by
  let P := conds V T R
  let U₁ := ZFSet.sUnion P
  let U₃ := ZFSet.sUnion (ZFSet.sUnion U₁)
  let U₅ := ZFSet.sUnion (ZFSet.sUnion U₃)
  have hU₁ : U₁ ∈ N := hm.sUnion_mem hP
  have hU₃ : U₃ ∈ N := hm.sUnion_mem (hm.sUnion_mem hU₁)
  have hU₅ : U₅ ∈ N := hm.sUnion_mem (hm.sUnion_mem hU₃)
  have hf : PureDelta0 fun ρ ↦ ∃ p ∈ ρ 1, Occurs p (ρ 0) :=
    .bex 1 (pure_occurs.reindex fun | 0 => 0 | _ => 1)
  have hs : ZFSet.sep (fun x ↦ ∃ p ∈ P, Occurs p x) (ZFSet.sUnion U₅) ∈ N :=
    hm.sep (hm.sUnion_mem hU₅) hf [P] (by simpa using hP) (fun _ _ ↦ Iff.rfl)
  convert hs using 1
  ext x
  rw [ZFSet.mem_sep]
  constructor
  · intro hx
    obtain ⟨p, hp, j, E, a, hn, hxE⟩ := ht.exists_system_of_mem hx
    have hz : ZFSet.pair (zfNat j) (ZFSet.pair E a) ∈ U₁ := ZFSet.mem_sUnion_of_mem hn hp
    have hw : ZFSet.pair E a ∈ U₃ := (pair_components_in_double_union hz).2
    have hE : E ∈ U₅ := (pair_components_in_double_union hw).1
    exact ⟨ZFSet.mem_sUnion_of_mem hxE hE, p, hp, zfNat j, E, a, hn, hxE⟩
  · rintro ⟨-, p, hp, hx⟩
    have hp := ((mem_conds ht.mem).mp hp).2
    obtain ⟨j, E, a, hn, hxE⟩ := (occurs_iff hp).mp hx
    exact hp.sub hn hxE

/-- If a point of the tree belongs to the submodel, some condition of the submodel contains it. -/
theorem exists_system_of_mem_submodel (ht : IsThinTree V T R) (hm : Model V θ K)
    (hP : conds V T R ∈ K) (hxT : x ∈ T) (hxK : x ∈ K) :
    ∃ r ∈ conds V T R, r ∈ K ∧ InDom r x := by
  have hsys {r : ZFSet.{u}} (hr : r ∈ conds V T R) := ((mem_conds ht.mem).mp hr).2
  obtain ⟨r, hr, hxr⟩ := ht.exists_system_of_mem hxT
  obtain ⟨r', hrK, hrP, hxr'⟩ := hm.witness hP pure_occurs [x] (by simp [hxK])
    (fun _ _ ↦ Iff.rfl) ⟨r, hr, (occurs_iff (hsys hr)).mpr hxr⟩
  exact ⟨r', hrP, hrK, (occurs_iff (hsys hrP)).mp hxr'⟩

private theorem model_domainTrace_iff (ht : IsThinTree V T R) (hm : Model V θ K)
    (hP : conds V T R ∈ K) (hp : p ∈ conds V T R) :
    DomainTrace (K ∩ (conds V T R ∪ powersetIn V (conds V T R))) (conds V T R) p ↔
      ∀ x, InDom p x ↔ x ∈ T ∧ x ∈ K := by
  have hsys {r : ZFSet.{u}} (hr : r ∈ conds V T R) := ((mem_conds ht.mem).mp hr).2
  rw [domainTrace_iff]
  refine forall_congr' fun x ↦ ?_
  rw [occurs_iff (hsys hp)]
  suffices (∃ r ∈ K ∩ (conds V T R ∪ powersetIn V (conds V T R)),
      r ∈ conds V T R ∧ Occurs r x) ↔ x ∈ T ∧ x ∈ K by rw [this]
  constructor
  · rintro ⟨r, hr, hrP, hxr⟩
    have hrK := (ZFSet.mem_inter.mp hr).1
    have hin := (occurs_iff (hsys hrP)).mp hxr
    have hxK := hin.mem_submodel hm ht.mem hrK (hsys hrP)
    obtain ⟨j, E, a, hn, hxE⟩ := hin
    exact ⟨(hsys hrP).sub hn hxE, hxK⟩
  · rintro ⟨hxT, hxK⟩
    obtain ⟨r, hrP, hrK, hxr⟩ := exists_system_of_mem_submodel ht hm hP hxT hxK
    exact ⟨r, ZFSet.mem_inter.mpr ⟨hrK, ZFSet.mem_union.mpr (.inl hrP)⟩, hrP,
      (occurs_iff (hsys hrP)).mpr hxr⟩

/-- A generic condition for a submodel can be chosen with domain exactly its points in the tree.
The submodel is only required to contain the condition set and the order, as in properness. -/
theorem exists_generic_sysPoset_with_domain (ht : IsThinTree V T R) (hne : ∃ x, x ∈ T)
    (hm : Model V θ K) (hpow : powersetIn V (sysPoset ht.mem ht.rel_mem).P ∈ heredCardLtIn V θ)
    (hP : (sysPoset ht.mem ht.rel_mem).P ∈ K) (hle : (sysPoset ht.mem ht.rel_mem).le ∈ K)
    (hpK : p ∈ K) (hp : p ∈ (sysPoset ht.mem ht.rel_mem).P) :
    ∃ q ∈ (sysPoset ht.mem ht.rel_mem).P, (sysPoset ht.mem ht.rel_mem).Le q p ∧
      IsNGenericIn V (sysPoset ht.mem ht.rel_mem) K q ∧ ∀ x, InDom q x ↔ x ∈ T ∧ x ∈ K := by
  obtain ⟨c, hc, hreflection⟩ := exists_reflectingFor_with_domain ht hne
  obtain ⟨q, hq, hqp, hg, hdom⟩ := exists_generic_of_param_with hc pure_domainTrace
    hm hpow hP hle hpK hp
    fun θ' K' hm' hc' hP' hle' p' hp'K hp' ↦ by
      obtain ⟨q', hq', hqp', hg', hdom'⟩ := hreflection.exists_generic hm' hc' hP' hle' hp'K hp'
      exact ⟨q', hq', hqp', hg', (model_domainTrace_iff ht hm' hP' hq').mpr hdom'⟩
  exact ⟨q, hq, hqp, hg, (model_domainTrace_iff ht hm hP hq).mp hdom⟩

assert_standard_axioms exists_generic_sysPoset_with_domain

end TopologyByExample.Forcing.CompactLSpaces
