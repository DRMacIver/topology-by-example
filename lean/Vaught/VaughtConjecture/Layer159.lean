/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.ModelTheory.Part02
public import VaughtConjecture.Layer013
public import VaughtConjecture.Layer014
public import VaughtConjecture.Layer015
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer030
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer049
public import VaughtConjecture.Layer052
public import VaughtConjecture.Layer053
public import VaughtConjecture.Layer063
public import VaughtConjecture.Layer096
public import VaughtConjecture.Layer110
public import VaughtConjecture.Layer150
public import VaughtConjecture.Layer156
public import VaughtConjecture.Layer157
public import VaughtConjecture.Layer158
public import VaughtConjecture.ModelTheory.ProjectedExtension

/-!
# `VaughtConjecture.Layer159`

DAG-level consolidated bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FiniteCoverReceiving
section _Consolidated_001

/-! # Finite-cover receiving for models

Compatibility entry point. The construction in `FiniteCoverReceivingCore` uses
only exact consistency and finite-cut receiving. These old modelhood endpoints
specialize it using the constructed ordinary receiver.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace
universe w
variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

theorem receive_cover_at_cap (hM : R.IsModel) {γ : ExtOrd} (hγbot : ⊥ < γ)
    (hγα : γ < ofOrd α.1) (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m), SelfVis m γ → ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → R.eval t = some p →
        ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
          ∃ h : Q'.scheme = Q.scheme,
            ∀ d, min (Q'.label d) γ = min (Q.label (SemScheme.castCell h d)) γ :=
  receive_cover_at_cap_of_receiving hM.consistent
    (OrdinaryModelReceiving.finiteCutReceiving hM) hγbot hγα r

theorem finiteCoverReceiving (hM : R.IsModel) {n m : ℕ} (Q : S α.1 m) (f : Fin n ↪ Fin m)
    (t : Fin n ↪ M) (p : S α.1 n) (hp : typeMap f Q = some p) (ht : R.eval t = some p)
    (δ : ExtOrd) (hδbot : ⊥ < δ) (hδα : δ < ofOrd α.1) :
    ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
      ∃ h : Q'.scheme = Q.scheme,
        ∀ d, min (Q'.label d) δ = min (Q.label (SemScheme.castCell h d)) δ :=
  finiteCoverReceiving_of_receiving hM.consistent
    (OrdinaryModelReceiving.finiteCutReceiving hM) Q f t p hp ht δ hδbot hδα

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ProjectedChartComparison
section _Consolidated_002

/-! # A receiving-produced client of generic projected extension comparison

Receipts are actual block expansions of fixed base structures with common finite charts.
The extension producer returns a lower chart, not a BF hypothesis. The generic theorem
provides the only ordinal induction. Existing comparison declarations are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower FirstOrder Language Structure KnightRealization StageType
open VaughtConjecture.ModelTheory

universe w

/-- The base chart language, before the sentence/spectrum entry points. `blockStage_zero`
identifies this stage with `ω`. -/
noncomputable abbrev projectedBaseLang := stageLang (blockStage 0)

theorem lowerChart {α β : LimitStage} (h : β ≤ α) {M N : Type w}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart (W.reduct h) (W'.reduct h) a b := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨k, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem reverseChart {α : LimitStage} {M N : Type w}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart W' W b a := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨k, tb, ta, σ, p, htb, hta, hb, ha⟩

/-- One requested element is covered and received, retaining the root literally and matching
only the lower chart. This extracts the finite-cover step from `forth_uniform` without its
BF induction hypothesis or conclusion. Repeated points reuse the existing selector. -/
theorem extend_commonChart_projected (α : Ordinal.{0}) {M N : Type w}
    (W : KnightRealization (blockStage (α + 1)) M)
    (W' : KnightRealization (blockStage (α + 1)) N) (hW : W.IsModel) (hW' : W'.IsModel)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) (x : M) :
    ∃ y : N, HasCommonChart (W.reduct (blockStage_le_succ α))
      (W'.reduct (blockStage_le_succ α)) (Fin.snoc a x) (Fin.snoc b y) :=
  StructuralChartComparison.extend_commonChart α W W' hW.consistent hW.isCovering
    hW'.consistent (OrdinaryModelReceiving.finiteCutReceiving hW') hc x

/-- Model expansions at the requested block, reducing to specified fixed base structures.
Existence of this data, including the chart, is required for an initial match. -/
structure ProjectedChartReceipt (M N : Type w)
    (baseM : projectedBaseLang.Structure M) (baseN : projectedBaseLang.Structure N)
    (α : Ordinal.{0}) (n : ℕ) (a : Fin n → M) (b : Fin n → N) where
  source : KnightRealization (blockStage α) M
  target : KnightRealization (blockStage α) N
  source_model : source.IsModel
  target_model : target.IsModel
  source_base : stageStructureOf (source.reduct (blockStage_zero_le α)) = baseM
  target_base : stageStructureOf (target.reduct (blockStage_zero_le α)) = baseN
  chart : HasCommonChart source target a b

namespace ProjectedChartReceipt

variable {M N : Type w}
variable {baseM : projectedBaseLang.Structure M} {baseN : projectedBaseLang.Structure N}

/-- Lower the expansion and chart without changing either base structure or tuple. -/
noncomputable def lower {α β : Ordinal.{0}} (h : β ≤ α)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    ProjectedChartReceipt M N baseM baseN β n a b where
  source := r.source.reduct (blockStage_mono h)
  target := r.target.reduct (blockStage_mono h)
  source_model := r.source_model.reduct _
  target_model := r.target_model.reduct _
  source_base := by rw [Realization.reduct_reduct]; exact r.source_base
  target_base := by rw [Realization.reduct_reduct]; exact r.target_base
  chart := lowerChart _ r.chart

/-- Every receipt reads back the full atomic base-language diagram. -/
theorem atomic {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    @SameAtomicType projectedBaseLang M baseM n N baseN a b := by
  have h := sameAtomicType_of_commonChart
    (r.source_model.consistent_reduct (blockStage_zero_le α))
    (r.target_model.consistent_reduct (blockStage_zero_le α))
    (lowerChart (blockStage_zero_le α) r.chart)
  rw [r.source_base, r.target_base] at h
  exact h

/-- Receive a requested source element and package the lower expansions as a new receipt. -/
theorem forth {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN (α + 1) n a b) (x : M) :
    ∃ y : N, Nonempty (ProjectedChartReceipt M N baseM baseN α (n + 1)
      (Fin.snoc a x) (Fin.snoc b y)) := by
  obtain ⟨y, hc⟩ := extend_commonChart_projected α r.source r.target
    r.source_model r.target_model r.chart x
  refine ⟨y, ⟨{
    source := r.source.reduct (blockStage_le_succ α)
    target := r.target.reduct (blockStage_le_succ α)
    source_model := r.source_model.reduct _
    target_model := r.target_model.reduct _
    source_base := ?_
    target_base := ?_
    chart := hc }⟩⟩
  · rw [Realization.reduct_reduct]; exact r.source_base
  · rw [Realization.reduct_reduct]; exact r.target_base

/-- Reverse the two expansions, retaining their exact realization data. -/
def symm {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    ProjectedChartReceipt N M baseN baseM α n b a where
  source := r.target
  target := r.source
  source_model := r.target_model
  target_model := r.source_model
  source_base := r.target_base
  target_base := r.source_base
  chart := reverseChart r.chart

end ProjectedChartReceipt

/-- The generic ranked family on fixed base structures, supplied by actual receiving.
The receipt type allows different block expansions at different indices. -/
noncomputable def projectedChartFamily {M N : Type w} [baseM : projectedBaseLang.Structure M]
    [baseN : projectedBaseLang.Structure N] (height : Ordinal.{0}) :
    RankedMatchingFamily projectedBaseLang M N height where
  Receipt := ProjectedChartReceipt M N baseM baseN
  atomic := ProjectedChartReceipt.atomic
  lower := fun h _ r => ⟨r.lower h⟩
  forth := fun _ r x => r.forth x
  back := by
    intro α n a b _ r y
    obtain ⟨x, ⟨r'⟩⟩ := r.symm.forth y
    exact ⟨x, ⟨r'.symm⟩⟩

/-- An explicitly supplied expansion/chart receipt gives BF equivalence of fixed bases. -/
theorem bfEquiv_of_projectedChartReceipt {M N : Type w}
    [baseM : projectedBaseLang.Structure M] [baseN : projectedBaseLang.Structure N]
    {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : ProjectedChartReceipt M N baseM baseN α n a b) :
    BFEquiv (L := projectedBaseLang) α n a b :=
  (projectedChartFamily α).bfEquiv le_rfl r

/-- Additive alternative to uniform comparison: finite-cover receiving supplies receipts
to the generic projected-extension kernel. No old BF comparison theorem is invoked. -/
theorem bfEquiv_of_commonChart_projected (α : Ordinal.{0}) {M N : Type w}
    (W : KnightRealization (blockStage α) M) (W' : KnightRealization (blockStage α) N)
    (hW : W.IsModel) (hW' : W'.IsModel) {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hc : HasCommonChart W W' a b) :
    @BFEquiv projectedBaseLang M (stageStructureOf (W.reduct (blockStage_zero_le α)))
      N (stageStructureOf (W'.reduct (blockStage_zero_le α))) α n a b := by
  let : projectedBaseLang.Structure M := stageStructureOf (W.reduct (blockStage_zero_le α))
  let : projectedBaseLang.Structure N := stageStructureOf (W'.reduct (blockStage_zero_le α))
  exact bfEquiv_of_projectedChartReceipt {
    source := W
    target := W'
    source_model := hW
    target_model := hW'
    source_base := rfl
    target_base := rfl
    chart := hc }

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ExpansionDomainBF
section _Consolidated_003

/-! # Back-and-forth equivalence on an expansion domain, and countable `≡_η` quotients

The projected receipt comparison `bfEquiv_of_commonChart_projected` proves back-and-forth
equivalence through `η` from a common chart at `blockStage η`, before sentence agreement.
Every model labels the empty tuple, and there is only one such label, so any two models at one
block have a common chart of the empty tuple (`hasCommonChart_elim0`).  Hence:

* `bfEquiv_of_mem_domain`: two counted models whose classes lie in `domain η` are
  back-and-forth equivalent at level `η` on the empty tuple;
* `bfEquivSetoid_r_of_mem_domain`: the same for coded `ℕ`-models of `knightSentence`, in the
  form of the library relation `bfEquivSetoid knightSentence η`.

**Countable `≡_η` quotients** (`mk_bfEquivSetoid_quotient_le_aleph0`).  Put `E = (domain η)ᶜ`,
and let `π` send a class to its `≡_η`-class (isomorphism refines `≡_η`, so `π` is defined on
`Classes`).  Every `≡_η`-class lies in `π[E] ∪ π[domain η]`; the first set is countable because
`E` is (`compl_countable`), and the second has at most one element by the comparison above.
No representative of `domain η` is chosen, so an empty domain needs no separate case.

Terminal countability is an explicit hypothesis.  Nothing here uses stopping ranks, the
Morley or Silver dichotomy, or thinness.  The converse (that `≡_η`-equivalent models lie in
the same domain) is not claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower FirstOrder Language KnightRealization Cardinal StoppingRankFiltration

universe w

private theorem bfEquiv_reduct_stage_eq {δ ε ζ : LimitStage}
    (h : δ = ε) (hδ : δ ≤ ζ) (hε : ε ≤ ζ)
    {M N : Type*} (W : KnightRealization ζ M) (V : KnightRealization ζ N)
    {η : Ordinal.{0}} {n : ℕ} (a : Fin n → M) (b : Fin n → N) :
    (@BFEquiv (stageLang δ) M (stageStructureOf (W.reduct hδ))
      N (stageStructureOf (V.reduct hδ)) η n a b) ↔
    (@BFEquiv (stageLang ε) M (stageStructureOf (W.reduct hε))
      N (stageStructureOf (V.reduct hε)) η n a b) := by
  cases h
  rfl

/-- Transport the projected comparison from block zero to the sentence's `ω` language.
The stage equality is eliminated explicitly; no additional comparison or rank loss occurs. -/
theorem bfEquiv_of_commonChart_projected_omega {η : Ordinal.{0}} {M N : Type w}
    (W : KnightRealization (blockStage η) M) (V : KnightRealization (blockStage η) N)
    (hW : W.IsModel) (hV : V.IsModel) {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hc : HasCommonChart W V a b) :
    @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _)))
      N (structureOf (V.reduct (omegaStage_le _))) η n a b :=
  (bfEquiv_reduct_stage_eq blockStage_zero (blockStage_zero_le η) (omegaStage_le _) W V a b).mp
    (bfEquiv_of_commonChart_projected η W V hW hV hc)

/-- Any two models at one stage have a common chart of the empty tuple: both label it, and
there is only one label of the empty tuple. -/
theorem hasCommonChart_elim0 {α : LimitStage} {M N : Type}
    {W : KnightRealization α M} {V : KnightRealization α N} (hW : W.IsModel)
    (hV : V.IsModel) :
    HasCommonChart W V (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
  obtain ⟨p, hp⟩ := exists_eval_empty_at hW
  obtain ⟨p', hp'⟩ := exists_eval_empty_at hV
  refine ⟨0, Function.Embedding.ofIsEmpty, Function.Embedding.ofIsEmpty, Fin.elim0, p, hp, ?_,
    funext fun i => i.elim0, funext fun i => i.elim0⟩
  rw [hp', Subsingleton.elim p' p]

/-- **Back-and-forth equivalence on an expansion domain.**  Two counted models whose classes
lie in `domain η` are back-and-forth equivalent at level `η` on the empty tuple, directly from
the projected receipt comparison, transported to the sentence's language. -/
theorem bfEquiv_of_mem_domain {η : Ordinal.{0}} {R S : KnightNatModel}
    (hR : Quotient.mk knightModelSetoid R ∈ domain η)
    (hS : Quotient.mk knightModelSetoid S ∈ domain η) :
    @BFEquiv knightLang ℕ (structureOf R.1) ℕ (structureOf S.1) η 0 Fin.elim0 Fin.elim0 := by
  obtain ⟨W, hWm, hWr⟩ := exists_model_of_mem_domain hR
  obtain ⟨V, hVm, hVr⟩ := exists_model_of_mem_domain hS
  have h := bfEquiv_of_commonChart_projected_omega W V hWm hVm
    (hasCommonChart_elim0 hWm hVm)
  rwa [reduct_omegaStage_eq hWr, reduct_omegaStage_eq hVr] at h

/-- **The library relation on a domain**: coded `ℕ`-models of `knightSentence` whose classes
lie in `domain η` are related by `bfEquivSetoid knightSentence η`. -/
theorem bfEquivSetoid_r_of_mem_domain {η : Ordinal.{0}} {c d : ModelsOf knightSentence}
    (hc : modelClass c ∈ domain η) (hd : modelClass d ∈ domain η) :
    (bfEquivSetoid knightSentence η).r c d := by
  have h := bfEquiv_of_mem_domain (R := realizationOfCode c) (S := realizationOfCode d) hc hd
  have hc' := @equiv_implies_BFEquiv knightLang ℕ ℕ c.1.toStructure
    (structureOf (realizationOfCode c).1)
    (@Language.Equiv.symm knightLang ℕ ℕ (structureOf (realizationOfCode c).1)
      c.1.toStructure (isKnightModel_of_mem c).structureOfToRealizationEquiv) η 0 Fin.elim0
  have hd' := @equiv_implies_BFEquiv knightLang ℕ ℕ (structureOf (realizationOfCode d).1)
    d.1.toStructure (isKnightModel_of_mem d).structureOfToRealizationEquiv η 0 Fin.elim0
  rw [comp_fin_elim0] at hc' hd'
  have hcd := @BFEquiv.trans knightLang ℕ c.1.toStructure ℕ
    (structureOf (realizationOfCode c).1) ℕ (structureOf (realizationOfCode d).1)
    (n := 0) (α := η) (a := Fin.elim0) (b := Fin.elim0) (c := Fin.elim0) hc' h
  exact @BFEquiv.trans knightLang ℕ c.1.toStructure ℕ (structureOf (realizationOfCode d).1)
    ℕ d.1.toStructure (n := 0) (α := η) (a := Fin.elim0) (b := Fin.elim0) (c := Fin.elim0)
    hcd hd'

/-- **Countably many `≡_η`-classes**: for every countable `η`, the library's quotient of the
coded `ℕ`-models of `knightSentence` by back-and-forth equivalence at level `η` is countable.
The classes outside `domain η` are countable, and the classes inside it project to at most one
`≡_η`-class. -/
theorem mk_bfEquivSetoid_quotient_le_aleph0 (hct : CountableTerminalFibres)
    {η : Ordinal.{0}} (hη : η < (aleph 1).ord) :
    #(Quotient (bfEquivSetoid knightSentence η)) ≤ ℵ₀ := by
  let π : Classes → Quotient (bfEquivSetoid knightSentence η) :=
    fun q => bfProj knightSentence η (isoClassEquiv.symm q)
  have hπ (c : ModelsOf knightSentence) : π (modelClass c) = Quotient.mk _ c := by
    change bfProj knightSentence η (isoClassEquiv.symm (isoClassEquiv _)) = _
    rw [Equiv.symm_apply_apply, bfProj_mk]
  have hcover : (Set.univ : Set (Quotient (bfEquivSetoid knightSentence η))) ⊆
      π '' (domain η)ᶜ ∪ π '' domain η := by
    rintro x -
    induction x using Quotient.inductionOn with
    | h c =>
      by_cases hc : modelClass c ∈ domain η
      · exact Or.inr ⟨_, hc, hπ c⟩
      · exact Or.inl ⟨_, hc, hπ c⟩
  have hsub : (π '' domain η).Subsingleton := by
    rintro _ ⟨q, hq, rfl⟩ _ ⟨s, hs, rfl⟩
    obtain ⟨c, rfl⟩ := modelClass_surjective q
    obtain ⟨d, rfl⟩ := modelClass_surjective s
    rw [hπ, hπ]
    exact Quotient.sound (bfEquivSetoid_r_of_mem_domain hq hs)
  have hcount := (((compl_countable hct hη).image π).union hsub.countable).mono hcover
  exact mk_le_aleph0_iff.mpr (Set.countable_univ_iff.mp hcount)

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.BFBoundednessThinness
section _Consolidated_004

/-! # Direct boundedness thinness from expansion-domain comparison

Countable terminal fibres and uniform comparison give countable empty-tuple BF
quotients. Analytic BF separation then excludes a perfect antichain directly.
Neither sentence splits, sentence recovery, global termination, nor nonempty
losses are needed. The receiving producer imports are inherited; this module
claims proof-dependency separation, not a wholly descriptive-free import cone.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ExpansionDomain

open FirstOrder Language Cardinal StoppingRankFiltration

/-- Direct thinness from countable BF quotients, with terminal counting explicit.
No lower bound, nonempty domain, or Borel presentation of the model set is needed. -/
theorem isThinOnNatModels_of_bfBoundedness (hct : CountableTerminalFibres) :
    knightSentence.IsThinOnNatModels := by
  apply Spectrum.isThinOn_of_countable_bfObservations (ModelsOf knightSentence)
    (fun η => Quotient.mk (bfEquivSetoid knightSentence η))
  · intro η hη
    have : Countable (Quotient (bfEquivSetoid knightSentence η)) :=
      mk_le_aleph0_iff.mp (mk_bfEquivSetoid_quotient_le_aleph0 hct (by rwa [ord_aleph]))
    exact Set.to_countable _
  · intro η _ c d h
    exact Quotient.exact h

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ExpansionDomainUniform
section _Consolidated_005

/-! # Homogeneous expansion domains at the sentence's own rank

Sentence agreement is read from the domain's projected back-and-forth comparison,
with no extra `ω`-factor in the budget. The old one-block interface is unchanged.
These statements use expansion existence directly, not stopping ranks, and
terminal countability is needed only to count the exceptional classes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower FirstOrder Language KnightRealization StoppingRankFiltration

/-- Membership in the expansion domain at `η` suffices for agreement on all
sentences of quantifier rank at most `η`. -/
theorem realizes_iff_of_mem_domain_uniform (φ : knightLang.Sentenceω)
    {η : Ordinal.{0}} (hφ : φ.qrank ≤ η) {q s : Classes}
    (hq : q ∈ domain η) (hs : s ∈ domain η) : realizes φ q ↔ realizes φ s := by
  revert hq hs
  refine Quotient.inductionOn₂ q s fun R S hq hs => ?_
  have key := @BFEquiv_implies_agreeQR knightLang ℕ inferInstance ℕ ℕ
    (structureOf R.1) (structureOf S.1) η 0 Fin.elim0 Fin.elim0
    (bfEquiv_of_mem_domain hq hs)
    (φ.relabelFree (Empty.elim : Empty → Fin 0))
    (by rw [BoundedFormulaInf.qrank_relabelFree]; exact hφ)
  have he : (Fin.elim0 : Fin 0 → ℕ) ∘ (Empty.elim : Empty → Fin 0) = Empty.elim :=
    funext fun e => e.elim
  simp only [FormulaInf.Realize, BoundedFormulaInf.realize_relabelFree, he] at key
  exact key

/-- Every sentence has a countable truth side; its own rank is the comparison
threshold. No eventual-departure hypothesis is needed. -/
theorem sentence_split_countable_uniform (hct : CountableTerminalFibres)
    (φ : knightLang.Sentenceω) :
    ({q : Classes | realizes φ q} : Set Classes).Countable ∨
      ({q : Classes | ¬ realizes φ q} : Set Classes).Countable := by
  have hc := compl_countable hct (qrank_lt_ord_aleph_one φ)
  by_cases h : ∃ q ∈ domain φ.qrank, realizes φ q
  · obtain ⟨q₀, hq₀, hr⟩ := h
    apply Or.inr
    apply hc.mono
    intro s hs hsd
    exact hs ((realizes_iff_of_mem_domain_uniform φ le_rfl hsd hq₀).mpr hr)
  · apply Or.inl
    apply hc.mono
    intro q hq hqd
    exact h ⟨q, hqd, hq⟩

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ExpansionDomainCertificate
section _Consolidated_006

/-! # Construction receipts for the generic filtration certificate

The domains are expansion domains. Terminal classification supplies countable losses; local
terminal models supply cofinal nonempty losses (both left explicit here). Limit expansion
supplies continuity, uniform finite-cover comparison supplies agreement at the sentence's own
rank, and ordinary Scott isolation supplies separation. No older one-block producer is added.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open FirstOrder Language Cardinal StoppingRankFiltration

/-- The construction-specific certificate, with both counting producers explicit. -/
def filtrationCertificate (hct : CountableTerminalFibres)
    (hloss : ∀ η, η < (aleph 1).ord → ∃ ξ, η ≤ ξ ∧ ξ < (aleph 1).ord ∧
      (domain ξ \ domain (ξ + 1)).Nonempty) :
    FiltrationCertificate Classes knightLang.Sentenceω realizes where
  domain := domain
  zero := domain_zero
  antitone := domain_antitone
  loss_countable := fun _ h => loss_countable hct h
  limit := fun _ hl h => iInter_subset_domain hl h
  cofinal_losses := hloss
  separates := fun p q hpq => by
    obtain ⟨φ, hφ⟩ := exists_isolating_sentence p
    exact ⟨φ, fun h => hpq (((hφ q).mp (h.mp ((hφ p).mpr rfl))).symm)⟩
  homogeneous := fun φ =>
    ⟨φ.qrank, qrank_lt_ord_aleph_one φ,
      fun _ hp _ hq => realizes_iff_of_mem_domain_uniform φ le_rfl hp hq⟩

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.TopSupportRigidCore
section _Consolidated_007

/-! # Classification from globally rigid top-support cores

Model-level chart extension, isomorphism, and countability results for globally rigid cores.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopSupportRigidCore
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {α : LimitStage} {M M₁ M₂ : Type w} {R : KnightRealization α M}
  {R₁ : KnightRealization α M₁} {R₂ : KnightRealization α M₂}

/-- **One forth step**: a common chart containing both cores extends to one containing a
scheduled point of the first model, by covering it in the first model, receiving the cover's
type over the second side above every proper label, and reading the tops back from rigidity of
the first model's core. -/
theorem exists_step_left (hM₁ : R₁.IsModel) (hM₂ : R₂.IsModel) {k : ℕ} {B₁ : Fin k ↪ M₁}
    {B₂ : Fin k ↪ M₂} (r₁ : RigidCore R₁ B₁) (nd : CommonChartNode (A₁ := R₁) (A₂ := R₂))
    (hnd : CoreChart B₁ B₂ nd) (x : M₁) :
    ∃ (next : CommonChartNode (A₁ := R₁) (A₂ := R₂)) (emb : Fin nd.arity ↪ Fin next.arity),
      emb.trans next.tuple₁ = nd.tuple₁ ∧ emb.trans next.tuple₂ = nd.tuple₂ ∧
      (∃ i, next.tuple₁ i = x) ∧ CoreChart B₁ B₂ next := by
  exact exists_step_left_of_receiving hM₁.consistent hM₁.covering hM₂.consistent
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) r₁ nd hnd x

/-- The chart invariant is preserved by density on both sides. -/
theorem restrictedStepSupply (hM₁ : R₁.IsModel) (hM₂ : R₂.IsModel) {k : ℕ} {B₁ : Fin k ↪ M₁}
    {B₂ : Fin k ↪ M₂} (r₁ : RigidCore R₁ B₁) (r₂ : RigidCore R₂ B₂) :
    RestrictedCommonChartStepSupply (A₁ := R₁) (A₂ := R₂) (CoreChart B₁ B₂) := by
  exact restrictedStepSupply_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) r₁ r₂

/-- **Root-preserving classification**: two countable models at the same stage with globally
rigid cores of the same finite type are isomorphic by an isomorphism carrying one core onto the
other coordinatewise. -/
theorem exists_iso_of_rigidCores [Countable M₁] [Countable M₂] (hM₁ : R₁.IsModel)
    (hM₂ : R₂.IsModel) {k : ℕ} {B₁ : Fin k ↪ M₁} {B₂ : Fin k ↪ M₂} {b : S α.1 k}
    (h₁ : R₁.eval B₁ = some b) (h₂ : R₂.eval B₂ = some b) (r₁ : RigidCore R₁ B₁)
    (r₂ : RigidCore R₂ B₂) : ∃ e : R₁.Iso R₂, ∀ i, e.1 (B₁ i) = B₂ i := by
  have := hM₁.nonempty
  have := hM₂.nonempty
  exact exists_iso_of_rigidCores_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) h₁ h₂ r₁ r₂

/-- **Classification**: two countable models at the same stage with globally rigid cores of the
same finite type are isomorphic. -/
theorem nonempty_iso_of_rigidCores [Countable M₁] [Countable M₂] (hM₁ : R₁.IsModel)
    (hM₂ : R₂.IsModel) {k : ℕ} {B₁ : Fin k ↪ M₁} {B₂ : Fin k ↪ M₂} {b : S α.1 k}
    (h₁ : R₁.eval B₁ = some b) (h₂ : R₂.eval B₂ = some b) (r₁ : RigidCore R₁ B₁)
    (r₂ : RigidCore R₂ B₂) : Nonempty (R₁.Iso R₂) := by
  have := hM₁.nonempty
  have := hM₂.nonempty
  exact nonempty_iso_of_rigidCores_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) h₁ h₂ r₁ r₂

/-- The classification with the core arities and types given up to `HEq`. -/
theorem nonempty_iso_of_rigidCores' [Countable M₁] [Countable M₂] (hM₁ : R₁.IsModel)
    (hM₂ : R₂.IsModel) {k₁ k₂ : ℕ} {B₁ : Fin k₁ ↪ M₁} {B₂ : Fin k₂ ↪ M₂} {b₁ : S α.1 k₁}
    {b₂ : S α.1 k₂} (h₁ : R₁.eval B₁ = some b₁) (h₂ : R₂.eval B₂ = some b₂)
    (r₁ : RigidCore R₁ B₁) (r₂ : RigidCore R₂ B₂) (hk : k₁ = k₂) (hb : HEq b₁ b₂) :
    Nonempty (R₁.Iso R₂) := by
  have := hM₁.nonempty
  have := hM₂.nonempty
  exact nonempty_iso_of_rigidCores'_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) h₁ h₂ r₁ r₂ hk hb

/-- **Countability**: at a countable stage, a family of pairwise non-isomorphic countable models
each with a globally rigid core is countable. -/
theorem countable_of_rigidCores {ι : Type*} (hα : α.1.card ≤ Cardinal.aleph0)
    {N : ι → Type w} [∀ i, Countable (N i)] (W : ∀ i, KnightRealization α (N i))
    (hW : ∀ i, (W i).IsModel)
    (core : ∀ i, ∃ (k : ℕ) (B : Fin k ↪ N i) (b : S α.1 k), (W i).eval B = some b ∧
      RigidCore (W i) B)
    (hanti : ∀ i j, i ≠ j → IsEmpty ((W i).Iso (W j))) : Countable ι := by
  choose k B b hb hr using core
  have : ∀ n, Countable (S α.1 n) := fun n => StageType.countable_S hα n
  let φ : ι → Σ n : ℕ, S α.1 n := fun i => ⟨k i, b i⟩
  have hinj : Function.Injective φ := by
    intro i j hij
    by_contra hne
    have hk : k i = k j := congrArg Sigma.fst hij
    have hbij : HEq (b i) (b j) := (Sigma.ext_iff.mp hij).2
    exact (hanti i j hne).false (nonempty_iso_of_rigidCores' (hW i) (hW j) (hb i) (hb j) (hr i)
      (hr j) hk hbij).some
  exact hinj.countable

/-- Enlarging a globally rigid core preserves rigidity, whether or not the
initial tuple itself has a label. -/
theorem rigidCore_mono {k m : ℕ} {B : Fin k ↪ M} {C : Fin m ↪ M}
    (hB : RigidCore R B) (f : Fin k ↪ Fin m) (hf : f.trans C = B) : RigidCore R C := by
  intro n D d hd e he H hH ht
  apply hB D d hd (f.trans e) (by rw [Function.Embedding.trans_assoc, he, hf]) H hH
  intro x hx htop
  apply ht x ?_ htop
  intro z hz
  obtain ⟨i, -, hi⟩ := Finset.mem_image.mp (hx hz)
  exact Finset.mem_image.mpr ⟨f i, Finset.mem_univ _, hi⟩

/-- Any globally rigid tuple has an actual labelled rigid cover. -/
theorem exists_labelled_core (hM : R.IsModel)
    (h : ∃ (k : ℕ) (B : Fin k ↪ M), RigidCore R B) :
    ∃ (k : ℕ) (B : Fin k ↪ M) (b : S α.1 k), R.eval B = some b ∧ RigidCore R B := by
  obtain ⟨k, B, hB⟩ := h
  obtain ⟨j, C, hC, hsome⟩ := hM.covering B
  obtain ⟨c, hc⟩ := Option.isSome_iff_exists.mp hsome
  exact ⟨k + j, C, c, hc, rigidCore_mono hB (Fin.castAddEmb j) hC⟩

end VaughtConjecture.Knight.TopSupportRigidCore

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.TopGradeTerminalCounting
section _Consolidated_008

/-! # Counting terminal classes directly from top-grade behaviour

At a countable stage the models are covered by countably many conditions, each met by
at most one isomorphism class:

* an actual globally rigid core of a given finite type (rigid-core comparison);
* no globally rigid core, and top grade eventually a given `K` (cap-native residual
  comparison, which consumes the coinitial top-grade tail itself);
* hollow top-grade growth (hollow-growth comparison).

The top-grade dichotomy places every model without a core in the second or third
condition. Eventual top grade zero leaves no actual top cell, so the empty tuple is then a
globally rigid core; the second condition therefore only occurs with `K > 0`.

No characteristic arity, stable spectrum, or characteristic-based growth predicate on
terminal classes is used. Growth prolongation and hollow-growth comparison are consumed
as hypotheses here and supplied in `ConstructedTerminalCountability`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.TopGradeTerminalCounting
open TypeTower StageType KnightRealization Value ExtOrd TopSupport Cardinal
noncomputable section
universe w
variable {α : LimitStage} {M : Type w} {W : KnightRealization α M}

/-- Countably many conditions, each met by at most one member of a family and jointly
covering it, make the family countable. -/
theorem countable_of_cover {ι κ : Type*} [Countable κ] (P : κ → ι → Prop)
    (hsub : ∀ c i j, P c i → P c j → i = j) (hcover : ∀ i, ∃ c, P c i) : Countable ι :=
  CountableCover.countable_of_cover P hsub hcover

/-- **Eventual top grade zero gives a rigid core**: every actual top grade is then zero,
so no actual cover has a top cell, and every tuple (in particular the empty one) is a
globally rigid core. -/
theorem rigidCore_of_isCoinitial_zero
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = 0})
    {k : ℕ} (B : Fin k ↪ M) : TopSupportRigidCore.RigidCore W B := by
  intro m C c hc e he H hH ht
  apply Set.Subset.antisymm hH.subset
  intro d hd
  have hg : c.scheme.scheme.grade d ≤ 0 :=
    (le_csSup c.topGrades_bddAbove (grade_mem_topGrades (mem_topSet.mp hd))).trans
      (topGrade_le_of_isCoinitial hcoin ⟨m, C, c, hc⟩)
  exact ((c.scheme.scheme.grade_pos d).ne' (Nat.le_zero.mp hg)).elim

/-- Without a globally rigid core, an eventual top grade is positive. -/
theorem pos_of_isCoinitial {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K})
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B) : 0 < K := by
  rcases Nat.eq_zero_or_pos K with rfl | hK
  · exact (hres (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
      (rigidCore_of_isCoinitial_zero hcoin _)).elim
  · exact hK

/-- **At most one coreless class per eventual top grade**: two countable models at the
same stage without globally rigid cores, whose top grades are eventually the same `K`,
are isomorphic. Positivity of `K` is derived, not assumed. -/
theorem nonempty_iso_of_isCoinitial {M₁ M₂ : Type w} [Countable M₁] [Countable M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (hM₁ : W₁.IsModel) (hM₂ : W₂.IsModel) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    Nonempty (W₁.Iso W₂) := by
  have := hM₁.nonempty
  have := hM₂.nonempty
  exact LowOnlyResidualClassification.nonempty_iso_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) hcoin₁ hcoin₂
    (pos_of_isCoinitial hcoin₁ hres₁) hres₁ hres₂

/-- **Counting by top-grade conditions.** At a countable stage, a pairwise non-isomorphic
family of countable models is countable when its growth members are hollow and hollow
growth members compare. The cover: an actual rigid core of a given finite type; no rigid
core and eventual top grade a given `K`; hollow growth. -/
theorem countable {ι : Type*} (hα : α.1.card ≤ Cardinal.aleph0)
    {N : ι → Type w} [∀ i, Countable (N i)]
    (W : ∀ i, KnightRealization α (N i)) (hW : ∀ i, (W i).IsModel)
    (hhollow : ∀ i, (W i).HasTopGradeGrowth → (W i).IsHollow)
    (hcompare : ∀ i j, (W i).HasTopGradeGrowth → (W j).HasTopGradeGrowth →
      (W i).IsHollow → (W j).IsHollow → Nonempty ((W i).Iso (W j)))
    (hanti : ∀ i j, i ≠ j → IsEmpty ((W i).Iso (W j))) : Countable ι := by
  have : ∀ n, Countable (S α.1 n) := fun n => StageType.countable_S hα n
  have heq : ∀ i j, Nonempty ((W i).Iso (W j)) → i = j := by
    intro i j h
    by_contra hne
    exact (hanti i j hne).false h.some
  refine countable_of_cover (κ := (Σ n : ℕ, S α.1 n) ⊕ ℕ ⊕ Unit)
    (Sum.elim
      (fun p i => ∃ B : Fin p.1 ↪ N i,
        (W i).eval B = some p.2 ∧ TopSupportRigidCore.RigidCore (W i) B)
      (Sum.elim
        (fun K i => (∀ {k : ℕ} (B : Fin k ↪ N i), ¬ TopSupportRigidCore.RigidCore (W i) B) ∧
          KnightRealization.IsCoinitial {x : (W i).LabelledExt | x.type.topGrade = K})
        (fun _ i => (W i).HasTopGradeGrowth ∧ (W i).IsHollow))) ?_ ?_
  · rintro (⟨k, p⟩ | K | ⟨⟩) i j hi hj
    · obtain ⟨B₁, h₁, r₁⟩ := hi
      obtain ⟨B₂, h₂, r₂⟩ := hj
      exact heq i j (TopSupportRigidCore.nonempty_iso_of_rigidCores (hW i) (hW j) h₁ h₂ r₁ r₂)
    · exact heq i j (nonempty_iso_of_isCoinitial (hW i) (hW j) hi.2 hj.2 hi.1 hj.1)
    · exact heq i j (hcompare i j hi.1 hj.1 hi.2 hj.2)
  · intro i
    by_cases hcore : ∃ (k : ℕ) (B : Fin k ↪ N i), TopSupportRigidCore.RigidCore (W i) B
    · obtain ⟨k, B, b, hb, hr⟩ := TopSupportRigidCore.exists_labelled_core (hW i) hcore
      exact ⟨.inl ⟨k, b⟩, B, hb, hr⟩
    · rcases (hW i).hasTopGradeGrowth_or_coinitial_constant with hg | ⟨K, hK⟩
      · exact ⟨.inr (.inr ()), hg, hhollow i hg⟩
      · exact ⟨.inr (.inl K), fun B hB => hcore ⟨_, B, hB⟩, hK⟩

/-- **Terminal countability from top-grade behaviour.** At a countable block, the terminal
classes are countable once non-hollow growth prolongs and hollow growth models compare.
Terminality turns the prolongation into hollowness of every growth representative. -/
theorem countable_terminalClass {ρ : Ordinal.{0}} (hρ : ρ < (aleph 1).ord)
    (hprolong : ∀ W : TerminalModel ρ, ¬ W.1.IsHollow → W.1.HasTopGradeGrowth →
      W.1.ProlongsToIn IsModelClass (blockStage_le_succ ρ))
    (hcompare : ∀ W V : TerminalModel ρ,
      W.1.HasTopGradeGrowth → V.1.HasTopGradeGrowth → W.1.IsHollow → V.1.IsHollow →
        Nonempty (W.1.Iso V.1)) : Countable (TerminalClass ρ) := by
  apply countable
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hρ)))
    (fun q : TerminalClass ρ => q.out.1) (fun q => q.out.2.1)
  · intro q hg
    by_contra hn
    exact q.out.2.2 (hprolong q.out hn hg)
  · intro q r
    exact hcompare q.out r.out
  · intro q r hne
    exact ⟨fun e => hne (Quotient.out_equiv_out.mp ⟨e⟩)⟩

