/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.FiniteNames
import Mathlib.Order.Filter.Finite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Absorption of translates in the compact-promise order

After fixing the positive clopens and a finite list of promise names,
each promise can be replaced by the union with a tail of its orbit.
This gives a common strengthening in the actual forcing order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Forcing.OpenSplit Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : Symmetries P)
  {G : Set ZFSet.{u}} {X σ : ZFSet.{u}}

/-- Closure at a generic point. Taking a later tail allows for names
which become promises only below a condition of the generic. -/
def ClosedUnderTails (G : Set ZFSet.{u}) (X : ZFSet.{u}) : Prop :=
  ∀ ν ∈ M.carrier, IsName P.P ν → val G ν ∈ X → ∀ m : ℕ,
    ∃ k ≥ m, ∃ F ∈ X, ∀ x, x ∈ F ↔ x ∈ val G ν ∨ ∃ n ≥ k, x ∈ A.orbit G ν n

/-- A name for a condition has a common lower bound with all late translates. -/
def Absorbs (G : Set ZFSet.{u}) {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) : Prop :=
  ∀ σ ∈ M.carrier, IsName P.P σ → val G σ ∈ Q.P →
    (∀ᶠ n in atTop, A.orbit G σ n ∈ Q.P) →
    ∃ q, Q.Le q (val G σ) ∧ ∀ᶠ n in atTop, Q.Le q (A.orbit G σ n)

namespace Factor

