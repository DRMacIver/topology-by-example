/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.NewData
public import TopologyByExample.Forcing.RandomSplitting.Strong
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The uniform covering property and new reals

The uniform covering property holds for the data given by new Cohen reals along a set of the smaller
model, and adding Cohen reals keeps the property for data in the smaller model.

* `exists_value`: some value of a function belongs only to cells which are stationary;
* `IsGenExt.cohen_strongIn_new`, `IsGenExt.cohen_strongIn`.

The second half of the proof for new data is adapted from the proof of `IsGenExt.cohen_new`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M N N' : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel N']
  {S T F e h d s r Y B K U r₀ : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- On each stationary set some value of a function belongs only to sets `U_k` which contain the
values at stationarily many members of the set. -/
theorem exists_value (hT : T ∈ N) (hTs : IsStationaryIn N T) (hB : B ∈ N) (hK : K ∈ N)
    (hKc : IsCountableIn N K) (hU : U ∈ N) (hr : r ∈ N) (hTr : T ⊆ supp (aleph1In N) B r) :
    ∃ δ ∈ T, ∃ ρ ∈ B, ZFSet.pair δ ρ ∈ r ∧ ∀ k ∈ K, ZFSet.pair k ρ ∈ U →
      IsStationaryIn N
        (ZFSet.sep (fun γ ↦ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧ ZFSet.pair γ ρ ∈ r) T) := by
  have hO := aleph1In_mem (M := N)
  have hPw := powersetIn_mem hO
  have hcl := definable_club (M := N)
  by_contra! hno
  have key {k : ZFSet.{u}} (h : ¬ IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ ρ ∈ B,
      ZFSet.pair k ρ ∈ U ∧ ZFSet.pair γ ρ ∈ r) T)) : ∃ C ∈ powersetIn N (aleph1In N),
        IsClubIn N C ∧ ∀ γ ∈ C, γ ∈ T → ∀ ρ ∈ B, ZFSet.pair k ρ ∈ U → ZFSet.pair γ ρ ∉ r := by
    by_contra! h'
    refine h ⟨fun γ hγ ↦ hTs.1 (ZFSet.mem_sep.mp hγ).1, fun C hC hCc ↦ ?_⟩
    obtain ⟨γ, h1, h2, h3⟩ := h' C ((mem_powersetIn hO).mpr ⟨hC, hCc.1⟩) hCc
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨h2, h3⟩, h1⟩
  obtain ⟨k, hk, hs⟩ := hTs.press_countable hT hK hKc (R := fun k γ ↦ (∃ ρ ∈ B,
    ZFSet.pair k ρ ∈ U ∧ ZFSet.pair γ ρ ∈ r) ∧ ∃ C ∈ powersetIn N (aleph1In N), IsClubIn N C ∧
      ∀ γ ∈ C, γ ∈ T → ∀ ρ ∈ B, ZFSet.pair k ρ ∈ U → ZFSet.pair γ ρ ∉ r) (by tvdef [hcl])
    fun γ hγ ↦ by
      obtain ⟨-, ρ, hρ, h1⟩ := mem_supp.mp (hTr hγ)
      obtain ⟨k, hk, h2, h3⟩ := hno γ hγ ρ hρ h1
      exact ⟨k, hk, ⟨ρ, hρ, h2, h1⟩, key h3⟩
  obtain ⟨γ, hγ, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, -, C, hC, hCc, hCn⟩ := ZFSet.mem_sep.mp hγ
  obtain ⟨δ, hδ, hδC⟩ := hs.2 C ((mem_powersetIn hO).mp hC).1 hCc
  obtain ⟨hδT, ⟨ρ, hρ, h1, h2⟩, -⟩ := ZFSet.mem_sep.mp hδ
  exact hCn δ hδC hδT ρ hρ h1 h2

/-- The condition `p` mentions at `γ` only numbers of members of `F`. -/
def Sparse (N : Set ZFSet.{u}) [TransitiveModel N] (e d F p γ : ZFSet.{u}) : Prop :=
  ∀ η ∈ γ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair γ η) n ∈ e → ∀ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair γ n) ξ ∈ d → ∀ i ∈ two, ZFSet.pair ξ i ∈ p → η ∈ F

theorem definable_sparse (he : e ∈ N) (hd : d ∈ N) :
    Definable3 N (fun F p γ ↦ Sparse N e d F p γ) := by
  have hO := aleph1In_mem (M := N)
  have h2 := two_mem N
  have hw := omega_mem (M := N)
  unfold Sparse
  tvdef