/-- The same count in the neutral per-rank fibre contract. -/
theorem countableTerminalFibres_of_growth_results
    (hprolong : ∀ (ρ : Ordinal.{0}), ρ < (aleph 1).ord → ∀ W : TerminalModel ρ,
      ¬ W.1.IsHollow → W.1.HasTopGradeGrowth →
        W.1.ProlongsToIn IsModelClass (blockStage_le_succ ρ))
    (hcompare : ∀ (ρ : Ordinal.{0}), ρ < (aleph 1).ord →
      ∀ W V : TerminalModel ρ,
        W.1.HasTopGradeGrowth → V.1.HasTopGradeGrowth → W.1.IsHollow → V.1.IsHollow →
          Nonempty (W.1.Iso V.1)) : CountableTerminalFibres := by
  intro ρ hρ
  exact Cardinal.mk_le_aleph0_iff.mpr
    (countable_terminalClass hρ (hprolong ρ hρ) (hcompare ρ hρ))

end
end VaughtConjecture.Knight.TopGradeTerminalCounting

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.ConstructedTerminalCountability
section _Consolidated_009

/-! # Constructed terminal countability, before the spectrum applications

Non-hollow growth prolongs; hollow growth models compare. Together with the
top-grade count of `TopGradeTerminalCounting` (rigid cores, eventual top grade,
hollow growth), these give countable terminal fibres. The count consumes the
coinitial top-grade tail directly; it does not pass through characteristic.
Neither cofinal high-stage existence nor an exact-cardinality conclusion is an
input. Both cardinality and expansion-domain thinness consume this producer.

