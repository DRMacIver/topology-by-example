/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Karp.All
public import InfinitaryLogic.Scott.Part01
public import Mathlib.Data.Fin.SuccPred
public import Mathlib.Data.Set.Finite.Range
public import VaughtConjecture.Approximation.All
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.TypeTower.All

/-!
# `VaughtConjecture.Knight.Part02`

Consolidated from 29 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.Reduction
section _Consolidated_001

/-! # Knight's vertical reduction of stage types

Ported from Knight-VC `KnightVC/ReductionExpansion.lean` @ f7c7847d (`truncateType`,
`truncateType_dom`, `truncateType_p`, `truncateType_sem_E`, `truncateType_preserves_locality`,
`typeMap_truncateType_comm`), with the hypothesis `α < β` of Knight-VC's `truncateType`
relaxed to `α ≤ β` (the formula is the same; at `α = β` reduction is the identity, which is the
reflexivity law the `TypeTower` needs), the target stage `α` required to be a **limit ordinal**
(as in Def. 3.1.1), and — the content of #88/#89 — Knight-VC's truncation of the semantic rows
removed: the rows are the associated semantics of the scheme and are **fixed** under reduction,
as in the paper.

**Vertical reduction** `S^{ι_{α,β}} : S^β_n → S^α_n` (Knight, Def. 3.1.2 / 5.1.1):
`reduceType hα h t` keeps the domain with its associated semantics (`t.scheme`, rows included)
and truncates every label at stage `α` with the **strict** truncation `Value.truncExt α`
(decision #84: ordinals `≥ α` become `⊤`, ordinals `< α` are kept), so the result satisfies the
strict stage bound (`truncExt_bound`).  Respect of the associated semantics (faithful, Def. 2.5.4)
is preserved **with the semantics fixed** by `RespectsSemantics.truncate` (the reduction half of
Lemma 3.1.3, from the direct witness `TransformsTo.truncExt_target`, #89); this is where the
limit hypothesis `hα : Order.IsSuccLimit α` enters, and why the tower (`Knight.Tower`) is
indexed by limit stages.  The laws: `reduceType_refl` (by the strict bound `label_bound`,
truncation at the stage of the type is the identity — `truncExt_id_of_bound`),
`reduceType_trans` (`truncExt_compose`), and the commutation with horizontal restriction
`typeMap_reduceType_comm` (`typeMap f (reduceType hα h t) = (typeMap f t).map (reduceType hα h)`,
by `rfl` on each branch of the guard: reduction never changes the scheme, hence never changes
visibility).  These are `reduce_refl`, `reduce_trans` and `pull_reduce` of the Knight
`TypeTower` instance (`Knight.Tower.knightTower`).  Nothing beyond `IsSuccLimit α` is needed
for the laws themselves (they are pointwise identities of `truncExt`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value Transform

variable {α β γ : Ordinal.{0}} {m n : ℕ}

/-- **Vertical reduction** of a stage type from stage `β` to a limit stage `α ≤ β` (Knight,
Def. 3.1.2 / 5.1.1; Knight-VC `truncateType`, there for `α < β` and with the rows truncated
too): the same domain with its associated semantics (rows **fixed**), every label strictly
truncated at `α` (`truncExt α`; the strict bound of the result is `truncExt_bound`), respect
transported by `RespectsSemantics.truncate` (Lemma 3.1.3, reduction half).  This is the
`reduce` of the Knight `TypeTower` instance. -/
noncomputable def reduceType (hα : Order.IsSuccLimit α) (_h : α ≤ β) (t : S β n) : S α n where
  scheme := t.scheme
  label d := truncExt α (t.label d)
  label_bound d := truncExt_bound α (t.label d)
  respects := t.respects.truncate hα

@[simp] theorem reduceType_scheme (hα : Order.IsSuccLimit α) (h : α ≤ β) (t : S β n) :
    (reduceType hα h t).scheme = t.scheme :=
  rfl

@[simp] theorem reduceType_label (hα : Order.IsSuccLimit α) (h : α ≤ β) (t : S β n)
    (d : Cell t.scheme.scheme) : (reduceType hα h t).label d = truncExt α (t.label d) := rfl

/-- The rows are fixed under reduction (the paper's Def. 3.1.2: only `p` is truncated). -/
@[simp] theorem reduceType_rows_E (hα : Order.IsSuccLimit α) (h : α ≤ β) (t : S β n)
    (Sig : Cell t.scheme.scheme) (d : t.scheme.scheme.below (t.scheme.scheme.cell Sig)) :
    (reduceType hα h t).scheme.rows.E Sig d = t.scheme.rows.E Sig d := rfl

/-- Reduction to the stage of the type is the identity: labels are already strictly bounded
at `α` (`< ofOrd α` or `⊤`), and `truncExt α` fixes them (`truncExt_id_of_bound`). -/
theorem reduceType_refl (hα : Order.IsSuccLimit α) (t : S α n) : reduceType hα le_rfl t = t :=
  StageType.ext rfl (heq_of_eq (funext fun d => truncExt_id_of_bound (t.label_bound d)))

/-- Reductions compose (`truncExt_compose`). -/
theorem reduceType_trans (hα : Order.IsSuccLimit α) (hβ : Order.IsSuccLimit β)
    (hαβ : α ≤ β) (hβγ : β ≤ γ) (t : S γ n) :
    reduceType hα hαβ (reduceType hβ hβγ t) = reduceType hα (hαβ.trans hβγ) t :=
  StageType.ext rfl (heq_of_eq (funext fun d => truncExt_compose hαβ (t.label d)))

/-- Reduction commutes with horizontal restriction, including definedness (Knight-VC
`typeMap_truncateType_comm`): reduction does not change the scheme, so a face is visible in
`reduceType hα h t` iff it is visible in `t`, and on a visible face the two operations
commute on the nose. -/
theorem typeMap_reduceType_comm (hα : Order.IsSuccLimit α) (h : α ≤ β) (f : Fin m ↪ Fin n)
    (t : S β n) : typeMap f (reduceType hα h t) = (typeMap f t).map (reduceType hα h) := by
  by_cases hr : Finset.univ.image f ∈ t.scheme.scheme.plan
  · rw [typeMap_eq_some f t hr, typeMap_eq_some f (reduceType hα h t) hr, Option.map_some]
    rfl
  · rw [typeMap_eq_none f t hr, typeMap_eq_none f (reduceType hα h t) hr, Option.map_none]

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.Tower
section _Consolidated_002

/-! # The Knight instance of the type tower, over limit stages

New here (no Knight-VC counterpart; Knight-VC states `typeMap_id`, `typeMap_comp`,
`typeMap_truncateType_comm` but has no abstract tower).  Knight's stage types `S α n`
(`Knight.Type`: the paper's `S^α_n` in record form — labels strictly bounded, the associated
semantics of the scheme, faithful respect) with horizontal restriction `typeMap` (`pull`) and
vertical reduction `reduceType` (`reduce`, `Knight.Reduction`: labels truncated, semantics
fixed) form a `TypeTower` over the **limit stages** `LimitStage` (Def. 3.1.1: "α a limit
ordinal"; the faithful transport of respect under reduction, `RespectsSemantics.truncate`, needs
`Order.IsSuccLimit α`, #89).  This is the graduation test of experiment A4 (`docs/DESIGN.md`
§4, §6): the instance is the five laws of `Knight.Type`/`Knight.Reduction`, nothing more, and it
is now the **paper-faithful** tower (#88 (2/2)): the legacy layer (stage-bounded rows truncated
under reduction, Knight-VC's respect predicate) has been retired.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

/-- The **limit stages**: the limit ordinals, the index set of Knight's type spaces
(Def. 3.1.1), ordered as ordinals. -/
def LimitStage : Type 1 := {α : Ordinal.{0} // Order.IsSuccLimit α}

namespace LimitStage

noncomputable instance : LinearOrder LimitStage :=
  inferInstanceAs (LinearOrder {α : Ordinal.{0} // Order.IsSuccLimit α})

/-- The underlying ordinal of a limit stage. -/
abbrev toOrdinal (α : LimitStage) : Ordinal.{0} := α.1

/-- A limit stage is a limit ordinal. -/
theorem isSuccLimit (α : LimitStage) : Order.IsSuccLimit α.toOrdinal := α.2

end LimitStage

/-- Knight's stage types as a type tower over the limit stages: `Ty α n := S α n`,
`pull := typeMap` (partial: defined on the visible faces), `reduce := reduceType` (labels
truncated, semantics fixed).  The paper-faithful A4 instance (#88, #89). -/
noncomputable def knightTower : TypeTower.{1} LimitStage where
  Ty α n := S α.1 n
  pull f t := typeMap f t
  reduce {α _} h := reduceType α.2 h
  pull_refl := typeMap_refl
  pull_trans f g r q h := (typeMap_trans g f r q h).symm
  reduce_refl {α _} := reduceType_refl α.2
  reduce_trans {α β _} hαβ hβγ {_} r := reduceType_trans α.2 β.2 hαβ hβγ r
  pull_reduce {α _} h {_ _} f q := typeMap_reduceType_comm α.2 h f q

@[simp] theorem knightTower_Ty (α : LimitStage) (n : ℕ) : knightTower.Ty α n = S α.1 n := rfl

@[simp] theorem knightTower_pull {α : LimitStage} {m n : ℕ} (f : Fin m ↪ Fin n) (t : S α.1 n) :
    knightTower.pull f t = typeMap f t := rfl

@[simp] theorem knightTower_reduce {α β : LimitStage} (h : α ≤ β) {n : ℕ} (t : S β.1 n) :
    knightTower.reduce h t = reduceType α.2 h t := rfl

/-- The Knight tower has **permutation-total pull**: the range of a permutation is the whole
domain, which is a visible face of every plan (`IsPlan.domain_mem`).  Hence, for Knight
realizations, generic covering and the paper's initial-segment covering (Def. 3.2.1(3)) agree
under visible-face (a fortiori exact) consistency:
`TypeTower.Realization.IsCovering.toInitialSegment knightTower_permTotal` and
`IsInitialSegmentCovering.isCovering` (#38). -/
theorem knightTower_permTotal : knightTower.PermTotal := by
  intro α n σ q
  refine typeMap_isSome_of_mem _ q ?_
  rw [Equiv.coe_toEmbedding, Finset.image_univ_equiv]
  exact q.scheme.scheme.isPlan.domain_mem

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.BlockStages
section _Consolidated_003

/-! # The block schedule, without stopping-rank machinery

Elementary stage arithmetic used by both receiving and the later rank analysis.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value

/-! ### The canonical block schedule -/

/-- The canonical block levels as limit stages: `blockStage ξ := ⟨blockLevel ξ, _⟩` with
`blockLevel ξ = ω + ω·ξ` (`Knight/Value.lean`).  The stage schedule of the Knight stopping rank:
block `ξ` runs from its terminal level `blockStage ξ` to its failed target `blockStage (ξ + 1)`. -/
noncomputable def blockStage (ξ : Ordinal.{0}) : LimitStage :=
  ⟨blockLevel ξ, isSuccLimit_blockLevel ξ⟩

@[simp] theorem blockStage_toOrdinal (ξ : Ordinal.{0}) :
    (blockStage ξ).toOrdinal = blockLevel ξ := rfl

theorem blockStage_strictMono : StrictMono blockStage :=
  fun _ _ h => Subtype.mk_lt_mk.mpr (blockLevel_strictMono h)

theorem blockStage_mono : Monotone blockStage := blockStage_strictMono.monotone

theorem blockStage_le_blockStage_iff {ξ η : Ordinal.{0}} :
    blockStage ξ ≤ blockStage η ↔ ξ ≤ η := blockStage_strictMono.le_iff_le

theorem blockStage_lt_blockStage_iff {ξ η : Ordinal.{0}} :
    blockStage ξ < blockStage η ↔ ξ < η := blockStage_strictMono.lt_iff_lt

/-- The base stage is `ω`: sources of the Knight rank are models of `S^ω`. -/
theorem blockStage_zero : blockStage 0 = ⟨Ordinal.omega0, Ordinal.isSuccLimit_omega0⟩ :=
  Subtype.ext blockLevel_zero

/-- The failed target of block `0` is `ω + ω`. -/
theorem blockStage_one_toOrdinal : (blockStage 1).toOrdinal = Ordinal.omega0 + Ordinal.omega0 := by
  simp [blockLevel]

/-- The failed target of block `ξ` is one `ω`-block above its terminal level. -/
theorem blockStage_succ_toOrdinal (ξ : Ordinal.{0}) :
    (blockStage (ξ + 1)).toOrdinal = blockLevel ξ + Ordinal.omega0 := by
  rw [blockStage_toOrdinal, ← Order.succ_eq_add_one, blockLevel_succ]

namespace KnightRealization

/-- The base-source stage bound. -/
theorem blockStage_zero_le (ξ : Ordinal.{0}) : blockStage 0 ≤ blockStage ξ :=
  blockStage_mono (zero_le : (0 : Ordinal.{0}) ≤ ξ)

/-- Terminal stage to failed target of the same block. -/
theorem blockStage_le_succ (ξ : Ordinal.{0}) : blockStage ξ ≤ blockStage (ξ + 1) :=
  blockStage_mono (le_self_add : ξ ≤ ξ + 1)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.Model
section _Consolidated_004

/-! # Knight models: the axioms of Def. 3.2.1, clause by clause

Knight's Def. 3.2.1: for `α ≤ ω₁` a limit ordinal, a **model of `S^α`** with (nonempty)
domain `M` is a partial function `𝓜` from finite tuples on `M` to `S^α` such that

1. **(arity)** `𝓜(x)` is undefined when `x` repeats an entry, and `𝓜(x) ∈ S^α_n` when it is
   defined on a non-repeating `n`-tuple;
2. **(consistency)** if `𝓜(x) ∈ S^α_n` and `f : m ↪ n`, then `𝓜(x ∘ f) = (S^α f)(𝓜(x))` when
   the right side exists, and is undefined when it does not;
3. **(covering)** every non-repeating tuple `a` has some `x` with `a⌢x ∈ dom 𝓜`;
4. **(existential closure)** if `𝓜(x) = p` with `x` an `n`-tuple, and `U` is a subset of the
   **cofaces** `(S^α ι_{n,n+1})⁻¹(p)` of one of four kinds — (a)(i) generalised saturation,
   (a)(ii) a prescribed `−∞`-pattern, (b) uniformity, (c) high-arity dominance — then there
   are `y ∈ M` and `q ∈ U` with `𝓜(x⌢y) = q`.

Here a Knight model is a `TypeTower.Realization` of the Knight tower `knightTower`
(`KnightRealization`) satisfying `IsModel`, which transcribes the clauses:

* clause (1) is **automatic** from the encoding: `eval : (Fin n ↪ M) → Option (S α n)` is
  only defined on injective tuples and lands in the stage types of the same arity;
* clause (2) is `IsExactParentConsistent` (the exact `Option` equality `eval (f.trans t) =
  typeMap f q`, decided in #38 — `docs/DESIGN.md` §4);
* clause (3) is `IsInitialSegmentCovering` (the paper-literal form; equivalent to the generic
  `IsCovering` for Knight realizations by `knightTower_permTotal`, #38);
* clause (4) is stated once per family — `genSat`, `bottomPattern`, `uniformity`,
  `highGradeDominance` — each saying that **some member of that family** is realized over the
  old tuple as a coface (`RealizesSome`): never universal service of an arbitrary coface.  The
  four families are `GenSatFamily`, `BottomPatternFamily`, `UniformityFamily`,
  `HighGradeDominanceFamily`, with their parameter side conditions stated as hypotheses of the
  corresponding clause.

The paper's inclusion `ι_{n,n+1} : n ↪ n+1` is `Fin.castSuccEmb` (definitionally
`Fin.castAddEmb 1`, the embedding used by `IsInitialSegmentCovering`), the concatenation
`x⌢y` is `snoc`, and the cofaces of `p` are `Coface p`.  In the paper's vocabulary "the arity
of a cell" is our **grade** (`docs/TERMINOLOGY.md`), so (c) asks for a cell of grade `n+1`.

Two sibling-only reroutes of Knight-VC are **not** re-imported (`docs/CONCORDANCE.md`):
KVC-d23 (the `−∞`-pattern clause restricted to stage-bounded proto-types) — here the pattern
source `q'` is any labelling respecting the semantics of `D`, with **no stage bound**, as in
the paper; and KVC-d24 (the dominance witness asked for full scope, forgetting its grade) —
here the witness has grade `n+1`.

Positive-arity domains and stage types are constructed in `Knight.Domain` (#41 (1/3): mute
domains, their one-point extension with the face equation `ExtendsDomain` asks for, and a stage
type on every domain, Prop. 4.3.24); `IsModel` is a predicate with no instance in this file —
existence of models is #41/#42.  Reduction of a
model to a lower limit stage preserves clauses (2) and (3) (`IsModel.consistent_reduct`,
`IsModel.covering_reduct`, from the generic lemmas); preservation of the four
existential-closure clauses — full modelhood of the reduct, `IsModel.reduct` — is proved in
`Knight/ReductModel.lean` (#101; the `−∞`-pattern clause transfers by bountifulness at the
cutoff `n + 1`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower
open CellScheme.restrictFace (toCell)

universe w

/-! ### Knight realizations, concatenation, cofaces -/

/-- A **Knight realization** at the limit stage `α` on the carrier `M`: a realization of the
Knight tower, i.e. a partial labelling of the injective finite tuples of `M` by stage types
`S α n` (the raw data of Def. 3.2.1, clause (1) built in). -/
abbrev KnightRealization (α : LimitStage) (M : Type w) := knightTower.Realization α M

variable {M : Type w} {n : ℕ}

/-- The concatenation `t⌢y` of an injective `n`-tuple `t` with a point `y` not on it, as an
injective `(n+1)`-tuple: `y` sits at the last position (`Fin.snoc`). -/
def snoc (t : Fin n ↪ M) (y : M) (hy : y ∉ Set.range t) : Fin (n + 1) ↪ M :=
  ⟨Fin.snoc (α := fun _ => M) t y, Fin.snoc_injective_of_injective t.injective hy⟩

@[simp] theorem snoc_apply_castSucc (t : Fin n ↪ M) (y : M) (hy : y ∉ Set.range t)
    (i : Fin n) : snoc t y hy (Fin.castSucc i) = t i := by
  simp [snoc]

@[simp] theorem snoc_apply_last (t : Fin n ↪ M) (y : M) (hy : y ∉ Set.range t) :
    snoc t y hy (Fin.last n) = y := by
  simp [snoc]

/-- The old tuple is the initial segment of its concatenation: `(t⌢y) ∘ ι_{n,n+1} = t`. -/
@[simp] theorem castSuccEmb_trans_snoc (t : Fin n ↪ M) (y : M) (hy : y ∉ Set.range t) :
    Fin.castSuccEmb.trans (snoc t y hy) = t := by
  ext i
  exact snoc_apply_castSucc t y hy i

variable {α : Ordinal.{0}}

/-- `q` is a **coface** of `p` (Def. 3.2.1(4)): `q ∈ S^α_{n+1}` restricts along the inclusion
`ι_{n,n+1}` (`Fin.castSuccEmb`) to `p`, i.e. `q ∈ (S^α ι_{n,n+1})⁻¹(p)`.  Knight-VC:
`CompatibleExtensionFiber`. -/
def IsCoface (p : S α n) (q : S α (n + 1)) : Prop :=
  typeMap Fin.castSuccEmb q = some p

/-- The cofaces of `p`, bundled. -/
abbrev Coface (p : S α n) : Type 1 := {q : S α (n + 1) // IsCoface p q}

/-- A domain `D` on `n+1` **extends the domain of `p`** along the initial face: the initial
segment `Fin.castSuccEmb` is visible in `D`'s plan and `D⟨n,n⟩ = dom p`, i.e. the restriction
of `D` (with its associated semantics) to that face is `p`'s domain.  This is the side
condition on `D` in Def. 3.2.1(4)(a). -/
structure ExtendsDomain (p : S α n) (D : SemScheme (n + 1)) : Prop where
  /-- The initial segment is a visible face of `D`'s plan. -/
  visible : Finset.univ.image Fin.castSuccEmb ∈ D.scheme.plan
  /-- `D⟨n,n⟩ = dom p`. -/
  restrict : D.restrictFace Fin.castSuccEmb visible = p.scheme

/-- Transport of cells along an equality of domains (`Cell X.scheme = Fin X.scheme.card`). -/
def SemScheme.castCell {X Y : SemScheme n} (h : X = Y) : Cell X.scheme → Cell Y.scheme :=
  Fin.cast (congrArg (fun Z : SemScheme n => Z.scheme.card) h)

/-- Cell transport along a self-equality is the identity (proof irrelevance). -/
theorem SemScheme.castCell_self {n : ℕ} {X : SemScheme n} (h : X = X) (d : Cell X.scheme) :
    SemScheme.castCell h d = d := rfl

/-- The cell map `dom p → D` of an extension of domains: the cell `d` of `dom p = D⟨n,n⟩` as
a cell of `D` (through the cell map of the face restriction, `toCell`). -/
noncomputable def ExtendsDomain.cellOf {p : S α n} {D : SemScheme (n + 1)}
    (h : ExtendsDomain p D) (d : Cell p.scheme.scheme) : Cell D.scheme :=
  toCell D.scheme Fin.castSuccEmb h.visible (SemScheme.castCell h.restrict.symm d)

/-- The domain of a coface of `p` extends the domain of `p`. -/
theorem IsCoface.extendsDomain {p : S α n} {q : S α (n + 1)} (h : IsCoface p q) :
    ExtendsDomain p q.scheme := by
  have hvis : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan :=
    (typeMap_isSome_iff _ q).mp (by rw [h]; rfl)
  refine ⟨hvis, ?_⟩
  unfold IsCoface at h
  rw [typeMap_eq_some _ q hvis, Option.some.injEq] at h
  subst h
  rfl

/-! ### The four request families of Def. 3.2.1(4)

Each is a set of stage types on `(n+1)`-tuples; the clause for the family asks that some
member be realized over the old tuple *as a coface of `p`* (the paper's `U ⊆ (S^α
ι_{n,n+1})⁻¹(p)`), so the coface condition is stated alongside membership in `RealizesSome`.
The parameter side conditions (`ExtendsDomain`, `RespectsSemantics`, `IsNonSuccessor`, `γ <
α`) are hypotheses of the corresponding `IsModel` clause. -/

/-- **(a)(i) Generalised saturation**: the cofaces with domain `D` (for `D` a domain on `n+1`
with `D⟨n,n⟩ = dom p`, the side condition `ExtendsDomain p D`). -/
def GenSatFamily (D : SemScheme (n + 1)) : Set (S α (n + 1)) :=
  {q | q.scheme = D}

/-- **(a)(ii) Prescribed `−∞`-pattern**: for `D` as in (a)(i) and a labelling `q' : D → ExtOrd`
respecting the semantics of `D` (faithfully, with **no stage bound**) and extending `p`, the
cofaces `q` with domain `D` whose `−∞`-pattern on `D^{≤ n} = D⟨A, n⟩` — the cells of grade
`≤ n`, `D.scheme.below (univ, n)` — is that of `q'`: `q Θ = ⊥ ↔ q' Θ = ⊥`. -/
def BottomPatternFamily (D : SemScheme (n + 1)) (q' : Cell D.scheme → ExtOrd) :
    Set (S α (n + 1)) :=
  {q | ∃ h : q.scheme = D, ∀ Θ : D.scheme.below (Finset.univ, n),
    q.label (SemScheme.castCell h.symm Θ.1) = ⊥ ↔ q' Θ.1 = ⊥}

/-- **(b) Uniformity**: for a non-successor `γ` with `0 ≤ γ < α`, the cofaces with a cell
labelled in `[γ, γ + ω)`. -/
def UniformityFamily (γ : Ordinal.{0}) : Set (S α (n + 1)) :=
  {q | ∃ Sig : Cell q.scheme.scheme,
    ExtOrd.ofOrd γ ≤ q.label Sig ∧ q.label Sig < ExtOrd.ofOrd (γ + Ordinal.omega0)}

/-- **(c) High-grade dominance** (Knight: "high-arity"): for `γ < α`, the cofaces with a cell
of grade `n+1` labelled strictly above `γ`. -/
def HighGradeDominanceFamily (γ : Ordinal.{0}) : Set (S α (n + 1)) :=
  {q | ∃ Sig : Cell q.scheme.scheme,
    q.scheme.scheme.grade Sig = n + 1 ∧ ExtOrd.ofOrd γ < q.label Sig}

/-! ### Models -/

namespace KnightRealization

variable {α : LimitStage} (R : KnightRealization α M)

/-- `R` **realizes some member of `U` over `t` as a coface of `p`** (the conclusion of
Def. 3.2.1(4)): there are `y ∈ M` off `t` and `q ∈ U`, a coface of `p`, with
`R(t⌢y) = q`. -/
def RealizesSome (t : Fin n ↪ M) (p : S α.1 n) (U : Set (S α.1 (n + 1))) : Prop :=
  ∃ (y : M) (hy : y ∉ Set.range t) (q : S α.1 (n + 1)),
    q ∈ U ∧ IsCoface p q ∧ R.eval (snoc t y hy) = some q

/-- A **model of `S^α`** (Knight, Def. 3.2.1), clause by clause.  Clause (1) (arity) is
automatic from the encoding of `KnightRealization`; the carrier is required nonempty. -/
structure IsModel : Prop where
  /-- The domain `M` is nonempty.  Logically redundant — covering labels the empty tuple and
  clause (4)(b)/(c) at `0 < α` then produces a point (see `IsModel.infinite_carrier`) — but
  retained for fidelity to the paper's statement. -/
  nonempty : Nonempty M
  /-- Clause (2), consistency: the label of a face is the partial restriction of the label
  (exact `Option` equality, #38). -/
  consistent : R.IsExactParentConsistent
  /-- Clause (3), covering: every injective tuple is an initial segment of a labelled one. -/
  covering : R.IsInitialSegmentCovering
  /-- Clause (4)(a)(i), generalised saturation: for every domain `D` on `n+1` with
  `D⟨n,n⟩ = dom p`, some coface of `p` with domain `D` is realized over `t`. -/
  genSat : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D → R.RealizesSome t p (GenSatFamily D)
  /-- Clause (4)(a)(ii), prescribed `−∞`-pattern: for `D` as in (a)(i) and every labelling
  `q'` of `D` respecting its semantics (no stage bound) and extending `p` along the cell map
  of the initial face, some coface of `p` with domain `D` and the `−∞`-pattern of `q'` on
  `D^{≤ n}` is realized over `t`. -/
  bottomPattern : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
      RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
      R.RealizesSome t p (BottomPatternFamily D q')
  /-- Clause (4)(b), uniformity: for every non-successor `γ` (zero or a limit) below `α`, some
  coface of `p` with a label in `[γ, γ + ω)` is realized over `t`. -/
  uniformity : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
      R.RealizesSome t p (UniformityFamily γ)
  /-- Clause (4)(c), high-grade dominance: for every `γ < α`, some coface of `p` with a cell
  of grade `n+1` labelled above `γ` is realized over `t`. -/
  highGradeDominance : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, γ < α.1 → R.RealizesSome t p (HighGradeDominanceFamily γ)

variable {R}

/-- Under exact consistency (clause (2)), the label of a concatenation `t⌢y` is automatically a
coface of the label of `t`: the coface condition in the existential-closure clauses is then
redundant, and is kept only to transcribe the paper's `U ⊆ (S^α ι_{n,n+1})⁻¹(p)`. -/
theorem isCoface_of_consistent (hR : R.IsExactParentConsistent) {t : Fin n ↪ M}
    {p : S α.1 n} {y : M} {hy : y ∉ Set.range t} {q : S α.1 (n + 1)}
    (hp : R.eval t = some p) (hq : R.eval (snoc t y hy) = some q) : IsCoface p q := by
  have h := hR (snoc t y hy) q Fin.castSuccEmb hq
  rw [castSuccEmb_trans_snoc, hp] at h
  exact h.symm

/-- A model is visible-face consistent (the generic hypothesis of the `TypeTower` theorems). -/
theorem IsModel.isVisibleFaceConsistent (h : R.IsModel) : R.IsVisibleFaceConsistent :=
  h.consistent.isVisibleFaceConsistent

/-- A model is covering in the generic sense. -/
theorem IsModel.isCovering (h : R.IsModel) : R.IsCovering :=
  h.covering.isCovering

/-- The reduct of a model to a lower limit stage is exactly consistent (clause (2) is preserved
under reduction; generic). -/
theorem IsModel.consistent_reduct (h : R.IsModel) {β : LimitStage} (hβ : β ≤ α) :
    (R.reduct hβ).IsExactParentConsistent :=
  h.consistent.reduct hβ

/-- The reduct of a model to a lower limit stage is initial-segment covering (clause (3) is
preserved under reduction; generic).  The existential-closure clauses are preserved too
(`IsModel.reduct`, `Knight/ReductModel.lean`). -/
theorem IsModel.covering_reduct (h : R.IsModel) {β : LimitStage} (hβ : β ≤ α) :
    (R.reduct hβ).IsInitialSegmentCovering :=
  h.covering.reduct hβ

/-! ### Every model is infinite

Clause (3) labels the empty tuple (an initial segment of some labelled tuple), and clause
(4)(c) at `γ = 0 < α` (or (4)(b) at the non-successor `0`) realizes a coface over every labelled
tuple — with a **fresh** point `y ∉ range t`.  So labelled injective tuples exist in every arity
beyond some `m`, and the carrier is infinite.  No domain construction (#41) is involved: the
model's own existential-closure clauses supply the new points (cf. `NoTop.lean`, which uses the
same two clauses and counting for `α = ω₁`). -/

/-- From a labelled `m`-tuple, a labelled `(m + k)`-tuple for every `k` (clause (4)(c) at `0`). -/
theorem IsModel.exists_labelled_add (h : R.IsModel) {m : ℕ} (t : Fin m ↪ M)
    (ht : (R.eval t).isSome) (k : ℕ) : ∃ s : Fin (m + k) ↪ M, (R.eval s).isSome := by
  induction k with
  | zero => exact ⟨t, ht⟩
  | succ k ih =>
    obtain ⟨s, hs⟩ := ih
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hs
    have h0 : (0 : Ordinal.{0}) < α.1 := by
      simpa [Ordinal.bot_eq_zero] using α.2.bot_lt
    obtain ⟨y, hy, q, -, -, hq⟩ := h.highGradeDominance s p hp 0 h0
    exact ⟨snoc s y hy, by rw [hq]; rfl⟩

/-- A labelled injective tuple of every sufficiently large arity. -/
theorem IsModel.exists_labelled_ge (h : R.IsModel) :
    ∃ m : ℕ, ∀ k : ℕ, ∃ s : Fin (m + k) ↪ M, (R.eval s).isSome := by
  obtain ⟨k, s, -, hs⟩ := h.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  exact ⟨0 + k, fun j => h.exists_labelled_add s hs j⟩

/-- **Every model of `S^α` is infinite** (any limit stage `α`): the ℕ-tier form of "`T` has no
finite models" (Prop. 3.3.5 / `HasNoFiniteModels` in `Knight/Sentence.lean`). -/
theorem IsModel.infinite_carrier (h : R.IsModel) : Infinite M := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  obtain ⟨m, hm⟩ := h.exists_labelled_ge
  let := Fintype.ofFinite M
  obtain ⟨s, -⟩ := hm (Fintype.card M + 1)
  have := Fintype.card_le_of_embedding s
  simp only [Fintype.card_fin] at this
  omega

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CappedDonorFace
section _Consolidated_005

/-! # Literal common faces

The face identification of the capped-donor reference data (`CappedDonor.Ref.face`, with its
lawfulness transport `face_respects`) derived from **literal face restrictions**: when the
request scheme `P` restricted along `fP` and the private scheme `C` restricted along `fC` are the
same domain `F` (as `SemScheme`s), the lower sets `(fP[univ], KA)` of `P` and `(fC[univ], KA)`
of `C` are identified through `F` (`commonFace`), and restricted lawfulness transports along the
identification in both directions (`commonFace_respects`), by the existing transport of respect
along a face restriction (`RespectsSemanticsBelow.restrictFace` / `.of_restrictFace`) and the
transport along an equality of domains (`castBelow_respects`).  The underlying cell of the
identification is computed by `commonFace_val`; the identification preserves grades
(`commonFace_grade`) and the identifications at two grades agree on a common cell
(`commonFace_val_congr`), which is what makes it a graded identification of the whole literal
root; labels transport along an equality of stage types by `StageType.label_castCell`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open CellScheme.restrictFace

/-- Labels transport along an equality of stage types. -/
theorem StageType.label_castCell {α : Ordinal.{0}} {n : ℕ} {X Y : S α n} (h : X = Y)
    (c : Cell X.scheme.scheme) :
    Y.label (SemScheme.castCell (congrArg StageType.scheme h) c) = X.label c := by
  subst h; rfl

namespace CappedDonor

/-- Transport of a lower set along an equality of domains. -/
def castBelow {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ) :
    X.scheme.below BJ ≃ Y.scheme.below BJ :=
  Equiv.cast (congrArg (fun Z : SemScheme n => Z.scheme.below BJ) h)

theorem castBelow_val {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ)
    (d : X.scheme.below BJ) : (castBelow h BJ d).1 = SemScheme.castCell h d.1 := by
  subst h; rfl

theorem castBelow_castBelow_symm {n : ℕ} {X Y : SemScheme n} (h : X = Y)
    (BJ : Finset (Fin n) × ℕ) (d : Y.scheme.below BJ) :
    castBelow h BJ (castBelow h.symm BJ d) = d := by
  subst h; rfl

theorem castBelow_symm_castBelow {n : ℕ} {X Y : SemScheme n} (h : X = Y)
    (BJ : Finset (Fin n) × ℕ) (d : X.scheme.below BJ) :
    castBelow h.symm BJ (castBelow h BJ d) = d := by
  subst h; rfl

theorem castBelow_symm {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ) :
    (castBelow h BJ).symm = castBelow h.symm BJ := by
  subst h; rfl

/-- Restricted lawfulness transports along an equality of domains. -/
theorem castBelow_respects {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ)
    (r : Y.scheme.below BJ → ExtOrd) :
    RespectsSemanticsBelow Y.rows BJ r ↔
      RespectsSemanticsBelow X.rows BJ (fun d => r (castBelow h BJ d)) := by
  subst h; exact Iff.rfl

/-- Transport of a cell along an equality of domains keeps its grade. -/
theorem castCell_grade {n : ℕ} {X Y : SemScheme n} (h : X = Y) (c : Cell X.scheme) :
    Y.scheme.grade (SemScheme.castCell h c) = X.scheme.grade c := by
  subst h; rfl

section CommonFace

variable {n nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J} {F : SemScheme n}
  (fP : Fin n ↪ Fin (nP + 1)) (hvP : Finset.univ.image fP ∈ P.scheme.plan)
  (hP : P.restrictFace fP hvP = F)
  (fC : Fin n ↪ Fin J) (hvC : Finset.univ.image fC ∈ C.scheme.plan)
  (hC : C.restrictFace fC hvC = F) (KA : ℕ)

/-- The face bijection on the request side. -/
noncomputable abbrev bP :
    (P.restrictFace fP hvP).scheme.below (Finset.univ, KA) ≃
      P.scheme.below (Finset.univ.image fP, KA) :=
  belowEquiv P.scheme fP hvP (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fP, KA)) rfl

/-- The face bijection on the private side. -/
noncomputable abbrev bC :
    (C.restrictFace fC hvC).scheme.below (Finset.univ, KA) ≃
      C.scheme.below (Finset.univ.image fC, KA) :=
  belowEquiv C.scheme fC hvC (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fC, KA)) rfl

/-- **The identification of the two copies of a literally common face**: through the common
restriction `F`, along the bijections `belowEquiv` of the face restrictions. -/
noncomputable def commonFace :
    P.scheme.below (Finset.univ.image fP, KA) ≃ C.scheme.below (Finset.univ.image fC, KA) :=
  (bP fP hvP KA).symm.trans
    ((castBelow hP (Finset.univ, KA)).trans
      ((castBelow hC.symm (Finset.univ, KA)).trans (bC fC hvC KA)))

theorem commonFace_apply (a : P.scheme.below (Finset.univ.image fP, KA)) :
    commonFace fP hvP hP fC hvC hC KA a =
      bC fC hvC KA (castBelow hC.symm (Finset.univ, KA)
        (castBelow hP (Finset.univ, KA) ((bP fP hvP KA).symm a))) := rfl

theorem commonFace_symm_apply (e : C.scheme.below (Finset.univ.image fC, KA)) :
    (commonFace fP hvP hP fC hvC hC KA).symm e =
      bP fP hvP KA (castBelow hP.symm (Finset.univ, KA)
        (castBelow hC (Finset.univ, KA) ((bC fC hvC KA).symm e))) := by
  simp only [commonFace, Equiv.symm_trans_apply, Equiv.symm_symm, castBelow_symm]

/-- The underlying cell of the identification. -/
theorem commonFace_val (a : P.scheme.below (Finset.univ.image fP, KA)) :
    (commonFace fP hvP hP fC hvC hC KA a).1 =
      toCell C.scheme fC hvC (SemScheme.castCell hC.symm (SemScheme.castCell hP
        ((bP fP hvP KA).symm a).1)) := by
  change (toCell C.scheme fC hvC (castBelow hC.symm (Finset.univ, KA)
    (castBelow hP (Finset.univ, KA) ((bP fP hvP KA).symm a))).1) = _
  rw [castBelow_val, castBelow_val]

/-- The identification preserves grades. -/
theorem commonFace_grade (a : P.scheme.below (Finset.univ.image fP, KA)) :
    C.scheme.grade (commonFace fP hvP hP fC hvC hC KA a).1 = P.scheme.grade a.1 := by
  rw [commonFace_val]
  change (C.restrictFace fC hvC).scheme.grade (SemScheme.castCell hC.symm
    (SemScheme.castCell hP ((bP fP hvP KA).symm a).1)) = _
  rw [castCell_grade, castCell_grade]
  exact congrArg P.scheme.grade (toCell_belowEquiv_symm_val P.scheme fP hvP
    (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fP, KA)) rfl a)

/-- The identifications at two grades agree on a common cell. -/
theorem commonFace_val_congr {KA' : ℕ} (a : P.scheme.below (Finset.univ.image fP, KA))
    (a' : P.scheme.below (Finset.univ.image fP, KA')) (h : a.1 = a'.1) :
    (commonFace fP hvP hP fC hvC hC KA a).1 = (commonFace fP hvP hP fC hvC hC KA' a').1 := by
  have e1 : toCell P.scheme fP hvP ((bP fP hvP KA).symm a).1 = a.1 :=
    toCell_belowEquiv_symm_val P.scheme fP hvP (BJ' := (Finset.univ, KA))
      (BJ := (Finset.univ.image fP, KA)) rfl a
  have e2 : toCell P.scheme fP hvP ((bP fP hvP KA').symm a').1 = a'.1 :=
    toCell_belowEquiv_symm_val P.scheme fP hvP (BJ' := (Finset.univ, KA'))
      (BJ := (Finset.univ.image fP, KA')) rfl a'
  have e : ((bP fP hvP KA).symm a).1 = ((bP fP hvP KA').symm a').1 :=
    toCell_injective P.scheme fP hvP (e1.trans (h.trans e2.symm))
  rw [commonFace_val, commonFace_val, e]

/-- **Restricted lawfulness transports along the identification**, in both directions. -/
theorem commonFace_respects (r : C.scheme.below (Finset.univ.image fC, KA) → ExtOrd) :
    RespectsSemanticsBelow C.rows (Finset.univ.image fC, KA) r ↔
      RespectsSemanticsBelow P.rows (Finset.univ.image fP, KA)
        (fun a => r (commonFace fP hvP hP fC hvC hC KA a)) := by
  constructor
  · intro hr
    have h1 := hr.restrictFace (f := fC) (hr := hvC) (BJ' := (Finset.univ, KA)) rfl
    have h2 := (castBelow_respects hC.symm (Finset.univ, KA) _).mp h1
    have h3 := (castBelow_respects hP (Finset.univ, KA) _).mp h2
    have h4 := h3.of_restrictFace (f := fP) (hr := hvP) (BJ' := (Finset.univ, KA)) rfl
    exact h4
  · intro hr
    have h1 : RespectsSemanticsBelow (P.restrictFace fP hvP).rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA d))) :=
      hr.restrictFace (f := fP) (hr := hvP) (BJ' := (Finset.univ, KA)) rfl
    have e1 : (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hP (Finset.univ, KA) d))))) =
        fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA d)) :=
      funext fun d => by rw [castBelow_symm_castBelow]
    have h2 : RespectsSemanticsBelow F.rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA
          (bP fP hvP KA (castBelow hP.symm (Finset.univ, KA) d)))) := by
      refine (castBelow_respects hP (Finset.univ, KA) _).mpr ?_
      rw [e1]
      exact h1
    have e2 : (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
          (castBelow hC.symm (Finset.univ, KA) d)))))) =
        fun d => r (commonFace fP hvP hP fC hvC hC KA
          (bP fP hvP KA (castBelow hP.symm (Finset.univ, KA) d))) :=
      funext fun d => by rw [castBelow_castBelow_symm]
    have h3 : RespectsSemanticsBelow (C.restrictFace fC hvC).rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
          (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA) d))))) := by
      refine (castBelow_respects hC.symm (Finset.univ, KA) _).mpr ?_
      rw [e2]
      exact h2
    have h4 : RespectsSemanticsBelow C.rows (Finset.univ.image fC, KA)
        (fun e => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
          (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
            ((bC fC hvC KA).symm e)))))) :=
      h3.of_restrictFace (f := fC) (hr := hvC) (BJ' := (Finset.univ, KA)) rfl
    have he : (fun e => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
          ((bC fC hvC KA).symm e)))))) = r := by
      funext e
      rw [← commonFace_symm_apply fP hvP hP fC hvC hC KA e, Equiv.apply_symm_apply]
    rw [← he]
    exact h4

