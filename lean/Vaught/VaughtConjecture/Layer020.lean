/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Scott.Part01
public import VaughtConjecture.Layer015
public import VaughtConjecture.Layer017

/-!
# `VaughtConjecture.Layer020`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ChartLanguage
section _Consolidated_001

/-! # Stage chart languages (#137)

At the terminal semantic boundary, a Knight stage type `p ∈ S^α_n` can be read as an ordinary
`n`-ary **relation symbol** — a *chart* — and a realization as an ordinary relational structure
in the resulting language.  This module defines that encoding at every limit stage and connects
exact face consistency to `InfinitaryLogic`'s standard atomic-diagram API:

* `stageLang α` — the relational chart language at the limit stage `α`
  (`Relations n := S α n`, no function symbols); countable when the stage is
  (`stageLang.countable_relations`);
* `stageStructureOf R` — the chart structure of a realization: `P_p(x̄)` iff `x̄` is injective
  and `R.eval x̄ = some p`;
* `stageStructureEquivOfIsIso` / `isIsoOfStageStructureEquiv` — realization isomorphisms
  correspond to chart-structure isomorphisms, in both directions.  The encoding *reflects*
  isomorphism without modelhood or transfer hypotheses: a language isomorphism of
  `stageStructureOf` structures already transports the complete `Option`-valued labelling;
* `HasCommonChart` and `sameAtomicType_of_commonChart` — a common full/projected chart implies
  equality of the complete atomic diagram (`SameAtomicType`).  Exact face consistency is
  precisely strong enough: invisible faces become *negative* atomic facts
  (`stageHolds_comp_iff_of_eval`), and repeated-coordinate projections are handled by the
  selector `σ`;
* `hasCommonChart_of_eval_eq_some` — two injective tuples literally evaluated to the same stage
  type carry a common (full) chart, so a producer theorem whose conclusion is an exact
  request-face equation already closes the certificate.