The historical namespace and theorem names are retained. This separates the
producer from the cardinality application, not from all rank-related imports
inside the existing classification infrastructure.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ConstructedSpectrumEndpoint
open TypeTower KnightRealization
universe w

/-- The constructed non-hollow growth prolongation producer at every block stage. -/
theorem growthAnchorProlongationAt {M : Type w} {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} (hW : W.IsModel) :
    GrowthAnchorProlongationAt W := by
  rintro ⟨hh, hg⟩
  rw [prolongsToIn_isModelClass_iff_on]
  exact NonHollowGrowthReceiving.prolongsToOnIn_of_eq_nextBlock hW hh hg
    (blockStage_succ_eq_nextBlock ρ) _

/-- Every countable-rank terminal fibre has countably many isomorphism classes. -/
theorem countableTerminalFibres : CountableTerminalFibres :=
  TopGradeTerminalCounting.countableTerminalFibres_of_growth_results
    (fun _ _ W hh hg => growthAnchorProlongationAt W.2.1 ⟨hh, hg⟩)
    (fun _ _ W V hgW hgV hhW hhV =>
      HollowGrowth.nonempty_iso W.2.1 V.2.1 hgW hgV hhW hhV)

end VaughtConjecture.Knight.ConstructedSpectrumEndpoint

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.ExpansionDomainEndpoint
section _Consolidated_010