theorem exists_sparse (hi : IsIndexing (aleph1In N) e) (hd : IsBlocks N d) {p γ : ZFSet.{u}}
    (hp : p ∈ cohen N) (hγ1 : γ ∈ aleph1In N) :
    ∃ F ∈ finSubsetsIn N (aleph1In N), F ⊆ γ ∧ Sparse N e d F p γ := by
  have hO := aleph1In_mem (M := N)
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  have hfin : {η | η ∈ γ ∧ ∃ i, ZFSet.pair (place d γ (zfNat (idx e γ η))) i ∈ p}.Finite := by
    refine Set.Finite.of_finite_image (f := fun η ↦ place d γ (zfNat (idx e γ η)))
      ((finite_dom_cohen hp).subset ?_) fun a ha b hb hab ↦ ?_
    · rintro _ ⟨η, ⟨-, h⟩, rfl⟩
      exact h
    · exact hi.idx_injective hγ1 ha.1 hb.1 (zfNat_injective (hd.place_inj hγ1 hγ1
        (hwm (zfNat_mem_omega _)) (hwm (zfNat_mem_omega _)) hab).2)
  obtain ⟨F, hF, hFm⟩ := exists_mem_finSubsetsIn hO hfin fun η hη ↦ mem_aleph1_trans hη.1 hγ1
  refine ⟨F, hF, fun η hη ↦ ((hFm η).mp hη).1,
    fun η hη n hn h4 ξ _ h5 i _ h6 ↦ (hFm η).mpr ⟨hη, i, ?_⟩⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  rw [(hi.pair_mem_iff hγ1 hη).mp h4]
  rwa [(hd.pair_iff hγ1 (hwm hn)).mp h5] at h6

