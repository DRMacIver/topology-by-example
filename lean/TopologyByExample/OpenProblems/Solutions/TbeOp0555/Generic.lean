/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Poset
public import TopologyByExample.Forcing.Mostowski

/-!
# Ground-model decisions of the generic filter

Closure under intersections and the presence of cofinite sets follow from
the order on conditions. A dense set of conditions decides each subset
of the naturals belonging to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel

open Forcing

local notation "W" => natDomain

variable {M : Set ZFSet.{0}} [TransitiveModel M] {G : Set ZFSet.{0}}

theorem inter_mem (h : IsFilter (poset M) G) {p q} (hp : p ∈ G) (hq : q ∈ G) :
    p ∩ q ∈ G := by
  obtain ⟨r, hr, ha, hb⟩ := h.directed hp hq
  obtain ⟨hr', hp', ha'⟩ := le_iff.mp ha
  obtain ⟨_, hq', hb'⟩ := le_iff.mp hb
  have hsub : decode r ⊆* decode (p ∩ q) := by
    refine (ha'.union hb').subset ?_
    rintro i ⟨hi, hnot⟩
    by_cases he : zfNat i ∈ p
    · exact .inr ⟨hi, fun he' => hnot (ZFSet.mem_inter.mpr ⟨he, he'⟩)⟩
    exact .inl ⟨hi, he⟩
  have hc : p ∩ q ∈ conditions M := condition_iff.mpr
    ⟨TransitiveModel.inter_mem (condition_iff.mp hp').1 (condition_iff.mp hq').1,
      fun _ hx => (condition_iff.mp hp').2.1 (ZFSet.mem_inter.mp hx).1,
      hsub.infinite (condition_iff.mp hr').2.2⟩
  exact h.upward hr hc (le_iff.mpr ⟨hr', hc, hsub⟩)

theorem omit_mem (h : IsFilter (poset M) G) (n : ℕ) :
    W \ {zfNat n} ∈ G := by
  have w : W ∈ M := TransitiveModel.omega_mem
  have hc : W \ {zfNat n} ∈ conditions M := by
    refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem w
      (TransitiveModel.singleton_mem (TransitiveModel.trans w (zfNat_mem_omega n))),
      fun _ hx => (ZFSet.mem_sdiff.mp hx).1, ?_⟩
    refine ((infinite_univ (α := ℕ)).sdiff (finite_singleton n)).mono ?_
    exact fun i hi =>
      ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega _, fun he =>
        hi.2 (zfNat_injective (ZFSet.mem_singleton.mp he))⟩
  refine h.upward h.one_mem hc (le_iff.mpr ⟨omega_condition, hc, ?_⟩)
  refine (finite_singleton n).subset fun i hi => ?_
  by_contra hn
  exact hi.2 (ZFSet.mem_sdiff.mpr ⟨zfNat_mem_omega _, fun he =>
    hn (zfNat_injective (ZFSet.mem_singleton.mp he))⟩)

theorem decide_ground (h : IsGeneric (poset M) G) {a : ZFSet.{0}} (ha : a ∈ M)
    (hw : a ⊆ W) : a ∈ G ∨ W \ a ∈ G := by
  have t := TransitiveModel.trans (M := M)
  have w : W ∈ M := TransitiveModel.omega_mem
  have hd : Definable1 M (fun p => p ⊆ a ∨ ∀ x ∈ p, x ∉ a) :=
    ((Delta0Pred.ball t 0 (Delta0Pred.mem_const ha 0)).or
      (Delta0Pred.ball t 0 (Delta0Pred.mem_const ha 0).not)).toDefinable
  obtain ⟨p, hp, hpa, _⟩ := h.meets_definable_denseBelow h.one_mem hd (by
    intro q hq _
    obtain ⟨hqM, hqw, hi⟩ := (condition_iff (M := M)).mp hq
    rcases Set.infinite_or_finite (decode (q ∩ a)) with hx | hx
    · have hc : q ∩ a ∈ conditions M := condition_iff.mpr ⟨TransitiveModel.inter_mem hqM ha,
        fun _ hm => hqw (ZFSet.mem_inter.mp hm).1, hx⟩
      exact ⟨_, hc, le_iff.mpr ⟨hc, hq,
        almostSubset_of_subset fun _ hm => (ZFSet.mem_inter.mp hm).1⟩,
        Or.inl fun _ hm => (ZFSet.mem_inter.mp hm).2⟩
    have hc : q \ a ∈ conditions M := by
      refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem hqM ha,
        fun _ hm => hqw (ZFSet.mem_sdiff.mp hm).1, (hi.sdiff hx).mono ?_⟩
      exact fun _ hm => ZFSet.mem_sdiff.mpr ⟨hm.1, fun ha' =>
        hm.2 (ZFSet.mem_inter.mpr ⟨hm.1, ha'⟩)⟩
    exact ⟨_, hc, le_iff.mpr ⟨hc, hq,
      almostSubset_of_subset fun _ hm => (ZFSet.mem_sdiff.mp hm).1⟩,
      Or.inr fun _ hm => (ZFSet.mem_sdiff.mp hm).2⟩)
  have hp' : p ∈ conditions M := h.subset hp
  obtain ⟨_, hpw, hi⟩ := condition_iff.mp hp'
  have lift (b : ZFSet.{0}) (hb : b ∈ M) (hbw : b ⊆ W) (hpb : p ⊆ b) : b ∈ G := by
    have hs : decode p ⊆* decode b := almostSubset_of_subset fun _ hx => hpb hx
    have hc : b ∈ conditions M := condition_iff.mpr ⟨hb, hbw, hs.infinite hi⟩
    exact h.upward hp hc (le_iff.mpr ⟨hp', hc, hs⟩)
  rcases hpa with hpa | hpa
  · exact Or.inl (lift _ ha hw hpa)
  exact Or.inr (lift _ (TransitiveModel.sdiff_mem w ha) (fun _ hx => (ZFSet.mem_sdiff.mp hx).1)
    (fun x hx => ZFSet.mem_sdiff.mpr ⟨hpw hx, hpa x hx⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555.FilterModel