end CommonFace

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ChartLanguage
section _Consolidated_006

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

end _Consolidated_006

-- Source: VaughtConjecture.Knight.ChartKarp
section _Consolidated_007

/-! # The Karp bridge: potential isomorphism of chart structures (#137)

The semantic boundary object between the Knight-specific producer mathematics and standard
model theory is `InfinitaryLogic`'s `PotentialIso` — a family of finite tuple pairs containing
the empty pair, atomically compatible, and closed under one-point forth/back — **of the stage
chart structures** (`stageStructureOf`, `Knight/ChartLanguage.lean`).  This module contains the
consumer direction:

* `nonempty_iso_of_potentialIso` — a `PotentialIso` between `stageStructureOf R` and
  `stageStructureOf R'` yields an actual isomorphism `Realization.Iso R R'` on countable
  carriers.  The standard countable potential-isomorphism theorem
  (`PotentialIso.countable_toEquiv`) constructs the chart-structure isomorphism, and
  `isIsoOfStageStructureEquiv` reflects it back to the `Option`-valued labels;
* `potentialIsoOfCommonCharts` — the producer-facing constructor: a family of tuple pairs each
  witnessed by one common projected chart (`HasCommonChart`), with the empty pair and one-point
  forth/back, *is* a `PotentialIso` of the chart structures, by
  `sameAtomicType_of_commonChart` under exact face consistency on both sides;
* `nonempty_iso_of_commonCharts` — the composite: such a family yields `Realization.Iso R R'`
  on countable carriers.

There is deliberately **no** parallel Knight back-and-forth structure here: producers either
construct `PotentialIso` directly (its compatibility field, `SameAtomicType`, is exactly the
equal-atomic-diagram output of a transfer theorem) or feed common-chart certificates to
`potentialIsoOfCommonCharts`.  All transfinite back-and-forth recursion and formula induction
(`PotentialIso.family_bfEquiv`, `BFEquiv_implies_agreeQR`) live in `InfinitaryLogic` and are
not rebuilt.

