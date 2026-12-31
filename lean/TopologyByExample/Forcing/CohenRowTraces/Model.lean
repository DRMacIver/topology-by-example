/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenRowTraces.Countable
public import TopologyByExample.Forcing.CohenRowTraces.Meeting
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.CohenSymmetry.Selections
public import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Countable traces in the Cohen model

Over a ground model of the continuum hypothesis, add ℵ₂ Cohen reals.
Thinning an antichain representation of the sequence yields a large family
of twin rows. Their possible traces form a countable family, and any list
of tests meeting them simultaneously is witnessed by a fresh row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CohenRowTraces

open TransitiveModel

open CohenSymmetry

/-- Adding ℵ₂ Cohen reals over CH gives the countable trace principle. -/
theorem extension (M : CTM.{u}) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (CohenSymmetry.Add M.carrier) G) :
    TracesIn (M.extend (CohenSymmetry.Add M.carrier) hG).carrier := by
  let N := (M.extend (CohenSymmetry.Add M.carrier) hG).carrier
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension (CohenSymmetry.Add M.carrier) hG.one_mem
  have hke : aleph2In N = κ :=
    ccc_aleph2In_eq M (CohenSymmetry.Add M.carrier) (cohenPoset_hasCCC hκ) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hc : columns ∈ M.carrier := columns_mem
  have hd := prod_mem hc hw
  have hdc := isCountableIn_prod hc hw columns_countable isCountableIn_omega
  have hz : (∅ : ZFSet.{u}) ∈ columns := ZFSet.mem_pair.mpr (.inl rfl)
  have hzm := trans hc hz
  unfold TracesIn
  rw [hke]
  rintro _ ⟨τ, hτ, hname, rfl⟩
  obtain ⟨F, hf, -, heval⟩ :=
    ccc_nice_antichain_map M (CohenSymmetry.Add M.carrier) (prod_mem hκ hd) hτ hname
  obtain ⟨J, R, S, h⟩ := large_twins hCH hd hdc hf
  have hff :=
    ((mem_funsIn (prod_mem hκ hd) (antichainsIn_mem (CohenSymmetry.Add M.carrier))).mp hf).2
  have he (i) (hi : i ∈ κ) (n) (hn : n ∈ ZFSet.omega) :
      Matrix (val G τ) i ∅ n ↔ Entry F G i ∅ n := by
    have hd' := ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩
    rw [Matrix, heval _ (ZFSet.pair_mem_prod.mpr ⟨hi, hd'⟩) G hG]
    exact ⟨fun ⟨a, ha, haG⟩ ↦ ⟨a, haG, (hit_iff hff hi hd').mpr ha⟩,
      fun ⟨a, haG, ha⟩ ↦ ⟨a, (hit_iff hff hi hd').mp ha, haG⟩⟩
  obtain ⟨i, hi, -⟩ := h.large.above aleph1In_mem_aleph2In
  have ha : val G τ ∈ N := ⟨τ, hτ, hname, rfl⟩
  have hh := genericSet_mem_genericExtension (CohenSymmetry.Add M.carrier) hG.toIsFilter
  obtain ⟨L, hl, hlc, hfreq, htr⟩ := h.countable_traces hsub (hsub hκ) ha hG hh hi
    (hsub hzm) (row_countable hκ hd hdc hf (h.large.sub hi)).2 (by
      intro j hj p hp γ hγ
      obtain ⟨a, hag, hγa, ht⟩ := h.trace_cofinal hG hj hz hp hγ
      exact ⟨a, hag, hγa, fun n hn hm ↦ ht n hn ((he a hag n hn).mp hm)⟩)
  refine ⟨L, hl, hlc, hfreq, ?_⟩
  rintro _ ⟨σ, hσ, hname', rfl⟩ hwit
  obtain ⟨Y, hy, -, hwval⟩ := countable_nice_name M hκ (prod_mem hw hw)
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) hσ hname'
  obtain ⟨j, hj, ht⟩ := h.meet_tests hG hzm hy (by
    intro j hj p hp k hk
    obtain ⟨n, hn, hmem, hw⟩ := hwit _ (htr _ hj _ hp) _ hk
    exact ⟨n, hn, hmem, (hwval _ (ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩) G hG).mp hw⟩)
  refine ⟨j, h.large.sub hj, fun k hk ↦ ?_⟩
  obtain ⟨n, hn, hm, hb⟩ := ht k hk
  exact ⟨n, hn, (he _ (h.large.sub hj) n hn).mpr hm,
    (hwval _ (ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩) G hG).mpr hb⟩

/-- The joint hypothesis holds after adding ℵ₂ Cohen reals over GCH. -/
theorem joint_extension (M : CTM.{u}) (hgch : GCHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (CohenSymmetry.Add M.carrier) G) :
    let N := (M.extend (CohenSymmetry.Add M.carrier) hG).carrier
    TracesIn N ∧ ContinuumEqAleph2In N ∧ ¬ MeagreCoveringEqAleph1In N :=
  ⟨extension M (gchIn_implies_chIn hgch) hG, (cohenPoset_aleph2_cardinal_axioms M hgch hG).1,
    cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
      not_hasInjectionIn_aleph2In_aleph1In hG⟩

/-- The trace principle holds together with continuum ℵ₂ and category
covering number above ℵ₁. -/
theorem exists_model : ∃ N : CTM.{u}, TracesIn N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, -, hgch, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, -⟩ :=
    exists_generic M (CohenSymmetry.Add M.carrier) (CohenSymmetry.Add M.carrier).one_mem_P
  exact ⟨M.extend (CohenSymmetry.Add M.carrier) hG, joint_extension M hgch hG⟩

end CohenRowTraces

end TopologyByExample.Forcing
