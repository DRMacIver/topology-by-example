/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.ENat.Lattice
public import VaughtConjecture.AmalgamationPlan.Part01
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part05

/-!
# `VaughtConjecture.Knight.Part06`

Consolidated from 24 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.ExpansionUniqueness
section _Consolidated_001

/-!
# Direct successor-expansion uniqueness (Lemma 5.5.2: "target labels are source stable
values")

Let `N` be a model of `S^{α+ω}` and `R := N ↾ α` its reduct.  For every tuple `t` labelled
`p'` in `N` and every cell `Ξ` of `p'`, the label `N(Ξ) = p'.label Ξ` is **the** stabilized
value `M⁺(Ξ)` of `R` (`HasStableValue`).  Since `HasStableValue` is functional
(`HasStableValue.unique`, Lemma 5.3.7's consequence), two model-valued expansions of `R` to
`α + ω` agree on every label — without constructing `M⁺`.

## The mechanism

The key simplification over the paper's proof: **orderliness alone** forces every cell `Θ`
with source label `∞` (`ofOrd α ≤ N(Θ)`) to carry an `N`-label `≥ α + grade Θ`
(`label_ge_add_grade`): a label in `[α, α + ω)` self-visible at grade `K` has finite part
`≥ K`.  Hence every full-scope `K^q`-grade `∞`-cell `Θ` has `N(Θ) ≥ α + K^q`, which pins the
transform of the labelling at `Θ` (Def. 2.5.4(1)) on all cells with `N`-label `< α + K^q`:
`σ (E(Θ)(Ξ)) = N(Ξ)`, with `σ (E(Θ)(Ξ)) ≤ g K^q`, so clause 5 of Def. 2.3.9 applies.

* **Band case** (`isProvisionalValue_band_of_expansion`): `N(Ξ) = α + i < α + K^q` ⇒
  `q⁺(Ξ) = α + i` (no cap: a cap witness `Σ` would push `N(Ξ) ≥ α + K^q`; the band index is
  read off `E(Θ)(Ξ)` through clause 5 at its own finite part).
* **`∞` case** (`not_isProvisionalValue_of_expansion_top`): `N(Ξ) = ∞`, `N(Σ) = α + i₀`
  with `i₀ < K^q` ⇒ `q⁺(Ξ) ≠ α + k` for every `k < K^q` (the row `E(Θ)(Ξ)` is either below
  the limit band of `E(Θ)(Σ)`, giving `N(Θ) ≤ α`; in its band, giving `N(Ξ) < α + K^q`; or
  above it, giving the cap).
* Covers of large top grade are supplied by high-grade dominance in `N` (a full-grade cell
  labelled above `α` makes `K^q` the arity), `Σ` by uniformity in `N` at `α`.

**Simpler than the paper.**  Knight's proof reads the band index off the target label through
the locality transform without the cap by the top cell's label, and refutes the cap case by
`p'(Σ) ≥ α ⇒ p'(Ξ) ≥ α + K^p`; both steps need the top cell's own label to exceed the labels
being compared, which the printed argument does not arrange.  Here that is supplied once, by
orderliness (`label_ge_add_grade`), for every full-scope top-grade cell — and the covers only
need `K^q` larger than the band index (high-grade dominance at `γ = α`), not a cell labelled
above `α + i`.  No `M⁺` is constructed: uniqueness is functionality of `HasStableValue`
(`HasStableValue.unique`, Lemma 5.3.7) plus this label lemma.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

namespace StageType

variable {α β : Ordinal.{0}} {n m : ℕ}

/-! ### Orderliness at `∞`-cells of the reduct -/

/-- A cell of full grade has full scope. -/
theorem scope_eq_univ_of_grade_eq {q : S β n} {Θ : Cell q.scheme.scheme}
    (h : q.scheme.scheme.grade Θ = n) : q.scheme.scheme.scope Θ = Finset.univ := by
  apply Finset.eq_univ_of_card
  refine le_antisymm (Finset.card_le_univ _) ?_
  have := q.scheme.scheme.grade_le_card_scope Θ
  rw [h] at this
  simpa using this

/-- A full-grade `∞`-cell makes the top grade the arity. -/
theorem topGrade_eq_of_top_fullGrade {q : S β n} {Θ : Cell q.scheme.scheme}
    (hgr : q.scheme.scheme.grade Θ = n) (htop : q.label Θ = ⊤) : q.topGrade = n := by
  have hmem : n ∈ q.topGrades := ⟨Θ, scope_eq_univ_of_grade_eq hgr, hgr, htop⟩
  have hbdd := q.topGrades_bddAbove
  refine le_antisymm ?_ (le_csSup hbdd hmem)
  obtain ⟨Θ', hsc, hgr', -⟩ : q.topGrade ∈ q.topGrades := Nat.sSup_mem ⟨_, hmem⟩ hbdd
  rw [← hgr']
  refine (q.scheme.scheme.grade_le_card_scope Θ').trans ?_
  rw [hsc, Finset.card_univ, Fintype.card_fin]

/-- `mapCell` does not see the reduction (the schemes agree definitionally). -/
theorem mapCell_reduceType (hα : Order.IsSuccLimit α) (h : α ≤ β) {q : S β n} {p : S β m}
    {f : Fin m ↪ Fin n} (hpq : typeMap f q = some p)
    (hpq' : typeMap f (reduceType hα h q) = some (reduceType hα h p))
    (Xi : Cell p.scheme.scheme) : mapCell hpq' Xi = mapCell hpq Xi := rfl

theorem typeMap_reduceType_eq_some (hα : Order.IsSuccLimit α) (h : α ≤ β) {q : S β n}
    {p : S β m} {f : Fin m ↪ Fin n} (hpq : typeMap f q = some p) :
    typeMap f (reduceType hα h q) = some (reduceType hα h p) := by
  rw [typeMap_reduceType_comm, hpq, Option.map_some]

/-! ### The `∞` case -/

/-- **Lemma 5.5.2, `∞` case**: if `N(Ξ) = ∞` and some cell `Σ` has `N(Σ) = α + i₀` with
`i₀ < p.topGrade^q`, then the reduct's provisional value at `Ξ` is not `α + k` for any `k <
    p.topGrade^q`. -/
theorem not_isProvisionalValue_of_expansion_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    {q : S β n} (Xi Sig : Cell q.scheme.scheme) (hXi : q.label Xi = ⊤) {i₀ : ℕ}
    (hSig : q.label Sig = ofOrd (α + i₀)) (hi₀ : i₀ < (reduceType hα hαβ q).topGrade)
    {k : ℕ} (hk : k < (reduceType hα hαβ q).topGrade) :
    ¬ (reduceType hα hαβ q).IsProvisionalValue Xi (ofOrd (α + k)) := by
  set p := reduceType hα hαβ q with hp
  have hptop : p.label Xi = ⊤ := by
    change truncExt α (q.label Xi) = ⊤
    rw [hXi, truncExt_top]
  have hpSig : p.label Sig = ⊤ := by
    change truncExt α (q.label Sig) = ⊤
    rw [hSig]
    exact truncExt_eq_top_of_ge (ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le))
  have hge : ∀ Θ : Cell q.scheme.scheme, p.label Θ = ⊤ → ofOrd α ≤ q.label Θ := fun Θ h =>
    truncExt_eq_top_iff.mp h
  have hi₀K : ofOrd (α + i₀) < ofOrd (α + p.topGrade) :=
    ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left α).mpr (Nat.cast_lt.mpr hi₀))
  have hkK : ofOrd (α + k) < ofOrd (α + p.topGrade) :=
    ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left α).mpr (Nat.cast_lt.mpr hk))
  -- the common analysis at a top witness `Θ`: the cap holds
  have hcap : p.ProvisionalCap Xi := by
    obtain ⟨Θ, hXiΘ, hsc, hgr, hΘtop⟩ := exists_top_witness hptop
    have hgr' : q.scheme.scheme.grade Θ = p.topGrade := hgr
    have hsc' : q.scheme.scheme.scope Θ = Finset.univ := hsc
    have hSigΘ : GradedLe (q.scheme.scheme.cell Sig) (q.scheme.scheme.cell Θ) := by
      refine ⟨?_, ?_⟩
      · change q.scheme.scheme.scope Sig ⊆ q.scheme.scheme.scope Θ
        rw [hsc']
        exact Finset.subset_univ _
      · change q.scheme.scheme.grade Sig ≤ q.scheme.scheme.grade Θ
        rw [hgr']
        exact grade_le_topGrade_of_top hpSig
    obtain ⟨g, σ, hganti, hσbot, hσmono, hσ5, hloc, hΘg⟩ := locality_label_data q Θ
    have hΘK : ofOrd (α + p.topGrade) ≤ q.label Θ := by
      have := label_ge_add_grade hα (q := q) Θ (hge Θ hΘtop)
      rwa [hgr'] at this
    -- at Ξ: `σ a ≥ N(Θ) ≥ α + p.topGrade`
    set a := q.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ with ha
    set u := q.scheme.rows.E Θ ⟨Sig, hSigΘ⟩ with hu
    have hσa : ofOrd (α + p.topGrade) ≤ σ a := by
      have hd := hloc ⟨Xi, hXiΘ⟩
      change min (q.label Xi) (q.label Θ) = min (σ a) (g (q.scheme.scheme.grade Xi)) at hd
      rw [hXi, min_eq_right le_top] at hd
      exact hΘK.trans (hd.le.trans (min_le_left _ _))
    -- at Σ: `σ u = α + i₀ ≤ g p.topGrade`
    obtain ⟨hσu, hσuK⟩ := sigma_eq_of_lt_label hganti hΘg (hloc ⟨Sig, hSigΘ⟩)
      (by rw [hSig]; exact lt_of_lt_of_le hi₀K hΘK)
    change σ u = q.label Sig at hσu
    change σ u ≤ g (q.scheme.scheme.grade Θ) at hσuK
    rw [hgr'] at hσuK
    rw [hSig] at hσu
    -- `u` is an ordinal `μ` with `fp μ < p.topGrade` (clause 5 at `(u, p.topGrade, p.topGrade)`)
    rcases ExtOrd.cases u with hb | ht | ⟨μ, hμ⟩
    · rw [hb, hσbot] at hσu
      exact absurd hσu.symm (ofOrd_ne_bot _)
    · -- `σ ⊤ = α + i₀`, but `σ a ≥ α + p.topGrade` and `a ≤ ⊤`
      have h1 : σ a ≤ σ ⊤ := hσmono le_top
      have h2 : σ ⊤ = ofOrd (α + i₀) := by rw [← ht]; exact hσu
      rw [h2] at h1
      exact absurd (hσa.trans h1) (not_le.mpr hi₀K)
    · have hfpα : finitePart (α + i₀) < p.topGrade := by
        rw [finitePart_succLimit_add_nat hα]
        exact hi₀
      have h5K := hσ5 u p.topGrade hσuK p.topGrade le_rfl
      rw [hσu, hμ, extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd,
        visibilityReplace_of_finitePart_lt hfpα, limitPart_succLimit_add_nat hα] at h5K
      have hfpμ : finitePart μ < p.topGrade := by
        by_contra hge'
        rw [(visibilityReplace_self_iff μ p.topGrade).mpr (not_lt.mp hge')] at h5K
        rw [← hμ, hσu, ofOrd_inj] at h5K
        have : (i₀ : Ordinal.{0}) = p.topGrade := add_left_cancel h5K
        exact absurd (by exact_mod_cast this : i₀ = p.topGrade) hi₀.ne
      rw [visibilityReplace_of_finitePart_lt hfpμ] at h5K
      -- trichotomy of `a` against the band of `μ`
      rcases ExtOrd.cases a with hb' | ht' | ⟨ν, hν⟩
      · rw [hb', hσbot] at hσa
        exact absurd hσa (not_le.mpr (bot_lt_ofOrd _))
      · refine ⟨Θ, hXiΘ, ⟨Xi, hXiΘ⟩, hsc, hgr, hΘtop, hptop, ?_⟩
        change extVisibilityReplace a p.topGrade p.topGrade ≤ a
        rw [ht']
        exact le_top
      · rcases lt_or_ge ν (limitPart μ) with hlo | hhi
        · -- `a ≤ u ⊔⁺_K 0`, so `σ a ≤ (α + i₀) ⊔⁺_K 0 = α`
          have hle0 : a ≤ extVisibilityReplace u p.topGrade 0 := by
            rw [hν, hμ, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpμ,
              ofOrd_le_ofOrd, Nat.cast_zero, add_zero]
            exact hlo.le
          have h50 := hσ5 u p.topGrade hσuK 0 (Nat.zero_le _)
          rw [hσu, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpα,
            limitPart_succLimit_add_nat hα, Nat.cast_zero, add_zero] at h50
          have : σ a ≤ ofOrd α := by rw [← h50]; exact hσmono hle0
          have hαK : ofOrd α < ofOrd (α + p.topGrade) :=
            (ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)).trans_lt hi₀K
          exact absurd (hσa.trans this) (not_le.mpr hαK)
        · rcases lt_or_ge ν (limitPart μ + p.topGrade) with hmid | hbig
          · -- `a = u ⊔⁺_K fp ν`, so `σ a = α + fp ν < α + p.topGrade`
            have hlpν : limitPart ν = limitPart μ := limitPart_eq_of_le_of_lt hhi hmid
            have hfpν : finitePart ν < p.topGrade := by
              have hd := decomposition ν
              rw [hlpν] at hd
              rw [← hd] at hmid
              exact_mod_cast (add_lt_add_iff_left _).mp hmid
            have heq : a = extVisibilityReplace u p.topGrade (finitePart ν) := by
              rw [hν, hμ, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpμ,
                ← hlpν, decomposition]
            have h5j := hσ5 u p.topGrade hσuK (finitePart ν) hfpν.le
            rw [← heq, hσu, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpα,
              limitPart_succLimit_add_nat hα] at h5j
            rw [h5j, ofOrd_le_ofOrd] at hσa
            have : (p.topGrade : Ordinal.{0}) ≤ finitePart ν := (add_le_add_iff_left _).mp hσa
            exact absurd (by exact_mod_cast this : p.topGrade ≤ finitePart ν) (not_le.mpr hfpν)
          · -- the cap
            refine ⟨Θ, hXiΘ, ⟨Sig, hSigΘ⟩, hsc, hgr, hΘtop, hpSig, ?_⟩
            change extVisibilityReplace u p.topGrade p.topGrade ≤ a
            rw [hν, hμ, extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt hfpμ,
              ofOrd_le_ofOrd]
            exact hbig
  rintro (⟨hne, -⟩ | ⟨-, -, heq⟩ | ⟨-, hncap, -⟩)
  · exact hne hptop
  · rw [ofOrd_inj] at heq
    have : (k : Ordinal.{0}) = p.topGrade := add_left_cancel heq
    exact absurd (by exact_mod_cast this : k = p.topGrade) hk.ne
  · exact hncap hcap

end StageType

/-! ### The realization level -/

namespace KnightRealization

open StageType

variable {α β : LimitStage} {M : Type w}

/-- The reduct labels what `N` labels. -/
theorem reduct_eval_some (hαβ : α ≤ β) {N : KnightRealization β M} {n : ℕ} {t : Fin n ↪ M}
    {p' : S β.1 n} (hp' : N.eval t = some p') :
    (N.reduct hαβ).eval t = some (reduceType α.2 hαβ p') := by
  rw [Realization.reduct_eval, hp']
  rfl

/-- A labelled cover of `x` containing `s`, of arity `≥ k`. -/
theorem IsModel.exists_labelledExt_le_arity {N : KnightRealization β M} (hN : N.IsModel)
    (x : N.LabelledExt) (k : ℕ) {m : ℕ} (s : Fin m ↪ M) :
    ∃ y : N.LabelledExt, x ≤ y ∧ k ≤ y.arity ∧ ∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s := by
  obtain ⟨y₁, hxy₁, g₁, hg₁⟩ := hN.exists_labelledExt_le x s
  have := hN.infinite_carrier
  let bt : Fin k ↪ M := Fin.valEmbedding.trans (Infinite.natEmbedding M)
  obtain ⟨y₂, hy₁y₂, g₂, -⟩ := hN.exists_labelledExt_le y₁ bt
  obtain ⟨f₁₂, hf₁₂, -⟩ := id hy₁y₂
  refine ⟨y₂, hxy₁.trans hy₁y₂, ?_, g₁.trans f₁₂, ?_⟩
  · have := Fintype.card_le_of_embedding g₂
    simpa using this
  · rw [Function.Embedding.trans_assoc, hf₁₂, hg₁]

/-- A labelled cover of `x` containing `s`, of arity `> k`, with a full-grade cell labelled
above `α` (high-grade dominance in `N` at `α < α + ω`). -/
theorem IsModel.exists_cover_fullGrade (hβ : β.1 = α.1 + Ordinal.omega0)
    {N : KnightRealization β M} (hN : N.IsModel) (x : N.LabelledExt) (k : ℕ) {m : ℕ}
    (s : Fin m ↪ M) :
    ∃ y : N.LabelledExt, x ≤ y ∧ k < y.arity ∧ (∃ g : Fin m ↪ Fin y.arity, g.trans y.tuple = s) ∧
      ∃ Θ : Cell y.type.scheme.scheme, y.type.scheme.scheme.grade Θ = y.arity ∧
        ofOrd α.1 < y.type.label Θ := by
  obtain ⟨y₂, hxy₂, hk, g, hg⟩ := hN.exists_labelledExt_le_arity x k s
  have hlt : α.1 < β.1 := by rw [hβ]; exact lt_add_of_pos_right _ Ordinal.omega0_pos
  obtain ⟨z, hz, q'', ⟨Θ, hgr, hlab⟩, hcof, heval⟩ :=
    hN.highGradeDominance y₂.tuple y₂.type y₂.eval_eq α.1 hlt
  let y : N.LabelledExt := LabelledExt.mk (y₂.arity + 1) (snoc y₂.tuple z hz) q'' heval
  have hy₂y : y₂ ≤ y := ⟨Fin.castSuccEmb, castSuccEmb_trans_snoc y₂.tuple z hz, hcof⟩
  obtain ⟨f, hf, -⟩ := id hy₂y
  refine ⟨y, hxy₂.trans hy₂y, Nat.lt_succ_of_le hk, ⟨g.trans f, ?_⟩, Θ, hgr, hlab⟩
  rw [Function.Embedding.trans_assoc, hf, hg]

variable {N : KnightRealization β M}

/-- **Case `N(Ξ) < α`**: the label is kept by every cover, so it stabilizes. -/
theorem stabilizesTo_of_lt (hαβ : α ≤ β) (hN : N.IsModel) {n : ℕ} {t : Fin n ↪ M} {p' : S β.1 n}
    (hp' : N.eval t = some p') (Xi : Cell p'.scheme.scheme) (hlt : p'.label Xi < ofOrd α.1) :
    KnightRealization.StabilizesTo (N.reduct hαβ) t (reduceType α.2 hαβ p') Xi (p'.label Xi) := by
  intro m s
  let x : KnightRealization.LabelledExt (N.reduct hαβ) := ⟨n, t, reduceType α.2 hαβ p',
      reduct_eval_some hαβ hp'⟩
  obtain ⟨y, ⟨f, hf, hpq⟩, g, hg⟩ :=
    exists_labelledExt_le (hN.consistent_reduct hαβ) (hN.covering_reduct hαβ) x s
  refine ⟨y.arity, y.tuple, g, f, y.type, hpq, y.eval_eq, hg, hf, Or.inl ⟨?_, ?_⟩⟩
  · rw [label_mapCell hpq Xi]
    change truncExt α.1 (p'.label Xi) ≠ ⊤
    rw [truncExt_id_of_lt hlt]
    exact hlt.ne_top
  · rw [label_mapCell hpq Xi]
    change p'.label Xi = truncExt α.1 (p'.label Xi)
    rw [truncExt_id_of_lt hlt]

/-- **Case `N(Ξ) = α + i`**: covers of top grade `> i` compute the provisional value `α + i`. -/
theorem stabilizesTo_of_band (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0) (hN : N.IsModel)
    {n : ℕ} {t : Fin n ↪ M} {p' : S β.1 n}
    (hp' : N.eval t = some p') (Xi : Cell p'.scheme.scheme) {i : ℕ}
    (hXi : p'.label Xi = ofOrd (α.1 + i)) :
    KnightRealization.StabilizesTo (N.reduct hαβ) t (reduceType α.2 hαβ p') Xi (ofOrd (α.1 +
        i)) := by
  intro m s
  let x : N.LabelledExt := ⟨n, t, p', hp'⟩
  obtain ⟨y, ⟨f, hf, hpq'⟩, hk, ⟨g, hg⟩, Θ, hgr, hlab⟩ := hN.exists_cover_fullGrade hβ x i s
  have hpq : typeMap f (reduceType α.2 hαβ y.type) = some (reduceType α.2 hαβ p') :=
    typeMap_reduceType_eq_some α.2 hαβ hpq'
  refine ⟨y.arity, y.tuple, g, f, reduceType α.2 hαβ y.type, hpq, reduct_eval_some hαβ y.eval_eq,
    hg, hf, ?_⟩
  rw [mapCell_reduceType α.2 hαβ hpq' hpq Xi]
  have hK : (reduceType α.2 hαβ y.type).topGrade = y.arity :=
    topGrade_eq_of_top_fullGrade (q := reduceType α.2 hαβ y.type) hgr
      (truncExt_eq_top_of_ge hlab.le)
  refine isProvisionalValue_band_of_expansion α.2 hαβ (mapCell hpq' Xi) ?_ (by rw [hK]; exact hk)
  rw [label_mapCell hpq' Xi, hXi]

/-- **Case `N(Ξ) = ∞`**: no value `< α + ω` stabilizes. -/
theorem not_stabilizesTo_of_top (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0)
    (hN : N.IsModel) {n : ℕ} {t : Fin n ↪ M} {p' : S β.1 n}
    (hp' : N.eval t = some p') (Xi : Cell p'.scheme.scheme) (hXi : p'.label Xi = ⊤)
    (δ : ExtOrd) (hδ : δ < ofOrd (α.1 + Ordinal.omega0)) :
    ¬ KnightRealization.StabilizesTo (N.reduct hαβ) t (reduceType α.2 hαβ p') Xi δ := by
  intro hst
  have hlab_top : (reduceType α.2 hαβ p').label Xi = ⊤ := by
    change truncExt α.1 (p'.label Xi) = ⊤
    rw [hXi, truncExt_top]
  -- Step 1: `δ = α + k` for some `k` (any provisional value at an `∞`-cell is `≥ α`)
  obtain ⟨k, rfl⟩ : ∃ k : ℕ, δ = ofOrd (α.1 + k) := by
    obtain ⟨m', u, g, f, q, hpq, hu, hgu, hft, hval⟩ := hst t
    refine ExtOrd.exists_nat_of_mem_band ?_ hδ
    have htop : q.label (mapCell hpq Xi) = ⊤ := by
      rw [label_mapCell (p := reduceType α.2 hαβ p') hpq Xi, hlab_top]
    rcases hval with ⟨hne, -⟩ | ⟨-, -, rfl⟩ | ⟨-, -, j, -, rfl⟩
    · exact absurd htop hne
    · exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
    · exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
  -- Step 2: a cell `Σ` with `N(Σ) = α + i₀` (uniformity in `N` at `α`)
  have hlt : α.1 < β.1 := by rw [hβ]; exact lt_add_of_pos_right _ Ordinal.omega0_pos
  obtain ⟨z, hz, q₁, ⟨Sig₀, hSlo, hShi⟩, hcof₁, heval₁⟩ :=
    hN.uniformity t p' hp' α.1 (Or.inr α.2) hlt
  obtain ⟨i₀, hSig₀⟩ := ExtOrd.exists_nat_of_mem_band hSlo hShi
  let x₁ : N.LabelledExt := ⟨n + 1, snoc t z hz, q₁, heval₁⟩
  -- Step 3: a cover `y ≥ x₁` of top grade `> max i₀ k`
  obtain ⟨y, ⟨f₁, hf₁, hpq₁⟩, hk, -, Θ, hgr, hlab⟩ :=
    hN.exists_cover_fullGrade hβ x₁ (max i₀ k) t
  have hKy : (reduceType α.2 hαβ y.type).topGrade = y.arity :=
    topGrade_eq_of_top_fullGrade (q := reduceType α.2 hαβ y.type) hgr
      (truncExt_eq_top_of_ge hlab.le)
  -- Step 4: a member `w` of the stable set above `y`
  obtain ⟨m', u, g, f, q, hpq, hu, hgu, hft, hval⟩ := hst y.tuple
  obtain ⟨w', hw', hqw'⟩ := Option.map_eq_some_iff.mp hu
  change reduceType α.2 hαβ w' = q at hqw'
  subst hqw'
  have hgw : typeMap g w' = some y.type := by
    have := hN.consistent u w' g hw'
    rw [hgu, y.eval_eq] at this
    exact this.symm
  have hfw : typeMap f w' = some p' := by
    have := hN.consistent u w' f hw'
    rw [hft, hp'] at this
    exact this.symm
  have hpq' : typeMap f (reduceType α.2 hαβ w') = some (reduceType α.2 hαβ p') :=
    typeMap_reduceType_eq_some α.2 hαβ hfw
  -- the cells of `Ξ` and `Σ` in `w`
  have hXiw : w'.label (mapCell hfw Xi) = ⊤ := by rw [label_mapCell hfw Xi, hXi]
  have hSigw : w'.label (mapCell hgw (mapCell hpq₁ Sig₀)) = ofOrd (α.1 + i₀) := by
    rw [label_mapCell hgw, label_mapCell hpq₁, hSig₀]
  -- top grades
  have hKw : y.arity ≤ (reduceType α.2 hαβ w').topGrade := by
    rw [← hKy]
    exact topGrade_le_of_typeMap_eq_some (typeMap_reduceType_eq_some α.2 hαβ hgw)
  have hi₀ : i₀ < (reduceType α.2 hαβ w').topGrade :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hk hKw)
  have hkw : k < (reduceType α.2 hαβ w').topGrade :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hk hKw)
  have hval' : (reduceType α.2 hαβ w').IsProvisionalValue
      (mapCell (q := w') (p := p') hfw Xi) (ofOrd (α.1 + k)) := by
    have := hval
    rwa [mapCell_reduceType α.2 hαβ hfw hpq] at this
  exact not_isProvisionalValue_of_expansion_top α.2 hαβ (mapCell (q := w') (p := p') hfw Xi)
    (mapCell hgw (mapCell hpq₁ Sig₀)) hXiw hSigw hi₀ hkw hval'

/-- **Lemma 5.5.2 (labels)**: every label of a model-valued expansion is the stabilized value
of the source cell. -/
theorem hasStableValue_of_expansion (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0)
    (hN : N.IsModel) {n : ℕ} {t : Fin n ↪ M} {p' : S β.1 n}
    (hp' : N.eval t = some p') (Xi : Cell p'.scheme.scheme) :
    KnightRealization.HasStableValue (N.reduct hαβ) t (reduceType α.2 hαβ p') Xi (p'.label Xi) := by
  rcases ExtOrd.cases (p'.label Xi) with hb | ht | ⟨μ, hμ⟩
  · left
    refine ⟨?_, stabilizesTo_of_lt hαβ hN hp' Xi (by rw [hb]; exact bot_lt_ofOrd _)⟩
    rw [hb]
    exact bot_lt_ofOrd _
  · right
    exact ⟨ht, not_stabilizesTo_of_top hαβ hβ hN hp' Xi ht⟩
  · left
    rcases lt_or_ge μ α.1 with hlt | hge
    · refine ⟨?_, stabilizesTo_of_lt hαβ hN hp' Xi (by rw [hμ]; exact ofOrd_lt_ofOrd.mpr hlt)⟩
      rw [hμ]
      exact ofOrd_lt_ofOrd.mpr (hlt.trans (lt_add_of_pos_right _ Ordinal.omega0_pos))
    · have hbound : p'.label Xi < ofOrd β.1 := by
        rcases p'.label_bound Xi with h | h
        · exact h
        · rw [h] at hμ
          exact absurd hμ.symm (ofOrd_ne_top μ)
      have hbound' : p'.label Xi < ofOrd (α.1 + Ordinal.omega0) := by
        rw [← hβ]
        exact hbound
      rw [hμ] at hbound'
      obtain ⟨i, hi⟩ := ExtOrd.exists_nat_of_mem_band (x := ofOrd μ) (ofOrd_le_ofOrd.mpr hge)
        hbound'
      rw [hμ, hi]
      refine ⟨hi ▸ hbound', ?_⟩
      exact stabilizesTo_of_band hαβ hβ hN hp' Xi (hμ.trans hi)

end KnightRealization

end VaughtConjecture.Knight

/-! ### Successor-expansion uniqueness -/

namespace VaughtConjecture.Knight.KnightRealization

open TypeTower StageType

universe w

variable {α β : LimitStage} {M : Type w}

/-- `hasStableValue_of_expansion` with the reduct type as a free variable. -/
theorem hasStableValue_of_expansion_of_eq (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0)
    {N : KnightRealization β M} (hN : N.IsModel) {n : ℕ} {t : Fin n ↪ M} {p' : S β.1 n}
    (hp' : N.eval t = some p') {p : S α.1 n} (hp : reduceType α.2 hαβ p' = p)
    (Xi : Cell p'.scheme.scheme) :
    KnightRealization.HasStableValue (N.reduct hαβ) t p
      (SemScheme.castCell (congrArg StageType.scheme hp) Xi) (p'.label Xi) := by
  subst hp
  exact hasStableValue_of_expansion hαβ hβ hN hp' Xi

/-- **Lemma 5.5.2, label agreement**: two model-valued expansions of the same reduct agree on
every label. -/
theorem label_eq_of_expansions (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0)
    {N N' : KnightRealization β M} (hN : N.IsModel) (hN' : N'.IsModel)
    (hred : N.reduct hαβ = N'.reduct hαβ) {n : ℕ} {t : Fin n ↪ M} {p' p'' : S β.1 n}
    (hp' : N.eval t = some p') (hp'' : N'.eval t = some p'') (hsch : p'.scheme = p''.scheme)
    (Xi : Cell p'.scheme.scheme) :
    p'.label Xi = p''.label (SemScheme.castCell hsch Xi) := by
  have hr : reduceType α.2 hαβ p' = reduceType α.2 hαβ p'' := by
    have h1 := reduct_eval_some hαβ hp'
    have h2 := reduct_eval_some hαβ hp''
    rw [hred, h2] at h1
    exact (Option.some_injective _ h1).symm
  have H1 := hasStableValue_of_expansion hαβ hβ hN hp' Xi
  have H2 := hasStableValue_of_expansion_of_eq hαβ hβ hN' hp'' hr.symm
    (SemScheme.castCell hsch Xi)
  rw [← hred] at H2
  have H2' : KnightRealization.HasStableValue (N.reduct hαβ) t (reduceType α.2 hαβ p') Xi
      (p''.label (SemScheme.castCell hsch Xi)) := H2
  exact HasStableValue.unique (hN.consistent_reduct hαβ) (hN.covering_reduct hαβ)
    (reduct_eval_some hαβ hp') H1 H2'

/-- **Successor-expansion uniqueness** (Lemma 5.5.2): two models of `S^{α+ω}` with the same
reduct to `α` are equal. -/
theorem eq_of_reduct_eq (hαβ : α ≤ β) (hβ : β.1 = α.1 + Ordinal.omega0)
    {N N' : KnightRealization β M} (hN : N.IsModel) (hN' : N'.IsModel)
    (hred : N.reduct hαβ = N'.reduct hαβ) : N = N' := by
  apply Realization.ext
  intro n t
  have hr : (N.eval t).map (knightTower.reduce hαβ) = (N'.eval t).map (knightTower.reduce hαβ) :=
    congrArg (fun R : KnightRealization α M => R.eval t) hred
  rcases hp' : N.eval t with _ | p' <;> rcases hp'' : N'.eval t with _ | p''
  · rfl
  · rw [hp', hp''] at hr
    have : (none : Option (S α.1 n)) = some (reduceType α.2 hαβ p'') := hr
    cases this
  · rw [hp', hp''] at hr
    have : some (reduceType α.2 hαβ p') = (none : Option (S α.1 n)) := hr
    cases this
  · congr 1
    have hsch : p'.scheme = p''.scheme := by
      rw [hp', hp''] at hr
      have hr' : reduceType α.2 hαβ p' = reduceType α.2 hαβ p'' :=
        Option.some_injective _ hr
      exact congrArg (fun q : S α.1 n => q.scheme) hr'
    have hlab := label_eq_of_expansions hαβ hβ hN hN' hred hp' hp'' hsch
    obtain ⟨sc, lab, bnd, resp⟩ := p'
    obtain ⟨sc', lab', bnd', resp'⟩ := p''
    simp only at hsch
    subst hsch
    refine StageType.ext rfl (heq_of_eq (funext fun Xi => ?_))
    have := hlab Xi
    rwa [SemScheme.castCell_self] at this

/-- The block form: two models at block `ξ + 1` with the same reduct to block `ξ` are equal. -/
theorem eq_of_reduct_eq_blockStage {ξ : Ordinal.{0}}
    {N N' : KnightRealization (blockStage (ξ + 1)) M} (hN : N.IsModel) (hN' : N'.IsModel)
    (hred : N.reduct (blockStage_le_succ ξ) = N'.reduct (blockStage_le_succ ξ)) : N = N' :=
  eq_of_reduct_eq (blockStage_le_succ ξ) (blockStage_succ_toOrdinal ξ) hN hN' hred

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.BlockReflection
section _Consolidated_002

/-! # Old-block requests reflect through reduction; the next block

Reduction to the source stage fixes every proper label and sends every label at or above the
source stage to `∞` (`truncExt`).  Consequently membership in each of the four old-block
request families — a generalized-saturation domain, a prescribed `−∞`-pattern, an old
uniformity band, an old high-grade threshold — **reflects** from the reduct to the type
(`mem_*_of_reduceType_mem`): a target label whose reduct witnesses the request witnesses it
itself.  This is what lets a next-block realization discharge the four old model clauses by
exhibiting source witnesses (its reduct being literally the source).

In the block `[α, α + ω)` itself, the only new non-successor uniformity index is `α`
(`nonSuccessor_lt_add_omega_old_or_base`), and the natural ladder `α + (k+1)` is cofinal
among the new high-grade thresholds (`lt_add_nat_succ_of_lt_add_omega`).

`LimitStage.nextBlock` packages `α + ω` as a limit stage.  (Reviewer kernels, 2026-08-30.)

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

/-- The next `ω`-block of a limit stage. -/
noncomputable def LimitStage.nextBlock (α : LimitStage) : LimitStage :=
  ⟨α.1 + Ordinal.omega0, Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0⟩

theorem LimitStage.le_nextBlock (α : LimitStage) : α ≤ α.nextBlock :=
  show α.1 ≤ α.1 + Ordinal.omega0 from le_add_of_nonneg_right zero_le

/-- Every ordinal below the next `ω`-block is below a member of the natural ladder. -/
theorem lt_add_nat_succ_of_lt_add_omega {α γ : Ordinal.{0}}
    (hγ : γ < α + Ordinal.omega0) : ∃ k : ℕ, γ < α + (k + 1) := by
  by_cases h : γ < α
  · exact ⟨0, h.trans_le (le_add_right (le_refl α))⟩
  · have hle : α ≤ γ := not_lt.mp h
    obtain ⟨k, rfl⟩ := exists_nat_of_lt_add_omega hle hγ
    refine ⟨k, (add_lt_add_iff_left α).mpr ?_⟩
    exact_mod_cast Nat.lt_succ_self k

/-- In the new `ω`-block above a limit `α`, `α` itself is the only new non-successor
index. -/
theorem nonSuccessor_lt_add_omega_old_or_base {α γ : Ordinal.{0}}
    (hns : IsNonSuccessor γ) (hγ : γ < α + Ordinal.omega0) : γ < α ∨ γ = α := by
  by_cases h : γ < α
  · exact Or.inl h
  · have hle : α ≤ γ := not_lt.mp h
    obtain ⟨k, hk⟩ := exists_nat_of_lt_add_omega hle hγ
    cases k with
    | zero =>
        right
        simpa using hk
    | succ k =>
        exfalso
        have hpre : Order.IsSuccPrelimit γ := isNonSuccessor_iff_isSuccPrelimit.mp hns
        rw [Nat.cast_add_one, ← add_assoc, ← Order.succ_eq_add_one] at hk
        rw [hk] at hpre
        exact Order.not_isSuccPrelimit_succ _ hpre

/-- The bottom-pattern family depends only on the `⊥`-pattern of the prescribed
labelling. -/
theorem bottomPatternFamily_congr {γ : Ordinal.{0}} {n : ℕ} {D : SemScheme (n + 1)}
    {row row' : Cell D.scheme → ExtOrd}
    (h : ∀ Θ : D.scheme.below (Finset.univ, n), row Θ.1 = ⊥ ↔ row' Θ.1 = ⊥) :
    BottomPatternFamily (α := γ) D row = BottomPatternFamily D row' := by
  ext q
  constructor
  · rintro ⟨hs, hp⟩; exact ⟨hs, fun Θ => (hp Θ).trans (h Θ)⟩
  · rintro ⟨hs, hp⟩; exact ⟨hs, fun Θ => (hp Θ).trans (h Θ).symm⟩

namespace Value

/-- If a truncation is still proper, truncation did nothing. -/
theorem truncExt_eq_self_of_lt {α : Ordinal.{0}} {x : ExtOrd}
    (h : truncExt α x < ofOrd α) : truncExt α x = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rfl
  · exact absurd h (not_lt.mpr le_top)
  · rcases lt_or_ge β α with hβ | hβ
    · exact truncExt_ofOrd_of_lt hβ
    · rw [truncExt_ofOrd_of_le hβ] at h
      exact absurd h (not_lt.mpr le_top)

/-- A proper lower bound visible after truncation was already a lower bound before it. -/
theorem lt_of_lt_truncExt {α γ : Ordinal.{0}} {x : ExtOrd}
    (hγ : γ < α) (h : ofOrd γ < truncExt α x) : ofOrd γ < x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · rw [truncExt_bot] at h
    exact absurd h (not_lt.mpr bot_le)
  · exact ofOrd_lt_top γ
  · rcases lt_or_ge β α with hβ | hβ
    · rwa [truncExt_ofOrd_of_lt hβ] at h
    · exact ofOrd_lt_ofOrd.mpr (hγ.trans_le hβ)

end Value

namespace StageType

variable {α β : Ordinal.{0}} {n : ℕ}

/-- Domain membership lifts because reduction never changes the scheme. -/
theorem mem_genSatFamily_of_reduceType_mem (hα : Order.IsSuccLimit α)
    (h : α ≤ β) {q : S β (n + 1)} {D : SemScheme (n + 1)}
    (hq : reduceType hα h q ∈ GenSatFamily D) : q ∈ GenSatFamily D := hq

/-- The prescribed bottom pattern lifts: truncation preserves and reflects bottom. -/
theorem mem_bottomPatternFamily_of_reduceType_mem (hα : Order.IsSuccLimit α)
    (h : α ≤ β) {q : S β (n + 1)} {D : SemScheme (n + 1)}
    {row : Cell D.scheme → ExtOrd}
    (hq : reduceType hα h q ∈ BottomPatternFamily D row) :
    q ∈ BottomPatternFamily D row := by
  rcases hq with ⟨hscheme, hpattern⟩
  refine ⟨hscheme, fun Θ => ?_⟩
  have hΘ := hpattern Θ
  change truncExt α (q.label (SemScheme.castCell hscheme.symm Θ.1)) = ⊥ ↔ row Θ.1 = ⊥ at hΘ
  rwa [truncExt_eq_bot_iff] at hΘ

/-- Every old uniformity-band witness lifts through reduction: the whole old band is below
the source stage, so its witnessing label could not have truncated. -/
theorem mem_uniformityFamily_of_reduceType_mem (hα : Order.IsSuccLimit α)
    (h : α ≤ β) {q : S β (n + 1)} {γ : Ordinal.{0}} (hγ : γ < α)
    (hq : reduceType hα h q ∈ UniformityFamily γ) : q ∈ UniformityFamily γ := by
  rcases hq with ⟨Sig, hlo, hhi⟩
  have htrunc : truncExt α (q.label Sig) < ofOrd α :=
    hhi.trans_le (ofOrd_le_ofOrd.mpr (add_omega0_le_of_lt_isSuccLimit hα hγ))
  have heq := Value.truncExt_eq_self_of_lt htrunc
  exact ⟨Sig, heq ▸ hlo, heq ▸ hhi⟩

/-- Every old high-grade witness lifts through reduction. -/
theorem mem_highGradeDominanceFamily_of_reduceType_mem
    (hα : Order.IsSuccLimit α) (h : α ≤ β)
    {q : S β (n + 1)} {γ : Ordinal.{0}} (hγ : γ < α)
    (hq : reduceType hα h q ∈ HighGradeDominanceFamily γ) :
    q ∈ HighGradeDominanceFamily γ := by
  rcases hq with ⟨Sig, hgrade, hlab⟩
  exact ⟨Sig, hgrade, Value.lt_of_lt_truncExt hγ hlab⟩

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.BlockSuccessor
section _Consolidated_003

/-! # Successor stages and the next block

This arithmetic bridge is independent of terminal defects and occurrence supply.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open Value

/-- Successor block stages are next blocks. -/
theorem blockStage_succ_eq_nextBlock (ρ : Ordinal.{0}) :
    blockStage (ρ + 1) = (blockStage ρ).nextBlock := by
  apply Subtype.ext
  change blockLevel (ρ + 1) = blockLevel ρ + Ordinal.omega0
  have h := blockLevel_succ ρ
  rwa [Order.succ_eq_add_one] at h

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ExpansionInjectivity
section _Consolidated_004

/-! # Expansion injectivity: limit uniqueness and transfinite injectivity

The rank spine's uniqueness core, extracted from the rigidity module so that intrinsic
termination can consume it without the terminal-totality cone:

* **Limit uniqueness** (`eq_of_reduct_eq_of_forall_lt`): two stage-`blockStage λ`
  realizations (`λ` a limit) with equal reducts to every lower block are equal — no model
  hypotheses; every label is `< blockLevel λ` (hence seen by some lower reduct) or `∞`
  (forced by all of them).
* **Transfinite injectivity** (`eq_of_reduct_eq_of_le`): two models at block `η` with equal
  reducts to block `ξ ≤ η` are equal — successor steps by expansion uniqueness
  (`eq_of_reduct_eq_blockStage`), limits by limit uniqueness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization Value ExtOrd Cardinal

universe w

/-! ### Block levels as a normal function -/

theorem isNormal_blockLevel : Order.IsNormal blockLevel :=
  (Ordinal.isNormal_add_right Ordinal.omega0).comp
    (Ordinal.isNormal_mul_right Ordinal.omega0_pos)

theorem exists_lt_blockLevel_of_lt {l μ : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    (h : μ < blockLevel l) : ∃ ξ < l, μ < blockLevel ξ :=
  (isNormal_blockLevel.lt_iff_exists_lt hl).mp h

theorem blockLevel_le_of_forall_lt {l b : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    (h : ∀ ξ < l, blockLevel ξ ≤ b) : blockLevel l ≤ b :=
  (isNormal_blockLevel.le_iff_forall_le hl).mpr h

/-- A value below a limit block level, or `∞`, is determined by its truncations at the lower
block levels. -/
theorem ExtOrd.eq_of_forall_truncExt_blockLevel_eq {l : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    {x y : ExtOrd} (hx : x < ofOrd (blockLevel l) ∨ x = ⊤) (hy : y < ofOrd (blockLevel l) ∨ y = ⊤)
    (h : ∀ ξ < l, truncExt (blockLevel ξ) x = truncExt (blockLevel ξ) y) : x = y := by
  have h0 : (0 : Ordinal.{0}) < l := hl.pos
  rcases ExtOrd.cases x with rfl | rfl | ⟨μ, rfl⟩
  · have := h 0 h0
    rw [truncExt_bot] at this
    exact (truncExt_eq_bot_iff.mp this.symm).symm
  · rcases ExtOrd.cases y with rfl | rfl | ⟨ν, rfl⟩
    · have := h 0 h0
      rw [truncExt_bot, truncExt_top] at this
      exact absurd this (by simp)
    · rfl
    · exfalso
      have hν : ν < blockLevel l := by
        rcases hy with hy | hy
        · exact ofOrd_lt_ofOrd.mp hy
        · exact absurd hy (ofOrd_ne_top ν)
      have hle : ∀ ξ < l, blockLevel ξ ≤ ν := fun ξ hξ => by
        have := h ξ hξ
        rw [truncExt_top] at this
        exact ofOrd_le_ofOrd.mp (truncExt_eq_top_iff.mp this.symm)
      exact absurd (blockLevel_le_of_forall_lt hl hle) (not_le.mpr hν)
  · have hμ : μ < blockLevel l := by
      rcases hx with hx | hx
      · exact ofOrd_lt_ofOrd.mp hx
      · exact absurd hx (ofOrd_ne_top μ)
    obtain ⟨ξ, hξ, hμξ⟩ := exists_lt_blockLevel_of_lt hl hμ
    have := h ξ hξ
    rw [truncExt_ofOrd_of_lt hμξ] at this
    rcases ExtOrd.cases y with rfl | rfl | ⟨ν, rfl⟩
    · rw [truncExt_bot] at this
      exact absurd this (ofOrd_ne_bot μ)
    · rw [truncExt_top] at this
      exact absurd this (ofOrd_ne_top μ)
    · rw [truncExt_ofOrd] at this
      split_ifs at this with hνξ
      · exact this
      · exact absurd this (ofOrd_ne_top μ)

/-! ### Limit uniqueness -/

namespace KnightRealization

variable {M : Type w}

/-- **Limit uniqueness**: realizations at a limit block with equal reducts to every lower block
are equal (no model hypotheses). -/
theorem eq_of_reduct_eq_of_forall_lt {l : Ordinal.{0}} (hl : Order.IsSuccLimit l)
    {N N' : KnightRealization (blockStage l) M}
    (hred : ∀ ξ (h : ξ < l), N.reduct (blockStage_mono h.le) = N'.reduct (blockStage_mono h.le)) :
    N = N' := by
  have h0 : (0 : Ordinal.{0}) < l := hl.pos
  apply Realization.ext
  intro n t
  have hr : ∀ ξ (h : ξ < l), (N.eval t).map (knightTower.reduce (blockStage_mono h.le)) =
      (N'.eval t).map (knightTower.reduce (blockStage_mono h.le)) := fun ξ h =>
    congrArg (fun R : KnightRealization (blockStage ξ) M => R.eval t) (hred ξ h)
  rcases hp' : N.eval t with _ | p' <;> rcases hp'' : N'.eval t with _ | p''
  · rfl
  · have := hr 0 h0
    rw [hp', hp''] at this
    have h2 : (none : Option (S (blockStage 0).1 n)) = some _ := this
    cases h2
  · have := hr 0 h0
    rw [hp', hp''] at this
    have h2 : some _ = (none : Option (S (blockStage 0).1 n)) := this
    cases h2
  · congr 1
    -- the reductions of the two labels agree at every lower block
    have hrt : ∀ ξ (h : ξ < l), reduceType (blockStage ξ).2 (blockStage_mono h.le) p' =
        reduceType (blockStage ξ).2 (blockStage_mono h.le) p'' := fun ξ h => by
      have := hr ξ h
      rw [hp', hp''] at this
      exact Option.some_injective _ this
    have hsch : p'.scheme = p''.scheme :=
      congrArg (fun q : S (blockStage 0).1 n => q.scheme) (hrt 0 h0)
    obtain ⟨sc, lab, bnd, resp⟩ := p'
    obtain ⟨sc', lab', bnd', resp'⟩ := p''
    simp only at hsch
    subst hsch
    refine StageType.ext rfl (heq_of_eq (funext fun Xi => ?_))
    refine ExtOrd.eq_of_forall_truncExt_blockLevel_eq hl (bnd Xi) (bnd' Xi) fun ξ hξ => ?_
    have hh := (StageType.ext_iff.mp (hrt ξ hξ)).2
    have hfun := eq_of_heq hh
    exact congrFun hfun Xi

/-! ### Transfinite injectivity of reduction on models -/

/-- **Reduction is injective on models**: two models at block `η` with equal reducts to a block
`ξ ≤ η` are equal. -/
theorem eq_of_reduct_eq_of_le (η : Ordinal.{0}) :
    ∀ (ξ : Ordinal.{0}) (hξη : ξ ≤ η) (N N' : KnightRealization (blockStage η) M),
      N.IsModel → N'.IsModel →
      N.reduct (blockStage_mono hξη) = N'.reduct (blockStage_mono hξη) → N = N' := by
  induction η using WellFoundedLT.induction with
  | _ η ih =>
  intro ξ hξη N N' hN hN' hred
  rcases Ordinal.zero_or_succ_or_isSuccLimit η with rfl | ⟨η', rfl⟩ | hlim
  · obtain rfl : ξ = 0 := le_antisymm hξη zero_le
    rwa [Realization.reduct_refl, Realization.reduct_refl] at hred
  · rcases eq_or_lt_of_le hξη with rfl | hlt
    · rwa [Realization.reduct_refl, Realization.reduct_refl] at hred
    · have hξη' : ξ ≤ η' := Order.lt_succ_iff.mp hlt
      have hη' : η' < Order.succ η' := Order.lt_succ η'
      have h1 := ih η' hη' ξ hξη' (N.reduct (blockStage_mono (Order.le_succ η')))
        (N'.reduct (blockStage_mono (Order.le_succ η'))) (hN.reduct _) (hN'.reduct _)
        (by rw [Realization.reduct_reduct, Realization.reduct_reduct]; exact hred)
      exact eq_of_reduct_eq_blockStage hN hN' h1
  · apply eq_of_reduct_eq_of_forall_lt hlim
    intro ζ hζ
    rcases le_or_gt ξ ζ with hξζ | hζξ
    · exact ih ζ hζ ξ hξζ (N.reduct _) (N'.reduct _) (hN.reduct _) (hN'.reduct _)
        (by rw [Realization.reduct_reduct, Realization.reduct_reduct]; exact hred)
    · rw [← Realization.reduct_reduct (blockStage_mono hζξ.le) (blockStage_mono hξη) N, hred,
        Realization.reduct_reduct]

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ExpansionIsomorphism
section _Consolidated_005

/-! # Reduction preserves the specified isomorphism

Between models at a fixed block, a bijection is an isomorphism iff it is an
isomorphism of their reducts to any lower block. The lift keeps that bijection
literally; reduction gives an equivalence of isomorphism types, compatible with
identity, inverse and composition. In particular the sets of automorphisms are
equal on the same carrier, not merely abstractly isomorphic.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization

open TypeTower

universe w w' w''
variable {M : Type w} {N : Type w'} {P : Type w''} {σ ρ : Ordinal.{0}}
  {W : KnightRealization (blockStage ρ) M}
  {V : KnightRealization (blockStage ρ) N}
  {Z : KnightRealization (blockStage ρ) P}

/-- The very bijection giving an isomorphism of lower reducts preserves the
upper models. No choice of a new permutation is involved. -/
theorem isIso_of_reduct_isIso (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    {e : M ≃ N}
    (he : (W.reduct (blockStage_mono h)).IsIso (V.reduct (blockStage_mono h)) e) :
    W.IsIso V e := by
  have hWV : W.map e = V := by
    apply eq_of_reduct_eq_of_le ρ σ h _ _ (hW.map e) hV
    rw [Realization.reduct_map]
    exact he.map_eq
  rw [← hWV]
  exact fun {n} t => Realization.isIso_map e W (n := n) t

/-- Isomorphism of a specified bijection is unchanged by reduction. -/
theorem isIso_reduct_iff (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (e : M ≃ N) :
    (W.reduct (blockStage_mono h)).IsIso (V.reduct (blockStage_mono h)) e ↔
      W.IsIso V e :=
  ⟨isIso_of_reduct_isIso h hW hV, Realization.IsIso.reduct (blockStage_mono h)⟩

/-- Lift a specified reduct isomorphism, keeping its underlying bijection. -/
def liftReductIso (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    W.Iso V :=
  ⟨i.1, isIso_of_reduct_isIso h hW hV i.2⟩

@[simp] theorem liftReductIso_val (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    (liftReductIso h hW hV i).1 = i.1 := rfl

/-- Reduction is an equivalence on the actual isomorphisms, not just `Nonempty`. -/
noncomputable def reductIsoEquiv (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel) :
    W.Iso V ≃ (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h)) where
  toFun := Realization.Iso.reduct (blockStage_mono h)
  invFun := liftReductIso h hW hV
  left_inv _ := Subtype.ext rfl
  right_inv _ := Subtype.ext rfl

@[simp] theorem liftReductIso_refl (h : σ ≤ ρ) (hW : W.IsModel) :
    liftReductIso h hW hW (Realization.Iso.refl _) = Realization.Iso.refl W :=
  Subtype.ext rfl

@[simp] theorem liftReductIso_symm (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    liftReductIso h hV hW i.symm = (liftReductIso h hW hV i).symm :=
  Subtype.ext rfl

@[simp] theorem liftReductIso_trans (h : σ ≤ ρ)
    (hW : W.IsModel) (hV : V.IsModel) (hZ : Z.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h)))
    (j : (V.reduct (blockStage_mono h)).Iso (Z.reduct (blockStage_mono h))) :
    liftReductIso h hW hZ (i.trans j) =
      (liftReductIso h hW hV i).trans (liftReductIso h hV hZ j) :=
  Subtype.ext rfl

/-- Automorphisms are the same permutations before and after reduction. -/
theorem automorphisms_reduct_eq (h : σ ≤ ρ) (hW : W.IsModel) :
    {e : M ≃ M | (W.reduct (blockStage_mono h)).IsIso (W.reduct (blockStage_mono h)) e} =
      {e : M ≃ M | W.IsIso W e} :=
  Set.ext fun e => isIso_reduct_iff h hW hW e

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.PartialExpansion
section _Consolidated_006

/-! # Expansion as a unique partial operation

The domain is the existing literal, same-carrier model-expansion predicate. On that domain,
reduct injectivity makes any chosen witness unique. Reduction gives downward domain closure
and coherent values; transport along a specified isomorphism retains its underlying bijection.
Nothing here produces a limit expansion or lifts an arbitrary embedding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.PartialExpansion

open TypeTower KnightRealization

universe w w'
variable {M : Type w} {N : Type w'} {σ τ ρ : Ordinal.{0}}

/-- Realizations admitting an actual model expansion on the same carrier. -/
abbrev Domain (h : σ ≤ ρ) (M : Type w) :=
  {R : KnightRealization (blockStage σ) M //
    R.ProlongsToOnIn IsModelClass (blockStage_mono h)}

/-- Expansion is only defined on its existence domain. -/
noncomputable def value (h : σ ≤ ρ) (R : Domain h M) : KnightRealization (blockStage ρ) M :=
  R.2.choose

theorem isModel (h : σ ≤ ρ) (R : Domain h M) : (value h R).IsModel :=
  R.2.choose_spec.1

@[simp] theorem reduct_value (h : σ ≤ ρ) (R : Domain h M) :
    (value h R).reduct (blockStage_mono h) = R.1 :=
  R.2.choose_spec.2

/-- Independence from the particular expansion witness, not merely from its existence proof. -/
theorem value_eq (h : σ ≤ ρ) (R : Domain h M)
    {W : KnightRealization (blockStage ρ) M} (hW : W.IsModel)
    (hWR : W.reduct (blockStage_mono h) = R.1) : value h R = W :=
  eq_of_reduct_eq_of_le ρ σ h _ _ (isModel h R) hW ((reduct_value h R).trans hWR.symm)

/-- Different witnesses for membership in the same domain give exactly the same expansion. -/
theorem value_eq_of_base_eq (h : σ ≤ ρ) {R S : Domain h M} (hRS : R.1 = S.1) :
    value h R = value h S := by
  exact congrArg (value h) (Subtype.ext hRS)

/-- An expansion to a higher block supplies one at every intermediate block. -/
theorem downward (hστ : σ ≤ τ) (hτρ : τ ≤ ρ)
    {R : KnightRealization (blockStage σ) M}
    (hR : R.ProlongsToOnIn IsModelClass (blockStage_mono (hστ.trans hτρ))) :
    R.ProlongsToOnIn IsModelClass (blockStage_mono hστ) := by
  obtain ⟨W, hW, hWR⟩ := hR
  exact ⟨W.reduct (blockStage_mono hτρ), hW.reduct _, by
    rw [Realization.reduct_reduct]; exact hWR⟩

/-- Independently supplied existence proofs at two heights produce coherent values. -/
theorem coherent (hστ : σ ≤ τ) (hτρ : τ ≤ ρ)
    (R : Domain (hστ.trans hτρ) M) (S : Domain hστ M) (hRS : R.1 = S.1) :
    (value (hστ.trans hτρ) R).reduct (blockStage_mono hτρ) = value hστ S := by
  apply (value_eq hστ S ((isModel _ R).reduct _) ?_).symm
  rw [Realization.reduct_reduct, reduct_value, hRS]

/-- The higher expansion also exists over the canonical intermediate value. -/
theorem above (hστ : σ ≤ τ) (hτρ : τ ≤ ρ) (R : Domain (hστ.trans hτρ) M) :
    (value hστ ⟨R.1, downward hστ hτρ R.2⟩).ProlongsToOnIn IsModelClass
      (blockStage_mono hτρ) :=
  ⟨value _ R, isModel _ R, coherent hστ hτρ R _ rfl⟩

/-- Expanding in two steps agrees with the one-step partial operation. -/
theorem value_trans (hστ : σ ≤ τ) (hτρ : τ ≤ ρ) (R : Domain (hστ.trans hτρ) M) :
    value hτρ ⟨value hστ ⟨R.1, downward hστ hτρ R.2⟩, above hστ hτρ R⟩ =
      value (hστ.trans hτρ) R :=
  value_eq hτρ _ (isModel _ R) (coherent hστ hτρ R _ rfl)

/-- At equal stages the partial operation is the identity on models. -/
theorem value_self (R : KnightRealization (blockStage σ) M) (hR : R.IsModel) :
    value le_rfl ⟨R, ⟨R, hR, Realization.reduct_refl R⟩⟩ = R :=
  value_eq le_rfl _ hR (Realization.reduct_refl R)

/-- Domain membership transports along the given carrier bijection. -/
theorem map_domain (h : σ ≤ ρ) (R : Domain h M) (e : M ≃ N) :
    (R.1.map e).ProlongsToOnIn IsModelClass (blockStage_mono h) :=
  ⟨(value h R).map e, (isModel h R).map e, by
    rw [Realization.reduct_map, reduct_value]⟩

/-- Naturality is literal equality after push-forward, not a newly chosen isomorphism. -/
theorem value_map (h : σ ≤ ρ) (R : Domain h M) (e : M ≃ N) :
    value h ⟨R.1.map e, map_domain h R e⟩ = (value h R).map e :=
  value_eq h _ ((isModel h R).map e) (by rw [Realization.reduct_map, reduct_value])

/-- The specified isomorphism between bases is the isomorphism between their expansions. -/
theorem isIso_value (h : σ ≤ ρ) (R : Domain h M) (S : Domain h N) (e : M ≃ N)
    (he : R.1.IsIso S.1 e) : (value h R).IsIso (value h S) e := by
  apply isIso_of_reduct_isIso h (isModel h R) (isModel h S)
  rw [reduct_value, reduct_value]
  exact fun {n} t => he (n := n) t

end VaughtConjecture.Knight.PartialExpansion

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LimitExpansion
section _Consolidated_007

/-! # Countable-limit expansion existence

A model that expands, on its own carrier, to every block below a countable limit `l` expands
to block `l` (`exists_model_at_limit_of_forall_lt`): choose a cofinal `ℕ`-sequence of blocks
(countability of `l` supplies the enumeration; the carrier need not be countable), take the
unique partial expansions at those blocks — coherent by expansion uniqueness — and apply the
constructed model-limit theorem.  This is the limit branch of the canonical-stop argument with
the stop rank replaced by an arbitrary countable limit and the lower witnesses supplied as a
hypothesis; `CanonicalStop` and the expansion-domain continuity theorem are its clients.
No stopping rank, termination, or terminal classification is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization

open TypeTower Cardinal

universe w

variable {M : Type w}

/-- **Expansion to a countable limit block** from expansions to every lower block. -/
theorem exists_model_at_limit_of_forall_lt {l : Ordinal.{0}} (hlim : Order.IsSuccLimit l)
    (hl : l < (aleph 1).ord) {R : KnightRealization (blockStage 0) M}
    (h : ∀ ξ, ξ < l → ∃ W : KnightRealization (blockStage ξ) M,
      W.IsModel ∧ W.reduct (blockStage_zero_le ξ) = R) :
    ∃ W : KnightRealization (blockStage l) M,
      W.IsModel ∧ W.reduct (blockStage_zero_le l) = R := by
  have h0 : (0 : Ordinal.{0}) < l := hlim.pos
  obtain ⟨g, hg1, hg2⟩ := exists_nat_enum_lt hl h0
  have hcs_lt : ∀ n, cofSeq 0 g n < l := cofSeq_lt h0 hg1
  have hmono : Monotone (cofSeq 0 g) := cofSeq_monotone 0 g
  let bases (n : ℕ) : PartialExpansion.Domain
      (zero_le : (0 : Ordinal.{0}) ≤ cofSeq 0 g n) M :=
    ⟨R, h _ (hcs_lt n)⟩
  let W (n : ℕ) := PartialExpansion.value _ (bases n)
  have hWm (n : ℕ) : (W n).IsModel := PartialExpansion.isModel _ (bases n)
  have hWr (n : ℕ) : (W n).reduct (blockStage_zero_le (cofSeq 0 g n)) = R :=
    PartialExpansion.reduct_value _ (bases n)
  have hc : Monotone fun n => blockStage (cofSeq 0 g n) := fun i j h =>
    blockStage_mono (hmono h)
  have hchain : IsReductChain hc W := by
    intro i j h
    exact PartialExpansion.coherent zero_le (hmono h) (bases j) (bases i) rfl
  have hδ : ∀ i, blockStage (cofSeq 0 g i) ≤ blockStage l := fun i =>
    blockStage_mono (hcs_lt i).le
  have hcof : ∀ γ : Ordinal.{0}, γ < (blockStage l).1 →
      ∃ i, γ < (blockStage (cofSeq 0 g i)).1 := fun γ hγ =>
    exists_lt_blockStage_of_cofinal hlim (fun ξ hξ => lt_cofSeq hlim hg2 hξ) hγ
  refine ⟨limitOfChain hc W hchain (blockStage l) hδ,
    IsModel.limitOfChain hc hchain hWm (blockStage l) hδ hcof, ?_⟩
  calc (limitOfChain hc W hchain (blockStage l) hδ).reduct (blockStage_zero_le l)
      = ((limitOfChain hc W hchain (blockStage l) hδ).reduct
          (hδ 0)).reduct (blockStage_zero_le (cofSeq 0 g 0)) := by
        rw [Realization.reduct_reduct]
    _ = (W 0).reduct (blockStage_zero_le (cofSeq 0 g 0)) := by
        rw [reduct_limitOfChain]
    _ = R := hWr 0

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RestrictedComposition
section _Consolidated_008

/-! # Restricted composition: post-composition with threshold and band maps preserves `⇒`

The faithful `⇒` of Def. 2.3.9 is not generally transitive, as proved by
`SharpWitnessCompositionControls.not_transitive`. The provisional-lift route needs only
two special post-compositions, both proved
here without any general composite: the **threshold** (jump) map, which Lemma 5.3.10's `∞`
case needs, and the **band map**, which Lemma 5.3.5 needs.  In both, clause 5 is only demanded
at grades `≤ K`, where `σ`'s own clause 5 at the band mate keeps the composite honest; above
`K` the suppressor is kept below `α` (or `⊥`), where the outer map is the identity.

## The threshold map

`jump τ` is the identity at or below `τ` and `⊤`
above.  If `⟨g, σ⟩ : p ⇒ q` and every cell of grade `> K` has target `< α`, then
`p ⇒ jump (α + K) ∘ q`, with witnesses `jump ∘ σ` and a suppressor that is `jump ∘ g` up to
grade `K` and a sub-`α` self-visible bound beyond.  The clause-5 obstruction of general
transitivity does not arise: at grades `≤ K`, monotonicity and `σ`'s own clause 5 at the band
mate force `σ a ≤ τ` whenever `σ (a ⊔⁺_k i) ≤ τ`; at grades `> K` the suppressor keeps
everything below `α`, where the map is the identity.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

namespace ExtOrd

/-- The threshold map: identity at or below `τ`, `⊤` above. -/
noncomputable def jump (τ x : ExtOrd) : ExtOrd := if x ≤ τ then x else ⊤

theorem jump_of_le {τ x : ExtOrd} (h : x ≤ τ) : jump τ x = x := by
  unfold jump; rw [ite_eq_left h]

theorem jump_of_not_le {τ x : ExtOrd} (h : ¬ x ≤ τ) : jump τ x = ⊤ := by
  unfold jump; rw [ite_eq_right h]

theorem le_jump (τ x : ExtOrd) : x ≤ jump τ x := by
  unfold jump; split_ifs <;> simp

theorem jump_mono (τ : ExtOrd) : Monotone (jump τ) := by
  intro x y hxy
  by_cases hy : y ≤ τ
  · rw [jump_of_le (hxy.trans hy), jump_of_le hy]; exact hxy
  · rw [jump_of_not_le hy]; exact le_top

theorem jump_min (τ x y : ExtOrd) : jump τ (min x y) = min (jump τ x) (jump τ y) :=
  (jump_mono τ).map_min

@[simp] theorem jump_bot (τ : ExtOrd) : jump τ ⊥ = ⊥ := jump_of_le bot_le

theorem jump_lt_iff {τ x y : ExtOrd} (hy : y ≤ τ) : jump τ x ≤ y ↔ x ≤ y := by
  constructor
  · intro h; exact (le_jump τ x).trans h
  · intro h; rw [jump_of_le (h.trans hy)]; exact h

/-- A value that stays below a self-visible bound after the jump is unchanged. -/
theorem eq_of_jump_le {τ x y : ExtOrd} (hy : y ≤ τ) (h : jump τ x ≤ y) : jump τ x = x :=
  jump_of_le ((le_jump τ x).trans (h.trans hy))

open Classical in
/-- The sub-`α` part of a value (`0` for `⊥`, `⊤`, or values `≥ α`). -/
noncomputable def ordOrZero (x : ExtOrd) : Ordinal.{0} :=
  if h : ∃ μ : Ordinal.{0}, x = ofOrd μ then h.choose else 0

theorem ordOrZero_bot : ordOrZero ⊥ = 0 := by
  unfold ordOrZero
  rw [dite_eq_right]
  rintro ⟨μ, hμ⟩
  exact ofOrd_ne_bot μ hμ.symm

theorem ordOrZero_ofOrd (μ : Ordinal.{0}) : ordOrZero (ofOrd μ) = μ := by
  unfold ordOrZero
  have h : ∃ μ' : Ordinal.{0}, ofOrd μ = ofOrd μ' := ⟨μ, rfl⟩
  rw [dite_eq_left h]
  exact (ofOrd_inj.mp h.choose_spec).symm

end ExtOrd

/-! ### Band arithmetic for the threshold -/

namespace Value

/-- Below a limit, band replacement stays below the limit. -/
theorem visibilityReplace_lt_of_lt {α μ : Ordinal.{0}} (hα : Order.IsSuccLimit α) (hμ : μ < α)
    (k i : ℕ) : visibilityReplace μ k i < α := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · calc limitPart μ + (i : Ordinal.{0}) < limitPart μ + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 i)
      _ ≤ α := add_omega0_le_of_lt_isSuccLimit hα ((limitPart_le μ).trans_lt hμ)
  · exact hμ

theorem visibilityReplace_of_not_lt {μ : Ordinal.{0}} {k i : ℕ} (h : ¬ finitePart μ < k) :
    visibilityReplace μ k i = μ := by
  unfold visibilityReplace ordinalReplace
  rw [ite_eq_right h]

/-- Below `α + K`, band replacement at threshold `k ≤ K` with `i ≤ K` stays below `α + K`. -/
theorem visibilityReplace_le_add_of_le {α μ : Ordinal.{0}} (hα : Order.IsSuccLimit α) {K i : ℕ}
    (hμ : μ ≤ α + K) (k : ℕ) (hi : i ≤ K) : visibilityReplace μ k i ≤ α + K := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · have hlp : limitPart μ ≤ α := by
      rcases lt_or_ge μ α with hlt | hge
      · exact (limitPart_le μ).trans hlt.le
      · have hlt : μ < α + (K + 1 : ℕ) := by
          push_cast
          exact hμ.trans_lt ((add_lt_add_iff_left α).mpr (lt_add_one _))
        have := limitPart_eq_of_le_of_lt (μ := α) (z := μ)
          (by rw [limitPart_of_succLimit hα]; exact hge)
          (by rw [limitPart_of_succLimit hα]; exact hlt)
        rw [this, limitPart_of_succLimit hα]
    exact add_le_add hlp ((Nat.cast_le (α := Ordinal.{0})).mpr hi)
  · exact hμ

end Value

open Transform in
/-- **Threshold composition**: if `⟨g, σ⟩ : p ⇒ q` and every cell of grade `> K` has target
`< α`, then `p ⇒ jump (α + K) ∘ q`. -/
theorem TransformsTo.comp_jump {D : Type*} [Finite D] {grade : D → ℕ} {p q : D → ExtOrd}
    (h : TransformsTo grade p q) {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (K n : ℕ)
    (hK_le_n : K ≤ n) (hn : ∀ d, grade d ≤ n) (hK : ∀ d, K < grade d → q d < ofOrd α) :
    TransformsTo grade p (fun d => jump (ofOrd (α + K)) (q d)) := by
  classical
  have := Fintype.ofFinite D
  obtain ⟨g, σ, hganti, hgself, hσbot, hσmono, hσ5, heq⟩ := h
  set τ : ExtOrd := ofOrd (α + K) with hτ
  have hα0 : (0 : Ordinal.{0}) < α := hα.pos
  have hατ : ofOrd α ≤ τ := ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
  -- the sub-`α` bound
  let S : Ordinal.{0} :=
    (Finset.univ.sup fun d => if q d < ofOrd α then ordOrZero (q d) else 0) ⊔
      ((Finset.range (n + 1)).sup fun k => if g k < ofOrd α then ordOrZero (g k) else 0)
  have hS : S < α := by
    refine sup_lt_iff.mpr ⟨?_, ?_⟩
    · rw [Finset.sup_lt_iff hα0]
      intro d _
      split_ifs with hd
      · rcases ExtOrd.cases (q d) with hb | ht | ⟨μ, hμ⟩
        · rw [hb, ordOrZero_bot]; exact hα0
        · rw [ht] at hd; exact absurd hd (not_lt.mpr le_top)
        · rw [hμ, ordOrZero_ofOrd]; rw [hμ] at hd; exact ofOrd_lt_ofOrd.mp hd
      · exact hα0
    · rw [Finset.sup_lt_iff hα0]
      intro k _
      split_ifs with hk
      · rcases ExtOrd.cases (g k) with hb | ht | ⟨μ, hμ⟩
        · rw [hb, ordOrZero_bot]; exact hα0
        · rw [ht] at hk; exact absurd hk (not_lt.mpr le_top)
        · rw [hμ, ordOrZero_ofOrd]; rw [hμ] at hk; exact ofOrd_lt_ofOrd.mp hk
      · exact hα0
  let c : Ordinal.{0} := limitPart S + (max n (finitePart S) : ℕ)
  have hc : c < α := by
    calc limitPart S + ((max n (finitePart S) : ℕ) : Ordinal.{0})
        < limitPart S + Ordinal.omega0 := (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ ≤ α := add_omega0_le_of_lt_isSuccLimit hα ((limitPart_le S).trans_lt hS)
  have hSc : S ≤ c := by
    calc S = limitPart S + (finitePart S : Ordinal.{0}) := (decomposition S).symm
      _ ≤ c := add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr (le_max_right _ _))
  have hfpc : finitePart c = max n (finitePart S) := finitePart_limitPart_add_nat _ _
  have hcself : ∀ k, k ≤ n → visibilityReplace c k k = c := fun k hk =>
    (visibilityReplace_self_iff c k).mpr (by rw [hfpc]; exact hk.trans (le_max_left _ _))
  have hqc : ∀ d, q d < ofOrd α → q d ≤ ofOrd c := by
    intro d hd
    rcases ExtOrd.cases (q d) with hb | ht | ⟨μ, hμ⟩
    · rw [hb]; exact bot_le
    · rw [ht] at hd; exact absurd hd (not_lt.mpr le_top)
    · rw [hμ, ofOrd_le_ofOrd]
      refine le_trans ?_ hSc
      refine le_trans ?_ le_sup_left
      have := Finset.le_sup (f := fun d => if q d < ofOrd α then ordOrZero (q d) else 0)
        (Finset.mem_univ d)
      rw [ite_eq_left hd, hμ, ordOrZero_ofOrd] at this
      exact this
  have hgc : ∀ k, k ≤ n → g k < ofOrd α → g k ≤ ofOrd c := by
    intro k hk hg
    rcases ExtOrd.cases (g k) with hb | ht | ⟨μ, hμ⟩
    · rw [hb]; exact bot_le
    · rw [ht] at hg; exact absurd hg (not_lt.mpr le_top)
    · rw [hμ, ofOrd_le_ofOrd]
      refine le_trans ?_ hSc
      refine le_trans ?_ le_sup_right
      have := Finset.le_sup (f := fun k => if g k < ofOrd α then ordOrZero (g k) else 0)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))
      rw [ite_eq_left hg, hμ, ordOrZero_ofOrd] at this
      exact this
  -- the witnesses: `jump ∘ g` up to `K`, the sub-`α` bound on `(K, n]`, `⊥` beyond
  let g' : ℕ → ExtOrd := fun k =>
    if k ≤ K then jump τ (g k) else if k ≤ n then (if g k < ofOrd α then g k else ofOrd c) else ⊥
  let σ' : ExtOrd → ExtOrd := fun x => jump τ (σ x)
  have hg'K : ∀ k, k ≤ K → g' k = jump τ (g k) := fun k hk => by
    change (if k ≤ K then _ else _) = _
    rw [ite_eq_left hk]
  have hg'mid : ∀ k, K < k → k ≤ n → g' k = (if g k < ofOrd α then g k else ofOrd c) :=
    fun k hk hkn => by
      change (if k ≤ K then _ else if k ≤ n then _ else _) = _
      rw [ite_eq_right (not_le.mpr hk), ite_eq_left hkn]
  have hg'top : ∀ k, n < k → g' k = ⊥ := fun k hk => by
    have hkK : ¬ k ≤ K := not_le.mpr (lt_of_le_of_lt hK_le_n hk)
    change (if k ≤ K then _ else if k ≤ n then _ else _) = _
    rw [ite_eq_right hkK, ite_eq_right (not_le.mpr hk)]
  have hg'mid_lt : ∀ k, K < k → k ≤ n → g' k < ofOrd α := by
    intro k hk hkn
    rw [hg'mid k hk hkn]
    split_ifs with h
    · exact h
    · exact ofOrd_lt_ofOrd.mpr hc
  have hg'mid_le : ∀ k, K < k → k ≤ n → g' k ≤ g k := by
    intro k hk hkn
    rw [hg'mid k hk hkn]
    split_ifs with h
    · exact le_rfl
    · exact (ofOrd_lt_ofOrd.mpr hc).le.trans (not_lt.mp h)
  -- `σ a ≤ τ` is forced by a band mate below the threshold
  have key : ∀ (a : ExtOrd) (k i : ℕ), k ≤ K → i ≤ k → τ < g k →
      σ (extVisibilityReplace a k i) ≤ τ → σ a ≤ τ := by
    intro a k i hkK hik hgk hb
    rcases ExtOrd.cases a with rfl | rfl | ⟨ν, rfl⟩
    · rw [hσbot]; exact bot_le
    · rw [extVisibilityReplace_top] at hb; exact hb
    · rw [extVisibilityReplace_ofOrd] at hb
      by_cases hfp : finitePart ν < k
      · rw [visibilityReplace_of_finitePart_lt hfp] at hb
        rcases lt_or_eq_of_le hik with hik' | hik'
        · -- clause 5 at the mate `limitPart ν + i` with index `finitePart ν`
          have h5 := hσ5 (ofOrd (limitPart ν + i)) k (hb.trans hgk.le) (finitePart ν) hfp.le
          rw [extVisibilityReplace_ofOrd, visibilityReplace_of_finitePart_lt
            (by rw [finitePart_limitPart_add_nat]; exact hik'), limitPart_limitPart_add_nat,
            decomposition] at h5
          rw [h5]
          -- `evr (σ (mate)) k (fp ν) ≤ τ`
          rcases ExtOrd.cases (σ (ofOrd (limitPart ν + i))) with hb' | ht' | ⟨μ, hμ⟩
          · rw [hb', extVisibilityReplace_bot]; exact bot_le
          · rw [ht'] at hb; exact absurd hb (not_le.mpr (ofOrd_lt_top _))
          · rw [hμ] at hb ⊢
            rw [extVisibilityReplace_ofOrd, hτ, ofOrd_le_ofOrd]
            exact visibilityReplace_le_add_of_le hα (ofOrd_le_ofOrd.mp hb) k (hfp.le.trans hkK)
        · -- `i = k`: the mate is above `ν`
          rw [hik'] at hb
          have hle : ofOrd ν ≤ ofOrd (limitPart ν + k) := by
            rw [ofOrd_le_ofOrd]
            calc ν = limitPart ν + (finitePart ν : Ordinal.{0}) := (decomposition ν).symm
              _ ≤ limitPart ν + k := add_le_add (le_refl _)
                ((Nat.cast_le (α := Ordinal.{0})).mpr hfp.le)
          exact (hσmono hle).trans hb
      · rw [visibilityReplace_of_not_lt hfp] at hb
        exact hb
  refine ⟨g', σ', ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- antitone
    intro k₁ k₂ hlt
    have hg := hganti k₁ k₂ hlt
    by_cases h2 : k₂ ≤ K
    · rw [hg'K k₁ (hlt.le.trans h2), hg'K k₂ h2]; exact jump_mono τ hg
    by_cases h2n : k₂ ≤ n
    · rw [hg'mid k₂ (not_le.mp h2) h2n]
      by_cases h1 : k₁ ≤ K
      · rw [hg'K k₁ h1]
        split_ifs with hk₂
        · exact hg.trans (le_jump τ _)
        · exact (ofOrd_lt_ofOrd.mpr hc).le.trans ((not_lt.mp hk₂).trans (hg.trans (le_jump τ _)))
      · rw [hg'mid k₁ (not_le.mp h1) (hlt.le.trans h2n)]
        by_cases hk₁ : g k₁ < ofOrd α
        · rw [ite_eq_left hk₁]
          by_cases hk₂ : g k₂ < ofOrd α
          · rw [ite_eq_left hk₂]; exact hg
          · exact absurd (lt_of_lt_of_le hk₁ ((not_lt.mp hk₂).trans hg)) (lt_irrefl _)
        · rw [ite_eq_right hk₁]
          by_cases hk₂ : g k₂ < ofOrd α
          · rw [ite_eq_left hk₂]; exact hgc k₂ h2n hk₂
          · rw [ite_eq_right hk₂]
    · rw [hg'top k₂ (not_le.mp h2n)]; exact bot_le
  · -- self-visible
    intro k
    by_cases hk : k ≤ K
    · rw [hg'K k hk]
      by_cases hgk : g k ≤ τ
      · rw [jump_of_le hgk]; exact hgself k
      · rw [jump_of_not_le hgk, extVisibilityReplace_top]
    by_cases hkn : k ≤ n
    · rw [hg'mid k (not_le.mp hk) hkn]
      split_ifs with h
      · exact hgself k
      · rw [extVisibilityReplace_ofOrd, hcself k hkn]
    · rw [hg'top k (not_le.mp hkn), extVisibilityReplace_bot]
  · -- `σ' ⊥ = ⊥`
    simp only [σ', hσbot, jump_bot]
  · -- monotone
    intro x y hxy
    exact jump_mono τ (hσmono hxy)
  · -- clause 5
    intro a k hak i hik
    simp only [σ'] at hak ⊢
    by_cases hkK : k ≤ K
    · rw [hg'K k hkK] at hak
      by_cases hσa : σ a ≤ τ
      · -- `σ a ≤ τ`: everything stays at or below `τ`
        rw [jump_of_le hσa] at hak ⊢
        have hσag : σ a ≤ g k := by
          by_cases hgk : g k ≤ τ
          · rwa [jump_of_le hgk] at hak
          · exact hσa.trans (not_le.mp hgk).le
        rw [hσ5 a k hσag i hik]
        have hle : extVisibilityReplace (σ a) k i ≤ τ := by
          rcases ExtOrd.cases (σ a) with hb | ht | ⟨μ, hμ⟩
          · rw [hb, extVisibilityReplace_bot]; exact bot_le
          · rw [ht] at hσa; exact absurd hσa (not_le.mpr (ofOrd_lt_top _))
          · rw [hμ] at hσa ⊢
            rw [extVisibilityReplace_ofOrd, hτ, ofOrd_le_ofOrd]
            exact visibilityReplace_le_add_of_le hα (ofOrd_le_ofOrd.mp hσa) k (hik.trans hkK)
        rw [jump_of_le hle]
      · -- `σ a > τ`: the target is `⊤`, and the band mate cannot drop below `τ`
        rw [jump_of_not_le hσa] at hak ⊢
        have hgk : τ < g k := by
          by_contra hle
          rw [jump_of_le (not_lt.mp hle)] at hak
          exact hσa (le_top.trans hak |>.trans (not_lt.mp hle))
        rw [extVisibilityReplace_top]
        by_contra hne
        have hb : σ (extVisibilityReplace a k i) ≤ τ := by
          by_contra hgt
          exact hne (jump_of_not_le hgt)
        exact hσa (key a k i hkK hik hgk hb)
    · -- `k > K`: the suppressor is below `α`, where the jump is the identity
      by_cases hkn : k ≤ n
      · have hlt := hg'mid_lt k (not_le.mp hkK) hkn
        have hσ'lt : jump τ (σ a) < ofOrd α := hak.trans_lt hlt
        have hσa : σ a ≤ τ := by
          by_contra h
          rw [jump_of_not_le h] at hσ'lt
          exact absurd hσ'lt (not_lt.mpr le_top)
        rw [jump_of_le hσa] at hak hσ'lt ⊢
        have hσag : σ a ≤ g k := hak.trans (hg'mid_le k (not_le.mp hkK) hkn)
        rw [hσ5 a k hσag i hik]
        have hlt' : extVisibilityReplace (σ a) k i < ofOrd α := by
          rcases ExtOrd.cases (σ a) with hb | ht | ⟨μ, hμ⟩
          · rw [hb, extVisibilityReplace_bot]; exact bot_lt_ofOrd _
          · rw [ht] at hσ'lt; exact absurd hσ'lt (not_lt.mpr le_top)
          · rw [hμ] at hσ'lt ⊢
            rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
            exact visibilityReplace_lt_of_lt hα (ofOrd_lt_ofOrd.mp hσ'lt) k i
        rw [jump_of_le (hlt'.le.trans hατ)]
      · rw [hg'top k (not_le.mp hkn)] at hak
        have hσ'bot : jump τ (σ a) = ⊥ := le_bot_iff.mp hak
        have hσa : σ a = ⊥ := by
          by_contra h
          have := le_jump τ (σ a)
          rw [hσ'bot] at this
          exact h (le_bot_iff.mp this)
        rw [hσa, jump_bot, extVisibilityReplace_bot]
        have := hσ5 a k (by rw [hσa]; exact bot_le) i hik
        rw [hσa, extVisibilityReplace_bot] at this
        rw [this, jump_bot]
  · -- the transform equation
    intro d
    have hd := heq d
    change jump τ (q d) = min (jump τ (σ (p d))) (g' (grade d))
    by_cases hk : grade d ≤ K
    · rw [hg'K _ hk, hd, jump_min]
    · have hkn := hn d
      have hqd0 : q d < ofOrd α := hK d (not_le.mp hk)
      have hqd := hqd0
      rw [hg'mid _ (not_le.mp hk) hkn, jump_of_le (hqd0.le.trans hατ)]
      rw [hd] at hqd ⊢
      by_cases hg : g (grade d) < ofOrd α
      · rw [ite_eq_left hg]
        rcases le_total (σ (p d)) (g (grade d)) with hle | hle
        · rw [min_eq_left hle] at hqd ⊢
          rw [jump_of_le (hqd.le.trans hατ), min_eq_left hle]
        · rw [min_eq_right hle] at hqd ⊢
          rw [min_eq_right (hle.trans (le_jump τ _))]
      · rw [ite_eq_right hg]
        have hle : σ (p d) ≤ g (grade d) := by
          by_contra h'
          rw [min_eq_right (not_le.mp h').le] at hqd
          exact hg hqd
        rw [min_eq_left hle] at hqd ⊢
        have hc' : σ (p d) ≤ ofOrd c := by
          have := hqc d hqd0
          rwa [hd, min_eq_left hle] at this
        rw [jump_of_le (hqd.le.trans hατ), min_eq_left hc']

/-! ## The band map -/

namespace ExtOrd

/-- The provisional band map with active band `lam` and threshold `K`. -/
noncomputable def bandMap (α lam : Ordinal.{0}) (K : ℕ) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (α + K)
  | some (some ν) =>
      if lam + K ≤ ν then ofOrd (α + K) else if lam ≤ ν then ofOrd (α + finitePart ν) else ofOrd α

theorem bandMap_bot (α lam : Ordinal.{0}) (K : ℕ) : bandMap α lam K ⊥ = ⊥ := rfl

theorem bandMap_top (α lam : Ordinal.{0}) (K : ℕ) : bandMap α lam K ⊤ = ofOrd (α + K) := rfl

theorem bandMap_ofOrd_of_cap {α lam : Ordinal.{0}} {K : ℕ} {ν : Ordinal.{0}} (h : lam + K ≤ ν) :
    bandMap α lam K (ofOrd ν) = ofOrd (α + K) := by
  change (if lam + K ≤ ν then _ else _) = _
  rw [ite_eq_left h]

theorem bandMap_ofOrd_of_band {α lam : Ordinal.{0}} {K : ℕ} {ν : Ordinal.{0}} (h₁ : lam ≤ ν)
    (h₂ : ν < lam + K) : bandMap α lam K (ofOrd ν) = ofOrd (α + finitePart ν) := by
  change (if lam + K ≤ ν then _ else if lam ≤ ν then _ else _) = _
  rw [ite_eq_right (not_le.mpr h₂), ite_eq_left h₁]

theorem bandMap_ofOrd_of_lt {α lam : Ordinal.{0}} {K : ℕ} {ν : Ordinal.{0}} (h : ν < lam) :
    bandMap α lam K (ofOrd ν) = ofOrd α := by
  change (if lam + K ≤ ν then _ else if lam ≤ ν then _ else _) = _
  have h' : ¬ lam + K ≤ ν := not_le.mpr (h.trans_le (le_add_of_nonneg_right zero_le))
  rw [ite_eq_right h', ite_eq_right (not_le.mpr h)]

theorem le_bandMap_of_ne_bot (α lam : Ordinal.{0}) (K : ℕ) {x : ExtOrd} (hx : x ≠ ⊥) :
    ofOrd α ≤ bandMap α lam K x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd rfl hx
  · rw [bandMap_top]; exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
  · by_cases h1 : lam + K ≤ ν
    · rw [bandMap_ofOrd_of_cap h1]; exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
    · by_cases h2 : lam ≤ ν
      · rw [bandMap_ofOrd_of_band h2 (not_le.mp h1)]
        exact ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
      · rw [bandMap_ofOrd_of_lt (not_le.mp h2)]

theorem bandMap_le {α lam : Ordinal.{0}} (hlam : limitPart lam = lam) (K : ℕ) (x : ExtOrd) :
    bandMap α lam K x ≤ ofOrd (α + K) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · rw [bandMap_bot]; exact bot_le
  · rw [bandMap_top]
  · by_cases h1 : lam + K ≤ ν
    · rw [bandMap_ofOrd_of_cap h1]
    · by_cases h2 : lam ≤ ν
      · rw [bandMap_ofOrd_of_band h2 (not_le.mp h1), ofOrd_le_ofOrd]
        refine add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr ?_)
        -- `ν = lam + fp ν < lam + K`
        have hlp : limitPart ν = lam := by
          have := limitPart_eq_of_le_of_lt (μ := lam) (z := ν) (by rwa [hlam])
            (by rw [hlam]; exact not_le.mp h1)
          rwa [hlam] at this
        have hν : ν = lam + (finitePart ν : Ordinal.{0}) := by
          rw [← hlp]; exact (decomposition ν).symm
        rw [hν] at h1
        by_contra hK
        exact h1 (add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr (not_le.mp hK).le))
      · rw [bandMap_ofOrd_of_lt (not_le.mp h2), ofOrd_le_ofOrd]
        exact le_add_of_nonneg_right zero_le

/-- The band map is monotone on `[lam, ⊤]`. -/
theorem bandMap_mono_of_le {α lam : Ordinal.{0}} (hlam : limitPart lam = lam) (K : ℕ)
    {x y : ExtOrd} (hx : ofOrd lam ≤ x) (hxy : x ≤ y) :
    bandMap α lam K x ≤ bandMap α lam K y := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_ofOrd _))
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨ν', rfl⟩
    · exact absurd hxy (not_le.mpr (bot_lt_ofOrd _))
    · rw [bandMap_top]; exact bandMap_le hlam K _
    · have hνν' : ν ≤ ν' := ofOrd_le_ofOrd.mp hxy
      have hlν : lam ≤ ν := ofOrd_le_ofOrd.mp hx
      by_cases h1 : lam + K ≤ ν
      · rw [bandMap_ofOrd_of_cap h1, bandMap_ofOrd_of_cap (h1.trans hνν')]
      · rw [bandMap_ofOrd_of_band hlν (not_le.mp h1)]
        by_cases h1' : lam + K ≤ ν'
        · rw [bandMap_ofOrd_of_cap h1']
          have := bandMap_le (α := α) hlam K (ofOrd ν)
          rwa [bandMap_ofOrd_of_band hlν (not_le.mp h1)] at this
        · rw [bandMap_ofOrd_of_band (hlν.trans hνν') (not_le.mp h1'), ofOrd_le_ofOrd]
          -- same limit part `lam`, so finite parts compare
          have hlp : limitPart ν = lam := by
            have := limitPart_eq_of_le_of_lt (μ := lam) (z := ν) (by rwa [hlam])
              (by rw [hlam]; exact not_le.mp h1)
            rwa [hlam] at this
          have hlp' : limitPart ν' = lam := by
            have h₁ : limitPart lam ≤ ν' := by rw [hlam]; exact hlν.trans hνν'
            have h₂ : ν' < limitPart lam + K := by rw [hlam]; exact not_le.mp h1'
            have := limitPart_eq_of_le_of_lt (μ := lam) (z := ν') h₁ h₂
            rwa [hlam] at this
          have hfp : finitePart ν ≤ finitePart ν' := finitePart_le_of_le (hlp.trans hlp'.symm) hνν'
          exact add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr hfp)

end ExtOrd

/-! ### Multiples of `ω` -/

namespace Value

/-- `finitePart (μ + i) = i` for a multiple of `ω`. -/
theorem finitePart_limitPart_add_nat' {μ : Ordinal.{0}} (hμ : limitPart μ = μ) (i : ℕ) :
    finitePart (μ + i) = i := by
  have := finitePart_limitPart_add_nat μ i
  rwa [hμ] at this

/-- `limitPart (μ + i) = μ` for a multiple of `ω`. -/
theorem limitPart_add_nat_of_limitPart_eq {μ : Ordinal.{0}} (hμ : limitPart μ = μ) (i : ℕ) :
    limitPart (μ + i) = μ := by
  have := limitPart_limitPart_add_nat μ i
  rwa [hμ] at this

/-- A multiple of `ω` strictly below a limit part sits a whole `ω` below it. -/
theorem add_omega0_le_limitPart_of_lt {μ ν : Ordinal.{0}} (hμ : limitPart μ = μ)
    (h : μ < limitPart ν) : μ + Ordinal.omega0 ≤ limitPart ν := by
  rw [← hμ] at h ⊢
  unfold limitPart at h ⊢
  have hq : μ / Ordinal.omega0 < ν / Ordinal.omega0 :=
    (mul_lt_mul_iff_right₀ Ordinal.omega0_pos).mp h
  rw [← Ordinal.mul_succ]
  exact mul_le_mul_right (Order.succ_le_of_lt hq) _

/-- Band replacement below a multiple-of-`ω` bound stays below it. -/
theorem visibilityReplace_lt_of_lt_of_limitPart_eq {μ ν : Ordinal.{0}} (hμ : limitPart μ = μ)
    (hν : ν < μ) (k i : ℕ) : visibilityReplace ν k i < μ := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · have hlt : limitPart ν < μ := (limitPart_le ν).trans_lt hν
    have := add_omega0_le_limitPart_of_lt (μ := limitPart ν) (ν := μ) (limitPart_limitPart ν)
      (by rwa [hμ])
    rw [hμ] at this
    exact lt_of_lt_of_le ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 i)) this
  · exact hν

/-- Band replacement with `i ≤ K` below `μ + K` (`μ` a multiple of `ω`) stays below `μ + K`. -/
theorem visibilityReplace_le_add_of_le_of_limitPart_eq {μ ν : Ordinal.{0}}
    (hμ : limitPart μ = μ) {K i : ℕ} (hν : ν ≤ μ + K) (k : ℕ) (hi : i ≤ K) :
    visibilityReplace ν k i ≤ μ + K := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · have hlp : limitPart ν ≤ μ := by
      have := limitPart_mono hν
      rwa [limitPart_add_nat_of_limitPart_eq hμ] at this
    exact add_le_add hlp ((Nat.cast_le (α := Ordinal.{0})).mpr hi)
  · exact hν

/-- Band replacement at threshold `k ≤ K` with `i ≤ k` of a value above `μ + K` (`μ` a
multiple of `ω`) stays at or above `μ + K`. -/
theorem le_visibilityReplace_of_lt_of_limitPart_eq {μ ν : Ordinal.{0}} (hμ : limitPart μ = μ)
    {K k i : ℕ} (hν : μ + K < ν) (hk : k ≤ K) (_hi : i ≤ k) :
    μ + K ≤ visibilityReplace ν k i := by
  unfold visibilityReplace ordinalReplace
  split_ifs with h
  · -- `limitPart ν ≠ μ`, else `ν = μ + fp ν` with `fp ν < k ≤ K`
    have hne : limitPart ν ≠ μ := by
      intro heq
      have hdec := decomposition ν
      rw [heq] at hdec
      rw [← hdec] at hν
      have : (K : Ordinal.{0}) < finitePart ν := (add_lt_add_iff_left _).mp hν
      have : K < finitePart ν := by exact_mod_cast this
      omega
    have hlt : μ < limitPart ν := by
      rcases lt_or_ge μ (limitPart ν) with h' | h'
      · exact h'
      · exfalso
        have h1 : limitPart ν ≤ μ := h'
        have h2 : μ ≤ limitPart ν := by
          have := limitPart_mono hν.le
          rwa [limitPart_add_nat_of_limitPart_eq hμ] at this
        exact hne (le_antisymm h1 h2)
    calc μ + (K : Ordinal.{0}) ≤ μ + Ordinal.omega0 :=
          add_le_add (le_refl _) (Ordinal.natCast_lt_omega0 K).le
      _ ≤ limitPart ν := add_omega0_le_limitPart_of_lt hμ hlt
      _ ≤ limitPart ν + i := le_add_of_nonneg_right zero_le
  · exact hν.le

end Value

namespace ExtOrd

/-- The band map commutes with band replacement at thresholds `≤ K` on `[lam, ⊤]`. -/
theorem bandMap_extVisibilityReplace {α lam : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (hlam : limitPart lam = lam) {K k i : ℕ} (hk : k ≤ K) (hi : i ≤ k) {x : ExtOrd}
    (hx : ofOrd lam ≤ x) :
    bandMap α lam K (extVisibilityReplace x k i) =
      extVisibilityReplace (bandMap α lam K x) k i := by
  have hfpK : ¬ finitePart (α + K) < k := by
    rw [finitePart_succLimit_add_nat hα]; exact not_lt.mpr hk
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_ofOrd _))
  · rw [extVisibilityReplace_top, bandMap_top, extVisibilityReplace_ofOrd,
      visibilityReplace_of_not_lt hfpK]
  · have hlν : lam ≤ ν := ofOrd_le_ofOrd.mp hx
    rw [extVisibilityReplace_ofOrd]
    by_cases hcap : lam + K ≤ ν
    · rw [bandMap_ofOrd_of_cap hcap, extVisibilityReplace_ofOrd, visibilityReplace_of_not_lt hfpK]
      rcases hcap.lt_or_eq with hlt | heq
      · exact bandMap_ofOrd_of_cap (le_visibilityReplace_of_lt_of_limitPart_eq hlam hlt hk hi)
      · -- `ν = lam + K`: finite part `K ≥ k`, no replacement
        have hnl : ¬ finitePart (lam + K) < k := by
          rw [finitePart_limitPart_add_nat' hlam]; exact not_lt.mpr hk
        rw [← heq, visibilityReplace_of_not_lt hnl]
        exact bandMap_ofOrd_of_cap le_rfl
    · have hband := not_le.mp hcap
      rw [bandMap_ofOrd_of_band hlν hband, extVisibilityReplace_ofOrd]
      have hlp : limitPart ν = lam := by
        have := limitPart_eq_of_le_of_lt (μ := lam) (z := ν) (by rwa [hlam]) (by rwa [hlam])
        rwa [hlam] at this
      have hfpν : finitePart ν < K := by
        have hdec := decomposition ν
        rw [hlp] at hdec
        rw [← hdec] at hband
        exact_mod_cast (add_lt_add_iff_left _).mp hband
      by_cases hfp : finitePart ν < k
      · rw [visibilityReplace_of_finitePart_lt hfp, hlp,
          visibilityReplace_of_finitePart_lt (by rw [finitePart_succLimit_add_nat hα]; exact hfp),
          limitPart_succLimit_add_nat hα]
        rcases lt_or_eq_of_le (hi.trans hk) with hiK | hiK
        · rw [bandMap_ofOrd_of_band (le_add_of_nonneg_right zero_le)
            ((add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hiK)), finitePart_limitPart_add_nat' hlam]
        · rw [hiK, bandMap_ofOrd_of_cap le_rfl]
      · rw [visibilityReplace_of_not_lt hfp, visibilityReplace_of_not_lt
          (by rw [finitePart_succLimit_add_nat hα]; exact hfp)]
        exact bandMap_ofOrd_of_band hlν hband

end ExtOrd

/-! ### The gate: post-composition with the band map -/

open Value ExtOrd in
/-- Under a multiple-of-`ω` bound `c = μ + K'` with `K ≤ K'`, band replacement at thresholds
`≤ K` commutes with capping at `c`. -/
theorem min_extVisibilityReplace_cap {μ : Ordinal.{0}} (hμ : limitPart μ = μ) {K K' k i : ℕ}
    (hKK' : K ≤ K') (hk : k ≤ K) (hi : i ≤ k) (x : ExtOrd) (hx : x ≠ ⊤) :
    min (extVisibilityReplace x k i) (ofOrd (μ + K')) =
      extVisibilityReplace (min x (ofOrd (μ + K'))) k i := by
  have hfp : ¬ finitePart (μ + K') < k := by
    rw [finitePart_limitPart_add_nat' hμ]; exact not_lt.mpr (hk.trans hKK')
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · simp only [extVisibilityReplace_bot, min_eq_left bot_le]
  · exact absurd rfl hx
  · rw [extVisibilityReplace_ofOrd]
    rcases le_or_gt ν (μ + K') with hle | hlt
    · have h1 : visibilityReplace ν k i ≤ μ + K' :=
        visibilityReplace_le_add_of_le_of_limitPart_eq hμ hle k ((hi.trans hk).trans hKK')
      rw [min_eq_left (ofOrd_le_ofOrd.mpr h1), min_eq_left (ofOrd_le_ofOrd.mpr hle),
        extVisibilityReplace_ofOrd]
    · have h1 : μ + K' ≤ visibilityReplace ν k i :=
        le_visibilityReplace_of_lt_of_limitPart_eq hμ hlt (hk.trans hKK') hi
      rw [min_eq_right (ofOrd_le_ofOrd.mpr h1), min_eq_right (ofOrd_le_ofOrd.mpr hlt.le),
        extVisibilityReplace_ofOrd, visibilityReplace_of_not_lt hfp]

open Value ExtOrd Transform in
/-- **Band-map composition**: if `⟨g, σ⟩ : p ⇒ q` on a finite cell family with all grades
`≤ K` and `g = ⊤` up to `K`, and `q'` keeps every value of `q` below `α` while replacing every
`⊤` value by the band map of its row (a row `≥ lam`), then `p ⇒ q'`. -/
theorem TransformsTo.comp_bandMap {D : Type*} [Finite D] {grade : D → ℕ} {p q q' : D → ExtOrd}
    (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd)
    (hganti : ∀ n m : ℕ, n < m → g m ≤ g n)
    (hgself : ∀ n : ℕ, g n = extVisibilityReplace (g n) n n)
    (hσbot : σ ⊥ = ⊥) (hσmono : Monotone σ)
    (hσ5 : ∀ (a : ExtOrd) (k : ℕ), σ a ≤ g k → ∀ i : ℕ, i ≤ k →
      σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i)
    (heq : ∀ d, q d = min (σ (p d)) (g (grade d)))
    {α lam : Ordinal.{0}} (hα : Order.IsSuccLimit α) (hlam : limitPart lam = lam) (K : ℕ)
    (hgr : ∀ d, grade d ≤ K) (hgK : ∀ k, k ≤ K → g k = ⊤)
    (hbound : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (hlow : ∀ d, q d < ofOrd α → q' d = q d)
    (htop : ∀ d, q d = ⊤ → ofOrd lam ≤ p d ∧ q' d = bandMap α lam K (p d)) :
    TransformsTo grade p q' := by
  classical
  have := Fintype.ofFinite D
  have hα0 : (0 : Ordinal.{0}) < α := hα.pos
  have hαlam : ∀ x : ExtOrd, x ≠ ⊥ → ofOrd α ≤ bandMap α lam K x :=
    fun x hx => le_bandMap_of_ne_bot α lam K hx
  -- the sub-`α` bound `c = μ + K'`
  let S : Ordinal.{0} :=
    (Finset.univ.sup fun d => if q d < ofOrd α then ordOrZero (q d) else 0) ⊔
      (Finset.univ.sup fun d => if σ (p d) < ofOrd α then ordOrZero (σ (p d)) else 0)
  have hS : S < α := by
    refine sup_lt_iff.mpr ⟨?_, ?_⟩
    · rw [Finset.sup_lt_iff hα0]
      intro d _
      split_ifs with hd
      · rcases ExtOrd.cases (q d) with hb | ht | ⟨ν, hν⟩
        · rw [hb, ordOrZero_bot]; exact hα0
        · rw [ht] at hd; exact absurd hd (not_lt.mpr le_top)
        · rw [hν, ordOrZero_ofOrd]; rw [hν] at hd; exact ofOrd_lt_ofOrd.mp hd
      · exact hα0
    · rw [Finset.sup_lt_iff hα0]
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
  let c : Ordinal.{0} := μ + K'
  have hc : c < α := by
    calc μ + (K' : Ordinal.{0}) < μ + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ ≤ α := add_omega0_le_of_lt_isSuccLimit hα ((limitPart_le S).trans_lt hS)
  have hcα : ofOrd c < ofOrd α := ofOrd_lt_ofOrd.mpr hc
  have hfpc : finitePart c = K' := finitePart_limitPart_add_nat' hμ K'
  have hcself : ∀ k, k ≤ K → extVisibilityReplace (ofOrd c) k k = ofOrd c := fun k hk => by
    have hkc : k ≤ finitePart c := by rw [hfpc]; exact hk.trans hKK'
    rw [extVisibilityReplace_ofOrd, (visibilityReplace_self_iff c k).mpr hkc]
  have hcrep : ∀ k i, k ≤ K → i ≤ k → extVisibilityReplace (ofOrd c) k i = ofOrd c := by
    intro k i hk _
    have hnl : ¬ finitePart c < k := by rw [hfpc]; exact not_lt.mpr (hk.trans hKK')
    rw [extVisibilityReplace_ofOrd, visibilityReplace_of_not_lt hnl]
  have hSc : S ≤ c := by
    calc S = limitPart S + (finitePart S : Ordinal.{0}) := (decomposition S).symm
      _ ≤ c := add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr (le_max_right _ _))
  have hval : ∀ x : ExtOrd, x < ofOrd α → ordOrZero x ≤ S → x ≤ ofOrd c := by
    intro x hx hxS
    rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
    · exact bot_le
    · exact absurd hx (not_lt.mpr le_top)
    · rw [ordOrZero_ofOrd] at hxS
      rw [ofOrd_le_ofOrd]
      exact hxS.trans hSc
  have hqc : ∀ d, q d < ofOrd α → q d ≤ ofOrd c := fun d hd => by
    refine hval _ hd (le_trans ?_ le_sup_left)
    have := Finset.le_sup (f := fun d => if q d < ofOrd α then ordOrZero (q d) else 0)
      (Finset.mem_univ d)
    rwa [ite_eq_left hd] at this
  have hσc : ∀ d, σ (p d) < ofOrd α → σ (p d) ≤ ofOrd c := fun d hd => by
    refine hval _ hd (le_trans ?_ le_sup_right)
    have := Finset.le_sup (f := fun d => if σ (p d) < ofOrd α then ordOrZero (σ (p d)) else 0)
      (Finset.mem_univ d)
    rwa [ite_eq_left hd] at this
  -- region closure
  have hlowreg : ∀ (a : ExtOrd) (k i : ℕ), k ≤ K → i ≤ k → σ a < ofOrd α →
      σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i ∧
        σ (extVisibilityReplace a k i) < ofOrd α := by
    intro a k i hk hi ha
    have h5 := hσ5 a k (by rw [hgK k hk]; exact le_top) i hi
    refine ⟨h5, ?_⟩
    rw [h5]
    rcases ExtOrd.cases (σ a) with hb | ht | ⟨ν, hν⟩
    · rw [hb, extVisibilityReplace_bot]; exact bot_lt_ofOrd _
    · rw [ht] at ha; exact absurd ha (not_lt.mpr le_top)
    · rw [hν] at ha ⊢
      rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
      exact visibilityReplace_lt_of_lt hα (ofOrd_lt_ofOrd.mp ha) k i
  have hhighreg : ∀ (a : ExtOrd) (k i : ℕ), k ≤ K → i ≤ k → ¬ σ a < ofOrd α →
      ¬ σ (extVisibilityReplace a k i) < ofOrd α := by
    intro a k i hk hi ha
    have h5 := hσ5 a k (by rw [hgK k hk]; exact le_top) i hi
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
    if σ a < ofOrd α then min (σ a) (ofOrd c)
    else if a < ofOrd lam then ofOrd c else bandMap α lam K a
  let g' : ℕ → ExtOrd := fun k => if k ≤ K then g k else ⊥
  have hσ'low : ∀ a, σ a < ofOrd α → σ' a = min (σ a) (ofOrd c) := fun a ha => by
    change (if σ a < ofOrd α then _ else _) = _
    rw [ite_eq_left ha]
  have hσ'free : ∀ a, ¬ σ a < ofOrd α → a < ofOrd lam → σ' a = ofOrd c := fun a ha hl => by
    change (if σ a < ofOrd α then _ else if a < ofOrd lam then _ else _) = _
    rw [ite_eq_right ha, ite_eq_left hl]
  have hσ'band : ∀ a, ¬ σ a < ofOrd α → ¬ a < ofOrd lam → σ' a = bandMap α lam K a :=
    fun a ha hl => by
      change (if σ a < ofOrd α then _ else if a < ofOrd lam then _ else _) = _
      rw [ite_eq_right ha, ite_eq_right hl]
  have hσ'high_ge : ∀ a, ¬ σ a < ofOrd α → ofOrd c ≤ σ' a := fun a ha => by
    by_cases hl : a < ofOrd lam
    · rw [hσ'free a ha hl]
    · rw [hσ'band a ha hl]; exact hcα.le.trans (hαlam a (hne_bot a ha))
  have hσ'low_le : ∀ a, σ a < ofOrd α → σ' a ≤ ofOrd c := fun a ha => by
    rw [hσ'low a ha]; exact min_le_right _ _
  have hg'K : ∀ k, k ≤ K → g' k = g k := fun k hk => by
    change (if k ≤ K then _ else _) = _; rw [ite_eq_left hk]
  have hg'top : ∀ k, K < k → g' k = ⊥ := fun k hk => by
    change (if k ≤ K then _ else _) = _; rw [ite_eq_right (not_le.mpr hk)]
  refine ⟨g', σ', ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- antitone
    intro k₁ k₂ hlt
    by_cases h2 : k₂ ≤ K
    · rw [hg'K k₁ (hlt.le.trans h2), hg'K k₂ h2]; exact hganti k₁ k₂ hlt
    · rw [hg'top k₂ (not_le.mp h2)]; exact bot_le
  · -- self-visible
    intro k
    by_cases hk : k ≤ K
    · rw [hg'K k hk]; exact hgself k
    · rw [hg'top k (not_le.mp hk), extVisibilityReplace_bot]
  · -- `σ' ⊥ = ⊥`
    rw [hσ'low ⊥ (by rw [hσbot]; exact bot_lt_ofOrd _), hσbot, min_eq_left bot_le]
  · -- monotone
    intro a b hab
    by_cases ha : σ a < ofOrd α
    · by_cases hb : σ b < ofOrd α
      · rw [hσ'low a ha, hσ'low b hb]; exact min_le_min_right _ (hσmono hab)
      · exact (hσ'low_le a ha).trans (hσ'high_ge b hb)
    · have hb : ¬ σ b < ofOrd α := fun hb => ha (lt_of_le_of_lt (hσmono hab) hb)
      by_cases hla : a < ofOrd lam
      · rw [hσ'free a ha hla]; exact hσ'high_ge b hb
      · have hlb : ¬ b < ofOrd lam := fun hlb => hla (lt_of_le_of_lt hab hlb)
        rw [hσ'band a ha hla, hσ'band b hb hlb]
        exact bandMap_mono_of_le hlam K (not_lt.mp hla) hab
  · -- clause 5
    intro a k hak i hik
    by_cases hk : k ≤ K
    · rw [hg'K k hk] at hak
      by_cases ha : σ a < ofOrd α
      · obtain ⟨h5, hlt⟩ := hlowreg a k i hk hik ha
        rw [hσ'low _ hlt, hσ'low a ha, h5]
        exact min_extVisibilityReplace_cap hμ hKK' hk hik (σ a) ha.ne_top
      · have hhi := hhighreg a k i hk hik ha
        by_cases hla : a < ofOrd lam
        · have hla' : extVisibilityReplace a k i < ofOrd lam := by
            rcases ExtOrd.cases a with rfl | rfl | ⟨ν, rfl⟩
            · exact absurd rfl (hne_bot _ ha)
            · exact absurd hla (not_lt.mpr le_top)
            · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
              exact visibilityReplace_lt_of_lt_of_limitPart_eq hlam (ofOrd_lt_ofOrd.mp hla) k i
          rw [hσ'free _ hhi hla', hσ'free a ha hla, hcrep k i hk hik]
        · have hla' : ¬ extVisibilityReplace a k i < ofOrd lam := by
            rcases ExtOrd.cases a with rfl | rfl | ⟨ν, rfl⟩
            · exact absurd rfl (hne_bot _ ha)
            · rw [extVisibilityReplace_top]; exact not_lt.mpr le_top
            · rw [extVisibilityReplace_ofOrd]
              intro hlt
              apply hla
              rw [ofOrd_lt_ofOrd] at hlt ⊢
              have hlν : lam ≤ ν := not_lt.mp (fun h => hla (ofOrd_lt_ofOrd.mpr h))
              unfold visibilityReplace ordinalReplace at hlt
              split_ifs at hlt with h
              · have : lam ≤ limitPart ν := by
                  have := limitPart_mono hlν; rwa [hlam] at this
                exact absurd (this.trans (le_add_of_nonneg_right zero_le)) (not_le.mpr hlt)
              · exact absurd hlν (not_le.mpr hlt)
          rw [hσ'band _ hhi hla', hσ'band a ha hla]
          exact bandMap_extVisibilityReplace hα hlam hk hik (not_lt.mp hla)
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
        have := lt_min h1 (bot_lt_ofOrd c)
        rw [hσ'a] at this
        exact lt_irrefl _ this
      have h5 := hσ5 a k (by rw [hσab]; exact bot_le) i hik
      rw [hσab, extVisibilityReplace_bot] at h5
      rw [hσ'low _ (by rw [h5]; exact bot_lt_ofOrd _), h5, min_eq_left bot_le,
        hσ'low a ha, hσab, min_eq_left bot_le, extVisibilityReplace_bot]
  · -- the transform equation
    intro d
    have hk := hgr d
    rw [hg'K _ hk]
    rcases hbound d with hd | hd
    · rw [hlow d hd, heq d]
      by_cases hσ : σ (p d) < ofOrd α
      · rw [hσ'low _ hσ, min_eq_left (hσc d hσ)]
      · have hq : min (σ (p d)) (g (grade d)) = g (grade d) := by
          rcases le_total (σ (p d)) (g (grade d)) with hle | hle
          · rw [heq d, min_eq_left hle] at hd
            exact absurd hd hσ
          · exact min_eq_right hle
        have hgc : g (grade d) ≤ ofOrd c := by
          have := hqc d hd
          rwa [heq d, hq] at this
        rw [hq, min_eq_right (hgc.trans (hσ'high_ge _ hσ))]
    · obtain ⟨hlp, hq'⟩ := htop d hd
      rw [hq']
      have hσtop : σ (p d) = ⊤ := by
        have := heq d
        rw [hd] at this
        exact top_le_iff.mp (this.le.trans (min_le_left _ _))
      have hgtop : g (grade d) = ⊤ := by
        have := heq d
        rw [hd] at this
        exact top_le_iff.mp (this.le.trans (min_le_right _ _))
      have hσ : ¬ σ (p d) < ofOrd α := by rw [hσtop]; exact not_lt.mpr le_top
      rw [hσ'band _ hσ (not_lt.mpr hlp), hgtop, min_top_right]

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.ProvisionalBandBridge
section _Consolidated_009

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

end _Consolidated_009

-- Source: VaughtConjecture.Knight.ProvisionalLocality
section _Consolidated_010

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

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ProvisionalLift
section _Consolidated_011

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

end _Consolidated_011

-- Source: VaughtConjecture.Knight.ProvisionalLeastLift
section _Consolidated_012

/-! # The provisional vector is the least lawful lift

Finite band readback identifies every competing value below the reduct's top-grade
threshold. Above that threshold the provisional bound gives leastness. The minimum
is attained simultaneously by the lawful provisional lift on the unchanged scheme.

These are finite-type statements, with no model or receiving hypothesis. The finite
supplier excludes the `ExpansionUniqueness` and `ProvisionalRatchet` import
cones. Model definitions remain upstream through `Terminal`. No closure under
pointwise minima is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.StageType

open TypeTower Value ExtOrd
open CellScheme.restrictFace (toCell)

variable {α β : Ordinal.{0}} {n : ℕ}

/-- Every label of a higher type equals its reduct's provisional value, or is at
least the reduct's top-grade threshold. The higher stage need only be above `α`. -/
theorem label_eq_provisional_or_threshold_le (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (q : S β n) (d : Cell q.scheme.scheme) :
    q.label d = (reduceType hα hαβ q).someProvisionalValue d ∨
      ofOrd (α + (reduceType hα hαβ q).topGrade) ≤ q.label d := by
  let p := reduceType hα hαβ q
  by_cases htop : p.label d = ⊤
  · by_cases hlarge : ofOrd (α + p.topGrade) ≤ q.label d
    · exact Or.inr hlarge
    · have hge : ofOrd α ≤ q.label d := truncExt_eq_top_iff.mp htop
      have hlt : q.label d < ofOrd (α + Ordinal.omega0) :=
        (lt_of_not_ge hlarge).trans (ofOrd_lt_ofOrd.mpr
          ((add_lt_add_iff_left α).mpr (Ordinal.natCast_lt_omega0 p.topGrade)))
      obtain ⟨i, hi⟩ := exists_nat_of_mem_band hge hlt
      have hiK : i < p.topGrade := by
        have h := lt_of_not_ge hlarge
        rw [hi, ofOrd_lt_ofOrd, add_lt_add_iff_left] at h
        exact_mod_cast h
      left
      exact hi.trans (isProvisionalValue_iff.mp
        (isProvisionalValue_band_of_expansion hα hαβ d hi hiK))
  · have hlt : q.label d < ofOrd α := lt_of_not_ge
      (fun h => htop (truncExt_eq_top_of_ge h))
    left
    rw [someProvisionalValue_of_ne_top htop]
    exact (truncExt_id_of_lt hlt).symm

/-- The provisional value is a lower bound for every lawful higher lift of its
literal reduct, coordinate by coordinate in the common scalar value space. -/
theorem provisional_reduct_le_label (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (q : S β n) (d : Cell q.scheme.scheme) :
    (reduceType hα hαβ q).someProvisionalValue d ≤ q.label d := by
  rcases label_eq_provisional_or_threshold_le hα hαβ q d with h | h
  · exact h.ge
  · exact (someProvisionalValue_le _ _).trans h

/-- Fixed-scheme form: every lawful bounded vector reducing to `p` dominates its
provisional vector. Rows and cells are literally those of `p`. -/
theorem provisional_le_of_lawful_lift (p : S α n) (hα : Order.IsSuccLimit α)
    (hαβ : α ≤ β) (v : Cell p.scheme.scheme → ExtOrd)
    (hbound : ∀ d, v d < ofOrd β ∨ v d = ⊤)
    (hlawful : RespectsSemantics p.scheme.rows v)
    (hreduce : ∀ d, truncExt α (v d) = p.label d) :
    ∀ d, p.someProvisionalValue d ≤ v d := by
  let q : S β n := ⟨p.scheme, v, hbound, hlawful⟩
  have hred : reduceType hα hαβ q = p :=
    StageType.ext rfl (heq_of_eq (funext hreduce))
  have he : (reduceType hα hαβ q).someProvisionalValue = p.someProvisionalValue :=
    eq_of_heq (congr_arg_heq (fun t : S α n => t.someProvisionalValue) hred)
  intro d
  simpa only [he] using provisional_reduct_le_label hα hαβ q d

/-- Fixed-scheme fibre gap: a competing label can change only by reaching the
old top-grade threshold. This makes no assertion about arbitrary pointwise minima. -/
theorem eq_provisional_or_threshold_le_of_lawful_lift (p : S α n)
    (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (v : Cell p.scheme.scheme → ExtOrd)
    (hbound : ∀ d, v d < ofOrd β ∨ v d = ⊤)
    (hlawful : RespectsSemantics p.scheme.rows v)
    (hreduce : ∀ d, truncExt α (v d) = p.label d) (d : Cell p.scheme.scheme) :
    v d = p.someProvisionalValue d ∨ ofOrd (α + p.topGrade) ≤ v d := by
  let q : S β n := ⟨p.scheme, v, hbound, hlawful⟩
  have hred : reduceType hα hαβ q = p :=
    StageType.ext rfl (heq_of_eq (funext hreduce))
  have he : (reduceType hα hαβ q).someProvisionalValue = p.someProvisionalValue :=
    eq_of_heq (congr_arg_heq (fun t : S α n => t.someProvisionalValue) hred)
  simpa only [he, hred] using label_eq_provisional_or_threshold_le hα hαβ q d

/-- The minimum in the next-band reduction fibre is attained by one lawful
vector simultaneously at all coordinates, including for empty schemes. -/
theorem isLeast_provisional_lift (p : S α n) (hα : Order.IsSuccLimit α) :
    IsLeast {v : Cell p.scheme.scheme → ExtOrd |
      (∀ d, v d < ofOrd (α + Ordinal.omega0) ∨ v d = ⊤) ∧
      RespectsSemantics p.scheme.rows v ∧
      ∀ d, truncExt α (v d) = p.label d} p.someProvisionalValue := by
  refine ⟨⟨fun d => Or.inl (p.someProvisionalValue_lt_add_omega d),
    p.provisionalLift_respects hα, p.truncExt_someProvisionalValue⟩, ?_⟩
  rintro v ⟨hb, hl, hr⟩
  exact provisional_le_of_lawful_lift p hα (le_add_of_nonneg_right zero_le) v hb hl hr

/-- The same least vector lies in every higher-stage fibre containing the whole
next band. Increasing the ambient stage does not change this finite minimum. -/
theorem isLeast_provisional_lift_at (p : S α n) (hα : Order.IsSuccLimit α)
    (hstage : α + Ordinal.omega0 ≤ β) :
    IsLeast {v : Cell p.scheme.scheme → ExtOrd |
      (∀ d, v d < ofOrd β ∨ v d = ⊤) ∧
      RespectsSemantics p.scheme.rows v ∧
      ∀ d, truncExt α (v d) = p.label d} p.someProvisionalValue := by
  refine ⟨⟨fun d => Or.inl ((p.someProvisionalValue_lt_add_omega d).trans_le
    (ofOrd_le_ofOrd.mpr hstage)), p.provisionalLift_respects hα,
    p.truncExt_someProvisionalValue⟩, ?_⟩
  rintro v ⟨hb, hl, hr⟩
  exact provisional_le_of_lawful_lift p hα
    ((le_add_of_nonneg_right zero_le).trans hstage) v hb hl hr

/-- A universal lower bound over next-band lawful lifts is exactly a lower bound
on the single provisional vector. The reverse test uses that same vector at all
coordinates, not separately selected minimizing lifts. -/
theorem forall_lawful_lifts_le_iff (p : S α n) (hα : Order.IsSuccLimit α)
    (d : Cell p.scheme.scheme) (x : ExtOrd) :
    (∀ v : Cell p.scheme.scheme → ExtOrd,
      (∀ e, v e < ofOrd (α + Ordinal.omega0) ∨ v e = ⊤) →
      RespectsSemantics p.scheme.rows v →
      (∀ e, truncExt α (v e) = p.label e) → x ≤ v d) ↔
      x ≤ p.someProvisionalValue d := by
  constructor
  · intro h
    exact h p.someProvisionalValue
      (fun e => Or.inl (p.someProvisionalValue_lt_add_omega e))
      (p.provisionalLift_respects hα) p.truncExt_someProvisionalValue
  · intro h v hb hl hr
    exact h.trans (provisional_le_of_lawful_lift p hα
      (le_add_of_nonneg_right zero_le) v hb hl hr d)

/-- Universal thresholds at any ambient stage containing the next band are
tested on the same attained finite minimum. -/
theorem forall_lawful_lifts_le_iff_at (p : S α n) (hα : Order.IsSuccLimit α)
    (hstage : α + Ordinal.omega0 ≤ β) (d : Cell p.scheme.scheme) (x : ExtOrd) :
    (∀ v : Cell p.scheme.scheme → ExtOrd,
      (∀ e, v e < ofOrd β ∨ v e = ⊤) →
      RespectsSemantics p.scheme.rows v →
      (∀ e, truncExt α (v e) = p.label e) → x ≤ v d) ↔
      x ≤ p.someProvisionalValue d := by
  have hleast := isLeast_provisional_lift_at p hα hstage
  exact ⟨fun h => h _ hleast.1.1 hleast.1.2.1 hleast.1.2.2,
    fun h v hb hl hr => h.trans (hleast.2 ⟨hb, hl, hr⟩ d)⟩

/-- Restricting a larger provisional lift gives a lawful lift of the face.
Leastness therefore proves provisional monotonicity without invoking the
existing ratchet theorem. Equality of the two provisional vectors is not asserted. -/
theorem provisional_le_restrict_of_least {m : ℕ} (q : S α n)
    (hα : Order.IsSuccLimit α) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ q.scheme.scheme.plan) :
    ∀ d : Cell (q.scheme.scheme.restrictFace f hr),
      (q.restrictFace f hr).someProvisionalValue d ≤
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) := by
  apply provisional_le_of_lawful_lift (q.restrictFace f hr) hα
    (β := α + Ordinal.omega0) (le_add_of_nonneg_right zero_le)
  · intro d
    exact Or.inl (q.someProvisionalValue_lt_add_omega _)
  · exact ((q.provisionalLift hα).restrictFace f hr).respects
  · intro d
    exact q.truncExt_someProvisionalValue _

/-- The strong restriction ratchet follows by applying the fibre gap to the
restriction of the larger lawful provisional lift. -/
theorem provisional_restrict_gap_of_least {m : ℕ} (q : S α n)
    (hα : Order.IsSuccLimit α) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ q.scheme.scheme.plan)
    (d : Cell (q.scheme.scheme.restrictFace f hr)) :
    (q.restrictFace f hr).someProvisionalValue d =
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) ∨
      ofOrd (α + (q.restrictFace f hr).topGrade) ≤
        q.someProvisionalValue (toCell q.scheme.scheme f hr d) := by
  have h := eq_provisional_or_threshold_le_of_lawful_lift (q.restrictFace f hr) hα
    (β := α + Ordinal.omega0) (le_add_of_nonneg_right zero_le)
    (fun e => q.someProvisionalValue (toCell q.scheme.scheme f hr e))
    (fun e => Or.inl (q.someProvisionalValue_lt_add_omega _))
    ((q.provisionalLift hα).restrictFace f hr).respects
    (fun e => q.truncExt_someProvisionalValue _) d
  exact h.imp Eq.symm id

/-- Exact-face adapter for least-lift monotonicity, retaining the specified face
embedding and its transported cell. -/
theorem provisional_le_mapCell_of_least {m : ℕ} {p : S α m} {q : S α n}
    {f : Fin m ↪ Fin n} (hα : Order.IsSuccLimit α) (hf : typeMap f q = some p)
    (d : Cell p.scheme.scheme) :
    p.someProvisionalValue d ≤ q.someProvisionalValue (mapCell hf d) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some hf, restrictFace_eq_of_typeMap_eq_some hf⟩
  exact provisional_le_restrict_of_least q hα f hr d

end VaughtConjecture.Knight.StageType

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.TopGradeStableCore
section _Consolidated_013

/-! # Structural stable-spectrum bounds and characteristic-to-tail implication

These proofs use exact parent consistency and initial-segment covering. In particular,
`IsCharacteristicArity.isCoinitial_topGrade` does not invoke the converse or proper-label
cofinality. The zero-grade converse remains in `TopGradeStableSpectrum`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- A full-scope `∞`-cell of grade `K^p` has provisional value `α + K^p`. -/
theorem isProvisionalValue_top_of_topCell {p : S α n} {Θ : Cell p.scheme.scheme}
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (htop : p.label Θ = ⊤) : p.IsProvisionalValue Θ (ofOrd (α + p.topGrade)) := by
  refine Or.inr (Or.inl ⟨htop, ⟨Θ, GradedLe.refl _, ⟨Θ, GradedLe.refl _⟩, hsc, hgr, htop, htop,
    ?_⟩, rfl⟩)
  have h := p.scheme.rows.orderly Θ ⟨Θ, GradedLe.refl _⟩
  change p.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩ = extVisibilityReplace
    (p.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩) (p.scheme.scheme.grade Θ) (p.scheme.scheme.grade Θ)
    at h
  rw [hgr] at h
  exact h.symm.le

/-- A positive top grade is attained by a full-scope `∞`-cell. -/
theorem exists_topCell_of_topGrade_pos (p : S α n) (hpos : 0 < p.topGrade) :
    ∃ Θ : Cell p.scheme.scheme, p.scheme.scheme.scope Θ = Finset.univ ∧
      p.scheme.scheme.grade Θ = p.topGrade ∧ p.label Θ = ⊤ := by
  have hne : p.topGrades.Nonempty := by
    by_contra hn
    have hempty : p.topGrades = ∅ := Set.not_nonempty_iff_eq_empty.mp hn
    have : p.topGrade = 0 := by
      unfold topGrade
      rw [hempty, csSup_empty]
      rfl
    omega
  exact Nat.sSup_mem hne p.topGrades_bddAbove

/-- A top grade `0` means no `∞`-cell at all (grades are positive). -/
theorem label_ne_top_of_topGrade_eq_zero {p : S α n} (h : p.topGrade = 0)
    (Xi : Cell p.scheme.scheme) : p.label Xi ≠ ⊤ := fun htop => by
  have hmem := grade_mem_topGrades htop
  have hle : p.scheme.scheme.grade Xi ≤ p.topGrade := le_csSup p.topGrades_bddAbove hmem
  have hpos := p.scheme.scheme.grade_pos Xi
  omega

end StageType

namespace KnightRealization

open StageType

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- Every cell has a stable value (classical totality of the graph `HasStableValue`). -/
theorem exists_hasStableValue {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (Xi : Cell p.scheme.scheme) : ∃ γ, R.HasStableValue t p Xi γ := by
  by_cases h : ∃ δ : ExtOrd, δ < ofOrd (α.1 + Ordinal.omega0) ∧ R.StabilizesTo t p Xi δ
  · obtain ⟨δ, hδ, hs⟩ := h
    exact ⟨δ, Or.inl ⟨hδ, hs⟩⟩
  · push Not at h
    exact ⟨⊤, Or.inr ⟨rfl, h⟩⟩

/-- A cell whose label is not `∞` stabilizes at its label. -/
theorem stabilizesTo_label_of_ne_top (x : R.LabelledExt) {Xi : Cell x.type.scheme.scheme}
    (hne : x.type.label Xi ≠ ⊤) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) :
    R.StabilizesTo x.tuple x.type Xi (x.type.label Xi) := by
  intro m s
  obtain ⟨y, ⟨f, hf, hpq⟩, g, hg⟩ := exists_labelledExt_le hcons hcov x s
  refine ⟨y.arity, y.tuple, g, f, y.type, hpq, y.eval_eq, hg, hf, Or.inl ⟨?_, ?_⟩⟩
  · rw [label_mapCell hpq Xi]; exact hne
  · rw [label_mapCell hpq Xi]

/-- **The stable value of a top cell is at least `α + K^x`** (ratchet): every member of the
stable set above `x` carries a value `≥ α + K^x`. -/
theorem le_of_hasStableValue_topCell (x : R.LabelledExt) {Θ : Cell x.type.scheme.scheme}
    (hsc : x.type.scheme.scheme.scope Θ = Finset.univ)
    (hgr : x.type.scheme.scheme.grade Θ = x.type.topGrade) (htop : x.type.label Θ = ⊤)
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) {γ : ExtOrd}
    (h : R.HasStableValue x.tuple x.type Θ γ) : ofOrd (α.1 + x.type.topGrade) ≤ γ := by
  rcases h with ⟨-, hs⟩ | ⟨rfl, -⟩
  · have hD := (stabilizesTo_iff_isDominating hcons hcov x Θ γ).mp @hs
    obtain ⟨y, ⟨f, -, hpq, hval⟩, -⟩ := hD x
    rcases provisional_ratchet' hpq Θ (isProvisionalValue_top_of_topCell hsc hgr htop) hval
      with h | h
    · exact h.le
    · exact h
  · exact le_top

/-- **Growth excludes finite characteristic arity**: with cofinally growing top grade, the
stable spectrum contains values above every `α + K`. -/
theorem not_isCharacteristicArity_of_hasTopGradeGrowth (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hg : R.HasTopGradeGrowth) (K : ℕ) :
    ¬ R.IsCharacteristicArity K := by
  intro hK
  obtain ⟨x₀⟩ := nonempty_labelledExt hcov
  obtain ⟨y, hyK, -⟩ := hg K x₀
  change K < y.type.topGrade at hyK
  obtain ⟨Θ, hsc, hgr, htop⟩ := exists_topCell_of_topGrade_pos y.type (by omega)
  obtain ⟨γ, hγ⟩ := exists_hasStableValue (R := R) y.tuple y.type Θ
  have hmem : γ ∈ R.stableSpectrum := ⟨y.arity, y.tuple, y.type, y.eval_eq, Θ, hγ⟩
  have h1 : ofOrd (α.1 + y.type.topGrade) ≤ γ :=
    le_of_hasStableValue_topCell y hsc hgr htop hcons hcov hγ
  have h2 : γ ≤ ofOrd (α.1 + K) := hK.1 hmem
  have : ofOrd (α.1 + y.type.topGrade) ≤ ofOrd (α.1 + K) := h1.trans h2
  rw [ofOrd_le_ofOrd] at this
  have : (y.type.topGrade : Ordinal.{0}) ≤ K := (add_le_add_iff_left _).mp this
  have : y.type.topGrade ≤ K := by exact_mod_cast this
  omega

/-! ### Stabilization on a tail of constant top grade -/

/-- On a tail where the top grade is constantly `K`, every cell stabilizes, at a value
`≤ α + K`: the ratchet from the tail's base only permits the value `α + K`, and once that value
is reached it persists. -/
theorem exists_stabilizesTo_of_tail_topGrade_const (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) (Xi : Cell x.type.scheme.scheme)
    {K : ℕ} (z : R.LabelledExt) (hxz : x ≤ z)
    (hz : ∀ w : R.LabelledExt, z ≤ w → w.type.topGrade = K) :
    ∃ γ, γ ≤ ofOrd (α.1 + K) ∧ R.StabilizesTo x.tuple x.type Xi γ := by
  classical
  -- the canonical values along the tail
  have key : ∀ (y : R.LabelledExt) (fy : Fin x.arity ↪ Fin y.arity) (_ : fy.trans y.tuple = x.tuple)
      (hpy : typeMap fy y.type = some x.type) (w : R.LabelledExt) (hyw : y ≤ w),
      ∃ (fw : Fin x.arity ↪ Fin w.arity) (_ : fw.trans w.tuple = x.tuple)
        (hpw : typeMap fw w.type = some x.type),
        w.type.IsProvisionalValue (mapCell hpw Xi)
          (w.type.someProvisionalValue (mapCell hpw Xi)) ∧
        (w.type.someProvisionalValue (mapCell hpw Xi) =
            y.type.someProvisionalValue (mapCell hpy Xi) ∨
          ofOrd (α.1 + y.type.topGrade) ≤ w.type.someProvisionalValue (mapCell hpw Xi)) := by
    intro y fy hfy hpy w hyw
    obtain ⟨g, hg, hpq⟩ := hyw
    have hpw : typeMap (fy.trans g) w.type = some x.type := by
      rw [← typeMap_trans fy g w.type y.type hpq]; exact hpy
    refine ⟨fy.trans g, by rw [Function.Embedding.trans_assoc, hg, hfy], hpw,
      isProvisionalValue_someProvisionalValue _ _, ?_⟩
    have hr := provisional_ratchet' hpq (mapCell hpy Xi)
      (isProvisionalValue_someProvisionalValue y.type (mapCell hpy Xi))
      (by rw [← mapCell_trans hpq hpy hpw Xi]
          exact isProvisionalValue_someProvisionalValue w.type (mapCell hpw Xi))
    rcases hr with h | h
    · exact Or.inl h.symm
    · exact Or.inr h
  obtain ⟨fz, hfz, hpz⟩ := hxz
  set v₀ := z.type.someProvisionalValue (mapCell hpz Xi) with hv₀
  have hzK : z.type.topGrade = K := hz z le_rfl
  by_cases hjump : ∃ y : R.LabelledExt, z ≤ y ∧ ∃ (fy : Fin x.arity ↪ Fin y.arity)
      (_ : fy.trans y.tuple = x.tuple) (hpy : typeMap fy y.type = some x.type),
      y.type.someProvisionalValue (mapCell hpy Xi) = ofOrd (α.1 + K)
  · obtain ⟨y, hzy, fy, hfy, hpy, hyK⟩ := hjump
    refine ⟨ofOrd (α.1 + K), le_rfl, ?_⟩
    rw [stabilizesTo_iff_isDominating hcons hcov x Xi]
    intro a
    obtain ⟨w, haw, hyw⟩ := directed_labelledExt hcons hcov a y
    obtain ⟨fw, hfw, hpw, hval, hr⟩ := key y fy hfy hpy w hyw
    have hwK : w.type.topGrade = K := hz w (hzy.trans hyw)
    have hle : w.type.someProvisionalValue (mapCell hpw Xi) ≤ ofOrd (α.1 + K) := by
      have := hval.le; rwa [hwK] at this
    have hyK' : y.type.topGrade = K := hz y hzy
    have heq : w.type.someProvisionalValue (mapCell hpw Xi) = ofOrd (α.1 + K) := by
      rcases hr with h | h
      · rw [h, hyK]
      · rw [hyK'] at h; exact le_antisymm hle h
    exact ⟨w, ⟨fw, hfw, hpw, heq ▸ hval⟩, haw⟩
  · push Not at hjump
    refine ⟨v₀, ?_, ?_⟩
    · have := (isProvisionalValue_someProvisionalValue z.type (mapCell hpz Xi)).le
      rwa [hzK] at this
    rw [stabilizesTo_iff_isDominating hcons hcov x Xi]
    intro a
    obtain ⟨w, haw, hzw⟩ := directed_labelledExt hcons hcov a z
    obtain ⟨fw, hfw, hpw, hval, hr⟩ := key z fz hfz hpz w hzw
    have hwK : w.type.topGrade = K := hz w hzw
    have hne := hjump w hzw fw hfw hpw
    have heq : w.type.someProvisionalValue (mapCell hpw Xi) = v₀ := by
      rcases hr with h | h
      · exact h
      · exfalso
        have hle : w.type.someProvisionalValue (mapCell hpw Xi) ≤ ofOrd (α.1 + K) := by
          have := hval.le; rwa [hwK] at this
        rw [hzK] at h
        exact hne (le_antisymm hle h)
    exact ⟨w, ⟨fw, hfw, hpw, heq ▸ hval⟩, haw⟩

/-- A constant top-grade tail bounds every stable value; no proper-label cofinality is needed. -/
theorem stableSpectrum_bounded_of_isCoinitial_topGrade
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) {K : ℕ}
    (hcoin : IsCoinitial {x : R.LabelledExt | x.type.topGrade = K}) :
    ∀ γ ∈ R.stableSpectrum, γ ≤ ofOrd (α.1 + K) := by
  rintro γ ⟨n, t, p, hpt, Xi, hγ⟩
  let x : R.LabelledExt := ⟨n, t, p, hpt⟩
  obtain ⟨z, hxz, hztail⟩ := hcoin x
  have hz : ∀ w : R.LabelledExt, z ≤ w → w.type.topGrade = K := fun w hw => hztail hw
  obtain ⟨δ, hδK, hδ⟩ := exists_stabilizesTo_of_tail_topGrade_const hcons hcov x Xi z hxz hz
  have hδω : δ < ofOrd (α.1 + Ordinal.omega0) :=
    hδK.trans_lt (ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 K)))
  rcases hγ with ⟨-, hs⟩ | ⟨rfl, hno⟩
  · have : γ = δ := StabilizesTo.unique hcons hcov hpt @hs @hδ
    rw [this]; exact hδK
  · exact absurd @hδ (hno δ hδω)

/-- Finite characteristic forces a constant top-grade tail using only structural clauses.
The zero-grade converse is deliberately not asserted here. -/
theorem IsCharacteristicArity.isCoinitial_topGrade {K : ℕ}
    (hK : R.IsCharacteristicArity K) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) :
    IsCoinitial {x : R.LabelledExt | x.type.topGrade = K} := by
  rcases hasTopGradeGrowth_or_coinitial_constant hcons hcov with hg | ⟨L, hL⟩
  · exact False.elim (not_isCharacteristicArity_of_hasTopGradeGrowth hcons hcov hg K hK)
  have hKL : K ≤ L := by
    have hh := hK.2 (stableSpectrum_bounded_of_isCoinitial_topGrade hcons hcov hL)
    have hh' : (K : Ordinal.{0}) ≤ L := (add_le_add_iff_left _).mp (ofOrd_le_ofOrd.mp hh)
    exact_mod_cast hh'
  have hLK : L ≤ K := by
    rcases Nat.eq_zero_or_pos L with rfl | hpos
    · exact Nat.zero_le _
    · obtain ⟨x⟩ := nonempty_labelledExt hcov
      obtain ⟨z, _, hz⟩ := hL x
      have hzL : z.type.topGrade = L := hz (le_refl z)
      obtain ⟨d, hsc, hgr, ht⟩ := exists_topCell_of_topGrade_pos z.type (by omega)
      obtain ⟨γ, hγ⟩ := exists_hasStableValue (R := R) z.tuple z.type d
      have hm : γ ∈ R.stableSpectrum := ⟨z.arity, z.tuple, z.type, z.eval_eq, d, hγ⟩
      have hh := (le_of_hasStableValue_topCell z hsc hgr ht hcons hcov hγ).trans (hK.1 hm)
      rw [hzL] at hh
      have hh' : (L : Ordinal.{0}) ≤ K := (add_le_add_iff_left _).mp (ofOrd_le_ofOrd.mp hh)
      exact_mod_cast hh'
  obtain rfl := le_antisymm hKL hLK
  exact hL

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.CharacteristicGradeBounds
section _Consolidated_014

/-! # Elementary grade bounds at finite characteristic

These bounds use the coinitial top-grade characterization only. Historical
anchor-threshold and profile-code consequences remain in `AnchorThresholdBoundary`,
which reexports these declarations without changing their names or statements.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- A constant tail above every context bounds the top grade of every context. -/
theorem topGrade_le_of_isCoinitial {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : R.LabelledExt | x.type.topGrade = K})
    (x : R.LabelledExt) : x.type.topGrade ≤ K := by
  obtain ⟨y, hxy, hy⟩ := hcoin x
  exact (LabelledExt.topGrade_mono hxy).trans_eq (hy (le_refl y))

/-- Structural characteristic bounds do not use the converse characterization. -/
theorem topGrade_le_of_isCharacteristicArity_of_structural
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) {K : ℕ}
    (hK : R.IsCharacteristicArity K) (x : R.LabelledExt) : x.type.topGrade ≤ K :=
  topGrade_le_of_isCoinitial (hK.isCoinitial_topGrade hcons hcov) x

/-- The corresponding bound on every actual top-labelled occurrence. -/
theorem grade_le_of_label_top_of_isCharacteristicArity_of_structural
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) {K : ℕ}
    (hK : R.IsCharacteristicArity K) {m : ℕ} {s : Fin m ↪ M} {q : S α.1 m}
    (hq : R.eval s = some q) {Θ : Cell q.scheme.scheme} (hΘ : q.label Θ = ⊤) :
    q.scheme.scheme.grade Θ ≤ K :=
  (le_csSup q.topGrades_bddAbove (grade_mem_topGrades hΘ)).trans
    (topGrade_le_of_isCharacteristicArity_of_structural hcons hcov hK ⟨m, s, q, hq⟩)

/-- At finite characteristic arity `K`, every labelled cover has top grade `≤ K`. -/
theorem topGrade_le_of_isCharacteristicArity (hM : R.IsModel) {K : ℕ}
    (hK : R.IsCharacteristicArity K) (x : R.LabelledExt) : x.type.topGrade ≤ K := by
  exact topGrade_le_of_isCharacteristicArity_of_structural hM.consistent hM.covering hK x

/-- **Finite characteristic arity bounds every `⊤`-cell grade**: at characteristic arity `K`,
every `⊤`-labelled cell of every labelled tuple has grade `≤ K` (no full-scope hypothesis:
`grade_mem_topGrades`). -/
theorem grade_le_of_label_top_of_isCharacteristicArity (hM : R.IsModel) {K : ℕ}
    (hK : R.IsCharacteristicArity K) {m : ℕ} {s : Fin m ↪ M} {q : S α.1 m}
    (hq : R.eval s = some q) {Θ : Cell q.scheme.scheme} (hΘ : q.label Θ = ⊤) :
    q.scheme.scheme.grade Θ ≤ K := by
  have h1 : q.scheme.scheme.grade Θ ≤ q.topGrade :=
    le_csSup q.topGrades_bddAbove (grade_mem_topGrades hΘ)
  exact h1.trans (topGrade_le_of_isCharacteristicArity hM hK ⟨m, s, q, hq⟩)

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GrowthHighCover
section _Consolidated_015

/-! # High common covers

Directedness and top-grade growth supply a common cover with a full-scope top
above any finite grade floor. This geometric construction computes no stable
value or source offset and requires only consistency and covering.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.KnightRealization
open StageType
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- Absorb a tuple and then grow past a prescribed grade floor. -/
theorem exists_high_common_cover (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) (hg : R.HasTopGradeGrowth)
    (x : R.LabelledExt) {k : ℕ} (s : Fin k ↪ M) (B : ℕ) :
    ∃ z : R.LabelledExt, x ≤ z ∧
      (∃ g : Fin k ↪ Fin z.arity, g.trans z.tuple = s) ∧ B < z.type.topGrade ∧
      ∃ c : Cell z.type.scheme.scheme, z.type.scheme.scheme.scope c = Finset.univ ∧
        z.type.scheme.scheme.grade c = z.type.topGrade ∧ z.type.label c = ⊤ := by
  obtain ⟨y, hxy, g, hgu⟩ := exists_labelledExt_le hc hv x s
  obtain ⟨z, hhigh, hyz⟩ := hg B y
  change B < z.type.topGrade at hhigh
  have hxz := hxy.trans hyz
  obtain ⟨e, heu, _⟩ := hyz
  obtain ⟨c, hsc, hgr, htop⟩ := exists_topCell_of_topGrade_pos z.type (by omega)
  refine ⟨z, hxz, ⟨g.trans e, ?_⟩, hhigh, c, hsc, hgr, htop⟩
  rw [Function.Embedding.trans_assoc, heu, hgu]

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.StableValue
section _Consolidated_016

/-! # The stable value as a function: reduction, face naturality, the jump closure

`M⁺(Ξ)`'s graph `HasStableValue` (Def. 5.3.9) is total and functional under the model
axioms; `stableValue` selects it.  A non-`∞` cell stabilizes at its source label
(`stableValue_of_ne_top`); an `∞` cell's stable value is at least `α`
(`le_stableValue_of_top`); and along an exact face of realized tuples corresponding cells
have equal stable values (`stableValue_mapCell'` — the paper's `s_y = p*` coherence, from exact
consistency alone: a stabilization witness over the face, requested at a tuple joining the
larger root to an arbitrary tuple, already is an actual common extension, and consistency plus
injectivity identify its embeddings; `stableValue_mapCell` keeps the original interface).
`RespectsSemantics.jump` is the jump-map closure of respect
(`comp_jump` with a vacuous high-grade side condition), and `someProvisionalValue_top_form`
the `α + j` shape of provisional values at `∞`-cells; both feed the stabilized-row theorem
(`Knight/StableLift.lean`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

/-- The provisional value of an `∞`-cell is `α + j` for a natural `j`. -/
theorem someProvisionalValue_top_form {β : Ordinal.{0}} {n : ℕ} {p : S β n}
    {Xi : Cell p.scheme.scheme} (htop : p.label Xi = ⊤) :
    ∃ j : ℕ, p.someProvisionalValue Xi = ofOrd (β + j) := by
  by_cases hcap : p.ProvisionalCap Xi
  · exact ⟨p.topGrade, someProvisionalValue_of_cap htop hcap⟩
  · obtain ⟨i, -, -, hval⟩ := someProvisionalValue_of_band htop hcap
    exact ⟨i, hval⟩

/-- **Respect is closed under the jump map** when every grade is at most the threshold
(clause 5 above the threshold never fires: the restricted composite `comp_jump` with a
vacuous high-grade side condition). -/
theorem RespectsSemantics.jump {n : ℕ} {D : SemScheme n} {v : Cell D.scheme → ExtOrd}
    (h : RespectsSemantics D.rows v) {β : Ordinal.{0}} (hβ : Order.IsSuccLimit β) (K : ℕ)
    (hgr : ∀ d : Cell D.scheme, D.scheme.grade d ≤ K) :
    RespectsSemantics D.rows (fun d => ExtOrd.jump (ofOrd (β + K)) (v d)) where
  orderly d := by
    change ExtOrd.jump (ofOrd (β + K)) (v d) =
      extVisibilityReplace (ExtOrd.jump (ofOrd (β + K)) (v d)) (D.scheme.grade d)
        (D.scheme.grade d)
    by_cases hle : v d ≤ ofOrd (β + K)
    · rw [jump_of_le hle]; exact h.orderly d
    · rw [jump_of_not_le hle, extVisibilityReplace_top]
  locality Sig := by
    have h1 := TransformsTo.comp_jump (h.locality Sig) hβ K K le_rfl (fun d => hgr d.1)
      (fun d hd => absurd (hgr d.1) (not_le.mpr hd))
    have h2 : (fun d : D.scheme.below (D.scheme.cell Sig) =>
        ExtOrd.jump (ofOrd (β + K)) (min (v d.1) (v Sig))) =
        fun d => min (ExtOrd.jump (ofOrd (β + K)) (v d.1))
          (ExtOrd.jump (ofOrd (β + K)) (v Sig)) := by
      funext d
      exact jump_min _ _ _
    rwa [h2] at h1
  availability Sig Xi₀ hsub hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hsub hgrade
    exact ⟨Xi, hcell, jump_mono _ hle⟩

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-! ### Gate 1: the stable value as a function -/

/-- **The stable value `M⁺(Ξ)` as a function** (Def. 5.3.9, functional under clauses (2) and
(3)): a classical choice from the total graph `HasStableValue`. -/
noncomputable def stableValue (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) : ExtOrd :=
  Classical.choose (exists_hasStableValue (R := R) t p Xi)

/-- The specification of `stableValue`. -/
theorem hasStableValue_stableValue (R : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (p : S α.1 n) (Xi : Cell p.scheme.scheme) :
    R.HasStableValue t p Xi (R.stableValue t p Xi) :=
  Classical.choose_spec (exists_hasStableValue (R := R) t p Xi)

/-- Any value of the graph is the stable value. -/
theorem stableValue_eq (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p)
    {Xi : Cell p.scheme.scheme} {γ : ExtOrd} (h : R.HasStableValue t p Xi γ) :
    R.stableValue t p Xi = γ :=
  HasStableValue.unique hcons hcov hpt (R.hasStableValue_stableValue t p Xi) h

/-- A stabilizing value is the stable value. -/
theorem stableValue_of_stabilizesTo (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ : ExtOrd}
    (hγ : γ < ofOrd (α.1 + Ordinal.omega0)) (h : R.StabilizesTo t p Xi γ) :
    R.stableValue t p Xi = γ :=
  stableValue_eq hcons hcov hpt (Or.inl ⟨hγ, h⟩)

/-! ### Gate 2a: reduction — a non-`∞` cell stabilizes at its label -/

/-- The stable value of a non-`∞` cell is its source label. -/
theorem stableValue_of_ne_top (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (hne : p.label Xi ≠ ⊤) :
    R.stableValue t p Xi = p.label Xi := by
  have hlt : p.label Xi < ofOrd (α.1 + Ordinal.omega0) := by
    rcases p.label_bound Xi with h | h
    · exact h.trans (ofOrd_lt_ofOrd.mpr (lt_add_of_pos_right _ Ordinal.omega0_pos))
    · exact absurd h hne
  exact stableValue_of_stabilizesTo hcons hcov hpt hlt
    (stabilizesTo_label_of_ne_top ⟨n, t, p, hpt⟩ hne hcons hcov)

/-- The stable value of an `∞` cell is at least `α`. -/
theorem le_stableValue_of_top {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (htop : p.label Xi = ⊤) :
    ofOrd α.1 ≤ R.stableValue t p Xi := by
  rcases R.hasStableValue_stableValue t p Xi with ⟨-, hs⟩ | ⟨heq, -⟩
  · obtain ⟨m', u, g, f, q, hpq, hq, hgu, hfu, hval⟩ := hs t
    have hlab : q.label (mapCell hpq Xi) = ⊤ := by rw [label_mapCell hpq Xi]; exact htop
    calc ofOrd α.1 ≤ q.someProvisionalValue (mapCell hpq Xi) :=
          le_someProvisionalValue_of_top hlab
      _ = R.stableValue t p Xi := (isProvisionalValue_iff.mp hval).symm
  · rw [heq]; exact le_top

/-! ### Gate 2b: face naturality of the stable value -/

set_option maxHeartbeats 400000 in
-- `mapCell` transports along `castCell`/`toCell`; unfolding it in set membership is defeq-heavy
/-- Membership in the coarser stable set: a member of the finer cover's stable set is one of
the face's (the witness embeddings compose). -/
theorem stableSet_mono {x y : R.LabelledExt} {f : Fin x.arity ↪ Fin y.arity}
    (hfu : f.trans y.tuple = x.tuple) (hpq : typeMap f y.type = some x.type)
    (Xi : Cell x.type.scheme.scheme) (γ : ExtOrd) :
    stableSet y (mapCell hpq Xi) γ ⊆ stableSet x Xi γ := by
  rintro z ⟨f₂, hf₂, hpq₂, hval⟩
  have hpqz : typeMap (f.trans f₂) z.type = some x.type := by
    rw [← typeMap_trans f f₂ z.type y.type hpq₂]; exact hpq
  refine ⟨f.trans f₂, ?_, hpqz, ?_⟩
  · rw [Function.Embedding.trans_assoc, hf₂, hfu]
  · exact (mapCell_trans hpq₂ hpq hpqz Xi).symm ▸ hval

/-- **Face naturality of stabilization from exact consistency alone**: along an actual face,
a cell stabilizes iff its underlying ambient cell does.  Each witness over the face, requested
at a tuple joining `u` to the requested tuple, already is an actual common extension; exact
consistency and injectivity identify its embeddings.  The face's own evaluation is not an
input. -/
theorem stabilizesTo_mapCell_iff' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.StabilizesTo u q (mapCell hpq Xi) γ ↔ R.StabilizesTo t p Xi γ := by
  constructor
  · -- compose each witness's root embedding with the face
    intro hs k s
    obtain ⟨l, z, g, e, r, hqr, hz, hgz, hez, hv⟩ := hs s
    have hpr : typeMap (f.trans e) r = some p := by
      rw [← typeMap_trans f e r q hqr]; exact hpq
    refine ⟨l, z, g, f.trans e, r, hpr, hz, hgz, ?_, ?_⟩
    · rw [Function.Embedding.trans_assoc, hez, hfu]
    · rw [mapCell_trans hqr hpq hpr Xi]; exact hv
  · -- join `u` and `s` into one tuple; stabilization over `t` supplies its actual extension
    intro hs k s
    obtain ⟨l, w, a, hwu, hws⟩ := exists_common_tuple u s
    obtain ⟨j, z, g, e, r, hpr, hz, hgz, hez, hv⟩ := hs w
    set b : Fin m ↪ Fin j := (Fin.castAddEmb l).trans g with hb
    have hbz : b.trans z = u := by
      rw [hb, Function.Embedding.trans_assoc, hgz, hwu]
    have hqr : typeMap b r = some q := by
      have h := hcons z r b hz
      rw [hbz, hqu] at h
      exact h.symm
    have he : e = f.trans b := by
      apply Function.Embedding.ext
      intro i
      apply z.injective
      have hfb : (f.trans b).trans z = t := by
        rw [Function.Embedding.trans_assoc, hbz, hfu]
      exact (DFunLike.congr_fun hez i).trans (DFunLike.congr_fun hfb i).symm
    subst he
    refine ⟨j, z, a.trans g, b, r, hqr, hz, ?_, hbz, ?_⟩
    · rw [Function.Embedding.trans_assoc, hgz, hws]
    · rw [mapCell_trans hqr hpq hpr Xi] at hv; exact hv

/-- **Face naturality of the stable-value graph from exact consistency alone**: along an actual
face, a cell has stable value `γ` iff its underlying ambient cell does. -/
theorem hasStableValue_mapCell_iff' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) (γ : ExtOrd) :
    R.HasStableValue u q (mapCell hpq Xi) γ ↔ R.HasStableValue t p Xi γ := by
  have h := fun δ => stabilizesTo_mapCell_iff' hcons hqu hfu hpq Xi δ
  refine or_congr (and_congr_right fun _ => h γ) (and_congr_right fun _ => ?_)
  exact forall_congr' fun δ => imp_congr_right fun _ => not_congr (h δ)

/-- **Face naturality of the stable value from exact consistency alone** (the paper's
`s_y = p*` coherence): along an actual face, corresponding cells have equal stable values. -/
theorem stableValue_mapCell' (hcons : R.IsExactParentConsistent) {n m : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m} (hqu : R.eval u = some q)
    {f : Fin n ↪ Fin m} (hfu : f.trans u = t) (hpq : typeMap f q = some p)
    (Xi : Cell p.scheme.scheme) :
    R.stableValue u q (mapCell hpq Xi) = R.stableValue t p Xi :=
  HasStableValue.unique_of_consistent hcons (R.hasStableValue_stableValue u q _)
    ((hasStableValue_mapCell_iff' hcons hqu hfu hpq Xi _).mpr
      (R.hasStableValue_stableValue t p Xi))

/-- **Face naturality of stabilization**, in its original interface.  The covering and
face-evaluation hypotheses are no longer used; see `stabilizesTo_mapCell_iff'`. -/
theorem stabilizesTo_mapCell_iff (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M}
    {q : S α.1 m} (_hpt : R.eval t = some p) (hqu : R.eval u = some q) {f : Fin n ↪ Fin m}
    (hfu : f.trans u = t) (hpq : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (γ : ExtOrd) :
    R.StabilizesTo u q (mapCell hpq Xi) γ ↔ R.StabilizesTo t p Xi γ :=
  stabilizesTo_mapCell_iff' hcons hqu hfu hpq Xi γ

/-- **Face naturality of the stable value** (the paper's `s_y = p*` coherence), in its original
interface.  The covering and face-evaluation hypotheses are no longer used; see
`stableValue_mapCell'`. -/
theorem stableValue_mapCell (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M}
    {q : S α.1 m} (_hpt : R.eval t = some p) (hqu : R.eval u = some q) {f : Fin n ↪ Fin m}
    (hfu : f.trans u = t) (hpq : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    R.stableValue u q (mapCell hpq Xi) = R.stableValue t p Xi :=
  stableValue_mapCell' hcons hqu hfu hpq Xi

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ProvisionalOffset
section _Consolidated_017

/-! # Provisional offsets on the rooted covers of an occurrence

Fix an actual labelled cover `x` and a cell `Ξ` of its type.  The **rooted covers** of `x` are
the labelled covers above `x` in the cover order (`RootedCover x`); each carries a unique
embedding of `x` (`RootedCover.emb`, by `LabelledExt.emb_unique`), hence an actual transport
of `Ξ` (`RootedCover.cell`) and a provisional value there (`RootedCover.value`).  The
least lawful finite lift makes that value monotone along rooted covers (`value_mono`).

For a top cell the provisional value is `α + j` with a natural offset `j`
(`RootedCover.offset`), so the offsets form a monotone natural-valued observation on a
nonempty directed preorder, and the generic theory of `DirectedNat` applies:

* stabilization to `α + k` is exactly eventual constancy of the offset at `k`
  (`stabilizesTo_iff_eventually_offset_eq`);
* the stable value is `⊤` exactly when the offsets escape every finite bound
  (`stableValue_eq_top_iff_tendsto`);
* `stableValue_dichotomy` packages the two cases, and
  `exists_stabilizesTo_of_bddAbove` is the bounded case used by `AnchorStable` and
  `DefectFiniteWitness`;
* `eventually_syncValues` is **finite synchronization** as one eventual condition in the
  rooted-cover filter: every cell eventually reads its proper stable value literally, and every
  stable top eventually escapes a prescribed finite threshold strictly.  Its occurrence-level
  adapter is `exists_syncCover'` (`StableLiftCore`).

Directedness of the rooted covers needs exact parent consistency and initial-segment covering
of the source; the consistency-only uniqueness theorems of `ProvisionalRatchet` are consumed
here, not strengthened.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType Filter

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- The rooted covers of `x`: labelled covers above `x` in the cover order. -/
abbrev RootedCover (x : R.LabelledExt) := {y : R.LabelledExt // x ≤ y}

namespace RootedCover

variable {x : R.LabelledExt}

instance : Nonempty (RootedCover x) := ⟨⟨x, le_rfl⟩⟩

/-- Rooted covers are directed, from directedness of the cover order. -/
theorem isDirectedOrder (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)
    (x : R.LabelledExt) : IsDirectedOrder (RootedCover x) :=
  ⟨fun y z => by
    obtain ⟨w, hyw, hzw⟩ := directed_labelledExt hcons hcov y.1 z.1
    exact ⟨⟨w, y.2.trans hyw⟩, hyw, hzw⟩⟩

/-! ### The transport of the root and of a fixed cell -/

/-- The embedding of `x` into a rooted cover. -/
noncomputable def emb (y : RootedCover x) : Fin x.arity ↪ Fin y.1.arity := y.2.choose

theorem emb_trans (y : RootedCover x) : (emb y).trans y.1.tuple = x.tuple := y.2.choose_spec.1

theorem emb_typeMap (y : RootedCover x) : typeMap (emb y) y.1.type = some x.type :=
  y.2.choose_spec.2

/-- The embedding is determined by the tuples. -/
theorem emb_eq (y : RootedCover x) {f : Fin x.arity ↪ Fin y.1.arity}
    (hf : f.trans y.1.tuple = x.tuple) : emb y = f :=
  LabelledExt.emb_unique (emb_trans y) hf

/-- The actual transport of a cell of `x` into a rooted cover. -/
noncomputable def cell (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    Cell y.1.type.scheme.scheme :=
  mapCell (emb_typeMap y) Xi

/-- The transported cell along any embedding realizing the cover relation. -/
theorem cell_eq (y : RootedCover x) {f : Fin x.arity ↪ Fin y.1.arity}
    (hf : typeMap f y.1.type = some x.type) (hft : f.trans y.1.tuple = x.tuple)
    (Xi : Cell x.type.scheme.scheme) : cell y Xi = mapCell hf Xi := by
  have h : ∀ (g : Fin x.arity ↪ Fin y.1.arity) (hg : typeMap g y.1.type = some x.type),
      g = f → mapCell hg Xi = mapCell hf Xi := by
    rintro g hg rfl
    rfl
  exact h (emb y) (emb_typeMap y) (emb_eq y hft)

/-- Transport composes along rooted covers. -/
theorem cell_trans {y z : RootedCover x} {g : Fin y.1.arity ↪ Fin z.1.arity}
    (hgt : g.trans z.1.tuple = y.1.tuple) (hg : typeMap g z.1.type = some y.1.type)
    (Xi : Cell x.type.scheme.scheme) : cell z Xi = mapCell hg (cell y Xi) := by
  have hpz : typeMap ((emb y).trans g) z.1.type = some x.type := by
    rw [← typeMap_trans (emb y) g z.1.type y.1.type hg]
    exact emb_typeMap y
  have hft : ((emb y).trans g).trans z.1.tuple = x.tuple := by
    rw [Function.Embedding.trans_assoc, hgt, emb_trans]
  rw [cell_eq z hpz hft]
  exact mapCell_trans hg (emb_typeMap y) hpz Xi

theorem label_cell (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1.type.label (cell y Xi) = x.type.label Xi :=
  label_mapCell (emb_typeMap y) Xi

/-! ### The provisional value along rooted covers -/

/-- The provisional value of the transported cell. -/
noncomputable def value (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) : ExtOrd :=
  y.1.type.someProvisionalValue (cell y Xi)

theorem isProvisionalValue_value (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1.type.IsProvisionalValue (cell y Xi) (value y Xi) :=
  isProvisionalValue_someProvisionalValue _ _

/-- **The ratchet along rooted covers**: leastness of the lawful finite lift
proves monotonicity at the limit stage, without the old ratchet theorem. -/
theorem value_mono (Xi : Cell x.type.scheme.scheme) :
    Monotone fun y : RootedCover x => value y Xi := by
  intro y z h
  obtain ⟨g, hgt, hg⟩ := (h : y.1 ≤ z.1)
  change y.1.type.someProvisionalValue (cell y Xi) ≤
    z.1.type.someProvisionalValue (cell z Xi)
  rw [cell_trans hgt hg Xi]
  exact provisional_le_mapCell_of_least α.2 hg (cell y Xi)

/-- A rooted cover whose transported provisional value is `γ` lies in the stable set. -/
theorem mem_stableSet (y : RootedCover x) (Xi : Cell x.type.scheme.scheme) :
    y.1 ∈ stableSet x Xi (value y Xi) :=
  ⟨emb y, emb_trans y, emb_typeMap y, isProvisionalValue_value y Xi⟩

/-! ### Top cells: the natural offset -/

section Top

variable (Xi : Cell x.type.scheme.scheme) (htop : x.type.label Xi = ⊤)

include htop in
theorem exists_offset (y : RootedCover x) : ∃ j : ℕ, value y Xi = ofOrd (α.1 + j) :=
  someProvisionalValue_top_form (by rw [label_cell]; exact htop)

/-- The natural offset of the transported top cell's provisional value. -/
noncomputable def offset (y : RootedCover x) : ℕ := (exists_offset Xi htop y).choose

theorem value_eq_offset (y : RootedCover x) :
    value y Xi = ofOrd (α.1 + offset Xi htop y) :=
  (exists_offset Xi htop y).choose_spec

theorem offset_le_of_value_le {y : RootedCover x} {K : ℕ}
    (h : value y Xi ≤ ofOrd (α.1 + K)) : offset Xi htop y ≤ K := by
  rw [value_eq_offset Xi htop y, ofOrd_le_ofOrd] at h
  exact Nat.cast_le.mp (le_of_add_le_add_left h)

theorem offset_eq_of_value_eq {y : RootedCover x} {k : ℕ}
    (h : value y Xi = ofOrd (α.1 + k)) : offset Xi htop y = k := by
  have := (value_eq_offset Xi htop y).symm.trans h
  rw [ofOrd_inj] at this
  exact Nat.cast_injective (add_left_cancel this)

/-- **Monotonicity of the offset**, from the ratchet. -/
theorem offset_mono : Monotone (offset Xi htop) := by
  intro y z h
  have := value_mono Xi h
  change value y Xi ≤ value z Xi at this
  rw [value_eq_offset Xi htop y, value_eq_offset Xi htop z, ofOrd_le_ofOrd] at this
  exact Nat.cast_le.mp (le_of_add_le_add_left this)

/-! ### Stabilization is eventual constancy; stable top is escape -/

variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- An eventually constant offset stabilizes. -/
theorem stabilizesTo_of_eventually {k : ℕ} (h : ∀ᶠ y in atTop, offset Xi htop y = k) :
    R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) := by
  have := isDirectedOrder hcons hcov x
  rw [stabilizesTo_iff_isDominating hcons hcov x Xi]
  intro a
  obtain ⟨i, hi⟩ := eventually_atTop.mp h
  obtain ⟨w, haw, hiw⟩ := directed_labelledExt hcons hcov a i.1
  let w' : RootedCover x := ⟨w, i.2.trans hiw⟩
  have hw : value w' Xi = ofOrd (α.1 + k) := by
    rw [value_eq_offset Xi htop w', hi w' hiw]
  exact ⟨w, hw ▸ mem_stableSet w' Xi, haw⟩

include hcons hcov in
/-- Escaping offsets stabilize to no proper value. -/
theorem not_stabilizesTo_of_tendsto (h : Tendsto (offset Xi htop) atTop atTop)
    {δ : ExtOrd} (hs : R.StabilizesTo x.tuple x.type Xi δ) : False := by
  have := isDirectedOrder hcons hcov x
  -- the stabilized value is read off one rooted cover
  obtain ⟨m, u, g, f, q, hpq, hu, -, hfu, hval⟩ := hs x.tuple
  let y : RootedCover x := ⟨⟨m, u, q, hu⟩, f, hfu, hpq⟩
  have hδ : δ = ofOrd (α.1 + offset Xi htop y) := by
    rw [← value_eq_offset Xi htop y, isProvisionalValue_iff.mp hval]
    exact congrArg _ (cell_eq y hpq hfu Xi).symm
  -- beyond some rooted cover every offset exceeds it
  obtain ⟨i, hi⟩ := tendsto_atTop_atTop.mp h (offset Xi htop y + 1)
  obtain ⟨m', u', g', f', q', hpq', hu', hgu', hfu', hval'⟩ := hs i.1.tuple
  let z : RootedCover x := ⟨⟨m', u', q', hu'⟩, f', hfu', hpq'⟩
  have hiz : i ≤ z := by
    refine ⟨g', hgu', ?_⟩
    have hc := hcons u' q' g' hu'
    rw [hgu', i.1.eval_eq] at hc
    exact hc.symm
  have hz : offset Xi htop z = offset Xi htop y := by
    apply offset_eq_of_value_eq Xi htop
    rw [← hδ, isProvisionalValue_iff.mp hval']
    exact congrArg _ (cell_eq z hpq' hfu' Xi)
  have := hi z hiz
  omega

include hcons hcov in
/-- **Stabilization is eventual constancy of the offset.** -/
theorem stabilizesTo_iff_eventually_offset_eq (k : ℕ) :
    R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) ↔
      ∀ᶠ y in atTop, offset Xi htop y = k := by
  have := isDirectedOrder hcons hcov x
  refine ⟨fun hs => ?_, stabilizesTo_of_eventually Xi htop hcons hcov⟩
  rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k', hk'⟩ | ht
  · have hk : ofOrd (α.1 + k) = ofOrd (α.1 + k') :=
      StabilizesTo.unique_of_consistent hcons hs
        (stabilizesTo_of_eventually Xi htop hcons hcov hk')
    rw [ofOrd_inj] at hk
    obtain rfl : k = k' := Nat.cast_injective (add_left_cancel hk)
    exact hk'
  · exact (not_stabilizesTo_of_tendsto Xi htop hcons hcov ht hs).elim

include hcons hcov in
/-- **The bounded case**: bounded offsets stabilize at an attained offset. -/
theorem exists_stabilizesTo_of_bddAbove (hb : BddAbove (Set.range (offset Xi htop))) :
    ∃ i : RootedCover x, R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + offset Xi htop i)) := by
  have := isDirectedOrder hcons hcov x
  obtain ⟨i, hi⟩ := DirectedNat.eventually_eq_of_bddAbove (offset_mono Xi htop) hb
  exact ⟨i, stabilizesTo_of_eventually Xi htop hcons hcov hi⟩

include hcons hcov in
/-- **Stable top is escape**: the stable value is `⊤` iff the offsets exceed every bound. -/
theorem stableValue_eq_top_iff_tendsto :
    R.stableValue x.tuple x.type Xi = ⊤ ↔ Tendsto (offset Xi htop) atTop atTop := by
  have := isDirectedOrder hcons hcov x
  constructor
  · intro htopv
    rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k, hk⟩ | ht
    · have hs : R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + k)) :=
        stabilizesTo_of_eventually Xi htop hcons hcov hk
      have hval : R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k) :=
        stableValue_of_stabilizesTo hcons hcov x.eval_eq (ofOrd_lt_ofOrd.mpr
          ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 k))) hs
      rw [htopv] at hval
      exact absurd hval.symm (ofOrd_ne_top _)
    · exact ht
  · intro ht
    rcases R.hasStableValue_stableValue x.tuple x.type Xi with ⟨-, hs⟩ | ⟨heq, -⟩
    · exact (not_stabilizesTo_of_tendsto Xi htop hcons hcov ht hs).elim
    · exact heq

include hcons hcov in
/-- **The dichotomy**: the offset is eventually constant at the stable value's offset, or it
escapes every bound and the stable value is `⊤`. -/
theorem stableValue_dichotomy :
    (∃ k : ℕ, (∀ᶠ y in atTop, offset Xi htop y = k) ∧
      R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k)) ∨
    (Tendsto (offset Xi htop) atTop atTop ∧ R.stableValue x.tuple x.type Xi = ⊤) := by
  have := isDirectedOrder hcons hcov x
  rcases DirectedNat.eventually_constant_or_tendsto (offset_mono Xi htop) with ⟨k, hk⟩ | ht
  · refine Or.inl ⟨k, hk, ?_⟩
    exact stableValue_of_stabilizesTo hcons hcov x.eval_eq (ofOrd_lt_ofOrd.mpr
      ((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 k)))
      (stabilizesTo_of_eventually Xi htop hcons hcov hk)
  · exact Or.inr ⟨ht, (stableValue_eq_top_iff_tendsto Xi htop hcons hcov).mpr ht⟩

end Top

/-! ### Finite synchronization in the rooted-cover filter -/

/-- **Finite synchronization, as an eventual condition on rooted covers.**  Eventually every
cell of `x` with a proper stable value carries it as its provisional value, and every source-top
cell with stable value `⊤` has provisional value strictly above `α + K`.  The threshold `K` only
bounds the required escape: a proper stable value is read exactly even when it lies above
`α + K`.  Top cells use `stableValue_dichotomy`; non-top cells, including bottom, are literal at
every rooted cover.  The cell family is finite, so the conditions intersect in the filter. -/
theorem eventually_syncValues (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) (K : ℕ) :
    ∀ᶠ y : RootedCover x in atTop, ∀ Xi : Cell x.type.scheme.scheme,
      (R.stableValue x.tuple x.type Xi ≠ ⊤ →
        value y Xi = R.stableValue x.tuple x.type Xi) ∧
      (x.type.label Xi = ⊤ → R.stableValue x.tuple x.type Xi = ⊤ →
        ofOrd (α.1 + K) < value y Xi) := by
  have := isDirectedOrder hcons hcov x
  refine eventually_all.mpr fun Xi => ?_
  by_cases htop : x.type.label Xi = ⊤
  · rcases stableValue_dichotomy Xi htop hcons hcov with ⟨k, hk, hval⟩ | ⟨ht, hsv⟩
    · -- a proper stable value: the offset is eventually its plateau
      refine hk.mono fun y hy => ⟨fun _ => ?_, fun _ hsv => ?_⟩
      · rw [value_eq_offset Xi htop y, hy, hval]
      · exact absurd (hval.symm.trans hsv) (ofOrd_ne_top _)
    · -- a stable top: the offset eventually exceeds `K`
      refine (ht.eventually (eventually_gt_atTop K)).mono fun y hy => ?_
      refine ⟨fun hne => absurd hsv hne, fun _ _ => ?_⟩
      rw [value_eq_offset Xi htop y, ofOrd_lt_ofOrd]
      exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hy)
  · -- a non-top label is literal at every rooted cover, including bottom
    refine Eventually.of_forall fun y => ⟨fun _ => ?_, fun h => absurd h htop⟩
    rw [stableValue_of_ne_top hcons hcov x.eval_eq htop]
    change y.1.type.someProvisionalValue (cell y Xi) = x.type.label Xi
    rw [someProvisionalValue_of_ne_top (by rw [label_cell]; exact htop), label_cell]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.StableBand
section _Consolidated_018

/-! # Stable values as suprema in the completed band

Fix an actual labelled cover `x` and a source-top cell `Ξ`.  Along the rooted covers of `x` the
transported provisional value is `α + j` with a monotone natural offset `j`
(`RootedCover.offset`).  This module identifies the stable value with the supremum of those
offsets, taken in the **completed natural-number band** `ℕ∞` and then decoded:

  `stableValue x Ξ = bandValue α (⨆ y, offset Ξ y)`   (`stableValue_eq_bandValue_iSup`),

where `bandValue α` sends `k : ℕ` to `α + k` and `⊤` to `⊤`.  The definition of `stableValue`
is unchanged; the identification is a consequence of the offset dichotomy
(`RootedCover.stableValue_dichotomy`) and monotonicity.  A finite supremum is the stable offset
(`iSup_offset_eq_natCast_iff`), and an infinite supremum is stable top
(`iSup_offset_eq_top_iff`).

The supremum is taken in `ℕ∞`, never in the ordinal label space: there `⨆ n, α + n = α + ω`,
which is a proper label, not `⊤`.  Non-top source cells keep their literal labels
(`stableValue_of_ne_top`) and have no offset.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType Filter

universe w

namespace ExtOrd

/-- **Decoding of the completed band above `β`**: a finite offset `k` is the label `β + k`, and
the completion point `⊤` is the label `⊤`. -/
noncomputable def bandValue (β : Ordinal.{0}) (r : ℕ∞) : ExtOrd :=
  ENat.recTopCoe ⊤ (fun k : ℕ => ofOrd (β + k)) r

@[simp] theorem bandValue_natCast (β : Ordinal.{0}) (k : ℕ) :
    bandValue β k = ofOrd (β + k) :=
  ENat.recTopCoe_natCast _ _ k

@[simp] theorem bandValue_top (β : Ordinal.{0}) : bandValue β ⊤ = ⊤ :=
  ENat.recTopCoe_top _ _

/-- Decoding the band loses nothing. -/
theorem bandValue_injective (β : Ordinal.{0}) : Function.Injective (bandValue β) := by
  intro r s h
  induction r using ENat.recTopCoe <;> induction s using ENat.recTopCoe
  · rfl
  · exact absurd h.symm (by simp)
  · exact absurd h (by simp)
  · simp only [bandValue_natCast, ofOrd_inj, add_right_inj, Nat.cast_inj] at h
    rw [h]

end ExtOrd

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt} (Xi : Cell x.type.scheme.scheme) (htop : x.type.label Xi = ⊤)
  (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- **The stable value of a source top is the decoded supremum of its offsets**, the supremum
taken in the completed band `ℕ∞`.  An eventually constant offset has its plateau as supremum;
an escaping offset has supremum `⊤`. -/
theorem stableValue_eq_bandValue_iSup :
    R.stableValue x.tuple x.type Xi = bandValue α.1 (⨆ y, (offset Xi htop y : ℕ∞)) := by
  have := isDirectedOrder hcons hcov x
  rcases stableValue_dichotomy Xi htop hcons hcov with ⟨k, hk, hval⟩ | ⟨ht, hsv⟩
  · obtain ⟨i, hi⟩ := eventually_atTop.mp hk
    have hsup : (⨆ y, (offset Xi htop y : ℕ∞)) = k := by
      refine le_antisymm (iSup_le fun y => ?_) ?_
      · obtain ⟨z, hyz, hiz⟩ := exists_ge_ge y i
        exact_mod_cast (offset_mono Xi htop hyz).trans (hi z hiz).le
      · exact (hi i le_rfl).symm ▸ le_iSup (fun y => (offset Xi htop y : ℕ∞)) i
    rw [hsup, bandValue_natCast, hval]
  · have hsup : (⨆ y, (offset Xi htop y : ℕ∞)) = ⊤ := by
      refine ENat.eq_top_iff_forall_ge.mpr fun k => ?_
      obtain ⟨y, hy⟩ := (ht.eventually (eventually_ge_atTop k)).exists
      exact (Nat.cast_le.mpr hy).trans (le_iSup (fun y => (offset Xi htop y : ℕ∞)) y)
    rw [hsup, bandValue_top, hsv]

include hcons hcov in
/-- A finite supremum of the offsets is exactly a proper stable value `α + k`. -/
theorem iSup_offset_eq_natCast_iff (k : ℕ) :
    (⨆ y, (offset Xi htop y : ℕ∞)) = k ↔
      R.stableValue x.tuple x.type Xi = ofOrd (α.1 + k) := by
  rw [stableValue_eq_bandValue_iSup Xi htop hcons hcov, ← bandValue_natCast,
    (bandValue_injective _).eq_iff]

include hcons hcov in
/-- An infinite supremum of the offsets is exactly stable top. -/
theorem iSup_offset_eq_top_iff :
    (⨆ y, (offset Xi htop y : ℕ∞)) = ⊤ ↔ R.stableValue x.tuple x.type Xi = ⊤ := by
  rw [stableValue_eq_bandValue_iSup Xi htop hcons hcov, ← bandValue_top α.1,
    (bandValue_injective _).eq_iff]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.StableBandVector
section _Consolidated_019

/-! # Finite band vectors and their decoding

This is the algebraic interface for provisional and stable band vectors.
Definitions and declarations are shared by the finite-jump and topological
proofs of stable lawfulness. No band-closedness proof is imported here.
Stable values are decoded from suprema in the completed band, not ordinal
suprema. Proper source labels remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace StageType

variable {β : Ordinal.{0}} {n : ℕ}

/-- The source-top cells of a stage type: the coordinates of its band vectors. -/
abbrev TopCell (p : S β n) := {Xi : Cell p.scheme.scheme // p.label Xi = ⊤}

/-- The labelling decoded from a band vector: a source-top cell reads `bandValue β` of its
coordinate; every other cell keeps its literal label, bottom included. -/
noncomputable def bandLabel (p : S β n) (r : p.TopCell → ℕ∞) (Xi : Cell p.scheme.scheme) :
    ExtOrd :=
  if h : p.label Xi = ⊤ then bandValue β (r ⟨Xi, h⟩) else p.label Xi

/-- The lawful band vectors: those whose decoded labelling respects the rows. -/
def LawfulBand (p : S β n) : Set (p.TopCell → ℕ∞) :=
  {r | RespectsSemantics p.scheme.rows (p.bandLabel r)}

/-- The band jump at `K` decodes to the label jump at `β + K`. -/
theorem bandLabel_jump (p : S β n) (K : ℕ) (r : p.TopCell → ℕ∞) :
    p.bandLabel (JumpClosed.jump K r) =
      fun Xi => ExtOrd.jump (ofOrd (β + K)) (p.bandLabel r Xi) := by
  funext Xi
  unfold bandLabel
  by_cases h : p.label Xi = ⊤
  · rw [dite_eq_left h, dite_eq_left h]
    change bandValue β (if r ⟨Xi, h⟩ ≤ K then r ⟨Xi, h⟩ else ⊤) = _
    induction r ⟨Xi, h⟩ using ENat.recTopCoe with
    | top => simp [ExtOrd.jump]
    | coe k =>
      by_cases hk : k ≤ K
      · rw [ite_eq_left (Nat.cast_le.mpr hk), bandValue_natCast,
          jump_of_le (ofOrd_le_ofOrd.mpr ((add_le_add_iff_left β).mpr (Nat.cast_le.mpr hk)))]
      · rw [ite_eq_right (fun h' => hk (Nat.cast_le.mp h')), bandValue_top, bandValue_natCast,
          jump_of_not_le fun h' =>
            hk (Nat.cast_le.mp (le_of_add_le_add_left (ofOrd_le_ofOrd.mp h')))]
  · rw [dite_eq_right h, dite_eq_right h, jump_of_le]
    exact (((p.label_bound Xi).resolve_right h).trans_le
      (ofOrd_le_ofOrd.mpr le_self_add)).le

/-- Once the threshold bounds the grades, jumping a lawful band vector remains
lawful. This finite closure fact is shared by both stable-lawfulness proofs. -/
theorem jump_mem_lawfulBand (p : S β n) (hβ : Order.IsSuccLimit β) (K : ℕ)
    (hK : ∀ d : Cell p.scheme.scheme, p.scheme.scheme.grade d ≤ K)
    {r : p.TopCell → ℕ∞} (hr : r ∈ p.LawfulBand) :
    JumpClosed.jump K r ∈ p.LawfulBand := by
  change RespectsSemantics p.scheme.rows (p.bandLabel (JumpClosed.jump K r))
  rw [bandLabel_jump]
  exact RespectsSemantics.jump hr hβ K hK

end StageType

/-- The provisional labelling restricted along an actual face is lawful. -/
theorem respects_someProvisionalValue_mapCell {β : Ordinal.{0}} (hβ : Order.IsSuccLimit β)
    {m n : ℕ} {p : S β n} {q : S β m} {f : Fin n ↪ Fin m} (hpq : typeMap f q = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => q.someProvisionalValue (mapCell hpq Xi)) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some hpq, restrictFace_eq_of_typeMap_eq_some hpq⟩
  exact (provisionalLift_respects q hβ).restrictFace f hr

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt}

/-- The provisional band vector at a rooted cover: the offsets of the source tops. -/
noncomputable def provisionalBand (y : RootedCover x) : x.type.TopCell → ℕ∞ :=
  fun i => offset i.1 i.2 y

/-- The stable band vector: the suprema of the offsets, in the completed band. -/
noncomputable def stableBand (x : R.LabelledExt) : x.type.TopCell → ℕ∞ :=
  fun i => ⨆ y : RootedCover x, (offset i.1 i.2 y : ℕ∞)

/-- The provisional band vector decodes to the provisional values along the rooted cover. -/
theorem bandLabel_provisionalBand (y : RootedCover x) :
    x.type.bandLabel (provisionalBand y) = fun Xi => value y Xi := by
  funext Xi
  unfold StageType.bandLabel
  by_cases h : x.type.label Xi = ⊤
  · rw [dite_eq_left h, value_eq_offset Xi h y]
    exact bandValue_natCast α.1 (offset Xi h y)
  · rw [dite_eq_right h]
    change x.type.label Xi = y.1.type.someProvisionalValue (cell y Xi)
    rw [someProvisionalValue_of_ne_top (by rw [label_cell]; exact h), label_cell]

/-- Provisional band vectors are lawful. -/
theorem provisionalBand_mem_lawfulBand (y : RootedCover x) :
    provisionalBand y ∈ x.type.LawfulBand := by
  change RespectsSemantics _ _
  rw [bandLabel_provisionalBand]
  exact respects_someProvisionalValue_mapCell α.2 (emb_typeMap y)

variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

include hcons hcov in
/-- The stable band vector decodes to the stable labelling (`StableBand` for source tops,
`stableValue_of_ne_top` for the other cells). -/
theorem bandLabel_stableBand :
    x.type.bandLabel (stableBand x) = fun Xi => R.stableValue x.tuple x.type Xi := by
  funext Xi
  unfold StageType.bandLabel
  by_cases h : x.type.label Xi = ⊤
  · rw [dite_eq_left h, stableValue_eq_bandValue_iSup Xi h hcons hcov]
    rfl
  · rw [dite_eq_right h, stableValue_of_ne_top hcons hcov x.eval_eq h]

end RootedCover

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.StableBandFiniteLawful
section _Consolidated_020

/-! # Stable lawfulness from one finite observation and a jump

The stable band vector is a jump of one provisional vector above any requested
base cover. The jump cutoff can be fixed before choosing that base: choose it
beyond the finitely many finite stable offsets. Monotonicity and directedness
then synchronize finite attainments and infinite escape. This is finite
synchronization, not its elimination, and it uses no topology.

The decoded stable labels are therefore lawful by finite provisional lawfulness
and jump preservation. Only source consistency and covering are required;
receiving and successor modelhood remain separate. Face coherence is unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace RootedCover

variable {x : R.LabelledExt}

/-- A fixed sufficiently high jump reconstructs the stable band from a finite
observation above any chosen cover. The observation can depend on the base. -/
theorem exists_jump_eq_stableBand_above (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ base : RootedCover x, ∃ y : RootedCover x, base ≤ y ∧
      JumpClosed.jump K (provisionalBand y) = stableBand x := by
  have := isDirectedOrder hc hv x
  exact DirectedFiniteJump.exists_jump_eq_iSup_above
    (fun d : x.type.TopCell => offset d.1 d.2) (fun d => offset_mono d.1 d.2) K0

/-- The same finite observation gives all stable labels after one lawful jump.
It retains proper source labels, including bottom, without introducing offsets
for them. This is not exact finite attainment of stable top before the jump. -/
theorem exists_jump_eq_stableValue_above (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) (K0 : ℕ) :
    ∃ K : ℕ, K0 ≤ K ∧ ∀ base : RootedCover x, ∃ y : RootedCover x, base ≤ y ∧
      (fun d => ExtOrd.jump (ofOrd (α.1 + K)) (value y d)) =
        (fun d => R.stableValue x.tuple x.type d) := by
  obtain ⟨K, hK, h⟩ := exists_jump_eq_stableBand_above hc hv (x := x) K0
  refine ⟨K, hK, fun base => ?_⟩
  obtain ⟨y, hy, hband⟩ := h base
  refine ⟨y, hy, ?_⟩
  have decoded := congrArg x.type.bandLabel hband
  rwa [StageType.bandLabel_jump, bandLabel_provisionalBand, bandLabel_stableBand hc hv] at decoded

/-- Jump-invariance above the maximum grade passes finite lawfulness to the
completed-band supremum. The general finite-vector lemma carries the entire
synchronization argument; no closed-set theorem or occurrence scheduler is used. -/
theorem stableBand_mem_lawfulBand_of_finiteJump (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) : stableBand x ∈ x.type.LawfulBand := by
  classical
  have := isDirectedOrder hc hv x
  exact DirectedFiniteJump.predicate_iSup_of_jump
    (fun d : x.type.TopCell => offset d.1 d.2) (fun d => offset_mono d.1 d.2)
    (Finset.univ.sup fun d => x.type.scheme.scheme.grade d)
    (fun r => r ∈ x.type.LawfulBand)
    (fun K hK _ hr => x.type.jump_mem_lawfulBand α.2 K (fun d =>
      (Finset.le_sup (f := fun d => x.type.scheme.scheme.grade d)
        (Finset.mem_univ d)).trans hK) hr)
    provisionalBand_mem_lawfulBand

end RootedCover

/-- Stable lawfulness by finite-vector synchronization and one jump. The
statement matches the structural core's existing lawfulness interface. -/
theorem stableLiftRespects_of_finiteJump (hc : R.IsExactParentConsistent)
    (hv : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hp : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun d => R.stableValue t p d) := by
  let x : R.LabelledExt := ⟨n, t, p, hp⟩
  have h := RootedCover.stableBand_mem_lawfulBand_of_finiteJump (x := x) hc hv
  change RespectsSemantics _ _ at h
  rwa [RootedCover.bandLabel_stableBand hc hv] at h

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.StableLiftCore
section _Consolidated_021

/-! # Structural stable lift

Synchronization, lawful stable labels, and the stable realization with its literal
reduct, evaluation, consistency and covering equations. No occurrence supply or
modelhood construction for the stable candidate is imported. The model-facing names
remain definitional compatibility wrappers around the consistency-and-covering core.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd StageType

universe w

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}
/-- **The synchronizing cover** (the "sufficiently large cover" of Lemma 5.3.10, made exact):
above any realized tuple there is a labelled cover at which every cell with a proper stable
value carries it as its provisional value, and every nonstabilizing `∞`-cell has provisional
value strictly above `α + K`.  This is the occurrence-map adapter of the finite eventual
condition `RootedCover.eventually_syncValues`: the rooted covers of the root form a nonempty
directed preorder, so the condition has a witness, and the rooted cover's own embedding
(`RootedCover.emb`) is the required face.

`K` is only the escape threshold for the nonstabilizing `∞`-cells; no bound on the proper
stable values is needed for synchronization itself (that bound enters only the later jump
argument, `stableLiftRespects_of_consistent`). -/
theorem exists_syncCover' (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (K : ℕ) :
    ∃ (y : R.LabelledExt) (f : Fin n ↪ Fin y.arity) (_ : f.trans y.tuple = t)
      (hpq : typeMap f y.type = some p),
      ∀ Xi : Cell p.scheme.scheme,
        (R.stableValue t p Xi ≠ ⊤ →
          y.type.someProvisionalValue (mapCell hpq Xi) = R.stableValue t p Xi) ∧
        (p.label Xi = ⊤ → R.stableValue t p Xi = ⊤ →
          ofOrd (α.1 + K) < y.type.someProvisionalValue (mapCell hpq Xi)) := by
  let x : R.LabelledExt := ⟨n, t, p, hpt⟩
  have := RootedCover.isDirectedOrder hcons hcov x
  obtain ⟨y, hy⟩ := (RootedCover.eventually_syncValues hcons hcov x K).exists
  exact ⟨y.1, RootedCover.emb y, RootedCover.emb_trans y, RootedCover.emb_typeMap y, hy⟩

/-- The synchronizing cover, in its original interface.  The stable-value bound `hK` was never
used; it is retained only for compatibility (see `exists_syncCover'`). -/
theorem exists_syncCover (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (K : ℕ)
    (_hK : ∀ Xi : Cell p.scheme.scheme,
      R.stableValue t p Xi ≠ ⊤ → R.stableValue t p Xi ≤ ofOrd (α.1 + K)) :
    ∃ (y : R.LabelledExt) (f : Fin n ↪ Fin y.arity) (_ : f.trans y.tuple = t)
      (hpq : typeMap f y.type = some p),
      ∀ Xi : Cell p.scheme.scheme,
        (R.stableValue t p Xi ≠ ⊤ →
          y.type.someProvisionalValue (mapCell hpq Xi) = R.stableValue t p Xi) ∧
        (p.label Xi = ⊤ → R.stableValue t p Xi = ⊤ →
          ofOrd (α.1 + K) < y.type.someProvisionalValue (mapCell hpq Xi)) :=
  exists_syncCover' hcons hcov hpt K

/-- **Gate 3, the decisive theorem — Lemma 5.3.10's semantic half**: stable
labels respect their unchanged semantics. Monotone natural observations on a
finite coordinate set synchronize, and one sufficiently high jump reconstructs
their completed-band supremum from a lawful finite observation.

Only source exact parent consistency and initial-segment covering are used.
The finite-vector argument is shared and topology-free; the occurrence-level
synchronizing-cover interface remains available for its other clients.
Successor modelhood is a separate result. -/
theorem stableLiftRespects_of_consistent (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => R.stableValue t p Xi) :=
  stableLiftRespects_of_finiteJump hcons hcov hpt

/-- Gate 3 in its original interface: the source is a model. -/
theorem stableLiftRespects (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) :
    RespectsSemantics p.scheme.rows (fun Xi => R.stableValue t p Xi) :=
  stableLiftRespects_of_consistent hR.consistent hR.covering hpt

/-! ### Gates 4–6: the stable type, the realization, the model clauses

The stable type and the stabilized realization are built from exact parent consistency and
initial-segment covering of the source alone (`stableLiftTypeOf`, `stableLiftOf`); the
model-hypothesis names `stableLiftType`, `stableLift` are definitional wrappers, so every
existing statement about them is unchanged. -/

/-- **Gate 4: the stable lift of a realized type** — same scheme and rows, labels the stable
values; a genuine stage type of `S^{α+ω}` by gate 3.  Consistency-and-covering form. -/
noncomputable def stableLiftTypeOf (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hpt : R.eval t = some p) : S (α.1 + Ordinal.omega0) n where
  scheme := p.scheme
  label Xi := R.stableValue t p Xi
  label_bound Xi := by
    rcases R.hasStableValue_stableValue t p Xi with ⟨hlt, -⟩ | ⟨heq, -⟩
    · exact Or.inl hlt
    · exact Or.inr heq
  respects := stableLiftRespects_of_consistent hcons hcov hpt

/-- **Gate 4** in its original interface: the source is a model. -/
noncomputable def stableLiftType (hR : R.IsModel) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hpt : R.eval t = some p) : S (α.1 + Ordinal.omega0) n :=
  stableLiftTypeOf hR.consistent hR.covering t p hpt

/-- Stable values truncate to the source labels. -/
theorem truncExt_stableValue (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (Xi : Cell p.scheme.scheme) :
    truncExt α.1 (R.stableValue t p Xi) = p.label Xi := by
  by_cases htop : p.label Xi = ⊤
  · rw [truncExt_eq_top_of_ge (le_stableValue_of_top hpt htop), htop]
  · rw [stableValue_of_ne_top hcons hcov hpt htop]
    exact truncExt_id_of_lt ((p.label_bound Xi).resolve_right htop)

section Of
variable (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering)

/-- The stable lift reduces literally to the source type. -/
theorem reduceType_stableLiftTypeOf {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (hle : α.1 ≤ α.1 + Ordinal.omega0) :
    reduceType α.2 hle (stableLiftTypeOf hcons hcov t p hpt) = p :=
  StageType.ext rfl (heq_of_eq (funext fun Xi => truncExt_stableValue hcons hcov hpt Xi))

/-- **The stabilized realization `M⁺`**: label exactly the source-defined tuples, by their
stable lifts.  Consistency-and-covering form. -/
noncomputable def stableLiftOf : KnightRealization α.nextBlock M where
  eval {_n} t :=
    match h : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h)

theorem stableLiftOf_eval_none {n : ℕ} {t : Fin n ↪ M}
    (h : R.eval t = none) : (stableLiftOf hcons hcov).eval t = none := by
  change (match h' : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h')) = none
  split
  · rfl
  · next p' h' => rw [h] at h'; cases h'

theorem stableLiftOf_eval_some {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (h : R.eval t = some p) :
    (stableLiftOf hcons hcov).eval t = some (stableLiftTypeOf hcons hcov t p h) := by
  change (match h' : R.eval t with
    | none => none
    | some p => some (stableLiftTypeOf hcons hcov t p h')) = _
  split
  · next h' => rw [h] at h'; cases h'
  · next p' h' =>
      have : p' = p := Option.some_injective _ (h'.symm.trans h)
      subst this
      rfl

/-- The inverse eval equation. -/
theorem stableLiftOf_eval_eq_some {n : ℕ} {t : Fin n ↪ M}
    {q : S α.nextBlock.1 n} (h : (stableLiftOf hcons hcov).eval t = some q) :
    ∃ (p : S α.1 n) (hp : R.eval t = some p), q = stableLiftTypeOf hcons hcov t p hp := by
  by_cases hs : (R.eval t).isSome
  · obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hs
    refine ⟨p, hp, ?_⟩
    rw [stableLiftOf_eval_some hcons hcov hp] at h
    exact (Option.some_injective _ h).symm
  · rw [Option.not_isSome_iff_eq_none] at hs
    rw [stableLiftOf_eval_none hcons hcov hs] at h
    cases h

/-- **The reduct of the stabilized realization is literally the source.** -/
theorem stableLiftOf_reduct : (stableLiftOf hcons hcov).reduct α.le_nextBlock = R := by
  apply Realization.ext
  intro n t
  rw [Realization.reduct_eval]
  by_cases hs : (R.eval t).isSome
  · obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hs
    rw [stableLiftOf_eval_some hcons hcov hp, hp]
    change some (reduceType α.2 α.le_nextBlock (stableLiftTypeOf hcons hcov t p hp)) = some p
    exact congrArg some (reduceType_stableLiftTypeOf hcons hcov hp α.le_nextBlock)
  · rw [Option.not_isSome_iff_eq_none] at hs
    rw [stableLiftOf_eval_none hcons hcov hs, hs]
    rfl

/-- **Exact parent consistency of the stabilized realization** (gate 2's face naturality at
the level of evaluations). -/
theorem stableLiftOf_consistent : (stableLiftOf hcons hcov).IsExactParentConsistent := by
  intro m n t q' f hq'
  obtain ⟨p, hp, rfl⟩ := stableLiftOf_eval_eq_some hcons hcov hq'
  have hRf := hcons t p f hp
  change (stableLiftOf hcons hcov).eval (f.trans t) =
    typeMap f (stableLiftTypeOf hcons hcov t p hp)
  by_cases hr : Finset.univ.image f ∈ p.scheme.scheme.plan
  · -- the face is visible: both sides are the stable lift of the restricted type
    have hRf' : R.eval (f.trans t) = some (p.restrictFace f hr) := by
      rw [hRf]
      exact typeMap_eq_some f p hr
    rw [stableLiftOf_eval_some hcons hcov hRf',
      typeMap_eq_some f (stableLiftTypeOf hcons hcov t p hp) hr]
    congr 1
    refine StageType.ext rfl (heq_of_eq (funext fun Xi => ?_))
    have hpq : typeMap f p = some (p.restrictFace f hr) := typeMap_eq_some f p hr
    exact (stableValue_mapCell hcons hcov hRf' hp (rfl : f.trans t = f.trans t) hpq Xi).symm
  · -- the face is invisible: both sides are undefined
    have h3 : typeMap f p = none := by
      by_contra hne
      obtain ⟨q'', hq''⟩ := Option.ne_none_iff_exists'.mp hne
      exact hr ((typeMap_isSome_iff f p).mp (by rw [hq'']; rfl))
    have h4 : typeMap f (stableLiftTypeOf hcons hcov t p hp) = none := by
      by_contra hne
      obtain ⟨q'', hq''⟩ := Option.ne_none_iff_exists'.mp hne
      exact hr ((typeMap_isSome_iff f (stableLiftTypeOf hcons hcov t p hp)).mp
        (by rw [hq'']; rfl))
    have hRf' : R.eval (f.trans t) = none := by
      rw [hRf]
      exact h3
    rw [stableLiftOf_eval_none hcons hcov hRf']
    exact h4.symm

/-- Covering of the stabilized realization. -/
theorem stableLiftOf_covering : (stableLiftOf hcons hcov).IsInitialSegmentCovering := by
  intro n t
  obtain ⟨k, s, hs, hsome⟩ := hcov t
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hsome
  refine ⟨k, s, hs, ?_⟩
  rw [stableLiftOf_eval_some hcons hcov hp]
  rfl

end Of

/-! #### The model-hypothesis interface, as definitional wrappers -/

/-- The stable lift reduces literally to the source type. -/
theorem reduceType_stableLiftType (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) (hle : α.1 ≤ α.1 + Ordinal.omega0) :
    reduceType α.2 hle (stableLiftType hR t p hpt) = p :=
  reduceType_stableLiftTypeOf hR.consistent hR.covering hpt hle

/-- **The stabilized realization `M⁺`**, in its original interface: the source is a model. -/
noncomputable def stableLift (hR : R.IsModel) : KnightRealization α.nextBlock M :=
  stableLiftOf hR.consistent hR.covering

theorem stableLift_eval_none (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M}
    (h : R.eval t = none) : (stableLift hR).eval t = none :=
  stableLiftOf_eval_none hR.consistent hR.covering h

theorem stableLift_eval_some (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (h : R.eval t = some p) :
    (stableLift hR).eval t = some (stableLiftType hR t p h) :=
  stableLiftOf_eval_some hR.consistent hR.covering h

/-- The inverse eval equation. -/
theorem stableLift_eval_eq_some (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M}
    {q : S α.nextBlock.1 n} (h : (stableLift hR).eval t = some q) :
    ∃ (p : S α.1 n) (hp : R.eval t = some p), q = stableLiftType hR t p hp :=
  stableLiftOf_eval_eq_some hR.consistent hR.covering h

/-- **The reduct of the stabilized realization is literally the source.** -/
theorem stableLift_reduct (hR : R.IsModel) :
    (stableLift hR).reduct α.le_nextBlock = R :=
  stableLiftOf_reduct hR.consistent hR.covering

/-- **Exact parent consistency of the stabilized realization** (gate 2's face naturality at
the level of evaluations). -/
theorem stableLift_consistent (hR : R.IsModel) :
    (stableLift hR).IsExactParentConsistent :=
  stableLiftOf_consistent hR.consistent hR.covering

/-- Covering of the stabilized realization. -/
theorem stableLift_covering (hR : R.IsModel) :
    (stableLift hR).IsInitialSegmentCovering :=
  stableLiftOf_covering hR.consistent hR.covering

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.StableActualLabelling
section _Consolidated_022

/-! # Stable labels as an evaluator, before stable modelhood

Lawfulness needs consistency and covering of the source. Literal restriction
compatibility needs only consistency. No occurrence supply for the stable lift
or modelhood of that lift is used here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.KnightRealization
open TypeTower StageType
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Stable labels form a lawful evaluator of actual source occurrences. -/
def stableActualLabelling (hcons : W.IsExactParentConsistent)
    (hcov : W.IsInitialSegmentCovering) : W.ActualLabelling where
  label := W.stableValue
  lawful := by intro n u p hp; exact stableLiftRespects_of_consistent hcons hcov hp
  mapCell := by
    intro n m u p v q hv f hfu hpq d
    exact stableValue_mapCell' hcons hv hfu hpq d

end
end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.VisibleFaceOneStep
section _Consolidated_023

/-! # Visible faces have one-coordinate visible superfaces

Every proper visible face in an amalgamation plan lies below a visible face obtained by
adding exactly one coordinate — the plan kernel that iterates the paper's literal one-point
Proposition 7.3.3 (`Knight/OnePointRootedExtension.lean`).  Reviewer probe (2026-09-04),
graduated.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.AmalgamationPlan.Plan

variable {alpha : Type*} [DecidableEq alpha]

theorem IsPlan.exists_visible_card_succ_superface
    {A : Finset alpha} {P : Finset (Finset alpha)}
    (hP : IsPlan A P) {B : Finset alpha} (hB : B ∈ P) (hne : B ≠ A) :
    ∃ C : Finset alpha, C ∈ P ∧ B ⊂ C ∧ C.card = B.card + 1 := by
  induction hP generalizing B with
  | empty =>
      simp only [Finset.mem_singleton] at hB
      exact absurd hB hne
  | singleton a =>
      simp only [Finset.mem_insert, Finset.mem_singleton] at hB
      rcases hB with rfl | hB
      · refine ⟨{a}, by simp, ?_, by simp⟩
        exact Finset.ssubset_iff_subset_ne.mpr ⟨Finset.empty_subset _, by simp⟩
      · exact absurd hB hne
  | @step A a b Q R P ha hb hab hQ hR h_inter h_restr hP ihQ ihR =>
      subst hP
      simp only [Finset.mem_union, Finset.mem_singleton] at hB
      rcases hB with (hBQ | hBR) | hBA
      · by_cases htop : B = A.erase a
        · subst B
          refine ⟨A, by simp, ?_, ?_⟩
          · exact Finset.ssubset_iff_subset_ne.mpr
              ⟨Finset.erase_subset _ _, fun h =>
                Finset.notMem_erase a A (by rw [h]; exact ha)⟩
          · exact (Finset.card_erase_add_one ha).symm
        · obtain ⟨C, hCQ, hBC, hcard⟩ := ihQ hBQ htop
          exact ⟨C, by simp [hCQ], hBC, hcard⟩
      · by_cases htop : B = A.erase b
        · subst B
          refine ⟨A, by simp, ?_, ?_⟩
          · exact Finset.ssubset_iff_subset_ne.mpr
              ⟨Finset.erase_subset _ _, fun h =>
                Finset.notMem_erase b A (by rw [h]; exact hb)⟩
          · exact (Finset.card_erase_add_one hb).symm
        · obtain ⟨C, hCR, hBC, hcard⟩ := ihR hBR htop
          exact ⟨C, by simp [hCR], hBC, hcard⟩
      · exact absurd hBA hne

end VaughtConjecture.AmalgamationPlan.Plan

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.CoatomFaceLift
section _Consolidated_024

/-! # Finite coface lifting from coatom amalgamation

The finite consequences of `MaximalCoatomAmalgamationSupply`: zero-padded
face lifting, exact-pair amalgamation, and uniformity/high-grade cofaces.
Their statements and namespaces are unchanged. The Henkin model-existence
and spectrum applications remain in `CoatomHenkinBridge`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open StageType TypeTower Cardinal
namespace FixedHeight
variable {α : Ordinal.{0}}

/-! ### Face-embedding algebra -/

theorem extendFace_trans {k n N : ℕ} (e : Fin k ↪ Fin n) (h : Fin n ↪ Fin N) :
    (extendFace e).trans (extendFace h) = extendFace (e.trans h) := by
  refine Function.Embedding.ext fun i => ?_
  induction i using Fin.lastCases with
  | last => simp
  | cast i => simp

theorem castSuccEmb_trans_extendFace {n N : ℕ} (g : Fin n ↪ Fin N) :
    (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)).trans (extendFace g) = g.trans Fin.castSuccEmb := by
  refine Function.Embedding.ext fun i => ?_
  simp [Fin.castSuccEmb_apply]

/-- The image of an embedding of `Fin n` into itself is everything. -/
theorem image_univ_eq_univ_of_card {n : ℕ} (g : Fin n ↪ Fin n) :
    Finset.univ.image g = Finset.univ :=
  Finset.eq_univ_of_card _ (by rw [Finset.card_image_of_injective _ g.injective]; simp)

/-- The coatom pair of one step of the chain: the second coatom is the initial face (the
enlarged master face), the first is the one-point extension of the lower-face embedding `e`;
the common lower face enters the first along `castSuccEmb` and the second along `e`. -/
def _root_.VaughtConjecture.Knight.CoatomPair.step {n : ℕ} (e : Fin n ↪ Fin (n + 1)) :
    CoatomPair n where
  f₁ := extendFace e
  f₂ := Fin.castSuccEmb
  g₁ := Fin.castSuccEmb
  g₂ := e
  comm := castSuccEmb_trans_extendFace e
  ne := by
    intro h
    have hl : Fin.last (n + 1) ∈ Finset.univ.image (extendFace e) :=
      Finset.mem_image.mpr ⟨Fin.last n, Finset.mem_univ _, extendFace_last e⟩
    rw [h] at hl
    obtain ⟨k, -, hk⟩ := Finset.mem_image.mp hl
    exact (Fin.castSucc_lt_last k).ne hk

/-! ### The zero-padded face lift -/

/-- **The zero-padded face lift**, by induction on the codimension `m` of the face. -/
theorem pinnedCofaceLift (H : MaximalCoatomAmalgamationSupply α) :
    ∀ (m : ℕ) {N n : ℕ}, N = n + m → ∀ (P : S α N) (g : Fin n ↪ Fin N) (p : S α n),
      typeMap g P = some p → ∀ q : S α (n + 1), IsCoface p q →
        ∃ Q : S α (N + 1), IsCoface P Q ∧ typeMap (extendFace g) Q = some q := by
  intro m
  induction m with
  | zero =>
    intro N n hN P g p hg q hq
    subst hN
    -- `g` is a permutation; relabel `q` along the inverse of `extendFace g`.
    have hgbij : Function.Bijective g := Finite.injective_iff_bijective.mp g.injective
    let σg := Equiv.ofBijective g hgbij
    have hσbij : Function.Bijective (extendFace g) :=
      Finite.injective_iff_bijective.mp (extendFace g).injective
    let σ := Equiv.ofBijective (extendFace g) hσbij
    have hvis : Finset.univ.image σ.symm.toEmbedding ∈ q.scheme.scheme.plan := by
      rw [image_univ_eq_univ_of_card]
      exact q.scheme.scheme.isPlan.domain_mem
    refine ⟨q.restrictFace σ.symm.toEmbedding hvis, ?_, ?_⟩
    · have hQ := typeMap_eq_some σ.symm.toEmbedding q hvis
      change typeMap Fin.castSuccEmb (q.restrictFace σ.symm.toEmbedding hvis) = some P
      rw [typeMap_trans _ _ q _ hQ]
      have hcomp : Fin.castSuccEmb.trans σ.symm.toEmbedding =
          σg.symm.toEmbedding.trans Fin.castSuccEmb := by
        refine Function.Embedding.ext fun j => ?_
        change σ.symm (Fin.castSucc j) = Fin.castSucc (σg.symm j)
        apply σ.injective
        rw [Equiv.apply_symm_apply]
        change Fin.castSucc j = extendFace g (Fin.castSucc (σg.symm j))
        rw [extendFace_castSucc]
        congr 1
        exact (Equiv.apply_symm_apply σg j).symm
      rw [hcomp, ← typeMap_trans _ _ q p hq, typeMap_trans _ _ P p hg]
      have hid : σg.symm.toEmbedding.trans g = Function.Embedding.refl _ := by
        refine Function.Embedding.ext fun j => ?_
        exact Equiv.apply_symm_apply σg j
      rw [hid, typeMap_refl]
    · have hQ := typeMap_eq_some σ.symm.toEmbedding q hvis
      rw [typeMap_trans _ _ q _ hQ]
      have hid : (extendFace g).trans σ.symm.toEmbedding = Function.Embedding.refl _ := by
        refine Function.Embedding.ext fun j => ?_
        exact Equiv.symm_apply_apply σ j
      rw [hid, typeMap_refl]
  | succ m ih =>
    intro N n hN P g p hg q hq
    -- the face is visible and proper; take a one-point visible superface `C`
    have hB : Finset.univ.image g ∈ P.scheme.scheme.plan :=
      (typeMap_isSome_iff g P).mp (by rw [hg]; rfl)
    have hBne : Finset.univ.image g ≠ Finset.univ := by
      intro h
      have := congrArg Finset.card h
      rw [Finset.card_image_of_injective _ g.injective] at this
      simp at this
      omega
    obtain ⟨C, hC, hBC, hcard⟩ :=
      P.scheme.scheme.isPlan.exists_visible_card_succ_superface hB hBne
    rw [Finset.card_image_of_injective _ g.injective, Finset.card_univ, Fintype.card_fin] at hcard
    -- enumerate `C` and factor `g` through it
    let h : Fin (n + 1) ↪ Fin N := (C.orderEmbOfFin hcard).toEmbedding
    have hrange : Finset.univ.image h = C := by
      apply Finset.coe_injective
      rw [Finset.coe_image, Finset.coe_univ, Set.image_univ]
      exact Finset.range_orderEmbOfFin C hcard
    have hmem : ∀ i, g i ∈ C := fun i =>
      hBC.subset (Finset.mem_image_of_mem _ (Finset.mem_univ i))
    let e : Fin n ↪ Fin (n + 1) :=
      ⟨fun i => (C.orderIsoOfFin hcard).symm ⟨g i, hmem i⟩, fun i j hij => by
        have := congrArg (fun x => ((C.orderIsoOfFin hcard) x).1) hij
        simp only [OrderIso.apply_symm_apply] at this
        exact g.injective this⟩
    have hfactor : e.trans h = g := by
      refine Function.Embedding.ext fun i => ?_
      change (C.orderEmbOfFin hcard) ((C.orderIsoOfFin hcard).symm ⟨g i, hmem i⟩) = g i
      rw [← Finset.coe_orderIsoOfFin_apply, OrderIso.apply_symm_apply]
    have hC' : Finset.univ.image h ∈ P.scheme.scheme.plan := by rwa [hrange]
    have hp' := typeMap_eq_some h P hC'
    set p' := P.restrictFace h hC' with hp'def
    have hep : typeMap e p' = some p := by
      rw [typeMap_trans _ _ P p' hp', hfactor]; exact hg
    -- one coatom amalgamation: `q` and `p'` over `p`
    obtain ⟨Q', hQ', -⟩ := H n (CoatomPair.step e) q p' ⟨p, hq, hep⟩
    have hQ'₁ : typeMap (extendFace e) Q' = some q := hQ'.face₁
    have hQ'₂ : IsCoface p' Q' := hQ'.face₂
    -- lift `Q'` over the enlarged face by the induction hypothesis
    obtain ⟨Q, hQP, hQh⟩ := ih (N := N) (n := n + 1) (by omega) P h p' hp' Q' hQ'₂
    refine ⟨Q, hQP, ?_⟩
    rw [← hfactor, ← extendFace_trans, ← typeMap_trans _ _ Q Q' hQh]
    exact hQ'₁

/-- **Rung 1 from the receiver**: the pinned coface supply. -/
theorem pinnedCofaceSupply_of_supply {β : LimitStage}
    (H : MaximalCoatomAmalgamationSupply β.1) : PinnedCofaceSupply β := by
  intro N n P g p hg q hq
  have hle : n ≤ N := by
    have := Fintype.card_le_of_injective g g.injective
    simpa using this
  exact pinnedCofaceLift H (N - n) (by omega) P g p hg q hq

/-- Exact-pair amalgamation (two cofaces of a common base amalgamate) is a theorem from the
receiver — it is the coatom instance of Cor. 4.3.22. -/
theorem exactPairAmalgamation_of_supply {β : LimitStage}
    (H : MaximalCoatomAmalgamationSupply β.1) : ExactPairAmalgamation β :=
  PinnedCofaceSupply.exactPairAmalgamation (pinnedCofaceSupply_of_supply H)

/-! ### The band producer and the master supply -/

/-- A uniformity coface of every base, from the receiver and the seed labelled `γ + 1`. -/
theorem exists_uniformity_coface {β : LimitStage} (H : MaximalCoatomAmalgamationSupply β.1)
    {n : ℕ} (p : S β.1 n) (γ : Ordinal.{0}) (_h1 : Value.IsNonSuccessor γ) (h2 : γ < β.1) :
    ∃ q ∈ UniformityFamily (α := β.1) γ, IsCoface p q := by
  obtain ⟨r, Sig, hr⟩ := exists_successorOneType_of_lt β.2 h2
  refine exists_uniformity_candidate H p r Sig ?_ ?_
  · rw [hr, ExtOrd.ofOrd_le_ofOrd]; exact Order.le_succ γ
  · rw [hr, ExtOrd.ofOrd_lt_ofOrd]; exact (add_lt_add_iff_left γ).mpr Ordinal.one_lt_omega0

/-- A high-grade-dominance coface of every base, from the receiver and the seed labelled
`γ + 1`. -/
theorem exists_highGrade_coface {β : LimitStage} (H : MaximalCoatomAmalgamationSupply β.1)
    {n : ℕ} (p : S β.1 n) (γ : Ordinal.{0}) (h2 : γ < β.1) :
    ∃ q ∈ HighGradeDominanceFamily (α := β.1) γ, IsCoface p q := by
  obtain ⟨r, Sig, hr⟩ := exists_successorOneType_of_lt β.2 h2
  refine exists_highGradeDominance_candidate H p r Sig ?_
  rw [hr, ExtOrd.ofOrd_lt_ofOrd]; exact Order.lt_succ γ

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_024