/-! # Spectrum and thinness without global termination

Countable terminal losses and limit continuity give countable exceptions to
uniform logical comparison. Scott separation makes the persistent core a subsingleton;
counting that core and the `ℵ₁` countable complements gives the upper bound without Morley.
Locally constructed top-free terminal models supply nonempty successor losses and the lower
bound. Direct analytic BF boundedness supplies thinness separately.

This is the recommended combined spectrum/thinness entry point. It never needs
to prove that every counted class eventually stops. Historical cardinality
proofs remain separate; the old perfect-set names delegate here. The theorem
is about the repository's infinitary sentence and defined spectrum, not a
first-order Vaught statement; mathematical definitional review remains separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomainEndpoint

open FirstOrder Language Cardinal Spectrum StoppingRankFiltration

/-- All construction receipts for generic filtration counting and sentence separation. -/
def certificate : FiltrationCertificate Classes knightLang.Sentenceω realizes :=
  ExpansionDomain.filtrationCertificate ConstructedSpectrumEndpoint.countableTerminalFibres
    ExpansionDomain.cofinal_losses

/-- The certificate supplies cardinality and sentence-minimality; countable BF quotients
and analytic boundedness supply thinness independently of sentence recovery. -/
theorem filtration_conclusions :
    #Classes = aleph 1 ∧ knightSentence.IsThinOnNatModels ∧
      ∀ φ, ({q : Classes | realizes φ q} : Set Classes).Countable ∨
        ({q : Classes | ¬ realizes φ q} : Set Classes).Countable :=
  ⟨certificate.cardinality,
    ExpansionDomain.isThinOnNatModels_of_bfBoundedness
      ConstructedSpectrumEndpoint.countableTerminalFibres,
    certificate.countable_truth_side⟩

