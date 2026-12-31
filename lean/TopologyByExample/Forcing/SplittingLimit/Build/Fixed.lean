/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Working

/-!
# Constant sources and designated perfect sets

The point tests use the same source for every block. In particular a newly designated
perfect set has a standing request at each of its points. Even before the point splits,
the requested whole-fibre witnesses are present by the original supply.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c H R Q K D Y r t U z n : ZFSet.{u}}

/-- A sequence of families of sets of points. -/
def series (V : Set ZFSet.{u}) [TransitiveModel V] (f : ZFSet.{u} → ZFSet.{u}) :=
  chart ZFSet.omega (powersetIn V (levels V)) f

/-- A constant sequence of available families. -/
def constant (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) :=
  series V (fun _ ↦ D)

/-- A request to use the same source at every step, for each centre in Y. -/
def fixed (V : Set ZFSet.{u}) [TransitiveModel V] (b Y D : ZFSet.{u}) :=
  pack b b Y (constant V {D})

theorem series_mem {f : ZFSet.{u} → ZFSet.{u}} (hf : Definable2 V fun n y ↦ y = f n) :
    series V f ∈ V := chart_mem omega_mem (powersetIn_mem levels_mem) hf

theorem constant_mem (hD : D ∈ V) : constant V D ∈ V := series_mem (by zfdef)

theorem fixed_mem (hb : b ∈ V) (hy : Y ∈ V) (hD : D ∈ V) : fixed V b Y D ∈ V :=
  pack_mem hb hb hy (constant_mem (singleton_mem hD))

theorem series_subset (V : Set ZFSet.{u}) [TransitiveModel V] (f : ZFSet.{u} → ZFSet.{u}) :
    series V f ⊆ books V := by unfold series chart books; exact ZFSet.sep_subset

theorem series_apply {f : ZFSet.{u} → ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (hf : f n ∈ powersetIn V (levels V)) : apply (series V f) n = f n := chart_apply hn hf

theorem constant_apply (hn : n ∈ ZFSet.omega) (hD : D ∈ powersetIn V (levels V)) :
    apply (constant V D) n = D := series_apply hn hD

theorem singleton_power {X : ZFSet.{u}} (hx : X ∈ V) (hd : D ∈ X) : {D} ∈ powersetIn V X :=
  (mem_powersetIn hx).mpr ⟨singleton_mem (trans hx hd), fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hd⟩

theorem fixed_block (hn : n ∈ ZFSet.omega) (hD : D ∈ levels V) :
    block (focus (fixed V b Y D) z) n = {D} := by
  rw [block, book_focus, fixed, book_pack, constant_apply hn (singleton_power levels_mem hD)]

theorem Frame.bound (h : Frame V a H) (hb : b ∈ insert a a)
    (hd : D ∈ V) (hs : D ⊆ apply H b) : D ∈ levels V :=
  level_of_subset (below_small h.small hb) hd (fun _ hx ↦ (h.closed _ hb).1 (hs hx))

theorem fixed_form (hb : b ∈ insert a a) (hy : Y ⊆ apply H b) (D : ZFSet.{u}) :
    Form V a H (fixed V b Y D) := by
  simp only [Form, fixed, low_pack, high_pack, pin_pack, book_pack]
  exact ⟨trivial, series_subset V _, hb, hb, fun _ h ↦ h, hy, .inl trivial⟩

theorem Grows.hits (h : Grows V a K r) (hu : U ∈ basic V a)
    (ht : Meets K (high r) (pin r) U) :
    Late fun n ↦ ∃ d ∈ block r n, Inside K (low r) d U := by
  have hg := h _ hu ht _ (zfNat_mem_omega 1)
  refine (hg.and (late_mem ZFSet.omega_zero)).mono fun _ _ h ↦ ?_
  obtain ⟨d, hd⟩ := h.1.witness (ZFSet.mem_insert _ _) h.2
  exact ⟨d, mem_good.mp hd⟩

theorem Working.fixed_hit (h : Working V a H Q R)
    (hq : fixed V b Y D ∈ Q) (hd : D ∈ levels V) (hz : z ∈ Y)
    (hu : U ∈ basic V a) (ht : Meets (apply H a) b z U) :
    ∃ d ∈ D, d ≠ z ∧ Inside (apply H a) b d U := by
  let q := fixed V b Y D
  have hv := h.valid q hq
  have hl : low q = b := low_pack
  have hh : high q = b := high_pack
  have hp : pin q = Y := pin_pack
  have hz' : z ∈ pin q := hp ▸ hz
  have hzb : z ∩ low q = z := by
    rw [hl, ← hh, cut_self (h.frame.subset hv.1.hi (hv.1.sub hz'))]
  by_cases hf : Fork (apply H a) (low q) (z ∩ low q)
  · obtain ⟨r, hr, hs⟩ := h.served q hq z hz' hf
    have hc := hs.centre_eq.trans (centre_focus.trans hzb)
    have ht' : Meets (apply H a) (high r) (pin r) U := by
      rw [hs.2.1, hs.2.2.1, high_focus, pin_focus, hh]
      exact ht
    obtain ⟨n, hn, d, hd', hi⟩ := ((h.act.grows _ hr).hits hu ht').exists
    obtain ⟨E, he, hsub⟩ := hs.2.2.2 n hn
    rw [show block (focus q z) n = {D} from fixed_block hn hd] at he
    obtain rfl := ZFSet.mem_singleton.mp he
    rw [hs.1, low_focus, hl] at hi
    exact ⟨_, hsub hd', fun he ↦ (h.act.sound _ hr).away hn hd' (he.trans hc.symm), hi⟩
  have hm := hv.stock h.frame h.act.mem h.engaged hz' hf
  have hu' := singleton_mem_finSubsetsIn (basic_mem h.frame.am) hu
  have ht' : ∀ W ∈ ({U} : ZFSet.{u}), Meets (apply H a) (high (focus q z)) (pin (focus q z)) W :=
    fun W hw ↦ by rw [ZFSet.mem_singleton.mp hw, high_focus, pin_focus, hh]; exact ht
  obtain ⟨E, he, _, hs⟩ := hm ∅ ZFSet.omega_zero ∅ (empty_mem_finSubsetsIn h.act.mem) _ hu' ht'
  rw [show block (focus q z) ∅ = {D} from fixed_block ZFSet.omega_zero hd] at he
  obtain rfl := ZFSet.mem_singleton.mp he
  have hb := low_mem (focus_mem (trans h.qm hq) (trans (pin_mem (trans h.qm hq)) hz'))
  obtain ⟨d, hd', hn, _, _, hi⟩ := hs U (ZFSet.mem_singleton.mpr rfl) _
    (empty_mem_finSubsetsIn (powersetIn_mem hb))
  rw [low_focus, hl] at hi
  rw [centre_focus, hzb] at hn
  exact ⟨_, hd', hn, hi⟩

end TopologyByExample.Forcing.SplittingLimit.Build
