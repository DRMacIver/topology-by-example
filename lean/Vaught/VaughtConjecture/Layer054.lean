/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer004
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer046

/-!
# `VaughtConjecture.Layer054`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.RootedExtension
section _Consolidated_001

/-! # The core-rooted extension property and its back-and-forth consumer

Knight's Prop. 7.3.3 is a ONE-model, core-rooted extension theorem: over tuples containing a
finite core, every coface satisfying the forced characteristic-arity/anchor restrictions is
realized.  Prop. 10.2.1 then says "apply Prop. 7.3.3 and perform a back-and-forth".  This
module compiles that back-and-forth, generically:

* `RootedAdmissibility α` — a predicate on rooted extensions (root embedding, base label,
  extension label);
* `RootedExtensionOver W core Adm` — over every evaluated tuple containing `core`, every
  admissible rooted extension of the realized label is realized in `W`;
* `RealizedAdmissible W Adm` — every realized rooted extension is admissible;
* `restrictedStepSupply_of_rootedExtension` — the extension property for ONE shared
  admissibility predicate, with every realized extension admissible, yields the selected
  transfer step below every common chart containing the cores;
* `nonempty_iso_of_rootedExtension` — hence two exactly-consistent covering realizations on
  countable carriers with cores of equal label are isomorphic.

This is a SUFFICIENT ADAPTER for the pair-local interface of `TerminalParameterCode`
(`PairLocalTerminalData`): the seed's actual consumer (Prop. 10.2.1) only alternates
Prop. 7.3.3 in a back-and-forth, i.e. needs one selected transfer step at each reached
common chart, not a global one-model extension theory.

The proof is the restricted common-chart step supply below core-containing nodes, seeded by
the cores (`nonempty_iso_of_restrictedCommonChartStepSupply`): a scheduled new point is
absorbed by covering into a realized rooted extension, which is admissible, hence realized
over the other side's chart by the extension property.  No universal menu intersection
between arbitrary source models is involved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

/-- An admissibility predicate on rooted extensions: root embedding, base label, extension
label. -/
abbrev RootedAdmissibility (α : LimitStage) : Type 1 :=
  ∀ {n N : ℕ}, (Fin n ↪ Fin N) → S α.1 n → S α.1 N → Prop

variable {α : LimitStage} {M : Type w}

/-- **The core-rooted extension property** (Prop. 7.3.3 shape): over every evaluated tuple
containing the core, every admissible rooted extension of the realized label is realized. -/
def RootedExtensionOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ {N : ℕ} (f : Fin n ↪ Fin N) (P : S α.1 N), typeMap f P = some p → Adm f p P →
      ∃ u : Fin N ↪ M, f.trans u = t ∧ W.eval u = some P

/-- Every realized rooted extension **over a tuple containing the root** is admissible
(root-sensitive: the back-and-forth only consults admissibility at charts containing the
selected root, and it carries the root embedding). -/
def RealizedAdmissibleOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n N : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (f : Fin n ↪ Fin N) (u : Fin N ↪ M)
    (P : S α.1 N), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p → f.trans u = t → W.eval u = some P → Adm f p P

