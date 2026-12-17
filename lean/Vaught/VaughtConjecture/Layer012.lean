/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Fin.Embedding
public import Mathlib.Logic.Embedding.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Order.Basic
public import Mathlib.Order.Ideal
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# `VaughtConjecture.Layer012`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.TypeTower.Basic
section _Consolidated_001

/-! # Type towers

A *type tower* (partial by definition: restriction is only along visible faces) is the minimal
abstraction of Knight's systems `S^α_n`:
for each level `α` (an element of a preordered type `Λ`, `Ordinal` in the
application) and arity `n`, a type of *stage-`α` types on `n`-tuples*, with

* a **partial horizontal restriction** `pull f : Ty α n → Option (Ty α m)` along
  each injection `f : Fin m ↪ Fin n` (only *visible* faces have restrictions —
  this partiality is a load-bearing feature, not an API defect);
* a **total vertical reduction** `reduce : α ≤ β → Ty β n → Ty α n`;
* functoriality of each, and commutation of the two.

Deliberate omissions (see `docs/DESIGN.md`): topology, total restriction along
every injection, one-point requests, model existence, characteristic arity,
hollowness, and any imagined language `L^α`.  Those enter only through the
Knight instance or through later, separately-justified interfaces.

Functoriality of `pull` is **conditional composition**, not ordinary
partial-map (Kleisli) composition: `pull_trans` constrains the composite only
when the intermediate face is visible, because a small face can be visible
while an intermediate one is not.

