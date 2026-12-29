/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Search.Basic
import TopologyByExample.Forcing.Definability.Choice

/-!
# Equivalence of runs and coded paths

For each run there is a path with precisely its output table, and every path is obtained
this way. The selection and accumulation instructions therefore apply directly to searches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Search

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Search V} {H J T a e f r : ZFSet.{u}}

section Coding

variable (he : e ∈ V) (hinj : IsInjection (ZFSet.prod ZFSet.omega D.states) ZFSet.omega e)

include hinj

private theorem same_table (h : D.Run f) (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega r)
    (hr : ∀ n ∈ ZFSet.omega, D.Tag e n (apply f n) (apply r n)) :
    D.table a f = output a (D.code e a) r := by
  ext t
  rw [mem_table, mem_output]
  refine and_congr_right fun ht ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
  rw [mem_contributes, and_iff_right (apply_mem_codomain hf hn), and_iff_right ht]
  refine ⟨fun h' ↦ ⟨n, hn, _, h.state hn, hr _ hn, h'⟩, ?_⟩
  rintro ⟨m, hm, x, hx, htag, hb⟩
  rw [((hr n hn).unique hinj hn (h.state hn) hm hx htag).2]
  exact hb

include he

private theorem encode (h : D.Run f) :
    ∃ r ∈ paths V (D.code e a), D.table a f = output a (D.code e a) r := by
  have hf := h.mem
  have hd : Definable2 V fun n i ↦ D.Tag e n (apply f n) i := by zfdef [D.definable_tag he]
  have hw := omega_mem (M := V)
  obtain ⟨r, hr, hrf, ht⟩ := exists_selector_of_definable hw hw hd fun n hn ↦ by
    by_cases h0 : n = ∅
    · exact ⟨_, ZFSet.omega_zero, Or.inl ⟨h0, h0 ▸ h.first, rfl⟩⟩
    exact ⟨_, ZFSet.omega_succ
      (apply_mem_codomain hinj.1 (ZFSet.pair_mem_prod.mpr ⟨hn, h.state hn⟩)), Or.inr ⟨h0, rfl⟩⟩
  refine ⟨_, mem_paths.mpr ⟨(mem_funsIn hw hw).mpr ⟨hr, hrf⟩, ?_, ?_⟩,
    same_table hinj h hrf ht⟩
  · exact ((ht ∅ ZFSet.omega_zero).resolve_right (fun h ↦ h.1 rfl)).2.2
  · intro n hn
    have hs := ZFSet.omega_succ hn
    exact (D.mem_edge).mpr ⟨apply_mem_codomain hrf hn, apply_mem_codomain hrf hs,
      n, hn, _, h.state hn, _, h.state hs, ht _ hn, ht _ hs, h.step _ hn⟩

private theorem decode (h : r ∈ paths V (D.code e a)) :
    ∃ f, D.Run f ∧ D.table a f = output a (D.code e a) r := by
  obtain ⟨hr, h0, hstep⟩ := mem_paths.mp h
  have hw := omega_mem (M := V)
  obtain ⟨hr, hrf⟩ := (mem_funsIn hw hw).mp hr
  have hi : D.Tag e ∅ D.start (apply r ∅) := .inl ⟨rfl, rfl, h0⟩
  have hs (n x) (hn : n ∈ ZFSet.omega) (hx : x ∈ D.states)
      (ht : D.Tag e n x (apply r n)) :
      ∃ y ∈ D.states, D.Tag e (insert n n) y (apply r (insert n n)) ∧ D.next n x y := by
    obtain ⟨_, _, m, hm, x', hx', y, hy, hu, hv, hnext⟩ := D.mem_edge.mp (hstep n hn)
    obtain ⟨rfl, rfl⟩ := ht.unique hinj hn hx hm hx' hu
    exact ⟨y, hy, hv, hnext⟩
  have htag : ∀ n ∈ ZFSet.omega, ∃ x ∈ D.states, D.Tag e n x (apply r n) := by
    rw [forall_mem_omega]
    intro n
    induction n with
    | zero => exact ⟨D.start, D.first, hi⟩
    | succ n ih =>
      obtain ⟨x, hx, ht⟩ := ih
      obtain ⟨y, hy, ht', _⟩ := hs _ _ (zfNat_mem_omega n) hx ht
      exact ⟨y, hy, ht'⟩
  have hd : Definable2 V fun n x ↦ D.Tag e n x (apply r n) := by zfdef [D.definable_tag he]
  obtain ⟨f, hf, hff, ht⟩ := exists_selector_of_definable hw D.mem hd htag
  have hf' := fun {n} (hn : n ∈ ZFSet.omega) ↦ apply_mem_codomain hff hn
  have hrun : D.Run f := by
    refine ⟨hf, hff, ((ht _ ZFSet.omega_zero).unique hinj ZFSet.omega_zero (hf' ZFSet.omega_zero)
      ZFSet.omega_zero D.first hi).2, ?_⟩
    intro n hn
    obtain ⟨y, hy, hv, hn'⟩ := hs _ _ hn (hf' hn) (ht _ hn)
    have hsn := ZFSet.omega_succ hn
    rwa [((ht _ hsn).unique hinj hsn (hf' hsn) hsn hy hv).2]
  exact ⟨_, hrun, same_table hinj hrun hrf ht⟩

end Coding

theorem select (D : Search V) (hi : Instructions V T H J) (ha : a ∈ aleph1In V)
    (ho : ZFSet.omega ⊆ a)
    (h : ∀ b ∈ aleph1In V, a ⊆ b → ∀ Z W, Exclusions V H a Z W →
      ∃ f, D.Run f ∧ Ready V H J a b (D.table a f) Z W) :
    ∃ f, D.Run f ∧ Answer V H J a (D.table a f) := by
  obtain ⟨e, he, hinj⟩ := isCountableIn_prod omega_mem D.mem isCountableIn_omega D.count
  obtain ⟨b, hb, hab, Z, W, hzw, hs⟩ :=
    hi.select a ha ho _ (D.mem_code he (trans aleph1In_mem ha))
  obtain ⟨f, hf, hf'⟩ := h b hb hab Z W hzw
  obtain ⟨r, hr, heq⟩ := encode (a := a) he hinj hf
  obtain ⟨r', hr', h'⟩ := hs ⟨r, hr, heq ▸ hf'⟩
  obtain ⟨f', hf'', heq'⟩ := decode he hinj hr'
  exact ⟨_, hf'', heq'.symm ▸ h'⟩

theorem avoid (D : Search V) (hi : Instructions V T H J) (ha : a ∈ aleph1In V)
    (ho : ZFSet.omega ⊆ a)
    (h : ∀ Z ∈ V, IsCountableIn V Z → ∃ f, D.Run f ∧ Avoids H a (D.table a f) Z) :
    ∃ f, D.Run f ∧ Accumulates V H a (D.table a f) := by
  obtain ⟨e, he, hinj⟩ := isCountableIn_prod omega_mem D.mem isCountableIn_omega D.count
  obtain ⟨Z, hz, hc, hs⟩ := hi.avoid a ha ho _ (D.mem_code he (trans aleph1In_mem ha))
  obtain ⟨f, hf, hf'⟩ := h Z hz hc
  obtain ⟨r, hr, heq⟩ := encode (a := a) he hinj hf
  obtain ⟨r', hr', h'⟩ := hs ⟨r, hr, heq ▸ hf'⟩
  obtain ⟨f', hf'', heq'⟩ := decode he hinj hr'
  exact ⟨_, hf'', heq'.symm ▸ h'⟩

end TopologyByExample.Forcing.SplittingLimit.Search
