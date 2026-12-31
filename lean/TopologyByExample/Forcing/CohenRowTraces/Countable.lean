/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenRowTraces.Statement
public import TopologyByExample.Forcing.CohenRowTraces.Transport
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# A countable family containing every cofinal trace on the twin rows

Compute the traces at a single fixed row, ranging over the finite subsets of
its possible assignments. Keep only the sets which contain arbitrarily late
rows. Every trace coming from a generic condition survives this restriction.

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

open CohenRowTraces

private theorem trace_def {N : Set ZFSet.{u}} [TransitiveModel N]
    {P D H : ZFSet.{u}} (hp : P ∈ N) (hd : D ∈ N) (hf : F ∈ N)
    (hr : R ∈ N) (hh : H ∈ N) (hi : i ∈ N) (hc : c ∈ N) :
    Definable2 N (fun p E ↦ E = traceSet P D F R H i c p) := by
  let T (p E : ZFSet.{u}) := E ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega, n ∈ E ↔
    ∃ d ∈ D, d = ZFSet.pair c n ∧ ∃ q ∈ P,
      Hit F i d q ∧ (∃ r ∈ P, p ⊆ r ∧ q ⊆ r) ∧ Correct R H q
  have ht : Definable2 N T := by
    have hrf := ran_mem hf
    have htwo : zfNat 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
    unfold T Hit Correct Bit
    zfdef
  refine ht.of_iff fun ρ _ ↦ ?_
  constructor
  · intro h
    ext n
    rw [traceSet, ZFSet.mem_sep]
    exact ⟨fun hn ↦ ⟨h.1 hn, (h.2 _ (h.1 hn)).mp hn⟩, fun hn ↦ (h.2 _ hn.1).mpr hn.2⟩
  intro h
  change ρ 1 = traceSet P D F R H i c (ρ 0) at h
  rw [h]
  exact ⟨ZFSet.sep_subset, fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩

include h

/-- Work in a transitive extension N containing the filter G. There is a
countable family of frequent sets containing all the generic traces. -/
theorem countable_traces {N : Set ZFSet.{u}} [TransitiveModel N]
    {A κ : ZFSet.{u}} (hsub : M ⊆ N) (hκ : κ ∈ N) (ha : A ∈ N)
    (hG : IsGeneric (Add M) G) (hh : genericSet (Add M) G ∈ N)
    (hi : i ∈ J) (hc : c ∈ N)
    (hs : support (row F (ZFSet.prod C ZFSet.omega) i) ∈ cntSubsetsIn M (aleph2In M))
    (hfreq : ∀ j ∈ J, ∀ p ∈ G, Frequent κ A
      (traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R (genericSet (Add M) G) j c p)) :
    ∃ L ∈ N, IsCountableIn N L ∧ (∀ E ∈ L, Frequent κ A E) ∧
      ∀ j ∈ J, ∀ p ∈ G,
        traceSet (Add M).P (ZFSet.prod C ZFSet.omega) F R (genericSet (Add M) G) j c p ∈ L := by
  let D := ZFSet.prod C ZFSet.omega
  let Y := support (row F D i)
  let B := ZFSet.prod (ZFSet.prod Y ZFSet.omega) ZFSet.omega
  let H := genericSet (Add M) G
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hym, -, f, hf, hfi⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hs
  have hy : Y ∈ N := hsub hym
  have hyc : IsCountableIn N Y := ⟨f, hsub hf, hfi⟩
  have hb : B ∈ N := prod_mem (prod_mem hy hw) hw
  have hbc : IsCountableIn N B := isCountableIn_prod (prod_mem hy hw) hw
    (isCountableIn_prod hy hw hyc isCountableIn_omega) isCountableIn_omega
  have hb' := finSubsetsIn_mem hb
  have ht := trace_def (hsub (Add M).P_mem) (hsub h.columns) (hsub h.ground)
    (hsub h.root) hh (hsub (trans h.large.mem hi)) hc
  let L := ZFSet.sep (fun E ↦ Frequent κ A E ∧ ∃ q ∈ finSubsetsIn N B,
    E = traceSet (Add M).P D F R H i c q) (powersetIn N ZFSet.omega)
  have hl : L ∈ N := sep_mem_of_definable (by
    unfold Frequent Matrix
    zfdef [ht]) (powersetIn_mem hw)
  refine ⟨L, hl, isCountableIn_of_injective hl hb' (isCountableIn_finSubsetsIn hb hbc) ht
    (fun _ he ↦ (ZFSet.mem_sep.mp he).2.2)
    (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm),
    fun _ he ↦ (ZFSet.mem_sep.mp he).2.1, fun j hj p hp ↦ ?_⟩
  obtain ⟨q, hq, hqs, he⟩ := h.trace_restrict (H := H) hi hj (hG.subset hp) c
  have hqn := hsub (trans (Add M).P_mem hq)
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨?_, ZFSet.sep_subset⟩, hfreq _ hj _ hp,
    q, (mem_finSubsetsIn hb).mpr ⟨hqn, hqs,
      isFiniteIn_of_finite hqn (finite_bits aleph2In_mem hq)⟩, he⟩
  rw [he]
  exact trace_mem (hsub (Add M).P_mem) (hsub h.columns) (hsub h.ground)
    (hsub h.root) hh (hsub (trans h.large.mem hi)) hc hqn

end CohenSymmetry.Twins
end TopologyByExample.Forcing
