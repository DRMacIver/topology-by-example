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
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# `VaughtConjecture.TypeTower.All`

Consolidated from 6 module(s) to reduce build overhead.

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

-- Source: VaughtConjecture.TypeTower.RealizationExtension
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.TypeTower.ChainUnion
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.TypeTower.FiniteMaster
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.TypeTower.FiniteMasterScheduler
section _Consolidated_005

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

end _Consolidated_005

-- Source: VaughtConjecture.TypeTower.Slot
section _Consolidated_006

/-! # Finite-tuple slots and the disjoint-band injection

The proof that Knight's top system `S^{ω₁}` has no countable model uses only
two facts, neither specific to Knight's cells:

* a carrier `M` has only `max ℵ₀ #M` *slots* — pairs of an injective finite
  tuple and a countable amount of per-tuple data (a cell of the realized type);
* if pairwise disjoint value bands `band j` (`j : J`) each require a witnessing
  slot whose value lies in that band, the witnesses are distinct, so `#J ≤ #slots`.

Together: `#J ≤ max ℵ₀ #M`.  At level `ω₁` Uniformity supplies `ℵ₁` disjoint bands,
so every model is uncountable (no separate infinitude argument is needed).
(Knight-VC analogue: the level-specific
no-countable-top theorem; see `docs/DESIGN.md`, experiment A1.)

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture

open Cardinal

universe u v w w'

/-- Distinct pairwise-disjoint bands have distinct witnesses. -/
theorem injective_witness_of_pairwise_disjoint {J S V : Type*} {band : J → Set V}
    (hdisj : Pairwise fun i j => Disjoint (band i) (band j)) {value : S → V} {w : J → S}
    (hw : ∀ j, value (w j) ∈ band j) : Function.Injective w := by
  intro i j hij
  by_contra hne
  have hi : value (w i) ∈ band i := hw i
  have hj : value (w i) ∈ band j := hij ▸ hw j
  exact Set.disjoint_left.mp (hdisj hne) hi hj

/-- A family of pairwise-disjoint bands, each realized by a witness, injects into the witnesses. -/
theorem lift_mk_le_of_pairwise_disjoint_bands {J : Type u} {S : Type v} {V : Type w}
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    {value : S → V} {w : J → S} (hw : ∀ j, value (w j) ∈ band j) :
    lift.{v} #J ≤ lift.{u} #S :=
  lift_mk_le'.mpr ⟨⟨w, injective_witness_of_pairwise_disjoint hdisj hw⟩⟩

/-- A carrier `M` has at most `max ℵ₀ #M` injective `n`-tuples. -/
theorem mk_embedding_fin_le (M : Type u) (n : ℕ) : #(Fin n ↪ M) ≤ max ℵ₀ #M := by
  rcases lt_or_ge #M ℵ₀ with hM | hM
  · have : Finite M := lt_aleph0_iff_finite.mp hM
    exact (lt_aleph0_of_finite _).le.trans (le_max_left _ _)
  · calc #(Fin n ↪ M) ≤ #(Fin n → M) := mk_embedding_le_arrow _ _
      _ = #M ^ (n : Cardinal) := by simp
      _ ≤ #M := pow_le hM (lt_aleph0.mpr ⟨n, rfl⟩)
      _ ≤ max ℵ₀ #M := le_max_right _ _

/-- **Slot bound.**  The slots `Σ n, Σ t : Fin n ↪ M, F n t` with countably many data per tuple
number at most `max ℵ₀ #M`. -/
theorem mk_sigma_slot_le (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w)
    (hF : ∀ n t, #(F n t) ≤ ℵ₀) :
    #(Σ n : ℕ, Σ t : Fin n ↪ M, F n t) ≤ lift.{w} (max ℵ₀ #M) := by
  have hinner : ∀ n : ℕ, #(Σ t : Fin n ↪ M, F n t) ≤ lift.{w} (max ℵ₀ #M) := by
    intro n
    calc #(Σ t : Fin n ↪ M, F n t) = sum fun t => #(F n t) := mk_sigma _
      _ ≤ lift.{w} #(Fin n ↪ M) * ⨆ t, lift.{u} #(F n t) := sum_le_lift_mk_mul_iSup_lift _
      _ ≤ lift.{w} (max ℵ₀ #M) * ℵ₀ :=
          mul_le_mul' (lift_le.mpr (mk_embedding_fin_le M n))
            (ciSup_le' fun t => lift_le_aleph0.mpr (hF n t))
      _ = lift.{w} (max ℵ₀ #M) := by
          rw [mul_eq_left (by simp) (by simp) aleph0_ne_zero]
  calc #(Σ n : ℕ, Σ t : Fin n ↪ M, F n t) = sum fun n => #(Σ t : Fin n ↪ M, F n t) := mk_sigma _
    _ ≤ lift.{max u w} #ℕ * ⨆ n, #(Σ t : Fin n ↪ M, F n t) := sum_le_lift_mk_mul_iSup _
    _ ≤ ℵ₀ * lift.{w} (max ℵ₀ #M) := by
        rw [mk_nat, lift_aleph0]
        exact mul_le_mul' le_rfl (ciSup_le' hinner)
    _ = lift.{w} (max ℵ₀ #M) := by
        rw [mul_eq_right (by simp) (by simp) aleph0_ne_zero]

/-- **Cardinal Uniformity obstruction.**  If pairwise-disjoint bands indexed by `J` are each
witnessed by a slot over a carrier `M`, then `#J ≤ max ℵ₀ #M`. -/
theorem lift_mk_le_max_aleph0_carrier_of_pairwise_disjoint_bands {J : Type v} {V : Type w'}
    (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w) (hF : ∀ n t, #(F n t) ≤ ℵ₀)
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    {value : (Σ n : ℕ, Σ t : Fin n ↪ M, F n t) → V}
    {w : J → Σ n : ℕ, Σ t : Fin n ↪ M, F n t} (hw : ∀ j, value (w j) ∈ band j) :
    lift.{max u w} #J ≤ lift.{max v w} (max ℵ₀ #M) := by
  have h1 := lift_mk_le_of_pairwise_disjoint_bands hdisj hw
  have h2 := lift_le.{v}.mpr (mk_sigma_slot_le M F hF)
  rw [lift_lift] at h2
  exact h1.trans h2

/-- The obstruction with the witnesses chosen internally: if every band is realized by *some*
slot, then `#J ≤ max ℵ₀ #M`. -/
theorem lift_mk_le_max_aleph0_carrier_of_forall_exists_slot {J : Type v} {V : Type w'}
    (M : Type u) (F : ∀ n : ℕ, (Fin n ↪ M) → Type w) (hF : ∀ n t, #(F n t) ≤ ℵ₀)
    {band : J → Set V} (hdisj : Pairwise fun i j => Disjoint (band i) (band j))
    (value : (Σ n : ℕ, Σ t : Fin n ↪ M, F n t) → V)
    (hex : ∀ j, ∃ s, value s ∈ band j) :
    lift.{max u w} #J ≤ lift.{max v w} (max ℵ₀ #M) := by
  choose w hw using hex
  exact lift_mk_le_max_aleph0_carrier_of_pairwise_disjoint_bands M F hF hdisj (value := value) hw

end VaughtConjecture

end

end _Consolidated_006
