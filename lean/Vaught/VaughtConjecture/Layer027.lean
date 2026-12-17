/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer012
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer021

/-!
# `VaughtConjecture.Layer027`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.Coface
section _Consolidated_001

/-! # Cofaces over a given extension domain: (a)(i)/(a)(ii) nonemptiness from bountifulness

PR 2 of #41 (the *fixed-domain coface experiment*, `docs/EXPERIMENTS.md` B4).  Def. 3.2.1(4)(a)
asks, for a realized `p : S α n` and a domain `D` on `n+1` with `D⟨n,n⟩ = dom p`
(`ExtendsDomain p D`), that some coface of `p` **with domain `D`** be realized.  The paper
obtains cofaces through Prop. 4.3.23 (Cor. 4.3.22 / Lemma 4.3.21 / Lemma 4.3.19, the §4.3
completion — `docs/CONCORDANCE.md` §4, proof-gap), which also *produces* the extension domain.
This module shows that **over a given extension domain no §4.3 machinery is needed**: the
bountifulness of `D` itself (Def. 2.5.14, a field of `SemScheme`) at the cutoff `γ = −∞` already
yields a coface of `p` on `D`.

## The argument

Write `f = ι_{n,n+1} = Fin.castSuccEmb`, `C = f[n] ⊆ n+1` for the old face, and `n = m+1 ≥ 1`.

* The cells of `dom p = D⟨n,n⟩` are the lower set `D⟨C, m+1⟩ = D.below (C, m+1)` of `D`
  (`CellScheme.restrictFace.belowEquiv`: the restricted scheme *is* that lower set, and every
  restricted cell has grade `≤ m+1`), and the whole of `D` is the lower set `D⟨n+1, m+2⟩`
  (`StageType.gradedLe_univ_succ`).  Both pairs lie in `P̂` (`hvis`, `univ_succ_mem_gradedPlan`)
  and `⟨C, m+1⟩ ≺ ⟨n+1, m+2⟩` strictly.
* `p.label`, transported to `D⟨C, m+1⟩`, respects `E⟨C, m+1⟩` (`RespectsSemantics.toBelow`,
  `RespectsSemanticsBelow.of_restrictFace`); any respecting labelling `q₀` of `D` — the row of a
  full-grade cell, Prop. 4.3.24 (`SemScheme.exists_respectsSemantics`) — respects `E⟨n+1, m+2⟩`.
