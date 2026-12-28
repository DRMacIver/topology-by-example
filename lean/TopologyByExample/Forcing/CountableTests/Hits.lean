/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.CountableTests.Transfer
public import TopologyByExample.Forcing.PsiCohen.Matrix
import all TopologyByExample.Forcing.PsiCohen.Hit

/-!
# Meeting the test real on an omitted row

Take a row whose petal misses the support of the test real. It
suffices to produce hits on other rows which realise a copy of
each generic condition through the reference row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {F H J R S a j k : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Arbitrarily high simultaneous hits transfer to an omitted row. -/
theorem transfer_hits (h : Twins M ZFSet.omega F J R S) (hG : IsGeneric (Add M) G)
    (hh : H ∈ M) (ha : a ∈ J) (hj : j ∈ J)
    (havoid : ∀ y ∈ support H, y ∈ support (row F ZFSet.omega j) → y ∈ R)
    (hk : k ∈ ZFSet.omega)
    (hrows : ∀ p ∈ G, ∃ i ∈ J, (∃ s ∈ G, Copies (fun y x ↦ Via S a i j x y) p s) ∧
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ (∃ u ∈ G, Hit F i n u) ∧ ∃ b ∈ G, Reads H n b) :
    ∃ n ∈ ZFSet.omega, k ∈ n ∧ (∃ q ∈ G, Hit F j n q) ∧ ∃ b ∈ G, Reads H n b := by
  have hκ : aleph2In M ∈ M := aleph2In_mem
  have hd := combined_def (CohenSymmetry.Add M).P_mem h.ground hh
    (trans h.large.mem hj) (trans omega_mem hk)
  obtain ⟨r, hr, n, hn, hkn, ⟨q, hq, hhq, hqr⟩, b, hbp, hread, hbr⟩ :=
    IsGeneric.meets_of_refinements hG hd (by
      intro p hp
      obtain ⟨i, hi, ⟨s, hs, hcp⟩, n, hn, hkn, ⟨u, hu, hit⟩, b, hb, hread⟩ := hrows p hp
      obtain ⟨q, hq, ht⟩ := transfer h ha hi hj hn hit
      have hqp := h.condition _ hj _ hn _ hq
      have hpq := ht.compat hκ hqp (hG.subset hp) hcp (hG.toIsFilter.compat hs hu)
      have hpb := compatible_union hκ (hG.toIsFilter.compat hp hb)
      have hmerge : (CohenSymmetry.Add M).Compat (p ∪ b) q := by
        apply compatible_of_bits hκ hpb hqp
        intro y m c d hc hd
        rcases ZFSet.mem_union.mp hc with hc | hc
        · exact compatible_bits hκ hpq hc hd
        obtain ⟨A, hA, _, hbA⟩ := hread
        have hy : y ∈ support H := mem_coordinates.mpr
          ⟨b, ZFSet.mem_sUnion.mpr ⟨A, hA, hbA⟩, m, c, hc⟩
        have hyr := havoid y hy (hq.on_support hn hd)
        obtain ⟨x, hxy, hxd⟩ := ht y m d hd
        have he := fixed h ha hi hj hyr hxy
        subst x
        exact compatible_bits hκ (hG.toIsFilter.compat hb hu) hc hxd
      obtain ⟨r, hr, hrpb, hrq⟩ := hmerge
      have hsub := ((cohenPoset_le_iff hκ).mp hrpb).2.2
      exact ⟨r, hr, (cohenPoset_le_iff hκ).mpr ⟨hr, hG.subset hp,
        fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz))⟩,
        n, hn, hkn, ⟨q, hqp, hq, ((cohenPoset_le_iff hκ).mp hrq).2.2⟩,
        b, hG.subset hb, hread, fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inr hz))⟩)
  exact ⟨n, hn, hkn, ⟨q, hG.upward hr hq
    ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hr, hq, hqr⟩), hhq⟩,
    b, hG.upward hr hbp ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hr, hbp, hbr⟩), hread⟩

end TopologyByExample.Forcing.PropertyDCohen
