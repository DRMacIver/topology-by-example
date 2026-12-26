/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.GenericIteration
import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# Diamond in countably closed extensions

A diamond sequence of a countable transitive model remains a diamond sequence in every extension by
a countably closed forcing. Indeed, a condition forces a set `A` and a closed unbounded set `C` to
be given. Construct a decreasing sequence of conditions of length `ω₁` which decide the elements of
`A` and find larger and larger elements of `C`. The decided values form a set in the ground model,
which is guessed at a limit of the elements which have been found. A lower bound of the initial part
of the sequence forces that `A` is guessed at a point of `C`.

In particular the continuum hypothesis and the diamond principle hold in all models with generic
patterns.

The models are those in the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {M N : CTM.{u}} {Q : ForcingPoset M.carrier} {V q₀ κ : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- **Decreasing sequences of length `ω₁`.** If below `q₀` every condition can be strengthened to
satisfy the requirement with a given number, then a decreasing sequence satisfies all of them. -/
theorem exists_descending (hQ : IsCountablyClosedIn M.carrier Q) (hV : V ∈ M.carrier)
    (hq₀ : q₀ ∈ Q.P) {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hS : Definable3 M.carrier S)
    (hdec : ∀ r, Q.Le r q₀ → ∀ ξ ∈ aleph1In M.carrier, ∃ r', Q.Le r' r ∧ ∃ a ∈ V, S r' ξ a) :
    ∃ c ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) Q.P c ∧
      ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) V g ∧
        ∀ ξ ∈ aleph1In M.carrier, Q.Le (apply c ξ) q₀ ∧ S (apply c ξ) ξ (apply g ξ) ∧
          ∀ η ∈ ξ, Q.Le (apply c ξ) (apply c η) := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hQM := Q.P_mem
  have hleQ := definable_le Q
  have hq₀M := trans hQM hq₀
  obtain ⟨-, -, v₀, hv₀, -⟩ := hdec q₀ (Q.le_refl _ hq₀) ∅ IndependentSplitting.zero_mem_aleph1
  let R (α r y : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ a ∈ V, y = ZFSet.pair q a ∧ Q.Le q q₀ ∧
    (∀ β ∈ aleph1In M.carrier, ∀ c ∈ Q.P, ∀ d ∈ V,
      ZFSet.pair β (ZFSet.pair c d) ∈ r → Q.Le q c) ∧ S q α a
  have hR : Definable3 M.carrier R := by zfdef [hleQ, hS]
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In
    (prod_mem hQM hV) (ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, hv₀⟩) hR
  have hTi := isFunction_of_isFunc hTf
  have hTp {α : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) : ZFSet.pair α (apply T α) ∈ T :=
    pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
  have key (α : ZFSet.{u}) (hα : α ∈ aleph1In M.carrier) : R α (restrict T α) (apply T α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
    refine hTs α hα ?_
    have hαs : ∀ β ∈ α, β ∈ aleph1In M.carrier := fun β hβ ↦
      isOrdinal_aleph1In.isTransitive _ hα hβ
    obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := M.carrier) (I := α)
      (P := fun β q ↦ ∃ a ∈ V, ZFSet.pair β (ZFSet.pair q a) ∈ T)
      (trans h1 hα) hQM (by zfdef) fun β hβ ↦ by
        obtain ⟨q, hq, a, ha, h, -⟩ := ih β hβ (hαs β hβ)
        exact ⟨q, hq, a, ha, h ▸ hTp (hαs β hβ)⟩
    have hcv {β q a : ZFSet.{u}} (hβ : β ∈ α) (h : apply T β = ZFSet.pair q a) :
        apply c β = q := by
      obtain ⟨a', -, h'⟩ := hcs β hβ
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h').symm.trans h)).1
    obtain ⟨q, hq, hqc⟩ := hQ.exists_lower_bound hα hc hcf hq₀ (fun β hβ ↦ by
        obtain ⟨q, hq, a, ha, h, h2, -⟩ := ih β hβ (hαs β hβ)
        exact hcv hβ h ▸ h2) fun β hβ γ hγ ↦ by
        obtain ⟨q, hq, a, ha, h, -, h3, -⟩ := ih β hβ (hαs β hβ)
        have hγα := (isOrdinal_aleph1In.mem hα).isTransitive _ hβ hγ
        obtain ⟨d, hd, h4⟩ := hcs γ hγα
        rw [hcv hβ h]
        exact h3 γ (hαs γ hγα) _ (apply_mem_codomain hcf hγα) d hd
          (pair_mem_restrict.mpr ⟨h4, hγ⟩)
    obtain ⟨r, hr, a, ha, hra⟩ := hdec q hq α hα
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr.mem_left, ha⟩, r, hr.mem_left, a, ha, rfl,
      Q.le_trans hr hq, fun β _ c' _ d _ h ↦ ?_, hra⟩
    obtain ⟨h4, hβ⟩ := pair_mem_restrict.mp h
    exact Q.le_trans hr (hcv hβ (apply_eq_of_mem hTi h4) ▸ hqc β hβ)
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun α q ↦ ∃ a ∈ V, ZFSet.pair α (ZFSet.pair q a) ∈ T) h1 hQM (by zfdef)
    fun α hα ↦ by
      obtain ⟨q, hq, a, ha, h, -⟩ := key α hα
      exact ⟨q, hq, a, ha, h ▸ hTp hα⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun α a ↦ ∃ q ∈ Q.P, ZFSet.pair α (ZFSet.pair q a) ∈ T) h1 hV (by zfdef)
    fun α hα ↦ by
      obtain ⟨q, hq, a, ha, h, -⟩ := key α hα
      exact ⟨a, ha, q, hq, h ▸ hTp hα⟩
  refine ⟨c, hc, hcf, g, hg, hgf, fun α hα ↦ ?_⟩
  obtain ⟨q, hq, a, ha, h, h2, h3, h4⟩ := key α hα
  obtain ⟨a', -, h5⟩ := hcs α hα
  obtain ⟨q', -, h6⟩ := hgs α hα
  have hcq : apply c α = q := (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h5).symm.trans h)).1
  have hga : apply g α = a := (ZFSet.pair_inj.mp ((apply_eq_of_mem hTi h6).symm.trans h)).2
  rw [hcq, hga]
  refine ⟨h2, h4, fun β hβ ↦ ?_⟩
  have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
  obtain ⟨d, hd, h7⟩ := hcs β hβ1
  exact h3 β hβ1 _ (apply_mem_codomain hcf hβ1) d hd (pair_mem_restrict.mpr ⟨h7, hβ⟩)

