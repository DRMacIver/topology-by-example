/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.SetTheory.Ordinal.Basic
public import VaughtConjecture.TypeTower.All

/-!
# `VaughtConjecture.Approximation.All`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Approximation.Prolongation
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Approximation.Rank
section _Consolidated_002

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

end _Consolidated_002
