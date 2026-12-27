/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ultrafilter
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Family
public import TopologyByExample.Forcing.Capture.Iteration.Guides.State

/-!
# Starting a guide

For a fan we use a single level and a prescribed initial scheme forcing
freeness. For a tree we use ordinary nonempty positivity and require that
the guide select one prescribed node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

variable {Γ : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The system consisting only of the identity at level zero. -/
def flat : ZFSet.{u} := {ZFSet.pair (ZFSet.pair ∅ ∅) (idFunc ZFSet.omega)}

/-- The sole projection is the identity function. -/
theorem flat_map : apply flat.{u} (ZFSet.pair ∅ ∅) = idFunc ZFSet.omega := by
  let x : ZFSet.{u} := ZFSet.pair ∅ ∅
  let y : ZFSet.{u} := idFunc ZFSet.omega
  have hf : ZFSet.IsFunc {x} {y} flat := by
    refine ⟨fun a ha ↦ ?_, fun a ha ↦ ?_⟩
    · obtain rfl := ZFSet.mem_singleton.mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact ⟨y, ZFSet.mem_singleton.mpr rfl, fun b hb ↦
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).2⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.mem_singleton.mpr rfl)

/-- A letter at the single level projects to itself. -/
theorem down_flat (hl : l ∈ ZFSet.omega) : down flat ∅ ∅ l = l := by
  rw [down, flat_map]
  exact apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc _).1.1)
    (pair_mem_idFunc.mpr ⟨hl, rfl⟩)

/-- The single-level case. -/
theorem levels_flat : Levels V {∅} flat where
  height := .inr rfl
  mem := singleton_mem (pair_mem (pair_mem (empty_mem V) (empty_mem V)) (idFunc_mem omega_mem))
  func β hβ α hα _ := by
    rw [ZFSet.mem_singleton.mp hβ, ZFSet.mem_singleton.mp hα, flat_map]
    exact (isBijection_idFunc _).1.1
  onto β hβ α hα _ k hk :=
    ⟨k, hk, by rw [ZFSet.mem_singleton.mp hβ, ZFSet.mem_singleton.mp hα, down_flat hk]⟩
  refl β hβ l hl := by rw [ZFSet.mem_singleton.mp hβ, down_flat hl]
  comp γ hγ β hβ α _ _ _ l hl := by
    rw [ZFSet.mem_singleton.mp hγ, ZFSet.mem_singleton.mp hβ, down_flat hl]

/-- The single level works with any of the ideals. -/
def fan (F : Frame V S X B) (hs : Stored V S B) (hp : Positive S B P)
    (hi : Presents V P I) : Context V S X B {∅} flat P I where
  frame := F
  stored := hs
  positive := hp
  presents := hi
  levels := levels_flat
  stable β hβ α hα _ R := by
    rw [ZFSet.mem_singleton.mp hβ, ZFSet.mem_singleton.mp hα]
    exact ⟨fun h ↦ hp.mono h fun l hl h' ↦ by simpa only [down_flat hl] using h',
      fun h ↦ hp.mono h fun l hl h' ↦ by simpa only [down_flat hl] using h'⟩

/-- The initial state for a prescribed scheme at a designated level. -/
def seed (S α : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  {ZFSet.pair α (code S Γ)}

/-- A positive initial scheme gives a state. -/
theorem Context.seed_mem (K : Context V S X B Ω π P I) (hα : α ∈ Ω)
    (hg : Scheme S B P Γ) : seed S α Γ ∈ states V S B Ω π P :=
  K.start hα hg.test.test (hg.code K.frame.alg K.positive).1

/-- Transfer the initial scheme to the chosen filter. -/
theorem Family.initial (h : Family V S B Ω π P D) (hS : Domain S)
    (hα : α ∈ Ω) (h0 : Contains S D (seed S α Γ)) (hz : z ∈ S) :
    Large (apply D α) (Γ z) :=
  (h.ultra α hα).mono (h0 α (code S Γ) (ZFSet.mem_singleton.mpr rfl) z hz)
    fun _ hl ↦ (row_code hS hz (hS.nat hl)).mp

/-- Extraction of the fan-stage guide, including nonprincipality. -/
theorem Family.guide (h : Family V S B Ω π P D) (hS : Domain S)
    (hα : α ∈ Ω) (h0 : Contains S D (seed S α Γ)) (he : Escapes S Γ) :
    Guide V S B P Γ (apply D α) := by
  have hh : ∀ z ∈ S, Large (apply D α) (Γ z) := fun _ ↦ h.initial hS hα h0
  refine ⟨h.value hα, h.free hα ?_, h.limits α hα, h.positive α hα, hh⟩
  intro n hn
  obtain ⟨u, hu, ht⟩ := he n hn
  exact (h.ultra α hα).mono (hh u hu) ht

/-- The ordinary positivity context used on a tree. -/
def tree (F : Frame V S X B) (hs : Stored V S B) (T : Levels V Ω π)
    (hi : Presents V inhabited I) : Context V S X B Ω π inhabited I :=
  ⟨F, hs, positive_inhabited F, hi, T, T.stable⟩

/-- The initial tree request picking out node `k` at level `α`. -/
def node (S α k : ZFSet.{u}) := seed S α (fun _ l ↦ l = k)

/-- Every node may be chosen. -/
theorem Context.node_mem (K : Context V S X B Ω π inhabited I) (hα : α ∈ Ω)
    (hk : k ∈ ZFSet.omega) : node S α k ∈ states V S B Ω π inhabited := by
  have h := K.frame.alg
  exact K.seed_mem (Γ := fun _ l ↦ l = k) hα
    ⟨Read.eq h (.var 1) (.const (h.nat hk)), fun _ _ ↦ ⟨_, hk, fun _ _ ↦ rfl⟩⟩

/-- The designated set is in the corresponding level filter. -/
theorem Family.selects (h : Family V S B Ω π P D) (hS : Domain S)
    (hα : α ∈ Ω) (hk : k ∈ ZFSet.omega) (h0 : Contains S D (node S α k)) :
    ({k} : ZFSet.{u}) ∈ apply D α := by
  refine (h.ultra α hα).of_large ((mem_powersetIn omega_mem).mpr
    ⟨singleton_mem (trans omega_mem hk), fun _ hl ↦ (ZFSet.mem_singleton.mp hl).symm ▸ hk⟩) ?_
  exact (h.ultra α hα).mono (h.initial hS hα (Γ := fun _ l ↦ l = k) h0 hS.empty)
    fun _ _ h ↦ ZFSet.mem_singleton.mpr h

end TopologyByExample.Forcing.CaptureGuides