/-- **Diamond persists in countably closed extensions**, with the same diamond sequence. -/
theorem diamondIn_of_closed (hQ : IsCountablyClosedIn M.carrier Q) (hH : IsGeneric Q H)
    (hD : DiamondIn M.carrier) : DiamondIn (M.extend Q hH).carrier := by
  obtain ⟨D, hD, hDf, hDα, hDs⟩ := hD
  have hO := aleph1In_mem (M := M.carrier)
  have h1 := countablyClosed_aleph1In_eq M Q hQ hH
  have hsub : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  have hQM := Q.P_mem
  have hleQ := definable_le Q
  have hle := Q.le_mem
  have hO' : aleph1In M.carrier ∈ (M.extend Q hH).carrier := hsub hO
  refine ⟨D, hsub hD, h1.symm ▸ ⟨fun z hz ↦ ?_, hDf.2⟩, fun α hα ↦ hDα α (h1 ▸ hα),
    fun A hA ↦ ⟨ZFSet.sep_subset, fun C hC hCc ↦ ?_⟩⟩
  · obtain ⟨α, hα, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hDf.1 hz)
    obtain ⟨hB, hBs⟩ := (mem_powersetIn hO).mp hB
    exact ZFSet.pair_mem_prod.mpr ⟨hα, (mem_powersetIn hO').mpr ⟨hsub hB, hBs⟩⟩
  rw [h1] at hA ⊢
  obtain ⟨hA, hAs⟩ := (mem_powersetIn hO').mp hA
  obtain ⟨hCs, hCu, hCl⟩ := hCc
  rw [h1] at hCs hCu hCl
  obtain ⟨a, ha, hamono, haE⟩ := exists_decisions M Q hH hA hO
  obtain ⟨c, hc, hcmono, hcE⟩ := exists_decisions M Q hH hC hO
  -- a condition below which larger elements of `C` can be found
  obtain ⟨q₁, hq₁, hq₁'⟩ : ∃ q₁ ∈ H, ∀ r, Q.Le r q₁ → ∀ ξ ∈ aleph1In M.carrier, ∃ r', Q.Le r' r ∧
      ∃ γ ∈ aleph1In M.carrier, ξ ∈ γ ∧ ZFSet.pair r' γ ∈ c := by
    rcases generic_dichotomy hH (R := fun q ↦ ∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Q.P,
      ZFSet.pair r q ∈ Q.le → ∀ γ ∈ aleph1In M.carrier, ξ ∈ γ → ZFSet.pair r γ ∉ c)
      (by zfdef) with ⟨q, hq, ξ, hξ, h⟩ | ⟨q, hq, h⟩
    · obtain ⟨γ, hγ, hξγ⟩ := hCu ξ hξ
      obtain ⟨p, hp, hpc⟩ := (hcE γ (hCs hγ)).mp hγ
      obtain ⟨r, hr, hrq, hrp⟩ := hH.directed hq hp
      exact (h r (hH.subset hr) hrq γ (hCs hγ) hξγ (hcmono _ _ _ hrp hpc)).elim
    · refine ⟨q, hq, fun r hr ξ hξ ↦ ?_⟩
      have := h r hr
      push Not at this
      obtain ⟨r', -, hr', γ, hγ, h2, h3⟩ := this ξ hξ
      exact ⟨r', hr', γ, hγ, h2, h3⟩
  -- the guess is correct densely often
  obtain ⟨q, hq, δ, hδ, hδ0, h2, h3⟩ := exists_mem_generic hH hq₁
    (R := fun q ↦ ∃ δ ∈ aleph1In M.carrier, (∃ x ∈ δ, x = x) ∧
      (∀ β ∈ δ, ∃ γ ∈ δ, β ∈ γ ∧ ZFSet.pair q γ ∈ c) ∧
      ∀ ξ ∈ δ, (∃ B ∈ powersetIn M.carrier (aleph1In M.carrier), ZFSet.pair δ B ∈ D ∧ ξ ∈ B) ∧
        ZFSet.pair q ξ ∈ a ∨
          (∀ B ∈ powersetIn M.carrier (aleph1In M.carrier), ZFSet.pair δ B ∈ D → ξ ∉ B) ∧
            ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ZFSet.pair r ξ ∉ a)
    (by have hPw := powersetIn_mem hO; zfdef) fun q₀ hq₀ hq₀₁ ↦ by
      obtain ⟨s, hs, hsf, g, hg, hgf, hsg⟩ := exists_descending hQ hO hq₀
        (S := fun q ξ γ ↦ ξ ∈ γ ∧ ZFSet.pair q γ ∈ c ∧ (ZFSet.pair q ξ ∈ a ∨
          ∀ r ∈ Q.P, ZFSet.pair r q ∈ Q.le → ZFSet.pair r ξ ∉ a)) (by zfdef) fun r hr ξ hξ ↦ by
          obtain ⟨r', hr', γ, hγ, h2, h3⟩ := hq₁' r (Q.le_trans hr hq₀₁) ξ hξ
          by_cases h : ∃ r₁ ∈ Q.P, ZFSet.pair r₁ r' ∈ Q.le ∧ ZFSet.pair r₁ ξ ∈ a
          · obtain ⟨r₁, -, h4, h5⟩ := h
            exact ⟨r₁, Q.le_trans h4 hr', γ, hγ, h2, hcmono _ _ _ h4 h3, .inl h5⟩
          · push Not at h
            exact ⟨r', hr', γ, hγ, h2, h3, .inr h⟩
      have hsi := isFunction_of_isFunc hsf
      have hgi := isFunction_of_isFunc hgf
      have hsp {ξ q : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :
          ZFSet.pair ξ q ∈ s ↔ q = apply s ξ :=
        ⟨fun h ↦ (apply_eq_of_mem hsi h).symm, fun h ↦ h ▸ pair_apply_mem hsi
          ((dom_eq_of_isFunc hsf).symm ▸ hξ)⟩
      -- the decided set
      let A' := ZFSet.sep (fun ξ ↦ ∃ q ∈ Q.P, ZFSet.pair ξ q ∈ s ∧ ZFSet.pair q ξ ∈ a)
        (aleph1In M.carrier)
      have hA' : A' ∈ M.carrier := sep_mem_of_definable (by zfdef) hO
      obtain ⟨C₀, hC₀, hC₀c, hC₀s⟩ := IndependentSplitting.exists_club_closed (M := M.carrier)
        (R := fun ξ γ ↦ ZFSet.pair ξ γ ∈ g) (by zfdef) fun ξ hξ ↦
          ⟨_, apply_mem_codomain hgf hξ, pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hξ)⟩
      obtain ⟨δ, h2, h3⟩ := (hDs A' ((mem_powersetIn hO).mpr ⟨hA', ZFSet.sep_subset⟩)).2 _ hC₀ hC₀c
      obtain ⟨hδ, h2⟩ := ZFSet.mem_sep.mp h2
      have hδs : ∀ β ∈ δ, β ∈ aleph1In M.carrier := fun β hβ ↦
        isOrdinal_aleph1In.isTransitive _ hδ hβ
      have hδM := trans hO hδ
      have hsr {β : ZFSet.{u}} (hβ : β ∈ δ) : apply (restrict s δ) β = apply s β :=
        apply_eq_of_mem (isFunction_mono hsi restrict_subset)
          (pair_mem_restrict.mpr ⟨(hsp (hδs β hβ)).mpr rfl, hβ⟩)
      obtain ⟨q, hq, hqs⟩ := hQ.exists_lower_bound (c := restrict s δ) hδ (restrict_mem hs hδM)
        ⟨fun z hz ↦ by
          obtain ⟨β, -, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 (restrict_subset hz))
          exact ZFSet.pair_mem_prod.mpr ⟨(pair_mem_restrict.mp hz).2, hr⟩, fun β hβ ↦
          ⟨_, pair_mem_restrict.mpr ⟨(hsp (hδs β hβ)).mpr rfl, hβ⟩, fun y hy ↦
            (hsp (hδs β hβ)).mp (pair_mem_restrict.mp hy).1⟩⟩ hq₀
        (fun β hβ ↦ (hsr hβ).symm ▸ (hsg β (hδs β hβ)).1) fun β hβ γ hγ ↦ by
          rw [hsr hβ, hsr ((isOrdinal_aleph1In.mem hδ).isTransitive _ hβ hγ)]
          exact (hsg β (hδs β hβ)).2.2 γ hγ
      have hqs' {β : ZFSet.{u}} (hβ : β ∈ δ) : Q.Le q (apply s β) := hsr hβ ▸ hqs β hβ
      have hDp {B : ZFSet.{u}} (h : ZFSet.pair δ B ∈ D) : B = A' ∩ δ :=
        (apply_eq_of_mem (isFunction_of_isFunc hDf) h).symm.trans h2
      refine ⟨q, hq.mem_left, hq, δ, hδ, ⟨∅, (hC₀s δ h3).1, rfl⟩, fun β hβ ↦ ?_, fun ξ hξ ↦ ?_⟩
      · obtain ⟨ζ, hζ, -, γ, hγ, hγg⟩ := (hC₀s δ h3).2 β hβ
        have hγ := (isOrdinal_aleph1In.mem hδ).isTransitive _ hζ hγ
        rw [← apply_eq_of_mem hgi hγg] at hγ
        obtain ⟨-, ⟨h4, h5, -⟩, -⟩ := hsg β (hδs β hβ)
        exact ⟨_, hγ, h4, hcmono _ _ _ (hqs' hβ) h5⟩
      · have hξ1 := hδs ξ hξ
        obtain ⟨-, ⟨-, -, h4⟩, -⟩ := hsg ξ hξ1
        have hmem : ZFSet.pair δ (apply D δ) ∈ D := pair_apply_mem (isFunction_of_isFunc hDf)
          ((dom_eq_of_isFunc hDf).symm ▸ hδ)
        by_cases h5 : ZFSet.pair (apply s ξ) ξ ∈ a
        · refine .inl ⟨⟨_, apply_mem_codomain hDf hδ, hmem, ?_⟩, hamono _ _ _ (hqs' hξ) h5⟩
          rw [h2]
          exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hξ1, _, apply_mem_codomain hsf hξ1,
            (hsp hξ1).mpr rfl, h5⟩, hξ⟩
        · refine .inr ⟨fun B _ hB hξB ↦ ?_, fun r hr hrq ↦
            h4.resolve_left h5 r hr (Q.le_trans hrq (hqs' hξ))⟩
          rw [hDp hB] at hξB
          obtain ⟨-, q', -, h6, h7⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hξB).1
          exact h5 ((hsp hξ1).mp h6 ▸ h7)
  -- the guess in the extension
  have hmem : ZFSet.pair δ (apply D δ) ∈ D := pair_apply_mem (isFunction_of_isFunc hDf)
    ((dom_eq_of_isFunc hDf).symm ▸ hδ)
  have hδs : ∀ β ∈ δ, β ∈ aleph1In M.carrier := fun β hβ ↦
    isOrdinal_aleph1In.isTransitive _ hδ hβ
  refine ⟨δ, ZFSet.mem_sep.mpr ⟨hδ, ZFSet.ext fun ξ ↦ ?_⟩, hCl δ hδ (fun h ↦ ?_) fun β hβ ↦ ?_⟩
  · rw [ZFSet.mem_inter]
    constructor
    · intro hξ
      have hξδ := hDα δ hδ hξ
      rcases h3 ξ hξδ with ⟨-, h4⟩ | ⟨h4, -⟩
      · exact ⟨(haE ξ (hδs ξ hξδ)).mpr ⟨q, hq, h4⟩, hξδ⟩
      · exact (h4 _ (apply_mem_codomain hDf hδ) hmem hξ).elim
    · rintro ⟨hξ, hξδ⟩
      rcases h3 ξ hξδ with ⟨⟨B, -, hB, h4⟩, -⟩ | ⟨-, h4⟩
      · exact apply_eq_of_mem (isFunction_of_isFunc hDf) hB ▸ h4
      · obtain ⟨p, hp, h5⟩ := (haE ξ (hδs ξ hξδ)).mp hξ
        obtain ⟨r, hr, hrq, hrp⟩ := hH.directed hq hp
        exact (h4 r (hH.subset hr) hrq (hamono _ _ _ hrp h5)).elim
  · obtain ⟨x, hx, -⟩ := hδ0
    exact ZFSet.notMem_empty _ (h ▸ hx)
  · obtain ⟨γ, hγ, h4, h5⟩ := h2 β hβ
    exact ⟨γ, (hcE γ (hδs γ hγ)).mpr ⟨q, hq, h5⟩, h4, hγ⟩

/-! ### Models with generic patterns -/

variable {hκ : κ ∈ M.carrier}

theorem IsPatternModel.aleph1In_eq (h : IsPatternModel M N κ hκ H) :
    aleph1In N.carrier = aleph1In M.carrier := by
  obtain ⟨hH, rfl⟩ := h
  exact countablyClosed_aleph1In_eq M _ (isCountablyClosedIn_patternForcing hκ FS_mem) hH

/-- The continuum hypothesis holds in the models with generic patterns. -/
theorem IsPatternModel.chIn (h : IsPatternModel M N κ hκ H) (hCH : CHIn M.carrier) :
    CHIn N.carrier := by
  obtain ⟨hH, rfl⟩ := h
  exact countablyClosed_preserves_chIn M _ (isCountablyClosedIn_patternForcing hκ FS_mem) hH hCH

/-- The diamond principle holds in the models with generic patterns. -/
theorem IsPatternModel.diamondIn (h : IsPatternModel M N κ hκ H) (hD : DiamondIn M.carrier) :
    DiamondIn N.carrier := by
  obtain ⟨hH, rfl⟩ := h
  exact diamondIn_of_closed (isCountablyClosedIn_patternForcing hκ FS_mem) hH hD

end TopologyByExample.Forcing.EightModels

end
