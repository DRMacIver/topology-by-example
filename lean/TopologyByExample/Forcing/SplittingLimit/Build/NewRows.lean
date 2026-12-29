/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Rounds

/-!
# The rows obtained by activation

Read the blocks of each request from the simultaneous recursion. The finite tests
eventually include every clopen, giving convergence at the lower rank and growth at
the current level. The finite-history condition keeps distinct blocks disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t u n m d f A E : ZFSet.{u}}

/-- A function graph cut out of a bounded product. -/
def chart (A B : ZFSet.{u}) (g : ZFSet.{u} → ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ snd p = g (fst p)) (ZFSet.prod A B)

theorem chart_mem {B : ZFSet.{u}} {g : ZFSet.{u} → ZFSet.{u}} (ha : A ∈ V)
    (hb : B ∈ V) (hg : Definable2 V fun x y ↦ y = g x) : chart A B g ∈ V :=
  sep_mem_of_definable (P := fun p ↦ snd p = g (fst p))
    (hg.app (defTerm_fst (.var 0)) (defTerm_snd (.var 0))) (prod_mem ha hb)

theorem chart_apply {B : ZFSet.{u}} {g : ZFSet.{u} → ZFSet.{u}} (hn : n ∈ A)
    (hg : g n ∈ B) : apply (chart A B g) n = g n := by
  have he {x y} (h : ZFSet.pair x y ∈ chart A B g) : y = g x := by
    simpa only [fst_pair, snd_pair] using (ZFSet.mem_sep.mp h).2
  have hf : IsFunction (chart A B g) := by
    refine ⟨fun p hp ↦ ?_, fun _ _ _ h₁ h₂ ↦ (he h₁).trans (he h₂).symm⟩
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
    exact ⟨_, _, rfl⟩
  exact apply_eq_of_mem hf (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hg⟩, by rw [fst_pair, snd_pair]⟩)

namespace Plan

variable {B : Plan V}

/-- The record produced for a single request. -/
def newRow (B : Plan V) (f t : ZFSet.{u}) :=
  pack (low t) (high t) (pin t) (chart ZFSet.omega (pool V B.a) (B.read f t))

@[simp] theorem low_new : low (B.newRow f t) = low t := low_pack

@[simp] theorem high_new : high (B.newRow f t) = high t := high_pack

@[simp] theorem pin_new : pin (B.newRow f t) = pin t := pin_pack

@[simp] theorem centre_new : centre (B.newRow f t) = centre t := centre_pack

theorem new_mem (B : Plan V) (hf : f ∈ V) (ht : t ∈ V) : B.newRow f t ∈ V := by
  have he := B.em
  refine pack_mem (low_mem ht) (high_mem ht) (pin_mem ht)
    (chart_mem omega_mem (pool_mem B.am) ?_)
  unfold read entry
  zfdef

theorem new_definable (B : Plan V) (hf : f ∈ V) : Definable2 V fun t y ↦ y = B.newRow f t := by
  have he := B.em
  have hp := pool_mem B.am
  unfold newRow chart read entry
  zfdef

namespace Run

variable (h : B.Run f)

include h

theorem read_pool (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) :
    B.read f t n ∈ pool V (low t) := by
  obtain ⟨_, hh, _⟩ := h.2 t ht n hn
  exact hh.1

theorem read_free (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) (hd : d ∈ B.read f t n) :
    Free t (window B.R B.g n) d := by
  obtain ⟨_, hh, _⟩ := h.2 t ht n hn
  exact (Batch.fits hh hd).2.1