/-- Every realized rooted extension is admissible (the root-free, stronger form). -/
def RealizedAdmissible (W : KnightRealization α M) (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n N : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (f : Fin n ↪ Fin N) (u : Fin N ↪ M)
    (P : S α.1 N), W.eval t = some p → f.trans u = t → W.eval u = some P → Adm f p P

theorem RealizedAdmissible.over {W : KnightRealization α M} {Adm : RootedAdmissibility α}
    (h : RealizedAdmissible W Adm) {c : ℕ} (core : Fin c ↪ M) :
    RealizedAdmissibleOver W core Adm :=
  fun t p f u P _ ht hf hu => h t p f u P ht hf hu

/-- The rooted embedding of a chart into a covering of its one-point extension. -/
theorem trans_snoc_cover {n k : ℕ} {t : Fin n ↪ M} {x : M} {hx : x ∉ Set.range t}
    {s : Fin (n + 1 + k) ↪ M} (hst : (Fin.castAddEmb k).trans s = snoc t x hx) :
    (Fin.castSuccEmb.trans (Fin.castAddEmb k)).trans s = t := by
  ext i
  have h := DFunLike.congr_fun hst (Fin.castSucc i)
  simp only [Function.Embedding.trans_apply, Fin.castAddEmb_apply] at h
  change s (Fin.castAdd k (Fin.castSucc i)) = t i
  rw [h]
  exact snoc_apply_castSucc t x hx i

theorem cover_mem_range {n k : ℕ} {t : Fin n ↪ M} {x : M} {hx : x ∉ Set.range t}
    {s : Fin (n + 1 + k) ↪ M} (hst : (Fin.castAddEmb k).trans s = snoc t x hx) :
    ∃ i, s i = x := by
  refine ⟨Fin.castAdd k (Fin.last n), ?_⟩
  have h := DFunLike.congr_fun hst (Fin.last n)
  simp only [Function.Embedding.trans_apply, Fin.castAddEmb_apply] at h
  rw [h]
  exact snoc_apply_last t x hx

/-- The common charts containing a given pair of cores. -/
def ContainsCores {M₁ M₂ : Type w} {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (nd : CommonChartNode (A₁ := W₁) (A₂ := W₂)) : Prop :=
  ∃ e : Fin c ↪ Fin nd.arity, e.trans nd.tuple₁ = core₁ ∧ e.trans nd.tuple₂ = core₂

/-- **The selected transfer step from the core-rooted extension property**: below every
common chart containing the cores, a scheduled point is absorbed — covering realizes a
rooted extension on its side, admissibility transfers it, and the other side's extension
property realizes it over the other chart. -/
theorem restrictedStepSupply_of_rootedExtension {M₁ M₂ : Type w}
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    RestrictedCommonChartStepSupply (A₁ := W₁) (A₂ := W₂) (ContainsCores core₁ core₂) := by
  classical
  rintro nd ⟨e, he₁, he₂⟩ z
  rcases z with x | y
  · by_cases hx : x ∈ Set.range nd.tuple₁
    · obtain ⟨i, hi⟩ := hx
      exact ⟨⟨⟨nd, Function.Embedding.refl _, rfl, rfl,
        fun x' hx' => ⟨i, hi.trans (Sum.inl.inj hx')⟩,
        fun y hy => absurd hy Sum.inl_ne_inr⟩, ⟨e, he₁, he₂⟩⟩⟩
    · obtain ⟨k, s₁, hst, hsome⟩ := hc₁ (snoc nd.tuple₁ x hx)
      obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
      let f : Fin nd.arity ↪ Fin (nd.arity + 1 + k) := Fin.castSuccEmb.trans (Fin.castAddEmb k)
      have hft : f.trans s₁ = nd.tuple₁ := trans_snoc_cover hst
      have hadm : Adm f nd.type P := hadm₁ nd.tuple₁ nd.type f s₁ P ⟨e, he₁⟩ nd.eval₁ hft hP
      have htm : typeMap f P = some nd.type := by
        rw [← exactParent_typeMap h₁ s₁ P f hP, hft]
        exact nd.eval₁
      obtain ⟨u, hut, huP⟩ := hext₂ nd.tuple₂ nd.type ⟨e, he₂⟩ nd.eval₂ f P htm hadm
      refine ⟨⟨⟨⟨nd.arity + 1 + k, s₁, u, P, hP, huP⟩, f, hft, hut, ?_, ?_⟩, ?_⟩⟩
      · intro x' hx'
        obtain ⟨i, hi⟩ := cover_mem_range hst
        exact ⟨i, hi.trans (Sum.inl.inj hx')⟩
      · exact fun y hy => absurd hy Sum.inl_ne_inr
      · refine ⟨e.trans f, ?_, ?_⟩
        · rw [Function.Embedding.trans_assoc, hft, he₁]
        · rw [Function.Embedding.trans_assoc, hut, he₂]
  · by_cases hy : y ∈ Set.range nd.tuple₂
    · obtain ⟨i, hi⟩ := hy
      exact ⟨⟨⟨nd, Function.Embedding.refl _, rfl, rfl,
        fun x hx => absurd hx.symm Sum.inl_ne_inr,
        fun y' hy' => ⟨i, hi.trans (Sum.inr.inj hy')⟩⟩, ⟨e, he₁, he₂⟩⟩⟩
    · obtain ⟨k, s₂, hst, hsome⟩ := hc₂ (snoc nd.tuple₂ y hy)
      obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
      let f : Fin nd.arity ↪ Fin (nd.arity + 1 + k) := Fin.castSuccEmb.trans (Fin.castAddEmb k)
      have hft : f.trans s₂ = nd.tuple₂ := trans_snoc_cover hst
      have hadm : Adm f nd.type P := hadm₂ nd.tuple₂ nd.type f s₂ P ⟨e, he₂⟩ nd.eval₂ hft hP
      have htm : typeMap f P = some nd.type := by
        rw [← exactParent_typeMap h₂ s₂ P f hP, hft]
        exact nd.eval₂
      obtain ⟨u, hut, huP⟩ := hext₁ nd.tuple₁ nd.type ⟨e, he₁⟩ nd.eval₁ f P htm hadm
      refine ⟨⟨⟨⟨nd.arity + 1 + k, u, s₂, P, huP, hP⟩, f, hut, hft, ?_, ?_⟩, ?_⟩⟩
      · exact fun x hx => absurd hx.symm Sum.inl_ne_inr
      · intro y' hy'
        obtain ⟨i, hi⟩ := cover_mem_range hst
        exact ⟨i, hi.trans (Sum.inr.inj hy')⟩
      · refine ⟨e.trans f, ?_, ?_⟩
        · rw [Function.Embedding.trans_assoc, hut, he₁]
        · rw [Function.Embedding.trans_assoc, hft, he₂]

/-- **The root-preserving back-and-forth consumer**: two exactly-consistent covering
realizations on countable carriers, with the core-rooted extension property for one shared
admissibility predicate, every realized rooted extension admissible, and cores of equal label,
are isomorphic by an isomorphism carrying one core onto the other coordinatewise. -/
theorem exists_iso_of_rootedExtension {M₁ M₂ : Type w}
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (s : S α.1 c) (hs₁ : W₁.eval core₁ = some s) (hs₂ : W₂.eval core₂ = some s)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    ∃ e : W₁.Iso W₂, ∀ i, e.1 (core₁ i) = core₂ i :=
  exists_iso_of_restrictedCommonChartStepSupply h₁ h₂ (ContainsCores core₁ core₂)
    ⟨c, core₁, core₂, s, hs₁, hs₂⟩ ⟨Function.Embedding.refl _, rfl, rfl⟩
    (restrictedStepSupply_of_rootedExtension h₁ h₂ hc₁ hc₂ Adm core₁ core₂ hext₁ hext₂
      hadm₁ hadm₂)

/-- **The back-and-forth consumer**: two exactly-consistent covering realizations on
countable carriers, with the core-rooted extension property for one shared admissibility
predicate, every realized rooted extension admissible, and cores of equal label, are
isomorphic. -/
theorem nonempty_iso_of_rootedExtension {M₁ M₂ : Type w}
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (s : S α.1 c) (hs₁ : W₁.eval core₁ = some s) (hs₂ : W₂.eval core₂ = some s)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    Nonempty (W₁.Iso W₂) :=
  let ⟨e, _⟩ := exists_iso_of_rootedExtension h₁ h₂ hc₁ hc₂ Adm core₁ core₂ s hs₁ hs₂ hext₁
    hext₂ hadm₁ hadm₂
  ⟨e⟩

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OnePointRootedExtension
section _Consolidated_002

/-! # Literal one-point rooted transfer: interface, terminal dichotomy, iteration

## The request-local dichotomy (Lemma 5.5.1 + Prop. 7.3.3 reorganized)

The paper's two global cases — hollow/finite characteristic ⇒ requests transfer (Prop. 7.3.3);
non-hollow/infinite characteristic ⇒ the model prolongs (Lemma 5.5.1) — reorganized as one
request-local disjunction: every selected rooted one-point request is realized, or the source
prolongs to the next block.  At a terminal source the second disjunct is impossible, so every
request transfers.  The substantive direction (from a failed request, build the next-block
prolongation) is
the provisional `M⁺` construction, parked: it needs the faithful transitivity of `⇒`
(Lemma 2.3.14, blocked math).

## Iteration

`rootedExtensionOver_of_onePoint`: literal one-point rooted transfer iterates to the
finite-extension `RootedExtensionOver` (trivial admissibility): walk the plan of the target
from the face `image f` to the full face one coordinate at a time
(`IsPlan.exists_visible_card_succ_superface`), extending the enumeration by `snoc`; at the full
face the enumeration is a bijection and exact consistency reindexes the realization to `f`.
Admissibility is trivial: the paper's cutoff clauses are automatic on tail-core charts
(`FiniteCoreEnvelope`).  Hence KVC need only supply literal one-point transfer over the
selected root.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {α : LimitStage} {M : Type w}

/-- **Literal one-point rooted transfer** (Prop. 7.3.3's shape): over every evaluated tuple
containing the root, every admissible one-point extension of the realized label is realized
(the new point is the last coordinate). -/
def OnePointRootedExtensionOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S α.1 (n + 1)), typeMap Fin.castSuccEmb P = some p → Adm Fin.castSuccEmb p P →
      ∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P

/-- Finite-extension transfer specializes to one-point transfer. -/
theorem RootedExtensionOver.onePoint {W : KnightRealization α M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility α} (h : RootedExtensionOver W core Adm) :
    OnePointRootedExtensionOver W core Adm :=
  fun t p he ht P hP hadm => h t p he ht Fin.castSuccEmb P hP hadm

/-- **The request-local dichotomy at a block** (Lemma 5.5.1 + Prop. 7.3.3 merged): every
selected one-point request over the root is realized, or the source prolongs to the next
block within the models. -/
def OnePointTransferOrProlongation {ρ : Ordinal.{0}} (W : KnightRealization (blockStage ρ) M)
    {c : ℕ} (core : Fin c ↪ M) (Adm : RootedAdmissibility (blockStage ρ)) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S (blockStage ρ).1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S (blockStage ρ).1 (n + 1)), typeMap Fin.castSuccEmb P = some p →
      Adm Fin.castSuccEmb p P →
      (∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P) ∨
        W.ProlongsToIn IsModelClass (blockStage_le_succ ρ)

/-- **At a terminal source every selected request transfers.** -/
theorem onePointRootedExtensionOver_of_noProlongation {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility (blockStage ρ)} (h : OnePointTransferOrProlongation W core Adm)
    (hstop : W.NoProlongationToIn IsModelClass (blockStage_le_succ ρ)) :
    OnePointRootedExtensionOver W core Adm := by
  intro n t p he ht P hP hadm
  rcases h t p he ht P hP hadm with hreal | hpro
  · exact hreal
  · exact absurd hpro hstop

/-- The global dichotomy implies the request-local one: on the transfer branch every request
is realized; on the prolongation branch the second disjunct holds. -/
theorem onePointTransferOrProlongation_of_dichotomy {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} {c : ℕ} {core : Fin c ↪ M}
    {Adm : RootedAdmissibility (blockStage ρ)}
    (h : OnePointRootedExtensionOver W core Adm ∨
      W.ProlongsToIn IsModelClass (blockStage_le_succ ρ)) :
    OnePointTransferOrProlongation W core Adm := by
  intro n t p he ht P hP hadm
  rcases h with htr | hpro
  · exact Or.inl (htr t p he ht P hP hadm)
  · exact Or.inr hpro

/-! ### Iteration -/

open AmalgamationPlan

/-- The trivial admissibility predicate. -/
def AdmTop (α : LimitStage) : RootedAdmissibility α := fun _ _ _ => True

theorem image_snoc_univ {n N : ℕ} (e : Fin n ↪ Fin N) (x : Fin N) (hx : x ∉ Set.range e) :
    (Finset.univ : Finset (Fin (n + 1))).image (snoc e x hx) =
      insert x (Finset.univ.image e) := by
  ext y
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert]
  constructor
  · rintro ⟨i, rfl⟩
    rcases eq_or_ne i (Fin.last n) with rfl | h
    · left; exact snoc_apply_last e x hx
    · obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr h
      right; exact ⟨j, (snoc_apply_castSucc e x hx j).symm⟩
  · rintro (hy | ⟨j, rfl⟩)
    · exact ⟨Fin.last n, (snoc_apply_last e x hx).trans hy.symm⟩
    · exact ⟨j.castSucc, snoc_apply_castSucc e x hx j⟩

/-- The chain invariant at a visible face `B` of `P`: an enumeration `e` of `B` extending `f`
through `c`, and a realization of `P ↾ e` extending `t` through `c`. -/
structure FaceRealization (W : KnightRealization α M) {n N : ℕ} (t : Fin n ↪ M)
    (f : Fin n ↪ Fin N) (P : S α.1 N) (B : Finset (Fin N)) : Type w where
  k : ℕ
  e : Fin k ↪ Fin N
  image_e : Finset.univ.image e = B
  c : Fin n ↪ Fin k
  c_e : c.trans e = f
  u : Fin k ↪ M
  c_u : c.trans u = t
  hvis : Finset.univ.image e ∈ P.scheme.scheme.plan
  eval_u : W.eval u = some (P.restrictFace e hvis)

/-- The chain step: a visible superface with one more coordinate. -/
theorem FaceRealization.step {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N}
    {B C : Finset (Fin N)} (R : FaceRealization W t f P B) (hC : C ∈ P.scheme.scheme.plan)
    (hBC : B ⊂ C) (hcard : C.card = B.card + 1) : Nonempty (FaceRealization W t f P C) := by
  classical
  obtain ⟨x, hxC, hxB⟩ := Finset.exists_of_ssubset hBC
  have hCeq : C = insert x B := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · exact Finset.insert_subset hxC hBC.subset
    · rw [Finset.card_insert_of_notMem hxB, hcard]
  have hx : x ∉ Set.range R.e := by
    rintro ⟨i, hi⟩
    apply hxB
    rw [← R.image_e]
    exact Finset.mem_image.mpr ⟨i, Finset.mem_univ _, hi⟩
  let e' := snoc R.e x hx
  have himg : Finset.univ.image e' = C := by
    rw [image_snoc_univ, R.image_e, hCeq]
  have hvis' : Finset.univ.image e' ∈ P.scheme.scheme.plan := himg ▸ hC
  have hP' : typeMap e' P = some (P.restrictFace e' hvis') := typeMap_eq_some e' P hvis'
  have hstep : typeMap Fin.castSuccEmb (P.restrictFace e' hvis') =
      some (P.restrictFace R.e R.hvis) := by
    rw [typeMap_trans Fin.castSuccEmb e' P _ hP', castSuccEmb_trans_snoc]
    exact typeMap_eq_some R.e P R.hvis
  have hroot' : ∃ e₀ : Fin c₀ ↪ Fin R.k, e₀.trans R.u = core := by
    obtain ⟨e₀, he₀⟩ := hroot
    exact ⟨e₀.trans R.c, by rw [Function.Embedding.trans_assoc, R.c_u, he₀]⟩
  obtain ⟨u', hu'u, hu'P⟩ := hone R.u _ hroot' R.eval_u _ hstep trivial
  refine ⟨⟨R.k + 1, e', himg, R.c.trans Fin.castSuccEmb, ?_, u', ?_, hvis', hu'P⟩⟩
  · rw [Function.Embedding.trans_assoc, castSuccEmb_trans_snoc, R.c_e]
  · rw [Function.Embedding.trans_assoc, hu'u, R.c_u]

/-- A maximal realized face is full: every proper face admits a strict extension. -/
theorem FaceRealization.exists_full {α : LimitStage} {M : Type*}
    {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N}
    {B : Finset (Fin N)} (hB : B ∈ P.scheme.scheme.plan)
    (R : FaceRealization W t f P B) : Nonempty (FaceRealization W t f P Finset.univ) := by
  classical
  let faces := Finset.univ.filter fun C : Finset (Fin N) =>
    C ∈ P.scheme.scheme.plan ∧ Nonempty (FaceRealization W t f P C)
  have hinit : B ∈ faces := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hB, ⟨R⟩⟩
  obtain ⟨C, hC, hmax⟩ := faces.exists_max_image Finset.card ⟨_, hinit⟩
  obtain ⟨hCvis, ⟨RC⟩⟩ := (Finset.mem_filter.mp hC).2
  by_cases hfull : C = Finset.univ
  · exact ⟨hfull ▸ RC⟩
  obtain ⟨D, hD, hCD, hcard⟩ :=
    P.scheme.scheme.isPlan.exists_visible_card_succ_superface hCvis hfull
  have hDmem : D ∈ faces := Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, hD, RC.step hone hroot hD hCD hcard⟩
  have hle := hmax D hDmem
  omega

/-- Climb the plan to the full face. -/
theorem FaceRealization.exists_univ {W : KnightRealization α M} {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) {n N : ℕ} {t : Fin n ↪ M}
    (hroot : ∃ e₀ : Fin c₀ ↪ Fin n, e₀.trans t = core) {f : Fin n ↪ Fin N} {P : S α.1 N} :
    ∀ (m : ℕ) (B : Finset (Fin N)), B ∈ P.scheme.scheme.plan → N - B.card = m →
      FaceRealization W t f P B → Nonempty (FaceRealization W t f P Finset.univ) := by
  intro _ B hB _ R
  exact R.exists_full hone hroot hB

/-- **One-point rooted transfer iterates to finite-extension rooted transfer** (trivial
admissibility). -/
theorem rootedExtensionOver_of_onePoint {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) {c₀ : ℕ} {core : Fin c₀ ↪ M}
    (hone : OnePointRootedExtensionOver W core (AdmTop α)) :
    RootedExtensionOver W core (AdmTop α) := by
  intro n t p hroot ht N f P hfP _
  -- the base face
  have hvis : Finset.univ.image f ∈ P.scheme.scheme.plan :=
    (typeMap_isSome_iff f P).mp (by rw [hfP]; rfl)
  have hp : P.restrictFace f hvis = p := by
    have := typeMap_eq_some f P hvis
    rw [hfP] at this
    exact (Option.some_injective _ this).symm
  let R₀ : FaceRealization W t f P (Finset.univ.image f) :=
    ⟨n, f, rfl, Function.Embedding.refl _, Function.Embedding.refl_trans _, t,
      Function.Embedding.refl_trans _, hvis, by rw [hp]; exact ht⟩
  obtain ⟨R⟩ :=
    R₀.exists_full hone hroot hvis
  -- the full face: `e` is a bijection
  have hsurj : Function.Surjective R.e := by
    intro y
    have hy : y ∈ Finset.univ.image R.e := by rw [R.image_e]; exact Finset.mem_univ y
    obtain ⟨i, -, hi⟩ := Finset.mem_image.mp hy
    exact ⟨i, hi⟩
  let eq : Fin R.k ≃ Fin N := R.e.equivOfSurjective hsurj
  let g : Fin N ↪ Fin R.k := eq.symm.toEmbedding
  have hge : g.trans R.e = Function.Embedding.refl _ :=
    Function.Embedding.ext fun y => eq.apply_symm_apply y
  have heg : R.e.trans g = Function.Embedding.refl _ :=
    Function.Embedding.ext fun i => eq.symm_apply_apply i
  refine ⟨g.trans R.u, ?_, ?_⟩
  · have hf : f.trans (g.trans R.u) = (R.c.trans R.e).trans (g.trans R.u) :=
      congrArg (fun h : Fin n ↪ Fin N => h.trans (g.trans R.u)) R.c_e.symm
    rw [hf, Function.Embedding.trans_assoc, ← Function.Embedding.trans_assoc R.e g R.u, heg,
      Function.Embedding.refl_trans, R.c_u]
  · rw [exactParent_typeMap hcons R.u _ g R.eval_u,
      typeMap_trans g R.e P _ (typeMap_eq_some R.e P R.hvis), hge, typeMap_refl]

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.EntailmentDomainCashout
section _Consolidated_003

/-! # The entailment-domain cash-out: Theorem 10.1.2's consumer

Proposition 7.3.3 realizes a requested one-point type `P` over a tuple `t` by building an
**entailment domain** `D*` over a context `ctx ⊇ t` (§§8–9) and showing (Lemma 10.1.1) that
every realized type with domain `D*` and the prescribed `−∞`-pattern projects literally to `P`
(Theorem 10.1.2).  Only the last step is consumed here.

The **one-request certificate** `EntailmentCertificate W t P` records: a realized context
tuple and its type; the extension domain `D*` bundled as a `SemScheme` extending the
context's domain; a respecting labelling `q'` of `D*` extending the context's labels; the
coordinate projection from the requested one-point type into the context's one-point
extension; and the Lemma 10.1.1 correctness statement — every coface of the context with
domain `D*` and the `−∞`-pattern of `q'` projects to `P`.
Clause (4)(a)(ii) of the model (`IsModel.bottomPattern`)
then realizes a coface of the context with domain `D*` and that pattern
(`BottomPatternFamily D* q'` fixes the domain as well as the pattern), correctness projects
its label to `P`, and exact consistency performs the projection on the realization
(`onePointOccurrence_of_entailmentCertificate`).

A certificate for every selected request is exactly literal one-point rooted transfer
(`onePointRootedExtensionOver_of_certificates`); the existing iteration upgrades it to
finite rooted transfer (`rootedExtensionOver_of_certificates`), and from there to the
selected common-chart step of the quotient-local terminal consumer
(`restrictedStepSupply_of_certificates`).  The construction of `D*` and the proof of its
correctness (§§8–9, Lemma 10.1.1) remain producer obligations: they are the certificate's
fields, never proved here.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {α : LimitStage} {M : Type w}

/-- **The one-request entailment certificate** (Theorem 10.1.2's input for one request): a
realized context containing the request tuple, an extension domain `D*` of the context with
a respecting labelling extending the context's labels, and the correctness statement that
every coface of the context with domain `D*` and that `−∞`-pattern projects to the requested
one-point type `P` along the coordinate projection. -/
structure EntailmentCertificate (W : KnightRealization α M) {n : ℕ} (t : Fin n ↪ M)
    (P : S α.1 (n + 1)) where
  /-- The arity of the context. -/
  m : ℕ
  /-- The context tuple. -/
  ctx : Fin m ↪ M
  /-- The realized type of the context. -/
  p₀ : S α.1 m
  /-- The context is realized. -/
  eval_ctx : W.eval ctx = some p₀
  /-- The request tuple sits inside the context. -/
  proj : Fin n ↪ Fin m
  /-- … at these coordinates. -/
  proj_ctx : proj.trans ctx = t
  /-- The entailment domain `D*`, as a domain with semantics on `m + 1` points. -/
  D : SemScheme (m + 1)
  /-- `D*` extends the context's domain: `D*⟨m,m⟩ = dom p₀`. -/
  extendsDomain : ExtendsDomain p₀ D
  /-- The prescribed labelling of `D*`. -/
  q' : Cell D.scheme → ExtOrd
  /-- It respects the semantics of `D*` (no stage bound). -/
  respects : RespectsSemantics D.rows q'
  /-- It extends the context's labels along the initial face. -/
  extends_label : ∀ d, q' (extendsDomain.cellOf d) = p₀.label d
  /-- **Lemma 10.1.1 (correctness)**: every coface of the context with domain `D*` and the
  `−∞`-pattern of `q'` projects literally to `P` (the paper's `s_y = p*`). -/
  correct : ∀ q : S α.1 (m + 1), q ∈ BottomPatternFamily D q' → IsCoface p₀ q →
    typeMap (onePointProj proj) q = some P

/-- **Theorem 10.1.2, consumed**: a certificate yields the requested occurrence — the
model's clause (4)(a)(ii) realizes a coface of the context with domain `D*` and the
prescribed pattern, correctness projects its label to `P`, and exact consistency projects
the realization. -/
theorem onePointOccurrence_of_entailmentCertificate {W : KnightRealization α M}
    (hW : W.IsModel) {n : ℕ} {t : Fin n ↪ M} {P : S α.1 (n + 1)}
    (C : EntailmentCertificate W t P) :
    ∃ u : Fin (n + 1) ↪ M, Fin.castSuccEmb.trans u = t ∧ W.eval u = some P := by
  obtain ⟨y, hy, q, hqU, hcof, hq⟩ :=
    hW.bottomPattern C.ctx C.p₀ C.eval_ctx C.D C.extendsDomain C.q' C.respects C.extends_label
  refine ⟨(onePointProj C.proj).trans (snoc C.ctx y hy), ?_, ?_⟩
  · ext i
    change snoc C.ctx y hy (onePointProj C.proj (Fin.castSucc i)) = t i
    rw [onePointProj_castSucc, snoc_apply_castSucc]
    exact congrArg (fun e : Fin n ↪ M => e i) C.proj_ctx
  · rw [exactParent_typeMap hW.consistent _ q _ hq]
    exact C.correct q hqU hcof

/-- **Certificates for every selected request = literal one-point rooted transfer**: the
producer obligation of the upper-bound route, request by request. -/
def EntailmentCertificateSupply (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ (P : S α.1 (n + 1)), typeMap Fin.castSuccEmb P = some p → Adm Fin.castSuccEmb p P →
      Nonempty (EntailmentCertificate W t P)

/-- Certificates give literal one-point rooted transfer. -/
theorem onePointRootedExtensionOver_of_certificates {W : KnightRealization α M}
    (hW : W.IsModel) {c : ℕ} {core : Fin c ↪ M} {Adm : RootedAdmissibility α}
    (h : EntailmentCertificateSupply W core Adm) : OnePointRootedExtensionOver W core Adm :=
  fun t p hroot ht P hP hadm =>
    (h t p hroot ht P hP hadm).elim fun C => onePointOccurrence_of_entailmentCertificate hW C

/-- Certificates give finite rooted transfer (trivial admissibility, by the one-point
iteration). -/
theorem rootedExtensionOver_of_certificates {W : KnightRealization α M} (hW : W.IsModel)
    {c : ℕ} {core : Fin c ↪ M} (h : EntailmentCertificateSupply W core (AdmTop α)) :
    RootedExtensionOver W core (AdmTop α) :=
  rootedExtensionOver_of_onePoint hW.consistent (onePointRootedExtensionOver_of_certificates hW h)

/-- Under trivial admissibility every realized rooted extension is admissible. -/
theorem realizedAdmissibleOver_admTop (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M) :
    RealizedAdmissibleOver W core (AdmTop α) :=
  fun _ _ _ _ _ _ _ _ _ => trivial

/-- **The quotient-local terminal consumer from certificates**: certificate supplies over the
two selected cores give the selected common-chart step between two models. -/
theorem restrictedStepSupply_of_certificates {M₁ M₂ : Type w}
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsModel) (h₂ : W₂.IsModel) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (hc₁ : EntailmentCertificateSupply W₁ core₁ (AdmTop α))
    (hc₂ : EntailmentCertificateSupply W₂ core₂ (AdmTop α)) :
    RestrictedCommonChartStepSupply (A₁ := W₁) (A₂ := W₂) (ContainsCores core₁ core₂) :=
  restrictedStepSupply_of_rootedExtension h₁.consistent h₂.consistent h₁.covering h₂.covering
    (AdmTop α) core₁ core₂ (rootedExtensionOver_of_certificates h₁ hc₁)
    (rootedExtensionOver_of_certificates h₂ hc₂) (realizedAdmissibleOver_admTop W₁ core₁)
    (realizedAdmissibleOver_admTop W₂ core₂)

end VaughtConjecture.Knight

end

end _Consolidated_003
