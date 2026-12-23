/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.BoundedForcing

/-!
# Names for objects which exist in all extensions

If for each generic filter a formula holds for some value of the distinguished name, then one name
satisfies the formula for all generic filters. For the proof, take a maximal antichain of conditions
which force the formula for some name, and mix the names.

The application follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} {X : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} {φ : Fm}

private theorem definable_forces_name (hρ : ∀ i, ρ i ∈ V.carrier) :
    Definable2 V.carrier fun p K ↦ Fm.Forces Q.P Q.le K φ p ρ := by
  refine (definablePred_params (Fm.definable_forces φ 2 3 1 0 (· + 4)) 2
    (c := envCons Q.P (envCons Q.le ρ)) fun i ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
  rcases i with - | - | i
  exacts [Q.P_mem, Q.le_mem, hρ i]

/-- **One name for all generic filters.** -/
theorem exists_name (hX : X ∈ V.carrier) (hρ : ∀ i, ρ i ∈ V.carrier)
    (h : ∀ G, IsGeneric Q G → ∃ K ∈ V.carrier, K ⊆ ZFSet.prod X Q.P ∧ Fm.Holds G K φ ρ) :
    ∃ K ∈ V.carrier, K ⊆ ZFSet.prod X Q.P ∧ ∀ G, IsGeneric Q G → Fm.Holds G K φ ρ := by
  have hPM := Q.P_mem
  have hle := Q.le_mem
  have hXP := prod_mem hX hPM
  have hW := powersetIn_mem hXP
  have hf := definable_forces_name (Q := Q) (φ := φ) hρ
  let S := ZFSet.sep (fun p ↦ ∃ K ∈ powersetIn V.carrier (ZFSet.prod X Q.P),
    Fm.Forces Q.P Q.le K φ p ρ) Q.P
  have hS : S ∈ V.carrier := sep_mem_of_definable (by zfdef [hf]) hPM
  obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
  obtain ⟨hAM, hAa⟩ := (mem_antichainsIn Q).mp hA
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hAM hW hf fun p hp ↦
    (ZFSet.mem_sep.mp (hAS hp)).2
  have hFi := isFunction_of_isFunc hFf
  have hFp {p : ZFSet.{u}} (hp : p ∈ A) : ZFSet.pair p (apply F p) ∈ F :=
    pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hp)
  have hFX {p : ZFSet.{u}} (hp : p ∈ A) := (mem_powersetIn hXP).mp (apply_mem_codomain hFf hp)
  let K := ZFSet.pairSep (fun x r ↦ ∃ p ∈ A, ∃ L ∈ powersetIn V.carrier (ZFSet.prod X Q.P),
    ZFSet.pair p L ∈ F ∧ ZFSet.pair r p ∈ Q.le ∧ ∃ s ∈ Q.P, ZFSet.pair r s ∈ Q.le ∧
      ZFSet.pair x s ∈ L) X Q.P
  have hK : K ∈ V.carrier := pairSep_mem (by zfdef) hX hPM
  refine ⟨K, hK, pairSep_subset, fun G hG ↦ ?_⟩
  -- the filter contains a member of the antichain
  obtain ⟨p, hp, hpG⟩ : ∃ p ∈ A, p ∈ G := by
    obtain ⟨q, hq, h1⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ ∃ p ∈ A, ZFSet.pair q p ∈ Q.le) Q.P)
      (sep_mem_of_definable (by zfdef) hPM) fun q hq ↦ by
        obtain ⟨G', hG', hqG⟩ := exists_generic V Q hq
        obtain ⟨L, hL, hLs, h1⟩ := h G' hG'
        obtain ⟨r, hr, h1⟩ := (Fm.holds_iff hG' hL hρ).mp h1
        obtain ⟨s, hs, hsq, hsr⟩ := hG'.directed hqG hr
        obtain ⟨p, hp, t, ht, hts, htp⟩ := hAm s (ZFSet.mem_sep.mpr ⟨hG'.subset hs, L,
          (mem_powersetIn hXP).mpr ⟨hL, hLs⟩, h1.mono hsr⟩)
        exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, p, hp, htp⟩, Q.le_trans hts hsq⟩
    obtain ⟨-, p, hp, h2⟩ := ZFSet.mem_sep.mp h1
    exact ⟨p, hp, hG.upward hq (hAa.1 hp) h2⟩
  have h1 := (Fm.holds_iff hG (hFX hp).1 hρ).mpr ⟨p, hpG, hFs p hp⟩
  refine (Fm.holds_congr fun x ↦ ?_).mp h1
  constructor
  · rintro ⟨s, hs, hxs⟩
    obtain ⟨r, hr, hrp, hrs⟩ := hG.directed hpG hs
    exact ⟨r, hr, pair_mem_pairSep.mpr ⟨(ZFSet.pair_mem_prod.mp ((hFX hp).2 hxs)).1, hG.subset hr,
      p, hp, _, apply_mem_codomain hFf hp, hFp hp, hrp, s, hG.subset hs, hrs, hxs⟩⟩
  · rintro ⟨r, hr, hxr⟩
    obtain ⟨-, -, p', hp', L, -, hL, hrp, s, hs, hrs, hxs⟩ := pair_mem_pairSep.mp hxr
    have hpp : p' = p := by
      by_contra hne
      exact hAa.2 p' hp' p hp hne (hG.compat (hG.upward hr (hAa.1 hp') hrp) hpG)
    subst hpp
    exact ⟨s, hG.upward hr hs hrs, (apply_eq_of_mem hFi hL).symm ▸ hxs⟩

end TopologyByExample.Forcing.EightModels

end
