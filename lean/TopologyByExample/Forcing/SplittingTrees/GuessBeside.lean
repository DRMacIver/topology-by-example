/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReachingStages
public import TopologyByExample.Forcing.SequentialModels.GuessedSets
public import TopologyByExample.Forcing.Square.Poset
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Guessing sequences on disjoint sets of stages

The diamond principle for stationary systems gives a sequence which guesses functions from `ω₂` to
`ω₂`. We let it guess a function with a label in `ℕ`. Read a label only where the guess
has a unique value at zero. For each label we obtain a guessing sequence which has
value `∅` outside the stages with that label.

* `exists_disjoint_guesses` gives the disjoint sets with a guessing sequence for each.
* `exists_guess_beside_reaching` uses three of the sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.MillerReflect TrivialAutomorphisms
  Forcing.OCAZFC Forcing.StageReflect

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **Guessing on disjoint sets.** Each of countably many disjoint reaching sets carries
a guessing sequence which is empty at every other stage. -/
theorem exists_disjoint_guesses (hD : DiamondStatIn N) :
    ∃ U : ℕ → ZFSet.{u}, (∀ i j, i ≠ j → ∀ α ∈ U i, α ∉ U j) ∧
      ∀ i, U i ∈ N ∧ Reaching N (U i) ∧ ∃ g ∈ N, IsGuessingSequence N g ∧
        ∀ α ∈ aleph2In N, α ∉ U i → ZFSet.pair α ∅ ∈ g := by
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
    ZFSet.pair ∅ n ∈ h ∧ (∀ m ∈ κ, ZFSet.pair ∅ m ∈ h → m = n) ∧
      ∃ y ∈ κ, ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e
  have hL (i : ℕ) : Definable1 N (L i) := by
    have := hz i
    unfold L
    zfdef
  -- The code of a function with a label.
  let F (i : ℕ) (f : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun β n ↦ ∃ y ∈ κ,
    ZFSet.pair β y ∈ f ∧ ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e) κ κ
  have hF {i : ℕ} {f β n : ZFSet.{u}} : ZFSet.pair β n ∈ F i f ↔ β ∈ κ ∧ n ∈ κ ∧ ∃ y ∈ κ,
      ZFSet.pair β y ∈ f ∧ ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e := pair_mem_pairSep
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
      ∃ α ∈ κ, CountablyBounded N α ∧ ClosedFor P α ∧ L i α ∧
        ZFSet.pair α (restrict (F i f) α) ∈ g₀ := by
    obtain ⟨α, hα, hb, hcl, hgα⟩ := hgs _ (hFN i hf) (hFf i hff) P hP.definable hP.cofinal hP.mono
    have hmem : ZFSet.pair α (restrict (F i f) α) ∈ g₀ :=
      (pair_mem_iff_eq_apply hgf hα).mpr hgα.symm
    have h0α : ∅ ∈ α := by
      obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
      rcases (isOrdinal_aleph2In.mem h0κ).mem_trichotomous (isOrdinal_aleph2In.mem hα)
        with h | h | h
      · exact h
      · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
      · exact (ZFSet.notMem_empty _ h).elim
    obtain ⟨n, hn, hu⟩ := (hFf i hff).2 ∅ h0κ
    obtain ⟨-, hnκ, y, hy, -, h⟩ := hF.mp hn
    exact ⟨α, hα, hb, hcl, ⟨_, hgα ▸ apply_mem_codomain hgf hα, hmem, n, hnκ,
      pair_mem_restrict.mpr ⟨hn, h0α⟩, fun m _ hm ↦ hu m (pair_mem_restrict.mp hm).1,
      y, hy, h⟩, hmem⟩
  let c := ZFSet.prod κ {(∅ : ZFSet.{u})}
  have hc : c ∈ N := prod_mem h2 (singleton_mem h0)
  have hcf : ZFSet.IsFunc κ κ c := by
    refine ⟨fun p hp ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ h0κ⟩
  refine ⟨fun i ↦ ZFSet.sep (L i) κ, ?_, fun i ↦ ⟨sep_mem_of_definable (hL i) h2,
    fun P hP ↦ ?_, ?_⟩⟩
  · intro i j hij α hα hα'
    obtain ⟨_, h, -, hh, n, hn, -, hu, y, hy, he'⟩ := ZFSet.mem_sep.mp hα
    obtain ⟨_, h', -, hh', m, hm, h0m, -, y', hy', he''⟩ := ZFSet.mem_sep.mp hα'
    obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ hh hh'
    obtain rfl := hu _ hm h0m
    exact hij (hinj hy hy' hn he' he'').1
  · obtain ⟨α, hα, hb, hcl, hl, -⟩ := key i hc hcf hP
    exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨hα, hl⟩, hb, hcl⟩
  -- The guesses at the stages with label i.
  let R (α z : ZFSet.{u}) : Prop := L i α ∧ ∃ h ∈ W, ZFSet.pair α h ∈ g₀ ∧ ∃ β ∈ κ, ∃ y ∈ κ,
    z = ZFSet.pair β y ∧ ∃ n ∈ κ, ZFSet.pair β n ∈ h ∧
      ZFSet.pair (ZFSet.pair (zfNat i) y) n ∈ e
  have hR : Definable2 N R := by
    have := hz i
    have hl := hL i
    unfold R
    zfdef [hl]
  let Γ (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (R α) (ZFSet.prod κ κ)
  have hΓ {α : ZFSet.{u}} (hα : α ∈ κ) : Γ α ∈ W :=
    have hαN := trans h2 hα
    (mem_powersetIn hκκ).mpr ⟨sep_mem_of_definable (by zfdef [hR]) hκκ, ZFSet.sep_subset⟩
  let g := ZFSet.pairSep (fun α G ↦ ∀ z ∈ ZFSet.prod κ κ, z ∈ G ↔ R α z) κ W
  have hg : g ∈ N := pairSep_mem (by zfdef [hR]) h2 hW
  have hgm {α G : ZFSet.{u}} (hα : α ∈ κ) : ZFSet.pair α G ∈ g ↔ G = Γ α := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, hG, h⟩ ↦ ZFSet.ext fun z ↦ ?_, ?_⟩
    · rw [ZFSet.mem_sep]
      exact ⟨fun hz ↦ ⟨((mem_powersetIn hκκ).mp hG).2 hz,
        (h z (((mem_powersetIn hκκ).mp hG).2 hz)).mp hz⟩, fun ⟨h1, h2⟩ ↦ (h z h1).mpr h2⟩
    · rintro rfl
      exact ⟨hα, hΓ hα, fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩
  have hgf' : ZFSet.IsFunc κ W g := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ⟨Γ α, (hgm hα).mpr rfl, fun G h ↦ (hgm hα).mp h⟩⟩
    obtain ⟨α, hα, G, hG, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hα, hG⟩
  refine ⟨g, hg, ⟨hgf', fun f hf hff P hP hcof hmono ↦ ?_⟩, fun α hα h ↦ ?_⟩
  · obtain ⟨α, hα, hb, hcl, hVα, hm⟩ := key i hf hff ⟨hP, hcof, hmono⟩
    refine ⟨α, hα, hb, hcl, ((pair_mem_iff_eq_apply hgf' hα).mp ((hgm hα).mpr rfl)).symm.trans ?_⟩
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, -, h, -, hh, β, hβ, y, hy, rfl, n, hn, hβn, he'⟩
      obtain rfl : h = restrict (F i f) α := ((pair_mem_iff_eq_apply hgf hα).mp hh).trans
        ((pair_mem_iff_eq_apply hgf hα).mp hm).symm
      obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβn
      obtain ⟨-, -, y', hy', hfy, h3⟩ := hF.mp h1
      exact pair_mem_restrict.mpr ⟨(hinj hy hy' hn he' h3).2 ▸ hfy, h2⟩
    · intro hz
      obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hz
      obtain ⟨hxκ, hyκ⟩ := ZFSet.pair_mem_prod.mp (hff.1 hz)
      obtain ⟨n, hn, -⟩ := hef.2 _ (hpair (i := i) hyκ)
      have hnκ := (ZFSet.pair_mem_prod.mp (hef.1 hn)).2
      exact ⟨hff.1 hz, hVα, _, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2, hm, x, hxκ, y, hyκ, rfl, n,
        hnκ, pair_mem_restrict.mpr ⟨hF.mpr ⟨hxκ, hnκ, y, hyκ, hz, hn⟩, hx⟩, hn⟩
  · refine (hgm hα).mpr (ZFSet.ext fun z ↦ iff_of_false (ZFSet.notMem_empty z) fun hz ↦ ?_)
    exact h (ZFSet.mem_sep.mpr ⟨hα, (ZFSet.mem_sep.mp hz).2.1⟩)

/-- Two disjoint reaching sets and a guessing sequence empty outside a third set. -/
theorem exists_guess_beside_reaching (hD : DiamondStatIn N) :
    ∃ T ∈ N, ∃ T' ∈ N, ∃ U ∈ N, ∃ g ∈ N, Reaching N T ∧ Reaching N T' ∧ IsGuessingSequence N g ∧
      (∀ α ∈ T, α ∉ T' ∧ α ∉ U) ∧ (∀ α ∈ T', α ∉ U) ∧
      ∀ α ∈ aleph2In N, α ∉ U → ZFSet.pair α ∅ ∈ g := by
  obtain ⟨U, hd, h⟩ := exists_disjoint_guesses hD
  obtain ⟨g, hg, hgg, hu⟩ := (h 2).2.2
  exact ⟨_, (h 0).1, _, (h 1).1, _, (h 2).1, g, hg, (h 0).2.1, (h 1).2.1, hgg,
    fun α hα ↦ ⟨hd 0 1 (by decide) α hα, hd 0 2 (by decide) α hα⟩, hd 1 2 (by decide), hu⟩

end TopologyByExample.TrivialGluing
