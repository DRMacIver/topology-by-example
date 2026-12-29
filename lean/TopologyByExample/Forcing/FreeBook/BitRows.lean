/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Simultaneous
public import TopologyByExample.Forcing.FreeHechler.Name
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Boolean.Elementary.Height
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Changing a row while preserving several readings

Use an injection to index rows of bits. An infinite subset of ω whose reading is fixed by
agreement on finitely many submodels has both colours cofinally often in every row outside
those submodels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book ForcingPoset

variable {M : CTM.{u}} {B : Book M} {A f i : ZFSet.{u}} {S G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "P" => B.poset B.index_top

/-- Agreeing on all conditions in the submodels fixes the name's value. -/
@[expose] def Fixed {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (S : Set ZFSet.{u}) (τ : Q.Name) : Prop :=
  ∀ L R, ∀ (hl : IsGeneric Q L) (hr : IsGeneric Q R),
    (∀ K ∈ S, ∀ q ∈ K, q ∈ L ↔ q ∈ R) → τ.eval hl = τ.eval hr

/-- Neither colour can be omitted from a tail of an infinite set fixed by the submodels
when the row index belongs to none of them. -/
theorem Family.colours (hS : Family B A S) (h : B.HasPresentations A)
    (good : ∀ β ∈ κ, B.Good β) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod κ ZFSet.omega) κ f) (hiκ : i ∈ κ)
    (hk : ∀ K ∈ S, f ∈ K ∧ i ∉ K) (hg : IsGeneric P G) (τ : (P).Name)
    (ht : Fixed S τ) (hx : IsInfiniteSubOmega (τ.eval hg)) {m b : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega) :
    ∃ n ∈ τ.eval hg, m ∈ n ∧ (apply f (ZFSet.pair i n) ∈ B.bitName.eval hg ↔ b = ∅) := by
  let e (n) := apply f (ZFSet.pair i n)
  by_contra hno
  have bad : ∃ p ∈ G, ∀ L, ∀ hl : IsGeneric P L, p ∈ L →
      IsInfiniteSubOmega (τ.eval hl) ∧
        ∀ n ∈ τ.eval hl, m ∈ n → ¬ (e n ∈ B.bitName.eval hl ↔ b = ∅) := by
    have h1 := trans aleph2In_mem hiκ
    have h2 : m ∈ M.carrier := trans omega_mem hm
    have h3 : b ∈ M.carrier := trans omega_mem hb
    have hcone := (cone% P [x := τ, u := (P).checkName h1, s := (P).checkName h2, y := B.bitName,
      t := (P).checkName h3, a := (P).checkName hf] in _V =>
        (x ⊆ ZFSet.omega ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ x, k ∈ n) ∧
          ∀ n ∈ x, s ∈ n → ¬ (apply a (ZFSet.pair u n) ∈ y ↔ t = ∅)) hg
    simp only [forcing_simps] at hcone
    exact hcone ⟨hx, fun _ hn hmn hh ↦ hno ⟨_, hn, hmn, hh⟩⟩
  obtain ⟨p, hp, hbad⟩ := bad
  obtain ⟨L, R, hl, hr, hpl, hpr, heq, D, hd, hflip⟩ := hS.flip h good (hg.subset hp)
  obtain ⟨hxl, hbl⟩ := hbad L hl hpl
  have hpair {n} (hn : n ∈ ZFSet.omega) := ZFSet.pair_mem_prod.mpr ⟨hiκ, hn⟩
  let T := {n | n ∈ ZFSet.omega ∧ e n ∈ D}
  have hfin : T.Finite := Set.Finite.of_finite_image
    (hd.subset (show e '' T ⊆ D from fun _ hx ↦ by obtain ⟨_, hn, rfl⟩ := hx; exact hn.2))
    (fun _ ha _ hb he ↦ (ZFSet.pair_inj.mp (hi.apply_inj (hpair ha.1) (hpair hb.1) he)).2)
  obtain ⟨q, hq, hq'⟩ := exists_omega_bound_finite (hfin.insert m)
    fun _ hn ↦ hn.elim (fun he ↦ he.symm ▸ hm) (·.1)
  obtain ⟨n, hn, hqn⟩ := hxl.2 _ hq
  have hn' := hxl.1 hn
  have hmn := mem_trans_of_mem_omega hn' (hq' _ (.inl rfl)) hqn
  have hnD : e n ∉ D := fun he ↦ ZFSet.mem_asymm hqn (hq' _ (.inr ⟨hn', he⟩))
  have hbn := hbl n hn hmn
  have hbr := (hbad R hr hpr).2 n ((ht _ _ hl hr heq) ▸ hn) hmn
  have hβ := apply_mem_codomain hi.1 (hpair hn')
  refine hflip _ hβ (fun K hK hβK ↦ ?_) hnD ?_
  · obtain ⟨_, k⟩ := hS.models _ hK
    exact (hk _ hK).2 (k.unpair ((k.apply_mem_iff (hk _ hK).1 hi (hpair hn')).mp hβK)).1
  rw [← B.mem_bitName hl hβ, ← B.mem_bitName hr hβ]
  unfold e at hbn hbr
  tauto

end TopologyByExample.Forcing.FreeBook