**Never identify** (#137): `S α n` is **not** a complete first-order
type — horizontal restriction is partial and request families are not Boolean completions; the
charts are *atomic relation symbols only*.  Equality of complete types does not replace
forth/back: the semantic consumer of this encoding is `InfinitaryLogic`'s `PotentialIso`
(`Knight/ChartKarp.lean`), whose compatibility field is exactly `SameAtomicType`.  No claim is
made that two occurrences of one chart have the same quantified extension behaviour — that is a
producer transfer theorem, not a consequence of this encoding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower

universe w w'

/-- The relational chart language at a limit stage `α`, with one `n`-ary relation for each
stage type in `S α n`. -/
def stageLang (α : LimitStage) : Language.{0, 1} where
  Functions _ := Empty
  Relations n := S α.1 n

instance stageLang.isRelational (α : LimitStage) : (stageLang α).IsRelational :=
  fun _ => inferInstanceAs (IsEmpty Empty)

/-- A countable stage has a countable chart language. -/
theorem stageLang.countable_relations (α : LimitStage)
    (hα : α.1.card ≤ Cardinal.aleph0) : Countable (Σ n, (stageLang α).Relations n) := by
  let (n : ℕ) : Countable (S α.1 n) := StageType.countable_S hα n
  change Countable (Σ n, S α.1 n)
  infer_instance

/-- The relation `P_p` holds of a tuple in a stage chart structure. -/
abbrev StageHolds {α : LimitStage} {M : Type w} [(stageLang α).Structure M] {n : ℕ}
    (p : S α.1 n) (xs : Fin n → M) : Prop :=
  RelMap (L := stageLang α) (n := n) p xs

/-- The chart-language structure associated to a Knight realization: `P_p(x̄)` means that
`x̄` is injective and the realization labels it by `p`. -/
@[instance_reducible] noncomputable def stageStructureOf {α : LimitStage} {M : Type w}
    (R : KnightRealization α M) : (stageLang α).Structure M where
  funMap f := isEmptyElim f
  RelMap p xs := ∃ h : Function.Injective xs, R.eval ⟨xs, h⟩ = some p

theorem stageHolds_stageStructureOf {α : LimitStage} {M : Type w}
    (R : KnightRealization α M) {n : ℕ} (p : S α.1 n) (xs : Fin n → M) :
    @StageHolds α M (stageStructureOf R) n p xs ↔
      ∃ h : Function.Injective xs, R.eval ⟨xs, h⟩ = some p :=
  Iff.rfl

/-- An isomorphism of realizations induces an isomorphism of their stage chart structures. -/
def stageStructureEquivOfIsIso {α : LimitStage} {M : Type w} {N : Type w'}
    {R : KnightRealization α M} {R' : KnightRealization α N} {e : M ≃ N}
    (h : R.IsIso R' e) :
    @Language.Equiv (stageLang α) M N (stageStructureOf R) (stageStructureOf R') :=
  @Language.Equiv.mk (stageLang α) M N (stageStructureOf R) (stageStructureOf R') e
    (fun f => isEmptyElim f) fun {n} p xs => by
      change (∃ hi : Function.Injective (⇑e ∘ xs), R'.eval ⟨⇑e ∘ xs, hi⟩ = some p) ↔
        ∃ hi : Function.Injective xs, R.eval ⟨xs, hi⟩ = some p
      constructor
      · rintro ⟨hi, hp⟩
        exact ⟨hi.of_comp, (h ⟨xs, hi.of_comp⟩).symm.trans hp⟩
      · rintro ⟨hi, hp⟩
        exact ⟨e.injective.comp hi, (h ⟨xs, hi⟩).trans hp⟩

/-- The stage chart encoding reflects isomorphisms: an isomorphism of chart structures already
transports every `Option`-valued realization label.  No modelhood or transfer hypothesis is
needed. -/
theorem isIsoOfStageStructureEquiv {α : LimitStage} {M : Type w} {N : Type w'}
    {R : KnightRealization α M} {R' : KnightRealization α N}
    (e : @Language.Equiv (stageLang α) M N (stageStructureOf R) (stageStructureOf R')) :
    R.IsIso R'
      (@Language.Equiv.toEquiv (stageLang α) M N (stageStructureOf R) (stageStructureOf R') e) := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  let e' : M ≃[stageLang α] N := e
  intro n t
  let ee : M ≃ N := e'.toEquiv
  have key : ∀ p : S α.1 n,
      @StageHolds α N instN n p (⇑e' ∘ ⇑t) ↔ @StageHolds α M instM n p t :=
    fun p => StrongHomClass.map_rel e' p t
  change R'.eval (t.trans ee.toEmbedding) = R.eval t
  apply Option.ext
  intro p
  constructor
  · intro ht
    have htarget : @StageHolds α N instN n p (⇑e' ∘ ⇑t) := by
      refine ⟨e'.toEquiv.injective.comp t.injective, ?_⟩
      have he : (⟨⇑e' ∘ ⇑t, e'.toEquiv.injective.comp t.injective⟩ : Fin n ↪ N) =
          t.trans ee.toEmbedding := by ext i; rfl
      rwa [he]
    obtain ⟨hsrc, hsource⟩ := (key p).mp htarget
    have he : (⟨⇑t, hsrc⟩ : Fin n ↪ M) = t := by ext i; rfl
    rwa [he] at hsource
  · intro hs
    have hsource : @StageHolds α M instM n p t := ⟨t.injective, hs⟩
    obtain ⟨htgt, htarget⟩ := (key p).mpr hsource
    have he : (⟨⇑e' ∘ ⇑t, htgt⟩ : Fin n ↪ N) = t.trans ee.toEmbedding := by ext i; rfl
    rwa [he] at htarget

/-- Exact face consistency determines every relation atom on every (possibly repeated)
subtuple of a labelled injective tuple.  A visible face gives its unique pulled-back label;
an invisible face gives no label (a *negative* atomic fact), and a repeated subtuple satisfies
no chart relation.  Visible-face consistency alone would not prove the negative facts. -/
theorem stageHolds_comp_iff_of_eval {α : LimitStage} {M : Type w}
    {R : KnightRealization α M} (hR : R.IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p)
    {m : ℕ} (q : S α.1 m) (f : Fin m → Fin n) :
    @StageHolds α M (stageStructureOf R) m q (t ∘ f) ↔
      ∃ hf : Function.Injective f, typeMap ⟨f, hf⟩ p = some q := by
  rw [stageHolds_stageStructureOf]
  constructor
  · rintro ⟨htf, hq⟩
    have hf : Function.Injective f := fun i j hij => htf (by simp [hij])
    refine ⟨hf, ?_⟩
    have hface := hR t p (⟨f, hf⟩ : Fin m ↪ Fin n) ht
    have he : (⟨t ∘ f, htf⟩ : Fin m ↪ M) = (⟨f, hf⟩ : Fin m ↪ Fin n).trans t := by
      ext i
      rfl
    rw [he] at hq
    exact hface.symm.trans hq
  · rintro ⟨hf, hq⟩
    have htf : Function.Injective (t ∘ f) := t.injective.comp hf
    refine ⟨htf, ?_⟩
    have hface := hR t p (⟨f, hf⟩ : Fin m ↪ Fin n) ht
    have he : (⟨t ∘ f, htf⟩ : Fin m ↪ M) = (⟨f, hf⟩ : Fin m ↪ Fin n).trans t := by
      ext i
      rfl
    rw [he]
    exact hface.trans hq

/-- Two labelled tuples carrying the same full chart have the same atomic chart-language type.
This includes equality atoms, repeated relation tuples, and invisible faces. -/
theorem sameAtomicType_of_eval_eq_some {α : LimitStage} {M : Type w} {N : Type w'}
    {R : KnightRealization α M} {R' : KnightRealization α N}
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    {n : ℕ} {a : Fin n ↪ M} {b : Fin n ↪ N} {p : S α.1 n}
    (ha : R.eval a = some p) (hb : R'.eval b = some p) :
    @SameAtomicType (stageLang α) M (stageStructureOf R) n N (stageStructureOf R') a b := by
  intro idx
  cases idx with
  | eq i j =>
      simp only [AtomicIdx.holds]
      constructor <;> intro hij
      · exact congrArg b (a.injective hij)
      · exact congrArg a (b.injective hij)
  | rel q f =>
      exact (stageHolds_comp_iff_of_eval hR ha q f).trans
        (stageHolds_comp_iff_of_eval hR' hb q f).symm

/-- A common projected chart for two tuples: each tuple is the same coordinate projection of
an injective tuple carrying one common full chart.  The selector may repeat coordinates, so this
also covers arbitrary finite tuples rather than only embeddings. -/
def HasCommonChart {α : LimitStage} {M : Type w} {N : Type w'}
    (R : KnightRealization α M) (R' : KnightRealization α N) {n : ℕ}
    (a : Fin n → M) (b : Fin n → N) : Prop :=
  ∃ (m : ℕ) (ta : Fin m ↪ M) (tb : Fin m ↪ N) (σ : Fin n → Fin m) (p : S α.1 m),
    R.eval ta = some p ∧ R'.eval tb = some p ∧ ta ∘ σ = a ∧ tb ∘ σ = b

/-- Two injective tuples evaluated as the same stage type have a common full chart.  Thus a
producer theorem whose conclusion is the literal request-face equation already closes the
chart certificate required by the semantic adapter. -/
theorem hasCommonChart_of_eval_eq_some {α : LimitStage} {M : Type w} {N : Type w'}
    {R : KnightRealization α M} {R' : KnightRealization α N}
    {n : ℕ} {a : Fin n ↪ M} {b : Fin n ↪ N} {p : S α.1 n}
    (ha : R.eval a = some p) (hb : R'.eval b = some p) :
    HasCommonChart R R' a b := by
  refine ⟨n, a, b, id, p, ha, hb, ?_, ?_⟩ <;> funext i <;> rfl

/-- Common projected charts determine the complete atomic diagram in the chart language. -/
theorem sameAtomicType_of_commonChart {α : LimitStage} {M : Type w} {N : Type w'}
    {R : KnightRealization α M} {R' : KnightRealization α N}
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (h : HasCommonChart R R' a b) :
    @SameAtomicType (stageLang α) M (stageStructureOf R) n N (stageStructureOf R') a b := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  obtain ⟨m, ta, tb, σ, p, hta, htb, ha, hb⟩ := h
  have hfull := (sameAtomicType_of_eval_eq_some hR hR' hta htb).relabel σ
  simpa only [ha, hb] using hfull

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FiniteCoverCoordinates
section _Consolidated_002

/-! # Coordinates of a finite cover of a one-point extension

Shared by ordinary one-block comparison and the historical total-chart service.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

universe w

variable {n : ℕ}

/-! ## Initial segments -/

/-- The initial `n`-segment of `Fin (n + 1 + k)`. -/
def initSeg (n k : ℕ) : Fin n ↪ Fin (n + 1 + k) :=
  Fin.castSuccEmb.trans (Fin.castAddEmb k)

/-- The position of the `(n+1)`-st point in `Fin (n + 1 + k)`. -/
def newPos (n k : ℕ) : Fin (n + 1 + k) := Fin.castAdd k (Fin.last n)

theorem initSeg_apply (n k : ℕ) (i : Fin n) : initSeg n k i = Fin.castAdd k (Fin.castSucc i) :=
  rfl

theorem newPos_ne_initSeg (n k : ℕ) (i : Fin n) : newPos n k ≠ initSeg n k i := by
  intro h
  have := (Fin.castAddEmb k).injective h
  exact (Fin.castSucc_lt_last i).ne' this

/-- A tuple extending `t⌢m` extends `t`. -/
theorem initSeg_trans_of_castAdd {M : Type w} {k : ℕ} {t : Fin n ↪ M} {m : M}
    (hm : m ∉ Set.range t) {s : Fin (n + 1 + k) ↪ M}
    (hs : (Fin.castAddEmb k).trans s = snoc t m hm) :
    (initSeg n k).trans s = t := by
  rw [initSeg, Function.Embedding.trans_assoc, hs, castSuccEmb_trans_snoc]

/-- Restricting a `(k+1)`-point extension to `n + 1` points is concatenating the new point. -/
theorem snoc_eq_comp_castAdd {M : Type w} {k : ℕ} {t : Fin n ↪ M} {s : Fin (n + 1 + k) ↪ M}
    (hs : (initSeg n k).trans s = t) (hm : s (newPos n k) ∉ Set.range t) :
    ⇑(snoc t (s (newPos n k)) hm) = ⇑s ∘ Fin.castAdd k := by
  funext i
  induction i using Fin.lastCases with
  | last => simp [newPos]
  | cast j =>
    rw [Function.comp_apply, snoc_apply_castSucc, ← hs]
    rfl

/-- The new point of an extension of `t` is fresh. -/
theorem newPos_not_mem_range {M : Type w} {k : ℕ} {t : Fin n ↪ M} {s : Fin (n + 1 + k) ↪ M}
    (hs : (initSeg n k).trans s = t) : s (newPos n k) ∉ Set.range t := by
  rintro ⟨i, hi⟩
  rw [← hs] at hi
  exact newPos_ne_initSeg n k i (s.injective hi).symm

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FiniteRequestData
section _Consolidated_003

/-! # Finite request data and elementary countability

Pattern codes retain their original admissibility predicate. This module contains no
request enumeration, scheduler, or stopping-rank theory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

variable {α : Ordinal.{0}} {n : ℕ}

/-! ### The bottom-pattern quotient theorem -/

/-- **The bottom-pattern quotient** (scratch-compiled by the user, 2026-08-26):
`BottomPatternFamily D q'` depends only on the finite bottom/non-bottom pattern of `q'` on
the cells of grade at most `n`, not on the full unbounded labelling. -/
theorem bottomPatternFamily_eq_of_pattern_eq {D : SemScheme (n + 1)}
    (q₁ q₂ : Cell D.scheme → ExtOrd)
    (hpat : ∀ Θ : D.scheme.below (Finset.univ, n),
      q₁ Θ.1 = ⊥ ↔ q₂ Θ.1 = ⊥) :
    BottomPatternFamily (α := α) D q₁ = BottomPatternFamily D q₂ := by
  ext q
  constructor
  · rintro ⟨hD, hq⟩
    exact ⟨hD, fun Θ => (hq Θ).trans (hpat Θ)⟩
  · rintro ⟨hD, hq⟩
    exact ⟨hD, fun Θ => (hq Θ).trans (hpat Θ).symm⟩

namespace FixedHeight

/-! ### Pattern codes at an arbitrary limit stage

The stage-`ω` versions live in `Knight/Sentence.lean` (`BotPattern`, `PatternFamily`,
`IsPatternOf`); they are reproduced here at an arbitrary stage, namespaced `FixedHeight` to
keep the lane quarantined. -/

/-- A `−∞`-pattern on `D^{≤ n} = D⟨A, n⟩` (the cells of grade `≤ n`): a finite code. -/
abbrev BotPattern (D : SemScheme (n + 1)) : Type :=
  D.scheme.below (Finset.univ, n) → Bool

/-- The cofaces with domain `D` and `−∞`-pattern `π` on `D^{≤ n}`. -/
def PatternFamily (α : Ordinal.{0}) (D : SemScheme (n + 1)) (π : BotPattern D) :
    Set (S α (n + 1)) :=
  {q | ∃ h : q.scheme = D, ∀ Θ : D.scheme.below (Finset.univ, n),
    q.label (SemScheme.castCell h.symm Θ.1) = ⊥ ↔ π Θ = true}

/-- `BottomPatternFamily D q'` is the pattern family of the pattern of `q'`: the census may
enumerate codes in place of labellings. -/
theorem bottomPatternFamily_eq_patternFamily {D : SemScheme (n + 1)}
    (q' : Cell D.scheme → ExtOrd) (π : BotPattern D)
    (hπ : ∀ Θ, q' Θ.1 = ⊥ ↔ π Θ = true) :
    BottomPatternFamily (α := α) D q' = PatternFamily α D π := by
  ext q
  simp only [BottomPatternFamily, PatternFamily, Set.mem_ofPred_eq, hπ]

/-- `π` is the `−∞`-pattern of some labelling `q'` of `D` respecting the semantics of `D`
(faithfully, no stage bound) and extending `p` along the initial face — the paper's clause
(4)(a)(ii) parameter, seen through its pattern. -/
def IsPatternOf (p : S α n) (D : SemScheme (n + 1)) (π : BotPattern D) : Prop :=
  ∃ hD : ExtendsDomain p D, ∃ q' : Cell D.scheme → ExtOrd,
    RespectsSemantics D.rows q' ∧ (∀ d, q' (hD.cellOf d) = p.label d) ∧
      ∀ Θ, (q' Θ.1 = ⊥ ↔ π Θ = true)

/-! ### Elementary countability -/

variable {M : Type w}

/-- Injective tuples on a countable carrier are countable. -/
instance countable_emb [Countable M] (n : ℕ) : Countable (Fin n ↪ M) :=
  Function.Injective.countable (f := fun f : Fin n ↪ M => (f : Fin n → M))
    DFunLike.coe_injective

/-- The ordinals strictly below a countable ordinal are countable. -/
theorem countable_lt (hβ : α.card ≤ Cardinal.aleph0) :
    Countable {γ : Ordinal.{0} // γ < α} :=
  ((Ordinal.countable_Iic_of_card_le_aleph0 hβ).mono Set.Iio_subset_Iic_self).to_subtype

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.NoTop
section _Consolidated_004

/-! # No countable model of `S^{ω₁}` (Knight, Lemma 11.1.1)

The Knight instance of the cardinal slot bound `TypeTower/Slot.lean` (#44; experiment A1,
`docs/DESIGN.md`).  Knight's Lemma 11.1.1 says that `S^{ω₁}` has no countable model; the
argument uses only covering (Def. 3.2.1(3)), the Uniformity clause (Def. 3.2.1(4)(b)) and counting,
so it is proved here
in the generalised form **every model of `S^{ω₁}` has carrier of size at least `ℵ₁`**
(`IsModel.aleph_one_le_mk_carrier`), with the countable case as the corollary
(`IsModel.not_countable_carrier`).

* The **bands** are the Uniformity intervals `[γ, γ + ω)` for non-successor `γ` (`band γ`);
  for distinct non-successors they are pairwise disjoint (`band_pairwise_disjoint`: a
  non-successor above `γ` is at least `γ + ω`, since both are multiples of `ω`).
* The **index set** is the non-successors below `ω₁` (`UniformityIndex`), of size at least `ℵ₁`
  (`aleph_one_le_mk_uniformityIndex`: the block levels `blockLevel ξ = ω + ω·ξ`, `ξ < ω₁`, inject
  into it).
* The **slots** over a realization are the pairs (labelled injective tuple `t`, cell of the type
  realized at `t`) — `SlotData (R.eval t)`, countable per tuple — with value the realized label
  of that cell (`slotLabel`).
* **Uniformity supplies the witnesses**: the empty tuple is an initial segment of some labelled
  tuple `s` (covering), and for each non-successor `γ < ω₁` clause (4)(b) realizes over `s` a
  type with a cell labelled in `[γ, γ + ω)` (`IsModel.exists_slot_mem_band`).

The generic theorem `lift_mk_le_max_aleph0_carrier_of_forall_exists_slot` then gives
`ℵ₁ ≤ #UniformityIndex ≤ max ℵ₀ #M`, i.e. `ℵ₁ ≤ #M`.  No Knight-specific cardinal argument
and no separate infinitude argument is needed; the carrier universe is arbitrary.  (Knight-VC:
`PaperExactWeakMarkerNonexistence.no_countable_core_uniformity_model_at_aleph1_ord`, stated
for countable carriers only.)

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal Ordinal

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe u

/-! ### The stage `ω₁` -/

/-- The stage `ω₁ = (aleph 1).ord`, the top of Knight's construction, as a limit stage. -/
noncomputable def omegaOneStage : LimitStage :=
  ⟨(aleph 1).ord, Cardinal.isSuccLimit_ord (aleph0_le_aleph 1)⟩

@[simp] theorem omegaOneStage_val : omegaOneStage.1 = (aleph 1).ord := rfl

/-! ### Uniformity bands -/

/-- The **Uniformity band** of a non-successor `γ`: the labels in `[γ, γ + ω)`
(the target interval of Def. 3.2.1(4)(b), `UniformityFamily γ`). -/
def band (γ : Ordinal.{0}) : Set ExtOrd :=
  {x | ofOrd γ ≤ x ∧ x < ofOrd (γ + ω)}

/-- A non-successor strictly above a non-successor `γ` is at least `γ + ω` (both are multiples
of `ω`). -/
theorem add_omega0_le_of_isNonSuccessor {γ γ' : Ordinal.{0}} (hγ : IsNonSuccessor γ)
    (hγ' : IsNonSuccessor γ') (h : γ < γ') : γ + ω ≤ γ' := by
  obtain ⟨a, rfl⟩ :=
    isSuccPrelimit_iff_omega0_dvd.mp (isNonSuccessor_iff_isSuccPrelimit.mp hγ)
  obtain ⟨b, rfl⟩ :=
    isSuccPrelimit_iff_omega0_dvd.mp (isNonSuccessor_iff_isSuccPrelimit.mp hγ')
  rw [← mul_succ]
  exact mul_le_mul_right (Order.succ_le_of_lt ((mul_lt_mul_iff_right₀ omega0_pos).mp h)) ω

/-- The bands of two non-successors `γ < γ'` are disjoint. -/
theorem band_disjoint_of_lt {γ γ' : Ordinal.{0}} (hγ : IsNonSuccessor γ)
    (hγ' : IsNonSuccessor γ') (h : γ < γ') : Disjoint (band γ) (band γ') := by
  rw [Set.disjoint_left]
  rintro x ⟨-, hx⟩ ⟨hx', -⟩
  exact absurd (hx'.trans_lt hx)
    (not_lt.mpr (ofOrd_le_ofOrd.mpr (add_omega0_le_of_isNonSuccessor hγ hγ' h)))

/-- The Uniformity bands of distinct non-successors are pairwise disjoint. -/
theorem band_pairwise_disjoint :
    Pairwise fun γ γ' : {γ : Ordinal.{0} // IsNonSuccessor γ} =>
      Disjoint (band γ.1) (band γ'.1) := by
  intro γ γ' hne
  rcases lt_or_gt_of_ne (Subtype.coe_ne_coe.mpr hne) with h | h
  · exact band_disjoint_of_lt γ.2 γ'.2 h
  · exact (band_disjoint_of_lt γ'.2 γ.2 h).symm

/-! ### The index set: non-successors below `ω₁` -/

/-- The **Uniformity index set** at `ω₁`: the non-successor ordinals `γ < ω₁` (the parameters
of Def. 3.2.1(4)(b) at stage `ω₁`). -/
abbrev UniformityIndex : Type 1 := {γ : Ordinal.{0} // IsNonSuccessor γ ∧ γ < (aleph 1).ord}

theorem UniformityIndex.band_pairwise_disjoint :
    Pairwise fun γ γ' : UniformityIndex => Disjoint (band γ.1) (band γ'.1) :=
  fun γ γ' hne =>
    Knight.band_pairwise_disjoint (i := ⟨γ.1, γ.2.1⟩) (j := ⟨γ'.1, γ'.2.1⟩)
      fun h => hne (Subtype.ext (Subtype.mk.inj h))

/-- The block levels below `ω₁` stay below `ω₁` (`card (ω + ω·ξ) = ℵ₀ + ℵ₀·card ξ < ℵ₁`). -/
theorem blockLevel_lt_ord_aleph_one {ξ : Ordinal.{0}} (hξ : ξ < (aleph 1).ord) :
    blockLevel ξ < (aleph 1).ord := by
  rw [lt_ord] at hξ ⊢
  unfold blockLevel
  rw [card_add, card_mul, card_omega0]
  exact add_lt_of_lt (aleph0_le_aleph 1) aleph0_lt_aleph_one
    (mul_lt_of_lt (aleph0_le_aleph 1) aleph0_lt_aleph_one hξ)

/-- There are at least `ℵ₁` non-successors below `ω₁`: `ξ ↦ blockLevel ξ` injects `ω₁` into
them. -/
theorem aleph_one_le_mk_uniformityIndex : aleph 1 ≤ #UniformityIndex := by
  let e : Set.Iio (aleph 1).ord ↪ UniformityIndex :=
    ⟨fun ξ => ⟨blockLevel ξ.1, Or.inr (isSuccLimit_blockLevel _), blockLevel_lt_ord_aleph_one ξ.2⟩,
      fun ξ η h => Subtype.ext (blockLevel_strictMono.injective (congrArg Subtype.val h))⟩
  have h := mk_le_of_injective e.injective
  rwa [Ordinal.cardinalMk_Iio, card_ord, lift_aleph, Ordinal.lift_one] at h

/-! ### Slots: a labelled tuple together with a cell of its realized type -/

section Slot

variable {α : Ordinal.{0}} {n : ℕ}

/-- The per-tuple slot data of a (possibly undefined) realized type: a cell of the type when
it is defined, nothing otherwise. -/
def SlotData : Option (S α n) → Type
  | none => PEmpty
  | some q => Cell q.scheme.scheme

/-- The value of a slot datum: the realized label of the cell. -/
def slotValue : ∀ o : Option (S α n), SlotData o → ExtOrd
  | none, c => c.elim
  | some q, c => q.label c

/-- Each tuple carries countably many slot data. -/
theorem mk_slotData_le (o : Option (S α n)) : #(SlotData o) ≤ ℵ₀ := by
  cases o with
  | none => exact (lt_aleph0_of_finite PEmpty).le
  | some q => exact (lt_aleph0_of_finite (Cell q.scheme.scheme)).le

/-- A cell of a realized type is a slot datum of the tuple, with the label as value. -/
theorem exists_slotData_of_eq_some {o : Option (S α n)} {q : S α n} (h : o = some q)
    (c : Cell q.scheme.scheme) : ∃ d : SlotData o, slotValue o d = q.label c := by
  subst h
  exact ⟨c, rfl⟩

end Slot

variable {M : Type u}

/-- The **slots** of a Knight realization: an arity, an injective tuple, and a cell of the type
realized there. -/
abbrev Slot {α : LimitStage} (R : KnightRealization α M) : Type u :=
  Σ n : ℕ, Σ t : Fin n ↪ M, SlotData (R.eval t)

/-- The value of a slot: the realized label of its cell. -/
def slotLabel {α : LimitStage} {R : KnightRealization α M} (s : Slot R) : ExtOrd :=
  slotValue (R.eval s.2.1) s.2.2

namespace KnightRealization

variable {α : LimitStage} {R : KnightRealization α M}

/-- **Uniformity supplies a slot in every band**: in a model, for every non-successor `γ < α`
some slot has its value in `[γ, γ + ω)` (covering labels some tuple `s` over the empty tuple;
clause (4)(b) over `s`). -/
theorem IsModel.exists_slot_mem_band (hM : R.IsModel) (γ : Ordinal.{0})
    (hγ : IsNonSuccessor γ) (hγα : γ < α.1) : ∃ s : Slot R, slotLabel s ∈ band γ := by
  obtain ⟨k, s, -, hs⟩ := hM.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨p₀, hp₀⟩ := Option.isSome_iff_exists.mp hs
  obtain ⟨y, hy, q, ⟨Sig, h₁, h₂⟩, -, heq⟩ := hM.uniformity s p₀ hp₀ γ hγ hγα
  obtain ⟨d, hd⟩ := exists_slotData_of_eq_some heq Sig
  refine ⟨⟨_, snoc s y hy, d⟩, ?_⟩
  change ofOrd γ ≤ slotValue _ d ∧ slotValue _ d < ofOrd (γ + ω)
  rw [hd]
  exact ⟨h₁, h₂⟩

/-- **Lemma 11.1.1, generalised.**  Every model of `S^{ω₁}` has carrier of size at least
`ℵ₁`: the `ℵ₁` pairwise-disjoint Uniformity bands below `ω₁` are each witnessed by a slot,
and there are only `max ℵ₀ #M` slots (`lift_mk_le_max_aleph0_carrier_of_forall_exists_slot`). -/
theorem IsModel.aleph_one_le_mk_carrier {R : KnightRealization omegaOneStage M}
    (hM : R.IsModel) : aleph 1 ≤ #M := by
  have h := lift_mk_le_max_aleph0_carrier_of_forall_exists_slot M
    (fun n t => SlotData (R.eval t)) (fun _ t => mk_slotData_le _)
    UniformityIndex.band_pairwise_disjoint (slotLabel (R := R))
    (fun j => hM.exists_slot_mem_band j.1 j.2.1 j.2.2)
  have h₁ := (lift_le.mpr aleph_one_le_mk_uniformityIndex).trans h
  rw [lift_aleph, Ordinal.lift_one, lift_max, lift_aleph0] at h₁
  have h₂ : aleph 1 ≤ lift.{1} #M :=
    (le_max_iff.mp h₁).resolve_left (not_le.mpr aleph0_lt_aleph_one)
  have h₃ : lift.{1} (aleph 1 : Cardinal.{u}) ≤ lift.{1} #M := by
    rwa [lift_aleph, Ordinal.lift_one]
  exact lift_le.mp h₃

/-- **Lemma 11.1.1.**  `S^{ω₁}` has no countable model. -/
theorem IsModel.not_countable_carrier {R : KnightRealization omegaOneStage M}
    (hM : R.IsModel) : ¬ Countable M := fun h =>
  absurd (hM.aleph_one_le_mk_carrier.trans (mk_le_aleph0_iff.mpr h))
    (not_le.mpr aleph0_lt_aleph_one)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OneBlockReceiving
section _Consolidated_005

/-! # The ordinary one-block receiving interface

Exact common upper roots and one-point receiving after one block of reduction.
Logical comparison and descriptive applications are downstream consumers.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

/-! ## The hypothesis -/

/-- **One-block readback**: over an exact common labelled root at `blockStage (γ + 1)`, every
realized one-point coface has a receiving one-point coface with the same reduction to
`blockStage γ`. -/
def OneBlockReadback : Prop :=
  ∀ (γ : Ordinal.{0}) {M N : Type w} (W : KnightRealization (blockStage (γ + 1)) M)
    (W' : KnightRealization (blockStage (γ + 1)) N), W.IsModel → W'.IsModel →
    ∀ {n : ℕ} (t : Fin n ↪ M) (t' : Fin n ↪ N) (p : S (blockStage (γ + 1)).1 n),
      W.eval t = some p → W'.eval t' = some p →
      ∀ (y : M) (hy : y ∉ Set.range t) (q : S (blockStage (γ + 1)).1 (n + 1)),
        W.eval (snoc t y hy) = some q →
        ∃ (y' : N) (hy' : y' ∉ Set.range t') (q' : S (blockStage (γ + 1)).1 (n + 1)),
          W'.eval (snoc t' y' hy') = some q' ∧
          reduceType (blockStage γ).2 (blockStage_le_succ γ) q' =
            reduceType (blockStage γ).2 (blockStage_le_succ γ) q

/-- OBR at a stage presented as `blockStage (γ + 1)`. -/
theorem OneBlockReadback.at (h : OneBlockReadback.{w}) (γ : Ordinal.{0}) {δ : LimitStage}
    (hδ : δ = blockStage (γ + 1)) (hγ : blockStage γ ≤ δ) {M N : Type w}
    (W : KnightRealization δ M) (W' : KnightRealization δ N) (hW : W.IsModel) (hW' : W'.IsModel)
    {n : ℕ} (t : Fin n ↪ M) (t' : Fin n ↪ N) (p : S δ.1 n) (ht : W.eval t = some p)
    (ht' : W'.eval t' = some p) (y : M) (hy : y ∉ Set.range t) (q : S δ.1 (n + 1))
    (hq : W.eval (snoc t y hy) = some q) :
    ∃ (y' : N) (hy' : y' ∉ Set.range t') (q' : S δ.1 (n + 1)),
      W'.eval (snoc t' y' hy') = some q' ∧
      reduceType (blockStage γ).2 hγ q' = reduceType (blockStage γ).2 hγ q := by
  subst hδ
  exact h γ W W' hW hW' t t' p ht ht' y hy q hq

end VaughtConjecture.Knight

end

end _Consolidated_005
