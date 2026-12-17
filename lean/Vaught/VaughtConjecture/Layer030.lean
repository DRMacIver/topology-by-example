/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer005
public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer010
public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer025
public import VaughtConjecture.Layer026
public import VaughtConjecture.Layer027

/-!
# `VaughtConjecture.Layer030`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.Correspondence
section _Consolidated_001

/-! # Prop. 3.3.5: countable models of `T` ↔ countable models of `S^ω`, up to isomorphism

`Knight/Sentence.lean` gives the **pointwise** correspondence between `L`-structures satisfying
Knight's sentence `T` (`knightSentence`) and models of `S^ω` (`KnightRealization.IsModel`):
`toRealization M` / `structureOf R`, both directions, with round trips.  This file does the
**isomorphism-class bookkeeping**, so that the count `Spectrum.natModelSpectrum knightSentence`
(`I(T, ℵ₀)`, isomorphism classes of coded `ℕ`-models of `T`, `InfinitaryLogic`'s `isoSetoid`)
is the number of models of `S^ω` on the carrier `ℕ` up to isomorphism.

**Isomorphism of realizations.**  Generic: `TypeTower.Realization.IsIso R R' e` (`e : M ≃ N`
transports labels, `R'.eval (t.trans e) = R.eval t`), `Realization.Iso`, and the ambient setoid
`Realization.isoSetoid T α M` (`TypeTower/Basic.lean`).  Here `knightModelSetoid` is its pullback
to the `ℕ`-carrier models of `S^ω`, `KnightNatModel := {R : KnightRealization omegaStage ℕ //
R.IsModel}`.

**Transfer.**  An `L`-isomorphism `e : M ≃[knightLang] N` of structures satisfying `T` is an
isomorphism `toRealization M ≅ toRealization N` (`IsKnightModel.isIso_toRealization`); conversely
an isomorphism of realizations `R ≅ R'` is an `L`-isomorphism `structureOf R ≃[knightLang]
structureOf R'` (`IsIso.structureOfEquiv`), and an `L`-isomorphism of the structures of two
models is an isomorphism of the models (`IsIso.of_structureOf`).

**The bijection.**  `isoClassEquiv : Quotient (isoSetoid knightSentence) ≃ Quotient
knightModelSetoid`, built from `realizationOfCode` (decode, then `toRealization`) and
`codeOfModel` (`structureOf`, then `ofStructure`), each respecting isomorphism, inverse to each
other up to isomorphism by the round trips of `Knight/Sentence.lean`.  Hence
`natModelSpectrum_knightSentence : natModelSpectrum knightSentence = #(Quotient knightModelSetoid)`
(both sides in `Cardinal.{1}`: `knightLang : Language.{0, 1}`, so `StructureSpace knightLang :
Type 1`, and `S ω n : Type 1`, so `KnightRealization omegaStage ℕ : Type 1` — no lifts), and, with
`hasNoFiniteModels_knightSentence`, `allCountableSpectrum_knightSentence : allCountableSpectrum
knightSentence = natModelSpectrum knightSentence` (all carrier tiers agree with the `ℕ` tier).

**All tiers, by `codeModel`.**  For a countable model `R` of `S^ω` on any carrier,
`IsModel.codedClass hR := codeModel hR.realize_knightSentence : AllCodedIsoClasses knightSentence`;
isomorphic models have the same class (`codedClass_eq_of_iso`), models with the same class are
isomorphic (`iso_of_codedClass_eq`), and every class arises (`codedClass_surjective`).

The only structure-coding bridge not in `InfinitaryLogic` is `ofStructureEquiv`: an `L`-structure
on `ℕ` is `L`-isomorphic (by the identity) to the decoding of its own code — stated here
generically in `L` (candidate for `StructureSpace.ofStructure` in `InfinitaryLogic`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open FirstOrder Language Structure TypeTower Spectrum Cardinal
open scoped Lomega1omega

universe u v w w'

/-! ### Coding bridge: a structure on `ℕ` and the decoding of its code -/

section Coding

variable {L : Language.{u, v}} [L.IsRelational]

/-- An `L`-structure on `ℕ` is `L`-isomorphic, by the identity, to the decoding of its code
(`StructureSpace.ofStructure`): relation-wise the two agree (`toStructure_ofStructure`). -/
def ofStructureEquiv (inst : L.Structure ℕ) :
    @Language.Equiv L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure :=
  @Language.Equiv.mk L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure (Equiv.refl ℕ)
    (fun f => isEmptyElim f) (fun R xs => StructureSpace.toStructure_ofStructure inst R xs)

/-- A sentence holds in the decoding of the code of a structure on `ℕ` iff it holds in the
structure. -/
theorem realize_toStructure_ofStructure (inst : L.Structure ℕ) (φ : L.Sentenceω) :
    @Sentenceω.Realize L φ ℕ (StructureSpace.ofStructure inst).toStructure ↔
      @Sentenceω.Realize L φ ℕ inst :=
  (@LomegaEquiv.of_equiv L ℕ ℕ inst (StructureSpace.ofStructure inst).toStructure
    (ofStructureEquiv inst) φ).symm

end Coding

/-! ### Isomorphism transfer between structures and realizations -/

section Transfer

variable {M : Type w} {N : Type w'}

/-- **Structures to realizations.**  An `L`-isomorphism of structures satisfying (the
uniqueness clause of) `T` is an isomorphism of their realizations. -/
theorem IsKnightModel.isIso_toRealization {instM : knightLang.Structure M}
    {instN : knightLang.Structure N} (hM : IsKnightModel M) (hN : IsKnightModel N)
    (e : M ≃[knightLang] N) :
    (toRealization M).IsIso (toRealization N) e.toEquiv := by
  intro n t
  have key : ∀ p : S Ordinal.omega0 n,
      Holds p ⇑(t.trans e.toEquiv.toEmbedding) ↔ Holds p ⇑t := fun p =>
    StrongHomClass.map_rel e p ⇑t
  cases h : (toRealization M).eval t with
  | none =>
    rw [toRealization_eval_eq_none_iff] at h ⊢
    exact fun p hp => h p ((key p).mp hp)
  | some p =>
    exact (hN.eval_eq_some_iff _ p).mpr ((key p).mpr ((hM.eval_eq_some_iff t p).mp h))

/-- **Realizations to structures.**  An isomorphism of realizations is an `L`-isomorphism of
their structures (no model hypothesis needed). -/
def KnightRealization.IsIso.structureOfEquiv {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} {e : M ≃ N} (h : R.IsIso R' e) :
    @Language.Equiv knightLang M N (structureOf R) (structureOf R') :=
  @Language.Equiv.mk knightLang M N (structureOf R) (structureOf R') e (fun f => isEmptyElim f)
    fun {n} p xs => by
      change (∃ hi : Function.Injective (⇑e ∘ xs), R'.eval ⟨⇑e ∘ xs, hi⟩ = some p) ↔
        ∃ hi : Function.Injective xs, R.eval ⟨xs, hi⟩ = some p
      constructor
      · rintro ⟨hi, hp⟩
        exact ⟨hi.of_comp, (h ⟨xs, hi.of_comp⟩).symm.trans hp⟩
      · rintro ⟨hi, hp⟩
        exact ⟨e.injective.comp hi, (h ⟨xs, hi⟩).trans hp⟩

/-- **Structures of models to models.**  An `L`-isomorphism between the structures of two
models of `S^ω` is an isomorphism of the models (through the round trip
`toRealization_structureOf_eval`). -/
theorem KnightRealization.IsIso.of_structureOf {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel)
    (e : @Language.Equiv knightLang M N (structureOf R) (structureOf R')) :
    R.IsIso R' (@Language.Equiv.toEquiv knightLang M N (structureOf R) (structureOf R') e) := by
  intro n t
  have h := (IsKnightModel.isIso_toRealization hR.isKnightModel hR'.isKnightModel e) t
  rwa [toRealization_structureOf_eval, toRealization_structureOf_eval] at h

/-- Under `T`, the structure of the realization of `M` is `L`-isomorphic to `M` by the identity
(`holds_structureOf_toRealization`). -/
def IsKnightModel.structureOfToRealizationEquiv {inst : knightLang.Structure M}
    (h : IsKnightModel M) :
    @Language.Equiv knightLang M M (structureOf (toRealization M)) inst :=
  @Language.Equiv.mk knightLang M M (structureOf (toRealization M)) inst (Equiv.refl M)
    (fun f => isEmptyElim f) fun p xs => (holds_structureOf_toRealization h p xs).symm

end Transfer

/-! ### `ℕ`-carrier models of `S^ω` up to isomorphism, and the bijection with `I(T, ℵ₀)` -/

/-- The models of `S^ω` on the carrier `ℕ`. -/
abbrev KnightNatModel : Type 1 := {R : KnightRealization omegaStage ℕ // R.IsModel}

/-- **Models of `S^ω` on `ℕ` up to isomorphism**: the ambient `Realization.isoSetoid` pulled
back to the models. -/
noncomputable def knightModelSetoid : Setoid KnightNatModel :=
  (Realization.isoSetoid knightTower omegaStage ℕ).comap Subtype.val

theorem knightModelSetoid_r_iff {R R' : KnightNatModel} :
    knightModelSetoid.r R R' ↔ Nonempty (R.1.Iso R'.1) := Iff.rfl

/-- A coded `ℕ`-model of `T` decodes to a structure satisfying the clauses of `T`. -/
theorem isKnightModel_of_mem (c : ModelsOf knightSentence) :
    @IsKnightModel ℕ c.1.toStructure :=
  (@realize_knightSentence_iff ℕ c.1.toStructure).mp c.2

/-- Decode a coded `ℕ`-model of `T` and take its realization: a model of `S^ω` on `ℕ`. -/
noncomputable def realizationOfCode (c : ModelsOf knightSentence) : KnightNatModel :=
  ⟨@toRealization ℕ c.1.toStructure, @isModel_toRealization_of_realize ℕ c.1.toStructure c.2⟩

/-- The structure of a model of `S^ω` on `ℕ`, coded: a coded `ℕ`-model of `T`. -/
noncomputable def codeOfModel (R : KnightNatModel) : ModelsOf knightSentence :=
  ⟨StructureSpace.ofStructure (structureOf R.1),
    (realize_toStructure_ofStructure (structureOf R.1) knightSentence).mpr
      R.2.realize_knightSentence⟩

theorem codeOfModel_val (R : KnightNatModel) :
    (codeOfModel R).1 = StructureSpace.ofStructure (structureOf R.1) := rfl

/-- The decoded structure of the code of an `ℕ`-model of `S^ω` (isomorphic to `structureOf R.1`
by the identity, `ofStructureEquiv`). -/
noncomputable abbrev codeStructure (R : KnightNatModel) : knightLang.Structure ℕ :=
  (StructureSpace.ofStructure (structureOf R.1)).toStructure

/-- `realizationOfCode` respects isomorphism. -/
theorem realizationOfCode_rel {c₁ c₂ : ModelsOf knightSentence}
    (h : (isoSetoid knightSentence).r c₁ c₂) :
    knightModelSetoid.r (realizationOfCode c₁) (realizationOfCode c₂) := by
  obtain ⟨e⟩ := isoSetoid_r_iff.mp h
  exact ⟨⟨@Language.Equiv.toEquiv knightLang ℕ ℕ c₁.1.toStructure c₂.1.toStructure e,
    (isKnightModel_of_mem c₁).isIso_toRealization (isKnightModel_of_mem c₂) e⟩⟩

/-- `codeOfModel` respects isomorphism. -/
theorem codeOfModel_rel {R R' : KnightNatModel} (h : knightModelSetoid.r R R') :
    (isoSetoid knightSentence).r (codeOfModel R) (codeOfModel R') := by
  obtain ⟨⟨e, he⟩⟩ := h
  refine isoSetoid_r_iff.mpr ⟨?_⟩
  -- code R ≃ structureOf R ≃ structureOf R' ≃ code R'
  exact @Language.Equiv.comp knightLang ℕ ℕ (codeStructure R) (structureOf R'.1) ℕ
    (codeStructure R') (ofStructureEquiv (structureOf R'.1))
    (@Language.Equiv.comp knightLang ℕ ℕ (codeStructure R) (structureOf R.1) ℕ
      (structureOf R'.1) (KnightRealization.IsIso.structureOfEquiv he)
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf R.1) (codeStructure R)
        (ofStructureEquiv (structureOf R.1))))

/-- Isomorphism classes of coded `ℕ`-models of `T` to isomorphism classes of `ℕ`-models of
`S^ω`. -/
noncomputable def classOfCode :
    Quotient (isoSetoid knightSentence) → Quotient knightModelSetoid :=
  Quotient.map realizationOfCode fun _ _ h => realizationOfCode_rel h

/-- Isomorphism classes of `ℕ`-models of `S^ω` to isomorphism classes of coded `ℕ`-models of
`T`. -/
noncomputable def classOfModel :
    Quotient knightModelSetoid → Quotient (isoSetoid knightSentence) :=
  Quotient.map codeOfModel fun _ _ h => codeOfModel_rel h

/-- **Prop. 3.3.5, isomorphism classes**: the countable (`ℕ`-carrier) models of `T` up to
isomorphism are in bijection with the models of `S^ω` on `ℕ` up to isomorphism. -/
noncomputable def isoClassEquiv :
    Quotient (isoSetoid knightSentence) ≃ Quotient knightModelSetoid where
  toFun := classOfCode
  invFun := classOfModel
  left_inv := by
    refine Quotient.ind fun c => Quotient.sound ?_
    refine isoSetoid_r_iff.mpr ⟨?_⟩
    -- code (structureOf (toRealization c)) ≃ structureOf (toRealization c) ≃ c
    exact @Language.Equiv.comp knightLang ℕ ℕ (codeStructure (realizationOfCode c))
      (structureOf (@toRealization ℕ c.1.toStructure)) ℕ c.1.toStructure
      (isKnightModel_of_mem c).structureOfToRealizationEquiv
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf (@toRealization ℕ c.1.toStructure))
        (codeStructure (realizationOfCode c)) (ofStructureEquiv _))
  right_inv := by
    refine Quotient.ind fun R => Quotient.sound ?_
    refine ⟨⟨Equiv.refl ℕ, fun t => ?_⟩⟩
    -- toRealization (code (structureOf R)) ≅ toRealization (structureOf R) = R
    have h := (IsKnightModel.isIso_toRealization (isKnightModel_of_mem (codeOfModel R))
      R.2.isKnightModel
      (@Language.Equiv.symm knightLang ℕ ℕ (structureOf R.1) (codeStructure R)
        (ofStructureEquiv _))) t
    rw [toRealization_structureOf_eval] at h
    exact h

/-- **`I(T, ℵ₀)` is the number of models of `S^ω` on `ℕ` up to isomorphism** (the transfer
#61 consumes).  Both sides live in `Cardinal.{1}` (`knightLang : Language.{0, 1}`;
`S ω n : Type 1`); no universe lifts are involved. -/
theorem natModelSpectrum_knightSentence :
    natModelSpectrum knightSentence = #(Quotient knightModelSetoid) :=
  mk_congr isoClassEquiv

/-- **All carrier tiers agree with the `ℕ` tier**: `T` has no finite models
(`hasNoFiniteModels_knightSentence`), so `allCountableSpectrum_eq_natModelSpectrum` applies. -/
theorem allCountableSpectrum_knightSentence :
    allCountableSpectrum knightSentence = natModelSpectrum knightSentence :=
  allCountableSpectrum_eq_natModelSpectrum hasNoFiniteModels_knightSentence

/-- The all-tier count is the number of models of `S^ω` on `ℕ` up to isomorphism. -/
theorem allCountableSpectrum_knightSentence_eq_mk :
    allCountableSpectrum knightSentence = #(Quotient knightModelSetoid) :=
  allCountableSpectrum_knightSentence.trans natModelSpectrum_knightSentence

/-! ### All countable carriers, through `codeModel` -/

section Coded

variable {M N : Type} [Countable M] [Countable N]

/-- The coded isomorphism class (`AllCodedIsoClasses knightSentence`) of a countable model of
`S^ω`: `codeModel` of its structure. -/
noncomputable def KnightRealization.IsModel.codedClass {R : KnightRealization omegaStage M}
    (hR : R.IsModel) : AllCodedIsoClasses knightSentence :=
  @codeModel knightLang _ knightSentence M (structureOf R) _ hR.realize_knightSentence

/-- Isomorphic countable models of `S^ω` have the same coded class. -/
theorem KnightRealization.IsModel.codedClass_eq_of_iso {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel) {e : M ≃ N}
    (h : R.IsIso R' e) : hR.codedClass = hR'.codedClass :=
  @codeModel_eq_of_iso knightLang _ knightSentence M N (structureOf R) (structureOf R') _ _
    hR.realize_knightSentence hR'.realize_knightSentence
    (KnightRealization.IsIso.structureOfEquiv h)

/-- Countable models of `S^ω` with the same coded class are isomorphic. -/
theorem KnightRealization.IsModel.iso_of_codedClass_eq {R : KnightRealization omegaStage M}
    {R' : KnightRealization omegaStage N} (hR : R.IsModel) (hR' : R'.IsModel)
    (h : hR.codedClass = hR'.codedClass) : Nonempty (R.Iso R') := by
  obtain ⟨e⟩ := @iso_of_codeModel_eq knightLang _ knightSentence M N (structureOf R)
    (structureOf R') _ _ hR.realize_knightSentence hR'.realize_knightSentence h
  exact ⟨⟨@Language.Equiv.toEquiv knightLang M N (structureOf R) (structureOf R') e,
    KnightRealization.IsIso.of_structureOf hR hR' e⟩⟩

/-- **Every coded isomorphism class of countable models of `T` arises** from a countable model
of `S^ω`. -/
theorem KnightRealization.IsModel.codedClass_surjective (q : AllCodedIsoClasses knightSentence) :
    ∃ (M : Type) (_ : Countable M) (R : KnightRealization omegaStage M) (hR : R.IsModel),
      hR.codedClass = q := by
  obtain ⟨M, inst, hcount, hφ, rfl⟩ := codeModel_surjective q
  refine ⟨M, hcount, @toRealization M inst, @isModel_toRealization_of_realize M inst hφ, ?_⟩
  exact @codeModel_eq_of_iso knightLang _ knightSentence M M
    (structureOf (@toRealization M inst)) inst _ _ _ hφ
    ((@realize_knightSentence_iff M inst).mp hφ).structureOfToRealizationEquiv

end Coded

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ClassTruth
section _Consolidated_002

/-! # Infinitary truth on actual model classes

Satisfaction descends to isomorphism classes through the sentence/model
correspondence alone. No receiving, terminal classification or stopping-rank
theorem enters. The historical namespace is retained for compatibility.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration
open TypeTower FirstOrder Language

/-- These are the isomorphism classes counted by Knight's sentence, via
`isoClassEquiv`; no second equivalence relation is introduced. -/
abbrev Classes := Quotient knightModelSetoid

/-- Infinitary truth descends to isomorphism classes by ordinary isomorphism
invariance of satisfaction. -/
def realizes (φ : knightLang.Sentenceω) : Classes → Prop :=
  Quotient.lift (fun R : KnightNatModel =>
    @Sentenceω.Realize knightLang φ ℕ (structureOf R.1)) (by
      intro R S h
      obtain ⟨e⟩ := knightModelSetoid_r_iff.mp h
      exact propext (@LomegaEquiv.of_equiv knightLang ℕ ℕ
        (structureOf R.1) (structureOf S.1)
        (KnightRealization.IsIso.structureOfEquiv e.2) φ))

@[simp] theorem realizes_mk (φ : knightLang.Sentenceω) (R : KnightNatModel) :
    realizes φ (Quotient.mk knightModelSetoid R) ↔
      @Sentenceω.Realize knightLang φ ℕ (structureOf R.1) := Iff.rfl

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthProlongationInterface
section _Consolidated_003

/-! # The growth continuation obligation, without characteristic compatibility

This interface states only the implication consumed by terminal counting. Its equivalence
with the characteristic-phrased boundary remains in `GrowthProlongationBoundary`, downstream
of the interface. Neither a continuation producer nor expansion uniqueness is assumed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

/-- Lemma 5.5.1 in the paper's operational vocabulary: an infinity anchor
(non-hollowness) plus unbounded top grade produces the next-block expansion. -/
def GrowthAnchorProlongationAt {M : Type w} {rho : Ordinal.{0}}
    (W : KnightRealization (blockStage rho) M) : Prop :=
  (¬ W.IsHollow ∧ W.HasTopGradeGrowth) →
    W.ProlongsToIn IsModelClass (blockStage_le_succ rho)

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ProvisionalRatchet
section _Consolidated_004

/-! # Lemma 5.3.7: the provisional-value ratchet, and stable-value functionality

Knight's Lemma 5.3.7: if `p` is the
exact restriction of `q`, then for every cell `Ξ` of `p`, either `p⁺(Ξ) = q⁺(Ξ)` or
`q⁺(Ξ) ≥ α + K^p`.  Consequently the stabilization sets of Def. 5.3.9 are ratcheted in the
labelled-cover poset (`isRatcheted_stableSet`), Cor. 5.3.8's dominating ⇒ coinitial upgrade
applies, and the stabilized value is unique (`StabilizesTo.unique`, `HasStableValue.unique`).

**The argument** (the paper's Case 2 made exact in the faithful `⇒`).  `Ξ' := toCell Ξ`,
`K := K^p ≤ K^q`.  Clause 1 and the `q`-cap case are immediate.  If `q` is in the band case
with witness `Θ` (full scope, grade `K^q`, `z := E_q(Θ)(Ξ') = ofOrd β'`, `fp β' = j`) and `p` has
a witness `Ψ` (full scope in `p`, grade `K`), then `Ψ' := toCell Ψ` lies below `Θ`, and
consistency of the rows gives the locality transform `E_q(Ψ') ⇒ min(E_q(Θ) ∘ incl, y)`,
`y := E_q(Θ)(Ψ')`, with witnesses `g, σ`; `E_q(Ψ')` is `E_p(Ψ)` on the cells of `p`.  Reading it
at `Ψ'` gives `y ≤ g K`.
* If `y ≤ z`: `y` is self-visible at `K` (orderly), `¬cap_q` at `Σ := Ψ'` gives
  `z < y ⊔⁺_{K^q} K^q`, so `z` sits in the band of `y` with finite part `≥ K`: `j ≥ K`.
* If `z < y`: reading the transform at `Ξ'` gives `z = min(σ t, g (grade Ξ))`, `t := E_p(Ψ)(Ξ)`;
  the `g`-branch is impossible (`z < y ≤ g K ≤ g (grade Ξ)`), so `z = σ t ≤ g K`.
  - `p` band `i`: clause 5 transports `t = t ⊔⁺_K i` to `z = z ⊔⁺_K i`: `j = i` or `j ≥ K`.
  - `p` cap with `Σ`, `u := E_p(Ψ)(Σ)`, `u ⊔⁺_K K ≤ t`: `σ u ≤ σ t = z < g K`, clause 5 gives
    `(σ u) ⊔⁺_K K ≤ z`; the row values at `∞`-cells are not `-∞`, which forces
    `E_q(Θ)(Sg) = σ u ≠ -∞`; `¬cap_q` at `Sg` gives `z < (σ u) ⊔⁺_{K^q} K^q`; band position
    yields `j ≥ K`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

/-! ### Ordinal band arithmetic -/

namespace Value

theorem le_finitePart_of_ge_of_lt {μ z : Ordinal.{0}} {K : ℕ}
    (h1 : limitPart μ + K ≤ z) {K' : ℕ} (h2 : z < limitPart μ + K') : K ≤ finitePart z := by
  have hlp : limitPart μ ≤ z := (le_add_of_nonneg_right zero_le).trans h1
  have hlim := limitPart_eq_of_le_of_lt hlp h2
  have hz := decomposition z
  rw [← hz, hlim] at h1
  exact (Nat.cast_le (α := Ordinal.{0})).mp ((add_le_add_iff_left _).mp h1)

/-- **Band position**: if `μ ⊔⁺_K K ≤ z < μ ⊔⁺_{K'} K'` with `K ≤ K'`, then `K ≤ finitePart z`. -/
theorem le_finitePart_of_visReplace_le_of_lt {μ z : Ordinal.{0}} {K K' : ℕ} (hK : K ≤ K')
    (hlo : visibilityReplace μ K K ≤ z) (hhi : z < visibilityReplace μ K' K') :
    K ≤ finitePart z := by
  unfold visibilityReplace ordinalReplace at hlo hhi
  by_cases hμK' : finitePart μ < K'
  · rw [ite_eq_left hμK'] at hhi
    by_cases hμK : finitePart μ < K
    · rw [ite_eq_left hμK] at hlo
      exact le_finitePart_of_ge_of_lt hlo hhi
    · rw [ite_eq_right hμK] at hlo
      have hlp : limitPart μ ≤ z := (limitPart_le μ).trans hlo
      have hlim := limitPart_eq_of_le_of_lt hlp hhi
      exact (not_lt.mp hμK).trans (finitePart_le_of_le hlim.symm hlo)
  · rw [ite_eq_right hμK'] at hhi
    have hμK : ¬ finitePart μ < K := fun h => hμK' (h.trans_le hK)
    rw [ite_eq_right hμK] at hlo
    exact absurd (hlo.trans_lt hhi) (lt_irrefl μ)

/-- A self-visible label that is neither `-∞` nor `∞` is an ordinal with finite part `≥ K`. -/
theorem exists_ordinal_of_selfVis {v : ExtOrd} {K : ℕ} (h : extVisibilityReplace v K K = v)
    (hbot : v ≠ ⊥) (htop : v ≠ ⊤) : ∃ μ : Ordinal.{0}, v = ofOrd μ ∧ K ≤ finitePart μ := by
  rcases (extVisibilityReplace_self_iff v K).mp h with rfl | rfl | ⟨μ, rfl, hμ⟩
  · exact absurd rfl hbot
  · exact absurd rfl htop
  · exact ⟨μ, rfl, hμ⟩

end Value

/-! ### Row values at `∞`-cells are not `-∞` -/

namespace StageType

variable {α : Ordinal.{0}} {m n : ℕ}

/-! ### Lemma 5.3.7 for a face restriction -/

open CellScheme.restrictFace (toCell belowMap)

variable {q : S α n} {f : Fin m ↪ Fin n} {hr : Finset.univ.image f ∈ q.scheme.scheme.plan}

/-- A full-scope cell of the restriction has, in `q`, the scope `image f univ`. -/
theorem scope_toCell_of_full (Ψ : Cell (q.scheme.scheme.restrictFace f hr))
    (hsc : (q.scheme.scheme.restrictFace f hr).scope Ψ = Finset.univ) :
    q.scheme.scheme.scope (toCell q.scheme.scheme f hr Ψ) = Finset.univ.image f := by
  rw [← CellScheme.restrictFace.image_scope_restrictFace q.scheme.scheme f hr Ψ, hsc]

/-- A full-scope witness of the restriction lies below a full-scope cell of `q` of at least
its grade. -/
theorem gradedLe_toCell_of_full (Ψ : Cell (q.scheme.scheme.restrictFace f hr))
    (hsc : (q.scheme.scheme.restrictFace f hr).scope Ψ = Finset.univ)
    {Θ : Cell q.scheme.scheme} (hscΘ : q.scheme.scheme.scope Θ = Finset.univ)
    (hgr : (q.scheme.scheme.restrictFace f hr).grade Ψ ≤ q.scheme.scheme.grade Θ) :
    GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ψ)) (q.scheme.scheme.cell Θ) := by
  refine ⟨?_, ?_⟩
  · change q.scheme.scheme.scope (toCell q.scheme.scheme f hr Ψ) ⊆ q.scheme.scheme.scope Θ
    rw [scope_toCell_of_full Ψ hsc, hscΘ]
    exact Finset.subset_univ _
  · exact hgr

/-- **The `y ≤ z` half**: the row of the `q`-witness `Θ` at the restricted witness `Ψ'` (self-
visible at `K^p`) lies below `z`; `¬cap_q` at `Ψ'` then puts `z` in the band of `y` with finite
part `≥ K^p`. -/
theorem band_ge_of_row_le {Θ Ψ' Ξ' : Cell q.scheme.scheme}
    (hΞ'Θ : GradedLe (q.scheme.scheme.cell Ξ') (q.scheme.scheme.cell Θ))
    (hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ))
    (hscΘ : q.scheme.scheme.scope Θ = Finset.univ) (hgrΘ : q.scheme.scheme.grade Θ = q.topGrade)
    (hΘtop : q.label Θ = ⊤) (hΨ'top : q.label Ψ' = ⊤) {K : ℕ}
    (hgrΨ' : q.scheme.scheme.grade Ψ' = K) (hK : K ≤ q.topGrade)
    (hcapq : ¬ q.ProvisionalCap Ξ') {β' : Ordinal.{0}}
    (hz : q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩ = ofOrd β')
    (hyz : q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ ≤ q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩) :
    K ≤ finitePart β' := by
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  have hself : extVisibilityReplace y K K = y := by
    have h := q.scheme.rows.orderly Θ ⟨Ψ', hΨ'Θ⟩
    change y = extVisibilityReplace y (q.scheme.scheme.grade Ψ') (q.scheme.scheme.grade Ψ') at h
    rw [hgrΨ'] at h
    exact h.symm
  have hnotcap : ¬ extVisibilityReplace y q.topGrade q.topGrade ≤
      q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩ := fun hle =>
    hcapq ⟨Θ, hΞ'Θ, ⟨Ψ', hΨ'Θ⟩, hscΘ, hgrΘ, hΘtop, hΨ'top, hle⟩
  have hybot : y ≠ ⊥ := by
    intro hb
    rw [hb] at hnotcap
    exact hnotcap (by simp)
  have hytop : y ≠ ⊤ := by
    intro ht
    rw [ht, hz] at hyz
    exact absurd hyz (by simp)
  obtain ⟨μ, hμ, hKμ⟩ := exists_ordinal_of_selfVis hself hybot hytop
  rw [hμ, hz, ofOrd_le_ofOrd] at hyz
  rw [hμ, hz, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hnotcap
  have hlo : visibilityReplace μ K K ≤ β' := by
    rw [(visibilityReplace_self_iff μ K).mpr hKμ]
    exact hyz
  exact le_finitePart_of_visReplace_le_of_lt hK hlo (not_le.mp hnotcap)

/-- The transform data of the locality of `E_q(Θ)` at `Ψ'`, read at a cell `d` below `Ψ'`:
`min (E_q Θ d) y = min (σ (E_q Ψ' d)) (g (grade d))`, together with `y ≤ g (grade Ψ')`. -/
theorem locality_data {Θ Ψ' : Cell q.scheme.scheme}
    (hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ)) :
    ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd),
      (∀ n m : ℕ, n < m → g m ≤ g n) ∧ Monotone σ ∧
      (∀ (a : ExtOrd) (k : ℕ), σ a ≤ g k → ∀ i : ℕ, i ≤ k →
        σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i) ∧
      (∀ d : q.scheme.scheme.below (q.scheme.scheme.cell Ψ'),
        min (q.scheme.rows.E Θ ⟨d.1, d.2.trans hΨ'Θ⟩) (q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩) =
          min (σ (q.scheme.rows.E Ψ' d)) (g (q.scheme.scheme.grade d.1))) ∧
      q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ ≤ g (q.scheme.scheme.grade Ψ') := by
  obtain ⟨g, σ, hganti, -, -, hσmono, hσ5, hloc⟩ := (q.scheme.consistent Θ).locality ⟨Ψ', hΨ'Θ⟩
  refine ⟨g, σ, hganti, hσmono, hσ5, fun d => hloc d, ?_⟩
  have h := hloc ⟨Ψ', GradedLe.refl _⟩
  change min (q.scheme.rows.E Θ ⟨Ψ', _⟩) (q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩) =
    min (σ (q.scheme.rows.E Ψ' ⟨Ψ', GradedLe.refl _⟩)) (g (q.scheme.scheme.grade Ψ')) at h
  rw [min_self] at h
  rw [h]
  exact min_le_right _ _

/-- **Lemma 5.3.7, band/band core**: `p` in the band case with index `i`, `q` in the band case
with index `j` (`¬cap` on both sides): `i = j` or `K^p ≤ j`. -/
theorem ratchet_core_band (Ξ : Cell (q.scheme.scheme.restrictFace f hr))
    (htop : (q.restrictFace f hr).label Ξ = ⊤)
    (hcapp : ¬ (q.restrictFace f hr).ProvisionalCap Ξ) {i : ℕ}
    (hbandp : (q.restrictFace f hr).ProvisionalBand Ξ i)
    (hcapq : ¬ q.ProvisionalCap (toCell q.scheme.scheme f hr Ξ)) {j : ℕ}
    (hbandq : q.ProvisionalBand (toCell q.scheme.scheme f hr Ξ) j) :
    i = j ∨ (q.restrictFace f hr).topGrade ≤ j := by
  obtain ⟨Ψ, hΞΨ, hscΨ, hgrΨ, hΨtop, heqp⟩ := hbandp
  obtain ⟨Θ, hΞ'Θ, hscΘ, hgrΘ, hΘtop, heqq⟩ := hbandq
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  set K := (q.restrictFace f hr).topGrade with hK
  -- the restricted witness in q
  set Ψ' := toCell q.scheme.scheme f hr Ψ with hΨ'
  have hgrΨ' : q.scheme.scheme.grade Ψ' = K := hgrΨ
  have hΨ'top : q.label Ψ' = ⊤ := hΨtop
  have hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ) :=
    gradedLe_toCell_of_full Ψ hscΨ hscΘ (by rw [hgrΘ]; exact hgrΨ ▸ hKle)
  have hΞ'Ψ' : GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ξ))
      (q.scheme.scheme.cell Ψ') := CellScheme.restrictFace.gradedLe_of_restrictFace _ f hr hΞΨ
  obtain ⟨g, σ, hganti, hσmono, hσ5, hloc, hyg⟩ := locality_data (Θ := Θ) hΨ'Θ
  -- values
  set z := q.scheme.rows.E Θ ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Θ⟩ with hz
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  set t := (q.restrictFace f hr).scheme.rows.E Ψ ⟨Ξ, hΞΨ⟩ with ht
  have hloc_Ξ := hloc ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Ψ'⟩
  change min z y = min (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
    at hloc_Ξ
  rw [hgrΨ'] at hyg
  obtain ⟨β', hzβ, hfp', hj⟩ :=
    ProvisionalBand.exists_ordinal (show q.label (toCell q.scheme.scheme f hr Ξ) = ⊤ from htop)
      hcapq hΞ'Θ hscΘ hgrΘ hΘtop heqq
  obtain ⟨τ, htτ, hfpτ, hi⟩ :=
    ProvisionalBand.exists_ordinal htop hcapp hΞΨ hscΨ hgrΨ hΨtop heqp
  rcases le_or_gt y z with hyz | hzy
  · right
    rw [hj]
    exact band_ge_of_row_le hΞ'Θ hΨ'Θ hscΘ hgrΘ hΘtop hΨ'top hgrΨ' hKle hcapq hzβ hyz
  · -- z < y: the minimum on the left is z, the one on the right is σ t
    have hgrΞ : q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ) ≤ K := by
      have h2 : (q.restrictFace f hr).scheme.scheme.grade Ξ ≤
          (q.restrictFace f hr).scheme.scheme.grade Ψ := hΞΨ.2
      rw [hgrΨ] at h2
      exact h2
    have hgle : g K ≤ g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)) := by
      rcases hgrΞ.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    rw [min_eq_left hzy.le] at hloc_Ξ
    have hzσ : z = σ t := by
      rcases le_total (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ))) with
        hle | hle
      · rw [min_eq_left hle] at hloc_Ξ
        exact hloc_Ξ
      · rw [min_eq_right hle] at hloc_Ξ
        exact absurd hloc_Ξ (lt_of_lt_of_le hzy (hyg.trans hgle)).ne
    have hσt : σ t ≤ g K := hzσ ▸ (hzy.le.trans hyg)
    have hiK : i ≤ K := (hi ▸ hfpτ).le
    have h5 := hσ5 t K hσt i hiK
    rw [← heqp] at h5
    -- h5 : σ t = extVisibilityReplace (σ t) K i, i.e. z = z ⊔⁺_K i
    have hzβ' : z = ofOrd β' := hzβ
    rw [← hzσ, hzβ', extVisibilityReplace_ofOrd] at h5
    have hβ'eq : β' = visibilityReplace β' K i := ofOrd_inj.mp h5
    by_cases hlt : finitePart β' < K
    · left
      unfold visibilityReplace ordinalReplace at hβ'eq
      rw [ite_eq_left hlt] at hβ'eq
      have hcast : (i : Ordinal.{0}) = (finitePart β' : Ordinal.{0}) :=
        add_left_cancel (hβ'eq.symm.trans (decomposition β').symm)
      have : i = finitePart β' := by exact_mod_cast hcast
      omega
    · right
      rw [hj]
      exact not_lt.mp hlt

/-- **Lemma 5.3.7, cap/band core**: `p` in the cap case, `q` in the band case with index `j`:
`K^p ≤ j`. -/
theorem ratchet_core_cap (Ξ : Cell (q.scheme.scheme.restrictFace f hr))
    (htop : (q.restrictFace f hr).label Ξ = ⊤)
    (hcapp : (q.restrictFace f hr).ProvisionalCap Ξ)
    (hcapq : ¬ q.ProvisionalCap (toCell q.scheme.scheme f hr Ξ)) {j : ℕ}
    (hbandq : q.ProvisionalBand (toCell q.scheme.scheme f hr Ξ) j) :
    (q.restrictFace f hr).topGrade ≤ j := by
  obtain ⟨Ψ, hΞΨ, Sg, hscΨ, hgrΨ, hΨtop, hSgtop, hcapineq⟩ := hcapp
  obtain ⟨Θ, hΞ'Θ, hscΘ, hgrΘ, hΘtop, heqq⟩ := hbandq
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  set K := (q.restrictFace f hr).topGrade with hK
  set Ψ' := toCell q.scheme.scheme f hr Ψ with hΨ'
  have hgrΨ' : q.scheme.scheme.grade Ψ' = K := hgrΨ
  have hΨ'top : q.label Ψ' = ⊤ := hΨtop
  have hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ) :=
    gradedLe_toCell_of_full Ψ hscΨ hscΘ (by rw [hgrΘ]; exact hgrΨ ▸ hKle)
  have hΞ'Ψ' : GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ξ))
      (q.scheme.scheme.cell Ψ') := CellScheme.restrictFace.gradedLe_of_restrictFace _ f hr hΞΨ
  -- the cap cell Σ, transported
  set Sg' : q.scheme.scheme.below (q.scheme.scheme.cell Ψ') := belowMap q.scheme.scheme f hr Ψ Sg
    with hSg'
  have hSg'top : q.label Sg'.1 = ⊤ := hSgtop
  have hgrSg : q.scheme.scheme.grade Sg'.1 ≤ K := by
    have h2 : (q.restrictFace f hr).scheme.scheme.grade Sg.1 ≤
        (q.restrictFace f hr).scheme.scheme.grade Ψ := Sg.2.2
    rw [hgrΨ] at h2
    exact h2
  obtain ⟨g, σ, hganti, hσmono, hσ5, hloc, hyg⟩ := locality_data (Θ := Θ) hΨ'Θ
  set z := q.scheme.rows.E Θ ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Θ⟩ with hz
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  set t := (q.restrictFace f hr).scheme.rows.E Ψ ⟨Ξ, hΞΨ⟩ with ht
  set u := (q.restrictFace f hr).scheme.rows.E Ψ Sg with hu
  set s := q.scheme.rows.E Θ ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩ with hs
  have hloc_Ξ := hloc ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Ψ'⟩
  change min z y = min (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
    at hloc_Ξ
  have hloc_Sg := hloc Sg'
  change min s y = min (σ u) (g (q.scheme.scheme.grade Sg'.1)) at hloc_Sg
  rw [hgrΨ'] at hyg
  obtain ⟨β', hzβ, hfp', hj⟩ :=
    ProvisionalBand.exists_ordinal (show q.label (toCell q.scheme.scheme f hr Ξ) = ⊤ from htop)
      hcapq hΞ'Θ hscΘ hgrΘ hΘtop heqq
  rcases le_or_gt y z with hyz | hzy
  · rw [hj]
    exact band_ge_of_row_le hΞ'Θ hΨ'Θ hscΘ hgrΘ hΘtop hΨ'top hgrΨ' hKle hcapq hzβ hyz
  · have hgrΞ : q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ) ≤ K := by
      have h2 : (q.restrictFace f hr).scheme.scheme.grade Ξ ≤
          (q.restrictFace f hr).scheme.scheme.grade Ψ := hΞΨ.2
      rw [hgrΨ] at h2
      exact h2
    have hgle : g K ≤ g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)) := by
      rcases hgrΞ.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    have hgleS : g K ≤ g (q.scheme.scheme.grade Sg'.1) := by
      rcases hgrSg.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    rw [min_eq_left hzy.le] at hloc_Ξ
    have hzσ : z = σ t := by
      rcases le_total (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
          with hle | hle
      · rw [min_eq_left hle] at hloc_Ξ
        exact hloc_Ξ
      · rw [min_eq_right hle] at hloc_Ξ
        exact absurd hloc_Ξ (lt_of_lt_of_le hzy (hyg.trans hgle)).ne
    -- u ≤ t, hence σ u ≤ σ t = z
    have hut : u ≤ t := (le_extVisibilityReplace_self u K).trans hcapineq
    have hσu : σ u ≤ z := hzσ ▸ hσmono hut
    have hσuK : σ u ≤ g K := hσu.trans (hzy.le.trans hyg)
    -- s = σ u
    have hsσ : s = σ u := by
      rcases le_total (σ u) (g (q.scheme.scheme.grade Sg'.1)) with hle | hle
      · rw [min_eq_left hle] at hloc_Sg
        rcases le_total s y with hsy | hys
        · rw [min_eq_left hsy] at hloc_Sg
          exact hloc_Sg
        · rw [min_eq_right hys] at hloc_Sg
          -- y = σ u ≤ z < y
          exact absurd (hloc_Sg ▸ hσu) (not_le.mpr hzy)
      · -- y ≤ g K ≤ g (grade Σ') ≤ σ u ≤ z < y
        exact absurd (lt_of_le_of_lt ((hyg.trans hgleS).trans (hle.trans hσu)) hzy)
          (lt_irrefl y)
    -- clause 5 at (u, K, K): (σ u) ⊔⁺_K K ≤ z
    have h5 := hσ5 u K hσuK K le_rfl
    have hlo : extVisibilityReplace (σ u) K K ≤ z := by
      rw [← h5, hzσ]
      exact hσmono hcapineq
    -- ¬cap_q at Sg: z < s ⊔⁺_{K^q} K^q
    have hnotcap : ¬ extVisibilityReplace s q.topGrade q.topGrade ≤ z := fun hle =>
      hcapq ⟨Θ, hΞ'Θ, ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩, hscΘ, hgrΘ, hΘtop, hSg'top, hle⟩
    have hsbot : s ≠ ⊥ := row_ne_bot_of_label_top q hΘtop ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩ hSg'top
    have hσubot : σ u ≠ ⊥ := hsσ ▸ hsbot
    have hzβ' : z = ofOrd β' := hzβ
    have hσutop : σ u ≠ ⊤ := by
      intro h
      rw [h, hzβ'] at hσu
      exact absurd hσu (by simp)
    rcases ExtOrd.cases (σ u) with hb | hT | ⟨μ, hμ⟩
    · exact absurd hb hσubot
    · exact absurd hT hσutop
    rw [hμ, hzβ', extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hlo
    rw [hsσ, hμ, hzβ', extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hnotcap
    rw [hj]
    exact le_finitePart_of_visReplace_le_of_lt hKle hlo (not_le.mp hnotcap)

/-- **Lemma 5.3.7 (restriction form)**: for a cell `Ξ` of `p := q.restrictFace f hr` with
provisional values `v` in `p` and `w` at `toCell Ξ` in `q`: `v = w` or `α + K^p ≤ w`. -/
theorem provisional_ratchet (Ξ : Cell (q.scheme.scheme.restrictFace f hr)) {v w : ExtOrd}
    (hv : (q.restrictFace f hr).IsProvisionalValue Ξ v)
    (hw : q.IsProvisionalValue (toCell q.scheme.scheme f hr Ξ) w) :
    v = w ∨ ofOrd (α + (q.restrictFace f hr).topGrade) ≤ w := by
  have hlab : q.label (toCell q.scheme.scheme f hr Ξ) = (q.restrictFace f hr).label Ξ := rfl
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  have hKq : ofOrd (α + (q.restrictFace f hr).topGrade) ≤ ofOrd (α + q.topGrade) := by
    rw [ofOrd_le_ofOrd]
    exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr hKle)
  rcases hv with ⟨hne, rfl⟩ | ⟨htop, hcapp, rfl⟩ | ⟨htop, hcapp, i, hbandp, rfl⟩
  · rcases hw with ⟨-, rfl⟩ | ⟨htop', -, -⟩ | ⟨htop', -, -⟩
    · exact Or.inl rfl
    · exact absurd (hlab ▸ htop') hne
    · exact absurd (hlab ▸ htop') hne
  · rcases hw with ⟨hne', -⟩ | ⟨-, -, rfl⟩ | ⟨htop', hcapq, j, hbandq, rfl⟩
    · exact absurd (hlab ▸ htop) hne'
    · exact Or.inr hKq
    · right
      rw [ofOrd_le_ofOrd]
      exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr
        (ratchet_core_cap Ξ htop hcapp hcapq hbandq))
  · rcases hw with ⟨hne', -⟩ | ⟨-, -, rfl⟩ | ⟨htop', hcapq, j, hbandq, rfl⟩
    · exact absurd (hlab ▸ htop) hne'
    · exact Or.inr hKq
    · rcases ratchet_core_band Ξ htop hcapp hbandp hcapq hbandq with hij | hK
      · exact Or.inl (by rw [hij])
      · right
        rw [ofOrd_le_ofOrd]
        exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr hK)

/-- **Lemma 5.3.7 (`typeMap` form)**: along `typeMap f q = some p`, provisional values of a
cell `Ξ` of `p` and of `mapCell Ξ` in `q` agree or the latter is `≥ α + K^p`. -/
theorem provisional_ratchet' {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Ξ : Cell p.scheme.scheme) {v w : ExtOrd}
    (hv : p.IsProvisionalValue Ξ v) (hw : q.IsProvisionalValue (mapCell h Ξ) w) :
    v = w ∨ ofOrd (α + p.topGrade) ≤ w := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  exact provisional_ratchet Ξ hv hw

/-- **Provisional monotonicity along an exact face.**  The ratchet (Lemma 5.3.7) and the source
bound `IsProvisionalValue.le` together give `v ≤ v'` outright.  This is the canonical home of
the inequality; the ratchet itself is retained for clients that need its gap information. -/
theorem IsProvisionalValue.le_of_typeMap {α : Ordinal.{0}} {n m : ℕ}
    {p : S α n} {q : S α m} {f : Fin n ↪ Fin m}
    (hf : typeMap f q = some p) {d : Cell p.scheme.scheme} {v v' : ExtOrd}
    (hv : p.IsProvisionalValue d v) (hv' : q.IsProvisionalValue (mapCell hf d) v') :
    v ≤ v' := by
  rcases provisional_ratchet' hf d hv hv' with h | h
  · exact h.le
  · exact hv.le.trans h

end StageType

/-! ### The ratchet on the labelled-cover poset, and stable-value functionality -/

namespace KnightRealization

open StageType

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- The embedding of a labelled cover into a larger one is determined by the tuples. -/
theorem LabelledExt.emb_unique {x y : R.LabelledExt} {f f' : Fin x.arity ↪ Fin y.arity}
    (hf : f.trans y.tuple = x.tuple) (hf' : f'.trans y.tuple = x.tuple) : f = f' := by
  apply Function.Embedding.ext
  intro i
  apply y.tuple.injective
  have h1 := DFunLike.congr_fun hf i
  have h2 := DFunLike.congr_fun hf' i
  simp only [Function.Embedding.trans_apply] at h1 h2
  exact h1.trans h2.symm

/-- **Lemma 5.3.7 on the poset**: the stabilization sets are ratcheted. -/
theorem isRatcheted_stableSet (x : R.LabelledExt) (Xi : Cell x.type.scheme.scheme)
    (γ : ExtOrd) : IsRatcheted (stableSet x Xi γ) := by
  intro y hy z hyz hz w hzw hw
  obtain ⟨f₁, hf₁, hpq₁, hval₁⟩ := hy
  obtain ⟨f₂, hf₂, hpq₂⟩ := hyz
  obtain ⟨f₃, hf₃, hpq₃⟩ := hzw
  obtain ⟨f₄, hf₄, hpq₄, hval₄⟩ := hw
  -- the cell of Ξ in z and in w
  have hpqz : typeMap (f₁.trans f₂) z.type = some x.type := by
    rw [← typeMap_trans f₁ f₂ z.type y.type hpq₂]
    exact hpq₁
  have hpqw : typeMap ((f₁.trans f₂).trans f₃) w.type = some x.type := by
    rw [← typeMap_trans (f₁.trans f₂) f₃ w.type z.type hpq₃]
    exact hpqz
  have hf₄' : f₄ = (f₁.trans f₂).trans f₃ := by
    apply LabelledExt.emb_unique hf₄
    rw [Function.Embedding.trans_assoc, hf₃, Function.Embedding.trans_assoc, hf₂, hf₁]
  subst hf₄'
  -- values
  set vz := z.type.someProvisionalValue (mapCell hpqz Xi) with hvz
  have hvz_is := isProvisionalValue_someProvisionalValue z.type (mapCell hpqz Xi)
  have hval₄' : w.type.IsProvisionalValue (mapCell hpqw Xi) γ := hval₄
  -- y ≤ z: γ = vz or α + K^y ≤ vz
  have h1 := provisional_ratchet' hpq₂ (mapCell hpq₁ Xi) hval₁
    (by rw [← mapCell_trans hpq₂ hpq₁ hpqz Xi]; exact hvz_is)
  -- z ≤ w: vz = γ or α + K^z ≤ γ
  have h2 := provisional_ratchet' hpq₃ (mapCell hpqz Xi) hvz_is
    (by rw [← mapCell_trans hpq₃ hpqz hpqw Xi]; exact hval₄')
  -- z ∉ D means vz ≠ γ
  have hne : vz ≠ γ := fun heq => hz ⟨f₁.trans f₂, by
    rw [Function.Embedding.trans_assoc, hf₂, hf₁], hpqz, heq ▸ hvz_is⟩
  rcases h1 with h1 | h1
  · exact hne h1.symm
  rcases h2 with h2 | h2
  · exact hne h2
  -- α + K^z ≤ γ ≤ α + K^y ≤ vz ≤ α + K^z
  have hγle : γ ≤ ofOrd (α.1 + y.type.topGrade) := hval₁.le
  have hvzle : vz ≤ ofOrd (α.1 + z.type.topGrade) := hvz_is.le
  have hKyz : y.type.topGrade ≤ z.type.topGrade := topGrade_le_of_typeMap_eq_some hpq₂
  have hvzγ : vz = γ := by
    apply le_antisymm
    · calc vz ≤ ofOrd (α.1 + z.type.topGrade) := hvzle
        _ ≤ γ := h2
    · calc γ ≤ ofOrd (α.1 + y.type.topGrade) := hγle
        _ ≤ vz := h1
  exact hne hvzγ

/-! ### Stable-value functionality from exact consistency alone

Each stabilization witness supplies a realized extension on which the other stabilization can
be tested; provisional monotonicity along the exact face then orders the two values.  Neither
covering nor a separately chosen root realization enters. -/

/-- Any realized provisional value of a source cell lies below a stabilized value of that cell:
stabilization supplies a larger realized tuple, exact consistency identifies the face, and
provisional monotonicity compares the readings. -/
theorem StabilizesTo.provisional_le (hcons : R.IsExactParentConsistent)
    {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m}
    (hu : R.eval u = some q) {f : Fin n ↪ Fin m} (hf : f.trans u = t)
    (hpq : typeMap f q = some p) {d : Cell p.scheme.scheme} {v γ : ExtOrd}
    (hv : q.IsProvisionalValue (mapCell hpq d) v) (hγ : R.StabilizesTo t p d γ) : v ≤ γ := by
  obtain ⟨k, z, g, e, r, hpr, hz, hgz, hez, hγz⟩ := hγ u
  have hqr : typeMap g r = some q := by
    have h := hcons z r g hz
    rw [hgz, hu] at h
    exact h.symm
  have hfg : (f.trans g).trans z = t := by
    rw [Function.Embedding.trans_assoc, hgz, hf]
  have he : e = f.trans g := by
    apply Function.Embedding.ext
    intro i
    apply z.injective
    exact (DFunLike.congr_fun hez i).trans (DFunLike.congr_fun hfg i).symm
  subst he
  have hγz' : r.IsProvisionalValue (mapCell hqr (mapCell hpq d)) γ := by
    rw [← mapCell_trans hqr hpq hpr d]
    exact hγz
  exact hv.le_of_typeMap hqr hγz'

/-- **Functionality of the stabilized value** (Def. 5.3.9) **from exact consistency alone**. -/
theorem StabilizesTo.unique_of_consistent (hcons : R.IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {d : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p d γ) (h' : R.StabilizesTo t p d γ') : γ = γ' := by
  apply le_antisymm
  · obtain ⟨m, u, g, f, q, hpq, hu, _, hf, hv⟩ := h t
    exact StabilizesTo.provisional_le hcons hu hf hpq hv h'
  · obtain ⟨m, u, g, f, q, hpq, hu, _, hf, hv⟩ := h' t
    exact StabilizesTo.provisional_le hcons hu hf hpq hv h

/-- **Functionality of `M⁺(Ξ)`** (the graph of Def. 5.3.9 is a function), from exact
consistency alone. -/
theorem HasStableValue.unique_of_consistent (hcons : R.IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {d : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p d γ) (h' : R.HasStableValue t p d γ') : γ = γ' := by
  rcases h with ⟨hlt, hs⟩ | ⟨rfl, hno⟩ <;> rcases h' with ⟨hlt', hs'⟩ | ⟨rfl, hno'⟩
  · exact StabilizesTo.unique_of_consistent hcons @hs @hs'
  · exact absurd @hs (hno' γ hlt)
  · exact absurd @hs' (hno γ' hlt')
  · rfl

/-- **Functionality of the stabilized value** (Def. 5.3.9), in its original interface.  The
covering and root-evaluation hypotheses are no longer used; see
`StabilizesTo.unique_of_consistent`.  The former dominating/coinitial proof is superseded by
provisional monotonicity, while `isRatcheted_stableSet` and the dominating theory remain
available for clients that need them. -/
theorem StabilizesTo.unique (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p Xi γ) (h' : R.StabilizesTo t p Xi γ') : γ = γ' :=
  StabilizesTo.unique_of_consistent hcons h h'

/-- **Functionality of `M⁺(Ξ)`** (the graph of Def. 5.3.9 is a function), in its original
interface; see `HasStableValue.unique_of_consistent`. -/
theorem HasStableValue.unique (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p Xi γ) (h' : R.HasStableValue t p Xi γ') : γ = γ' :=
  HasStableValue.unique_of_consistent hcons h h'

/-- Convenience wrappers for a full model. -/
theorem IsModel.stabilizesTo_unique (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p Xi γ) (h' : R.StabilizesTo t p Xi γ') : γ = γ' :=
  StabilizesTo.unique hR.consistent hR.covering hpt h h'

theorem IsModel.hasStableValue_unique (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p Xi γ) (h' : R.HasStableValue t p Xi γ') : γ = γ' :=
  HasStableValue.unique hR.consistent hR.covering hpt h h'

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.TopGradeDichotomy
section _Consolidated_005

/-! # Top-grade growth or eventual constancy

The order-theoretic half of the top-grade split used in Cor. 5.3.8: on the directed
labelled-cover poset the monotone top grade either grows cofinally (`HasTopGradeGrowth`) or is
constant on a coinitial tail (`hasTopGradeGrowth_or_coinitial_constant`).  Uses only
directedness and monotonicity of `topGrade`.  The semantic bridge — growth excludes finite
characteristic arity; a coinitial constant top grade `K` gives characteristic arity `K` — is
the next lane.

Construction-private (not root-exported).  Reviewer probe (2026-09-03), graduated.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {alpha : LimitStage} {M : Type w} {R : KnightRealization alpha M}

/-- The monotone natural-valued top grade on the directed labelled-cover poset either grows
cofinally or is constant on a coinitial tail.  This is the order-theoretic half of the
top-grade split used in Cor. 5.3.8. -/
theorem KnightRealization.hasTopGradeGrowth_or_coinitial_constant
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) :
    R.HasTopGradeGrowth ∨
      ∃ K : ℕ, IsCoinitial {x : R.LabelledExt | x.type.topGrade = K} := by
  let := KnightRealization.nonempty_labelledExt hcov
  let := labelledExt_isDirectedOrder hcons hcov
  rcases DirectedNat.eventually_constant_or_tendsto
      (f := fun x : R.LabelledExt => x.type.topGrade)
      (fun _ _ h => LabelledExt.topGrade_mono h) with ⟨K, hK⟩ | hg
  · exact Or.inr ⟨K, (isCoinitial_iff_eventually hcons hcov _).mpr hK⟩
  · left
    intro K x
    obtain ⟨y, hy⟩ := Filter.tendsto_atTop_atTop.mp hg (K + 1)
    obtain ⟨z, hxz, hyz⟩ := exists_ge_ge x y
    exact ⟨z, hy z hyz, hxz⟩

/-- Model-facing compatibility wrapper. -/
theorem KnightRealization.IsModel.hasTopGradeGrowth_or_coinitial_constant
    (hR : R.IsModel) :
    R.HasTopGradeGrowth ∨ ∃ K : ℕ, IsCoinitial {x : R.LabelledExt | x.type.topGrade = K} :=
  KnightRealization.hasTopGradeGrowth_or_coinitial_constant hR.consistent hR.covering

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.TopGradeStableCore
section _Consolidated_006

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

end _Consolidated_006