theorem read_before (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega)
    (hu : u ∈ B.T) (hm : m ∈ ZFSet.omega) (hle : B.time u m ∈ B.time t n)
    {x y} (hx : x ∈ B.read f t n) (hy : y ∈ B.read f u m) :
    y ∩ low t ≠ x ∧ (low u ⊆ low t → y ≠ centre t ∩ low u → x ∩ low u ≠ y) := by
  obtain ⟨A, hh, hh'⟩ := h.2 t ht n hn
  have hd := (Batch.fits hh hx).2.2.1 _ (hh' u hu m hm hle)
  rw [snd_pair, sourceOf, fst_pair, fst_pair] at hd
  exact hd _ hy

theorem read_below (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) (hd : d ∈ B.read f t n) :
    d ⊆ low t := by
  have hm := low_mem (trans B.tm ht)
  exact ((mem_powersetIn hm).mp (subset_of_mem_finSubsetsIn (powersetIn_mem hm)
    (h.read_pool ht hn) hd)).2

theorem unique (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hd : d ∈ B.read f t n) (hd' : d ∈ B.read f t m) : n = m := by
  rcases (isOrdinal_omega.mem (B.time_omega ht hn)).mem_trichotomous
    (isOrdinal_omega.mem (B.time_omega ht hm)) with hl | he | hg
  · exact ((h.read_before ht hm ht hn hl hd' hd).1 (cut_self (h.read_below ht hn hd))).elim
  · exact (B.time_eq ht hn ht hm he).2
  exact ((h.read_before ht hn ht hm hg hd hd').1 (cut_self (h.read_below ht hm hd'))).elim

theorem block_eq (ht : t ∈ B.T) (hn : n ∈ ZFSet.omega) :
    block (B.newRow f t) n = B.read f t n := by
  rw [newRow, block_pack]
  exact chart_apply hn (pool_mono (low_mem (trans B.tm ht)) B.am (B.target t ht).sub
    (h.read_pool ht hn))

theorem supplies (ht : t ∈ B.T) : Supplies (B.newRow f t) t := by
  refine ⟨low_new, high_new, pin_new, fun n hn ↦ ?_⟩
  obtain ⟨A, hh, -⟩ := h.2 t ht n hn
  rw [h.block_eq ht hn]
  exact Batch.taken hh

theorem sound (ht : t ∈ B.T) : Sound V B.a (B.newRow f t) := by
  have hs := B.target t ht
  simp only [Sound, low_new, high_new, pin_new, centre_new]
  refine ⟨hs.1, hs.le, hs.top, hs.2.2.2, fun n hn ↦ ?_, fun n hn m hm ↦ ?_, fun U hu hh ↦ ?_⟩
  · rw [h.block_eq ht hn]
    obtain ⟨_, he, _⟩ := h.2 t ht n hn
    exact ⟨h.read_pool ht hn, fun hd ↦ (Batch.fits he hd).1 rfl⟩
  · rw [h.block_eq ht hn, h.block_eq ht hm]
    exact fun _ ↦ h.unique ht hn hm
  have hu' := basic_mono (low_mem (trans B.tm ht)) B.am hs.sub hu
  refine (late_window B.il hu').mono fun n hn hw ↦ ?_
  rw [h.block_eq ht hn]
  obtain ⟨_, he, _⟩ := h.2 t ht n hn
  exact fun _ hd ↦ (Batch.fits he hd).2.2.2.2 _ hw hu hh

theorem grows (ht : t ∈ B.T) : Grows V B.a B.K (B.newRow f t) := by
  intro U hu he k hk
  rw [high_new, pin_new] at he
  refine ((late_window B.il hu).and (late_subset hk)).mono fun n hn h' ↦ ?_
  obtain ⟨_, hh, _⟩ := h.2 t ht n hn
  have hw := Batch.use hh h'.1 he
  have hm := B.new_mem h.1 (trans B.tm ht)
  have hv := good_mem B.km hm (trans (basic_mem B.am) hu) hn
  have hf := (h.sound ht).good_finite (K := B.K) (U := U) hm hn
  apply (many_iff hk hn hv hf).mpr
  refine (Nat.mul_le_mul_right _ (num_le h'.2 (omega_fin hn))).trans
    ((many_iff hn hn hv hf).mp ?_)
  rw [good, low_new, h.block_eq ht hn]
  exact hw

end Run

end Plan

end TopologyByExample.Forcing.SplittingLimit.Build
