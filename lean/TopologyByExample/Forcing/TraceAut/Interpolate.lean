/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.TraceAut.Basic
import TopologyByExample.Forcing.TraceAut.MarkerTests
import TopologyByExample.Forcing.TraceAut.OpenTests

/-!
# Realising two countably generated ideals

Use a single binary sequence both for placing the markers of the two
orthogonal families and for assigning bits at all remaining positions.
There are at most ℵ₁ dense tests on this sequence, one for each test set
and cutoff. The resulting interpolant induces exactly the two ideals
on the given small family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

private theorem exists_markers (hc : ¬ MeagreCoveringEqAleph1In V)
    {B P Q e f : ZFSet.{u}} (hB : B ∈ V) (hs : B ⊆ subsets V)
    (hw : HasInjectionIn V B (aleph1In V)) (h0 : ∅ ∈ B)
    (hP : P ∈ V) (he : e ∈ V) (hp : Side P e) (hQ : Q ∈ V) (hf : f ∈ V) (hq : Side Q f) :
    ∃ z ∈ cantorRealsIn V, Markers z ∧ ∀ b ∈ B, ∀ m ∈ ZFSet.omega,
      Test P e Q f b m (zfNat 0) z ∧ Test Q f P e b m (zfNat 1) z := by
  let R (i z : ZFSet.{u}) := ∀ b ∈ B, ∀ m ∈ ZFSet.omega, i = ZFSet.pair b m →
    (∃ k ∈ ZFSet.omega, m ∈ k ∧ ZFSet.pair k (zfNat 1) ∈ z) ∧
    Test P e Q f b m (zfNat 0) z ∧ Test Q f P e b m (zfNat 1) z
  have hd : Definable2 V R := by
    unfold R Test Protected Early
    zfdef [definable2_almostSubset (M := V)]
  have hI := prod_mem hB omega_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hi : HasInjectionIn V (ZFSet.prod B ZFSet.omega) (aleph1In V) :=
    hasInjectionIn_trans hI (prod_mem aleph1In_mem hω) aleph1In_mem
      (hasInjectionIn_prod_map hB hω aleph1In_mem hω hw (hasInjectionIn_refl hω))
      (hasInjectionIn_infinite_ord_prod_omega aleph1In_mem isOrdinal_aleph1In omega_subset_aleph1In)
  obtain ⟨z, hz, ha⟩ := exists_passes hc hI hi hd fun i hii s hs' ↦ by
    obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hii
    have hbω := (mem_subsets.mp (hs hb)).2
    obtain ⟨t, ht, hst, hu⟩ := hp.test (V := V) hbω hm (zfNat_mem_iff.mpr zero_lt_two) Q f hs'
    obtain ⟨r, hr, htr, hv⟩ := hq.test (V := V) hbω hm (zfNat_mem_iff.mpr one_lt_two) P e ht
    obtain ⟨u, hu', hru, k, hk, hmk, h1⟩ := exists_late_marker hr hm
    refine ⟨u, hu', fun _ h ↦ hru (htr (hst h)), fun z hz huz b' _ m' _ h ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨⟨k, hk, hmk, huz h1⟩, hu z hz (fun _ h ↦ huz (hru (htr h))),
      hv z hz (fun _ h ↦ huz (hru h))⟩
  have hb (b) (h : b ∈ B) (m) (hm : m ∈ ZFSet.omega) :=
    ha _ (ZFSet.pair_mem_prod.mpr ⟨h, hm⟩) b h m hm rfl
  exact ⟨z, hz, fun m hm ↦ (hb ∅ h0 m hm).1, fun b h m hm ↦ (hb b h m hm).2⟩

/-- Large covering number of the meagre ideal gives simultaneous interpolation. -/
theorem interpolates_of_not_meagreCoveringEqAleph1In (hc : ¬ MeagreCoveringEqAleph1In V) :
    Interpolates V := by
  intro B hB hs hw P hP hPB hp hP0 hPP Q hQ hQB hq hQ0 hQQ ho
  obtain ⟨e, he, hei⟩ := hp
  obtain ⟨f, hf, hfi⟩ := hq
  have hω {x} (hx : x ∈ B) := (mem_subsets.mp (hs hx)).2
  have hp : Side P e := ⟨fun _ h ↦ hω (hPB h), hei, hP0, hPP⟩
  have hq : Side Q f := ⟨fun _ h ↦ hω (hQB h), hfi, hQ0, hQQ⟩
  obtain ⟨z, hz, hm, ht⟩ := exists_markers hc hB hs hw (hPB hP0) hP he hp hQ hf hq
  obtain ⟨hzV, hzf⟩ := mem_cantorRealsIn.mp hz
  let y := ZFSet.sep (fun n ↦ Protected P e Q f z n ∨
    ZFSet.pair n (zfNat 1) ∈ z ∧ ¬ Protected Q f P e z n) ZFSet.omega
  have hy : y ∈ V := sep_mem_of_definable (by unfold Protected Early; zfdef) omega_mem
  refine ⟨y, mem_subsets.mpr ⟨hy, ZFSet.sep_subset⟩, fun b hb ↦ ⟨⟨?_, ?_⟩, ?_, ?_⟩⟩
  · rintro ⟨m, hm, h⟩
    rcases (ht _ hb _ hm).1 with ha | ⟨n, hn, hmn, h0, hno⟩
    · exact ha
    rcases (ZFSet.mem_sep.mp (h _ hn hmn)).2 with hh | ⟨h1, -⟩
    · exact (hno hh).elim
    · exact (zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hzf).2 _ _ _ h0 h1)).elim
  · rintro ⟨p, h, ha⟩
    obtain ⟨m, hmw, hn⟩ := hp.protects hq hm h (ho _ h)
    exact ha.trans ⟨m, hmw, fun n hh hmn ↦
      ZFSet.mem_sep.mpr ⟨hp.sub _ h hh, .inl (hn _ hh hmn)⟩⟩ (hω hb)
  · rintro ⟨m, hm, h⟩
    rcases (ht _ hb _ hm).2 with ha | ⟨n, hn, hmn, h1, hno⟩
    · exact ha
    exact ((ZFSet.mem_sdiff.mp (h _ hn hmn)).2 (ZFSet.mem_sep.mpr
      ⟨hω hb hn, .inr ⟨h1, hno⟩⟩)).elim
  · rintro ⟨q, h, ha⟩
    have ho' (p) (h' : p ∈ P) : AlmostSubset q (ZFSet.omega \ p) := by
      obtain ⟨m, hmw, hno⟩ := ho p h' q h
      exact ⟨m, hmw, fun n hh hmn ↦ ZFSet.mem_sdiff.mpr
        ⟨hq.sub _ h hh, fun hnp ↦ (ZFSet.mem_sdiff.mp (hno _ hnp hmn)).2 hh⟩⟩
    obtain ⟨m, hmw, hn⟩ := hq.protects hp hm h ho'
    refine ha.trans ⟨m, hmw, fun n hh hmn ↦ ZFSet.mem_sdiff.mpr ⟨hq.sub _ h hh, fun hy ↦ ?_⟩⟩
      (hω hb)
    have hn' := hn _ hh hmn
    exact (ZFSet.mem_sep.mp hy).2.elim (hn'.excludes (hq.sub _ h hh)) fun h' ↦ h'.2 hn'

end TopologyByExample.Forcing.TraceAut
