/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Descriptive.Part03
public import VaughtConjecture.Layer004
public import VaughtConjecture.Layer030
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer035

/-!
# `VaughtConjecture.Layer053`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CharacteristicGradeBounds
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ClassPresentation
section _Consolidated_002

/-! # The class quotient as a presentation of the coded models

`InfinitaryLogic`'s descriptive theorems for a countable relational language take a
**presentation** of the isomorphism classes: a map `classOf` from codes to a type `Q`,
surjective and constant on isomorphic codes, with a truth predicate on `Q` that reads back as
satisfaction on codes.  The counted class quotient `Classes` is such a presentation of the coded
models of `knightSentence`:

* `modelClass c` is the class of the coded model `c` (`isoClassEquiv` after `Quotient.mk`);
* `modelClass_surjective`, `modelClass_eq_of_iso`: the presentation laws;
* `realizes_modelClass`: class truth is satisfaction on the code.

Countability of classes and countability of codes remain distinct: `Q` carries no measurable
structure, and no measurable section of `modelClass` is chosen.  These are the actual
satisfaction equations consumed by the sentence-split, observable-constancy and
Scott-definability applications.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration

open FirstOrder Language

/-- The canonical class of a coded model.  No measurability of this map is asserted. -/
noncomputable def modelClass (c : ModelsOf knightSentence) : Classes :=
  isoClassEquiv (Quotient.mk (isoSetoid knightSentence) c)

theorem modelClass_surjective : Function.Surjective modelClass := by
  intro q
  obtain ⟨c, hc⟩ := Quotient.mk_surjective (isoClassEquiv.symm q)
  exact ⟨c, by rw [modelClass, hc, Equiv.apply_symm_apply]⟩

/-- Isomorphic codes have the same class. -/
theorem modelClass_eq_of_iso {c d : ModelsOf knightSentence}
    (h : (structureIsoSetoid knightLang).r c.1 d.1) : modelClass c = modelClass d :=
  congrArg isoClassEquiv (Quotient.sound (isoSetoid_r_iff.mpr h))

/-- **Class truth is satisfaction on the code.** -/
theorem realizes_modelClass (φ : knightLang.Sentenceω) (c : ModelsOf knightSentence) :
    realizes φ (modelClass c) ↔ c.1 ∈ ModelsOf φ := by
  change @Sentenceω.Realize knightLang φ ℕ (structureOf (realizationOfCode c).1) ↔ _
  exact (@LomegaEquiv.of_equiv knightLang ℕ ℕ
    (structureOf (realizationOfCode c).1) c.1.toStructure
    (isKnightModel_of_mem c).structureOfToRealizationEquiv φ).trans
    (FirstOrder.Language.SmallVocabulary.mem_modelsOf_iff_realize knightLang c.1 φ).symm

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ClassScottDefinitions
section _Consolidated_003

/-! # Scott sentences define every countable set of classes

This is the ordinary Scott-sentence argument through the sentence/model
correspondence. It uses no receiving, classification or rank analysis. In
particular countable disjunction includes empty and finite sets, and it asserts
neither effective enumeration nor a measurable choice of Scott sentences.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.StoppingRankFiltration
open FirstOrder Language

/-- Truth respects ordinary infinitary negation on the class quotient. -/
theorem realizes_not (φ : knightLang.Sentenceω) (q : Classes) :
    realizes φ.not q ↔ ¬ realizes φ q := by
  refine Quotient.inductionOn q fun R => ?_
  let := structureOf R.1
  exact BoundedFormulaω.realize_not φ

/-- Truth respects countable disjunction, including the empty disjunction. -/
theorem realizes_esup {ι : Type*} [Encodable ι] (φ : ι → knightLang.Sentenceω)
    (q : Classes) : realizes (BoundedFormulaω.esup φ) q ↔ ∃ i, realizes (φ i) q := by
  refine Quotient.inductionOn q fun R => ?_
  let := structureOf R.1
  exact BoundedFormulaω.realize_esup φ

/-- Ordinary Scott sentences isolate each class among the actual Knight models
(`InfinitaryLogic`'s `isolatedPresentation_of_surjective` on the class presentation).
This does not assign an effective or measurable Scott sentence to classes. -/
theorem exists_isolating_sentence (q : Classes) :
    ∃ φ : knightLang.Sentenceω, ∀ s : Classes, realizes φ s ↔ s = q :=
  isolatedPresentation_of_surjective (fun c : ModelsOf knightSentence => c.1) modelClass
    modelClass_surjective (fun _ _ h => modelClass_eq_of_iso h) realizes realizes_modelClass q

/-- Every countable class set is sentence-definable, by the standard Scott
sentence disjunction (`InfinitaryLogic`'s `exists_sentence_of_countable_of_presentation`).
The set may be empty. -/
theorem exists_sentence_of_countable {S : Set Classes} (hS : S.Countable) :
    ∃ φ : knightLang.Sentenceω, ∀ q : Classes, realizes φ q ↔ q ∈ S :=
  exists_sentence_of_countable_of_presentation (fun c : ModelsOf knightSentence => c.1)
    modelClass modelClass_surjective (fun _ _ h => modelClass_eq_of_iso h) realizes
    realizes_modelClass hS

end VaughtConjecture.Knight.StoppingRankFiltration

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CoatomFaceLift
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthHighCover
section _Consolidated_005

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

end _Consolidated_005
