/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer013
public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer026
public import VaughtConjecture.Layer028
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer030
public import VaughtConjecture.Layer035

/-!
# `VaughtConjecture.Layer043`

DAG-level consolidated bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.BlockGeometry
section _Consolidated_001

/-! # Block geometry: compatibility import

The elementary schedule and comparison lemmas live in `BlockStages`. This old
entry point also reexports `Rank`, preserving its historical import interface.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ExpansionUniqueness
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.BlockReflection
section _Consolidated_003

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

-- Source: VaughtConjecture.Knight.ModelBookkeeping
section _Consolidated_005

/-! # Automatic model bookkeeping: limit determination, empty evaluation, the zero-band cell

Three facts every consumer of the terminal interface can take for free:

* `KnightRealization.eq_of_forall_reduct_eq` — realizations at a limit stage are determined
  by their reducts along any countable cofinal chain (the realization-level wrapper of
  `StageType.eq_of_forall_reduceType_eq`; the block-indexed form is
  `eq_of_reduct_eq_of_forall_lt` in `ExpansionRigidity`);
* `KnightRealization.exists_eval_empty_at` — every model at any stage labels the empty tuple
  (stage-generic; the adapter the pair-local terminal-code draft needs at the empty root);
* `IsModel.exists_realized_zeroBand_cell` — every block-stage model realizes a cell whose
  label lies in the zero band `[0, ω)`: core clause (3) of the finite-core classification is
  automatic from Uniformity at `0`.

Construction-private (not root-exported).  Reviewer probe (2026-09-03), graduated.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

namespace KnightRealization

variable {M : Type*} {c : ℕ → LimitStage} {δ : LimitStage}

/-- Realizations at a limit are determined by their reducts along any countable cofinal
chain.  This is the realization-level wrapper needed by an expansion-rigidity induction. -/
theorem eq_of_forall_reduct_eq (hδ : ∀ i, c i ≤ δ)
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1)
    {R₁ R₂ : KnightRealization δ M}
    (h : ∀ i, R₁.reduct (hδ i) = R₂.reduct (hδ i)) : R₁ = R₂ := by
  refine Realization.ext fun {n} t => ?_
  cases h₁ : R₁.eval t with
  | none =>
      cases h₂ : R₂.eval t with
      | none => rfl
      | some q₂ =>
          have he := congrArg (fun R : KnightRealization (c 0) M => R.eval t) (h 0)
          simp only [Realization.reduct_eval, h₁, h₂, Option.map_none,
            Option.map_some] at he
          cases he
  | some q₁ =>
      cases h₂ : R₂.eval t with
      | none =>
          have he := congrArg (fun R : KnightRealization (c 0) M => R.eval t) (h 0)
          simp only [Realization.reduct_eval, h₁, h₂, Option.map_none,
            Option.map_some] at he
          cases he
      | some q₂ =>
          have heq : ∀ i, reduceType (c i).2 (hδ i) q₁ =
              reduceType (c i).2 (hδ i) q₂ := by
            intro i
            have he := congrArg (fun R : KnightRealization (c i) M => R.eval t) (h i)
            simp only [Realization.reduct_eval, h₁, h₂, Option.map_some,
              Option.some.injEq] at he
            change reduceType (c i).2 (hδ i) q₁ = reduceType (c i).2 (hδ i) q₂ at he
            exact he
          exact congrArg some (StageType.eq_of_forall_reduceType_eq hδ hcof heq)

end KnightRealization

namespace KnightRealization

variable {rho : Ordinal.{0}} {M : Type*}

/-- Core clause (3) is automatic for every block-stage model: Uniformity at the
zero band supplies an actually realized cell with finite ordinal value. -/
theorem IsModel.exists_realized_zeroBand_cell
    {R : KnightRealization (blockStage rho) M} (hR : R.IsModel) :
    ∃ (n : ℕ) (t : Fin n ↪ M) (q : S (blockStage rho).1 n)
      (d : Cell q.scheme.scheme),
      R.eval t = some q ∧ q.label d ∈ band 0 := by
  have hpos : (0 : Ordinal.{0}) < (blockStage rho).1 :=
    Ordinal.omega0_pos.trans_le
      (by simpa [blockStage_zero] using
        (show (blockStage 0).1 ≤ (blockStage rho).1 from blockStage_zero_le rho))
  obtain ⟨s, hs⟩ := hR.exists_slot_mem_band 0 (Or.inl rfl) hpos
  rcases s with ⟨n, t, d⟩
  change slotValue (R.eval t) d ∈ band 0 at hs
  generalize he : R.eval t = o at d hs
  cases o with
  | none =>
      exact d.elim
  | some q =>
      exact ⟨n, t, q, d, he, hs⟩

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.PairedTrace
section _Consolidated_006

/-! # The paired provenance trace (#57/#47 terminal boundary — vocabulary)

The pairing vocabulary of the based-Karp extension experiment, graduated to main: the
construction-private relation between two code-matched stopped witnesses whose members are
concrete per-node data — never `HasCommonChart` certificates.  This implements the #178
correction: *provenance constructs the relation; `HasCommonChart` is only a projection*
(`PairedCover.hasCommonChart_sources`).

