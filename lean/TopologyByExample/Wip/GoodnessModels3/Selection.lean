/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels3.Consistency
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# One ultrafilter in a transitive model for all steps

Let `Q` be a set of proposals in a transitive model. The relation `at'` gives each proposal places
in an ordinal `Δ`. Two relations give the requirements of a proposal and its additional
requirements. A place is safe if the additional requirements of proposals at this place can be added
whenever the requirements of these proposals are consistent with requirements from earlier places.

There is an ultrafilter in the model with the following property at all safe places: if its members
meet all requirements of a proposal at the place, then they meet the additional requirements. It is
given by a recursion of length `Δ` in the model. At each place a maximal set of proposals is chosen,
and their additional requirements are added if this is possible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {B D Q R X at' rq ht δ Δ : ZFSet.{u}}

/-- The place `δ` is safe: if the requirements of proposals in `F` at this place are consistent with
requirements from earlier places, then the additional requirements of the members of `F` can be
added. -/
def IsSafe (N : Set ZFSet.{u}) [TransitiveModel N] (B Q at' rq ht δ : ZFSet.{u}) : Prop :=
  ∀ F ∈ N, ∀ y₁ ∈ N, ∀ y₂ ∈ N, (∀ d ∈ F, d ∈ Q ∧ ZFSet.pair d δ ∈ at') →
    (∀ S ∈ y₁, S ∈ powersetIn N (fins ZFSet.omega) ∧ ((∃ ξ ∈ δ, ∃ d ∈ Q, ZFSet.pair d ξ ∈ at' ∧
      (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht)) ∨ ∃ d ∈ F, ZFSet.pair d S ∈ rq)) →
    (∀ S ∈ powersetIn N (fins ZFSet.omega), ∀ d ∈ F, ZFSet.pair d S ∈ rq → S ∈ y₁) →
    (∀ S ∈ y₂, S ∈ y₁ ∨ ∃ d ∈ F, ZFSet.pair d S ∈ ht) → ConIn N B y₁ → ConIn N B y₂

/-- Finitely many members of an ultrafilter in the model have a common element. -/
theorem exists_mem_all (hD : IsUltrafilterIn N D) {b : ZFSet.{u}} (hb : {x | x ∈ b}.Finite)
    (hbD : b ⊆ D) : ∃ n ∈ ZFSet.omega.{u}, ∀ A ∈ b, n ∈ A := by
  have key {s : Set ZFSet.{u}} (hs : s.Finite) (hsD : ∀ x ∈ s, x ∈ D) :
      ∃ A ∈ D, ∀ x ∈ s, A ⊆ x := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      rcases hD.ultra _ omega_mem fun _ h ↦ h with h | h
      exacts [⟨_, h, by simp⟩, ⟨_, h, by simp⟩]
    | @insert a s _ _ ih =>
      obtain ⟨A, hA, h⟩ := ih fun x hx ↦ hsD x (Set.mem_insert_of_mem _ hx)
      refine ⟨_, hD.inter _ hA _ (hsD a (Set.mem_insert _ _)), ?_⟩
      rintro x (rfl | hx) y hy
      exacts [(ZFSet.mem_inter.mp hy).2, h x hx (ZFSet.mem_inter.mp hy).1]
  obtain ⟨A, hA, h⟩ := key hb fun x hx ↦ hbD hx
  obtain ⟨n, hn, -, hnA⟩ := hD.often A hA ∅ ZFSet.omega_zero
  exact ⟨n, hn, fun x hx ↦ h x hx hnA⟩

/-- Requirements which are met by an ultrafilter are consistent. -/
theorem conIn_of_ultrafilter (hD : IsUltrafilterIn N D) (hBD : B ⊆ D)
    (h : ∀ S ∈ R, ∀ A ∈ D, MeetsIn S A) : ConIn N B R := by
  intro b hb hbB r hr hrR T hT hcov
  have hP (t : ZFSet.{u}) (ht : t ∈ T) : t ∈ N ∧ t ⊆ ZFSet.omega :=
    (mem_powersetIn omega_mem).mp ((mem_fins.mp hT).1 ht)
  by_cases hTD : ∃ t ∈ T, t ∈ D
  · obtain ⟨t, ht, htD⟩ := hTD
    exact ⟨t, ht, fun S hS ↦ h S (hrR hS) t htD⟩
  push Not at hTD
  have hc (t : ZFSet.{u}) (ht : t ∈ T) : ZFSet.omega \ t ∈ D :=
    (hD.ultra t (hP t ht).1 (hP t ht).2).resolve_left (hTD t ht)
  have hsub : ∀ x ∈ T, ZFSet.omega \ x ∈ powersetIn N ZFSet.omega := fun x hx ↦
    (mem_powersetIn omega_mem).mpr ⟨sdiff_mem omega_mem (hP x hx).1,
      fun y hy ↦ (ZFSet.mem_sdiff.mp hy).1⟩
  let c := ZFSet.sep (fun x ↦ ∃ t ∈ T, x = ZFSet.omega \ t) (powersetIn N ZFSet.omega)
  have hcf : {x | x ∈ c}.Finite := ((mem_fins.mp hT).2.image (ZFSet.omega \ ·)).subset
    fun x hx ↦ let ⟨t, ht, he⟩ := (ZFSet.mem_sep.mp hx).2; ⟨t, ht, he.symm⟩
  obtain ⟨n, hn, h1⟩ := exists_mem_all hD (b := b ∪ c)
    (((mem_fins.mp hb).2.union hcf).subset fun x hx ↦ ZFSet.mem_union.mp hx) fun x hx ↦ by
      rcases ZFSet.mem_union.mp hx with h | h
      · exact hBD (hbB h)
      · obtain ⟨-, t, ht, rfl⟩ := ZFSet.mem_sep.mp h
        exact hc t ht
  obtain ⟨t, ht, hnt⟩ := hcov n hn fun A hA ↦ h1 A (ZFSet.mem_union.mpr (.inl hA))
  exact ((ZFSet.mem_sdiff.mp (h1 _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
    ⟨hsub t ht, t, ht, rfl⟩))))).2 hnt).elim

