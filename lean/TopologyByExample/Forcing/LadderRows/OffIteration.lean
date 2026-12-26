/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.OffFrame
public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Iterations with the isomorphism condition at stationarily many heights

Over a model of the continuum hypothesis, consider a countable support iteration of length `ω₂`
whose iterands are proper and satisfy the isomorphism condition for the submodels which contain a
parameter `x` of the ground model and whose height lies in a stationary set `T` of the ground model.
It has the `ℵ₂`-chain condition and forces the continuum hypothesis at every stage before the last.
For `T = ω₁` this is Shelah's theorem.

The argument for the continuum hypothesis adapts the proof for iterands with few conditions written
by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CSIterCH

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {T x : ZFSet.{u}}

/-- The isomorphism condition for the submodels which contain `x` and whose height is not in `E`,
and for the isomorphisms fixing `x`. -/
def IsPicOff (V : Set ZFSet.{u}) [TransitiveModel V] (E x : ZFSet.{u}) (Q : ForcingPoset V) :
    Prop :=
  ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → x ∈ K₁ → apply h x = x →
    PPointLimit.Model.height V K₁ ∉ E → PicFor Q θ K₁ h

/-- The isomorphism condition implies its restriction. -/
theorem IsPicIn.off {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : IsPicIn V Q) (E x : ZFSet.{u}) : IsPicOff V E x Q :=
  fun θ K₁ K₂ h H _ _ _ ↦ hQ θ K₁ K₂ h H

/-- The iterands are proper and satisfy the isomorphism condition for the submodels which contain
`x` and whose height lies in the stationary set `T`. -/
structure PicAt (spec : CSIterSpec M (aleph2In M.carrier)) (T x : ZFSet.{u}) : Prop where
  /-- The iterands are proper. -/
  proper : CSIterAllProper M spec
  /-- The set of heights belongs to the ground model. -/
  mem : T ∈ M.carrier
  /-- The set of heights is stationary. -/
  stationary : IsStationaryIn M.carrier T
  /-- The parameter belongs to the ground model. -/
  par : x ∈ M.carrier
  /-- The iterands satisfy the isomorphism condition at the heights in `T`. -/
  pic : ∀ γ (hγ : γ ∈ aleph2In M.carrier) (G : Set ZFSet.{u})
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)) G),
      IsPicOff (M.extend _ hG).carrier (aleph1In M.carrier \ T) x
        ((csIterStageQ M spec hγ).eval hG)

/-- The extension of a submodel by a filter containing a generic condition has the same height. -/
theorem height_genericSubmodel {P : ForcingPoset M.carrier} {θ K q : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hK : PPointLimit.Model M.carrier θ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : P.P ∈ K) (hL : P.le ∈ K)
    (h1 : P.one ∈ K) (hq : IsNGenericIn M.carrier P K q) (hG : IsGeneric P G) (hqG : q ∈ G)
    (he : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    PPointLimit.Model.height (M.extend P hG).carrier (genericSubmodel P K G) =
      PPointLimit.Model.height M.carrier K := by
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_inter, he]
  refine and_congr_left fun hx ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp h
    exact genericSubmodel_val_mem_ground M P hK.mem hK.regular hK.omega hpow hK.elem hP hL h1
      (hK.aleph1 hP) hτ hτn hq hG hqG hx
  · exact (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hK.check_mem h1 h,
      isName_check P.one_mem_P x, val_check hG.one_mem x⟩

namespace PicAt

/-- The parameter with its canonical name. -/
theorem param_mem (h : PicAt spec T x) : ZFSet.pair x (check ∅ x) ∈ M.carrier := by
  have := M.model
  exact pair_mem h.par (check_mem (empty_mem _) h.par)

/-- In a frame with height in `T` the iterands satisfy the isomorphism condition for the lifted
isomorphisms. -/
theorem lifts (hAll : PicAt spec T x) {θ N₁ N₂ h i j : ZFSet.{u}} (F : Frame spec θ N₁ N₂ h i j)
    (h₁ : ZFSet.pair x (check ∅ x) ∈ N₁) (h₂ : ZFSet.pair x (check ∅ x) ∈ N₂)
    (hT : PPointLimit.Model.height M.carrier N₁ ∈ T) : LiftsPic spec θ N₁ N₂ h i := by
  have := M.model
  intro γ hγ hγi hγN q hq G hG hqG g' H' hg'
  let P := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ)
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hm := F.iso.model₁
  obtain ⟨hPN, hLN, hpow⟩ := F.stage₁ (ZFSet.mem_insert_of_mem _ hγ) hγN
  have h0 : P.one ∈ N₁ :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hc := (hm.unpair h₁).2
  have hc₂ := (F.iso.model₂.unpair h₂).2
  have hn : IsName (csIterP M spec γ) (check ∅ x) := isName_check P.one_mem_P x
  have hv : val G (check ∅ x) = x := val_check hG.one_mem x
  have hh := height_genericSubmodel hm hpow hPN hLN h0 hq hG hqG
    (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hγ) hG)
  refine hAll.pic γ hγ G hG θ _ _ g' H'
    ((mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hc, hn, hv⟩) ?_ fun h ↦ ?_
  · have := hg' _ hc hn
    rwa [F.fix _ hc hc₂, hv] at this
  · exact (ZFSet.mem_sdiff.mp h).2 (hh ▸ hT)

/-- Over a model of the continuum hypothesis there are frames with heights in `T`. -/
theorem hasFrames (hCH : CHIn M.carrier) (hAll : PicAt spec T x) : HasFrames spec := by
  intro y hy
  obtain ⟨θ, N₁, N₂, h, i, j, F, hy₁, hy₂, hsub, hht⟩ := exists_frame_height hCH spec
    (pair_mem hy hAll.param_mem) hAll.stationary hAll.mem
  obtain ⟨h₁, hx₁⟩ := F.iso.model₁.unpair hy₁
  obtain ⟨h₂, hx₂⟩ := F.iso.model₂.unpair hy₂
  exact ⟨θ, N₁, N₂, h, i, j, F, hAll.lifts F hx₁ hx₂ hht, h₁, h₂, hsub⟩

/-- **Shelah's theorem for stationarily many heights.** Over a model of the continuum hypothesis, a
countable support iteration of length `ω₂` whose iterands are proper and satisfy the isomorphism
condition at the heights in a stationary set has the `ℵ₂`-chain condition and forces the continuum
hypothesis at every stage before the last. -/
theorem chStages (hAll : PicAt spec T x) (hCH : CHIn M.carrier) : CHStages spec :=
  (hAll.hasFrames hCH).chStages hAll.proper

end PicAt

end TopologyByExample.Forcing.ProperIteration
