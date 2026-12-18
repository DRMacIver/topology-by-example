/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer010
public import VaughtConjecture.Layer026
public import VaughtConjecture.Layer029

/-!
# `VaughtConjecture.Layer044`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ProvisionalBandBridge
section _Consolidated_001

/-! # The provisional value is the band map of the row at a top witness

For a full-scope `∞`-cell `Θ` of grade `K = K^p` and an `∞`-cell `d` below it, the provisional
value `p⁺(d)` (Def. 5.3.1, functional by Lemma 5.3.2) is the band map of the row `E(Θ)(d)`:
`α + fp` on the active band `[lam, lam + K)` and `α + K` at cap level, where `lam` is the
common limit part of the non-cap `∞`-rows below `Θ` (band comparability + clause 2.(a)).
This is the bridge that turns `TransformsTo.comp_bandMap` into Lemma 5.3.5's top-row
transform `E(Θ) ⇒ p⁺` (`topRow_transformsTo_provisional`).

## Cap transport (an argument the paper omits)

Def. 5.3.1's cap clause is existential in the top witness, but Lemma 5.3.5 reads `p⁺` through
one fixed maximal witness `Θ`.  `ProvisionalCap.transport` shows a cell capped at some witness
`Θ'` is capped at every witness `Θ`: the locality of `E(Θ)` at `Θ'` carries the cap across
(clause 5 when the cap witness is below the row's value at `Θ'`, monotonicity otherwise).
Without it the band-map reading of `p⁺` at `Θ` is not justified.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

/-! ### Band comparability -/

namespace Value

/-- Two ordinals with finite parts `< K` are band-comparable: same limit part, or one lies at
or above the other's cap `limitPart + K`. -/
theorem band_trichotomy (x y : Ordinal.{0}) (K : ℕ) :
    limitPart x = limitPart y ∨ limitPart x + K ≤ y ∨ limitPart y + K ≤ x := by
  rcases lt_trichotomy (limitPart x) (limitPart y) with h | h | h
  · right; left
    calc limitPart x + (K : Ordinal.{0}) ≤ limitPart x + Ordinal.omega0 :=
          add_le_add (le_refl _) (Ordinal.natCast_lt_omega0 K).le
      _ ≤ limitPart y := add_omega0_le_limitPart_of_lt (limitPart_limitPart x) h
      _ ≤ y := limitPart_le y
  · exact Or.inl h
  · right; right
    calc limitPart y + (K : Ordinal.{0}) ≤ limitPart y + Ordinal.omega0 :=
          add_le_add (le_refl _) (Ordinal.natCast_lt_omega0 K).le
      _ ≤ limitPart x := add_omega0_le_limitPart_of_lt (limitPart_limitPart y) h
      _ ≤ x := limitPart_le x

end Value

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- The rows of `∞`-cells below a top witness are not `⊥`. -/
theorem row_ne_bot' (p : S α n) {Θ : Cell p.scheme.scheme} (hΘ : p.label Θ = ⊤)
    (d : p.scheme.scheme.below (p.scheme.scheme.cell Θ)) (hd : p.label d.1 = ⊤) :
    p.scheme.rows.E Θ d ≠ ⊥ := row_ne_bot_of_label_top p hΘ d hd

/-- **Non-cap `∞`-rows below a top witness share one limit part.**  If `d, d'` are `∞`-cells
below the top witness `Θ` with neither capped, their rows are ordinals with finite part
`< K^p` and equal limit parts. -/
theorem limitPart_eq_of_not_cap {p : S α n} {Θ : Cell p.scheme.scheme}
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘ : p.label Θ = ⊤) {d d' : p.scheme.scheme.below (p.scheme.scheme.cell Θ)}
    (hd : p.label d.1 = ⊤) (hd' : p.label d'.1 = ⊤)
    (hcap : ¬ p.ProvisionalCap d.1) (hcap' : ¬ p.ProvisionalCap d'.1)
    {ν ν' : Ordinal.{0}} (hν : p.scheme.rows.E Θ d = ofOrd ν)
    (hν' : p.scheme.rows.E Θ d' = ofOrd ν') :
    finitePart ν < p.topGrade ∧ finitePart ν' < p.topGrade ∧ limitPart ν = limitPart ν' := by
  -- finite parts below `K`: otherwise the cell caps itself
  have hfp : ∀ (e : p.scheme.scheme.below (p.scheme.scheme.cell Θ)) (μ : Ordinal.{0}),
      p.label e.1 = ⊤ → ¬ p.ProvisionalCap e.1 → p.scheme.rows.E Θ e = ofOrd μ →
      finitePart μ < p.topGrade := by
    intro e μ he hce hμ
    by_contra hge
    apply hce
    refine ⟨Θ, e.2, e, hsc, hgr, hΘ, he, ?_⟩
    change extVisibilityReplace (p.scheme.rows.E Θ e) p.topGrade p.topGrade ≤ p.scheme.rows.E Θ e
    rw [hμ, extVisibilityReplace_ofOrd, (visibilityReplace_self_iff μ _).mpr (not_lt.mp hge)]
  have h1 := hfp d ν hd hcap hν
  have h2 := hfp d' ν' hd' hcap' hν'
  refine ⟨h1, h2, ?_⟩
  rcases band_trichotomy ν ν' p.topGrade with h | h | h
  · exact h
  · -- `d'` is capped by `d`
    exfalso
    apply hcap'
    refine ⟨Θ, d'.2, d, hsc, hgr, hΘ, hd, ?_⟩
    change extVisibilityReplace (p.scheme.rows.E Θ d) p.topGrade p.topGrade ≤ p.scheme.rows.E Θ d'
    rw [hν, hν', extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt h1,
      ofOrd_le_ofOrd]
    exact h
  · exfalso
    apply hcap
    refine ⟨Θ, d.2, d', hsc, hgr, hΘ, hd', ?_⟩
    change extVisibilityReplace (p.scheme.rows.E Θ d') p.topGrade p.topGrade ≤ p.scheme.rows.E Θ d
    rw [hν, hν', extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt h2,
      ofOrd_le_ofOrd]
    exact h

/-- **Cap transport** (the cap half of Lemma 5.3.2): a cell capped at some top witness is
capped at every top witness.  Proof: read the locality of `E(Θ)` at `Θ'`; if `d` were not
capped at `Θ`, its row `a` would lie strictly below `E(Θ)(Θ')`, hence `a = σ' (E(Θ')(d))`
with clause 5 available, and the cap inequality at `Θ'` transports to `Θ` through `σ'`. -/
theorem ProvisionalCap.transport {p : S α n} {d : Cell p.scheme.scheme} (hcap : p.ProvisionalCap d)
    {Θ : Cell p.scheme.scheme} (hdΘ : GradedLe (p.scheme.scheme.cell d) (p.scheme.scheme.cell Θ))
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (_hΘ : p.label Θ = ⊤) :
    ∃ Sg : p.scheme.scheme.below (p.scheme.scheme.cell Θ), p.label Sg.1 = ⊤ ∧
      extVisibilityReplace (p.scheme.rows.E Θ Sg) p.topGrade p.topGrade ≤
        p.scheme.rows.E Θ ⟨d, hdΘ⟩ := by
  obtain ⟨Θ', hdΘ', Sg', hsc', hgr', hΘ', hSg', hle⟩ := hcap
  set K := p.topGrade with hK
  -- the two witnesses lie below each other
  have hΘ'Θ : GradedLe (p.scheme.scheme.cell Θ') (p.scheme.scheme.cell Θ) := by
    refine ⟨?_, ?_⟩
    · change p.scheme.scheme.scope Θ' ⊆ p.scheme.scheme.scope Θ
      rw [hsc]; exact Finset.subset_univ _
    · change p.scheme.scheme.grade Θ' ≤ p.scheme.scheme.grade Θ
      rw [hgr, hgr']
  have hSgΘ : GradedLe (p.scheme.scheme.cell Sg'.1) (p.scheme.scheme.cell Θ) := Sg'.2.trans hΘ'Θ
  by_contra hnc
  push Not at hnc
  set a := p.scheme.rows.E Θ ⟨d, hdΘ⟩ with ha
  set Y := p.scheme.rows.E Θ ⟨Θ', hΘ'Θ⟩ with hY
  set s := p.scheme.rows.E Θ ⟨Sg'.1, hSgΘ⟩ with hs
  set b := p.scheme.rows.E Θ' ⟨d, hdΘ'⟩ with hb
  set t := p.scheme.rows.E Θ' Sg' with ht
  -- `Y` is self-visible at `K`, and `a < Y`
  have hYself : extVisibilityReplace Y K K = Y := by
    have := p.scheme.rows.orderly Θ ⟨Θ', hΘ'Θ⟩
    change Y = extVisibilityReplace Y (p.scheme.scheme.grade Θ') (p.scheme.scheme.grade Θ') at this
    rw [hgr'] at this
    exact this.symm
  have haY : a < Y := by
    have := hnc ⟨Θ', hΘ'Θ⟩ hΘ'
    rw [hYself] at this
    exact this
  have hsa : ¬ extVisibilityReplace s K K ≤ a := not_le.mpr (hnc ⟨Sg'.1, hSgΘ⟩ hSg')
  -- locality of `E(Θ)` at `Θ'`
  obtain ⟨g', σ', hganti, -, -, hσmono, hσ5, hloc⟩ :=
    (p.scheme.consistent Θ).locality ⟨Θ', hΘ'Θ⟩
  have hlocΘ' := hloc ⟨Θ', GradedLe.refl _⟩
  have hlocd := hloc ⟨d, hdΘ'⟩
  have hlocS := hloc Sg'
  change min Y Y =
    min (σ' (p.scheme.rows.E Θ' ⟨Θ', GradedLe.refl _⟩)) (g' (p.scheme.scheme.grade Θ')) at hlocΘ'
  change min (p.scheme.rows.E Θ ⟨d, _⟩) Y = min (σ' b) (g' (p.scheme.scheme.grade d)) at hlocd
  change min (p.scheme.rows.E Θ ⟨Sg'.1, _⟩) Y = min (σ' t) (g' (p.scheme.scheme.grade Sg'.1))
    at hlocS
  have hYg : Y ≤ g' K := by
    rw [min_self, hgr'] at hlocΘ'
    rw [hlocΘ']
    exact min_le_right _ _
  have hgd : g' K ≤ g' (p.scheme.scheme.grade d) := by
    have h2 : p.scheme.scheme.grade d ≤ p.scheme.scheme.grade Θ' := hdΘ'.2
    rw [hgr'] at h2
    rcases h2.lt_or_eq with hlt | heq
    · exact hganti _ _ hlt
    · rw [heq]
  have hgS : g' K ≤ g' (p.scheme.scheme.grade Sg'.1) := by
    have h2 : p.scheme.scheme.grade Sg'.1 ≤ p.scheme.scheme.grade Θ' := Sg'.2.2
    rw [hgr'] at h2
    rcases h2.lt_or_eq with hlt | heq
    · exact hganti _ _ hlt
    · rw [heq]
  -- `a = σ' b`, with `σ' b ≤ g' K`
  have hlocd' : a = min (σ' b) (g' (p.scheme.scheme.grade d)) := by
    rw [← hlocd, min_eq_left haY.le]
  have haσ : a = σ' b := by
    rcases le_total (σ' b) (g' (p.scheme.scheme.grade d)) with hle' | hle'
    · rw [min_eq_left hle'] at hlocd'; exact hlocd'
    · rw [min_eq_right hle'] at hlocd'
      exact absurd (lt_of_lt_of_le haY (hYg.trans hgd)) (not_lt.mpr hlocd'.ge)
  -- the cap inequality at `Θ'` transports through `σ'`
  have htb : σ' (extVisibilityReplace t K K) ≤ a := by
    rw [haσ]; exact hσmono hle
  rcases lt_or_ge s Y with hsY | hsY
  · -- `s = σ' t` with clause 5 available
    have hlocS' : s = min (σ' t) (g' (p.scheme.scheme.grade Sg'.1)) := by
      rw [← hlocS, min_eq_left hsY.le]
    have hsσ : s = σ' t := by
      rcases le_total (σ' t) (g' (p.scheme.scheme.grade Sg'.1)) with hle' | hle'
      · rw [min_eq_left hle'] at hlocS'; exact hlocS'
      · rw [min_eq_right hle'] at hlocS'
        exact absurd (lt_of_lt_of_le hsY (hYg.trans hgS)) (not_lt.mpr hlocS'.ge)
    have hσtK : σ' t ≤ g' K := hsσ ▸ (hsY.le.trans hYg)
    have h5 := hσ5 t K hσtK K le_rfl
    rw [h5, ← hsσ] at htb
    exact hsa htb
  · -- `Y ≤ σ' t`, so `a ≥ Y`
    have hYσ : Y ≤ σ' t := by
      rw [min_eq_right hsY] at hlocS
      exact hlocS.le.trans (min_le_left _ _)
    have : Y ≤ a := hYσ.trans ((hσmono (le_extVisibilityReplace_self t K)).trans htb)
    exact absurd haY (not_lt.mpr this)

/-- Capped **at `Θ`**: some `∞`-cell below `Θ` caps `d` in the row of `Θ`. -/
def CapAt (p : S α n) (Θ : Cell p.scheme.scheme) (d : p.scheme.scheme.below
  (p.scheme.scheme.cell Θ)) :
    Prop :=
  ∃ Sg : p.scheme.scheme.below (p.scheme.scheme.cell Θ), p.label Sg.1 = ⊤ ∧
    extVisibilityReplace (p.scheme.rows.E Θ Sg) p.topGrade p.topGrade ≤ p.scheme.rows.E Θ d

/-- **A capped row is at cap level**: with a non-cap `∞`-cell `d₀` of row `lam + j` (`j < K`)
below `Θ`, every cell capped at `Θ` has row `≥ lam + K` (well-founded induction on the row:
the cap witness is either non-capped, hence in the active band, or capped with a smaller row;
a cell capping itself has finite part `≥ K` and limit part `≥ lam`, else it would cap `d₀`). -/
theorem CapAt.row_ge {p : S α n} {Θ : Cell p.scheme.scheme}
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘ : p.label Θ = ⊤) {d₀ : p.scheme.scheme.below (p.scheme.scheme.cell Θ)}
    (hd₀ : p.label d₀.1 = ⊤) (hc₀ : ¬ p.ProvisionalCap d₀.1) {ν₀ : Ordinal.{0}}
    (hν₀ : p.scheme.rows.E Θ d₀ = ofOrd ν₀) :
    ∀ (ν : Ordinal.{0}) (d : p.scheme.scheme.below (p.scheme.scheme.cell Θ)), p.label d.1 = ⊤ →
      p.scheme.rows.E Θ d = ofOrd ν → CapAt p Θ d → limitPart ν₀ + p.topGrade ≤ ν := by
  set K := p.topGrade with hK
  have hfp₀ : finitePart ν₀ < K := by
    by_contra hge
    apply hc₀
    refine ⟨Θ, d₀.2, d₀, hsc, hgr, hΘ, hd₀, ?_⟩
    change extVisibilityReplace (p.scheme.rows.E Θ d₀) K K ≤ p.scheme.rows.E Θ d₀
    rw [hν₀, extVisibilityReplace_ofOrd, (visibilityReplace_self_iff ν₀ _).mpr (not_lt.mp hge)]
  intro ν
  induction ν using WellFoundedLT.induction with
  | _ ν ih =>
  intro d hd hν ⟨Sg, hSg, hle⟩
  rw [hν] at hle
  rcases ExtOrd.cases (p.scheme.rows.E Θ Sg) with hb | ht | ⟨μ, hμ⟩
  · exact absurd hb (row_ne_bot' p hΘ Sg hSg)
  · rw [ht, extVisibilityReplace_top] at hle
    exact absurd hle (not_le.mpr (ofOrd_lt_top _))
  · rw [hμ, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hle
    by_cases hcapS : CapAt p Θ Sg
    · -- the witness is itself capped
      rcases lt_or_ge μ ν with hlt | hge
      · exact (ih μ hlt Sg hSg hμ hcapS).trans ((le_visibilityReplace_self μ K).trans hle)
      · -- `μ ≥ ν` and `μ ⊔⁺_K K ≤ ν`: then `fp μ ≥ K` (else `μ ⊔⁺ K > μ ≥ ν`), so `ν = μ`
        have hfpμ : K ≤ finitePart μ := by
          by_contra hlt
          rw [visibilityReplace_of_finitePart_lt (not_le.mp hlt)] at hle
          have : ν < limitPart μ + K := by
            calc ν ≤ μ := hge
              _ = limitPart μ + finitePart μ := (decomposition μ).symm
              _ < limitPart μ + K := (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr (not_le.mp hlt))
          exact absurd hle (not_le.mpr this)
        rw [(visibilityReplace_self_iff μ K).mpr hfpμ] at hle
        have hμν : μ = ν := le_antisymm hle hge
        subst hμν
        -- `limitPart μ ≥ limitPart ν₀`, else `d` (row `μ`, `fp μ ≥ K`) would cap `d₀`
        have hlp : limitPart ν₀ ≤ limitPart μ := by
          by_contra hlt
          have hlt' := not_le.mp hlt
          apply hc₀
          refine ⟨Θ, d₀.2, Sg, hsc, hgr, hΘ, hSg, ?_⟩
          change extVisibilityReplace (p.scheme.rows.E Θ Sg) K K ≤ p.scheme.rows.E Θ d₀
          rw [hμ, hν₀, extVisibilityReplace_ofOrd, (visibilityReplace_self_iff μ K).mpr hfpμ,
            ofOrd_le_ofOrd]
          refine le_of_lt ?_
          calc μ = limitPart μ + (finitePart μ : Ordinal.{0}) := (decomposition μ).symm
            _ < limitPart μ + Ordinal.omega0 :=
                (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
            _ ≤ limitPart ν₀ := add_omega0_le_limitPart_of_lt (limitPart_limitPart μ) hlt'
            _ ≤ ν₀ := limitPart_le ν₀
        calc limitPart ν₀ + (K : Ordinal.{0}) ≤ limitPart μ + K := add_le_add hlp le_rfl
          _ ≤ limitPart μ + finitePart μ := add_le_add (le_refl _) (Nat.cast_le.mpr hfpμ)
          _ = μ := decomposition μ
    · -- the witness is a non-cap `∞`-cell: its row lies in the active band
      have hncS : ¬ p.ProvisionalCap Sg.1 := fun hc =>
        hcapS (by
          obtain ⟨Sg₁, h1, h2⟩ := hc.transport Sg.2 hsc hgr hΘ
          exact ⟨Sg₁, h1, h2⟩)
      obtain ⟨hfpμ, -, hlp⟩ := limitPart_eq_of_not_cap hsc hgr hΘ hSg hd₀ hncS hc₀ hμ hν₀
      rw [visibilityReplace_of_finitePart_lt hfpμ, hlp] at hle
      exact hle

/-- Every `∞`-row below a top witness is `≥ K` at cap level: a capped cell's row dominates
`E(Θ')(Σ) ⊔⁺_K K ≥ K` (via its own witness); here we only need the weak form for rows at our
witness `Θ`: if `fp ν ≥ K` then `ν ≥ K`. -/
theorem le_of_finitePart_ge {ν : Ordinal.{0}} {K : ℕ} (h : K ≤ finitePart ν) : (K :
  Ordinal.{0}) ≤ ν :=
  calc (K : Ordinal.{0}) ≤ finitePart ν := Nat.cast_le.mpr h
    _ ≤ limitPart ν + finitePart ν := le_add_of_nonneg_left zero_le
    _ = ν := decomposition ν

/-- **The band bridge.**  Below a top witness `Θ` of a stage type `p` there is a multiple of
`ω`, `lam`, such that every `∞`-cell `d` below `Θ` has row `≥ lam` and provisional value
`bandMap α lam K^p (E(Θ)(d))`. -/
theorem exists_bandBridge (p : S α n) {Θ : Cell p.scheme.scheme}
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘ : p.label Θ = ⊤) :
    ∃ lam : Ordinal.{0}, limitPart lam = lam ∧
      ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ), p.label d.1 = ⊤ →
        ofOrd lam ≤ p.scheme.rows.E Θ d ∧
          p.IsProvisionalValue d.1 (bandMap α lam p.topGrade (p.scheme.rows.E Θ d)) := by
  classical
  set K := p.topGrade with hK
  -- the cap case is uniform; the band index at `Θ` is the finite part of the row
  have hcapval : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ), p.label d.1 = ⊤ →
      p.ProvisionalCap d.1 → p.IsProvisionalValue d.1 (ofOrd (α + K)) :=
    fun d hd hc => Or.inr (Or.inl ⟨hd, hc, rfl⟩)
  have hbandval : ∀ (d : p.scheme.scheme.below (p.scheme.scheme.cell Θ)) (ν : Ordinal.{0}),
      p.label d.1 = ⊤ → ¬ p.ProvisionalCap d.1 → p.scheme.rows.E Θ d = ofOrd ν →
      finitePart ν < K ∧ p.IsProvisionalValue d.1 (ofOrd (α + finitePart ν)) := by
    intro d ν hd hc hν
    have hfp : finitePart ν < K := by
      by_contra hge
      apply hc
      refine ⟨Θ, d.2, d, hsc, hgr, hΘ, hd, ?_⟩
      change extVisibilityReplace (p.scheme.rows.E Θ d) K K ≤ p.scheme.rows.E Θ d
      rw [hν, extVisibilityReplace_ofOrd, (visibilityReplace_self_iff ν _).mpr (not_lt.mp hge)]
    refine ⟨hfp, Or.inr (Or.inr ⟨hd, hc, finitePart ν, ⟨Θ, d.2, hsc, hgr, hΘ, ?_⟩, rfl⟩)⟩
    change p.scheme.rows.E Θ d = extVisibilityReplace (p.scheme.rows.E Θ d) K (finitePart ν)
    rw [hν, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfp, decomposition]
  -- rows of `∞`-cells are `⊤` or ordinals
  have hrow : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ), p.label d.1 = ⊤ →
      p.scheme.rows.E Θ d = ⊤ ∨ ∃ ν, p.scheme.rows.E Θ d = ofOrd ν := by
    intro d hd
    rcases ExtOrd.cases (p.scheme.rows.E Θ d) with hb | ht | ⟨ν, hν⟩
    · exact absurd hb (row_ne_bot' p hΘ d hd)
    · exact Or.inl ht
    · exact Or.inr ⟨ν, hν⟩
  by_cases hex : ∃ (d₀ : p.scheme.scheme.below (p.scheme.scheme.cell Θ)) (ν₀ : Ordinal.{0}),
      p.label d₀.1 = ⊤ ∧ ¬ p.ProvisionalCap d₀.1 ∧ p.scheme.rows.E Θ d₀ = ofOrd ν₀
  · obtain ⟨d₀, ν₀, hd₀, hc₀, hν₀⟩ := hex
    refine ⟨limitPart ν₀, limitPart_limitPart ν₀, fun d hd => ?_⟩
    rcases hrow d hd with ht | ⟨ν, hν⟩
    · rw [ht, bandMap_top]
      exact ⟨le_top, hcapval d hd (by
        refine ⟨Θ, d.2, d, hsc, hgr, hΘ, hd, ?_⟩
        change extVisibilityReplace (p.scheme.rows.E Θ d) K K ≤ p.scheme.rows.E Θ d
        rw [ht]; exact le_top)⟩
    · rw [hν]
      by_cases hc : p.ProvisionalCap d.1
      · -- capped: capped at `Θ` by transport, hence at cap level of the active band
        have hcapΘ : CapAt p Θ d := by
          obtain ⟨Sg₁, h1, h2⟩ := hc.transport d.2 hsc hgr hΘ
          exact ⟨Sg₁, h1, h2⟩
        have hge := CapAt.row_ge hsc hgr hΘ hd₀ hc₀ hν₀ ν d hd hν hcapΘ
        refine ⟨ofOrd_le_ofOrd.mpr ((le_add_of_nonneg_right zero_le).trans hge), ?_⟩
        rw [bandMap_ofOrd_of_cap hge]
        exact hcapval d hd hc
      · obtain ⟨hfp, hval⟩ := hbandval d ν hd hc hν
        obtain ⟨-, -, hlp⟩ := limitPart_eq_of_not_cap hsc hgr hΘ hd hd₀ hc hc₀ hν hν₀
        have hlν : limitPart ν₀ ≤ ν := by rw [← hlp]; exact limitPart_le ν
        have hlt : ν < limitPart ν₀ + K := by
          rw [← hlp]
          calc ν = limitPart ν + (finitePart ν : Ordinal.{0}) := (decomposition ν).symm
            _ < limitPart ν + K := (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hfp)
        refine ⟨ofOrd_le_ofOrd.mpr hlν, ?_⟩
        rw [bandMap_ofOrd_of_band hlν hlt]
        exact hval
  · -- every `∞`-cell below `Θ` is capped: `lam = 0`
    push Not at hex
    refine ⟨0, by simp [limitPart], fun d hd => ?_⟩
    have hc : p.ProvisionalCap d.1 := by
      rcases hrow d hd with ht | ⟨ν, hν⟩
      · refine ⟨Θ, d.2, d, hsc, hgr, hΘ, hd, ?_⟩
        change extVisibilityReplace (p.scheme.rows.E Θ d) K K ≤ p.scheme.rows.E Θ d
        rw [ht]; exact le_top
      · by_contra hnc
        exact hex d ν hd hnc hν
    refine ⟨?_, ?_⟩
    · rcases hrow d hd with ht | ⟨ν, hν⟩
      · rw [ht]; exact le_top
      · rw [hν]; exact ofOrd_le_ofOrd.mpr zero_le
    · rcases hrow d hd with ht | ⟨ν, hν⟩
      · rw [ht, bandMap_top]; exact hcapval d hd hc
      · rw [hν]
        -- every cap row is `≥ K`: the witness's row `μ` has `μ ⊔⁺_K K ≥ K`
        obtain ⟨Sg₁, h1, h2⟩ := hc.transport d.2 hsc hgr hΘ
        have hK : (0 : Ordinal.{0}) + K ≤ ν := by
          rw [zero_add]
          rcases ExtOrd.cases (p.scheme.rows.E Θ Sg₁) with hb | ht | ⟨μ, hμ⟩
          · exact absurd hb (row_ne_bot' p hΘ Sg₁ h1)
          · rw [ht, extVisibilityReplace_top] at h2
            change ⊤ ≤ p.scheme.rows.E Θ d at h2
            rw [hν] at h2
            exact absurd h2 (not_le.mpr (ofOrd_lt_top _))
          · change extVisibilityReplace (p.scheme.rows.E Θ Sg₁) K K ≤ p.scheme.rows.E Θ d at h2
            rw [hμ, hν, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at h2
            refine le_trans ?_ h2
            unfold visibilityReplace ordinalReplace
            split_ifs with hfp
            · exact le_add_of_nonneg_left zero_le
            · exact le_of_finitePart_ge (not_lt.mp hfp)
        rw [bandMap_ofOrd_of_cap hK]
        exact hcapval d hd hc

open Transform in
/-- **Lemma 5.3.5 at a top witness**: the row of a full-scope `∞`-cell `Θ` of grade `K^p`
transforms to the provisional values of the cells below `Θ` (`p⁺(Θ) = α + K^p` dominates
them all, so the cap by `p⁺(Θ)` is invisible). -/
theorem topRow_transformsTo_provisional (p : S α n) (hα : Order.IsSuccLimit α)
    {Θ : Cell p.scheme.scheme}
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘ : p.label Θ = ⊤) :
    TransformsTo (fun d : p.scheme.scheme.below (p.scheme.scheme.cell Θ) =>
        p.scheme.scheme.grade d.1)
      (p.scheme.rows.E Θ) (fun d => p.someProvisionalValue d.1) := by
  obtain ⟨g, σ, hganti, hgself, hσbot, hσmono, hσ5, heq⟩ := p.respects.locality Θ
  obtain ⟨lam, hlam, hbridge⟩ := exists_bandBridge p hsc hgr hΘ
  have heq' : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ),
      p.label d.1 = min (σ (p.scheme.rows.E Θ d)) (g (p.scheme.scheme.grade d.1)) := by
    intro d
    have := heq d
    change min (p.label d.1) (p.label Θ) = min (σ (p.scheme.rows.E Θ d))
      (g (p.scheme.scheme.grade d.1)) at this
    rwa [hΘ, min_top_right] at this
  have hgK : ∀ k, k ≤ p.topGrade → g k = ⊤ := by
    intro k hk
    have hΘ' := heq' ⟨Θ, GradedLe.refl _⟩
    change p.label Θ = min (σ (p.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩))
      (g (p.scheme.scheme.grade Θ)) at hΘ'
    rw [hΘ, hgr] at hΘ'
    have hgKtop : g p.topGrade = ⊤ := top_le_iff.mp (hΘ'.le.trans (min_le_right _ _))
    rcases hk.lt_or_eq with hlt | rfl
    · exact top_le_iff.mp (hgKtop ▸ hganti _ _ hlt)
    · exact hgKtop
  refine TransformsTo.comp_bandMap (q := fun d => p.label d.1) g σ hganti hgself hσbot hσmono hσ5
    heq' hα hlam p.topGrade ?_ hgK ?_ ?_ ?_
  · intro d
    have h2 : p.scheme.scheme.grade d.1 ≤ p.scheme.scheme.grade Θ := d.2.2
    rwa [hgr] at h2
  · intro d
    exact p.label_bound d.1
  · intro d hd
    exact someProvisionalValue_of_ne_top hd.ne_top
  · intro d hd
    obtain ⟨hle, hval⟩ := hbridge d hd
    exact ⟨hle, (isProvisionalValue_iff.mp hval).symm⟩

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ProvisionalLocality
section _Consolidated_002

/-! # Locality of the provisional labelling at every top-labelled controller

Lemma 5.3.5 at an arbitrary `∞`-cell `Σ`: `E(Σ) ⇒ min (p⁺, p⁺(Σ))`.  At a maximal top witness
`Θ` the provisional value is the band map of `E(Θ)` (`ProvisionalBandBridge`); at a controller
`Σ ≠ Θ` the target `min (p⁺ d) (p⁺ Σ)` is the band map of `min (E(Θ)(d)) (E(Θ)(Σ))` on the
`∞`-cells — a function of the row of `Θ`, **not** of the row of `Σ` (row consistency
`E(Σ) ⇒ E(Θ)↾` may collapse band indices above the grade of `Σ`, so `p⁺` is not a band map of
`E(Σ)` and `TransformsTo.comp_bandMap` does not apply) — while on the finite cells it is the
label, reached from `E(Σ)` by the locality witness of the labels.

## The two-witness splice

`TransformsTo.merge_bandMap` composes the two: the label witness `⟨g, σ⟩ : E(Σ) ⇒ p↾` on the
region `σ < α`, and the band map of the row-consistency witness
`⟨g₁, σ₁⟩ : E(Σ) ⇒ min (E(Θ)↾, E(Θ)(Σ))` on the region `σ ≥ α`; the suppressor is `⊥` above
`J = grade Σ`, where `g = ⊤` keeps clause 5 honest exactly as in `comp_bandMap` (which is the
instance `σ₁ = id`, `g₁ = ⊤`).  This is not a general composite (Lemma 2.3.14 remains blocked,
#89/NC): both regions carry explicit hypotheses, and the cut between them is a constant below
`α`.

## The cap argument

Visibility replacement is **not** monotone in the value: `⊔⁺_k i a < a` when `i < fp a < k`.
So in the band region with `g₁ k < σ₁ a` (both at cap level, forced by injectivity of the band
map on the band, `cap_of_bandMap_eq_of_lt`) clause 5 cannot be read off monotonicity.
`cap_le_of_witness` instead reads clause 5 of `σ₁` at the *lowered* point `⊔⁺_k i a`, which
`⊔⁺_k (fp a)` sends back to `a`: were `σ₁ (⊔⁺_k i a)` below cap level, `σ₁ a` would be at most
`lam + K`, contradicting `g₁ k < σ₁ a`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

namespace Value

/-- An ordinal in the band `[lam, lam + K)` of a multiple `lam` of `ω` has limit part `lam`
and finite part `< K`. -/
theorem limitPart_eq_and_finitePart_lt_of_band {lam ν : Ordinal.{0}}
    (hlam : limitPart lam = lam) {K : ℕ} (h₁ : lam ≤ ν) (h₂ : ν < lam + K) :
    limitPart ν = lam ∧ finitePart ν < K := by
  have hle : lam ≤ limitPart ν := by have := limitPart_mono h₁; rwa [hlam] at this
  have heq : limitPart ν = lam := by
    rcases hle.lt_or_eq with hlt | heq
    · exfalso
      have h3 := add_omega0_le_limitPart_of_lt hlam hlt
      have h4 : lam + (K : Ordinal.{0}) < lam + Ordinal.omega0 :=
        (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      exact absurd ((limitPart_le ν).trans_lt h₂) (not_lt.mpr (h4.le.trans h3))
    · exact heq.symm
  refine ⟨heq, ?_⟩
  have hdec := decomposition ν
  rw [heq] at hdec
  rw [← hdec] at h₂
  exact Nat.cast_lt.mp ((add_lt_add_iff_left lam).mp h₂)

/-- Below cap level, visibility replacement at `k ≤ K` with `j ≤ k` stays at or below cap. -/
theorem visibilityReplace_le_cap_of_lt {lam ρ : Ordinal.{0}} (hlam : limitPart lam = lam)
    {K k j : ℕ} (hρ : ρ < lam + K) (hk : k ≤ K) (hj : j ≤ k) :
    visibilityReplace ρ k j ≤ lam + K := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · have hlim : limitPart ρ ≤ lam := by
      by_contra hlt
      have h3 := add_omega0_le_limitPart_of_lt hlam (not_le.mp hlt)
      have h4 : lam + (K : Ordinal.{0}) < lam + Ordinal.omega0 :=
        (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      exact absurd ((limitPart_le ρ).trans_lt hρ) (not_lt.mpr (h4.le.trans h3))
    exact add_le_add hlim ((Nat.cast_le (α := Ordinal.{0})).mpr (hj.trans hk))
  · exact hρ.le

/-- Visibility replacement does not drop below a multiple of `ω` that bounds the input. -/
theorem le_visibilityReplace_of_le_of_limitPart_eq {lam ν : Ordinal.{0}}
    (hlam : limitPart lam = lam) (hν : lam ≤ ν) (k i : ℕ) : lam ≤ visibilityReplace ν k i := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · have := limitPart_mono hν
    rw [hlam] at this
    exact this.trans (le_add_of_nonneg_right zero_le)
  · exact hν

/-- Replacing the finite part downwards (`i < fp ν < k`) is undone by replacing it back. -/
theorem visibilityReplace_visibilityReplace_finitePart {ν : Ordinal.{0}} {k i : ℕ}
    (hfp : finitePart ν < k) (hi : i < k) :
    visibilityReplace (visibilityReplace ν k i) k (finitePart ν) = ν := by
  have h1 : visibilityReplace ν k i = limitPart ν + i := by
    unfold visibilityReplace ordinalReplace; rw [ite_eq_left hfp]
  rw [h1]
  have h2 : finitePart (limitPart ν + i) < k := by rw [finitePart_limitPart_add_nat]; exact hi
  unfold visibilityReplace ordinalReplace
  rw [ite_eq_left h2, limitPart_limitPart_add_nat, decomposition]

end Value

namespace ExtOrd

/-- The band map commutes with `min` at or above `lam`. -/
theorem bandMap_min {α lam : Ordinal.{0}} (hlam : limitPart lam = lam) (K : ℕ) {x y : ExtOrd}
    (hx : ofOrd lam ≤ x) (hy : ofOrd lam ≤ y) :
    bandMap α lam K (min x y) = min (bandMap α lam K x) (bandMap α lam K y) := by
  rcases le_total x y with h | h
  · rw [min_eq_left h, min_eq_left (bandMap_mono_of_le hlam K hx h)]
  · rw [min_eq_right h, min_eq_right (bandMap_mono_of_le hlam K hy h)]

/-- At or above cap level the band map is the cap `α + K`. -/
theorem bandMap_of_cap_le {α lam : Ordinal.{0}} {K : ℕ} {x : ExtOrd}
    (hx : ofOrd (lam + K) ≤ x) : bandMap α lam K x = ofOrd (α + K) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_ofOrd _))
  · exact bandMap_top α lam K
  · exact bandMap_ofOrd_of_cap (ofOrd_le_ofOrd.mp hx)

/-- Two values at or above `lam`, strictly ordered, with the same band-map value, are both at
cap level (the band map is injective on the band `[lam, lam + K)`). -/
theorem cap_of_bandMap_eq_of_lt {α lam : Ordinal.{0}} (hlam : limitPart lam = lam) (K : ℕ)
    {x y : ExtOrd} (hx : ofOrd lam ≤ x) (hxy : x < y)
    (h : bandMap α lam K x = bandMap α lam K y) : ofOrd (lam + K) ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_ofOrd _))
  · exact absurd hxy (not_lt.mpr le_top)
  · by_contra hcap
    have hν : ν < lam + K := not_le.mp (fun h' => hcap (ofOrd_le_ofOrd.mpr h'))
    have hlν : lam ≤ ν := ofOrd_le_ofOrd.mp hx
    obtain ⟨hlimν, hfpν⟩ := limitPart_eq_and_finitePart_lt_of_band hlam hlν hν
    rw [bandMap_ofOrd_of_band hlν hν] at h
    rcases ExtOrd.cases y with rfl | rfl | ⟨ρ, rfl⟩
    · exact absurd hxy (not_lt.mpr bot_le)
    · rw [bandMap_top, ofOrd_inj] at h
      have := Nat.cast_injective (R := Ordinal.{0}) (add_left_cancel h)
      omega
    · have hνρ : ν < ρ := ofOrd_lt_ofOrd.mp hxy
      by_cases hρ : lam + K ≤ ρ
      · rw [bandMap_ofOrd_of_cap hρ, ofOrd_inj] at h
        have := Nat.cast_injective (R := Ordinal.{0}) (add_left_cancel h)
        omega
      · have hρ' : ρ < lam + K := not_le.mp hρ
        obtain ⟨hlimρ, _⟩ :=
          limitPart_eq_and_finitePart_lt_of_band hlam (hlν.trans hνρ.le) hρ'
        rw [bandMap_ofOrd_of_band (hlν.trans hνρ.le) hρ', ofOrd_inj] at h
        have hfp := Nat.cast_injective (R := Ordinal.{0}) (add_left_cancel h)
        have h1 := decomposition ν
        have h2 := decomposition ρ
        rw [hlimν] at h1
        rw [hlimρ, ← hfp] at h2
        rw [← h1, ← h2] at hνρ
        exact lt_irrefl _ hνρ

end ExtOrd

open Transform in
/-- In a transform witness `⟨g₁, σ₁⟩`, a value `a` sent strictly above a cap-level threshold
`g₁ k ≥ lam + K` stays at cap level under every visibility replacement at `k`: if the
replacement lowers `a` (`i < fp a < k`), clause 5 of `σ₁` at the lowered point `⊔⁺_k i a`
(which `⊔⁺_k (fp a)` sends back to `a`) would otherwise pin `σ₁ a ≤ lam + K`. -/
theorem cap_le_of_witness {g₁ : ℕ → ExtOrd} {σ₁ : ExtOrd → ExtOrd} (hσ₁mono : Monotone σ₁)
    (hσ₁5 : ∀ (a : ExtOrd) (k : ℕ), σ₁ a ≤ g₁ k → ∀ i : ℕ, i ≤ k →
      σ₁ (extVisibilityReplace a k i) = extVisibilityReplace (σ₁ a) k i)
    {lam : Ordinal.{0}} (hlam : limitPart lam = lam) {K k i : ℕ} (hk : k ≤ K) (_hi : i ≤ k)
    {a : ExtOrd} (hcap : ofOrd (lam + K) ≤ g₁ k) (hlt : g₁ k < σ₁ a) :
    ofOrd (lam + K) ≤ σ₁ (extVisibilityReplace a k i) := by
  have hcapa : ofOrd (lam + K) ≤ σ₁ a := hcap.trans hlt.le
  rcases ExtOrd.cases a with rfl | rfl | ⟨ν, rfl⟩
  · rwa [extVisibilityReplace_bot]
  · rwa [extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd]
    by_cases hfp : finitePart ν < k
    · have hrep : visibilityReplace ν k i = limitPart ν + i := by
        unfold visibilityReplace ordinalReplace; rw [ite_eq_left hfp]
      by_cases hi' : finitePart ν ≤ i
      · -- the replacement does not lower `a`
        have hle : ofOrd ν ≤ ofOrd (visibilityReplace ν k i) := by
          rw [hrep, ofOrd_le_ofOrd]
          calc ν = limitPart ν + (finitePart ν : Ordinal.{0}) := (decomposition ν).symm
            _ ≤ limitPart ν + (i : Ordinal.{0}) :=
                add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr hi')
        exact hcapa.trans (hσ₁mono hle)
      · -- the replacement lowers `a`; read clause 5 at the lowered point
        have hi'' : i < finitePart ν := not_le.mp hi'
        by_contra hcon
        have hb : σ₁ (ofOrd (visibilityReplace ν k i)) ≤ g₁ k :=
          (not_le.mp hcon).le.trans hcap
        have h5 := hσ₁5 _ k hb (finitePart ν) hfp.le
        rw [extVisibilityReplace_ofOrd,
          visibilityReplace_visibilityReplace_finitePart hfp (hi''.trans hfp)] at h5
        rw [h5] at hlt
        rcases ExtOrd.cases (σ₁ (ofOrd (visibilityReplace ν k i))) with hb' | ht' | ⟨ρ, hρ⟩
        · rw [hb', extVisibilityReplace_bot] at hlt
          exact absurd (hcap.trans_lt hlt) (not_lt.mpr bot_le)
        · rw [ht'] at hcon
          exact hcon le_top
        · rw [hρ] at hlt hcon
          have hρ' : ρ < lam + K := ofOrd_lt_ofOrd.mp (not_le.mp hcon)
          rw [extVisibilityReplace_ofOrd] at hlt
          have := visibilityReplace_le_cap_of_lt hlam hρ' hk hfp.le
          exact absurd (hcap.trans_lt hlt) (not_lt.mpr (ofOrd_le_ofOrd.mpr this))
    · rw [visibilityReplace_of_not_lt hfp]; exact hcapa

open Transform in
/-- **Two-witness band-map merge.**  On a finite cell family of grades `≤ J ≤ K`:
`⟨g, σ⟩ : p ⇒ q` with `g = ⊤` up to `J` and `q` valued below `α` or `⊤`; `⟨g₁, σ₁⟩ : p ⇒ r`
arbitrary; `q'` keeps `q` where `q < α` and is the band map of `r` (a value `≥ lam`) where
`q = ⊤`.  Then `p ⇒ q'`.  (`comp_bandMap` is the instance `r = p`.) -/
theorem TransformsTo.merge_bandMap {D : Type*} [Finite D] {grade : D → ℕ}
    {p q r q' : D → ExtOrd}
    (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd)
    (hσbot : σ ⊥ = ⊥) (hσmono : Monotone σ)
    (hσ5 : ∀ (a : ExtOrd) (k : ℕ), σ a ≤ g k → ∀ i : ℕ, i ≤ k →
      σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i)
    (heq : ∀ d, q d = min (σ (p d)) (g (grade d)))
    (g₁ : ℕ → ExtOrd) (σ₁ : ExtOrd → ExtOrd)
    (hg₁anti : ∀ n m : ℕ, n < m → g₁ m ≤ g₁ n)
    (hg₁self : ∀ n : ℕ, g₁ n = extVisibilityReplace (g₁ n) n n)
    (hσ₁mono : Monotone σ₁)
    (hσ₁5 : ∀ (a : ExtOrd) (k : ℕ), σ₁ a ≤ g₁ k → ∀ i : ℕ, i ≤ k →
      σ₁ (extVisibilityReplace a k i) = extVisibilityReplace (σ₁ a) k i)
    (heq₁ : ∀ d, r d = min (σ₁ (p d)) (g₁ (grade d)))
    {α lam : Ordinal.{0}} (hα : Order.IsSuccLimit α) (hlam : limitPart lam = lam) (K J : ℕ)
    (hJK : J ≤ K) (hgr : ∀ d, grade d ≤ J) (hgJ : ∀ k, k ≤ J → g k = ⊤)
    (hbound : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (hlow : ∀ d, q d < ofOrd α → q' d = q d)
    (htop : ∀ d, q d = ⊤ → ofOrd lam ≤ r d ∧ q' d = bandMap α lam K (r d)) :
    TransformsTo grade p q' := by
  classical
  have := Fintype.ofFinite D
  have hα0 : (0 : Ordinal.{0}) < α := hα.pos
  have hαlam : ∀ x : ExtOrd, x ≠ ⊥ → ofOrd α ≤ bandMap α lam K x :=
    fun x hx => le_bandMap_of_ne_bot α lam K hx
  have hlam_ne_bot : ∀ x : ExtOrd, ofOrd lam ≤ x → x ≠ ⊥ := fun x hx hb => by
    rw [hb] at hx; exact absurd hx (not_le.mpr (bot_lt_ofOrd _))
  -- every cell's `q` is `σ (p d)`
  have hq : ∀ d, q d = σ (p d) := fun d => by rw [heq d, hgJ _ (hgr d), min_top_right]
  -- the sub-`α` bounds `c₁ = μ + K' < c = μ + (K' + 1)`
  let S : Ordinal.{0} :=
    Finset.univ.sup fun d => if σ (p d) < ofOrd α then ordOrZero (σ (p d)) else 0
  have hS : S < α := by
    rw [Finset.sup_lt_iff hα0]
    intro d _
    split_ifs with hd
    · rcases ExtOrd.cases (σ (p d)) with hb | ht | ⟨ν, hν⟩
      · rw [hb, ordOrZero_bot]; exact hα0
      · rw [ht] at hd; exact absurd hd (not_lt.mpr le_top)
      · rw [hν, ordOrZero_ofOrd]; rw [hν] at hd; exact ofOrd_lt_ofOrd.mp hd
    · exact hα0
  let μ : Ordinal.{0} := limitPart S
  have hμ : limitPart μ = μ := limitPart_limitPart S
  let K' : ℕ := max K (finitePart S)
  have hKK' : K ≤ K' := le_max_left _ _
  let c₁ : Ordinal.{0} := μ + K'
  let c : Ordinal.{0} := μ + (K' + 1 : ℕ)
  have hμα : μ + Ordinal.omega0 ≤ α :=
    add_omega0_le_of_lt_isSuccLimit hα ((limitPart_le S).trans_lt hS)
  have hc₁ : c₁ < α := by
    calc μ + (K' : Ordinal.{0}) < μ + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ ≤ α := hμα
  have hc : c < α := by
    calc μ + ((K' + 1 : ℕ) : Ordinal.{0}) < μ + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ ≤ α := hμα
  have hc₁c : c₁ < c := by
    change μ + (K' : Ordinal.{0}) < μ + ((K' + 1 : ℕ) : Ordinal.{0})
    exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr (Nat.lt_succ_self _))
  have hc₁α : ofOrd c₁ < ofOrd α := ofOrd_lt_ofOrd.mpr hc₁
  have hcα : ofOrd c < ofOrd α := ofOrd_lt_ofOrd.mpr hc
  have hc₁c' : ofOrd c₁ < ofOrd c := ofOrd_lt_ofOrd.mpr hc₁c
  have hfpc₁ : finitePart c₁ = K' := finitePart_limitPart_add_nat' hμ K'
  have hfpc : finitePart c = K' + 1 := finitePart_limitPart_add_nat' hμ (K' + 1)
  have hc₁self : ∀ k, k ≤ K → extVisibilityReplace (ofOrd c₁) k k = ofOrd c₁ := fun k hk => by
    have hkc : k ≤ finitePart c₁ := by rw [hfpc₁]; exact hk.trans hKK'
    rw [extVisibilityReplace_ofOrd, (visibilityReplace_self_iff c₁ k).mpr hkc]
  have hcrep : ∀ k i, k ≤ K → i ≤ k → extVisibilityReplace (ofOrd c) k i = ofOrd c := by
    intro k i hk _
    have hnl : ¬ finitePart c < k := by
      rw [hfpc]; exact not_lt.mpr ((hk.trans hKK').trans (Nat.le_succ _))
    rw [extVisibilityReplace_ofOrd, visibilityReplace_of_not_lt hnl]
  have hSc₁ : S ≤ c₁ := by
    calc S = limitPart S + (finitePart S : Ordinal.{0}) := (decomposition S).symm
      _ ≤ c₁ := add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr (le_max_right _ _))
  have hσc : ∀ d, σ (p d) < ofOrd α → σ (p d) ≤ ofOrd c₁ := fun d hd => by
    have hxS : ordOrZero (σ (p d)) ≤ S := by
      have := Finset.le_sup
        (f := fun d => if σ (p d) < ofOrd α then ordOrZero (σ (p d)) else 0) (Finset.mem_univ d)
      rwa [ite_eq_left hd] at this
    rcases ExtOrd.cases (σ (p d)) with hb | ht | ⟨ν, hν⟩
    · rw [hb]; exact bot_le
    · rw [ht] at hd; exact absurd hd (not_lt.mpr le_top)
    · rw [hν] at hxS ⊢
      rw [ordOrZero_ofOrd] at hxS
      rw [ofOrd_le_ofOrd]
      exact hxS.trans hSc₁
  -- region closure
  have hlowreg : ∀ (a : ExtOrd) (k i : ℕ), k ≤ J → i ≤ k → σ a < ofOrd α →
      σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i ∧
        σ (extVisibilityReplace a k i) < ofOrd α := by
    intro a k i hk hi ha
    have h5 := hσ5 a k (by rw [hgJ k hk]; exact le_top) i hi
    refine ⟨h5, ?_⟩
    rw [h5]
    rcases ExtOrd.cases (σ a) with hb | ht | ⟨ν, hν⟩
    · rw [hb, extVisibilityReplace_bot]; exact bot_lt_ofOrd _
    · rw [ht] at ha; exact absurd ha (not_lt.mpr le_top)
    · rw [hν] at ha ⊢
      rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
      exact visibilityReplace_lt_of_lt hα (ofOrd_lt_ofOrd.mp ha) k i
  have hhighreg : ∀ (a : ExtOrd) (k i : ℕ), k ≤ J → i ≤ k → ¬ σ a < ofOrd α →
      ¬ σ (extVisibilityReplace a k i) < ofOrd α := by
    intro a k i hk hi ha
    have h5 := hσ5 a k (by rw [hgJ k hk]; exact le_top) i hi
    rw [h5]
    rcases ExtOrd.cases (σ a) with hb | ht | ⟨ν, hν⟩
    · rw [hb] at ha; exact absurd (bot_lt_ofOrd α) ha
    · rw [ht, extVisibilityReplace_top]; exact not_lt.mpr le_top
    · rw [hν] at ha ⊢
      rw [extVisibilityReplace_ofOrd]
      intro hlt
      apply ha
      rw [ofOrd_lt_ofOrd] at hlt ⊢
      have hαν : α ≤ ν := not_lt.mp (fun h => ha (ofOrd_lt_ofOrd.mpr h))
      unfold visibilityReplace ordinalReplace at hlt
      split_ifs at hlt with h
      · exact absurd ((succLimit_le_limitPart hα hαν).trans (le_add_of_nonneg_right zero_le))
          (not_le.mpr hlt)
      · exact absurd hαν (not_le.mpr hlt)
  have hne_bot : ∀ a : ExtOrd, ¬ σ a < ofOrd α → a ≠ ⊥ := fun a ha hb => by
    rw [hb, hσbot] at ha; exact ha (bot_lt_ofOrd α)
  -- the witnesses
  let σ' : ExtOrd → ExtOrd := fun a =>
    if σ a < ofOrd α then min (σ a) (ofOrd c₁)
    else if σ₁ a < ofOrd lam then ofOrd c else bandMap α lam K (σ₁ a)
  let g' : ℕ → ExtOrd := fun k =>
    if k ≤ J then (if ofOrd lam ≤ g₁ k then bandMap α lam K (g₁ k) else ofOrd c₁) else ⊥
  have hσ'low : ∀ a, σ a < ofOrd α → σ' a = min (σ a) (ofOrd c₁) := fun a ha => by
    change (if σ a < ofOrd α then _ else _) = _
    rw [ite_eq_left ha]
  have hσ'free : ∀ a, ¬ σ a < ofOrd α → σ₁ a < ofOrd lam → σ' a = ofOrd c := fun a ha hl => by
    change (if σ a < ofOrd α then _ else if σ₁ a < ofOrd lam then _ else _) = _
    rw [ite_eq_right ha, ite_eq_left hl]
  have hσ'band : ∀ a, ¬ σ a < ofOrd α → ¬ σ₁ a < ofOrd lam →
      σ' a = bandMap α lam K (σ₁ a) := fun a ha hl => by
    change (if σ a < ofOrd α then _ else if σ₁ a < ofOrd lam then _ else _) = _
    rw [ite_eq_right ha, ite_eq_right hl]
  have hσ'high_ge : ∀ a, ¬ σ a < ofOrd α → ofOrd c ≤ σ' a := fun a ha => by
    by_cases hl : σ₁ a < ofOrd lam
    · rw [hσ'free a ha hl]
    · rw [hσ'band a ha hl]
      exact hcα.le.trans (hαlam _ (hlam_ne_bot _ (not_lt.mp hl)))
  have hσ'low_le : ∀ a, σ a < ofOrd α → σ' a ≤ ofOrd c₁ := fun a ha => by
    rw [hσ'low a ha]; exact min_le_right _ _
  have hg'high : ∀ k, k ≤ J → ofOrd lam ≤ g₁ k → g' k = bandMap α lam K (g₁ k) :=
    fun k hk hl => by
      change (if k ≤ J then (if ofOrd lam ≤ g₁ k then _ else _) else _) = _
      rw [ite_eq_left hk, ite_eq_left hl]
  have hg'low : ∀ k, k ≤ J → ¬ ofOrd lam ≤ g₁ k → g' k = ofOrd c₁ := fun k hk hl => by
    change (if k ≤ J then (if ofOrd lam ≤ g₁ k then _ else _) else _) = _
    rw [ite_eq_left hk, ite_eq_right hl]
  have hg'top : ∀ k, J < k → g' k = ⊥ := fun k hk => by
    change (if k ≤ J then _ else _) = _; rw [ite_eq_right (not_le.mpr hk)]
  have hg'ge : ∀ k, k ≤ J → ofOrd c₁ ≤ g' k := fun k hk => by
    by_cases hl : ofOrd lam ≤ g₁ k
    · rw [hg'high k hk hl]; exact hc₁α.le.trans (hαlam _ (hlam_ne_bot _ hl))
    · rw [hg'low k hk hl]
  -- a high `σ'`-value below `g' k` forces the high branch of `g'`
  have hforce : ∀ a k, k ≤ J → ¬ σ a < ofOrd α → σ' a ≤ g' k → ofOrd lam ≤ g₁ k := by
    intro a k hk ha hle
    by_contra hl
    rw [hg'low k hk hl] at hle
    exact absurd (hc₁c'.trans_le ((hσ'high_ge a ha).trans hle)) (lt_irrefl _)
  refine ⟨g', σ', ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- antitone
    intro k₁ k₂ hlt
    by_cases h2 : k₂ ≤ J
    · have h1 : k₁ ≤ J := hlt.le.trans h2
      by_cases hl2 : ofOrd lam ≤ g₁ k₂
      · have hl1 : ofOrd lam ≤ g₁ k₁ := hl2.trans (hg₁anti _ _ hlt)
        rw [hg'high k₂ h2 hl2, hg'high k₁ h1 hl1]
        exact bandMap_mono_of_le hlam K hl2 (hg₁anti _ _ hlt)
      · rw [hg'low k₂ h2 hl2]; exact hg'ge k₁ h1
    · rw [hg'top k₂ (not_le.mp h2)]; exact bot_le
  · -- self-visible
    intro k
    by_cases hk : k ≤ J
    · by_cases hl : ofOrd lam ≤ g₁ k
      · rw [hg'high k hk hl]
        have h1 := bandMap_extVisibilityReplace (α := α) hα hlam (hk.trans hJK) le_rfl hl
        rw [← hg₁self k] at h1
        exact h1
      · rw [hg'low k hk hl, hc₁self k (hk.trans hJK)]
    · rw [hg'top k (not_le.mp hk), extVisibilityReplace_bot]
  · -- `σ' ⊥ = ⊥`
    rw [hσ'low ⊥ (by rw [hσbot]; exact bot_lt_ofOrd _), hσbot, min_eq_left bot_le]
  · -- monotone
    intro a b hab
    by_cases ha : σ a < ofOrd α
    · by_cases hb : σ b < ofOrd α
      · rw [hσ'low a ha, hσ'low b hb]; exact min_le_min_right _ (hσmono hab)
      · exact (hσ'low_le a ha).trans (hc₁c'.le.trans (hσ'high_ge b hb))
    · have hb : ¬ σ b < ofOrd α := fun hb => ha (lt_of_le_of_lt (hσmono hab) hb)
      by_cases hla : σ₁ a < ofOrd lam
      · rw [hσ'free a ha hla]; exact hσ'high_ge b hb
      · have hlb : ¬ σ₁ b < ofOrd lam := fun hlb => hla (lt_of_le_of_lt (hσ₁mono hab) hlb)
        rw [hσ'band a ha hla, hσ'band b hb hlb]
        exact bandMap_mono_of_le hlam K (not_lt.mp hla) (hσ₁mono hab)
  · -- clause 5
    intro a k hak i hik
    by_cases hk : k ≤ J
    · have hkK : k ≤ K := hk.trans hJK
      by_cases ha : σ a < ofOrd α
      · obtain ⟨h5, hlt⟩ := hlowreg a k i hk hik ha
        rw [hσ'low _ hlt, hσ'low a ha, h5]
        exact min_extVisibilityReplace_cap hμ hKK' hkK hik (σ a) ha.ne_top
      · have hhi := hhighreg a k i hk hik ha
        have hgk : ofOrd lam ≤ g₁ k := hforce a k hk ha hak
        by_cases hla : σ₁ a < ofOrd lam
        · -- free region: `σ₁ a < lam ≤ g₁ k`, clause 5 of `σ₁` keeps it below `lam`
            have h5 := hσ₁5 a k (hla.le.trans hgk) i hik
            have hla' : σ₁ (extVisibilityReplace a k i) < ofOrd lam := by
              rw [h5]
              rcases ExtOrd.cases (σ₁ a) with hb | ht | ⟨ν, hν⟩
              · rw [hb, extVisibilityReplace_bot]; exact bot_lt_ofOrd _
              · rw [ht] at hla; exact absurd hla (not_lt.mpr le_top)
              · rw [hν] at hla ⊢
                rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
                exact visibilityReplace_lt_of_lt_of_limitPart_eq hlam (ofOrd_lt_ofOrd.mp hla) k i
            rw [hσ'free _ hhi hla', hσ'free a ha hla, hcrep k i hkK hik]
        · -- band region
          rw [hσ'band a ha hla, hg'high k hk hgk] at hak
          have hla₀ : ofOrd lam ≤ σ₁ a := not_lt.mp hla
          rcases le_or_gt (σ₁ a) (g₁ k) with hle | hlt
          · have h5 := hσ₁5 a k hle i hik
            have hla' : ¬ σ₁ (extVisibilityReplace a k i) < ofOrd lam := by
              rw [h5]
              rcases ExtOrd.cases (σ₁ a) with hb | ht | ⟨ν, hν⟩
              · rw [hb] at hla₀; exact absurd hla₀ (not_le.mpr (bot_lt_ofOrd _))
              · rw [ht, extVisibilityReplace_top]; exact not_lt.mpr le_top
              · rw [hν] at hla₀ ⊢
                rw [extVisibilityReplace_ofOrd]
                exact not_lt.mpr (ofOrd_le_ofOrd.mpr
                  (le_visibilityReplace_of_le_of_limitPart_eq hlam (ofOrd_le_ofOrd.mp hla₀) k i))
            rw [hσ'band _ hhi hla', hσ'band a ha hla, h5]
            exact bandMap_extVisibilityReplace hα hlam hkK hik hla₀
          · -- `g₁ k < σ₁ a` with equal band-map values: both at cap level
            have heqB : bandMap α lam K (g₁ k) = bandMap α lam K (σ₁ a) :=
              le_antisymm (bandMap_mono_of_le hlam K hgk hlt.le) hak
            have hcap : ofOrd (lam + K) ≤ g₁ k := cap_of_bandMap_eq_of_lt hlam K hgk hlt heqB
            have hcapa : ofOrd (lam + K) ≤ σ₁ a := hcap.trans hlt.le
            have hcapa' : ofOrd (lam + K) ≤ σ₁ (extVisibilityReplace a k i) :=
              cap_le_of_witness hσ₁mono hσ₁5 hlam hkK hik hcap hlt
            have hla' : ¬ σ₁ (extVisibilityReplace a k i) < ofOrd lam := not_lt.mpr
              ((ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)).trans hcapa')
            rw [hσ'band _ hhi hla', hσ'band a ha hla]
            rw [bandMap_of_cap_le hcapa', bandMap_of_cap_le hcapa]
            -- `α + K` is self-visible at `k ≤ K`
            have hαlim : limitPart α = α :=
              le_antisymm (limitPart_le α) (succLimit_le_limitPart hα (le_refl α))
            have hnl : ¬ finitePart (α + K) < k := by
              rw [finitePart_limitPart_add_nat' hαlim]; exact not_lt.mpr hkK
            rw [extVisibilityReplace_ofOrd, visibilityReplace_of_not_lt hnl]
    · rw [hg'top k (not_le.mp hk)] at hak
      have hσ'a : σ' a = ⊥ := le_bot_iff.mp hak
      have ha : σ a < ofOrd α := by
        by_contra h
        have := hσ'high_ge a h
        rw [hσ'a] at this
        exact absurd this (not_le.mpr (bot_lt_ofOrd c))
      rw [hσ'low a ha] at hσ'a
      have hσab : σ a = ⊥ := by
        by_contra hne
        have h1 : ⊥ < σ a := bot_lt_iff_ne_bot.mpr hne
        have := lt_min h1 (bot_lt_ofOrd c₁)
        rw [hσ'a] at this
        exact lt_irrefl _ this
      have h5 := hσ5 a k (by rw [hσab]; exact bot_le) i hik
      rw [hσab, extVisibilityReplace_bot] at h5
      rw [hσ'low _ (by rw [h5]; exact bot_lt_ofOrd _), h5, min_eq_left bot_le,
        hσ'low a ha, hσab, min_eq_left bot_le, extVisibilityReplace_bot]
  · -- the transform equation
    intro d
    have hk := hgr d
    rcases hbound d with hd | hd
    · rw [hlow d hd, hq d]
      have hσ : σ (p d) < ofOrd α := by rwa [hq d] at hd
      rw [hσ'low _ hσ, min_eq_left (hσc d hσ)]
      exact (min_eq_left ((hσc d hσ).trans (hg'ge _ hk))).symm
    · obtain ⟨hlr, hq'⟩ := htop d hd
      rw [hq', heq₁ d]
      have hσtop : σ (p d) = ⊤ := by rw [← hq d]; exact hd
      have hσ : ¬ σ (p d) < ofOrd α := by rw [hσtop]; exact not_lt.mpr le_top
      rw [heq₁ d] at hlr
      have hl₁ : ofOrd lam ≤ σ₁ (p d) := hlr.trans (min_le_left _ _)
      have hl₂ : ofOrd lam ≤ g₁ (grade d) := hlr.trans (min_le_right _ _)
      rw [hσ'band _ hσ (not_lt.mpr hl₁), hg'high _ hk hl₂, bandMap_min hlam K hl₁ hl₂]

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

open Transform in
/-- **Locality of `p⁺` at an arbitrary top-labelled controller `Σ`** (Lemma 5.3.5 at `Σ`):
`E(Σ) ⇒ min (p⁺, p⁺(Σ))`.  Choose a full-scope maximal top witness `Θ` above `Σ`; the label
witness of `E(Σ)` handles the finite cells, the row-consistency witness `E(Σ) ⇒
min (E(Θ)↾, E(Θ)(Σ))` post-composed with the band map of `Θ` handles the `∞`-cells
(`exists_bandBridge`), and `TransformsTo.merge_bandMap` merges the two. -/
theorem topController_locality_provisional (p : S α n) (hα : Order.IsSuccLimit α)
    {Sg : Cell p.scheme.scheme} (hSg : p.label Sg = ⊤) :
    TransformsTo (fun d : p.scheme.scheme.below (p.scheme.scheme.cell Sg) =>
        p.scheme.scheme.grade d.1)
      (p.scheme.rows.E Sg)
      (fun d => min (p.someProvisionalValue d.1) (p.someProvisionalValue Sg)) := by
  obtain ⟨Θ, hSgΘ, hsc, hgr, hΘ⟩ := exists_top_witness hSg
  obtain ⟨g, σ, hganti, _hgself, hσbot, hσmono, hσ5, heq⟩ := p.respects.locality Sg
  obtain ⟨g₁, σ₁, hg₁anti, hg₁self, _hσ₁bot, hσ₁mono, hσ₁5, heq₁⟩ :=
    (p.scheme.consistent Θ).locality ⟨Sg, hSgΘ⟩
  obtain ⟨lam, hlam, hbridge⟩ := exists_bandBridge p hsc hgr hΘ
  have heq' : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Sg),
      p.label d.1 = min (σ (p.scheme.rows.E Sg d)) (g (p.scheme.scheme.grade d.1)) := by
    intro d
    have := heq d
    change min (p.label d.1) (p.label Sg) = min (σ (p.scheme.rows.E Sg d))
      (g (p.scheme.scheme.grade d.1)) at this
    rwa [hSg, min_top_right] at this
  have hgJ : ∀ k, k ≤ p.scheme.scheme.grade Sg → g k = ⊤ := by
    intro k hk
    have hSg' := heq' ⟨Sg, GradedLe.refl _⟩
    change p.label Sg = min (σ (p.scheme.rows.E Sg ⟨Sg, GradedLe.refl _⟩))
      (g (p.scheme.scheme.grade Sg)) at hSg'
    rw [hSg] at hSg'
    have hgtop : g (p.scheme.scheme.grade Sg) = ⊤ :=
      top_le_iff.mp (hSg'.le.trans (min_le_right _ _))
    rcases hk.lt_or_eq with hlt | rfl
    · exact top_le_iff.mp (hgtop ▸ hganti _ _ hlt)
    · exact hgtop
  -- the provisional value of `Σ` itself
  obtain ⟨hlSg, hvalSg⟩ := hbridge ⟨Sg, hSgΘ⟩ hSg
  have hpSg : p.someProvisionalValue Sg =
      bandMap α lam p.topGrade (p.scheme.rows.E Θ ⟨Sg, hSgΘ⟩) :=
    (isProvisionalValue_iff.mp hvalSg).symm
  have hpSgα : ofOrd α ≤ p.someProvisionalValue Sg := by
    rw [hpSg]
    exact le_bandMap_of_ne_bot α lam p.topGrade (fun hb => by
      rw [hb] at hlSg; exact absurd hlSg (not_le.mpr (bot_lt_ofOrd _)))
  refine TransformsTo.merge_bandMap (q := fun d => p.label d.1)
    (r := fun d => min (p.scheme.rows.E Θ (CellScheme.below.incl ⟨Sg, hSgΘ⟩ d))
      (p.scheme.rows.E Θ ⟨Sg, hSgΘ⟩))
    g σ hσbot hσmono hσ5 heq' g₁ σ₁ hg₁anti hg₁self hσ₁mono hσ₁5 heq₁ hα hlam
    p.topGrade (p.scheme.scheme.grade Sg) (grade_le_topGrade_of_top hSg) ?_ hgJ ?_ ?_ ?_
  · intro d
    exact d.2.2
  · intro d
    exact p.label_bound d.1
  · intro d hd
    rw [someProvisionalValue_of_ne_top hd.ne_top]
    exact min_eq_left (hd.le.trans hpSgα)
  · intro d hd
    obtain ⟨hle, hval⟩ := hbridge (CellScheme.below.incl ⟨Sg, hSgΘ⟩ d) hd
    have hpd : p.someProvisionalValue d.1 =
        bandMap α lam p.topGrade (p.scheme.rows.E Θ (CellScheme.below.incl ⟨Sg, hSgΘ⟩ d)) :=
      (isProvisionalValue_iff.mp hval).symm
    refine ⟨le_min hle hlSg, ?_⟩
    rw [hpd, hpSg, bandMap_min hlam p.topGrade hle hlSg]

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ProvisionalLift
section _Consolidated_003

/-! # Proposition 5.3.3: the provisional labelling respects the semantics

`p⁺ = p.someProvisionalValue` (Def. 5.3.1) respects the unchanged semantics of `p`
(`provisionalLift_respects`): orderliness (Lemma 5.3.4 — in the band case, consistency of the
coded row makes its finite part the band index), locality (Lemma 5.3.5 — at a finite-labelled
controller the target is the original one; at a top-labelled controller
`topController_locality_provisional`), availability (Lemma 5.3.6 — the row's availability at a
maximal top witness, transported by the monotone label witness and the band map).  The lift
`p.provisionalLift : S (α + ω) n` is then a genuine stage type reducing literally to `p`
(`reduceType_provisionalLift`).

## The two roles of `M⁺`

The paper's notation `M⁺` conflates a deterministic type-lifting operation with a separate
occurrence-production theorem; the formalization proves the former outright and isolates the
latter.

* **Local transport.**  `p ↦ p⁺` is a canonical, model-free operation on stage types: it
  preserves semantic legality (this module) and reduces literally to `p`.  It is generic label
  arithmetic plus restricted transform composition (`RestrictedComposition`,
  `ProvisionalBandBridge`, `ProvisionalLocality`).
* **Production.**  A model of `S^{α+ω}` must additionally *realize* compatible lifted one-point
  types over every tuple — in particular stable-top / exact-band occurrences supplying the new
  block's uniformity and high-grade demands (Lemma 5.3.10's per-tuple high-grade argument).
  `M⁺` does not manufacture source points: the production half selects suitable already-existing
  source occurrences and installs their canonical lifts.  This is the separate model-level
  premise `OnePointStableTopSupply`, not part of Proposition 5.3.3.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- Every provisional value lies strictly below the end of the next `ω`-block. -/
theorem someProvisionalValue_lt_add_omega (p : S α n) (Xi : Cell p.scheme.scheme) :
    p.someProvisionalValue Xi < ofOrd (α + Ordinal.omega0) := by
  refine (p.someProvisionalValue_le Xi).trans_lt (ofOrd_lt_ofOrd.mpr ?_)
  exact (add_lt_add_iff_left α).mpr (Ordinal.natCast_lt_omega0 p.topGrade)

/-- The provisional value of an `∞`-cell is at least `α`. -/
theorem le_someProvisionalValue_of_top {p : S α n} {Xi : Cell p.scheme.scheme}
    (htop : p.label Xi = ⊤) : ofOrd α ≤ p.someProvisionalValue Xi := by
  by_cases hcap : p.ProvisionalCap Xi
  · rw [someProvisionalValue_of_cap htop hcap]
    exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
  · obtain ⟨i, -, -, hval⟩ := someProvisionalValue_of_band htop hcap
    rw [hval]
    exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)

/-- The label dominates nothing above the provisional value: `p(Ξ) ≤ p⁺(Ξ)` fails only
through `⊤`, so a finite value below `p(Ξ)` is below `p⁺(Ξ)`. -/
theorem le_someProvisionalValue_of_le_label {p : S α n} {Xi : Cell p.scheme.scheme}
    {x : ExtOrd} (hx : x < ofOrd α) (h : x ≤ p.label Xi) : x ≤ p.someProvisionalValue Xi := by
  by_cases htop : p.label Xi = ⊤
  · exact hx.le.trans (le_someProvisionalValue_of_top htop)
  · rwa [someProvisionalValue_of_ne_top htop]

/-- **Lemma 5.3.4 (orderliness of `p⁺`)**: in the band case, consistency of the coded row makes
its finite part the selected band index. -/
theorem someProvisionalValue_orderly (p : S α n) (hα : Order.IsSuccLimit α) :
    Transform.IsOrderly p.scheme.scheme.grade p.someProvisionalValue := by
  intro Xi
  by_cases htop : p.label Xi = ⊤
  · have hgrade : p.scheme.scheme.grade Xi ≤ p.topGrade := grade_le_topGrade_of_top htop
    by_cases hcap : p.ProvisionalCap Xi
    · rw [someProvisionalValue_of_cap htop hcap, extVisibilityReplace_ofOrd]
      apply congrArg ofOrd
      symm
      apply (visibilityReplace_self_iff _ _).mpr
      rwa [finitePart_succLimit_add_nat hα]
    · obtain ⟨i, hband, hi, hval⟩ := someProvisionalValue_of_band htop hcap
      obtain ⟨Theta, hXi, hscope, htopGrade, hThetaTop, heq⟩ := hband
      let row := p.scheme.rows.E Theta ⟨Xi, hXi⟩
      have hrowOrder : row = extVisibilityReplace row
          (p.scheme.scheme.grade Xi) (p.scheme.scheme.grade Xi) :=
        p.scheme.rows.orderly Theta ⟨Xi, hXi⟩
      have hrowCoded := p.scheme.rows_coded Theta ⟨Xi, hXi⟩
      rcases hrowCoded with hbot | ⟨a, j, hj, hrow⟩
      · have hne := row_ne_bot_of_label_top p hThetaTop ⟨Xi, hXi⟩ htop
        exact absurd hbot hne
      · have hself : visibilityReplace (Ordinal.omega0 * a + j)
            (p.scheme.scheme.grade Xi) (p.scheme.scheme.grade Xi) =
            Ordinal.omega0 * a + j := by
          have hrow' : row = ofOrd (Ordinal.omega0 * a + j) := hrow
          rw [hrow', extVisibilityReplace_ofOrd, ofOrd_inj] at hrowOrder
          exact hrowOrder.symm
        have hgradeFp : p.scheme.scheme.grade Xi ≤ finitePart (Ordinal.omega0 * a + j) :=
          (visibilityReplace_self_iff _ _).mp hself
        have hfpTop : finitePart (Ordinal.omega0 * a + j) < p.topGrade := by
          by_contra hge
          apply hcap
          refine ⟨Theta, hXi, ⟨Xi, hXi⟩, hscope, htopGrade, hThetaTop, htop, ?_⟩
          rw [hrow, extVisibilityReplace_ofOrd]
          exact le_of_eq (congrArg ofOrd
            ((visibilityReplace_self_iff _ _).mpr (not_lt.mp hge)))
        have hrowBand : Ordinal.omega0 * a + j = limitPart (Ordinal.omega0 * a + j) + i := by
          rw [hrow, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpTop,
            ofOrd_inj] at heq
          exact heq
        have hfpEq : finitePart (Ordinal.omega0 * a + j) = i := by
          calc
            finitePart (Ordinal.omega0 * a + j) =
                finitePart (limitPart (Ordinal.omega0 * a + j) + i) :=
              congrArg finitePart hrowBand
            _ = i := finitePart_limitPart_add_nat _ _
        rw [hval, extVisibilityReplace_ofOrd]
        apply congrArg ofOrd
        symm
        apply (visibilityReplace_self_iff _ _).mpr
        rwa [finitePart_succLimit_add_nat hα, ← hfpEq]
  · rw [someProvisionalValue_of_ne_top htop]
    exact p.respects.orderly Xi

/-- Below a maximal top witness `Θ` the labels are a monotone function of the row `E(Θ)`
(the locality witness of the labels has `g = ⊤` up to `K^p`). -/
theorem exists_monotone_label_of_row (p : S α n) {Θ : Cell p.scheme.scheme}
    (hgr : p.scheme.scheme.grade Θ = p.topGrade) (hΘ : p.label Θ = ⊤) :
    ∃ σ : ExtOrd → ExtOrd, Monotone σ ∧
      ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ),
        p.label d.1 = σ (p.scheme.rows.E Θ d) := by
  obtain ⟨g, σ, hganti, _, _, hσmono, _, heq⟩ := p.respects.locality Θ
  have heq' : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Θ),
      p.label d.1 = min (σ (p.scheme.rows.E Θ d)) (g (p.scheme.scheme.grade d.1)) := by
    intro d
    have := heq d
    change min (p.label d.1) (p.label Θ) = min (σ (p.scheme.rows.E Θ d))
      (g (p.scheme.scheme.grade d.1)) at this
    rwa [hΘ, min_top_right] at this
  have hgK : ∀ k, k ≤ p.topGrade → g k = ⊤ := by
    intro k hk
    have hΘ' := heq' ⟨Θ, GradedLe.refl _⟩
    change p.label Θ = min (σ (p.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩))
      (g (p.scheme.scheme.grade Θ)) at hΘ'
    rw [hΘ, hgr] at hΘ'
    have hgKtop : g p.topGrade = ⊤ := top_le_iff.mp (hΘ'.le.trans (min_le_right _ _))
    rcases hk.lt_or_eq with hlt | rfl
    · exact top_le_iff.mp (hgKtop ▸ hganti _ _ hlt)
    · exact hgKtop
  refine ⟨σ, hσmono, fun d => ?_⟩
  have hk : p.scheme.scheme.grade d.1 ≤ p.topGrade := by
    have h2 : p.scheme.scheme.grade d.1 ≤ p.scheme.scheme.grade Θ := d.2.2
    rwa [hgr] at h2
  rw [heq' d, hgK _ hk, min_top_right]

/-- **Lemma 5.3.5 (locality of `p⁺`)** at every controller. -/
theorem provisional_locality (p : S α n) (hα : Order.IsSuccLimit α)
    (Sig : Cell p.scheme.scheme) :
    Transform.TransformsTo (fun d : p.scheme.scheme.below (p.scheme.scheme.cell Sig) =>
        p.scheme.scheme.grade d.1)
      (p.scheme.rows.E Sig)
      (fun d => min (p.someProvisionalValue d.1) (p.someProvisionalValue Sig)) := by
  by_cases htop : p.label Sig = ⊤
  · exact topController_locality_provisional p hα htop
  · have hlt : p.label Sig < ofOrd α := (p.label_bound Sig).resolve_right htop
    have hfun : (fun d : p.scheme.scheme.below (p.scheme.scheme.cell Sig) =>
        min (p.someProvisionalValue d.1) (p.someProvisionalValue Sig)) =
        fun d => min (p.label d.1) (p.label Sig) := by
      funext d
      rw [someProvisionalValue_of_ne_top htop]
      by_cases hd : p.label d.1 = ⊤
      · rw [hd, min_top_left, min_eq_right (hlt.le.trans (le_someProvisionalValue_of_top hd))]
      · rw [someProvisionalValue_of_ne_top hd]
    rw [hfun]
    exact p.respects.locality Sig

/-- **Lemma 5.3.6 (availability of `p⁺`)**: at a finite-labelled cell the original
availability; at an `∞`-cell the availability of the row of a maximal top witness `Θ`, read
through the monotone label witness (the found cell is again an `∞`-cell) and the band map. -/
theorem provisional_availability (p : S α n) :
    ∀ Sig Xi₀ : Cell p.scheme.scheme,
      p.scheme.scheme.scope Sig ⊆ p.scheme.scheme.scope Xi₀ →
      p.scheme.scheme.grade Sig = p.scheme.scheme.grade Xi₀ →
      ∃ Xi : Cell p.scheme.scheme, p.scheme.scheme.cell Xi = p.scheme.scheme.cell Xi₀ ∧
        p.someProvisionalValue Sig ≤ p.someProvisionalValue Xi := by
  intro Sig Xi₀ hsub hgrade
  by_cases htop : p.label Sig = ⊤
  · obtain ⟨Θ, hSgΘ, hsc, hgr, hΘ⟩ := exists_top_witness htop
    have hXi₀Θ : GradedLe (p.scheme.scheme.cell Xi₀) (p.scheme.scheme.cell Θ) := by
      refine ⟨?_, ?_⟩
      · change p.scheme.scheme.scope Xi₀ ⊆ p.scheme.scheme.scope Θ
        rw [hsc]; exact Finset.subset_univ _
      · change p.scheme.scheme.grade Xi₀ ≤ p.scheme.scheme.grade Θ
        rw [← hgrade]; exact hSgΘ.2
    obtain ⟨Xi, hcell, hle⟩ :=
      (p.scheme.consistent Θ).availability ⟨Sig, hSgΘ⟩ ⟨Xi₀, hXi₀Θ⟩ hsub hgrade
    obtain ⟨σ, hσmono, hlabel⟩ := exists_monotone_label_of_row p hgr hΘ
    have hXitop : p.label Xi.1 = ⊤ := by
      have h1 := hlabel ⟨Sig, hSgΘ⟩
      have h2 := hlabel Xi
      rw [htop] at h1
      exact top_le_iff.mp (h1.le.trans ((hσmono hle).trans h2.symm.le))
    obtain ⟨lam, hlam, hbridge⟩ := exists_bandBridge p hsc hgr hΘ
    obtain ⟨hlSg, hvalSg⟩ := hbridge ⟨Sig, hSgΘ⟩ htop
    obtain ⟨_, hvalXi⟩ := hbridge Xi hXitop
    refine ⟨Xi.1, hcell, ?_⟩
    rw [← isProvisionalValue_iff.mp hvalSg, ← isProvisionalValue_iff.mp hvalXi]
    exact bandMap_mono_of_le hlam p.topGrade hlSg hle
  · obtain ⟨Xi, hcell, hle⟩ := p.respects.availability Sig Xi₀ hsub hgrade
    refine ⟨Xi, hcell, ?_⟩
    rw [someProvisionalValue_of_ne_top htop]
    exact le_someProvisionalValue_of_le_label ((p.label_bound Sig).resolve_right htop) hle

/-- **Proposition 5.3.3**: the provisional labelling `p⁺` respects the semantics of `p`. -/
theorem provisionalLift_respects (p : S α n) (hα : Order.IsSuccLimit α) :
    RespectsSemantics p.scheme.rows p.someProvisionalValue where
  orderly := someProvisionalValue_orderly p hα
  locality := provisional_locality p hα
  availability := provisional_availability p

/-- The provisional lift `p⁺ ∈ S^{α+ω}` (Prop. 5.3.3): same scheme and rows, labels `p⁺`. -/
noncomputable def provisionalLift (p : S α n) (hα : Order.IsSuccLimit α) :
    S (α + Ordinal.omega0) n where
  scheme := p.scheme
  label := p.someProvisionalValue
  label_bound Xi := Or.inl (p.someProvisionalValue_lt_add_omega Xi)
  respects := provisionalLift_respects p hα

/-- Provisional values reduce literally to the source labels. -/
theorem truncExt_someProvisionalValue (p : S α n) (Xi : Cell p.scheme.scheme) :
    truncExt α (p.someProvisionalValue Xi) = p.label Xi := by
  by_cases htop : p.label Xi = ⊤
  · rw [htop]
    by_cases hcap : p.ProvisionalCap Xi
    · rw [someProvisionalValue_of_cap htop hcap]
      exact truncExt_ofOrd_of_le (le_add_of_nonneg_right zero_le)
    · obtain ⟨i, -, -, hval⟩ := someProvisionalValue_of_band htop hcap
      rw [hval]
      exact truncExt_ofOrd_of_le (le_add_of_nonneg_right zero_le)
  · rw [someProvisionalValue_of_ne_top htop]
    rcases p.label_bound Xi with hlt | htop'
    · exact truncExt_id_of_lt hlt
    · exact absurd htop' htop

/-- The provisional lift reduces literally to `p`. -/
theorem reduceType_provisionalLift (p : S α n) (hα : Order.IsSuccLimit α) :
    reduceType hα (le_add_of_nonneg_right zero_le) (p.provisionalLift hα) = p :=
  StageType.ext rfl (heq_of_eq (funext (p.truncExt_someProvisionalValue)))

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_003
