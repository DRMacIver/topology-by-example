/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Combinatorics.All
public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Methods.Part01
public import InfinitaryLogic.Methods.Part02
public import InfinitaryLogic.Methods.Part03
public import InfinitaryLogic.ModelTheory.Part01

/-!
# `InfinitaryLogic.Methods.Part04`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Methods.LocalEMTruthLemma
section _Consolidated_001

/-!
# The local EM truth lemma, layer 2: readiness + the staged truth lemma

The truth-lemma endpoints of the `EMContext` re-base, ported from `EMTermModel.lean:1030–1379`
(Steps 4D-7 and 4D-9) onto the countable local stack. Three parts.

**Generic readiness** (`section TruthReadiness`, over any `[Λ.Structure M]`): the `⋁`/`⋀`-
completeness mixin `LocalEMContext.OmegaComplete` with its easy directions
(`eventualDeepTruth_iSup_of_exists`, `eventualDeepTruth_iInf_forall`), the decidedness predicate
`LocalEMContext.Decided`, and the recursive readiness predicate `LocalEMContext.TLReady`. Ported
from `EMTermModel.lean:1041–1102` with the `skolemColim` `letI` plumbing dropped (the structure is
the ambient instance, as throughout `LocalEMContext.lean`).

**Staged readiness over `localColim s₀`** (`section StagedReadiness`, over an *arbitrary*
`[(localColim s₀).Structure M]`): the support-uniform staged readiness
`LocalEMContext.TLReadyStage` (`EMTermModel.lean:1117–1127`), the deForm-closure mixin
`LocalEMContext.DeFormClosedForColim` — rephrased over the colimit-level family `ΓlocalColim`
rather than the staged `Γ*` of `EMContext.DeFormClosedForGammaStar` (`EMTermModel.lean:1308–1319`);
staged members reach it via `toLocalColimFormula_mem_ΓlocalColim` — and the family-readiness
endpoints `TLReady_mapLang_of_Γlocal_succ` / `TLReadyStage_of_Γlocal_succ`
(`EMTermModel.lean:1322–1377`). Unlike the EM stack, where the mixin stays an open obligation, here
it has a concrete two-line discharger `deFormClosedForColim_of_ΓEMlocal_subset` (via
`locDeForm_mem_ΓEMlocal`), a **pure parameterized lemma**: it takes `ΓEMlocal s₀ ⊆ ctx.Γ` as a
hypothesis; the application against `exists_localEMContext` (whose context has `ctx.Γ = ΓEMlocal
s₀`) happens downstream in the Conditional-touching extraction layer, not here.

**The staged truth lemma** (`section StagedTruthLemma`, over a source model `[s₀.Lang.Structure M]`
with `letI := localColimStructure s₀` in the statements, as in `locSkWitness_universal`):
`LocalEMContext.truthLemmaStage`, the port of `EMContext.truthLemmaStage`
(`EMTermModel.lean:1129–1291`), plus the stage-`k` lift corollary `truthLemmaStage_of_mem`. Two
deliberate statement-shape divergences from the EM original:

* **Membership threading.** The local Skolem witness `locSkWitnessTerm` exists only for *family
  members* (it is keyed by a `Γlocal`-membership proof, where the EM `skWitnessTerm` takes an
  arbitrary formula), so the induction carries `hmem : ⟨n, ψ⟩ ∈ Γlocal s₀ (k + 1)` and each case
  derives its subformulas' memberships via `bfSubformulas_subset_Γlocal_succ` before applying the
  IH. In the `all` case the memberships split: `hmem` *itself* (the `.all` member) feeds the
  witness API (`locSkWitnessTerm`, `locSkWitness_universal`), while the **body** membership for
  the IH comes from `bfSubformulas_subset_Γlocal_succ hmem`.
* **Successor-stage placement.** Subformula closure of `Γlocal` holds only at successor stages
  (`bfSubformulas_subset_Γlocal_succ`; the stage-`0` seed is raw), so the readiness and truth-lemma
  endpoints are stated for `ψ : (Llocal s₀ (k + 1)).BoundedFormulaω Empty n` with membership in
  `Γlocal s₀ (k + 1)`, mapped via `LlocalInclusion s₀ (k + 1)`. The lift corollary
  `truthLemmaStage_of_mem` restores the stage-agnostic form for original stage-`k` members via
  `liftGamma_mem_Γlocal_succ` + the cocone coherence `LlocalInclusion_comp_LlocalHom`.

The completeness input remains an **assumed** mixin (`hc`), but in the honest restricted form
`OmegaCompleteForColim` (= `OmegaCompleteOn` at `ΓlocalColim s₀`): the induction only ever
consumes `⋁`/`⋀`-completeness at colimit images of family members, whose memberships it threads —
while an arbitrary tail-indiscernible sequence can have drifting witnesses for countable
disjunctions outside the family, so the global `OmegaComplete` (kept, with the adapter
`OmegaComplete.toOmegaCompleteOn`) is strictly stronger than any extraction needs to deliver.
Producing the restricted witness ("`ΓlocalColim`-restricted witness homogeneity") is later work,
as is the final connection to `TailTemplateRealizable`. This is a pure file (imports
`LocalEMTruth`, hence the pure local stack only) — no EM-stack or `Conditional/` reach.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-! ## Generic truth-lemma readiness

The `⋁`/`⋀`-completeness mixin, decidedness, and the recursive readiness predicate, generic over
any `[Λ.Structure M]`. Ported from `EMTermModel.lean:1041–1102`. -/

section TruthReadiness

variable (Λ : Language.{0, 0}) (J : Type) [LinearOrder J] {M : Type} [Λ.Structure M]

/-- **`⋁`/`⋀`-completeness of a `LocalEMContext`'s eventual deep truth**: the genuinely non-formal
residual for the countable connectives — a uniform `iSup`-witness and a uniform `iInf`-cutoff.
Since `atTop` on `ℕ` is not countably complete, neither follows from tail indiscernibility +
decidedness; they are the infinitary analogue of the consistency-property `C3`/`C4` rules for
`⋁`/`⋀`, packaged as a separate `Prop` mixin (not core `LocalEMContext` fields, so the
quotient/congruence/atom API is untouched). The truth lemma takes `hc : ctx.OmegaComplete`;
producing such a context is later work. Local analogue of `EMContext.OmegaComplete`. -/
structure LocalEMContext.OmegaComplete (ctx : LocalEMContext Λ J (M := M)) : Prop where
  /-- Eventual deep truth of `⋁φs` provides a single component witness. -/
  iSup_complete : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m)
    (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J),
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iSup φs) ts S →
      ∃ i, LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S
  /-- Eventual deep truth of all components provides eventual deep truth of `⋀φs`. -/
  iInf_complete : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m)
    (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J),
    (∀ i, LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S) →
      LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iInf φs) ts S

/-- **`Γ`-restricted, support-covered `⋁`/`⋀`-completeness**: like `OmegaComplete`, but the
uniform `iSup`-witness and uniform `iInf`-cutoff are demanded only at disjunctions/conjunctions
that are **members of the family** `Γ'`, and only at argument tuples whose skeleton support is
**covered** by the ambient support (`hcov`). This is the honest form of the obligation: the
staged truth-lemma induction only ever consumes completeness at colimit images of family members
(their memberships are threaded through the induction) and always under a support-covering proof
(`hsub`), while an arbitrary tail-indiscernible sequence can have *drifting witnesses* for
countable disjunctions outside the family — so the global `OmegaComplete` is strictly stronger
than what any extraction argument needs to deliver. The covering makes the clauses deForm-
normalizable (`eventualDeepTruth_iff_eventual_locDeForm`), hence reducible to the source-side
`LocalEMOmegaHomogeneous` below. -/
structure LocalEMContext.OmegaCompleteOn (ctx : LocalEMContext Λ J (M := M))
    (Γ' : Set (Σ n, Λ.BoundedFormulaω Empty n)) : Prop where
  /-- Eventual deep truth of a family disjunction `⋁φs ∈ Γ'`, over a covered support, provides a
  single component witness. -/
  iSup_complete : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ' →
    ∀ (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J),
    (∀ i, locJSupport Λ J (ts i) ⊆ S) →
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iSup φs) ts S →
      ∃ i, LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S
  /-- Eventual deep truth of all components of a family conjunction `⋀φs ∈ Γ'`, over a covered
  support, provides eventual deep truth of the conjunction. -/
  iInf_complete : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iInf φs⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ' →
    ∀ (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J),
    (∀ i, locJSupport Λ J (ts i) ⊆ S) →
    (∀ i, LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S) →
      LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iInf φs) ts S

/-- **Compatibility adapter**: global completeness restricts to any family and any covering —
existing `OmegaComplete` producers serve every `OmegaCompleteOn` consumer by dropping the
membership and the covering. -/
theorem LocalEMContext.OmegaComplete.toOmegaCompleteOn {ctx : LocalEMContext Λ J (M := M)}
    (hc : ctx.OmegaComplete) (Γ' : Set (Σ n, Λ.BoundedFormulaω Empty n)) :
    LocalEMContext.OmegaCompleteOn (Λ := Λ) (J := J) ctx Γ' :=
  ⟨fun φs _ ts S _ h => hc.iSup_complete φs ts S h,
   fun φs _ ts S _ h => hc.iInf_complete φs ts S h⟩

/-- The easy `iSup` direction: a single component's eventual deep truth gives the disjunction's. -/
theorem LocalEMContext.eventualDeepTruth_iSup_of_exists (ctx : LocalEMContext Λ J (M := M)) {m : ℕ}
    (φs : ℕ → Λ.BoundedFormulaω Empty m)
    (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J)
    (h : ∃ i, LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S) :
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iSup φs) ts S := by
  obtain ⟨i, hi⟩ := h
  simp only [LocalEMContext.eventualDeepTruth, BoundedFormulaω.realize_iSup] at hi ⊢
  exact hi.mono fun _ hd => ⟨i, hd⟩

/-- The easy `iInf` direction: the conjunction's eventual deep truth gives every component's. -/
theorem LocalEMContext.eventualDeepTruth_iInf_forall (ctx : LocalEMContext Λ J (M := M)) {m : ℕ}
    (φs : ℕ → Λ.BoundedFormulaω Empty m)
    (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J)
    (h : LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.iInf φs) ts S)
    (i : ℕ) :
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φs i) ts S := by
  simp only [LocalEMContext.eventualDeepTruth, BoundedFormulaω.realize_iInf] at h ⊢
  exact h.mono fun _ hd => hd i

/-! ### deForm normal forms

Over a covered support, eventual deep truth is eventual truth of the **de-substituted source
formula** on consecutive `ctx.a`-tuples — and de-substitution commutes syntactically with the
countable connectives. Together these turn the support-covered Ω-clauses into pure statements
about the source sequence (`LocalEMOmegaHomogeneous` below). -/

/-- **deForm normal form for eventual deep truth**: over a covered support, the eventual deep
truth of `φ` on `ts`/`S` is the eventual truth of the de-substituted `locDeForm S φ ts` on the
consecutive deep tuples `k ↦ ctx.a (d + k)`. Pointwise `realize_locDeForm`. -/
theorem LocalEMContext.eventualDeepTruth_iff_eventual_locDeForm
    (ctx : LocalEMContext Λ J (M := M)) {n : ℕ} (φ : Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) (S : Finset J)
    (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx φ ts S ↔
      ∀ᶠ d in Filter.atTop,
        (locDeForm Λ J S φ ts hsub).Realize Empty.elim
          (fun k : Fin S.card => ctx.a (d + (k : ℕ))) :=
  Filter.eventually_congr (Filter.Eventually.of_forall fun d =>
    (realize_locDeForm Λ J ctx.a d S φ ts hsub).symm)

/-- De-substitution commutes with `⋁` (the `openBounds → subst → relabel` template is
structural). -/
theorem locDeForm_iSup {n : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) {S : Finset J}
    (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    locDeForm Λ J S (BoundedFormulaω.iSup φs) ts hsub
      = BoundedFormulaω.iSup (fun i => locDeForm Λ J S (φs i) ts hsub) := rfl

/-- De-substitution commutes with `⋀`. -/
theorem locDeForm_iInf {n : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) {S : Finset J}
    (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    locDeForm Λ J S (BoundedFormulaω.iInf φs) ts hsub
      = BoundedFormulaω.iInf (fun i => locDeForm Λ J S (φs i) ts hsub) := rfl

/-- **Decidedness of a formula's eventual deep truth** (the named output of
`eventualDeepTruth_decided`): either it holds eventually, or it fails eventually. Local analogue of
`EMContext.Decided`, with the ambient `[Λ.Structure M]` in place of the `skolemColim` `letI`. -/
def LocalEMContext.Decided (ctx : LocalEMContext Λ J (M := M)) {m : ℕ}
    (φ : Λ.BoundedFormulaω Empty m)
    (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J) : Prop :=
  (∀ᶠ d in Filter.atTop, φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S (ts i)) ∨
    (∀ᶠ d in Filter.atTop, ¬ φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S (ts i))

/-- **Truth-lemma readiness** of a formula on `ts`/`S`: the closure data the truth-lemma induction
consumes — decidedness at every `imp`-antecedent (for `eventualDeepTruth_imp_iff`), recursively down
the connectives. The `all φ` case requires the **body** `φ` to be ready at every one-point extension
`Fin.snoc ts u` (the carrier's `∀x` ranges over all term-classes `mkClass u` via `Quotient.ind`), so
the `all` case recurses on the structural subformula `φ` — no Skolem-witness recursion is needed
here. Discharged from the family deForm-closure via `eventualDeepTruth_decided`. Local analogue of
`EMContext.TLReady`. -/
def LocalEMContext.TLReady (ctx : LocalEMContext Λ J (M := M)) :
    ∀ {m : ℕ}, Λ.BoundedFormulaω Empty m → (Fin m → Λ[[J]].Term Empty) → Finset J → Prop
  | _, .falsum, _, _ => True
  | _, .equal _ _, _, _ => True
  | _, .rel _ _, _, _ => True
  | _, .imp φ ψ, ts, S =>
      LocalEMContext.Decided (Λ := Λ) (J := J) ctx φ ts S ∧
        LocalEMContext.TLReady ctx φ ts S ∧ LocalEMContext.TLReady ctx ψ ts S
  | _, .iSup φs, ts, S => ∀ i, LocalEMContext.TLReady ctx (φs i) ts S
  | _, .iInf φs, ts, S => ∀ i, LocalEMContext.TLReady ctx (φs i) ts S
  | _, .all φ, ts, S =>
      ∀ u : Λ[[J]].Term Empty,
        LocalEMContext.TLReady ctx φ (Fin.snoc ts u) (S ∪ locJSupport Λ J u)

end TruthReadiness

/-! ## Staged readiness over `localColim s₀`

The support-uniform staged readiness, the colimit-level deForm-closure mixin with its `ΓEMlocal`
discharger, and the family-readiness endpoints. Over an *arbitrary*
`[(localColim s₀).Structure M]` — no source-model semantics enters until the truth lemma itself. -/

section StagedReadiness

variable (s₀ : LocalStage) (J : Type) [LinearOrder J] {M : Type} [(localColim s₀).Structure M]

/-- **Staged truth-lemma readiness** (support-*uniform*): the colimit `TLReady` of the staged
formula's image under `LlocalInclusion k` holds at *every* enlarged support `T ⊇ S`. The uniformity
is what the `all` case needs — it reads the body's readiness at `S ∪ locJSupport u` (for the Skolem
witness, whose own support is `⊆ S`). Monotone in `S` by construction; the successor-stage family
discharges it uniformly (`TLReadyStage_of_Γlocal_succ`). Local analogue of
`EMContext.TLReadyStage`. -/
def LocalEMContext.TLReadyStage (ctx : LocalEMContext (localColim s₀) J (M := M)) (k : ℕ) {n : ℕ}
    (ψ : (Llocal s₀ k).BoundedFormulaω Empty n)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J) : Prop :=
  ∀ T : Finset J, S ⊆ T →
    LocalEMContext.TLReady (Λ := localColim s₀) (J := J) ctx
      (ψ.mapLanguage (LlocalInclusion s₀ k)) ts T

/-- **The colimit-family completeness obligation** — the exact `⋁`/`⋀`-completeness the staged
truth lemma consumes: `OmegaCompleteOn` at the colimit family `ΓlocalColim s₀`. This, not the
global `OmegaComplete`, is the final residual shape the witness-homogeneous extraction has to
deliver ("`ΓlocalColim`-restricted witness homogeneity"). -/
abbrev LocalEMContext.OmegaCompleteForColim
    (ctx : LocalEMContext (localColim s₀) J (M := M)) : Prop :=
  LocalEMContext.OmegaCompleteOn (Λ := localColim s₀) (J := J) ctx (ΓlocalColim s₀)

/-- **Source-side Ω-homogeneity of a sequence** — the deForm normal form of the support-covered
completeness obligation, freed of the term model entirely: no `J`, no supports, no quotient, no
`LocalEMContext`. For each family disjunction/conjunction (member of `ΓlocalColim s₀`) and each
**canonical** de-substitution tuple `g` (through which every `J`/`ts`/`S` instance factors, via
`locDeTermFin`), the uniform witness/cutoff exchange holds for the eventual truth of the
de-substituted components on consecutive `a`-tuples. This is a pure statement about the sequence
`a` in the source model — the shape the remaining combinatorial extraction has to homogenize. -/
structure LocalEMOmegaHomogeneous (s₀ : LocalStage) {M : Type} [(localColim s₀).Structure M]
    (a : ℕ → M) : Prop where
  /-- Uniform `iSup`-witness: if, eventually in depth, *some* de-substituted component of a
  family disjunction holds on the consecutive tuple, then a *single* component eventually
  holds. -/
  iSup_homogeneous : ∀ {m : ℕ} (φs : ℕ → (localColim s₀).BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iSup φs⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ →
    ∀ {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)),
    (∀ᶠ d in Filter.atTop, ∃ i, (canonDeForm (localColim s₀) (φs i) g).Realize
        (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ)))) →
    ∃ i, ∀ᶠ d in Filter.atTop, (canonDeForm (localColim s₀) (φs i) g).Realize
        (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ)))
  /-- Uniform `iInf`-cutoff: if every de-substituted component of a family conjunction
  eventually holds on the consecutive tuple, then eventually *all* components hold
  simultaneously. -/
  iInf_homogeneous : ∀ {m : ℕ} (φs : ℕ → (localColim s₀).BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iInf φs⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ →
    ∀ {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)),
    (∀ i, ∀ᶠ d in Filter.atTop, (canonDeForm (localColim s₀) (φs i) g).Realize
        (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ)))) →
    ∀ᶠ d in Filter.atTop, ∀ i, (canonDeForm (localColim s₀) (φs i) g).Realize
        (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ)))

/-- **The reduction theorem**: source-side Ω-homogeneity of the context's sequence delivers the
support-covered colimit-family completeness — the term-model side of the obligation dissolves.
Each Ω-clause converts pointwise through `realize_locDeForm` (with `locDeForm` *definitionally*
the canonical deForm at the `locDeTermFin` tuple, so the homogeneity fields apply at
`g := locDeTermFin ∘ ts`), and `realize_iSup`/`realize_iInf` split the connective on the deep
side. After this, the remaining extraction target is `LocalEMOmegaHomogeneous` alone. -/
theorem LocalEMContext.omegaCompleteForColim_of_omegaHomogeneous
    (ctx : LocalEMContext (localColim s₀) J (M := M))
    (h : LocalEMOmegaHomogeneous s₀ ctx.a) :
    LocalEMContext.OmegaCompleteForColim s₀ J ctx := by
  constructor
  · intro m φs hmem ts S hcov hev
    have hev' : ∀ᶠ d in Filter.atTop, ∃ i,
        (canonDeForm (localColim s₀) (φs i)
            (fun i => locDeTermFin (localColim s₀) J S (ts i) (hcov i))).Realize
          (Empty.elim : Empty → M) (fun k : Fin S.card => ctx.a (d + (k : ℕ))) := by
      rw [LocalEMContext.eventualDeepTruth] at hev
      refine hev.mono fun d hd => ?_
      rw [BoundedFormulaω.realize_iSup] at hd
      obtain ⟨i, hi⟩ := hd
      exact ⟨i, (realize_locDeForm (localColim s₀) J ctx.a d S (φs i) ts hcov).mpr hi⟩
    obtain ⟨i, hi⟩ := h.iSup_homogeneous φs hmem
      (fun i => locDeTermFin (localColim s₀) J S (ts i) (hcov i)) hev'
    refine ⟨i, ?_⟩
    rw [LocalEMContext.eventualDeepTruth]
    exact hi.mono fun d hd =>
      (realize_locDeForm (localColim s₀) J ctx.a d S (φs i) ts hcov).mp hd
  · intro m φs hmem ts S hcov hev
    have hev' : ∀ i, ∀ᶠ d in Filter.atTop,
        (canonDeForm (localColim s₀) (φs i)
            (fun i => locDeTermFin (localColim s₀) J S (ts i) (hcov i))).Realize
          (Empty.elim : Empty → M) (fun k : Fin S.card => ctx.a (d + (k : ℕ))) := by
      intro i
      have hi := hev i
      rw [LocalEMContext.eventualDeepTruth] at hi
      exact hi.mono fun d hd =>
        (realize_locDeForm (localColim s₀) J ctx.a d S (φs i) ts hcov).mpr hd
    have hcut := h.iInf_homogeneous φs hmem
      (fun i => locDeTermFin (localColim s₀) J S (ts i) (hcov i)) hev'
    rw [LocalEMContext.eventualDeepTruth]
    refine hcut.mono fun d hd => ?_
    rw [BoundedFormulaω.realize_iInf]
    exact fun i => (realize_locDeForm (localColim s₀) J ctx.a d S (φs i) ts hcov).mp (hd i)