* Apply `D.bountiful` at a cutoff `γ` self-visible at `n+1` (clause 7, `γ = γ ⊔⁺_{n+1} (n+1)`)
  with `(q₀ ∧ γ) ↾ D⟨C,m+1⟩ = p ∧ γ` (clause 8): the conclusion gives `q'` respecting
  `E⟨n+1, m+2⟩`, i.e. `E` (`RespectsSemanticsBelow.toRespects`), with `q' ∧ γ = q₀ ∧ γ` on
  every cell and `q' ↾ D⟨C,m+1⟩ = p.label` **literally**.  This single application is
  `StageType.exists_respects_extends_capped`, the engine of the module.  At `γ = ⊥`
  (`StageType.exists_respects_extends`) clause 7 is `extVisibilityReplace_bot`, clause 8 is
  **automatic** (both sides are `⊥`), and the clause `q' ∧ γ = q₀ ∧ γ` is vacuous and is
  discarded; at the positive cutoff `γ = n+1` (`Knight/ReductModel.lean`, #101) the same
  engine transfers the `−∞`-pattern across truncation of the face.
* Truncate to stage `α` (`StageType.ofRespects`: labels `truncExt α ∘ q'`, respect by
  `RespectsSemantics.truncate`, Lemma 3.1.3).  Truncation does not interfere with the face:
  `p`'s labels are already strictly bounded at `α` (`label_bound`), so `truncExt α` fixes them
  (`truncExt_id_of_bound`), and the restriction of the truncated type to the face is `p`
  (`StageType.isCoface_ofRespects`, via `StageType.ext`).  On the new cells, values `≥ α`
  become `⊤`, as Def. 3.1.2 prescribes.

**Role of truncation, precisely.**  Bountifulness is stated for labellings respecting `E`
with values in `{−∞} ∪ Ord ∪ {∞}` (the paper's `{−∞} ∪ ω₁ ∪ {∞}`; here `ExtOrd`, no stage
bound).  `p.label` is such a labelling — its values `< α` or `⊤` are legitimate labels, and
`StageType.respects` is the same predicate `RespectsSemantics` that bountifulness quantifies
over — so the premise is met by `p` as it stands, **without untruncating**.  Nothing in the
argument requires a preimage of `p` under reduction; the `⊤` labels of `p` are simply extended
by `⊤`-respecting values, and the final truncation fixes them.

**Arity `0`.**  `⟨∅, 0⟩ ∉ P̂` (grades are positive), so bountifulness cannot be applied from the
empty face; but `S α 0` is a singleton (`StageType.subsingleton_zero`), so *any* respecting
labelling of `D` (Prop. 4.3.24) gives a coface of the unique `p : S α 0`.  This is the base
case of Prop. 4.3.23 in the paper, by the same argument.

## Consequences

* `StageType.exists_coface_of_extendsDomain`: `ExtendsDomain p D → ∃ q, q.scheme = D ∧
  IsCoface p q` at every limit stage — the fibre `(S^α ι_{n,n+1})⁻¹(p) ∩ {dom q = D}` is
  nonempty for every extension domain `D` of `dom p`; Prop. 4.3.23 **for a given extension
  domain**, with Cor. 4.3.22 / Lemma 4.3.21 / Lemma 4.3.19 not involved.
* Def. 3.2.1(4)(a)(i): `GenSatFamily D ∩ Coface p ≠ ∅` (`genSatFamily_nonempty`).
* Def. 3.2.1(4)(a)(ii): for every faithful `q'` respecting `D.rows` and extending `p`,
  `BottomPatternFamily D q' ∩ Coface p ≠ ∅` (`bottomPatternFamily_nonempty`): the truncation of
  `q'` itself is the witness, since `truncExt α` preserves and reflects `⊥`
  (`truncExt_eq_bot_iff`) and fixes `p` on the face.  Moreover (a)(i) is the special case of
  (a)(ii) in which the faithful `q'` is produced by bountifulness
  (`StageType.exists_respects_extends`).

What remains of §4.3 for the existence of models (#106) is therefore the **production of
extension domains** for a given `p` on a non-mute domain (exact face recovery) and the
witnesses for clauses (b)/(c) over them — not the (a)-families.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan

open Value ExtOrd
open CellScheme.restrictFace (toCell belowEquiv belowEquiv_symm_mk toCell_belowEquiv_symm_val
  pushGraded gradedLe_cell_pushGraded_iff)

/-! ### Respect on the whole scheme versus respect on a lower set -/

section Below

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- A cell scheme over `Fin 0` has no cells (grades are positive and bounded by the size of
the scope). -/
theorem CellScheme.isEmpty_cell_fin0 (C : CellScheme (ι := Fin 0) Finset.univ) :
    IsEmpty (Cell C) :=
  ⟨fun d => by
    have h1 := C.grade_pos d
    have h2 := C.grade_le_card_scope d
    rw [Finset.card_eq_zero.mpr (Finset.eq_empty_of_isEmpty _)] at h2
    omega⟩

end Below

/-! ### Every domain has a respecting labelling (Prop. 4.3.24, before truncation) -/

/-- Every domain on `Fin (n+1)` has a labelling respecting its rows (no stage bound): the row
of a full-grade cell `Σ ∈ D^{A,|A|}`, which respects `E⟨A,|A|⟩ = E` by consistency
(the untruncated half of Prop. 4.3.24, `StageType.ofScheme`). -/
theorem SemScheme.exists_respectsSemantics {n : ℕ} (D : SemScheme (n + 1)) :
    ∃ q : Cell D.scheme → ExtOrd, RespectsSemantics D.rows q :=
  -- Existence alone needs neither a full-grade owner nor consistency.
  ⟨_, RespectsSemantics.bot _⟩

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-! ### The stage type of a respecting labelling -/

/-- The stage type at a limit stage `α` on the domain `D` obtained by reducing a labelling `q'`
respecting the rows of `D` (no stage bound on `q'`): labels `truncExt α ∘ q'` (Def. 3.1.2),
respect by `RespectsSemantics.truncate` (Lemma 3.1.3, reduction half).  `StageType.ofScheme`
is the instance at the row of a full-grade cell. -/
noncomputable def ofRespects (hα : Order.IsSuccLimit α) (D : SemScheme n)
    (q' : Cell D.scheme → ExtOrd) (hq' : RespectsSemantics D.rows q') : S α n where
  scheme := D
  label d := truncExt α (q' d)
  label_bound _ := truncExt_bound α _
  respects := hq'.truncate hα

@[simp] theorem ofRespects_scheme (hα : Order.IsSuccLimit α) (D : SemScheme n)
    (q' : Cell D.scheme → ExtOrd) (hq' : RespectsSemantics D.rows q') :
    (ofRespects hα D q' hq').scheme = D := rfl

@[simp] theorem ofRespects_label (hα : Order.IsSuccLimit α) (D : SemScheme n)
    (q' : Cell D.scheme → ExtOrd) (hq' : RespectsSemantics D.rows q') (d : Cell D.scheme) :
    (ofRespects hα D q' hq').label d = truncExt α (q' d) := rfl

/-- **Truncation does not disturb the face.**  If `q'` respects the rows of an extension domain
`D` of `dom p` and extends `p.label` along the cell map of the initial face (`hD.cellOf`),
then the reduction of `q'` to stage `α` is a coface of `p`: its restriction to the initial
face has the scheme `D⟨n,n⟩ = dom p` (`hD.restrict`) and the labels `truncExt α ∘ p.label =
p.label`, since the labels of `p` are already strictly bounded at `α` (`truncExt_id_of_bound`).
-/
theorem isCoface_ofRespects (hα : Order.IsSuccLimit α) {p : S α n} {D : SemScheme (n + 1)}
    (hD : ExtendsDomain p D) {q' : Cell D.scheme → ExtOrd} (hq' : RespectsSemantics D.rows q')
    (hext : ∀ d, q' (hD.cellOf d) = p.label d) : IsCoface p (ofRespects hα D q' hq') := by
  obtain ⟨Ps, pl, pb, pr⟩ := p
  obtain ⟨hvis, hres⟩ := hD
  dsimp only at hres ⊢
  subst hres
  unfold IsCoface
  rw [typeMap_eq_some _ _ hvis]
  congr 1
  refine StageType.ext rfl (heq_of_eq (funext fun c => ?_))
  have h := hext c
  change truncExt α (q' (toCell D.scheme Fin.castSuccEmb hvis c)) = pl c
  change q' (toCell D.scheme Fin.castSuccEmb hvis c) = pl c at h
  rw [h]
  exact truncExt_id_of_bound (pb c)

/-! ### The core: bountifulness across the initial face at a self-visible cutoff `γ` -/

/-- **Capped bountifulness across the initial face** — the engine of this module (Def. 2.5.14,
lifted to the `S`/`ExtendsDomain` API).  For `p : S α n`, `D` an extension domain of `dom p`,
`q'` a labelling of `D` respecting its rows (no stage bound), and a cutoff `γ` self-visible at
`n + 1` (`γ = γ ⊔⁺_{n+1} (n+1)`, clause 7 of Def. 2.5.14) with `(q' ∧ γ) ↾ dom p = p ∧ γ`
(clause 8), there is a respecting `q''` on `D` with `q'' ∧ γ = q' ∧ γ` on every cell and
`q'' ↾ dom p = p` literally.  For `n = m+1`: `D.bountiful` applied to `⟨C, m+1⟩ ≺ ⟨n+1, m+2⟩`
(`C` the old face; the lower set `D⟨C,m+1⟩` is `dom p` by `belowEquiv`, `D⟨n+1,m+2⟩` is all of
`D`), with `p.label` on the small lower set and `q'` itself on the large one.  For `n = 0` the
face has no cells and `q'' = q'`.

`exists_respects_extends` (B4) is the case `γ = ⊥`, where both premises are automatic;
`exists_respects_extends_of_truncated` (`Knight/ReductModel.lean`, #101) is the case
`γ = n + 1`, where the conclusion is `⊥`-pattern agreement. -/
theorem exists_respects_extends_capped {p : S α n} {D : SemScheme (n + 1)}
    (hD : ExtendsDomain p D) {q' : Cell D.scheme → ExtOrd} (hq' : RespectsSemantics D.rows q')
    {γ : ExtOrd} (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ)
    (hcap : ∀ d, min (q' (hD.cellOf d)) γ = min (p.label d) γ) :
    ∃ q'' : Cell D.scheme → ExtOrd, RespectsSemantics D.rows q'' ∧
      (∀ d, min (q'' d) γ = min (q' d) γ) ∧ ∀ d, q'' (hD.cellOf d) = p.label d := by
  obtain ⟨Ps, pl, pb, pr⟩ := p
  obtain ⟨hvis, hres⟩ := hD
  dsimp only at hres hcap ⊢
  subst hres
  cases n with
  | zero =>
    exact ⟨q', hq', fun _ => rfl, fun d => ((CellScheme.isEmpty_cell_fin0 _).false d).elim⟩
  | succ m =>
    -- the old face `C = ι[m+1]` and the two graded pairs `⟨C, m+1⟩ ≺ ⟨m+2, m+2⟩` of `P̂`
    set CI : Finset (Fin (m + 2)) × ℕ := (Finset.univ.image Fin.castSuccEmb, m + 1) with hCIdef
    set BJ : Finset (Fin (m + 2)) × ℕ := (Finset.univ, m + 2) with hBJdef
    have hCI : CI ∈ Plan.gradedPlan D.scheme.plan :=
      Plan.mem_gradedPlan.mpr ⟨hvis, Nat.succ_pos _, by
        change m + 1 ≤ (Finset.univ.image Fin.castSuccEmb).card
        rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective, Finset.card_univ,
          Fintype.card_fin]⟩
    have hBJ : BJ ∈ Plan.gradedPlan D.scheme.plan := univ_succ_mem_gradedPlan D.scheme
    have hle : GradedLe CI BJ := ⟨Finset.subset_univ _, Nat.le_succ _⟩
    have hne : CI ≠ BJ := fun h => by
      have := congrArg Prod.snd h
      simp [hCIdef, hBJdef] at this
    -- the lower set `D⟨C, m+1⟩` is the domain of `p`
    have hpush : pushGraded Fin.castSuccEmb ((Finset.univ : Finset (Fin (m + 1))), m + 1) = CI :=
      rfl
    -- `p.label` on `D⟨C, m+1⟩`, respecting `E⟨C, m+1⟩`
    let pC : D.scheme.below CI → ExtOrd :=
      (fun d => pl d.1) ∘ (belowEquiv D.scheme Fin.castSuccEmb hvis hpush).symm
    have hpC : RespectsSemanticsBelow D.rows CI pC :=
      (pr.toBelow (Finset.univ, m + 1)).of_restrictFace hpush
    -- the capped-agreement premise, transported to `D⟨C, m+1⟩`
    have hcapC : ∀ d : D.scheme.below CI,
        min (q' (CellScheme.below.mono hle d).1) γ = min (pC d) γ := by
      intro d
      have h := hcap ((belowEquiv D.scheme Fin.castSuccEmb hvis hpush).symm d).1
      change min (q' (toCell D.scheme Fin.castSuccEmb hvis
        ((belowEquiv D.scheme Fin.castSuccEmb hvis hpush).symm d).1)) γ =
        min (pl ((belowEquiv D.scheme Fin.castSuccEmb hvis hpush).symm d).1) γ at h
      rw [toCell_belowEquiv_symm_val] at h
      exact h
    -- bountifulness at `γ`
    obtain ⟨q'', hq'', hq''γ, hq''p⟩ := D.bountiful CI BJ hCI hBJ hle hne pC (fun d => q' d.1) γ
      hpC (hq'.toBelow BJ) hγ hcapC
    have hall : ∀ d : Cell D.scheme, GradedLe (D.scheme.cell d) BJ :=
      gradedLe_univ_succ D.scheme
    refine ⟨fun d => q'' ⟨d, hall d⟩, hq''.toRespects hall, fun d => hq''γ ⟨d, hall d⟩,
      fun c => ?_⟩
    change Cell (D.scheme.restrictFace Fin.castSuccEmb hvis) at c
    -- the old cell `c`, as a cell of `D⟨C, m+1⟩`
    have hc : GradedLe (D.scheme.cell (toCell D.scheme Fin.castSuccEmb hvis c)) CI :=
      (gradedLe_cell_pushGraded_iff D.scheme Fin.castSuccEmb hvis c).mp
        (gradedLe_univ_succ (D.scheme.restrictFace Fin.castSuccEmb hvis) c)
    change q'' ⟨toCell D.scheme Fin.castSuccEmb hvis c, hall _⟩ = pl c
    calc q'' ⟨toCell D.scheme Fin.castSuccEmb hvis c, hall _⟩
        = q'' (CellScheme.below.mono hle ⟨toCell D.scheme Fin.castSuccEmb hvis c, hc⟩) := rfl
      _ = pC ⟨toCell D.scheme Fin.castSuccEmb hvis c, hc⟩ := hq''p _
      _ = pl c := by
        change pl ((belowEquiv D.scheme Fin.castSuccEmb hvis hpush).symm
          ⟨toCell D.scheme Fin.castSuccEmb hvis c, hc⟩).1 = pl c
        rw [belowEquiv_symm_mk]

/-! ### Bountifulness at `γ = ⊥`: a respecting labelling of `D` extending `p` -/

/-- **Bountifulness at the cutoff `γ = −∞` extends `p` to any extension domain** — the case
`γ = ⊥` of `exists_respects_extends_capped`.  For `p : S α n` and `D` a domain on `n+1` with
`D⟨n,n⟩ = dom p`, there is a labelling of `D` respecting its rows (no stage bound) and agreeing
with `p.label` on the cells of the old face: take any respecting labelling `q₀` of `D`
(`SemScheme.exists_respectsSemantics`) as the large labelling; at `γ = ⊥` the self-visibility
premise is `extVisibilityReplace_bot` and the capped-agreement premise
`(q₀ ∧ ⊥) ↾ D⟨C,m+1⟩ = p ∧ ⊥` is automatic (both sides are `⊥`); the conclusion
`q' ∧ ⊥ = q₀ ∧ ⊥` is vacuous and is discarded, and `q' ↾ dom p = p` is literal agreement. -/
theorem exists_respects_extends {p : S α n} {D : SemScheme (n + 1)} (hD : ExtendsDomain p D) :
    ∃ q' : Cell D.scheme → ExtOrd,
      RespectsSemantics D.rows q' ∧ ∀ d, q' (hD.cellOf d) = p.label d := by
  obtain ⟨q₀, hq₀⟩ := D.exists_respectsSemantics
  obtain ⟨q', hq', -, hext⟩ := exists_respects_extends_capped hD hq₀
    (extVisibilityReplace_bot _ _) (fun d => by rw [min_eq_right bot_le, min_eq_right bot_le])
  exact ⟨q', hq', hext⟩

/-! ### Cofaces over a given extension domain, and the (a)-families -/

/-- **Cofaces over a given extension domain** (Prop. 4.3.23 for a given `D`, from
bountifulness alone): at a limit stage `α`, every extension domain `D` of `dom p`
(`ExtendsDomain p D`) carries a coface of `p`.  Built from `exists_respects_extends`
(bountifulness at `γ = ⊥`) and `isCoface_ofRespects` (truncation to `α`). -/
theorem exists_coface_of_extendsDomain (hα : Order.IsSuccLimit α) (p : S α n)
    (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) :
    ∃ q : S α (n + 1), q.scheme = D ∧ IsCoface p q := by
  obtain ⟨q', hq', hext⟩ := exists_respects_extends hD
  exact ⟨ofRespects hα D q' hq', rfl, isCoface_ofRespects hα hD hq' hext⟩

/-- The coface fibre over any extension domain is nonempty. -/
theorem nonempty_coface_of_extendsDomain (hα : Order.IsSuccLimit α) (p : S α n)
    (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) : Nonempty (Coface p) :=
  let ⟨q, _, hq⟩ := exists_coface_of_extendsDomain hα p D hD
  ⟨⟨q, hq⟩⟩

/-- **Def. 3.2.1(4)(a)(i) is never vacuous**: for every extension domain `D` of `dom p`, the
generalised-saturation family `GenSatFamily D` contains a coface of `p`. -/
theorem genSatFamily_nonempty (hα : Order.IsSuccLimit α) (p : S α n) (D : SemScheme (n + 1))
    (hD : ExtendsDomain p D) : ∃ q ∈ GenSatFamily (α := α) D, IsCoface p q :=
  let ⟨q, hq, hc⟩ := exists_coface_of_extendsDomain hα p D hD
  ⟨q, hq, hc⟩

/-- **Def. 3.2.1(4)(a)(ii) is never vacuous**: for `D` an extension domain of `dom p` and `q'`
a labelling of `D` respecting its rows (no stage bound) and extending `p` along the cell map
of the initial face, the prescribed-`−∞`-pattern family `BottomPatternFamily D q'` contains a
coface of `p` — the reduction of `q'` itself: `truncExt α` preserves and reflects `⊥`
(`truncExt_eq_bot_iff`), so the `−∞`-pattern on `D^{≤ n}` is that of `q'`, and it fixes `p`
on the face (`isCoface_ofRespects`). -/
theorem bottomPatternFamily_nonempty (hα : Order.IsSuccLimit α) {p : S α n}
    {D : SemScheme (n + 1)} (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd)
    (hq' : RespectsSemantics D.rows q') (hext : ∀ d, q' (hD.cellOf d) = p.label d) :
    ∃ q ∈ BottomPatternFamily (α := α) D q', IsCoface p q :=
  ⟨ofRespects hα D q' hq', ⟨rfl, fun _ => truncExt_eq_bot_iff⟩, isCoface_ofRespects hα hD hq' hext⟩

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OnePointSuccessor
section _Consolidated_002

/-! # The one-point type with a prescribed successor label (Lemma 4.2.2, second clause)

Knight's Lemma 4.2.2 asserts, besides `S^α_1 ≠ ∅` and the mute domain, that for any non-zero
non-limit `γ < α` there is a one-point type with a cell labelled `γ`.  V-C had compiled only
the mute clause (`SemScheme.mute`, `StageType.mute`, `Knight/Domain.lean`).  This module builds
the successor-labelled one-point type faithfully, for every `γ` with `γ + 1 < α`:

* the domain `successorOneSemScheme`: the complete arity-one cell scheme of the mute chain,
  with every row the constant `1` (`successorOneSemantics`).  The rows are coded
  (`1 = ω·0 + 1`, `1 ≤ grade + 1`), orderly (`1` is self-visible at grade `1`), consistent
  (locality by the reflexive transform, availability at the cell itself), and bountiful
  vacuously — an arity-one plan has the single graded pair `(univ, 1)`, so no strict pair
  `⟨C,i⟩ ≺ ⟨B,j⟩` exists (`gradedPair_unique_fin_one`);
* the labelling: the constant `γ + 1`, self-visible at grade `1` for every `γ`
  (`successor_selfVisible`: its finite part is `finitePart γ + 1 ≥ 1`), strictly bounded at
  `α`, and respecting the semantics: locality is the transform `1 ↦ γ + 1` through the
  step shifter `constNonbot (γ + 1)` (`⊥ ↦ ⊥`, everything else to `γ + 1`), whose Def. 2.3.9
  legality — clause 5 included — is the compiled `IsStepShifter.transformsTo` of
  `Knight/NormalForm.lean`; availability is at the cell itself.

`exists_successorOneType_of_lt` is the clause as consumed by the coatom-amalgamation
candidates (`Knight/CoatomAmalgamation.lean`): at a limit stage, for every `γ < α`, a one-point
type with a cell labelled `γ + 1`.  Construction-private, not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open Transform Value ExtOrd

/-! ### The constant-off-bottom shifter -/

/-- The shifter sending `⊥` to `⊥` and every other label to the constant `c`. -/
noncomputable def constNonbot (c : ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x = ⊥ then ⊥ else c

@[simp] theorem constNonbot_bot (c : ExtOrd) : constNonbot c ⊥ = ⊥ := by
  simp [constNonbot]

@[simp] theorem constNonbot_ofOrd (c : ExtOrd) (x : Ordinal) :
    constNonbot c (ofOrd x) = c := by
  simp [constNonbot]

theorem monotone_constNonbot (c : ExtOrd) : Monotone (constNonbot c) := by
  intro x y hxy
  by_cases hx : x = ⊥
  · rw [hx, constNonbot_bot]
    exact bot_le
  have hy : y ≠ ⊥ := by
    intro hy
    apply hx
    exact le_bot_iff.mp (hy ▸ hxy)
  simp [constNonbot, hx, hy]

/-- `constNonbot c` is a `K`-step shifter whenever `c ≠ ⊥` is self-visible at `K`: it is
constant on every block, and its `⊥`-fiber is `{⊥}`. -/
theorem isStepShifter_constNonbot {K : ℕ} {c : ExtOrd}
    (hc0 : c ≠ ⊥) (hc : extVisibilityReplace c K K = c) :
    IsStepShifter K (constNonbot c) where
  map_bot := constNonbot_bot c
  mono := monotone_constNonbot c
  selfVis x k hk _ := by
    by_cases hx : x = ⊥
    · simp [hx]
    rw [show constNonbot c x = c by simp [constNonbot, hx]]
    exact extVisReplace_self_of_le hc hk
  blockwise _ := Or.inr ⟨c, hc, fun i _ => by simp⟩
  bot_blocks _ _ _ hbot := by
    rw [constNonbot_ofOrd] at hbot
    exact absurd hbot hc0

/-! ### Arity one: every cell has grade `1`, and there is one graded pair -/

/-- On a scheme over `Fin 1` every cell has grade `1`. -/
theorem grade_eq_one_of_fin_one (D : CellScheme (ι := Fin 1) Finset.univ) (d : Cell D) :
    D.grade d = 1 := by
  have hpos := D.grade_pos d
  have hscope := D.grade_le_card_scope d
  have hcard : (D.scope d).card ≤ 1 := (Finset.card_le_univ _).trans (by simp)
  omega

/-- The graded plan of a plan on `Fin 1` has a single member, `(univ, 1)`. -/
theorem gradedPair_unique_fin_one
    (D : CellScheme (ι := Fin 1) Finset.univ)
    {X Y : Finset (Fin 1) × ℕ}
    (hX : X ∈ Plan.gradedPlan D.plan) (hY : Y ∈ Plan.gradedPlan D.plan) : X = Y := by
  rcases X with ⟨BX, jX⟩
  rcases Y with ⟨BY, jY⟩
  obtain ⟨_, hjX0, hjXB⟩ := Plan.mem_gradedPlan.mp hX
  obtain ⟨_, hjY0, hjYB⟩ := Plan.mem_gradedPlan.mp hY
  change 0 < jX at hjX0
  change jX ≤ BX.card at hjXB
  change 0 < jY at hjY0
  change jY ≤ BY.card at hjYB
  have hcX : BX.card ≤ 1 := Finset.card_le_univ BX
  have hcY : BY.card ≤ 1 := Finset.card_le_univ BY
  have hjX : jX = 1 := by omega
  have hjY : jY = 1 := by omega
  have hBXcard : BX.card = 1 := by omega
  have hBYcard : BY.card = 1 := by omega
  have hBXeq : BX = Finset.univ :=
    Finset.eq_of_subset_of_card_le (Finset.subset_univ _) (by simp [hBXcard])
  have hBYeq : BY = Finset.univ :=
    Finset.eq_of_subset_of_card_le (Finset.subset_univ _) (by simp [hBYcard])
  rw [hBXeq, hBYeq, hjX, hjY]

/-! ### The domain: constant row `1` on the arity-one mute scheme -/

/-- The label `1` is self-visible at grade `1`. -/
theorem one_selfVisible :
    extVisibilityReplace (ofOrd (1 : ℕ)) 1 1 = ofOrd (1 : ℕ) := by
  rw [extVisibilityReplace_self_iff]
  refine Or.inr (Or.inr ⟨((1 : ℕ) : Ordinal), rfl, ?_⟩)
  have h := finitePart_limitPart_add_nat (0 : Ordinal) 1
  have hzero : limitPart (0 : Ordinal) = 0 := by simp [limitPart]
  rw [hzero, zero_add] at h
  exact h.symm.le

/-- The semantics on the arity-one mute scheme whose every row is the constant `1`. -/
noncomputable def successorOneSemantics :
    Semantics (SemScheme.muteChain 1).scheme where
  E := fun _ _ => ofOrd (1 : ℕ)
  orderly _ d := by
    change ofOrd (1 : ℕ) = extVisibilityReplace (ofOrd (1 : ℕ))
      ((SemScheme.muteChain 1).scheme.grade d.1)
      ((SemScheme.muteChain 1).scheme.grade d.1)
    rw [grade_eq_one_of_fin_one (D := (SemScheme.muteChain 1).scheme) d.1]
    exact one_selfVisible.symm

/-- The constant-`1` rows are consistent: each row respects the restricted semantics by the
reflexive transform, with availability at the cell itself. -/
theorem successorOneSemantics_consistent : successorOneSemantics.IsConsistent := by
  intro Sig
  refine
    { orderly := successorOneSemantics.orderly Sig
      locality := fun d => by
        change TransformsTo _ (fun _ => ofOrd (1 : ℕ))
          (fun _ => min (ofOrd (1 : ℕ)) (ofOrd (1 : ℕ)))
        simpa using
          (TransformsTo.refl (grade := fun x : (SemScheme.muteChain 1).scheme.below
            ((SemScheme.muteChain 1).scheme.cell d.1) =>
              (SemScheme.muteChain 1).scheme.grade x.1) (fun _ => ofOrd (1 : ℕ)))
      availability := fun _ e _ _ => ⟨e, rfl, le_rfl⟩ }

/-- The arity-one domain with constant row `1`: coded, consistent, bountiful (vacuously —
there is no strict pair of graded indices), complete. -/
noncomputable def successorOneSemScheme : SemScheme 1 where
  scheme := (SemScheme.muteChain 1).scheme
  rows := successorOneSemantics
  rows_coded _ _ := by
    change ExtOrd.IsCodedLabel _ (ofOrd (1 : ℕ))
    exact Or.inr ⟨0, 1, by omega, by simp⟩
  consistent := successorOneSemantics_consistent
  bountiful _ _ hCI hBJ _ hne _ _ _ _ _ _ _ :=
    absurd (gradedPair_unique_fin_one _ hCI hBJ) hne
  complete := (SemScheme.muteChain 1).complete

/-! ### The labelling `γ + 1` -/

/-- Every successor label is self-visible at grade `1`: its finite part is at least `1`. -/
theorem successor_selfVisible (γ : Ordinal) :
    extVisibilityReplace (ofOrd (γ + 1)) 1 1 = ofOrd (γ + 1) := by
  rw [extVisibilityReplace_self_iff]
  refine Or.inr (Or.inr ⟨γ + 1, rfl, ?_⟩)
  have hfp : finitePart (γ + 1) = finitePart γ + 1 := by
    have hdecomp : γ + 1 = (limitPart γ + (finitePart γ : Ordinal)) + 1 :=
      congrArg (fun x : Ordinal => x + 1) (decomposition γ).symm
    have hcast : (finitePart γ : Ordinal) + 1 = ((finitePart γ + 1 : ℕ) : Ordinal) := by simp
    have hnormal : γ + 1 = limitPart γ + ((finitePart γ + 1 : ℕ) : Ordinal) := by
      rw [hdecomp, add_assoc, hcast]
    rw [hnormal, finitePart_limitPart_add_nat]
  rw [hfp]
  exact Nat.le_add_left 1 _

/-- The constant labelling `γ + 1` respects the constant-`1` semantics: orderliness by
self-visibility, locality by the step shifter `constNonbot (γ + 1)` at threshold `1`,
availability at the cell itself. -/
theorem successorOneLabel_respects (γ : Ordinal) :
    RespectsSemantics successorOneSemantics (fun _ => ofOrd (γ + 1)) where
  orderly _ := by
    rw [grade_eq_one_of_fin_one]
    exact (successor_selfVisible γ).symm
  locality Sig := by
    have hgrade : ∀ d : (SemScheme.muteChain 1).scheme.below
        ((SemScheme.muteChain 1).scheme.cell Sig),
        (SemScheme.muteChain 1).scheme.grade d.1 ≤ 1 := fun _ => by
      rw [grade_eq_one_of_fin_one]
    simpa [successorOneSemantics] using
      (isStepShifter_constNonbot (K := 1)
        (c := ofOrd (γ + 1)) (ofOrd_ne_bot _) (successor_selfVisible γ)).transformsTo
          hgrade (fun _ => ofOrd (1 : ℕ))
  availability _ Xi _ _ := ⟨Xi, rfl, le_rfl⟩

/-- **The successor-labelled one-point type** (Lemma 4.2.2, second clause): for `γ + 1 < α`,
the stage type on `successorOneSemScheme` with every cell labelled `γ + 1`. -/
noncomputable def successorOneType (α γ : Ordinal) (hγ : γ + 1 < α) : S α 1 where
  scheme := successorOneSemScheme
  label := fun _ => ofOrd (γ + 1)
  label_bound _ := Or.inl (ofOrd_lt_ofOrd.mpr hγ)
  respects := successorOneLabel_respects γ

/-- For `γ + 1 < α` there is a one-point type with a cell labelled `γ + 1` (the cell exists by
completeness at the graded pair `(univ, 1)`). -/
theorem exists_successorOneType {α γ : Ordinal} (hγ : γ + 1 < α) :
    ∃ (r : S α 1) (Sig : Cell r.scheme.scheme), r.label Sig = ofOrd (γ + 1) := by
  let r := successorOneType α γ hγ
  have hcomplete := r.scheme.complete (Finset.univ, 1)
    (Plan.mem_gradedPlan.mpr ⟨r.scheme.scheme.isPlan.domain_mem, by omega, by simp⟩)
  obtain ⟨Sig, -⟩ := hcomplete
  exact ⟨r, Sig, rfl⟩

/-- At a limit stage, every `γ < α` has a one-point type with a cell labelled `γ + 1`. -/
theorem exists_successorOneType_of_lt {α γ : Ordinal} (hα : Order.IsSuccLimit α)
    (hγ : γ < α) :
    ∃ (r : S α 1) (Sig : Cell r.scheme.scheme), r.label Sig = ofOrd (γ + 1) :=
  exists_successorOneType (hα.add_one_lt hγ)

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ProlongationNormalization
section _Consolidated_003

/-! # Same-carrier normalization of certified links (#166 follow-up)

The target class `IsModelClass` (Knight's model axioms, Def. 3.2.1, as a class for certified
prolongation) and the normalization theorem `prolongsToIn_isModelClass_iff_on`: by
`IsModel.map` (`Knight/ModelMap.lean`) the model class is closed under push-forward, so by
the generic `prolongsToIn_iff_prolongsToOnIn` every certified link `ProlongsToIn IsModel`
normalizes to Knight's literal Def. 5.1.1 shape — an actual model **on the carrier of the
source** whose reduct **equals** the source.

This sits just above `Knight/ModelMap.lean` and below `Knight/Rank.lean`: the source
construction (`Knight/EndogenousExtension.lean`) consumes normalization without importing
the intrinsic-rank lower-bound layer.  Reduct-closure of the class (`isModelClass_reduct`)
stays in `Knight/Rank.lean` with the block machinery it serves.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

/-- Knight's model axioms (Def. 3.2.1) as a **target class** for certified prolongation
(`ProlongsToIn IsModelClass` is Knight-VC's `PaperExactModelExpandsTo`). -/
abbrev IsModelClass : ∀ {δ : LimitStage} {N : Type w}, KnightRealization δ N → Prop :=
  fun R => R.IsModel

/-- The model class is closed under push-forward along a bijection of carriers
(`IsModel.map`, `Knight/ModelMap.lean`; the missing lemma of the #73 audit): the map-closure
hypothesis of `prolongsToIn_iff_prolongsToOnIn`, discharged once for Knight. -/
theorem isModelClass_map {δ : LimitStage} {N N' : Type w} (e : N ≃ N')
    (R' : KnightRealization δ N) (hR' : IsModelClass R') : IsModelClass (R'.map e) :=
  hR'.map e

/-- **Every certified link normalizes to a literal fixed-carrier reduct equation** (Knight's
Def. 5.1.1 verbatim): `R` prolongs to `δ'` through actual models iff some actual model **on
the carrier of `R` itself** reduces **exactly** to `R`.  Immediate from `IsModel.map` via the
generic `prolongsToIn_iff_prolongsToOnIn`; this is what lets the #46 limit construction
consume chains of literal reduct equations (`KnightRealization.IsReductChain`) with no loss
against the up-to-isomorphism links. -/
theorem prolongsToIn_isModelClass_iff_on {δ δ' : LimitStage} {N : Type w}
    (R : KnightRealization δ N) (h : δ ≤ δ') :
    R.ProlongsToIn IsModelClass h ↔ R.ProlongsToOnIn IsModelClass h :=
  Realization.prolongsToIn_iff_prolongsToOnIn
    (fun e R' hR' => isModelClass_map e R' hR') R h

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003
