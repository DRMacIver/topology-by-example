/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Family
public import TopologyByExample.Forcing.CountableTests.Hits

/-!
# Countable tests in a Cohen extension

Over a model of CH, adding ω₂ Cohen reals gives the countable test
principle. For each tested matrix the reference row and all its twins
can be chosen in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry PsiCohen

/-- The Cohen array tests an arbitrary matrix in the extension. -/
theorem tests_extension (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) {A : ZFSet.{u}}
    (ha : Records (aleph2In M.carrier) A G) :
    TestsAt (M.extend (Add M.carrier) hG).carrier ZFSet.omega (aleph2In M.carrier) A := by
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  rintro X ⟨τ, hτ, ht, rfl⟩
  obtain ⟨F, hf, _, heval⟩ :=
    ccc_nice_antichain_map M (Add M.carrier) (prod_mem hk hw) hτ ht
  obtain ⟨J, R, S, h⟩ := large_twins hCH hw isCountableIn_omega hf
  obtain ⟨a, haj, _⟩ := h.large.above aleph1In_mem_aleph2In
  obtain ⟨L, hl, hc, hg, hcopy⟩ := family M hG ha hf h haj
  refine ⟨L, hl, hc, hg, ?_⟩
  have hff := ((mem_funsIn (prod_mem hk hw) (antichainsIn_mem (Add M.carrier))).mp hf).2
  have hrow (i : ZFSet.{u}) (hi : i ∈ J) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ val G τ ↔ ∃ u ∈ G, Hit F i n u := by
    have hiκ := h.large.sub hi
    rw [heval _ (ZFSet.pair_mem_prod.mpr ⟨hiκ, hn⟩) G hG]
    exact ⟨fun ⟨u, hu, huG⟩ ↦ ⟨u, huG, (hit_iff hff hiκ hn).mpr hu⟩,
      fun ⟨u, huG, hu⟩ ↦ ⟨u, (hit_iff hff hiκ hn).mp hu, huG⟩⟩
  rintro Z ⟨σ, hσ, hname, rfl⟩ hz
  obtain ⟨H, hh, hwc, hread⟩ :=
    countable_nice_name M hk hw isCountableIn_omega hσ hname
  obtain ⟨hm, hhf⟩ := (mem_funsIn hw (antichainsIn_mem (Add M.carrier))).mp hh
  have hz' (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      n ∈ val G σ ↔ ∃ b ∈ G, Reads H n b := by
    rw [hread n hn G hG]
    exact ⟨fun ⟨b, hb, hbG⟩ ↦ ⟨b, hbG, (reads_iff hhf hn).mpr hb⟩,
      fun ⟨b, hbG, hb⟩ ↦ ⟨b, (reads_iff hhf hn).mp hb, hbG⟩⟩
  obtain ⟨hw', _, hc'⟩ := (mem_cntSubsetsIn hk).mp hwc
  obtain ⟨j, hj, _, havoid⟩ :=
    h.omitted (empty_mem _) (ZFSet.empty_subset J) isCountableIn_empty hw' hc'
  refine ⟨j, h.large.sub hj, fun k hkw ↦ ?_⟩
  obtain ⟨n, hn, hkn, hu, hb⟩ := transfer_hits h hG hm haj hj havoid hkw (by
    intro p hp
    obtain ⟨B, hB, hcp⟩ := hcopy j hj p hp
    obtain ⟨n, hn, hkn, hnz, i, hi, hnx⟩ := hz B hB k hkw
    obtain ⟨hi', hs⟩ := hcp i hi
    exact ⟨i, hi', hs, n, hn, hkn, (hrow _ hi' _ hn).mp hnx, (hz' _ hn).mp hnz⟩)
  exact ⟨n, hn, hkn, (hz' n hn).mpr hb, (hrow j hj n hn).mpr hu⟩

/-- Adding ω₂ Cohen reals over CH gives the countable test principle. -/
theorem principle_extension (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) :
    PrincipleAt (M.extend (Add M.carrier) hG).carrier ZFSet.omega := by
  obtain ⟨A, hm, ha⟩ := records_exist M hG
  exact ⟨_, subset_genericExtension (Add M.carrier) hG.one_mem aleph2In_mem,
    A, hm, fun _ hi ↦ ha.many hG hi, tests_extension M hCH hG ha⟩

end TopologyByExample.Forcing.PropertyDCohen