/-- **deForm-membership closure** (construction-data mixin, the seam between family readiness and
the extracted family): every colimit-family member's de-substituted formula — **support-uniformly**,
i.e. over every argument tuple `ts`, covering support `T`, and covering proof `hcov` — lies in
`ctx.Γ`. Rephrased over the colimit-level `ΓlocalColim` rather than the staged `Γ*` of
`EMContext.DeFormClosedForGammaStar`; staged members reach it via
`toLocalColimFormula_mem_ΓlocalColim`. Discharged by `deFormClosedForColim_of_ΓEMlocal_subset`. -/
structure LocalEMContext.DeFormClosedForColim
    (ctx : LocalEMContext (localColim s₀) J (M := M)) : Prop where
  /-- Each colimit-family member's deForm, over any covering support and arguments, is in `Γ`. -/
  deForm_mem : ∀ {n : ℕ} {φ : (localColim s₀).BoundedFormulaω Empty n},
    (⟨n, φ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ →
    ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (T : Finset J)
      (hcov : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ T),
      (⟨T.card, locDeForm (localColim s₀) J T φ ts hcov⟩ :
        Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ctx.Γ

/-- **The deForm-closure mixin, discharged** (pure parameterized form): any context whose family
contains `ΓEMlocal s₀` is deForm-closed for the colimit family, via `locDeForm_mem_ΓEMlocal`. In
contrast to the EM stack, where `DeFormClosedForGammaStar` stays an open obligation, the local
family was *built* with the canonical deForm closure inside. The hypothesis `hΓ` is discharged
downstream against `exists_localEMContext` (whose context has `ctx.Γ = ΓEMlocal s₀`) — in the
extraction layer, not here, keeping this file pure. -/
theorem LocalEMContext.deFormClosedForColim_of_ΓEMlocal_subset
    (ctx : LocalEMContext (localColim s₀) J (M := M)) (hΓ : ΓEMlocal s₀ ⊆ ctx.Γ) :
    LocalEMContext.DeFormClosedForColim (s₀ := s₀) (J := J) ctx :=
  ⟨fun hφ ts T hcov => hΓ (locDeForm_mem_ΓEMlocal J s₀ T hφ ts hcov)⟩

/-- **Readiness (un-quantified support form)**: from the deForm-closure mixin, every
successor-stage family formula `ψ` has `TLReady` at every covering support `T`. The core
induction; `TLReadyStage_of_Γlocal_succ` wraps it over `T ⊇ S`. Stated at stage `k + 1` because
subformula closure holds only at successor stages (`bfSubformulas_subset_Γlocal_succ`); the
membership recursion descends through it, and the `imp`-antecedent decidedness obligations are
discharged by `eventualDeepTruth_decided` fed by the mixin. Local analogue of
`EMContext.TLReady_mapLang_of_GammaStar`. -/
theorem LocalEMContext.TLReady_mapLang_of_Γlocal_succ
    (ctx : LocalEMContext (localColim s₀) J (M := M)) {k : ℕ}
    (hclosed : LocalEMContext.DeFormClosedForColim (s₀ := s₀) (J := J) ctx) :
    ∀ {n : ℕ} (ψ : (Llocal s₀ (k + 1)).BoundedFormulaω Empty n),
      (⟨n, ψ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) →
      ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (T : Finset J),
        (∀ i, locJSupport (localColim s₀) J (ts i) ⊆ T) →
        LocalEMContext.TLReady (Λ := localColim s₀) (J := J) ctx
          (ψ.mapLanguage (LlocalInclusion s₀ (k + 1))) ts T := by
  intro n ψ
  induction ψ with
  | falsum => intro _ _ _ _; exact trivial
  | equal t₁ t₂ => intro _ _ _ _; exact trivial
  | rel R args => intro _ _ _ _; exact trivial
  | imp φ' ψ' ihφ ihψ =>
    intro hψ ts T hcov
    have hφ'mem : (⟨_, φ'⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hψ (Set.mem_insert _ _)
    have hψ'mem : (⟨_, ψ'⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hψ (Set.mem_insert_of_mem _ rfl)
    exact ⟨LocalEMContext.eventualDeepTruth_decided (Λ := localColim s₀) (J := J) ctx
        (BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) φ') ts T hcov
        (hclosed.deForm_mem (toLocalColimFormula_mem_ΓlocalColim s₀ hφ'mem) ts T hcov),
      ihφ hφ'mem ts T hcov, ihψ hψ'mem ts T hcov⟩
  | iSup φs ih =>
    intro hψ ts T hcov i
    exact ih i (bfSubformulas_subset_Γlocal_succ s₀ hψ (Set.mem_range_self i)) ts T hcov
  | iInf φs ih =>
    intro hψ ts T hcov i
    exact ih i (bfSubformulas_subset_Γlocal_succ s₀ hψ (Set.mem_range_self i)) ts T hcov
  | all χ' ih =>
    intro hψ ts T hcov u
    have hχ'mem : (⟨_, χ'⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hψ rfl
    have hcov' : ∀ i, locJSupport (localColim s₀) J
        ((Fin.snoc ts u : Fin _ → (localColim s₀)[[J]].Term Empty) i)
          ⊆ T ∪ locJSupport (localColim s₀) J u := by
      intro i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · rw [Fin.snoc_last]; exact Finset.subset_union_right
      · rw [Fin.snoc_castSucc]; exact (hcov j).trans Finset.subset_union_left
    exact ih hχ'mem (Fin.snoc ts u) (T ∪ locJSupport (localColim s₀) J u) hcov'

/-- **The successor-stage family supplies support-uniform `TLReadyStage`** (this chunk's readiness
endpoint, modulo the deForm-closure mixin `hclosed`): every `Γlocal s₀ (k + 1)` formula is
`truthLemmaStage`-ready. Wraps `TLReady_mapLang_of_Γlocal_succ` over the enlarged supports `T ⊇ S`
(each still covers `ts`). Local analogue of `EMContext.TLReadyStage_of_GammaStar`. -/
theorem LocalEMContext.TLReadyStage_of_Γlocal_succ
    (ctx : LocalEMContext (localColim s₀) J (M := M)) {k : ℕ}
    (hclosed : LocalEMContext.DeFormClosedForColim (s₀ := s₀) (J := J) ctx)
    {n : ℕ} (ψ : (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
    (hψ : (⟨n, ψ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1))
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J)
    (hcov : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) :
    LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ ts S :=
  fun T hST => LocalEMContext.TLReady_mapLang_of_Γlocal_succ s₀ J ctx hclosed ψ hψ ts T
    (fun i => (hcov i).trans hST)

/-- **Formula-level cocone coherence for the truth lemma's lift**: mapping a stage-`k` formula one
stage up (along `LlocalHom`) and then into the colimit is the direct colimit image. The formula
component of `toLocalColimFormula_step`, in the un-packaged form the stage-`k` lift corollary
rewrites with. -/
theorem mapLanguage_LlocalInclusion_lift {k n : ℕ} (ψ : (Llocal s₀ k).BoundedFormulaω Empty n) :
    (ψ.mapLanguage (LlocalHom s₀ k)).mapLanguage (LlocalInclusion s₀ (k + 1))
      = ψ.mapLanguage (LlocalInclusion s₀ k) := by
  rw [BoundedFormulaω.mapLanguage_mapLanguage, LlocalInclusion_comp_LlocalHom]

/-- **Constructor inversion for `mapLanguage` at `⋁`**: language maps preserve constructor heads,
so a `⋁`-image comes from a `⋁`-preimage, componentwise. Feeds the colimit component-membership
lemmas below. -/
theorem BoundedFormulaω.mapLanguage_eq_iSup {L₁ L₂ : Language.{0, 0}} {g : L₁ →ᴸ L₂}
    {α : Type} {m : ℕ} {ψ : L₁.BoundedFormulaω α m} {φs : ℕ → L₂.BoundedFormulaω α m}
    (h : ψ.mapLanguage g = BoundedFormulaω.iSup φs) :
    ∃ ψs : ℕ → L₁.BoundedFormulaω α m,
      ψ = BoundedFormulaω.iSup ψs ∧ ∀ i, φs i = BoundedFormulaω.mapLanguage g (ψs i) := by
  cases ψ with
  | iSup ψs =>
    refine ⟨ψs, rfl, fun i => ?_⟩
    have h' : BoundedFormulaω.iSup (fun i => BoundedFormulaω.mapLanguage g (ψs i))
        = BoundedFormulaω.iSup φs := h
    injection h' with h1 h2
    exact (congrFun h2 i).symm
  | falsum => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | equal t₁ t₂ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | rel R ts => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | imp φ₁ φ₂ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | all φ₀ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | iInf ψs => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])

/-- Constructor inversion for `mapLanguage` at `⋀`. -/
theorem BoundedFormulaω.mapLanguage_eq_iInf {L₁ L₂ : Language.{0, 0}} {g : L₁ →ᴸ L₂}
    {α : Type} {m : ℕ} {ψ : L₁.BoundedFormulaω α m} {φs : ℕ → L₂.BoundedFormulaω α m}
    (h : ψ.mapLanguage g = BoundedFormulaω.iInf φs) :
    ∃ ψs : ℕ → L₁.BoundedFormulaω α m,
      ψ = BoundedFormulaω.iInf ψs ∧ ∀ i, φs i = BoundedFormulaω.mapLanguage g (ψs i) := by
  cases ψ with
  | iInf ψs =>
    refine ⟨ψs, rfl, fun i => ?_⟩
    have h' : BoundedFormulaω.iInf (fun i => BoundedFormulaω.mapLanguage g (ψs i))
        = BoundedFormulaω.iInf φs := h
    injection h' with h1 h2
    exact (congrFun h2 i).symm
  | falsum => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | equal t₁ t₂ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | rel R ts => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | imp φ₁ φ₂ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | all φ₀ => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])
  | iSup ψs => exact absurd h (by simp only [mapLanguage, reduceCtorEq, not_false_eq_true])

/-- **Components of colimit-family disjunctions stay in the colimit family**: a `⋁` in
`ΓlocalColim` is the colimit image of a staged `⋁` (constructor inversion), whose components
reach the successor family by lift + subformula closure, hence the colimit family by the cocone
coherence. The membership plumbing that feeds the full-indiscernibility Ω-restoration at the
colimit family. -/
theorem iSup_component_mem_ΓlocalColim {m : ℕ}
    {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m}
    (h : (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓlocalColim s₀) (i : ℕ) :
    (⟨m, φs i⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ := by
  obtain ⟨k, hk⟩ := Set.mem_iUnion.mp h
  obtain ⟨⟨n, ψ⟩, hpΓ, hpe⟩ := hk
  rw [show toLocalColimFormula s₀ k ⟨n, ψ⟩
      = ⟨n, ψ.mapLanguage (LlocalInclusion s₀ k)⟩ from rfl] at hpe
  obtain ⟨hn, h_snd⟩ := Sigma.mk.inj_iff.mp hpe
  subst hn
  obtain ⟨ψs, hψ, hcomp⟩ := BoundedFormulaω.mapLanguage_eq_iSup (eq_of_heq h_snd)
  subst hψ
  have hmem2 : (⟨n, ((ψs i).mapLanguage (LlocalHom s₀ k)).mapLanguage
        (LlocalInclusion s₀ (k + 1))⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ :=
    toLocalColimFormula_mem_ΓlocalColim s₀
      (bfSubformulas_subset_Γlocal_succ s₀ (liftGamma_mem_Γlocal_succ s₀ hpΓ)
        (Set.mem_range_self i))
  rw [mapLanguage_LlocalInclusion_lift s₀] at hmem2
  rw [hcomp i]
  exact hmem2

/-- Components of colimit-family conjunctions stay in the colimit family. -/
theorem iInf_component_mem_ΓlocalColim {m : ℕ}
    {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m}
    (h : (⟨m, BoundedFormulaω.iInf φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓlocalColim s₀) (i : ℕ) :
    (⟨m, φs i⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ := by
  obtain ⟨k, hk⟩ := Set.mem_iUnion.mp h
  obtain ⟨⟨n, ψ⟩, hpΓ, hpe⟩ := hk
  rw [show toLocalColimFormula s₀ k ⟨n, ψ⟩
      = ⟨n, ψ.mapLanguage (LlocalInclusion s₀ k)⟩ from rfl] at hpe
  obtain ⟨hn, h_snd⟩ := Sigma.mk.inj_iff.mp hpe
  subst hn
  obtain ⟨ψs, hψ, hcomp⟩ := BoundedFormulaω.mapLanguage_eq_iInf (eq_of_heq h_snd)
  subst hψ
  have hmem2 : (⟨n, ((ψs i).mapLanguage (LlocalHom s₀ k)).mapLanguage
        (LlocalInclusion s₀ (k + 1))⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ :=
    toLocalColimFormula_mem_ΓlocalColim s₀
      (bfSubformulas_subset_Γlocal_succ s₀ (liftGamma_mem_Γlocal_succ s₀ hpΓ)
        (Set.mem_range_self i))
  rw [mapLanguage_LlocalInclusion_lift s₀] at hmem2
  rw [hcomp i]
  exact hmem2

/-- **Stage-agnostic readiness**: every stage-`k` family member — including the raw seed stage
`0`, where subformula closure is not available — is `TLReadyStage`-ready, by lifting one stage
(along `LlocalHom`, via `liftGamma_mem_Γlocal_succ`) and rewriting the colimit image back down
with the cocone coherence `mapLanguage_LlocalInclusion_lift`. -/
theorem LocalEMContext.TLReadyStage_of_Γlocal
    (ctx : LocalEMContext (localColim s₀) J (M := M)) {k : ℕ}
    (hclosed : LocalEMContext.DeFormClosedForColim (s₀ := s₀) (J := J) ctx)
    {n : ℕ} (ψ : (Llocal s₀ k).BoundedFormulaω Empty n)
    (hψ : (⟨n, ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J)
    (hcov : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) :
    LocalEMContext.TLReadyStage s₀ J ctx k ψ ts S := by
  intro T hT
  rw [← mapLanguage_LlocalInclusion_lift]
  exact LocalEMContext.TLReady_mapLang_of_Γlocal_succ s₀ J ctx hclosed
    (ψ.mapLanguage (LlocalHom s₀ k)) (liftGamma_mem_Γlocal_succ s₀ hψ) ts T
    (fun i => (hcov i).trans hT)

end StagedReadiness

/-! ## The staged truth lemma (over a source model)

The load-bearing endpoint: over a source model `[s₀.Lang.Structure M]` with
`letI := localColimStructure s₀` in the statements (the `locSkWitness_universal` pattern — the
`all` case consumes the Skolem transport, which holds only for the concrete colimit structure).
`exists_localEMContext` uses the same `letI` pattern but lives downstream in `LocalEMExtraction`
and is **not** used or imported here. -/

section StagedTruthLemma

variable (s₀ : LocalStage) (J : Type) [LinearOrder J] {M : Type} [(localColim s₀).Structure M]

/-- **The staged local truth lemma, generic core**: over ANY `localColim` structure on the source
satisfying the Skolem-universality mixin `LocalSkolemUniversalForColim` — the schema term model
supplies a non-canonical instance. For a **successor-stage** family formula
`ψ ∈ Γlocal s₀ (k + 1)`, realizing its colimit image in the local EM term model on term-classes
is equivalent to its eventual deep truth. Structural induction on `ψ` threading the family
membership (each case derives its subformulas' memberships via
`bfSubformulas_subset_Γlocal_succ`): atoms/connectives via the layer-1 kernel (`mapLanguage`
distributes definitionally), `iSup`/`iInf` via `hc : ctx.OmegaComplete`, and the `all` case via
the Skolem-witness transport — the witness `locSkWitnessTerm` is keyed by the `.all` membership
`hmem` itself, has support `⊆ S`, and support-uniform readiness supplies the body's readiness at
every enlarged support. The Skolem step is discharged by the mixin
(`locSkWitness_universal_of_mixin`); the canonical wrapper below restores the original inline
form. Local analogue of `EMContext.truthLemmaStage`.

The completeness input is the **restricted** `OmegaCompleteForColim`: the `iSup`/`iInf` cases
consume it only at the colimit images of family members, whose memberships the induction
threads (global `OmegaComplete` users go through `OmegaComplete.toOmegaCompleteOn`). -/
theorem LocalEMContext.truthLemmaStage_of_skolemUniversal
    (hsk : LocalSkolemUniversalForColim s₀ (M := M)) :
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ (k : ℕ) {n : ℕ} (ψ : (Llocal s₀ (k + 1)).BoundedFormulaω Empty n),
        (⟨n, ψ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) →
        ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J),
          (∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) →
          LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ ts S →
          (@BoundedFormulaω.Realize ((localColim s₀)[[J]]) ctx.Carrier ctx.structure Empty n
              ((ψ.mapLanguage (LlocalInclusion s₀ (k + 1))).mapLanguage
                (lhomWithConstants (localColim s₀) J))
              Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
            LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
              (ψ.mapLanguage (LlocalInclusion s₀ (k + 1))) ts S) := by
  intro ctx hc k
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  intro n ψ
  induction ψ with
  | falsum =>
    intro _ ts S _ _
    simp only [BoundedFormulaω.mapLanguage, BoundedFormulaω.realize_falsum,
      LocalEMContext.eventualDeepTruth_falsum_iff]
  | equal t₁ t₂ =>
    intro _ ts S hsub _
    have hbi : (Finset.univ.biUnion fun i => locJSupport (localColim s₀) J (ts i)) ⊆ S :=
      Finset.biUnion_subset.mpr fun i _ => hsub i
    exact LocalEMContext.eventualDeepTruth_equal_iff (Λ := localColim s₀) (J := J) ctx
      ((LlocalInclusion s₀ (k + 1)).onTerm t₁) ((LlocalInclusion s₀ (k + 1)).onTerm t₂) ts
      (Finset.union_subset
        ((locJSupport_onTerm_subst_subset (localColim s₀) J
          ((LlocalInclusion s₀ (k + 1)).onTerm t₁) ts).trans hbi)
        ((locJSupport_onTerm_subst_subset (localColim s₀) J
          ((LlocalInclusion s₀ (k + 1)).onTerm t₂) ts).trans hbi))
  | rel R args =>
    intro _ ts S hsub _
    have hbi : (Finset.univ.biUnion fun i => locJSupport (localColim s₀) J (ts i)) ⊆ S :=
      Finset.biUnion_subset.mpr fun i _ => hsub i
    exact LocalEMContext.eventualDeepTruth_rel_iff (Λ := localColim s₀) (J := J) ctx
      ((LlocalInclusion s₀ (k + 1)).onRelation R)
      (fun i => (LlocalInclusion s₀ (k + 1)).onTerm (args i)) ts
      (Finset.biUnion_subset.mpr fun i _ =>
        (locJSupport_onTerm_subst_subset (localColim s₀) J
          ((LlocalInclusion s₀ (k + 1)).onTerm (args i)) ts).trans hbi)
  | imp φ ψ ihφ ihψ =>
    intro hmem ts S hsub hready
    have hφmem : (⟨_, φ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_insert _ _)
    have hψmem : (⟨_, ψ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_insert_of_mem _ rfl)
    have hdec := (hready S (le_refl S)).1
    simp only [BoundedFormulaω.mapLanguage_imp]
    rw [LocalEMContext.eventualDeepTruth_imp_iff (Λ := localColim s₀) (J := J) ctx
      (BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) φ)
      (BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) ψ)
      ts S hdec, BoundedFormulaω.realize_imp]
    exact imp_congr (ihφ hφmem ts S hsub fun T hT => (hready T hT).2.1)
      (ihψ hψmem ts S hsub fun T hT => (hready T hT).2.2)
  | iSup φs ih =>
    intro hmem ts S hsub hready
    rw [show ((BoundedFormulaω.iSup φs).mapLanguage (LlocalInclusion s₀ (k + 1))).mapLanguage
          (lhomWithConstants (localColim s₀) J)
        = BoundedFormulaω.iSup (fun i => (BoundedFormulaω.mapLanguage
            (LlocalInclusion s₀ (k + 1)) (φs i)).mapLanguage
              (lhomWithConstants (localColim s₀) J)) from rfl,
      BoundedFormulaω.realize_iSup]
    constructor
    · rintro ⟨i, hi⟩
      exact LocalEMContext.eventualDeepTruth_iSup_of_exists (Λ := localColim s₀) (J := J) ctx
        (fun i => BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) (φs i)) ts S
        ⟨i, (ih i (bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_range_self i)) ts S hsub
          fun T hT => (hready T hT) i).mp hi⟩
    · intro h
      obtain ⟨i, hi⟩ := hc.iSup_complete
        (fun i => BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) (φs i))
        (toLocalColimFormula_mem_ΓlocalColim s₀ hmem) ts S hsub h
      exact ⟨i, (ih i (bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_range_self i)) ts S hsub
        fun T hT => (hready T hT) i).mpr hi⟩
  | iInf φs ih =>
    intro hmem ts S hsub hready
    rw [show ((BoundedFormulaω.iInf φs).mapLanguage (LlocalInclusion s₀ (k + 1))).mapLanguage
          (lhomWithConstants (localColim s₀) J)
        = BoundedFormulaω.iInf (fun i => (BoundedFormulaω.mapLanguage
            (LlocalInclusion s₀ (k + 1)) (φs i)).mapLanguage
              (lhomWithConstants (localColim s₀) J)) from rfl,
      BoundedFormulaω.realize_iInf]
    constructor
    · intro h
      exact hc.iInf_complete (fun i => BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1))
          (φs i))
        (toLocalColimFormula_mem_ΓlocalColim s₀ hmem) ts S hsub
        fun i => (ih i (bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_range_self i)) ts S hsub
          fun T hT => (hready T hT) i).mp (h i)
    · intro h i
      exact (ih i (bfSubformulas_subset_Γlocal_succ s₀ hmem (Set.mem_range_self i)) ts S hsub
        fun T hT => (hready T hT) i).mpr
        (LocalEMContext.eventualDeepTruth_iInf_forall (Λ := localColim s₀) (J := J) ctx
          (fun i => BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) (φs i)) ts S h i)
  | all ψ₀ ih =>
    intro hmem ts S hsub hready
    set φ₀ := BoundedFormulaω.mapLanguage (LlocalInclusion s₀ (k + 1)) ψ₀ with hφ₀
    -- the two membership uses: `hmem` (the `.all` member) keys the witness API; the body
    -- membership feeds the IH
    have hbodymem : (⟨_, ψ₀⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
        ∈ Γlocal s₀ (k + 1) :=
      bfSubformulas_subset_Γlocal_succ s₀ hmem rfl
    have hwS : locJSupport (localColim s₀) J (locSkWitnessTerm s₀ J hmem ts) ⊆ S := by
      rw [locJSupport_locSkWitnessTerm]; exact Finset.biUnion_subset.mpr fun i _ => hsub i
    have hsnoc : ∀ (u : (localColim s₀)[[J]].Term Empty) (i : Fin (_ + 1)),
        locJSupport (localColim s₀) J
            ((Fin.snoc ts u : Fin _ → (localColim s₀)[[J]].Term Empty) i)
          ⊆ S ∪ locJSupport (localColim s₀) J u := by
      intro u i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · rw [Fin.snoc_last]; exact Finset.subset_union_right
      · rw [Fin.snoc_castSucc]; exact (hsub j).trans Finset.subset_union_left
    have hsnocw : ∀ i, locJSupport (localColim s₀) J
        ((Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts) :
            Fin _ → (localColim s₀)[[J]].Term Empty) i) ⊆ S := by
      intro i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · rw [Fin.snoc_last]; exact hwS
      · rw [Fin.snoc_castSucc]; exact hsub j
    -- support-uniform body readiness at every `snoc ts u` over `S ∪ locJSupport u`
    have hbody : ∀ (u : (localColim s₀)[[J]].Term Empty),
        LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ₀ (Fin.snoc ts u)
          (S ∪ locJSupport (localColim s₀) J u) := by
      intro u T' hT'
      have h := (hready T' (Finset.subset_union_left.trans hT')) u
      rwa [Finset.union_eq_left.mpr (Finset.subset_union_right.trans hT')] at h
    have hready_wS : LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ₀
        (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts)) S := by
      have h := hbody (locSkWitnessTerm s₀ J hmem ts)
      rwa [Finset.union_eq_left.mpr hwS] at h
    -- witness bridge: `eDT (∀φ₀)` over any `T` ↔ body `eDT` at the witness
    have hwit : ∀ (T : Finset J),
        LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx φ₀
            (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts)) T ↔
          LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
            (BoundedFormulaω.all φ₀) ts T := by
      intro T
      rw [LocalEMContext.eventualDeepTruth, LocalEMContext.eventualDeepTruth]
      refine Filter.eventually_congr (Filter.Eventually.of_forall fun d => ?_)
      rw [BoundedFormulaω.realize_all, locDeepInterp_snoc]
      exact ⟨fun hd => locSkWitness_universal_of_mixin s₀ J hsk ctx.a d T hmem ts hd,
        fun hd => hd (locDeepInterp (localColim s₀) J ctx.a d T (locSkWitnessTerm s₀ J hmem ts))⟩
    have hinst : ∀ (T : Finset J) (u : (localColim s₀)[[J]].Term Empty),
        LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
            (BoundedFormulaω.all φ₀) ts T →
          LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx φ₀
            (Fin.snoc ts u) T := by
      intro T u h
      rw [LocalEMContext.eventualDeepTruth] at h ⊢
      refine h.mono fun d hd => ?_
      rw [locDeepInterp_snoc]
      rw [BoundedFormulaω.realize_all] at hd
      exact hd (locDeepInterp (localColim s₀) J ctx.a d T u)
    rw [show ((BoundedFormulaω.all ψ₀).mapLanguage (LlocalInclusion s₀ (k + 1))).mapLanguage
          (lhomWithConstants (localColim s₀) J)
        = BoundedFormulaω.all (φ₀.mapLanguage (lhomWithConstants (localColim s₀) J)) from rfl,
      BoundedFormulaω.realize_all]
    constructor
    · intro hcar
      have hcarw := hcar (ctx.mkClass (t := locSkWitnessTerm s₀ J hmem ts))
      rw [LocalEMContext.mkClass_snoc (Λ := localColim s₀) (J := J) ctx ts
        (locSkWitnessTerm s₀ J hmem ts)] at hcarw
      exact (hwit S).mp
        ((ih hbodymem (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts)) S hsnocw hready_wS).mp hcarw)
    · intro heDT
      refine Quotient.ind (fun u => ?_)
      show (φ₀.mapLanguage (lhomWithConstants (localColim s₀) J)).Realize Empty.elim
          (Fin.snoc (fun i => ctx.mkClass (t := ts i)) (ctx.mkClass (t := u)))
      rw [LocalEMContext.mkClass_snoc (Λ := localColim s₀) (J := J) ctx ts u]
      have hready_wSj : LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ₀
          (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts))
          (S ∪ locJSupport (localColim s₀) J u) :=
        fun T' hT' => hready_wS T' (Finset.subset_union_left.trans hT')
      have hsnocwj : ∀ i, locJSupport (localColim s₀) J
          ((Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts) :
              Fin _ → (localColim s₀)[[J]].Term Empty) i)
            ⊆ S ∪ locJSupport (localColim s₀) J u :=
        fun i => (hsnocw i).trans Finset.subset_union_left
      have hcarw := (ih hbodymem (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts)) S hsnocw
        hready_wS).mpr ((hwit S).mpr heDT)
      have hwT : LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
          (BoundedFormulaω.all φ₀) ts (S ∪ locJSupport (localColim s₀) J u) :=
        (hwit (S ∪ locJSupport (localColim s₀) J u)).mp
          ((ih hbodymem (Fin.snoc ts (locSkWitnessTerm s₀ J hmem ts))
            (S ∪ locJSupport (localColim s₀) J u) hsnocwj hready_wSj).mp hcarw)
      exact (ih hbodymem (Fin.snoc ts u) (S ∪ locJSupport (localColim s₀) J u) (hsnoc u)
        (hbody u)).mpr (hinst (S ∪ locJSupport (localColim s₀) J u) u hwT)

/-- **Stage-agnostic lift corollary, generic core**: the staged truth lemma for an *original*
stage-`k` family member, at any stage including the raw seed stage `0`, over any mixin-satisfying
structure. Lifts the member one stage (along `LlocalHom`, via `liftGamma_mem_Γlocal_succ`) where
subformula closure is available, then rewrites the colimit image back down with the cocone
coherence `mapLanguage_LlocalInclusion_lift`. -/
theorem LocalEMContext.truthLemmaStage_of_mem_of_skolemUniversal
    (hsk : LocalSkolemUniversalForColim s₀ (M := M)) :
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ (k : ℕ) {n : ℕ} (ψ : (Llocal s₀ k).BoundedFormulaω Empty n),
        (⟨n, ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k →
        ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J),
          (∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) →
          LocalEMContext.TLReadyStage s₀ J ctx k ψ ts S →
          (@BoundedFormulaω.Realize ((localColim s₀)[[J]]) ctx.Carrier ctx.structure Empty n
              ((ψ.mapLanguage (LlocalInclusion s₀ k)).mapLanguage
                (lhomWithConstants (localColim s₀) J))
              Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
            LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
              (ψ.mapLanguage (LlocalInclusion s₀ k)) ts S) := by
  intro ctx hc k n ψ hmem ts S hsub hready
  have hready' : LocalEMContext.TLReadyStage s₀ J ctx (k + 1)
      (ψ.mapLanguage (LlocalHom s₀ k)) ts S := by
    intro T hT
    rw [mapLanguage_LlocalInclusion_lift]
    exact hready T hT
  have h := LocalEMContext.truthLemmaStage_of_skolemUniversal s₀ J hsk ctx hc k
    (ψ.mapLanguage (LlocalHom s₀ k)) (liftGamma_mem_Γlocal_succ s₀ hmem) ts S hsub hready'
  rwa [mapLanguage_LlocalInclusion_lift] at h

end StagedTruthLemma

/-! ### Canonical wrappers (the original theorem names, over `localColimStructure`) -/

section StagedTruthLemmaCanonical

variable (s₀ : LocalStage) (J : Type) [LinearOrder J] {M : Type} [s₀.Lang.Structure M] [Nonempty M]

/-- **The staged local truth lemma** over the canonical `localColimStructure` — the original
endpoint, now a wrapper supplying `localSkolemUniversalForColim_canonical` to the generic core. -/
theorem LocalEMContext.truthLemmaStage :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ (k : ℕ) {n : ℕ} (ψ : (Llocal s₀ (k + 1)).BoundedFormulaω Empty n),
        (⟨n, ψ⟩ : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) →
        ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J),
          (∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) →
          LocalEMContext.TLReadyStage s₀ J ctx (k + 1) ψ ts S →
          (@BoundedFormulaω.Realize ((localColim s₀)[[J]]) ctx.Carrier ctx.structure Empty n
              ((ψ.mapLanguage (LlocalInclusion s₀ (k + 1))).mapLanguage
                (lhomWithConstants (localColim s₀) J))
              Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
            LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
              (ψ.mapLanguage (LlocalInclusion s₀ (k + 1))) ts S) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  exact LocalEMContext.truthLemmaStage_of_skolemUniversal s₀ J
    (localSkolemUniversalForColim_canonical s₀)

