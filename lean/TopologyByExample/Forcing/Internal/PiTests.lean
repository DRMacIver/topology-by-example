/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Hitting
public import TopologyByExample.Forcing.Internal.Alternatives
public import TopologyByExample.Forcing.Internal.SmallClosures

/-!
# Detecting uncountable π-character

A countable family in the test subspace would induce countably many
ambient tests. If all these tests admit refinements avoiding the same
neighbourhood of a point, the point cannot have that local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


/-- Refinements from `D` avoid one common neighbourhood of each point. -/
def Avoids (X τ B D : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ O ∈ τ, x ∈ O ∧ ∀ V ∈ B, ∃ W ∈ D, W ⊆ V ∧ ∀ y ∈ W, y ∉ O

theorem Avoids.mono {X τ C D : ZFSet.{u}} (h : Avoids X τ B C) (hs : C ⊆ D) :
    Avoids X τ B D := by
  intro x hx
  obtain ⟨O, ho, hxo, hh⟩ := h x hx
  refine ⟨O, ho, hxo, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hh⟩ := hh V hv
  exact ⟨W, hs hw, hh⟩

theorem T1.pi_of_finite (ht : T1 S.carrier S.opens) (hf : IsFiniteIn M S.carrier)
    (hx : x ∈ S.carrier) : CountablePiCharacter M S.opens x := by
  let B := S.carrier \ {x}
  have hna : ¬ Adherent S.opens B x := fun ha ↦
    (ZFSet.mem_sdiff.mp (ht.mem_of_finite (S := S) hx
      (fun _ hh ↦ (ZFSet.mem_sdiff.mp hh).1)
      (hf.finite.subset fun _ hh ↦ (ZFSet.mem_sdiff.mp hh).1) ha)).2
        (ZFSet.mem_singleton.mpr rfl)
  unfold Adherent at hna
  push Not at hna
  obtain ⟨V, hv, hxv, hV⟩ := hna
  have hm := trans S.opens_mem hv
  refine ⟨{V}, (mem_powersetIn S.opens_mem).mpr ⟨singleton_mem hm, fun _ hh ↦
    (ZFSet.mem_singleton.mp hh).symm ▸ hv⟩, isCountableIn_singleton hm, ?_, ?_⟩
  · rintro W hw he
    exact ZFSet.notMem_empty x ((ZFSet.mem_singleton.mp hw).symm.trans he ▸ hxv)
  · refine fun U _ hxu ↦ ⟨V, ZFSet.mem_singleton.mpr rfl, fun y hy ↦ ?_⟩
    by_cases e : y = x
    · exact e.symm ▸ hxu
    exact (hV y (ZFSet.mem_sdiff.mpr ⟨S.topology.subset hv hy,
      fun hh ↦ e (ZFSet.mem_singleton.mp hh)⟩) hy).elim

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : Space N} {𝒰 : ZFSet.{u}} {Y : T.Part}

/-- Avoidance rules out even a local π-base of arbitrary relative opens. -/
theorem Hits.no_pi (h : Hits Y 𝒰) (hm : 𝒰 ∈ N)
    (ha : ∀ B ∈ cntSubsetsIn N 𝒰, Avoids T.carrier T.opens B 𝒰)
    (hx : x ∈ Y.val) : ¬ CountablePiCharacter N Y.traces x := by
  rintro ⟨C, hc, hcc, hne, hp⟩
  obtain ⟨hcm, hcs⟩ := (mem_powersetIn Y.traces_mem).mp hc
  obtain ⟨f, hf⟩ := Map.select hcm hm (P := fun V U ↦
    ∀ y ∈ Y.val, Adherent T.opens U y → y ∈ V)
    (fun V hv ↦ h.refines V (hcs hv) (hne V hv)) (by
      have := Y.mem
      have := T.opens_mem
      unfold Adherent
      zfdef)
  obtain ⟨O, ho, hxo, hO⟩ := ha _ ((mem_cntSubsetsIn hm).mpr
    ⟨f.ran_mem, f.ran_subset, f.countable_ran hcm hcc⟩) x (Y.subset hx)
  obtain ⟨V, hv, hs⟩ := hp _ (Y.trace_open ho) (ZFSet.mem_inter.mpr ⟨hxo, hx⟩)
  obtain ⟨W, hw, hwv, hwo⟩ := hO _ (f.mem_ran.mpr ⟨V, hv, rfl⟩)
  obtain ⟨y, hy, hyw⟩ := h.meets W hw
  have hyo := (ZFSet.mem_inter.mp (hs (hf V hv y hy (hyw.mono hwv)))).1
  obtain ⟨z, hz, hzo⟩ := hyw O ho hyo
  exact hwo z hz hzo

end

end TopologyByExample.Forcing.Internal
