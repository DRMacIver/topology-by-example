/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Traces
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Reading all traces at one row of a Cohen matrix

Transport a condition to a fixed row of a family of twins. The resulting
finite partial assignment on this countable support determines the same
trace as the original condition on its own row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CohenSymmetry.Twins

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {C F J R S i j p q c : ZFSet.{u}} {G : Set ZFSet.{u}}
  (h : Twins M (ZFSet.prod C ZFSet.omega) F J R S)

include h

private theorem trace_mono {H : ZFSet.{u}} (hi : i ∈ J) (hj : j ∈ J)
    (hp : p ∈ (Add M).P) (hq : q ∈ (Add M).P)
    (hc : Copies (fun y x ↦ Link S i j x y) q p) :
    traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R H i c p ⊆
      traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R H j c q := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  intro n hn
  obtain ⟨hn, d, hd, he, a, ha, hhit, ⟨r, hr, hpr, har⟩, hcorrect⟩ := ZFSet.mem_sep.mp hn
  obtain ⟨b, hb, ht⟩ := h.transfer _ hi _ hj _ hd _ hhit
  have hbp := h.condition _ hj _ hd _ hb
  have hpa : (Add M).Compat p a :=
    ⟨r, hr, (cohenPoset_le_iff hk).mpr ⟨hr, hp, hpr⟩,
      (cohenPoset_le_iff hk).mpr ⟨hr, ha, har⟩⟩
  obtain ⟨u, hu, huq, hub⟩ := ht.compat hk hbp hq hc hpa
  refine ZFSet.mem_sep.mpr ⟨hn, d, hd, he, b, hbp, hb, ⟨u, hu,
    ((cohenPoset_le_iff hk).mp huq).2.2, ((cohenPoset_le_iff hk).mp hub).2.2⟩, ?_⟩
  intro x hx m hm v hv hbit
  obtain ⟨y, hy, hbit'⟩ := ht _ _ _ hbit
  have eq := (h.transport _ hi _ hj).left hy (h.fixed _ hi _ hj _ hx)
  exact hcorrect x hx m hm v hv (eq ▸ hbit')

/-- The trace at any row can be read at the fixed row i from a finite
set of assignments to coordinates in its support. -/
theorem trace_restrict {H : ZFSet.{u}} (hi : i ∈ J) (hj : j ∈ J)
    (hp : p ∈ (Add M).P) (c : ZFSet.{u}) :
    ∃ q ∈ (Add M).P, q ⊆ ZFSet.prod
      (ZFSet.prod (support (row F (ZFSet.prod C ZFSet.omega) i)) ZFSet.omega) ZFSet.omega ∧
      traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R H j c p =
        traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R H i c q := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨q, hq, hq'⟩ := (h.transport _ hj _ hi).image hk hp
  refine ⟨q, hq, ?_, ZFSet.ext fun _ ↦ ⟨fun hx ↦ h.trace_mono hj hi hp hq ?_ hx,
    fun hx ↦ h.trace_mono hi hj hq hp ?_ hx⟩⟩
  · intro x hx
    obtain ⟨y, m, b, rfl, hbit⟩ := exists_bit hk hq hx
    obtain ⟨z, hz, -⟩ := (hq' _ _ _).mp hbit
    obtain ⟨⟨-, hm⟩, hb⟩ := bit_bounds hk hq hbit
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(h.supported _ hj _ hi z y hz).2, hm⟩, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  · intro x y hxy m b hx
    obtain ⟨z, hz, hb⟩ := (hq' _ _ _).mp hx
    exact (h.transport _ hj _ hi).left hz hxy ▸ hb
  rintro x y ⟨k, hk', hy, hx⟩ m b hb
  exact (hq' _ _ _).mpr ⟨x, ⟨k, hk', hx, hy⟩, hb⟩

end CohenSymmetry.Twins
end TopologyByExample.Forcing
