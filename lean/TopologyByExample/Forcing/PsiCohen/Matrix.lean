/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.PsiCohen.Hit
public import TopologyByExample.Forcing.PsiCohen.Principle
public import TopologyByExample.Forcing.PsiCohen.Rows

/-!
# Failure of countable separation in a Cohen extension

Over a ground model satisfying CH, adding ω₂ Cohen reals prevents any
matrix on ω₂ × ω from picking out arbitrary countable subfamilies by
infinite intersection with one real.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PsiCohen

open TransitiveModel

open CohenSymmetry

/-- The matrix obstruction holds in the extension by ω₂ Cohen reals.
The inseparable subfamily of indices can already be chosen in the ground model. -/
theorem noPartition_extension (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) :
    NoPartitionIn (M.extend (Add M.carrier) hG).carrier := by
  let E := (M.extend (Add M.carrier) hG).carrier
  let κ := aleph2In M.carrier
  have he : aleph2In E = κ :=
    ccc_aleph2In_eq M (Add M.carrier) (cohenPoset_hasCCC aleph2In_mem) hG
  have hk : κ ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ E := subset_genericExtension (Add M.carrier) hG.one_mem
  change NoPartitionAt E _ _
  rw [he]
  rintro X ⟨τ, hτ, ht, rfl⟩
  obtain ⟨F, hf, _, heval⟩ :=
    ccc_nice_antichain_map M (Add M.carrier) (prod_mem hk hw) hτ ht
  obtain ⟨J, R, S, h⟩ := large_twins hCH hw isCountableIn_omega hf
  have hff := ((mem_funsIn (prod_mem hk hw) (antichainsIn_mem (Add M.carrier))).mp hf).2
  have hrow (i : ZFSet.{u}) (hi : i ∈ J) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ val G τ ↔ ∃ a ∈ G, Hit F i n a := by
    have hiκ := h.large.sub hi
    rw [heval _ (ZFSet.pair_mem_prod.mpr ⟨hiκ, hn⟩) G hG]
    exact ⟨fun ⟨a, ha, haG⟩ ↦ ⟨a, haG, (hit_iff hff hiκ hn).mpr ha⟩,
      fun ⟨a, haG, ha⟩ ↦ ⟨a, (hit_iff hff hiκ hn).mp ha, haG⟩⟩
  obtain ⟨B, hb, hs, hc, hinf⟩ := h.large.countably_infinite
  refine ⟨B, hsub hb, fun _ hi ↦ h.large.sub (hs hi), ?_, ?_⟩
  · obtain ⟨g, hg, hgi⟩ := hc
    exact ⟨g, hsub hg, hgi⟩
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
  obtain ⟨j, hj, hjb, havoid⟩ := h.omitted hb hs hc hw' hc'
  refine ⟨j, h.large.sub hj, hjb, fun k hkw ↦ ?_⟩
  obtain ⟨n, hn, hkn, ha, hb'⟩ := h.transfer_reads hG hb hs hinf hm hj havoid hkw (by
    intro i hi
    obtain ⟨n, hn, hkn, hnz, hnx⟩ := hz i hi k hkw
    exact ⟨n, hn, hkn, (hrow i (hs hi) n hn).mp hnx, (hz' n hn).mp hnz⟩)
  exact ⟨n, hn, hkn, (hz' n hn).mpr hb', (hrow j hj n hn).mpr ha⟩

end TopologyByExample.Forcing.PsiCohen