**Never identify** (#137): a `PotentialIso` proves the *given* realizations isomorphic — it
does not construct selected descendant contexts, and equality of complete types does not
replace its forth/back fields.  No claim about atomic models or complete types is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language TypeTower

universe w w'

variable {α : LimitStage}

section Constructor

variable {M : Type w} {N : Type w'}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- A family of finite tuple pairs, each witnessed by one common projected Knight chart,
containing the empty pair and closed under one-point forth/back, is a standard potential
isomorphism of the stage chart structures: exact face consistency turns the common-chart
certificates into atomic compatibility.  This is the producer-facing constructor — the
Knight-specific side supplies exactly these four pieces of data, and every later
back-and-forth consequence is delegated to `InfinitaryLogic`. -/
noncomputable def potentialIsoOfCommonCharts
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R') := by
  letI instM : (stageLang α).Structure M := stageStructureOf R
  letI instN : (stageLang α).Structure N := stageStructureOf R'
  exact PotentialIso.ofExtensionFamily
    (fun n a b => (⟨n, a, b⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    empty_mem
    (fun h => sameAtomicType_of_commonChart hR hR' (commonChart _ h))
    (fun h => forth _ h)
    (fun h => back _ h)

end Constructor

section Countable

variable {M N : Type w}
variable {R : KnightRealization α M} {R' : KnightRealization α N}

/-- **The Karp bridge** (#137): on countable carriers, a standard potential isomorphism of the
stage chart structures yields an actual isomorphism of the underlying Knight realizations.
The standard countable potential-isomorphism theorem constructs the chart-structure
isomorphism, and `isIsoOfStageStructureEquiv` reflects it back to labels — no modelhood
hypothesis is needed. -/
theorem nonempty_iso_of_potentialIso [Countable M] [Countable N]
    (P : @PotentialIso (stageLang α) (stageLang.isRelational α) M N
      (stageStructureOf R) (stageStructureOf R')) :
    Nonempty (R.Iso R') := by
  let instM : (stageLang α).Structure M := stageStructureOf R
  let instN : (stageLang α).Structure N := stageStructureOf R'
  obtain ⟨e⟩ := P.countable_toEquiv
  exact ⟨e.toEquiv, isIsoOfStageStructureEquiv e⟩

/-- On countable carriers, a common-chart family with empty pair and one-point forth/back
yields an actual isomorphism of the underlying Knight realizations. -/
theorem nonempty_iso_of_commonCharts [Countable M] [Countable N]
    (hR : R.IsExactParentConsistent) (hR' : R'.IsExactParentConsistent)
    (family : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)))
    (empty_mem : (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (commonChart : ∀ x ∈ family, HasCommonChart R R' x.2.1 x.2.2)
    (forth : ∀ x ∈ family, ∀ m : M,
      ∃ n' : N, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family)
    (back : ∀ x ∈ family, ∀ n' : N,
      ∃ m : M, (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M) × (Fin n → N)) ∈ family) :
    Nonempty (R.Iso R') :=
  nonempty_iso_of_potentialIso
    (potentialIsoOfCommonCharts hR hR' family empty_mem commonChart forth back)

end Countable

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CommonChartSupply
section _Consolidated_008

/-! # Common source charts and their one-step supply

The small vocabulary shared by the direct selected-chart consumer
(`Knight/SelectedCommonCharts.lean`) and the historical fair-chain consumer
(`Knight/CommonChartChain.lean`), placed below both so that the direct consumer does not import
the chain module.

* `CommonChartNode` — one common full source chart, with no higher-stage witness attached;
* `CommonChartExtension` / `CommonChartStepSupply` — one density witness absorbing a requested
  point, and forcing-lite local density of all common charts;
* `GoodCommonChartExtension` / `RestrictedCommonChartStepSupply Good` — the
  construction-selected restriction: density is required only below good charts, and the
  extension stays good.

The declarations were moved verbatim from `Knight/CommonChartChain.lean`, which re-exports this
module; their names and signatures are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w}
variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- One common full source chart, with no higher-stage witness attached. -/
structure CommonChartNode where
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type : S α.1 arity
  eval₁ : A₁.eval tuple₁ = some type
  eval₂ : A₂.eval tuple₂ = some type

/-- One density witness below a common chart: extend both coordinate tuples
and absorb whichever side's point is currently scheduled. -/
structure CommonChartExtension
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  next : CommonChartNode (A₁ := A₁) (A₂ := A₂)
  emb : Fin nd.arity ↪ Fin next.arity
  trans₁ : emb.trans next.tuple₁ = nd.tuple₁
  trans₂ : emb.trans next.tuple₂ = nd.tuple₂
  serves_left : ∀ x, z = Sum.inl x → ∃ i, next.tuple₁ i = x
  serves_right : ∀ y, z = Sum.inr y → ∃ i, next.tuple₂ i = y

/-- Forcing-lite producer interface: every finite common chart has an
extension meeting either next carrier requirement. -/
def CommonChartStepSupply : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)) (z : M₁ ⊕ M₂),
    Nonempty (CommonChartExtension nd z)

/-- A density witness which stays inside a declared construction-reached
subclass.  This is the useful weak-amalgamation shape: no claim is made about
arbitrary common charts outside `Good`. -/
structure GoodCommonChartExtension
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  extension : CommonChartExtension nd z
  good_next : Good extension.next

/-- Construction-relative forcing interface.  Density is required only below
nodes satisfying the invariant which defines the selected closed subcategory. -/
def RestrictedCommonChartStepSupply
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)), Good nd →
    ∀ z : M₁ ⊕ M₂, Nonempty (GoodCommonChartExtension Good nd z)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.Domain
section _Consolidated_009

/-! # Positive-arity domains: mute schemes and their one-point extension

PR 1 of #41.  `Knight.SemScheme` defines domains with their associated semantics (Def. 2.6.1)
but constructs only the empty one (`StageType.emptySemScheme`, arity 0).  This module builds
domains on plans of **every** arity, with a one-point extension whose face equation is the one
`Knight.Model` consumes (`ExtendsDomain`, `IsCoface`).

## The construction

* **Plans.**  `Plan.extendOnePlan P` is a plan on `Fin (n+1)` in which the initial segment
  `ι_{n,n+1} = Fin.castSuccEmb` is visible and whose restriction to it is `P`
  (`Plan.isPlan_extend_one`, transported to `Fin`; the face equation on plans is
  `Plan.image_castSucc_mem_extendOnePlan_iff`).
* **Cell schemes.**  `CellScheme.extendOne C` is the scheme on that plan whose cells are the
  cells of `C` (scopes pushed along `castSucc`; indices `Fin.castAdd`) followed by **one new
  cell for every graded pair `⟨B,j⟩ ∈ P̂'` with `n ∈ B`** (indices `Fin.natAdd`).  The old cells
  are exactly the cells visible through the initial face, in order, so the face restriction is
  `C` again — `CellScheme.restrictFace_extendOne`, a propositional equality proved by
  components (`CellScheme.ext_of_components`; no `HEq` receipts) — and completeness is
  preserved (`CellScheme.IsComplete.extendOne`).
* **Rows.**  The rows of the new cells are the crux of Knight's §4.3 ("how do we extend a
  bountiful semantics for which all sets `D^{A,k}` are empty to one in which they are not?",
  Defs 4.3.3–4.3.6: standard functions and efficient stacks, Lemma 4.3.20), and for a general
  `D` no cheap choice works: bountifulness (Def. 2.5.14) at `γ = −∞` demands that *every*
  labelling respecting `E⟨C,i⟩` extend to one respecting `E⟨B,j⟩` for `⟨C,i⟩ ≺ ⟨B,j⟩`, so the
  new cells must carry enough rows to accommodate every respecting labelling of the old ones
  — Knight's stacks are the paper's known route.  In particular the naive choice "new rows `−∞`"
  is **refuted** for every non-mute `D` (a prose argument recorded here, not a compiled theorem):
      a cell whose row is `−∞` on its own diagonal is forced to the label `−∞` by
  locality (`RespectsSemanticsBelow.eq_bot_of_mute`), and availability (Def. 2.5.4(2)) at
  the new scope `B ∋ n` then forces every old cell below `⟨B,j⟩` to `−∞` as well, so a non-`⊥`
  respecting labelling of `D⟨C,i⟩` has no extension.
  What is built here is therefore the **mute** semantics (`Semantics.mute`: every row
  constantly `−∞`, the last clause of Knight's Lemma 4.2.2 at every arity): its only respecting
  labelling is `−∞` (`RespectsSemantics.eq_bot_of_mute`), hence it is coded, consistent and
  bountiful for free (`SemScheme.mute`), and the mute one-point extension
  `SemScheme.muteExtendOne` of a mute domain is again mute with the face equation
  `SemScheme.restrictFace_muteExtendOne`: `D.muteExtendOne.restrictFace Fin.castSuccEmb _ = D` —
  the relation `ExtendsDomain p D` of `Knight.Model` asks for.  (For a non-mute `D`,
  `muteExtendOne` discards the old semantics and is *not* an extension of `D`; hence the name.)
  Precisely what is shown: **the all-`⊥` new-row construction cannot extend a non-mute domain.**
  Knight's stacks (§4.3) are the paper's known solution for the rows of the new cells; the
  obstruction does not show that stacks are the only possible solution.
* **Existence.**  `SemScheme.muteChain n` is the chain `D₀ ⊂ D₁ ⊂ ⋯` of mute domains from the
  empty one, so `Nonempty (SemScheme n)` for every `n` (`SemScheme.nonempty`).

## Stage types

* `StageType.ofScheme` is Knight's Prop. 4.3.24 in full generality: **every** domain `D` on
  `Fin (n+1)` carries a stage type at every limit stage `α` — the row of a full-grade cell
  `Σ ∈ D^{A,|A|}` (completeness), which respects `E⟨A,|A|⟩ = E` by consistency
  (`RespectsSemanticsBelow.toRespects`), reduced to stage `α` (`RespectsSemantics.truncate`).
  Hence `Nonempty (S α n)` for every `n` at every limit stage (`StageType.nonempty`).
* `StageType.mute` is the (unique) stage type on a mute domain at any stage, and
  `StageType.exists_isCoface_of_isMute`: every stage type on a mute domain has a coface
  (Def. 3.2.1(4)), on the one-point extension of its domain; hence an extension domain in the
  sense of `ExtendsDomain` (`StageType.exists_extendsDomain_of_isMute`).  The coface for a
  stage type on a **general** domain is Knight's Prop. 4.3.23, which rests on Cor. 4.3.22 /
  Lemma 4.3.21 / Lemma 4.3.19 (the §4.3 completion; Lemma 4.3.19 is a recorded proof-gap,
  `docs/CONCORDANCE.md` §4) — not built here, and not obtainable by any choice of `−∞` rows
  on the new cells (see above).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap)

/-! ### Extensionality by components -/

/-- Two cell schemes are equal when their plans, sizes and cells agree, the cells of the
first read through `Fin.cast` (so no `HEq` on the cell function). -/
theorem CellScheme.ext_of_components {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D₁ D₂ : CellScheme A} (h_plan : D₁.plan = D₂.plan) (h_card : D₁.card = D₂.card)
    (h_cell : ∀ i, D₁.cell (Fin.cast h_card.symm i) = D₂.cell i) : D₁ = D₂ := by
  obtain ⟨P₁, ip₁, c₁, cl₁, cm₁⟩ := D₁
  obtain ⟨P₂, ip₂, c₂, cl₂, cm₂⟩ := D₂
  dsimp only at h_plan h_card h_cell
  subst h_plan h_card
  simp only [Fin.cast_eq_self] at h_cell
  obtain rfl := funext h_cell
  rfl

/-- The cells of propositionally equal schemes correspond along `Fin.cast`. -/
theorem CellScheme.cell_cast_of_eq {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D₁ D₂ : CellScheme A} (h : D₁ = D₂) (i : Cell D₂) :
    D₁.cell (Fin.cast (congrArg CellScheme.card h).symm i) = D₂.cell i := by
  subst h; rfl

/-- Two domains with associated semantics are equal when their plans, sizes, cells and rows
agree, the components of the first read through `Fin.cast` (the analogue of
`StageType.ext_of_components`; no `HEq`). -/
theorem SemScheme.ext_of_components {n : ℕ} {D₁ D₂ : SemScheme n}
    (h_plan : D₁.scheme.plan = D₂.scheme.plan) (h_card : D₁.scheme.card = D₂.scheme.card)
    (h_cell : ∀ i, D₁.scheme.cell (Fin.cast h_card.symm i) = D₂.scheme.cell i)
    (h_row : ∀ (Sig : Cell D₂.scheme) (d : D₂.scheme.below (D₂.scheme.cell Sig)),
      D₁.rows.E (Fin.cast h_card.symm Sig)
        ⟨Fin.cast h_card.symm d.1, by rw [h_cell d.1, h_cell Sig]; exact d.2⟩ =
      D₂.rows.E Sig d) :
    D₁ = D₂ := by
  obtain ⟨⟨P₁, ip₁, c₁, cl₁, cm₁⟩, s₁, _, _, _, _⟩ := D₁
  obtain ⟨⟨P₂, ip₂, c₂, cl₂, cm₂⟩, s₂, _, _, _, _⟩ := D₂
  dsimp only at h_plan h_card h_cell h_row
  subst h_plan h_card
  simp only [Fin.cast_eq_self] at h_cell h_row
  obtain rfl := funext h_cell
  obtain rfl : s₁ = s₂ := Semantics.ext (funext fun Sig => funext fun d => h_row Sig d)
  rfl

/-! ### One-point extension of a plan on `Fin n` -/

end VaughtConjecture.Knight

namespace VaughtConjecture.AmalgamationPlan.Plan

variable {n : ℕ}

/-- One-point extension of a plan on `Fin n` to `Fin (n+1)` (Knight, Def. 2.1.1 step at the
new point; `Plan.isPlan_extend_one` transported to `Fin`): a plan on `Fin (n+1)` in which the
initial segment `ι_{n,n+1}[Fin n]` is visible and the visible faces inside it are exactly the
pushed-forward faces of `P`. -/
theorem exists_extendOne_fin {P : Finset (Finset (Fin n))} (hP : IsPlan Finset.univ P) :
    ∃ Q : Finset (Finset (Fin (n + 1))), IsPlan Finset.univ Q ∧
      Finset.univ.image Fin.castSuccEmb ∈ Q ∧
      ∀ C : Finset (Fin n), C.image Fin.castSuccEmb ∈ Q ↔ C ∈ P := by
  set A : Finset (Fin (n + 1)) := Finset.univ.image Fin.castSuccEmb with hA
  have hx : Fin.last n ∉ A := by
    simp only [hA, Finset.mem_image, Finset.mem_univ, true_and, Fin.coe_castSuccEmb,
      not_exists]
    exact fun i => Fin.castSucc_ne_last i
  have hP₀ : IsPlan A (P.image (Finset.image Fin.castSuccEmb)) := isPlan_image _ hP
  obtain ⟨Q, hQ, hAQ, hres⟩ := isPlan_extend_one hx hP₀
  have huniv : A ∪ {Fin.last n} = Finset.univ := by
    ext y
    simp only [Finset.mem_union, Finset.mem_singleton, Finset.mem_univ, iff_true, hA,
      Finset.mem_image, Finset.mem_univ, true_and, Fin.coe_castSuccEmb]
    rcases Fin.eq_castSucc_or_eq_last y with ⟨j, rfl⟩ | rfl
    · exact Or.inl ⟨j, rfl⟩
    · exact Or.inr rfl
  refine ⟨Q, huniv ▸ hQ, hAQ, fun C => ?_⟩
  have hsub : C.image Fin.castSuccEmb ⊆ A :=
    Finset.image_subset_image (Finset.subset_univ _)
  constructor
  · intro hC
    have hmem : C.image Fin.castSuccEmb ∈ restrictPlan Q A :=
      Finset.mem_inter.mpr ⟨hC, Finset.mem_powerset.mpr hsub⟩
    rw [hres, Finset.mem_image] at hmem
    obtain ⟨B, hB, hBC⟩ := hmem
    rwa [← Finset.image_injective Fin.castSuccEmb.injective hBC]
  · intro hC
    have hmem : C.image Fin.castSuccEmb ∈ restrictPlan Q A := by
      rw [hres]; exact Finset.mem_image_of_mem _ hC
    exact (Finset.mem_inter.mp hmem).1

/-- A chosen one-point extension of a plan on `Fin n` to `Fin (n+1)`. -/
noncomputable def extendOnePlan (P : Finset (Finset (Fin n))) (hP : IsPlan Finset.univ P) :
    Finset (Finset (Fin (n + 1))) :=
  (exists_extendOne_fin hP).choose

variable (P : Finset (Finset (Fin n))) (hP : IsPlan Finset.univ P)

theorem extendOnePlan_isPlan : IsPlan Finset.univ (extendOnePlan P hP) :=
  (exists_extendOne_fin hP).choose_spec.1

/-- The initial segment is visible in the extended plan. -/
theorem castSucc_mem_extendOnePlan : Finset.univ.image Fin.castSuccEmb ∈ extendOnePlan P hP :=
  (exists_extendOne_fin hP).choose_spec.2.1

/-- The face equation on plans: a face of `Fin n` is visible in `P` iff its push-forward is
visible in the extension. -/
theorem image_castSucc_mem_extendOnePlan_iff (C : Finset (Fin n)) :
    C.image Fin.castSuccEmb ∈ extendOnePlan P hP ↔ C ∈ P :=
  (exists_extendOne_fin hP).choose_spec.2.2 C

end VaughtConjecture.AmalgamationPlan.Plan

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap)

/-! ### One-point extension of a cell scheme -/

namespace CellScheme

open CellScheme.restrictFace (pushGraded)

variable {n : ℕ} (C : CellScheme (ι := Fin n) Finset.univ)

/-- The **new graded pairs** of the one-point extension: the pairs `⟨B,j⟩ ∈ P̂'` of the
extended plan whose scope contains the new point `n`. -/
noncomputable def newPairs : Finset (Finset (Fin (n + 1)) × ℕ) :=
  (Plan.gradedPlan (Plan.extendOnePlan C.plan C.isPlan)).filter (fun BJ => Fin.last n ∈ BJ.1)

/-- The **one-point extension** of a cell scheme on `Fin n` to `Fin (n+1)`: the extended plan
`Plan.extendOnePlan`, the old cells with their scopes pushed along `castSucc` (indices
`Fin.castAdd`), and one new cell for every new graded pair (indices `Fin.natAdd`). -/
noncomputable def extendOne : CellScheme (ι := Fin (n + 1)) Finset.univ where
  plan := Plan.extendOnePlan C.plan C.isPlan
  isPlan := Plan.extendOnePlan_isPlan _ _
  card := C.card + C.newPairs.card
  cell := Fin.append (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => (C.newPairs.equivFin.symm j).1)
  cell_mem i := by
    induction i using Fin.addCases with
    | left i =>
      rw [Fin.append_left]
      have h := Plan.mem_gradedPlan.mp (C.cell_mem i)
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (Plan.image_castSucc_mem_extendOnePlan_iff C.plan C.isPlan _).mpr h.1
      · show (C.cell i).2 ≤ ((C.cell i).1.image Fin.castSuccEmb).card
        rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
        exact h.2.2
    | right j =>
      rw [Fin.append_right]
      exact (Finset.mem_filter.mp (C.newPairs.equivFin.symm j).2).1

theorem extendOne_plan : C.extendOne.plan = Plan.extendOnePlan C.plan C.isPlan := rfl

theorem extendOne_card : C.extendOne.card = C.card + C.newPairs.card := rfl

/-- The initial segment is a visible face of the extension. -/
theorem extendOne_visible : Finset.univ.image Fin.castSuccEmb ∈ C.extendOne.plan :=
  Plan.castSucc_mem_extendOnePlan C.plan C.isPlan

@[simp] theorem extendOne_cell_castAdd (i : Cell C) :
    C.extendOne.cell (Fin.castAdd C.newPairs.card i) = pushGraded Fin.castSuccEmb (C.cell i) :=
  Fin.append_left (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => (C.newPairs.equivFin.symm j).1) i

@[simp] theorem extendOne_scope_castAdd (i : Cell C) :
    C.extendOne.scope (Fin.castAdd C.newPairs.card i) = (C.scope i).image Fin.castSuccEmb :=
  congrArg Prod.fst (extendOne_cell_castAdd C i)

@[simp] theorem extendOne_grade_castAdd (i : Cell C) :
    C.extendOne.grade (Fin.castAdd C.newPairs.card i) = C.grade i :=
  congrArg Prod.snd (extendOne_cell_castAdd C i)

@[simp] theorem extendOne_cell_natAdd (j : Fin C.newPairs.card) :
    C.extendOne.cell (Fin.natAdd C.card j) = (C.newPairs.equivFin.symm j).1 :=
  Fin.append_right (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => (C.newPairs.equivFin.symm j).1) j

/-- Every new cell sees the new point. -/
theorem last_mem_extendOne_scope_natAdd (j : Fin C.newPairs.card) :
    Fin.last n ∈ C.extendOne.scope (Fin.natAdd C.card j) := by
  change Fin.last n ∈ (C.extendOne.cell (Fin.natAdd C.card j)).1
  rw [extendOne_cell_natAdd]
  exact (Finset.mem_filter.mp (C.newPairs.equivFin.symm j).2).2

/-- The cells of the extension visible through the initial face are exactly the old cells. -/
theorem extendOne_scope_subset_iff (d : Cell C.extendOne) :
    C.extendOne.scope d ⊆ Finset.univ.image Fin.castSuccEmb ↔
      ∃ i, Fin.castAdd C.newPairs.card i = d := by
  induction d using Fin.addCases with
  | left i =>
    refine ⟨fun _ => ⟨i, rfl⟩, fun _ => ?_⟩
    rw [extendOne_scope_castAdd]
    exact Finset.image_subset_image (Finset.subset_univ _)
  | right j =>
    refine ⟨fun h => ?_, fun ⟨i, hi⟩ => ?_⟩
    · have := h (last_mem_extendOne_scope_natAdd C j)
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Fin.coe_castSuccEmb] at this
      obtain ⟨i, hi⟩ := this
      exact absurd hi (Fin.castSucc_ne_last i)
    · exact absurd hi (Fin.ne_of_val_ne (by simp [Fin.castAdd, Fin.natAdd]; omega))

/-- Pulling an old cell of the extension back along the initial face recovers its graded
index in `C`. -/
theorem pullCell_extendOne_castAdd (i : Cell C) :
    C.extendOne.pullCell Fin.castSuccEmb (Fin.castAdd C.newPairs.card i) = C.cell i := by
  unfold pullCell
  refine Prod.ext ?_ (extendOne_grade_castAdd C i)
  ext x
  simp [extendOne_scope_castAdd]

/-- **The face equation** (cell schemes): the face restriction of the one-point extension
along the initial segment is `C` itself — the old cells are exactly the visible ones, in
order (`Fin.castAdd` is the canonical enumeration), and their pulled-back indices are their
indices in `C`. -/
theorem restrictFace_extendOne :
    C.extendOne.restrictFace Fin.castSuccEmb (extendOne_visible C) = C := by
  have hvis : ∀ c, C.extendOne.scope (Fin.castAdd C.newPairs.card c) ⊆
      Finset.univ.image Fin.castSuccEmb :=
    fun c => (extendOne_scope_subset_iff C _).mpr ⟨c, rfl⟩
  have hsurj : ∀ d, C.extendOne.scope d ⊆ Finset.univ.image Fin.castSuccEmb →
      ∃ c, Fin.castAdd C.newPairs.card c = d :=
    fun d hd => (extendOne_scope_subset_iff C d).mp hd
  have hcard : (C.extendOne.restrictFace Fin.castSuccEmb (extendOne_visible C)).card = C.card :=
    restrictFace.card_restrictFace_of_emb _ _ _ (Fin.strictMono_castAdd _) hvis hsurj
  refine ext_of_components ?_ hcard fun i => ?_
  · ext B
    simp only [restrictFace_plan, Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ,
      true_and, extendOne_plan, Plan.image_castSucc_mem_extendOnePlan_iff]
  · rw [restrictFace.cell_eq, restrictFace.toCell_cast_eq_of_emb C.extendOne Fin.castSuccEmb
      (extendOne_visible C) (e := Fin.castAdd C.newPairs.card) (Fin.strictMono_castAdd _) hvis
      hcard, pullCell_extendOne_castAdd]

/-- The one-point extension of a complete scheme is complete (Def. 2.5.15): a graded pair
seeing the new point has its new cell; one inside the initial segment is the push-forward of a
graded pair of `P̂`, which has a cell in `C`. -/
theorem IsComplete.extendOne (hC : C.IsComplete) : C.extendOne.IsComplete := by
  intro BJ hBJ
  by_cases hlast : Fin.last n ∈ BJ.1
  · refine ⟨Fin.natAdd C.card (C.newPairs.equivFin ⟨BJ, Finset.mem_filter.mpr ⟨hBJ, hlast⟩⟩), ?_⟩
    rw [extendOne_cell_natAdd, Equiv.symm_apply_apply]
  · -- the scope lies in the initial segment: pull it back
    set C₀ : Finset (Fin n) := Finset.univ.filter (fun x => Fin.castSucc x ∈ BJ.1) with hC₀
    have himg : C₀.image Fin.castSuccEmb = BJ.1 := by
      ext y
      simp only [Finset.mem_image, hC₀, Finset.mem_filter, Finset.mem_univ, true_and,
        Fin.coe_castSuccEmb]
      refine ⟨fun ⟨x, hx, hxy⟩ => hxy ▸ hx, fun hy => ?_⟩
      rcases Fin.eq_castSucc_or_eq_last y with ⟨x, rfl⟩ | rfl
      · exact ⟨x, hy, rfl⟩
      · exact absurd hy hlast
    have h := Plan.mem_gradedPlan.mp hBJ
    have hmem : (C₀, BJ.2) ∈ Plan.gradedPlan C.plan := by
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (Plan.image_castSucc_mem_extendOnePlan_iff C.plan C.isPlan C₀).mp
          (by rw [himg]; exact h.1)
      · show BJ.2 ≤ C₀.card
        rw [← Finset.card_image_of_injective C₀ Fin.castSuccEmb.injective, himg]
        exact h.2.2
    obtain ⟨d, hd⟩ := hC _ hmem
    refine ⟨Fin.castAdd C.newPairs.card d, ?_⟩
    rw [extendOne_cell_castAdd, hd]
    exact Prod.ext himg rfl

end CellScheme

/-! ### The mute semantics -/

section Mute

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The **mute semantics** on a cell scheme: every row is constantly `−∞` (Knight, Lemma 4.2.2,
last clause — "assigning the value `−∞` to `E(Σ)(Σ)`" — at every cell).  Orderliness is
`−∞ = −∞ ⊔⁺_k k`. -/
def Semantics.mute (D : CellScheme A) : Semantics D where
  E _ _ := ⊥
  orderly _ _ := (extVisibilityReplace_bot _ _).symm

@[simp] theorem Semantics.mute_E (Sig : Cell D) (d : D.below (D.cell Sig)) :
    (Semantics.mute D).E Sig d = ⊥ := rfl

/-- The constantly-`−∞` labelling of a lower set respects the mute semantics there. -/
theorem RespectsSemanticsBelow.mute (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow (Semantics.mute D) BJ (fun _ => ⊥) :=
  RespectsSemanticsBelow.bot _ _

/-- The constantly-`−∞` labelling respects the mute semantics. -/
theorem RespectsSemantics.mute : RespectsSemantics (Semantics.mute D) (fun _ => ⊥) :=
  RespectsSemantics.bot _

/-- A cell whose row is `−∞` on its own diagonal is forced to the label `−∞`: locality at the
cell itself reads `min (r Σ) (r Σ) = min (σ ⊥) (g _) = ⊥`.  So the only labelling of a lower set
respecting the mute semantics is `−∞`. -/
theorem RespectsSemanticsBelow.eq_bot_of_mute {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow (Semantics.mute D) BJ r) (d : D.below BJ) : r d = ⊥ :=
  h.eq_bot_of_diagonal d rfl

/-- The only labelling respecting the mute semantics is `−∞`. -/
theorem RespectsSemantics.eq_bot_of_mute {p : Cell D → ExtOrd}
    (h : RespectsSemantics (Semantics.mute D) p) (d : Cell D) : p d = ⊥ :=
  h.eq_bot_of_diagonal d rfl

end Mute

/-! ### Mute domains and their one-point extension -/

namespace SemScheme

variable {n : ℕ}

/-- The **mute domain** on a complete cell scheme: the scheme with the mute semantics.  Coding:
`−∞` is coded at every grade; consistency: every row is the `−∞` labelling, which respects the
mute semantics of its lower set; bountifulness (Def. 2.5.14): the only respecting labellings
are `−∞`, so `q' = −∞` always works. -/
noncomputable def mute (C : CellScheme (ι := Fin n) Finset.univ) (hC : C.IsComplete) :
    SemScheme n where
  scheme := C
  rows := Semantics.mute C
  rows_coded _ _ := Or.inl rfl
  consistent _ := RespectsSemanticsBelow.mute _
  bountiful _ _ _ _ _ _ p q _ hp hq _ _ :=
    ⟨fun _ => ⊥, RespectsSemanticsBelow.mute _, fun d => by rw [hq.eq_bot_of_mute d],
      fun d => (hp.eq_bot_of_mute d).symm⟩
  complete := hC

@[simp] theorem mute_scheme (C : CellScheme (ι := Fin n) Finset.univ) (hC : C.IsComplete) :
    (mute C hC).scheme = C := rfl

/-- A domain is **mute** when all its rows are constantly `−∞`. -/
def IsMute (D : SemScheme n) : Prop :=
  ∀ (Sig : Cell D.scheme) (d : D.scheme.below (D.scheme.cell Sig)), D.rows.E Sig d = ⊥

theorem mute_isMute (C : CellScheme (ι := Fin n) Finset.univ) (hC : C.IsComplete) :
    (mute C hC).IsMute :=
  fun _ _ => rfl

theorem IsMute.rows_eq {D : SemScheme n} (hD : D.IsMute) : D.rows = Semantics.mute D.scheme :=
  Semantics.ext (funext fun Sig => funext fun d => hD Sig d)

/-- A mute domain is the mute domain on its scheme. -/
theorem IsMute.eq_mute {D : SemScheme n} (hD : D.IsMute) : D = mute D.scheme D.complete :=
  SemScheme.ext rfl (heq_of_eq hD.rows_eq)

/-- The empty domain is mute (no cells). -/
theorem emptySemScheme_isMute : StageType.emptySemScheme.IsMute := fun Sig => Sig.elim0

/-- **One-point extension**: the mute domain on the one-point extension of the cell scheme of
`D` (`CellScheme.extendOne`).  It is a domain on `n+1` whose face restriction along the initial
segment is the mute domain on `D`'s scheme — so it extends `D` itself (`ExtendsDomain`) exactly
when `D` is mute (`restrictFace_muteExtendOne`); for a non-mute `D` it discards the old semantics
and is not an extension.  For a general `D` the rows of the new cells must accommodate every
respecting labelling of the old ones; all-`⊥` new rows are refuted (module docstring), and Knight's
§4.3 completion (stacks) is the paper's known — not necessarily the only — solution. -/
noncomputable def muteExtendOne (D : SemScheme n) : SemScheme (n + 1) :=
  mute D.scheme.extendOne (D.complete.extendOne)

variable (D : SemScheme n)

@[simp] theorem muteExtendOne_scheme : D.muteExtendOne.scheme = D.scheme.extendOne := rfl

theorem muteExtendOne_isMute : D.muteExtendOne.IsMute := fun _ _ => rfl

/-- The initial segment is a visible face of the extension. -/
theorem muteExtendOne_visible : Finset.univ.image Fin.castSuccEmb ∈ D.muteExtendOne.scheme.plan :=
  CellScheme.extendOne_visible D.scheme

/-- **The face equation**: for a mute domain `D`, the face restriction of its one-point
extension along the initial segment `ι_{n,n+1}` is `D` — exactly `ExtendsDomain.restrict`.
Scheme by `CellScheme.restrictFace_extendOne`; rows: both sides are `−∞`. -/
theorem restrictFace_muteExtendOne (hD : D.IsMute) :
    D.muteExtendOne.restrictFace Fin.castSuccEmb (muteExtendOne_visible D) = D := by
  have hE := CellScheme.restrictFace_extendOne D.scheme
  refine ext_of_components (congrArg CellScheme.plan hE) (congrArg CellScheme.card hE)
    (fun i => CellScheme.cell_cast_of_eq hE i) (fun Sig d => ?_)
  exact (hD Sig d).symm

/-- `p.scheme.muteExtendOne` extends the domain of every stage type `p` on a mute domain, in the
sense of `Knight.Model` (the side condition of Def. 3.2.1(4)(a)). -/
theorem extendsDomain_muteExtendOne {α : Ordinal.{0}} (p : S α n) (hp : p.scheme.IsMute) :
    ExtendsDomain p p.scheme.muteExtendOne :=
  ⟨muteExtendOne_visible _, restrictFace_muteExtendOne _ hp⟩

/-- The chain of mute domains `D₀ ⊂ D₁ ⊂ ⋯`: the empty domain, extended one point at a
time. -/
noncomputable def muteChain : (n : ℕ) → SemScheme n
  | 0 => StageType.emptySemScheme
  | n + 1 => (muteChain n).muteExtendOne

theorem muteChain_isMute : ∀ n, (muteChain n).IsMute
  | 0 => emptySemScheme_isMute
  | n + 1 => muteExtendOne_isMute (muteChain n)

theorem restrictFace_muteChain_succ (n : ℕ) :
    (muteChain (n + 1)).restrictFace Fin.castSuccEmb (muteExtendOne_visible _) = muteChain n :=
  restrictFace_muteExtendOne _ (muteChain_isMute n)

/-- Domains with associated semantics exist at every arity (the positive-arity obligation of
#41; Knight: Lemma 4.2.2 at arity 1, amalgamation beyond). -/
instance nonempty (n : ℕ) : Nonempty (SemScheme n) := ⟨muteChain n⟩

end SemScheme

/-! ### Stage types on every domain, and cofaces over mute domains -/

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- Every cell of a scheme on `Fin (n+1)` lies below the full-grade pair `(univ, n+1)`. -/
theorem gradedLe_univ_succ (C : CellScheme (ι := Fin (n + 1)) Finset.univ) (d : Cell C) :
    GradedLe (C.cell d) (Finset.univ, n + 1) :=
  ⟨Finset.subset_univ _, (C.grade_le_card_scope d).trans
    (by simpa using Finset.card_le_univ (C.scope d))⟩

/-- The full-grade pair `(univ, n+1)` lies in the graded plan of every scheme on `Fin (n+1)`. -/
theorem univ_succ_mem_gradedPlan (C : CellScheme (ι := Fin (n + 1)) Finset.univ) :
    (Finset.univ, n + 1) ∈ Plan.gradedPlan C.plan :=
  Plan.mem_gradedPlan.mpr ⟨C.isPlan.domain_mem, Nat.succ_pos _, by simp⟩

/-- **Every domain carries a stage type** (Knight, Prop. 4.3.24): for a domain `D` on
`Fin (n+1)` and a limit stage `α`, the row `E(Σ)` of a full-grade cell `Σ ∈ D^{A,|A|}` (which
exists by completeness) is a labelling of `D⟨A,|A|⟩ = D` respecting `E` (consistency,
Def. 2.5.12, read through `RespectsSemanticsBelow.toRespects`); its reduction to stage `α`
(`truncExt α`, Def. 3.1.2) respects `E` at stage `α` (`RespectsSemantics.truncate`). -/
noncomputable def ofScheme (hα : Order.IsSuccLimit α) (D : SemScheme (n + 1)) : S α (n + 1) :=
  let Sig := (D.complete _ (univ_succ_mem_gradedPlan D.scheme)).choose
  have hSig : D.scheme.cell Sig = (Finset.univ, n + 1) :=
    (D.complete _ (univ_succ_mem_gradedPlan D.scheme)).choose_spec
  have hall : ∀ d : Cell D.scheme, GradedLe (D.scheme.cell d) (D.scheme.cell Sig) :=
    fun d => hSig ▸ gradedLe_univ_succ D.scheme d
  { scheme := D
    label := fun d => truncExt α (D.rows.E Sig ⟨d, hall d⟩)
    label_bound := fun _ => truncExt_bound α _
    respects := ((D.consistent Sig).toRespects hall).truncate hα }

@[simp] theorem ofScheme_scheme (hα : Order.IsSuccLimit α) (D : SemScheme (n + 1)) :
    (ofScheme hα D).scheme = D := rfl

/-- The stage types of every arity are nonempty at every limit stage: `emptyType` at arity 0,
`ofScheme` on the mute domain `SemScheme.muteChain` beyond. -/
theorem nonempty (hα : Order.IsSuccLimit α) (n : ℕ) : Nonempty (S α n) := by
  cases n with
  | zero => exact ⟨emptyType⟩
  | succ n => exact ⟨ofScheme hα (SemScheme.muteChain (n + 1))⟩

/-- The stage type on a mute domain at any stage: all labels `−∞`. -/
noncomputable def mute (D : SemScheme n) (hD : D.IsMute) : S α n where
  scheme := D
  label _ := ⊥
  label_bound _ := Or.inl (bot_lt_ofOrd α)
  respects := by rw [hD.rows_eq]; exact RespectsSemantics.mute

@[simp] theorem mute_scheme (D : SemScheme n) (hD : D.IsMute) :
    (mute (α := α) D hD).scheme = D := rfl

/-- A stage type on a mute domain has all labels `−∞` (so `StageType.mute` is the only one). -/
theorem label_eq_bot_of_isMute (t : S α n) (ht : t.scheme.IsMute) (d : Cell t.scheme.scheme) :
    t.label d = ⊥ := by
  have h := t.respects
  rw [ht.rows_eq] at h
  exact h.eq_bot_of_mute d

/-- **Cofaces over mute domains** (the ∃-part of Def. 3.2.1(4) for stage types on mute
domains): a stage type `p` on a mute domain has a coface (`IsCoface`, `typeMap ι_{n,n+1} q =
some p`) on the one-point extension of its domain — the mute stage type there.  The restriction
is computed by `typeMap_eq_some_of_emb` with the old cells `Fin.castAdd` as the enumeration of
the visible cells.  (For a general domain this is Knight's Prop. 4.3.23, via the §4.3
completion; not built here.) -/
theorem exists_isCoface_of_isMute (p : S α n) (hp : p.scheme.IsMute) :
    ∃ q : S α (n + 1), IsCoface p q ∧ q.scheme = p.scheme.muteExtendOne := by
  refine ⟨mute p.scheme.muteExtendOne (SemScheme.muteExtendOne_isMute _), ?_, rfl⟩
  have hE := CellScheme.restrictFace_extendOne p.scheme.scheme
  refine typeMap_eq_some_of_emb Fin.castSuccEmb _ p (SemScheme.muteExtendOne_visible _)
    (Fin.castAdd _) (Fin.strictMono_castAdd _)
    (fun c => (CellScheme.extendOne_scope_subset_iff _ _).mpr ⟨c, rfl⟩)
    (fun d hd => (CellScheme.extendOne_scope_subset_iff _ _).mp hd)
    (congrArg CellScheme.plan hE)
    (fun c => CellScheme.pullCell_extendOne_castAdd _ c)
    (fun c => (label_eq_bot_of_isMute p hp c).symm)
    (fun Sig d _ _ => (hp Sig d).symm)

/-- Every stage type on a mute domain has an extension domain in the sense of
`ExtendsDomain` (and its coface on it). -/
theorem exists_extendsDomain_of_isMute (p : S α n) (hp : p.scheme.IsMute) :
    ∃ D : SemScheme (n + 1), ExtendsDomain p D ∧ ∃ q : S α (n + 1), IsCoface p q ∧ q.scheme = D :=
  ⟨_, SemScheme.extendsDomain_muteExtendOne p hp, exists_isCoface_of_isMute p hp⟩

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.Coface
section _Consolidated_010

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

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ExtendOneWith
section _Consolidated_011

/-! # One-point extension of a cell scheme with an explicit plan and explicit new cells

`CellScheme.extendOne` (`Knight/Domain.lean`) chooses the extended plan (`Plan.extendOnePlan`) and
takes one new cell per new graded pair.  A comparison context needs both to be **explicit**: the
plan is prescribed (the two-copy plan on `Fin 4` in `Knight/FourPointDuplication.lean`), and the new
cells are prescribed data (the copies of the old cells).  `CellScheme.extendOneWith` is the same
construction with the plan `Q` and the finite type of new cells `N` as parameters; the face equation
(`restrictFace_extendOneWith`) and completeness (`IsComplete.extendOneWith`) are the repository
proofs with the two chosen facts replaced by the hypotheses `hface` (the plan's face equation) and
`hnew` (every new graded pair has a new cell).  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

namespace CellScheme

variable {n : ℕ} (C : CellScheme (ι := Fin n) Finset.univ)
  (Q : Finset (Finset (Fin (n + 1)))) (hQ : Plan.IsPlan Finset.univ Q)
  (hface : ∀ B : Finset (Fin n), B.image Fin.castSuccEmb ∈ Q ↔ B ∈ C.plan)
  {N : Type*} [Fintype N] (newCell : N → Finset (Fin (n + 1)) × ℕ)
  (hnew_mem : ∀ x, newCell x ∈ Plan.gradedPlan Q)
  (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)

/-- **One-point extension with an explicit plan and explicit new cells**: the old cells with
their scopes pushed along `castSucc` (indices `Fin.castAdd`), then the new cells (indices
`Fin.natAdd`, enumerated by `Fintype.equivFin`). -/
noncomputable def extendOneWith : CellScheme (ι := Fin (n + 1)) Finset.univ where
  plan := Q
  isPlan := hQ
  card := C.card + Fintype.card N
  cell := Fin.append (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j))
  cell_mem i := by
    induction i using Fin.addCases with
    | left i =>
      rw [Fin.append_left]
      have h := Plan.mem_gradedPlan.mp (C.cell_mem i)
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (hface _).mpr h.1
      · change (C.cell i).2 ≤ ((C.cell i).1.image Fin.castSuccEmb).card
        rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
        exact h.2.2
    | right j =>
      rw [Fin.append_right]
      exact hnew_mem _

variable {C Q hQ hface newCell hnew_mem}

section Lemmas

theorem extendOneWith_plan : (extendOneWith C Q hQ hface newCell hnew_mem).plan = Q := rfl

theorem extendOneWith_card :
    (extendOneWith C Q hQ hface newCell hnew_mem).card = C.card + Fintype.card N := rfl

/-- The initial segment is a visible face. -/
theorem extendOneWith_visible :
    Finset.univ.image Fin.castSuccEmb ∈ (extendOneWith C Q hQ hface newCell hnew_mem).plan :=
  (hface _).mpr C.isPlan.domain_mem

@[simp] theorem extendOneWith_cell_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.castAdd (Fintype.card N) i) =
      pushGraded Fin.castSuccEmb (C.cell i) :=
  Fin.append_left (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j)) i

@[simp] theorem extendOneWith_scope_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).scope (Fin.castAdd (Fintype.card N) i) =
      (C.scope i).image Fin.castSuccEmb :=
  congrArg Prod.fst (extendOneWith_cell_castAdd i)

@[simp] theorem extendOneWith_grade_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).grade (Fin.castAdd (Fintype.card N) i) =
      C.grade i :=
  congrArg Prod.snd (extendOneWith_cell_castAdd i)

@[simp] theorem extendOneWith_cell_natAdd (j : Fin (Fintype.card N)) :
    (extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.natAdd C.card j) =
      newCell ((Fintype.equivFin N).symm j) :=
  Fin.append_right (fun i => pushGraded Fin.castSuccEmb (C.cell i))
    (fun j => newCell ((Fintype.equivFin N).symm j)) j

/-- Every new cell sees the new point. -/
theorem last_mem_extendOneWith_scope_natAdd (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)
    (j : Fin (Fintype.card N)) :
    Fin.last n ∈ (extendOneWith C Q hQ hface newCell hnew_mem).scope (Fin.natAdd C.card j) := by
  change Fin.last n ∈ ((extendOneWith C Q hQ hface newCell hnew_mem).cell (Fin.natAdd C.card j)).1
  rw [extendOneWith_cell_natAdd]
  exact hnew_last _

/-- The cells visible through the initial face are exactly the old cells. -/
theorem extendOneWith_scope_subset_iff (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1)
    (d : Cell (extendOneWith C Q hQ hface newCell hnew_mem)) :
    (extendOneWith C Q hQ hface newCell hnew_mem).scope d ⊆ Finset.univ.image Fin.castSuccEmb ↔
      ∃ i, Fin.castAdd (Fintype.card N) i = d := by
  induction d using Fin.addCases with
  | left i =>
    refine ⟨fun _ => ⟨i, rfl⟩, fun _ => ?_⟩
    rw [extendOneWith_scope_castAdd]
    exact Finset.image_subset_image (Finset.subset_univ _)
  | right j =>
    refine ⟨fun h => ?_, fun ⟨i, hi⟩ => ?_⟩
    · have := h (last_mem_extendOneWith_scope_natAdd hnew_last j)
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Fin.coe_castSuccEmb] at this
      obtain ⟨i, hi⟩ := this
      exact absurd hi (Fin.castSucc_ne_last i)
    · exact absurd hi (Fin.ne_of_val_ne (by simp [Fin.castAdd, Fin.natAdd]; omega))

/-- Pulling an old cell back along the initial face recovers its graded index. -/
theorem pullCell_extendOneWith_castAdd (i : Cell C) :
    (extendOneWith C Q hQ hface newCell hnew_mem).pullCell Fin.castSuccEmb
      (Fin.castAdd (Fintype.card N) i) = C.cell i := by
  unfold pullCell
  refine Prod.ext ?_ (extendOneWith_grade_castAdd i)
  ext x
  simp [extendOneWith_scope_castAdd]

/-- **The face equation**: the face restriction along the initial segment is `C`. -/
theorem restrictFace_extendOneWith (hnew_last : ∀ x, Fin.last n ∈ (newCell x).1) :
    (extendOneWith C Q hQ hface newCell hnew_mem).restrictFace Fin.castSuccEmb
      extendOneWith_visible = C := by
  set E := extendOneWith C Q hQ hface newCell hnew_mem with hE
  have hvis : ∀ c, E.scope (Fin.castAdd (Fintype.card N) c) ⊆ Finset.univ.image Fin.castSuccEmb :=
    fun c => (extendOneWith_scope_subset_iff hnew_last _).mpr ⟨c, rfl⟩
  have hsurj : ∀ d, E.scope d ⊆ Finset.univ.image Fin.castSuccEmb →
      ∃ c, Fin.castAdd (Fintype.card N) c = d :=
    fun d hd => (extendOneWith_scope_subset_iff hnew_last d).mp hd
  have hcard : (E.restrictFace Fin.castSuccEmb extendOneWith_visible).card = C.card :=
    restrictFace.card_restrictFace_of_emb _ _ _ (Fin.strictMono_castAdd _) hvis hsurj
  refine ext_of_components ?_ hcard fun i => ?_
  · ext B
    simp only [restrictFace_plan, Finset.mem_filter, Finset.mem_powerset, Finset.subset_univ,
      true_and, extendOneWith_plan, hface]
  · rw [restrictFace.cell_eq, restrictFace.toCell_cast_eq_of_emb E Fin.castSuccEmb
      extendOneWith_visible (e := Fin.castAdd (Fintype.card N)) (Fin.strictMono_castAdd _) hvis
      hcard, pullCell_extendOneWith_castAdd]

/-- **Completeness** of the extension, given a new cell at every new graded pair. -/
theorem IsComplete.extendOneWith (hC : C.IsComplete)
    (hnew : ∀ BJ ∈ Plan.gradedPlan Q, Fin.last n ∈ BJ.1 → ∃ x, newCell x = BJ) :
    (extendOneWith C Q hQ hface newCell hnew_mem).IsComplete := by
  intro BJ hBJ
  by_cases hlast : Fin.last n ∈ BJ.1
  · obtain ⟨x, hx⟩ := hnew BJ hBJ hlast
    refine ⟨Fin.natAdd C.card (Fintype.equivFin N x), ?_⟩
    rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply, hx]
  · set C₀ : Finset (Fin n) := Finset.univ.filter (fun x => Fin.castSucc x ∈ BJ.1) with hC₀
    have himg : C₀.image Fin.castSuccEmb = BJ.1 := by
      ext y
      simp only [Finset.mem_image, hC₀, Finset.mem_filter, Finset.mem_univ, true_and,
        Fin.coe_castSuccEmb]
      refine ⟨fun ⟨x, hx, hxy⟩ => hxy ▸ hx, fun hy => ?_⟩
      rcases Fin.eq_castSucc_or_eq_last y with ⟨x, rfl⟩ | rfl
      · exact ⟨x, hy, rfl⟩
      · exact absurd hy hlast
    have h := Plan.mem_gradedPlan.mp hBJ
    have hmem : (C₀, BJ.2) ∈ Plan.gradedPlan C.plan := by
      refine Plan.mem_gradedPlan.mpr ⟨?_, h.2.1, ?_⟩
      · exact (hface C₀).mp (by rw [himg]; exact h.1)
      · change BJ.2 ≤ C₀.card
        rw [← Finset.card_image_of_injective C₀ Fin.castSuccEmb.injective, himg]
        exact h.2.2
    obtain ⟨d, hd⟩ := hC _ hmem
    refine ⟨Fin.castAdd (Fintype.card N) d, ?_⟩
    rw [extendOneWith_cell_castAdd, hd]
    exact Prod.ext himg rfl

end Lemmas

end CellScheme

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.FiniteCoverCoordinates
section _Consolidated_012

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

end _Consolidated_012

-- Source: VaughtConjecture.Knight.FiniteCutReceiving
section _Consolidated_013

/-! # Finite-cut receiving: the observation interface

This is the existing receiving predicate, moved unchanged below its producers and
applications. Cutoffs are observations; no claim that arbitrary capping preserves
lawfulness is made. Exact consistency separately supplies literal root retention.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {α : LimitStage} {M : Type w}

/-- **Finite-cut receiving** (FC): over a realized root `t ↦ p`, a legal one-point candidate `P`
over `p`, and a proper cutoff `δ` below the stage, some actual coface `q` over `t` on the exact
scheme of `P` agrees with `P` below `δ`. -/
def FiniteCutReceiving (R : KnightRealization α M) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ (P : S α.1 (n + 1)), IsCoface p P →
      ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
        ∃ (y : M) (hy : y ∉ Set.range t) (q : S α.1 (n + 1)), R.eval (snoc t y hy) = some q ∧
          ∃ h : q.scheme = P.scheme,
            ∀ d, min (q.label d) δ = min (P.label (SemScheme.castCell h d)) δ

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.FiniteRequestData
section _Consolidated_014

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

end _Consolidated_014

-- Source: VaughtConjecture.Knight.FiniteTupleGeometry
section _Consolidated_015

/-! # Finite tuple and padded-face geometry

Factorization, append embeddings and designated faces, independent of request enumeration
and infinite runs. All occurrence equations retain their original names and definitions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

/-- Factors through an injective tuple are unique. -/
theorem emb_factor_unique {n N : ℕ} {t : Fin n ↪ M} {w : Fin N ↪ M}
    {f g : Fin n ↪ Fin N} (hf : f.trans w = t) (hg : g.trans w = t) : f = g := by
  refine Function.Embedding.ext fun i => w.injective ?_
  have h1 : w (f i) = t i := congrArg (fun e : Fin n ↪ M => e i) hf
  have h2 : w (g i) = t i := congrArg (fun e : Fin n ↪ M => e i) hg
  exact h1.trans h2.symm

/-- A face of a factoring tuple factors through the composite. -/
theorem trans_factor {k n N : ℕ} {t : Fin n ↪ M} {w : Fin N ↪ M} {g : Fin n ↪ Fin N}
    (hg : g.trans w = t) (f : Fin k ↪ Fin n) : (f.trans g).trans w = f.trans t := by
  ext i
  exact congrArg (fun e : Fin n ↪ M => e (f i)) hg

/-- An embedding avoiding the last index factors through the initial segment. -/
theorem exists_factor_castSucc {k n : ℕ} (g : Fin k ↪ Fin (n + 1))
    (hg : Fin.last n ∉ Set.range g) :
    ∃ g₀ : Fin k ↪ Fin n, g = g₀.trans Fin.castSuccEmb := by
  have hne : ∀ i, g i ≠ Fin.last n := fun i h => hg ⟨i, h⟩
  refine ⟨⟨fun i => (g i).castPred (hne i), fun i j hij => ?_⟩, ?_⟩
  · apply g.injective
    have := congrArg Fin.castSucc hij
    simpa [Fin.castSucc_castPred] using this
  · ext i
    exact congrArg Fin.val (Fin.castSucc_castPred (g i) (hne i)).symm

/-- The face of the one-point extension over the face `g` of the base: `extendFace g` maps
`i < n` to `(g i).castSucc` and the new last index to the new last index — the embedding
along which a coface of the master restricts to a coface of the face. -/
def extendFace {n N : ℕ} (g : Fin n ↪ Fin N) : Fin (n + 1) ↪ Fin (N + 1) :=
  ⟨Fin.snoc (fun i => (g i).castSucc) (Fin.last N),
    Fin.snoc_injective_of_injective (Fin.castSucc_injective N |>.comp g.injective)
      (fun ⟨i, hi⟩ => (Fin.castSucc_lt_last (g i)).ne hi)⟩

@[simp] theorem extendFace_castSucc {n N : ℕ} (g : Fin n ↪ Fin N) (i : Fin n) :
    extendFace g (Fin.castSucc i) = (g i).castSucc := by
  simp [extendFace]

@[simp] theorem extendFace_last {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFace g (Fin.last n) = Fin.last N := by
  simp [extendFace]

/-- The `extendFace` equation on concatenations: extending the master event tuple restricts
along `extendFace g` to the extension of the face tuple. -/
theorem extendFace_trans_snoc {n N : ℕ} (g : Fin n ↪ Fin N) {w : Fin N ↪ M} {y : M}
    (hyw : y ∉ Set.range w) (hyt : y ∉ Set.range (g.trans w)) :
    (extendFace g).trans (snoc w y hyw) = snoc (g.trans w) y hyt := by
  ext i
  induction i using Fin.lastCases with
  | last => simp [snoc]
  | cast i => simp [snoc]

/-- The padded event tuple: the master `w` followed by the fresh block `ys`. -/
def appendEmb {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) : Fin (N + m) ↪ M :=
  ⟨Fin.append w ys, by
    intro a b hab
    induction a using Fin.addCases with
    | left i =>
      induction b using Fin.addCases with
      | left i' =>
        rw [Fin.append_left, Fin.append_left] at hab
        rw [w.injective hab]
      | right j' =>
        rw [Fin.append_left, Fin.append_right] at hab
        exact absurd ⟨i, hab⟩ (hdisj j')
    | right j =>
      induction b using Fin.addCases with
      | left i' =>
        rw [Fin.append_right, Fin.append_left] at hab
        exact absurd ⟨i', hab.symm⟩ (hdisj j)
      | right j' =>
        rw [Fin.append_right, Fin.append_right] at hab
        rw [ys.injective hab]⟩

@[simp] theorem appendEmb_castAdd {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) (i : Fin N) :
    appendEmb w ys hdisj (Fin.castAdd m i) = w i :=
  Fin.append_left _ _ i

@[simp] theorem appendEmb_natAdd {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) (j : Fin m) :
    appendEmb w ys hdisj (Fin.natAdd N j) = ys j :=
  Fin.append_right _ _ j

/-- The master is the initial face of the padded event tuple. -/
theorem castAddEmb_trans_appendEmb {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) :
    (Fin.castAddEmb m).trans (appendEmb w ys hdisj) = w := by
  ext i
  exact appendEmb_castAdd w ys hdisj i

/-- An embedding avoiding the fresh block factors through the initial segment. -/
theorem exists_factor_castAdd {j N m : ℕ} (g : Fin j ↪ Fin (N + m))
    (hg : ∀ i, (g i).val < N) :
    ∃ g₀ : Fin j ↪ Fin N, g = g₀.trans (Fin.castAddEmb m) := by
  refine ⟨⟨fun i => ⟨(g i).val, hg i⟩, fun i i' hii => ?_⟩, ?_⟩
  · have hii' : (⟨(g i).val, hg i⟩ : Fin N) = ⟨(g i').val, hg i'⟩ := hii
    exact g.injective (Fin.ext (congrArg (Fin.val : Fin N → ℕ) hii'))
  · ext i
    rfl

/-- The designated extended face of a `k`-padded one-point master extension: `i < n` goes to
`g i` in the initial block, the new last index to the new last index (the designated
coordinate, AFTER the padding block). -/
def extendFacePad (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    Fin (n + 1) ↪ Fin (N + (k + 1)) where
  toFun := Fin.snoc (fun i => Fin.castAdd (k + 1) (g i)) (Fin.last (N + k))
  inj' := Fin.snoc_injective_of_injective
    (fun a b hab => g.injective
      (Fin.ext (congrArg (Fin.val : Fin (N + (k + 1)) → ℕ) hab)))
    (fun ⟨i, hi⟩ => by
      have h1 : (Fin.castAdd (k + 1) (g i)).val < N := Fin.castAdd_lt _ (g i)
      have hi' : Fin.castAdd (k + 1) (g i) = Fin.last (N + k) := hi
      rw [hi'] at h1
      simp only [Fin.val_last] at h1
      omega)

@[simp] theorem extendFacePad_castSucc (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) (i : Fin n) :
    extendFacePad k g (Fin.castSucc i) = Fin.castAdd (k + 1) (g i) := by
  simp [extendFacePad]

@[simp] theorem extendFacePad_last (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFacePad k g (Fin.last n) = Fin.last (N + k) := by
  simp [extendFacePad]

/-- The old face factors the padded face through the initial segment. -/
theorem castSuccEmb_trans_extendFacePad (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    Fin.castSuccEmb.trans (extendFacePad k g) = g.trans (Fin.castAddEmb (k + 1)) := by
  ext i
  exact congrArg Fin.val (extendFacePad_castSucc k g i)

/-- The padded face of the padded event tuple is the one-point extension of the face tuple
at the designated coordinate. -/
theorem extendFacePad_trans_appendEmb {k n N : ℕ} (g : Fin n ↪ Fin N) {w : Fin N ↪ M}
    {ys : Fin (k + 1) ↪ M} (hdisj : ∀ j, ys j ∉ Set.range w)
    (hyt : ys (Fin.last k) ∉ Set.range (g.trans w)) :
    (extendFacePad k g).trans (appendEmb w ys hdisj) =
      snoc (g.trans w) (ys (Fin.last k)) hyt := by
  ext i
  induction i using Fin.lastCases with
  | last =>
    change appendEmb w ys hdisj (extendFacePad k g (Fin.last n)) = _
    rw [extendFacePad_last]
    have hlast : Fin.last (N + k) = Fin.natAdd N (Fin.last k) := by
      ext
      simp
    rw [hlast, appendEmb_natAdd]
    simp [snoc]
  | cast i =>
    change appendEmb w ys hdisj (extendFacePad k g (Fin.castSucc i)) = _
    rw [extendFacePad_castSucc, appendEmb_castAdd]
    simp [snoc]
/-- Zero padding: `extendFacePad 0` is `extendFace`. -/
theorem extendFacePad_zero {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFacePad 0 g = extendFace g := by
  ext i
  induction i using Fin.lastCases with
  | last =>
    change (extendFacePad 0 g (Fin.last n)).val = (extendFace g (Fin.last n)).val
    rw [extendFacePad_last, extendFace_last]
    rfl
  | cast i =>
    change (extendFacePad 0 g (Fin.castSucc i)).val = (extendFace g (Fin.castSucc i)).val
    rw [extendFacePad_castSucc, extendFace_castSucc]
    rfl

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.FiniteCofaceSupply
section _Consolidated_016

/-! # Prescribed finite coface supply

These contracts prescribe an entire coface. Family-serving supply is kept separately in
`FiniteFamilySupply`; no strengthening is made during extraction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

/-- **The pinned master-coface supply** (the completion gate's missing input): a coface of
the current master whose face over `g⌢last` is a PRESCRIBED coface of the base's face.
This is the exact old-pin/visibility collision: the new domain must keep the initial face
`dom P` literally (the old pin), make the face `g⌢last` VISIBLE in its plan, and restrict
there to `dom q` with the labels of `q` — a span gluing of two prescribed faces over their
common face `dom p`, where the compiled engine (`exists_respects_extends_capped`) pins ONE
face only.  The clean theorem to return to Knight-VC. -/
def PinnedCofaceSupply (β : LimitStage) : Prop :=
  ∀ {N n : ℕ} (P : S β.1 N) (g : Fin n ↪ Fin N) (p : S β.1 n),
    typeMap g P = some p → ∀ q : S β.1 (n + 1), IsCoface p q →
      ∃ Q : S β.1 (N + 1), IsCoface P Q ∧ typeMap (extendFace g) Q = some q

/-- Exact-pair amalgamation for two cofaces of one explicitly supplied base — the coatom
instance of Cor. 4.3.22. -/
def ExactPairAmalgamation (β : LimitStage) : Prop :=
  ∀ {n : ℕ} (p : S β.1 n) (P q : S β.1 (n + 1)),
    IsCoface p P → IsCoface p q →
      ∃ Q : S β.1 (n + 2),
        IsCoface P Q ∧
          typeMap (extendFace (Fin.castSuccEmb : Fin n ↪ Fin (n + 1))) Q = some q

/-- The pinned coface supply contains exact-pair amalgamation (the `N = n + 1`,
`g = castSuccEmb` instance). -/
theorem PinnedCofaceSupply.exactPairAmalgamation (h : PinnedCofaceSupply β) :
    ExactPairAmalgamation β := by
  intro n p P q hP hq
  exact h P Fin.castSuccEmb p hP q hq

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.FinitePartialState
section _Consolidated_017

/-! # Finite partial diagrams and literal master installation

Fresh one-point and arbitrarily padded extensions preserve consistency and all old
master labels, including invisible faces. No request census or infinite run is imported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

/-! ### 4. The minimal partial state -/

/-- `A'` **extends** `A`: every evaluation of `A` is an evaluation of `A'` (labels never
change, only `none` becomes `some`).  The order of the ω-step (shape shared with
`origin/e7/partial-density`). -/
def Extends (A A' : KnightRealization β M) : Prop :=
  Realization.Extends A A'

theorem Extends.refl (A : KnightRealization β M) : Extends A A :=
  fun _ _ _ h => h

theorem Extends.trans {A A' A'' : KnightRealization β M}
    (h : Extends A A') (h' : Extends A' A'') : Extends A A'' :=
  fun _ t Q hQ => h' t Q (h t Q hQ)

/-- **The mute seed**: the empty realization, evaluating nothing. -/
def emptySeed (β : LimitStage) (M : Type w) : KnightRealization β M where
  eval _ := none

@[simp] theorem emptySeed_eval {n : ℕ} (t : Fin n ↪ M) :
    (emptySeed β M).eval t = none := rfl

/-- The points a partial state has touched. -/
def UsedPoints (A : KnightRealization β M) : Set M :=
  {x | ∃ (n : ℕ) (s : Fin n ↪ M), ((A.eval s).isSome ∧ x ∈ Set.range s)}

/-- `y` is **fresh** for `A`: on no evaluated tuple. -/
def FreshFor (A : KnightRealization β M) (y : M) : Prop :=
  y ∉ UsedPoints A

/-- **The minimal partial state** of the fixed-height lane: exactly consistent where
defined, finitely many used points.  Nothing else — no receipt, failure certificate, Karp
trace, or source link (the #47 independence contract), and no source/lift stratum (contrast
`origin/e7/partial-density`'s `PartialCandidate`). -/
structure IsPartialState (A : KnightRealization β M) : Prop where
  /-- Exactly consistent where defined. -/
  consistent : A.IsExactParentConsistent
  /-- Finitely many used points (so a fresh occurrence always exists, `exists_fresh`). -/
  finite : (UsedPoints A).Finite

/-- **A mute initial partial seed is legitimate**: the empty realization is a partial state
(vacuously consistent, no used points).  The no-go (`IsModel.exists_realized_nonmute`)
constrains the completed limit, not the start. -/
theorem isPartialState_emptySeed : IsPartialState (emptySeed β M) where
  consistent := by
    intro m n t q f hq
    simp at hq
  finite := by
    have : UsedPoints (emptySeed β M) = ∅ := by
      ext x
      simp [UsedPoints]
    rw [this]
    exact Set.finite_empty

/-- The seed is mute-only in the strongest sense: it realizes nothing at all. -/
theorem emptySeed_eval_ne {n : ℕ} (t : Fin n ↪ M) (Q : S β.1 n) :
    (emptySeed β M).eval t ≠ some Q := by simp

/-- **A fresh occurrence always exists** over a finite partial state on an infinite carrier:
the ω-step chooses the occurrence jointly with the request. -/
theorem exists_fresh [Infinite M] {A : KnightRealization β M}
    (hfin : (UsedPoints A).Finite) {n : ℕ} (t : Fin n ↪ M) :
    ∃ y : M, y ∉ Set.range t ∧ FreshFor A y := by
  obtain ⟨y, hy⟩ := (hfin.union (Set.finite_range t)).infinite_compl.nonempty
  simp only [Set.mem_compl_iff, Set.mem_union, not_or] at hy
  exact ⟨y, hy.2, hy.1⟩

/-! ### The one-event extension

Adapted from `origin/e7/partial-density` (the factor-through-`w` closure), WITHOUT the
source/lift stratum: here overlaps between the new faces and the old commitments are
excluded by freshness of the occurrence, not arbitrated by a source. -/

open Classical in
/-- **The one-event extension**: adjoin the faces of one labelled tuple to a partial
realization.  `A`-values win; new tuples factoring through `w` receive the pull of `W`. -/
noncomputable def extendByEvent (A : KnightRealization β M) {N : ℕ} (w : Fin N ↪ M)
    (W : S β.1 N) : KnightRealization β M where
  eval {n} t :=
    match A.eval t with
    | some Q => some Q
    | none =>
      if h : ∃ f : Fin n ↪ Fin N, f.trans w = t then typeMap h.choose W else none

section ExtendByEvent

variable {A : KnightRealization β M} {N : ℕ} {w : Fin N ↪ M} {W : S β.1 N}

theorem extendByEvent_eval_of_eval {n : ℕ} {t : Fin n ↪ M} {Q : S β.1 n}
    (h : A.eval t = some Q) : (extendByEvent A w W).eval t = some Q := by
  simp [extendByEvent, h]

theorem extendByEvent_eval_factor {n : ℕ} {t : Fin n ↪ M} (hA : A.eval t = none)
    {f : Fin n ↪ Fin N} (hf : f.trans w = t) :
    (extendByEvent A w W).eval t = typeMap f W := by
  have hex : ∃ g : Fin n ↪ Fin N, g.trans w = t := ⟨f, hf⟩
  obtain rfl : hex.choose = f := emb_factor_unique hex.choose_spec hf
  simp [extendByEvent, hA, hex]

theorem extendByEvent_eval_of_not {n : ℕ} {t : Fin n ↪ M} (hA : A.eval t = none)
    (hex : ¬ ∃ f : Fin n ↪ Fin N, f.trans w = t) :
    (extendByEvent A w W).eval t = none := by
  simp [extendByEvent, hA, hex]

/-- Inversion at an `A`-undefined tuple: a value can only come from a factor. -/
theorem extendByEvent_eval_none_inv {n : ℕ} {t : Fin n ↪ M} {Q : S β.1 n}
    (hA : A.eval t = none) (hQ : (extendByEvent A w W).eval t = some Q) :
    ∃ f : Fin n ↪ Fin N, f.trans w = t ∧ typeMap f W = some Q := by
  by_cases hex : ∃ f : Fin n ↪ Fin N, f.trans w = t
  · obtain ⟨f, hf⟩ := hex
    exact ⟨f, hf, by rw [← extendByEvent_eval_factor hA hf (W := W)]; exact hQ⟩
  · rw [extendByEvent_eval_of_not hA hex] at hQ
    exact absurd hQ (by simp)

/-- The one-event extension extends. -/
theorem extends_extendByEvent : Extends A (extendByEvent A w W) :=
  fun _ _ _ h => extendByEvent_eval_of_eval h

/-- At an `A`-defined tuple the extension's value is `A`'s value. -/
theorem extendByEvent_eval_some_of_some {n : ℕ} {t : Fin n ↪ M} {Q' Q : S β.1 n}
    (hAt : A.eval t = some Q') (hQ : (extendByEvent A w W).eval t = some Q) :
    A.eval t = some Q := by
  rw [Option.some.inj ((extendByEvent_eval_of_eval hAt).symm.trans hQ)] at hAt
  exact hAt

/-- The used points of the extension are the old ones and the event's. -/
theorem usedPoints_extendByEvent_subset :
    UsedPoints (extendByEvent A w W) ⊆ UsedPoints A ∪ Set.range w := by
  rintro x ⟨n, s, hs, hx⟩
  cases hAs : A.eval s with
  | some Q => exact Or.inl ⟨n, s, by rw [hAs]; rfl, hx⟩
  | none =>
    obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hs
    obtain ⟨g, hg, -⟩ := extendByEvent_eval_none_inv hAs hQ
    obtain ⟨i, hi⟩ := hx
    refine Or.inr ⟨g i, ?_⟩
    rw [← hg] at hi
    exact hi

end ExtendByEvent

/-! ### The freshness preservation theorem

One coface event at a fresh occurrence preserves the partial state.  In
`origin/e7/partial-density` the analogous preservation is arbitrated by the source; here
there is no source, and every overlap between the new faces and the old commitments is
excluded by freshness: a face of the new tuple avoiding the fresh point is a face of the old
base `t`, where `A`'s own exact consistency at `t` supplies the identical value. -/

section Preservation

variable {A : KnightRealization β M} {n : ℕ} {t : Fin n ↪ M} {y : M} {hy : y ∉ Set.range t}

/-- A factor of the fresh concatenation avoiding the fresh point avoids the last index. -/
theorem last_notMem_of_fresh_face {k : ℕ} {g : Fin k ↪ Fin (n + 1)}
    (h : y ∉ Set.range (g.trans (snoc t y hy))) :
    Fin.last n ∉ Set.range g := fun ⟨i, hi⟩ => h ⟨i, by
      change (snoc t y hy) (g i) = y
      rw [hi]
      exact snoc_apply_last t y hy⟩

/-- A fresh point is on no evaluated tuple. -/
theorem notMem_range_of_freshFor (hfresh : FreshFor A y) {k : ℕ} {u : Fin k ↪ M}
    {Q : S β.1 k} (hu : A.eval u = some Q) : y ∉ Set.range u :=
  fun hr => hfresh ⟨k, u, by rw [hu]; rfl, hr⟩

/-- The fresh concatenation is unevaluated. -/
theorem eval_snoc_none_of_fresh (hfresh : FreshFor A y) : A.eval (snoc t y hy) = none := by
  cases h : A.eval (snoc t y hy) with
  | none => rfl
  | some Q =>
    exact absurd ⟨Fin.last n, snoc_apply_last t y hy⟩ (notMem_range_of_freshFor hfresh h)

variable {p : S β.1 n} {q : S β.1 (n + 1)}

/-- The event itself is evaluated by the extension. -/
theorem extendByEvent_eval_self {N : ℕ} {w : Fin N ↪ M} {W : S β.1 N}
    (hA : A.eval w = none) : (extendByEvent A w W).eval w = some W := by
  have hrefl : (Function.Embedding.refl (Fin N)).trans w = w := by
    ext i
    rfl
  rw [extendByEvent_eval_factor hA hrefl]
  exact typeMap_refl W

/-- **The freshness preservation theorem**: a coface event over an evaluated base at a fresh
occurrence preserves exact consistency. -/
theorem extendByEvent_consistent (hA : A.IsExactParentConsistent)
    (ht : A.eval t = some p) (hfresh : FreshFor A y) (hq : IsCoface p q) :
    (extendByEvent A (snoc t y hy) q).IsExactParentConsistent := by
  intro k m u Q f hQ
  change (extendByEvent A (snoc t y hy) q).eval (f.trans u) = typeMap f Q
  cases hAu : A.eval u with
  | some Q' =>
    have hAuQ : A.eval u = some Q := extendByEvent_eval_some_of_some hAu hQ
    have hface : A.eval (f.trans u) = typeMap f Q := hA u Q f hAuQ
    cases hTM : typeMap f Q with
    | some V =>
      rw [hTM] at hface
      exact extendByEvent_eval_of_eval hface
    | none =>
      rw [hTM] at hface
      by_cases hex : ∃ g : Fin k ↪ Fin (n + 1), g.trans (snoc t y hy) = f.trans u
      · obtain ⟨g, hg⟩ := hex
        have hyu : y ∉ Set.range (f.trans u) := fun ⟨i, hi⟩ =>
          notMem_range_of_freshFor hfresh hAuQ ⟨f i, hi⟩
        obtain ⟨g₀, rfl⟩ := exists_factor_castSucc g (last_notMem_of_fresh_face (hg ▸ hyu))
        have hgt : (g₀.trans Fin.castSuccEmb).trans (snoc t y hy) = g₀.trans t :=
          trans_factor (castSuccEmb_trans_snoc t y hy) g₀
        have hnone : typeMap g₀ p = none := by
          have hbase : A.eval (g₀.trans t) = typeMap g₀ p := hA t p g₀ ht
          rw [hgt.symm.trans hg, hface] at hbase
          exact hbase.symm
        have hval : typeMap (g₀.trans Fin.castSuccEmb) q = none := by
          rw [← typeMap_trans g₀ Fin.castSuccEmb q p hq]
          exact hnone
        rw [extendByEvent_eval_factor hface hg, hval]
      · exact extendByEvent_eval_of_not hface hex
  | none =>
    obtain ⟨g, hg, hgQ⟩ := extendByEvent_eval_none_inv hAu hQ
    have hcomp : (f.trans g).trans (snoc t y hy) = f.trans u := trans_factor hg f
    have hfQ : typeMap f Q = typeMap (f.trans g) q := typeMap_trans f g q Q hgQ
    cases hAft : A.eval (f.trans u) with
    | some V =>
      have hyu : y ∉ Set.range (f.trans u) := notMem_range_of_freshFor hfresh hAft
      obtain ⟨h₀, hfac⟩ := exists_factor_castSucc (f.trans g)
        (last_notMem_of_fresh_face (hcomp ▸ hyu))
      have heq : h₀.trans t = f.trans u := by
        rw [← hcomp, hfac]
        exact (trans_factor (castSuccEmb_trans_snoc t y hy) h₀).symm
      have hbase : A.eval (h₀.trans t) = typeMap h₀ p := hA t p h₀ ht
      rw [heq, hAft] at hbase
      have hval : typeMap (f.trans g) q = some V := by
        rw [hfac, ← typeMap_trans h₀ Fin.castSuccEmb q p hq]
        exact hbase.symm
      exact (extendByEvent_eval_of_eval hAft).trans (hfQ.trans hval).symm
    | none =>
      exact (extendByEvent_eval_factor hAft hcomp).trans hfQ.symm

/-- **The one-event step**: a coface event over an evaluated base at a fresh occurrence
takes a partial state to a partial state, extends it, and realizes the coface. -/
theorem IsPartialState.stepCoface (hA : IsPartialState A) (ht : A.eval t = some p)
    (hfresh : FreshFor A y) (hq : IsCoface p q) :
    IsPartialState (extendByEvent A (snoc t y hy) q) ∧
      Extends A (extendByEvent A (snoc t y hy) q) ∧
      (extendByEvent A (snoc t y hy) q).eval (snoc t y hy) = some q :=
  ⟨⟨extendByEvent_consistent hA.consistent ht hfresh hq,
      ((hA.finite.union (Set.finite_range _)).subset usedPoints_extendByEvent_subset)⟩,
    extends_extendByEvent,
    extendByEvent_eval_self (eval_snoc_none_of_fresh hfresh)⟩

end Preservation
/-- The master's faces are evaluated (exact consistency): a request base over a face of the
master is automatically applicable. -/
theorem face_eval_of_master {A : KnightRealization β M} (hA : A.IsExactParentConsistent)
    {N : ℕ} {w : Fin N ↪ M} {P : S β.1 N} (hw : A.eval w = some P) {n : ℕ}
    {g : Fin n ↪ Fin N} {p : S β.1 n} (hface : typeMap g P = some p) :
    A.eval (g.trans w) = some p := by
  rw [hA w P g hw]
  exact hface

/-- **The master-relative completion gate, compiled**: given a pinned master coface — the
supply's output for a requested `q` over the face `(g, p)` of the evaluated master
`(w, P)` — ONE master event at a fresh occurrence extends the master literally AND installs
the requested coface over the face, in the same step: the face event is not a separate
commitment but a FACE of the master event, so no cross-event consistency question arises.
Everything here is compiled; the supply (`PinnedCofaceSupply`) is a theorem from the coatom
receiver (`Knight/CoatomHenkinBridge.lean`). -/
theorem stepMaster [Infinite M] {A : KnightRealization β M} (hA : IsPartialState A)
    {N : ℕ} {w : Fin N ↪ M} {P : S β.1 N} (hw : A.eval w = some P)
    {n : ℕ} {g : Fin n ↪ Fin N} {p : S β.1 n} (_hface : typeMap g P = some p)
    {Q : S β.1 (N + 1)} (hQ : IsCoface P Q) {q : S β.1 (n + 1)}
    (hq : typeMap (extendFace g) Q = some q) :
    ∃ (A' : KnightRealization β M) (y : M) (hyw : y ∉ Set.range w)
      (hyt : y ∉ Set.range (g.trans w)),
      Extends A A' ∧ IsPartialState A' ∧
        A'.eval (snoc w y hyw) = some Q ∧
        A'.eval (snoc (g.trans w) y hyt) = some q := by
  obtain ⟨y, hyw, hfresh⟩ := exists_fresh hA.finite w
  have hyt : y ∉ Set.range (g.trans w) := fun ⟨i, hi⟩ => hyw ⟨g i, hi⟩
  obtain ⟨hA', hext, hself⟩ := hA.stepCoface (hy := hyw) hw hfresh hQ
  refine ⟨_, y, hyw, hyt, hext, hA', hself, ?_⟩
  rw [← extendFace_trans_snoc g hyw hyt]
  rw [hA'.consistent _ Q (extendFace g) hself]
  exact hq

/-- **Master discipline**: every evaluated tuple of the state factors through the single
master tuple (the shape a master-relative run maintains — the seed satisfies it vacuously,
and a `stepMaster` chain preserves it for the new master). -/
def MasteredBy (A : KnightRealization β M) {N : ℕ} (w : Fin N ↪ M) : Prop :=
  ∀ ⦃n : ℕ⦄ (s : Fin n ↪ M), (A.eval s).isSome → ∃ f : Fin n ↪ Fin N, f.trans w = s

/-- Under master discipline every used point is on the master. -/
theorem usedPoints_subset_of_masteredBy {A : KnightRealization β M} {N : ℕ}
    {w : Fin N ↪ M} (hM : MasteredBy A w) : UsedPoints A ⊆ Set.range w := by
  rintro x ⟨n, s, hs, i, hi⟩
  obtain ⟨f, rfl⟩ := hM s hs
  exact ⟨f i, hi⟩

/-- **Straddling covers disappear under master discipline**: any injective tuple of points
on the master is a face of the master, hence covered by the master's own evaluation — no
cross-event amalgamation is involved.  (Initial-segment form follows generically from
permutation totality, `knightTower_permTotal` + `IsCovering.toInitialSegment`.) -/
theorem covering_of_masteredBy {A : KnightRealization β M} {N : ℕ} {w : Fin N ↪ M}
    (hw : (A.eval w).isSome) {n : ℕ} (t : Fin n ↪ M) (ht : ∀ i, t i ∈ Set.range w) :
    ∃ (m : ℕ) (s : Fin m ↪ M) (f : Fin n ↪ Fin m), f.trans s = t ∧ (A.eval s).isSome := by
  have hf : ∀ i, w ((ht i).choose) = t i := fun i => (ht i).choose_spec
  refine ⟨N, w, ⟨fun i => (ht i).choose, fun i j hij => ?_⟩, ?_, hw⟩
  · apply t.injective
    rw [← hf i, ← hf j]
    exact congrArg w hij
  · ext i
    exact hf i

section Append
variable {A : KnightRealization β M}

/-- A fresh block of any finite size exists over a finite state (all points fresh, off the
master, and pairwise distinct). -/
theorem exists_fresh_block [Infinite M] (hfin : (UsedPoints A).Finite) {N : ℕ}
    (w : Fin N ↪ M) (m : ℕ) :
    ∃ ys : Fin m ↪ M, (∀ j, FreshFor A (ys j)) ∧ ∀ j, ys j ∉ Set.range w := by
  have hinf : (UsedPoints A ∪ Set.range ⇑w).Finite := hfin.union (Set.finite_range w)
  have hcinf : Infinite ↥(UsedPoints A ∪ Set.range ⇑w)ᶜ := hinf.infinite_compl.to_subtype
  set e : ℕ ↪ ↥(UsedPoints A ∪ Set.range ⇑w)ᶜ :=
    Infinite.natEmbedding ↥(UsedPoints A ∪ Set.range ⇑w)ᶜ with he
  refine ⟨(Fin.valEmbedding.trans e).trans (Function.Embedding.subtype _),
    fun j => ?_, fun j => ?_⟩
  · exact fun hu => (e j.val).2 (Or.inl hu)
  · exact fun hr => (e j.val).2 (Or.inr hr)

/-- **The padded freshness preservation theorem**: one master event appending a fresh block,
labelled by any type whose initial face is the master's label, preserves exact
consistency.  (The one-point `extendByEvent_consistent` is the case `m = 1` up to
reindexing; both are kept.) -/
theorem extendByEvent_consistent_append (hA : A.IsExactParentConsistent)
    {N : ℕ} {w : Fin N ↪ M} {P : S β.1 N} (hw : A.eval w = some P)
    {m : ℕ} {ys : Fin m ↪ M} (hfresh : ∀ j, FreshFor A (ys j))
    (hdisj : ∀ j, ys j ∉ Set.range w)
    {W : S β.1 (N + m)} (hW : typeMap (Fin.castAddEmb m) W = some P) :
    (extendByEvent A (appendEmb w ys hdisj) W).IsExactParentConsistent := by
  set w' : Fin (N + m) ↪ M := appendEmb w ys hdisj with hw'
  -- an `A`-evaluated tuple avoids the fresh block, so its factors avoid the new indices
  have hval : ∀ {j : ℕ} (g : Fin j ↪ Fin (N + m)) {u : Fin j ↪ M}, g.trans w' = u →
      (∀ jj, ys jj ∉ Set.range u) → ∀ i, (g i).val < N := by
    intro j g u hg hu i
    induction hgi : g i using Fin.addCases with
    | left i' => exact hgi ▸ (Fin.castAdd_lt _ i' : (Fin.castAdd m i').val < N)
    | right j' =>
      refine absurd ⟨i, ?_⟩ (hu j')
      rw [← hg]
      change w' (g i) = ys j'
      rw [hgi]
      exact appendEmb_natAdd w ys hdisj j'
  intro k j u Q f hQ
  change (extendByEvent A w' W).eval (f.trans u) = typeMap f Q
  cases hAu : A.eval u with
  | some Q' =>
    have hAuQ : A.eval u = some Q := extendByEvent_eval_some_of_some hAu hQ
    have hface : A.eval (f.trans u) = typeMap f Q := hA u Q f hAuQ
    cases hTM : typeMap f Q with
    | some V =>
      rw [hTM] at hface
      exact extendByEvent_eval_of_eval hface
    | none =>
      rw [hTM] at hface
      by_cases hex : ∃ g : Fin k ↪ Fin (N + m), g.trans w' = f.trans u
      · obtain ⟨g, hg⟩ := hex
        have hyu : ∀ jj, ys jj ∉ Set.range (f.trans u) := fun jj ⟨i, hi⟩ =>
          notMem_range_of_freshFor (hfresh jj) hAuQ ⟨f i, hi⟩
        obtain ⟨g₀, rfl⟩ := exists_factor_castAdd g (hval g hg hyu)
        have hgt : (g₀.trans (Fin.castAddEmb m)).trans w' = g₀.trans w :=
          trans_factor (castAddEmb_trans_appendEmb w ys hdisj) g₀
        have hnone : typeMap g₀ P = none := by
          have hbase : A.eval (g₀.trans w) = typeMap g₀ P := hA w P g₀ hw
          rw [hgt.symm.trans hg, hface] at hbase
          exact hbase.symm
        have hvalW : typeMap (g₀.trans (Fin.castAddEmb m)) W = none := by
          rw [← typeMap_trans g₀ (Fin.castAddEmb m) W P hW]
          exact hnone
        rw [extendByEvent_eval_factor hface hg, hvalW]
      · exact extendByEvent_eval_of_not hface hex
  | none =>
    obtain ⟨g, hg, hgQ⟩ := extendByEvent_eval_none_inv hAu hQ
    have hcomp : (f.trans g).trans w' = f.trans u := trans_factor hg f
    have hfQ : typeMap f Q = typeMap (f.trans g) W := typeMap_trans f g W Q hgQ
    cases hAft : A.eval (f.trans u) with
    | some V =>
      have hyu : ∀ jj, ys jj ∉ Set.range (f.trans u) := fun jj hr =>
        notMem_range_of_freshFor (hfresh jj) hAft hr
      obtain ⟨h₀, hfac⟩ := exists_factor_castAdd (f.trans g) (hval (f.trans g) hcomp hyu)
      have heq : h₀.trans w = f.trans u := by
        rw [← hcomp, hfac]
        exact (trans_factor (castAddEmb_trans_appendEmb w ys hdisj) h₀).symm
      have hbase : A.eval (h₀.trans w) = typeMap h₀ P := hA w P h₀ hw
      rw [heq, hAft] at hbase
      have hvalW : typeMap (f.trans g) W = some V := by
        rw [hfac, ← typeMap_trans h₀ (Fin.castAddEmb m) W P hW]
        exact hbase.symm
      exact (extendByEvent_eval_of_eval hAft).trans (hfQ.trans hvalW).symm
    | none =>
      exact (extendByEvent_eval_factor hAft hcomp).trans hfQ.symm

/-- The padded event tuple is unevaluated when the block is nonempty. -/
theorem eval_appendEmb_none {N m : ℕ} {w : Fin N ↪ M} {ys : Fin (m + 1) ↪ M}
    (hfresh : ∀ j, FreshFor A (ys j)) (hdisj : ∀ j, ys j ∉ Set.range w) :
    A.eval (appendEmb w ys hdisj) = none := by
  cases h : A.eval (appendEmb w ys hdisj) with
  | none => rfl
  | some Q =>
    exact absurd ⟨Fin.natAdd N 0, appendEmb_natAdd w ys hdisj 0⟩
      (notMem_range_of_freshFor (hfresh 0) h)

end Append
/-- A fresh block with a PRESCRIBED designated point: the padding is fresh, the designated
last coordinate is a given fresh point (carrier-point ABSORPTION is thereby the same
theorem as request servicing: covering a not-yet-used point designates it). -/
theorem exists_fresh_block_with [Infinite M] {A : KnightRealization β M}
    (hfin : (UsedPoints A).Finite) {N : ℕ} (w : Fin N ↪ M) (k : ℕ) {x : M}
    (hx : FreshFor A x) (hxw : x ∉ Set.range w) :
    ∃ ys : Fin (k + 1) ↪ M, (∀ j, FreshFor A (ys j)) ∧ (∀ j, ys j ∉ Set.range w) ∧
      ys (Fin.last k) = x := by
  have hinf : (UsedPoints A ∪ (Set.range ⇑w ∪ {x})).Finite :=
    hfin.union ((Set.finite_range w).union (Set.finite_singleton x))
  have : Infinite ↥(UsedPoints A ∪ (Set.range ⇑w ∪ {x}))ᶜ := hinf.infinite_compl.to_subtype
  set e : ℕ ↪ ↥(UsedPoints A ∪ (Set.range ⇑w ∪ {x}))ᶜ :=
    Infinite.natEmbedding ↥(UsedPoints A ∪ (Set.range ⇑w ∪ {x}))ᶜ with he
  set b : Fin k → M := fun j => (e j.val).val with hb
  have hbinj : Function.Injective b := fun j j' hjj =>
    Fin.val_injective (e.injective (Subtype.ext hjj))
  have hbx : x ∉ Set.range b := fun ⟨j, hj⟩ => (e j.val).2 (Or.inr (Or.inr hj))
  refine ⟨⟨Fin.snoc b x, Fin.snoc_injective_of_injective hbinj hbx⟩, fun j => ?_, fun j => ?_,
    by simp⟩
  · induction j using Fin.lastCases with
    | last =>
      change FreshFor A (Fin.snoc (α := fun _ => M) b x (Fin.last k))
      rw [Fin.snoc_last]
      exact hx
    | cast j =>
      change FreshFor A (Fin.snoc (α := fun _ => M) b x (Fin.castSucc j))
      rw [Fin.snoc_castSucc]
      exact fun hu => (e j.val).2 (Or.inl hu)
  · induction j using Fin.lastCases with
    | last =>
      change Fin.snoc (α := fun _ => M) b x (Fin.last k) ∉ Set.range ⇑w
      rw [Fin.snoc_last]
      exact hxw
    | cast j =>
      change Fin.snoc (α := fun _ => M) b x (Fin.castSucc j) ∉ Set.range ⇑w
      rw [Fin.snoc_castSucc]
      exact fun hr => (e j.val).2 (Or.inr (Or.inl hr))

/-- **The padded master step**: a fresh block labelled by any type whose initial face is
the master's label yields a partial state extending the old one, with the padded event
evaluated. -/
theorem stepMasterPadded [Infinite M] {A : KnightRealization β M} (hA : IsPartialState A)
    {N : ℕ} {w : Fin N ↪ M} {P : S β.1 N} (hw : A.eval w = some P)
    {k : ℕ} {ys : Fin (k + 1) ↪ M} (hfresh : ∀ j, FreshFor A (ys j))
    (hdisj : ∀ j, ys j ∉ Set.range w)
    {W : S β.1 (N + (k + 1))} (hW : typeMap (Fin.castAddEmb (k + 1)) W = some P) :
    Extends A (extendByEvent A (appendEmb w ys hdisj) W) ∧
      IsPartialState (extendByEvent A (appendEmb w ys hdisj) W) ∧
      (extendByEvent A (appendEmb w ys hdisj) W).eval (appendEmb w ys hdisj) = some W :=
  ⟨extends_extendByEvent,
    ⟨extendByEvent_consistent_append hA.consistent hw hfresh hdisj hW,
      (hA.finite.union (Set.finite_range _)).subset usedPoints_extendByEvent_subset⟩,
    extendByEvent_eval_self (eval_appendEmb_none hfresh hdisj)⟩

/-- **Master discipline persists** under the padded master event: everything old factors
through the old master, hence through the initial face of the new one; everything new
factors through the new master directly. -/
theorem masteredBy_extendByEvent_append {A : KnightRealization β M} {N m : ℕ}
    {w : Fin N ↪ M} {ys : Fin m ↪ M} {hdisj : ∀ j, ys j ∉ Set.range w}
    {W : S β.1 (N + m)} (hM : MasteredBy A w) :
    MasteredBy (extendByEvent A (appendEmb w ys hdisj) W) (appendEmb w ys hdisj) := by
  intro j s hs
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hs
  cases hAs : A.eval s with
  | some Q' =>
    obtain ⟨f, rfl⟩ := hM s (by rw [hAs]; rfl)
    exact ⟨f.trans (Fin.castAddEmb m),
      trans_factor (castAddEmb_trans_appendEmb w ys hdisj) f⟩
  | none =>
    obtain ⟨g, hg, -⟩ := extendByEvent_eval_none_inv hAs hQ
    exact ⟨g, hg⟩

/-- **Covering is serviced under master discipline**: a tuple on the master is an initial
segment of a labelled tuple — the generic cover from `covering_of_masteredBy`, re-ordered
by permutation totality (the per-tuple content of `IsCovering.toInitialSegment`). -/
theorem initialSegmentCover_of_mastered {A : KnightRealization β M}
    (hcons : A.IsExactParentConsistent) {N : ℕ} {tup : Fin N ↪ M}
    (hw : (A.eval tup).isSome) {n : ℕ} (t : Fin n ↪ M)
    (ht : ∀ i, t i ∈ Set.range tup) :
    ∃ (k : ℕ) (s : Fin (n + k) ↪ M),
      (Fin.castAddEmb k).trans s = t ∧ (A.eval s).isSome := by
  obtain ⟨m, s, f, hfs, hs⟩ := covering_of_masteredBy hw t ht
  have hnm : n ≤ m := by simpa using Fintype.card_le_of_embedding f
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
  obtain ⟨σ, hσ⟩ := exists_perm_castAdd_eq f
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp hs
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (knightTower_permTotal σ q)
  refine ⟨k, σ.toEmbedding.trans s, ?_, ?_⟩
  · ext i
    simp [← hfs, hσ]
  · rw [hcons.isVisibleFaceConsistent s q σ.toEmbedding p hq hp]
    rfl

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.FixedHeightChain
section _Consolidated_018

/-! # Fixed-height chain unions without a request census

Compatibility adapters to the generic union of consistent realizations. No request
alphabet or model-existence theorem is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

section ChainLimit

variable {A : ℕ → KnightRealization β M}

open Classical in
/-- **The ω-union of a chain**: a tuple takes the value it takes at any stage that evaluates
it (well-defined along an `Extends`-chain, `chainLimit_eval_some_iff`). -/
noncomputable def chainLimit (A : ℕ → KnightRealization β M) : KnightRealization β M :=
  Realization.chainUnion A

/-- A value of the union is a value of some stage (no chain hypothesis needed). -/
theorem chainLimit_eval_some_exists {n : ℕ} {t : Fin n ↪ M} {Q : S β.1 n}
    (hQ : (chainLimit A).eval t = some Q) : ∃ k, (A k).eval t = some Q :=
  Realization.chainUnion_eval_some_exists hQ

/-- Extension is transitive along the chain. -/
theorem extends_of_le (hchain : ∀ k, Extends (A k) (A (k + 1))) {j k : ℕ} (hjk : j ≤ k) :
    Extends (A j) (A k) :=
  Realization.extends_of_le hchain hjk

/-- Every stage extends into the union. -/
theorem extends_chainLimit (hchain : ∀ k, Extends (A k) (A (k + 1))) (k : ℕ) :
    Extends (A k) (chainLimit A) :=
  Realization.extends_chainUnion hchain k

/-- The union's value at a tuple is exactly the eventual stage value. -/
theorem chainLimit_eval_some_iff (hchain : ∀ k, Extends (A k) (A (k + 1))) {n : ℕ}
    {t : Fin n ↪ M} {Q : S β.1 n} :
    (chainLimit A).eval t = some Q ↔ ∃ k, (A k).eval t = some Q :=
  ⟨chainLimit_eval_some_exists, fun ⟨k, hk⟩ => extends_chainLimit hchain k t Q hk⟩

/-- **The union of consistent states is consistent**: labels never change along `Extends`,
so a face equation holding at a finite stage holds at every later stage; in particular a
face forced UNDEFINED at a finite stage can never become defined later — the union stays
exactly consistent, with no interpolation. -/
theorem chainLimit_consistent (hchain : ∀ k, Extends (A k) (A (k + 1)))
    (hcons : ∀ k, (A k).IsExactParentConsistent) :
    (chainLimit A).IsExactParentConsistent :=
  Realization.chainUnion_consistent hchain hcons

end ChainLimit

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.MasterChart
section _Consolidated_019

/-! # Literal master-chart normal form

An exactly consistent partial realization supported on an evaluated master is
literally its face diagram, including undefined invisible faces. No saturation,
modelhood or nonempty-master assumption is involved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FixedHeight
open TypeTower KnightRealization
universe w
variable {β : LimitStage} {M : Type w} {N : ℕ}

noncomputable def masterChart (w : Fin N ↪ M) (P : S β.1 N) : KnightRealization β M :=
  (FiniteMaster.mk N w P : FiniteMaster knightTower β M).chart

theorem masterChart_eval_factor (w : Fin N ↪ M) (P : S β.1 N) {n : ℕ}
    (f : Fin n ↪ Fin N) : (masterChart w P).eval (f.trans w) = typeMap f P :=
  FiniteMaster.chart_factor (T := knightTower) ⟨N, w, P⟩ f

theorem masterChart_eval_nonfactor (w : Fin N ↪ M) (P : S β.1 N) {n : ℕ}
    (t : Fin n ↪ M) (ht : ¬ ∃ f : Fin n ↪ Fin N, f.trans w = t) :
    (masterChart w P).eval t = none :=
  FiniteMaster.chart_nonfactor (T := knightTower) ⟨N, w, P⟩ t ht

theorem eq_masterChart {A : KnightRealization β M}
    (hcons : A.IsExactParentConsistent) (w : Fin N ↪ M) (P : S β.1 N)
    (hw : A.eval w = some P) (hmaster : MasteredBy A w) : A = masterChart w P :=
  FiniteMaster.eq_chart (T := knightTower) ⟨N, w, P⟩ hcons hw (fun t ht => hmaster t ht)

theorem eval_invisible_of_master {A : KnightRealization β M}
    (hcons : A.IsExactParentConsistent) {w : Fin N ↪ M} {P : S β.1 N}
    (hw : A.eval w = some P) {n : ℕ} (f : Fin n ↪ Fin N)
    (hf : Finset.univ.image f ∉ P.scheme.scheme.plan) :
    A.eval (f.trans w) = none :=
  (hcons w P f hw).trans (typeMap_eq_none f P hf)

theorem usedPoints_eq_range_master {A : KnightRealization β M}
    {w : Fin N ↪ M} {P : S β.1 N} (hw : A.eval w = some P)
    (hmaster : MasteredBy A w) : UsedPoints A = Set.range w := by
  apply Set.Subset.antisymm (usedPoints_subset_of_masteredBy hmaster)
  intro x hx
  exact ⟨N, w, by rw [hw]; rfl, hx⟩

theorem usedPoints_empty_master {A : KnightRealization β M}
    {w : Fin 0 ↪ M} {P : S β.1 0} (hw : A.eval w = some P)
    (hmaster : MasteredBy A w) : UsedPoints A = ∅ := by
  rw [usedPoints_eq_range_master hw hmaster]
  exact Set.range_eq_empty w

end VaughtConjecture.Knight.FixedHeight

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.FiniteMasterState
section _Consolidated_020

/-! # Finite master states for fixed-height construction

These are the finite master states shared by the exact-family and top-free capped
clients. No request family, enumeration or infinite run is constructed here.
The historical partial-state fields are retained as a compatibility adapter; their
realization is uniquely determined by the finite master.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

universe w

open TypeTower
open Value ExtOrd

namespace FixedHeight

open KnightRealization

variable {β : LimitStage} {M : Type w}

/-! ### The run state -/

/-- The fair run's state: a partial state, its single master (tuple and evaluated type),
and the master discipline.  Construction-private bookkeeping — no receipt, failure
certificate, Karp trace, or source link. -/
structure RunState (β : LimitStage) (M : Type w) where
  /-- The partial realization. -/
  A : KnightRealization β M
  /-- It is a partial state. -/
  hA : IsPartialState A
  /-- The master arity. -/
  N : ℕ
  /-- The master tuple. -/
  tup : Fin N ↪ M
  /-- The master type. -/
  P : S β.1 N
  /-- The master is evaluated. -/
  htup : A.eval tup = some P
  /-- The master discipline. -/
  hM : MasteredBy A tup

/-- The historical run state is literally the face diagram of its master. -/
theorem RunState.eq_masterChart (st : RunState β M) :
    st.A = masterChart st.tup st.P :=
  FixedHeight.eq_masterChart st.hA.consistent st.tup st.P st.htup st.hM

/-- Used points of a run state are exactly, not merely contained in, its master. -/
theorem RunState.usedPoints_eq (st : RunState β M) : UsedPoints st.A = Set.range st.tup :=
  usedPoints_eq_range_master st.htup st.hM

/-- The data actually scheduled; all partial-state bookkeeping is derived from it. -/
def RunState.master (st : RunState β M) : FiniteMaster knightTower β M :=
  ⟨st.N, st.tup, st.P⟩

theorem RunState.chart_eq (st : RunState β M) : st.master.chart = st.A :=
  st.eq_masterChart.symm

theorem RunState.master_extends {st st' : RunState β M} (h : Extends st.A st'.A) :
    st.master ≤ st'.master := by
  apply (st.master.extends_iff st'.master).mpr
  intro n t p hp
  rw [RunState.chart_eq] at hp ⊢
  exact h t p hp

theorem RunState.extends_of_master {st st' : RunState β M} (h : st.master ≤ st'.master) :
    Extends st.A st'.A := by
  intro n t p hp
  rw [← st.chart_eq] at hp
  rw [← st'.chart_eq]
  exact ((st.master.extends_iff st'.master).mp h) t p hp

/-- Compatibility adapter from a finite master to the historical partial-state record. -/
noncomputable def RunState.ofMaster (s : FiniteMaster knightTower β M) : RunState β M where
  A := s.chart
  hA := ⟨s.consistent, by
    apply (Set.finite_range s.tuple).subset
    exact usedPoints_subset_of_masteredBy (fun {n} t ht => by
      obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp ht
      exact s.supported_of_eval hp)⟩
  N := s.n
  tup := s.tuple
  P := s.type
  htup := s.chart_self
  hM := by
    intro n t ht
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp ht
    exact s.supported_of_eval hp

/-- A limit stage is positive. -/
theorem LimitStage.pos (β : LimitStage) : (0 : Ordinal.{0}) < β.1 := by
  rcases eq_or_ne β.1 0 with h | h
  · exact absurd (by rw [h, ← Ordinal.bot_eq_zero]; exact isMin_bot) β.2.not_isMin
  · exact pos_iff_ne_zero.mpr h

/-! ### The initial state: an arity-0 master over the mute seed -/

/-- The first master event: an arbitrary arity-0 stage type at the empty tuple over the
mute seed. -/
noncomputable def initState (β : LimitStage) (M : Type w) : RunState β M := by
  exact RunState.ofMaster
    ⟨0, Function.Embedding.ofIsEmpty, Classical.choice (StageType.nonempty β.2 0)⟩

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.ModelAssembly
section _Consolidated_021

/-! # Modelhood assembly: `IsModel` from consistency + covering + copy servicing + candidates

#42, finite-block shortcut 1 (**model-clause requests leave the live scheduler**).  The four
existential-closure clauses of Def. 3.2.1(4) need no per-clause scheduling: each clause's
conclusion `RealizesSome t p U` factors as

* a **candidate**: some `q ∈ U` with `IsCoface p q` — pure `S`-level existence, no
  realization involved (`HasCandidates`); and
* **copy servicing**: the candidate, regarded as an exact-copy request at its tuple, is
  realized over a fresh point (`ServicesExactCopies` — the stopped-model projection of
  `CutoffCopyFair`, #42's terminology split; stated abstractly, with **no scheduler, no run,
  no construction state, and no fairness proof**).

The assembly theorem (`isModel_of_candidates`) is then: exact consistency (clause (2)) +
initial-segment covering (clause (3)) + copy servicing + candidate existence + `Nonempty M`
`⇒ IsModel`.  **Every clause decomposes this way — no clause resists** (the finding #42 asked
to record): `RealizesSome` is literally `∃ y hy q, q ∈ U ∧ IsCoface p q ∧ eval (t⌢y) = q`,
which is the candidate existential composed with exact-copy realization
(`ServicesExactCopies.realizesSome`).

## The candidate bundle, and what discharges

`HasCandidates` has one field per clause of Def. 3.2.1(4), each quantified over realized
`(t, p)` and stating exactly the candidate existence that clause requires:

* **(a)(i) `genSat`** — for each supplied extension domain `D` (`ExtendsDomain p D`), a
  coface of `p` in `GenSatFamily D`.  **Discharged** by the compiled
  `StageType.genSatFamily_nonempty` (bountifulness of `D` at cutoff `⊥`; `Knight/Coface.lean`).
* **(a)(ii) `bottomPattern`** — for `D` as above and a labelling `q'` respecting `D.rows`
  (no stage bound) and extending `p.label` along the face-cell map, a coface of `p` in
  `BottomPatternFamily D q'`.  **Discharged** by the compiled
  `StageType.bottomPatternFamily_nonempty` (the truncation of `q'` itself).
* **(b) `uniformity`** — for each non-successor `γ < α`, a coface of `p` with a cell labelled
  in `[γ, γ + ω)`.  **Open.**
* **(c) `highGradeDominance`** — for each `γ < α`, a coface of `p` with a cell of grade
  `n + 1` labelled strictly above `γ`.  **Open.**

`HasCandidates.of_band` is the smart constructor exposing the decomposition: it consumes
**only** the two open fields and fills (a)(i)/(a)(ii) from the compiled Coface lemmas;
`isModel_of_band_candidates` is the assembly theorem through it.

## Surviving obligations (the exact remaining unproved candidate constructors)

1. **The selected high/band candidate** (#42 "one exact-grade band candidate"): over a
   supplied extension domain, a coface with a cell of grade exactly `n + 1` labelled
   `limitPart γ + max (n + 1) (finitePart γ + 1)` — strictly above `γ` (discharging (c)) and,
   for non-successor `γ`, equal to `γ + (n + 1) ∈ [γ, γ + ω)` (discharging (b)).  One
   candidate serves **both** open fields.
2. **The `⊤`-flag production** (#42 unresolved producer obligation 1): the high-band case of
   that construction assumes a source grade-`(n + 1)` cell labelled `⊤`; nothing yet
   constructs that flag.  Until it exists, obligation 1 cannot close at every `γ < α`.

Nothing else remains: with those two, `HasCandidates` is total and modelhood of any stopped
structure reduces to clauses (2), (3) and the `CutoffCopyFair` projection — the properties
the one block recursion of #42's revised critical path produces.

**Quarantine.**  This module is *not* re-exported from the root (`VaughtConjecture.lean`); the
lakefile glob still compiles and audits it.  It enters the import cone when the block
recursion producing `ServicesExactCopies` lands.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

namespace KnightRealization

universe w

variable {M : Type w} {n : ℕ} {α : LimitStage} {R : KnightRealization α M}

/-! ### Copy servicing: the `CutoffCopyFair` projection -/

/-- **Exact-copy servicing** (the stopped-model projection of `CutoffCopyFair`, #42): every
coface `q` of a realized type `p = R(t)`, regarded as an exact-copy request at `t`, is
realized in the structure — there is a fresh `y ∉ range t` with `R(t⌢y) = q` **exactly**.
This is the single semantic property the fair block recursion's stopped union is to provide;
it is stated abstractly here: no scheduler, no run, no construction state. -/
def ServicesExactCopies (R : KnightRealization α M) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ q : S α.1 (n + 1), IsCoface p q →
      ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some q

/-- The decomposition of `RealizesSome` (the conclusion of every clause of Def. 3.2.1(4)):
a candidate — some `q ∈ U` that is a coface of the realized `p` — plus exact-copy servicing
realize some member of `U` over `t` as a coface of `p`. -/
theorem ServicesExactCopies.realizesSome (hserv : R.ServicesExactCopies) {t : Fin n ↪ M}
    {p : S α.1 n} (hp : R.eval t = some p) {U : Set (S α.1 (n + 1))}
    (hcand : ∃ q ∈ U, IsCoface p q) : R.RealizesSome t p U := by
  obtain ⟨q, hqU, hqc⟩ := hcand
  obtain ⟨y, hy, hq⟩ := hserv t p hp q hqc
  exact ⟨y, hy, q, hqU, hqc, hq⟩

/-! ### The candidate-existence bundle -/

/-- **Candidate existence**, one field per clause of Def. 3.2.1(4): for each realized
`(t, p)`, each clause's request family contains a coface of `p` — pure `S`-level existence,
no realization in the conclusion.  Fields (a)(i)/(a)(ii) are discharged outright by the
compiled Coface lemmas (`HasCandidates.of_band`); fields (b)/(c) are the surviving
obligations — both expected from the single exact-grade band candidate of #42 (see the
module docstring). -/
structure HasCandidates (R : KnightRealization α M) : Prop where
  /-- (a)(i): a generalised-saturation candidate over each supplied extension domain. -/
  genSat : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D →
      ∃ q ∈ GenSatFamily (α := α.1) D, IsCoface p q
  /-- (a)(ii): a prescribed-`−∞`-pattern candidate for each faithful respecting labelling
  `q'` of a supplied extension domain extending `p`. -/
  bottomPattern : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
      RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
      ∃ q ∈ BottomPatternFamily (α := α.1) D q', IsCoface p q
  /-- (b): a uniformity candidate — a cell labelled in `[γ, γ + ω)` — for each non-successor
  `γ < α`.  **Open**: expected from the band candidate at value `γ + (n + 1)`. -/
  uniformity : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
      ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q
  /-- (c): a high-grade-dominance candidate — a cell of grade `n + 1` labelled above `γ` —
  for each `γ < α`.  **Open**: expected from the band candidate at value
  `limitPart γ + max (n + 1) (finitePart γ + 1)`; its high-band case is gated on the
  `⊤`-flag production (#42 unresolved producer obligation 1). -/
  highGradeDominance : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, γ < α.1 →
      ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q

/-- **The (a)-clauses need no supplied candidates**: a candidate bundle from the two open
fields alone.  (a)(i) is `StageType.genSatFamily_nonempty` and (a)(ii) is
`StageType.bottomPatternFamily_nonempty` — bountifulness of the supplied extension domain at
cutoff `⊥`, then truncation to `α` (`Knight/Coface.lean`); neither consults the realization.
The two consumed hypotheses are exactly the surviving candidate constructors of #42. -/
theorem HasCandidates.of_band
    (huni : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
        ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q)
    (hhigh : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q) :
    R.HasCandidates where
  genSat _ p _ D hD := StageType.genSatFamily_nonempty α.2 p D hD
  bottomPattern _ _p _ _D hD q' hq' hext :=
    StageType.bottomPatternFamily_nonempty α.2 hD q' hq' hext
  uniformity := huni
  highGradeDominance := hhigh

/-! ### The assembly theorem -/

/-- **Modelhood assembly** (#42, finite-block shortcut 1): exact consistency + initial-segment
covering + exact-copy servicing + candidate existence + a nonempty carrier make a model.
Each clause of Def. 3.2.1(4) is its candidate field composed with
`ServicesExactCopies.realizesSome` — no per-clause scheduling, no tuple-readiness
bookkeeping. -/
theorem isModel_of_candidates (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (hcand : R.HasCandidates) : R.IsModel where
  nonempty := hM
  consistent := hcons
  covering := hcov
  genSat t p hp D hD := hserv.realizesSome hp (hcand.genSat t p hp D hD)
  bottomPattern t p hp D hD q' hq' hext :=
    hserv.realizesSome hp (hcand.bottomPattern t p hp D hD q' hq' hext)
  uniformity t p hp γ hns hγ := hserv.realizesSome hp (hcand.uniformity t p hp γ hns hγ)
  highGradeDominance t p hp γ hγ :=
    hserv.realizesSome hp (hcand.highGradeDominance t p hp γ hγ)

/-- Modelhood assembly through the smart constructor: only the two open candidate
constructors — the (b)/(c) band candidates — must be supplied beyond clauses (2), (3) and
copy servicing; the (a)-candidates come from the compiled Coface lemmas. -/
theorem isModel_of_band_candidates (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (huni : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
        ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q)
    (hhigh : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q) : R.IsModel :=
  isModel_of_candidates hM hcons hcov hserv (HasCandidates.of_band huni hhigh)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.ModelEmpty
section _Consolidated_022

/-! # Empty-tuple evaluation from consistency and covering

This elementary model consequence is independent of terminal histories and rank analysis.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

namespace KnightRealization

variable {α : LimitStage} {M : Type*}

/-- Stage-generic empty evaluation, the only missing adapter in the preserved pair-local
terminal-code draft. -/
theorem exists_eval_empty_of_structural {R : KnightRealization α M}
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) :
    ∃ p₀ : S α.1 0,
      R.eval (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) = some p₀ := by
  obtain ⟨k, s, -, hsome⟩ := hcov (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hsome
  let f : Fin 0 ↪ Fin (0 + k) := Function.Embedding.ofIsEmpty
  have heval := hcons s Q f hQ
  have hsome' : (knightTower.pull f Q).isSome := by
    change (typeMap f Q).isSome
    apply (typeMap_isSome_iff f Q).mpr
    have h0 : Finset.univ.image f = (∅ : Finset (Fin (0 + k))) := by
      simp [Finset.univ_eq_empty]
    rw [h0]
    exact Q.scheme.scheme.isPlan.empty_mem
  obtain ⟨p₀, hp₀⟩ := Option.isSome_iff_exists.mp hsome'
  have hft : f.trans s = (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) :=
    Function.Embedding.ext fun i => i.elim0
  exact ⟨p₀, by rw [← hft, heval, hp₀]; rfl⟩

/-- Compatibility wrapper for models. -/
theorem exists_eval_empty_at {R : KnightRealization α M} (hR : R.IsModel) :
    ∃ p₀ : S α.1 0,
      R.eval (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) = some p₀ :=
  exists_eval_empty_of_structural hR.consistent hR.covering

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.ModelMap
section _Consolidated_023

/-! # Modelhood transports along a bijection of carriers (#46 probe, prerequisite; #73 audit)

`TypeTower/Basic.lean` (#111) transports the two consistency predicates and the two covering
predicates of a realization along an isomorphism of carriers (`IsIso.isExactParentConsistent`,
…), and shows that a realization isomorphic to `R` *is* a push-forward `R.map e`
(`IsIso.map_eq`).  What was missing — named by the #73 audit, and the prerequisite of the #46
bounded limit probe — is the same transport for the four existential-closure clauses of
Def. 3.2.1, i.e. for full modelhood: `KnightRealization.IsModel.map`.

Each clause is an existential over tuples and points of the carrier whose stage-type content
(family membership, the coface equation) does not mention the carrier at all, so the witnesses
push through `e : M ≃ N` verbatim: the tuple `t` of `N` pulls back to `t ∘ e⁻¹`, the clause at
`R` produces `y ∉ range (t ∘ e⁻¹)` and a stage type `q`, and `e y ∉ range t` realizes the same
`q` over `t` in `R.map e` (`RealizesSome.map`, from the concatenation identity
`snoc_trans_symm`: `(t⌢(e y)) ∘ e⁻¹ = (t ∘ e⁻¹)⌢y`).

Consequence (stated as `isModelClass_map` / `prolongsToIn_isModelClass_iff_on` in
`Knight/ProlongationNormalization.lean`, where the target class `IsModelClass` lives): the
model class is closed under push-forward, so by `prolongsToIn_iff_prolongsToOnIn` every certified
link
`ProlongsToIn IsModel` normalizes to Knight's literal Def. 5.1.1 shape — an actual model **on
the carrier of the source** whose reduct **equals** the source.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w w'

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {N : Type w'} {n : ℕ}

/-- If `y` avoids the pulled-back tuple `t ∘ e⁻¹`, then `e y` avoids `t`. -/
theorem not_mem_range_trans_of_not_mem {e : M ≃ N} {t : Fin n ↪ N} {y : M}
    (hy : y ∉ Set.range (t.trans e.symm.toEmbedding)) : e y ∉ Set.range t := by
  rintro ⟨i, hi⟩
  exact hy ⟨i, by simp [Function.Embedding.trans_apply, hi]⟩

/-- Concatenation commutes with pulling back along `e⁻¹`:
`(t⌢(e y)) ∘ e⁻¹ = (t ∘ e⁻¹)⌢y`. -/
theorem snoc_trans_symm (e : M ≃ N) (t : Fin n ↪ N) {y : M}
    (hy : y ∉ Set.range (t.trans e.symm.toEmbedding)) :
    (snoc t (e y) (not_mem_range_trans_of_not_mem hy)).trans e.symm.toEmbedding =
      snoc (t.trans e.symm.toEmbedding) y hy := by
  ext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp
  · simp

/-- **Realized families push forward along a bijection of carriers**: if `R` realizes some
member of `U` over the pulled-back tuple `t ∘ e⁻¹` as a coface of `p`, then `R.map e` realizes
the same member over `t`.  The stage-type data (`q ∈ U`, `IsCoface p q`) is untouched: only
the witnesses move, through `e`. -/
theorem RealizesSome.map {R : KnightRealization α M} (e : M ≃ N) {t : Fin n ↪ N}
    {p : S α.1 n} {U : Set (S α.1 (n + 1))}
    (h : R.RealizesSome (t.trans e.symm.toEmbedding) p U) :
    RealizesSome (R.map e) t p U := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := h
  refine ⟨e y, not_mem_range_trans_of_not_mem hy, q, hqU, hqc, ?_⟩
  rw [Realization.map_eval, snoc_trans_symm e t hy, hq]

/-- **Modelhood transports along a bijection of carriers** (the missing lemma of the #73
audit; the prerequisite of the #46 limit probe): the push-forward `R.map e` of a model is a
model.  Clauses (2)/(3) are the generic #111 transports; the four existential-closure clauses
push their witnesses through `e` (`RealizesSome.map`). -/
theorem IsModel.map {R : KnightRealization α M} (h : R.IsModel) (e : M ≃ N) :
    IsModel (R.map e) where
  nonempty := h.nonempty.map e
  consistent :=
    Realization.IsIso.isExactParentConsistent (Realization.isIso_map e R) h.consistent
  covering :=
    Realization.IsIso.isInitialSegmentCovering (Realization.isIso_map e R) h.covering
  genSat t p hp D hD := by
    rw [Realization.map_eval] at hp
    exact (h.genSat _ p hp D hD).map e
  bottomPattern t p hp D hD q' hq' hext := by
    rw [Realization.map_eval] at hp
    exact (h.bottomPattern _ p hp D hD q' hq' hext).map e
  uniformity t p hp γ hγ hγα := by
    rw [Realization.map_eval] at hp
    exact (h.uniformity _ p hp γ hγ hγα).map e
  highGradeDominance t p hp γ hγα := by
    rw [Realization.map_eval] at hp
    exact (h.highGradeDominance _ p hp γ hγα).map e

/-- Modelhood transports along any isomorphism of realizations (`IsIso.map_eq`: an isomorphic
realization *is* a push-forward). -/
theorem IsIso.isModel {R : KnightRealization α M} {R' : KnightRealization α N} {e : M ≃ N}
    (hi : R.IsIso R' e) (h : R.IsModel) : IsModel R' :=
  hi.map_eq ▸ h.map e

/-- Modelhood of the push-forward is modelhood (`map_symm_map`). -/
theorem isModel_map_iff {R : KnightRealization α M} (e : M ≃ N) :
    IsModel (R.map e) ↔ R.IsModel :=
  ⟨fun h => Realization.map_symm_map e R ▸ h.map e.symm, fun h => h.map e⟩

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.NoTop
section _Consolidated_024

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

end _Consolidated_024

-- Source: VaughtConjecture.Knight.OneBlockReceiving
section _Consolidated_025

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

end _Consolidated_025

-- Source: VaughtConjecture.Knight.OnePointSuccessor
section _Consolidated_026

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

end _Consolidated_026

-- Source: VaughtConjecture.Knight.CoatomAmalgamation
section _Consolidated_027

/-! # Coatom amalgamation: the faithful receiver for Cor. 4.3.22

The paper's §4.3 completion ends in **Corollary 4.3.22**: if `pa ∈ S^α(A∖{a})` and
`pb ∈ S^α(A∖{b})` agree on the common lower face, `(pa)_b = (pb)_a`, then some `q ∈ S^α_A` has
`q_a = pa`, `q_b = pb`, and a cell `Ξ ∈ D'^{A,|A|}` (full scope, full grade) with
`q(Ξ) = max ran q`.  The contribution of Cor. 4.3.22 to the paper's later arguments — coface
existence (Prop. 4.3.23), the uniformity and high-arity dominance candidates
(Lemmas 4.4.2/4.4.3), and the countable model recursion (Prop. 4.4.5) — is consumed through this
statement; those arguments have further inputs of their own, recorded below.  This module states
it as a receiver on V-C's own objects and proves the first tier of consumers.

## The live coatom geometry

A plan on a set of size `≥ 2` has **exactly two** visible coatoms, the pivots `A∖{a}` and
`A∖{b}` of its step decomposition, and their intersection `A∖{a,b}` is visible in both
sub-plans (`IsPlan.pivot_pair`, Def. 2.1.1).  So the two inputs of the amalgamation are two
`(n+1)`-ary faces of an `(n+2)`-ary filler, not an `(n+1)`-type against a one-point type: a
`CoatomPair n` carries the two coatom embeddings `f₁ f₂ : Fin (n+1) ↪ Fin (n+2)` with distinct
ranges and explicit embeddings `g₁ g₂ : Fin n ↪ Fin (n+1)` of the common lower face, commuting
(`g₁.trans f₁ = g₂.trans f₂`).  Compatibility is the literal face equality
`typeMap g₁ pa = some r = typeMap g₂ pb` (Def. 3.1.5's partial restriction; the lower face is
visible on both sides by Def. 2.1.1(3)(a)), and the amalgam is asserted by the two literal face
equalities `typeMap f₁ q = some pa`, `typeMap f₂ q = some pb` (`CoatomPair.IsAmalgam`) together
with the maximal full cell (`StageType.HasMaximalFullCell`).

`MaximalCoatomAmalgamationSupply α` is the receiver: the corollary at every `n`, every coatom
pair, every compatible pair.  It is a **consumer** of the §4.3 construction — nothing here
builds a filler — and it is stated with no reference to the construction's internals
(stacks, caps, raw rows, decoders).

## Consumers proved here (Prop. 4.3.23 and Lemmas 4.4.2/4.4.3, faithfully)

* `CoatomPair.ofPoints a b'`: the canonical pair at a point `a` and a pivot `b'` of the
  `a`-face, with the lower-face embeddings `succAbove` and `predAbove`; commutation is
  Mathlib's `Fin.succAbove_succAbove_succAbove_predAbove`.
* `exists_amalgam_point` (**finite joint amalgamation**, the recursion of Prop. 4.3.23 and
  of "recursively amalgamated" in Lemma 4.4.3): from the supply, every `p : S α (n+1)` at the
  coatom `A∖{a}` and every one-point type `r : S α 1` at `{a}` have a common filler
  `q : S α (n+2)` with a maximal full cell.  Induction on `n`: a pivot of `dom p` supplies
  the second coatom (`exists_erase_mem_plan`), the induction hypothesis amalgamates the
  restriction of `p` with `r` on that coatom, and the supply glues.  One-point visibility
  propagates through `typeMap_trans`.
* `exists_isCoface` (Prop. 4.3.23): every `p : S α (n+1)` has a coface, with a maximal full
  cell.
* `exists_uniformity_candidate` / `exists_highGradeDominance_candidate`
  (Lemmas 4.4.2/4.4.3): a one-point type with a label in `[γ, γ+ω)`, resp. above `γ`,
  amalgamates into a coface in `UniformityFamily γ`, resp. `HighGradeDominanceFamily γ`; the
  latter reads the maximal full cell.
* `KnightRealization.hasCandidates_of_coatomAmalgamation`: the full candidate bundle of
  `Knight/ModelAssembly.lean` from the supply alone — the one-point types with label `γ + 1`
  it consumes are Lemma 4.2.2's second clause, compiled in `Knight/OnePointSuccessor.lean`
  (`exists_successorOneType_of_lt`); `hasCandidates_of_coatomAmalgamation_of_onePoint` keeps
  that input explicit.
* `KnightRealization.isModel_of_coatomAmalgamation`: the residual model inputs, exactly.  From
  the supply, a realization is a model as soon as it is exactly parent-consistent, initial-segment
  covering and exact-copy servicing.

## What is deliberately not here

This module does **not** produce `CofinalHighStageModels`: it reduces faithful model construction
to the three realization invariants just named (`isModel_of_candidates`), none of which is implied
by the amalgamation package and none of which is assumed or derived here.  The countable
recursion from the package to `CofinalHighStageModels` is a separate tranche.
Construction-private, not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open StageType AmalgamationPlan.Plan

variable {α : Ordinal.{0}} {n : ℕ}

/-! ### Coatom pairs -/

/-- A **coatom pair** on `Fin (n+2)`: two coatom faces with distinct ranges, each given by an
embedding of `Fin (n+1)`, together with explicit embeddings of their common lower face into
each of them, commuting into the filler. -/
structure CoatomPair (n : ℕ) where
  /-- The first coatom face. -/
  f₁ : Fin (n + 1) ↪ Fin (n + 2)
  /-- The second coatom face. -/
  f₂ : Fin (n + 1) ↪ Fin (n + 2)
  /-- The common lower face inside the first coatom. -/
  g₁ : Fin n ↪ Fin (n + 1)
  /-- The common lower face inside the second coatom. -/
  g₂ : Fin n ↪ Fin (n + 1)
  /-- The two routes from the lower face into the filler agree. -/
  comm : g₁.trans f₁ = g₂.trans f₂
  /-- The two coatoms are distinct faces. -/
  ne : Finset.univ.image f₁ ≠ Finset.univ.image f₂

namespace CoatomPair

/-- The canonical coatom pair at a point `a : Fin (n+2)` and a point `b'` of the `a`-face:
the coatoms omit `a` and `b := a.succAbove b'`; the lower face omits `b'` inside the first and
`b'.predAbove a` inside the second.  Commutation is
`Fin.succAbove_succAbove_succAbove_predAbove`. -/
def ofPoints (a : Fin (n + 2)) (b' : Fin (n + 1)) : CoatomPair n where
  f₁ := Fin.succAboveEmb a
  f₂ := Fin.succAboveEmb (a.succAbove b')
  g₁ := Fin.succAboveEmb b'
  g₂ := Fin.succAboveEmb (b'.predAbove a)
  comm := by
    refine Function.Embedding.ext fun k => ?_
    simp only [Function.Embedding.trans_apply, Fin.succAboveEmb_apply]
    exact (Fin.succAbove_succAbove_succAbove_predAbove a b' k).symm
  ne := by
    intro h
    have hb : a.succAbove b' ∈ Finset.univ.image (Fin.succAboveEmb a) :=
      Finset.mem_image_of_mem _ (Finset.mem_univ b')
    rw [h] at hb
    obtain ⟨k, -, hk⟩ := Finset.mem_image.mp hb
    exact Fin.succAbove_ne _ k hk

@[simp] theorem ofPoints_f₁ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').f₁ = Fin.succAboveEmb a := rfl

@[simp] theorem ofPoints_f₂ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').f₂ = Fin.succAboveEmb (a.succAbove b') := rfl

@[simp] theorem ofPoints_g₁ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').g₁ = Fin.succAboveEmb b' := rfl

@[simp] theorem ofPoints_g₂ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').g₂ = Fin.succAboveEmb (b'.predAbove a) := rfl

/-- **Compatibility** on the common lower face: both inputs restrict, along their lower-face
embeddings, to one and the same type (`(pa)_b = (pb)_a`). -/
def Compatible (C : CoatomPair n) (pa pb : S α (n + 1)) : Prop :=
  ∃ r : S α n, typeMap C.g₁ pa = some r ∧ typeMap C.g₂ pb = some r

/-- `q` is an **amalgam** of `pa` and `pb` over the coatom pair: both are literal faces of
`q` along the two coatom embeddings (`q_a = pa`, `q_b = pb`). -/
structure IsAmalgam (C : CoatomPair n) (pa pb : S α (n + 1)) (q : S α (n + 2)) : Prop where
  /-- `q` restricts to `pa` along the first coatom. -/
  face₁ : typeMap C.f₁ q = some pa
  /-- `q` restricts to `pb` along the second coatom. -/
  face₂ : typeMap C.f₂ q = some pb

/-- The two inputs of an amalgam agree on the common lower face, definedness included
(`typeMap_trans` twice and the commutation of the pair). -/
theorem IsAmalgam.typeMap_lower_eq {C : CoatomPair n} {pa pb : S α (n + 1)} {q : S α (n + 2)}
    (h : C.IsAmalgam pa pb q) : typeMap C.g₁ pa = typeMap C.g₂ pb := by
  rw [typeMap_trans _ _ q pa h.face₁, typeMap_trans _ _ q pb h.face₂, C.comm]

end CoatomPair

/-- On a scheme over `Fin n`, a cell of grade `n` has full scope
(`grade_le_card_scope`: `n ≤ |scope| ≤ n`). -/
theorem CellScheme.scope_eq_univ_of_grade_eq (C : CellScheme (ι := Fin n) Finset.univ)
    (Ξ : Cell C) (h : C.grade Ξ = n) : C.scope Ξ = Finset.univ :=
  Finset.eq_univ_of_card _ (le_antisymm (Finset.card_le_univ _)
    (by simpa [h] using C.grade_le_card_scope Ξ))

/-- A stage type on `n` points **has a maximal full cell** (Cor. 4.3.22's `Ξ ∈ D'^{A,|A|}`
with `q(Ξ) = max ran q`): a cell of grade `n` — hence of full scope,
`CellScheme.scope_eq_univ_of_grade_eq` — whose label dominates every label. -/
def StageType.HasMaximalFullCell (q : S α n) : Prop :=
  ∃ Ξ : Cell q.scheme.scheme, q.scheme.scheme.grade Ξ = n ∧ ∀ d, q.label d ≤ q.label Ξ

/-- The maximal full cell has full scope. -/
theorem StageType.HasMaximalFullCell.exists_scope_univ {q : S α n} (h : q.HasMaximalFullCell) :
    ∃ Ξ : Cell q.scheme.scheme, q.scheme.scheme.scope Ξ = Finset.univ ∧
      q.scheme.scheme.grade Ξ = n ∧ ∀ d, q.label d ≤ q.label Ξ := by
  obtain ⟨Ξ, hΞ, hmax⟩ := h
  exact ⟨Ξ, q.scheme.scheme.scope_eq_univ_of_grade_eq Ξ hΞ, hΞ, hmax⟩

/-- **Maximal coatom amalgamation supply** (Knight, Cor. 4.3.22, verbatim on `S α`): at every
`n`, every coatom pair and every compatible pair of `(n+1)`-types has an amalgam in `S α (n+2)`
with a maximal full cell.  This is the receiver for the §4.3 completion; it is consumed below
and produced nowhere in this repository. -/
def MaximalCoatomAmalgamationSupply (α : Ordinal.{0}) : Prop :=
  ∀ (n : ℕ) (C : CoatomPair n) (pa pb : S α (n + 1)), C.Compatible pa pb →
    ∃ q : S α (n + 2), C.IsAmalgam pa pb q ∧ q.HasMaximalFullCell

/-! ### Faces of `Fin`: the pivot coatom and the one-point face -/

/-- The range of `Fin.succAboveEmb p` is the coatom omitting `p`. -/
theorem image_succAboveEmb (p : Fin (n + 1)) :
    Finset.univ.image (Fin.succAboveEmb p) = Finset.univ.erase p := by
  apply Finset.coe_injective
  rw [Finset.coe_image, Finset.coe_univ, Set.image_univ, Finset.coe_erase, Finset.coe_univ,
    Fin.coe_succAboveEmb, Fin.range_succAbove, Set.compl_eq_univ_sdiff]

/-- Every plan on `Fin (n+1)` has a visible coatom: for `n = 0` the empty face, otherwise a
pivot of the step decomposition (`IsPlan.pivot_pair`). -/
theorem exists_erase_mem_plan (C : CellScheme (ι := Fin (n + 1)) Finset.univ) :
    ∃ b' : Fin (n + 1), Finset.univ.erase b' ∈ C.plan := by
  cases n with
  | zero => exact ⟨0, by simpa using C.isPlan.empty_mem⟩
  | succ n =>
    obtain ⟨a, b, ha, -, -, hz, -, -⟩ := C.isPlan.pivot_pair (by simp)
    exact ⟨a, (hz a ha).mpr (Or.inl rfl)⟩

/-- The one-point face at `a`. -/
def pointEmb (a : Fin n) : Fin 1 ↪ Fin n :=
  ⟨fun _ => a, fun i j _ => Subsingleton.elim i j⟩

theorem pointEmb_fin_one (a : Fin 1) : pointEmb a = Function.Embedding.refl (Fin 1) :=
  Function.Embedding.ext fun _ => Subsingleton.elim _ _

/-- The one-point face at `a` factors through the second coatom of the canonical pair at
`(a, b')` (`Fin.succAbove_succAbove_predAbove`). -/
theorem pointEmb_eq_trans (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    pointEmb a = (pointEmb (b'.predAbove a)).trans (Fin.succAboveEmb (a.succAbove b')) :=
  Function.Embedding.ext fun _ => (Fin.succAbove_succAbove_predAbove a b').symm

/-- The initial face `Fin.castSuccEmb` is the coatom omitting the last point. -/
theorem castSuccEmb_eq_succAboveEmb_last :
    (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) = Fin.succAboveEmb (Fin.last n) :=
  Function.Embedding.ext fun i => (Fin.succAbove_last_apply i).symm

/-- The empty face is visible in every plan. -/
theorem image_fin_zero_mem_plan (f : Fin 0 ↪ Fin n)
    (C : CellScheme (ι := Fin n) Finset.univ) : Finset.univ.image f ∈ C.plan := by
  simpa using C.isPlan.empty_mem

/-! ### Finite joint amalgamation (Prop. 4.3.23's recursion) -/

/-- **Finite joint amalgamation with a one-point type**: from the supply, for every point
`a : Fin (n+2)`, every `p : S α (n+1)` on the coatom omitting `a` and every one-point type
`r : S α 1`, there is `q : S α (n+2)` with `q ↾ (A∖{a}) = p`, `q ↾ {a} = r` and a maximal
full cell.  Induction on `n`; the second coatom is a pivot of `dom p`. -/
theorem exists_amalgam_point (H : MaximalCoatomAmalgamationSupply α) :
    ∀ (n : ℕ) (a : Fin (n + 2)) (p : S α (n + 1)) (r : S α 1),
      ∃ q : S α (n + 2), typeMap (Fin.succAboveEmb a) q = some p ∧
        typeMap (pointEmb a) q = some r ∧ q.HasMaximalFullCell := by
  intro n
  induction n with
  | zero =>
    intro a p r
    obtain ⟨b', hb'⟩ := exists_erase_mem_plan p.scheme.scheme
    have hvis : Finset.univ.image (Fin.succAboveEmb b') ∈ p.scheme.scheme.plan := by
      rwa [image_succAboveEmb]
    have hvis' : Finset.univ.image (Fin.succAboveEmb (b'.predAbove a)) ∈
        r.scheme.scheme.plan := image_fin_zero_mem_plan _ _
    obtain ⟨q, hq, hmax⟩ := H 0 (CoatomPair.ofPoints a b') p r
      ⟨p.restrictFace _ hvis, typeMap_eq_some _ p hvis, by
        rw [CoatomPair.ofPoints_g₂, typeMap_eq_some _ r hvis']
        exact congrArg some (Subsingleton.elim _ _)⟩
    have hface₂ : typeMap (Fin.succAboveEmb (a.succAbove b')) q = some r := hq.face₂
    refine ⟨q, hq.face₁, ?_, hmax⟩
    rw [pointEmb_eq_trans a b', ← typeMap_trans _ _ q r hface₂, pointEmb_fin_one,
      typeMap_refl]
  | succ n ih =>
    intro a p r
    obtain ⟨b', hb'⟩ := exists_erase_mem_plan p.scheme.scheme
    have hvis : Finset.univ.image (Fin.succAboveEmb b') ∈ p.scheme.scheme.plan := by
      rwa [image_succAboveEmb]
    obtain ⟨q', hq'₁, hq'₂, -⟩ := ih (b'.predAbove a) (p.restrictFace _ hvis) r
    obtain ⟨q, hq, hmax⟩ := H (n + 1) (CoatomPair.ofPoints a b') p q'
      ⟨p.restrictFace _ hvis, typeMap_eq_some _ p hvis, hq'₁⟩
    have hface₂ : typeMap (Fin.succAboveEmb (a.succAbove b')) q = some q' := hq.face₂
    refine ⟨q, hq.face₁, ?_, hmax⟩
    rw [pointEmb_eq_trans a b', ← typeMap_trans _ _ q q' hface₂, hq'₂]

/-- **Coface existence along any coatom** (Prop. 4.3.23): from the supply, at a limit stage,
every `p : S α (n+1)` is the `a`-face of some `q : S α (n+2)` with a maximal full cell. -/
theorem exists_coface_along (hα : Order.IsSuccLimit α) (H : MaximalCoatomAmalgamationSupply α)
    (a : Fin (n + 2)) (p : S α (n + 1)) :
    ∃ q : S α (n + 2), typeMap (Fin.succAboveEmb a) q = some p ∧ q.HasMaximalFullCell := by
  obtain ⟨r⟩ := StageType.nonempty (α := α) hα 1
  obtain ⟨q, hq, -, hmax⟩ := exists_amalgam_point H n a p r
  exact ⟨q, hq, hmax⟩

/-- **Coface existence** (Prop. 4.3.23, along the initial face): from the supply, at a limit
stage, every `p : S α (n+1)` has a coface with a maximal full cell. -/
theorem exists_isCoface (hα : Order.IsSuccLimit α) (H : MaximalCoatomAmalgamationSupply α)
    (p : S α (n + 1)) : ∃ q : S α (n + 2), IsCoface p q ∧ q.HasMaximalFullCell := by
  obtain ⟨q, hq, hmax⟩ := exists_coface_along hα H (Fin.last (n + 1)) p
  exact ⟨q, by rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]; exact hq, hmax⟩

/-! ### The uniformity and high-grade dominance candidates (Lemmas 4.4.2/4.4.3) -/

/-- Every `r : S α 1` is a coface of the unique `p : S α 0`. -/
theorem isCoface_zero (p : S α 0) (r : S α 1) : IsCoface p r := by
  rw [IsCoface, typeMap_eq_some _ r (image_fin_zero_mem_plan _ _)]
  exact congrArg some (Subsingleton.elim _ _)

/-- A one-point type's cells have grade `1`. -/
theorem grade_eq_one (r : S α 1) (Sig : Cell r.scheme.scheme) :
    r.scheme.scheme.grade Sig = 1 := by
  have h₁ := r.scheme.scheme.grade_pos Sig
  have h₂ := r.scheme.scheme.grade_le_card_scope Sig
  have h₃ : (r.scheme.scheme.scope Sig).card ≤ 1 :=
    (Finset.card_le_univ _).trans (by simp)
  omega

/-- A label of the `{a}`-face of `q` is a label of `q`: the amalgam's cells include the cells
of its one-point face, with the same labels (`restrictFace_label`). -/
theorem exists_label_eq_of_typeMap_point {q : S α (n + 2)} {a : Fin (n + 2)} {r : S α 1}
    (h : typeMap (pointEmb a) q = some r) (Sig : Cell r.scheme.scheme) :
    ∃ d : Cell q.scheme.scheme, q.label d = r.label Sig := by
  have hvis : Finset.univ.image (pointEmb a) ∈ q.scheme.scheme.plan :=
    (typeMap_isSome_iff _ q).mp (by rw [h]; rfl)
  rw [typeMap_eq_some _ q hvis, Option.some.injEq] at h
  subst h
  exact ⟨_, rfl⟩

/-- **Uniformity candidate** (Lemma 4.4.2's amalgamation step): from the supply and a one-point
type with a label in `[γ, γ + ω)`, every `p : S α n` has a coface in `UniformityFamily γ`. -/
theorem exists_uniformity_candidate (H : MaximalCoatomAmalgamationSupply α) (p : S α n)
    {γ : Ordinal.{0}} (r : S α 1) (Sig : Cell r.scheme.scheme)
    (hlo : ExtOrd.ofOrd γ ≤ r.label Sig) (hhi : r.label Sig < ExtOrd.ofOrd (γ + Ordinal.omega0)) :
    ∃ q ∈ UniformityFamily (α := α) γ, IsCoface p q := by
  cases n with
  | zero => exact ⟨r, ⟨Sig, hlo, hhi⟩, isCoface_zero p r⟩
  | succ n =>
    obtain ⟨q, hq, hr, -⟩ := exists_amalgam_point H n (Fin.last (n + 1)) p r
    obtain ⟨d, hd⟩ := exists_label_eq_of_typeMap_point hr Sig
    refine ⟨q, ⟨d, hd ▸ hlo, hd ▸ hhi⟩, ?_⟩
    rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]
    exact hq

/-- **High-grade dominance candidate** (Lemma 4.4.3's amalgamation step): from the supply and a
one-point type with a label above `γ`, every `p : S α n` has a coface in
`HighGradeDominanceFamily γ` — the maximal full cell of the amalgam dominates that label. -/
theorem exists_highGradeDominance_candidate (H : MaximalCoatomAmalgamationSupply α)
    (p : S α n) {γ : Ordinal.{0}} (r : S α 1) (Sig : Cell r.scheme.scheme)
    (hγ : ExtOrd.ofOrd γ < r.label Sig) :
    ∃ q ∈ HighGradeDominanceFamily (α := α) γ, IsCoface p q := by
  cases n with
  | zero => exact ⟨r, ⟨Sig, grade_eq_one r Sig, hγ⟩, isCoface_zero p r⟩
  | succ n =>
    obtain ⟨q, hq, hr, Ξ, hΞ, hmax⟩ := exists_amalgam_point H n (Fin.last (n + 1)) p r
    obtain ⟨d, hd⟩ := exists_label_eq_of_typeMap_point hr Sig
    refine ⟨q, ⟨Ξ, hΞ, lt_of_lt_of_le (hd ▸ hγ) (hmax d)⟩, ?_⟩
    rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]
    exact hq

/-- **The candidate bundle from coatom amalgamation, one-point input explicit**
(`Knight/ModelAssembly.lean`): the supply, together with one-point types labelled `γ + 1` for
every `γ < α` (Lemma 4.2.2's second clause), gives the full `HasCandidates` of any realization at
the stage; the (a)-clauses come from the compiled Coface lemmas through `HasCandidates.of_band`.
Modelhood itself further needs consistency, covering and copy servicing, which are not touched
here. -/
theorem KnightRealization.hasCandidates_of_coatomAmalgamation_of_onePoint {M : Type*}
    {α : LimitStage} (R : KnightRealization α M) (H : MaximalCoatomAmalgamationSupply α.1)
    (hone : ∀ γ : Ordinal.{0}, γ < α.1 →
      ∃ (r : S α.1 1) (Sig : Cell r.scheme.scheme), r.label Sig = ExtOrd.ofOrd (γ + 1)) :
    R.HasCandidates := by
  refine KnightRealization.HasCandidates.of_band ?_ ?_
  · intro n t p _ γ _ hγ
    obtain ⟨r, Sig, hr⟩ := hone γ hγ
    refine exists_uniformity_candidate H p r Sig ?_ ?_
    · rw [hr, ExtOrd.ofOrd_le_ofOrd]
      exact Order.le_succ γ
    · rw [hr, ExtOrd.ofOrd_lt_ofOrd]
      exact (add_lt_add_iff_left γ).mpr Ordinal.one_lt_omega0
  · intro n t p _ γ hγ
    obtain ⟨r, Sig, hr⟩ := hone γ hγ
    refine exists_highGradeDominance_candidate H p r Sig ?_
    rw [hr, ExtOrd.ofOrd_lt_ofOrd]
    exact Order.lt_succ γ

/-- **The candidate bundle from coatom amalgamation**: the supply alone gives the full
`HasCandidates` of any realization at the stage — the one-point successor types are
`exists_successorOneType_of_lt` (`Knight/OnePointSuccessor.lean`). -/
theorem KnightRealization.hasCandidates_of_coatomAmalgamation {M : Type*} {α : LimitStage}
    (R : KnightRealization α M) (H : MaximalCoatomAmalgamationSupply α.1) : R.HasCandidates :=
  R.hasCandidates_of_coatomAmalgamation_of_onePoint H fun _ hγ =>
    exists_successorOneType_of_lt α.2 hγ

/-- **The residual model inputs**: from the supply, a nonempty realization is a model as soon
as it is exactly parent-consistent, initial-segment covering and exact-copy servicing
(`isModel_of_candidates`).  This reduces faithful model construction to those three
invariants; it does not produce a model. -/
theorem KnightRealization.isModel_of_coatomAmalgamation {M : Type*} {α : LimitStage}
    (R : KnightRealization α M) (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (H : MaximalCoatomAmalgamationSupply α.1) : R.IsModel :=
  KnightRealization.isModel_of_candidates hM hcons hcov hserv
    (R.hasCandidates_of_coatomAmalgamation H)

end VaughtConjecture.Knight

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.ProlongationNormalization
section _Consolidated_028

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

end _Consolidated_028

-- Source: VaughtConjecture.Knight.ReductModel
section _Consolidated_029

/-! # Reduction of models: Def. 3.2.1 under strict vertical reduction (#101)

Knight's §5.1 (Def. 5.1.1): for limit stages `α ≤ β`, a model `N` of `S^β` **reduces** to the
realization `S^{ι_{α,β}} ∘ N` of `S^α` — here `R.reduct h` (`TypeTower.Realization.reduct`),
whose labels are `reduceType` = strict truncation `truncExt α` of every label, rows and schemes
fixed.  This module audits Def. 3.2.1 at `α` for the reduct of an **arbitrary** model at `β`,
clause by clause (the diagnostic of #101; `docs/CONCORDANCE.md` §5.1):

* clauses (2) consistency and (3) covering are generic (`IsModel.consistent_reduct`,
  `IsModel.covering_reduct`, from `TypeTower/Basic.lean`);
* **(4)(a)(i) generalised saturation** (`IsModel.reduct_genSat`): reduction fixes schemes, so
  `ExtendsDomain (reduce p) D` is literally `ExtendsDomain p D`, and the reduction of a coface of
  `p` with domain `D` is a coface of `reduce p` with domain `D` (`RealizesSome.reduct`, from
  `typeMap_reduceType_comm`);
* **(4)(b) uniformity** (`IsModel.reduct_uniformity`): for a non-successor `γ < α` the band
  `[γ, γ + ω)` lies below `α` (`add_omega0_le_of_lt_isSuccLimit`: `α` is a limit), and
  `truncExt α` is the identity there (`truncExt_id_of_lt`);
* **(4)(c) high-grade dominance** (`IsModel.reduct_highGradeDominance`): `truncExt α` is
  inflationary (`truncExt_le_self`), so a label `> γ` stays `> γ`; the grade is untouched;
* **(4)(a)(ii) prescribed `−∞`-pattern** (`IsModel.reduct_bottomPattern`) — the clause flagged
  **at risk** in #101.  The α-level request gives `q'` respecting `D.rows` and extending the
  **truncated** `p`, `q' ∘ cellOf = truncExt α ∘ p.label`; to use the β-level clause one needs a
  respecting `q''` extending the **untruncated** `p` with the same `⊥`-pattern.  This holds for
  **arbitrary** models, by the bountifulness of `D` itself (Def. 2.5.14, a field of `SemScheme`)
  at the **positive** cutoff `γ = n + 1` (`StageType.exists_respects_extends_of_truncated`, via
  `Knight/Coface.lean`'s capped bountifulness engine `StageType.exists_respects_extends_capped`,
  of which the B4 lemma `exists_respects_extends` is the case `γ = ⊥`):
  - the capped-agreement premise `(q' ∧ γ) ↾ dom p = p ∧ γ` holds because `γ = n + 1 < ω ≤ α`:
    on a face cell with `p d < α` truncation is the identity, and on one with `p d ≥ α` both
    sides cap to `γ`;
  - `γ` is self-visible at the threshold `n + 1` of the full-grade pair `⟨n+1, n+1⟩`
    (`extVisibilityReplace_natCast_succ_self`: its finite part is `n + 1`);
  - the conclusion `q'' ∧ γ = q' ∧ γ` with `γ > ⊥` gives `q'' Θ = ⊥ ↔ q' Θ = ⊥` on **every**
    cell of `D` (a fortiori on `D^{≤ n}`), and `q'' ↾ dom p = p` literally.
  The β-level witness `q ∈ BottomPatternFamily D q''` then reduces to a member of
  `BottomPatternFamily D q'`, since `truncExt α` preserves and reflects `⊥`
  (`truncExt_eq_bot_iff`).

Hence **every clause of `IsModel` is preserved by reduction for arbitrary models**
(`IsModel.reduct`); nothing is receipt-only.  The intermediate predicate
`IsModelExceptBottomPattern` (all clauses but (a)(ii)) records what is preserved **without**
invoking bountifulness (`IsModel.reduct_exceptBottomPattern`); (a)(ii) is the only clause whose
transfer uses the semantics of `D` at all.

This is the reduction half of §5.1 only; the converse (that a model of `S^α` expands) is the
content of §5.3–5.5 and is not claimed (KVC-d23's stage-bounded `−∞`-pattern reroute is not
needed here: the faithful clause, with unbounded `q'`, transfers as it stands).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd TypeTower

/-! ### Ordinal and label preliminaries -/

/-- The finite part of a natural number is itself. -/
theorem finitePart_natCast (k : ℕ) : finitePart (k : Ordinal.{0}) = k := by
  have h := finitePart_limitPart_add_nat 0 k
  rwa [limitPart, Ordinal.zero_div, mul_zero, zero_add] at h

/-- The label `n + 1` is self-visible at the threshold `n + 1` (`γ = γ ⊔⁺_{n+1} (n+1)`, Lemma
2.2.4: its finite part is `n + 1`). -/
theorem extVisibilityReplace_natCast_succ_self (n : ℕ) :
    extVisibilityReplace (ofOrd (n + 1 : ℕ)) (n + 1) (n + 1) = ofOrd (n + 1 : ℕ) := by
  rw [extVisibilityReplace_self_iff]
  exact Or.inr (Or.inr ⟨_, rfl, (finitePart_natCast (n + 1)).symm.le⟩)

/-- Capping at a label `γ ≠ ⊥` preserves and reflects `⊥`. -/
theorem min_eq_bot_iff_of_ne_bot {x γ : ExtOrd} (hγ : γ ≠ ⊥) : min x γ = ⊥ ↔ x = ⊥ := by
  rw [min_eq_bot]
  exact or_iff_left hγ

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- **The `−∞`-pattern transfers across truncation of the face.**  For `p : S β n` (any stage
`β`), `D` an extension domain of `dom p`, a limit `α`, and `q'` respecting `D.rows` and
extending the **truncated** `p` (`q' ∘ cellOf = truncExt α ∘ p.label`), there is `q''`
respecting `D.rows`, extending the **untruncated** `p`, with the same `⊥`-pattern as `q'` on
every cell of `D`.  This is `exists_respects_extends_capped` at the positive cutoff
`γ = n + 1`: the capped-agreement premise holds since `n + 1 < ω ≤ α` (on a face cell either
truncation is the identity, or both sides cap to `γ`), and `q'' ∧ γ = q' ∧ γ` with `γ > ⊥`
preserves and reflects `⊥`. -/
theorem exists_respects_extends_of_truncated {β : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : S β n} {D : SemScheme (n + 1)} (hD : ExtendsDomain p D)
    {q' : Cell D.scheme → ExtOrd} (hq' : RespectsSemantics D.rows q')
    (hext : ∀ d, q' (hD.cellOf d) = truncExt α (p.label d)) :
    ∃ q'' : Cell D.scheme → ExtOrd, RespectsSemantics D.rows q'' ∧
      (∀ d, q'' d = ⊥ ↔ q' d = ⊥) ∧ ∀ d, q'' (hD.cellOf d) = p.label d := by
  have hγα : ofOrd (n + 1 : ℕ) ≤ ofOrd α :=
    ofOrd_le_ofOrd.mpr
      ((Ordinal.natCast_lt_omega0 _).le.trans (Ordinal.omega0_le_of_isSuccLimit hα))
  have hne : ofOrd (n + 1 : ℕ) ≠ ⊥ := ofOrd_ne_bot _
  obtain ⟨q'', hq'', hcap, hext''⟩ := exists_respects_extends_capped hD hq'
    (extVisibilityReplace_natCast_succ_self n) (fun d => by
      rw [hext d]
      rcases le_or_gt (ofOrd α) (p.label d) with h | h
      · rw [truncExt_eq_top_of_ge h, min_eq_right le_top, min_eq_right (hγα.trans h)]
      · rw [truncExt_id_of_lt h])
  refine ⟨q'', hq'', fun d => ?_, hext''⟩
  rw [← min_eq_bot_iff_of_ne_bot (x := q'' d) hne, hcap d, min_eq_bot_iff_of_ne_bot hne]

end StageType

/-! ### Reducts of realizations: labels and realized families -/

namespace KnightRealization

universe w

variable {M : Type w} {n : ℕ} {α β : LimitStage}

/-- A label of the reduct is the reduction of a label of the original. -/
theorem eval_reduct_eq_some (h : α ≤ β) {R : KnightRealization β M} {t : Fin n ↪ M}
    {p' : S α.1 n} (hp' : (R.reduct h).eval t = some p') :
    ∃ p : S β.1 n, R.eval t = some p ∧ reduceType α.2 h p = p' := by
  have hp'' : (R.eval t).map (reduceType α.2 h) = some p' := hp'
  exact Option.map_eq_some_iff.mp hp''

/-- **Realized families reduce.**  If `R` realizes some member of `U` over `t` as a coface of
`p`, and reduction sends `U` into `U'`, then the reduct realizes some member of `U'` over `t`
as a coface of `reduce p` (the coface condition by `typeMap_reduceType_comm`). -/
theorem RealizesSome.reduct (h : α ≤ β) {R : KnightRealization β M} {t : Fin n ↪ M}
    {p : S β.1 n} {U : Set (S β.1 (n + 1))} {U' : Set (S α.1 (n + 1))}
    (hU : ∀ q ∈ U, reduceType α.2 h q ∈ U') (hR : R.RealizesSome t p U) :
    RealizesSome (R.reduct h) t (reduceType α.2 h p) U' := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := hR
  refine ⟨y, hy, reduceType α.2 h q, hU q hqU, ?_, ?_⟩
  · exact (typeMap_reduceType_comm α.2 h Fin.castSuccEmb q).trans
      (congrArg (Option.map (reduceType α.2 h)) hqc)
  · exact congrArg (Option.map (reduceType α.2 h)) hq

/-! ### Def. 3.2.1 under reduction, clause by clause -/

variable {R : KnightRealization β M}

/-- **(4)(a)(i) generalised saturation is preserved by reduction**: reduction fixes schemes, so
an extension domain of `reduce p` is one of `p`, and the reduction of a coface of `p` with
domain `D` is a coface of `reduce p` with domain `D`. -/
theorem IsModel.reduct_genSat (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ D : SemScheme (n + 1), ExtendsDomain p D →
        RealizesSome (R.reduct h) t p (GenSatFamily D) := by
  intro n t p' hp' D hD
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  have hD' : ExtendsDomain p D := ⟨hD.visible, hD.restrict⟩
  exact (hR.genSat t p hp D hD').reduct h fun q hq => hq

/-- **(4)(b) uniformity is preserved by reduction**: for a non-successor `γ < α` the band
`[γ, γ + ω)` lies below the limit `α` (`add_omega0_le_of_lt_isSuccLimit`), where `truncExt α` is
the identity. -/
theorem IsModel.reduct_uniformity (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ γ : Ordinal.{0}, IsNonSuccessor γ → γ < α.1 →
        RealizesSome (R.reduct h) t p (UniformityFamily γ) := by
  intro n t p' hp' γ hγ hγα
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  refine (hR.uniformity t p hp γ hγ (hγα.trans_le (show α.1 ≤ β.1 from h))).reduct h ?_
  rintro q ⟨Sig, h1, h2⟩
  have hlt : q.label Sig < ofOrd α.1 :=
    h2.trans_le (ofOrd_le_ofOrd.mpr (add_omega0_le_of_lt_isSuccLimit α.2 hγα))
  exact ⟨Sig, le_of_le_of_eq h1 (truncExt_id_of_lt hlt).symm,
    lt_of_eq_of_lt (truncExt_id_of_lt hlt) h2⟩

/-- **(4)(c) high-grade dominance is preserved by reduction**: `truncExt α` is inflationary
(`truncExt_le_self`) and grades are untouched. -/
theorem IsModel.reduct_highGradeDominance (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        RealizesSome (R.reduct h) t p (HighGradeDominanceFamily γ) := by
  intro n t p' hp' γ hγα
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  refine (hR.highGradeDominance t p hp γ (hγα.trans_le (show α.1 ≤ β.1 from h))).reduct h ?_
  rintro q ⟨Sig, hg, hl⟩
  exact ⟨Sig, hg, hl.trans_le (truncExt_le_self _ _)⟩

/-- **(4)(a)(ii) the prescribed `−∞`-pattern is preserved by reduction** (the clause flagged at
risk in #101): the α-level pattern source `q'` extends the truncated `p`; by bountifulness at
the cutoff `n + 1` (`StageType.exists_respects_extends_of_truncated`) there is a β-level
source `q''` extending `p` with the same `⊥`-pattern, and the β-level witness reduces to one
with the pattern of `q'`, since `truncExt α` preserves and reflects `⊥`. -/
theorem IsModel.reduct_bottomPattern (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
        RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
        RealizesSome (R.reduct h) t p (BottomPatternFamily D q') := by
  intro n t p' hp' D hD q' hq' hext
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  have hD' : ExtendsDomain p D := ⟨hD.visible, hD.restrict⟩
  obtain ⟨q'', hq'', hpat, hext''⟩ :=
    StageType.exists_respects_extends_of_truncated α.2 hD' hq' fun d => hext d
  refine (hR.bottomPattern t p hp D hD' q'' hq'' hext'').reduct h ?_
  rintro q ⟨hqD, hq⟩
  refine ⟨hqD, fun Θ => ?_⟩
  change truncExt α.1 (q.label (SemScheme.castCell hqD.symm Θ.1)) = ⊥ ↔ q' Θ.1 = ⊥
  rw [truncExt_eq_bot_iff, hq Θ, hpat]

/-! ### The partial predicate and the full theorem -/

variable (R) in
/-- **A model except for the `−∞`-pattern clause**: Def. 3.2.1 with clause (4)(a)(ii)
omitted.  This is what reduction preserves **without** appealing to the semantics of the
request domains (clauses (2), (3), (4)(a)(i), (b), (c) transfer by label arithmetic alone);
(4)(a)(ii) transfers too (`IsModel.reduct_bottomPattern`), but through bountifulness. -/
structure IsModelExceptBottomPattern : Prop where
  /-- The domain `M` is nonempty. -/
  nonempty : Nonempty M
  /-- Clause (2), consistency. -/
  consistent : R.IsExactParentConsistent
  /-- Clause (3), covering. -/
  covering : R.IsInitialSegmentCovering
  /-- Clause (4)(a)(i), generalised saturation. -/
  genSat : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D → R.RealizesSome t p (GenSatFamily D)
  /-- Clause (4)(b), uniformity. -/
  uniformity : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, IsNonSuccessor γ → γ < β.1 → R.RealizesSome t p (UniformityFamily γ)
  /-- Clause (4)(c), high-grade dominance. -/
  highGradeDominance : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, γ < β.1 → R.RealizesSome t p (HighGradeDominanceFamily γ)

/-- A model is a model except for the `−∞`-pattern clause. -/
theorem IsModel.exceptBottomPattern (hR : R.IsModel) : R.IsModelExceptBottomPattern :=
  ⟨hR.nonempty, hR.consistent, hR.covering, hR.genSat, hR.uniformity, hR.highGradeDominance⟩

/-- The partial predicate together with the `−∞`-pattern clause is modelhood. -/
theorem IsModelExceptBottomPattern.isModel (hR : R.IsModelExceptBottomPattern)
    (hb : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
      ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
        RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
        R.RealizesSome t p (BottomPatternFamily D q')) : R.IsModel :=
  ⟨hR.nonempty, hR.consistent, hR.covering, hR.genSat, hb, hR.uniformity,
    hR.highGradeDominance⟩

/-- **Reduction preserves every clause but (4)(a)(ii) by label arithmetic alone**: the reduct of
a model at `β` to a limit stage `α ≤ β` is a model except for the `−∞`-pattern clause. -/
theorem IsModel.reduct_exceptBottomPattern (hR : R.IsModel) (h : α ≤ β) :
    IsModelExceptBottomPattern (R.reduct h) :=
  ⟨hR.nonempty, hR.consistent_reduct h, hR.covering_reduct h, hR.reduct_genSat h,
    hR.reduct_uniformity h, hR.reduct_highGradeDominance h⟩

/-- **The reduct of a model is a model** (the reduction half of Knight's §5.1, for arbitrary
models at arbitrary limit stages `α ≤ β`): every clause of Def. 3.2.1 is preserved by strict
vertical reduction. -/
theorem IsModel.reduct (hR : R.IsModel) (h : α ≤ β) : IsModel (R.reduct h) :=
  (hR.reduct_exceptBottomPattern h).isModel (hR.reduct_bottomPattern h)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_029