Provenance: re-homed verbatim (minus the quarantined `HighCandidate` context) from
`VaughtConjecture/Knight/BasedKarp.lean` on `origin/e7/based-karp` (PR #195); the
`exactParent_typeMap` spelling is re-proved from mainline material (it was a one-line
unfolding in `PartialDensity.lean` on `origin/e7/high-candidate`, PR #194).  The supplies
and the compiled equivalence over this vocabulary are `Knight/TraceBoundary.lean`.

## The pairing objects

* `PairedCover` — one node: a common finite arity, one labelled cover of each witness
  (`W₁.LabelledExt` / `W₂.LabelledExt` data, unbundled to share the arity), and the single
  cross-model field `red_eq`: the two labels have EQUAL source reductions (a carrier-free
  stage type at `blockStage 0`).  Target-stage labels are NOT compared — only their
  reductions enter the chart projection, and the witnesses may sit at different stages.
* `PairedStep` — one trace letter: ONE shared embedding under which both covers restrict to
  the previous node, tuples and labels.  The label restrictions are DERIVED data:
  `PairedStep.ofEmb` shows exact parent consistency of the two witnesses reconstructs them
  from the tuple restrictions alone, so the genuine step datum is the shared embedding.
* `PairedTrace` — the construction-private provenance word: the reflexive-transitive
  data-carrying closure of `PairedStep` from a seed node.  `PairedTrace.seed_le` projects the
  composite shared embedding (every traced node carries the seed as a matched face);
  `PairedTrace.swap` mirrors a trace (back = symmetry, as the producer-word design demands).
* Seeding (`exists_pairedSeed_of_code_matched`): two stopped receipts with EQUAL COMPLETE
  codes (`StopCode`: run level, cutoff, both source labels, `⊤`-witness) seed the relation —
  the receipt face pair and copy pair, matched by code equality through the literal
  `reduct_base` links, with the shared embedding `Fin.castSuccEmb` between them.  Membership
  is by construction only; no `HasCommonChart` premise anywhere.

## The unconditional transfer content

`red_agree_on_base`: for ANY evaluated right cover extending a node's right occurrence along
the shared embedding, its source reduction agrees with the left cover's on EVERY base-face
cell — exact parent consistency of both witnesses plus the node's `red_eq`.  Whatever
residual transfer question is asked of a paired trace (`Knight/TraceBoundary.lean`) is
therefore confined to the label cells meeting the FRESH coordinates.

**Mainline placement**: this module is deliberately NOT root-exported (the
`TopProduction`/`StoppedReceipt` precedent): it is construction-facing vocabulary, imported
by `Knight/TraceBoundary.lean`.  It imports only mainline modules.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

/-- Exact parent consistency, `typeMap`-spelled (the tower's `pull` is `typeMap`,
definitionally).  Re-proved from the mainline definition; the original one-liner is
`PartialDensity.lean` on `origin/e7/high-candidate` (PR #194). -/
theorem exactParent_typeMap {γ : LimitStage} {M : Type w} {B : KnightRealization γ M}
    (hB : B.IsExactParentConsistent) {n k : ℕ} (t : Fin n ↪ M) (q : S γ.1 n)
    (f : Fin k ↪ Fin n) (hq : B.eval t = some q) : B.eval (f.trans t) = typeMap f q :=
  hB t q f hq

/-! ### The paired node: two labelled covers with equal source reductions -/

/-- **One node of the paired provenance trace**: a labelled cover of each witness at one
common finite arity, whose labels have EQUAL source reductions — the single cross-model
field, a carrier-free stage type at the base stage.  Target-stage labels are never compared
(the witnesses may even sit at different stages); everything the chart projection consumes
is the shared reduction.  Membership in the pairing relation is by construction
(`PairedTrace`), never by `HasCommonChart` — the chart certificate is the PROJECTION
`hasCommonChart_sources`. -/
structure PairedCover {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
    (hβ₁ : blockStage 0 ≤ β₁) (hβ₂ : blockStage 0 ≤ β₂)
    (W₁ : KnightRealization β₁ M₁) (W₂ : KnightRealization β₂ M₂) where
  /-- The common finite arity of the two covers. -/
  arity : ℕ
  /-- The left occurrence. -/
  tuple₁ : Fin arity ↪ M₁
  /-- The right occurrence. -/
  tuple₂ : Fin arity ↪ M₂
  /-- The left target-stage label. -/
  type₁ : S β₁.1 arity
  /-- The right target-stage label. -/
  type₂ : S β₂.1 arity
  /-- The left cover is actually evaluated in the left witness. -/
  eval₁ : W₁.eval tuple₁ = some type₁
  /-- The right cover is actually evaluated in the right witness. -/
  eval₂ : W₂.eval tuple₂ = some type₂
  /-- **The matching field**: the two labels have equal source reductions. -/
  red_eq : reduceType (blockStage 0).2 hβ₁ type₁ = reduceType (blockStage 0).2 hβ₂ type₂

namespace PairedCover

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- The left cover, as a labelled cover of the left witness. -/
def left (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : W₁.LabelledExt :=
  ⟨nd.arity, nd.tuple₁, nd.type₁, nd.eval₁⟩

/-- The right cover, as a labelled cover of the right witness. -/
def right (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : W₂.LabelledExt :=
  ⟨nd.arity, nd.tuple₂, nd.type₂, nd.eval₂⟩

/-- The shared source label of the node — the common reduction. -/
noncomputable def sourceType (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : S (blockStage 0).1 nd.arity :=
  reduceType (blockStage 0).2 hβ₁ nd.type₁

/-- The shared source label read from the right side. -/
theorem sourceType_eq_right (nd : PairedCover hβ₁ hβ₂ W₁ W₂) :
    nd.sourceType = reduceType (blockStage 0).2 hβ₂ nd.type₂ :=
  nd.red_eq

/-- The left source realizes the shared source label over the left occurrence — read
through the literal reduct link. -/
theorem source_eval₁ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) (hred₁ : W₁.reduct hβ₁ = R₁) :
    R₁.eval nd.tuple₁ = some nd.sourceType := by
  rw [← hred₁, Realization.reduct_eval, nd.eval₁]; rfl

/-- The right source realizes the SAME shared source label over the right occurrence. -/
theorem source_eval₂ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) (hred₂ : W₂.reduct hβ₂ = R₂) :
    R₂.eval nd.tuple₂ = some nd.sourceType := by
  rw [← hred₂, Realization.reduct_eval, nd.eval₂, sourceType_eq_right]; rfl

/-- **The chart projection** — a theorem about paired nodes, never a premise: the two
source occurrences carry one common full chart, the shared source label. -/
theorem hasCommonChart_sources (nd : PairedCover hβ₁ hβ₂ W₁ W₂)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    HasCommonChart R₁ R₂ nd.tuple₁ nd.tuple₂ :=
  hasCommonChart_of_eval_eq_some (nd.source_eval₁ hred₁) (nd.source_eval₂ hred₂)

/-- The mirrored node: back is symmetry. -/
def swap (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : PairedCover hβ₂ hβ₁ W₂ W₁ :=
  ⟨nd.arity, nd.tuple₂, nd.tuple₁, nd.type₂, nd.type₁, nd.eval₂, nd.eval₁, nd.red_eq.symm⟩

@[simp] theorem swap_swap (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.swap = nd := rfl

@[simp] theorem swap_arity (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.arity = nd.arity := rfl

@[simp] theorem swap_tuple₁ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.tuple₁ = nd.tuple₂ :=
  rfl

@[simp] theorem swap_tuple₂ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.tuple₂ = nd.tuple₁ :=
  rfl

end PairedCover

/-! ### The paired step and the provenance trace -/

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- **One trace letter**: both covers of the new node restrict to the old node under ONE
shared embedding — tuples and labels.  The genuine datum is the shared embedding: the label
restrictions are reconstructed from the tuple restrictions by exact parent consistency
(`ofEmb`), and each side separately is the labelled-cover order of its witness (`left_le` /
`right_le`). -/
structure PairedStep (nd nd' : PairedCover hβ₁ hβ₂ W₁ W₂) where
  /-- The shared embedding of the old node into the new. -/
  emb : Fin nd.arity ↪ Fin nd'.arity
  /-- The left tuples restrict. -/
  trans₁ : emb.trans nd'.tuple₁ = nd.tuple₁
  /-- The left labels restrict. -/
  map₁ : typeMap emb nd'.type₁ = some nd.type₁
  /-- The right tuples restrict — along the SAME embedding. -/
  trans₂ : emb.trans nd'.tuple₂ = nd.tuple₂
  /-- The right labels restrict — along the SAME embedding. -/
  map₂ : typeMap emb nd'.type₂ = some nd.type₂

namespace PairedStep

variable {nd nd' : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The left projection of a step is the labelled-cover order of the left witness. -/
theorem left_le (st : PairedStep nd nd') : nd.left ≤ nd'.left :=
  ⟨st.emb, st.trans₁, st.map₁⟩

/-- The right projection of a step is the labelled-cover order of the right witness. -/
theorem right_le (st : PairedStep nd nd') : nd.right ≤ nd'.right :=
  ⟨st.emb, st.trans₂, st.map₂⟩

/-- **The label restrictions are derived data**: exact parent consistency of the two
witnesses reconstructs `map₁`/`map₂` from the tuple restrictions alone — the genuine step
datum is the shared embedding.  (In particular target-stage label MATCHING is never a step
obligation.) -/
def ofEmb (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (emb : Fin nd.arity ↪ Fin nd'.arity) (h₁ : emb.trans nd'.tuple₁ = nd.tuple₁)
    (h₂ : emb.trans nd'.tuple₂ = nd.tuple₂) : PairedStep nd nd' where
  emb := emb
  trans₁ := h₁
  map₁ := by
    have h := exactParent_typeMap hW₁c nd'.tuple₁ nd'.type₁ emb nd'.eval₁
    rw [h₁, nd.eval₁] at h
    exact h.symm
  trans₂ := h₂
  map₂ := by
    have h := exactParent_typeMap hW₂c nd'.tuple₂ nd'.type₂ emb nd'.eval₂
    rw [h₂, nd.eval₂] at h
    exact h.symm

/-- The mirrored step. -/
def swap (st : PairedStep nd nd') : PairedStep nd.swap nd'.swap :=
  ⟨st.emb, st.trans₂, st.map₂, st.trans₁, st.map₁⟩

end PairedStep

/-- **The provenance trace** — the construction-private pairing relation, data-carrying:
the reflexive-transitive closure of `PairedStep` from a seed node.  Each letter records the
appended node and its shared embedding; nothing existential is stored, so the trace survives
elimination and is exactly the State a producer-word/`ExtensionPresentation` packaging
consumes.  Membership is by construction only. -/
inductive PairedTrace (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    PairedCover hβ₁ hβ₂ W₁ W₂ → Type (max 1 w) where
  /-- The seed is traced. -/
  | refl : PairedTrace s s
  /-- Append one paired step. -/
  | step {a b : PairedCover hβ₁ hβ₂ W₁ W₂} :
      PairedTrace s a → PairedStep a b → PairedTrace s b

namespace PairedTrace

variable {s : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The mirrored trace: back is symmetry of the construction. -/
def swap : ∀ {nd : PairedCover hβ₁ hβ₂ W₁ W₂},
    PairedTrace s nd → PairedTrace s.swap nd.swap
  | _, .refl => .refl
  | _, .step tr st => .step tr.swap st.swap

/-- **Provenance projection**: every traced node carries the seed as a matched face under
ONE composite shared embedding — tuples and labels, both sides. -/
theorem seed_le {nd : PairedCover hβ₁ hβ₂ W₁ W₂} (tr : PairedTrace s nd) :
    ∃ f : Fin s.arity ↪ Fin nd.arity,
      f.trans nd.tuple₁ = s.tuple₁ ∧ f.trans nd.tuple₂ = s.tuple₂ ∧
      typeMap f nd.type₁ = some s.type₁ ∧ typeMap f nd.type₂ = some s.type₂ := by
  induction tr with
  | refl =>
    exact ⟨Function.Embedding.refl _, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, typeMap_refl _, typeMap_refl _⟩
  | step tr st ih =>
    obtain ⟨f, hf₁, hf₂, hm₁, hm₂⟩ := ih
    refine ⟨f.trans st.emb, ?_, ?_, ?_, ?_⟩
    · rw [Function.Embedding.trans_assoc, st.trans₁]; exact hf₁
    · rw [Function.Embedding.trans_assoc, st.trans₂]; exact hf₂
    · rw [← typeMap_trans f st.emb _ _ st.map₁]; exact hm₁
    · rw [← typeMap_trans f st.emb _ _ st.map₂]; exact hm₂

end PairedTrace

/-! ### Base-face pinning: the unconditional half of any transfer -/

/-- **Base-face pinning, unconditional**: for ANY evaluated right cover extending the
node's right occurrence along the shared embedding, its source reduction agrees with the
left cover's on EVERY base-face cell (`typeMap` along the shared embedding) — exact parent
consistency of both witnesses plus the node's `red_eq`.  Any residual transfer question over
a paired trace (`Knight/TraceBoundary.lean`) is therefore confined to the cells meeting the
fresh coordinates. -/
theorem red_agree_on_base (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (nd : PairedCover hβ₁ hβ₂ W₁ W₂) {k : ℕ}
    {f : Fin nd.arity ↪ Fin k} {t : Fin k ↪ M₁} {T : S β₁.1 k}
    (h₁ : f.trans t = nd.tuple₁) (hT : W₁.eval t = some T)
    {t' : Fin k ↪ M₂} {T' : S β₂.1 k}
    (h₂ : f.trans t' = nd.tuple₂) (hT' : W₂.eval t' = some T') :
    typeMap f (reduceType (blockStage 0).2 hβ₂ T')
      = typeMap f (reduceType (blockStage 0).2 hβ₁ T) := by
  have hm₁ : typeMap f T = some nd.type₁ := by
    have h := exactParent_typeMap hW₁c t T f hT
    rw [h₁, nd.eval₁] at h
    exact h.symm
  have hm₂ : typeMap f T' = some nd.type₂ := by
    have h := exactParent_typeMap hW₂c t' T' f hT'
    rw [h₂, nd.eval₂] at h
    exact h.symm
  calc typeMap f (reduceType (blockStage 0).2 hβ₂ T')
      = (typeMap f T').map (reduceType (blockStage 0).2 hβ₂) :=
        typeMap_reduceType_comm (blockStage 0).2 hβ₂ f T'
    _ = some (reduceType (blockStage 0).2 hβ₂ nd.type₂) := by rw [hm₂]; rfl
    _ = some (reduceType (blockStage 0).2 hβ₁ nd.type₁) := congrArg some nd.red_eq.symm
    _ = (typeMap f T).map (reduceType (blockStage 0).2 hβ₁) := by rw [hm₁]; rfl
    _ = typeMap f (reduceType (blockStage 0).2 hβ₁ T) :=
        (typeMap_reduceType_comm (blockStage 0).2 hβ₁ f T).symm

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.SpectrumAssembly
section _Consolidated_007

/-! # Conditional spectrum assembly for Knight's sentence (#61)

The final-assembly façade: everything between the open construction items and
`natModelSpectrum knightSentence = ℵ₁` is glue, and this module compiles all of it.

* `knightNatStopRank` — the intrinsic stopping rank on the actual quotient counted by
  the sentence, `Quotient knightModelSetoid`: descend
  `R ↦ stopRank R.atBlockZero` along `stopRank_eq_of_iso` (rank transport across
  isomorphism, `Iso.reduct`).
* `natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank` — the
  **conditional** final theorem: an injective receipt code on the quotient (the #47/#57
  lane), pointwise totality `knightNatStopRank < ω₁` (the #30/#47 classification lane),
  and cofinality of the stopping ranks in `ω₁` (the #58 lane,
  `Knight/RankCofinality.lean`) give `natModelSpectrum knightSentence = ℵ₁`, via the
  compiled hybrid kernel (`mk_eq_aleph_one_of_code_and_cofinal`, applied through its
  pair-code instantiation `mk_eq_aleph_one_of_pair_code_and_cofinal`) and the
  correspondence `natModelSpectrum_knightSentence`.
* `natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_modelwise_stopRank` — the
  modelwise façade: the rank hypotheses may be supplied directly on concrete
  `KnightNatModel`s; quotient transport is entirely automatic, so the #30/#58 results
  never need to be stated on quotients.

**CONDITIONAL.**  The hypotheses of both final theorems are exactly the open items of
the canonical remaining chain (docs/STATUS.md): the injective (failure level, cutoff)
receipt code (#47/#57), totality of the stopping rank below `ω₁` (#30/#47 +
classification), and rank cofinality's own inputs (#42 model existence + termination,
see `Knight/RankCofinality.lean`).  This module is assembly, not a claim of
completion: it certifies that no hidden correspondence, transport, or universe
obligation remains between those items and the exact spectrum.

**Provenance.**  Extracted from the user's finish-line probe
(`/tmp/VaughtFinishLineProbe.lean`, 2026-08-26, independently typechecked); the
trace-boundary probes of that file are out of scope here.

Construction-private: not exported from the root module (`TopProduction` precedent) —
conditional assembly stays out of the root cone until its hypotheses are discharged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Spectrum Cardinal

theorem blockStage_zero_le_omegaStage : blockStage 0 ≤ omegaStage := by
  rw [blockStage_zero]
  exact le_rfl

/-- The source-stage presentation used by `KnightNatModel`, recast at `blockStage 0`
(the stage of the rank layer, equal to `omegaStage` by `blockStage_zero`). -/
noncomputable def KnightNatModel.atBlockZero (R : KnightNatModel) :
    KnightRealization (blockStage 0) ℕ :=
  R.1.reduct blockStage_zero_le_omegaStage

/-- Rank transport across isomorphism, in the form the quotient descent needs:
isomorphic models have isomorphic block-zero recasts (`Iso.reduct`). -/
theorem KnightNatModel.iso_atBlockZero {R R' : KnightNatModel}
    (hi : Nonempty (R.1.Iso R'.1)) : Nonempty (R.atBlockZero.Iso R'.atBlockZero) := by
  obtain ⟨i⟩ := hi
  exact ⟨i.reduct blockStage_zero_le_omegaStage⟩

/-- **The intrinsic stopping rank on the actual quotient counted by the sentence**:
`stopRank ∘ atBlockZero` descends to `Quotient knightModelSetoid` along
`stopRank_eq_of_iso`. -/
noncomputable def knightNatStopRank : Quotient knightModelSetoid → Ordinal.{0} :=
  Quotient.lift
    (fun R : KnightNatModel =>
      KnightRealization.stopRank R.atBlockZero)
    (fun R R' h => by
      have hi : Nonempty (R.1.Iso R'.1) := knightModelSetoid_r_iff.mp h
      have hi' : Nonempty (R.atBlockZero.Iso R'.atBlockZero) :=
        KnightNatModel.iso_atBlockZero hi
      exact KnightRealization.stopRank_eq_of_iso hi')

@[simp] theorem knightNatStopRank_mk (R : KnightNatModel) :
    knightNatStopRank (Quotient.mk knightModelSetoid R) =
      KnightRealization.stopRank R.atBlockZero := rfl

/-- **Conditional final theorem** (#61 assembly; hypotheses are the open #47/#57, #30/#47,
and #58 items — see the module docstring): an injective receipt code on the quotient,
pointwise `knightNatStopRank < ω₁`, and cofinal stopping ranks give the exact spectrum
`natModelSpectrum knightSentence = ℵ₁`, via `natModelSpectrum_knightSentence` and the
hybrid kernel `mk_eq_aleph_one_of_pair_code_and_cofinal`.  No further glue obligation
remains. -/
theorem natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank
    (code : Quotient knightModelSetoid →
      { δ : Ordinal.{0} // δ < (aleph 1).ord } × ℕ)
    (hinj : Function.Injective code)
    (hlt : ∀ q, knightNatStopRank q < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ q, δ < knightNatStopRank q) :
    Spectrum.natModelSpectrum knightSentence = aleph 1 := by
  rw [natModelSpectrum_knightSentence]
  exact Spectrum.mk_eq_aleph_one_of_pair_code_and_cofinal code hinj
    knightNatStopRank hlt hcof

/-- **Modelwise façade** for the conditional final theorem (#61; same open hypotheses):
the rank hypotheses may be supplied directly on concrete `KnightNatModel`s — as the
#30 totality and #58 cofinality lanes naturally produce them — with quotient transport
entirely automatic. -/
theorem natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_modelwise_stopRank
    (code : Quotient knightModelSetoid →
      { δ : Ordinal.{0} // δ < (aleph 1).ord } × ℕ)
    (hinj : Function.Injective code)
    (hlt : ∀ R : KnightNatModel,
      KnightRealization.stopRank R.atBlockZero < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ R : KnightNatModel,
      δ < KnightRealization.stopRank R.atBlockZero) :
    Spectrum.natModelSpectrum knightSentence = aleph 1 := by
  apply natModelSpectrum_knightSentence_eq_aleph_one_of_code_and_stopRank code hinj
  · intro q
    refine Quotient.inductionOn q ?_
    exact hlt
  · intro δ hδ
    obtain ⟨R, hR⟩ := hcof δ hδ
    exact ⟨Quotient.mk knightModelSetoid R, hR⟩

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.TerminalBase
section _Consolidated_008

/-! # Terminal models: the low-level definitions

`TerminalModel`, the terminal setoid and classes, the block-zero lift, and the reduct map to
the counted classes — extracted from `TerminalClassBound.lean` so that the rank spine can
speak about terminal models without the receipt/Zorn cone.  The surjection onto the counted
classes (linked terminal totality) and the spectrum bounds stay behind in
`TerminalClassBound.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization Cardinal

/-- The terminal models at block `ρ` on `ℕ`. -/
abbrev TerminalModel (ρ : Ordinal.{0}) : Type 1 :=
  {W : KnightRealization (blockStage ρ) ℕ //
    W.IsModel ∧ W.NoProlongationToIn IsModelClass (blockStage_le_succ ρ)}

/-- Terminal models up to isomorphism. -/
noncomputable def terminalSetoid (ρ : Ordinal.{0}) : Setoid (TerminalModel ρ) :=
  (Realization.isoSetoid knightTower (blockStage ρ) ℕ).comap Subtype.val

/-- **The terminal classes at block `ρ`.** -/
abbrev TerminalClass (ρ : Ordinal.{0}) : Type 1 := Quotient (terminalSetoid ρ)

theorem omegaStage_le_blockStage_zero : omegaStage ≤ blockStage 0 :=
  le_of_eq blockStage_zero.symm

/-- Lift a block-`0` realization back to the counted stage (the stages are equal; the
reduct along the equality changes no label). -/
noncomputable def liftBlockZero (W₀ : KnightRealization (blockStage 0) ℕ) :
    KnightRealization omegaStage ℕ :=
  W₀.reduct omegaStage_le_blockStage_zero

theorem liftBlockZero_reduct (R : KnightRealization omegaStage ℕ) :
    liftBlockZero (R.reduct blockStage_zero_le_omegaStage) = R := by
  unfold liftBlockZero
  rw [Realization.reduct_reduct]
  exact Realization.reduct_refl R

/-- The counted model underlying a terminal model: reduct to block `0`, lifted. -/
noncomputable def TerminalModel.toNatModel {ρ : Ordinal.{0}} (W : TerminalModel ρ) :
    KnightNatModel :=
  ⟨liftBlockZero (W.1.reduct (blockStage_zero_le ρ)),
    (W.2.1.reduct (blockStage_zero_le ρ)).reduct omegaStage_le_blockStage_zero⟩

/-- Isomorphic terminal models have isomorphic underlying counted models. -/
theorem TerminalModel.toNatModel_iso {ρ : Ordinal.{0}} {W W' : TerminalModel ρ}
    (h : (terminalSetoid ρ).r W W') : knightModelSetoid.r W.toNatModel W'.toNatModel := by
  obtain ⟨i⟩ := h
  exact ⟨(i.reduct (blockStage_zero_le ρ)).reduct omegaStage_le_blockStage_zero⟩

/-- **Reduct on classes**: the terminal classes at block `ρ` map to the counted classes. -/
noncomputable def terminalToClass (ρ : Ordinal.{0}) :
    TerminalClass ρ → Quotient knightModelSetoid :=
  Quotient.lift (fun W => Quotient.mk knightModelSetoid W.toNatModel)
    (fun _ _ h => Quotient.sound (TerminalModel.toNatModel_iso h))

/-- Stage types are countable at every countable block. -/
theorem countable_S_blockStage {ρ : Ordinal.{0}} (hρ : ρ < (Cardinal.aleph 1).ord) (n : ℕ) :
    Countable (S (blockStage ρ).1 n) :=
  StageType.countable_S
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hρ))) n

/-- Countable models occur at an unbounded set of countable block indices. -/
def CofinalHighStageModels : Prop :=
  ∀ δ : Ordinal.{0}, δ < (Cardinal.aleph 1).ord →
    ∃ β : Ordinal.{0}, δ < β ∧ β < (Cardinal.aleph 1).ord ∧
      ∃ W : KnightRealization (blockStage β) ℕ, W.IsModel

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CountableTerminalFibres
section _Consolidated_009

/-! # The neutral terminal-fibre countability interface

The upper-bound target, independent of any particular counting producer or
cardinal/perfect-set application. The original `FinalHandoff` import reexports it.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open Cardinal

/-- **Neutral per-rank fibre countability** — the actual upper-bound output.  Both the
quotient-local chain route and any alternative route (e.g. a failure-rooted receiver) land
here. -/
def CountableTerminalFibres : Prop :=
  ∀ ρ : Ordinal.{0}, ρ < (Cardinal.aleph 1).ord → #(TerminalClass ρ) ≤ Cardinal.aleph0

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.TraceBoundary
section _Consolidated_010

/-! # The terminal trace/menu boundary (#57 — terminal ruling)

**THE TERMINAL BOUNDARY of the provenance/Karp classification route** (#57, 2026-08-26
strategic ruling; scope amended 2026-08-29): `MenuIntersectionSupply` is the FINAL theorem
of the UNIVERSAL trace-family route — the exact residual when isomorphism is fed through
the full `traceFamily` with forth/back at every traced node.  It is no longer the weakest
known classification hypothesis: `Knight/FairPairedChain.lean` compiles a single-chain
consumer (`nonempty_iso_of_fairPairedChain`) whose hypothesis — one fair paired chain from
the seed — is formally weaker (lower quantifier surface; the two-sided joint supply
constructs such a chain, `fairPairedChain_of_jointTraceSupply`).  The open producer
theorem on that route is: same-code receipt sources admit one producer-selected fair
paired chain.  The RANK-ZERO branch keeps its separate interface (#200,
`Knight/EmptySeedBoundary.lean`): two countable block-zero models admit the EMPTY paired
seed with no receipt data, and every seed-generic consumer — menu intersection there, the
fair chain in `Knight/FairPairedChain.lean` — applies to it unchanged.  This module
graduates to main the minimal failure-arm boundary of the experimental stack — the terminal
supply statements and the compiled equivalences that reduce isomorphism of code-matched
sources to menu intersection, and nothing else.

Provenance: re-homed from `VaughtConjecture/Knight/BasedKarp.lean` on `origin/e7/based-karp`
(PR #195: `TraceExtensionSupply`, its exactness, the trace family) and
`VaughtConjecture/Knight/JointChoice.lean` on `origin/e7/joint-choice` (PR #196:
`JointTraceSupply`, `MenuIntersectionSupply`, the equivalences, the seed composite).  The
diagnostic scaffolding of PRs #194–#196 — the `HighCandidate` collapse/spine layer, the
menu probes (`exists_top_coface_both`, `exists_genSat_coface_both`), and the
independent-supply pipeline duplicates — stays behind on those branches.

## The boundary record

Equal complete receipt codes (`StopCode`: run level, cutoff, both source labels,
`⊤`-witness) leave menu intersection as the ONLY missing hypothesis for isomorphism:

* `TraceExtensionSupply` — the independent-choice residual (PR #195's verdict (b)): the
  right witness must actually evaluate, over the node's right occurrence along the shared
  embedding, a cover whose source reduction EQUALS the left-selected cover's.  Exact:
  `traceExtensionSupply_iff` (equivalent to the paired-append lemma, neither an over- nor
  an under-ask).  Refuted as automatically available — the left witness's internal clause
  chooses its fresh-cell labels freely (`HomogeneityFalsify`, `origin/e7/homogeneity-falsify`).
* `JointTraceSupply` — the pre-authorized weakening (PR #196): the paired events chosen
  JOINTLY — some left cover through the scheduled point whose source reduction is
  right-realizable.  Strictly weaker (`jointTraceSupply_of_traceExtensionSupply`); exact
  (`jointTraceSupply_iff_absorb`, equivalent to the absorption lemma).
* `MenuIntersectionSupply` — **the final compiled residual, verbatim**: for every paired
  construction trace and prescribed fresh point on either side (the mirrored form is the
  same Prop at `s.swap`), the two SOURCE-realized menus (`sourceMenuAt` / `sourceMenu`)
  contain a common reduced labelled extension.  `menuIntersection_iff_jointSupply`: the
  lift through the literal reduct links loses nothing — the residual is a SOURCE-to-SOURCE
  question with existential freedom on both sides.
* `exists_seed_iso_of_menuIntersection` — the boundary record, a CONDITIONAL theorem:
  equal complete codes yield a paired seed for which two-sided menu intersection is the
  ONLY hypothesis missing for `Nonempty (R₁.Iso R₂)`.  What is proved outright is the
  complete conditional bridge (seed, chart projections, forth/back bookkeeping, the
  countable Karp theorem); `MenuIntersectionSupply` itself is NOT proved anywhere — it is
  the open residual, and this module does not solve the classification.  The bridge's
  compiled cone is exactly the trace-generated chart family (`traceFamily`, forth/back
  under the joint supply) fed to the mainline Karp bridge
  (`nonempty_iso_of_commonCharts`); nothing quarantined is consumed.

Packaging note (tested 2026-08-26): repackaging `traceFamily` as IL v2.1.0's
`ExtensionPresentation` (State n = traced node + length-`n` projection) compiles but is
NOT smaller — `ExtensionPresentation` has no `symm`, so back duplicates the forth
bookkeeping (here derived from forth via `traceFamily_swap_mem`), and the
`stageLang`/`SameAtomicType` instance plumbing that `nonempty_iso_of_commonCharts`
encapsulates would move into this module.  Since PR #193 that mainline bridge already
routes through `PotentialIso.ofExtensionFamily`/`countable_toEquiv`, so the v2.1.0 API is
in the compiled path either way; the set-based family is kept.

## The terminal ruling (do NOT reopen from inside the construction)

Do NOT launch another proof of `MenuIntersectionSupply` from STP, genSat, failure
certificates, or code equality: the compiled audit (PRs #194–#196) shows those provably
leave the fresh-coordinate labels free —

* STP populates both menus but synchronizes nothing: its extension point, scheme, and every
  non-top fresh cell are its witness's own (one `⊤`-cell constrained, nothing aimed at a
  scheduled point);
* genSat pins the extension SCHEME jointly, and only the scheme (`GenSatFamily D` fixes no
  fresh-cell label value);
* bottomPattern pins the `⊥`/non-`⊥` PATTERN at grades `≤ n` jointly, never the ordinal
  values, and says nothing at grade `n + 1`;
* uniformity / highGradeDominance window a single cell each; neither pins a value;
* equal complete codes are blind beyond the finite seed payload.

With the base face pinned unconditionally (`red_agree_on_base`) the exact unpinned freedom
is the label VALUE at every cell meeting a fresh coordinate.  Proving menu intersection
requires GENUINELY NEW model theory, not construction rearrangement.  This does not declare
the theorem false — the architecture reduced it as far as its hypotheses permit.

**Reopen conditions** (only on genuinely new input):
1. a producer-built subclass representing every source isomorphism class with common menus;
2. a Knight-VC selected-extension theorem determining the reduced coface from shared finite
   provenance;
3. a descriptive-set-theoretic boundedness theorem bypassing fixed-rank classification.

**Morleyization guard**: Morleyization, atomicity, or Scott coding alone only RENAME menu
intersection (a common complete theory with uniform isolation already contains the
empty-chart and one-point transfer obligations); progress requires a concrete extension
selector or a boundedness theorem.

**Mainline placement**: NOT root-exported (the `TopProduction`/`StoppedReceipt` precedent) —
the statements are construction-facing (stopped witnesses, receipts), not clean model-level
theorems; but the module is mainline and fully compiled, imports only mainline modules
(`Knight/PairedTrace.lean`, `Knight/ChartKarp.lean`), and is covered by the build and the
axiom audit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

/-! ### The source-realized extension menus -/

section Menus

variable {M : Type w} {n k : ℕ}

/-- **The scheduled-point menu** of a source over a base tuple `t₀` along the embedding
`f`: the stage-`ω` labels the source actually evaluates over some extension of `t₀` along
`f` CONTAINING the scheduled point `x`.  The left freedom of the joint choice: which
carrier tuple through `x` — the label over each tuple is the source's own (`eval` is a
function). -/
def sourceMenuAt (R : KnightRealization (blockStage 0) M) (t₀ : Fin n ↪ M) (x : M)
    (f : Fin n ↪ Fin k) : Set (S (blockStage 0).1 k) :=
  {σ | ∃ t : Fin k ↪ M, f.trans t = t₀ ∧ (∃ i : Fin k, t i = x) ∧ R.eval t = some σ}

/-- **The free menu** of a source over a base tuple along an embedding: the stage-`ω`
labels evaluated over SOME extension — the right freedom (no constraint beyond the
base). -/
def sourceMenu (R : KnightRealization (blockStage 0) M) (t₀ : Fin n ↪ M)
    (f : Fin n ↪ Fin k) : Set (S (blockStage 0).1 k) :=
  {σ | ∃ t : Fin k ↪ M, f.trans t = t₀ ∧ R.eval t = some σ}

end Menus

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-! ### The independent-choice residual and its exactness -/

/-- **The independent-choice residual** (PR #195's verdict (b); NOT proved anywhere —
provably EXACTLY the missing datum, `traceExtensionSupply_iff`): whenever a traced node's
left cover extends to an actually evaluated left cover along an embedding, the right
witness actually evaluates a matching cover — same arity, same shared embedding over the
node's right occurrence, and source reduction EQUAL to the left cover's.  The base-face
cells of that demanded reduction are pinned unconditionally (`red_agree_on_base`); what
this Prop genuinely adds is the label at the cells meeting the FRESH coordinates — the
cells the left witness's internal clause chose freely.  This is RightRealizationSupply
localized to based traces. -/
def TraceExtensionSupply (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) →
    ∀ ⦃k : ℕ⦄ (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k),
      f.trans t = nd.tuple₁ → W₁.eval t = some T →
      ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k),
        f.trans t' = nd.tuple₂ ∧ W₂.eval t' = some T' ∧
        reduceType (blockStage 0).2 hβ₂ T' = reduceType (blockStage 0).2 hβ₁ T

/-- **The decisive lemma, conditional direction**: under the supply, a traced node plus one
actually evaluated left cover extension appends to a paired trace node with THAT left cover —
the appended step's data is the shared embedding (`PairedStep.ofEmb`). -/
theorem pairedTrace_append_of_supply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hs : TraceExtensionSupply s) {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (tr : PairedTrace s nd) {k : ℕ} (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁)
    (T : S β₁.1 k) (h₁ : f.trans t = nd.tuple₁) (hT : W₁.eval t = some T) :
    ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k) (hT' : W₂.eval t' = some T')
      (hred : reduceType (blockStage 0).2 hβ₁ T = reduceType (blockStage 0).2 hβ₂ T'),
      f.trans t' = nd.tuple₂ ∧
      Nonempty (PairedTrace s ⟨k, t, t', T, T', hT, hT', hred⟩) := by
  obtain ⟨t', T', h₂, hT', hred⟩ := hs nd ⟨tr⟩ f t T h₁ hT
  exact ⟨t', T', hT', hred.symm, h₂,
    ⟨tr.step (PairedStep.ofEmb hW₁c hW₂c f h₁ h₂)⟩⟩

/-- **Exactness of the residual**: the supply holds IFF every traced node and every left
cover extension admits a paired appended trace node with that exact left cover — the
compiled statement is neither an over-ask nor an under-ask. -/
theorem traceExtensionSupply_iff (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    TraceExtensionSupply s ↔
      ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) →
        ∀ ⦃k : ℕ⦄ (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k)
          (hT : W₁.eval t = some T), f.trans t = nd.tuple₁ →
          ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k) (hT' : W₂.eval t' = some T')
            (hred : reduceType (blockStage 0).2 hβ₁ T
              = reduceType (blockStage 0).2 hβ₂ T'),
            f.trans t' = nd.tuple₂ ∧
            Nonempty (PairedTrace s ⟨k, t, t', T, T', hT, hT', hred⟩) := by
  constructor
  · intro hs nd htr k f t T hT h₁
    obtain ⟨tr⟩ := htr
    exact pairedTrace_append_of_supply hW₁c hW₂c hs tr f t T h₁ hT
  · intro h nd htr k f t T h₁ hT
    obtain ⟨t', T', hT', hred, h₂, -⟩ := h nd htr f t T hT h₁
    exact ⟨t', T', h₂, hT', hred.symm⟩

/-! ### The joint-choice supply and its exactness -/

/-- **The joint-choice residual** (the weakening of `TraceExtensionSupply` the decision
matrix pre-authorizes): for every traced node and every scheduled fresh LEFT point, SOME
jointly chosen evaluated pair — a left cover of `W₁` CONTAINING the scheduled point and a
right cover of `W₂`, extending the node's two occurrences under ONE shared embedding, with
EQUAL COMPLETE source reductions.  The left cover is existential (the joint freedom), not
universal (the refuted independent form). -/
def JointTraceSupply (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
    ∃ (k : ℕ) (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k)
      (t' : Fin k ↪ M₂) (T' : S β₂.1 k),
      f.trans t = nd.tuple₁ ∧ W₁.eval t = some T ∧ (∃ i : Fin k, t i = x) ∧
      f.trans t' = nd.tuple₂ ∧ W₂.eval t' = some T' ∧
      reduceType (blockStage 0).2 hβ₁ T = reduceType (blockStage 0).2 hβ₂ T'

/-- The independent supply implies the joint supply (choose the left cover by `W₁`'s own
directedness through the scheduled point, then transfer): the joint form is a genuine
weakening. -/
theorem jointTraceSupply_of_traceExtensionSupply (hW₁ : W₁.IsModel)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : TraceExtensionSupply s) :
    JointTraceSupply s := by
  intro nd htr x
  obtain ⟨y, ⟨f, hft, hfp⟩, g, hg⟩ := hW₁.exists_labelledExt_le nd.left
    ⟨fun _ : Fin 1 => x, fun i j _ => Subsingleton.elim i j⟩
  obtain ⟨t', T', h₂, hT', hred⟩ := hs nd htr f y.tuple y.type hft y.eval_eq
  exact ⟨y.arity, f, y.tuple, y.type, t', T', hft, y.eval_eq,
    ⟨g 0, congrArg (fun e : Fin 1 ↪ M₁ => e 0) hg⟩, h₂, hT', hred.symm⟩

/-- **The decisive lemma under the joint supply**: a traced node plus one scheduled fresh
left point admits a paired appended producer event containing the point.  Consistency of
the two witnesses alone suffices — the supply carries its own left event (the independent
form needed `W₁.IsModel` to manufacture one). -/
theorem pairedTrace_absorb_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hs : JointTraceSupply s) {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (tr : PairedTrace s nd) (x : M₁) :
    ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
      (∃ i : Fin nd'.arity, nd'.tuple₁ i = x) ∧ Nonempty (PairedTrace s nd') := by
  obtain ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hred⟩ := hs nd ⟨tr⟩ x
  exact ⟨⟨k, t, t', T, T', hT, hT', hred⟩, PairedStep.ofEmb hW₁c hW₂c f h₁ h₂, hx,
    ⟨tr.step (PairedStep.ofEmb hW₁c hW₂c f h₁ h₂)⟩⟩

/-- **Exactness of the weakening**: the joint supply holds IFF every traced node and every
scheduled fresh left point admits a paired appended trace node containing the point — the
joint-choice residual is EQUIVALENT to the absorption lemma, neither an over-ask nor an
under-ask. -/
theorem jointTraceSupply_iff_absorb (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    JointTraceSupply s ↔
      ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
        ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
          (∃ i : Fin nd'.arity, nd'.tuple₁ i = x) ∧ Nonempty (PairedTrace s nd') := by
  constructor
  · intro hs nd htr x
    obtain ⟨tr⟩ := htr
    exact pairedTrace_absorb_of_jointSupply hW₁c hW₂c hs tr x
  · intro h nd htr x
    obtain ⟨nd', st, hx, -⟩ := h nd htr x
    exact ⟨nd'.arity, st.emb, nd'.tuple₁, nd'.type₁, nd'.tuple₂, nd'.type₂,
      st.trans₁, nd'.eval₁, hx, st.trans₂, nd'.eval₂, nd'.red_eq⟩

/-! ### The menu-intersection form: the residual is source-to-source -/

/-- **THE FINAL COMPILED RESIDUAL** (the terminal theorem of the provenance/Karp
classification route — see the module docstring): for every paired construction trace and
prescribed fresh point on either side — the mirrored side is this Prop at `s.swap` — the
two source-realized menus contain a common reduced labelled extension.  Equal to the joint
supply (`menuIntersection_iff_jointSupply`) through the literal reduct links, so the
residual is a source-to-source common-labelled-extension question with existential freedom
on BOTH sides — the irreducible cross-model content of the classification. -/
def MenuIntersectionSupply (R₁ : KnightRealization (blockStage 0) M₁)
    (R₂ : KnightRealization (blockStage 0) M₂) (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
    ∃ (k : ℕ) (f : Fin nd.arity ↪ Fin k),
      (sourceMenuAt R₁ nd.tuple₁ x f ∩ sourceMenu R₂ nd.tuple₂ f).Nonempty

/-- **The lift loses nothing**: the menu-intersection property of the SOURCES is exactly
the joint supply of the WITNESSES — up through `eval_reduct_eq_some` (both lifted labels
reduce to the common menu element), down through `reduct_eval`. -/
theorem menuIntersection_iff_jointSupply (hred₁ : W₁.reduct hβ₁ = R₁)
    (hred₂ : W₂.reduct hβ₂ = R₂) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    MenuIntersectionSupply R₁ R₂ s ↔ JointTraceSupply s := by
  constructor
  · intro hs nd htr x
    obtain ⟨k, f, σ, ⟨t, h₁, hx, ht⟩, t', h₂, ht'⟩ := hs nd htr x
    have ht₁ : (W₁.reduct hβ₁).eval t = some σ := by rw [hred₁]; exact ht
    obtain ⟨T, hT, hTred⟩ := eval_reduct_eq_some hβ₁ ht₁
    have ht₂ : (W₂.reduct hβ₂).eval t' = some σ := by rw [hred₂]; exact ht'
    obtain ⟨T', hT', hT'red⟩ := eval_reduct_eq_some hβ₂ ht₂
    exact ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hTred.trans hT'red.symm⟩
  · intro hs nd htr x
    obtain ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hred⟩ := hs nd htr x
    refine ⟨k, f, reduceType (blockStage 0).2 hβ₁ T, ⟨t, h₁, hx, ?_⟩, t', h₂, ?_⟩
    · rw [← hred₁, Realization.reduct_eval, hT]; rfl
    · rw [hred, ← hred₂, Realization.reduct_eval, hT']; rfl

/-! ### The trace-generated chart family and the conditional pipeline

The minimal compiled cone of the boundary record: the σ-projections of traced nodes form
exactly the family the mainline Karp bridge consumes, with forth/back one appended producer
transition under the joint supply.  Only the JOINT versions are re-homed — the
independent-supply duplicates stay on `origin/e7/based-karp` (they follow from these via
`jointTraceSupply_of_traceExtensionSupply`). -/

/-- **The trace-generated chart family** — the σ-projections of traced nodes: exactly the
membership shape `HasCommonChart` and the Karp bridge consume.  State = the paired
construction provenance (the traced node with its projection). -/
def traceFamily (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) ∧
    ∃ σ : Fin x.1 → Fin nd.arity, nd.tuple₁ ∘ σ = x.2.1 ∧ nd.tuple₂ ∘ σ = x.2.2}

/-- The empty pair is a projection of the seed. -/
theorem traceFamily_empty_mem (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s :=
  ⟨s, ⟨.refl⟩, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every family member carries a common projected chart of the SOURCES — the shared
source label of its traced node, through the literal reduct links. -/
theorem traceFamily_commonChart (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} :
    ∀ x ∈ traceFamily s, HasCommonChart R₁ R₂ x.2.1 x.2.2 := by
  rintro x ⟨nd, -, σ, hσ₁, hσ₂⟩
  exact ⟨nd.arity, nd.tuple₁, nd.tuple₂, σ, nd.sourceType,
    nd.source_eval₁ hred₁, nd.source_eval₂ hred₂, hσ₁, hσ₂⟩

/-- Mirroring the family: back is symmetry. -/
theorem traceFamily_swap_mem {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} (hx : x ∈ traceFamily s) :
    (⟨x.1, x.2.2, x.2.1⟩ : Σ n : ℕ, (Fin n → M₂) × (Fin n → M₁)) ∈ traceFamily s.swap := by
  obtain ⟨nd, ⟨tr⟩, σ, hσ₁, hσ₂⟩ := hx
  exact ⟨nd.swap, ⟨tr.swap⟩, σ, hσ₂, hσ₁⟩

/-- Forth under the joint supply: one appended jointly chosen producer event extends any
family member by the scheduled fresh left point and its produced right partner. -/
theorem traceFamily_forth_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : JointTraceSupply s) :
    ∀ x ∈ traceFamily s, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s := by
  rintro ⟨k, a, b⟩ ⟨nd, ⟨tr⟩, σ, hσ₁, hσ₂⟩ m
  obtain ⟨nd', st, ⟨i, hi⟩, ⟨tr'⟩⟩ := pairedTrace_absorb_of_jointSupply hW₁c hW₂c hs tr m
  refine ⟨nd'.tuple₂ i, nd', ⟨tr'⟩, Fin.snoc (fun j => st.emb (σ j)) i,
    funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (DFunLike.congr_fun st.trans₁ (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (DFunLike.congr_fun st.trans₂ (σ j)).trans (congrFun hσ₂ j)

/-- Back under the mirrored joint supply: symmetry of the construction. -/
theorem traceFamily_back_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : JointTraceSupply s.swap) :
    ∀ x ∈ traceFamily s, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s := by
  intro x hx n'
  obtain ⟨m, hm⟩ :=
    traceFamily_forth_of_jointSupply hW₂c hW₁c hs _ (traceFamily_swap_mem hx) n'
  exact ⟨m, traceFamily_swap_mem hm⟩

/-- **The conditional headline under the joint supply**: code-matched stopped witnesses
with a paired seed and the TWO-SIDED joint supply yield an isomorphism of the sources —
the trace family fed to the mainline Karp bridge (`nonempty_iso_of_commonCharts`; the
alternating enumeration and formula induction live in `InfinitaryLogic`).  Conditional:
the two supply hypotheses are the open residual, not proved anywhere. -/
theorem nonempty_iso_of_jointTraceSupply [Countable M₁] [Countable M₂]
    (hW₁ : W₁.IsModel) (hW₂ : W₂.IsModel)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    (s : PairedCover hβ₁ hβ₂ W₁ W₂)
    (hforth : JointTraceSupply s) (hback : JointTraceSupply s.swap) :
    Nonempty (R₁.Iso R₂) := by
  have hR₁c : R₁.IsExactParentConsistent := hred₁ ▸ hW₁.consistent.reduct hβ₁
  have hR₂c : R₂.IsExactParentConsistent := hred₂ ▸ hW₂.consistent.reduct hβ₂
  exact nonempty_iso_of_commonCharts hR₁c hR₂c (traceFamily s)
    (traceFamily_empty_mem s) (traceFamily_commonChart hred₁ hred₂)
    (traceFamily_forth_of_jointSupply hW₁.consistent hW₂.consistent hforth)
    (traceFamily_back_of_jointSupply hW₁.consistent hW₂.consistent hback)

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_010
