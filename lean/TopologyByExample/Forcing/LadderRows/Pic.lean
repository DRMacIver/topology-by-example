/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.OffCoordinate
public import TopologyByExample.Forcing.LadderRows.Total
public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# The isomorphism condition for the poset uniformising a ladder system

Let `h` be an isomorphism between two countable elementary submodels of the same height `δ ∉ E`
which fixes the poset. If `s` is the union of a generic filter for the first submodel, then the
union of `s` with its image under `h` is a condition. Indeed, two colourings of the first
submodel with the same image under the identity and `h` are equal, and all functions of the union
have domain `δ`, where nothing has to be guessed. If `δ` were in `E`, then two different
colourings could have the same values below `δ`, and the condition would fail.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit IndependentSplitting ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p θ K₁ K₂ h f g y k : ZFSet.{u}}

/-- Triples of numbers and countable ordinals are hereditarily countable. -/
private theorem tri_hered {d n : ZFSet.{u}} (hd : d ∈ aleph1In V) (hn : n ∈ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) : tri d n k ∈ heredCardLtIn V (aleph1In V) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := V)
  have hω {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : m ∈ heredCardLtIn V (aleph1In V) :=
    ordinal_mem_heredCardLtIn h1 hc (omega_subset_aleph1In hm)
  have hp {a b : ZFSet.{u}} := pair_mem_heredCardLtIn (M := V) (x := a) (y := b) h1
    isRegularCardinalIn_aleph1In omega_mem_aleph1In
  exact hp (hp (ordinal_mem_heredCardLtIn h1 hc hd) (hω hn)) (hω hk)

/-- A colouring of the first submodel which is the image of a colouring of the first submodel is
fixed. -/
private theorem colour_eq (H : IsoPair V θ K₁ K₂ h) (hf : Colour (aleph1In V) f) (hfK : f ∈ K₁)
    (hg : Colour (aleph1In V) g) (hgK : g ∈ K₁) (he : f = apply h g) : g = f := by
  have hsub {A B : ZFSet.{u}} (hA : A ∈ K₁) (hB : B ∈ K₁) (hAB : ∀ x ∈ K₁, x ∈ A → x ∈ B) :
      A ⊆ B := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyB⟩ := H.model₁.witness hA (P := fun x ↦ x ∉ B)
      (PureDelta0.mem 0 1).not [B] (by simpa using hB) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyB (hAB y hy hyA)
  have hh {A z : ZFSet.{u}} (hA : Colour (aleph1In V) A) (hz : z ∈ A) :
      z ∈ heredCardLtIn V (aleph1In V) := by
    obtain ⟨d, hd, n, hn, k, hk, rfl⟩ := hA.sub z hz
    exact tri_hered hd hn hk
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ hsub hgK hfK (fun y hy hyS ↦ ?_) hx,
    fun hx ↦ hsub hfK hgK (fun y hy hyT ↦ ?_) hx⟩
  · exact he ▸ H.fix hy (hh hg hyS) ▸ (H.mem_iff hy hgK).mp hyS
  · refine (H.mem_iff hy hgK).mpr ?_
    rw [H.fix hy (hh hf hyT), ← he]
    exact hyT

/-- **The isomorphism condition at heights outside `E`.** -/
theorem System.picFor (S : System V E L) (H : IsoPair V θ K₁ K₂ h)
    (hE : Model.height V K₁ ∉ E) :
    PicFor (ladderPoset V (param (aleph1In V) E L)) θ K₁ h := by
  intro _ hP hL hhP hhL p hp hpK
  change conds V (param (aleph1In V) E L) ∈ K₁ at hP
  set P := conds V (param (aleph1In V) E L) with hPdef
  change apply h P = P at hhP
  set δ := Model.height V K₁ with hδ
  have hK := H.model₁
  have hKV := H.left.1
  have hδ1 : δ ∈ aleph1In V := hK.height_mem
  have hPV : P ∈ V := conds_mem
  obtain ⟨u, hup, hu⟩ := S.exists_lower hK hP hp hpK
  have huP := hup.mem_left
  obtain ⟨huV, hug, huc⟩ := S.mem_conds.mp huP
  -- the generic filter on the submodel
  let U : Set ZFSet.{u} := {d | d ∈ P ∧ d ∈ K₁ ∧ d ⊆ u}
  have hUg {d : ZFSet.{u}} (hd : d ∈ U) := (S.mem_conds.mp hd.1).2
  have hUs {d t : ZFSet.{u}} (hd : d ∈ U) (ht : t ∈ d) : t ∈ K₁ :=
    hK.countable_subset hd.2.1 (hUg hd).2 ht
  have hdense {D : ZFSet.{u}} (hDN : D ∈ K₁) (hDs : D ⊆ P)
      (hDd : (ladderPoset V (param (aleph1In V) E L)).IsDense D) : ∃ d ∈ D, d ∈ U := by
    obtain ⟨d, hd, hdK, h⟩ := hu D hDN hDs hDd
    exact ⟨d, hd, hDs hd, hdK, (le_iff.mp h).2.2⟩
  -- the image of a condition
  have himg {d : ZFSet.{u}} (hd : d ∈ U) : apply h d ∈ P := hhP ▸ (H.mem_iff hd.2.1 hP).mp hd.1
  have hcomp {d t : ZFSet.{u}} (hd : d ∈ U) (ht : t ∈ d) : ∃ f y k, t = cell f y k ∧ f ∈ K₁ ∧
      Colour (aleph1In V) f ∧ y ∈ δ ∧ apply h (cell f y k) = cell (apply h f) y k := by
    obtain ⟨f, y, k, rfl, -, hf, hy, hk⟩ := S.exists_cell hd.1 ht
    obtain ⟨hfK, hyk⟩ := hK.unpair (hUs hd ht)
    obtain ⟨hyK, hkK⟩ := hK.unpair hyk
    have h1 : aleph1In V ∈ V := aleph1In_mem
    refine ⟨f, y, k, rfl, hfK, hf, ZFSet.mem_inter.mpr ⟨hyK, hy⟩, ?_⟩
    rw [cell, H.map_pair hfK hyk, H.map_pair hyK hkK,
      H.fix hyK (ordinal_mem_heredCardLtIn h1 isCardinalIn_aleph1In hy),
      H.fix hkK (ordinal_mem_heredCardLtIn h1 isCardinalIn_aleph1In (omega_subset_aleph1In hk))]
  have hmem {d g y k : ZFSet.{u}} (hd : d ∈ U) : cell g y k ∈ apply h d ↔
      ∃ f, cell f y k ∈ d ∧ apply h f = g := by
    rw [H.mem_image hd.2.1 (hUg hd).2]
    constructor
    · rintro ⟨t, ht, he⟩
      obtain ⟨f, y', k', rfl, -, -, -, h'⟩ := hcomp hd ht
      obtain ⟨hf, rfl, rfl⟩ := cell_inj.mp (h'.symm.trans he)
      exact ⟨f, ht, hf⟩
    · rintro ⟨f, ht, rfl⟩
      obtain ⟨f', y', k', he, -, -, -, h'⟩ := hcomp hd ht
      obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
      exact ⟨_, ht, h'⟩
  let C := K₁ ∪ K₂
  have hCV : C ∈ V := union_mem hKV H.right.1
  let q := ZFSet.sep (fun t ↦ ∃ d ∈ P, d ∈ K₁ ∧ d ⊆ u ∧ (t ∈ d ∨ ∃ d' ∈ V, ZFSet.pair d d' ∈ h ∧
    t ∈ d')) C
  have hhV := H.map_mem
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) hCV
  have hq {t : ZFSet.{u}} : t ∈ q ↔ ∃ d ∈ U, t ∈ d ∨ t ∈ apply h d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, d, hdP, hdK, hdu, h'⟩
      refine ⟨d, ⟨hdP, hdK, hdu⟩, h'.imp_right ?_⟩
      rintro ⟨d', -, hd', ht⟩
      exact (H.pair_mem_iff.mp hd').2.symm ▸ ht
    · rintro ⟨d, hd, h'⟩
      have hc := H.countable_image hd.2.1 (hUg hd).2
      refine ⟨h'.elim (fun ht ↦ ZFSet.mem_union.mpr (.inl (hUs hd ht))) fun ht ↦
        ZFSet.mem_union.mpr (.inr (H.model₂.countable_subset (H.image hd.2.1) hc ht)),
        d, hd.1, hd.2.1, hd.2.2, h'.imp_right fun ht ↦
          ⟨_, trans H.right.1 (H.image hd.2.1), H.pair_mem hd.2.1, ht⟩⟩
  -- every function of the union comes from a colouring of the first submodel
  have hsrc {g y k : ZFSet.{u}} (ht : cell g y k ∈ q) : ∃ f ∈ K₁, Colour (aleph1In V) f ∧ y ∈ δ ∧
      cell f y k ∈ u ∧ (f = g ∨ apply h f = g) := by
    obtain ⟨d, hd, ht | ht⟩ := hq.mp ht
    · obtain ⟨f, y', k', he, hf, hfc, hy, -⟩ := hcomp hd ht
      obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
      exact ⟨_, hf, hfc, hy, hd.2.2 ht, .inl rfl⟩
    · obtain ⟨f, ht, hfg⟩ := (hmem hd).mp ht
      obtain ⟨f', y', k', he, hf, hfc, hy, -⟩ := hcomp hd ht
      obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
      exact ⟨_, hf, hfc, hy, hd.2.2 ht, .inr hfg⟩
  have hsame {f f' g : ZFSet.{u}} (hf : f ∈ K₁) (hfc : Colour (aleph1In V) f) (hf' : f' ∈ K₁)
      (hfc' : Colour (aleph1In V) f') (h₁ : f = g ∨ apply h f = g) (h₂ : f' = g ∨ apply h f' = g) :
      f = f' := by
    rcases h₁ with rfl | rfl <;> rcases h₂ with h₂ | h₂
    · exact h₂.symm
    · exact (colour_eq H hfc hf hfc' hf' h₂.symm).symm
    · exact colour_eq H hfc' hf' hfc hf h₂
    · exact H.inj hf hf' h₂.symm
  have hqg : Good (aleph1In V) E L q := by
    refine ⟨fun t ht ↦ ?_, fun g y hy k hk k' hk' h₁ h₂ ↦ ?_, fun g y k ht z hz ↦ ?_,
      fun g d hd ⟨y₀, hy₀, k₀, _, h₀⟩ ha ↦ ?_⟩
    · obtain ⟨d, hd, ht | ht⟩ := hq.mp ht
      exacts [(hUg hd).1.sub t ht, (S.mem_conds.mp (himg hd)).2.1.sub t ht]
    · obtain ⟨f, hf, hfc, -, hu₁, hg⟩ := hsrc h₁
      obtain ⟨f', hf', hfc', -, hu₂, hg'⟩ := hsrc h₂
      obtain rfl := hsame hf hfc hf' hfc' hg hg'
      exact hug.uniq f y hy k hk k' hk' hu₁ hu₂
    · obtain ⟨d, hd, ht | ht⟩ := hq.mp ht
      · obtain ⟨k', hk', h'⟩ := (hUg hd).1.down g y k ht z hz
        exact ⟨k', hk', hq.mpr ⟨d, hd, .inl h'⟩⟩
      · obtain ⟨k', hk', h'⟩ := (S.mem_conds.mp (himg hd)).2.1.down g y k ht z hz
        exact ⟨k', hk', hq.mpr ⟨d, hd, .inr h'⟩⟩
    · obtain ⟨f, hf, hfc, -, -, hg⟩ := hsrc h₀
      have hdδ : d ⊆ δ := fun y hy ↦ by
        obtain ⟨_, _, h'⟩ := ha y hy
        obtain ⟨_, -, -, h', -⟩ := hsrc h'
        exact h'
      have hdm : d ∈ δ := by
        rcases lt_trichotomy_aleph1 (S.sub hd) hδ1 with h' | h' | h'
        exacts [h', (hE (h' ▸ hd)).elim, (ZFSet.mem_irrefl _ (hdδ h')).elim]
      obtain ⟨D, hDN, hDs, hDd, hD⟩ := dense_def S hK hP hf hfc hdm
      obtain ⟨r, hrD, hr⟩ := hdense hDN hDs hDd
      have hdef := hD r hrD
      rcases hg with rfl | rfl
      · obtain ⟨M, hM, hg⟩ := (hUg hr).1.guess f d hd ⟨y₀, hy₀, hdef y₀ hy₀⟩ hdef
        exact ⟨M, hM, fun m hm hMm y hy hL k hk hfk ↦
          hq.mpr ⟨r, hr, .inl (hg m hm hMm y hy hL k hk hfk)⟩⟩
      · have hdef' (y) (hy : y ∈ d) : Def (apply h r) (apply h f) y := by
          obtain ⟨k, hk, h'⟩ := hdef y hy
          exact ⟨k, hk, (hmem hr).mpr ⟨f, h', rfl⟩⟩
        obtain ⟨M, hM, hg⟩ := (S.mem_conds.mp (himg hr)).2.1.guess _ d hd
          ⟨y₀, hy₀, hdef' y₀ hy₀⟩ hdef'
        exact ⟨M, hM, fun m hm hMm y hy hL k hk hfk ↦
          hq.mpr ⟨r, hr, .inr (hg m hm hMm y hy hL k hk hfk)⟩⟩
  have hqP : q ∈ P := S.mem_conds.mpr ⟨hqV, hqg, isCountableIn_of_subset hqV hCV ZFSet.sep_subset
    (isCountableIn_union hKV H.right.1 H.left.2.1 H.right.2.1)⟩
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ P)
      (hd : (ladderPoset V (param (aleph1In V) E L)).IsDense D) : ∃ p ∈ U, p ∈ D ∧ p ∈ K₁ := by
    obtain ⟨d, hd, hdU⟩ := hdense hDK hs hd
    exact ⟨d, hdU, hd, hdU.2.1⟩
  have hle {d : ZFSet.{u}} (hd : d ∈ U) : (ladderPoset V (param (aleph1In V) E L)).Le q d :=
    le_iff.mpr ⟨hqP, hd.1, fun _ ht ↦ hq.mpr ⟨d, hd, .inl ht⟩⟩
  exact ⟨q, hle ⟨hp, hpK, (le_iff.mp hup).2.2⟩, generic_of_filter hqP hF fun d ↦ hle,
    moves_of_filter H hP hL hhL hF (fun d ↦ hle) fun d hd ↦
      le_iff.mpr ⟨hqP, himg hd, fun _ ht ↦ hq.mpr ⟨d, hd, .inr ht⟩⟩⟩

end TopologyByExample.Forcing.LadderPoset