theorem absorbs (hG : IsGeneric P G) (hX : X ∈ (M.extend P hG).carrier)
    (hc : ClosedUnderTails A G X) : Absorbs A G (poset hX) := by
  intro σ hσ hn hp he
  let V := (M.extend P hG).carrier
  obtain ⟨a, ha, E, hE, heq, hv⟩ := ZFSet.mem_pairSep.1 hp
  have haM : a ∈ M.carrier := trans sepA_mem
    ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).2
      ((mem_finSubsetsIn_iff (prod_mem (M := V) omega_mem rndBinSeqs_mem)).1 ha))
  obtain ⟨D, hD, hdn, rfl⟩ := (show E ∈ (M.extend P hG).carrier from trans (sepB_mem hX) hE)
  have hf := A.eventually_pair hG hσ hn haM hD hdn heq
  let I := {z | z ∈ val G D}
  have : Finite I := (finite_of_mem_finSubsetsIn (prod_mem omega_mem hX) hE).to_subtype
  have hdata (i : I) : ∃ l ∈ ZFSet.omega, ∃ ν ∈ M.carrier, IsName P.P ν ∧
      val G ν ∈ X ∧ i.val = ZFSet.pair l (val G ν) := by
    obtain ⟨l, hl, F, hF, he⟩ := ZFSet.mem_prod.1
      (subset_of_mem_finSubsetsIn (prod_mem omega_mem hX) hE i.property)
    obtain ⟨ν, hm, hn, rfl⟩ := trans hX hF
    exact ⟨l, hl, ν, hm, hn, hF, he⟩
  choose l hl ν hm hν hx hpair using hdata
  have hd (z) : z ∈ val G D ↔ ∃ i, z = ZFSet.pair (l i) (val G (ν i)) := by
    constructor
    · intro hz
      exact ⟨⟨z, hz⟩, hpair ⟨z, hz⟩⟩
    rintro ⟨i, rfl⟩
    exact (hpair i) ▸ (show i.val ∈ val G D from i.property)
  have hg := A.eventually_graph hG hD hdn
    (fun i ↦ trans (omega_mem (M := M.carrier)) (hl i)) hm hν hd
  obtain ⟨m, ht⟩ := eventually_atTop.1 (he.and (hf.and hg))
  choose k hk L hL hmem using fun i ↦ hc _ (hm i) (hν i) (hx i) m
  let b (i : I) := ZFSet.pair (l i) (L i)
  obtain ⟨B, hB, hbe⟩ := exists_mem_finSubsetsIn (prod_mem omega_mem hX) (Set.finite_range b)
    (by rintro _ ⟨i, rfl⟩; exact ZFSet.pair_mem_prod.2 ⟨hl i, hL i⟩)
  have hq : ZFSet.pair a B ∈ conditions V X := by
    refine mem_conditions.2 ⟨ha, hB, ?_⟩
    rintro j hj y hy ⟨F, _, hF, hyF⟩
    obtain ⟨i, hi⟩ := (hbe _).1 hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hi
    rcases (hmem i _).1 hyF with h | ⟨n, hn, h⟩
    · exact hv _ hj y hy ⟨_, hx i, (hd _).2 ⟨i, rfl⟩, h⟩
    obtain ⟨hp', hf', hg'⟩ := ht n ((hk i).trans hn)
    rw [hf'] at hp'
    obtain ⟨_, hE', hv'⟩ := mem_conditions.1 hp'
    have hm' := (hg' _).2 ⟨i, rfl⟩
    have hl' := (ZFSet.pair_mem_prod.1
      (subset_of_mem_finSubsetsIn (prod_mem omega_mem hX) hE' hm')).2
    exact hv' _ hj y hy ⟨_, hl', hm', h⟩
  refine ⟨ZFSet.pair a B, ?_, ?_⟩
  · rw [heq]
    refine le_iff.2 ⟨hq, mem_conditions.2 ⟨ha, hE, hv⟩, fun _ h ↦ h, ?_⟩
    rintro j _ y _ ⟨F, _, hF, hy⟩
    obtain ⟨i, hi⟩ := (hd _).1 hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hi
    exact ⟨_, hL i, (hbe _).2 ⟨i, rfl⟩, (hmem i _).2 (Or.inl hy)⟩
  have hall : ∀ᶠ n in atTop, ∀ i, k i ≤ n := eventually_all.2 fun i ↦ eventually_ge_atTop _
  filter_upwards [he, hf, hg, hall] with n hp' hf' hg' hn'
  rw [hf'] at hp' ⊢
  refine le_iff.2 ⟨hq, hp', fun _ h ↦ h, ?_⟩
  rintro j _ y _ ⟨F, _, hF, hy⟩
  obtain ⟨i, hi⟩ := (hg' _).1 hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hi
  exact ⟨_, hL i, (hbe _).2 ⟨i, rfl⟩, (hmem i _).2 (Or.inr ⟨n, hn' i, hy⟩)⟩

end Factor

/-- Finite support transfers the common bound from each coordinate. -/
theorem Factors.absorbs (hG : IsGeneric P G) (F : Factors (M.extend P hG).carrier)
    (hI : F.I ∈ M.carrier) (h : ∀ i ∈ F.I, Absorbs A G (F.part i)) :
    Absorbs A G F.product := by
  intro σ hσ hn hp he
  let I := {i | i ∈ dom (val G σ)}
  have : Finite I := (F.finite hp).to_subtype
  have hi (i) (h : i ∈ I) := (F.at_label hp h).1
  have hdata (i : I) : ∃ ν ∈ M.carrier, IsName P.P ν ∧ val G ν = apply (val G σ) i.val :=
    trans (F.part i.val).P_mem (F.at_label hp i.property).2
  choose ν hm hν hv using hdata
  have hl (i : I) : i.val ∈ M.carrier := trans hI (hi i i.property)
  have hd (z) : z ∈ val G σ ↔ ∃ i : I, z = ZFSet.pair i.val (val G (ν i)) := by
    constructor
    · intro hz
      obtain ⟨i, x, rfl⟩ := (F.isFunction hp).1 _ hz
      refine ⟨⟨i, mem_dom.2 ⟨x, hz⟩⟩, ?_⟩
      rw [hv]
      exact congrArg (ZFSet.pair i) (apply_eq_of_mem (F.isFunction hp) hz).symm
    rintro ⟨i, rfl⟩
    rw [hv]
    exact pair_apply_mem (F.isFunction hp) i.property
  have hg := A.eventually_graph hG hσ hn hl hm hν hd
  have ha (i : I) : ∀ᶠ n in atTop, A.orbit G (ν i) n ∈ (F.part i.val).P := by
    filter_upwards [he, hg] with n hn hg
    have hz := (hg _).2 ⟨i, rfl⟩
    rw [← apply_eq_of_mem (F.isFunction hn) hz]
    exact (F.at_label hn (mem_dom.2 ⟨_, hz⟩)).2
  let R (i q : ZFSet.{u}) := ∀ h : i ∈ I, (F.part i).Le q (apply (val G σ) i) ∧
    ∀ᶠ n in atTop, (F.part i).Le q (A.orbit G (ν ⟨i, h⟩) n)
  have hr (i) (h' : i ∈ I) : ∃ q ∈ (F.part i).P, R i q := by
    let j : I := ⟨i, h'⟩
    have hx := (F.at_label hp h').2
    have hx' : val G (ν j) ∈ (F.part i).P := (hv j).symm ▸ hx
    obtain ⟨q, hq, hq'⟩ := h _ (hi _ h') _ (hm j) (hν j) hx' (ha j)
    exact ⟨q, hq.mem_left, fun _ ↦ ⟨(hv j) ▸ hq, hq'⟩⟩
  obtain ⟨q, hq, hs, hr⟩ := F.assemble (F.finite hp) hi R hr
  refine ⟨q, F.le_iff.2 ⟨hq, hp, fun i h ↦ ⟨(hs _).2 h, hi _ h, (hr _ h h).1⟩⟩, ?_⟩
  have ht : ∀ᶠ n in atTop, ∀ j : I, (F.part j.val).Le (apply q j.val) (A.orbit G (ν j) n) :=
    eventually_all.2 fun j ↦ (hr _ j.property j.property).2
  filter_upwards [he, hg, ht] with n hn hg ht
  refine F.le_iff.2 ⟨hq, hn, fun i h ↦ ?_⟩
  obtain ⟨x, hx⟩ := mem_dom.1 h
  obtain ⟨j, hj⟩ := (hg _).1 hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hj
  rw [apply_eq_of_mem (F.isFunction hn) hx]
  exact ⟨(hs _).2 j.property, hi _ j.property, ht j⟩

/-- The entire array of promise factors has the required common bounds. -/
theorem Factor.array_absorbs (hG : IsGeneric P G) {I T Y : ZFSet.{u}}
    (hI : I ∈ M.carrier) (hT : T ∈ (M.extend P hG).carrier) (hf : ZFSet.IsFunc I Y T)
    (h : ∀ i ∈ I, ClosedUnderTails A G (apply T i)) :
    Absorbs A G (array (V := (M.extend P hG).carrier)
      (subset_genericExtension P hG.one_mem hI) hT hf).product :=
  Factors.absorbs A hG _ hI fun i hi ↦ absorbs A hG (entry_mem hT i) (h i hi)

assert_standard_axioms Factor.array_absorbs

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
