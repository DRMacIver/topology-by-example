/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QFilter
public import TopologyByExample.Forcing.CreatureTower.QSet

/-!
# A Q-set coding step

The range of the generic branch is a pseudointersection. Take the
points selected by any label appearing in that range. At almost all
levels where a label appears, all such labels agree at the value of
a given function and give the requested bit there.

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
open ProperIteration PartitionForcing.Different

/-- A pseudointersection of the coding filter splits the indexed graphs. -/
theorem splits (hmv : M ⊆ V) (hc : Codes D Y U) (hL : L ∈ V)
    (hl : IsInfiniteSubOmega L) (hp : ∀ A ∈ U, AlmostSubset L A) :
    ∃ Δ ∈ V, ∃ T ∈ V, SplitsAlong T (aleph1In M) D.x Δ Y := by
  have hω := omega_mem (M := V)
  have h1 := hmv (aleph1In_mem (M := M))
  have hE := hmv D.E_mem
  have hx := hmv D.family.mem
  have ht : levels L ∈ V := sep_mem_of_definable (by zfdef [definable3_pairNat]) hω
  let P (j x : ZFSet.{u}) := ∃ α ∈ aleph1In M, ZFSet.pair α (ZFSet.pair j x) ∈ D.x ∧
    ∃ d ∈ ZFSet.omega, (∃ l ∈ L, l = pairNat j d) ∧ ZFSet.pair (ZFSet.pair α j) d ∈ D.E
  have hP : Definable2 V P := by unfold P; zfdef [definable3_pairNat]
  refine ⟨_, pairSep_mem hP hω hω, _, ht, infinite_levels hc hl hp, fun α hα ↦ ?_⟩
  filter_upwards [right_eventually hc hp hα] with j hj
  intro hjT x hx
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, α', hα', hx', d, hd, ⟨l, hl, rfl⟩, hE⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    refine (hj d hl).mp ((D.mem_E _ _ _).mpr ?_)
    obtain ⟨b, hb, hbN, hr⟩ := (D.mem_E _ _ _).mp hE
    have he := ((pair_mem_x hα').mp hx').trans ((pair_mem_x hα').mp hb).symm
    exact ⟨b, he ▸ hx, hbN, hr⟩
  · intro h
    obtain ⟨-, d, hd, l, hl, rfl⟩ := ZFSet.mem_sep.mp hjT
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    exact ⟨zfNat_mem_omega _, (pair_mem_x hα).mp hx ▸ zfNat_mem_omega _, α, hα, hx, _,
      zfNat_mem_omega d, ⟨_, hl, rfl⟩, (hj d hl).mpr h⟩

/-- The graph family yields a Q-set if the iteration supplies pseudointersections for
every set of indices. -/
theorem qset (hmv : M ⊆ V) (h1 : aleph1In V = aleph1In M) (D : Params M)
    (hc : ∀ Y ∈ V, Y ⊆ aleph1In M → ∃ U, Codes D Y U ∧ ∃ L ∈ V,
      IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) : ExistsQSetIn V := by
  have hf : IsFamily V Num.P D.x := by
    refine ⟨hmv D.family.mem, ?_, ?_, ?_⟩ <;> rw [h1]
    exacts [D.family.sub, D.family.val, D.family.diff]
  apply existsQSetIn_of_splitsAlong hf
  rw [h1]
  intro Y hY hYs
  obtain ⟨U, hu, L, hL, hl, hp⟩ := hc Y hY hYs
  exact splits hmv hu hL hl hp

/-- The coding forcing and its one-step preservation properties. -/
theorem coding_step {N : CTM.{u}} (hmn : M ⊆ N.carrier) (F : Frame N.carrier S X B)
    (hs : Stored N.carrier S B) (hl : Localizes M N.carrier S B)
    (hv : D.Valid N.carrier) (hy : Y ∈ N.carrier) :
    ∃ U, ∃ hu : NodeFilter M N.carrier S B U, let Q := CaptureFan.poset hu.mem hu.ultra
      IsSigmaCentredIn N.carrier Q ∧ AddsDominating N Q ∧ AddsUnsplit N Q ∧
      PreservesSouslin N Q ∧ ∀ G, ∀ hG : IsGeneric Q G,
        LocalizesIn (widths M) (Bound M) N.carrier (N.extend Q hG).carrier ∧
        ∃ Δ ∈ (N.extend Q hG).carrier, ∃ T ∈ (N.extend Q hG).carrier,
          SplitsAlong T (aleph1In M) D.x Δ Y := by
  obtain ⟨U, hu, hc⟩ := node_coding hmn F hs hl hv hy
  refine ⟨U, hu, CaptureFan.isSigmaCentred hu.mem hu.ultra, CaptureFan.addsDominating _ _,
    CaptureFan.addsUnsplit _ _, CaptureFan.preservesSouslin _ _, ?_⟩
  intro G hG
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine ⟨CaptureFan.localizesIn _ _ hmn (hu.lists.hasLists hmn F.alg hs hu.ultra) hG, ?_⟩
  exact splits (hmn.trans hsub) hc (ran_mem (mem_omegaFunsIn.mp (CaptureFan.branch_mem hG)).1)
    (CaptureFan.System.infinite_range hG) (fun _ ha ↦ CaptureFan.almostSubset hG ha)

end Coding

end TopologyByExample.Forcing.Capture
