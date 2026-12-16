/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Conditional.All
public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Descriptive.Part02
public import InfinitaryLogic.ModelTheory.Part02
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# `VaughtConjecture.Spectrum.All`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Spectrum.BFBoundednessThinness
section _Consolidated_001

/-! # Thinness from countably many back-and-forth observations

Uniform analytic separation bounds the BF levels needed to distinguish a Cantor
antichain. A countable observation range at that level would then contain an
injection of Cantor space. No sentence recovery, invariant separation, or
measurability of the ambient class or its observation maps is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Spectrum

open FirstOrder Language MeasureTheory Set

universe u v w
variable {L : Language.{u, v}} [L.IsRelational]

/-- Countable observations give countable BF quotients; observations need not descend to
the quotient. Choose one representative per BF class and use observation equality only
in the direction that implies BF equivalence. -/
theorem bfScattered_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
    obs η c = obs η d → CodeBFEquiv η c.1 d.1) : BFScattered C :=
  FirstOrder.Language.bfScattered_of_countable_bfObservations C obs hc hobs

/-- Countably many observations determining empty-tuple BF equivalence at each
countable level rule out a Cantor antichain. The observations need not be measurable. -/
theorem no_cantorAntichain_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
      obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    ¬ HasCantorAntichainOn (structureIsoSetoid L) C :=
  FirstOrder.Language.not_hasCantorAntichainOn_of_countable_bfObservations C obs hc hobs

/-- Thinness follows from countable BF-determining observations. Countability of
the signature is used only to obtain a Cantor antichain from a perfect one. -/
theorem isThinOn_of_countable_bfObservations [Countable (Σ n, L.Relations n)]
    (C : Set (StructureSpace L)) {Q : Ordinal.{0} → Type w} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C,
      obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    IsThinOn (structureIsoSetoid L) C :=
  FirstOrder.Language.isThinOn_of_countable_bfObservations C obs hc hobs

end VaughtConjecture.Spectrum

end

end _Consolidated_001

-- Source: VaughtConjecture.Spectrum.RankCount
section _Consolidated_002

/-! # The ranked-realization cardinal kernel

The whole cardinal content of Knight's spectrum calculation is the following
elementary statement about a rank.  Let `X` be a set (in the application: the
isomorphism classes of countable models of the sentence) and `ρ : X → Ordinal`
a rank with

1. **totality**: `ρ x < ω₁` for every `x`;
2. **countable fibres**: `{x | ρ x = δ}` is countable for every `δ < ω₁`;
3. **cofinal range**: `ρ` is unbounded in `ω₁`.

Then `#X = ℵ₁`.  The upper bound is `ℵ₁ · ℵ₀ = ℵ₁`; the lower bound is that a
set of size `< ℵ₁` has bounded image in `ω₁` (regularity of `ℵ₁`).

In the application `ρ` is the *first failed canonical block* of a linked
coherent expansion history.  The point of isolating this kernel is that the
continuum issue becomes transparent: the upper bound is carried entirely by
totality plus countable fibres.  (Knight-VC analogue:
`PaperFaithfulScopedCountableRankUpper.lean`.)

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Spectrum

open Cardinal Ordinal

universe u v w

variable {X : Type u}

