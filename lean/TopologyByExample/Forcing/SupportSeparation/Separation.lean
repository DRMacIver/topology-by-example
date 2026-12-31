/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Prediction
public import TopologyByExample.Forcing.SupportSeparation.Supports
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Separation from independent bits

Choose each bit outside the support of the relation up to its index. If a function
normalises their test set, flipping a bit beyond a closure point preserves the earlier
values of that function. At the flipped index, take the larger of the two values. Each
earlier point is on the opposite side in one of the two normalisations, so this larger
value separates it from every earlier point at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality

namespace IndependentBits

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I : ZFSet.{u}} (B : IndependentBits P I)

local notation "W" => aleph1In M.carrier
local notation "w" => ZFSet.omega

/-- A name for the set of positive answers along a sequence of bits. -/
theorem testSet {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hi : ZFSet.IsFunc W I j) :
    ∃ A ∈ M.carrier, IsName P.P A ∧ ∀ G, IsGeneric P G → ∀ g,
      g ∈ val G A ↔ g ∈ W ∧ apply B.tests (apply j g) ∈ G := by
  have hW : W ∈ M.carrier := aleph1In_mem
  have hZ := compFunc_mem hW B.indices P.P_mem hj B.tests_mem
  obtain ⟨A, hA, hn, hr⟩ := Unpredictable.exists_set_name P hW hZ
    (isFunc_compFunc hi B.conditions).1
  refine ⟨A, hA, hn, fun G hG g ↦ (hr G hG g).trans ⟨?_, ?_⟩⟩
  · rintro ⟨q, hq, h⟩
    obtain ⟨hg, -, x, hx, h1, h2⟩ := pair_mem_compFunc.mp h
    rw [(pair_mem_iff_apply_eq hi hg).mp h1, (pair_mem_iff_apply_eq B.conditions hx).mp h2]
    exact ⟨hg, hq⟩
  · rintro ⟨hg, hq⟩
    exact ⟨_, hq, pair_mem_compFunc.mpr ⟨hg, hG.subset hq, _, apply_mem_codomain hi hg,
      pair_apply_mem_of_isFunc hi hg, pair_apply_mem_of_isFunc B.conditions
        (apply_mem_codomain hi hg)⟩⟩

/-- A support for the part of a quaternary relation up to each countable ordinal. -/
theorem quadSupport (hcc : HasCCC M.carrier P) {E : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hEn : IsName P.P E) :
    ∃ S ∈ M.carrier, ZFSet.IsFunc W (cntSubsetsIn M.carrier I) S ∧
      ∀ g ∈ W, ∀ ξ ∉ apply S g, ∀ G H, IsGeneric P G → IsGeneric P H →
        (∀ q ∈ P.P, ξ ∉ apply B.support q → (q ∈ G ↔ q ∈ H)) →
        ∀ a ∈ initial g, ∀ i ∈ initial g, ∀ b ∈ initial g, ∀ k ∈ initial g,
          Rel₄ (val G E) a i b k ↔ Rel₄ (val H E) a i b k := by
  have hW : W ∈ M.carrier := aleph1In_mem
  have hX := prod_mem hW hW
  let sq (a : ZFSet.{u}) := ZFSet.prod (initial a) (initial a)
  obtain ⟨S, hS, hSf, h⟩ := B.localSupport hcc (prod_mem hX hX)
    (fun a ↦ ZFSet.prod (sq a) (sq a)) (by unfold sq initial; zfdef) (by
      intro a ha
      have hs := mem_cntSubsetsIn_prod hW hW (initial_countable ha) (initial_countable ha)
      exact mem_cntSubsetsIn_prod hX hX hs hs) hE hEn
  exact ⟨S, hS, hSf, fun g hg ξ hξ G H hG hH hf _ ha _ hi _ hb _ hk ↦
    h g hg ξ hξ G H hG hH hf _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, ZFSet.pair_mem_prod.mpr ⟨hb, hk⟩⟩)⟩

