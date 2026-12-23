/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.TripleGround.Book
public import TopologyByExample.Forcing.LongMixedTower.WideMixed
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Layer024

/-!
# Small orders and Hechler forcing on the same underlying set

In a long iteration test the proposed relation on ω₁ in the current model.
Use it when it passes the test, padding with extra copies of the greatest
element. Otherwise use a copy of Hechler forcing. In particular an empty
relation always calls for a Hechler real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel Tall HechlerSouslin

/-- The stage rule for the actual order `R` on `W` given the proposal `S` on `c`. -/
@[expose] def Uses (N : Set ZFSet.{u}) [TransitiveModel N] (c W R S : ZFSet.{u}) : Prop :=
  (Accept N c c S ∧ R = pad c S W) ∨
  (¬ Accept N c c S ∧ ∃ e ∈ N, Hechler.IsCopy N R W e)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W R S c : ZFSet.{u}}

/-- Both alternatives are preorders with zero as a greatest element. -/
theorem Uses.preorder (h : Uses N c W R S) (h0 : ∅ ∈ c) (h0W : ∅ ∈ W) :
    (∀ x ∈ W, ZFSet.pair x x ∈ R) ∧ (∀ x ∈ W, ZFSet.pair x ∅ ∈ R) ∧
      ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R := by
  rcases h with ⟨ha, rfl⟩ | ⟨-, e, -, he⟩
  · refine ⟨fun x hx ↦ (pair_mem_pad h0).mpr ⟨hx, hx, ha.1 _ (ret_mem h0)⟩,
      fun x hx ↦ (pair_mem_pad h0).mpr
        ⟨hx, h0W, ha.2.1 _ (ret_mem h0) _ (ret_mem h0) (ret_of_mem h0)⟩,
      fun x hx y hy z hz h1 h2 ↦ (pair_mem_pad h0).mpr ⟨hx, hz, ?_⟩⟩
    exact ha.2.2.1 _ (ret_mem h0) _ (ret_mem h0) _ (ret_mem h0) ((pair_mem_pad h0).mp h1).2.2
      ((pair_mem_pad h0).mp h2).2.2
  exact ⟨fun x ↦ he.refl, fun x ↦ he.le_zero h0W, fun x hx y hy z hz ↦ he.trans hx hy hz⟩

/-- An antichain with an extra element is a singleton. An antichain avoiding all
extra elements is an antichain in the proposed order. -/
theorem Uses.ccc {Q : ForcingPoset N} (h : Uses N (aleph1In N) Q.P Q.le S)
    (hs : aleph1In N ⊆ Q.P) : HasCCC N Q := by
  rcases h with ⟨ha, hle⟩ | ⟨-, e, he, hc⟩
  · have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
    intro A hA hanti
    by_cases hAC : A ⊆ aleph1In N
    · by_contra hu
      obtain ⟨f, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
      apply ha.2.2.2 A hA hAC _ f hf hi
      rintro x hx y hy hne ⟨z, hz, hzx, hzy⟩
      apply hanti.2 x hx y hy hne
      refine ⟨z, hs hz, ?_, ?_⟩
      · change ZFSet.pair z x ∈ Q.le
        rw [hle, pair_mem_pad h0, ret_of_mem hz, ret_of_mem (hAC hx)]
        exact ⟨hs hz, hs (hAC hx), hzx⟩
      · change ZFSet.pair z y ∈ Q.le
        rw [hle, pair_mem_pad h0, ret_of_mem hz, ret_of_mem (hAC hy)]
        exact ⟨hs hz, hs (hAC hy), hzy⟩
    obtain ⟨x, hx, hxc⟩ := Classical.byContradiction (p := ∃ x ∈ A, x ∉ aleph1In N)
      fun h ↦ hAC (fun x hx ↦ by_contra fun hn ↦ h ⟨x, hx, hn⟩)
    refine isCountableIn_of_subset hA (singleton_mem (trans hA hx)) (fun y hy ↦ ?_)
      (isCountableIn_singleton (trans hA hx))
    refine ZFSet.mem_singleton.mpr (by_contra fun hne ↦ hanti.2 y hy x hx hne
      ⟨y, hanti.1 hy, Q.le_refl _ (hanti.1 hy), ?_⟩)
    change ZFSet.pair y x ∈ Q.le
    rw [hle, pair_mem_pad h0, show ret (aleph1In N) x = ∅ from by rw [ret, ite_eq_right hxc]]
    exact ⟨hanti.1 hy, hanti.1 hx, ha.2.1 _ (ret_mem h0) _ h0 rfl⟩
  exact isSigmaCentredIn_implies_hasCCC _ (hc.isSigmaCentredIn rfl rfl he)

/-- A first-order test, so that the iterand can be chosen inside the ground model. -/
theorem exists_formula : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R S W c : ZFSet.{u}),
      Φ N (Avoid.env R S W (ZFSet.pair Hechler.FS c)) ↔ Uses N c W R S := by
  obtain ⟨Ψ, hp, he⟩ := Hechler.exists_property.{u}
  have ha := Tall.accept_formula.{u}.reindex (fun | 1 => 3 | _ => 0)
  have hf := PureFormula.bex_pair 3 ((ha.and (pureDelta0_pad 2 0 3 4).toPureFormula).or
    (ha.not.and (hp.reindex (fun | 0 => 2 | 1 => 4 | _ => 1))))
  refine ⟨_, hf, fun N _ R S W c ↦ ?_⟩
  have key : envCons c (envCons Hechler.FS (Avoid.env R S W (ZFSet.pair Hechler.FS c))) ∘
      (fun | 0 => 2 | 1 => 4 | _ => 1 : ℕ → ℕ) = FSBook.env R W Hechler.FS := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  constructor
  · rintro ⟨a, b, hab, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair Hechler.FS c = ZFSet.pair a b from hab)
    rw [key, he] at h
    exact h
  · intro h
    refine ⟨_, _, rfl, ?_⟩
    rw [key, he]
    exact h

end TopologyByExample.Forcing.PaddedMartin