/-- A map with countable fibres into `I` gives `#X ≤ #I * ℵ₀` (independent universes). -/
theorem lift_mk_le_lift_mk_mul_aleph0_of_countable_fibres {I : Type v} (f : X → I)
    (hf : ∀ i, Countable {x // f x = i}) : lift.{v} #X ≤ lift.{u} #I * ℵ₀ := by
  have h1 : lift.{v} #X = #(Σ i, {x // f x = i}) := by
    have := lift_mk_eq'.{u, max u v}.mpr ⟨(Equiv.sigmaFiberEquiv f).symm⟩
    rw [Cardinal.lift_umax] at this
    rw [this]
    exact Cardinal.lift_id' _
  calc lift.{v} #X = #(Σ i, {x // f x = i}) := h1
    _ = sum fun i => #{x // f x = i} := mk_sigma _
    _ ≤ lift.{u} #I * ⨆ i, lift.{v} #{x // f x = i} := sum_le_lift_mk_mul_iSup_lift _
    _ ≤ lift.{u} #I * ℵ₀ := mul_le_mul' le_rfl
        (ciSup_le' fun i => lift_le_aleph0.mpr (mk_le_aleph0_iff.mpr (hf i)))

/-- A map with countable fibres into `I` gives `#X ≤ #I * ℵ₀` (same universe). -/
theorem mk_le_mk_mul_aleph0_of_countable_fibres {I : Type u} (f : X → I)
    (hf : ∀ i, Countable {x // f x = i}) : #X ≤ #I * ℵ₀ := by
  simpa using lift_mk_le_lift_mk_mul_aleph0_of_countable_fibres f hf

/-- A rank on `X` with values below `ω₁` and countable fibres below `ω₁` gives `#X ≤ ℵ₁`.
The rank may take values in any universe. -/
theorem mk_le_aleph_one_of_countable_fibres (ρ : X → Ordinal.{w})
    (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {x // ρ x = δ}) :
    #X ≤ aleph 1 := by
  -- transport the rank into the type `(aleph 1).ord.ToType` of ordinals below `ω₁`
  let ρ' : X → (aleph 1).ord.ToType := fun x => Ordinal.ToType.mk ⟨ρ x, hlt x⟩
  have hfib' : ∀ i, Countable {x // ρ' x = i} := by
    intro i
    let δ : Ordinal.{w} := (Ordinal.ToType.mk.symm i).1
    have hδ : δ < (aleph 1).ord := (Ordinal.ToType.mk.symm i).2
    have key : ∀ x : {x // ρ' x = i}, ρ x.1 = δ := by
      rintro ⟨x, hx⟩
      have h1 : Ordinal.ToType.mk.symm (ρ' x) = Ordinal.ToType.mk.symm i := by rw [hx]
      simpa [ρ', δ] using congrArg Subtype.val h1
    have := hfib δ hδ
    have hinj : Function.Injective (fun x : {x // ρ' x = i} => (⟨x.1, key x⟩ : {x // ρ x = δ})) :=
      fun a b h => Subtype.ext (Subtype.mk.inj h)
    exact hinj.countable
  have h := lift_mk_le_lift_mk_mul_aleph0_of_countable_fibres ρ' hfib'
  rw [mk_toType, card_ord, lift_aleph, Ordinal.lift_one,
    mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero] at h
  have h' : lift.{w} #X ≤ lift.{w} (aleph 1 : Cardinal.{u}) := by
    rwa [lift_aleph, Ordinal.lift_one]
  exact lift_le.mp h'

/-- A rank on `X` with values below `ω₁` and unbounded range gives `ℵ₁ ≤ #X`. -/
theorem aleph_one_le_mk_of_cofinal (ρ : X → Ordinal.{w})
    (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    aleph 1 ≤ #X := by
  refine le_of_not_gt fun h => ?_
  -- `X` is countable and nonempty, so enumerate the ranks by `ℕ`
  have hcount : Countable X := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  have hpos : (0 : Ordinal) < (aleph 1).ord :=
    pos_iff_ne_zero.mpr fun h0 => (aleph_pos 1).ne' (ord_eq_zero.mp h0)
  have hne : Nonempty X := let ⟨x, _⟩ := hcof 0 hpos; ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hsup : (⨆ n, ρ (e n)) < (aleph 1).ord :=
    Ordinal.lift_iSup_lt_of_lt_cof
      (by rw [Ordinal.lift_id', isRegular_aleph_one.cof_ord, mk_nat, lift_aleph0]
          exact aleph0_lt_aleph_one)
      fun n => hlt (e n)
  obtain ⟨x, hx⟩ := hcof _ hsup
  obtain ⟨n, rfl⟩ := he x
  exact absurd (Ordinal.le_iSup (fun n => ρ (e n)) n) (not_le.mpr hx)

/-- **Ranked-realization kernel.**  Totality, countable fibres and cofinal range of a
rank into `ω₁` give exactly `ℵ₁` points. -/
theorem mk_eq_aleph_one_of_rank (ρ : X → Ordinal.{w})
    (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {x // ρ x = δ})
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    #X = aleph 1 :=
  le_antisymm (mk_le_aleph_one_of_countable_fibres ρ hlt hfib)
    (aleph_one_le_mk_of_cofinal ρ hlt hcof)

/-! ## The hybrid exact-cardinality kernel

On the exact-spectrum path the upper bound does not come from countable fibres
of the rank at all: it comes from an injective *receipt code* into a type of
cardinality `≤ ℵ₁` (the thin receipt-code injection, #57), while the lower
bound is the intrinsic-rank cofinality unchanged (#58); the two combine in #61.
`mk_eq_aleph_one_of_code_and_cofinal` states the combination; no
countable-fibre hypothesis appears.  The fibre-based `mk_eq_aleph_one_of_rank`
above remains for thinness and other consumers. -/

/-- An injection into a type of cardinality `≤ ℵ₁` gives `#X ≤ ℵ₁`
(independent universes). -/
theorem mk_le_aleph_one_of_injective {C : Type v} (code : X → C)
    (hinj : Function.Injective code) (hC : #C ≤ aleph 1) : #X ≤ aleph 1 := by
  have h : lift.{v} #X ≤ lift.{v} (aleph 1 : Cardinal.{u}) := by
    calc lift.{v} #X ≤ lift.{u} #C := lift_mk_le'.mpr ⟨⟨code, hinj⟩⟩
      _ ≤ lift.{u} (aleph 1) := lift_le.mpr hC
      _ = aleph 1 := by rw [lift_aleph, Ordinal.lift_one]
      _ = lift.{v} (aleph 1) := by rw [lift_aleph, Ordinal.lift_one]
  exact lift_le.mp h

/-- **Hybrid exact-cardinality kernel** (exact-spectrum path, #61): an injective
code into a type of cardinality `≤ ℵ₁` (upper bound: thin receipt-code
injection, #57) together with a rank below `ω₁` of cofinal range (lower bound:
intrinsic-rank cofinality, #58) gives exactly `ℵ₁` points.  No countable-fibre
hypothesis is needed. -/
theorem mk_eq_aleph_one_of_code_and_cofinal {C : Type v} (code : X → C)
    (hinj : Function.Injective code) (hC : #C ≤ aleph 1)
    (ρ : X → Ordinal.{w}) (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    #X = aleph 1 :=
  le_antisymm (mk_le_aleph_one_of_injective code hinj hC)
    (aleph_one_le_mk_of_cofinal ρ hlt hcof)

/-- The canonical receipt-code target: pairs of a countable ordinal and a
natural number.  Its cardinality is exactly `ℵ₁` (in `Cardinal.{v + 1}`; the
subtype of `Ordinal.{v}` lives in `Type (v + 1)` and the `lift.{v + 1}` from
`mk_Iio_ordinal` is absorbed by `lift_aleph`). -/
theorem mk_subtype_lt_ord_aleph_one_prod_nat :
    #({δ : Ordinal.{v} // δ < (aleph 1).ord} × ℕ) = aleph 1 := by
  have h1 : #{δ : Ordinal.{v} // δ < (aleph 1).ord} = aleph 1 := by
    have h : #{δ : Ordinal.{v} // δ < (aleph 1).ord} = #(Set.Iio (aleph 1).ord) := rfl
    rw [h, Ordinal.cardinalMk_Iio, card_ord, lift_aleph, Ordinal.lift_one]
  rw [mk_prod, h1, mk_nat, lift_aleph, Ordinal.lift_one, lift_aleph0,
    mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero]

/-- Convenience instantiation of the hybrid kernel: the receipt code lands in
pairs of a countable ordinal and a natural number. -/
theorem mk_eq_aleph_one_of_pair_code_and_cofinal
    (code : X → {δ : Ordinal.{v} // δ < (aleph 1).ord} × ℕ)
    (hinj : Function.Injective code)
    (ρ : X → Ordinal.{w}) (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    #X = aleph 1 :=
  mk_eq_aleph_one_of_code_and_cofinal code hinj
    mk_subtype_lt_ord_aleph_one_prod_nat.le ρ hlt hcof

end VaughtConjecture.Spectrum

end

end _Consolidated_002

-- Source: VaughtConjecture.Spectrum.Sentence
section _Consolidated_003

/-! # The countable spectrum of an `L_{ω₁,ω}` sentence

We take the notion of "countable models up to isomorphism" from
`InfinitaryLogic`.  Two counts are kept apart:

* `natModelSpectrum φ := #(Quotient (isoSetoid φ))` — isomorphism classes of `ℕ`-models,
  i.e. models of cardinality exactly `ℵ₀`.  This is the standard `I(φ, ℵ₀)`.
* `allCountableSpectrum φ := #(AllCodedIsoClasses φ)` — all carrier tiers (`ℕ` and every
  `Fin n`), faithfully representing all countable models by `codeModel`,
  `codeModel_eq_of_iso`, `iso_of_codeModel_eq`, `codeModel_surjective`.

The two agree when `φ` has no finite models (`HasNoFiniteModels`,
`allCountableSpectrum_eq_natModelSpectrum`).  Conventional names
(`CardinalVaughtConjectureFor`, and `VaughtConjecturePerfectSetFor` in `Spectrum.Thinness`)
refer to the `ℕ`-tier forms; the all-tier variants carry the prefix `AllCountable`.

* Morley's theorem (`morley_counting_coded` / `morley_counting`, unconditional in
  `InfinitaryLogic` via its proof of the Silver–Burgess dichotomy) gives
  `I(φ,ℵ₀) ≤ ℵ₁ ∨ I(φ,ℵ₀) = 2^ℵ₀` in both forms.  The witnessed refinements
  (`morley_counting_coded_or_perfect` / `morley_counting_or_perfect`) put a perfect set of
  pairwise non-isomorphic models in the second alternative; their spectrum-named adapters are
  `natModelSpectrum_le_aleph_one_or_perfectSet` /
  `allCountableSpectrum_le_aleph_one_or_perfectSet`.
* `natModelSpectrum_eq_aleph_one_of_rank` / `allCountableSpectrum_eq_aleph_one_of_rank`: the
  shape of Knight's headline — a total rank into `ω₁` with countable fibres and cofinal range
  on the isomorphism classes forces exactly `ℵ₁` classes.
* `not_cardinalVaughtConjectureFor_of_eq_aleph_one`: under `¬CH`, `I(φ,ℵ₀) = ℵ₁` refutes the
  cardinal form.  The CH-independent (perfect-set) form needs the separate thinness statement;
  see `Spectrum.Thinness` and `docs/DESIGN.md`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Spectrum

open FirstOrder Language Cardinal

universe u v w

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- The standard `I(φ, ℵ₀)`: isomorphism classes of `ℕ`-models of `φ` (models of cardinality
exactly `ℵ₀`). -/
noncomputable def natModelSpectrum (φ : L.Sentenceω) : Cardinal :=
  #(Quotient (isoSetoid φ))

/-- The all-countable variant: isomorphism classes of countable models of `φ` over **all**
carrier tiers (`ℕ`-models and every `Fin n` tier). -/
noncomputable def allCountableSpectrum (φ : L.Sentenceω) : Cardinal :=
  #(AllCodedIsoClasses φ)

/-- `φ` has no finite models (every `Fin n` tier of coded models is empty). -/
def HasNoFiniteModels (φ : L.Sentenceω) : Prop :=
  ∀ n : ℕ, ModelsOfOn (α := Fin n) φ = ∅

omit [Countable (Σ l, L.Relations l)] in
/-- Without finite models, the all-countable spectrum is the standard `I(φ, ℵ₀)`. -/
theorem allCountableSpectrum_eq_natModelSpectrum {φ : L.Sentenceω} (h : HasNoFiniteModels φ) :
    allCountableSpectrum φ = natModelSpectrum φ := by
  have hempty : IsEmpty (Σ n, Quotient (isoSetoidOn φ n)) := by
    refine ⟨fun ⟨n, q⟩ => ?_⟩
    induction q using Quotient.inductionOn with
    | h c => exact (Set.eq_empty_iff_forall_notMem.mp (h n)) c.1 c.2
  unfold allCountableSpectrum natModelSpectrum AllCodedIsoClasses
  rw [mk_sum, mk_eq_zero (Σ n, Quotient (isoSetoidOn φ n)), lift_zero, add_zero, lift_id]

/-- The **cardinal** form of Vaught's conjecture for `φ` (`ℕ`-tier): countably many or
continuum many countable models.  (The CH-independent perfect-set form is
`VaughtConjecturePerfectSetFor` in `Spectrum.Thinness`.) -/
def CardinalVaughtConjectureFor (φ : L.Sentenceω) : Prop :=
  natModelSpectrum φ ≤ ℵ₀ ∨ natModelSpectrum φ = continuum

/-- The all-countable variant of the cardinal form (all carrier tiers). -/
def AllCountableCardinalVaughtConjectureFor (φ : L.Sentenceω) : Prop :=
  allCountableSpectrum φ ≤ ℵ₀ ∨ allCountableSpectrum φ = continuum

/-- Morley's theorem, `ℕ`-tier: `I(φ, ℵ₀) ≤ ℵ₁` or `I(φ, ℵ₀) = 2^ℵ₀`. -/
theorem natModelSpectrum_le_aleph_one_or_eq_continuum (φ : L.Sentenceω) :
    natModelSpectrum φ ≤ aleph 1 ∨ natModelSpectrum φ = continuum :=
  morley_counting_coded silverBurgessDichotomy φ

/-- Morley's theorem, all-countable variant.  Proved from the witnessed dichotomy
(`morley_counting_or_perfect_cardinal`), so no `SilverBurgessDichotomy` argument is needed. -/
theorem allCountableSpectrum_le_aleph_one_or_eq_continuum (φ : L.Sentenceω) :
    allCountableSpectrum φ ≤ aleph 1 ∨ allCountableSpectrum φ = continuum :=
  morley_counting_or_perfect_cardinal φ

/-- Morley counting with a witness, `ℕ`-tier: at most `ℵ₁` isomorphism classes, or a perfect
set of pairwise non-isomorphic `ℕ`-models. -/
theorem natModelSpectrum_le_aleph_one_or_perfectSet (φ : L.Sentenceω) :
    natModelSpectrum φ ≤ aleph 1 ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels :=
  morley_counting_coded_or_perfect φ

/-- Morley counting with a witness, all-countable variant: at most `ℵ₁` classes over all
tiers, or a perfect set of pairwise non-isomorphic models in some carrier tier. -/
theorem allCountableSpectrum_le_aleph_one_or_perfectSet (φ : L.Sentenceω) :
    allCountableSpectrum φ ≤ aleph 1 ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels ∨
      ∃ n, φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n :=
  morley_counting_or_perfect φ

omit [Countable (Σ l, L.Relations l)] in
/-- The ranked-realization kernel on the isomorphism classes of `ℕ`-models: a total,
countable-fibred, cofinal rank into `ω₁` gives `I(φ, ℵ₀) = ℵ₁`. -/
theorem natModelSpectrum_eq_aleph_one_of_rank (φ : L.Sentenceω)
    (ρ : Quotient (isoSetoid φ) → Ordinal.{w})
    (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {x // ρ x = δ})
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    natModelSpectrum φ = aleph 1 :=
  mk_eq_aleph_one_of_rank ρ hlt hfib hcof

omit [Countable (Σ l, L.Relations l)] in
/-- The ranked-realization kernel on all coded isomorphism classes (all tiers). -/
theorem allCountableSpectrum_eq_aleph_one_of_rank (φ : L.Sentenceω)
    (ρ : AllCodedIsoClasses φ → Ordinal.{w})
    (hlt : ∀ x, ρ x < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {x // ρ x = δ})
    (hcof : ∀ δ < (aleph 1).ord, ∃ x, δ < ρ x) :
    allCountableSpectrum φ = aleph 1 :=
  mk_eq_aleph_one_of_rank ρ hlt hfib hcof

omit [Countable (Σ l, L.Relations l)] in
/-- Under `¬CH`, exactly `ℵ₁` countable models refutes the cardinal form of the conjecture. -/
theorem not_cardinalVaughtConjectureFor_of_eq_aleph_one {φ : L.Sentenceω}
    (h : natModelSpectrum φ = aleph 1) (hnCH : (aleph 1 : Cardinal.{v}) < continuum) :
    ¬ CardinalVaughtConjectureFor φ := by
  rintro (h1 | h1)
  · rw [h] at h1
    exact absurd h1 (not_le.mpr (aleph0_lt_aleph_one))
  · rw [h] at h1
    exact absurd h1 (ne_of_lt hnCH)

omit [Countable (Σ l, L.Relations l)] in
/-- Under `¬CH`, exactly `ℵ₁` countable models (all tiers) refutes the all-countable cardinal
form. -/
theorem not_allCountableCardinalVaughtConjectureFor_of_eq_aleph_one {φ : L.Sentenceω}
    (h : allCountableSpectrum φ = aleph 1) (hnCH : (aleph 1 : Cardinal.{v}) < continuum) :
    ¬ AllCountableCardinalVaughtConjectureFor φ := by
  rintro (h1 | h1)
  · rw [h] at h1
    exact absurd h1 (not_le.mpr (aleph0_lt_aleph_one))
  · rw [h] at h1
    exact absurd h1 (ne_of_lt hnCH)

end VaughtConjecture.Spectrum

end

end _Consolidated_003

-- Source: VaughtConjecture.Spectrum.Thinness
section _Consolidated_004

/-! # Thinness and the perfect-set form of Vaught's conjecture

`Spectrum.Sentence` handles the *cardinal* form, which `I(φ,ℵ₀) = ℵ₁` refutes only under
`¬CH`.  The CH-independent formulation is the *perfect-set* form: either countably many
countable models, or a perfect set of pairwise non-isomorphic countable models.

* `VaughtConjecturePerfectSetFor φ` (`ℕ`-tier, the conventional form): `I(φ,ℵ₀) ≤ ℵ₀` or a
  perfect set of pairwise non-isomorphic `ℕ`-models
  (`InfinitaryLogic`'s `Sentenceω.HasPerfectSetOfPairwiseNonisomorphicNatModels`).
* `AllCountableVaughtConjecturePerfectSetFor φ` (all carrier tiers): the perfect set may also
  live in a finite tier `Fin n` — a sentence with no infinite models can still have continuum
  many pairwise non-isomorphic one-element models — so refuting this variant from `ℕ`-tier
  thinness needs the explicit hypothesis `HasNoFiniteModels`.

`InfinitaryLogic.Descriptive.RankedThinness` supplies the standard route to `ℕ`-tier thinness
from a countable-ordinal rank (`ThinRankAnalysis`).  The adapter `thinRankAnalysisOfClassRank`
builds it from a rank on *isomorphism classes* of `ℕ`-models with (i) values `< ω₁` and
(ii) countable fibres — the same two inputs as the cardinal count — leaving exactly one new
obligation: (iii) the rank is **bounded on continuous Cantor isomorphism-antichains** (images of
Cantor space, hence compact, consisting of pairwise non-isomorphic models).  Note that (iii) is
antichain-relative: a rank bounded on *every* analytic subset of `ModelsOf φ` would be bounded
on `ModelsOf φ` itself, contradicting cofinal ranks.  For Knight's sentence the rank is the
stopping rank; (iii) is the open content (issue #1).

`not_vaughtConjecturePerfectSetFor_of_classRank` is the single-rank headline shape: one rank on
the isomorphism classes of `ℕ`-models with totality, countable fibres, cofinal range and
antichain-boundedness refutes the perfect-set form with no CH; the all-countable variant adds
`HasNoFiniteModels`.

**Terminology.**  "Thin" here is descriptive-set-theoretic: an equivalence relation is *thin*
when there is no perfect set of pairwise inequivalent elements — here, no perfect set of
pairwise non-isomorphic countable models.  For an `L_{ω₁ω}`-sentence this is
the usual *scatteredness* condition (on the `ℕ`-model tier; the all-countable formulation
additionally requires control of the finite tiers — the no-finite-model bridge above); the
identification of thinness with scatteredness in this form is as in Harrison-Trainor,
Theorem 6.3.  It is **unrelated** to the Knight–Millar notion of a computable *thin tree*,
where ordinal node ranks are bounded separately at each finite tree level: the shared word is
accidental, and no implication is intended in either direction.  Likewise, per-model effective
bounds such as `ρ(M) < ω₁^M` are potentially useful refinements but do not by themselves uniformly
bound `ρ` on a continuous Cantor antichain — the uniform antichain bound is the input
`ThinRankAnalysis` actually consumes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Spectrum

open FirstOrder Language Cardinal

universe u v

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- The perfect-set form of Vaught's conjecture for `φ` (`ℕ`-tier): countably many countable
models, or a perfect set of pairwise non-isomorphic `ℕ`-models. -/
def VaughtConjecturePerfectSetFor (φ : L.Sentenceω) : Prop :=
  natModelSpectrum φ ≤ ℵ₀ ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels

/-- The all-countable variant of the perfect-set form: countably many countable models over all
tiers, or a perfect set of pairwise non-isomorphic models in some carrier tier (`ℕ` or
`Fin n`, the latter via `InfinitaryLogic`'s
`Sentenceω.HasPerfectSetOfPairwiseNonisomorphicFinModels`). -/
def AllCountableVaughtConjecturePerfectSetFor (φ : L.Sentenceω) : Prop :=
  allCountableSpectrum φ ≤ ℵ₀ ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels ∨
    ∃ n : ℕ, φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n

/-- **Adapter.**  A rank on the isomorphism classes of `ℕ`-models of `φ` with values below
`ω₁`, countable fibres below `ω₁`, and bounded on a continuous injective Cantor **subcopy**
of every isomorphism-antichain yields a `ThinRankAnalysis` for the isomorphism relation on
`ModelsOf φ`.  The extension of the rank outside `ModelsOf φ` (by `0`) is hidden here. -/
noncomputable def thinRankAnalysisOfClassRank (φ : L.Sentenceω)
    (ρ : Quotient (isoSetoid φ) → Ordinal.{0})
    (hlt : ∀ q, ρ q < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {q // ρ q = δ})
    (hbdd : ∀ f : (ℕ → Bool) → StructureSpace L, Continuous f →
      ∀ hf : ∀ x, f x ∈ ModelsOf φ, (∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) →
        ∃ e : (ℕ → Bool) → (ℕ → Bool), Continuous e ∧ Function.Injective e ∧
          ∃ β < (aleph 1).ord, ∀ x,
            ρ (Quotient.mk (isoSetoid φ) ⟨f (e x), hf (e x)⟩) < β) :
    ThinRankAnalysis (structureIsoSetoid L) (ModelsOf φ) where
  rank c := open scoped Classical in
    if h : c ∈ ModelsOf φ then ρ (Quotient.mk (isoSetoid φ) ⟨c, h⟩) else 0
  rank_lt_omega1 c hc := by
    rw [dite_eq_left hc, ← ord_aleph]; exact hlt _
  fixedRankAntichains_countable α hα B hBA hrank hanti := by
    rw [← ord_aleph] at hα
    have := hfib α hα
    -- `B` injects into the fibre `{q // ρ q = α}` via the class of the code
    have hinj : Function.Injective
        (fun c : B => (⟨Quotient.mk (isoSetoid φ) ⟨c.1, hBA c.2⟩, by
          have := hrank c.1 c.2
          rwa [dite_eq_left (hBA c.2)] at this⟩ : {q // ρ q = α})) := by
      intro c₁ c₂ h
      have hq := Subtype.mk.inj h
      have hr : (isoSetoid φ).r ⟨c₁.1, hBA c₁.2⟩ ⟨c₂.1, hBA c₂.2⟩ := Quotient.exact hq
      exact Subtype.ext (hanti c₁.1 c₁.2 c₂.1 c₂.2 (isoSetoid_r_iff.mp hr))
    exact Set.countable_coe_iff.mp hinj.countable
  bounded_on_refined_cantor_antichains f hcont hmem hanti := by
    obtain ⟨e, hec, hei, β, hβ, hb⟩ := hbdd f hcont hmem hanti
    refine ⟨e, hec, hei, β, by rwa [ord_aleph] at hβ, fun x => ?_⟩
    rw [dite_eq_left (hmem (e x))]; exact hb x

/-- A countable-ordinal rank analysis of the isomorphism relation on the coded `ℕ`-models of
`φ` makes `φ` thin on them.  (`StructureSpace L` is Polish; the metric is chosen here, the
topology is unchanged.) -/
theorem isThinOnNatModels_of_thinRankAnalysis (φ : L.Sentenceω)
    (T : ThinRankAnalysis (structureIsoSetoid L) (ModelsOf φ)) : φ.IsThinOnNatModels := by
  let _ := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  exact T.isThinOn

/-- **The standard upper bound**: thinness of an `L_{ω₁ω}` sentence gives at most `ℵ₁`
isomorphism classes of `ℕ`-models, by witnessed Morley counting (at most `ℵ₁` classes or a
perfect set of pairwise non-isomorphic `ℕ`-models). -/
theorem natModelSpectrum_le_aleph_one_of_thin {φ : L.Sentenceω} (hthin : φ.IsThinOnNatModels) :
    natModelSpectrum φ ≤ aleph 1 :=
  (natModelSpectrum_le_aleph_one_or_perfectSet φ).resolve_right
    (Sentenceω.isThinOnNatModels_iff.mp hthin)

omit [Countable (Σ l, L.Relations l)] in
/-- Uncountably many `ℕ`-models and `ℕ`-tier thinness refute the perfect-set form, with no
continuum hypothesis. -/
theorem not_vaughtConjecturePerfectSetFor_of_thin {φ : L.Sentenceω}
    (h : ℵ₀ < natModelSpectrum φ) (hthin : φ.IsThinOnNatModels) :
    ¬ VaughtConjecturePerfectSetFor φ :=
  Sentenceω.not_perfectSetDichotomyNat_of_thin hthin h

omit [Countable (Σ l, L.Relations l)] in
/-- Uncountably many countable models, `ℕ`-tier thinness, and no finite models refute the
all-countable perfect-set form, with no continuum hypothesis. -/
theorem not_allCountableVaughtConjecturePerfectSetFor_of_thin {φ : L.Sentenceω}
    (h : ℵ₀ < allCountableSpectrum φ) (hthin : φ.IsThinOnNatModels)
    (hfin : HasNoFiniteModels φ) : ¬ AllCountableVaughtConjecturePerfectSetFor φ := by
  have hnat : ℵ₀ < natModelSpectrum φ := by
    simpa only [allCountableSpectrum_eq_natModelSpectrum hfin] using h
  exact Sentenceω.not_perfectSetDichotomyAllCountable_of_thin hthin hnat hfin

/-- **Single-rank headline shape.**  One rank on the isomorphism classes of the `ℕ`-models of
`φ` with totality, countable fibres, cofinal range and boundedness on Cantor
isomorphism-antichains gives `I(φ,ℵ₀) = ℵ₁` *and* thinness, hence refutes the perfect-set form
of Vaught's conjecture outright. -/
theorem not_vaughtConjecturePerfectSetFor_of_classRank (φ : L.Sentenceω)
    (ρ : Quotient (isoSetoid φ) → Ordinal.{0})
    (hlt : ∀ q, ρ q < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {q // ρ q = δ})
    (hcof : ∀ δ < (aleph 1).ord, ∃ q, δ < ρ q)
    (hbdd : ∀ f : (ℕ → Bool) → StructureSpace L, Continuous f →
      ∀ hf : ∀ x, f x ∈ ModelsOf φ, (∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) →
        ∃ e : (ℕ → Bool) → (ℕ → Bool), Continuous e ∧ Function.Injective e ∧
          ∃ β < (aleph 1).ord, ∀ x,
            ρ (Quotient.mk (isoSetoid φ) ⟨f (e x), hf (e x)⟩) < β) :
    ¬ VaughtConjecturePerfectSetFor φ := by
  refine not_vaughtConjecturePerfectSetFor_of_thin ?_ ?_
  · rw [natModelSpectrum_eq_aleph_one_of_rank φ ρ hlt hfib hcof]; exact aleph0_lt_aleph_one
  · exact isThinOnNatModels_of_thinRankAnalysis φ (thinRankAnalysisOfClassRank φ ρ hlt hfib hbdd)

/-- The all-countable variant of the single-rank headline, for a sentence without finite
models. -/
theorem not_allCountableVaughtConjecturePerfectSetFor_of_classRank (φ : L.Sentenceω)
    (hfin : HasNoFiniteModels φ)
    (ρ : Quotient (isoSetoid φ) → Ordinal.{0})
    (hlt : ∀ q, ρ q < (aleph 1).ord)
    (hfib : ∀ δ < (aleph 1).ord, Countable {q // ρ q = δ})
    (hcof : ∀ δ < (aleph 1).ord, ∃ q, δ < ρ q)
    (hbdd : ∀ f : (ℕ → Bool) → StructureSpace L, Continuous f →
      ∀ hf : ∀ x, f x ∈ ModelsOf φ, (∀ x y, x ≠ y → ¬ (structureIsoSetoid L).r (f x) (f y)) →
        ∃ e : (ℕ → Bool) → (ℕ → Bool), Continuous e ∧ Function.Injective e ∧
          ∃ β < (aleph 1).ord, ∀ x,
            ρ (Quotient.mk (isoSetoid φ) ⟨f (e x), hf (e x)⟩) < β) :
    ¬ AllCountableVaughtConjecturePerfectSetFor φ := by
  refine not_allCountableVaughtConjecturePerfectSetFor_of_thin ?_ ?_ hfin
  · rw [allCountableSpectrum_eq_natModelSpectrum hfin,
      natModelSpectrum_eq_aleph_one_of_rank φ ρ hlt hfib hcof]
    exact aleph0_lt_aleph_one
  · exact isThinOnNatModels_of_thinRankAnalysis φ (thinRankAnalysisOfClassRank φ ρ hlt hfib hbdd)

end VaughtConjecture.Spectrum

end

end _Consolidated_004
