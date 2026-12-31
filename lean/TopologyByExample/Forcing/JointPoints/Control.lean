/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Prune

/-!
# Refinements during the fusion

The current target and the lower bound on future requests are kept together.
Refining this pair decreases the set of centres. We can ensure that all
centres on one side lie in a specified small open set, or in every open set
from a positive part of an old promise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ T r s t b c x i U P : ZFSet.{u}}

/-- The possible pairs of target and request. -/
def controls (V : Set ZFSet.{u}) [TransitiveModel V] (I J K : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.sep (Usable V I J K) (powersetIn V K)) (requests V I J K)

/-- The target shrinks and the request increases. -/
def Refines (V : Set ZFSet.{u}) [TransitiveModel V] (I J b t : ZFSet.{u}) :=
  fst b ⊆ fst t ∧ Above V I J (snd b) (snd t)

/-- All centres are sent into the specified open set. -/
def Inside (V : Set ZFSet.{u}) [TransitiveModel V] (I J K h t U : ZFSet.{u}) :=
  ∀ x ∈ K, x ∈ centres V I J K (fst t) (snd t) → apply h x ∈ U

theorem Refines.refl : Refines V I J t t := ⟨fun _ h ↦ h, .refl⟩

theorem Refines.trans (h : Refines V I J c b) (h' : Refines V I J b t) :
    Refines V I J c t := ⟨fun _ h₀ ↦ h'.1 (h.1 h₀), h.2.trans h'.2⟩

theorem def_refines (hI : I ∈ V) (hj : J ∈ V) : Definable2 V (Refines V I J) :=
  .and (.subset' (defTerm_fst (.var 0)) (defTerm_fst (.var 1)))
    ((def_above hI hj).app (defTerm_snd (.var 0)) (defTerm_snd (.var 1)))

theorem Inside.mono (hi : Inside V I J K h t U) (hb : Refines V I J b t) :
    Inside V I J K h b U :=
  fun _ hk hx ↦ hi _ hk (centres_mono hb.1 hb.2 hx)

theorem Inside.mem (hi : Inside V I J K h t U) (hx : x ∈ centres V I J K (fst t) (snd t)) :
    apply h x ∈ U := hi _ (ZFSet.sep_subset hx) hx

namespace Context

variable (M : Context V I J θ K)
include M

theorem controls_mem : controls V I J K ∈ V :=
  prod_mem (sep_mem_of_definable M.def_usable (powersetIn_mem M.elem.1)) M.requests_mem

theorem control_pair (ht : T ∈ V) (hk : T ⊆ K) (ha : Usable V I J K T)
    (hr : Request V I J K r) : ZFSet.pair T r ∈ controls V I J K :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨(mem_powersetIn M.elem.1).mpr ⟨ht, hk⟩, ha⟩,
    M.mem_requests.mpr hr⟩

theorem unpack (ht : t ∈ controls V I J K) :
    fst t ∈ V ∧ fst t ⊆ K ∧ Usable V I J K (fst t) ∧ Request V I J K (snd t) := by
  obtain ⟨T, hT, r, hr, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨ht, ha⟩ := ZFSet.mem_sep.mp hT
  obtain ⟨ht, hk⟩ := (mem_powersetIn M.elem.1).mp ht
  rw [fst_pair, snd_pair]
  exact ⟨ht, hk, ha, M.mem_requests.mp hr⟩

theorem initial_control (H : Ideal V I J) : ∃ t, t ∈ controls V I J K := by
  obtain ⟨r, hr⟩ := M.initial_request H
  exact ⟨_, M.control_pair M.elem.1 (fun _ h ↦ h) (M.initial_usable H) hr⟩

end Context

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem def_inside : Definable2 V (Inside V I J K h) :=
  .ball' (.const S.left.1) (.imp
    ((def_centres (S.source.trans S.source.indices) (S.source.trans S.source.ideal) S.left.1).app
      (defTerm_fst (.var 1)) (defTerm_snd (.var 1)) (.var 0))
    (.mem' (.apply (.const S.map_mem) (.var 0)) (.var 2)))

theorem cut_control (ht : t ∈ controls V I J K) (hu : U ∈ V)
    (ha : Usable V I J K (cut (fst t) h U)) (hr : Request V I J K r)
    (hs : Above V I J r (snd t)) :
    ZFSet.pair (cut (fst t) h U) r ∈ controls V I J K ∧
      Refines V I J (ZFSet.pair (cut (fst t) h U) r) t := by
  have hh := S.map_mem
  obtain ⟨ht, hk, -⟩ := S.source.unpack ht
  exact ⟨S.source.control_pair (sep_mem_of_definable (by zfdef) ht)
    (fun _ h ↦ hk (ZFSet.sep_subset h)) ha hr, by
      rw [Refines, fst_pair, snd_pair]; exact ⟨ZFSet.sep_subset, hs⟩⟩

theorem control_point (H : Ideal V I J) (ht : t ∈ controls V I J K)
    (hi : i ∈ I) (hk : i ∈ L) :
    ∃ b ∈ controls V I J K, Refines V I J b t ∧
      ∃ U ∈ basis V I, SmallAt V i U ∧ Inside V I J K h b U := by
  have hv := singleton_mem_finSubsetsIn H.mem hi
  have hvk : ({i} : ZFSet) ∈ L :=
    S.target.finite_mem S.target.indices (by simp) fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hk
  obtain ⟨htV, -, ha, hr⟩ := S.source.unpack ht
  obtain ⟨x, hx⟩ := S.limit_nonempty H htV ha hv
  obtain ⟨U, hu, hxu, hs⟩ := H.small_open hi (mem_limitSet.mp hx).1
  obtain ⟨hb, hb'⟩ := S.cut_control ht ((mem_opens H.mem).mp hu).1
    (S.cut_usable H hv hvk hu hx hxu) hr .refl
  refine ⟨_, hb, hb', U, (mem_basis H.mem).mpr ⟨_, hv, hu⟩, hs, ?_⟩
  simp only [Inside, fst_pair, snd_pair]
  exact fun _ _ h ↦ (mem_cut.mp (centre_mem hr h)).2

theorem control_promise (H : Ideal V I J) (ht : t ∈ controls V I J K)
    (hp : P ∈ promises V I J) (hk : P ∈ L) :
    ∃ b ∈ controls V I J K, Refines V I J b t ∧
      ∃ B ∈ promises V I J, B ⊆ P ∧ ∀ U ∈ B, Inside V I J K h b U := by
  obtain ⟨htV, -, ha, hr⟩ := S.source.unpack ht
  obtain ⟨r, hr', G, hg, hu, B, hb, hbp, he⟩ := S.prune H htV ha hp hk
  obtain ⟨s, hs, hsr, hs'⟩ := S.source.upper_request H hr hr'
  obtain ⟨hc, hc'⟩ := S.cut_control ht (trans (basis_mem H.mem) hg) hu hs hsr
  refine ⟨_, hc, hc', B, hb, hbp, ?_⟩
  simp only [Inside, fst_pair, snd_pair]
  exact fun U hU _ _ hx ↦ he U hU (S.project_centre (centres_mono (fun _ h ↦ h) hs' hx))

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
