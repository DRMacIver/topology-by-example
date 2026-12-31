/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Order
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Colours
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Formula
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# Specialisation at the identity

The generic assignment gives a colour to each node labelled by the
empty change. If the relation presented there were still a Souslin
order it would be covered by countably many countable antichains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel

open FSFrame Hechler PnRows

variable {O C f E R W D H i n p : ZFSet.{u}} {V N : Set ZFSet.{u}}

private theorem single (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (hi : i ∈ O) (hn : n ∈ ZFSet.omega) {a j m : ZFSet.{u}} (hj : j ∈ O)
    (hm : m ∈ ZFSet.omega)
    (h : Mark O C f R {ZFSet.pair ∅ (apply f (ZFSet.pair i n))} a j m) :
    j = i ∧ m = n := by
  obtain ⟨g, _, h, -⟩ := h
  exact ZFSet.pair_inj.mp (hf.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hj, hm⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2)

private theorem singleton_code (ht : Table O C E) (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (hi : i ∈ O) (hn : n ∈ ZFSet.omega) :
    ∃ q ∈ O, Assign O C f R (neg E q) ∅ i n ∧
      ∀ a ∈ C, ∀ j ∈ O, ∀ m ∈ ZFSet.omega, Assign O C f R (neg E q) a j m → m = n := by
  have he : Part C O ∅ := ht.second ▸ ht.right _ ht.zero
  obtain ⟨q, hq, -, e⟩ := ht.all _ _ (ht.left _ ht.zero)
    (he.insert ht.blocks.empty (apply_mem_codomain hf.1 (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)))
  refine ⟨q, hq, ?_⟩
  rw [e]
  refine ⟨⟨?_, ∅, ht.blocks.empty, ZFSet.mem_singleton.mpr rfl, (trim_empty _ _ _ _).symm⟩,
    fun _ _ _ hj _ hm h ↦ (single hf hi hn hj hm h.2).2⟩
  intro a _ j hj b _ k hk m hm h₁ h₂ hh
  have e := (single hf hi hn hj hm h₁).1.trans (single hf hi hn hk hm h₂).1.symm
  exact ZFSet.mem_irrefl _ (e ▸ hh.1)

private theorem dense (ht : Table O C E) (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (h : Order V O C f E R W) (ha : Active V O C R) (hi : i ∈ O) (hp : p ∈ O) :
    ∃ r ∈ O, (∃ n ∈ ZFSet.omega, Assign O C f R (neg E r) ∅ i n) ∧ ZFSet.pair r p ∈ W := by
  let s := pairSnd '' colours O C f R (neg E p)
  have hn : ∃ n ∈ ZFSet.omega, n ∉ s := by
    by_contra! hn
    exact Set.infinite_of_injective_forall_mem zfNat_injective
      (fun n ↦ hn _ (zfNat_mem_omega n)) ((finite_colours hf (ht.right p hp)).image pairSnd)
  obtain ⟨n, hn, hs⟩ := hn
  obtain ⟨q, hq, hq', hq''⟩ := singleton_code (R := R) ht hf hi hn
  have cross : ∀ a ∈ C, ∀ j ∈ O, ∀ b ∈ C, ∀ k ∈ O, ∀ m ∈ ZFSet.omega,
      Assign O C f R (neg E p) a j m → Assign O C f R (neg E q) b k m →
        ¬ Below O C R a j b k ∧ ¬ Below O C R b k a j := by
    intro a ha j hj b hb k hk m hm h₁ h₂
    exact (hs ⟨_, ⟨a, ha, j, hj, m, hm, h₁, rfl⟩,
      (pairSnd_pair _ _).trans (hq'' b hb k hk m hm h₂)⟩).elim
  obtain ⟨r, hr, h₁, h₂⟩ := h.join ht hp hq cross
  exact ⟨r, hr, ⟨_, hn, (h r hr q hq).mp h₂ ha ∅ ht.blocks.empty i hi n hn hq'⟩, h₁⟩

variable [TransitiveModel V]

private theorem coloured (ht : Table O C E) (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f)
    (h : Order V O C f E R W) (ha : Active V O C R) (ho : O ∈ V)
    (hc : C ∈ V) (hm : f ∈ V) (he : E ∈ V) (hr : R ∈ V)
    (hg : IsGenericSet V O W H) (hi : i ∈ O) :
    ∃ n ∈ ZFSet.omega, ∃ p ∈ H, Assign O C f R (neg E p) ∅ i n := by
  let X := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, Assign O C f R (neg E p) ∅ i n) O
  have hx : X ∈ V := by
    refine sep_mem_of_definable ?_ ho
    unfold Definable1 neg pairSnd
    zfparams [ho, hc, hm, he, hr, trans ho hi] using [uniform_assign]
  obtain ⟨p, hp, hp'⟩ := hg.meets X hx fun p hp ↦ by
    obtain ⟨r, hr, h₁, h₂⟩ := dense ht hf h ha hi hp
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, h₁⟩, h₂⟩
  obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp hp'
  exact ⟨n, hn, p, hp, h⟩

/-- At the identity translate, a generic filter gives a countable
cover by sets containing no edges. -/
theorem Order.colouring [TransitiveModel N] (h : Order V O C f E R W) (ht : Table O C E)
    (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f) (ha : Active V O C R) (ho : O ∈ V)
    (hc : C ∈ V) (hm : f ∈ V) (he : E ∈ V) (hr : R ∈ V)
    (hg : IsGenericSet V O W H) (hs : V ⊆ N) (hH : H ∈ N) :
    ∃ X ∈ N, (∀ i ∈ O, ∃ n ∈ ZFSet.omega, ZFSet.pair n i ∈ X) ∧
      ∀ n ∈ ZFSet.omega, ∀ i ∈ O, ∀ j ∈ O, ZFSet.pair n i ∈ X → ZFSet.pair n j ∈ X →
        i ∈ j → ¬ Edge R ∅ i j := by
  let Col (n i : ZFSet.{u}) := ∃ p ∈ H, Assign O C f R (neg E p) ∅ i n
  have hcol : Definable2 N Col := by
    unfold Definable2 Col neg pairSnd
    zfparams [hH, hs ho, hs hc, hs hm, hs he, hs hr] using [uniform_assign]
  refine ⟨_, pairSep_mem hcol omega_mem (hs ho), fun i hi ↦ ?_, ?_⟩
  · obtain ⟨n, hn, h⟩ := coloured ht hf h ha ho hc hm he hr hg hi
    exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hi, h⟩⟩
  intro n hn i hi j hj hi' hj' hij hEdge
  obtain ⟨-, -, p, hp, h₁⟩ := pair_mem_pairSep.mp hi'
  obtain ⟨-, -, q, hq, h₂⟩ := pair_mem_pairSep.mp hj'
  obtain ⟨r, hr, hp', hq'⟩ := hg.dir p hp q hq
  have h₁' := (h r (hg.sub hr) p (hg.sub hp)).mp hp' ha ∅ ht.blocks.empty i hi n hn h₁
  have h₂' := (h r (hg.sub hr) q (hg.sub hq)).mp hq' ha ∅ ht.blocks.empty j hj n hn h₂
  exact h₁'.1 _ ht.blocks.empty i hi _ ht.blocks.empty j hj n hn h₁'.2 h₂'.2
    ⟨hij, hEdge, (trim_empty _ _ _ _).symm⟩

/-- A generic filter at an active stage destroys any Souslin order presented
at the identity translate. -/
theorem Order.destroys [TransitiveModel N] (h : Order V O C f E R W) (ht : Table O C E)
    (hf : IsInjection (ZFSet.prod O ZFSet.omega) O f) (ha : Active V O C R) (ho : O ∈ V)
    (hc : C ∈ V) (hm : f ∈ V) (he : E ∈ V) (hr : R ∈ V)
    (hg : IsGenericSet V O W H) (hs : V ⊆ N) (hH : H ∈ N) (hO : O = aleph1In N)
    (hd : ∀ z ∈ ZFSet.prod O O, z ∈ D ↔ ZFSet.pair ∅ z ∈ R) :
    ¬ IsSouslinOrder N O D := by
  subst O
  intro ht'
  obtain ⟨X, hx, hcol, hs'⟩ := h.colouring ht hf ha ho hc hm he hr hg hs hH
  let Col (n i : ZFSet.{u}) := ZFSet.pair n i ∈ X
  have hd' : Definable2 N Col := by unfold Col; zfdef
  refine not_isCountableIn_aleph1In (M := N)
    (isCountableIn_of_cover omega_mem (hs ho) isCountableIn_omega hd' ?_ fun _ hi ↦ hcol _ hi)
  intro n hn
  have hnm := trans (omega_mem (M := N)) hn
  have hi : ZFSet.sep (Col n) (aleph1In N) ∈ N :=
    sep_mem_of_definable (by zfdef [hd']) aleph1In_mem
  refine ht'.countable_antichain hi ZFSet.sep_subset ?_
  intro i hi j hj hij
  obtain ⟨hi, h₁⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨hj, h₂⟩ := ZFSet.mem_sep.mp hj
  exact hs' n hn i hi j hj h₁ h₂ (ht'.mem hij).2.2
    ((edge_iff ht.zero ht'.indexTree hd hi hj).mpr hij)

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