/-- If below `r₀` conditions which mention only numbers of members of `F` force stationarily many
ordinals into `S`, then `F` works for `S`. -/
theorem IsGenExt.cohen_works (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hd : IsBlocks N d) (hs : s ∈ N) {γ₀ : ZFSet.{u}}
    (hγ₀ : γ₀ ∈ aleph1In N) (hdata : ∀ δ ∈ aleph1In N, γ₀ ∈ δ → ∀ n ∈ ZFSet.omega.{u},
      ZFSet.pair δ n ∈ h ↔ ¬(Bit H (place d δ n) {∅} ↔ δ ∈ s))
    (hF : F ∈ finSubsetsIn N (aleph1In N)) (hY : Y ∈ N)
    (hYm : ∀ p ∈ cohen N, ∀ q ∈ cohen N, ∀ i, ZFSet.pair q p ∈ cohenLe N → ZFSet.pair p i ∈ Y →
      ZFSet.pair q i ∈ Y) (hYS : ∀ δ ∈ aleph1In N, ∀ q ∈ H, ZFSet.pair q δ ∈ Y → δ ∈ S)
    (hr : r₀ ∈ H) (hs4 : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ cone (cohen N) (cohenLe N) r₀,
      (ZFSet.pair p γ ∈ Y ∧ Sparse N e d F p γ) ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ cohenSupp N r₀)
        (aleph1In N))) : Works N' e h S F := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hdN := hd.mem
  have h1 := hX.aleph1_eq
  have hγ₀N := trans hO hγ₀
  have hP := cohen_mem (N := N)
  have h0N := empty_mem N
  have h1N := one_mem N
  have h2N := two_mem N
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  obtain ⟨C, hC, hCc, hCm⟩ := hd.exists_club
  have hrP := hX.subset r₀ hr
  have hs5 := (hs4.inter_club hC hCc).above hγ₀
  have hFN := mem_of_mem_finSubsetsIn hO hF
  refine hX.works_of_dense hi (Φ := fun q β ↦ ∃ δ ∈ aleph1In N, β ∈ δ ∧ γ₀ ∈ δ ∧
      ZFSet.pair q δ ∈ Y ∧
      ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ η) n ∈ e →
        (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ β) m ∈ e → m ∉ n) → η ∈ F ∨
          ∀ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d →
            (δ ∈ s ∧ ZFSet.pair ξ ∅ ∈ q) ∨ (δ ∉ s ∧ ZFSet.pair ξ {∅} ∈ q))
      (by tvdef) hr (fun β hβ q hq hqr ↦ ?_) fun β hβ q hq hΦ ↦ ?_
  · have hrq := (pair_mem_cohenLe.mp hqr).2.2
    obtain ⟨α, hα, hαb⟩ :=
      exists_aleph1In_above_finite ((finite_dom_cohen hq).insert β) fun x hx ↦ by
      rcases hx with rfl | ⟨i, hx⟩
      exacts [hβ, (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hq).2.1 hx)).1]
    obtain ⟨γ, hγ, hαγ⟩ := hs5.2 _ (isClubIn_above hα).1 (isClubIn_above hα).2
    have hαγ := (ZFSet.mem_sep.mp hαγ).2
    have hγ1 := hs5.1 hγ
    have hbγ {x : ZFSet.{u}} (hx : x ∈ insert β {ξ | ∃ i, ZFSet.pair ξ i ∈ q}) : x ∈ γ :=
      mem_aleph1In_trans hγ1 (hαb x hx) hαγ
    obtain ⟨hγ', hγ₀γ⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨hγ', hγC⟩ := ZFSet.mem_inter.mp hγ'
    obtain ⟨-, p, hp, ⟨hpY, hpF⟩, hps⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨hpP, hrp⟩ := (mem_cone_cohen hrP).mp hp
    have hu : p ∪ q ∈ cohen N := union_mem_cohen hpP hq fun ξ i hi j hj h2 h3 ↦ by
      have hξ := hbγ (.inr ⟨j, h3⟩)
      have h4 : ZFSet.pair ξ i ∈ r₀ := by
        by_contra h4
        exact hps ξ hξ (mem_cohenSupp.mpr ⟨hpP, mem_aleph1_trans hξ hγ1, i, hi, h2, h4⟩)
      exact cohen_unique hq (hrq h4) h3
    obtain ⟨v, hv, hv0, hv1⟩ : ∃ v ∈ two, (γ ∈ s → v = ∅) ∧ (γ ∉ s → v = {∅}) := by
      by_cases h : γ ∈ s
      · exact ⟨∅, mem_two.mpr (.inl rfl), fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨{∅}, mem_two.mpr (.inr rfl), fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
    let A := {ξ | (∀ j, ZFSet.pair ξ j ∉ p) ∧ ∃ η, (η ∈ γ ∧ idx e γ η < idx e γ β + 1) ∧
      place d γ (zfNat (idx e γ η)) = ξ}
    obtain ⟨q', hq', h2, h3⟩ := exists_cohen_extend hu hv (A := A)
      (((hi.finite_lt hγ1 _).image fun η ↦ place d γ (zfNat (idx e γ η))).subset
        fun ξ hξ ↦ hξ.2) (fun ξ ⟨_, η, _, h⟩ ↦ h ▸ hd.place_mem hγ1 (hwm (zfNat_mem_omega _)))
      fun ξ ⟨h4, η, _, h⟩ j hj ↦ by
        rcases ZFSet.mem_union.mp hj with hj | hj
        · exact h4 j hj
        · exact (hCm γ hγC _ (hwm (zfNat_mem_omega _))).1 (h ▸ hbγ (.inr ⟨j, hj⟩))
    have hpq' : p ⊆ q' := fun z hz ↦ h2 (ZFSet.mem_union.mpr (.inl hz))
    refine ⟨q', hq', pair_mem_cohenLe.mpr ⟨hq', hq, fun z hz ↦
      h2 (ZFSet.mem_union.mpr (.inr hz))⟩, γ, hγ1, hbγ (.inl rfl), hγ₀γ,
      hYm p hpP q' hq' γ (pair_mem_cohenLe.mpr ⟨hq', hpP, hpq'⟩) hpY,
      fun η hη n hn h4 h5 ↦ ?_⟩
    by_cases h6 : ∃ i, ZFSet.pair (place d γ n) i ∈ p
    · obtain ⟨i, h6⟩ := h6
      exact .inl (hpF η hη n hn h4 _ (hd.place_mem hγ1 (hwm hn))
        ((hd.pair_iff hγ1 (hwm hn)).mpr rfl) i
          (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hpP).2.1 h6)).2 h6)
    · refine .inr fun ξ _ h7 ↦ ?_
      obtain rfl := (hd.pair_iff hγ1 (hwm hn)).mp h7
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hk := (hi.pair_mem_iff hγ1 hη).mp h4
      have h8 := h5 _ (zfNat_mem_omega _) ((hi.pair_mem_iff hγ1 (hbγ (.inl rfl))).mpr rfl)
      have h9 := h3 (place d γ (zfNat k)) ⟨fun j hj ↦ h6 ⟨j, hj⟩, η, ⟨hη, by
        have := mt zfNat_mem_iff.mpr h8
        lia⟩, by rw [hk]⟩
      by_cases h : γ ∈ s
      · exact .inl ⟨h, hv0 h ▸ h9⟩
      · exact .inr ⟨h, hv1 h ▸ h9⟩
  · obtain ⟨δ, hδ, hβδ, hγ₀δ, hqY, hΦ⟩ := hΦ
    refine ⟨{δ}, singleton_mem_finSubsetsIn hO hδ, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸
      hYS δ hδ q hq hqY, coversBy_singleton hβδ fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hΦ η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h2 ↦ (hdata δ hδ hγ₀δ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · rcases h2 _ (hd.place_mem hδ (hwm hn)) ((hd.pair_iff hδ (hwm hn)).mpr rfl) with
        ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact fun h5 ↦ zero_ne_one (Bit.unique hX ⟨q, hq, h4⟩ (h5.mpr h3))
      · exact fun h5 ↦ h3 (h5.mp ⟨q, hq, h4⟩)

/-- **New data.** The uniform covering property holds for the data given by the new reals along a
set `s` of the smaller model. -/
theorem IsGenExt.cohen_strongIn_new (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hN : M ⊆ N) (hO₁ : aleph1In N = aleph1In M)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hd : IsBlocks N d) (hs : s ∈ N) {γ₀ : ZFSet.{u}} (hγ₀ : γ₀ ∈ aleph1In N)
    (hdata : ∀ δ ∈ aleph1In N, γ₀ ∈ δ → ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔
      ¬(Bit H (place d δ n) {∅} ↔ δ ∈ s)) : StrongIn M N' e h := by
  intro B hB hBi K hK hKc U hU r hr hrs hst
  have hO := aleph1In_mem (M := N)
  have hN' := hX.subset_model
  have h1 := hX.aleph1_eq
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_prod hN hB hO₁ hBi hr
  have hrT {γ ρ : ZFSet.{u}} (h1 : γ ∈ aleph1In N) (h2 : ρ ∈ B) :=
    hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩)
  have hBN := hN hB
  have hUN := hN hU
  have hYN := hN' hY
  have hBN' := hN' hBN
  have hUN' := hN' hUN
  have hsd : Definable3 N' (fun F p γ ↦ Sparse N e d F p γ) := by
    have h3 := definable_sparse (N := N') (hN' he) (hN' hd.mem)
    unfold Sparse at h3 ⊢
    rwa [h1] at h3
  obtain ⟨G, hG, hGm⟩ := hH
  have hSm := supp_mem (hN' hO) hBN' hr
  rw [← h1] at hSm
  have hΨ : Definable2 N' (fun F γ ↦ ∃ p ∈ G, (∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) ∧
      Sparse N e d F p γ) := by
    tvdef [hsd]
  obtain ⟨F, hF, hsF⟩ := hst.press_finite hSm hΨ fun γ hγ ↦ by
      obtain ⟨h2, ρ, hρ, h3⟩ := mem_supp.mp hγ
      rw [h1] at h2
      obtain ⟨p, hp, h4⟩ := (hrT h2 hρ).mp h3
      obtain ⟨F, hF, h5, h6⟩ := exists_sparse hi hd (hX.subset p hp) h2
      exact ⟨F, h1.symm ▸ fin_up hN' hO hF, h5, p, (hGm p).mpr hp, ⟨ρ, hρ, h4⟩, h6⟩
  have hFN' := mem_of_mem_finSubsetsIn aleph1In_mem hF
  have hT' : ZFSet.sep (fun γ ↦ ∃ p ∈ G, (∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) ∧
      Sparse N e d F p γ) (supp (aleph1In N') B r) ∈ N' :=
    sep_mem_of_definable (by tvdef [hΨ]) hSm
  obtain ⟨δ, hδ, ρ, hρ, hδr, hcell⟩ := exists_value hT' hsF hBN' (hN' (hN hK))
    (let ⟨f, hf, hf'⟩ := hKc; ⟨f, hN' (hN hf), hf'⟩) hUN' hr ZFSet.sep_subset
  refine ⟨δ, hsF.1 hδ, ρ, hρ, hδr, F, hF, fun k hk hkρ α hα ↦ ?_⟩
  rw [h1] at hF hα ⊢
  have hF := fin_down hN' hO hF
  have hkN := trans (hN hK) hk
  have hαN := trans hO hα
  have hkN' := hN' hkN
  have hαN' := hN' hαN
  have hstk := (hcell k hk hkρ).above (h1.symm ▸ hα)
  have hYm {p γ : ZFSet.{u}} : ZFSet.pair p γ ∈ ZFSet.pairSep (fun p γ ↦ α ∈ γ ∧ ∃ ρ ∈ B,
      ZFSet.pair k ρ ∈ U ∧ ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (cohen N) (aleph1In N) ↔
        p ∈ cohen N ∧ γ ∈ aleph1In N ∧ α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧
          ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y := pair_mem_pairSep
  have hYk : ZFSet.pairSep (fun p γ ↦ α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧
      ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (cohen N) (aleph1In N) ∈ N :=
    pairSep_mem (by tvdef) cohen_mem hO
  have hYkN := hN' hYk
  obtain ⟨r₀, hr₀, hs4⟩ := hX.exists_root ⟨G, hG, hGm⟩ (Φ := fun p γ ↦
    ZFSet.pair p γ ∈ ZFSet.pairSep (fun p γ ↦ α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧
      ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (cohen N) (aleph1In N) ∧ Sparse N e d F p γ)
    (by generalize ZFSet.pairSep _ _ _ = E at *; tvdef [hsd])
    (sep_mem_of_definable (by tvdef) (sep_mem_of_definable (by tvdef) hT')) hstk fun γ hγ ↦ by
      obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨h2, ρ', hρ', h4, h5⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨h2, p, hp, ⟨ρ₁, hρ₁, h6⟩, h7⟩ := ZFSet.mem_sep.mp h2
      have h8 := (mem_supp.mp h2).1
      have hp := (hGm p).mp hp
      obtain rfl := hrs γ h8 ρ₁ hρ₁ ρ' hρ' ((hrT (h1 ▸ h8) hρ₁).mpr ⟨p, hp, h6⟩) h5
      exact ⟨p, hp, hYm.mpr ⟨hX.subset p hp, h1 ▸ h8, h3, ρ₁, hρ₁, h4, h6⟩, h7⟩
  refine hX.cohen_works hi he hd hs hγ₀ hdata hF hYk (fun p hp q hq γ h2 h3 ↦ ?_)
    (fun γ hγ q hq h2 ↦ ?_) hr₀ hs4
  · obtain ⟨-, h4, h5, ρ', h6, h7, h8⟩ := hYm.mp h3
    exact hYm.mpr ⟨hq, h4, h5, ρ', h6, h7, hT.mono p hp q hq _ h2 h8⟩
  · obtain ⟨-, h4, h5, ρ', h6, h7, h8⟩ := hYm.mp h2
    exact mem_cell.mpr ⟨h4, h5, ρ', h6, h7, (hrT h4 h6).mpr ⟨q, hq, h8⟩⟩

/-- **Old data.** Adding Cohen reals keeps the uniform covering property. -/
theorem IsGenExt.cohen_strongIn (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hN : M ⊆ N) (hO₁ : aleph1In N = aleph1In M)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hc : StrongIn M N e h) :
    StrongIn M N' e h := by
  intro B hB hBi K hK hKc U hU r hr hrs hst
  have hN' := hX.subset_model
  have h1 := hX.aleph1_eq
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_prod hN hB hO₁ hBi hr
  have hBN' := hN' (hN hB)
  have hYN := hN' hY
  obtain ⟨r₀, hr₀, hs⟩ := hX.exists_root hH (Φ := fun p γ ↦ ∃ ρ ∈ B,
    ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (by tvdef) (supp_mem aleph1In_mem hBN' hr) hst fun γ hγ ↦ by
      obtain ⟨h2, ρ, hρ, h3⟩ := mem_supp.mp hγ
      obtain ⟨p, hp, h4⟩ := (hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ h2, hρ⟩)).mp h3
      exact ⟨p, hp, ρ, hρ, h4⟩
  exact (hX.below hr₀).uniformAt_of_supports (hasSupports_cohen (hX.subset r₀ hr₀)) hN hc hi he hh
    hB hBi hK hKc hU hY (hX.isTable_below hr₀ hT) hs

end TopologyByExample.IndependentSplitting
