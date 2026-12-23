/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReachingStages
public import TopologyByExample.Forcing.SequentialModels.GuessedSets
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary

/-!
# A guessing sequence on a set of stages beside two reaching sets

The diamond principle for stationary systems gives a sequence which guesses functions from `ω₂` to
`ω₂`. We let it guess a function together with one of three labels. The stages with the first and
those with the second label form disjoint reaching sets. The sequence which uses the guesses only at
the stages with the third label, and has the value `∅` elsewhere, is still a guessing sequence.

* `exists_guess_beside_reaching`: the three sets and the guessing sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.MillerReflect TrivialAutomorphisms
  Forcing.OCAZFC Forcing.StageReflect

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **Two reaching sets and a guessing sequence beside them.** There are two disjoint reaching sets
and a guessing sequence whose values at the stages outside a third set `U`, disjoint from both, are
empty. -/
theorem exists_guess_beside_reaching (hD : DiamondStatIn N) :
    ∃ T ∈ N, ∃ T' ∈ N, ∃ U ∈ N, ∃ g ∈ N, Reaching N T ∧ Reaching N T' ∧ IsGuessingSequence N g ∧
      (∀ α ∈ T, α ∉ T' ∧ α ∉ U) ∧ (∀ α ∈ T', α ∉ U) ∧
      ∀ α ∈ aleph2In N, α ∉ U → ZFSet.pair α ∅ ∈ g := by
  let κ := aleph2In N
  have h2 : κ ∈ N := aleph2In_mem
  have hκκ : ZFSet.prod κ κ ∈ N := prod_mem h2 h2
  let W := powersetIn N (ZFSet.prod κ κ)
  have hW : W ∈ N := powersetIn_mem hκκ
  have h0 := empty_mem N
  obtain ⟨g₀, hg₀, hgf, hgs⟩ := exists_guessing_sequence hD
  obtain ⟨e, he, hef, hei⟩ := exists_isPairing N
  have hzκ (i : ℕ) : zfNat.{u} i ∈ κ := omega_subset_aleph2In (zfNat_mem_omega i)
  have hz (i : ℕ) : zfNat.{u} i ∈ N := trans h2 (hzκ i)
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := omega_subset_aleph2In ZFSet.omega_zero
  -- The label of a stage.
  let L (i : ℕ) (α : ZFSet.{u}) : Prop := ∃ h ∈ W, ZFSet.pair α h ∈ g₀ ∧ ∃ n ∈ κ,
    ZFSet.pair ∅ n ∈ h ∧ ∃ y ∈ κ, ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e
  have hL (i : ℕ) : Definable1 N (L i) := by
    have := hz i
    unfold L
    zfdef
  -- The code of a function with a label.
  let F (i : ℕ) (f : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun β n ↦ ∃ y ∈ κ,
    ZFSet.pair β y ∈ f ∧ ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e) κ κ
  have hF {i : ℕ} {f β n : ZFSet.{u}} : ZFSet.pair β n ∈ F i f ↔ β ∈ κ ∧ n ∈ κ ∧ ∃ y ∈ κ,
      ZFSet.pair β y ∈ f ∧ ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e := Filling.pair_mem_pairSep
  have hFN (i : ℕ) {f : ZFSet.{u}} (hf : f ∈ N) : F i f ∈ N := by
    have := hz i
    exact pairSep_mem (by zfdef) h2 h2
  have hpair {i : ℕ} {y : ZFSet.{u}} (hy : y ∈ κ) : ZFSet.pair (zfNat i) y ∈ ZFSet.prod κ κ :=
    ZFSet.pair_mem_prod.mpr ⟨hzκ i, hy⟩
  have hinj {i j : ℕ} {y y' n : ZFSet.{u}} (hy : y ∈ κ) (hy' : y' ∈ κ) (hn : n ∈ κ)
      (h : ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e)
      (h' : ZFSet.pair (ZFSet.pair (zfNat j) y') n ∈ e) : i = j ∧ y = y' := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hei _ (hpair hy) _ (hpair hy') n hn h h')
    exact ⟨zfNat_injective h1, h2⟩
  have hFf (i : ℕ) {f : ZFSet.{u}} (hf : ZFSet.IsFunc κ κ f) : ZFSet.IsFunc κ κ (F i f) := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · obtain ⟨β, hβ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hβ, hn⟩
    · obtain ⟨y, hy, hu⟩ := hf.2 β hβ
      have hyκ := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
      obtain ⟨n, hn, hun⟩ := hef.2 _ (hpair (i := i) hyκ)
      refine ⟨n, hF.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hef.1 hn)).2, y, hyκ, hy, hn⟩, fun n' h ↦ ?_⟩
      obtain ⟨-, -, y', -, hy', hn'⟩ := hF.mp h
      exact hun n' (hu y' hy' ▸ hn')
  -- The codes are guessed, and then the stage has the right label only.
  have key (i : ℕ) {f : ZFSet.{u}} (hf : f ∈ N) (hff : ZFSet.IsFunc κ κ f)
      {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ClosureTest N P) :
      ∃ α ∈ κ, CountablyBounded N α ∧ ClosedFor P α ∧ (∀ j, L j α ↔ j = i) ∧
        ZFSet.pair α (restrict (F i f) α) ∈ g₀ := by
    obtain ⟨α, hα, hb, hcl, hgα⟩ := hgs _ (hFN i hf) (hFf i hff) P hP.definable hP.cofinal hP.mono
    have hmem : ZFSet.pair α (restrict (F i f) α) ∈ g₀ := (pair_mem_iff_apply hgf hα).mpr hgα.symm
    have h0α : ∅ ∈ α := by
      obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
      rcases (isOrdinal_aleph2In.mem h0κ).mem_trichotomous (isOrdinal_aleph2In.mem hα)
        with h | h | h
      · exact h
      · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
      · exact (ZFSet.notMem_empty _ h).elim
    refine ⟨α, hα, hb, hcl, fun j ↦ ⟨?_, ?_⟩, hmem⟩
    · rintro ⟨h, -, hh, n, hn, h0n, y, hy, hyn⟩
      obtain rfl : h = restrict (F i f) α := ((pair_mem_iff_apply hgf hα).mp hh).trans hgα
      obtain ⟨-, -, y', hy', -, h'⟩ := hF.mp (pair_mem_restrict.mp h0n).1
      exact (hinj hy hy' hn hyn h').1
    · rintro rfl
      obtain ⟨n, hn, -⟩ := (hFf j hff).2 ∅ h0κ
      obtain ⟨-, hnκ, y, hy, -, h⟩ := hF.mp hn
      exact ⟨_, hgα ▸ apply_mem_codomain hgf hα, hmem, n, hnκ, pair_mem_restrict.mpr ⟨hn, h0α⟩,
        y, hy, h⟩
  let c := ZFSet.prod κ {(∅ : ZFSet.{u})}
  have hc : c ∈ N := prod_mem h2 (singleton_mem h0)
  have hcf : ZFSet.IsFunc κ κ c := by
    refine ⟨fun p hp ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ h0κ⟩
  let V (α : ZFSet.{u}) : Prop := L 2 α ∧ ¬ L 0 α ∧ ¬ L 1 α
  have hV : Definable1 N V := by
    have h0 := hL 0
    have h1 := hL 1
    have h2 := hL 2
    unfold V
    zfdef [h0, h1, h2]
  -- The guesses at the stages with the third label.
  let R (α z : ZFSet.{u}) : Prop := V α ∧ ∃ h ∈ W, ZFSet.pair α h ∈ g₀ ∧ ∃ β ∈ κ, ∃ y ∈ κ,
    z = ZFSet.pair β y ∧ ∃ n ∈ κ, ZFSet.pair β n ∈ h ∧
      ZFSet.pair (ZFSet.pair (zfNat 2) y) n ∈ e
  have hR : Definable2 N R := by
    have := hz 2
    unfold R
    zfdef [hV]
  let Γ (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (R α) (ZFSet.prod κ κ)
  have hΓ {α : ZFSet.{u}} (hα : α ∈ κ) : Γ α ∈ W :=
    have hαN := trans h2 hα
    (mem_powersetIn hκκ).mpr ⟨sep_mem_of_definable (by zfdef [hR]) hκκ, ZFSet.sep_subset⟩
  let g := ZFSet.pairSep (fun α G ↦ ∀ z ∈ ZFSet.prod κ κ, z ∈ G ↔ R α z) κ W
  have hg : g ∈ N := pairSep_mem (by zfdef [hR]) h2 hW
  have hgm {α G : ZFSet.{u}} (hα : α ∈ κ) : ZFSet.pair α G ∈ g ↔ G = Γ α := by
    refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, hG, h⟩ ↦ ZFSet.ext fun z ↦ ?_, ?_⟩
    · rw [ZFSet.mem_sep]
      exact ⟨fun hz ↦ ⟨((mem_powersetIn hκκ).mp hG).2 hz,
        (h z (((mem_powersetIn hκκ).mp hG).2 hz)).mp hz⟩, fun ⟨h1, h2⟩ ↦ (h z h1).mpr h2⟩
    · rintro rfl
      exact ⟨hα, hΓ hα, fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  have hgf' : ZFSet.IsFunc κ W g := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ⟨Γ α, (hgm hα).mpr rfl, fun G h ↦ (hgm hα).mp h⟩⟩
    obtain ⟨α, hα, G, hG, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hα, hG⟩
  refine ⟨ZFSet.sep (L 0) κ, sep_mem_of_definable (hL 0) h2,
    ZFSet.sep (fun α ↦ L 1 α ∧ ¬ L 0 α) κ,
    sep_mem_of_definable (by have h0 := hL 0; have h1 := hL 1; zfdef [h0, h1]) h2,
    ZFSet.sep V κ, sep_mem_of_definable hV h2, g, hg, fun P hP ↦ ?_, fun P hP ↦ ?_,
    ⟨hgf', fun f hf hff P hP hcof hmono ↦ ?_⟩, fun α h ↦ ?_, fun α h h' ↦ ?_, fun α hα h ↦ ?_⟩
  · obtain ⟨α, hα, hb, hcl, hl, -⟩ := key 0 hc hcf hP
    exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨hα, (hl 0).mpr rfl⟩, hb, hcl⟩
  · obtain ⟨α, hα, hb, hcl, hl, -⟩ := key 1 hc hcf hP
    exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨hα, (hl 1).mpr rfl, fun h ↦ by simpa using (hl 0).mp h⟩,
      hb, hcl⟩
  · obtain ⟨α, hα, hb, hcl, hl, hm⟩ := key 2 hf hff ⟨hP, hcof, hmono⟩
    refine ⟨α, hα, hb, hcl, ((pair_mem_iff_apply hgf' hα).mp ((hgm hα).mpr rfl)).symm.trans ?_⟩
    have hVα : V α := ⟨(hl 2).mpr rfl, fun h ↦ by simpa using (hl 0).mp h,
      fun h ↦ by simpa using (hl 1).mp h⟩
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, -, h, -, hh, β, hβ, y, hy, rfl, n, hn, hβn, he'⟩
      obtain rfl : h = restrict (F 2 f) α := ((pair_mem_iff_apply hgf hα).mp hh).trans
        ((pair_mem_iff_apply hgf hα).mp hm).symm
      obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβn
      obtain ⟨-, -, y', hy', hfy, h3⟩ := hF.mp h1
      exact pair_mem_restrict.mpr ⟨(hinj hy hy' hn he' h3).2 ▸ hfy, h2⟩
    · intro hz
      obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hz
      obtain ⟨hxκ, hyκ⟩ := ZFSet.pair_mem_prod.mp (hff.1 hz)
      obtain ⟨n, hn, -⟩ := hef.2 _ (hpair (i := 2) hyκ)
      have hnκ := (ZFSet.pair_mem_prod.mp (hef.1 hn)).2
      exact ⟨hff.1 hz, hVα, _, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2, hm, x, hxκ, y, hyκ, rfl, n,
        hnκ, pair_mem_restrict.mpr ⟨hF.mpr ⟨hxκ, hnκ, y, hyκ, hz, hn⟩, hx⟩, hn⟩
  · have h := (ZFSet.mem_sep.mp h).2
    exact ⟨fun h' ↦ (ZFSet.mem_sep.mp h').2.2 h, fun h' ↦ (ZFSet.mem_sep.mp h').2.2.1 h⟩
  · exact (ZFSet.mem_sep.mp h').2.2.2 (ZFSet.mem_sep.mp h).2.1
  · refine (hgm hα).mpr (ZFSet.ext fun z ↦ iff_of_false (ZFSet.notMem_empty z) fun hz ↦ ?_)
    exact h (ZFSet.mem_sep.mpr ⟨hα, (ZFSet.mem_sep.mp hz).2.1⟩)

end TopologyByExample.TrivialGluing