/-- **Stage-agnostic lift corollary** over the canonical `localColimStructure` — the original
endpoint, now a wrapper around the generic core. -/
theorem LocalEMContext.truthLemmaStage_of_mem :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ (k : ℕ) {n : ℕ} (ψ : (Llocal s₀ k).BoundedFormulaω Empty n),
        (⟨n, ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k →
        ∀ (ts : Fin n → (localColim s₀)[[J]].Term Empty) (S : Finset J),
          (∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) →
          LocalEMContext.TLReadyStage s₀ J ctx k ψ ts S →
          (@BoundedFormulaω.Realize ((localColim s₀)[[J]]) ctx.Carrier ctx.structure Empty n
              ((ψ.mapLanguage (LlocalInclusion s₀ k)).mapLanguage
                (lhomWithConstants (localColim s₀) J))
              Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
            LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
              (ψ.mapLanguage (LlocalInclusion s₀ k)) ts S) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  exact LocalEMContext.truthLemmaStage_of_mem_of_skolemUniversal s₀ J
    (localSkolemUniversalForColim_canonical s₀)

end StagedTruthLemmaCanonical

end FirstOrder.Language

end

end _Consolidated_001

-- Source: InfinitaryLogic.Methods.LocalEMTemplateRealization
section _Consolidated_002

/-!
# The local EM template-realization bridge

The adapter between the local EM truth-lemma stack (`LocalEMTruthLemma.lean`) and the honest
Morley–Hanf residual `MorleySeedTailTemplateRealizable` (`Conditional/MorleyHanfTransfer.lean`),
**parameterized by the restricted `OmegaCompleteForColim`** (the exact `ΓlocalColim`-restricted
completeness the truth lemma consumes — not the strictly stronger global `OmegaComplete`).
Four deliverables:

1. **`LocalStage.ofSeq`** — the seed stage of a formula sequence `s : ℕ → Σ n, L'.BoundedFormulaω
   Empty n`, with `Γ₀ = Set.range s`. Note the countability interface: `LocalStage` requires
   countably many function *and* relation symbols, while `TailTemplateRealizable` assumes only
   countable relations — the function-symbol countability is an explicit extra instance argument
   of this bridge for now (a later chunk can pass to the countable sublanguage generated by `s`).

2. **Subsequence-preserving extraction** (`exists_orderEmb_tailIndiscernible_ΓEMlocal`): from the
   *given* sequence `a : ℕ → M`, an order embedding `g : ℕ ↪o ℕ` with `a ∘ g` tail-indiscernible
   on `ΓEMlocal s₀`. No fresh `Infinite.natEmbedding M`
       (contrast `exists_ΓEMlocal_tail_indiscernible`,
   which extracts an unrelated sequence and so loses the input's template): the Ramsey colorings
   of `infinite_ramsey_nat_family` are pulled back along the input `a`, so no cardinality
   hypothesis on `M` is consumed. `exists_localEMContext_subseq` packages the result as a
   `LocalEMContext` with `ctx.a = a ∘ g` and `ctx.Γ = ΓEMlocal s₀`.

3. **Template preservation under subsequence**
   (`IsLomega1omegaIndiscernibleOnTail.tailTemplateOfSeq_comp_truth_iff`): for `⟨n, φ⟩ ∈ Γ` and
   `a` tail-indiscernible on `Γ`, the eventually-form template of `a ∘ g` agrees with that of `a`.
   The key adapter preventing the wrong template: the final residual is about the template of the
   *input* sequence `a`, while the truth lemma runs over the extracted `ctx.a = a ∘ g`.
   `templateTheoryOn_congr` transports the template theory across the agreement.

4. **The parameterized EM model theorem**: `realize_templateSentence_localEM_iff` — in the local
   EM term model, a template sentence over the seed language holds iff the eventually-form
   template of `ctx.a` declares its formula true (via `deFormClosedForColim_of_ΓEMlocal_subset`,
   `TLReadyStage_of_Γlocal`, `truthLemmaStage_of_mem`, and
   `realize_templateSentence_of_structure`) — and its packaging
   `LocalEMContext.templateTheoryOn_seed_model`: the quotient model satisfies every
   positive/negative sentence of the seed-family template theory.

**Acceptance** (`tailTemplateRealizable_of_localEM`): given a tail-indiscernible-on-`Set.range s`
input `a` and, **for that `s`**, an extracted subsequence context that is `OmegaCompleteForColim`,
the tail-template theory of `a` over any target order `J` has a model. This per-`s` lemma is
hypothesis-relative and true as stated — but its ∀-`s` closure is **false-shaped** (a seed
enumerating `{Pᵢ x}ᵢ ∪ {⋀ᵢ Pᵢ x}` against a height model has a finitely-satisfiable,
unsatisfiable tail-template theory; see `TailTemplateRealizable`'s docstring in
`Conditional/MorleyHanfTransfer.lean`), so no named residual quantifies over arbitrary `s`. The
named residuals are **seed-specific and source-aware**: `MorleySeedOmegaExtraction` (the
acceptance bundle at `s := morleySeed φ`, carrying `Sentenceω.Realize φ M`, the `ℶ_{ω₁}` size
premise, and pairwise distinctness) and its cleanest form `MorleySeedOmegaHomogeneousExtraction`
— the `J`-free source-side homogeneity residual (via
`omegaCompleteForColim_of_omegaHomogeneous` and
`morleySeedOmegaExtraction_of_homogeneousExtraction`): a countable-family homogeneity extraction
statement about `a ∘ g` on the seed family — no term model, no quotients, no supports.

This file imports the EM-side template machinery (`Methods/EM/TailAdapter.lean`), so it is NOT
part of the pure local stack guarded by `check_local_boundary.sh`'s EM-free roots; it must stay
**Conditional-free** (checked by the same script), leaving `TailTemplateRealizable` itself to a
downstream Conditional-touching file.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

/-! ## 1. The seed stage of a formula sequence -/

/-- The **seed stage of a formula sequence**: stage language `L'`, stage family `Set.range s`.
The countability certificates are instance arguments; note `TailTemplateRealizable` itself
assumes only countably many *relation* symbols, so the function-symbol countability is an extra
assumption of this bridge for now (a later chunk can replace `L'` by the countable sublanguage
generated by `s`). -/
@[reducible] def LocalStage.ofSeq (L' : Language.{0, 0}) [hf : Countable (Σ n, L'.Functions n)]
    [hr : Countable (Σ n, L'.Relations n)] (s : ℕ → Σ n, L'.BoundedFormulaω Empty n) :
    LocalStage where
  Lang := L'
  Gamma := Set.range s
  gamma_countable := Set.countable_range s
  fun_countable := hf
  rel_countable := hr

@[simp] theorem LocalStage.ofSeq_Lang (L' : Language.{0, 0})
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (s : ℕ → Σ n, L'.BoundedFormulaω Empty n) : (LocalStage.ofSeq L' s).Lang = L' := rfl

@[simp] theorem Γlocal_ofSeq_zero (L' : Language.{0, 0})
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (s : ℕ → Σ n, L'.BoundedFormulaω Empty n) :
    Γlocal (LocalStage.ofSeq L' s) 0 = Set.range s := rfl

/-! ## Skeleton-constant terms: support and deep interpretation -/

section ConstTerm

variable (Λ : Language.{0, 0}) (J : Type) [LinearOrder J]

/-- The skeleton support of a skeleton-constant term is the singleton of its index. -/
theorem locJSupport_constTerm (j : J) :
    locJSupport Λ J
      (Term.func (Sum.inr j : Λ[[J]].Functions 0) Fin.elim0 : Λ[[J]].Term Empty) = {j} := by
  show (Finset.univ.biUnion fun k : Fin 0 =>
        locJSupport Λ J ((Fin.elim0 : Fin 0 → Λ[[J]].Term Empty) k))
      ∪ locJConstOf Λ J (Sum.inr j : Λ[[J]].Functions 0) = {j}
  rw [Finset.univ_eq_empty, Finset.biUnion_empty, Finset.empty_union]
  rfl

variable {M : Type} [Λ.Structure M]

/-- The deep interpretation of a skeleton-constant term is the deep sequence at the constant's
rank position — the semantic content of "the `J`-skeleton is interpreted by the deep tuple".
Definitional: the sum/`constantsOn` `funMap` coherence reduces. -/
theorem locDeepInterp_constTerm (a : ℕ → M) (d : ℕ) (S : Finset J) (j : J) :
    locDeepInterp Λ J a d S
      (Term.func (Sum.inr j : Λ[[J]].Functions 0) Fin.elim0 : Λ[[J]].Term Empty)
      = a (d + deepRank J S j) := rfl

end ConstTerm

/-! ## 2. Subsequence-preserving extraction

The Ramsey colorings are pulled back along the **input** sequence `a`, so the extracted
tail-indiscernible sequence is a subsequence `a ∘ g` (preserving `a`'s template, per §3) and no
cardinality hypothesis on `M` is consumed — contrast `exists_ΓEMlocal_tail_indiscernible`, whose
`Infinite.natEmbedding` discards the input sequence. -/

/-- **Subsequence-preserving extraction**: some subsequence of the given `a` is
tail-indiscernible on the whole countable local family `ΓEMlocal s₀`. Infinite-Ramsey on the
formula-truth colorings of increasing `a`-tuples, via `infinite_ramsey_nat_family`. -/
theorem exists_orderEmb_tailIndiscernible_ΓEMlocal (s₀ : LocalStage) (M : Type)
    [s₀.Lang.Structure M] [Nonempty M] (a : ℕ → M) :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∃ g : ℕ ↪o ℕ, IsLomega1omegaIndiscernibleOnTail (a ∘ ⇑g) (ΓEMlocal s₀) := by
  classical
  let : (localColim s₀).Structure M := localColimStructure s₀
  obtain ⟨e, he⟩ := exists_ΓEMlocalEnum s₀
  -- Pull each family formula's truth back to a `Bool` coloring of strictly-increasing
  -- tuples of the INPUT sequence `a`.
  let c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool := fun i =>
    ⟨(e i).1, fun t => decide ((e i).2.Realize (Empty.elim : Empty → M) (fun k => a (t k)))⟩
  obtain ⟨g, hg⟩ := infinite_ramsey_nat_family c
  refine ⟨g, ?_⟩
  intro n φ hmem
  rw [he] at hmem
  obtain ⟨i, hi⟩ := hmem
  obtain ⟨N, hN⟩ := hg i
  refine ⟨N, ?_⟩
  intro u v hu hv hu_deep hv_deep
  -- Arity transport: `(c i).1 = n`.
  have hnEq : (c i).1 = n := by simp only [hi, c]
  let uC : Fin (c i).1 ↪o ℕ := hnEq ▸ OrderEmbedding.ofStrictMono u hu
  let vC : Fin (c i).1 ↪o ℕ := hnEq ▸ OrderEmbedding.ofStrictMono v hv
  have huCdeep : ∀ k, N ≤ uC k := by intro k; simp only [uC]; cases hnEq; exact hu_deep k
  have hvCdeep : ∀ k, N ≤ vC k := by intro k; simp only [vC]; cases hnEq; exact hv_deep k
  have hbool : (c i).2 (uC.trans g) = (c i).2 (vC.trans g) := hN uC vC huCdeep hvCdeep
  -- Decode the `Bool` equation back to a truth equivalence for `φ`.
  cases hnEq
  simp only [c, uC, vC, RelEmbedding.trans_apply, OrderEmbedding.coe_ofStrictMono] at hbool
  have hi_eta : (⟨(e i).fst, (e i).snd⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) =
      ⟨(c i).fst, φ⟩ := hi
  obtain ⟨_, h_snd⟩ := Sigma.mk.inj_iff.mp hi_eta
  rw [eq_of_heq h_snd] at hbool
  show φ.Realize (Empty.elim : Empty → M) ((a ∘ ⇑g) ∘ u) ↔
       φ.Realize (Empty.elim : Empty → M) ((a ∘ ⇑g) ∘ v)
  exact decide_eq_decide.mp hbool

/-- **The subsequence context**: the extraction packaged as an actual `LocalEMContext` with
`ctx.a = a ∘ g` and `ctx.Γ = ΓEMlocal s₀` (membership obligations from the `ΓEMlocal`
dischargers). This proves every conjunct of the acceptance theorem's `hOmega` bundle **except**
`ctx.OmegaCompleteForColim` — the one honest hole this file leaves open. -/
theorem exists_localEMContext_subseq (s₀ : LocalStage) (J : Type) [LinearOrder J] (M : Type)
    [s₀.Lang.Structure M] [Nonempty M] (a : ℕ → M) :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∃ (g : ℕ ↪o ℕ) (ctx : LocalEMContext (localColim s₀) J (M := M)),
      ctx.a = a ∘ ⇑g ∧ ctx.Γ = ΓEMlocal s₀ := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  obtain ⟨g, hind⟩ := exists_orderEmb_tailIndiscernible_ΓEMlocal s₀ M a
  exact ⟨g, ⟨a ∘ ⇑g, ΓEMlocal s₀, hind, locDeEqAtom_mem_ΓEMlocal J s₀,
    locDeRelAtom_mem_ΓEMlocal J s₀⟩, rfl, rfl⟩

/-! ## 3. Template preservation under subsequence -/

/-- **Template preservation under subsequence** (the key adapter preventing the wrong template):
for a family formula, the eventually-form template of a subsequence `a ∘ g` agrees with that of
`a`, provided `a` is tail-indiscernible on the family. Both directions route through `a`'s truth
collapse (`tailTemplateOfSeq_truth_iff`), using that `g`-images of deep tuples are deep
(`StrictMono.le_apply`). -/
theorem IsLomega1omegaIndiscernibleOnTail.tailTemplateOfSeq_comp_truth_iff
    {L : Language.{u, v}} {M : Type*} [L.Structure M] {a : ℕ → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a Γ) (g : ℕ ↪o ℕ)
    {n : ℕ} {φ : L.BoundedFormulaω Empty n} (hφ : ⟨n, φ⟩ ∈ Γ) :
    (tailTemplateOfSeq (L := L) (a ∘ ⇑g)).truth φ ↔ (tailTemplateOfSeq (L := L) a).truth φ := by
  obtain ⟨N, hN⟩ := h.tailTemplateOfSeq_truth_iff hφ
  constructor
  · rintro ⟨N', hN'⟩
    obtain ⟨u, hu_mono, hu_deep⟩ := exists_strictMono_of_le n (max N N')
    have hgu_mono : StrictMono (⇑g ∘ u) := g.strictMono.comp hu_mono
    have hgu_deep : ∀ k, N ≤ (⇑g ∘ u) k := fun k =>
      le_trans (le_trans (le_max_left _ _) (hu_deep k)) g.strictMono.le_apply
    have hreal : φ.Realize (Empty.elim : Empty → M) (a ∘ (⇑g ∘ u)) := by
      have hu' := hN' u hu_mono fun k => le_trans (le_max_right _ _) (hu_deep k)
      simpa only [Function.comp_assoc] using hu'
    exact (hN (⇑g ∘ u) hgu_mono hgu_deep).mpr hreal
  · intro htruth
    refine ⟨N, fun u hu_mono hu_deep => ?_⟩
    have hgu_mono : StrictMono (⇑g ∘ u) := g.strictMono.comp hu_mono
    have hgu_deep : ∀ k, N ≤ (⇑g ∘ u) k := fun k => le_trans (hu_deep k) g.strictMono.le_apply
    have hu' := (hN (⇑g ∘ u) hgu_mono hgu_deep).mp htruth
    simpa only [Function.comp_assoc] using hu'

/-- Templates that agree on a family generate the same restricted template theory. Transports
`templateTheoryOn` (hence `templateTheoryOfSeq`) across the subsequence agreement of the previous
lemma. -/
theorem Lomega1omegaTemplate.templateTheoryOn_congr {L : Language.{u, v}}
    {T T' : Lomega1omegaTemplate L} {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : ∀ (n : ℕ) (φ : L.BoundedFormulaω Empty n), ⟨n, φ⟩ ∈ Γ → (T.truth φ ↔ T'.truth φ))
    (J : Type u) [LinearOrder J] :
    T.templateTheoryOn Γ J = T'.templateTheoryOn Γ J := by
  ext σ
  constructor
  · rintro ⟨n, φ, t, hΓφ, hcase⟩
    exact ⟨n, φ, t, hΓφ, hcase.imp (fun p => ⟨(h n φ hΓφ).mp p.1, p.2⟩)
      (fun p => ⟨fun hT' => p.1 ((h n φ hΓφ).mpr hT'), p.2⟩)⟩
  · rintro ⟨n, φ, t, hΓφ, hcase⟩
    exact ⟨n, φ, t, hΓφ, hcase.imp (fun p => ⟨(h n φ hΓφ).mpr p.1, p.2⟩)
      (fun p => ⟨fun hT => p.1 ((h n φ hΓφ).mp hT), p.2⟩)⟩

/-! ## 4. The parameterized EM model theorem -/

/-- **Seed restriction of tail indiscernibility**: a sequence tail-indiscernible (over the
colimit structure) on a family containing `ΓEMlocal s₀` is tail-indiscernible, over the seed
language, on the seed family `Γlocal s₀ 0` — via the colimit membership of seed images and the
semantic transport `realize_map_LlocalInclusion`. -/
theorem IsLomega1omegaIndiscernibleOnTail.seedOfΓEMlocal (s₀ : LocalStage) {M : Type}
    [s₀.Lang.Structure M] [Nonempty M] {a' : ℕ → M}
    {Γ : Set (Σ n, (localColim s₀).BoundedFormulaω Empty n)} (hΓ : ΓEMlocal s₀ ⊆ Γ)
    (h : letI : (localColim s₀).Structure M := localColimStructure s₀
      IsLomega1omegaIndiscernibleOnTail a' Γ) :
    IsLomega1omegaIndiscernibleOnTail (L := s₀.Lang) a' (Γlocal s₀ 0) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  intro n φ hφ
  obtain ⟨N, hN⟩ := h (hΓ (ΓlocalColim_subset_ΓEMlocal s₀
    (toLocalColimFormula_mem_ΓlocalColim s₀ (k := 0) hφ)))
  refine ⟨N, fun u v hu hv hud hvd => ?_⟩
  have hiff := hN u v hu hv hud hvd
  rwa [realize_map_LlocalInclusion, realize_map_LlocalInclusion] at hiff

/-- **Seed restriction of tail indiscernibility, generic core**: over ANY `localColim` structure,
the seed-language reduct transports tail indiscernibility on a family containing `ΓEMlocal s₀`
down to the seed family — the second canonical-structure dependency of the realization chain,
generalized. For the canonical structure this reduct is definitionally the original seed
structure. -/
theorem IsLomega1omegaIndiscernibleOnTail.seedOfΓEMlocal_of_reduct (s₀ : LocalStage) {M : Type}
    [(localColim s₀).Structure M] {a' : ℕ → M}
    {Γ : Set (Σ n, (localColim s₀).BoundedFormulaω Empty n)} (hΓ : ΓEMlocal s₀ ⊆ Γ)
    (h : IsLomega1omegaIndiscernibleOnTail (L := localColim s₀) a' Γ) :
    letI : (Llocal s₀ 0).Structure M := (LlocalInclusion s₀ 0).reduct M
    IsLomega1omegaIndiscernibleOnTail (L := Llocal s₀ 0) a' (Γlocal s₀ 0) := by
  let : (Llocal s₀ 0).Structure M := (LlocalInclusion s₀ 0).reduct M
  have : (LlocalInclusion s₀ 0).IsExpansionOn M := LHom.isExpansionOn_reduct _ _
  intro n φ hφ
  obtain ⟨N, hN⟩ := h (hΓ (ΓlocalColim_subset_ΓEMlocal s₀
    (toLocalColimFormula_mem_ΓlocalColim s₀ (k := 0) hφ)))
  refine ⟨N, fun u v hu hv hud hvd => ?_⟩
  have hiff := hN u v hu hv hud hvd
  exact ((BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ 0) φ Empty.elim
      (a' ∘ u)).symm.trans
    (hiff.trans (BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ 0) φ Empty.elim
      (a' ∘ v))))

/-- **The key realization equivalence, generic core**: over ANY `localColim` source structure
satisfying the Skolem-universality mixin, with the source's seed semantics read through the
seed-language reduct. Same chain as the canonical version below, fed by the generic staged truth
lemma and the generic seed restriction. -/
theorem realize_templateSentence_localEM_iff_of_skolemUniversal (s₀ : LocalStage) (J : Type)
    [LinearOrder J] {M : Type} [(localColim s₀).Structure M]
    (hsk : LocalSkolemUniversalForColim s₀ (M := M)) :
    letI : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      ΓEMlocal s₀ ⊆ ctx.Γ → LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ {n : ℕ} (φ : s₀.Lang.BoundedFormulaω Empty n),
        (⟨n, φ⟩ : Σ n, s₀.Lang.BoundedFormulaω Empty n) ∈ Γlocal s₀ 0 →
        ∀ (t : Fin n ↪o J),
          letI : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
          letI : (s₀.Lang)[[J]].Structure ctx.Carrier :=
            ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
          (Sentenceω.Realize (Lomega1omegaTemplate.templateSentence φ t) ctx.Carrier ↔
            (tailTemplateOfSeq (L := s₀.Lang) ctx.a).truth φ) := by
  let : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
  let : (Llocal s₀ 0).Structure M := (inferInstance : s₀.Lang.Structure M)
  have : (LlocalInclusion s₀ 0).IsExpansionOn M := LHom.isExpansionOn_reduct _ _
  intro ctx hΓ hc n φ hmem t
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  let : (s₀.Lang)[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
  -- the closed skeleton-constant argument terms and their common support
  set ts : Fin n → (localColim s₀)[[J]].Term Empty :=
    fun i => Term.func (Sum.inr (t i) : (localColim s₀)[[J]].Functions 0) Fin.elim0 with hts
  set S : Finset J := Finset.univ.image (fun i => t i) with hSdef
  have htmem : ∀ i, t i ∈ S := by
    intro i; rw [hSdef]; exact Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have hsub : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S := by
    intro i
    rw [hts]
    rw [locJSupport_constTerm (localColim s₀) J (t i), Finset.singleton_subset_iff]
    exact htmem i
  -- the generic truth lemma at the seed stage
  have hclosed := LocalEMContext.deFormClosedForColim_of_ΓEMlocal_subset s₀ J ctx hΓ
  have hready := LocalEMContext.TLReadyStage_of_Γlocal s₀ J ctx (k := 0) hclosed φ hmem ts S hsub
  have hTL := LocalEMContext.truthLemmaStage_of_mem_of_skolemUniversal s₀ J hsk ctx hc 0 φ hmem
    ts S hsub hready
  refine Iff.trans ?_ (Iff.trans hTL ?_)
  · -- sentence realization ↔ carrier realization on the term classes
    have hbase := realize_templateSentence_of_structure (L := s₀.Lang) (J := J)
      (N := ctx.Carrier) φ t
    have hbt : (fun i => (Term.func (Sum.inr (t i) : (s₀.Lang)[[J]].Functions 0)
          Fin.elim0 : (s₀.Lang)[[J]].Term Empty).realize (Empty.elim : Empty → ctx.Carrier))
        = fun i => ctx.mkClass (t := ts i) := by
      funext i
      show @Structure.funMap ((localColim s₀)[[J]]) ctx.Carrier ctx.structure 0
          (Sum.inr (t i))
          (fun k => ((Fin.elim0 : Fin 0 → (s₀.Lang)[[J]].Term Empty) k).realize
            (Empty.elim : Empty → ctx.Carrier)) = _
      rw [show (fun k : Fin 0 => ((Fin.elim0 : Fin 0 → (s₀.Lang)[[J]].Term Empty) k).realize
          (Empty.elim : Empty → ctx.Carrier)) = (Fin.elim0 : Fin 0 → ctx.Carrier)
        from funext fun k => k.elim0]
      exact LocalEMContext.constMap_mkClass (Λ := localColim s₀) (J := J) ctx (Sum.inr (t i))
    rw [hbt] at hbase
    -- peel the two language maps off the truth-lemma side
    let : (localColim s₀).Structure ctx.Carrier := ctx.structureBase
    have : (lhomWithConstants (localColim s₀) J).IsExpansionOn ctx.Carrier :=
      ctx.lhomWithConstants_isExpansionOn
    let : (Llocal s₀ 0).Structure ctx.Carrier := (LlocalInclusion s₀ 0).reduct ctx.Carrier
    exact hbase.trans
      ((BoundedFormulaω.realize_mapLanguage (lhomWithConstants (localColim s₀) J)
          (φ.mapLanguage (LlocalInclusion s₀ 0)) Empty.elim
          (fun i => ctx.mkClass (t := ts i))).trans
        (BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ 0) φ Empty.elim
          (fun i => ctx.mkClass (t := ts i)))).symm
  · -- eventual deep truth ↔ tail-template truth of `ctx.a`
    have hTail0 : IsLomega1omegaIndiscernibleOnTail (L := s₀.Lang) ctx.a (Γlocal s₀ 0) :=
      IsLomega1omegaIndiscernibleOnTail.seedOfΓEMlocal_of_reduct s₀ hΓ ctx.hind
    obtain ⟨N, hN⟩ := hTail0.tailTemplateOfSeq_truth_iff hmem
    have htmono : ∀ d : ℕ, StrictMono fun i : Fin n => d + deepRank J S (t i) := by
      intro d i i' hii'
      exact Nat.add_lt_add_left
        (deepRank_lt_of_lt (J := J) (htmem i) (t.strictMono hii')) d
    have hED : LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
        (φ.mapLanguage (LlocalInclusion s₀ 0)) ts S ↔
        ∀ᶠ d in Filter.atTop, φ.Realize (Empty.elim : Empty → M)
          (ctx.a ∘ fun i => d + deepRank J S (t i)) := by
      rw [LocalEMContext.eventualDeepTruth]
      refine Filter.eventually_congr (Filter.Eventually.of_forall fun d => ?_)
      have hassign : (fun i => locDeepInterp (localColim s₀) J ctx.a d S (ts i))
          = ctx.a ∘ fun i => d + deepRank J S (t i) := by
        funext i
        rw [hts]
        exact locDeepInterp_constTerm (localColim s₀) J ctx.a d S (t i)
      rw [hassign]
      exact BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ 0) φ
        (Empty.elim : Empty → M) (ctx.a ∘ fun i => d + deepRank J S (t i))
    rw [hED]
    constructor
    · intro hev
      rw [Filter.eventually_atTop] at hev
      obtain ⟨d₀, hd₀⟩ := hev
      exact (hN (fun i => max N d₀ + deepRank J S (t i)) (htmono _)
        (fun k => le_trans (le_max_left _ _) (Nat.le_add_right _ _))).mpr
        (hd₀ (max N d₀) (le_max_right _ _))
    · intro htruth
      rw [Filter.eventually_atTop]
      exact ⟨N, fun d hd => (hN (fun i => d + deepRank J S (t i)) (htmono d)
        (fun k => le_trans hd (Nat.le_add_right _ _))).mp htruth⟩

/-- **The parameterized EM model theorem, generic core**: the quotient model satisfies the seed
template theory of `ctx.a`, over any mixin-satisfying source with seed semantics through the
reduct. -/
theorem LocalEMContext.templateTheoryOn_seed_model_of_skolemUniversal (s₀ : LocalStage) (J : Type)
    [LinearOrder J] {M : Type} [(localColim s₀).Structure M]
    (hsk : LocalSkolemUniversalForColim s₀ (M := M)) :
    letI : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      ΓEMlocal s₀ ⊆ ctx.Γ → LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      letI : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
      letI : (s₀.Lang)[[J]].Structure ctx.Carrier :=
        ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
      Theoryω.Model
        ((tailTemplateOfSeq (L := s₀.Lang) ctx.a).templateTheoryOn (Γlocal s₀ 0) J)
        ctx.Carrier := by
  let : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
  intro ctx hΓ hc
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  let : (s₀.Lang)[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
  rintro τ ⟨n, φ, t, hmem, hcase⟩
  have hkey := realize_templateSentence_localEM_iff_of_skolemUniversal s₀ J hsk ctx hΓ hc
    φ hmem t
  rcases hcase with ⟨htruth, rfl⟩ | ⟨htruth, rfl⟩
  · exact hkey.mpr htruth
  · show BoundedFormulaω.Realize
      ((Lomega1omegaTemplate.templateSentence φ t).not : (s₀.Lang)[[J]].Sentenceω)
      (Empty.elim : Empty → ctx.Carrier) Fin.elim0
    rw [BoundedFormulaω.realize_not]
    exact fun hreal => htruth (hkey.mp hreal)

/-- **The key realization equivalence**: in the local EM term model (over any context with
`ΓEMlocal`-closure and `OmegaComplete`), a template sentence over the seed language holds iff
the eventually-form template of `ctx.a` declares its formula true. The chain: constant terms
realize as their term classes (`constMap_mkClass`); the language maps peel off
(`realize_templateSentence_of_structure` + `realize_mapLanguage` twice); the staged truth lemma
(`truthLemmaStage_of_mem`, fed by `TLReadyStage_of_Γlocal` and the discharged deForm mixin)
converts to eventual deep truth; the deep interpretation of the `J`-skeleton is a deep tuple of
`ctx.a` (`locDeepInterp_constTerm`), so the truth collapse of tail indiscernibility finishes. -/
theorem realize_templateSentence_localEM_iff (s₀ : LocalStage) (J : Type) [LinearOrder J]
    {M : Type} [s₀.Lang.Structure M] [Nonempty M] :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      ΓEMlocal s₀ ⊆ ctx.Γ → LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      ∀ {n : ℕ} (φ : s₀.Lang.BoundedFormulaω Empty n),
        (⟨n, φ⟩ : Σ n, s₀.Lang.BoundedFormulaω Empty n) ∈ Γlocal s₀ 0 →
        ∀ (t : Fin n ↪o J),
          letI : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
          letI : (s₀.Lang)[[J]].Structure ctx.Carrier :=
            ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
          (Sentenceω.Realize (Lomega1omegaTemplate.templateSentence φ t) ctx.Carrier ↔
            (tailTemplateOfSeq (L := s₀.Lang) ctx.a).truth φ) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  intro ctx hΓ hc n φ hmem t
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  let : (s₀.Lang)[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
  -- the closed skeleton-constant argument terms and their common support
  set ts : Fin n → (localColim s₀)[[J]].Term Empty :=
    fun i => Term.func (Sum.inr (t i) : (localColim s₀)[[J]].Functions 0) Fin.elim0 with hts
  set S : Finset J := Finset.univ.image (fun i => t i) with hSdef
  have htmem : ∀ i, t i ∈ S := by
    intro i; rw [hSdef]; exact Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have hsub : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S := by
    intro i
    rw [hts]
    rw [locJSupport_constTerm (localColim s₀) J (t i), Finset.singleton_subset_iff]
    exact htmem i
  -- the truth lemma at the seed stage
  have hclosed := LocalEMContext.deFormClosedForColim_of_ΓEMlocal_subset s₀ J ctx hΓ
  have hready := LocalEMContext.TLReadyStage_of_Γlocal s₀ J ctx (k := 0) hclosed φ hmem ts S hsub
  have hTL := LocalEMContext.truthLemmaStage_of_mem s₀ J ctx hc 0 φ hmem ts S hsub hready
  refine Iff.trans ?_ (Iff.trans hTL ?_)
  · -- sentence realization ↔ carrier realization on the term classes
    have hbase := realize_templateSentence_of_structure (L := s₀.Lang) (J := J)
      (N := ctx.Carrier) φ t
    have hbt : (fun i => (Term.func (Sum.inr (t i) : (s₀.Lang)[[J]].Functions 0)
          Fin.elim0 : (s₀.Lang)[[J]].Term Empty).realize (Empty.elim : Empty → ctx.Carrier))
        = fun i => ctx.mkClass (t := ts i) := by
      funext i
      show @Structure.funMap ((localColim s₀)[[J]]) ctx.Carrier ctx.structure 0
          (Sum.inr (t i))
          (fun k => ((Fin.elim0 : Fin 0 → (s₀.Lang)[[J]].Term Empty) k).realize
            (Empty.elim : Empty → ctx.Carrier)) = _
      rw [show (fun k : Fin 0 => ((Fin.elim0 : Fin 0 → (s₀.Lang)[[J]].Term Empty) k).realize
          (Empty.elim : Empty → ctx.Carrier)) = (Fin.elim0 : Fin 0 → ctx.Carrier)
        from funext fun k => k.elim0]
      exact LocalEMContext.constMap_mkClass (Λ := localColim s₀) (J := J) ctx (Sum.inr (t i))
    rw [hbt] at hbase
    -- peel the two language maps off the truth-lemma side
    let : (localColim s₀).Structure ctx.Carrier := ctx.structureBase
    have : (lhomWithConstants (localColim s₀) J).IsExpansionOn ctx.Carrier :=
      ctx.lhomWithConstants_isExpansionOn
    let : (Llocal s₀ 0).Structure ctx.Carrier := (LlocalInclusion s₀ 0).reduct ctx.Carrier
    exact hbase.trans
      ((BoundedFormulaω.realize_mapLanguage (lhomWithConstants (localColim s₀) J)
          (φ.mapLanguage (LlocalInclusion s₀ 0)) Empty.elim
          (fun i => ctx.mkClass (t := ts i))).trans
        (BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ 0) φ Empty.elim
          (fun i => ctx.mkClass (t := ts i)))).symm
  · -- eventual deep truth ↔ tail-template truth of `ctx.a`
    have hTail0 : IsLomega1omegaIndiscernibleOnTail (L := s₀.Lang) ctx.a (Γlocal s₀ 0) :=
      IsLomega1omegaIndiscernibleOnTail.seedOfΓEMlocal s₀ hΓ ctx.hind
    obtain ⟨N, hN⟩ := hTail0.tailTemplateOfSeq_truth_iff hmem
    have htmono : ∀ d : ℕ, StrictMono fun i : Fin n => d + deepRank J S (t i) := by
      intro d i i' hii'
      exact Nat.add_lt_add_left
        (deepRank_lt_of_lt (J := J) (htmem i) (t.strictMono hii')) d
    have hED : LocalEMContext.eventualDeepTruth (Λ := localColim s₀) (J := J) ctx
        (φ.mapLanguage (LlocalInclusion s₀ 0)) ts S ↔
        ∀ᶠ d in Filter.atTop, φ.Realize (Empty.elim : Empty → M)
          (ctx.a ∘ fun i => d + deepRank J S (t i)) := by
      rw [LocalEMContext.eventualDeepTruth]
      refine Filter.eventually_congr (Filter.Eventually.of_forall fun d => ?_)
      have hassign : (fun i => locDeepInterp (localColim s₀) J ctx.a d S (ts i))
          = ctx.a ∘ fun i => d + deepRank J S (t i) := by
        funext i
        rw [hts]
        exact locDeepInterp_constTerm (localColim s₀) J ctx.a d S (t i)
      rw [hassign]
      exact realize_map_LlocalInclusion s₀ 0 φ (Empty.elim : Empty → M)
        (ctx.a ∘ fun i => d + deepRank J S (t i))
    rw [hED]
    constructor
    · intro hev
      rw [Filter.eventually_atTop] at hev
      obtain ⟨d₀, hd₀⟩ := hev
      exact (hN (fun i => max N d₀ + deepRank J S (t i)) (htmono _)
        (fun k => le_trans (le_max_left _ _) (Nat.le_add_right _ _))).mpr
        (hd₀ (max N d₀) (le_max_right _ _))
    · intro htruth
      rw [Filter.eventually_atTop]
      exact ⟨N, fun d hd => (hN (fun i => d + deepRank J S (t i)) (htmono d)
        (fun k => le_trans hd (Nat.le_add_right _ _))).mp htruth⟩

/-- **The parameterized EM model theorem**: the local EM quotient model satisfies every
positive/negative sentence of the seed-family template theory of `ctx.a` — for any context with
`ΓEMlocal`-closure, assuming `OmegaComplete`. Positive sentences by the key equivalence;
negative ones by its contrapositive. -/
theorem LocalEMContext.templateTheoryOn_seed_model (s₀ : LocalStage) (J : Type) [LinearOrder J]
    {M : Type} [s₀.Lang.Structure M] [Nonempty M] :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    ∀ (ctx : LocalEMContext (localColim s₀) J (M := M)),
      ΓEMlocal s₀ ⊆ ctx.Γ → LocalEMContext.OmegaCompleteForColim s₀ J ctx →
      letI : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
      letI : (s₀.Lang)[[J]].Structure ctx.Carrier :=
        ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
      Theoryω.Model
        ((tailTemplateOfSeq (L := s₀.Lang) ctx.a).templateTheoryOn (Γlocal s₀ 0) J)
        ctx.Carrier := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  intro ctx hΓ hc
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  let : (s₀.Lang)[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
  rintro τ ⟨n, φ, t, hmem, hcase⟩
  have hkey := realize_templateSentence_localEM_iff s₀ J ctx hΓ hc φ hmem t
  rcases hcase with ⟨htruth, rfl⟩ | ⟨htruth, rfl⟩
  · exact hkey.mpr htruth
  · show BoundedFormulaω.Realize
      ((Lomega1omegaTemplate.templateSentence φ t).not : (s₀.Lang)[[J]].Sentenceω)
      (Empty.elim : Empty → ctx.Carrier) Fin.elim0
    rw [BoundedFormulaω.realize_not]
    exact fun hreal => htruth (hkey.mp hreal)

/-! ## Full indiscernibility restores Ω-completeness

The refuted Ω-residuals all fail on *drift*: a tail-indiscernible sequence lets the truth value
of a de-substituted component at the depth-`d` consecutive tuple vary with `d` below its cutoff,
so the witnessing component of a countable connective can escape to infinity. Under **full**
(cutoff-`0`) restricted indiscernibility — `IsLomega1omegaIndiscernibleOn`, the classical
Erdős–Rado extraction output, whose production genuinely consumes the `ℶ_{ω₁}` premise (e.g. in
the height model it must move off the growing diagonal into a single large height fiber) — every
de-substituted formula in the family has ONE value on all strictly monotone tuples, so witnesses
cannot drift and the Ω-clauses hold outright. -/

/-- **Full indiscernibility restores the (refuted-for-tail) Ω-completeness**: if the context's
sequence is fully indiscernible on its family and the family contains the de-substituted
*components* of the `Γ'` disjunctions/conjunctions, then the support-covered Ω-clauses hold —
each component's eventual deep truth is a `d`-independent value, so a witness at one depth is a
witness at every depth. This is the reduction that replaces the false tail-side residuals; its
intended supply was the classical full-indiscernibility extraction
(`MorleyHanfExtraction`-shaped), not any `atTop` cutoff exchange — but that extraction was
itself found false-shaped (statement audit 2026-07-07; see its docstring), so the supply must
come from a fully indiscernible sequence in a *constructed* model (the template /
consistency-property route), where this reduction applies unchanged. -/
theorem LocalEMContext.omegaCompleteOn_of_indiscernibleOn
    {Λ : Language.{0, 0}} (J : Type) [LinearOrder J] {M : Type} [Λ.Structure M]
    (ctx : LocalEMContext Λ J (M := M))
    (hfull : IsLomega1omegaIndiscernibleOn (L := Λ) ctx.a ctx.Γ)
    {Γ' : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (hSup : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m),
      (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ' →
      ∀ (i : ℕ) (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J)
        (hcov : ∀ i, locJSupport Λ J (ts i) ⊆ S),
        (⟨S.card, locDeForm Λ J S (φs i) ts hcov⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ ctx.Γ)
    (hInf : ∀ {m : ℕ} (φs : ℕ → Λ.BoundedFormulaω Empty m),
      (⟨m, BoundedFormulaω.iInf φs⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ' →
      ∀ (i : ℕ) (ts : Fin m → Λ[[J]].Term Empty) (S : Finset J)
        (hcov : ∀ i, locJSupport Λ J (ts i) ⊆ S),
        (⟨S.card, locDeForm Λ J S (φs i) ts hcov⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ ctx.Γ) :
    LocalEMContext.OmegaCompleteOn (Λ := Λ) (J := J) ctx Γ' := by
  have hmono : ∀ (p d : ℕ), StrictMono fun k : Fin p => d + (k : ℕ) :=
    fun _ d _ _ hkk' => Nat.add_lt_add_left hkk' d
  constructor
  · intro m φs hmem ts S hcov hev
    rw [LocalEMContext.eventualDeepTruth] at hev
    obtain ⟨d₀, hd₀⟩ := hev.exists
    rw [BoundedFormulaω.realize_iSup] at hd₀
    obtain ⟨i, hi⟩ := hd₀
    refine ⟨i, ?_⟩
    rw [LocalEMContext.eventualDeepTruth]
    refine Filter.Eventually.of_forall fun d => ?_
    rw [← realize_locDeForm Λ J ctx.a d S (φs i) ts hcov]
    exact (hfull (hSup φs hmem i ts S hcov) (fun k => d + (k : ℕ)) (fun k => d₀ + (k : ℕ))
      (hmono _ d) (hmono _ d₀)).mpr
      ((realize_locDeForm Λ J ctx.a d₀ S (φs i) ts hcov).mpr hi)
  · intro m φs hmem ts S hcov hev
    rw [LocalEMContext.eventualDeepTruth]
    refine Filter.Eventually.of_forall fun d => ?_
    rw [BoundedFormulaω.realize_iInf]
    intro i
    have hi := hev i
    rw [LocalEMContext.eventualDeepTruth] at hi
    obtain ⟨dᵢ, hdᵢ⟩ := hi.exists
    rw [← realize_locDeForm Λ J ctx.a d S (φs i) ts hcov]
    exact (hfull (hInf φs hmem i ts S hcov) (fun k => d + (k : ℕ)) (fun k => dᵢ + (k : ℕ))
      (hmono _ d) (hmono _ dᵢ)).mpr
      ((realize_locDeForm Λ J ctx.a dᵢ S (φs i) ts hcov).mpr hdᵢ)

/-- **The colimit-family Ω-completeness from full indiscernibility, discharged**: for a context
whose family contains `ΓEMlocal` and whose sequence is fully indiscernible on it, the
support-covered `OmegaCompleteForColim` holds outright — the component memberships come from the
constructor-inversion plumbing (`iSup/iInf_component_mem_ΓlocalColim`) composed with the deForm
discharger (`locDeForm_mem_ΓEMlocal`). This replaces the (refuted) tail-side residuals as the
route into the truth lemma: what remains is producing the fully indiscernible sequence. The
in-`M` form (`MorleyHanfExtraction`) was found false-shaped (statement audit 2026-07-07; see
its docstring), so the sequence must come from a constructed model via the template /
consistency-property route; this discharger applies there unchanged. -/
theorem LocalEMContext.omegaCompleteForColim_of_indiscernibleOn (s₀ : LocalStage) (J : Type)
    [LinearOrder J] {M : Type} [(localColim s₀).Structure M]
    (ctx : LocalEMContext (localColim s₀) J (M := M)) (hΓ : ΓEMlocal s₀ ⊆ ctx.Γ)
    (hfull : IsLomega1omegaIndiscernibleOn (L := localColim s₀) ctx.a ctx.Γ) :
    LocalEMContext.OmegaCompleteForColim s₀ J ctx :=
  LocalEMContext.omegaCompleteOn_of_indiscernibleOn J ctx hfull
    (fun _ hmem i ts S hcov => hΓ (locDeForm_mem_ΓEMlocal J s₀ S
      (iSup_component_mem_ΓlocalColim s₀ hmem i) ts hcov))
    (fun _ hmem i ts S hcov => hΓ (locDeForm_mem_ΓEMlocal J s₀ S
      (iInf_component_mem_ΓlocalColim s₀ hmem i) ts hcov))

/-! ## Absolute template truths on the Morley seed

The Morley seed's two members have sequence-independent template values: a sentence's tail
template is its absolute truth in the model, and the disequality's is `True` for any pairwise
distinct sequence. So the templates of ANY two pairwise-distinct sequences agree on the seed —
which frees the realizing context's sequence from being a subsequence of the input. -/

/-- The tail template of any sequence assigns a **sentence** its absolute truth value (arity-`0`
formulas ignore the tuple). -/
theorem tailTemplateOfSeq_truth_sentence_iff {L : Language.{u, v}} {M : Type*} [L.Structure M]
    (c : ℕ → M) (φ : L.Sentenceω) :
    (tailTemplateOfSeq (L := L) c).truth φ ↔ Sentenceω.Realize φ M := by
  constructor
  · rintro ⟨N, hN⟩
    have h := hN Fin.elim0 (fun p _ _ => p.elim0) (fun p => p.elim0)
    rwa [show (c ∘ Fin.elim0 : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0] at h
  · intro h
    refine ⟨0, fun u _ _ => ?_⟩
    rw [show (c ∘ u : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0]
    exact h

/-- **Stage-0 sentence satisfaction transfers to the carrier** — the consumer-shaped bridge for
the small-model assembly (issue #11 unit 7a): a stage-0 sentence of `Γlocal s₀ 0` true in the
source is true in the seed-language reduct of the context's carrier. Arity zero of the
realization equivalence: `tailTemplateOfSeq_truth_sentence_iff` turns source truth into
template truth, `realize_templateSentence_localEM_iff_of_skolemUniversal` transfers it to the
carrier, and `realize_templateSentence_of_structure` removes the vacuous skeleton constants. -/
theorem LocalEMContext.realizes_stage0_sentence_of_skolemUniversal (s₀ : LocalStage)
    (J : Type) [LinearOrder J] {M : Type} [(localColim s₀).Structure M]
    (hsk : LocalSkolemUniversalForColim s₀ (M := M))
    (ctx : LocalEMContext (localColim s₀) J (M := M))
    (hΓ : ΓEMlocal s₀ ⊆ ctx.Γ) (hc : LocalEMContext.OmegaCompleteForColim s₀ J ctx)
    (φ : s₀.Lang.Sentenceω)
    (hmem : (⟨0, φ⟩ : Σ n, s₀.Lang.BoundedFormulaω Empty n) ∈ Γlocal s₀ 0)
    (hφ : (letI : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
      Sentenceω.Realize φ M)) :
    letI : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
    letI : (s₀.Lang)[[J]].Structure ctx.Carrier :=
      ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
    letI : s₀.Lang.Structure ctx.Carrier :=
      (s₀.Lang.lhomWithConstants J).reduct ctx.Carrier
    Sentenceω.Realize φ ctx.Carrier := by
  let : s₀.Lang.Structure M := (LlocalInclusion s₀ 0).reduct M
  let : (localColim s₀)[[J]].Structure ctx.Carrier := ctx.structure
  let : (s₀.Lang)[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion s₀ 0).addConstants J).reduct ctx.Carrier
  let : s₀.Lang.Structure ctx.Carrier :=
    (s₀.Lang.lhomWithConstants J).reduct ctx.Carrier
  let t0 : Fin 0 ↪o J := ⟨⟨Fin.elim0, fun a => a.elim0⟩, fun {a} => a.elim0⟩
  have hiff := realize_templateSentence_localEM_iff_of_skolemUniversal s₀ J hsk ctx hΓ hc
    φ hmem t0
  have htruth : (tailTemplateOfSeq (L := s₀.Lang) ctx.a).truth φ :=
    (tailTemplateOfSeq_truth_sentence_iff ctx.a φ).mpr hφ
  have hbase := (realize_templateSentence_of_structure (L := s₀.Lang) (J := J)
    (N := ctx.Carrier) φ t0).mp (hiff.mpr htruth)
  rwa [show (fun i : Fin 0 => (Term.func (Sum.inr (t0 i) : (s₀.Lang)[[J]].Functions 0)
      Fin.elim0 : (s₀.Lang)[[J]].Term Empty).realize (Empty.elim : Empty → ctx.Carrier))
      = (Fin.elim0 : Fin 0 → ctx.Carrier) from funext fun i => i.elim0] at hbase

/-- The tail template of any **pairwise distinct** sequence declares the disequality true. -/
theorem tailTemplateOfSeq_truth_disEq {L : Language.{u, v}} {M : Type*} [L.Structure M]
    {c : ℕ → M} (hc : ∀ i j : ℕ, i ≠ j → c i ≠ c j) :
    (tailTemplateOfSeq (L := L) c).truth (disEqFormula : L.BoundedFormulaω Empty 2) := by
  refine ⟨0, fun u hu _ => ?_⟩
  simp only [disEqFormula, BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal,
    Term.realize_var]
  intro heq
  exact hc (u 0) (u 1) (ne_of_lt (hu (show (0 : Fin 2) < 1 by decide))) heq

/-- **Morley-seed template agreement**: the tail templates of any two pairwise-distinct sequences
in the same model agree on `Set.range (morleySeed φ)` — the sentence member's value is absolute,
and the disequality member's is `True` for both. -/
theorem morleySeed_template_agreement {L' : Language.{0, 0}} {M : Type} [L'.Structure M]
    (φ : L'.Sentenceω) {a b : ℕ → M}
    (ha : ∀ i j : ℕ, i ≠ j → a i ≠ a j) (hb : ∀ i j : ℕ, i ≠ j → b i ≠ b j) :
    ∀ (n : ℕ) (ψ : L'.BoundedFormulaω Empty n), ⟨n, ψ⟩ ∈ Set.range (morleySeed φ) →
      ((tailTemplateOfSeq (L := L') b).truth ψ ↔ (tailTemplateOfSeq (L := L') a).truth ψ) := by
  rintro n ψ ⟨k, hk⟩
  match k, hk with
  | 0, hk =>
    cases hk
    rw [tailTemplateOfSeq_truth_sentence_iff, tailTemplateOfSeq_truth_sentence_iff]
  | 1, hk =>
    cases hk
    exact iff_of_true (tailTemplateOfSeq_truth_disEq hb) (tailTemplateOfSeq_truth_disEq ha)
  | k + 2, hk =>
    cases hk
    rw [tailTemplateOfSeq_truth_sentence_iff, tailTemplateOfSeq_truth_sentence_iff]

/-- **Cross-model Morley-seed template agreement**: the seed construction does not require the two
sequences to live in the same model — the tail templates of pairwise-distinct sequences in any two
models both realizing the seed sentence agree on `Set.range (morleySeed φ)`. This is the form the
schema term model consumes (its sequence lives in the constructed quotient, not in the source). -/
theorem morleySeed_template_agreement_cross {L' : Language.{0, 0}} {M N : Type}
    [L'.Structure M] [L'.Structure N]
    (φ : L'.Sentenceω) {a : ℕ → M} {b : ℕ → N}
    (hφM : Sentenceω.Realize φ M) (hφN : Sentenceω.Realize φ N)
    (ha : ∀ i j : ℕ, i ≠ j → a i ≠ a j) (hb : ∀ i j : ℕ, i ≠ j → b i ≠ b j) :
    ∀ (n : ℕ) (ψ : L'.BoundedFormulaω Empty n), ⟨n, ψ⟩ ∈ Set.range (morleySeed φ) →
      ((tailTemplateOfSeq (L := L') b).truth ψ ↔ (tailTemplateOfSeq (L := L') a).truth ψ) := by
  rintro n ψ ⟨k, hk⟩
  match k, hk with
  | 0, hk =>
    cases hk
    rw [tailTemplateOfSeq_truth_sentence_iff, tailTemplateOfSeq_truth_sentence_iff]
    exact iff_of_true hφN hφM
  | 1, hk =>
    cases hk
    exact iff_of_true (tailTemplateOfSeq_truth_disEq hb) (tailTemplateOfSeq_truth_disEq ha)
  | k + 2, hk =>
    cases hk
    rw [tailTemplateOfSeq_truth_sentence_iff, tailTemplateOfSeq_truth_sentence_iff]
    exact iff_of_true hφN hφM

/-- **The `IsEmpty J` degenerate case**: over an empty target order, the Morley-seed template
theory contains only the arity-`0` (sentence) members, and the source model `M` itself realizes
them — no EM construction needed. -/
theorem morleySeed_theory_model_of_isEmptyJ {L' : Language.{0, 0}} {M : Type}
    [L'.Structure M] (φ : L'.Sentenceω) (a : ℕ → M) (J : Type) [LinearOrder J]
    [IsEmpty J] (hφreal : Sentenceω.Realize φ M) :
    ∃ (N : Type) (_ : L'[[J]].Structure N),
      Theoryω.Model
        ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq (morleySeed φ) J) N := by
  let : (constantsOn J).Structure M := constantsOn.structure fun j => isEmptyElim j
  refine ⟨M, inferInstance, ?_⟩
  rintro σ ⟨n, ψ, t, ⟨k, hk⟩, hcase⟩
  match k, hk with
  | 1, hk =>
    cases hk
    exact isEmptyElim (t 0)
  | 0, hk =>
    cases hk
    rcases hcase with ⟨_, rfl⟩ | ⟨hnot, _⟩
    · refine (realize_templateSentence_of_structure (L := L') (J := J) (N := M) φ t).mpr ?_
      rw [show (fun i : Fin 0 => (Term.func (Sum.inr (t i) : L'[[J]].Functions 0)
          Fin.elim0 : L'[[J]].Term Empty).realize (Empty.elim : Empty → M))
        = Fin.elim0 from funext fun i => i.elim0]
      exact hφreal
    · exact absurd ((tailTemplateOfSeq_truth_sentence_iff a φ).mpr hφreal) hnot
  | k + 2, hk =>
    cases hk
    rcases hcase with ⟨_, rfl⟩ | ⟨hnot, _⟩
    · refine (realize_templateSentence_of_structure (L := L') (J := J) (N := M) φ t).mpr ?_
      rw [show (fun i : Fin 0 => (Term.func (Sum.inr (t i) : L'[[J]].Functions 0)
          Fin.elim0 : L'[[J]].Term Empty).realize (Empty.elim : Empty → M))
        = Fin.elim0 from funext fun i => i.elim0]
      exact hφreal
    · exact absurd ((tailTemplateOfSeq_truth_sentence_iff a φ).mpr hφreal) hnot

/-! ## Acceptance: tail-template realizability from the local EM model -/

/-- **Context-generic acceptance**: any local EM context over the seed stage with
`ΓEMlocal`-closure, support-covered Ω-completeness, and a template that agrees with the input's
on `Set.range s` realizes the input's tail-template theory. The common core of the subsequence
acceptance below (agreement from `tailTemplateOfSeq_comp_truth_iff`) and the
full-indiscernibility wiring (agreement from the absolute Morley-seed values,
`morleySeed_template_agreement` — no subsequence relation to the input needed). -/
theorem tailTemplateRealizable_of_localEMContext {L' : Language.{0, 0}}
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (s : ℕ → Σ n, L'.BoundedFormulaω Empty n) (M : Type) [L'.Structure M] [Nonempty M]
    (a : ℕ → M) (J : Type) [LinearOrder J] :
    letI : (localColim (LocalStage.ofSeq L' s)).Structure M :=
      localColimStructure (LocalStage.ofSeq L' s)
    ∀ (ctx : LocalEMContext (localColim (LocalStage.ofSeq L' s)) J (M := M)),
      ΓEMlocal (LocalStage.ofSeq L' s) ⊆ ctx.Γ →
      LocalEMContext.OmegaCompleteForColim (LocalStage.ofSeq L' s) J ctx →
      (∀ (n : ℕ) (ψ : L'.BoundedFormulaω Empty n), ⟨n, ψ⟩ ∈ Set.range s →
        ((tailTemplateOfSeq (L := L') ctx.a).truth ψ ↔
          (tailTemplateOfSeq (L := L') a).truth ψ)) →
      ∃ (N : Type) (_ : L'[[J]].Structure N),
        Theoryω.Model ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq s J) N := by
  let : (localColim (LocalStage.ofSeq L' s)).Structure M :=
    localColimStructure (LocalStage.ofSeq L' s)
  intro ctx hΓ hc hagree
  let : (localColim (LocalStage.ofSeq L' s))[[J]].Structure ctx.Carrier := ctx.structure
  let : L'[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion (LocalStage.ofSeq L' s) 0).addConstants J).reduct ctx.Carrier
  have hmodel := LocalEMContext.templateTheoryOn_seed_model (LocalStage.ofSeq L' s) J ctx hΓ hc
  refine ⟨ctx.Carrier, inferInstance, ?_⟩
  rw [show ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq s J)
      = ((tailTemplateOfSeq (L := L') ctx.a).templateTheoryOn (Set.range s) J) from
    (Lomega1omegaTemplate.templateTheoryOn_congr hagree J).symm]
  exact hmodel

/-- **Cross-source acceptance**: the context-generic acceptance with the context's source carrier
separated from the input sequence's carrier — `ctx.a` lives in a mixin-satisfying `Source` (the
schema term model), while the input `a` lives in an arbitrary `L'`-structure `A` (the large
model). The template agreement hypothesis is the cross-model Morley-seed agreement's shape. The
source's seed semantics are read through the seed-language reduct; no `Nonempty Source` is
needed. -/
theorem tailTemplateRealizable_of_localEMContext_cross {L' : Language.{0, 0}}
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (s : ℕ → Σ n, L'.BoundedFormulaω Empty n)
    {A : Type} [L'.Structure A] (a : ℕ → A)
    (Source : Type) [(localColim (LocalStage.ofSeq L' s)).Structure Source]
    (hsk : LocalSkolemUniversalForColim (LocalStage.ofSeq L' s) (M := Source))
    (J : Type) [LinearOrder J] :
    letI : L'.Structure Source := (LlocalInclusion (LocalStage.ofSeq L' s) 0).reduct Source
    ∀ (ctx : LocalEMContext (localColim (LocalStage.ofSeq L' s)) J (M := Source)),
      ΓEMlocal (LocalStage.ofSeq L' s) ⊆ ctx.Γ →
      LocalEMContext.OmegaCompleteForColim (LocalStage.ofSeq L' s) J ctx →
      (∀ (n : ℕ) (ψ : L'.BoundedFormulaω Empty n), ⟨n, ψ⟩ ∈ Set.range s →
        ((tailTemplateOfSeq (L := L') ctx.a).truth ψ ↔
          (tailTemplateOfSeq (L := L') a).truth ψ)) →
      ∃ (N : Type) (_ : L'[[J]].Structure N),
        Theoryω.Model ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq s J) N := by
  let : L'.Structure Source := (LlocalInclusion (LocalStage.ofSeq L' s) 0).reduct Source
  intro ctx hΓ hc hagree
  let : (localColim (LocalStage.ofSeq L' s))[[J]].Structure ctx.Carrier := ctx.structure
  let : L'[[J]].Structure ctx.Carrier :=
    ((LlocalInclusion (LocalStage.ofSeq L' s) 0).addConstants J).reduct ctx.Carrier
  have hmodel := LocalEMContext.templateTheoryOn_seed_model_of_skolemUniversal
    (LocalStage.ofSeq L' s) J hsk ctx hΓ hc
  refine ⟨ctx.Carrier, inferInstance, ?_⟩
  rw [show ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq s J)
      = ((tailTemplateOfSeq (L := L') ctx.a).templateTheoryOn (Set.range s) J) from
    (Lomega1omegaTemplate.templateTheoryOn_congr hagree J).symm]
  exact hmodel

/-- **Per-`s` tail-template realizability via the local EM construction** (the acceptance
lemma): given the input sequence's tail indiscernibility on `Set.range s` and, **for that
`s`**, the hypothesis `hOmega` — an extracted subsequence context over
`localColim (LocalStage.ofSeq L' s)` that is `OmegaCompleteForColim` — the tail-template theory
of `a` over any target order `J` has a model.

This lemma is hypothesis-relative and true for every `s`; what is **not** claimed is that
`hOmega` is dischargeable for arbitrary `s` — its ∀-`s` closure is false-shaped (see the file
docstring; a `{Pᵢ} ∪ {⋀ᵢ Pᵢ}` seed against a height model defeats any extraction). The honest
instantiation is at `s := morleySeed φ` (`MorleySeedOmegaExtraction`). Every conjunct of
`hOmega` **except** `ctx.OmegaCompleteForColim` is proved by `exists_localEMContext_subseq`.
The extracted context's template agrees with the input's on the seed family
(`tailTemplateOfSeq_comp_truth_iff` — this is why `hOmega` demands `ctx.a = a ∘ g` for an order
embedding `g`, rather than an unrelated extracted sequence), so the model of the extracted
template theory is a model of `a`'s. -/
theorem tailTemplateRealizable_of_localEM {L' : Language.{0, 0}}
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (s : ℕ → Σ n, L'.BoundedFormulaω Empty n) (M : Type) [L'.Structure M] [Nonempty M]
    (a : ℕ → M) (J : Type) [LinearOrder J]
    (hTail : IsLomega1omegaIndiscernibleOnTail (L := L') a (Set.range s))
    (hOmega : letI : (localColim (LocalStage.ofSeq L' s)).Structure M :=
        localColimStructure (LocalStage.ofSeq L' s)
      ∃ (g : ℕ ↪o ℕ) (ctx : LocalEMContext (localColim (LocalStage.ofSeq L' s)) J (M := M)),
        ctx.a = a ∘ ⇑g ∧ ctx.Γ = ΓEMlocal (LocalStage.ofSeq L' s) ∧
        LocalEMContext.OmegaCompleteForColim (LocalStage.ofSeq L' s) J ctx) :
    ∃ (N : Type) (_ : L'[[J]].Structure N),
      Theoryω.Model
        ((tailTemplateOfSeq (L := L') a).templateTheoryOfSeq s J) N := by
  let : (localColim (LocalStage.ofSeq L' s)).Structure M :=
    localColimStructure (LocalStage.ofSeq L' s)
  obtain ⟨g, ctx, hctxa, hctxΓ, hc⟩ := hOmega
  refine tailTemplateRealizable_of_localEMContext s M a J ctx hctxΓ.symm.subset hc ?_
  intro n φ hφ
  rw [hctxa]
  exact hTail.tailTemplateOfSeq_comp_truth_iff g hφ

/-- **The seed Ω-residual, named**: for the Morley-seed setup — sentence `φ` holding in the
large source model `M`, input sequence `a` pairwise distinct and tail-indiscernible on
`Set.range (morleySeed φ)`, target order `J` — there is an extracted subsequence context
(`ctx.a = a ∘ g`, `ctx.Γ = ΓEMlocal`) that is `ΓlocalColim`-restricted `⋁`/`⋀`-complete.

Deliberately **seed-specific and source-aware**: the ∀-`s` closure of the acceptance bundle is
false-shaped (see `TailTemplateRealizable`'s docstring in `Conditional/MorleyHanfTransfer.lean` —
a seed enumerating `{Pᵢ x}ᵢ ∪ {⋀ᵢ Pᵢ x}` against a height model defeats any extraction), so the
residual carries exactly the facts the Morley–Hanf bridge actually has, including the `ℶ_{ω₁}`
premise, all available to the future combinatorial proof. Every conjunct except
`OmegaCompleteForColim` is already proved without them (`exists_localEMContext_subseq`). The
downstream Conditional-facing `morleySeedTailTemplateRealizable_of_localEMOmega` shows this
residual implies `MorleySeedTailTemplateRealizable` (modulo the extra function-symbol
countability of this bridge).

**WARNING — REFUTED** (`not_morleySeedOmegaExtraction_height`, `LocalEMOmegaResidual.lean`):
even seed-specific and source-aware, this bundle is false — the height pattern hides inside the
true seed sentence `∃x, ¬⋀ᵢ Pᵢ(x)`, whose subformula closure re-imports the divergent
conjunction into `ΓlocalColim`. Kept as the historical bundle shape; the honest residual must
sit below `OmegaCompleteForColim`. -/
def MorleySeedOmegaExtraction (L' : Language.{0, 0}) [Countable (Σ n, L'.Functions n)]
    [Countable (Σ n, L'.Relations n)] : Prop :=
  ∀ (φ : L'.Sentenceω) (M : Type) [L'.Structure M] [Nonempty M] (a : ℕ → M)
    (J : Type) [LinearOrder J],
    Cardinal.mk M ≥ Cardinal.beth (Ordinal.omega 1) →
    Sentenceω.Realize φ M →
    (∀ i j : ℕ, i ≠ j → a i ≠ a j) →
    IsLomega1omegaIndiscernibleOnTail (L := L') a (Set.range (morleySeed φ)) →
    letI : (localColim (LocalStage.ofSeq L' (morleySeed φ))).Structure M :=
      localColimStructure (LocalStage.ofSeq L' (morleySeed φ))
    ∃ (g : ℕ ↪o ℕ)
      (ctx : LocalEMContext (localColim (LocalStage.ofSeq L' (morleySeed φ))) J (M := M)),
      ctx.a = a ∘ ⇑g ∧ ctx.Γ = ΓEMlocal (LocalStage.ofSeq L' (morleySeed φ)) ∧
      LocalEMContext.OmegaCompleteForColim (LocalStage.ofSeq L' (morleySeed φ)) J ctx

/-- **The seed homogeneity residual** — the final frontier in its cleanest form: for the
Morley-seed setup there is a subsequence `a ∘ g` that is tail-indiscernible on `ΓEMlocal`
**and** source-side Ω-homogeneous (`LocalEMOmegaHomogeneous`). `J`-free — the target order
enters only downstream, through `omegaCompleteForColim_of_omegaHomogeneous`, for every `J` at
once. Seed-specific and source-aware like `MorleySeedOmegaExtraction` (whose docstring records
why the ∀-`s` form is false-shaped); the `ℶ_{ω₁}` and `φ`-realization facts are available to
the future combinatorial proof. The plain Ramsey extraction
(`exists_orderEmb_tailIndiscernible_ΓEMlocal`) already achieves the first conjunct; the
remaining content is the second — a countable-family homogeneity statement about eventual truth
of the de-substituted seed-family formulas on consecutive `(a ∘ g)`-tuples, with no term model,
no quotients, no supports.

**WARNING — REFUTED** (`not_morleySeedOmegaHomogeneousExtraction_height`,
`LocalEMOmegaResidual.lean`): the uniform `iInf`-cutoff clause fails for every subsequence of
the height sequence once the divergent conjunction hides inside a true seed sentence. Kept as
the historical clean form; see `LocalEMOmegaResidual.lean` for the audit and the reshape
direction. -/
def MorleySeedOmegaHomogeneousExtraction (L' : Language.{0, 0})
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)] : Prop :=
  ∀ (φ : L'.Sentenceω) (M : Type) [L'.Structure M] [Nonempty M] (a : ℕ → M),
    Cardinal.mk M ≥ Cardinal.beth (Ordinal.omega 1) →
    Sentenceω.Realize φ M →
    (∀ i j : ℕ, i ≠ j → a i ≠ a j) →
    IsLomega1omegaIndiscernibleOnTail (L := L') a (Set.range (morleySeed φ)) →
    letI : (localColim (LocalStage.ofSeq L' (morleySeed φ))).Structure M :=
      localColimStructure (LocalStage.ofSeq L' (morleySeed φ))
    ∃ g : ℕ ↪o ℕ,
      IsLomega1omegaIndiscernibleOnTail (a ∘ ⇑g)
        (ΓEMlocal (LocalStage.ofSeq L' (morleySeed φ))) ∧
      LocalEMOmegaHomogeneous (LocalStage.ofSeq L' (morleySeed φ)) (a ∘ ⇑g)

/-- **The seed homogeneity residual discharges the seed Ω-residual**: a homogeneous extraction
yields, for every target order `J`, the subsequence context bundle — the context is the
canonical one over `a ∘ g` (as in `exists_localEMContext_subseq`), and its
`OmegaCompleteForColim` comes from the reduction theorem
`omegaCompleteForColim_of_omegaHomogeneous`. -/
theorem morleySeedOmegaExtraction_of_homogeneousExtraction {L' : Language.{0, 0}}
    [Countable (Σ n, L'.Functions n)] [Countable (Σ n, L'.Relations n)]
    (h : MorleySeedOmegaHomogeneousExtraction L') : MorleySeedOmegaExtraction L' := by
  intro φ M instM instNe a J instJ hSize hφreal hPair hTail
  let : (localColim (LocalStage.ofSeq L' (morleySeed φ))).Structure M :=
    localColimStructure (LocalStage.ofSeq L' (morleySeed φ))
  obtain ⟨g, hind, hhom⟩ := h φ M a hSize hφreal hPair hTail
  refine ⟨g, ⟨a ∘ ⇑g, ΓEMlocal (LocalStage.ofSeq L' (morleySeed φ)), hind,
    locDeEqAtom_mem_ΓEMlocal J (LocalStage.ofSeq L' (morleySeed φ)),
    locDeRelAtom_mem_ΓEMlocal J (LocalStage.ofSeq L' (morleySeed φ))⟩, rfl, rfl, ?_⟩
  exact LocalEMContext.omegaCompleteForColim_of_omegaHomogeneous
    (LocalStage.ofSeq L' (morleySeed φ)) J _ hhom

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Methods.SchemaOmegaWitness
section _Consolidated_003

/-!
# Layer 7a: the schema-template Ω-witness bridge

The first, abstract chunk of the schema-level completion pivot (Layer 7). It connects a
**template-level** witness property — `TailTemplateOmegaWitnessed`, the `⋁`/`⋀` witnessing of
`tailTemplateOfSeq a` on the exact de-substituted formulas the source-side normal form uses —
to `LocalEMContext.OmegaCompleteForColim`, the hard input of the local-EM realization
`tailTemplateRealizable_of_localEMContext`.

The route deliberately goes **through the existing `LocalEMOmegaHomogeneous` normal form**,
not directly to `OmegaCompleteForColim`: `omegaCompleteForColim_of_omegaHomogeneous` already
converts `LocalEMOmegaHomogeneous` into `OmegaCompleteForColim`, so all this file must supply
is `TailTemplateOmegaWitnessed → LocalEMOmegaHomogeneous`, shuttled across the tail-template
truth collapse (`IsLomega1omegaIndiscernibleOnTail.tailTemplateOfSeq_truth_iff`): template
truth of a `canonDeForm` ⇔ its eventual truth on the consecutive deep tuples `k ↦ a (d+k)`.

No enumeration, Zorn, or term model appears here — this is the interface milestone that fixes
the shape the ω-stage completion (Layer 7b) must produce.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open Filter

variable {s₀ : LocalStage} {M : Type} [(localColim s₀).Structure M]

/-- **The schema-template Ω-witness property.** For the schema template `tailTemplateOfSeq a`,
over the canonical de-substituted formulas of colimit-family connectives: a disjunction's
template truth yields one component's template truth, and joint component template truth yields
the conjunction's. This is the countable, `J`-free witnessing the ω-stage Henkin completion
will establish; here it is the input to the normal-form bridge. -/
structure TailTemplateOmegaWitnessed (s₀ : LocalStage) {M : Type}
    [(localColim s₀).Structure M] (a : ℕ → M) : Prop where
  /-- A family disjunction's `canonDeForm` template-true ⟹ some component's is. -/
  iSup_witnessed : ∀ {m : ℕ} (φs : ℕ → (localColim s₀).BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈
      ΓlocalColim s₀ →
    ∀ {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)),
    (tailTemplateOfSeq (L := localColim s₀) a).truth
        (canonDeForm (localColim s₀) (BoundedFormulaω.iSup φs) g) →
    ∃ i, (tailTemplateOfSeq (L := localColim s₀) a).truth
        (canonDeForm (localColim s₀) (φs i) g)
  /-- All components' `canonDeForm` template-true ⟹ the family conjunction's is. -/
  iInf_witnessed : ∀ {m : ℕ} (φs : ℕ → (localColim s₀).BoundedFormulaω Empty m),
    (⟨m, BoundedFormulaω.iInf φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈
      ΓlocalColim s₀ →
    ∀ {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)),
    (∀ i, (tailTemplateOfSeq (L := localColim s₀) a).truth
        (canonDeForm (localColim s₀) (φs i) g)) →
    (tailTemplateOfSeq (L := localColim s₀) a).truth
        (canonDeForm (localColim s₀) (BoundedFormulaω.iInf φs) g)

/-- A canonical deForm of a colimit-family member lands in `ΓEMlocal` (its `canonDeForms`
component). -/
theorem canonDeForm_mem_ΓEMlocal {m : ℕ} {φ : (localColim s₀).BoundedFormulaω Empty m}
    (hφ : (⟨m, φ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀)
    {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)) :
    (⟨p, canonDeForm (localColim s₀) φ g⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈
      ΓEMlocal s₀ :=
  Set.mem_union_right _ (canonDeForm_mem_canonDeForms (localColim s₀) hφ g)

/-- **The tail-template truth collapse** (on the family `ΓEMlocal`): template truth of a member
formula is exactly its eventual truth on the consecutive deep tuples `k ↦ a (d+k)`. Forward is
"consecutive tuples are strictly-monotone deep tuples"; backward is the tail indiscernibility
(all sufficiently deep strict-mono tuples agree). -/
theorem tailTemplate_truth_iff_eventually {a : ℕ → M}
    (hTail : IsLomega1omegaIndiscernibleOnTail (L := localColim s₀) a (ΓEMlocal s₀))
    {p : ℕ} {ψ : (localColim s₀).BoundedFormulaω Empty p}
    (hψ : (⟨p, ψ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀) :
    (tailTemplateOfSeq (L := localColim s₀) a).truth ψ ↔
      ∀ᶠ d in atTop, ψ.Realize (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ))) := by
  obtain ⟨N, hN⟩ := hTail.tailTemplateOfSeq_truth_iff hψ
  have hsm : ∀ d : ℕ, StrictMono (fun k : Fin p => d + (k : ℕ)) :=
    fun d _ _ hij => Nat.add_lt_add_left hij d
  constructor
  · intro htruth
    refine eventually_atTop.mpr ⟨N, fun d hd => ?_⟩
    exact (hN (fun k => d + (k : ℕ)) (hsm d)
      (fun k => le_trans hd (Nat.le_add_right d (k : ℕ)))).mp htruth
  · intro hev
    obtain ⟨N', hN'⟩ := eventually_atTop.mp hev
    exact (hN (fun k => max N N' + (k : ℕ)) (hsm _)
      (fun k => le_trans (le_max_left N N') (Nat.le_add_right _ (k : ℕ)))).mpr
      (hN' (max N N') (le_max_right N N'))

/-- **The normal-form bridge**: the schema-template Ω-witness property, plus tail
indiscernibility of `a` on `ΓEMlocal`, implies the source-side normal form
`LocalEMOmegaHomogeneous`. Each clause is shuttled across the truth collapse: eventual
consecutive truth of the disjunction's deForm ⇒ its template truth ⇒ (witnessed) a component's
template truth ⇒ its eventual consecutive truth. `canonDeForm` distributes over the connectives
definitionally, so `realize_iSup`/`realize_iInf` move between the connective and its
components. -/
theorem TailTemplateOmegaWitnessed.to_localEMOmegaHomogeneous {a : ℕ → M}
    (hTail : IsLomega1omegaIndiscernibleOnTail (L := localColim s₀) a (ΓEMlocal s₀))
    (h : TailTemplateOmegaWitnessed s₀ a) : LocalEMOmegaHomogeneous s₀ a := by
  refine ⟨?_, ?_⟩
  · intro m φs hmem p g hev
    have hev2 : ∀ᶠ d in atTop, (canonDeForm (localColim s₀) (BoundedFormulaω.iSup φs) g).Realize
        (Empty.elim : Empty → M) (fun k : Fin p => a (d + (k : ℕ))) := by
      refine hev.mono fun d hd => ?_
      rw [show canonDeForm (localColim s₀) (BoundedFormulaω.iSup φs) g
          = BoundedFormulaω.iSup (fun i => canonDeForm (localColim s₀) (φs i) g) from rfl,
        BoundedFormulaω.realize_iSup]
      exact hd
    obtain ⟨i, htruthi⟩ := h.iSup_witnessed φs hmem g
      ((tailTemplate_truth_iff_eventually hTail (canonDeForm_mem_ΓEMlocal hmem g)).mpr hev2)
    exact ⟨i, (tailTemplate_truth_iff_eventually hTail
      (canonDeForm_mem_ΓEMlocal (iSup_component_mem_ΓlocalColim s₀ hmem i) g)).mp htruthi⟩
  · intro m φs hmem p g hev
    have htruthi : ∀ i, (tailTemplateOfSeq (L := localColim s₀) a).truth
        (canonDeForm (localColim s₀) (φs i) g) := fun i =>
      (tailTemplate_truth_iff_eventually hTail
        (canonDeForm_mem_ΓEMlocal (iInf_component_mem_ΓlocalColim s₀ hmem i) g)).mpr (hev i)
    have hevInf := (tailTemplate_truth_iff_eventually hTail (canonDeForm_mem_ΓEMlocal hmem g)).mp
      (h.iInf_witnessed φs hmem g htruthi)
    refine hevInf.mono fun d hd => ?_
    rw [show canonDeForm (localColim s₀) (BoundedFormulaω.iInf φs) g
        = BoundedFormulaω.iInf (fun i => canonDeForm (localColim s₀) (φs i) g) from rfl,
      BoundedFormulaω.realize_iInf] at hd
    exact hd

/-- **The packaged corollary** (the milestone): the schema-template Ω-witness property + tail
indiscernibility deliver `OmegaCompleteForColim` for any `LocalEMContext` whose sequence is the
schema sequence, by composing the normal-form bridge with the existing reduction theorem. This
is exactly the hard input `tailTemplateRealizable_of_localEMContext` consumes. -/
theorem TailTemplateOmegaWitnessed.omegaCompleteForColim {J : Type} [LinearOrder J] {a : ℕ → M}
    (hTail : IsLomega1omegaIndiscernibleOnTail (L := localColim s₀) a (ΓEMlocal s₀))
    (h : TailTemplateOmegaWitnessed s₀ a) (ctx : LocalEMContext (localColim s₀) J (M := M))
    (hctxa : ctx.a = a) : LocalEMContext.OmegaCompleteForColim s₀ J ctx := by
  subst hctxa
  exact LocalEMContext.omegaCompleteForColim_of_omegaHomogeneous s₀ J ctx
    (h.to_localEMOmegaHomogeneous hTail)

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Methods.SchemaCompletion
section _Consolidated_004

/-!
# Layer 7b, checkpoint 1: the countable schema sentence universe

The ω-stage Henkin/template completion (Layer 7) is carried out at the **schema level**, over
the canonical countable index `J := ℕ` (the indiscernible-sequence positions `d₀, d₁, …`), where
the sentence set the completion ranges over is genuinely countable — unlike the uncountable
`L'[[J]]`-constant instances for arbitrary `J` that defeated the Layer-6c Zorn maximal.

This file fixes the **schema sentence universe**: the set of `(localColim s₀)[[ℕ]]`-sentences the
enumeration in checkpoint 3 will decide. A crucial simplification, established in
`SchemaOmegaWitness`, drives the shape: the target witness property
`TailTemplateOmegaWitnessed`/`OmegaCompleteForColim` has **only `iSup`/`iInf` clauses, no
existential** (the local-EM de-substituted formulas are already Skolemized). Since `ΓlocalColim`
— hence `ΓEMlocal` — is closed under `iSup`/`iInf` components
(`iSup_component_mem_ΓlocalColim`), every disjunct a completion might choose as a witness is
**already** a member of the seed family. So the universe is exactly the `templateSentence`
instantiations of the `ΓEMlocal` members at `ℕ`-tuples:

* the seed family `ΓEMlocal s₀` is **countable** (`ΓEMlocal_countable`);
* for each member `⟨m, φ⟩`, the increasing `ℕ`-tuples `t : Fin m ↪o ℕ` form a **countable** type
  (they inject into `Fin m → ℕ`);
* `templateSentence φ t` is the `L[[ℕ]]`-sentence "`φ` holds on `d_{t 0}, …, d_{t (m-1)}`".

`schemaSentenceUniverse_countable` is the checkpoint-1 payoff (the completion's decision list is
enumerable); `schemaSentenceUniverse_nonempty` supplies the base point the enumeration needs.
No completion, Zorn, term model, or `realizeWith` bridge appears here — this checkpoint only
pins the countable substrate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open Cardinal

variable {s₀ : LocalStage}

/-- Increasing `ℕ`-tuples of any fixed length are countable: the coercion to `Fin m → ℕ` is
injective, and `Fin m → ℕ` is countable. -/
instance instCountableFinOrderEmbNat (m : ℕ) : Countable (Fin m ↪o ℕ) :=
  (DFunLike.coe_injective (F := Fin m ↪o ℕ) (α := Fin m) (β := fun _ => ℕ)).countable

/-- **The schema sentence universe.** Over the base language `(localColim s₀)[[ℕ]]` (`ℕ` the
canonical indiscernible-sequence positions), the set of `templateSentence φ t` — "`φ` holds on
the constants `d_{t 0}, …, d_{t (m-1)}`" — as `⟨m, φ⟩` ranges over the colimit atom/connective
family `ΓEMlocal s₀` and `t` over the increasing `ℕ`-tuples of length `m`. This is the countable
decision list of the ω-stage completion; its `iSup`/`iInf` witnesses stay inside it because
`ΓEMlocal ⊇ ΓlocalColim` is component-closed. -/
def schemaSentenceUniverse (s₀ : LocalStage) : Set ((localColim s₀)[[ℕ]].Sentenceω) :=
  ⋃ (mφ ∈ ΓEMlocal s₀), Set.range fun t : Fin mφ.1 ↪o ℕ =>
    Lomega1omegaTemplate.templateSentence mφ.2 t

/-- **Checkpoint 1.** The schema sentence universe is countable — a countable union (over the
countable seed family `ΓEMlocal s₀`) of ranges of maps out of the countable tuple types. This is
what makes the ω-enumeration of the completion possible. -/
theorem schemaSentenceUniverse_countable : (schemaSentenceUniverse s₀).Countable :=
  (ΓEMlocal_countable s₀).biUnion fun _ _ => Set.countable_range _

/-- A canonical length-`m` increasing `ℕ`-tuple: the inclusion `Fin m ↪ ℕ` by value, which is
strictly monotone. Used to base-point the schema universe. -/
def stdTuple (m : ℕ) : Fin m ↪o ℕ :=
  OrderEmbedding.ofStrictMono (fun i => (i : ℕ)) fun _ _ h => h

/-- The schema sentence universe is nonempty: the seed family is nonempty
(`ΓEMlocal_nonempty`) and every arity admits the standard tuple, so the corresponding
`templateSentence` is a member. Supplies the base point the enumeration in checkpoint 3 needs. -/
theorem schemaSentenceUniverse_nonempty : (schemaSentenceUniverse s₀).Nonempty := by
  obtain ⟨mφ, hmφ⟩ := ΓEMlocal_nonempty s₀
  exact ⟨Lomega1omegaTemplate.templateSentence mφ.2 (stdTuple mφ.1),
    Set.mem_biUnion hmφ ⟨stdTuple mφ.1, rfl⟩⟩

/-! ## Checkpoint 2, step 1: the template-realization bridge

Connects MarkerStage's `realizeWith` (over the double Henkin expansion `((L''[[J]])[[ℕ]])`) to the
`templateSentence` semantics: the schema sentence `templateSentence ψ t`, lifted into the Marker
language along the Henkin inclusion, is `realizeWith`-true under a skeleton interpretation `σ`
exactly when `ψ` holds on the `σ`-images `i ↦ σ (t i)` of its constants. The Henkin layer is inert
(no Henkin constants occur). This is the semantic content the base certification (step 3) and the
seed agreement (7c) both consume. Stated generically in `L''`/`J`, so the two `constantsOn`
instances of `realizeWith` stay unambiguous (as at its definition site). -/

section TemplateBridge

variable {L'' : Language.{0, 0}} {J : Type} [LinearOrder J] {M : Type} [L''.Structure M]

/-- **The template-realization bridge.** `templateSentence ψ t` (over `L''[[J]]`), lifted into the
Marker double expansion `((L''[[J]])[[ℕ]])` along the Henkin inclusion, realizes under a skeleton
interpretation `σ : J → M` and any Henkin interpretation `h : ℕ → M` iff `ψ` holds on the tuple
`i ↦ σ (t i)`. Composes `sentenceRealize_iff_realizeWith`, `realize_mapLanguage` (the Henkin
inclusion is an expansion, `withConstants_expansion`),
and the existing `realize_templateSentence`. -/
theorem realizeWith_templateSentence (σ : J → M) (h : ℕ → M)
    {n : ℕ} (ψ : L''.BoundedFormulaω Empty n) (t : Fin n ↪o J) :
    realizeWith σ h
        ((Lomega1omegaTemplate.templateSentence ψ t).mapLanguage
          ((L''[[J]]).lhomWithConstants ℕ))
        (Empty.elim : Empty → M) Fin.elim0
      ↔ ψ.Realize (Empty.elim : Empty → M) (fun i => σ (t i)) := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  let : (constantsOn ℕ).Structure M := constantsOn.structure h
  rw [← sentenceRealize_iff_realizeWith]
  show Sentenceω.Realize _ M ↔ _
  rw [Sentenceω.realize_def]
  rw [BoundedFormulaω.realize_mapLanguage ((L''[[J]]).lhomWithConstants ℕ)
    (Lomega1omegaTemplate.templateSentence ψ t)]
  exact realize_templateSentence σ ψ t

end TemplateBridge

/-! ## Checkpoint 2: the empty base is Marker-consistent

The ω-stage completion (checkpoint 3) starts from the empty theory and decides every schema
sentence's sign via the already-proved `MarkerHenkinConsistent.extension` (which internally
homogenizes through `markerStage_homogeneous`). Since `schemaSentenceUniverse` is a *decision
list* — its canonical atoms include both true and false instances (e.g. `x₀ = x₁`) — the base is
NOT "all universe sentences are true"; it is the trivially-realizable empty fragment. The Morley
seed `{φ, x₀ ≠ x₁}` needs no explicit seeding: `extension` is forced to pick `φ` (its negation is
incompatible with `M ⊨ φ`) and distinctness (its negation is incompatible with the strictly
increasing skeleton interpretations). -/

section EmptyBase

variable {L'' : Language.{0, 0}} {J : Type} [LinearOrder J]
  {M : Type} [L''.Structure M] [LinearOrder M] [WellFoundedLT M]

/-- **Checkpoint 2.** The empty fragment is `MarkerHenkinConsistent M` for any source `M` of size
`≥ ℶ_ω₁`: at every level `β < ω₁` the body is the trivial certificate over the `(ℶ_β)⁺`-suborder
`e` supplied by `markerStage_homogeneous` at empty arity, with no members to realize. This is the
starting point the ω-stage `extension`/`iSup_choice` chain builds on. -/
theorem markerHenkinConsistent_empty
    (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M) :
    MarkerHenkinConsistent M (∅ : Finset (((L''[[J]])[[ℕ]]).Sentenceω)) := by
  have : Nonempty M := Cardinal.mk_ne_zero_iff.mp
    (((lt_of_lt_of_le Cardinal.aleph0_pos (Cardinal.aleph0_le_beth _)).trans_le hM).ne')
  refine ⟨∅, ∅, fun τ hτ => by simp at hτ, fun τ hτ => by simp at hτ, fun β hβ => ?_⟩
  obtain ⟨_, _, _, _, _, e, _⟩ :=
    markerStage_homogeneous (L' := L'') M hM β hβ (J := J)
      (m := 0) (ar := Fin.elim0) (fun p => p.elim0) (fun p => p.elim0)
  exact ⟨β, le_refl β, hβ, e, fun σ _ _ => ⟨fun _ => Classical.arbitrary M, fun τ hτ =>
      by simp only [Finset.coe_empty, Set.mem_empty_iff_false] at hτ⟩⟩

end EmptyBase

/-! ## Checkpoint 3a: the lifted universe and its `FSentence` membership

The ω-stage completion runs over `((localColim s₀)[[ℕ]])[[ℕ]]` (`FSentence`), so the universe must
be lifted along the same Henkin inclusion as the bridge. Two `functionsIn`-under-`mapLanguage`
facts (absent from the existing `relabel`/`subst`/`openBounds` API) drive the constant-support
computation: lifting sends every function symbol to its `Sum.inl` image, so it produces **no**
Henkin constants and preserves the skeleton-constant support. A lifted `templateSentence ψ t` then
has finite constant support `image t` (and empty Henkin support) — regardless of how many base
function symbols the (possibly `iSup`-branching) `ψ` uses, because `HasFiniteConstSupport` bounds
only the *constant* symbols, never all of `functionsIn`. -/

section FunctionsInMapLanguage

variable {L L' : Language.{0, 0}} (g : L →ᴸ L')

end FunctionsInMapLanguage

section HenkinLiftSupport

variable {L'' : Language.{0, 0}} {J : Type}

/-- The Henkin inclusion `(L''[[J]]) →ᴸ ((L''[[J]])[[ℕ]])` sends every function symbol to its
`Sum.inl` image; hence a lifted formula has **no** Henkin constants. -/
theorem henkinConstsIn_mapLanguage {α : Type} {n : ℕ} (τ : (L''[[J]]).BoundedFormulaω α n) :
    henkinConstsIn (L'' := L'') (τ.mapLanguage ((L''[[J]]).lhomWithConstants ℕ)) = ∅ := by
  ext m
  simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
    BoundedFormulaω.functionsIn_mapLanguage, Set.mem_image, Set.mem_empty_iff_false, iff_false,
    not_exists, not_and]
  rintro ⟨k, f⟩ _ heq
  -- `rw [Sigma.mk.injEq]` / `rw [heq_eq_eq]` no longer fire: the sigma payload spells the symbol
  -- at its whnf'd sum type, so the equation is not type-correct at `implicit` transparency.
  obtain ⟨rfl, heq2⟩ := Sigma.mk.inj_iff.mp heq
  have heq3 : ((L''[[J]]).lhomWithConstants ℕ).onFunction f = Sum.inr m := eq_of_heq heq2
  simp only [lhomWithConstants_onFunction, reduceCtorEq] at heq3

/-- The Henkin inclusion preserves the skeleton (`J`) constant support: the expansion `J`-constants
of a lifted formula are exactly the `J`-constants of the original. -/
theorem expJConstsIn_mapLanguage {α : Type} {n : ℕ} (τ : (L''[[J]]).BoundedFormulaω α n) :
    expJConstsIn (L'' := L'') (τ.mapLanguage ((L''[[J]]).lhomWithConstants ℕ)) =
      sentenceJConsts (L' := L'') (J := J) τ := by
  ext j
  simp only [expJConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
    BoundedFormulaω.functionsIn_mapLanguage, Set.mem_image]
  constructor
  · rintro ⟨⟨k, f⟩, hf, heq⟩
    obtain ⟨rfl, heq2⟩ := Sigma.mk.inj_iff.mp heq
    have heq3 : ((L''[[J]]).lhomWithConstants ℕ).onFunction f = Sum.inl (Sum.inr j) :=
      eq_of_heq heq2
    have hf2 : f = Sum.inr j := Sum.inl_injective heq3
    exact hf2 ▸ hf
  · intro hj
    exact ⟨⟨0, Sum.inr j⟩, hj, rfl⟩

end HenkinLiftSupport

section TemplateSupport

variable {L'' : Language.{0, 0}} {J : Type} [LinearOrder J]

/-- The only `J`-constants of a `templateSentence ψ t` are the tuple's constants: substitution
introduces exactly `{t 0, …, t (n-1)}` and the `mapLanguage`d body contributes only base
(`Sum.inl`) symbols. -/
theorem sentenceJConsts_templateSentence {n : ℕ} (ψ : L''.BoundedFormulaω Empty n)
    (t : Fin n ↪o J) :
    sentenceJConsts (L' := L'') (J := J) (Lomega1omegaTemplate.templateSentence ψ t)
      ⊆ Set.range (⇑t) := by
  intro j hj
  simp only [sentenceJConsts, Set.mem_ofPred_eq, Lomega1omegaTemplate.templateSentence] at hj
  have hsub := BoundedFormulaω.functionsIn_subst
    (fun i => Term.func (Sum.inr (t i) : (L''[[J]]).Functions 0) Fin.elim0)
    ((ψ.mapLanguage (L''.lhomWithConstants J)).openBounds) hj
  rw [BoundedFormulaω.functionsIn_openBounds] at hsub
  rcases hsub with hbody | hconst
  · rw [BoundedFormulaω.functionsIn_mapLanguage] at hbody
    obtain ⟨⟨k, f⟩, -, heq⟩ := hbody
    obtain ⟨rfl, heq2⟩ := Sigma.mk.inj_iff.mp heq
    have heq3 : (L''.lhomWithConstants J).onFunction f = Sum.inr j := eq_of_heq heq2
    exact absurd heq3 (by simp only [lhomWithConstants_onFunction, reduceCtorEq, not_false_eq_true])
  · simp only [Set.mem_iUnion, Term.functionsIn, Set.iUnion_of_empty,
      Set.mem_insert_iff, Set.mem_empty_iff_false, or_false] at hconst
    obtain ⟨i, hi⟩ := hconst
    obtain ⟨-, hi2⟩ := Sigma.mk.inj_iff.mp hi
    have hi3 : (Sum.inr j : (L''[[J]]).Functions 0) = Sum.inr (t i) := eq_of_heq hi2
    exact ⟨i, (Sum.inr_injective hi3).symm⟩

/-- **Every lifted `templateSentence` is an `FSentence`.** Its expansion `J`-support is the finite
tuple image `image t`, and its Henkin support is empty. -/
theorem hasFiniteConstSupport_mapLanguage_templateSentence {n : ℕ}
    (ψ : L''.BoundedFormulaω Empty n) (t : Fin n ↪o J) :
    HasFiniteConstSupport (L'' := L'')
      ((Lomega1omegaTemplate.templateSentence ψ t).mapLanguage
        ((L''[[J]]).lhomWithConstants ℕ)) := by
  refine ⟨Finset.image (⇑t) Finset.univ, ∅, ?_, ?_⟩
  · rw [expJConstsIn_mapLanguage]
    intro j hj
    obtain ⟨i, hi⟩ := sentenceJConsts_templateSentence ψ t hj
    exact Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨i, Finset.mem_univ i, hi⟩)
  · rw [henkinConstsIn_mapLanguage]; exact Set.empty_subset _

end TemplateSupport

section LiftedUniverse

variable {s₀ : LocalStage}

/-- **The lifted schema universe**, as a set of `FSentence`s over the Marker language
`((localColim s₀)[[ℕ]])[[ℕ]]`: each schema sentence `templateSentence ψ t` (`⟨m, ψ⟩ ∈ ΓEMlocal`),
lifted along the Henkin inclusion and packaged with its finite-support proof. This is the
enumeration domain the ω-stage completion (checkpoint 3b) decides. -/
def schemaFSentenceUniverse (s₀ : LocalStage) :
    Set (FSentence (L'' := localColim s₀) (J := ℕ)) :=
  ⋃ (mφ ∈ ΓEMlocal s₀), Set.range fun t : Fin mφ.1 ↪o ℕ =>
    (⟨(Lomega1omegaTemplate.templateSentence mφ.2 t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ),
      hasFiniteConstSupport_mapLanguage_templateSentence mφ.2 t⟩ :
      FSentence (L'' := localColim s₀) (J := ℕ))

/-- **Checkpoint 3a.** The lifted schema `FSentence` universe is countable — the enumeration the
completion needs exists. -/
theorem schemaFSentenceUniverse_countable : (schemaFSentenceUniverse s₀).Countable :=
  (ΓEMlocal_countable s₀).biUnion fun _ _ => Set.countable_range _

/-- The lifted schema `FSentence` universe is nonempty (base point for the enumeration). -/
theorem schemaFSentenceUniverse_nonempty : (schemaFSentenceUniverse s₀).Nonempty := by
  obtain ⟨mφ, hmφ⟩ := ΓEMlocal_nonempty s₀
  exact ⟨_, Set.mem_biUnion hmφ ⟨stdTuple mφ.1, rfl⟩⟩

end LiftedUniverse

/-! ## Checkpoint 3b: the ω-stage completion (subtype recursion)

A constructive Henkin enumeration over `ρ : ℕ → FSentence`. Each `stageStep` decides `ρ n` via
`extension` (branching on decidable consistency of the positive insert — `extension`'s `∨` is a
`Prop` and cannot eliminate into the `Subtype`), and, opportunistically and locally, adjoins the
connective witness of the decided sign: a positive `iSup` gets a disjunct via `iSup_choice`, a
negative `iInf` gets a refuted conjunct via `neg_iInf_choice`. The step carries the balanced
disjunction `(positive ∧ iSup-witnessed) ∨ (negative ∧ neg-iInf-witnessed)`, so the per-stage
facts 3c consumes are projections — no global classifier, no "φ ∉ F" discharge. The negative
witness is NOT recoverable from finite consistency after the theory is formed (a finite
fragment's body can falsify a component the fragment does not mention, so the failing component
drifts with the body); it must be pinned here, at decision time. -/

section Completion

variable {s₀ : LocalStage} {M : Type} [(localColim s₀).Structure M] [LinearOrder M]
  [WellFoundedLT M] (ρ : ℕ → FSentence (L'' := localColim s₀) (J := ℕ))

/-- **The stage step.** Given a consistent finite stage `Fp`, decide `ρ n` and (locally) witness
the decided sign's connective: a positive `iSup` gets a disjunct, a negative `iInf` a refuted
conjunct. Returns the next stage with consistency, monotonicity, and the balanced decision record
`(positive ∧ iSup-witnessed) ∨ (negative ∧ neg-iInf-witnessed)`. -/
noncomputable def stageStep
    (Fp : {F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) // MarkerHenkinConsistent M F})
    (n : ℕ) :
    {G : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) //
      MarkerHenkinConsistent M G ∧ Fp.1 ⊆ G ∧
      (((ρ n).1 ∈ G ∧ ∀ φs, (ρ n).1 = BoundedFormulaω.iSup φs → ∃ k, φs k ∈ G) ∨
        ((ρ n).1.not ∈ G ∧
          ∀ φs, (ρ n).1 = BoundedFormulaω.iInf φs → ∃ k, (φs k).not ∈ G))} := by
  classical
  by_cases hpos : MarkerHenkinConsistent M (insert (ρ n).1 Fp.1)
  · by_cases hSup : ∃ φs, (ρ n).1 = BoundedFormulaω.iSup φs
    · have hφs : (ρ n).1 = BoundedFormulaω.iSup (Classical.choose hSup) :=
        Classical.choose_spec hSup
      have hmem : BoundedFormulaω.iSup (Classical.choose hSup) ∈ insert (ρ n).1 Fp.1 :=
        hφs ▸ Finset.mem_insert_self _ _
      have hk := Classical.choose_spec (MarkerHenkinConsistent.iSup_choice hpos hmem)
      set k := Classical.choose (MarkerHenkinConsistent.iSup_choice hpos hmem)
      refine ⟨insert (Classical.choose hSup k) (insert (ρ n).1 Fp.1), hk,
        (Finset.subset_insert _ _).trans (Finset.subset_insert _ _),
        Or.inl ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), fun φs' hφs' => ?_⟩⟩
      have hφeq : Classical.choose hSup = φs' := by
        have h := hφs.symm.trans hφs'
        rwa [BoundedFormulaInf.iSup.injEq] at h
      exact ⟨k, by rw [← congrFun hφeq k]; exact Finset.mem_insert_self _ _⟩
    · refine ⟨insert (ρ n).1 Fp.1, hpos, Finset.subset_insert _ _,
        Or.inl ⟨Finset.mem_insert_self _ _, fun φs' hφs' => ?_⟩⟩
      exact absurd ⟨φs', hφs'⟩ hSup
  · have hneg := (MarkerHenkinConsistent.extension Fp.2 (ρ n).1 (ρ n).2).resolve_left hpos
    by_cases hInf : ∃ φs, (ρ n).1 = BoundedFormulaω.iInf φs
    · have hφs : (ρ n).1 = BoundedFormulaω.iInf (Classical.choose hInf) :=
        Classical.choose_spec hInf
      have hmem : (BoundedFormulaω.iInf (Classical.choose hInf)).not ∈
          insert (ρ n).1.not Fp.1 := by
        rw [← hφs]; exact Finset.mem_insert_self _ _
      have hk := Classical.choose_spec (MarkerHenkinConsistent.neg_iInf_choice hneg hmem)
      set k := Classical.choose (MarkerHenkinConsistent.neg_iInf_choice hneg hmem)
      refine ⟨insert (Classical.choose hInf k).not (insert (ρ n).1.not Fp.1), hk,
        (Finset.subset_insert _ _).trans (Finset.subset_insert _ _),
        Or.inr ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), fun φs' hφs' => ?_⟩⟩
      have hφeq : Classical.choose hInf = φs' := by
        have h := hφs.symm.trans hφs'
        rwa [BoundedFormulaInf.iInf.injEq] at h
      exact ⟨k, by rw [← congrFun hφeq k]; exact Finset.mem_insert_self _ _⟩
    · refine ⟨insert (ρ n).1.not Fp.1, hneg, Finset.subset_insert _ _,
        Or.inr ⟨Finset.mem_insert_self _ _, fun φs' hφs' => ?_⟩⟩
      exact absurd ⟨φs', hφs'⟩ hInf

/-- **The completion stages.** `T 0 = ∅`; `T (n+1)` is the `stageStep` of `T n`. -/
noncomputable def schemaCompletionStage
    (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M) :
    ℕ → {F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) // MarkerHenkinConsistent M F}
  | 0 => ⟨∅, markerHenkinConsistent_empty hM⟩
  | n + 1 =>
    ⟨(stageStep ρ (schemaCompletionStage hM n) n).1,
      (stageStep ρ (schemaCompletionStage hM n) n).2.1⟩

omit [WellFoundedLT M] in
/-- **`C0` at the consistency level**: a `MarkerHenkinConsistent` fragment contains no sentence
together with its negation (a body at some level realizes both, contradicting `realizeWith_not`). -/
theorem markerHenkinConsistent_not_mem_and_not_mem
    {F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    (τ : ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) : ¬(τ ∈ F ∧ τ.not ∈ F) := by
  rintro ⟨h1, h2⟩
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  obtain ⟨α, -, -, e, hsat⟩ := hcof 0 (Ordinal.omega_pos 1)
  obtain ⟨σ, hmono, hrange⟩ := exists_strictMonoOn_interp e S
  obtain ⟨hval, hh⟩ := hsat σ hmono hrange
  exact (realizeWith_not σ hval τ _ _).mp
    (hh τ.not (Finset.mem_coe.mpr h2)) (hh τ (Finset.mem_coe.mpr h1))

variable (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M)

/-- Each stage is `MarkerHenkinConsistent` (built into the subtype). -/
theorem schemaCompletionStage_consistent (n : ℕ) :
    MarkerHenkinConsistent M (schemaCompletionStage ρ hM n).1 :=
  (schemaCompletionStage ρ hM n).2

/-- One-step monotonicity: a stage is contained in its successor. -/
theorem schemaCompletionStage_subset_succ (n : ℕ) :
    (schemaCompletionStage ρ hM n).1 ⊆ (schemaCompletionStage ρ hM (n + 1)).1 :=
  (stageStep ρ (schemaCompletionStage ρ hM n) n).2.2.1

/-- Monotonicity of the completion chain. -/
theorem schemaCompletionStage_mono {m n : ℕ} (h : m ≤ n) :
    (schemaCompletionStage ρ hM m).1 ⊆ (schemaCompletionStage ρ hM n).1 := by
  induction n with
  | zero => rw [Nat.le_zero.mp h]
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le h) with h' | rfl
    · exact (ih (Nat.lt_succ_iff.mp h')).trans (schemaCompletionStage_subset_succ ρ hM n)
    · exact subset_rfl

/-- **Stage `n` decides `ρ n`**: after stage `n+1`, either `(ρ n).1` or its negation is present. -/
theorem schemaCompletionStage_decides (n : ℕ) :
    (ρ n).1 ∈ (schemaCompletionStage ρ hM (n + 1)).1 ∨
      (ρ n).1.not ∈ (schemaCompletionStage ρ hM (n + 1)).1 := by
  rcases (stageStep ρ (schemaCompletionStage ρ hM n) n).2.2.2 with ⟨hmem, -⟩ | ⟨hneg, -⟩
  · exact Or.inl hmem
  · exact Or.inr hneg

/-- **Stage `n` witnesses a positive `iSup`**: if `(ρ n).1` is `iSup φs` and lands positively in
stage `n+1`, some component `φs k` is present too. -/
theorem schemaCompletionStage_witness (n : ℕ) {φs : ℕ → ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω}
    (hiSup : (ρ n).1 = BoundedFormulaω.iSup φs)
    (hpos : (ρ n).1 ∈ (schemaCompletionStage ρ hM (n + 1)).1) :
    ∃ k, φs k ∈ (schemaCompletionStage ρ hM (n + 1)).1 := by
  rcases (stageStep ρ (schemaCompletionStage ρ hM n) n).2.2.2 with ⟨-, hwit⟩ | ⟨hneg, -⟩
  · exact hwit φs hiSup
  · exact absurd ⟨hpos, hneg⟩
      (markerHenkinConsistent_not_mem_and_not_mem
        (schemaCompletionStage_consistent ρ hM (n + 1)) (ρ n).1)

/-- **Stage `n` witnesses a negative `iInf`**: if `(ρ n).1` is `iInf φs` and its negation lands in
stage `n+1`, some refuted component `(φs k).not` is present too. The mirror of
`schemaCompletionStage_witness`, projecting the negative half of the balanced decision record. -/
theorem schemaCompletionStage_neg_iInf_witness (n : ℕ)
    {φs : ℕ → ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω}
    (hiInf : (ρ n).1 = BoundedFormulaω.iInf φs)
    (hneg : (ρ n).1.not ∈ (schemaCompletionStage ρ hM (n + 1)).1) :
    ∃ k, (φs k).not ∈ (schemaCompletionStage ρ hM (n + 1)).1 := by
  rcases (stageStep ρ (schemaCompletionStage ρ hM n) n).2.2.2 with ⟨hpos, -⟩ | ⟨-, hwit⟩
  · exact absurd ⟨hpos, hneg⟩
      (markerHenkinConsistent_not_mem_and_not_mem
        (schemaCompletionStage_consistent ρ hM (n + 1)) (ρ n).1)
  · exact hwit φs hiInf

end Completion

/-! ## Checkpoint 3c: the union theory

The completed theory `T = ⋃ₙ (schemaCompletionStage ρ hM n).1`, kept as a raw set of Marker
sentences. Finite-character consistency (a finite subset lands in one stage), completeness on the
universe (each `ρ n` decided at its stage), and — the `iSup`-witness closure — will bundle into
`SchemaCompletionTheorySpec`. -/

section Union

variable {s₀ : LocalStage} {M : Type} [(localColim s₀).Structure M] [LinearOrder M]
  [WellFoundedLT M]

/-- **The canonical enumeration** of the schema universe (from countable + nonempty). -/
noncomputable def schemaEnumeration (s₀ : LocalStage) :
    ℕ → FSentence (L'' := localColim s₀) (J := ℕ) :=
  ((schemaFSentenceUniverse_countable (s₀ := s₀)).exists_eq_range
    schemaFSentenceUniverse_nonempty).choose

theorem schemaEnumeration_range :
    Set.range (schemaEnumeration s₀) = schemaFSentenceUniverse s₀ :=
  (((schemaFSentenceUniverse_countable (s₀ := s₀)).exists_eq_range
    schemaFSentenceUniverse_nonempty).choose_spec).symm

variable (ρ : ℕ → FSentence (L'' := localColim s₀) (J := ℕ))
  (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M)

/-- **The completed theory** (raw set of Marker sentences), the union of the completion stages. -/
def schemaCompletionTheory : Set (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) :=
  {τ | ∃ n, τ ∈ (schemaCompletionStage ρ hM n).1}

/-- **Step 2.** A finite subset of the completed theory lands in a single stage. -/
theorem finite_subset_stage (F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω)) :
    (∀ τ ∈ F, τ ∈ schemaCompletionTheory ρ hM) →
      ∃ N, F ⊆ (schemaCompletionStage ρ hM N).1 := by
  classical
  induction F using Finset.induction with
  | empty => exact fun _ => ⟨0, Finset.empty_subset _⟩
  | @insert a s ha ih =>
    intro hF
    obtain ⟨N₂, hN₂⟩ := hF a (Finset.mem_insert_self a s)
    obtain ⟨N₁, hN₁⟩ := ih (fun τ hτ => hF τ (Finset.mem_insert_of_mem hτ))
    exact ⟨max N₁ N₂, Finset.insert_subset
      (schemaCompletionStage_mono ρ hM (le_max_right N₁ N₂) hN₂)
      (hN₁.trans (schemaCompletionStage_mono ρ hM (le_max_left N₁ N₂)))⟩

/-- **Finite-character consistency**: every finite subset of the completed theory is
`MarkerHenkinConsistent`. -/
theorem schemaCompletionTheory_finite_consistent
    (F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω))
    (hF : ∀ τ ∈ F, τ ∈ schemaCompletionTheory ρ hM) : MarkerHenkinConsistent M F :=
  (schemaCompletionStage_consistent ρ hM (finite_subset_stage ρ hM F hF).choose).mono
    (finite_subset_stage ρ hM F hF).choose_spec

/-- **Step 3 — completeness on the universe**: every schema-universe sentence is decided by the
completed theory (using `range ρ = universe`). -/
theorem schemaCompletionTheory_complete
    (hρrange : Set.range ρ = schemaFSentenceUniverse s₀)
    (τ : FSentence (L'' := localColim s₀) (J := ℕ)) (hτ : τ ∈ schemaFSentenceUniverse s₀) :
    τ.1 ∈ schemaCompletionTheory ρ hM ∨ τ.1.not ∈ schemaCompletionTheory ρ hM := by
  rw [← hρrange] at hτ
  obtain ⟨n, hn⟩ := hτ
  rcases schemaCompletionStage_decides ρ hM n with h | h
  · exact Or.inl ⟨n + 1, hn ▸ h⟩
  · exact Or.inr ⟨n + 1, hn ▸ h⟩

/-- **Step 4/5 — the restricted `iSup`-witness closure.** For a `ΓlocalColim` disjunction
`⟨m, iSup φs⟩` and any tuple `t`, if the lifted `templateSentence (iSup φs) t` is in the completed
theory (over the canonical enumeration), then some component's lifted `templateSentence (φs k) t`
is too. This is exactly the clause `TailTemplateOmegaWitnessed`/R1 consumes — no full `ΓEMlocal`
component closure, no deForm case. The lifted `templateSentence` distributes over `iSup` (`rfl`);
the sentence is a universe member (via `ΓlocalColim ⊆ ΓEMlocal`), so it is some `ρ j`, decided at
stage `j` — positively (a negative decision would put both it and its negation in a common later
stage, contradicting `markerHenkinConsistent_not_mem_and_not_mem`); `schemaCompletionStage_witness`
then supplies the component. -/
theorem schemaCompletionTheory_iSup_witness_localColim
    {m : ℕ} {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m}
    (hmem : (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓlocalColim s₀)
    (t : Fin m ↪o ℕ)
    (hT : (Lomega1omegaTemplate.templateSentence (BoundedFormulaω.iSup φs) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) :
    ∃ k, (Lomega1omegaTemplate.templateSentence (φs k) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
  have hdist : (Lomega1omegaTemplate.templateSentence (BoundedFormulaω.iSup φs) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)
      = BoundedFormulaω.iSup (fun k => (Lomega1omegaTemplate.templateSentence (φs k) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)) := rfl
  have hmemEM : (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓEMlocal s₀ := Set.mem_union_left _ (Set.mem_union_left _ (Set.mem_union_left _ hmem))
  have huniv : (⟨(Lomega1omegaTemplate.templateSentence (BoundedFormulaω.iSup φs) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ),
      hasFiniteConstSupport_mapLanguage_templateSentence (BoundedFormulaω.iSup φs) t⟩ :
      FSentence (L'' := localColim s₀) (J := ℕ)) ∈ schemaFSentenceUniverse s₀ :=
    Set.mem_biUnion hmemEM ⟨t, rfl⟩
  rw [← schemaEnumeration_range] at huniv
  obtain ⟨j, hj⟩ := huniv
  have hj1 : (schemaEnumeration s₀ j).1 =
      (Lomega1omegaTemplate.templateSentence (BoundedFormulaω.iSup φs) t).mapLanguage
        (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ) := congrArg Subtype.val hj
  have hjT : (schemaEnumeration s₀ j).1 ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
    rw [hj1]; exact hT
  rcases schemaCompletionStage_decides (schemaEnumeration s₀) hM j with hpos | hneg
  · have hiSup : (schemaEnumeration s₀ j).1 =
        BoundedFormulaω.iSup (fun k => (Lomega1omegaTemplate.templateSentence (φs k) t).mapLanguage
          (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)) := hj1.trans hdist
    obtain ⟨k, hk⟩ := schemaCompletionStage_witness (schemaEnumeration s₀) hM j hiSup hpos
    exact ⟨k, ⟨j + 1, hk⟩⟩
  · exfalso
    obtain ⟨jn, hjn⟩ := hjT
    exact markerHenkinConsistent_not_mem_and_not_mem
      (schemaCompletionStage_consistent (schemaEnumeration s₀) hM (max jn (j + 1)))
      (schemaEnumeration s₀ j).1
      ⟨schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_left jn (j + 1)) hjn,
        schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_right jn (j + 1)) hneg⟩

/-- **The `iSup`-witness closure on the universe.** For a universe member `τ` of `iSup` shape
present in the completed theory (over the canonical enumeration), some component is present too —
read off the stage that decided `τ`, as in `schemaCompletionTheory_iSup_witness_localColim` but
generic in the universe member (the canonical-deForm closure in 5b-2 instantiates it). -/
theorem schemaCompletionTheory_iSup_witness_of_universe
    (τ : FSentence (L'' := localColim s₀) (J := ℕ)) (hτ : τ ∈ schemaFSentenceUniverse s₀)
    {φs : ℕ → ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω}
    (hiSup : τ.1 = BoundedFormulaω.iSup φs)
    (hpos : τ.1 ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) :
    ∃ k, φs k ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
  rw [← schemaEnumeration_range] at hτ
  obtain ⟨j, hj⟩ := hτ
  have hj1 : (schemaEnumeration s₀ j).1 = τ.1 := congrArg Subtype.val hj
  rcases schemaCompletionStage_decides (schemaEnumeration s₀) hM j with hposstage | hnegstage
  · obtain ⟨k, hk⟩ := schemaCompletionStage_witness (schemaEnumeration s₀) hM j
      (hj1.trans hiSup) hposstage
    exact ⟨k, ⟨j + 1, hk⟩⟩
  · exfalso
    obtain ⟨jn, hjn⟩ := hpos
    exact markerHenkinConsistent_not_mem_and_not_mem
      (schemaCompletionStage_consistent (schemaEnumeration s₀) hM (max jn (j + 1)))
      (schemaEnumeration s₀ j).1
      ⟨schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_left jn (j + 1))
          (by rw [hj1]; exact hjn),
        schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_right jn (j + 1)) hnegstage⟩

/-- **The negative `iInf`-witness closure on the universe.** For a universe member `τ` of `iInf`
shape whose negation is in the completed theory (over the canonical enumeration), some refuted
component `(φs k).not` is in the theory too. This is the direction the restricted truth lemma's
`iInf` case needs (`(∀ k, ⊨ φs k) → ⊨ iInf φs`, contrapositively), and it is NOT derivable from
finite consistency after the theory is formed — the failing component would drift with the
certificate body. It is read off the stage that decided `τ`, exactly as in
`schemaCompletionTheory_iSup_witness_localColim`. -/
theorem schemaCompletionTheory_neg_iInf_witness_of_universe
    (τ : FSentence (L'' := localColim s₀) (J := ℕ)) (hτ : τ ∈ schemaFSentenceUniverse s₀)
    {φs : ℕ → ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω}
    (hiInf : τ.1 = BoundedFormulaω.iInf φs)
    (hneg : τ.1.not ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) :
    ∃ k, (φs k).not ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
  rw [← schemaEnumeration_range] at hτ
  obtain ⟨j, hj⟩ := hτ
  have hj1 : (schemaEnumeration s₀ j).1 = τ.1 := congrArg Subtype.val hj
  rcases schemaCompletionStage_decides (schemaEnumeration s₀) hM j with hpos | hnegstage
  · exfalso
    obtain ⟨jn, hjn⟩ := hneg
    exact markerHenkinConsistent_not_mem_and_not_mem
      (schemaCompletionStage_consistent (schemaEnumeration s₀) hM (max (j + 1) jn))
      (schemaEnumeration s₀ j).1
      ⟨schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_left (j + 1) jn) hpos,
        schemaCompletionStage_mono (schemaEnumeration s₀) hM (le_max_right (j + 1) jn)
          (by rw [hj1]; exact hjn)⟩
  · obtain ⟨k, hk⟩ := schemaCompletionStage_neg_iInf_witness (schemaEnumeration s₀) hM j
      (hj1.trans hiInf) hnegstage
    exact ⟨k, ⟨j + 1, hk⟩⟩

/-- **Checkpoint 3c bundle.** The three properties of the completed schema theory over the
canonical enumeration `schemaEnumeration s₀`: finite-character consistency, completeness on the
schema universe, and the `ΓlocalColim`-restricted `iSup`-witness closure. Bundling keeps
checkpoints 4/5 from re-threading `ρ`, the range fact, and monotonicity. -/
structure SchemaCompletionTheorySpec (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M) :
    Prop where
  /-- Every finite subset of the completed theory is `MarkerHenkinConsistent`. -/
  finite_consistent : ∀ F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω),
    (∀ τ ∈ F, τ ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) → MarkerHenkinConsistent M F
  /-- Every schema-universe sentence is decided by the completed theory. -/
  complete_on_universe : ∀ τ : FSentence (L'' := localColim s₀) (J := ℕ),
    τ ∈ schemaFSentenceUniverse s₀ →
      τ.1 ∈ schemaCompletionTheory (schemaEnumeration s₀) hM ∨
        τ.1.not ∈ schemaCompletionTheory (schemaEnumeration s₀) hM
  /-- A `ΓlocalColim` disjunction present in the theory has a component present. -/
  iSup_witness_localColim : ∀ {m : ℕ} {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m},
    (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀ →
      ∀ t : Fin m ↪o ℕ,
        (Lomega1omegaTemplate.templateSentence (BoundedFormulaω.iSup φs) t).mapLanguage
            (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ) ∈
          schemaCompletionTheory (schemaEnumeration s₀) hM →
        ∃ k, (Lomega1omegaTemplate.templateSentence (φs k) t).mapLanguage
            (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ) ∈
          schemaCompletionTheory (schemaEnumeration s₀) hM

/-- **Checkpoint 3c complete**: the completed schema theory over `schemaEnumeration s₀` satisfies
the bundle — the witnessed schema object the extraction (checkpoint 5) consumes. -/
theorem schemaCompletionTheorySpec (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M) :
    SchemaCompletionTheorySpec (s₀ := s₀) (M := M) hM where
  finite_consistent := schemaCompletionTheory_finite_consistent (schemaEnumeration s₀) hM
  complete_on_universe :=
    schemaCompletionTheory_complete (schemaEnumeration s₀) hM schemaEnumeration_range
  iSup_witness_localColim := fun hmem t hT =>
    schemaCompletionTheory_iSup_witness_localColim hM hmem t hT

end Union

/-! ## Checkpoint 5b-1, part 1: the finite interpolation engine

Tuple uniformity (part 2) needs, for two length-`m` increasing tuples `t t'` into `ℕ` and ONE
certificate body, two admissible skeleton interpretations `σ₁ σ₂` whose tuple images agree:
`σ₁ ∘ t = σ₂ ∘ t'`. The engine is a global equalizer on `ℕ`: strictly monotone `q q' : ℕ → ℕ`
sending the anchors `p i`/`p' i` to the common value `p i + p' i` — `q` shifts by the largest
passed `p'`-anchor (a `Finset.sup` over a filter), so no piecewise case analysis is needed.
`exists_admissible_pair` threads the equalized values through a `Fin K`-suborder of the
(infinite) certificate domain. Crucially, `MarkerHenkinBody` constrains `σ` only ON the support
`S`, so the tuples need not lie in `S`: they enter only the auxiliary bounding set that picks
`K` — the Marker support itself is never enlarged. -/

section Interpolation

/-- The equalizer shift: the largest `p'`-anchor whose `p`-anchor has been passed. -/
private def equalizerShift {m : ℕ} (p' : Fin m → ℕ) (p : Fin m → ℕ) (x : ℕ) : ℕ :=
  (Finset.univ.filter fun i => p i ≤ x).sup p'

private theorem equalizerShift_mono {m : ℕ} (p' : Fin m → ℕ) (p : Fin m → ℕ) :
    Monotone (equalizerShift p' p) := by
  intro x y hxy
  apply Finset.sup_mono
  intro i hi
  rw [Finset.mem_filter] at hi ⊢
  exact ⟨hi.1, hi.2.trans hxy⟩

private theorem equalizerShift_anchor {m : ℕ} {p p' : Fin m → ℕ}
    (hp : StrictMono p) (hp' : StrictMono p') (i : Fin m) :
    equalizerShift p' p (p i) = p' i := by
  apply le_antisymm
  · apply Finset.sup_le
    intro j hj
    rw [Finset.mem_filter] at hj
    exact hp'.monotone ((hp.le_iff_le).mp hj.2)
  · apply Finset.le_sup
    rw [Finset.mem_filter]
    exact ⟨Finset.mem_univ i, le_rfl⟩

/-- **The global equalizer.** Two strictly monotone tuples `p p' : Fin m → ℕ` are equalized by
strictly monotone `q q' : ℕ → ℕ`: `q (p i) = q' (p' i)` (both anchors land at `p i + p' i`). -/
theorem exists_strictMono_equalizer {m : ℕ} (p p' : Fin m → ℕ)
    (hp : StrictMono p) (hp' : StrictMono p') :
    ∃ q q' : ℕ → ℕ, StrictMono q ∧ StrictMono q' ∧
      ∀ i, q (p i) = q' (p' i) := by
  let q : ℕ → ℕ := fun x => x + equalizerShift p' p x
  let q' : ℕ → ℕ := fun x => equalizerShift p p' x + x
  have hq : StrictMono q := by
    intro x y hxy
    exact Nat.add_lt_add_of_lt_of_le hxy (equalizerShift_mono p' p hxy.le)
  have hq' : StrictMono q' := by
    intro x y hxy
    exact Nat.add_lt_add_of_le_of_lt (equalizerShift_mono p p' hxy.le) hxy
  refine ⟨q, q', hq, hq', fun i => ?_⟩
  rw [show q (p i) = p i + equalizerShift p' p (p i) from rfl,
    show q' (p' i) = equalizerShift p p' (p' i) + p' i from rfl,
    equalizerShift_anchor hp hp' i, equalizerShift_anchor hp' hp i,
    Nat.add_comm]

/-- **The admissible pair.** For a finite support `S`, a suborder `e : D ↪o M` with infinite
domain, and two increasing tuples `t t' : Fin m ↪o ℕ`, there are skeleton interpretations
`σ₁ σ₂ : ℕ → M` — each strictly monotone on `S` with `S`-values in `range e` (the
`MarkerHenkinBody` admissibility) — whose tuple images agree: `σ₁ ∘ t = σ₂ ∘ t'`. This is what
lets ONE certificate body be applied twice, once per tuple, in tuple uniformity. -/
theorem exists_admissible_pair
    {M D : Type} [LinearOrder M] [LinearOrder D] [Infinite D]
    {m : ℕ} (S : Finset ℕ) (e : D ↪o M)
    (t t' : Fin m ↪o ℕ) (dflt : M) :
    ∃ σ₁ σ₂ : ℕ → M,
      StrictMonoOn σ₁ ↑S ∧ (∀ j ∈ S, σ₁ j ∈ Set.range e) ∧
      StrictMonoOn σ₂ ↑S ∧ (∀ j ∈ S, σ₂ j ∈ Set.range e) ∧
      ∀ i, σ₁ (t i) = σ₂ (t' i) := by
  classical
  obtain ⟨q, q', hq, hq', heq⟩ :=
    exists_strictMono_equalizer t t' t.strictMono t'.strictMono
  let A : Finset ℕ := (S ∪ Finset.univ.image t) ∪ Finset.univ.image t'
  let B : ℕ := A.sup id
  let K : ℕ := max (q B) (q' B) + 1
  let dEmb : Fin K ↪o D := Classical.choice (exists_orderEmb_fin K)
  have hbound_q {j : ℕ} (hj : j ∈ A) : q j < K := by
    have hjB : j ≤ B := by
      dsimp only [B]
      exact Finset.le_sup (f := id) hj
    calc
      q j ≤ q B := hq.monotone hjB
      _ ≤ max (q B) (q' B) := le_max_left _ _
      _ < max (q B) (q' B) + 1 := Nat.lt_succ_self _
  have hbound_q' {j : ℕ} (hj : j ∈ A) : q' j < K := by
    have hjB : j ≤ B := by
      dsimp only [B]
      exact Finset.le_sup (f := id) hj
    calc
      q' j ≤ q' B := hq'.monotone hjB
      _ ≤ max (q B) (q' B) := le_max_right _ _
      _ < max (q B) (q' B) + 1 := Nat.lt_succ_self _
  let σ₁ : ℕ → M := fun j =>
    if hj : q j < K then e (dEmb ⟨q j, hj⟩) else dflt
  let σ₂ : ℕ → M := fun j =>
    if hj : q' j < K then e (dEmb ⟨q' j, hj⟩) else dflt
  have hSA {j : ℕ} (hj : j ∈ S) : j ∈ A := by
    simp only [A, Finset.mem_union]
    exact Or.inl (Or.inl hj)
  have htA (i : Fin m) : t i ∈ A := by
    simp only [A, Finset.mem_union]
    exact Or.inl (Or.inr (Finset.mem_image_of_mem t (Finset.mem_univ i)))
  have htA' (i : Fin m) : t' i ∈ A := by
    simp only [A, Finset.mem_union]
    exact Or.inr (Finset.mem_image_of_mem t' (Finset.mem_univ i))
  refine ⟨σ₁, σ₂, ?_, ?_, ?_, ?_, fun i => ?_⟩
  · intro a ha b hb hab
    rw [show σ₁ a = if h : q a < K then e (dEmb ⟨q a, h⟩) else dflt from rfl,
      show σ₁ b = if h : q b < K then e (dEmb ⟨q b, h⟩) else dflt from rfl,
      dite_eq_left (hbound_q (hSA (Finset.mem_coe.mp ha))),
      dite_eq_left (hbound_q (hSA (Finset.mem_coe.mp hb)))]
    exact e.strictMono (dEmb.strictMono (hq hab))
  · intro j hj
    rw [show σ₁ j = if h : q j < K then e (dEmb ⟨q j, h⟩) else dflt from rfl,
      dite_eq_left (hbound_q (hSA hj))]
    exact ⟨dEmb ⟨q j, hbound_q (hSA hj)⟩, rfl⟩
  · intro a ha b hb hab
    rw [show σ₂ a = if h : q' a < K then e (dEmb ⟨q' a, h⟩) else dflt from rfl,
      show σ₂ b = if h : q' b < K then e (dEmb ⟨q' b, h⟩) else dflt from rfl,
      dite_eq_left (hbound_q' (hSA (Finset.mem_coe.mp ha))),
      dite_eq_left (hbound_q' (hSA (Finset.mem_coe.mp hb)))]
    exact e.strictMono (dEmb.strictMono (hq' hab))
  · intro j hj
    rw [show σ₂ j = if h : q' j < K then e (dEmb ⟨q' j, h⟩) else dflt from rfl,
      dite_eq_left (hbound_q' (hSA hj))]
    exact ⟨dEmb ⟨q' j, hbound_q' (hSA hj)⟩, rfl⟩
  · rw [show σ₁ (t i) =
        if h : q (t i) < K then e (dEmb ⟨q (t i), h⟩) else dflt from rfl,
      show σ₂ (t' i) =
        if h : q' (t' i) < K then e (dEmb ⟨q' (t' i), h⟩) else dflt from rfl,
      dite_eq_left (hbound_q (htA i)), dite_eq_left (hbound_q' (htA' i))]
    apply congrArg e
    apply congrArg dEmb
    apply Fin.ext
    exact heq i

end Interpolation

/-! ## Checkpoint 5b-1, part 2: tuple uniformity

The completed schema theory decides a template sentence's sign **by its `ΓEMlocal` body alone**,
uniformly across the instantiating tuples: `schemaLift ψ t ∈ Tσ ↔ schemaLift ψ t' ∈ Tσ`. This is
the internal form of Marker §5.2's indiscernibility-equivalence axioms, and it is what makes the
term model's canonical sequence genuinely indiscernible for the completed schema (5b-3).

The proof is the honest two-interpretation argument: if `ψ t` is in and `ψ t'` is out, then (by
completeness on the universe) `{schemaLift ψ u, (schemaLift ψ v).not}` is a finite subset of the
theory, hence `MarkerHenkinConsistent`; its ONE certificate body is universal over admissible
skeleton interpretations, so it applies separately to the `exists_admissible_pair` pair
`σ₁, σ₂` — the first realizes `ψ` on `σ₁ ∘ t`, the second refutes `ψ` on `σ₂ ∘ t'`, and those
tuples are EQUAL. No single interpretation is asked to equalize both tuples (strictness would
forbid it); no Henkin witness dependence arises on this single-expansion path. -/

section TupleUniform

/-- **The schema lift**: a template sentence over `(localColim s₀)[[ℕ]]`, lifted along the Henkin
inclusion into the Marker double expansion — the form in which the completed theory holds the
schema universe. Public API: 5b-3's restricted truth lemma states its atomic clauses in exactly
these terms. -/
abbrev schemaLift {s₀ : LocalStage} {m : ℕ}
    (ψ : (localColim s₀).BoundedFormulaω Empty m) (t : Fin m ↪o ℕ) :
    ((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω :=
  (Lomega1omegaTemplate.templateSentence ψ t).mapLanguage
    (((localColim s₀)[[ℕ]]).lhomWithConstants ℕ)

/-- Every schema lift of a `ΓEMlocal` member is a universe member (with its canonical
finite-support proof). -/
theorem schemaLift_mem_universe {s₀ : LocalStage} {m : ℕ}
    {ψ : (localColim s₀).BoundedFormulaω Empty m}
    (hψ : (⟨m, ψ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀)
    (t : Fin m ↪o ℕ) :
    (⟨schemaLift ψ t, hasFiniteConstSupport_mapLanguage_templateSentence _ _⟩ :
      FSentence (L'' := localColim s₀) (J := ℕ)) ∈ schemaFSentenceUniverse s₀ :=
  Set.mem_biUnion hψ ⟨t, rfl⟩

variable {M : Type} [(localColim s₀).Structure M] [LinearOrder M]
  [WellFoundedLT M] (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M)

/-- **Checkpoint 5b-1 — tuple uniformity.** The completed schema theory gives every `ΓEMlocal`
body a tuple-independent sign: for same-arity increasing tuples `t t'`, the lifted
`templateSentence ψ t` is in the theory iff the lifted `templateSentence ψ t'` is. -/
theorem schemaCompletionTheory_tuple_uniform
    {m : ℕ} {ψ : (localColim s₀).BoundedFormulaω Empty m}
    (hψ : (⟨m, ψ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀)
    (t t' : Fin m ↪o ℕ) :
    schemaLift ψ t ∈ schemaCompletionTheory (schemaEnumeration s₀) hM ↔
      schemaLift ψ t' ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
  classical
  have transfer : ∀ (u v : Fin m ↪o ℕ),
      schemaLift ψ u ∈ schemaCompletionTheory (schemaEnumeration s₀) hM →
        schemaLift ψ v ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
    intro u v hu
    rcases (schemaCompletionTheorySpec hM).complete_on_universe _
      (schemaLift_mem_universe hψ v) with hv | hnv
    · exact hv
    · exfalso
      let F : Finset (((localColim s₀)[[ℕ]])[[ℕ]].Sentenceω) :=
        {schemaLift ψ u, (schemaLift ψ v).not}
      have hF : ∀ τ ∈ F,
          τ ∈ schemaCompletionTheory (schemaEnumeration s₀) hM := by
        intro τ hτ
        change τ ∈ {schemaLift ψ u, (schemaLift ψ v).not} at hτ
        simp only [Finset.mem_insert, Finset.mem_singleton] at hτ
        rcases hτ with rfl | rfl
        · exact hu
        · exact hnv
      obtain ⟨S, H, hS, hH, hcof⟩ :=
        (schemaCompletionTheorySpec hM).finite_consistent F hF
      obtain ⟨α, hα0, hα1, hbody⟩ := hcof 0 (Ordinal.omega_pos 1)
      obtain ⟨e, hsat⟩ := hbody
      let D := (Order.succ (Cardinal.beth α)).ord.ToType
      have : Infinite D := by
        rw [show D = (Order.succ (Cardinal.beth α)).ord.ToType from rfl,
          Cardinal.infinite_iff, Cardinal.mk_ord_toType]
        exact (Cardinal.aleph0_le_beth α).trans (Order.le_succ _)
      let dflt : M := e (Classical.arbitrary D)
      obtain ⟨σ₁, σ₂, hσ₁mono, hσ₁range, hσ₂mono, hσ₂range, heq⟩ :=
        exists_admissible_pair S e u v dflt
      obtain ⟨w₁, hw₁⟩ := hsat σ₁ hσ₁mono hσ₁range
      obtain ⟨w₂, hw₂⟩ := hsat σ₂ hσ₂mono hσ₂range
      have hpos := hw₁ (schemaLift ψ u) (by
        rw [Finset.mem_coe]
        exact Finset.mem_insert_self _ _)
      have hneg := hw₂ (schemaLift ψ v).not (by
        rw [Finset.mem_coe]
        change (schemaLift ψ v).not ∈ {schemaLift ψ u, (schemaLift ψ v).not}
        simp only [Finset.mem_insert, Finset.mem_singleton, or_true])
      rw [schemaLift, realizeWith_templateSentence] at hpos
      rw [realizeWith_not, schemaLift, realizeWith_templateSentence] at hneg
      apply hneg
      rw [show (fun i => σ₂ (v i)) = fun i => σ₁ (u i) from
        funext fun i => (heq i).symm]
      exact hpos
  exact ⟨transfer t t', transfer t' t⟩

end TupleUniform

/-! ## Checkpoint 5b-2: connective witnesses for canonical deForms

`TailTemplateOmegaWitnessed` — the 5b-3 target — is stated on `canonDeForm (localColim s₀) φ g`,
not on the raw `ΓlocalColim` connectives, so the completed theory's witness closures must be
exposed in exactly those terms. Both directions are corollaries of the universe-level closures:
`canonDeForm` and `schemaLift` each distribute over `iSup`/`iInf` definitionally, and
`canonDeForm_mem_ΓEMlocal` puts the deForm in the universe. The negative direction is the whole
point of the completion repair: the fixed refuted conjunct was pinned at decision time and is
simply read off here. -/

section CanonDeFormWitness

variable {M : Type} [(localColim s₀).Structure M] [LinearOrder M]
  [WellFoundedLT M] (hM : Cardinal.beth (Ordinal.omega 1) ≤ Cardinal.mk M)

/-- **Positive `iSup` witness, canonical-deForm form.** If the lifted template sentence of a
`ΓlocalColim` disjunction's deForm is in the completed theory, so is some component's. -/
theorem schemaCompletionTheory_iSup_witness_canonDeForm
    {m : ℕ} {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m}
    (hmem : (⟨m, BoundedFormulaω.iSup φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓlocalColim s₀)
    {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)) (t : Fin p ↪o ℕ)
    (hT : schemaLift (canonDeForm (localColim s₀) (BoundedFormulaω.iSup φs) g) t
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) :
    ∃ k, schemaLift (canonDeForm (localColim s₀) (φs k) g) t
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM :=
  schemaCompletionTheory_iSup_witness_of_universe hM
    ⟨schemaLift (canonDeForm (localColim s₀) (BoundedFormulaω.iSup φs) g) t,
      hasFiniteConstSupport_mapLanguage_templateSentence _ _⟩
    (schemaLift_mem_universe (canonDeForm_mem_ΓEMlocal hmem g) t)
    (φs := fun k => schemaLift (canonDeForm (localColim s₀) (φs k) g) t) rfl hT

/-- **Negative `iInf` witness, canonical-deForm form.** If the negation of the lifted template
sentence of a `ΓlocalColim` conjunction's deForm is in the completed theory, some component's
negation is too — the fixed refuted conjunct the restricted truth lemma's `iInf` case consumes. -/
theorem schemaCompletionTheory_neg_iInf_witness_canonDeForm
    {m : ℕ} {φs : ℕ → (localColim s₀).BoundedFormulaω Empty m}
    (hmem : (⟨m, BoundedFormulaω.iInf φs⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n)
      ∈ ΓlocalColim s₀)
    {p : ℕ} (g : Fin m → (localColim s₀).Term (Fin p)) (t : Fin p ↪o ℕ)
    (hneg : (schemaLift (canonDeForm (localColim s₀) (BoundedFormulaω.iInf φs) g) t).not
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM) :
    ∃ k, (schemaLift (canonDeForm (localColim s₀) (φs k) g) t).not
      ∈ schemaCompletionTheory (schemaEnumeration s₀) hM :=
  schemaCompletionTheory_neg_iInf_witness_of_universe hM
    ⟨schemaLift (canonDeForm (localColim s₀) (BoundedFormulaω.iInf φs) g) t,
      hasFiniteConstSupport_mapLanguage_templateSentence _ _⟩
    (schemaLift_mem_universe (canonDeForm_mem_ΓEMlocal hmem g) t)
    (φs := fun k => schemaLift (canonDeForm (localColim s₀) (φs k) g) t) rfl hneg

end CanonDeFormWitness

end FirstOrder.Language

end

end _Consolidated_004

-- Source: InfinitaryLogic.Methods.Interpolation.CraigRelational
section _Consolidated_005

/-!
# Craig interpolation for `L_ω₁ω`, countable relational core (issue #8, Layer 1)

The internal countable joint-language Craig theorem.  Its conclusion is already a **base-`L`
interpolant** — `L[[ℕ]]` occurs only inside the proof, at the abstraction boundary given by the
three constant-expansion transport equalities below.

```
craig_interpolation_relational_countable :
  Sentenceω.Entails r₁ r₂ →
    ∃ θ, θ.functionsIn ⊆ r₁.functionsIn ∩ r₂.functionsIn ∧
         θ.relationsIn ⊆ r₁.relationsIn ∩ r₂.relationsIn ∧
         Sentenceω.Entails r₁ θ ∧ Sentenceω.Entails θ r₂
```

No coverage or side-bound hypotheses are needed: the side vocabularies are specialized to the roots'
exact occurrence sets, and the paired family (`PairedInsepFamily.lean`) maintains coordinatewise
side membership field-by-field, so the audit's global `GenU ⊆ Sent₁ ∪ Sent₂` coverage invariant —
and with it the coverage hypothesis — is unnecessary (an audit correction).

## The root argument

Assume no interpolant.  Then the mapped root pair `({r₁'}, {r₂'.not})` is inseparable at empty
support: an empty-support separator would strip (`base_interpolant_of_empty_support_separator`) to a
base interpolant `θ₀` with `r₁ ⊨ θ₀` and `{r₂.not} ⊨ θ₀.not`, and the latter is `θ₀ ⊨ r₂` by
semantic contraposition — contradiction.  Feeding the inseparable root pair to
`exists_paired_model_neg`
gives one model with `M ⊨ r₁` and `¬ M ⊨ r₂`; its base reduct contradicts `r₁ ⊨ r₂`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## The countable relational Craig theorem -/

/-- **Craig interpolation for `L_ω₁ω` — countable relational core.** Over a relational language with
countably many relation symbols, an `L_ω₁ω`-entailment `r₁ ⊨ r₂` has a base-`L` interpolant whose
function/relation symbols lie in the intersection of the roots' occurrence sets. -/
theorem craig_interpolation_relational_countable [L.IsRelational]
    [Countable (Σ n, L.Relations n)] (r₁ r₂ : L.Sentenceω) (h : Sentenceω.Entails r₁ r₂) :
    ∃ θ : L.Sentenceω,
      θ.functionsIn ⊆ r₁.functionsIn ∩ r₂.functionsIn ∧
      θ.relationsIn ⊆ r₁.relationsIn ∩ r₂.relationsIn ∧
      Sentenceω.Entails r₁ θ ∧ Sentenceω.Entails θ r₂ := by
  by_contra hcon
  push Not at hcon
  set g := L.lhomWithConstants ℕ with hg
  -- The mapped root pair is inseparable at empty support.
  have hroot : InsepAt (r₁.functionsIn ∩ r₂.functionsIn) (r₁.relationsIn ∩ r₂.relationsIn) ∅
      {BoundedFormulaω.mapLanguage g r₁} {(BoundedFormulaω.mapLanguage g r₂).not} := by
    rintro ⟨σ, hbf, hbr, hsupp, hΓσ, hΔσ⟩
    have hsupp0 : sentenceJConsts (L' := L) (J := ℕ) σ ⊆ ∅ := by simpa only [Set.subset_empty_iff,
        Finset.coe_empty] using hsupp
    have hΓmap : Theoryω.Entails (BoundedFormulaω.mapLanguage g '' {r₁}) σ := by
      rwa [Set.image_singleton]
    have hΔmap : Theoryω.Entails (BoundedFormulaω.mapLanguage g '' {r₂.not}) σ.not := by
      rw [Set.image_singleton, BoundedFormulaω.mapLanguage_not]; exact hΔσ
    obtain ⟨θ₀, hθf, hθr, hθΓ, hθΔ⟩ :=
      base_interpolant_of_empty_support_separator σ hsupp0 hΓmap hΔmap
    exact hcon θ₀ (hθf.trans hbf) (hθr.trans hbr) hθΓ (entails_singleton_of_neg_entails_neg hθΔ)
  -- A single model of both sides.
  obtain ⟨M, instM, neM, hM1, hM2⟩ := exists_paired_model_neg
    r₁.functionsIn r₁.relationsIn r₂.functionsIn r₂.relationsIn
    (BoundedFormulaω.mapLanguage g r₁) (BoundedFormulaω.mapLanguage g r₂)
    (by rw [sentenceJConsts_mapLanguage_withConstants]; exact Set.finite_empty)
    (by rw [sentenceJConsts_mapLanguage_withConstants]; exact Set.finite_empty)
    ⟨(baseFunctionsIn_mapLanguage_withConstants r₁).le,
      (baseRelationsIn_mapLanguage_withConstants r₁).le⟩
    ⟨((baseFunctionsIn_not _).trans (baseFunctionsIn_mapLanguage_withConstants r₂)).le,
      ((baseRelationsIn_not _).trans (baseRelationsIn_mapLanguage_withConstants r₂)).le⟩
    ∅
    (by simp only [hg, sentenceJConsts_not, sentenceJConsts_mapLanguage_withConstants,
        Set.union_self, Finset.coe_empty, Set.subset_empty_iff])
    hroot
  -- The base reduct contradicts `r₁ ⊨ r₂`.
  let : L.Structure M := (L.lhomWithConstants ℕ).reduct M
  have hb1 : @Sentenceω.Realize L r₁ M _ :=
    (BoundedFormulaω.realize_mapLanguage (L.lhomWithConstants ℕ) r₁ Empty.elim Fin.elim0).mp hM1
  have hb2 : ¬ @Sentenceω.Realize L r₂ M _ := fun hc =>
    hM2 ((BoundedFormulaω.realize_mapLanguage
        (L.lhomWithConstants ℕ) r₂ Empty.elim Fin.elim0).mpr hc)
  exact hb2 (h M (fun ψ hψ => by rw [Set.mem_singleton_iff] at hψ; subst hψ; exact hb1))

end FirstOrder.Language

end

end _Consolidated_005

-- Source: InfinitaryLogic.Methods.Interpolation.CraigSublanguage
section _Consolidated_006

/-!
# Craig interpolation for `L_ω₁ω`, relational core without a global countability hypothesis
(Layer 2)

Layer 1 (`craig_interpolation_relational_countable`) needs the whole language to have countably
many relation symbols.  This layer removes that hypothesis: an individual `L_ω₁ω` sentence mentions
only countably many symbols (`relationsIn_countable`), so the two roots `r₁, r₂` live inside the
sublanguage `symbSublang F R` generated by their (countable) combined symbol sets, which *is*
countable-relational.  We restrict both roots into that sublanguage, transport the entailment
(`entails_restrictSymbols_singleton`), apply Layer 1 there, and map the interpolant back along
`symbSublangIncl` — the reduct transport keeps the two entailments and the occurrence bounds intact.

```
craig_interpolation_relational [L.IsRelational] :
  Sentenceω.Entails r₁ r₂ →
    ∃ θ, θ.functionsIn ⊆ r₁.functionsIn ∩ r₂.functionsIn ∧
         θ.relationsIn ⊆ r₁.relationsIn ∩ r₂.relationsIn ∧
         Sentenceω.Entails r₁ θ ∧ Sentenceω.Entails θ r₂
```

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-- A symbol-generated sublanguage of a relational language is relational: the function subtypes
are carved out of already-empty function sorts. -/
instance symbSublang_isRelational [h : L.IsRelational] (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) : (symbSublang (L := L) F R).IsRelational :=
  fun n => ⟨fun f => (h n).false f.1⟩

/-! ## Mapping a sublanguage interpolant back to `L`: entailment and occurrence transport

These four transports are generic in the sublanguage inclusion — nothing about them is specific to
Craig — so they are exported for the Lyndon refinement (issue #14, Unit 5), which needs the same
entailment and function-occurrence transports alongside its own *signed* relation transport. -/

/-- Left entailment transport: a sublanguage entailment `r₁.restrictSymbols ⊨ θ'` lifts, along the
inclusion, to `r₁ ⊨ θ'.mapLanguage incl` in `L` (via the sublanguage reduct of an `L`-model). -/
theorem entails_mapLanguage_restrictSymbols_left (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) (r : L.Sentenceω) (hF : r.functionsIn ⊆ F)
    (hR : r.relationsIn ⊆ R) (θ' : (symbSublang (L := L) F R).Sentenceω)
    (hE : Sentenceω.Entails (r.restrictSymbols hF hR) θ') :
    Sentenceω.Entails r (θ'.mapLanguage (symbSublangIncl F R)) := by
  rw [Sentenceω.entails_iff]
  intro M instM neM hr
  let instM' : (symbSublang (L := L) F R).Structure M := (symbSublangIncl F R).reduct M
  have : (symbSublangIncl F R).IsExpansionOn M := LHom.isExpansionOn_reduct (symbSublangIncl F R) M
  have hr' : @Sentenceω.Realize (symbSublang (L := L) F R) (r.restrictSymbols hF hR) M instM' := by
    have hiff :=
      BoundedFormulaω.realize_mapLanguage (symbSublangIncl F R) (r.restrictSymbols hF hR)
        (Empty.elim : Empty → M) Fin.elim0
    rw [BoundedFormulaω.mapLanguage_restrictSymbols] at hiff
    exact hiff.mp hr
  exact (BoundedFormulaω.realize_mapLanguage (symbSublangIncl F R) θ' (Empty.elim
      : Empty → M) Fin.elim0).mpr
    ((Sentenceω.entails_iff.mp hE) M hr')

/-- Right entailment transport: a sublanguage entailment `θ' ⊨ r₂.restrictSymbols` lifts to
`θ'.mapLanguage incl ⊨ r₂` in `L`. -/
theorem entails_mapLanguage_restrictSymbols_right (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) (r : L.Sentenceω) (hF : r.functionsIn ⊆ F)
    (hR : r.relationsIn ⊆ R) (θ' : (symbSublang (L := L) F R).Sentenceω)
    (hE : Sentenceω.Entails θ' (r.restrictSymbols hF hR)) :
    Sentenceω.Entails (θ'.mapLanguage (symbSublangIncl F R)) r := by
  rw [Sentenceω.entails_iff]
  intro M instM neM hθ
  let instM' : (symbSublang (L := L) F R).Structure M := (symbSublangIncl F R).reduct M
  have : (symbSublangIncl F R).IsExpansionOn M := LHom.isExpansionOn_reduct (symbSublangIncl F R) M
  have hθ' : @Sentenceω.Realize (symbSublang (L := L) F R) θ' M instM' :=
    (BoundedFormulaω.realize_mapLanguage (symbSublangIncl F R) θ' (Empty.elim
        : Empty → M) Fin.elim0).mp hθ
  have hr :=
    (BoundedFormulaω.realize_mapLanguage (symbSublangIncl F R) (r.restrictSymbols hF hR)
      (Empty.elim : Empty → M) Fin.elim0).mpr ((Sentenceω.entails_iff.mp hE) M hθ')
  rwa [BoundedFormulaω.mapLanguage_restrictSymbols] at hr

/-- Function-occurrence transport: the mapped interpolant's functions stay within `r`'s functions,
given the sublanguage bound against the restriction. -/
theorem functionsIn_mapLanguage_incl_subset (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) (r : L.Sentenceω) (hF : r.functionsIn ⊆ F)
    (hR : r.relationsIn ⊆ R) (θ' : (symbSublang (L := L) F R).Sentenceω)
    (hsub : θ'.functionsIn ⊆ (r.restrictSymbols hF hR).functionsIn) :
    (θ'.mapLanguage (symbSublangIncl F R)).functionsIn ⊆ r.functionsIn := by
  rw [BoundedFormulaω.functionsIn_mapLanguage,
    ← BoundedFormulaω.mapLanguage_restrictSymbols r hF hR, BoundedFormulaω.functionsIn_mapLanguage]
  exact Set.image_mono hsub

/-- Relation-occurrence transport (companion of the above for relation symbols). -/
theorem relationsIn_mapLanguage_incl_subset (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) (r : L.Sentenceω) (hF : r.functionsIn ⊆ F)
    (hR : r.relationsIn ⊆ R) (θ' : (symbSublang (L := L) F R).Sentenceω)
    (hsub : θ'.relationsIn ⊆ (r.restrictSymbols hF hR).relationsIn) :
    (θ'.mapLanguage (symbSublangIncl F R)).relationsIn ⊆ r.relationsIn := by
  rw [BoundedFormulaω.relationsIn_mapLanguage,
    ← BoundedFormulaω.mapLanguage_restrictSymbols r hF hR, BoundedFormulaω.relationsIn_mapLanguage]
  exact Set.image_mono hsub

/-! ## The relational Craig theorem (no global countability hypothesis) -/

/-- **Craig interpolation for `L_ω₁ω` — relational, no global countability hypothesis.** Over a
purely relational language (of arbitrarily many symbols), an `L_ω₁ω`-entailment `r₁ ⊨ r₂` has a
base-`L` interpolant whose symbols lie in the intersection of the roots' occurrence sets. -/

theorem craig_interpolation_relational [L.IsRelational] (r₁ r₂ : L.Sentenceω)
    (h : Sentenceω.Entails r₁ r₂) :
    ∃ θ : L.Sentenceω,
      θ.functionsIn ⊆ r₁.functionsIn ∩ r₂.functionsIn ∧
      θ.relationsIn ⊆ r₁.relationsIn ∩ r₂.relationsIn ∧
      Sentenceω.Entails r₁ θ ∧ Sentenceω.Entails θ r₂ := by
  -- The sublanguage generated by the two roots' (countable) combined symbol sets.
  set F : Set (Σ n, L.Functions n) := r₁.functionsIn ∪ r₂.functionsIn with hF
  set R : Set (Σ n, L.Relations n) := r₁.relationsIn ∪ r₂.relationsIn with hR
  have hRc : R.Countable := (r₁.relationsIn_countable).union (r₂.relationsIn_countable)
  have hr₁F : r₁.functionsIn ⊆ F := Set.subset_union_left
  have hr₁R : r₁.relationsIn ⊆ R := Set.subset_union_left
  have hr₂F : r₂.functionsIn ⊆ F := Set.subset_union_right
  have hr₂R : r₂.relationsIn ⊆ R := Set.subset_union_right
  -- Restrict both roots and transport the entailment into the sublanguage.
  have hE' : Sentenceω.Entails (r₁.restrictSymbols hr₁F hr₁R) (r₂.restrictSymbols hr₂F hr₂R) :=
    entails_restrictSymbols_singleton F R r₁ r₂ hr₁F hr₁R hr₂F hr₂R h
  -- Apply Layer 1 in the sublanguage (relational + countably many relations).
  have : Countable (Σ n, (symbSublang (L := L) F R).Relations n) :=
    symbSublang_rel_countable F hRc
  obtain ⟨θ', hθ'F, hθ'R, hE1', hE2'⟩ :=
    craig_interpolation_relational_countable (r₁.restrictSymbols hr₁F hr₁R)
      (r₂.restrictSymbols hr₂F hr₂R) hE'
  -- Map the interpolant back to `L`; transport the four conclusions.
  refine ⟨θ'.mapLanguage (symbSublangIncl F R), ?_, ?_, ?_, ?_⟩
  · exact Set.subset_inter
      (functionsIn_mapLanguage_incl_subset F R r₁ hr₁F hr₁R θ' (hθ'F.trans Set.inter_subset_left))
      (functionsIn_mapLanguage_incl_subset F R r₂ hr₂F hr₂R θ' (hθ'F.trans Set.inter_subset_right))
  · exact Set.subset_inter
      (relationsIn_mapLanguage_incl_subset F R r₁ hr₁F hr₁R θ' (hθ'R.trans Set.inter_subset_left))
      (relationsIn_mapLanguage_incl_subset F R r₂ hr₂F hr₂R θ' (hθ'R.trans Set.inter_subset_right))
  · exact entails_mapLanguage_restrictSymbols_left F R r₁ hr₁F hr₁R θ' hE1'
  · exact entails_mapLanguage_restrictSymbols_right F R r₂ hr₂F hr₂R θ' hE2'

end FirstOrder.Language

end

end _Consolidated_006

-- Source: InfinitaryLogic.Methods.Interpolation.CraigSeparation
section _Consolidated_007

/-!
# Craig separation (PC-separation) for `L_ω₁ω`, relational (issue #8, audit §10)

The disjunction form of Craig interpolation, in the shared-vocabulary `symbSublang` packaging
frozen by the audit (§10).  Two sentences `ψ₁, ψ₂` with **no common model** (`ψ₁ ⊨ ¬ψ₂`) are
separated by a single sentence `θ₀` of their shared vocabulary `L₀ = symbSublang (F₁∩F₂) (R₁∩R₂)`:
`θ₀` holds in the `L₀`-reduct of every model of `ψ₁` and fails in the `L₀`-reduct of every model
of `ψ₂`.

```
craig_pcSeparation_relational [L.IsRelational] :
  Sentenceω.Entails ψ₁ ψ₂.not →
    ∃ θ₀ : (symbSublang (ψ₁.functionsIn ∩ ψ₂.functionsIn)
                        (ψ₁.relationsIn ∩ ψ₂.relationsIn)).Sentenceω,
      (∀ M ⊨ ψ₁, the L₀-reduct of M realizes θ₀) ∧
      (∀ M ⊨ ψ₂, the L₀-reduct of M refutes θ₀)
```

This is the `#8`-side deliverable consumed by `#10`; `#10` owns the general PC-class packaging and
may re-express the shared vocabulary through its own `Language`-inclusion representation.  The
derivation is the audited one: interpolate `ψ₁ ⊨ ¬ψ₂`, whose interpolant `θ` has symbols in the
intersection (`functionsIn_not`/`relationsIn_not` strip the negation), then `restrictSymbols` it
into `L₀` and read both directions off the reduct realization bridge (`realize_mapLanguage`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-- **Craig separation (PC-separation), relational.** If `ψ₁` and `ψ₂` have no common model
(`ψ₁ ⊨ ¬ψ₂`), a single shared-vocabulary sentence `θ₀` separates them: it holds in the
shared-vocabulary reduct of every model of `ψ₁` and fails in that of every model of `ψ₂`. -/
theorem craig_pcSeparation_relational [L.IsRelational] (ψ₁ ψ₂ : L.Sentenceω)
    (h : Sentenceω.Entails ψ₁ ψ₂.not) :
    ∃ θ₀ : (symbSublang (ψ₁.functionsIn ∩ ψ₂.functionsIn)
        (ψ₁.relationsIn ∩ ψ₂.relationsIn)).Sentenceω,
      (∀ (M : Type) [L.Structure M] [Nonempty M], Sentenceω.Realize ψ₁ M →
          @Sentenceω.Realize (symbSublang (ψ₁.functionsIn ∩ ψ₂.functionsIn)
            (ψ₁.relationsIn ∩ ψ₂.relationsIn)) θ₀ M
            ((symbSublangIncl _ _).reduct M)) ∧
      (∀ (M : Type) [L.Structure M] [Nonempty M], Sentenceω.Realize ψ₂ M →
          ¬ @Sentenceω.Realize (symbSublang (ψ₁.functionsIn ∩ ψ₂.functionsIn)
            (ψ₁.relationsIn ∩ ψ₂.relationsIn)) θ₀ M
            ((symbSublangIncl _ _).reduct M)) := by
  obtain ⟨θ, hθF, hθR, hE1, hE2⟩ := craig_interpolation_relational ψ₁ ψ₂.not h
  rw [BoundedFormulaω.functionsIn_not] at hθF
  rw [BoundedFormulaω.relationsIn_not] at hθR
  set F₀ : Set (Σ n, L.Functions n) := ψ₁.functionsIn ∩ ψ₂.functionsIn with hF₀
  set R₀ : Set (Σ n, L.Relations n) := ψ₁.relationsIn ∩ ψ₂.relationsIn with hR₀
  refine ⟨θ.restrictSymbols hθF hθR, ?_, ?_⟩
  · intro M instM neM hψ₁
    let instM' : (symbSublang (L := L) F₀ R₀).Structure M := (symbSublangIncl F₀ R₀).reduct M
    have : (symbSublangIncl F₀ R₀).IsExpansionOn M :=
      LHom.isExpansionOn_reduct (symbSublangIncl F₀ R₀) M
    have hiff := BoundedFormulaω.realize_mapLanguage (symbSublangIncl F₀ R₀)
      (θ.restrictSymbols hθF hθR) (Empty.elim : Empty → M) Fin.elim0
    rw [BoundedFormulaω.mapLanguage_restrictSymbols] at hiff
    exact hiff.mp ((Sentenceω.entails_iff.mp hE1) M hψ₁)
  · intro M instM neM hψ₂ hcon
    let instM' : (symbSublang (L := L) F₀ R₀).Structure M := (symbSublangIncl F₀ R₀).reduct M
    have : (symbSublangIncl F₀ R₀).IsExpansionOn M :=
      LHom.isExpansionOn_reduct (symbSublangIncl F₀ R₀) M
    have hiff := BoundedFormulaω.realize_mapLanguage (symbSublangIncl F₀ R₀)
      (θ.restrictSymbols hθF hθR) (Empty.elim : Empty → M) Fin.elim0
    rw [BoundedFormulaω.mapLanguage_restrictSymbols] at hiff
    have hMnot := (Sentenceω.entails_iff.mp hE2) M (hiff.mpr hcon)
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at hMnot
    exact hMnot hψ₂

end FirstOrder.Language

end

end _Consolidated_007

-- Source: InfinitaryLogic.Methods.LopezEscobar.PCSentence
section _Consolidated_008

/-!
# Assembly and graph translation: the PC sentence (issue #10, Unit 2b)

The side-parametric functional sentence — `functionalTheta` mapped into the tagged `KLang`
along the left or right witness embedding — and its relationalized PC form

`pcSentence side T = graphAxioms (sideFunsSet side) ⊓ relationalizeFormula
(functionalPCSentence side T)`.

Acceptance gates (audit v2, Unit 2b):

* `graphExpansion_realizes_pcSentence` — graph expansions of functional models satisfy the
  PC sentence;
* `reconstruct_realizes_functionalPCSentence` — reconstruction from any model of the PC
  sentence satisfies the functional sentence;
* `functionsIn_pcSentence` — the PC sentence has **no** function symbols;
* `relationsIn_pcSentence_subset` — its relation symbols lie in the graph images of base
  symbols plus that side's tagged witness symbols;
* the support lemmas discharge the `occurrence_intersection_base` hypotheses directly, and
  `pcSentence_relationsIn_inter` is the two-presentation intersection bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}}

/-! ## Sides -/

/-- The two PC presentations. -/
inductive PCSide | left | right

variable (L) in
/-- The side embedding: base symbols in place, the witness copy tagged left or right. -/
def sideEmb : PCSide → (MidLang L →ᴸ KLang L)
  | .left => LHom.sumMap (LHom.id L) LHom.sumInl
  | .right => LHom.sumMap (LHom.id L) LHom.sumInr

variable (L) in
/-- That side's tagged witness function symbols. -/
def sideWitnessFuns : PCSide → Set (Σ n, (KLang L).Functions n)
  | .left => leftFuns L
  | .right => rightFuns L

variable (L) in
/-- That side's tagged witness relation symbols. -/
def sideWitnessRels : PCSide → Set (Σ n, (KLang L).Relations n)
  | .left => leftRels L
  | .right => rightRels L

variable (L) in
/-- The function symbols a side may mention: base plus its witness copy. -/
def sideFunsSet (side : PCSide) : Set (Σ n, (KLang L).Functions n) :=
  baseFuns L ∪ sideWitnessFuns L side

instance [Countable (Σ n, L.Functions n)] (side : PCSide) :
    Countable ↥(sideFunsSet L side) := by
  cases side <;>
    exact ((Set.countable_range _).union (Set.countable_range _)).to_subtype

/-- Every mid-language function symbol lands in base-or-side. -/
theorem sideEmb_onFunction_mem (side : PCSide) (p : Σ n, (MidLang L).Functions n) :
    (⟨p.1, (sideEmb L side).onFunction p.2⟩ : Σ n, (KLang L).Functions n) ∈
      baseFuns L ∪ sideWitnessFuns L side := by
  obtain ⟨n, f⟩ := p
  cases side <;> cases f with
  | inl f => exact Or.inl ⟨⟨n, f⟩, rfl⟩
  | inr w => exact Or.inr ⟨⟨n, w⟩, rfl⟩

/-- Every mid-language relation symbol lands in base-or-side. -/
theorem sideEmb_onRelation_mem (side : PCSide) (p : Σ n, (MidLang L).Relations n) :
    (⟨p.1, (sideEmb L side).onRelation p.2⟩ : Σ n, (KLang L).Relations n) ∈
      baseRels L ∪ sideWitnessRels L side := by
  obtain ⟨n, r⟩ := p
  cases side <;> cases r with
  | inl r => exact Or.inl ⟨⟨n, r⟩, rfl⟩
  | inr w => exact Or.inr ⟨⟨n, w⟩, rfl⟩

/-! ## The side-parametric functional sentence and its support -/

variable (L) in
/-- **The side-parametric functional PC sentence**: `functionalTheta` mapped into the
tagged language along the side's embedding — defined once, instantiated twice. -/
noncomputable def functionalPCSentence [Countable (Σ l, L.Relations l)] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) : (KLang L).Sentenceω :=
  (functionalTheta L T).mapLanguage (sideEmb L side)

theorem functionsIn_functionalPCSentence [Countable (Σ l, L.Relations l)] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (functionalPCSentence L side T).functionsIn ⊆ baseFuns L ∪ sideWitnessFuns L side := by
  rw [functionalPCSentence, BoundedFormulaω.functionsIn_mapLanguage]
  rintro p ⟨q, -, rfl⟩
  exact sideEmb_onFunction_mem side q

theorem relationsIn_functionalPCSentence [Countable (Σ l, L.Relations l)] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (functionalPCSentence L side T).relationsIn ⊆ baseRels L ∪ sideWitnessRels L side := by
  rw [functionalPCSentence, BoundedFormulaω.relationsIn_mapLanguage]
  rintro p ⟨q, -, rfl⟩
  exact sideEmb_onRelation_mem side q

/-! ## The PC sentence -/

variable (L) in
/-- **The PC sentence** of a side: that side's graph axioms conjoined with the
relationalized functional sentence. -/
noncomputable def pcSentence [Countable (Σ l, L.Relations l)]
    [Countable (Σ n, L.Functions n)] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (graphLanguage (KLang L)).Sentenceω :=
  (graphAxioms (sideFunsSet L side)).and
    (relationalizeFormula (functionalPCSentence L side T))

variable [Countable (Σ l, L.Relations l)] [Countable (Σ n, L.Functions n)]

/-- Realizing the PC sentence splits into the two conjuncts. -/
theorem realize_pcSentence_iff {N : Type} [(graphLanguage (KLang L)).Structure N]
    (side : PCSide) (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    Sentenceω.Realize (pcSentence L side T) N ↔
      (Sentenceω.Realize (graphAxioms (sideFunsSet L side)) N ∧
        Sentenceω.Realize (relationalizeFormula (functionalPCSentence L side T)) N) := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [pcSentence, BoundedFormulaω.realize_and]
  rfl

/-- **Gate (a)**: the graph expansion of a functional model satisfies the PC sentence. -/
theorem graphExpansion_realizes_pcSentence {M : Type} [Nonempty M]
    [instM : (KLang L).Structure M] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hreal : Sentenceω.Realize (functionalPCSentence L side T) M) :
    @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L side T) M
      (graphExpansion (KLang L) M) := by
  let := graphExpansion (KLang L) M
  rw [realize_pcSentence_iff]
  exact ⟨graphExpansion_realizes_graphAxioms _ M,
    (realize_relationalizeFormula _ _ _).mpr hreal⟩

/-- **Gate (b)**: the reconstruction of any model of the PC sentence's conjuncts satisfies
the functional sentence. -/
theorem reconstruct_realizes_functionalPCSentence {N : Type} [Nonempty N]
    [(graphLanguage (KLang L)).Structure N] (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hAx : Sentenceω.Realize (graphAxioms (sideFunsSet L side)) N)
    (hrel : Sentenceω.Realize (relationalizeFormula (functionalPCSentence L side T)) N) :
    @Sentenceω.Realize (KLang L) (functionalPCSentence L side T) N
      (reconstructStructure (sideFunsSet L side) hAx) :=
  (realize_relationalize_reconstruct hAx _
    (functionsIn_functionalPCSentence side T) Empty.elim Fin.elim0).mp hrel

/-- **Gate (c)**: the PC sentence has no function symbols. -/
theorem functionsIn_pcSentence (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (pcSentence L side T).functionsIn = ∅ :=
  BoundedFormulaω.functionsIn_of_isRelational _

/-- **Gate (d)**: the PC sentence's relation symbols lie in the graph images of the base
symbols plus that side's tagged witness symbols. -/
theorem relationsIn_pcSentence (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (pcSentence L side T).relationsIn ⊆
      relSym (KLang L) (sideFunsSet L side) (baseRels L ∪ sideWitnessRels L side) := by
  rw [pcSentence, BoundedFormulaω.relationsIn_and, relationsIn_graphAxioms,
    relationsIn_relationalizeFormula]
  rintro p (hp | hp)
  · exact Set.mem_union_right _ hp
  · rcases hp with hp | hp
    · rcases hp with ⟨q, hq, rfl⟩
      exact Set.mem_union_left _
        (Set.mem_image_of_mem _ (relationsIn_functionalPCSentence side T hq))
    · rcases hp with ⟨q, hq, rfl⟩
      exact Set.mem_union_right _
        (Set.mem_image_of_mem _ (Set.union_subset_union_right _
          (fun _ h => h) (functionsIn_functionalPCSentence side T hq)))

/-- **Gate (e)**: the two presentations' relation symbols meet only in graph images of base
symbols — no witness symbol survives. -/
theorem pcSentence_relationsIn_inter
    (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (pcSentence L .left T₀).relationsIn ∩ (pcSentence L .right T₁).relationsIn ⊆
      relSym (KLang L) (baseFuns L) (baseRels L) := by
  have hFinter : sideFunsSet L .left ∩ sideFunsSet L .right ⊆ baseFuns L := by
    rintro p ⟨h0, h1⟩
    rcases h0 with hb | hl
    · exact hb
    · rcases h1 with hb | hr
      · exact hb
      · have hdisj := leftFuns_inter_rightFuns L
        rw [Set.eq_empty_iff_forall_notMem] at hdisj
        exact absurd ⟨hl, hr⟩ (hdisj p)
  have hRinter : (baseRels L ∪ sideWitnessRels L .left) ∩
      (baseRels L ∪ sideWitnessRels L .right) ⊆ baseRels L := by
    rintro p ⟨h0, h1⟩
    rcases h0 with hb | hl
    · exact hb
    · rcases h1 with hb | hr
      · exact hb
      · have hdisj := leftRels_inter_rightRels L
        rw [Set.eq_empty_iff_forall_notMem] at hdisj
        exact absurd ⟨hl, hr⟩ (hdisj p)
  rintro p ⟨hp0, hp1⟩
  have hp0' := relationsIn_pcSentence (L := L) .left T₀ hp0
  have hp1' := relationsIn_pcSentence (L := L) .right T₁ hp1
  have hmem : p ∈ relSym (KLang L)
      (sideFunsSet L .left ∩ sideFunsSet L .right)
      ((baseRels L ∪ sideWitnessRels L .left) ∩ (baseRels L ∪ sideWitnessRels L .right)) := by
    rw [← relSym_inter]
    exact ⟨hp0', hp1'⟩
  exact Set.union_subset_union (Set.image_mono hRinter) (Set.image_mono hFinter) hmem

end FirstOrder.Language

end

end _Consolidated_008

-- Source: InfinitaryLogic.Methods.LopezEscobar.StandardModel
section _Consolidated_009

/-!
# The standard functional model and the forward presentation (issue #10, Unit 3a)

The graph-language **code reduct** along the base embedding, and the **standard functional
expansion** on `ℕ` built from a base code `c` and a branch `g`:

* `c^M = 0`, `s^M = succ` (so `numMap = id`);
* `f^M n = 1` exactly when `queryCode c n = true`;
* `g^M = g`;
* base relations read off `c`;
* `tree n` interpreted by `T n`, with `false` outside bit-coded first halves.

Forward acceptance gate (`subset_pcClass`): `c ∈ B → ∃ d, codeReduct d = c ∧
d ∈ ModelsOf (pcSentence side T)` — **without** `IsomorphismInvariant`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-! ## The code reduct -/

/-- The base-language code reduct of a `graphLanguage (KLang L)`-code: read each base query
through the graph-language image `G_base(Sum.inl R)` of the base relation. -/
def codeReduct (d : StructureSpace (graphLanguage (KLang L))) : StructureSpace L :=
  fun q => d ⟨⟨q.1.1, GraphRelation.base (Sum.inl q.1.2)⟩, q.2⟩

omit [Countable (Σ l, L.Relations l)] in
/-- Compatibility with decoded structures: the reduct code's relations are the base graph
relations of the decoded structure. -/
theorem codeReduct_toStructure {d : StructureSpace (graphLanguage (KLang L))} {l : ℕ}
    (R : L.Relations l) (v : Fin l → ℕ) :
    @Structure.RelMap L ℕ (codeReduct d).toStructure l R v ↔
      @Structure.RelMap (graphLanguage (KLang L)) ℕ d.toStructure l
        (GraphRelation.base (Sum.inl R)) v :=
  Iff.rfl

/-! ## The standard functional structure -/

namespace LopezStd

/-- Decode a `{0,1}`-valued numeral back to a bit. -/
def decodeBit (m : ℕ) : Bool := decide (m = 1)

@[simp] theorem decodeBit_cond (b : Bool) : decodeBit (cond b 1 0) = b := by
  cases b <;> rfl

/-- The first-half `Fin (2n)` index of `i : Fin n`. -/
def firstIdx (n : ℕ) (i : Fin n) : Fin (2 * n) := ⟨(i : ℕ), by omega⟩

/-- The second-half `Fin (2n)` index of `i : Fin n`. -/
def secondIdx (n : ℕ) (i : Fin n) : Fin (2 * n) := ⟨n + (i : ℕ), by omega⟩

variable (c : StructureSpace L) (g : ℕ → ℕ)
  (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))

/-- The witness function interpretation on `ℕ`: `c ↦ 0`, `s ↦ succ`, `f ↦` the query bit,
`g ↦` the branch. -/
noncomputable def wFun : {k : ℕ} → WitnessFun k → (Fin k → ℕ) → ℕ
  | _, .c, _ => 0
  | _, .s, a => a 0 + 1
  | _, .f, a => cond (queryCode c (a 0)) 1 0
  | _, .g, a => g (a 0)

/-- The witness (tree) relation interpretation on `ℕ`: `tree n` decodes the first half as
bits, the second half as `τ`, and asks membership in `T n`. -/
def wRel : {k : ℕ} → WitnessRel k → (Fin k → ℕ) → Prop
  | _, .tree n, u =>
      ((fun i : Fin n => decodeBit (u (firstIdx n i))), (fun i : Fin n => u (secondIdx n i)))
        ∈ T n

/-- **The standard `MidLang L`-structure** on `ℕ` from a code `c`, branch `g`, tree `T`. -/
@[reducible] noncomputable def standardMid : (MidLang L).Structure ℕ where
  funMap {_} f a :=
    match f with
    | Sum.inl f' => isEmptyElim f'
    | Sum.inr w => wFun c g w a
  RelMap {k} r a :=
    match r with
    | Sum.inl R => c ⟨⟨k, R⟩, a⟩ = true
    | Sum.inr w => wRel T w a

/-- **The standard `KLang L`-structure** on `ℕ`: both witness copies interpreted identically,
so its reduct along either side's embedding is `standardMid`. -/
@[reducible] noncomputable def standardK : (KLang L).Structure ℕ where
  funMap {_} f a :=
    match f with
    | Sum.inl f' => isEmptyElim f'
    | Sum.inr (Sum.inl w) => wFun c g w a
    | Sum.inr (Sum.inr w) => wFun c g w a
  RelMap {k} r a :=
    match r with
    | Sum.inl R => c ⟨⟨k, R⟩, a⟩ = true
    | Sum.inr (Sum.inl w) => wRel T w a
    | Sum.inr (Sum.inr w) => wRel T w a

/-! ### Reductions of the semantic maps in the standard model -/

theorem sMap_std (x : ℕ) : @sMap L ℕ (standardMid c g T) x = x + 1 := rfl

theorem numMap_std (m : ℕ) : @numMap L ℕ (standardMid c g T) m = m := by
  induction m with
  | zero => rfl
  | succ m ih => exact congrArg (· + 1) ih

theorem fMap_std (x : ℕ) :
    @fMap L ℕ (standardMid c g T) x = cond (queryCode c x) 1 0 := rfl

theorem gMap_std (x : ℕ) : @gMap L ℕ (standardMid c g T) x = g x := rfl

/-! ### The tree tuple / path tuple extractions -/

theorem treeTuple_firstIdx (n : ℕ) (σ : Fin n → Bool) (τ : Fin n → ℕ) (i : Fin n) :
    @treeTuple L ℕ (standardMid c g T) n σ τ (firstIdx n i) = cond (σ i) 1 0 := by
  have h : ((firstIdx n i : Fin (2 * n)) : ℕ) < n := i.2
  show (if h : ((firstIdx n i : Fin (2 * n)) : ℕ) < n
      then @numMap L ℕ (standardMid c g T) (cond (σ ⟨_, h⟩) 1 0)
      else @numMap L ℕ (standardMid c g T) (τ ⟨_, _⟩)) = _
  rw [dite_eq_left h, numMap_std]
  congr 1

theorem treeTuple_secondIdx (n : ℕ) (σ : Fin n → Bool) (τ : Fin n → ℕ) (i : Fin n) :
    @treeTuple L ℕ (standardMid c g T) n σ τ (secondIdx n i) = τ i := by
  have h : ¬ ((secondIdx n i : Fin (2 * n)) : ℕ) < n := by
    show ¬ n + (i : ℕ) < n; omega
  show (if h : ((secondIdx n i : Fin (2 * n)) : ℕ) < n
      then @numMap L ℕ (standardMid c g T) (cond (σ ⟨_, h⟩) 1 0)
      else @numMap L ℕ (standardMid c g T) (τ ⟨((secondIdx n i : Fin (2 * n)) : ℕ) - n, _⟩)) = _
  rw [dite_eq_right h, numMap_std]
  congr 1
  apply Fin.ext
  show n + (i : ℕ) - n = (i : ℕ)
  omega

theorem pathTuple_firstIdx (n : ℕ) (i : Fin n) :
    @pathTuple L ℕ (standardMid c g T) n (firstIdx n i) = cond (queryCode c (i : ℕ)) 1 0 := by
  have h : ((firstIdx n i : Fin (2 * n)) : ℕ) < n := i.2
  show (if ((firstIdx n i : Fin (2 * n)) : ℕ) < n
      then @fMap L ℕ (standardMid c g T) (@numMap L ℕ (standardMid c g T) _)
      else _) = _
  rw [ite_eq_left h, numMap_std, fMap_std]
  rfl

theorem pathTuple_secondIdx (n : ℕ) (i : Fin n) :
    @pathTuple L ℕ (standardMid c g T) n (secondIdx n i) = g (i : ℕ) := by
  have h : ¬ ((secondIdx n i : Fin (2 * n)) : ℕ) < n := by
    show ¬ n + (i : ℕ) < n; omega
  show (if ((secondIdx n i : Fin (2 * n)) : ℕ) < n then _
      else @gMap L ℕ (standardMid c g T)
        (@numMap L ℕ (standardMid c g T) (((secondIdx n i : Fin (2 * n)) : ℕ) - n))) = _
  rw [ite_eq_right h, numMap_std, gMap_std]
  congr 1
  show n + (i : ℕ) - n = (i : ℕ)
  omega

/-! ### The standard model satisfies Θ -/

theorem standardMid_models
    (hbranch : ∀ n : ℕ,
      ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g (i : ℕ))) ∈ T n) :
    @Sentenceω.Realize (MidLang L) (functionalTheta L T) ℕ (standardMid c g T) := by
  let := standardMid c g T
  rw [realize_functionalTheta]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- omegaAxioms
    rw [realize_omegaAxioms]
    refine ⟨fun x y hxy => ?_, fun x hx => ?_, fun x => ⟨x, ?_⟩⟩
    · rw [sMap_std, sMap_std] at hxy; omega
    · rw [sMap_std, numMap_std] at hx; omega
    · rw [numMap_std]
  · -- bitAxiom
    rw [realize_bitAxiom]
    intro x
    simp only [fMap_std, numMap_std]
    cases queryCode c x <;> simp
  · -- codeAxiom
    rw [realize_codeAxiom]
    intro q
    simp only [fMap_std, numMap_std]
    show (c q = true) ↔ cond (queryCode c (queryEmbedding q)) 1 0 = 1
    rw [queryCode_embedding]
    cases c q <;> simp
  · -- defaultAxiom
    rw [realize_defaultAxiom]
    intro n hn
    simp only [fMap_std, numMap_std, queryCode_of_notMem_range _ hn]
    rfl
  · -- treeDiagram
    rw [realize_treeDiagram]
    intro n σ τ
    show wRel T (WitnessRel.tree n) (treeTuple L ℕ n σ τ) ↔ _
    show ((fun i : Fin n => decodeBit (treeTuple L ℕ n σ τ (firstIdx n i))),
      (fun i : Fin n => treeTuple L ℕ n σ τ (secondIdx n i))) ∈ T n ↔ _
    rw [show (fun i : Fin n => decodeBit (treeTuple L ℕ n σ τ (firstIdx n i))) = σ from
        funext fun i => by rw [treeTuple_firstIdx, decodeBit_cond],
      show (fun i : Fin n => treeTuple L ℕ n σ τ (secondIdx n i)) = τ from
        funext fun i => treeTuple_secondIdx c g T n σ τ i]
  · -- pathAxiom
    rw [realize_pathAxiom]
    intro n
    show wRel T (WitnessRel.tree n) (pathTuple L ℕ n)
    show ((fun i : Fin n => decodeBit (pathTuple L ℕ n (firstIdx n i))),
      (fun i : Fin n => pathTuple L ℕ n (secondIdx n i))) ∈ T n
    rw [show (fun i : Fin n => decodeBit (pathTuple L ℕ n (firstIdx n i)))
          = (fun i : Fin n => queryCode c (i : ℕ)) from
        funext fun i => by rw [pathTuple_firstIdx, decodeBit_cond],
      show (fun i : Fin n => pathTuple L ℕ n (secondIdx n i))
          = (fun i : Fin n => g (i : ℕ)) from
        funext fun i => pathTuple_secondIdx c g T n i]
    exact hbranch n

/-! ### Lifting to `KLang` and graph-expanding -/

/-- `sideEmb` is an expansion of `standardK` onto `standardMid`. -/
theorem sideEmb_isExpansionOn (side : PCSide) :
    @LHom.IsExpansionOn (MidLang L) (KLang L) (sideEmb L side) ℕ (standardMid c g T)
      (standardK c g T) := by
  let := standardMid c g T
  let := standardK c g T
  constructor
  · intro k f a
    cases side <;> cases f with
    | inl f' => exact isEmptyElim f'
    | inr w => rfl
  · intro k r a
    cases side <;> cases r with
    | inl R => rfl
    | inr w => rfl

theorem standardK_models_pc (side : PCSide)
    (hbranch : ∀ n : ℕ,
      ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g (i : ℕ))) ∈ T n) :
    @Sentenceω.Realize (KLang L) (functionalPCSentence L side T) ℕ (standardK c g T) := by
  let := standardMid c g T
  let := standardK c g T
  have := sideEmb_isExpansionOn c g T side
  rw [functionalPCSentence]
  exact (BoundedFormulaω.realize_mapLanguage (sideEmb L side) (functionalTheta L T)
    (Empty.elim : Empty → ℕ) Fin.elim0).mpr (standardMid_models c g T hbranch)

/-! ### The forward code and its two properties -/

/-- The forward code: the encoded graph expansion of the standard `KLang` model (independent
of the side). -/
noncomputable def forwardCode : StructureSpace (graphLanguage (KLang L)) :=
  letI := standardK c g T
  StructureSpaceOn.ofStructure (graphExpansion (KLang L) ℕ)

theorem forwardCode_toStructure :
    (forwardCode c g T).toStructure = @graphExpansion (KLang L) ℕ (standardK c g T) := by
  apply Structure.ext
  · funext k f a; exact isEmptyElim f
  · funext k r a
    exact propext (StructureSpaceOn.toStructure_ofStructure
      (@graphExpansion (KLang L) ℕ (standardK c g T)) r a)

theorem forwardCode_mem_modelsOf (side : PCSide)
    (hbranch : ∀ n : ℕ,
      ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g (i : ℕ))) ∈ T n) :
    forwardCode c g T ∈ ModelsOf (pcSentence L side T) := by
  let := standardK c g T
  show @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L side T) ℕ
    (forwardCode c g T).toStructure
  rw [forwardCode_toStructure]
  exact graphExpansion_realizes_pcSentence side T (standardK_models_pc c g T side hbranch)

theorem codeReduct_forwardCode :
    codeReduct (forwardCode c g T) = c := by
  let := standardK c g T
  funext q
  rw [Bool.eq_iff_iff]
  show (forwardCode c g T) ⟨⟨q.1.1, GraphRelation.base (Sum.inl q.1.2)⟩, q.2⟩ = true ↔ c q = true
  rw [← StructureSpace.relMap_toStructure (forwardCode c g T)
      (GraphRelation.base (Sum.inl q.1.2)) q.2,
    forwardCode_toStructure]
  -- `graphExpansion_relMap_base` is itself `Iff.rfl` and its structure instance no longer matches
  -- the one left by `forwardCode_toStructure`; the closing `Iff.rfl` covers it.
  exact Iff.rfl

end LopezStd

/-! ## The forward presentation -/

open LopezStd in
/-- **Forward gate** (`subset_pcClass`): if `T` characterizes `B` by branches (Unit 0), then
every code of `B` is the base reduct of a model of the PC sentence.  No `IsomorphismInvariant`. -/
theorem subset_pcClass {B : Set (StructureSpace L)} (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T n) :
    B ⊆ codeReduct '' ModelsOf (pcSentence L side T) := by
  intro c hc
  obtain ⟨g, hbranch⟩ := (hT c).mp hc
  exact ⟨forwardCode c g T, forwardCode_mem_modelsOf c g T side hbranch,
    codeReduct_forwardCode c g T⟩

end FirstOrder.Language

end

end _Consolidated_009

-- Source: InfinitaryLogic.Methods.LopezEscobar.CodeClass
section _Consolidated_010

/-!
# Reconstruction and the code-class equality (issue #10, Unit 3b)

The converse of Unit 3a: reconstruct the functional `KLang`-structure from a model of the PC
sentence, read a branch off it, and land the base reduct back in `B` — **the only place**
`IsomorphismInvariant` is consumed.  The endpoints:

* `pcClass_subset` (needs invariance) — `codeReduct '' ModelsOf (pcSentence side T) ⊆ B`;
* `subset_pcClass` (Unit 3a, no invariance) — `B ⊆ codeReduct '' ModelsOf (pcSentence side T)`;
* `pcClass_eq` (needs invariance) — the code-class equality
  `codeReduct '' ModelsOf (pcSentence side T) = B`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

instance instCountableFunctionsOfRelational : Countable (Σ n, L.Functions n) := by
  have : IsEmpty (Σ n, L.Functions n) := ⟨fun p => (‹L.IsRelational› p.1).false p.2⟩
  infer_instance

/-- **Converse gate, through an invariant envelope**: the base reducts of the PC class lie in any
isomorphism-invariant `W ⊇ B`.  This is the sole consumer of `IsomorphismInvariant`.

`B` itself need **not** be invariant, which is what makes this usable for an arbitrary analytic
family: a sentence-defined reduct class is always invariant, so `codeReduct '' ModelsOf Θ = B` is
unachievable for non-invariant `B`, but the sandwich

```
B ⊆ codeReduct '' ModelsOf Θ ⊆ W
```

is available for every invariant `W ⊇ B` and is what boundedness arguments actually consume.
`pcClass_subset` is the specialization `W := B`. -/
theorem pcClass_subset_of_invariant_superset {B W : Set (StructureSpace L)} (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T n)
    (hBW : B ⊆ W) (hWinv : IsomorphismInvariant W) :
    codeReduct '' ModelsOf (pcSentence L side T) ⊆ W := by
  rintro _ ⟨d, hd, rfl⟩
  -- the decoded graph-language model and its two conjuncts
  let Nstar : (graphLanguage (KLang L)).Structure ℕ := d.toStructure
  obtain ⟨hAx, hrel⟩ := (realize_pcSentence_iff side T).mp hd
  -- reconstruct the functional structures
  let Kstar : (KLang L).Structure ℕ := reconstructStructure (sideFunsSet L side) hAx
  let Mstar : (MidLang L).Structure ℕ := (sideEmb L side).reduct ℕ
  have hM : @Sentenceω.Realize (MidLang L) (functionalTheta L T) ℕ Mstar := by
    have h1 := reconstruct_realizes_functionalPCSentence side T hAx hrel
    rw [functionalPCSentence] at h1
    exact (BoundedFormulaω.realize_mapLanguage (sideEmb L side) (functionalTheta L T)
      (Empty.elim : Empty → ℕ) Fin.elim0).mp h1
  obtain ⟨homega, hbitR, hcode, hdef, htreeR, hpathR⟩ := (realize_functionalTheta T).mp hM
  have hbit := (realize_bitAxiom (L := L)).mp hbitR
  have htree := (realize_treeDiagram (L := L) T).mp htreeR
  have hpath := (realize_pathAxiom (L := L)).mp hpathR
  -- the numeral bijection and the read-off branch
  have hν := numMap_bijective homega
  set νEquiv := Equiv.ofBijective (numMap L ℕ) hν with hνEdef
  set ĝ : ℕ → ℕ := fun n => νEquiv.symm (gMap L ℕ (numMap L ℕ n)) with hĝdef
  have hνcoe : ∀ x, νEquiv x = numMap L ℕ x := fun x => Equiv.ofBijective_apply _ _ _
  have hg : ∀ k, numMap L ℕ (ĝ k) = gMap L ℕ (numMap L ℕ k) := fun k => by
    rw [hĝdef, ← hνcoe]; exact νEquiv.apply_symm_apply _
  -- the KEY base-relation identity
  have KEY : ∀ {l : ℕ} (R : L.Relations l) (v : Fin l → ℕ),
      @Structure.RelMap L ℕ (codeReduct d).toStructure l R v ↔
        @Structure.RelMap (MidLang L) ℕ Mstar l (Sum.inl R) v := by
    intro l R v
    have hOnRel : (sideEmb L side).onRelation (Sum.inl R)
        = (Sum.inl R : (KLang L).Relations l) := by cases side <;> rfl
    rw [codeReduct_toStructure]
    show @Structure.RelMap (graphLanguage (KLang L)) ℕ Nstar l (GraphRelation.base (Sum.inl R)) v
      ↔ @Structure.RelMap (KLang L) ℕ Kstar l ((sideEmb L side).onRelation (Sum.inl R)) v
    rw [hOnRel]
    exact (reconstruct_relMap_base hAx (Sum.inl R) v).symm
  -- every prefix of (queryCode (pulledCode), ĝ) is in T
  have hbr : ∀ m, ((fun i : Fin m => queryCode (pulledCode L ℕ) (i : ℕ)),
      (fun i : Fin m => ĝ (i : ℕ))) ∈ T m := by
    intro m
    have hpt : @pathTuple L ℕ Mstar m
        = @treeTuple L ℕ Mstar m (fun i : Fin m => queryCode (pulledCode L ℕ) (i : ℕ))
          (fun i : Fin m => ĝ (i : ℕ)) := by
      funext i
      by_cases hi : (i : ℕ) < m
      · show (if (i : ℕ) < m then @fMap L ℕ Mstar (@numMap L ℕ Mstar (i : ℕ)) else _)
            = (if h : (i : ℕ) < m
              then @numMap L ℕ Mstar (cond ((fun j : Fin m =>
                queryCode (pulledCode L ℕ) (j : ℕ)) ⟨(i : ℕ), h⟩) 1 0) else _)
        rw [ite_eq_left hi, dite_eq_left hi]
        show @fMap L ℕ Mstar (@numMap L ℕ Mstar (i : ℕ))
          = @numMap L ℕ Mstar (cond (queryCode (pulledCode L ℕ) (i : ℕ)) 1 0)
        by_cases hq : queryCode (pulledCode L ℕ) (i : ℕ) = true
        · rw [hq]
          exact (fBit_eq_queryCode homega hcode hdef (i : ℕ)).mpr hq
        · simp only [Bool.not_eq_true] at hq
          rw [hq]
          rcases hbit (@numMap L ℕ Mstar (i : ℕ)) with h0 | h1
          · exact h0
          · exact absurd ((fBit_eq_queryCode homega hcode hdef (i : ℕ)).mp h1)
              (by rw [hq]; simp only [Bool.false_eq_true, not_false_eq_true])
      · show (if (i : ℕ) < m then _
              else @gMap L ℕ Mstar (@numMap L ℕ Mstar ((i : ℕ) - m)))
            = (if h : (i : ℕ) < m then _
              else @numMap L ℕ Mstar ((fun j : Fin m => ĝ (j : ℕ)) ⟨(i : ℕ) - m, by omega⟩))
        rw [ite_eq_right hi, dite_eq_right hi]
        show @gMap L ℕ Mstar (@numMap L ℕ Mstar ((i : ℕ) - m)) = @numMap L ℕ Mstar (ĝ ((i : ℕ) - m))
        rw [hg]
    have hp := hpath m
    rw [hpt] at hp
    exact (htree m _ _).mp hp
  have hpB : pulledCode L ℕ ∈ B := (hT (pulledCode L ℕ)).mpr ⟨ĝ, hbr⟩
  -- transport back along ν to the reduct code, then invoke invariance
  let : L.Structure ℕ := (codeReduct d).toStructure
  have hcodeeq : StructureSpaceOn.encodeViaEquiv (L := L) (M := ℕ) (α := ℕ) νEquiv.symm
      = pulledCode L ℕ := by
    funext q
    obtain ⟨⟨l, R⟩, v⟩ := q
    -- The `MidLang L`-structure must be pinned to `Mstar`: left to instance synthesis it picks up
    -- the `letI` above and the pattern no longer matches the goal's `pulledCode L ℕ`.
    rw [Bool.eq_iff_iff, pulledCode_eq_true (inst := Mstar) ℕ ⟨⟨l, R⟩, v⟩,
      ← StructureSpaceOn.relMap_toStructure
        (StructureSpaceOn.encodeViaEquiv (L := L) νEquiv.symm) R v,
      StructureSpaceOn.toStructure_encodeViaEquiv_eq, Equiv.inducedStructure_RelMap, KEY]
    rw [show (⇑νEquiv.symm.symm ∘ v) = (fun i => @numMap L ℕ Mstar (v i)) from
      funext fun x => (DFunLike.congr_fun (_root_.Equiv.symm_symm νEquiv) (v x)).trans
        (hνcoe (v x))]
  have hiso := StructureSpaceOn.encodeViaEquiv_iso (L := L) (M := ℕ) νEquiv.symm
  rw [hcodeeq] at hiso
  -- the ONLY step that differs from the `W := B` case: land in `B`, cross to `W`, then transport
  exact (hWinv (codeReduct d) (pulledCode L ℕ) hiso).mpr (hBW hpB)

/-- **Converse gate** (`pcClass_subset`): the base reducts of the PC class lie in `B`, when `B`
itself is invariant.  The `W := B` specialization of
`pcClass_subset_of_invariant_superset`. -/
theorem pcClass_subset {B : Set (StructureSpace L)} (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T n)
    (hinv : IsomorphismInvariant B) :
    codeReduct '' ModelsOf (pcSentence L side T) ⊆ B :=
  pcClass_subset_of_invariant_superset side T hT subset_rfl hinv

/-- **The code-class equality** (needs invariance): the base reducts of the PC class are
exactly `B`. -/
theorem pcClass_eq {B : Set (StructureSpace L)} (side : PCSide)
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T n)
    (hinv : IsomorphismInvariant B) :
    codeReduct '' ModelsOf (pcSentence L side T) = B :=
  Set.Subset.antisymm (pcClass_subset side T hT hinv) (subset_pcClass side T hT)

end FirstOrder.Language

end

end _Consolidated_010

-- Source: InfinitaryLogic.Methods.LopezEscobar.PCMem
section _Consolidated_011

/-!
# The López–Escobar PC-class interface (issue #10, Unit 4 commit 1)

The base embedding `baseGraphEmb : L →ᴸ graphLanguage (KLang L)` (available because `L` is
relational), and the code compatibility theorem tying the abstract `PCMem` on `ℕ` to
membership in `codeReduct '' ModelsOf Θ`.  This freezes the PC-class interface independently
of López–Escobar's tree machinery.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- The base embedding of `L` into the relationalized `graphLanguage (KLang L)`: functions are
vacuous (`L` is relational), base relations go to their graph-language base image. -/
def baseGraphEmb : L →ᴸ graphLanguage (KLang L) where
  onFunction {_} f := isEmptyElim f
  onRelation {_} R := GraphRelation.base (Sum.inl R)

omit [Countable (Σ l, L.Relations l)] in
@[simp] theorem baseGraphEmb_onRelation {n : ℕ} (R : L.Relations n) :
    (baseGraphEmb (L := L)).onRelation R = GraphRelation.base (Sum.inl R) := rfl

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- The decoded structure of an encoded `graphLanguage (KLang L)`-structure is itself. -/
private theorem toStructure_ofStructure_graph (S' : (graphLanguage (KLang L)).Structure ℕ) :
    (StructureSpaceOn.ofStructure S').toStructure = S' := by
  apply Structure.ext
  · funext k f a; exact isEmptyElim f
  · funext k r a; exact propext (StructureSpaceOn.toStructure_ofStructure S' r a)

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- A `graphLanguage (KLang L)`-structure modelling `Θ` encodes to a code in `ModelsOf Θ`. -/
private theorem mem_modelsOf_ofStructure {Θ : (graphLanguage (KLang L)).Sentenceω}
    {S' : (graphLanguage (KLang L)).Structure ℕ}
    (h : @Sentenceω.Realize (graphLanguage (KLang L)) Θ ℕ S') :
    StructureSpaceOn.ofStructure S' ∈ ModelsOf Θ := by
  show @Sentenceω.Realize (graphLanguage (KLang L)) Θ ℕ
      (StructureSpaceOn.ofStructure S').toStructure
  rw [toStructure_ofStructure_graph]; exact h

omit [Countable (Σ l, L.Relations l)] in
/-- **Code compatibility**: a base code `c` is a base reduct of a model of `Θ` iff `ℕ` (as the
`L`-structure `c.toStructure`) is in the projective class of `Θ` along `baseGraphEmb`. -/
theorem pcMem_iff_mem_codeReduct_image (Θ : (graphLanguage (KLang L)).Sentenceω)
    (c : StructureSpace L) :
    c ∈ codeReduct '' ModelsOf Θ ↔
      @PCMem L (graphLanguage (KLang L)) baseGraphEmb Θ ℕ c.toStructure := by
  constructor
  · rintro ⟨d, hd, rfl⟩
    exact ⟨d.toStructure, @LHom.IsExpansionOn.mk L (graphLanguage (KLang L)) baseGraphEmb ℕ
      (codeReduct d).toStructure d.toStructure (fun {_} f _ => isEmptyElim f)
      (fun {_} R x => propext (codeReduct_toStructure (d := d) R x).symm), hd⟩
  · rintro ⟨S', hexp, hreal⟩
    let : L.Structure ℕ := c.toStructure
    refine ⟨StructureSpaceOn.ofStructure S', mem_modelsOf_ofStructure hreal, ?_⟩
    · funext q
      rw [Bool.eq_iff_iff]
      show (StructureSpaceOn.ofStructure S') ⟨⟨q.1.1, GraphRelation.base (Sum.inl q.1.2)⟩, q.2⟩
          = true ↔ c q = true
      rw [← StructureSpaceOn.relMap_toStructure (StructureSpaceOn.ofStructure S')
          (GraphRelation.base (Sum.inl q.1.2)) q.2, toStructure_ofStructure_graph,
        show @Structure.RelMap (graphLanguage (KLang L)) ℕ S' q.1.1
            (GraphRelation.base (Sum.inl q.1.2)) q.2
          = @Structure.RelMap L ℕ c.toStructure q.1.1 q.1.2 q.2
          from @LHom.IsExpansionOn.map_onRelation L (graphLanguage (KLang L)) baseGraphEmb ℕ
            c.toStructure S' hexp q.1.1 q.1.2 q.2]
      exact StructureSpace.relMap_toStructure c q.1.2 q.2

end FirstOrder.Language

end

end _Consolidated_011

-- Source: InfinitaryLogic.Methods.LopezEscobar.SharedDecoder
section _Consolidated_012

/-!
# The shared-symbol decoder (issue #10, Unit 5a)

Craig separation returns a sentence over the **shared vocabulary** of the two PC
presentations, namely `symbSublang` of the intersections of their occurrence sets.  Unit 2b's
`pcSentence_relationsIn_inter` already proves that this intersection contains only graph
images of base relation symbols, so the separator can be decoded straight back into `L` —
no detour through `KLang L` or `backTranslateFormula` is needed.

Contents:

* `sharedLang` — the Craig shared language, exactly as `craig_pcSeparation_relational`
  returns it for the two side sentences;
* `exists_base_of_mem_relSym` — under `L.IsRelational`, every symbol of
  `relSym (KLang L) (baseFuns L) (baseRels L)` is `GraphRelation.base (Sum.inl R)` for a base
  relation `R` of the same arity (the `baseFuns` branch is vacuous);
* `sharedToBase : sharedLang L T₀ T₁ →ᴸ L` — the decoder, with
  `sharedToBase_onRelation_spec` recovering the shared symbol from its base preimage;
* `realize_sharedToBase` — **the semantic square**: for every graph code `d`, a shared
  sentence holds in the sublanguage reduct of `d` iff its decoding holds in `codeReduct d`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-! ## The shared language -/

variable (L) in
/-- **The Craig shared language** of the two PC presentations: the two-sorted sublanguage of
`graphLanguage (KLang L)` generated by the intersections of their occurrence sets — exactly
the language over which `craig_pcSeparation_relational` produces its separator. -/
noncomputable abbrev sharedLang (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    Language.{0, 0} :=
  symbSublang ((pcSentence L .left T₀).functionsIn ∩ (pcSentence L .right T₁).functionsIn)
    ((pcSentence L .left T₀).relationsIn ∩ (pcSentence L .right T₁).relationsIn)

/-! ## Decoding a shared relation symbol -/

omit [Countable (Σ l, L.Relations l)] in
/-- Under `L.IsRelational` the base-generated graph symbols are exactly the base images: the
`graphRelSym '' baseFuns` branch of `relSym` is empty, so every member is
`GraphRelation.base (Sum.inl R)` at the same arity. -/
theorem exists_base_of_mem_relSym {n : ℕ} {r : (graphLanguage (KLang L)).Relations n}
    (h : (⟨n, r⟩ : Σ k, (graphLanguage (KLang L)).Relations k) ∈
      relSym (KLang L) (baseFuns L) (baseRels L)) :
    ∃ R : L.Relations n, r = GraphRelation.base (Sum.inl R) := by
  rcases h with ⟨p, hp, hpe⟩ | ⟨q, hq, -⟩
  · obtain ⟨⟨k, R⟩, rfl⟩ := hp
    obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp hpe
    rw [heq_eq_eq] at h2
    exact ⟨R, h2.symm⟩
  · obtain ⟨⟨k, f⟩, -⟩ := hq
    exact ((‹L.IsRelational› k).false f).elim

variable (L) in
/-- **The shared-symbol decoder** `sharedLang L T₀ T₁ →ᴸ L`: the shared language has no
function symbols (the graph language is relational), and each shared relation symbol is the
graph image of a unique base relation symbol, which the decoder returns. -/
noncomputable def sharedToBase (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    sharedLang L T₀ T₁ →ᴸ L where
  onFunction {_} f := f.1.elim
  onRelation {_} r :=
    Classical.choose (exists_base_of_mem_relSym (pcSentence_relationsIn_inter T₀ T₁ r.2))

/-- The decoder recovers the shared symbol: its base image is the symbol itself. -/
theorem sharedToBase_onRelation_spec
    (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    {n : ℕ} (r : (sharedLang L T₀ T₁).Relations n) :
    (r.1 : (graphLanguage (KLang L)).Relations n) =
      GraphRelation.base (Sum.inl ((sharedToBase L T₀ T₁).onRelation r)) :=
  Classical.choose_spec (exists_base_of_mem_relSym (pcSentence_relationsIn_inter T₀ T₁ r.2))

/-! ## The semantic square -/

/-- The decoder is an expansion from the sublanguage reduct of a graph code onto its base
code reduct: shared relations are read the same way on both sides. -/
theorem sharedToBase_isExpansionOn
    (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (d : StructureSpace (graphLanguage (KLang L))) :
    @LHom.IsExpansionOn (sharedLang L T₀ T₁) L (sharedToBase L T₀ T₁) ℕ
      (@LHom.reduct (sharedLang L T₀ T₁) (graphLanguage (KLang L))
        (symbSublangIncl _ _) ℕ d.toStructure)
      (codeReduct d).toStructure := by
  let : (graphLanguage (KLang L)).Structure ℕ := d.toStructure
  let : (sharedLang L T₀ T₁).Structure ℕ :=
    @LHom.reduct (sharedLang L T₀ T₁) (graphLanguage (KLang L))
      (symbSublangIncl _ _) ℕ d.toStructure
  let : L.Structure ℕ := (codeReduct d).toStructure
  refine ⟨fun {_} f _ => f.1.elim, fun {n} r x => propext ?_⟩
  refine (codeReduct_toStructure ((sharedToBase L T₀ T₁).onRelation r) x).trans ?_
  rw [← sharedToBase_onRelation_spec T₀ T₁ r]
  exact Iff.rfl

/-- **The semantic square** (the Unit-5a gate): a shared sentence holds in the sublanguage
reduct of a graph code exactly when its decoding along `sharedToBase` holds in the code
reduct.  This is what lets the Craig separator be read as an `L`-sentence about base codes. -/
theorem realize_sharedToBase (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (θ₀ : (sharedLang L T₀ T₁).Sentenceω)
    (d : StructureSpace (graphLanguage (KLang L))) :
    @Sentenceω.Realize (sharedLang L T₀ T₁) θ₀ ℕ
        (@LHom.reduct (sharedLang L T₀ T₁) (graphLanguage (KLang L))
          (symbSublangIncl _ _) ℕ d.toStructure) ↔
      @Sentenceω.Realize L (θ₀.mapLanguage (sharedToBase L T₀ T₁)) ℕ
          (codeReduct d).toStructure := by
  let : (sharedLang L T₀ T₁).Structure ℕ :=
    @LHom.reduct (sharedLang L T₀ T₁) (graphLanguage (KLang L))
      (symbSublangIncl _ _) ℕ d.toStructure
  let : L.Structure ℕ := (codeReduct d).toStructure
  have := sharedToBase_isExpansionOn T₀ T₁ d
  exact (BoundedFormulaω.realize_mapLanguage (sharedToBase L T₀ T₁) θ₀
    (Empty.elim : Empty → ℕ) Fin.elim0).symm

end FirstOrder.Language

end

end _Consolidated_012

-- Source: InfinitaryLogic.Methods.LopezEscobar.TaggedGlue
section _Consolidated_013

/-!
# Tagged-expansion gluing (issue #10, Unit 4 commit 2)

The critical semantic gate: two `PCMem` witnesses `Sl`, `Sr` for the two side sentences may
be *different* `graphLanguage (KLang L)`-structures on the same base model `M`.  The glued
structure uses `Sl` on the base-and-left symbols and `Sr` on the right-witness symbols; it
agrees with `Sl` on the left sentence's occurrence set and with `Sr` on the right's, so
`realize_congr_symbolsIn` transports both satisfactions to the single combined structure.

Endpoint (`pcMem_glue`): `PCMem ψleft M ∧ PCMem ψright M → ∃ S, Realize ψleft M ∧ Realize ψright M`,
the realizations using `S`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]
  {M : Type} [instL : L.Structure M]

/-- **The glued structure**: `Sr` on the right-witness symbols, `Sl` everywhere else. -/
@[reducible] def gluedStructure (Sl Sr : (graphLanguage (KLang L)).Structure M) :
    (graphLanguage (KLang L)).Structure M where
  funMap {_} f _ := isEmptyElim f
  RelMap {n} r x :=
    match r with
    | GraphRelation.base (Sum.inr (Sum.inr w)) =>
        @Structure.RelMap _ M Sr n (GraphRelation.base (Sum.inr (Sum.inr w))) x
    | GraphRelation.graph (Sum.inr (Sum.inr w)) =>
        @Structure.RelMap _ M Sr _ (GraphRelation.graph (Sum.inr (Sum.inr w))) x
    | r => @Structure.RelMap _ M Sl n r x

omit [Countable (Σ l, L.Relations l)] instL in
/-- On base-`L` and left-witness symbols the glue is `Sl` (definitionally). -/
theorem gluedStructure_agree_left (Sl Sr : (graphLanguage (KLang L)).Structure M)
    {p : Σ n, GraphRelation (KLang L) n}
    (hp : p ∈ relSym (KLang L) (sideFunsSet L .left) (baseRels L ∪ leftRels L))
    (x : Fin p.1 → M) :
    @Structure.RelMap _ M Sl p.1 p.2 x
      ↔ @Structure.RelMap _ M (gluedStructure Sl Sr) p.1 p.2 x := by
  rcases hp with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
  · rcases hq with ⟨r0, rfl⟩ | ⟨r0, rfl⟩ <;> exact Iff.rfl
  · rcases hq with ⟨f0, rfl⟩ | ⟨f0, rfl⟩
    · exact isEmptyElim f0.2
    · exact Iff.rfl

omit [Countable (Σ l, L.Relations l)] in
/-- On base-`L` and right-witness symbols the glue is `Sr` — using the shared base for the
`L`-relations (both `Sl` and `Sr` expand the same base). -/
theorem gluedStructure_agree_right (Sl Sr : (graphLanguage (KLang L)).Structure M)
    (hSlExp : @LHom.IsExpansionOn L (graphLanguage (KLang L)) baseGraphEmb M instL Sl)
    (hSrExp : @LHom.IsExpansionOn L (graphLanguage (KLang L)) baseGraphEmb M instL Sr)
    {p : Σ n, GraphRelation (KLang L) n}
    (hp : p ∈ relSym (KLang L) (sideFunsSet L .right) (baseRels L ∪ rightRels L))
    (x : Fin p.1 → M) :
    @Structure.RelMap _ M Sr p.1 p.2 x
      ↔ @Structure.RelMap _ M (gluedStructure Sl Sr) p.1 p.2 x := by
  rcases hp with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
  · rcases hq with ⟨r0, rfl⟩ | ⟨r0, rfl⟩
    · -- base `L`-relation: glue is `Sl`, and `Sl = Sr` on it via the shared base
      show @Structure.RelMap _ M Sr r0.1 (GraphRelation.base (Sum.inl r0.2)) x
        ↔ @Structure.RelMap _ M Sl r0.1 (GraphRelation.base (Sum.inl r0.2)) x
      rw [show @Structure.RelMap _ M Sr r0.1 (GraphRelation.base (Sum.inl r0.2)) x
          = @Structure.RelMap L M instL r0.1 r0.2 x from hSrExp.map_onRelation r0.2 x,
        show @Structure.RelMap _ M Sl r0.1 (GraphRelation.base (Sum.inl r0.2)) x
          = @Structure.RelMap L M instL r0.1 r0.2 x from hSlExp.map_onRelation r0.2 x]
    · exact Iff.rfl
  · rcases hq with ⟨f0, rfl⟩ | ⟨f0, rfl⟩
    · exact isEmptyElim f0.2
    · exact Iff.rfl

/-- **The gluing endpoint**: two same-base projective-class witnesses glue to a single model
of both side sentences. -/
theorem pcMem_glue (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hL : @PCMem L (graphLanguage (KLang L)) baseGraphEmb (pcSentence L .left T₀) M instL)
    (hR : @PCMem L (graphLanguage (KLang L)) baseGraphEmb (pcSentence L .right T₁) M instL) :
    ∃ S : (graphLanguage (KLang L)).Structure M,
      @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L .left T₀) M S ∧
      @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L .right T₁) M S := by
  obtain ⟨Sl, hSlExp, hSlReal⟩ := hL
  obtain ⟨Sr, hSrExp, hSrReal⟩ := hR
  refine ⟨gluedStructure Sl Sr, ?_, ?_⟩
  · exact (BoundedFormulaω.realize_congr_symbolsIn Sl (gluedStructure Sl Sr)
      (pcSentence L .left T₀)
      (fun p hp x => absurd hp (by rw [functionsIn_pcSentence]; exact Set.notMem_empty p))
      (fun p hp x => gluedStructure_agree_left Sl Sr
        (relationsIn_pcSentence .left T₀ hp) x)
      Empty.elim Fin.elim0).mp hSlReal
  · exact (BoundedFormulaω.realize_congr_symbolsIn Sr (gluedStructure Sl Sr)
      (pcSentence L .right T₁)
      (fun p hp x => absurd hp (by rw [functionsIn_pcSentence]; exact Set.notMem_empty p))
      (fun p hp x => gluedStructure_agree_right Sl Sr hSlExp hSrExp
        (relationsIn_pcSentence .right T₁ hp) x)
      Empty.elim Fin.elim0).mp hSrReal

end FirstOrder.Language

end

end _Consolidated_013

-- Source: InfinitaryLogic.Methods.LopezEscobar.Disjoint
section _Consolidated_014

/-!
# The sole Löwenheim–Skolem consumer (issue #10, Unit 4 commit 3)

`FragmentLowenheimSkolem` is imported **only** here.  From a glued model of both side
sentences, a countable fragment-elementary substructure models both; the tagged zero-ary
witness `c`'s graph-totality axiom bootstraps its nonemptiness; reconstruction plus
`numMap_bijective` make it infinite; transported to `ℕ` it yields a single code lying in both
`B` (`pcClass_eq` with `hinv`) and `Bᶜ` (`pcClass_eq` with `hinv.compl`) — a contradiction.

Endpoints: `pcMem_disjoint` and `pcSentences_entails_not`, the latter being exactly what
Unit 5 feeds to `craig_pcSeparation_relational`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

instance : Countable (Σ n, (graphLanguage (KLang L)).Functions n) := by
  have : IsEmpty (Σ n, (graphLanguage (KLang L)).Functions n) :=
    ⟨fun p => (graphLanguage_isRelational (KLang L) p.1).false p.2⟩
  infer_instance

/-- **Projective-class disjointness** (the sole `IsomorphismInvariant` × downward-LS consumer):
if `B`'s tree is `T₀` and `Bᶜ`'s is `T₁`, no base model is simultaneously in the projective
classes of the two side sentences. -/
theorem pcMem_disjoint {B : Set (StructureSpace L)}
    (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT₀ : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T₀ n)
    (hT₁ : ∀ c : StructureSpace L, c ∈ Bᶜ ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T₁ n)
    (hinv : IsomorphismInvariant B)
    (M : Type) [instL : L.Structure M] :
    ¬ (@PCMem L (graphLanguage (KLang L)) baseGraphEmb (pcSentence L .left T₀) M instL ∧
       @PCMem L (graphLanguage (KLang L)) baseGraphEmb (pcSentence L .right T₁) M instL) := by
  rintro ⟨hL, hR⟩
  obtain ⟨S, hSleft, hSright⟩ := pcMem_glue T₀ T₁ hL hR
  let : (graphLanguage (KLang L)).Structure M := S
  -- countable fragment-elementary substructure modelling both side sentences
  obtain ⟨N, -, hAe, hCount⟩ := exists_countable_aElementary_substructure
    (Fragment.generatedSentence ((pcSentence L .left T₀).and (pcSentence L .right T₁)))
    (X := (∅ : Set M)) Set.countable_empty (Fragment.generatedSentence_countable _)
  have := hCount
  have hNand : @Sentenceω.Realize (graphLanguage (KLang L))
      ((pcSentence L .left T₀).and (pcSentence L .right T₁)) ↥N _ :=
    (hAe.realize_sentence_iff (Fragment.mem_generatedSentence _)).mp
      ((BoundedFormulaω.realize_and _ _).mpr ⟨hSleft, hSright⟩)
  -- ascribed at the sentence level: `SentenceInf.Realize` is a plain definition upstream, so the
  -- unifier cannot solve `realize_pcSentence_iff`'s implicit arguments against a goal that is
  -- already unfolded to the bounded-formula level
  have hNleft : @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L .left T₀) ↥N _ :=
    ((BoundedFormulaω.realize_and _ _).mp hNand).1
  have hNright : @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L .right T₁) ↥N _ :=
    ((BoundedFormulaω.realize_and _ _).mp hNand).2
  obtain ⟨hAxN, hrelN⟩ := (realize_pcSentence_iff .left T₀).mp hNleft
  -- nonemptiness bootstrap from the graph-totality of the tagged zero-ary witness `c`
  have : Nonempty N := by
    have hc : (⟨0, Sum.inr (Sum.inl WitnessFun.c)⟩ : Σ n, (KLang L).Functions n)
        ∈ sideFunsSet L .left := Or.inr ⟨⟨0, WitnessFun.c⟩, rfl⟩
    have htot := ((realize_graphAxioms_iff (sideFunsSet L .left)).mp hAxN
      ⟨⟨0, Sum.inr (Sum.inl WitnessFun.c)⟩, hc⟩).1
    obtain ⟨y, -⟩ := (realize_graphTotality _).mp htot Fin.elim0
    exact ⟨y⟩
  -- reconstruct the functional structure and make `N` infinite
  let Kstar : (KLang L).Structure N := reconstructStructure (sideFunsSet L .left) hAxN
  let Mstar : (MidLang L).Structure N := (sideEmb L .left).reduct N
  have hM : @Sentenceω.Realize (MidLang L) (functionalTheta L T₀) N Mstar := by
    have h1 := reconstruct_realizes_functionalPCSentence .left T₀ hAxN hrelN
    rw [functionalPCSentence] at h1
    exact (BoundedFormulaω.realize_mapLanguage (sideEmb L .left) (functionalTheta L T₀)
      (Empty.elim : Empty → N) Fin.elim0).mp h1
  obtain ⟨homega, -⟩ := (realize_functionalTheta T₀).mp hM
  have hν := numMap_bijective homega
  have : Infinite N := Infinite.of_injective (numMap L N) hν.injective
  -- transport both side sentences to `ℕ`
  let e : N ≃ ℕ := (nonempty_equiv_of_countable (α := N) (β := ℕ)).some
  have hdleft : StructureSpaceOn.encodeViaEquiv e ∈ ModelsOf (pcSentence L .left T₀) :=
    StructureSpaceOn.encodeViaEquiv_models e hNleft
  have hdright : StructureSpaceOn.encodeViaEquiv e ∈ ModelsOf (pcSentence L .right T₁) :=
    StructureSpaceOn.encodeViaEquiv_models e hNright
  -- the base reduct lands in `B ∩ Bᶜ`
  have hInB : codeReduct (StructureSpaceOn.encodeViaEquiv e) ∈ B := by
    rw [← pcClass_eq .left T₀ hT₀ hinv]
    exact ⟨_, hdleft, rfl⟩
  have hInBc : codeReduct (StructureSpaceOn.encodeViaEquiv e) ∈ Bᶜ := by
    rw [← pcClass_eq .right T₁ hT₁ (IsomorphismInvariant.compl hinv)]
    exact ⟨_, hdright, rfl⟩
  exact hInBc hInB

/-- **The entailment endpoint** — exactly what Unit 5 feeds to Craig PC-separation: no model
satisfies both side sentences, so the left entails the negation of the right. -/
theorem pcSentences_entails_not {B : Set (StructureSpace L)}
    (T₀ T₁ : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ)))
    (hT₀ : ∀ c : StructureSpace L, c ∈ B ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T₀ n)
    (hT₁ : ∀ c : StructureSpace L, c ∈ Bᶜ ↔ ∃ g : ℕ → ℕ,
      ∀ n, ((fun i : Fin n => queryCode c (i : ℕ)), (fun i : Fin n => g i)) ∈ T₁ n)
    (hinv : IsomorphismInvariant B) :
    Sentenceω.Entails (pcSentence L .left T₀) (pcSentence L .right T₁).not := by
  intro M instM neM hmodel
  have hleft : @Sentenceω.Realize (graphLanguage (KLang L)) (pcSentence L .left T₀) M instM :=
    hmodel _ (Set.mem_singleton _)
  intro hright
  let Mbase : L.Structure M := (baseGraphEmb (L := L)).reduct M
  have : (baseGraphEmb (L := L)).IsExpansionOn M := LHom.isExpansionOn_reduct _ _
  exact pcMem_disjoint T₀ T₁ hT₀ hT₁ hinv M ⟨⟨instM, ‹_›, hleft⟩, ⟨instM, ‹_›, hright⟩⟩

end FirstOrder.Language

end

end _Consolidated_014

-- Source: InfinitaryLogic.Methods.LopezEscobar.Separation
section _Consolidated_015

/-!
# López–Escobar, hard direction (issue #10, Unit 5b)

The endpoint: every invariant Borel class of countable `L`-structures is the model class of a
single `L_ω₁ω`-sentence.

The assembly is Marker's, with every ingredient already proved:

1. `B` and `Bᶜ` are analytic, so Unit 0 (`exists_tree_of_analyticSet`) presents each by a
   cylinder tree — `T₀` for `B`, `T₁` for `Bᶜ`;
2. Unit 4 (`pcSentences_entails_not`) says the two PC sentences have no common model;
3. Craig separation (`craig_pcSeparation_relational`, issue #8) separates them by a sentence
   `θ₀` of their shared vocabulary;
4. Unit 5a (`sharedToBase`, `realize_sharedToBase`) decodes `θ₀` into an `L`-sentence and
   transports its truth to base codes;
5. both inclusions then use only the **invariance-free** forward presentation
   `subset_pcClass` (Unit 3a) — one side for `B`, the other for `Bᶜ`.

So `IsomorphismInvariant` is consumed exactly where Unit 3b/Unit 4 already consumed it,
inside `pcSentences_entails_not`; this unit adds no further use of it.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

variable {L : Language.{0, 0}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- **López–Escobar, hard direction**: an isomorphism-invariant Borel class of coded
countable `L`-structures is the model class of a single `L_ω₁ω`-sentence. -/

theorem lopez_escobar {B : Set (StructureSpace L)}
    (hB : MeasurableSet B) (hinv : IsomorphismInvariant B) :
    ∃ φ : L.Sentenceω, B = ModelsOf φ := by
  -- (1) tree presentations of `B` and of its complement
  obtain ⟨T₀, hT₀⟩ := exists_tree_of_analyticSet hB.analyticSet
  obtain ⟨T₁, hT₁⟩ := exists_tree_of_analyticSet hB.compl.analyticSet
  -- (2)+(3) the two PC sentences have no common model, so Craig separates them
  obtain ⟨θ₀, hpos, hneg⟩ := craig_pcSeparation_relational (pcSentence L .left T₀)
    (pcSentence L .right T₁) (pcSentences_entails_not T₀ T₁ hT₀ hT₁ hinv)
  -- (4) decode the separator into `L`
  refine ⟨θ₀.mapLanguage (sharedToBase L T₀ T₁), Set.eq_of_subset_of_subset ?_ ?_⟩
  · -- (5a) forward: `B`'s codes carry a left model, on which `θ₀` holds
    intro c hc
    obtain ⟨d, hd, hdc⟩ := subset_pcClass .left T₀ hT₀ hc
    let : (graphLanguage (KLang L)).Structure ℕ := d.toStructure
    have hθ := hpos ℕ hd
    show @Sentenceω.Realize L (θ₀.mapLanguage (sharedToBase L T₀ T₁)) ℕ c.toStructure
    rw [← hdc]
    exact (realize_sharedToBase T₀ T₁ θ₀ d).mp hθ
  · -- (5b) backward: a code outside `B` carries a right model, on which `θ₀` fails
    intro c hc
    by_contra hcB
    obtain ⟨d, hd, hdc⟩ := subset_pcClass .right T₁ hT₁ hcB
    let : (graphLanguage (KLang L)).Structure ℕ := d.toStructure
    refine hneg ℕ hd ((realize_sharedToBase T₀ T₁ θ₀ d).mpr ?_)
    rw [hdc]
    exact hc

end FirstOrder.Language

end

end _Consolidated_015