A *realization* of level `α` on a carrier `M` is a partial labelling of
injective finite tuples by stage-`α` types.  Two consistency notions are kept
(calibrated against Knight's Def. 3.2.1 in `docs/DESIGN.md` §4, #38):

* `IsVisibleFaceConsistent` — a visible face of a labelled tuple carries the
  restricted type (an invisible face receives no information *from this
  occurrence*); the weaker generic notion, the hypothesis of the generic
  theorems;
* `IsExactParentConsistent` — the face label *equals* the partial pullback, so
  an invisible face of a labelled tuple is unlabelled.  This is the paper's
  consistency clause (Def. 3.2.1(2)) and Knight-VC's
  `PaperExactModel.IsParentConsistent` (`eval (t.restrict f) = typeMap f q`).

Likewise two coverings: the generic `IsCovering` (every tuple is *some* face of a labelled
tuple) and the paper-literal `IsInitialSegmentCovering` (Def. 3.2.1(3): every tuple is an
*initial segment* of a labelled tuple).  Initial-segment covering implies covering; the
converse holds whenever `pull` is total along permutations (`TypeTower.PermTotal`) and the
realization is visible-face consistent (`IsCovering.toInitialSegment`) — in particular for
the Knight tower (`Knight.knightTower_permTotal`).

Exact implies visible-face; passing to the reduct preserves both, and covering.

Isomorphisms of realizations (`Realization.IsIso`, `Iso`: a bijection of carriers transporting
labels; `isoSetoid`), the push-forward `Realization.map` along a bijection (`IsIso.map_eq`: an
isomorphic realization *is* a push-forward), reduction of isomorphisms (`Iso.reduct`), and the
transport of all four predicates along isomorphisms (`IsIso.isExactParentConsistent_iff`, …)
close the file; they are the interface consumed by `Approximation/Prolongation.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

universe u v w

/-- Every injection `f : Fin n ↪ Fin (n + k)` extends to a permutation of `Fin (n + k)` that
sends the initial segment `Fin.castAdd k i` to `f i`. -/
theorem exists_perm_castAdd_eq {n k : ℕ} (f : Fin n ↪ Fin (n + k)) :
    ∃ σ : Equiv.Perm (Fin (n + k)), ∀ i, σ (Fin.castAdd k i) = f i := by
  classical
  let e : {x // x ∈ Set.range (Fin.castAdd (n := n) k)} ≃ {x // x ∈ Set.range f} :=
    (Equiv.ofInjective (Fin.castAdd k) (Fin.castAdd_injective n k)).symm.trans
      (Equiv.ofInjective f f.injective)
  refine ⟨e.extendSubtype, fun i => ?_⟩
  rw [Equiv.extendSubtype_apply_of_mem e _ ⟨i, rfl⟩]
  simp [e]

/-- A type tower over the levels `Λ`.  Restriction is partial; reduction is total. -/
structure TypeTower (Λ : Type v) [Preorder Λ] where
  /-- Stage-`α` types on `n`-tuples. -/
  Ty : Λ → ℕ → Type u
  /-- Partial horizontal restriction along an injection; `none` means the face is invisible. -/
  pull : ∀ {α : Λ} {m n : ℕ}, (Fin m ↪ Fin n) → Ty α n → Option (Ty α m)
  /-- Total vertical reduction (truncation) from level `β` down to `α ≤ β`. -/
  reduce : ∀ {α β : Λ}, α ≤ β → ∀ {n : ℕ}, Ty β n → Ty α n
  pull_refl : ∀ {α : Λ} {n : ℕ} (q : Ty α n), pull (Function.Embedding.refl (Fin n)) q = some q
  /-- Conditional composition: if the face `f` is visible, then restricting further along `g`
  through it agrees with restricting along the composite.  Nothing is asserted when `f` is
  invisible (the composite face may still be visible). -/
  pull_trans : ∀ {α : Λ} {k m n : ℕ} (f : Fin m ↪ Fin n) (g : Fin k ↪ Fin m)
    (r : Ty α n) (q : Ty α m), pull f r = some q → pull (g.trans f) r = pull g q
  reduce_refl : ∀ {α : Λ} {n : ℕ} (q : Ty α n), reduce le_rfl q = q
  reduce_trans : ∀ {α β γ : Λ} (hαβ : α ≤ β) (hβγ : β ≤ γ) {n : ℕ} (r : Ty γ n),
    reduce hαβ (reduce hβγ r) = reduce (hαβ.trans hβγ) r
  /-- Reduction does not change visibility, and commutes with restriction. -/
  pull_reduce : ∀ {α β : Λ} (h : α ≤ β) {m n : ℕ} (f : Fin m ↪ Fin n) (q : Ty β n),
    pull f (reduce h q) = (pull f q).map (reduce h)

namespace TypeTower

variable {Λ : Type v} [Preorder Λ] (T : TypeTower.{u} Λ)

/-- **Permutation-total pull**: restriction along every bijection `Fin n ≃ Fin n` is defined
(the whole tuple, re-ordered, is always a visible face).  Knight's tower has it
(`Knight.knightTower_permTotal`: the domain is a visible face of every plan, Lemma 2.4.3 /
`IsPlan.domain_mem`); it is the hypothesis under which initial-segment covering and generic
covering coincide (`Realization.IsCovering.toInitialSegment`). -/
def PermTotal : Prop :=
  ∀ {α : Λ} {n : ℕ} (σ : Fin n ≃ Fin n) (q : T.Ty α n), (T.pull σ.toEmbedding q).isSome

/-- A partial labelling of the injective finite tuples of `M` by stage-`α` types. -/
structure Realization (α : Λ) (M : Type w) where
  /-- The (partial) type of a tuple. -/
  eval : ∀ {n : ℕ}, (Fin n ↪ M) → Option (T.Ty α n)

namespace Realization

variable {T} {α β : Λ} {M : Type w}

/-- Two realizations with the same labels are equal. -/
@[ext]
theorem ext {R R' : T.Realization α M}
    (h : ∀ {n : ℕ} (t : Fin n ↪ M), R.eval t = R'.eval t) : R = R' := by
  cases R with
  | mk eval =>
    cases R' with
    | mk eval' =>
      simp only [Realization.mk.injEq]
      funext n t
      exact h t

/-- **Visible-face consistency**: whenever a tuple has a type and a face is visible in that
type, the face tuple carries the restricted type.  Invisible faces are unconstrained. -/
def IsVisibleFaceConsistent (R : T.Realization α M) : Prop :=
  ∀ ⦃m n : ℕ⦄ (t : Fin n ↪ M) (q : T.Ty α n) (f : Fin m ↪ Fin n) (p : T.Ty α m),
    R.eval t = some q → T.pull f q = some p → R.eval (f.trans t) = some p

/-- **Exact parent consistency**: whenever a tuple has a type, every face tuple carries exactly
the partial pullback — so an invisible face of a labelled tuple is unlabelled.  This is the
Knight-VC notion (`PaperExactModel.IsParentConsistent`). -/
def IsExactParentConsistent (R : T.Realization α M) : Prop :=
  ∀ ⦃m n : ℕ⦄ (t : Fin n ↪ M) (q : T.Ty α n) (f : Fin m ↪ Fin n),
    R.eval t = some q → R.eval (f.trans t) = T.pull f q

theorem IsExactParentConsistent.isVisibleFaceConsistent {R : T.Realization α M}
    (hR : R.IsExactParentConsistent) : R.IsVisibleFaceConsistent :=
  fun _ _ t q f _p hq hp => (hR t q f hq).trans hp

/-- **Covering** (generic): every injective finite tuple is a face of some labelled tuple. -/
def IsCovering (R : T.Realization α M) : Prop :=
  ∀ ⦃n : ℕ⦄ (t : Fin n ↪ M),
    ∃ (m : ℕ) (s : Fin m ↪ M) (f : Fin n ↪ Fin m), f.trans s = t ∧ (R.eval s).isSome

/-- **Initial-segment covering** (Knight, Def. 3.2.1(3); Knight-VC
`PaperExactModel.IsInitialSegmentCovering`): every injective finite tuple is an *initial
segment* of some labelled tuple. -/
def IsInitialSegmentCovering (R : T.Realization α M) : Prop :=
  ∀ ⦃n : ℕ⦄ (t : Fin n ↪ M),
    ∃ (k : ℕ) (s : Fin (n + k) ↪ M), (Fin.castAddEmb k).trans s = t ∧ (R.eval s).isSome

/-- Initial-segment covering is a covering. -/
theorem IsInitialSegmentCovering.isCovering {R : T.Realization α M}
    (hR : R.IsInitialSegmentCovering) : R.IsCovering := by
  intro n t
  obtain ⟨k, s, hst, hs⟩ := hR t
  exact ⟨n + k, s, Fin.castAddEmb k, hst, hs⟩

/-- Under permutation-total pull and visible-face consistency, generic covering is
initial-segment covering: re-order the covering tuple so that the given tuple becomes its
initial segment; the re-ordered tuple is labelled by the (total) pullback along the
permutation.  Exact parent consistency is not needed. -/
theorem IsCovering.toInitialSegment (hT : T.PermTotal) {R : T.Realization α M}
    (hR : R.IsVisibleFaceConsistent) (hc : R.IsCovering) : R.IsInitialSegmentCovering := by
  intro n t
  obtain ⟨m, s, f, hfs, hs⟩ := hc t
  have hnm : n ≤ m := by simpa using Fintype.card_le_of_embedding f
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
  obtain ⟨σ, hσ⟩ := exists_perm_castAdd_eq f
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp hs
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp (hT σ q)
  refine ⟨k, σ.toEmbedding.trans s, ?_, ?_⟩
  · ext i
    simp [← hfs, hσ]
  · rw [hR s q σ.toEmbedding p hq hp]
    rfl

/-- The **reduct** of a realization to a lower stage: truncate every label. -/
def reduct (h : α ≤ β) (R : T.Realization β M) : T.Realization α M where
  eval t := (R.eval t).map (T.reduce h)

@[simp]
theorem reduct_eval (h : α ≤ β) (R : T.Realization β M) {n : ℕ} (t : Fin n ↪ M) :
    (R.reduct h).eval t = (R.eval t).map (T.reduce h) := rfl

theorem reduct_refl (R : T.Realization α M) : R.reduct le_rfl = R := by
  cases R with
  | mk eval =>
    simp only [reduct, Realization.mk.injEq]
    funext n t
    cases eval t <;> simp [T.reduce_refl]

theorem reduct_reduct {γ : Λ} (hαβ : α ≤ β) (hβγ : β ≤ γ) (R : T.Realization γ M) :
    (R.reduct hβγ).reduct hαβ = R.reduct (hαβ.trans hβγ) := by
  cases R with
  | mk eval =>
    simp only [reduct, Realization.mk.injEq]
    funext n t
    cases eval t <;> simp [T.reduce_trans]

/-- Reduction preserves visible-face consistency. -/
theorem IsVisibleFaceConsistent.reduct (h : α ≤ β) {R : T.Realization β M}
    (hR : R.IsVisibleFaceConsistent) : (R.reduct h).IsVisibleFaceConsistent := by
  intro m n t q f p hq hp
  simp only [reduct_eval, Option.map_eq_some_iff] at hq ⊢
  obtain ⟨q', hq', rfl⟩ := hq
  rw [T.pull_reduce, Option.map_eq_some_iff] at hp
  obtain ⟨p', hp', rfl⟩ := hp
  exact ⟨p', hR t q' f p' hq' hp', rfl⟩

/-- Reduction preserves exact parent consistency. -/
theorem IsExactParentConsistent.reduct (h : α ≤ β) {R : T.Realization β M}
    (hR : R.IsExactParentConsistent) : (R.reduct h).IsExactParentConsistent := by
  intro m n t q f hq
  simp only [reduct_eval, Option.map_eq_some_iff] at hq
  obtain ⟨q', hq', rfl⟩ := hq
  rw [reduct_eval, hR t q' f hq', T.pull_reduce]

/-- Reduction preserves covering. -/
theorem IsCovering.reduct (h : α ≤ β) {R : T.Realization β M}
    (hR : R.IsCovering) : (R.reduct h).IsCovering := by
  intro n t
  obtain ⟨m, s, f, hfs, hs⟩ := hR t
  exact ⟨m, s, f, hfs, by simpa using hs⟩

/-- Reduction preserves initial-segment covering (the Knight model axiom, Def. 3.2.1(3)): the same
initial-segment witness, since reduction preserves definedness of labels. -/
theorem IsInitialSegmentCovering.reduct (h : α ≤ β) {R : T.Realization β M}
    (hR : R.IsInitialSegmentCovering) : (R.reduct h).IsInitialSegmentCovering := by
  intro n t
  obtain ⟨k, s, hs, hsome⟩ := hR t
  exact ⟨k, s, hs, by simpa using hsome⟩

/-! ### Dot-notation tests (#99)

The four predicates above take their leading `ℕ` binders strict-implicitly (`⦃m n⦄`) so that
dot-notation projections elaborate (with plain implicit binders Lean eagerly instantiates the
metavariables and the projections fail).  One `example` per predicate, as tests only. -/

section DotNotationTests

example (h : α ≤ β) {R : T.Realization β M} (hR : R.IsVisibleFaceConsistent) :
    (R.reduct h).IsVisibleFaceConsistent := hR.reduct h

example {R : T.Realization α M} (hR : R.IsExactParentConsistent) :
    R.IsVisibleFaceConsistent := hR.isVisibleFaceConsistent

example (h : α ≤ β) {R : T.Realization β M} (hR : R.IsCovering) :
    (R.reduct h).IsCovering := hR.reduct h

example {R : T.Realization α M} (hR : R.IsInitialSegmentCovering) :
    R.IsCovering := hR.isCovering

end DotNotationTests

/-! ### Isomorphisms of realizations

A bijection of carriers is an isomorphism of realizations when it transports labels: the label
of every injective tuple is the label of its image.  This is the generic form of Knight-VC's
`PaperExactModelIso` (`PORTING.md`), and the notion of "model of `S^ω` up to isomorphism" counted
by Prop. 3.3.5 (`Knight.Correspondence`). -/

section Iso

universe w'

variable {N : Type w'} {P : Type*}

/-- `e : M ≃ N` is an **isomorphism** from `R` to `R'`: every injective tuple of `M` and its image
under `e` carry the same label. -/
def IsIso (R : T.Realization α M) (R' : T.Realization α N) (e : M ≃ N) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M), R'.eval (t.trans e.toEmbedding) = R.eval t

/-- The isomorphisms from `R` to `R'` (bijections of carriers transporting labels). -/
def Iso (R : T.Realization α M) (R' : T.Realization α N) : Type (max w w') :=
  {e : M ≃ N // R.IsIso R' e}

theorem IsIso.refl (R : T.Realization α M) : R.IsIso R (Equiv.refl M) := fun t => by
  congr 1

theorem IsIso.symm {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) : R'.IsIso R e.symm := fun t => by
  rw [← h (t.trans e.symm.toEmbedding)]
  congr 1
  ext i
  simp

theorem IsIso.trans {R : T.Realization α M} {R' : T.Realization α N} {R'' : T.Realization α P}
    {e : M ≃ N} {e' : N ≃ P} (h : R.IsIso R' e) (h' : R'.IsIso R'' e') :
    R.IsIso R'' (e.trans e') := fun t => by
  rw [← h t, ← h' (t.trans e.toEmbedding)]
  congr 1

/-- The identity isomorphism. -/
def Iso.refl (R : T.Realization α M) : R.Iso R := ⟨Equiv.refl M, IsIso.refl R⟩

/-- The inverse of an isomorphism. -/
def Iso.symm {R : T.Realization α M} {R' : T.Realization α N} (i : R.Iso R') : R'.Iso R :=
  ⟨i.1.symm, IsIso.symm i.2⟩

/-- Composition of isomorphisms. -/
def Iso.trans {R : T.Realization α M} {R' : T.Realization α N} {R'' : T.Realization α P}
    (i : R.Iso R') (i' : R'.Iso R'') : R.Iso R'' :=
  ⟨i.1.trans i'.1, IsIso.trans i.2 i'.2⟩

variable (T α M) in
/-- **Realizations up to isomorphism**: the ambient equivalence relation "`R` and `R'` are
isomorphic" on the stage-`α` realizations on the carrier `M`. -/
def isoSetoid : Setoid (T.Realization α M) where
  r R R' := Nonempty (R.Iso R')
  iseqv :=
    { refl := fun R => ⟨Iso.refl R⟩
      symm := fun ⟨i⟩ => ⟨i.symm⟩
      trans := fun ⟨i⟩ ⟨i'⟩ => ⟨i.trans i'⟩ }

theorem isoSetoid_r_iff {R R' : T.Realization α M} :
    (isoSetoid T α M).r R R' ↔ Nonempty (R.Iso R') := Iff.rfl

/-! #### Transport along a carrier bijection

`R.map e` is the push-forward of `R` along `e : M ≃ N`: the labelling of `N` in which the image
tuple `t.trans e` carries the label of `t`.  It is the canonical realization on `N` isomorphic to
`R` (`isIso_map`), and it commutes with reduction (`reduct_map`).  This is the generic form of
Knight-VC's identity-carrier re-indexing; it is what lets a prolongation target on any carrier be
moved onto the carrier of the source (`Approximation/Prolongation.lean`). -/

/-- Push a realization forward along a bijection of carriers:
`(R.map e).eval s = R.eval (s ∘ e⁻¹)`. -/
def map (e : M ≃ N) (R : T.Realization α M) : T.Realization α N where
  eval s := R.eval (s.trans e.symm.toEmbedding)

@[simp]
theorem map_eval (e : M ≃ N) (R : T.Realization α M) {n : ℕ} (s : Fin n ↪ N) :
    (R.map e).eval s = R.eval (s.trans e.symm.toEmbedding) := rfl

/-- `e` is an isomorphism from `R` to its push-forward `R.map e`. -/
theorem isIso_map (e : M ≃ N) (R : T.Realization α M) : R.IsIso (R.map e) e := fun t => by
  simp only [map_eval]
  congr 1
  ext i
  simp

/-- The push-forward as an isomorphism `R ≅ R.map e`. -/
def Iso.map (e : M ≃ N) (R : T.Realization α M) : R.Iso (R.map e) := ⟨e, isIso_map e R⟩

/-- The push-forward of `R` along an isomorphism `R ≅ R'` is `R'` itself: `R.map e = R'`.  So an
isomorphism class on a fixed carrier is an orbit of `map` under the carrier's bijections, and a
realization isomorphic to `R` on any carrier is a push-forward of `R`. -/
theorem IsIso.map_eq {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) : R.map e = R' := by
  refine Realization.ext fun s => ?_
  rw [map_eval, ← h (s.trans e.symm.toEmbedding)]
  congr 1
  ext i
  simp

theorem map_symm_map (e : M ≃ N) (R : T.Realization α M) : (R.map e).map e.symm = R :=
  IsIso.map_eq (IsIso.symm (isIso_map e R))

@[simp]
theorem reduct_map (h : α ≤ β) (e : M ≃ N) (R : T.Realization β M) :
    (R.map e).reduct h = (R.reduct h).map e := rfl

/-! #### Isomorphism and reduction

An isomorphism of stage-`β` realizations is an isomorphism of their stage-`α` reducts along the
same bijection (Knight-VC's `PaperExactModelIso.truncTo`). -/

theorem IsIso.reduct (h : α ≤ β) {R : T.Realization β M} {R' : T.Realization β N} {e : M ≃ N}
    (hi : R.IsIso R' e) : (R.reduct h).IsIso (R'.reduct h) e := fun t => by
  simp only [reduct_eval, hi t]

/-- Reduce an isomorphism of stage-`β` realizations to stage `α ≤ β`. -/
def Iso.reduct (h : α ≤ β) {R : T.Realization β M} {R' : T.Realization β N} (i : R.Iso R') :
    (R.reduct h).Iso (R'.reduct h) := ⟨i.1, IsIso.reduct h i.2⟩

/-! #### Transport of the consistency and covering predicates

Each of the four predicates of `Realization` is invariant under isomorphism: the one-directional
transports `IsIso.isVisibleFaceConsistent` etc. and the `iff` forms. -/

/-- Under `h : R.IsIso R' e`, a tuple of `N` pulled back along `e⁻¹` and pushed forward again is
itself; this is the computation behind every transport below. -/
theorem IsIso.eval_trans_symm {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) {n : ℕ} (s : Fin n ↪ N) :
    R.eval (s.trans e.symm.toEmbedding) = R'.eval s :=
  h.symm s

theorem IsIso.isVisibleFaceConsistent {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) (hR : R.IsVisibleFaceConsistent) : R'.IsVisibleFaceConsistent := by
  intro m n s q f p hq hp
  have hs : R.eval (s.trans e.symm.toEmbedding) = some q := by rw [h.eval_trans_symm, hq]
  have := hR (s.trans e.symm.toEmbedding) q f p hs hp
  rw [← h.eval_trans_symm]
  convert this using 2
  ext i
  simp

theorem IsIso.isVisibleFaceConsistent_iff {R : T.Realization α M} {R' : T.Realization α N}
    {e : M ≃ N} (h : R.IsIso R' e) :
    R.IsVisibleFaceConsistent ↔ R'.IsVisibleFaceConsistent :=
  ⟨h.isVisibleFaceConsistent, IsIso.isVisibleFaceConsistent (IsIso.symm h)⟩

theorem IsIso.isExactParentConsistent {R : T.Realization α M} {R' : T.Realization α N}
    {e : M ≃ N} (h : R.IsIso R' e) (hR : R.IsExactParentConsistent) :
    R'.IsExactParentConsistent := by
  intro m n s q f hq
  have hs : R.eval (s.trans e.symm.toEmbedding) = some q := by rw [h.eval_trans_symm, hq]
  have := hR (s.trans e.symm.toEmbedding) q f hs
  rw [← h.eval_trans_symm]
  convert this using 2
  ext i
  simp

theorem IsIso.isExactParentConsistent_iff {R : T.Realization α M} {R' : T.Realization α N}
    {e : M ≃ N} (h : R.IsIso R' e) :
    R.IsExactParentConsistent ↔ R'.IsExactParentConsistent :=
  ⟨h.isExactParentConsistent, IsIso.isExactParentConsistent (IsIso.symm h)⟩

theorem IsIso.isCovering {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) (hR : R.IsCovering) : R'.IsCovering := by
  intro n s
  obtain ⟨m, u, f, hfu, hu⟩ := hR (s.trans e.symm.toEmbedding)
  refine ⟨m, u.trans e.toEmbedding, f, ?_, by rwa [h u]⟩
  ext i
  have := congrArg (fun v : Fin n ↪ M => e (v i)) hfu
  simpa using this

theorem IsIso.isCovering_iff {R : T.Realization α M} {R' : T.Realization α N} {e : M ≃ N}
    (h : R.IsIso R' e) : R.IsCovering ↔ R'.IsCovering :=
  ⟨h.isCovering, IsIso.isCovering (IsIso.symm h)⟩

theorem IsIso.isInitialSegmentCovering {R : T.Realization α M} {R' : T.Realization α N}
    {e : M ≃ N} (h : R.IsIso R' e) (hR : R.IsInitialSegmentCovering) :
    R'.IsInitialSegmentCovering := by
  intro n s
  obtain ⟨k, u, hu, hsome⟩ := hR (s.trans e.symm.toEmbedding)
  refine ⟨k, u.trans e.toEmbedding, ?_, by rwa [h u]⟩
  ext i
  have := congrArg (fun v : Fin n ↪ M => e (v i)) hu
  simpa using this

theorem IsIso.isInitialSegmentCovering_iff {R : T.Realization α M} {R' : T.Realization α N}
    {e : M ≃ N} (h : R.IsIso R' e) :
    R.IsInitialSegmentCovering ↔ R'.IsInitialSegmentCovering :=
  ⟨h.isInitialSegmentCovering, IsIso.isInitialSegmentCovering (IsIso.symm h)⟩

end Iso

end Realization

end TypeTower

end VaughtConjecture

end

end _Consolidated_001

-- Source: VaughtConjecture.Approximation.Prolongation
section _Consolidated_002

/-! # Prolongation up to isomorphism

The public, isomorphism-invariant **prolongation** predicate on realizations of a type tower
(issue #29; TERMINOLOGY: *prolongation*, never "expansion" except when quoting Knight).

Knight's Def. 5.1.1 says that a model `N` of `S^β` is an *expansion* of a model `M` of `S^α`
(`α < β`) when `M = S ι_{α,β} ∘ N` — literally, on the same carrier.  Counting arguments only
ever use this up to isomorphism of the source (Knight-VC's `PaperExactModelExpandsTo`:
"some model at `β` whose truncation is isomorphic to `M`"), and that is the notion fixed here:

* `Realization.ProlongsTo R hβ` — some stage-`β` realization (on some carrier) reduces, up to
  isomorphism, to `R`;
* `Realization.ProlongsToOn R hβ` — the literal Def. 5.1.1 shape: some stage-`β` realization on
  the *same carrier* reduces *exactly* to `R`.  The two are equivalent
  (`prolongsTo_iff_prolongsToOn`): a target on any carrier is pushed forward along the
  isomorphism onto the carrier of `R` (`Realization.map`, `IsIso.map_eq`);
* `Realization.NoProlongationTo R hβ` — the negation (Knight-VC's `NoExpansionTo`; its instance
  at `β = α + ω` is Knight-VC's `FailsAtAlphaOmega`);
* `Realization.ProlongsToIn C R hβ` — prolongation **within a target class** `C` (a predicate on
  realizations at every stage and carrier, e.g. "is a model", Def. 3.2.1): the target is
  required to satisfy `C`.  `ProlongsTo` is the case `C := ⊤` (`prolongsToIn_true_iff`), and
  Knight's Def. 5.1.1 is literally `ProlongsToOnIn IsModel`.

The generic predicates carry no model axioms (those are Knight-specific and enter through `C`);
the acceptance property of #29 is **isomorphism invariance** (`IsIso.prolongsTo_iff`,
`Iso.prolongsTo_iff`, and the lift to the isomorphism classes `ProlongsToClass`), together with
downward monotonicity in the target stage (`ProlongsTo.mono`) and reflexivity (`ProlongsTo.refl`).

**Two levels (deliberate).**
1. *Raw / structural prolongation* `ProlongsTo`: isomorphism-invariant and downward monotone in
   the target stage **structurally** (`ProlongsTo.mono`, by `reduct_reduct`) — no model axioms.
2. *Certified model prolongation* `ProlongsToIn C` with `C := IsModel`: the rank-relevant
   notion (histories, `stopRank`, #70/#30) must prolong through **actual models**.  Its downward
   monotonicity `ProlongsToIn.mono` is *not* inherited from level 1: it needs the target class
   to be closed under reduction (`hC`).  For Knight that closure is the strict model-reduction
   theorem `KnightRealization.IsModel.reduct` (#101, `Knight/ReductModel.lean`): full modelhood,
   including the `⊥`-pattern clause, is preserved by `reduct` for arbitrary models, so
   `ProlongsToIn IsModel` is downward closed as a theorem (Knight façade), not via a
   `ProlongationStep` receipt or a coherent history.  Had (a)(ii) been construction-specific,
   downward closure would have had to come from a receipt; that fallback is no longer needed.

**Universes.**  The target carrier is quantified over `Type w`, the universe of the source
carrier `M`, so `ProlongsTo` has no universe parameter beyond those of `R` and isomorphism
invariance needs no `ULift`.  Nothing is lost: a target on a carrier of any universe `w'` is
isomorphic (through its reduct) to `R`, hence is a push-forward of a realization on `M`, and
`ProlongsTo.of_reduct_iso` accepts such a target directly.  (The target-class variant
`ProlongsToIn C` takes `C` on carriers of universe `w` only, and its invariance is stated for
sources in that universe.)

**Non-goals.**  No uniqueness of prolongations (Knight's Lemma 5.5.2 is *avoided*, CONCORDANCE
§5); no construction of prolongations (the construction datum `ProlongationStep` is #51/#30);
no coherent histories (`∀ β, ProlongsTo` is *not* a history — TERMINOLOGY, banned
identification 4).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

universe u v w w'

namespace TypeTower.Realization

variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {α β γ : Λ} {M : Type w}

/-! ### The predicates -/

/-- `R` **prolongs to stage `β`**: some stage-`β` realization (on some carrier in the universe of
`M`) reduces, up to isomorphism, to `R`.  The public, isomorphism-invariant form of Knight's
Def. 5.1.1 (Knight-VC `PaperExactModelExpandsTo`, without the model axioms, which enter through
`ProlongsToIn`). -/
def ProlongsTo (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ∃ (N : Type w) (R' : T.Realization β N), Nonempty ((R'.reduct hβ).Iso R)

/-- `R` **prolongs to stage `β` on its own carrier**: some stage-`β` realization on `M` reduces
*exactly* to `R` — the literal shape of Knight's Def. 5.1.1 (`M = S ι_{α,β} ∘ N`). -/
def ProlongsToOn (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ∃ R' : T.Realization β M, R'.reduct hβ = R

/-- `R` has **no prolongation** to stage `β` (Knight-VC `NoExpansionTo`; at `β = α + ω` this is
Knight-VC's `FailsAtAlphaOmega`, the paper's no-expansion failure of §5.5 / §11.1). -/
def NoProlongationTo (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ¬ R.ProlongsTo hβ

/-! ### Entry points: any carrier, any universe -/

/-- A stage-`β` realization on a carrier `N` of *any* universe whose reduct is isomorphic to `R`
witnesses `ProlongsTo`: push it forward along the isomorphism onto `M`. -/
theorem ProlongsTo.of_reduct_iso {N : Type w'} (R : T.Realization α M) (hβ : α ≤ β)
    (R' : T.Realization β N) (i : (R'.reduct hβ).Iso R) : R.ProlongsTo hβ :=
  ⟨M, R'.map i.1, ⟨by rw [reduct_map, IsIso.map_eq i.2]; exact Iso.refl R⟩⟩

/-- Every realization at stage `β` prolongs its own reduct (the witness is the realization
itself). -/
theorem prolongsTo_reduct {N : Type w'} (hβ : α ≤ β) (R' : T.Realization β N) :
    (R'.reduct hβ).ProlongsTo hβ :=
  ProlongsTo.of_reduct_iso _ hβ R' (Iso.refl _)

theorem ProlongsToOn.prolongsTo {R : T.Realization α M} {hβ : α ≤ β} (h : R.ProlongsToOn hβ) :
    R.ProlongsTo hβ := by
  obtain ⟨R', rfl⟩ := h
  exact prolongsTo_reduct hβ R'

theorem ProlongsTo.prolongsToOn {R : T.Realization α M} {hβ : α ≤ β} (h : R.ProlongsTo hβ) :
    R.ProlongsToOn hβ := by
  obtain ⟨N, R', ⟨i⟩⟩ := h
  exact ⟨R'.map i.1, by rw [reduct_map, IsIso.map_eq i.2]⟩

/-- Prolongation up to isomorphism on any carrier is the same as literal prolongation on the
carrier of the source: the target is pushed forward along the isomorphism.  (So the universe
choice in `ProlongsTo` is immaterial, and Knight's literal Def. 5.1.1 shape is available
whenever the up-to-isomorphism one is.) -/
theorem prolongsTo_iff_prolongsToOn (R : T.Realization α M) (hβ : α ≤ β) :
    R.ProlongsTo hβ ↔ R.ProlongsToOn hβ :=
  ⟨ProlongsTo.prolongsToOn, ProlongsToOn.prolongsTo⟩

/-! ### Isomorphism invariance (the acceptance property of #29) -/

theorem ProlongsTo.of_isIso {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    {e : M ≃ N} (hi : R.IsIso R₂ e) {hβ : α ≤ β} (h : R.ProlongsTo hβ) : R₂.ProlongsTo hβ := by
  obtain ⟨K, R', ⟨i⟩⟩ := h
  exact ProlongsTo.of_reduct_iso R₂ hβ R' (i.trans ⟨e, hi⟩)

/-- **Isomorphism invariance** of prolongation (Knight-VC `paperExactModelExpandsTo_iff_of_iso`,
generalised to any tower, any carriers, any universes). -/
theorem IsIso.prolongsTo_iff {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    {e : M ≃ N} (hi : R.IsIso R₂ e) (hβ : α ≤ β) : R.ProlongsTo hβ ↔ R₂.ProlongsTo hβ :=
  ⟨ProlongsTo.of_isIso hi, ProlongsTo.of_isIso (IsIso.symm hi)⟩

theorem Iso.prolongsTo_iff {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    (i : R.Iso R₂) (hβ : α ≤ β) : R.ProlongsTo hβ ↔ R₂.ProlongsTo hβ :=
  IsIso.prolongsTo_iff i.2 hβ

theorem prolongsTo_iff_of_iso {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    (h : Nonempty (R.Iso R₂)) (hβ : α ≤ β) : R.ProlongsTo hβ ↔ R₂.ProlongsTo hβ :=
  h.elim fun i => i.prolongsTo_iff hβ

theorem IsIso.noProlongationTo_iff {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    {e : M ≃ N} (hi : R.IsIso R₂ e) (hβ : α ≤ β) :
    R.NoProlongationTo hβ ↔ R₂.NoProlongationTo hβ :=
  not_congr (IsIso.prolongsTo_iff hi hβ)

theorem Iso.noProlongationTo_iff {N : Type w'} {R : T.Realization α M} {R₂ : T.Realization α N}
    (i : R.Iso R₂) (hβ : α ≤ β) : R.NoProlongationTo hβ ↔ R₂.NoProlongationTo hβ :=
  not_congr (i.prolongsTo_iff hβ)

theorem noProlongationTo_iff_of_iso {N : Type w'} {R : T.Realization α M}
    {R₂ : T.Realization α N} (h : Nonempty (R.Iso R₂)) (hβ : α ≤ β) :
    R.NoProlongationTo hβ ↔ R₂.NoProlongationTo hβ :=
  not_congr (prolongsTo_iff_of_iso h hβ)

/-! ### Reflexivity and downward monotonicity in the target stage -/

/-- Every realization prolongs to its own stage (`reduct_refl`). -/
theorem ProlongsTo.refl (R : T.Realization α M) : R.ProlongsTo le_rfl :=
  ProlongsToOn.prolongsTo ⟨R, reduct_refl R⟩

/-- Prolongability is **downward closed** in the target stage: a prolongation to `γ` reduces to
a prolongation to every `β` with `α ≤ β ≤ γ` (`reduct_reduct`).  This is what makes a first
failed stage meaningful (Knight-VC `noExpansionTo_of_isPaperExactExpansion`). -/
theorem ProlongsTo.mono {R : T.Realization α M} {hβ : α ≤ β} (hβγ : β ≤ γ)
    (h : R.ProlongsTo (hβ.trans hβγ)) : R.ProlongsTo hβ := by
  obtain ⟨N, R', ⟨i⟩⟩ := h
  exact ProlongsTo.of_reduct_iso R hβ (R'.reduct hβγ) (by rw [reduct_reduct]; exact i)

/-- `ProlongsTo.mono` for arbitrary proofs of the two inequalities (proof irrelevance identifies
`hγ` with `hβ.trans hβγ`). -/
theorem ProlongsTo.mono' {R : T.Realization α M} {hβ : α ≤ β} {hγ : α ≤ γ} (hβγ : β ≤ γ)
    (h : R.ProlongsTo hγ) : R.ProlongsTo hβ :=
  ProlongsTo.mono hβγ h

/-- Failure of prolongation is **upward closed** in the target stage. -/
theorem NoProlongationTo.mono {R : T.Realization α M} {hβ : α ≤ β} (hβγ : β ≤ γ)
    (h : R.NoProlongationTo hβ) : R.NoProlongationTo (hβ.trans hβγ) :=
  fun h' => h (h'.mono hβγ)

/-- A prolongation target prolongs to every intermediate stage: if `R'` at stage `γ` witnesses a
prolongation of `R`, then `R'.reduct hβγ` at stage `β` does too. -/
theorem ProlongsTo.of_reduct_iso_reduct {N : Type w'} (R : T.Realization α M) {hβ : α ≤ β}
    (hβγ : β ≤ γ) (R' : T.Realization γ N) (i : (R'.reduct (hβ.trans hβγ)).Iso R) :
    R.ProlongsTo hβ :=
  ProlongsTo.mono hβγ (ProlongsTo.of_reduct_iso R _ R' i)

/-! ### The isomorphism-class lift

`ProlongsTo` descends to the isomorphism classes of stage-`α` realizations on `M`
(`Realization.isoSetoid`), so that a stopping rank (#70) can be defined on classes. -/

/-- Prolongability of an **isomorphism class** of realizations (well defined by
`Iso.prolongsTo_iff`). -/
def ProlongsToClass (hβ : α ≤ β) (q : Quotient (isoSetoid T α M)) : Prop :=
  Quotient.lift (fun R : T.Realization α M => R.ProlongsTo hβ)
    (fun _ _ h => propext (prolongsTo_iff_of_iso h hβ)) q

@[simp]
theorem prolongsToClass_mk (hβ : α ≤ β) (R : T.Realization α M) :
    ProlongsToClass hβ (Quotient.mk (isoSetoid T α M) R) ↔ R.ProlongsTo hβ := Iff.rfl

theorem ProlongsToClass.mono {hβ : α ≤ β} (hβγ : β ≤ γ) {q : Quotient (isoSetoid T α M)}
    (h : ProlongsToClass (hβ.trans hβγ) q) : ProlongsToClass hβ q := by
  induction q using Quotient.inductionOn with
  | h R => exact ProlongsTo.mono hβγ h

theorem ProlongsToClass.refl (q : Quotient (isoSetoid T α M)) : ProlongsToClass le_rfl q := by
  induction q using Quotient.inductionOn with
  | h R => exact ProlongsTo.refl R

/-! ### Prolongation within a target class

A *target class* is a predicate on realizations at every stage and on every carrier of the
universe of `M` (for Knight: "is a model of `S^β`", Def. 3.2.1).  `ProlongsToIn C` requires
the prolongation target to lie in `C`; it is invariant under isomorphism of the source without
any hypothesis on `C`, is downward monotone when `C` is closed under reduction, and coincides
with the carrier-fixed literal form when `C` is closed under push-forward along bijections. -/

section TargetClass

variable (C : ∀ {δ : Λ} {N : Type w}, T.Realization δ N → Prop)

/-- `R` prolongs to stage `β` **within the target class `C`**: some stage-`β` realization in `C`
reduces, up to isomorphism, to `R`.  With `C := IsModel` this is Knight-VC's
`PaperExactModelExpandsTo` (Knight's Def. 5.1.1 up to isomorphism of the source). -/
def ProlongsToIn (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ∃ (N : Type w) (R' : T.Realization β N), C R' ∧ Nonempty ((R'.reduct hβ).Iso R)

/-- `R` prolongs to stage `β` within `C` **on its own carrier**: Knight's Def. 5.1.1 verbatim
when `C := IsModel`. -/
def ProlongsToOnIn (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ∃ R' : T.Realization β M, C R' ∧ R'.reduct hβ = R

/-- No prolongation within `C` (Knight-VC `NoExpansionTo` / `FailsAtAlphaOmega` with the model
axioms, for `C := IsModel`). -/
def NoProlongationToIn (R : T.Realization α M) (hβ : α ≤ β) : Prop :=
  ¬ R.ProlongsToIn C hβ

variable {C}

theorem ProlongsToIn.prolongsTo {R : T.Realization α M} {hβ : α ≤ β} (h : R.ProlongsToIn C hβ) :
    R.ProlongsTo hβ := by
  obtain ⟨N, R', -, hi⟩ := h
  exact ⟨N, R', hi⟩

theorem NoProlongationTo.noProlongationToIn {R : T.Realization α M} {hβ : α ≤ β}
    (h : R.NoProlongationTo hβ) : R.NoProlongationToIn C hβ :=
  fun h' => h h'.prolongsTo

theorem ProlongsToOnIn.prolongsToIn {R : T.Realization α M} {hβ : α ≤ β}
    (h : R.ProlongsToOnIn C hβ) : R.ProlongsToIn C hβ := by
  obtain ⟨R', hC, rfl⟩ := h
  exact ⟨M, R', hC, ⟨Iso.refl _⟩⟩

/-- Within the trivial target class, prolongation is plain prolongation. -/
theorem prolongsToIn_true_iff (R : T.Realization α M) (hβ : α ≤ β) :
    R.ProlongsToIn (fun _ => True) hβ ↔ R.ProlongsTo hβ :=
  ⟨ProlongsToIn.prolongsTo, fun ⟨N, R', hi⟩ => ⟨N, R', trivial, hi⟩⟩

/-- A target in `C` (on any carrier of universe `w`) whose reduct is isomorphic to `R`. -/
theorem ProlongsToIn.of_reduct_iso {N : Type w} (R : T.Realization α M) (hβ : α ≤ β)
    (R' : T.Realization β N) (hC : C R') (i : (R'.reduct hβ).Iso R) : R.ProlongsToIn C hβ :=
  ⟨N, R', hC, ⟨i⟩⟩

theorem ProlongsToIn.of_isIso {N : Type w} {R : T.Realization α M} {R₂ : T.Realization α N}
    {e : M ≃ N} (hi : R.IsIso R₂ e) {hβ : α ≤ β} (h : R.ProlongsToIn C hβ) :
    R₂.ProlongsToIn C hβ := by
  obtain ⟨K, R', hC, ⟨i⟩⟩ := h
  exact ⟨K, R', hC, ⟨i.trans ⟨e, hi⟩⟩⟩

/-- **Isomorphism invariance** of prolongation within a target class — no hypothesis on `C`. -/
theorem IsIso.prolongsToIn_iff {N : Type w} {R : T.Realization α M} {R₂ : T.Realization α N}
    {e : M ≃ N} (hi : R.IsIso R₂ e) (hβ : α ≤ β) :
    R.ProlongsToIn C hβ ↔ R₂.ProlongsToIn C hβ :=
  ⟨ProlongsToIn.of_isIso hi, ProlongsToIn.of_isIso (IsIso.symm hi)⟩

theorem Iso.prolongsToIn_iff {N : Type w} {R : T.Realization α M} {R₂ : T.Realization α N}
    (i : R.Iso R₂) (hβ : α ≤ β) : R.ProlongsToIn C hβ ↔ R₂.ProlongsToIn C hβ :=
  IsIso.prolongsToIn_iff i.2 hβ

theorem prolongsToIn_iff_of_iso {N : Type w} {R : T.Realization α M} {R₂ : T.Realization α N}
    (h : Nonempty (R.Iso R₂)) (hβ : α ≤ β) : R.ProlongsToIn C hβ ↔ R₂.ProlongsToIn C hβ :=
  h.elim fun i => i.prolongsToIn_iff hβ

theorem Iso.noProlongationToIn_iff {N : Type w} {R : T.Realization α M}
    {R₂ : T.Realization α N} (i : R.Iso R₂) (hβ : α ≤ β) :
    R.NoProlongationToIn C hβ ↔ R₂.NoProlongationToIn C hβ :=
  not_congr (i.prolongsToIn_iff hβ)

/-- If `C` is closed under push-forward along bijections of carriers, prolongation within `C` up
to isomorphism is literal prolongation within `C` on the carrier of the source. -/
theorem ProlongsToIn.prolongsToOnIn
    (hC : ∀ {δ : Λ} {N N' : Type w} (e : N ≃ N') (R' : T.Realization δ N), C R' → C (R'.map e))
    {R : T.Realization α M} {hβ : α ≤ β} (h : R.ProlongsToIn C hβ) : R.ProlongsToOnIn C hβ := by
  obtain ⟨N, R', hR', ⟨i⟩⟩ := h
  exact ⟨R'.map i.1, hC i.1 R' hR', by rw [reduct_map, IsIso.map_eq i.2]⟩

theorem prolongsToIn_iff_prolongsToOnIn
    (hC : ∀ {δ : Λ} {N N' : Type w} (e : N ≃ N') (R' : T.Realization δ N), C R' → C (R'.map e))
    (R : T.Realization α M) (hβ : α ≤ β) : R.ProlongsToIn C hβ ↔ R.ProlongsToOnIn C hβ :=
  ⟨ProlongsToIn.prolongsToOnIn hC, ProlongsToOnIn.prolongsToIn⟩

/-- A realization in `C` prolongs to its own stage within `C`. -/
theorem ProlongsToIn.refl {R : T.Realization α M} (hR : C R) : R.ProlongsToIn C le_rfl :=
  ProlongsToOnIn.prolongsToIn ⟨R, hR, reduct_refl R⟩

/-- If `C` is closed under reduction, prolongation within `C` is **downward closed** in the target
stage. -/
theorem ProlongsToIn.mono
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization α M} {hβ : α ≤ β} (hβγ : β ≤ γ) (h : R.ProlongsToIn C (hβ.trans hβγ)) :
    R.ProlongsToIn C hβ := by
  obtain ⟨N, R', hR', ⟨i⟩⟩ := h
  exact ⟨N, R'.reduct hβγ, hC hβγ R' hR', ⟨by rw [reduct_reduct]; exact i⟩⟩

theorem NoProlongationToIn.mono
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization α M} {hβ : α ≤ β} (hβγ : β ≤ γ) (h : R.NoProlongationToIn C hβ) :
    R.NoProlongationToIn C (hβ.trans hβγ) :=
  fun h' => h (ProlongsToIn.mono hC hβγ h')

variable (C) in
/-- Prolongability within `C` of an isomorphism class of realizations. -/
def ProlongsToClassIn (hβ : α ≤ β) (q : Quotient (isoSetoid T α M)) : Prop :=
  Quotient.lift (fun R : T.Realization α M => R.ProlongsToIn C hβ)
    (fun _ _ h => propext (prolongsToIn_iff_of_iso h hβ)) q

@[simp]
theorem prolongsToClassIn_mk (hβ : α ≤ β) (R : T.Realization α M) :
    ProlongsToClassIn C hβ (Quotient.mk (isoSetoid T α M) R) ↔ R.ProlongsToIn C hβ := Iff.rfl

end TargetClass

end TypeTower.Realization

end VaughtConjecture

end

end _Consolidated_002

-- Source: VaughtConjecture.Approximation.Rank
section _Consolidated_003

/-! # Intrinsic prolongability through blocks and the stopping rank

The **intrinsic, isomorphism-invariant stopping rank** of a realization (issue #70; TERMINOLOGY:
*stopping index* / *stopping rank*), defined from the certified prolongation predicate
`Realization.ProlongsToIn C` of `Approximation/Prolongation.lean` along a **supplied stage
schedule** — never from a selected coherent history (DESIGN §3, EXPERIMENTS A2/B1; banned
identification 4).

**Schedule.**  The generic layer does not know Knight's canonical block levels
`blockLevel ξ = ω + ω·ξ` (DESIGN §2: `Approximation/` imports `TypeTower/` only).  A schedule is
just a monotone map `sched : Ordinal → Λ` from ordinals into the stages: `sched ξ` is the
*terminal level* of block `ξ` (the last level reached by a realization that gets through blocks
`< ξ`), and `sched (ξ + 1)` is the *failed target* of block `ξ`.  Monotonicity is exactly what
the theorems consume (`sched 0 ≤ sched (ξ + 1)` to state the predicate, `sched (η + 1) ≤
sched (ξ + 1)` for downward closure); strictness plays no role here (it matters for totality and
cofinality, which are #30/#31's business).  No schedule structure or class is introduced.

**Sources** live at the base stage `sched 0` (Knight: models of `S^ω`, `blockLevel 0 = ω`);
this keeps every statement free of "`ξ₀ ≤ ξ`" bookkeeping.

**Endpoint convention** (pinned by `prolongsThroughBlock_zero_iff`): `ProlongsThroughBlock C
sched hmono R ξ` says that `R` prolongs, within `C`, to the failed target `sched (ξ + 1)` of
block `ξ` — so "through block `0`" means from `sched 0` to `sched 1` (Knight-VC's
`FailsAtAlphaOmega` at `α = ω` is `¬ ProlongsThroughBlock … 0`), and the *terminal level* of
a realization of rank `ξ` is `sched ξ`, not `sched (ξ + 1)`.

**Rank.**  `stopRank C sched hmono R := sInf {ξ | ¬ ProlongsThroughBlock C sched hmono R ξ}`.
This is a total function because `sInf ∅ = 0` on ordinals — so **`stopRank` is a genuine first
failure only when a failure exists**, which is the explicit predicate `HasFailure` (`∃ ξ, ¬
ProlongsThroughBlock … R ξ`, isomorphism-invariant).  Every "fails at `stopRank`" / "first
failure" lemma takes `HasFailure` as a hypothesis (`stopRank_mem`,
`prolongsThroughBlock_iff_lt_stopRank`, `stopRank_eq_zero_iff`).  `HasFailure` is
**termination** (existence of a failure), not the counting kernel's totality: the kernel
(`Spectrum/RankCount.lean`) needs the stronger `stopRank R < ω₁`.  Both are theorems of the
history / linked-stop layer (#30/#31), not assumed here.
Isomorphism invariance (`IsIso.stopRank_eq`, the class lift `stopRankClass`) and downward closure
(`ProlongsThroughBlock.mono`, under reduct-closure of `C`) are unconditional.

**Acceptance (#70):** `stopRank` is a function of the isomorphism class (`stopRankClass`), and
`ProlongsThroughBlock` is downward closed; this module imports no Knight module.  The Knight
façade is `Knight/Rank.lean` (`sched := blockStage`, `C := IsModel`, reduct-closure by
`IsModel.reduct`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

universe u v w o

namespace TypeTower.Realization

variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {M : Type w}
variable (C : ∀ {δ : Λ} {N : Type w}, T.Realization δ N → Prop)
variable (sched : Ordinal.{o} → Λ) (hmono : Monotone sched)

/-! ### Prolongation through a block -/

/-- `R` (at the base stage `sched 0`) **prolongs through block `ξ`**: it prolongs, within the
target class `C`, to the failed target `sched (ξ + 1)` of block `ξ` (whose terminal level is
`sched ξ`).  Defined intrinsically from `ProlongsToIn`, never from a selected history. -/
def ProlongsThroughBlock (R : T.Realization (sched 0) M) (ξ : Ordinal.{o}) : Prop :=
  R.ProlongsToIn C (hmono (zero_le : 0 ≤ ξ + 1))

variable {C sched hmono}

/-- Unfolding lemma, for an arbitrary proof of `sched 0 ≤ sched (ξ + 1)`. -/
theorem prolongsThroughBlock_iff (R : T.Realization (sched 0) M) (ξ : Ordinal.{o})
    (h : sched 0 ≤ sched (ξ + 1)) :
    ProlongsThroughBlock C sched hmono R ξ ↔ R.ProlongsToIn C h := Iff.rfl

/-- **Endpoint sanity lemma**: through block `0` means from the terminal level `sched 0` to the
failed target `sched 1`. -/
theorem prolongsThroughBlock_zero_iff (R : T.Realization (sched 0) M) :
    ProlongsThroughBlock C sched hmono R 0 ↔
      R.ProlongsToIn C (hmono (zero_le : (0 : Ordinal.{o}) ≤ 1)) := by
  have key : ∀ (ξ : Ordinal.{o}), ξ = 1 →
      (R.ProlongsToIn C (hmono (zero_le : 0 ≤ ξ)) ↔
        R.ProlongsToIn C (hmono (zero_le : (0 : Ordinal.{o}) ≤ 1))) := by
    rintro ξ rfl
    exact Iff.rfl
  exact key (0 + 1) (zero_add 1)

/-- Failure at block `0` is failure of certified prolongation from `sched 0` to `sched 1`
(Knight-VC's `FailsAtAlphaOmega` at the base stage). -/
theorem not_prolongsThroughBlock_zero_iff (R : T.Realization (sched 0) M) :
    ¬ ProlongsThroughBlock C sched hmono R 0 ↔
      R.NoProlongationToIn C (hmono (zero_le : (0 : Ordinal.{o}) ≤ 1)) :=
  not_congr (prolongsThroughBlock_zero_iff R)

/-- **Downward closure**: if `C` is closed under reduction, prolonging through block `ξ` gives
prolonging through every block `η ≤ ξ` (`ProlongsToIn.mono`). -/
theorem ProlongsThroughBlock.mono
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization (sched 0) M} {ξ η : Ordinal.{o}} (hηξ : η ≤ ξ)
    (h : ProlongsThroughBlock C sched hmono R ξ) : ProlongsThroughBlock C sched hmono R η :=
  ProlongsToIn.mono hC (hmono (add_le_add hηξ le_rfl)) h

/-- Failure is upward closed under reduct-closure of `C`. -/
theorem not_prolongsThroughBlock_of_le
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization (sched 0) M} {ξ η : Ordinal.{o}} (hηξ : η ≤ ξ)
    (h : ¬ ProlongsThroughBlock C sched hmono R η) : ¬ ProlongsThroughBlock C sched hmono R ξ :=
  fun h' => h (h'.mono hC hηξ)

/-! ### Isomorphism invariance -/

theorem IsIso.prolongsThroughBlock_iff {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) (ξ : Ordinal.{o}) :
    ProlongsThroughBlock C sched hmono R ξ ↔ ProlongsThroughBlock C sched hmono R₂ ξ :=
  IsIso.prolongsToIn_iff hi _

theorem Iso.prolongsThroughBlock_iff {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} (i : R.Iso R₂) (ξ : Ordinal.{o}) :
    ProlongsThroughBlock C sched hmono R ξ ↔ ProlongsThroughBlock C sched hmono R₂ ξ :=
  IsIso.prolongsThroughBlock_iff i.2 ξ

theorem prolongsThroughBlock_iff_of_iso {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} (h : Nonempty (R.Iso R₂)) (ξ : Ordinal.{o}) :
    ProlongsThroughBlock C sched hmono R ξ ↔ ProlongsThroughBlock C sched hmono R₂ ξ :=
  h.elim fun i => i.prolongsThroughBlock_iff ξ

variable (C sched hmono) in
/-- Prolongation through block `ξ` of an **isomorphism class of base-stage realizations with
`C`-certified prolongation targets** (the lift of the certified `ProlongsToClassIn C`, not of
raw `ProlongsToClass`).  The class `C` constrains the *target*, not the source: the quotient
ranges over all base-stage realizations. -/
def ProlongsThroughBlockClass (q : Quotient (isoSetoid T (sched 0) M)) (ξ : Ordinal.{o}) :
    Prop :=
  ProlongsToClassIn C (hmono (zero_le : 0 ≤ ξ + 1)) q

@[simp]
theorem prolongsThroughBlockClass_mk (R : T.Realization (sched 0) M) (ξ : Ordinal.{o}) :
    ProlongsThroughBlockClass C sched hmono (Quotient.mk (isoSetoid T (sched 0) M) R) ξ ↔
      ProlongsThroughBlock C sched hmono R ξ := Iff.rfl

theorem ProlongsThroughBlockClass.mono
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {q : Quotient (isoSetoid T (sched 0) M)} {ξ η : Ordinal.{o}} (hηξ : η ≤ ξ)
    (h : ProlongsThroughBlockClass C sched hmono q ξ) :
    ProlongsThroughBlockClass C sched hmono q η := by
  induction q using Quotient.inductionOn with
  | h R =>
    rw [prolongsThroughBlockClass_mk] at h ⊢
    exact h.mono hC hηξ

/-! ### The stopping rank -/

variable (C sched hmono) in
/-- `R` **has a failure** (termination): some block is not prolonged through.  This is the
hypothesis under which `stopRank` is a genuine first failure.  It is *not* the counting
kernel's totality — that is the stronger `stopRank R < ω₁`; both are theorems of the history /
linked-stop layer (#30/#31), not assumed here. -/
def HasFailure (R : T.Realization (sched 0) M) : Prop :=
  ∃ ξ : Ordinal.{o}, ¬ ProlongsThroughBlock C sched hmono R ξ

variable (C sched hmono) in
/-- The **stopping rank** (stopping index) of `R`: the least block it does not prolong through,
`sInf {ξ | ¬ ProlongsThroughBlock C sched hmono R ξ}`.  Intrinsic (no selected history) and
isomorphism-invariant (`IsIso.stopRank_eq`, `stopRankClass`).

**Caveat.**  `sInf ∅ = 0` on ordinals, so a realization with no failure at all
(`¬ HasFailure`) gets rank `0`; only under `HasFailure` is `stopRank` the first failed block
(`stopRank_mem`, `prolongsThroughBlock_iff_lt_stopRank`).  The terminal level of a realization
of rank `ξ` is `sched ξ`; its failed target is `sched (ξ + 1)`. -/
noncomputable def stopRank (R : T.Realization (sched 0) M) : Ordinal.{o} :=
  sInf {ξ : Ordinal.{o} | ¬ ProlongsThroughBlock C sched hmono R ξ}

theorem stopRank_le_of_not {R : T.Realization (sched 0) M} {ξ : Ordinal.{o}}
    (h : ¬ ProlongsThroughBlock C sched hmono R ξ) : stopRank C sched hmono R ≤ ξ :=
  csInf_le' h

/-- Under `HasFailure`, `R` fails at its stopping rank. -/
theorem stopRank_mem {R : T.Realization (sched 0) M} (h : HasFailure C sched hmono R) :
    ¬ ProlongsThroughBlock C sched hmono R (stopRank C sched hmono R) :=
  csInf_mem (show {ξ : Ordinal.{o} | ¬ ProlongsThroughBlock C sched hmono R ξ}.Nonempty from h)

/-- Every block strictly below the stopping rank is prolonged through.  (This needs neither
downward closure nor `HasFailure`: it is `ξ < sInf S → ξ ∉ S`; when `¬ HasFailure` it is
vacuous, since then `stopRank = 0`.) -/
theorem prolongsThroughBlock_of_lt_stopRank {R : T.Realization (sched 0) M} {ξ : Ordinal.{o}}
    (h : ξ < stopRank C sched hmono R) : ProlongsThroughBlock C sched hmono R ξ :=
  not_not.mp (notMem_of_lt_csInf' h)

/-- **First-failure characterisation** (under reduct-closure of `C` and `HasFailure`): `R`
prolongs through block `ξ` iff `ξ < stopRank`. -/
theorem prolongsThroughBlock_iff_lt_stopRank
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization (sched 0) M} (hR : HasFailure C sched hmono R) (ξ : Ordinal.{o}) :
    ProlongsThroughBlock C sched hmono R ξ ↔ ξ < stopRank C sched hmono R := by
  refine ⟨fun h => lt_of_not_ge fun hle => stopRank_mem hR (h.mono hC hle),
    prolongsThroughBlock_of_lt_stopRank⟩

theorem not_prolongsThroughBlock_iff_stopRank_le
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {R : T.Realization (sched 0) M} (hR : HasFailure C sched hmono R) (ξ : Ordinal.{o}) :
    ¬ ProlongsThroughBlock C sched hmono R ξ ↔ stopRank C sched hmono R ≤ ξ := by
  rw [prolongsThroughBlock_iff_lt_stopRank hC hR, not_lt]

/-- Under `HasFailure`, rank `0` means failure at block `0` (from `sched 0` to `sched 1`). -/
theorem stopRank_eq_zero_iff {R : T.Realization (sched 0) M} (hR : HasFailure C sched hmono R) :
    stopRank C sched hmono R = 0 ↔ ¬ ProlongsThroughBlock C sched hmono R 0 :=
  ⟨fun h => h ▸ stopRank_mem hR, fun h => le_antisymm (stopRank_le_of_not h) zero_le⟩

/-- Without a failure the `sInf` is over the empty set: rank `0` by convention, not a failure. -/
theorem stopRank_eq_zero_of_not_hasFailure {R : T.Realization (sched 0) M}
    (h : ¬ HasFailure C sched hmono R) : stopRank C sched hmono R = 0 := by
  have hempty : {ξ : Ordinal.{o} | ¬ ProlongsThroughBlock C sched hmono R ξ} = ∅ :=
    Set.eq_empty_of_forall_notMem fun ξ hξ => h ⟨ξ, hξ⟩
  rw [stopRank, hempty, Ordinal.sInf_empty]

/-- A positive stopping rank is a failure. -/
theorem HasFailure.of_stopRank_pos {R : T.Realization (sched 0) M}
    (h : 0 < stopRank C sched hmono R) : HasFailure C sched hmono R :=
  by_contra fun hn => h.ne' (stopRank_eq_zero_of_not_hasFailure hn)

/-! ### Isomorphism invariance of the rank, and the class lift -/

theorem IsIso.hasFailure_iff {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    HasFailure C sched hmono R ↔ HasFailure C sched hmono R₂ :=
  exists_congr fun ξ => not_congr (hi.prolongsThroughBlock_iff ξ)

theorem hasFailure_iff_of_iso {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} (h : Nonempty (R.Iso R₂)) :
    HasFailure C sched hmono R ↔ HasFailure C sched hmono R₂ :=
  h.elim fun i => IsIso.hasFailure_iff i.2

/-- **Isomorphism invariance of the stopping rank** (unconditional). -/
theorem IsIso.stopRank_eq {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    stopRank C sched hmono R = stopRank C sched hmono R₂ :=
  congrArg sInf (Set.ext fun ξ => not_congr (hi.prolongsThroughBlock_iff ξ))

theorem Iso.stopRank_eq {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} (i : R.Iso R₂) :
    stopRank C sched hmono R = stopRank C sched hmono R₂ :=
  IsIso.stopRank_eq i.2

theorem stopRank_eq_of_iso {N : Type w} {R : T.Realization (sched 0) M}
    {R₂ : T.Realization (sched 0) N} (h : Nonempty (R.Iso R₂)) :
    stopRank C sched hmono R = stopRank C sched hmono R₂ :=
  h.elim fun i => i.stopRank_eq

variable (C sched hmono) in
/-- Termination (`HasFailure`) on isomorphism classes of base-stage realizations with
`C`-certified prolongation targets. -/
def HasFailureClass (q : Quotient (isoSetoid T (sched 0) M)) : Prop :=
  Quotient.lift (fun R : T.Realization (sched 0) M => HasFailure C sched hmono R)
    (fun _ _ h => propext (hasFailure_iff_of_iso h)) q

@[simp]
theorem hasFailureClass_mk (R : T.Realization (sched 0) M) :
    HasFailureClass C sched hmono (Quotient.mk (isoSetoid T (sched 0) M) R) ↔
      HasFailure C sched hmono R := Iff.rfl

variable (C sched hmono) in
/-- The **stopping rank of an isomorphism class of base-stage realizations with `C`-certified
prolongation targets** — the rank the counting kernel (`Spectrum/RankCount.lean`) consumes,
once the `stopRank < ω₁` bound (totality) and countable fibres are supplied (#30/#31/#77). -/
noncomputable def stopRankClass (q : Quotient (isoSetoid T (sched 0) M)) : Ordinal.{o} :=
  Quotient.lift (fun R : T.Realization (sched 0) M => stopRank C sched hmono R)
    (fun _ _ h => stopRank_eq_of_iso h) q

@[simp]
theorem stopRankClass_mk (R : T.Realization (sched 0) M) :
    stopRankClass C sched hmono (Quotient.mk (isoSetoid T (sched 0) M) R) =
      stopRank C sched hmono R := rfl

/-- The class rank is the first failed block of the class (under reduct-closure and
`HasFailureClass`). -/
theorem prolongsThroughBlockClass_iff_lt_stopRankClass
    (hC : ∀ {δ δ' : Λ} (h : δ ≤ δ') {N : Type w} (R' : T.Realization δ' N),
      C R' → C (R'.reduct h))
    {q : Quotient (isoSetoid T (sched 0) M)} (hq : HasFailureClass C sched hmono q)
    (ξ : Ordinal.{o}) :
    ProlongsThroughBlockClass C sched hmono q ξ ↔ ξ < stopRankClass C sched hmono q := by
  induction q using Quotient.inductionOn with
  | h R =>
    rw [hasFailureClass_mk] at hq
    rw [prolongsThroughBlockClass_mk, stopRankClass_mk]
    exact prolongsThroughBlock_iff_lt_stopRank hC hq ξ

end TypeTower.Realization

end VaughtConjecture

end

end _Consolidated_003

-- Source: VaughtConjecture.TypeTower.RealizationExtension
section _Consolidated_004

/-! # Extension of partial realizations

Preservation of defined evaluations, without chains, request enumeration, or modelhood.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.TypeTower.Realization

universe u v w
variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {α : Λ} {M : Type w}

/-- Preservation of every defined evaluation. -/
def Extends (A B : T.Realization α M) : Prop :=
  ∀ ⦃n : ℕ⦄ (t : Fin n ↪ M) (p : T.Ty α n), A.eval t = some p → B.eval t = some p

theorem Extends.refl (A : T.Realization α M) : A.Extends A := fun _ _ _ h => h

theorem Extends.trans {A B C : T.Realization α M} (h : A.Extends B) (h' : B.Extends C) :
    A.Extends C := fun _ t p hp => h' t p (h t p hp)

end VaughtConjecture.TypeTower.Realization

end

end _Consolidated_004

-- Source: VaughtConjecture.TypeTower.ChainUnion
section _Consolidated_005

/-! # Increasing unions of partial realizations

This is the construction-independent content of the fixed-height union. Positive
evaluations persist by extension. Exact parent consistency also preserves negative
face information: a later positive face would contradict consistency at a common stage.
No covering, saturation, or countability of types is required.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.TypeTower.Realization

universe u v w
variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {α : Λ} {M : Type w}

open Classical in
/-- The union chooses any stage at which a tuple is defined. -/
noncomputable def chainUnion (A : ℕ → T.Realization α M) : T.Realization α M where
  eval t := if h : ∃ k, ((A k).eval t).isSome then (A h.choose).eval t else none

variable {A : ℕ → T.Realization α M}

theorem chainUnion_eval_some_exists {n : ℕ} {t : Fin n ↪ M} {p : T.Ty α n}
    (hp : (chainUnion A).eval t = some p) : ∃ k, (A k).eval t = some p := by
  by_cases h : ∃ k, ((A k).eval t).isSome
  · exact ⟨h.choose, (dite_eq_left h).symm.trans hp⟩
  · rw [show (chainUnion A).eval t = none from dite_eq_right h] at hp
    cases hp

theorem extends_of_le (hchain : ∀ k, (A k).Extends (A (k + 1))) {j k : ℕ} (hjk : j ≤ k) :
    (A j).Extends (A k) := by
  induction hjk with
  | refl => exact Extends.refl _
  | step _ ih => exact ih.trans (hchain _)

theorem extends_chainUnion (hchain : ∀ k, (A k).Extends (A (k + 1))) (k : ℕ) :
    (A k).Extends (chainUnion A) := by
  intro n t p hp
  have h : ∃ j, ((A j).eval t).isSome := ⟨k, by rw [hp]; rfl⟩
  have he : (chainUnion A).eval t = (A h.choose).eval t := dite_eq_left h
  rcases Nat.le_total k h.choose with hk | hk
  · exact he.trans (extends_of_le hchain hk t p hp)
  · obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp h.choose_spec
    rw [he, hq]
    exact (extends_of_le hchain hk t q hq).symm.trans hp

theorem chainUnion_eval_some_iff (hchain : ∀ k, (A k).Extends (A (k + 1)))
    {n : ℕ} {t : Fin n ↪ M} {p : T.Ty α n} :
    (chainUnion A).eval t = some p ↔ ∃ k, (A k).eval t = some p :=
  ⟨chainUnion_eval_some_exists, fun ⟨k, hk⟩ => extends_chainUnion hchain k t p hk⟩

theorem chainUnion_consistent (hchain : ∀ k, (A k).Extends (A (k + 1)))
    (hcons : ∀ k, (A k).IsExactParentConsistent) :
    (chainUnion A).IsExactParentConsistent := by
  intro m n t p f hp
  obtain ⟨j, hj⟩ := chainUnion_eval_some_exists hp
  cases h : T.pull f p with
  | some q => exact extends_chainUnion hchain j _ q ((hcons j t p f hj).trans h)
  | none =>
    cases he : (chainUnion A).eval (f.trans t) with
    | none => rfl
    | some q =>
      obtain ⟨i, hi⟩ := chainUnion_eval_some_exists he
      have hp' := extends_of_le hchain (le_max_right i j) t p hj
      have hq' := extends_of_le hchain (le_max_left i j) _ q hi
      have hc := (hcons (max i j) t p f hp').symm.trans hq'
      rw [h] at hc
      cases hc

end VaughtConjecture.TypeTower.Realization

end

end _Consolidated_005

-- Source: VaughtConjecture.TypeTower.FiniteMaster
section _Consolidated_006

/-! # Finite master charts

A finite master is one labelled injective tuple. Its chart is derived, not additional
state: a tuple factoring through the master receives its partial pullback, and a tuple
outside the master receives `none`. Exact extension retains the whole old master.
Consequently every old supported tuple retains its entire option, including invisibility.

Only the tower's **conditional** composition law is used. An invisible intermediate
face need not have invisible subfaces. An arity-zero master is permitted and labelled;
it is not the everywhere-undefined realization.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.TypeTower

universe u v w
variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {α : Λ} {M : Type w}

/-- One labelled finite tuple; the partial realization is its derived chart. -/
structure FiniteMaster (T : TypeTower.{u} Λ) (α : Λ) (M : Type w) where
  n : ℕ
  tuple : Fin n ↪ M
  type : T.Ty α n

namespace FiniteMaster

variable (s : FiniteMaster T α M)

/-- Supported means inside the master, whether or not the face is visible. -/
def Supported {n : ℕ} (t : Fin n ↪ M) : Prop :=
  ∃ f : Fin n ↪ Fin s.n, f.trans s.tuple = t

theorem factor_unique {n : ℕ} {t : Fin n ↪ M} {f g : Fin n ↪ Fin s.n}
    (hf : f.trans s.tuple = t) (hg : g.trans s.tuple = t) : f = g := by
  apply Function.Embedding.ext
  intro i
  exact s.tuple.injective (congrArg (fun e : Fin n ↪ M => e i) (hf.trans hg.symm))

theorem supported_iff {n : ℕ} (t : Fin n ↪ M) :
    s.Supported t ↔ ∀ i, t i ∈ Set.range s.tuple := by
  classical
  constructor
  · rintro ⟨f, rfl⟩ i
    exact ⟨f i, rfl⟩
  · intro h
    choose f hf using h
    refine ⟨⟨f, fun i j hij => t.injective ?_⟩, ?_⟩
    · exact (hf i).symm.trans ((congrArg s.tuple hij).trans (hf j))
    · ext i
      exact hf i

open Classical in
/-- The face diagram of a master, undefined outside its support. -/
noncomputable def chart : T.Realization α M where
  eval t := if h : s.Supported t then T.pull h.choose s.type else none

theorem chart_factor {n : ℕ} (f : Fin n ↪ Fin s.n) :
    s.chart.eval (f.trans s.tuple) = T.pull f s.type := by
  have h : s.Supported (f.trans s.tuple) := ⟨f, rfl⟩
  have hf : h.choose = f := s.factor_unique h.choose_spec rfl
  simp only [chart, dite_eq_left h, hf]

theorem chart_nonfactor {n : ℕ} (t : Fin n ↪ M) (h : ¬ s.Supported t) :
    s.chart.eval t = none := dite_eq_right h

@[simp] theorem chart_self : s.chart.eval s.tuple = some s.type := by
  simpa using (s.chart_factor (Function.Embedding.refl _)).trans (T.pull_refl s.type)

theorem supported_of_eval {n : ℕ} {t : Fin n ↪ M} {p : T.Ty α n}
    (h : s.chart.eval t = some p) : s.Supported t := by
  by_contra ht
  rw [s.chart_nonfactor t ht] at h
  cases h

theorem consistent : s.chart.IsExactParentConsistent := by
  intro m n t p f hp
  obtain ⟨g, rfl⟩ := s.supported_of_eval hp
  rw [s.chart_factor] at hp
  rw [← Function.Embedding.trans_assoc, s.chart_factor]
  exact T.pull_trans g f s.type p hp

/-- Exact consistency and support determine the chart uniquely. -/
theorem eq_chart {A : T.Realization α M} (hA : A.IsExactParentConsistent)
    (hs : A.eval s.tuple = some s.type)
    (hsupport : ∀ {n} (t : Fin n ↪ M), (A.eval t).isSome → s.Supported t) :
    A = s.chart := by
  classical
  apply Realization.ext
  intro n t
  by_cases ht : s.Supported t
  · obtain ⟨f, rfl⟩ := ht
    exact (hA s.tuple s.type f hs).trans (s.chart_factor f).symm
  · rw [s.chart_nonfactor t ht]
    cases h : A.eval t with
    | none => rfl
    | some p => exact False.elim (ht (hsupport t (by rw [h]; rfl)))

/-- The larger master retains the old tuple and its type literally. -/
def Extends (s t : FiniteMaster T α M) : Prop :=
  ∃ f : Fin s.n ↪ Fin t.n, f.trans t.tuple = s.tuple ∧ T.pull f t.type = some s.type

theorem Extends.refl (s : FiniteMaster T α M) : s.Extends s :=
  ⟨Function.Embedding.refl _, rfl, T.pull_refl _⟩

theorem Extends.trans {s t r : FiniteMaster T α M} (h : s.Extends t)
    (h' : t.Extends r) : s.Extends r := by
  obtain ⟨f, hf, hp⟩ := h
  obtain ⟨g, hg, hq⟩ := h'
  refine ⟨f.trans g, ?_, (T.pull_trans g f r.type t.type hq).trans hp⟩
  rw [Function.Embedding.trans_assoc, hg, hf]

instance : Preorder (FiniteMaster T α M) where
  le := Extends
  le_refl := Extends.refl
  le_trans _ _ _ := Extends.trans

theorem Extends.range_mono {s t : FiniteMaster T α M} (h : s.Extends t) :
    Set.range s.tuple ⊆ Set.range t.tuple := by
  obtain ⟨f, hf, _⟩ := h
  rintro x ⟨i, rfl⟩
  exact ⟨f i, congrArg (fun e : Fin s.n ↪ M => e i) hf⟩

theorem Extends.supported {s t : FiniteMaster T α M} (h : s.Extends t)
    {n : ℕ} {a : Fin n ↪ M} (ha : s.Supported a) : t.Supported a :=
  (t.supported_iff a).mpr fun i => h.range_mono ((s.supported_iff a).mp ha i)

/-- Both visible labels and decided invisible faces persist. -/
theorem Extends.eval_eq {s t : FiniteMaster T α M} (h : s.Extends t)
    {n : ℕ} {a : Fin n ↪ M} (ha : s.Supported a) : t.chart.eval a = s.chart.eval a := by
  obtain ⟨f, hf, hp⟩ := h
  obtain ⟨g, rfl⟩ := ha
  rw [s.chart_factor, ← hf, ← Function.Embedding.trans_assoc, t.chart_factor]
  exact T.pull_trans f g t.type s.type hp

/-- Positive chart extension already forces literal retention of the full master. -/
theorem extends_iff (t : FiniteMaster T α M) : s.Extends t ↔ s.chart.Extends t.chart := by
  constructor
  · intro h n a p hp
    exact (h.eval_eq (s.supported_of_eval hp)).trans hp
  · intro h
    have hp := h s.tuple s.type s.chart_self
    obtain ⟨f, hf⟩ := t.supported_of_eval hp
    exact ⟨f, hf, (t.chart_factor f).symm.trans (hf ▸ hp)⟩

end FiniteMaster
end VaughtConjecture.TypeTower

end

end _Consolidated_006

-- Source: VaughtConjecture.TypeTower.FiniteMasterScheduler
section _Consolidated_007

/-! # Finite-master scheduling by countable dense sets

There are two finite obligations: absorb a carrier point, and serve an applicable
rooted task. Before deciding a task, absorb its entire root. Its option is then fixed
forever, so rejection is permanent and service needs no arbitrarily-late repetition.
Mathlib's `Order.sequenceOfCofinals` supplies the only recursion.

The countable alphabet consists of **task codes**, not all answer families. `RootedTask`
allows any upward-persistent service predicate; in the applications it is a finite
coface evaluation in an exact family, or an exact-scheme capped donor observation.
State invariants are carried by the arbitrary state type `S`; neither the state space
nor the tower's types need be countable. The theorem also covers empty alphabets and
empty carriers: `Encodable.decode` provides the idle steps automatically.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.TypeTower

universe u v w z z'
variable {Λ : Type v} [Preorder Λ] {T : TypeTower.{u} Λ} {α : Λ} {M : Type w}

/-- A rooted obligation, with service persistent under positive realization extension. -/
structure RootedTask (T : TypeTower.{u} Λ) (α : Λ) (M : Type w) where
  n : ℕ
  root : Fin n ↪ M
  base : T.Ty α n
  Served : T.Realization α M → Prop
  mono : ∀ {A B}, A.Extends B → Served A → Served B

namespace FiniteMasterScheduler

variable {S : Type z} (master : S → FiniteMaster T α M)

/-- Supported and either permanently rejected or already served. -/
def Resolved (r : RootedTask T α M) (s : S) : Prop :=
  (master s).Supported r.root ∧
    ((master s).chart.eval r.root ≠ some r.base ∨ r.Served (master s).chart)

theorem resolved_mono {r : RootedTask T α M} {s t : S}
    (h : master s ≤ master t) (hr : Resolved master r s) : Resolved master r t := by
  refine ⟨h.supported hr.1, ?_⟩
  rcases hr.2 with hn | hs
  · exact Or.inl (by rwa [h.eval_eq hr.1])
  · exact Or.inr (r.mono ((master s).extends_iff (master t) |>.mp h) hs)

variable
  (absorb : ∀ (s : S) (x : M), ∃ t, master s ≤ master t ∧ x ∈ Set.range (master t).tuple)

include absorb

/-- Finitely many absorptions decide all coordinates of a root, not its visibility. -/
theorem absorb_finset (s : S) (F : Finset M) :
    ∃ t, master s ≤ master t ∧ ∀ x ∈ F, x ∈ Set.range (master t).tuple := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨s, le_rfl, by simp⟩
  | @insert x F hx ih =>
    obtain ⟨t, hst, ht⟩ := ih
    obtain ⟨r, htr, hr⟩ := absorb t x
    refine ⟨r, hst.trans htr, ?_⟩
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hr
    · exact htr.range_mono (ht y hy)

theorem resolve (s : S) (r : RootedTask T α M)
    (serve : ∀ s, (master s).chart.eval r.root = some r.base →
      ∃ t, master s ≤ master t ∧ r.Served (master t).chart) :
    ∃ t, master s ≤ master t ∧ Resolved master r t := by
  classical
  obtain ⟨t, hst, ht⟩ := absorb_finset master absorb s (Finset.univ.image r.root)
  have hsupp : (master t).Supported r.root :=
    ((master t).supported_iff r.root).mpr fun i => ht _ (Finset.mem_image.mpr ⟨i, by simp, rfl⟩)
  by_cases hp : (master t).chart.eval r.root = some r.base
  · obtain ⟨q, htq, hq⟩ := serve t hp
    exact ⟨q, hst.trans htq, htq.supported hsupp, Or.inr hq⟩
  · exact ⟨t, hst, hsupp, Or.inl hp⟩

/-- Countable dense-set scheduling. Each request is resolved once; all points are absorbed. -/
theorem exists_chain {I : Type z'} [Countable I] [Countable M]
    (task : I → RootedTask T α M)
    (serve : ∀ (s : S) (i : I), (master s).chart.eval (task i).root = some (task i).base →
      ∃ t, master s ≤ master t ∧ (task i).Served (master t).chart)
    (seed : S) :
    ∃ A : ℕ → S, A 0 = seed ∧ Monotone (master ∘ A) ∧
      (∀ x, ∃ k, x ∈ Set.range (master (A k)).tuple) ∧
      ∀ i, ∃ k, Resolved master (task i) (A k) := by
  classical
  let : Preorder S := Preorder.lift master
  let : Encodable (I ⊕ M) := Encodable.ofCountable _
  let D : I ⊕ M → Order.Cofinal S
    | .inl i => ⟨{s | Resolved master (task i) s}, fun s => by
        obtain ⟨t, hst, ht⟩ := resolve master absorb s (task i) (fun s => serve s i)
        exact ⟨t, ht, hst⟩⟩
    | .inr x => ⟨{s | x ∈ Set.range (master s).tuple}, fun s => by
        obtain ⟨t, hst, ht⟩ := absorb s x
        exact ⟨t, ht, hst⟩⟩
  refine ⟨Order.sequenceOfCofinals seed D, rfl,
    Order.sequenceOfCofinals.monotone seed D, ?_, ?_⟩
  · intro x
    exact ⟨_, Order.sequenceOfCofinals.encode_mem seed D (.inr x)⟩
  · intro i
    exact ⟨_, Order.sequenceOfCofinals.encode_mem seed D (.inl i)⟩

omit absorb in
/-- The countable union of a master chain retains whole options on every old support. -/
theorem union_eval_supported {A : ℕ → S} (hA : Monotone (master ∘ A)) (k : ℕ)
    {n : ℕ} (t : Fin n ↪ M) (ht : (master (A k)).Supported t) :
    (Realization.chainUnion fun k => (master (A k)).chart).eval t =
      (master (A k)).chart.eval t := by
  have hchain : ∀ k, (master (A k)).chart.Extends (master (A (k + 1))).chart :=
    fun k => ((master (A k)).extends_iff _).mp (hA (Nat.le_succ k))
  have hc := Realization.chainUnion_consistent hchain (fun k => (master (A k)).consistent)
  obtain ⟨f, rfl⟩ := ht
  rw [(master (A k)).chart_factor]
  exact hc _ _ f (Realization.extends_chainUnion hchain k _ _ (master (A k)).chart_self)

/-- A realization from only finite absorption and finite service. Every defined label
comes from one finite state, permitting any hereditary invariant to pass to the union. -/
theorem exists_realization {I : Type z'} [Countable I] [Countable M]
    (task : I → RootedTask T α M)
    (serve : ∀ (s : S) (i : I), (master s).chart.eval (task i).root = some (task i).base →
      ∃ t, master s ≤ master t ∧ (task i).Served (master t).chart)
    (seed : S) :
    ∃ R : T.Realization α M, R.IsExactParentConsistent ∧ R.IsCovering ∧
      (master seed).chart.Extends R ∧
      (∀ i, R.eval (task i).root = some (task i).base → (task i).Served R) ∧
      ∀ {n} (t : Fin n ↪ M) (p : T.Ty α n), R.eval t = some p →
        ∃ s, (master s).chart.eval t = some p := by
  classical
  obtain ⟨A, hzero, hA, hpoints, htasks⟩ := exists_chain master absorb task serve seed
  have hchain : ∀ k, (master (A k)).chart.Extends (master (A (k + 1))).chart :=
    fun k => ((master (A k)).extends_iff _).mp (hA (Nat.le_succ k))
  refine ⟨Realization.chainUnion (fun k => (master (A k)).chart),
    Realization.chainUnion_consistent hchain (fun k => (master (A k)).consistent), ?_,
    hzero ▸ Realization.extends_chainUnion hchain 0, ?_, ?_⟩
  · intro n t
    choose ks hks using fun i : Fin n => hpoints (t i)
    let k := Finset.univ.sup ks
    have hs : (master (A k)).Supported t := ((master (A k)).supported_iff t).mpr fun i =>
      (hA (Finset.le_sup (Finset.mem_univ i))).range_mono (hks i)
    obtain ⟨f, hf⟩ := hs
    exact ⟨_, (master (A k)).tuple, f, hf, by
      rw [Realization.extends_chainUnion hchain k _ _ (master (A k)).chart_self]; rfl⟩
  · intro i hi
    obtain ⟨k, hs, hn | hserved⟩ := htasks i
    · exact False.elim (hn ((union_eval_supported master hA k _ hs).symm.trans hi))
    · exact (task i).mono (Realization.extends_chainUnion hchain k) hserved
  · intro n t p hp
    obtain ⟨k, hk⟩ := Realization.chainUnion_eval_some_exists hp
    exact ⟨A k, hk⟩

end FiniteMasterScheduler
end VaughtConjecture.TypeTower

end

end _Consolidated_007
