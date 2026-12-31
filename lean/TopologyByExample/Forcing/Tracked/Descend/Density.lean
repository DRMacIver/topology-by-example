/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Descend.Tests
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# A dense alternative for vertical sections

If all refinements admit a witness, construct a decreasing sequence
using such witnesses at each step. A countable bound on their heights
gives a terminal point whose vertical section can be used to take a
lower bound. The lower bound inherits all the positive decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Descend

open TransitiveModel FarRelationRows CompactPoints

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {R k z p a D q f : ZFSet.{u}}

private theorem exists_chain (hT : T.Internal V) (S : PointList V R k)
    (hz : z ∈ V) (hp : p ∈ V) (hD : D ∈ V) (hq : q ∈ closers V (aleph1In V) R k z)
    (h : ∀ r ∈ closers V (aleph1In V) R k z, CloserLe V R k r q →
      Extendible V T R k z p D r) :
    ∃ f ∈ V, apply f ∅ = q ∧
      (∀ n ∈ ZFSet.omega, apply f n ∈ closers V (aleph1In V) R k z) ∧
      (∀ m ∈ ZFSet.omega, ∀ n ∈ m, CloserLe V R k (apply f m) (apply f n)) ∧
      ∃ c ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∃ b ∈ c,
        Witness V T R k z p D (apply f n) (apply f (insert n n)) b := by
  have hw := aleph1In_mem (M := V)
  have hC := S.closers_mem hz
  have hqV := trans hC hq
  have hd := definable_witness hT S hz hp hD
  let J := ZFSet.sep (fun r ↦ CloserLe V R k r q) (closers V (aleph1In V) R k z)
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef [S.definable_condLe]) hC
  have hJq : q ∈ J := ZFSet.mem_sep.mpr ⟨hq, S.condLe_refl ((mem_closers hw).mp hq).2.1⟩
  obtain ⟨f, hf, hff, h0, hstep⟩ := exists_sequence_of_definable hJ hJq
    (R := fun _ r s ↦ CloserLe V R k s r ∧ ∃ b ∈ aleph1In V, Witness V T R k z p D r s b)
    (by zfdef [S.definable_condLe, hd]) fun _ _ r hr ↦ by
      obtain ⟨hr, hl⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨s, hs, hsr, hh⟩ := h r hr hl
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, S.condLe_trans ((mem_closers hw).mp hr).2.1 hsr hl⟩,
        hsr, hh⟩
  have hm (n) (hn : n ∈ ZFSet.omega) := (ZFSet.mem_sep.mp (apply_mem_codomain hff hn)).1
  refine ⟨f, hf, h0, hm, ?_, exists_countable_bound omega_mem isCountableIn_omega
    (R := fun n b ↦ Witness V T R k z p D (apply f n) (apply f (insert n n)) b)
      (by zfdef [hd]) (fun n hn ↦ (hstep n hn).2)⟩
  intro m hm'
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm'
  clear hm'
  induction i with
  | zero => exact fun _ hn ↦ (ZFSet.notMem_empty _ hn).elim
  | succ i ih =>
    intro n hn
    have hi := zfNat_mem_omega.{u} i
    have hl := (hstep _ hi).1
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact hl
    exact S.condLe_trans ((mem_closers hw).mp (hm _ hi)).2.1 hl (ih _ hn)

theorem dense (hT : T.Good V) (S : PointList V R k) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) (hF : NoFree V R) (hp : p ∈ T.R) (ha : a ∈ aleph1In V)
    (hD : D ∈ V) (hDm : ∀ u r s, ZFSet.pair u r ∈ D → (descend S hz hzu).Le s r →
      ZFSet.pair u s ∈ D) (hq : q ∈ (descend S hz hzu).P) :
    ∃ s ∈ (descend S hz hzu).P, (descend S hz hzu).Le s q ∧
      (¬ Extendible V T R k z p D s ∨ Section V T R k p a D s) := by
  by_cases h : ∀ r ∈ closers V (aleph1In V) R k z, CloserLe V R k r q →
      Extendible V T R k z p D r
  swap
  · push Not at h
    obtain ⟨r, hr, hrq, hn⟩ := h
    exact ⟨r, hr, (descend_le S hz hzu).mpr ⟨hr, hq, hrq⟩, .inl hn⟩
  obtain ⟨f, hf, h0, hm, hfa, c, hc, hh⟩ := exists_chain hT.toInternal S hz
    (trans hT.r_mem hp) hD hq h
  have hs (n) (hn : n ∈ ZFSet.omega) := ((mem_closers aleph1In_mem).mp (hm n hn)).2.1
  obtain ⟨i, hi, hai, hci⟩ := exists_mem_aleph1In_above ha hc
  obtain ⟨x, hx, hat⟩ := hT.at_nonempty _ hp i hi
  have hX := prod_mem hT.x_mem aleph1In_mem
  have hw := omega_mem (M := V)
  let E := ZFSet.sep (fun u ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair u (apply f n) ∈ D)
    (ZFSet.prod T.X (aleph1In V))
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hX
  have he (n) (hn : n ∈ ZFSet.omega) : Approaches V T R k z E x (apply f n) := by
    obtain ⟨b, hb, B, hB, hd, he⟩ := hh n hn
    have hbi := (isOrdinal_aleph1In.mem hi).isTransitive.mem_trans hb hci
    intro U hU hxU W hW ha
    obtain ⟨η, hη, had, hηW, y, hy, hyU, hB'⟩ := he x hx
      (hT.at_mono hbi hat) U hU hxU W hW ha
    exact ⟨η, hη, had, hηW, y, hy, hyU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hη⟩,
      _, ZFSet.omega_succ hn, hd _ hB'⟩⟩
  obtain ⟨s, hs', hle, hsec⟩ := exists_lower S hT hx hz hzu hF hE hf hs hfa he
  have hsle (n) (hn : n ∈ ZFSet.omega) : (descend S hz hzu).Le s (apply f n) :=
    (descend_le S hz hzu).mpr ⟨hs', hm n hn, hle n hn⟩
  refine ⟨s, hs', h0 ▸ hsle _ ZFSet.omega_zero, .inr ⟨x, hx, hT.at_mono hai hat,
    E, (mem_powersetIn hX).mpr ⟨hE, ZFSet.sep_subset⟩, ?_, hsec⟩⟩
  intro u hu
  obtain ⟨_, n, hn, hd⟩ := ZFSet.mem_sep.mp hu
  exact hDm _ _ _ hd (hsle n hn)

end TopologyByExample.Forcing.Tracked.Descend
