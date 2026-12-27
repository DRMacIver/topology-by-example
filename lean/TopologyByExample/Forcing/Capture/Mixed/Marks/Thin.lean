/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Model
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.CountableDecision

/-!
# Countable families of possible traces

Choose countably many ground witnesses by the countable chain condition.
For an order adding no countable sets, this gives a countable family of
traces on a countable elementary model, covering all generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A D F K R U X : ZFSet.{u}}
  {g h p q r u x θ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A pattern order adding no countable subsets of ground sets. -/
def Quiet (P : ForcingPoset M.carrier) :=
  ∀ G, ∀ hG : IsGeneric P G, CaptureStart.FixedCounts M.carrier (M.extend _ hG).carrier

/-- Choose countably many possible ground witnesses. -/
theorem thin {R : ZFSet.{u} → ZFSet.{u} → Prop} (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (hd : Definable2 M.carrier R)
    (hu : ∀ x p q, P.Le q p → R x q → R x p)
    (h : ∀ G, IsGeneric P G → ∃ x ∈ X, ∀ p ∈ G, R x p) :
    ∃ U ∈ M.carrier, U ⊆ X ∧ IsCountableIn M.carrier U ∧
      ∀ G, IsGeneric P G → ∃ x ∈ U, ∀ p ∈ G, R x p := by
  have hp := P.P_mem
  let W p x := ∀ q ∈ P.P, P.Le q p → R x q
  have hW : Definable2 M.carrier W := by unfold W; zfdef [definable_le P, hd]
  have he : Definable1 M.carrier fun p ↦ ∃ x ∈ X, W p x := by zfdef [hW]
  obtain ⟨A, ha, -, ha', hh, hA⟩ :=
    HasCCC.exists_countable_deciding hc he (fun p q hqp ⟨x, hx, hp⟩ ↦
    ⟨x, hx, fun r hr hrq ↦ hp r hr (hrq.trans hqp)⟩) fun G hG ↦ by
      obtain ⟨x, hx', h⟩ := h _ hG
      have hv := trans hx hx'
      have hr : Definable1 M.carrier (R x) := by zfdef [hd]
      obtain ⟨p, hp, hp'⟩ := CapturePatterns.eventually_below hG hr h
      exact ⟨p, hp, x, hx', hp'⟩
  obtain ⟨F, hf, hff, hf'⟩ := exists_selector_of_definable ha hx hW hh
  refine ⟨_, ran_mem hf, ?_, isCountableIn_ran ha ha' hf hff, fun G hG ↦ ?_⟩
  · intro x hx
    obtain ⟨p, hp⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  obtain ⟨p, hp, hpg⟩ := hA _ hG
  refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hp⟩, fun q hq ↦ ?_⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpg hq
  exact hu _ _ _ hrq (hf' _ hp _ (hG.subset hr) hrp)

/-- Choose a countable list of full pattern traces, one inside each pattern generic. -/
theorem traces (h : Sound P A) (hf : Quiet P) (hk : Model M.carrier θ K)
    (hp : Parameters P A K) :
    ∃ U ∈ M.carrier, IsCountableIn M.carrier U ∧ (∀ g ∈ U, Full P K {x | x ∈ g}) ∧
      ∀ G, IsGeneric P G → ∃ g ∈ U, ∀ x ∈ g, x ∈ G := by
  have hkv := hk.elem.1
  have hP := P.P_mem
  have hd : Definable1 M.carrier fun g ↦ g ⊆ P.P ∧ Full P K {x | x ∈ g} := by
    change Definable1 M.carrier fun g ↦ g ⊆ P.P ∧
      ∀ D ∈ K, D ⊆ P.P → (∀ p ∈ P.P, ∃ q ∈ D, P.Le q p) → ∃ u ∈ D, u ∈ K ∧ u ∈ g
    zfdef [definable_le P]
  let X := ZFSet.sep (fun g ↦ g ⊆ P.P ∧ Full P K {x | x ∈ g}) (powersetIn M.carrier K)
  have hx : X ∈ M.carrier := sep_mem_of_definable hd (powersetIn_mem hkv)
  let R (g : ZFSet.{u}) p := ∀ x ∈ g, P.Compat x p
  have hr : Definable2 M.carrier R := by
    unfold R ForcingPoset.Compat
    zfdef [definable_le P]
  have hu : ∀ g p q, P.Le q p → R g q → R g p := by
    intro g p q hqp hh x hx
    obtain ⟨r, hr, hrx, hrq⟩ := hh x hx
    exact ⟨_, hr, hrx, hrq.trans hqp⟩
  have he (G) (hg : IsGeneric P G) : ∃ g ∈ X, ∀ p ∈ G, R g p := by
    let g := K ∩ genericSet P G
    have hs : g ⊆ K := fun _ h ↦ (ZFSet.mem_inter.mp h).1
    have he (x) : x ∈ g ↔ x ∈ K ∧ x ∈ G := by
      unfold g
      rw [ZFSet.mem_inter, mem_genericSet hg.subset]
    have hh := hf _ hg
    have hw : g ∈ (M.extend _ hg).carrier :=
      inter_mem (hh.sub hkv) (genericSet_mem_genericExtension _ hg.toIsFilter)
    have hv := hh.old _ hkv _ hw hs (isCountableIn_of_subset hw (hh.sub hkv) hs
      (hh.up hk.elem.2.1))
    refine ⟨g, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hkv).mpr ⟨hv, hs⟩,
      fun _ hx ↦ hg.subset ((he _).mp hx).2, ?_⟩, fun p hp x hx ↦ ?_⟩
    · intro D hd hs he'
      obtain ⟨x, hx, hk, hx'⟩ := full_of_generic hk hp.order hp.relation h.ccc hg D hd hs he'
      exact ⟨x, hx, hk, (he x).mpr ⟨hk, hx'⟩⟩
    · obtain ⟨r, hr, hrx, hrp⟩ := hg.directed ((he x).mp hx).2 hp
      exact ⟨_, hg.subset hr, hrx, hrp⟩
  obtain ⟨U, hv, hs, hc, hU⟩ := thin h.ccc hx hr hu he
  refine ⟨U, hv, hc, fun _ hu ↦ (ZFSet.mem_sep.mp (hs hu)).2.2, fun G hg ↦ ?_⟩
  obtain ⟨g, hg', hh⟩ := hU _ hg
  exact ⟨_, hg', fun x hx ↦ CapturePatterns.mem_of_compatible hg
    ((ZFSet.mem_sep.mp (hs hg')).2.1 hx) fun p hp ↦ hh p hp x hx⟩

end TopologyByExample.Forcing.CaptureMarks
