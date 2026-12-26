/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Construct
public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret

/-!
# Coding names for subsets by one countable set per element

The set of all potential codes depends on the set of conditions, so it
is available before choosing the iteration order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- All functions associating to each element of the domain a countable set of conditions. -/
def catalog (C : Plan V) (T : ZFSet.{u}) :=
  funsIn V T (ctbl V (C.pool C.κ))

/-- The set of codes is internal. -/
theorem catalog_mem (C : Plan V) (hT : T ∈ V) : C.catalog T ∈ V :=
  funsIn_mem hT (ctbl_mem (C.pool_mem C.sys.coords))

/-- There is at least one code even for the empty domain. -/
theorem catalog_nonempty (C : Plan V) (hT : T ∈ V) : ∃ a, a ∈ C.catalog T := by
  have hp := C.pool_mem C.sys.coords
  have h₀ : ∅ ∈ ctbl V (C.pool C.κ) :=
    (mem_ctbl hp).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  obtain ⟨a, ha, hf, -⟩ := exists_selector_of_definable hT (ctbl_mem hp)
    (P := fun _ y ↦ y = ∅) (by zfdef) (fun _ _ ↦ ⟨_, h₀, rfl⟩)
  exact ⟨a, (mem_funsIn hT (ctbl_mem hp)).mpr ⟨ha, hf⟩⟩

/-- Evaluate a code by testing each countable set against the filter. -/
def decoded (T a : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ p ∈ G, p ∈ apply a t) T

/-- Membership of the interpretation. -/
theorem mem_decoded {G : Set ZFSet.{u}} :
    t ∈ decoded T a G ↔ t ∈ T ∧ ∃ p ∈ G, p ∈ apply a t := ZFSet.mem_sep

/-- A countable antichain for each column codes every open event. -/
theorem Iter.catalog_code (I : C.Iter f C.κ) (hc : HasCCC V I.poset)
    (hT : T ∈ V) (hE : Code I.poset T E) :
    ∃ a ∈ C.catalog T, ∀ G, IsGeneric I.poset G → eval T E G = decoded T a G := by
  let Good (t A : ZFSet.{u}) := (∀ p ∈ A, At E p t) ∧
    ∀ p ∈ I.poset.P, At E p t → ∃ q ∈ A, I.poset.Compat p q
  have hp := I.poset.P_mem
  have he := hE.mem
  have hcompat : Definable2 V I.poset.Compat := (I.poset.delta0_compat 0 1).toDefinable
  have hd : Definable2 V Good := by unfold Good; zfdef [def_at, hcompat]
  have h (t) (ht : t ∈ T) : ∃ A ∈ ctbl V (C.pool C.κ), Good t A := by
    have ht' := trans hT ht
    have hD : ZFSet.sep (fun p ↦ At E p t) I.poset.P ∈ V :=
      sep_mem_of_definable (by zfdef [def_at]) hp
    obtain ⟨A, ha, hs, hm⟩ := exists_max_antichain_in_subset I.poset hD ZFSet.sep_subset
    obtain ⟨ha, hant⟩ := (mem_antichainsIn I.poset).mp ha
    exact ⟨A, (mem_ctbl hp).mpr ⟨ha, hant.1, hc _ ha hant⟩,
      fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2,
      fun p hp he ↦ hm p (ZFSet.mem_sep.mpr ⟨hp, he⟩)⟩
  obtain ⟨a, ha, hf, hh⟩ := exists_selector_of_definable hT (ctbl_mem hp) hd h
  refine ⟨a, (mem_funsIn hT (ctbl_mem hp)).mpr ⟨ha, hf⟩, fun G hG ↦ ?_⟩
  ext t
  rw [eval, ZFSet.mem_sep, mem_decoded]
  refine and_congr_right fun ht ↦ ⟨?_, fun ⟨p, hg, ha⟩ ↦ ⟨p, hg, (hh t ht).1 p ha⟩⟩
  rintro ⟨p, hpg, hpos⟩
  have ht' := trans hT ht
  have hm := apply_mem ha ht'
  have hd' : Definable1 V (fun r ↦ ∃ q ∈ apply a t, I.poset.Le r q) := by
    zfdef [le_def I.poset]
  obtain ⟨r, hr, ⟨q, hq, hl⟩, -⟩ := hG.meets_definable_denseBelow hpg hd' (by
    intro v hv hvp
    obtain ⟨q, hq, r, hr, h₁, h₂⟩ := (hh t ht).2 v hv (hE.down hvp hpos)
    exact ⟨r, hr, h₁, q, hq, h₂⟩)
  exact ⟨q, hG.upward hr hl.mem_right hl, hq⟩

/-- Every actual subset of the domain in the extension has one of the old codes. -/
theorem Iter.catalog_read {M : CTM.{u}} {C : Plan M.carrier} (I : C.Iter f C.κ)
    (hc : HasCCC M.carrier I.poset) {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (hA : A ∈ (M.extend _ hG).carrier) (hs : A ⊆ T) :
    ∃ a ∈ C.catalog T, A = decoded T a G := by
  obtain ⟨E, hE, he⟩ := CaptureEvents.read hG hT hA hs
  obtain ⟨a, ha, h⟩ := I.catalog_code hc hT hE
  exact ⟨a, ha, he.symm.trans (h G hG)⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
