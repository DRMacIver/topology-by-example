/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Service
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Ground tables on dense cones

Encode a simultaneous set of offers on any fixed cone by a single
ground table of finite packets. The table works for all names of
a condition and one of its promises in the inner model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {C F H K N R T U Z : ZFSet.{u}}
  {a b e f g i p q u v x θ θ' τ σ ζ π : ZFSet.{u}}
  {G : Set ZFSet.{u}}

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- The stage conditions of the inner model. -/
abbrev poolSet (hg : Suits P K N g G) := (S.order hg).P ∩ genericSubmodel P K G

/-- This is a pool at the ground height. -/
theorem inner_pool (hg : Suits P K N g G) :
    Pool (S.pat hg) (S.labels hg) (genericSubmodel P K G) (S.poolSet hg)
      (Model.height M.carrier K) := by
  rw [← S.height hg]
  exact pool (S.pat hg) (S.sound _ hg.generic).mem (S.model hg)

/-- A table works for all pairs in the lifted model. -/
abbrev works (hg : Suits P K N g G) (e H q : ZFSet.{u}) :=
  Serves (S.pat hg).P (S.pat hg).le (S.order hg).P (fins (world hg)) (codes P K)
    (Model.height M.carrier K) e H q

variable (hg : Suits P K N g G)
include hg

/-- Choose codes for the values of an internal table. -/
theorem choice (he : Evaluates P K G e) (hev : e ∈ world hg)
    (hf : f ∈ world hg)
    (hh : ∀ p ∈ S.poolSet hg, ∀ Z ∈ genericSubmodel P K G, Holds p Z →
      ∃ b ∈ codes P K, Ev G b (apply f (ZFSet.pair p Z))) :
    ∃ H ∈ tablesIn M.carrier K, IsFunction H ∧
      ∀ σ p, ZFSet.pair σ p ∈ e → ∀ ζ Z, ZFSet.pair ζ Z ∈ e → p ∈ (S.order hg).P →
        Holds p Z → ∃ b ∈ codes P K, ZFSet.pair (ZFSet.pair σ ζ) b ∈ H ∧
          EvR e b (apply f (ZFSet.pair p Z)) := by
  let R i b := ∀ σ ∈ names P K, ∀ ζ ∈ names P K, i = ZFSet.pair σ ζ →
    ∀ p ∈ (S.order hg).P, ∀ Z ∈ genericSubmodel P K G, ZFSet.pair σ p ∈ e →
      ZFSet.pair ζ Z ∈ e → Holds p Z → EvR e b (apply f (ZFSet.pair p Z))
  have hfix := S.quiet _ hg.generic
  have hn := S.outer.model.trans S.name_set
  have hk := S.inner.model.elem.1
  have hnv := hfix.sub hn
  have hp := (S.order hg).P_mem
  have hm := (S.model hg).elem.1
  have hd : Definable2 (world hg) R := by
    unfold R
    zfdef [def_holds, def_evr]
  have hex (i) (_ : i ∈ K) : ∃ b ∈ codes P K, R i b := by
    by_cases h : ∃ σ ∈ names P K, ∃ ζ ∈ names P K, i = ZFSet.pair σ ζ ∧
        val G σ ∈ (S.order hg).P ∧ Holds (val G σ) (val G ζ)
    · obtain ⟨σ, hσ, ζ, hζ, rfl, hp, hz⟩ := h
      obtain ⟨b, hb, hv⟩ := hh _ (ZFSet.mem_inter.mpr ⟨hp, value hg hσ⟩) _ (value hg hζ) hz
      refine ⟨_, hb, fun τ _ π _ h p _ Z _ hτ hπ _ ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [← (he.pair.mp hτ).2, ← (he.pair.mp hπ).2]
      exact (S.eval_iff he hb).mpr hv
    refine ⟨∅, (mem_finSubsetsIn_iff (prod_mem hn binPairs_mem)).mpr
      ⟨ZFSet.empty_subset _, by simp⟩, fun σ hσ ζ hζ hi p hp Z _ hτ hπ hz ↦ ?_⟩
    exact (h ⟨_, hσ, _, hζ, hi, by rw [(he.pair.mp hτ).2]; exact hp,
      by rw [(he.pair.mp hτ).2, (he.pair.mp hπ).2]; exact hz⟩).elim
  obtain ⟨H, hv, hff, hu⟩ := exists_selector_of_definable (hfix.sub hk)
    (hfix.sub (S.outer.model.trans S.codes_mem)) hd hex
  refine ⟨_, old_table hfix hk S.inner.model.elem.2.1 hn hv hff, isFunction_of_isFunc hff,
    fun σ p hσ ζ Z hζ hp hz ↦ ?_⟩
  obtain ⟨hτ, -⟩ := he.pair.mp hσ
  obtain ⟨hπ, he'⟩ := he.pair.mp hζ
  have hi := S.inner.model.pair (mem_names.mp hτ).1 (mem_names.mp hπ).1
  exact ⟨_, apply_mem_codomain hff hi, pair_apply_mem_of_isFunc hff hi,
    hu _ hi _ hτ _ hπ rfl _ hp _ (he' ▸ value hg hπ) hσ hζ hz⟩

/-- Enough pattern conditions admit a working ground table. -/
theorem works_dense (he : Evaluates P K G e) (hev : e ∈ world hg)
    (hq : q ∈ (S.pat hg).P) :
    ∃ u ∈ (S.pat hg).P, (S.pat hg).Le u q ∧ ∃ H ∈ tablesIn M.carrier K, S.works hg e H u := by
  have hk := S.inner_pool hg
  obtain ⟨U, h⟩ := hk.offers (S.sound _ hg.generic) (S.fixed _ hg.generic)
  obtain ⟨u, hu, huq, f, hf, hh⟩ := h.cone hk hq
  have hs : ∀ p ∈ S.poolSet hg, ∀ Z ∈ genericSubmodel P K G, Holds p Z →
      apply f (ZFSet.pair p Z) ∈ fins (world hg) ∧
      ∀ T x, ZFSet.pair T x ∈ apply f (ZFSet.pair p Z) → T ∈ genericSubmodel P K G := by
    intro p hp Z hz hz'
    obtain ⟨v, -, -, hv⟩ := hh p hp Z hz hz' u hu ((S.pat hg).le_refl u hu)
    obtain ⟨a, F, rfl⟩ := unpack (hk.sub hp)
    have hZ := holds_pack.mp hz'
    have hc := ((pack_mem hk.family).mp (hk.sub hp)).promise hZ
    exact ⟨(hc.parts hv).2.2, fun _ _ h ↦ hk.target hp hZ hv h⟩
  obtain ⟨H, hH, hfun, hh'⟩ := S.choice hg he hev (trans h.mem hf) fun p hp Z hz hZ ↦
    S.encode hg (hs p hp Z hz hZ).1 (hs p hp Z hz hZ).2
  refine ⟨_, hu, huq, _, hH, hfun, fun σ p hσ ζ Z hζ hp hZ ↦ ?_⟩
  obtain ⟨b, hb, hpair, he'⟩ := hh' _ _ hσ _ _ hζ hp hZ
  have hp' := ZFSet.mem_inter.mpr ⟨hp, (he.pair.mp hσ).2 ▸ value hg (he.pair.mp hσ).1⟩
  have hz := (he.pair.mp hζ).2 ▸ value hg (he.pair.mp hζ).1
  exact ⟨_, hb, hpair, _, (hs _ hp' _ hz hZ).1, he',
    (h.valid _ hf _ hp' _ hz hZ).2, hh _ hp' _ hz hZ⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