include B in
/-- A ccc forcing with uncountably many independently flippable bits and countable supports
forces the separation principle. -/
theorem separationPrincipleIn (hcc : HasCCC M.carrier P) (hbig : ¬ IsCountableIn M.carrier I)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    SeparationPrincipleIn (M.extend _ hG).carrier := by
  rintro _ ⟨E, hE, hEn, rfl⟩ hmono
  rw [ccc_aleph1In_eq M P hcc hG] at hmono ⊢
  have hW : W ∈ M.carrier := aleph1In_mem
  have hw : w ∈ M.carrier := omega_mem
  obtain ⟨S, hS, hSf, hfresh⟩ := B.quadSupport hcc hE hEn
  obtain ⟨j, hj, hi, hjS⟩ := exists_local_injection_avoiding B.indices hbig hS hSf
  obtain ⟨A, hA, hAn, ht⟩ := B.testSet hj hi.1
  refine ⟨_, ⟨A, hA, hAn, rfl⟩, fun _ h ↦ ((ht G hG _).mp h).1, ?_⟩
  rintro _ ⟨p, hp, hpn, rfl⟩ hpf hnorm
  obtain ⟨c, hc, hforce⟩ := Unpredictable.exists_forcing_condition
    ((PureDelta0.isFunc 3 4 0).and (normalises_def 3 4 1 2 0)) (names := [p, E, A])
    (consts := [W, w]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl)
      exacts [⟨hp, hpn⟩, ⟨hE, hEn⟩, ⟨hA, hAn⟩]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [hW, hw]) hG ⟨hpf, hnorm⟩
  obtain ⟨h, hh, hfn, hb⟩ := B.bounds hcc hj hi (hG.subset hc) hp hpn
  refine ⟨h, subset_genericExtension P hG.one_mem hh, hfn, fun d hd hcl g hg hgd ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty d with rfl | ⟨b₀, hb₀⟩
  · exact ⟨_, ZFSet.omega_zero, fun _ hb ↦ (ZFSet.notMem_empty _ hb).elim⟩
  have hdW := (isOrdinal_aleph1In (M := M.carrier)).isTransitive _ hd
  obtain ⟨H, hH, hfix, hflip⟩ := B.flip G hG _ (apply_mem_codomain hi.1 hg)
  have hsame {b} (hbd : b ∈ d) := hb b (hdW hbd) g hg
    (fun h ↦ hgd ((isOrdinal_aleph1In.mem hd).isTransitive _
      (hcl b hbd _ (apply_mem_codomain hfn (hdW hbd)) (pair_apply_mem_of_isFunc hfn
        (hdW hbd))) h)) G H hG hH hfix
  obtain ⟨hpf', hnorm'⟩ := hforce H hH ((hsame hb₀).1.mp hc)
  change ZFSet.IsFunc W w (val H p) at hpf'
  change Normalises W w (val H E) (val H A) (val H p) at hnorm'
  refine hnorm.cut_of_opposite hnorm' hmono hdW hg hpf hpf'
    (fun b hbd i hi ↦ ((hsame hbd).2 b (mem_initial b) i (omega_subset_initial b hi)).mp) ?_ ?_ ?_
  · intro b hbd i hi k hk
    have hlt : b ∈ g := by
      rcases lt_trichotomy_aleph1 hd hg with h | rfl | h
      exacts [mem_aleph1In_trans hg hbd h, hbd, (hgd h).elim]
    exact (hfresh g hg _ (hjS g hg) G H hG hH hfix b (subset_initial g hlt)
      i (omega_subset_initial g hi) g (mem_initial g) _ (omega_subset_initial g hk)).mp
  · intro b hbd
    have hne : apply j b ≠ apply j g := fun e ↦ hgd (hi.apply_inj (hdW hbd) hg e ▸ hbd)
    rw [ht G hG b, ht H hH b, hflip _ (apply_mem_codomain hi.1 (hdW hbd))]
    simp [hne]
  · rw [ht G hG g, ht H hH g, hflip _ (apply_mem_codomain hi.1 hg)]
    simp [hg]

end IndependentBits

end TopologyByExample.Forcing
