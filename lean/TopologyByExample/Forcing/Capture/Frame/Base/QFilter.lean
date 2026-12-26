/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QFew
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep
public import TopologyByExample.Forcing.CreatureTower.QSet

/-!
# A guiding ultrafilter coding one prescribed set of indices

Each index makes an individual request. The complement of that request
is never positive, so the ultrafilter constructed from the positive sets
contains the request. An infinite pseudointersection of the ultrafilter
then gives a set splitting the graphs over an infinite set of levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

open CreatureTower

variable {α L U : ZFSet.{u}}

/-- Whenever the letter is used, it gives the requested answer for this index. -/
def Good (D : Params M) (Y α l : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega, l = pairNat j d →
    (ZFSet.pair (ZFSet.pair α j) d ∈ D.E ↔ α ∈ Y)

/-- The filter makes levels tend to infinity and handles every index. -/
structure Codes (D : Params M) (Y U : ZFSet.{u}) : Prop where
  /-- The level eventually exceeds any fixed bound. -/
  later : ∀ n ∈ ZFSet.omega, Trace.Large U (Later n)
  /-- The labels are eventually right at each index. -/
  good : ∀ α ∈ aleph1In M, Trace.Large U (Good D Y α)

/-- Every positive set meets the request at any specified index. -/
theorem meets_good (h : Large D Y R) (hα : α ∈ aleph1In M) :
    ∃ l, R l ∧ Good D Y α l := by
  obtain ⟨j, -, A, hb, hr⟩ := h _ (Small.empty.insert hα) 0 0
  obtain ⟨d, hd⟩ := hb.nonempty
  refine ⟨_, (hr d hd).1, fun i hi k hk he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pairNat_inj (zfNat_mem_omega _) (zfNat_mem_omega _) hi hk he
  exact (hr d hd).2 α (ZFSet.mem_insert _ _)

/-- A guide for the coding ideal satisfies every request. -/
theorem codes (hmv : M ⊆ V) (h : Domain S)
    (hu : Guide V S B (Large D Y) Later U) : Codes D Y U := by
  refine ⟨fun n hn ↦ hu.initial n (h.nat hn), fun α hα ↦ ?_⟩
  have hE := hmv D.E_mem
  have hα' := hmv (trans aleph1In_mem hα)
  have hm : ZFSet.sep (Good D Y α) ZFSet.omega ∈ V :=
    sep_mem_of_definable (by unfold Good; zfdef [definable3_pairNat]) omega_mem
  rcases hu.ultra.ultra _ ((mem_powersetIn omega_mem).mpr ⟨hm, ZFSet.sep_subset⟩) with ha | ha
  · exact ⟨_, ha, fun _ hh ↦ (ZFSet.mem_sep.mp hh).2⟩
  obtain ⟨l, hl, hh⟩ := meets_good (hu.positive _ ha) hα
  obtain ⟨hl, hn⟩ := ZFSet.mem_sdiff.mp hl
  exact (hn (ZFSet.mem_sep.mpr ⟨hl, hh⟩)).elim

/-- The filter for a coding stage, including all the preservation requirements. -/
theorem node_coding (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hv : D.Valid V) (hy : Y ∈ V) :
    ∃ U, NodeFilter M V S B U ∧ Codes D Y U := by
  obtain ⟨I, hI⟩ := presents hmv D hy
  obtain ⟨U, hu, hh, -⟩ := guide_lists hmv F hs (positive hmv F hs hl hv hy)
    hI (adds_lists hmv F hs hl hv hy) (later_scheme F hs D Y) (escapes F.alg.toDomain)
    (decision_tasks F hs)
  exact ⟨U, ⟨hu.mem, hu.ultra, hu.limits, hh⟩, codes hmv F.alg.toDomain hu⟩

/-- The levels used by the pseudointersection. -/
def levels (L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun j ↦ ∃ d ∈ ZFSet.omega, ∃ l ∈ L, l = pairNat j d) ZFSet.omega

/-- The resulting set of levels is infinite. -/
theorem infinite_levels (hc : Codes D Y U) (hl : IsInfiniteSubOmega L)
    (hp : ∀ A ∈ U, AlmostSubset L A) : IsInfiniteSubOmega (levels L) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨A, ha, hh⟩ := hc.later n hn
  obtain ⟨b, hb, he⟩ := hp A ha
  obtain ⟨l, hL, hbl⟩ := hl.2 b hb
  obtain ⟨j, hj, d, hd, hpair, hnj⟩ := hh l (he l hL hbl)
  exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, d, hd, l, hL, hpair.2.2.2⟩, hnj hn⟩

/-- Every label used at a sufficiently late level is right for the given index. -/
theorem right_eventually (hc : Codes D Y U) (hp : ∀ A ∈ U, AlmostSubset L A)
    (hα : α ∈ aleph1In M) :
    ∀ᶠ j in atTop, ∀ d, letter j d ∈ L → D.Right Y α j d := by
  obtain ⟨A, ha, hh⟩ := hc.good α hα
  obtain ⟨b, hb, he⟩ := hp A ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  filter_upwards [Filter.eventually_gt_atTop b] with j hj
  intro d hd
  have hsub : zfNat.{u} j ⊆ letter j d := by
    rw [letter, pairNat_zfNat, zfNat_subset_iff]
    exact Nat.le_add_left _ _
  exact hh _ (he _ hd (hsub (zfNat_mem_iff.mpr hj))) _
    (zfNat_mem_omega j) _ (zfNat_mem_omega d) rfl

end Coding

end TopologyByExample.Forcing.Capture