/-- Direct boundedness thinness from uniform finite-cover comparison and countable
terminal fibres. Neither sentence-minimality nor sentence recovery is used. -/
theorem isThinOnNatModels : knightSentence.IsThinOnNatModels :=
  ExpansionDomain.isThinOnNatModels_of_bfBoundedness
    ConstructedSpectrumEndpoint.countableTerminalFibres

/-- Exact spectrum from Scott-separated core counting and local losses. Neither thinness,
Morley counting, nor eventual departure is used in this proof. -/
theorem natModelSpectrum_eq_aleph_one : natModelSpectrum knightSentence = aleph 1 := by
  rw [natModelSpectrum_knightSentence]
  exact certificate.cardinality

/-- The standard direct upper bound, retained under the existing public name. -/
theorem natModelSpectrum_le_aleph_one : natModelSpectrum knightSentence ≤ aleph 1 :=
  natModelSpectrum_eq_aleph_one.le

/-- The all-countable-carrier spectrum agrees, since there are no finite models. -/
theorem allCountableSpectrum_eq_aleph_one : allCountableSpectrum knightSentence = aleph 1 :=
  allCountableSpectrum_knightSentence.trans natModelSpectrum_eq_aleph_one

/-- The natural-number perfect-set property fails, independently of global termination. -/
theorem not_vaughtConjecturePerfectSetFor : ¬ VaughtConjecturePerfectSetFor knightSentence :=
  not_vaughtConjecturePerfectSetFor_of_thin
    (by rw [natModelSpectrum_eq_aleph_one]; exact aleph0_lt_aleph_one) isThinOnNatModels

/-- The all-countable perfect-set property fails, with the finite-tier guard explicit. -/
theorem not_allCountableVaughtConjecturePerfectSetFor :
    ¬ AllCountableVaughtConjecturePerfectSetFor knightSentence :=
  not_allCountableVaughtConjecturePerfectSetFor_of_thin
    (by rw [allCountableSpectrum_eq_aleph_one]; exact aleph0_lt_aleph_one)
    isThinOnNatModels hasNoFiniteModels_knightSentence

end VaughtConjecture.Knight.ExpansionDomainEndpoint

end

end _Consolidated_010
