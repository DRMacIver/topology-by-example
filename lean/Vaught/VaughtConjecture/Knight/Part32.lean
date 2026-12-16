/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.ModelTheory.Part02
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part31
public import VaughtConjecture.Spectrum.All

/-!
# `VaughtConjecture.Knight.Part32`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.ExpansionDomainBF
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.BFBoundednessThinness
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ExpansionDomainUniform
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ExpansionDomainCertificate
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.TopSupportRigidCore
section _Consolidated_005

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

end _Consolidated_005