/-- **One ultrafilter in the model for all steps.** -/
theorem exists_ultrafilterIn_treats (hΔ : Δ ∈ N) (hΔo : ZFSet.IsOrdinal Δ) (hB : B ∈ N)
    (hBs : B ⊆ powersetIn N ZFSet.omega) (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B)
    (hB0 : ConIn N B ∅) (hQ : Q ∈ N) (hat : at' ∈ N) (hrq : rq ∈ N) (hht : ht ∈ N) :
    ∃ D, IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega ∧ B ⊆ D ∧
      ∀ δ ∈ Δ, IsSafe N B Q at' rq ht δ → ∀ d ∈ Q, ZFSet.pair d δ ∈ at' →
        (∀ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair d S ∈ rq → ∀ A ∈ D, MeetsIn S A) →
          ∀ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair d S ∈ ht → ∀ A ∈ D, MeetsIn S A := by
  classical
  have hSN := requirements_mem (N := N)
  set 𝓢 := powersetIn N (fins ZFSet.omega.{u}) with h𝓢
  have hYN : powersetIn N 𝓢 ∈ N := powersetIn_mem hSN
  set 𝓨 := powersetIn N 𝓢 with h𝓨
  have hFN : powersetIn N Q ∈ N := powersetIn_mem hQ
  have hY {y : ZFSet.{u}} : y ∈ 𝓨 ↔ y ∈ N ∧ y ⊆ 𝓢 := mem_powersetIn hSN
  -- one step of the recursion
  let Val (δ R y : ZFSet.{u}) : Prop := ∃ F ∈ powersetIn N Q, (∀ d ∈ F, ZFSet.pair d δ ∈ at') ∧
    ∃ y₁ ∈ 𝓨, (∀ S ∈ 𝓢, S ∈ y₁ ↔ S ∈ R ∨ ∃ d ∈ F, ZFSet.pair d S ∈ rq) ∧ ConIn N B y₁ ∧
      (∀ d ∈ Q, ZFSet.pair d δ ∈ at' → d ∉ F → ∃ y₃ ∈ 𝓨,
        (∀ S ∈ 𝓢, S ∈ y₃ ↔ S ∈ y₁ ∨ ZFSet.pair d S ∈ rq) ∧ ¬ ConIn N B y₃) ∧
      ∃ y₂ ∈ 𝓨, (∀ S ∈ 𝓢, S ∈ y₂ ↔ S ∈ y₁ ∨ ∃ d ∈ F, ZFSet.pair d S ∈ ht) ∧
        ((ConIn N B y₂ ∧ y = y₂) ∨ (¬ ConIn N B y₂ ∧ y = y₁))
  let Step (δ r y : ZFSet.{u}) : Prop := ∃ R ∈ 𝓨, (∀ S ∈ 𝓢, S ∈ R ↔ ∃ ξ ∈ δ, ∃ Y ∈ 𝓨,
    ZFSet.pair ξ Y ∈ r ∧ S ∈ Y) ∧ Val δ R y
  have hStep : Definable3 N Step := by tvdef [definable2_conIn (N := N)]
  have h0Y : (∅ : ZFSet.{u}) ∈ 𝓨 := hY.mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable hΔ hΔo hYN h0Y hStep
  have hTi := isFunction_of_isFunc hTf
  have hTv {ξ : ZFSet.{u}} (hξ : ξ ∈ Δ) : ZFSet.pair ξ (apply T ξ) ∈ T :=
    pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hξ)
  have hTY {ξ : ZFSet.{u}} (hξ : ξ ∈ Δ) : apply T ξ ∈ 𝓨 :=
    (ZFSet.pair_mem_prod.mp (hTf.1 (hTv hξ))).2
  -- the requirements before a place
  let bef (δ : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun S ↦ ∃ ξ ∈ δ, ∃ Y ∈ 𝓨, ZFSet.pair ξ Y ∈ T ∧ S ∈ Y) 𝓢
  have hbefN {δ : ZFSet.{u}} (hδ : δ ∈ N) : bef δ ∈ N := sep_mem_of_definable (by tvdef) hSN
  have hbef {δ S : ZFSet.{u}} (hδ : δ ⊆ Δ) : S ∈ bef δ ↔ ∃ ξ ∈ δ, S ∈ apply T ξ := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, ξ, hξ, Y, -, h1, h2⟩
      exact ⟨ξ, hξ, apply_eq_of_mem hTi h1 ▸ h2⟩
    · rintro ⟨ξ, hξ, h1⟩
      exact ⟨(hY.mp (hTY (hδ hξ))).2 h1, ξ, hξ, _, hTY (hδ hξ), hTv (hδ hξ), h1⟩
  have hval {δ : ZFSet.{u}} (hδ : δ ∈ Δ) (hcon : ConIn N B (bef δ)) :
      Val δ (bef δ) (apply T δ) := by
    have hδN := trans hΔ hδ
    have hR := hbefN hδN
    have hr {S : ZFSet.{u}} : (∃ ξ ∈ δ, ∃ Y ∈ 𝓨, ZFSet.pair ξ Y ∈ restrict T δ ∧ S ∈ Y) ↔
        ∃ ξ ∈ δ, ∃ Y ∈ 𝓨, ZFSet.pair ξ Y ∈ T ∧ S ∈ Y := by
      refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun Y ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
      rw [pair_mem_restrict, and_iff_left hξ]
    obtain ⟨R', hR', h1, h2⟩ : Step δ (restrict T δ) (apply T δ) := by
      refine hTs δ hδ ?_
      let X := ZFSet.sep (fun d ↦ ZFSet.pair d δ ∈ at') Q
      have hX : X ∈ N := sep_mem_of_definable (by tvdef) hQ
      obtain ⟨F, hF, hFX, h1, h2⟩ := hcon.exists_maximal hB hR hrq hX
      have hy₁ := withReqs_mem hR hrq hF
      have hy₂ := withReqs_mem hy₁ hht hF
      have hs {R Q F : ZFSet.{u}} (h : withReqs N R Q F ∈ N) : withReqs N R Q F ∈ 𝓨 :=
        hY.mpr ⟨h, ZFSet.sep_subset⟩
      have hw {R Q F S : ZFSet.{u}} (hS : S ∈ 𝓢) :
          S ∈ withReqs N R Q F ↔ S ∈ R ∨ ∃ d ∈ F, ZFSet.pair d S ∈ Q := by
        rw [mem_withReqs, and_iff_right hS]
      have hv (y : ZFSet.{u}) (hy : (ConIn N B (withReqs N (withReqs N (bef δ) rq F) ht F) ∧
          y = withReqs N (withReqs N (bef δ) rq F) ht F) ∨
          (¬ ConIn N B (withReqs N (withReqs N (bef δ) rq F) ht F) ∧
            y = withReqs N (bef δ) rq F)) : Step δ (restrict T δ) y := by
        refine ⟨bef δ, hY.mpr ⟨hR, ZFSet.sep_subset⟩, fun S hS ↦ ?_, F,
          (mem_powersetIn hQ).mpr ⟨hF, fun d hd ↦ (ZFSet.mem_sep.mp (hFX hd)).1⟩,
          fun d hd ↦ (ZFSet.mem_sep.mp (hFX hd)).2, _, hs hy₁, fun S hS ↦ hw hS, h1,
          fun d hd hdδ hdF ↦ ⟨_, hs (withReqs_mem hR hrq (insert_mem (trans hQ hd) hF)),
            fun S hS ↦ ?_, h2 d (ZFSet.mem_sep.mpr ⟨hd, hdδ⟩) hdF⟩, _, hs hy₂, fun S hS ↦ hw hS, hy⟩
        · rw [hr, ZFSet.mem_sep, and_iff_right hS]
        · rw [hw hS, hw hS, or_assoc]
          refine or_congr_right ⟨?_, ?_⟩
          · rintro ⟨x, hx, h⟩
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
            · exact .inr h
            · exact .inl ⟨x, hx, h⟩
          · rintro (⟨x, hx, h⟩ | h)
            · exact ⟨x, ZFSet.mem_insert_of_mem _ hx, h⟩
            · exact ⟨d, ZFSet.mem_insert _ _, h⟩
      by_cases h3 : ConIn N B (withReqs N (withReqs N (bef δ) rq F) ht F)
      · exact ⟨_, hs hy₂, hv _ (.inl ⟨h3, rfl⟩)⟩
      · exact ⟨_, hs hy₁, hv _ (.inr ⟨h3, rfl⟩)⟩
    have h3 : R' = bef δ := by
      ext S
      constructor
      · intro hS
        have hS' := (hY.mp hR').2 hS
        exact ZFSet.mem_sep.mpr ⟨hS', hr.mp ((h1 S hS').mp hS)⟩
      · intro hS
        obtain ⟨h4, h5⟩ := ZFSet.mem_sep.mp hS
        exact (h1 S h4).mpr (hr.mpr h5)
    exact h3 ▸ h2
  -- consequences for one step
  have hstep {δ : ZFSet.{u}} (hδ : δ ∈ Δ) (hcon : ConIn N B (bef δ)) :
      ConIn N B (apply T δ) ∧ bef δ ⊆ apply T δ ∧ ∀ S ∈ apply T δ, S ∈ bef δ ∨
        ∃ d ∈ Q, ZFSet.pair d δ ∈ at' ∧ (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht) := by
    obtain ⟨F, hF, hFδ, y₁, hy₁, h1, h2, -, y₂, hy₂, h3, h4⟩ := hval hδ hcon
    have hFQ := ((mem_powersetIn hQ).mp hF).2
    have h5 : bef δ ⊆ y₁ := fun S hS ↦ (h1 S (ZFSet.mem_sep.mp hS).1).mpr (.inl hS)
    have h6 : ∀ S ∈ y₁, S ∈ bef δ ∨ ∃ d ∈ Q, ZFSet.pair d δ ∈ at' ∧
        (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht) := fun S hS ↦
      ((h1 S ((hY.mp hy₁).2 hS)).mp hS).imp_right fun ⟨d, hd, h⟩ ↦ ⟨d, hFQ hd, hFδ d hd, .inl h⟩
    obtain ⟨h7, h8⟩ | ⟨-, h8⟩ := h4
    · rw [h8]
      refine ⟨h7, fun S hS ↦ (h3 S (ZFSet.mem_sep.mp hS).1).mpr (.inl (h5 hS)), fun S hS ↦ ?_⟩
      rcases (h3 S ((hY.mp hy₂).2 hS)).mp hS with h | ⟨d, hd, h⟩
      · exact h6 S h
      · exact .inr ⟨d, hFQ hd, hFδ d hd, .inr h⟩
    · rw [h8]
      exact ⟨h2, h5, h6⟩
  -- all stages are consistent
  have hunion {δ : ZFSet.{u}} (hδ : δ ⊆ Δ) (ih : ∀ ξ ∈ δ, ConIn N B (bef ξ)) :
      ConIn N B (bef δ) := by
    intro b hb hbB r hr hrb
    rcases {S | S ∈ r}.eq_empty_or_nonempty with h0 | hne
    · exact hB0 b hb hbB r hr fun S hS ↦ (Set.notMem_empty S (h0 ▸ hS)).elim
    have hex (S : ZFSet.{u}) : ∃ ξ, S ∈ r → ξ ∈ δ ∧ S ∈ apply T ξ := by
      by_cases hS : S ∈ r
      · obtain ⟨ξ, h⟩ := (hbef hδ).mp (hrb hS)
        exact ⟨ξ, fun _ ↦ h⟩
      · exact ⟨∅, fun h ↦ (hS h).elim⟩
    choose g hg using hex
    obtain ⟨S₀, hS₀, hmax⟩ := (mem_fins.mp hr).2.exists_maximalFor (fun S ↦ ZFSet.rank (g S)) _ hne
    obtain ⟨h1, h2⟩ := hg S₀ hS₀
    obtain ⟨h3, h4, -⟩ := hstep (hδ h1) (ih _ h1)
    refine h3 b hb hbB r hr fun S hS ↦ ?_
    obtain ⟨h5, h6⟩ := hg S hS
    have h7 : (g S).rank ≤ (g S₀).rank :=
      (le_total (g S).rank (g S₀).rank).elim id fun h ↦ hmax hS h
    rcases (hΔo.mem (hδ h5)).mem_trichotomous (hΔo.mem (hδ h1)) with h | h | h
    · exact h4 ((hbef (hΔo.isTransitive _ (hδ h1))).mpr ⟨_, h, h6⟩)
    · exact h ▸ h6
    · exact ((ZFSet.rank_lt_of_mem h).not_ge h7).elim
  have hcon (δ : ZFSet.{u}) : δ ∈ Δ → ConIn N B (bef δ) := by
    induction δ using ZFSet.inductionOn with
    | _ δ ih =>
      exact fun hδ ↦ hunion (hΔo.isTransitive _ hδ) fun ξ hξ ↦
        ih ξ hξ (hΔo.isTransitive _ hδ hξ)
  have hearlier (δ : ZFSet.{u}) : δ ∈ Δ → ∀ S ∈ bef δ, ∃ ξ ∈ δ, ∃ d ∈ Q, ZFSet.pair d ξ ∈ at' ∧
      (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht) := by
    induction δ using ZFSet.inductionOn with
    | _ δ ih =>
      intro hδ S hS
      have hδs := hΔo.isTransitive _ hδ
      obtain ⟨ξ, hξ, h1⟩ := (hbef hδs).mp hS
      rcases (hstep (hδs hξ) (hcon ξ (hδs hξ))).2.2 S h1 with h | h
      · obtain ⟨ζ, hζ, h2⟩ := ih ξ hξ (hδs hξ) S h
        exact ⟨ζ, (hΔo.mem hδ).isTransitive _ hξ hζ, h2⟩
      · exact ⟨ξ, hξ, h⟩
  obtain ⟨D, hD, hDs, hBD, hDR⟩ := (hunion (fun _ h ↦ h) hcon).exists_ultrafilter hB hBs (hbefN hΔ)
    ZFSet.sep_subset hcof
  refine ⟨D, hD, hDs, hBD, fun δ hδ hsafe d hd hdδ hmet S hS hdS ↦ ?_⟩
  have hin {S : ZFSet.{u}} (h : S ∈ apply T δ) : ∀ A ∈ D, MeetsIn S A :=
    hDR S ((hbef fun _ h ↦ h).mpr ⟨δ, hδ, h⟩)
  obtain ⟨F, hF, hFδ, y₁, hy₁, h1, h2, hmax, y₂, hy₂, h3, h4⟩ := hval hδ (hcon δ hδ)
  have hFQ := (mem_powersetIn hQ).mp hF
  have hy₂' := hsafe F hFQ.1 y₁ (hY.mp hy₁).1 y₂ (hY.mp hy₂).1
    (fun d hd ↦ ⟨hFQ.2 hd, hFδ d hd⟩) (fun S hS ↦ ⟨(hY.mp hy₁).2 hS,
      ((h1 S ((hY.mp hy₁).2 hS)).mp hS).imp_left (hearlier δ hδ S)⟩)
    (fun S hS d hd h ↦ (h1 S hS).mpr (.inr ⟨d, hd, h⟩))
    (fun S hS ↦ (h3 S ((hY.mp hy₂).2 hS)).mp hS) h2
  have h5 : apply T δ = y₂ := (h4.resolve_right fun h ↦ h.1 hy₂').2
  have hdF : d ∈ F := by
    by_contra hdF
    obtain ⟨y₃, hy₃, h6, h7⟩ := hmax d hd hdδ hdF
    refine h7 (conIn_of_ultrafilter hD hBD fun S hS ↦ ?_)
    have hS' := (hY.mp hy₃).2 hS
    rcases (h6 S hS').mp hS with h | h
    · exact hin (h5 ▸ (h3 S hS').mpr (.inl h))
    · exact hmet S hS' h
  exact hin (h5 ▸ (h3 S hS).mpr (.inr ⟨d, hdF, hdS⟩))

end TopologyByExample.GoodnessModels
