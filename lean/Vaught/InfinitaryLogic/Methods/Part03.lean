/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Combinatorics.All
public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Methods.Part01
public import InfinitaryLogic.Methods.Part02
public import Mathlib.Data.Finset.Sort
public import Mathlib.ModelTheory.Encoding
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# `InfinitaryLogic.Methods.Part03`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Methods.MarkerStage
section _Consolidated_001

/-!
# The Marker stage: finite-fragment support extraction and Erdős–Rado certification

First layer of the template/consistency-property reshape of the Morley–Hanf chain (the
replacement for the ZFC-refutable in-`M` extraction ladder — see the audit fences on
`PureColoringHypothesis`/`MorleyHanfExtraction` in `Conditional/MorleyHanfTransfer.lean`).
Following Marker, *Lectures on Infinitary Model Theory* §5.2, the consistency-property route
certifies each **finite** fragment of an `L'[[J]]` template/constant theory by a large
homogeneous set in the source model, with the indiscernible sequence materializing only in
the model built by Model Existence.

This file provides the syntactic/combinatorial bridge between "finite fragment of a
constant theory" and "finite-arity Erdős–Rado approximation":

* a finite fragment is presented by its **index data** — a finite family of pairs
  `(fml p : L'.BoundedFormulaω Empty (ar p), tup p : Fin (ar p) ↪o J)` (per the template
  machinery in `Methods/EM/Realization.lean`, membership in a template theory carries
  exactly this witness data, so no syntactic support extraction is ever needed);
* `exists_markerSupport_factor` — collect the finite `J`-constant support of the family,
  enumerate it as `enum : Fin k ↪o J`, and factor every `tup p` through `enum`
  (via `exists_orderEmbedding_factor`);
* `markerStage_homogeneous` — pull the family back to a single arity-`k` truth-vector
  coloring over the source model and apply `finiteArityHomogeneousUpTo_beth_stage`:
  for every `α < ω₁`, a source of size `≥ ℶ_{ω₁}` yields a `(ℶ_α)⁺`-suborder on which the
  truth vector of the whole fragment is tuple-independent.

The per-`α` conclusion (available for **every** `α < ω₁` at once) is the Marker schedule.

## Layer 2: the certification predicates and their closure calculus

Toward the Marker consistency property, this file also provides the candidate member
predicate and its easy closure lemmas:

* `sentenceJConsts` — the syntactic `J`-constant support of an `L'[[J]]`-sentence (a `Set J`
  carved out of `functionsIn`; only countable in general, finite exactly for the sentences
  the construction certifies — support finiteness is *demanded* by the predicate, never
  computed);
* `MarkerFiniteCert M α F` — a finite set of sentences is certified at level `α`: a common
  finite support `S`, a `(ℶ_α)⁺`-suborder `e` of `M`, and satisfaction of every member under
  every constant interpretation that is increasing on `S` into `e`'s range;
* `MarkerCofinalConsistent M Sset` — every finite subset is certified at cofinally many
  `α < ω₁` (finite character makes weakening and chain closure pleasant);
* the closure lemmas that need **no** uniform countable choice: weakening, chain closure,
  the `C0` pair (no falsum, no contradiction), `C2` (double negation), `C3` (conjunction
  components), `C4'` (negated-disjunction components) — each by replacing the derived
  sentence with its trigger inside the certified fragment
  (`MarkerCofinalConsistent.extend_of_semantic`) and pushing pointwise `realize` lemmas
  through the same interpretations;
* `exists_uniform_of_cofinal_countable` — the `ω₁`-pigeonhole engine (ω₁ is regular, so a
  countably-colored cofinal α-schedule has a monochromatic cofinal subschedule);
* `MarkerISupUniform` — **the stated hard test**: does `⋁ᵢ φᵢ ∈ Sset` yield ONE disjunct
  `k` with `Sset ∪ {φs k}` still cofinally consistent? Per finite fragment `F` and level
  `α`, re-homogenization + the pigeonhole produce `k(F)`; the open question is uniformizing
  over ALL finite `F ⊆ Sset` — a directed intersection of antitone nonempty subsets of `ℕ`,
  which is NOT automatic. If provable, `markerConsistencyPropertyEq` is mostly assembly; if
  not, the fallback is a finite-member consistency notion with its own Henkin/model-existence
  adapter (the existing `ConsistencyPropertyEq` API also demands `extension` for ARBITRARY
  sentences, which certification cannot supply for sentences of infinite support — another
  reason the finite-member adapter may be the honest endpoint).

**C7/Henkin witness design (SETTLED: Henkin constant expansion — see Layer 3):** over a
relational `L'`, the closed `L'[[J]]`-terms are exactly the `J`-constants, so quantifier
witnesses must be fresh constants; a fresh `J`-constant would have to occupy a specific
order-position that an arbitrary linear `J` need not offer, so witnesses live in a separate
layer `(L'[[J]])[[ℕ]]` instead (`henkinConst`, `henkinConstsIn`, `expJConstsIn`), with the
reduct lemma (`Theoryω.model_reduct_of_expansion`) returning the final model to `L'[[J]]`.
The finite-member predicates over the expansion (`MarkerHenkinCert`,
`MarkerHenkinConsistent`, Layer 5) avoid the arbitrary-set `extension` field and the global
`C4` uniformization entirely — the Henkin construction consumes finite members along its
enumeration, per the classical Marker/Keisler shape. The `realizeWith` API (Layer 4)
confines all structure instances to two definition bodies; every closure rule is stated
through it. The choice-free closure rules (`C0`/`C1'`/`C2`/`C3`/`C4'`) are proved in
Layer 5; remaining: the re-homogenization rules (`C1`, `C3'`, `C4` — per-member
branch/index choice by coloring support tuples inside the certificate), `C7` via a fresh
witness index (enabled by the finite-Henkin-support invariant — see the Layer 5 audit
note), then the Henkin construction/model-existence adapter decision.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace FirstOrder.Language

open Cardinal

/-- Every finite ordinal step stays below `ω₁`: if `α < ω₁` then `α + n < ω₁` for every
natural `n` — the room the Marker `α`-schedule uses to absorb per-fragment ladder costs. -/
theorem add_natCast_lt_omega_one {α : Ordinal.{0}} (hα : α < Ordinal.omega 1) :
    ∀ n : ℕ, α + (n : Ordinal) < Ordinal.omega 1
  | 0 => by simpa only [CharP.cast_eq_zero, add_zero] using hα
  | (n + 1) => by
    have hn : α + (n : Ordinal) < Ordinal.omega 1 := add_natCast_lt_omega_one hα n
    have : α + ((n + 1 : ℕ) : Ordinal) = Order.succ (α + (n : Ordinal)) := by
      rw [Nat.cast_add, Nat.cast_one, ← add_assoc, ← Order.succ_eq_add_one]
    rw [this]
    exact (Cardinal.isSuccLimit_omega 1).succ_lt hn

/-- **Support factorization for a finite constant-fragment.** Given a finite family of
`J`-constant tuples `tup p : Fin (ar p) ↪o J` (the index data of a finite fragment of an
`L'[[J]]` constant theory), collect the finite support, enumerate it in increasing order as
`enum : Fin k ↪o J`, and factor every tuple through the enumeration. The range equation
identifies `enum` with the exact constant support of the fragment. -/
theorem exists_markerSupport_factor {J : Type u} [LinearOrder J]
    {m : ℕ} {ar : Fin m → ℕ} (tup : ∀ p, Fin (ar p) ↪o J) :
    ∃ (k : ℕ) (enum : Fin k ↪o J) (r : ∀ p, Fin (ar p) ↪o Fin k),
      (∀ p, (r p).trans enum = tup p) ∧
      Set.range ⇑enum = ⋃ p, Set.range ⇑(tup p) := by
  classical
  set S : Finset J := Finset.univ.biUnion fun p => Finset.univ.image ⇑(tup p) with hS
  have hrange : Set.range ⇑(S.orderEmbOfFin rfl) = ↑S := Finset.range_orderEmbOfFin S rfl
  have hmem : ∀ p (i : Fin (ar p)), tup p i ∈ Set.range ⇑(S.orderEmbOfFin rfl) := by
    intro p i
    rw [hrange]
    exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
      ⟨p, Finset.mem_univ p, Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩)
  choose r hr using fun p =>
    exists_orderEmbedding_factor (S.orderEmbOfFin rfl) (tup p) (hmem p)
  refine ⟨S.card, S.orderEmbOfFin rfl, r, hr, ?_⟩
  rw [hrange]
  simp only [hS, Finset.coe_biUnion, Finset.coe_univ, Set.mem_univ, Finset.coe_image,
      Set.image_univ, Set.iUnion_true]

/-- **The Marker-stage Erdős–Rado certification.** A finite fragment of an `L'[[J]]`
constant theory, presented by its index data `(fml p, tup p)`, pulls back along the support
factorization to a single arity-`k` truth-vector coloring over the source model `M`; for
every `α < ω₁`, `finiteArityHomogeneousUpTo_beth_stage` then yields a `(ℶ_α)⁺`-suborder of
`M` on which the truth of every formula of the fragment (at its own positions `r p` inside
the support) is independent of the choice of increasing `k`-tuple.

This is the per-fragment certification of the Marker consistency property: available at
every `α < ω₁` simultaneously (the cofinal schedule), from the single hypothesis
`|M| ≥ ℶ_{ω₁}` — per-`α`, per-finite-fragment approximations, never one `ω₁`-suborder
homogeneous for all arities at once (that jump is ZFC-refutable; see the audit fences). -/
theorem markerStage_homogeneous {L' : Language.{0, 0}} (M : Type) [L'.Structure M]
    [LinearOrder M] [WellFoundedLT M]
    (hM : Cardinal.mk M ≥ Cardinal.beth (Ordinal.omega 1))
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1)
    {J : Type} [LinearOrder J]
    {m : ℕ} {ar : Fin m → ℕ} (fml : ∀ p : Fin m, L'.BoundedFormulaω Empty (ar p))
    (tup : ∀ p, Fin (ar p) ↪o J) :
    ∃ (k : ℕ) (enum : Fin k ↪o J) (r : ∀ p, Fin (ar p) ↪o Fin k),
      (∀ p, (r p).trans enum = tup p) ∧
      Set.range ⇑enum = ⋃ p, Set.range ⇑(tup p) ∧
      ∃ e : (Order.succ (Cardinal.beth α)).ord.ToType ↪o M,
        ∀ u u' : Fin k ↪o M,
          (∀ i, u i ∈ Set.range e) → (∀ i, u' i ∈ Set.range e) →
          ∀ p, ((fml p).Realize (Empty.elim : Empty → M) (⇑u ∘ ⇑(r p)) ↔
            (fml p).Realize (Empty.elim : Empty → M) (⇑u' ∘ ⇑(r p))) := by
  classical
  obtain ⟨k, enum, r, hr, hrange⟩ := exists_markerSupport_factor tup
  refine ⟨k, enum, r, hr, hrange, ?_⟩
  -- The truth-vector coloring at the support arity, defaulted elsewhere.
  let realColor : (Fin k ↪o M) → (Fin m → Prop) := fun u p =>
    (fml p).Realize (Empty.elim : Empty → M) (⇑u ∘ ⇑(r p))
  let c : ∀ n, (Fin n ↪o M) → (Fin m → Prop) :=
    Function.update (fun _ _ _ => True) k realColor
  have hc : c k = realColor := Function.update_self _ _ _
  have hsize : Cardinal.beth (α + ((2 * k + 2 : ℕ) : Ordinal)) ≤ Cardinal.mk M :=
    (Cardinal.beth_le_beth.mpr (add_natCast_lt_omega_one hα (2 * k + 2)).le).trans hM
  have hC : ∀ n : ℕ, Cardinal.mk (Fin m → Prop) ≤ Cardinal.beth α := fun _ =>
    (Cardinal.mk_lt_aleph0 (α := Fin m → Prop)).le.trans (Cardinal.aleph0_le_beth α)
  obtain ⟨e, he⟩ :=
    finiteArityHomogeneousUpTo_beth_stage α k hsize (fun _ => Fin m → Prop) hC c
  refine ⟨e, fun u u' hu hu' p => ?_⟩
  have h : c k u = c k u' := he k le_rfl u u' hu hu'
  have h' : realColor u = realColor u' := by rw [← hc]; exact h
  exact iff_of_eq (congrFun h' p)

/-! ## Layer 2: the certification predicates -/

section Certification

variable {L' : Language.{0, 0}} {J : Type}

-- `sentenceJConsts` and its monotonicity calculus (`_not`, `_component_iInf`,
-- `_component_iSup`, `_imp_left`, `_imp_right`) now live in `Methods/ConstantSupport.lean`,
-- the neutral home of the constant-support calculus (imported above). This section consumes
-- them unchanged.

variable [LinearOrder J] (M : Type) [L'.Structure M] [LinearOrder M]

/-- **The per-level Marker certification of a finite fragment**: a common finite constant
support `S`, a `(ℶ_α)⁺`-suborder `e` of the (well-ordered) source `M`, and satisfaction of
every member sentence under every constant interpretation that is strictly increasing on
`S` with values in the range of `e`. This is Marker's "`ℶ_α`-large set realizing `σ`",
stated semantically over interpretations so that the closure calculus needs no constructor
inversion through the template pipeline. -/
def MarkerFiniteCert (α : Ordinal.{0}) (F : Set L'[[J]].Sentenceω) : Prop :=
  ∃ S : Finset J, (∀ τ ∈ F, sentenceJConsts (L' := L') τ ⊆ ↑S) ∧
    ∃ e : (Order.succ (Cardinal.beth α)).ord.ToType ↪o M,
      ∀ σ : J → M, StrictMonoOn σ ↑S → (∀ j ∈ S, σ j ∈ Set.range e) →
        letI : (constantsOn J).Structure M := constantsOn.structure σ
        ∀ τ ∈ F, Sentenceω.Realize τ M

/-- **The candidate Marker member predicate**: every finite subfragment is certified at
cofinally many levels `α < ω₁`. Finite character makes weakening and chain closure direct;
the uniformization questions (`MarkerISupUniform` below) are exactly where it is honest. -/
def MarkerCofinalConsistent (Sset : Set L'[[J]].Sentenceω) : Prop :=
  ∀ F : Set L'[[J]].Sentenceω, F.Finite → F ⊆ Sset →
    ∀ β, β < Ordinal.omega 1 →
      ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧ MarkerFiniteCert M α F

variable {M}

/-- Certification is monotone (downward-closed) in the fragment. -/
theorem MarkerFiniteCert.mono {α : Ordinal.{0}} {F F' : Set L'[[J]].Sentenceω}
    (hFF : F' ⊆ F) (h : MarkerFiniteCert M α F) : MarkerFiniteCert M α F' := by
  obtain ⟨S, hsupp, e, hsat⟩ := h
  exact ⟨S, fun τ hτ => hsupp τ (hFF hτ), e,
    fun σ h1 h2 τ hτ => hsat σ h1 h2 τ (hFF hτ)⟩

/-- Cofinal consistency is monotone (downward-closed) in the sentence set. -/
theorem MarkerCofinalConsistent.mono {Sset Sset' : Set L'[[J]].Sentenceω}
    (hSS : Sset' ⊆ Sset) (h : MarkerCofinalConsistent M Sset) :
    MarkerCofinalConsistent M Sset' :=
  fun F hFin hsub => h F hFin (hsub.trans hSS)

/-- **Chain closure**: the union of a nonempty `⊆`-chain of cofinally consistent sets is
cofinally consistent — a finite subfragment of the union lies in one chain member. -/
theorem MarkerCofinalConsistent.sUnion_chain {chain : Set (Set L'[[J]].Sentenceω)}
    (hchain : ∀ T ∈ chain, MarkerCofinalConsistent M T)
    (hC : IsChain (· ⊆ ·) chain) (hne : chain.Nonempty) :
    MarkerCofinalConsistent M (⋃₀ chain) := by
  have key : ∀ F : Set L'[[J]].Sentenceω, F.Finite → F ⊆ ⋃₀ chain →
      ∃ T ∈ chain, F ⊆ T := by
    intro F hFin
    induction F, hFin using Set.Finite.induction_on with
    | empty =>
      intro _
      obtain ⟨T, hT⟩ := hne
      exact ⟨T, hT, Set.empty_subset T⟩
    | insert ha hs ih =>
      rename_i a s
      intro hsub
      obtain ⟨T₁, hT₁, hsT₁⟩ := ih fun x hx => hsub (Set.mem_insert_of_mem _ hx)
      obtain ⟨T₂, hT₂, haT₂⟩ := Set.mem_sUnion.mp (hsub (Set.mem_insert a s))
      rcases eq_or_ne T₁ T₂ with rfl | hne12
      · exact ⟨T₁, hT₁, Set.insert_subset_iff.mpr ⟨haT₂, hsT₁⟩⟩
      rcases hC.total hT₁ hT₂ with h12 | h21
      · exact ⟨T₂, hT₂, Set.insert_subset_iff.mpr ⟨haT₂, hsT₁.trans h12⟩⟩
      · exact ⟨T₁, hT₁, Set.insert_subset_iff.mpr ⟨h21 haT₂, hsT₁⟩⟩
  intro F hFin hsub β hβ
  obtain ⟨T, hT, hFT⟩ := key F hFin hsub
  exact hchain T hT F hFin hFT β hβ

/-- There is always an interpretation that is increasing on a given finite support into the
range of a `(ℶ_α)⁺`-suborder — the suborder's domain is infinite, so it contains increasing
tuples of every finite length. Supplies the "evaluation point" for the `C0` lemmas. -/
theorem exists_strictMonoOn_interp {α : Ordinal.{0}}
    (e : (Order.succ (Cardinal.beth α)).ord.ToType ↪o M) (S : Finset J) :
    ∃ σ : J → M, StrictMonoOn σ ↑S ∧ ∀ j ∈ S, σ j ∈ Set.range e := by
  classical
  have hinf : Infinite (Order.succ (Cardinal.beth α)).ord.ToType := by
    rw [Cardinal.infinite_iff, Cardinal.mk_ord_toType]
    exact (Cardinal.aleph0_le_beth α).trans (Order.le_succ _)
  obtain ⟨s, -, hcard⟩ :=
    (Set.infinite_univ (α := (Order.succ (Cardinal.beth α)).ord.ToType)).exists_subset_card_eq
      S.card
  refine ⟨fun j => if h : j ∈ S then e (s.orderEmbOfFin hcard ((S.orderIsoOfFin rfl).symm ⟨j, h⟩))
    else e (Classical.arbitrary _), ?_, ?_⟩
  · intro j hj j' hj' hlt
    dsimp only
    rw [dite_eq_left (Finset.mem_coe.mp hj), dite_eq_left (Finset.mem_coe.mp hj')]
    exact e.strictMono ((s.orderEmbOfFin hcard).strictMono
      ((S.orderIsoOfFin rfl).symm.strictMono (Subtype.mk_lt_mk.mpr hlt)))
  · intro j hj
    dsimp only
    rw [dite_eq_left hj]
    exact ⟨_, rfl⟩

/-- **`C0` (no falsum)**: a certified fragment cannot contain `⊥` — an increasing
interpretation exists and would have to realize it. -/
theorem MarkerFiniteCert.falsum_notMem {α : Ordinal.{0}} {F : Set L'[[J]].Sentenceω}
    (h : MarkerFiniteCert M α F) :
    (BoundedFormulaω.falsum : L'[[J]].Sentenceω) ∉ F := by
  intro hmem
  obtain ⟨S, hsupp, e, hsat⟩ := h
  obtain ⟨σ, hmono, hrange⟩ := exists_strictMonoOn_interp e S
  exact hsat σ hmono hrange _ hmem

/-- **`C0` (no contradiction)**: a certified fragment cannot contain both a sentence and
its negation. -/
theorem MarkerFiniteCert.not_mem_and_not_mem {α : Ordinal.{0}} {F : Set L'[[J]].Sentenceω}
    (h : MarkerFiniteCert M α F) (τ : L'[[J]].Sentenceω) : ¬(τ ∈ F ∧ τ.not ∈ F) := by
  rintro ⟨h1, h2⟩
  obtain ⟨S, hsupp, e, hsat⟩ := h
  obtain ⟨σ, hmono, hrange⟩ := exists_strictMonoOn_interp e S
  let : (constantsOn J).Structure M := constantsOn.structure σ
  exact (BoundedFormulaω.realize_not τ).mp (hsat σ hmono hrange _ h2)
    (hsat σ hmono hrange _ h1)

/-- **The semantic extension scheme** behind the choice-free closure conditions: if a
`trigger` sentence of `Sset` semantically entails a `new` sentence pointwise (under every
constant interpretation) and the constant support does not grow, then adjoining `new`
preserves cofinal consistency — inside any finite subfragment, replace `new` by its
trigger and reuse the certificate. -/
theorem MarkerCofinalConsistent.extend_of_semantic {Sset : Set L'[[J]].Sentenceω}
    (h : MarkerCofinalConsistent M Sset) {trigger new : L'[[J]].Sentenceω}
    (hmem : trigger ∈ Sset)
    (hsupp : sentenceJConsts (L' := L') new ⊆ sentenceJConsts (L' := L') trigger)
    (hder : ∀ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      Sentenceω.Realize trigger M → Sentenceω.Realize new M) :
    MarkerCofinalConsistent M (Sset ∪ {new}) := by
  classical
  intro F hFin hsub β hβ
  by_cases hnew : new ∈ F
  · -- Replace `new` by `trigger` and re-certify.
    have hGfin : ((F \ {new}) ∪ {trigger}).Finite :=
      (hFin.subset Set.sdiff_subset).union (Set.finite_singleton _)
    have hGsub : (F \ {new}) ∪ {trigger} ⊆ Sset := by
      rintro τ (⟨hτF, hτne⟩ | hτ)
      · rcases hsub hτF with hS | h1
        · exact hS
        · exact absurd (Set.mem_singleton_iff.mp h1) hτne
      · rw [Set.mem_singleton_iff.mp hτ]
        exact hmem
    obtain ⟨α, hβα, hα, S, hsuppG, e, hsat⟩ := h _ hGfin hGsub β hβ
    have htrig : trigger ∈ (F \ {new}) ∪ {trigger} := Set.mem_union_right _ rfl
    refine ⟨α, hβα, hα, S, ?_, e, ?_⟩
    · intro τ hτ
      by_cases hτnew : τ = new
      · subst hτnew
        exact hsupp.trans (hsuppG trigger htrig)
      · exact hsuppG τ (Set.mem_union_left _ ⟨hτ, hτnew⟩)
    · intro σ h1 h2 τ hτ
      by_cases hτnew : τ = new
      · subst hτnew
        exact hder σ (hsat σ h1 h2 trigger htrig)
      · exact hsat σ h1 h2 τ (Set.mem_union_left _ ⟨hτ, hτnew⟩)
  · -- `new` unused: `F` already sits inside `Sset`.
    refine h F hFin (fun τ hτ => ?_) β hβ
    rcases hsub hτ with hS | h1
    · exact hS
    · rw [Set.mem_singleton_iff.mp h1] at hτ
      exact absurd hτ hnew

/-- **`C2` (double negation)**: `¬¬φ ∈ Sset` allows adjoining `φ`. -/
theorem MarkerCofinalConsistent.not_not {Sset : Set L'[[J]].Sentenceω}
    (h : MarkerCofinalConsistent M Sset) {φ : L'[[J]].Sentenceω}
    (hmem : φ.not.not ∈ Sset) : MarkerCofinalConsistent M (Sset ∪ {φ}) :=
  h.extend_of_semantic hmem (by simp [sentenceJConsts_not]) fun σ => by
    let : (constantsOn J).Structure M := constantsOn.structure σ
    exact fun hreal => of_not_not fun hn =>
      (BoundedFormulaω.realize_not φ.not).mp hreal ((BoundedFormulaω.realize_not φ).mpr hn)

/-- **`C3` (conjunction components)**: `⋀ᵢ φᵢ ∈ Sset` allows adjoining every component. -/
theorem MarkerCofinalConsistent.iInf_component {Sset : Set L'[[J]].Sentenceω}
    (h : MarkerCofinalConsistent M Sset) {φs : ℕ → L'[[J]].Sentenceω}
    (hmem : BoundedFormulaω.iInf φs ∈ Sset) (k : ℕ) :
    MarkerCofinalConsistent M (Sset ∪ {φs k}) :=
  h.extend_of_semantic hmem (sentenceJConsts_component_iInf φs k) fun σ => by
    let : (constantsOn J).Structure M := constantsOn.structure σ
    exact fun hreal => (BoundedFormulaω.realize_iInf φs).mp hreal k

/-- **`C4'` (negated-disjunction components)**: `¬⋁ᵢ φᵢ ∈ Sset` allows adjoining every
negated component. -/
theorem MarkerCofinalConsistent.neg_iSup_component {Sset : Set L'[[J]].Sentenceω}
    (h : MarkerCofinalConsistent M Sset) {φs : ℕ → L'[[J]].Sentenceω}
    (hmem : (BoundedFormulaω.iSup φs).not ∈ Sset) (k : ℕ) :
    MarkerCofinalConsistent M (Sset ∪ {(φs k).not}) :=
  h.extend_of_semantic hmem
    (by rw [sentenceJConsts_not, sentenceJConsts_not]
        exact sentenceJConsts_component_iSup φs k)
    fun σ => by
      let : (constantsOn J).Structure M := constantsOn.structure σ
      exact fun hreal => (BoundedFormulaω.realize_not (φs k)).mpr fun hk =>
        (BoundedFormulaω.realize_not _).mp hreal
          ((BoundedFormulaω.realize_iSup φs).mpr ⟨k, hk⟩)

end Certification

/-! ## The ω₁-pigeonhole engine and the stated uniformization test -/

/-- **The cofinal-schedule pigeonhole**: `ω₁` is regular, so if cofinally many levels below
`ω₁` each carry a witness from a countable index type, ONE index works cofinally. This is
the engine behind every uniformization step of the Marker consistency property (binary
choices such as `C1`, and — if it suffices — the disjunction choice `C4`). -/
theorem exists_uniform_of_cofinal_countable {K : Type} [Countable K]
    (P : Ordinal.{0} → K → Prop)
    (h : ∀ β, β < Ordinal.omega 1 → ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧ ∃ k, P α k) :
    ∃ k, ∀ β, β < Ordinal.omega 1 → ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧ P α k := by
  by_contra hcon
  push Not at hcon
  choose β hβlt hβ using hcon
  obtain ⟨α, hle, hα, k, hP⟩ := h (⨆ k, β k) (Ordinal.iSup_lt_omega_one hβlt)
  exact hβ k α ((Ordinal.le_iSup β k).trans hle) hα hP

variable {L' : Language.{0, 0}} {J : Type} [LinearOrder J]

/-- **The hard uniformization test** (deliberately a named statement, not a theorem): does
a disjunction in a cofinally consistent set admit ONE disjunct whose adjunction stays
cofinally consistent? Per finite subfragment `F` and level `α`, re-homogenizing the
disjunct index (countably many colors, `≤ ℶ_α`) and pigeonholing the cofinal schedule
(`exists_uniform_of_cofinal_countable`) produce a per-`F` disjunct `k(F)`; the open
content is uniformizing over ALL finite `F ⊆ Sset` — a directed intersection of antitone
nonempty subsets of `ℕ`, which is not automatic. If this holds, the Marker consistency
property (`ConsistencyPropertyEq`'s `C4_iSup`) is mostly assembly; if it fails, the honest
route is a finite-member consistency notion with its own Henkin/model-existence adapter
(see the module docstring, including the `extension`-field obstruction). -/
def MarkerISupUniform (M : Type) [L'.Structure M] [LinearOrder M] : Prop :=
  ∀ (Sset : Set L'[[J]].Sentenceω) (φs : ℕ → L'[[J]].Sentenceω),
    MarkerCofinalConsistent M Sset → BoundedFormulaω.iSup φs ∈ Sset →
    ∃ k, MarkerCofinalConsistent M (Sset ∪ {φs k})

/-! ## Layer 3: the Henkin-witness substrate

**C7 design decision (settled): Henkin constant expansion.** Quantifier witnesses live in a
separate `withConstants` layer `(L'[[J]])[[ℕ]]`, NOT among the `J`-constants: an arbitrary
linear `J` need not have an element in the order-gap a witness would require (and
`MorleySeedTailTemplateRealizable` quantifies over every linear `J`); a relational `L'`
provides no closed terms beyond constants, so witnesses cannot be generated internally; and
a separate layer keeps the EM skeleton (`J`, order-positioned, universally quantified in
certification) apart from proof-theoretic witnesses (`ℕ`, existentially interpreted per
skeleton interpretation). The finite-member consistency predicate lives over the expansion;
the endpoint returns to `L'[[J]]` by the reduct lemma. -/

section HenkinSubstrate

variable {L'' : Language.{0, 0}} {J : Type}

/-- The `n`-th Henkin witness constant of a constant expansion `L[[ℕ]]`, as a closed term. -/
def henkinConst {L : Language.{0, 0}} (n : ℕ) : (L[[ℕ]]).Term Empty :=
  Term.func (Sum.inr n : (L[[ℕ]]).Functions 0) Fin.elim0

/-- The Henkin-constant support of an expansion formula — the generalized `sentenceJConsts`
at base `L'[[J]]` and constant type `ℕ`. Freshness of a witness index `n` for a fragment
`F` is `∀ τ ∈ F, n ∉ henkinConstsIn τ`. -/
abbrev henkinConstsIn {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) : Set ℕ :=
  sentenceJConsts (L' := L''[[J]]) (J := ℕ) φ

/-- The `J`-constant support of an expansion formula: the `J`-constants sit inside the base
`L''[[J]]` layer, under `Sum.inl ∘ Sum.inr`. -/
def expJConstsIn {α : Type} {n : ℕ} (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) : Set J :=
  {j | (⟨0, (Sum.inl (Sum.inr j) : ((L''[[J]])[[ℕ]]).Functions 0)⟩ :
      Σ n, ((L''[[J]])[[ℕ]]).Functions n) ∈ BoundedFormulaω.functionsIn φ}

/-- **The forgetful/reduct lemma**: realizing the `mapLanguage`-image of an `L`-theory in a
constant-expansion structure yields, by reduct, a model of the original theory. The Henkin
construction will model the expanded theory over `(L'[[J]])[[ℕ]]`; the Marker endpoint
needs the `L'[[J]]` original. -/
theorem Theoryω.model_reduct_of_expansion {L : Language.{0, 0}} {γ : Type} (T : L.Theoryω)
    {N : Type} [L[[γ]].Structure N]
    (h : ∀ τ ∈ T,
      Sentenceω.Realize (BoundedFormulaω.mapLanguage (L.lhomWithConstants γ) τ) N) :
    letI : L.Structure N := (L.lhomWithConstants γ).reduct N
    Theoryω.Model T N := by
  let : L.Structure N := (L.lhomWithConstants γ).reduct N
  intro τ hτ
  exact (BoundedFormulaω.realize_mapLanguage (L.lhomWithConstants γ) τ _ _).mp (h τ hτ)

/-- Image form of the reduct lemma: a model of the pushed-forward theory reducts to a model
of the original. -/
theorem Theoryω.model_reduct_of_model_image {L : Language.{0, 0}} {γ : Type} (T : L.Theoryω)
    {N : Type} [L[[γ]].Structure N]
    (h : Theoryω.Model
      (BoundedFormulaω.mapLanguage (L.lhomWithConstants γ) '' T) N) :
    letI : L.Structure N := (L.lhomWithConstants γ).reduct N
    Theoryω.Model T N :=
  Theoryω.model_reduct_of_expansion T fun _ hτ => h _ (Set.mem_image_of_mem _ hτ)

-- (The finite-member predicates `MarkerHenkinCert`/`MarkerHenkinConsistent` live in
-- Layer 5 below, stated through the `realizeWith` API of Layer 4.)

end HenkinSubstrate

/-! ## Layer 4: the `realizeWith` evaluation API and the constant-agreement congruence

All structure instances are confined to the two wrapper definitions; every lemma statement
mentions only the wrappers, so no local-instance synthesis ever leaks into downstream
theorem statements. All later Marker closure rules are to be stated through this API. -/

section RealizeWith

variable {L'' : Language.{0, 0}} {J : Type} {M : Type} [L''.Structure M]

/-- Evaluation of an expansion term under a skeleton interpretation `σ : J → M` and a
Henkin interpretation `h : ℕ → M`. -/
def termValueWith (σ : J → M) (h : ℕ → M) {β : Type}
    (t : ((L''[[J]])[[ℕ]]).Term β) (v : β → M) : M :=
  letI : (constantsOn J).Structure M := constantsOn.structure σ
  letI : (constantsOn ℕ).Structure M := constantsOn.structure h
  t.realize v

/-- Realization of an expansion formula under a skeleton interpretation `σ : J → M` and a
Henkin interpretation `h : ℕ → M`. -/
def realizeWith (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) : Prop :=
  letI : (constantsOn J).Structure M := constantsOn.structure σ
  letI : (constantsOn ℕ).Structure M := constantsOn.structure h
  φ.Realize v xs

/-! ### Constructor unfolds (term level) -/

@[simp] theorem termValueWith_var (σ : J → M) (h : ℕ → M) {β : Type} (x : β) (v : β → M) :
    termValueWith (L'' := L'') σ h (Term.var x) v = v x := rfl

@[simp] theorem termValueWith_base (σ : J → M) (h : ℕ → M) {β : Type} {l : ℕ}
    (f : L''.Functions l) (ts : Fin l → ((L''[[J]])[[ℕ]]).Term β) (v : β → M) :
    termValueWith σ h (Term.func (Sum.inl (Sum.inl f)) ts) v =
      Structure.funMap f (fun i => termValueWith σ h (ts i) v) := rfl

@[simp] theorem termValueWith_skeleton (σ : J → M) (h : ℕ → M) {β : Type} (j : J)
    (ts : Fin 0 → ((L''[[J]])[[ℕ]]).Term β) (v : β → M) :
    termValueWith σ h
      (Term.func (Sum.inl (Sum.inr j) : ((L''[[J]])[[ℕ]]).Functions 0) ts) v = σ j := rfl

@[simp] theorem termValueWith_henkin (σ : J → M) (h : ℕ → M) {β : Type} (m : ℕ)
    (ts : Fin 0 → ((L''[[J]])[[ℕ]]).Term β) (v : β → M) :
    termValueWith σ h
      (Term.func (Sum.inr m : ((L''[[J]])[[ℕ]]).Functions 0) ts) v = h m := rfl

@[simp] theorem termValueWith_henkinConst (σ : J → M) (h : ℕ → M) (m : ℕ)
    (v : Empty → M) :
    termValueWith σ h (henkinConst (L := L''[[J]]) m) v = h m := rfl

/-! ### Constructor unfolds (formula level) -/

/-- The base relation symbol behind an expansion relation symbol (the constant layers add
no relations). -/
def baseRel {l : ℕ} : ((L''[[J]])[[ℕ]]).Relations l → L''.Relations l
  | Sum.inl (Sum.inl R) => R
  | Sum.inl (Sum.inr e) => e.elim
  | Sum.inr e => e.elim

@[simp] theorem realizeWith_falsum (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (v : α → M) (xs : Fin n → M) :
    realizeWith (L'' := L'') σ h BoundedFormulaω.falsum v xs ↔ False := Iff.rfl

@[simp] theorem realizeWith_equal (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (t₁ t₂ : ((L''[[J]])[[ℕ]]).Term (α ⊕ Fin n)) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h (BoundedFormulaω.equal t₁ t₂) v xs ↔
      termValueWith σ h t₁ (Sum.elim v xs) = termValueWith σ h t₂ (Sum.elim v xs) :=
  Iff.rfl

@[simp] theorem realizeWith_rel (σ : J → M) (h : ℕ → M) {α : Type} {n l : ℕ}
    (R : ((L''[[J]])[[ℕ]]).Relations l) (ts : Fin l → ((L''[[J]])[[ℕ]]).Term (α ⊕ Fin n))
    (v : α → M) (xs : Fin n → M) :
    realizeWith σ h (BoundedFormulaω.rel R ts) v xs ↔
      Structure.RelMap (baseRel (L'' := L'') R)
        (fun i => termValueWith σ h (ts i) (Sum.elim v xs)) := by
  rcases R with (R | e) | e
  · exact Iff.rfl
  · exact e.elim
  · exact e.elim

@[simp] theorem realizeWith_imp (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φ ψ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h (φ.imp ψ) v xs ↔ (realizeWith σ h φ v xs → realizeWith σ h ψ v xs) :=
  Iff.rfl

@[simp] theorem realizeWith_all (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α (n + 1)) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h φ.all v xs ↔ ∀ x, realizeWith σ h φ v (Fin.snoc xs x) := Iff.rfl

@[simp] theorem realizeWith_iSup (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h (BoundedFormulaω.iSup φs) v xs ↔
      ∃ i, realizeWith σ h (φs i) v xs := Iff.rfl

@[simp] theorem realizeWith_iInf (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h (BoundedFormulaω.iInf φs) v xs ↔
      ∀ i, realizeWith σ h (φs i) v xs := Iff.rfl

@[simp] theorem realizeWith_not (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h φ.not v xs ↔ ¬realizeWith σ h φ v xs := Iff.rfl

@[simp] theorem realizeWith_ex (σ : J → M) (h : ℕ → M) {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α (n + 1)) (v : α → M) (xs : Fin n → M) :
    realizeWith σ h φ.ex v xs ↔ ∃ x, realizeWith σ h φ v (Fin.snoc xs x) := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  let : (constantsOn ℕ).Structure M := constantsOn.structure h
  exact BoundedFormulaω.realize_ex φ

/-- Bridge to the raw sentence satisfaction used by `MarkerHenkinCert`. -/
theorem sentenceRealize_iff_realizeWith (σ : J → M) (h : ℕ → M)
    (τ : ((L''[[J]])[[ℕ]]).Sentenceω) :
    (letI : (constantsOn J).Structure M := constantsOn.structure σ
     letI : (constantsOn ℕ).Structure M := constantsOn.structure h
     Sentenceω.Realize τ M) ↔
    realizeWith σ h τ (Empty.elim : Empty → M) Fin.elim0 := Iff.rfl

/-! ### The constant-agreement congruence -/

/-- **Term congruence**: two skeleton interpretations agreeing on the occurring skeleton
constants and two Henkin interpretations agreeing on the occurring witness constants give
every term the same value. -/
theorem termValueWith_congr {σ σ' : J → M} {h h' : ℕ → M} {β : Type}
    (t : ((L''[[J]])[[ℕ]]).Term β)
    (hσ : ∀ j : J, (⟨0, (Sum.inl (Sum.inr j) : ((L''[[J]])[[ℕ]]).Functions 0)⟩ :
        Σ l, ((L''[[J]])[[ℕ]]).Functions l) ∈ Term.functionsIn t → σ j = σ' j)
    (hh : ∀ m : ℕ, (⟨0, (Sum.inr m : ((L''[[J]])[[ℕ]]).Functions 0)⟩ :
        Σ l, ((L''[[J]])[[ℕ]]).Functions l) ∈ Term.functionsIn t → h m = h' m)
    (v : β → M) :
    termValueWith σ h t v = termValueWith σ' h' t v := by
  induction t with
  | var x => rfl
  | @func l f ts ih =>
    have hmem : ∀ (i : Fin l) (s : Σ l, ((L''[[J]])[[ℕ]]).Functions l),
        s ∈ Term.functionsIn (ts i) → s ∈ Term.functionsIn (Term.func f ts) := by
      intro i s hs
      simp only [Term.functionsIn]
      exact Set.mem_insert_iff.mpr (Or.inr (Set.mem_iUnion.mpr ⟨i, hs⟩))
    have hhead : (⟨l, f⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l) ∈
        Term.functionsIn (Term.func f ts) := by
      simp only [Term.functionsIn]
      exact Set.mem_insert _ _
    have hargs : ∀ i, termValueWith σ h (ts i) v = termValueWith σ' h' (ts i) v :=
      fun i => ih i (fun j hj => hσ j (hmem i _ hj)) (fun m hm => hh m (hmem i _ hm))
    rcases f with (f | c) | c
    · rw [termValueWith_base, termValueWith_base]
      exact congrArg _ (funext hargs)
    · cases l with
      -- `termValueWith_skeleton` is `rfl`, and its `j : J` cannot be unified with
      -- `c : (constantsOn J).Functions 0` at `implicit` transparency; `exact` checks at default.
      | zero => exact hσ c hhead
      | succ l => exact c.elim
    · cases l with
      | zero => exact hh c hhead
      | succ l => exact c.elim

/-- **Formula congruence** — the semantic-support engine of the Marker construction:
agreement on the occurring skeleton constants (`expJConstsIn`) and witness constants
(`henkinConstsIn`) gives identical realization. This is what makes tuple-canonical
colorings well-defined (`C4` re-homogenization) and fresh witness indices harmless
(`C7`). -/
theorem realizeWith_congr {σ σ' : J → M} {h h' : ℕ → M} {α : Type} {n : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n)
    (hσ : ∀ j ∈ expJConstsIn (L'' := L'') φ, σ j = σ' j)
    (hh : ∀ m ∈ henkinConstsIn (L'' := L'') φ, h m = h' m)
    (v : α → M) (xs : Fin n → M) :
    realizeWith σ h φ v xs ↔ realizeWith σ' h' φ v xs := by
  induction φ with
  | falsum => exact Iff.rfl
  | equal t₁ t₂ =>
    rw [realizeWith_equal, realizeWith_equal,
      termValueWith_congr t₁
        (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn]
          exact Set.mem_union_left _ hj))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn]
          exact Set.mem_union_left _ hm)) _,
      termValueWith_congr t₂
        (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn]
          exact Set.mem_union_right _ hj))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn]
          exact Set.mem_union_right _ hm)) _]
  | rel R ts =>
    rw [realizeWith_rel, realizeWith_rel]
    exact iff_of_eq (congrArg _ (funext fun i =>
      termValueWith_congr (ts i)
        (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn]
          exact Set.mem_iUnion.mpr ⟨i, hj⟩))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn]
          exact Set.mem_iUnion.mpr ⟨i, hm⟩)) _))
  | imp φ ψ ihφ ihψ =>
    rw [realizeWith_imp, realizeWith_imp,
      ihφ (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
          exact Set.mem_union_left _ hj))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn] at hm ⊢
          exact Set.mem_union_left _ hm)),
      ihψ (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
          exact Set.mem_union_right _ hj))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn] at hm ⊢
          exact Set.mem_union_right _ hm))]
  | all φ ih =>
    rw [realizeWith_all, realizeWith_all]
    exact forall_congr' fun x => ih hσ hh (Fin.snoc xs x)
  | iSup φs ih =>
    rw [realizeWith_iSup, realizeWith_iSup]
    exact exists_congr fun i =>
      ih i (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
          exact Set.mem_iUnion.mpr ⟨i, hj⟩))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn] at hm ⊢
          exact Set.mem_iUnion.mpr ⟨i, hm⟩)) xs
  | iInf φs ih =>
    rw [realizeWith_iInf, realizeWith_iInf]
    exact forall_congr' fun i =>
      ih i (fun j hj => hσ j (by
          simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
          exact Set.mem_iUnion.mpr ⟨i, hj⟩))
        (fun m hm => hh m (by
          simp only [henkinConstsIn, sentenceJConsts, Set.mem_ofPred_eq,
            BoundedFormulaω.functionsIn] at hm ⊢
          exact Set.mem_iUnion.mpr ⟨i, hm⟩)) xs

end RealizeWith

-- The generic `functionsIn` structural calculus (relabel / castLE / subst / openBounds /
-- finiteness / subset-under-subst) now lives in `Methods/ConstantSupport.lean` (imported
-- above), the neutral home of the constant-support calculus. Consumed here unchanged.

/-! ## Layer 5: the finite Henkin closure calculus

**The freshness audit gate (settled by strengthening the predicate):** `henkinConstsIn` is
not automatically finite for an arbitrary `Lω₁ω` sentence — `iSup`/`iInf` can mention
countably many witness constants (e.g. `⋁ₙ (dₙ = dₙ)` has Henkin support all of `ℕ`) — so
"pick a fresh witness index outside the fragment's Henkin support" needs an invariant.
`MarkerHenkinCert` therefore carries a finite Henkin support `H : Finset ℕ` alongside the
skeleton support `S : Finset J`. The invariant is self-maintaining and non-restrictive:
the construction's seed sentences are `mapLanguage`-images of `L'[[J]]`-sentences (Henkin
support `∅`), and every closure operation shrinks the support (components, negations,
implication branches) or grows it by finitely many constants (substitution instances) —
an infinite-support sentence never enters a member of the Henkin enumeration. -/

section FiniteClosure

variable {L'' : Language.{0, 0}} {J : Type}

/-! ### Support lemmas for the expansion's skeleton constants -/

/-- Negation does not change the skeleton-constant support. -/
theorem expJConstsIn_not {α : Type} {n : ℕ} (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    expJConstsIn (L'' := L'') φ.not = expJConstsIn (L'' := L'') φ := by
  ext j
  simp only [expJConstsIn, BoundedFormulaω.functionsIn, Set.empty_subset, sup_of_le_left,
      Set.mem_ofPred_eq]

/-- A conjunction component's skeleton support is contained in the conjunction's. -/
theorem expJConstsIn_component_iInf {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (k : ℕ) :
    expJConstsIn (L'' := L'') (φs k) ⊆
      expJConstsIn (L'' := L'') (BoundedFormulaω.iInf φs) := by
  intro j hj
  simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_iUnion.mpr ⟨k, hj⟩

/-- A disjunction component's skeleton support is contained in the disjunction's. -/
theorem expJConstsIn_component_iSup {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (k : ℕ) :
    expJConstsIn (L'' := L'') (φs k) ⊆
      expJConstsIn (L'' := L'') (BoundedFormulaω.iSup φs) := by
  intro j hj
  simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_iUnion.mpr ⟨k, hj⟩

/-- An implication's antecedent skeleton support is contained in the implication's. -/
theorem expJConstsIn_imp_left {α : Type} {n : ℕ}
    (φ ψ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    expJConstsIn (L'' := L'') φ ⊆ expJConstsIn (L'' := L'') (φ.imp ψ) := by
  intro j hj
  simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_union_left _ hj

/-- An implication's consequent skeleton support is contained in the implication's. -/
theorem expJConstsIn_imp_right {α : Type} {n : ℕ}
    (φ ψ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    expJConstsIn (L'' := L'') ψ ⊆ expJConstsIn (L'' := L'') (φ.imp ψ) := by
  intro j hj
  simp only [expJConstsIn, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_union_right _ hj

/-! ### Support lemmas for the expansion's Henkin constants (wrappers around the generic
`sentenceJConsts` family, restated so `rw` matches the `henkinConstsIn` spelling) -/

theorem henkinConstsIn_not {α : Type} {n : ℕ} (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    henkinConstsIn (L'' := L'') φ.not = henkinConstsIn (L'' := L'') φ :=
  sentenceJConsts_not φ

theorem henkinConstsIn_component_iInf {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (k : ℕ) :
    henkinConstsIn (L'' := L'') (φs k) ⊆
      henkinConstsIn (L'' := L'') (BoundedFormulaω.iInf φs) :=
  sentenceJConsts_component_iInf φs k

theorem henkinConstsIn_component_iSup {α : Type} {n : ℕ}
    (φs : ℕ → ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) (k : ℕ) :
    henkinConstsIn (L'' := L'') (φs k) ⊆
      henkinConstsIn (L'' := L'') (BoundedFormulaω.iSup φs) :=
  sentenceJConsts_component_iSup φs k

theorem henkinConstsIn_imp_left {α : Type} {n : ℕ}
    (φ ψ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    henkinConstsIn (L'' := L'') φ ⊆ henkinConstsIn (L'' := L'') (φ.imp ψ) :=
  sentenceJConsts_imp_left φ ψ

theorem henkinConstsIn_imp_right {α : Type} {n : ℕ}
    (φ ψ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α n) :
    henkinConstsIn (L'' := L'') ψ ⊆ henkinConstsIn (L'' := L'') (φ.imp ψ) :=
  sentenceJConsts_imp_right φ ψ

/-! ### The finite-member predicates -/

variable [LinearOrder J] (M : Type) [L''.Structure M] [LinearOrder M]

/-- **The certificate body at an explicit skeleton support `S`**: a `(ℶ_α)⁺`-suborder `e` of
the source, and — for EVERY skeleton interpretation increasing on `S` into `e`'s range —
SOME Henkin interpretation making every member true. The skeleton side stays universal (the
EM tuples); the witness side is existential per interpretation, because quantifier witnesses
vary with the tuple. The support-tracking conjuncts live in the wrapping predicates. -/
def MarkerHenkinBody (α : Ordinal.{0}) (S : Finset J)
    (F : Set ((L''[[J]])[[ℕ]].Sentenceω)) : Prop :=
  ∃ e : (Order.succ (Cardinal.beth α)).ord.ToType ↪o M,
    ∀ σ : J → M, StrictMonoOn σ ↑S → (∀ j ∈ S, σ j ∈ Set.range e) →
      ∃ h : ℕ → M, ∀ τ ∈ F, realizeWith σ h τ (Empty.elim : Empty → M) Fin.elim0

/-- **The per-level Henkin–Marker certification of a finite fragment** over the expansion
`(L''[[J]])[[ℕ]]`: a finite skeleton support `S`, a finite Henkin support `H` (the freshness
invariant), and a body at `S`. -/
def MarkerHenkinCert (α : Ordinal.{0}) (F : Set ((L''[[J]])[[ℕ]].Sentenceω)) : Prop :=
  ∃ (S : Finset J) (H : Finset ℕ),
    (∀ τ ∈ F, expJConstsIn (L'' := L'') τ ⊆ ↑S) ∧
    (∀ τ ∈ F, henkinConstsIn (L'' := L'') τ ⊆ ↑H) ∧
    MarkerHenkinBody M α S F

/-- **The finite-member consistency predicate**: a UNIFORM finite support `(S, H)` (fixed
across all levels — this is what the re-homogenization room lemma needs, and what the base
case `markerStage_homogeneous` naturally provides) together with certification bodies at
cofinally many levels below `ω₁`. The arbitrary-set `extension` field and the global `C4`
uniformization of the ambient `ConsistencyPropertyEq` API are deliberately avoided: the
Henkin construction consumes finite members along its enumeration, choosing disjuncts and
witnesses per member (the classical Marker/Keisler shape). -/
def MarkerHenkinConsistent (F : Finset ((L''[[J]])[[ℕ]].Sentenceω)) : Prop :=
  ∃ (S : Finset J) (H : Finset ℕ),
    (∀ τ ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)), expJConstsIn (L'' := L'') τ ⊆ ↑S) ∧
    (∀ τ ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)), henkinConstsIn (L'' := L'') τ ⊆ ↑H) ∧
    ∀ β, β < Ordinal.omega 1 →
      ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧
        MarkerHenkinBody M α S (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω))

variable {M}

/-- The body is monotone (downward-closed) in the fragment, at fixed support. -/
theorem MarkerHenkinBody.mono {α : Ordinal.{0}} {S : Finset J}
    {F F' : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hFF : F' ⊆ F)
    (hb : MarkerHenkinBody M α S F) : MarkerHenkinBody M α S F' := by
  obtain ⟨e, hsat⟩ := hb
  refine ⟨e, fun σ h1 h2 => ?_⟩
  obtain ⟨h, hh⟩ := hsat σ h1 h2
  exact ⟨h, fun τ hτ => hh τ (hFF hτ)⟩

/-- **Body-level semantic insertion**: if a `trigger` member semantically entails a `new`
sentence under every interpretation pair, adjoining `new` preserves the body (same suborder,
same witnesses). -/
theorem MarkerHenkinBody.insert_of_semantic {α : Ordinal.{0}} {S : Finset J}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hb : MarkerHenkinBody M α S F)
    {trigger new : (L''[[J]])[[ℕ]].Sentenceω} (hmem : trigger ∈ F)
    (hder : ∀ (σ : J → M) (h : ℕ → M),
      realizeWith σ h trigger (Empty.elim : Empty → M) Fin.elim0 →
      realizeWith σ h new (Empty.elim : Empty → M) Fin.elim0) :
    MarkerHenkinBody M α S (insert new F) := by
  obtain ⟨e, hsat⟩ := hb
  refine ⟨e, fun σ h1 h2 => ?_⟩
  obtain ⟨h, hh⟩ := hsat σ h1 h2
  refine ⟨h, ?_⟩
  rintro τ (rfl | hτ)
  · exact hder σ h (hh trigger hmem)
  · exact hh τ hτ

/-- Certification is monotone (downward-closed) in the fragment. -/
theorem MarkerHenkinCert.mono {α : Ordinal.{0}} {F F' : Set ((L''[[J]])[[ℕ]].Sentenceω)}
    (hFF : F' ⊆ F) (hc : MarkerHenkinCert M α F) : MarkerHenkinCert M α F' := by
  obtain ⟨S, H, hS, hH, hb⟩ := hc
  exact ⟨S, H, fun τ hτ => hS τ (hFF hτ), fun τ hτ => hH τ (hFF hτ), hb.mono hFF⟩

/-- Finite-member consistency is monotone (downward-closed). -/
theorem MarkerHenkinConsistent.mono {F F' : Finset ((L''[[J]])[[ℕ]].Sentenceω)}
    (hFF : F' ⊆ F) (h : MarkerHenkinConsistent M F) : MarkerHenkinConsistent M F' := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  have hFF' : (↑F' : Set ((L''[[J]])[[ℕ]].Sentenceω)) ⊆ ↑F := Finset.coe_subset.mpr hFF
  refine ⟨S, H, fun τ hτ => hS τ (hFF' hτ), fun τ hτ => hH τ (hFF' hτ), fun β hβ => ?_⟩
  obtain ⟨α, hβα, hα, hb⟩ := hcof β hβ
  exact ⟨α, hβα, hα, hb.mono hFF'⟩

/-- **The semantic insertion scheme** behind the choice-free closure rules: if a `trigger`
member semantically entails a `new` sentence under every interpretation pair, and neither
constant support grows, then adjoining `new` preserves certification — same supports, same
suborder, same witnesses. -/
theorem MarkerHenkinCert.insert_of_semantic {α : Ordinal.{0}}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hc : MarkerHenkinCert M α F)
    {trigger new : (L''[[J]])[[ℕ]].Sentenceω} (hmem : trigger ∈ F)
    (hJ : expJConstsIn (L'' := L'') new ⊆ expJConstsIn (L'' := L'') trigger)
    (hN : henkinConstsIn (L'' := L'') new ⊆ henkinConstsIn (L'' := L'') trigger)
    (hder : ∀ (σ : J → M) (h : ℕ → M),
      realizeWith σ h trigger (Empty.elim : Empty → M) Fin.elim0 →
      realizeWith σ h new (Empty.elim : Empty → M) Fin.elim0) :
    MarkerHenkinCert M α (insert new F) := by
  obtain ⟨S, H, hS, hH, hb⟩ := hc
  refine ⟨S, H, ?_, ?_, hb.insert_of_semantic hmem hder⟩
  · rintro τ (rfl | hτ)
    · exact hJ.trans (hS trigger hmem)
    · exact hS τ hτ
  · rintro τ (rfl | hτ)
    · exact hN.trans (hH trigger hmem)
    · exact hH τ hτ

/-- **`C0` (no falsum)**: a certified fragment cannot contain `⊥`. -/
theorem MarkerHenkinCert.falsum_notMem {α : Ordinal.{0}}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hc : MarkerHenkinCert M α F) :
    (BoundedFormulaω.falsum : (L''[[J]])[[ℕ]].Sentenceω) ∉ F := by
  intro hmem
  obtain ⟨S, H, hS, hH, e, hsat⟩ := hc
  obtain ⟨σ, hmono, hrange⟩ := exists_strictMonoOn_interp e S
  obtain ⟨h, hh⟩ := hsat σ hmono hrange
  exact (realizeWith_falsum σ h _ _).mp (hh _ hmem)

/-- **`C0` (no contradiction)**: a certified fragment cannot contain both a sentence and
its negation. -/
theorem MarkerHenkinCert.not_mem_and_not_mem {α : Ordinal.{0}}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hc : MarkerHenkinCert M α F)
    (τ : (L''[[J]])[[ℕ]].Sentenceω) : ¬(τ ∈ F ∧ τ.not ∈ F) := by
  rintro ⟨h1, h2⟩
  obtain ⟨S, H, hS, hH, e, hsat⟩ := hc
  obtain ⟨σ, hmono, hrange⟩ := exists_strictMonoOn_interp e S
  obtain ⟨h, hh⟩ := hsat σ hmono hrange
  exact (realizeWith_not σ h τ _ _).mp (hh _ h2) (hh _ h1)

open scoped Classical in
/-- The finite-member insertion scheme at the consistency level (uniform support preserved). -/
theorem MarkerHenkinConsistent.insert_of_semantic
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {trigger new : (L''[[J]])[[ℕ]].Sentenceω} (hmem : trigger ∈ F)
    (hJ : expJConstsIn (L'' := L'') new ⊆ expJConstsIn (L'' := L'') trigger)
    (hN : henkinConstsIn (L'' := L'') new ⊆ henkinConstsIn (L'' := L'') trigger)
    (hder : ∀ (σ : J → M) (hk : ℕ → M),
      realizeWith σ hk trigger (Empty.elim : Empty → M) Fin.elim0 →
      realizeWith σ hk new (Empty.elim : Empty → M) Fin.elim0) :
    MarkerHenkinConsistent M (insert new F) := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  have hmem' : trigger ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)) := Finset.mem_coe.mpr hmem
  refine ⟨S, H, ?_, ?_, fun β hβ => ?_⟩
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · exact hJ.trans (hS trigger hmem')
    · exact hS τ hτ
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · exact hN.trans (hH trigger hmem')
    · exact hH τ hτ
  · obtain ⟨α, hβα, hα, hb⟩ := hcof β hβ
    refine ⟨α, hβα, hα, ?_⟩
    rw [Finset.coe_insert]
    exact hb.insert_of_semantic hmem' hder

open scoped Classical in
/-- **`C2` (double negation)**: `¬¬φ ∈ F` allows adjoining `φ`. -/
theorem MarkerHenkinConsistent.not_not
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φ : (L''[[J]])[[ℕ]].Sentenceω} (hmem : φ.not.not ∈ F) :
    MarkerHenkinConsistent M (insert φ F) :=
  h.insert_of_semantic hmem
    (by simp [expJConstsIn_not]) (by simp [sentenceJConsts_not])
    fun σ hk hreal => of_not_not fun hn =>
      (realizeWith_not σ hk φ.not _ _).mp hreal ((realizeWith_not σ hk φ _ _).mpr hn)

open scoped Classical in
/-- **`C3` (conjunction components)**: `⋀ᵢ φᵢ ∈ F` allows adjoining every component. -/
theorem MarkerHenkinConsistent.iInf_component
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φs : ℕ → (L''[[J]])[[ℕ]].Sentenceω} (hmem : BoundedFormulaω.iInf φs ∈ F) (k : ℕ) :
    MarkerHenkinConsistent M (insert (φs k) F) :=
  h.insert_of_semantic hmem
    (expJConstsIn_component_iInf φs k) (sentenceJConsts_component_iInf φs k)
    fun σ hk hreal => (realizeWith_iInf σ hk φs _ _).mp hreal k

open scoped Classical in
/-- **`C4'` (negated-disjunction components)**: `¬⋁ᵢ φᵢ ∈ F` allows adjoining every
negated component. -/
theorem MarkerHenkinConsistent.neg_iSup_component
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φs : ℕ → (L''[[J]])[[ℕ]].Sentenceω} (hmem : (BoundedFormulaω.iSup φs).not ∈ F)
    (k : ℕ) : MarkerHenkinConsistent M (insert (φs k).not F) :=
  h.insert_of_semantic hmem
    (by rw [expJConstsIn_not, expJConstsIn_not]; exact expJConstsIn_component_iSup φs k)
    (by rw [henkinConstsIn_not, henkinConstsIn_not]
        exact henkinConstsIn_component_iSup φs k)
    fun σ hk hreal => (realizeWith_not σ hk (φs k) _ _).mpr fun hkk =>
      (realizeWith_not σ hk _ _ _).mp hreal ((realizeWith_iSup σ hk φs _ _).mpr ⟨k, hkk⟩)

open scoped Classical in
/-- **`C1'` (negated implication, antecedent)**: `¬(φ → ψ) ∈ F` allows adjoining `φ`. -/
theorem MarkerHenkinConsistent.neg_imp_left
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φ ψ : (L''[[J]])[[ℕ]].Sentenceω} (hmem : (φ.imp ψ).not ∈ F) :
    MarkerHenkinConsistent M (insert φ F) :=
  h.insert_of_semantic hmem
    (by rw [expJConstsIn_not]; exact expJConstsIn_imp_left φ ψ)
    (by rw [henkinConstsIn_not]; exact henkinConstsIn_imp_left φ ψ)
    fun σ hk hreal => of_not_not fun hφ =>
      (realizeWith_not σ hk (φ.imp ψ) _ _).mp hreal
        ((realizeWith_imp σ hk φ ψ _ _).mpr fun hp => absurd hp hφ)

open scoped Classical in
/-- **`C1'` (negated implication, consequent)**: `¬(φ → ψ) ∈ F` allows adjoining `¬ψ`. -/
theorem MarkerHenkinConsistent.neg_imp_right
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φ ψ : (L''[[J]])[[ℕ]].Sentenceω} (hmem : (φ.imp ψ).not ∈ F) :
    MarkerHenkinConsistent M (insert ψ.not F) :=
  h.insert_of_semantic hmem
    (by rw [expJConstsIn_not, expJConstsIn_not]; exact expJConstsIn_imp_right φ ψ)
    (by rw [henkinConstsIn_not, henkinConstsIn_not]
        exact henkinConstsIn_imp_right φ ψ)
    fun σ hk hreal => (realizeWith_not σ hk ψ _ _).mpr fun hψ =>
      (realizeWith_not σ hk (φ.imp ψ) _ _).mp hreal
        ((realizeWith_imp σ hk φ ψ _ _).mpr fun _ => hψ)

/-! ### Layer 5b engine: re-homogenization

The reusable machinery for the branch/index choice rules (`C1`, `C3'`, `C4`): color the
support tuples of a high-level certificate body by the branch a realizing interpretation
selects, re-homogenize inside the existing suborder via `finiteArityHomogeneousUpTo_beth_stage`
at a level lower by the finite ladder cost `2·|S|+2`, and read off a uniform branch. -/

section Rehomogenize

open Cardinal

variable {D : Type} [LinearOrder D]

/-- The skeleton interpretation determined by a source tuple `t : Fin S.card → D` and a
suborder `e : D ↪o M`: the `i`-th element of `S` maps to `e (t i)`, off `S` to a default. -/
noncomputable def tupleInterp (S : Finset J) (e : D ↪o M) (t : Fin S.card → D) (dflt : M) :
    J → M :=
  fun j => if h : j ∈ S then e (t ((S.orderIsoOfFin rfl).symm ⟨j, h⟩)) else dflt

theorem tupleInterp_orderEmbOfFin (S : Finset J) (e : D ↪o M) (t : Fin S.card → D) (dflt : M)
    (i : Fin S.card) : tupleInterp S e t dflt (S.orderEmbOfFin rfl i) = e (t i) := by
  have hmem : S.orderEmbOfFin rfl i ∈ S := S.orderEmbOfFin_mem rfl i
  rw [tupleInterp, dite_eq_left hmem]
  congr 2
  have hcoe : (⟨S.orderEmbOfFin rfl i, hmem⟩ : ↑S) = S.orderIsoOfFin rfl i :=
    Subtype.ext (S.coe_orderIsoOfFin_apply rfl i).symm
  rw [hcoe, OrderIso.symm_apply_apply]

theorem strictMonoOn_tupleInterp (S : Finset J) (e : D ↪o M) {t : Fin S.card → D}
    (ht : StrictMono t) (dflt : M) : StrictMonoOn (tupleInterp S e t dflt) ↑S := by
  intro j hj j' hj' hlt
  simp only [tupleInterp]
  rw [dite_eq_left (Finset.mem_coe.mp hj), dite_eq_left (Finset.mem_coe.mp hj')]
  exact e.strictMono (ht ((S.orderIsoOfFin rfl).symm.strictMono (Subtype.mk_lt_mk.mpr hlt)))

theorem tupleInterp_mem_range (S : Finset J) (e : D ↪o M) (t : Fin S.card → D) (dflt : M) :
    ∀ j ∈ S, tupleInterp S e t dflt j ∈ Set.range e := by
  intro j hj
  rw [tupleInterp, dite_eq_left hj]
  exact ⟨_, rfl⟩

/-- On the support, `tupleInterp` agrees with any `σ` matching it index-by-index. -/
theorem tupleInterp_eqOn (S : Finset J) (e : D ↪o M) (t : Fin S.card → D) (dflt : M)
    {σ : J → M} (h : ∀ i, e (t i) = σ (S.orderEmbOfFin rfl i)) :
    ∀ j ∈ S, tupleInterp S e t dflt j = σ j := by
  intro j hj
  have : j ∈ Set.range (S.orderEmbOfFin rfl) := by
    rw [S.range_orderEmbOfFin rfl]; exact hj
  obtain ⟨i, rfl⟩ := this
  rw [tupleInterp_orderEmbOfFin, h i]

/-- A finite tuple order-embedding into any infinite linear order exists. -/
theorem exists_orderEmb_fin {D : Type} [LinearOrder D] [Infinite D] (m : ℕ) :
    Nonempty (Fin m ↪o D) := by
  obtain ⟨s, -, hcard⟩ := (Set.infinite_univ (α := D)).exists_subset_card_eq m
  exact ⟨s.orderEmbOfFin hcard⟩

/-- **Support-tuple factoring**: an admissible `σ` for the composite suborder `e'.trans e`
factors through the support into a source tuple `t` landing in `Set.range e'` and matching
`σ` on `S` index-by-index. -/
theorem exists_factor_tuple {D₀ D : Type} [LinearOrder D₀] [LinearOrder D]
    (S : Finset J) (e : D ↪o M) (e' : D₀ ↪o D) {σ : J → M}
    (hmono : StrictMonoOn σ ↑S) (hrange : ∀ j ∈ S, σ j ∈ Set.range (e'.trans e)) :
    ∃ t : Fin S.card → D, StrictMono t ∧ (∀ i, t i ∈ Set.range e') ∧
      (∀ i, e (t i) = σ (S.orderEmbOfFin rfl i)) := by
  have hw : StrictMono (fun i => σ (S.orderEmbOfFin rfl i)) := fun i i' hii =>
    hmono (Finset.mem_coe.mpr (S.orderEmbOfFin_mem rfl i))
      (Finset.mem_coe.mpr (S.orderEmbOfFin_mem rfl i')) ((S.orderEmbOfFin rfl).strictMono hii)
  have hwrange : ∀ i, (OrderEmbedding.ofStrictMono _ hw) i ∈ Set.range (e'.trans e) :=
    fun i => hrange _ (S.orderEmbOfFin_mem rfl i)
  obtain ⟨s, hs⟩ := exists_orderEmbedding_factor (e'.trans e) (OrderEmbedding.ofStrictMono _ hw)
    hwrange
  refine ⟨fun i => e' (s i), e'.strictMono.comp s.strictMono, fun i => ⟨s i, rfl⟩, fun i => ?_⟩
  have hi := DFunLike.congr_fun hs i
  simpa only [RelEmbedding.trans_apply, OrderEmbedding.coe_ofStrictMono] using hi

/-- **The re-homogenization engine.** From a certificate body of `F` at a level `α` exceeding
the target `α₀` by the finite ladder cost `2·|S|+2`, a covering branch family whose members
have skeleton support inside `S`, produce ONE branch `k` and a body of `insert (branch k) F`
at the target level `α₀`. The branch is uniform on the support tuples of the output suborder
(read off `finiteArityHomogeneousUpTo_beth_stage`); every admissible interpretation of the
output suborder factors through a support tuple, whose realizing interpretation selects
`branch k`, and constant-agreement congruence transfers realization back. -/
theorem MarkerHenkinBody.branch_choice
    {α₀ α : Ordinal.{0}} {S : Finset J} {F : Set ((L''[[J]])[[ℕ]].Sentenceω)}
    (hroom : α₀ + ((2 * S.card + 2 : ℕ) : Ordinal) ≤ α)
    (hb : MarkerHenkinBody M α S F)
    (hFsupp : ∀ τ ∈ F, expJConstsIn (L'' := L'') τ ⊆ ↑S)
    {K : Type} [Countable K] (branch : K → ((L''[[J]])[[ℕ]]).Sentenceω)
    (hbranchSupp : ∀ k, expJConstsIn (L'' := L'') (branch k) ⊆ ↑S)
    (hcover : ∀ (σ : J → M) (h : ℕ → M),
      (∀ τ ∈ F, realizeWith σ h τ (Empty.elim : Empty → M) Fin.elim0) →
      ∃ k, realizeWith σ h (branch k) (Empty.elim : Empty → M) Fin.elim0) :
    ∃ k, MarkerHenkinBody M α₀ S (insert (branch k) F) := by
  classical
  obtain ⟨e, hsat⟩ := hb
  -- The source order of the input suborder, and its infiniteness.
  set D := (Order.succ (Cardinal.beth α)).ord.ToType with hD
  have hDinf : Infinite D := by
    rw [hD, Cardinal.infinite_iff, Cardinal.mk_ord_toType]
    exact (Cardinal.aleph0_le_beth α).trans (Order.le_succ _)
  let dflt : M := e (Classical.arbitrary D)
  -- Every source tuple gives an admissible interpretation, hence a realizing `h` and a branch.
  have hadm : ∀ t : Fin S.card ↪o D, StrictMonoOn (tupleInterp S e ⇑t dflt) ↑S ∧
      ∀ j ∈ S, tupleInterp S e ⇑t dflt j ∈ Set.range e := fun t =>
    ⟨strictMonoOn_tupleInterp S e t.strictMono dflt, tupleInterp_mem_range S e ⇑t dflt⟩
  choose hOf hOf_spec using fun t : Fin S.card ↪o D =>
    hsat (tupleInterp S e ⇑t dflt) (hadm t).1 (hadm t).2
  choose colorFn colorFn_spec using fun t : Fin S.card ↪o D =>
    hcover (tupleInterp S e ⇑t dflt) (hOf t) (hOf_spec t)
  -- A canonical support tuple through the (soon-to-be) output suborder gives the uniform value.
  have hCK : Cardinal.mk K ≤ Cardinal.beth α₀ :=
    Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_beth α₀)
  have hI : Cardinal.beth (α₀ + ((2 * S.card + 2 : ℕ) : Ordinal)) ≤ Cardinal.mk D := by
    rw [hD, Cardinal.mk_ord_toType]
    exact (Cardinal.beth_le_beth.mpr hroom).trans (Order.le_succ _)
  obtain ⟨k₀t⟩ := exists_orderEmb_fin (D := D) S.card
  obtain ⟨e', he'⟩ := finiteArityHomogeneousUpTo_beth_stage α₀ S.card hI (fun _ => K)
    (fun _ => hCK) (Function.update (fun _ _ => colorFn k₀t) S.card colorFn)
  -- The uniform branch: the colour of any support tuple through `e'`.
  have hD0inf : Infinite (Order.succ (Cardinal.beth α₀)).ord.ToType := by
    rw [Cardinal.infinite_iff, Cardinal.mk_ord_toType]
    exact (Cardinal.aleph0_le_beth α₀).trans (Order.le_succ _)
  obtain ⟨tcan₀⟩ := exists_orderEmb_fin (D := (Order.succ (Cardinal.beth α₀)).ord.ToType) S.card
  set tcan : Fin S.card ↪o D := tcan₀.trans e' with htcan
  have hcupd : (Function.update (fun _ _ => colorFn k₀t) S.card colorFn) S.card = colorFn :=
    Function.update_self _ _ _
  refine ⟨colorFn tcan, e'.trans e, fun σ hσmono hσrange => ?_⟩
  -- Factor `σ` through `e'.trans e` into a source tuple `t` landing in `Set.range e'`.
  obtain ⟨tf, htf_mono, htf_range, htf_eq⟩ := exists_factor_tuple S e e' hσmono hσrange
  set t : Fin S.card ↪o D := OrderEmbedding.ofStrictMono tf htf_mono with ht
  have ht_range : ∀ i, t i ∈ Set.range e' := htf_range
  have htcan_range : ∀ i, tcan i ∈ Set.range e' := fun i => ⟨tcan₀ i, rfl⟩
  -- Homogeneity: the branch of `t` equals the branch of the canonical tuple.
  have hcol : colorFn t = colorFn tcan := by
    have h := he' S.card le_rfl t tcan ht_range htcan_range
    simpa only [Function.update_self] using h
  -- The realizing `h` for `t`, transferred from `tupleInterp` to `σ` by congruence.
  refine ⟨hOf t, ?_⟩
  have hagree : ∀ j ∈ S, tupleInterp S e ⇑t dflt j = σ j :=
    tupleInterp_eqOn S e ⇑t dflt fun i => htf_eq i
  rintro τ (rfl | hτ)
  · -- The new sentence `branch (colorFn tcan)`.
    rw [← hcol]
    exact (realizeWith_congr (branch (colorFn t))
      (fun c hc => hagree c (Finset.mem_coe.mp (hbranchSupp (colorFn t) hc)))
      (fun _ _ => rfl) _ _).mp (colorFn_spec t)
  · -- An old member `τ ∈ F`.
    exact (realizeWith_congr τ
      (fun c hc => hagree c (Finset.mem_coe.mp (hFsupp τ hτ hc)))
      (fun _ _ => rfl) _ _).mp (hOf_spec t τ hτ)

/-! ### Layer 5b-2: the branch/index choice rules -/

open scoped Classical in
/-- **Consistency-level branch choice** (re-homogenization + the `ω₁`-pigeonhole assembly):
a covering branch family for a `trigger ∈ F`, whose members' constant supports lie inside the
trigger's, yields ONE branch `k` with `insert (branch k) F` consistent. Per target level the
body comes from `MarkerHenkinBody.branch_choice` (asked at the ladder-cost-offset level, kept
below `ω₁` by `add_natCast_lt_omega_one`); the single uniform `k` comes from
`exists_uniform_of_cofinal_countable` (`ω₁` is regular). Uniform support `(S, H)` is preserved. -/
theorem MarkerHenkinConsistent.branch_choice
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {K : Type} [Countable K] (branch : K → (L''[[J]])[[ℕ]].Sentenceω)
    {trigger : (L''[[J]])[[ℕ]].Sentenceω} (hmem : trigger ∈ F)
    (hbJ : ∀ k, expJConstsIn (L'' := L'') (branch k) ⊆ expJConstsIn (L'' := L'') trigger)
    (hbN : ∀ k, henkinConstsIn (L'' := L'') (branch k) ⊆ henkinConstsIn (L'' := L'') trigger)
    (hcover : ∀ (σ : J → M) (hk : ℕ → M),
      realizeWith σ hk trigger (Empty.elim : Empty → M) Fin.elim0 →
      ∃ k, realizeWith σ hk (branch k) (Empty.elim : Empty → M) Fin.elim0) :
    ∃ k, MarkerHenkinConsistent M (insert (branch k) F) := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  have hmem' : trigger ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)) := Finset.mem_coe.mpr hmem
  have hbranchS : ∀ k, expJConstsIn (L'' := L'') (branch k) ⊆ ↑S :=
    fun k => (hbJ k).trans (hS trigger hmem')
  have hstep : ∀ β, β < Ordinal.omega 1 →
      ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧
        ∃ k, MarkerHenkinBody M α S (↑(insert (branch k) F) : Set ((L''[[J]])[[ℕ]].Sentenceω)) := by
    intro β hβ
    obtain ⟨α', hβ'α', hα', hbody⟩ :=
      hcof (β + ((2 * S.card + 2 : ℕ) : Ordinal)) (add_natCast_lt_omega_one hβ (2 * S.card + 2))
    obtain ⟨k, hk⟩ := hbody.branch_choice hβ'α' hS branch hbranchS
      (fun σ hσ hF => hcover σ hσ (hF trigger hmem'))
    exact ⟨β, le_rfl, hβ, k, by rwa [Finset.coe_insert]⟩
  obtain ⟨k, hk⟩ := exists_uniform_of_cofinal_countable
    (fun α k => MarkerHenkinBody M α S (↑(insert (branch k) F) : Set ((L''[[J]])[[ℕ]].Sentenceω)))
    hstep
  refine ⟨k, S, H, ?_, ?_, hk⟩
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · exact (hbJ k).trans (hS trigger hmem')
    · exact hS τ hτ
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · exact (hbN k).trans (hH trigger hmem')
    · exact hH τ hτ

open scoped Classical in
/-- **`C4` (disjunction witness)**: `⋁ᵢ φᵢ ∈ F` yields a uniform disjunct `k` with
`insert (φs k) F` consistent. -/
theorem MarkerHenkinConsistent.iSup_choice
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φs : ℕ → (L''[[J]])[[ℕ]].Sentenceω} (hmem : BoundedFormulaω.iSup φs ∈ F) :
    ∃ k, MarkerHenkinConsistent M (insert (φs k) F) :=
  h.branch_choice φs hmem (fun k => expJConstsIn_component_iSup φs k)
    (fun k => henkinConstsIn_component_iSup φs k)
    (fun σ hk hreal => (realizeWith_iSup σ hk φs _ _).mp hreal)

open scoped Classical in
/-- **`C3'` (negated-conjunction witness)**: `¬⋀ᵢ φᵢ ∈ F` yields a uniform index `k` with
`insert (φs k).not F` consistent. -/
theorem MarkerHenkinConsistent.neg_iInf_choice
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φs : ℕ → (L''[[J]])[[ℕ]].Sentenceω} (hmem : (BoundedFormulaω.iInf φs).not ∈ F) :
    ∃ k, MarkerHenkinConsistent M (insert (φs k).not F) := by
  refine h.branch_choice (fun k => (φs k).not) hmem
    (fun k => by rw [expJConstsIn_not, expJConstsIn_not]; exact expJConstsIn_component_iInf φs k)
    (fun k => by
      rw [henkinConstsIn_not, henkinConstsIn_not]; exact henkinConstsIn_component_iInf φs k)
    (fun σ hk hreal => ?_)
  rw [realizeWith_not, realizeWith_iInf, not_forall] at hreal
  obtain ⟨i, hi⟩ := hreal
  exact ⟨i, (realizeWith_not σ hk (φs i) _ _).mpr hi⟩

open scoped Classical in
/-- **`C1` (implication)**: `φ → ψ ∈ F` — one of `insert φ.not F`, `insert ψ F` is
consistent (the branch is chosen uniformly over the support tuples). -/
theorem MarkerHenkinConsistent.imp_choice
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φ ψ : (L''[[J]])[[ℕ]].Sentenceω} (hmem : φ.imp ψ ∈ F) :
    MarkerHenkinConsistent M (insert φ.not F) ∨ MarkerHenkinConsistent M (insert ψ F) := by
  obtain ⟨b, hb⟩ := h.branch_choice (fun b => cond b ψ φ.not) hmem
    (fun b => by cases b
                 · simpa only [Bool.cond_false, expJConstsIn_not] using expJConstsIn_imp_left φ ψ
                 · simpa only [Bool.cond_true] using expJConstsIn_imp_right φ ψ)
    (fun b => by cases b
                 · simpa only [Bool.cond_false, henkinConstsIn_not] using henkinConstsIn_imp_left
                     φ ψ
                 · simpa only [Bool.cond_true] using henkinConstsIn_imp_right φ ψ)
    (fun σ hk hreal => by
      rw [realizeWith_imp] at hreal
      by_cases hφ : realizeWith σ hk φ (Empty.elim : Empty → M) Fin.elim0
      · exact ⟨true, hreal hφ⟩
      · exact ⟨false, (realizeWith_not σ hk φ _ _).mpr hφ⟩)
  cases b
  · exact Or.inl hb
  · exact Or.inr hb

/-! ### Layer 5c: the Henkin witness rule (C7)

The one closure rule of a different shape: no re-homogenization, but a fresh Henkin constant.
From `∃x φ(x) ∈ F`, pick a witness index `n` outside the finite Henkin support `H`, update the
Henkin interpretation at `n` to the existential witness (per skeleton interpretation), and
adjoin the instance `φ(dₙ)`. The finite-support invariant is what makes "fresh `n`" available. -/

/-- The Henkin witness instance of an existential: `φ` with its last bound variable filled by
the `n`-th Henkin constant. -/
noncomputable def witnessSentence
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) (n : ℕ) : ((L''[[J]])[[ℕ]]).Sentenceω :=
  (φ.openBounds).subst (fun _ => henkinConst n)

omit [LinearOrder J] in
/-- `∃` does not change the mentioned function symbols. -/
theorem functionsIn_ex {α : Type} {m : ℕ}
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω α (m + 1)) :
    BoundedFormulaω.functionsIn φ.ex = BoundedFormulaω.functionsIn φ := by
  simp only [BoundedFormulaω.functionsIn, Set.empty_subset, sup_of_le_left]

omit [LinearOrder J] in
theorem expJConstsIn_ex (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) :
    expJConstsIn (L'' := L'') φ.ex = expJConstsIn (L'' := L'') φ := by
  simp only [expJConstsIn, functionsIn_ex]

omit [LinearOrder J] in
theorem henkinConstsIn_ex (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) :
    henkinConstsIn (L'' := L'') φ.ex = henkinConstsIn (L'' := L'') φ := by
  simp only [henkinConstsIn, sentenceJConsts, functionsIn_ex]

omit [LinearOrder J] in
/-- The witness constant `dₙ`'s only mentioned symbol is the `n`-th Henkin constant. -/
theorem functionsIn_henkinConst (n : ℕ) :
    (henkinConst (L := L''[[J]]) n).functionsIn ⊆
      {(⟨0, Sum.inr n⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l)} := by
  intro s hs
  simp only [henkinConst, Term.functionsIn] at hs
  rcases Set.mem_insert_iff.mp hs with h | h
  · exact h
  · rw [Set.mem_iUnion] at h; obtain ⟨i, _⟩ := h; exact i.elim0

omit [LinearOrder J] in
/-- The witness sentence adds no new function symbol beyond `φ`'s and the fresh constant `dₙ`. -/
theorem functionsIn_witnessSentence (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) (n : ℕ) :
    BoundedFormulaω.functionsIn (witnessSentence φ n) ⊆
      BoundedFormulaω.functionsIn φ ∪ {(⟨0, Sum.inr n⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l)} := by
  refine (BoundedFormulaω.functionsIn_subst _ _).trans ?_
  rw [BoundedFormulaω.functionsIn_openBounds]
  exact Set.union_subset_union_right _
    (Set.iUnion_subset fun _ => functionsIn_henkinConst n)

omit [LinearOrder J] in
theorem expJConstsIn_witnessSentence (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) (n : ℕ) :
    expJConstsIn (L'' := L'') (witnessSentence φ n) ⊆ expJConstsIn (L'' := L'') φ := by
  intro j hj
  rcases (functionsIn_witnessSentence φ n) hj with h | h
  · exact h
  -- Term mode: the goal spells `Sum.inr j` at the whnf'd type `J`, so it is not type-correct at
  -- `implicit` transparency and `simp` cannot discharge the disequality in place.
  · have heq : (⟨0, Sum.inl (Sum.inr j)⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l) = ⟨0, Sum.inr n⟩ :=
      Set.mem_singleton_iff.mp h
    have h2 : (Sum.inl (Sum.inr j) : ((L''[[J]])[[ℕ]]).Functions 0) = Sum.inr n :=
      eq_of_heq (Sigma.mk.inj_iff.mp heq).2
    cases h2

omit [LinearOrder J] in
theorem henkinConstsIn_witnessSentence (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) (n : ℕ) :
    henkinConstsIn (L'' := L'') (witnessSentence φ n) ⊆
      insert n (henkinConstsIn (L'' := L'') φ) := by
  intro m hm
  rcases (functionsIn_witnessSentence φ n) hm with h | h
  · exact Set.mem_insert_of_mem _ h
  · have heq : (⟨0, Sum.inr m⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l) = ⟨0, Sum.inr n⟩ :=
      Set.mem_singleton_iff.mp h
    exact Set.mem_insert_iff.mpr
      (Or.inl (Sum.inr_injective (eq_of_heq (Sigma.mk.inj_iff.mp heq).2)))

omit [LinearOrder J] [LinearOrder M] in
/-- **The semantic bridge**: realizing the witness sentence is realizing `φ` with the last
bound variable set to the Henkin interpretation of `dₙ`. -/
theorem realizeWith_witness (σ : J → M) (h : ℕ → M)
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1) (n : ℕ) :
    realizeWith σ h (witnessSentence φ n) (Empty.elim : Empty → M) Fin.elim0 ↔
      realizeWith σ h φ (Empty.elim : Empty → M) (Fin.snoc Fin.elim0 (h n)) := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  let : (constantsOn ℕ).Structure M := constantsOn.structure h
  show ((φ.openBounds).subst (fun _ => henkinConst n)).Realize (Empty.elim : Empty → M) Fin.elim0 ↔
    φ.Realize (Empty.elim : Empty → M) (Fin.snoc Fin.elim0 (h n))
  rw [BoundedFormulaω.realize_subst]
  refine (realize_openBounds φ _).trans (iff_of_eq ?_)
  congr 1

/-- **Body-level `C7`**: from `∃x φ(x) ∈ F` and a Henkin index `n` fresh for `F`, the witness
instance can be adjoined — update the Henkin interpretation at `n` to the existential witness;
`n`'s freshness leaves every old member unchanged (`realizeWith_congr`). -/
theorem MarkerHenkinBody.witness {α : Ordinal.{0}} {S : Finset J}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hb : MarkerHenkinBody M α S F)
    {φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1} (hmem : φ.ex ∈ F) (n : ℕ)
    (hn : ∀ τ ∈ F, n ∉ henkinConstsIn (L'' := L'') τ) :
    MarkerHenkinBody M α S (insert (witnessSentence φ n) F) := by
  obtain ⟨e, hsat⟩ := hb
  refine ⟨e, fun σ hσmono hσrange => ?_⟩
  obtain ⟨h, hh⟩ := hsat σ hσmono hσrange
  have hex := hh φ.ex hmem
  rw [realizeWith_ex] at hex
  obtain ⟨x, hx⟩ := hex
  have hnφ : n ∉ henkinConstsIn (L'' := L'') φ := by
    rw [← henkinConstsIn_ex]; exact hn φ.ex hmem
  refine ⟨Function.update h n x, ?_⟩
  rintro τ (rfl | hτ)
  · rw [realizeWith_witness, Function.update_self]
    exact (realizeWith_congr φ (fun _ _ => rfl)
      (fun m hm => Function.update_of_ne (ne_of_mem_of_not_mem hm hnφ) x h) _ _).mpr hx
  · exact (realizeWith_congr τ (fun _ _ => rfl)
      (fun m hm => Function.update_of_ne (ne_of_mem_of_not_mem hm (hn τ hτ)) x h) _ _).mpr
      (hh τ hτ)

open scoped Classical in
/-- **`C7` (existential witness)**: `∃x φ(x) ∈ F` yields a fresh Henkin index `n` with
`insert (witnessSentence φ n) F` consistent — the new Henkin support is `insert n H`. -/
theorem MarkerHenkinConsistent.ex_witness
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    {φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω Empty 1} (hmem : φ.ex ∈ F) :
    ∃ n, MarkerHenkinConsistent M (insert (witnessSentence φ n) F) := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  obtain ⟨n, hnH⟩ := Infinite.exists_notMem_finset H
  have hmem' : φ.ex ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)) := Finset.mem_coe.mpr hmem
  have hfresh : ∀ τ ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)), n ∉ henkinConstsIn (L'' := L'') τ :=
    fun τ hτ hnmem => hnH (Finset.mem_coe.mp (hH τ hτ hnmem))
  refine ⟨n, S, insert n H, ?_, ?_, fun β hβ => ?_⟩
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · exact (expJConstsIn_witnessSentence φ n).trans
        ((expJConstsIn_ex φ) ▸ hS φ.ex hmem')
    · exact hS τ hτ
  · rw [Finset.coe_insert]; rintro τ (rfl | hτ)
    · refine (henkinConstsIn_witnessSentence φ n).trans ?_
      rw [Finset.coe_insert]
      exact Set.insert_subset_insert ((henkinConstsIn_ex φ) ▸ hH φ.ex hmem')
    · exact (hH τ hτ).trans (by rw [Finset.coe_insert]; exact Set.subset_insert _ _)
  · obtain ⟨α, hβα, hα, hbody⟩ := hcof β hβ
    refine ⟨α, hβα, hα, ?_⟩
    rw [Finset.coe_insert]
    exact hbody.witness hmem' n hfresh

end Rehomogenize

/-! ## Layer 6a: the finite-support universe and the restricted extension rule

The bespoke finite-Henkin adapter avoids the ambient `ConsistencyPropertyEq` (whose
`extension` field quantifies over ARBITRARY sentences, which Marker consistency cannot
supply at infinite constant-support). Instead it works over the sentences of finite constant
support — exactly the sentences the Marker recursion from the template seed ever produces —
and replaces the arbitrary-sentence `extension` field with a restricted extension rule proved
by the same Layer-5b re-homogenization engine (branch over `Bool`, colour support tuples by
whether `τ` is realized). -/

/-- A sentence of finite constant support: finitely many `J`-constants and finitely many
Henkin constants. The restricted universe the adapter decides over. -/
def HasFiniteConstSupport (τ : ((L''[[J]])[[ℕ]]).Sentenceω) : Prop :=
  ∃ (S : Finset J) (H : Finset ℕ),
    expJConstsIn (L'' := L'') τ ⊆ ↑S ∧ henkinConstsIn (L'' := L'') τ ⊆ ↑H

/-- The subtype of finite-constant-support sentences — the universe of the maximal
finite-support theory. -/
abbrev FSentence := {τ : ((L''[[J]])[[ℕ]]).Sentenceω // HasFiniteConstSupport (L'' := L'') τ}

omit [LinearOrder J] in
/-- Negation preserves finite constant support. -/
theorem HasFiniteConstSupport.not {τ : ((L''[[J]])[[ℕ]]).Sentenceω}
    (hτ : HasFiniteConstSupport (L'' := L'') τ) : HasFiniteConstSupport (L'' := L'') τ.not := by
  obtain ⟨S, H, hS, hH⟩ := hτ
  exact ⟨S, H, by rw [expJConstsIn_not]; exact hS, by rw [henkinConstsIn_not]; exact hH⟩

/-- A body over `S` is a body over any larger support (fewer admissible interpretations). -/
theorem MarkerHenkinBody.enlarge_support {α : Ordinal.{0}} {S S' : Finset J}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hSS : S ⊆ S') (hb : MarkerHenkinBody M α S F) :
    MarkerHenkinBody M α S' F := by
  obtain ⟨e, hsat⟩ := hb
  have hSS' : (↑S : Set J) ⊆ ↑S' := Finset.coe_subset.mpr hSS
  exact ⟨e, fun σ hσmono hσrange => hsat σ
    (fun a ha b hb hab => hσmono (hSS' ha) (hSS' hb) hab) (fun j hj => hσrange j (hSS hj))⟩

open scoped Classical in
/-- **The restricted extension rule** (the replacement for the ambient `extension` field):
any finite-constant-support sentence `τ` can be decided — one of `insert τ F`, `insert τ.not F`
is Marker-consistent. Enlarge the uniform support by `τ`'s finite supports, re-homogenize the
Boolean "is `τ` realized" colouring of the support tuples (`MarkerHenkinBody.branch_choice`,
covering is the unconditional tautology `τ ∨ ¬τ`), and uniformize the branch over the cofinal
`α`-schedule. -/
theorem MarkerHenkinConsistent.extension
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    (τ : ((L''[[J]])[[ℕ]]).Sentenceω) (hτ : HasFiniteConstSupport (L'' := L'') τ) :
    MarkerHenkinConsistent M (insert τ F) ∨ MarkerHenkinConsistent M (insert τ.not F) := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  obtain ⟨Sτ, Hτ, hSτ, hHτ⟩ := hτ
  set S' : Finset J := S ∪ Sτ with hS'def
  set H' : Finset ℕ := H ∪ Hτ with hH'def
  have hSS' : (↑S : Set J) ⊆ ↑S' := by rw [hS'def, Finset.coe_union]; exact Set.subset_union_left
  have hSτS' : (↑Sτ : Set J) ⊆ ↑S' := by rw [hS'def, Finset.coe_union]; exact Set.subset_union_right
  have hHH' : (↑H : Set ℕ) ⊆ ↑H' := by rw [hH'def, Finset.coe_union]; exact Set.subset_union_left
  have hHτH' : (↑Hτ : Set ℕ) ⊆ ↑H' := by rw [hH'def, Finset.coe_union]; exact Set.subset_union_right
  -- Branch support: both `τ` and `τ.not` are supported by `Sτ`.
  have hbJ : ∀ b : Bool, expJConstsIn (L'' := L'') (cond b τ.not τ) ⊆ ↑S' := by
    intro b; cases b
    · exact hSτ.trans hSτS'
    · rw [Bool.cond_true, expJConstsIn_not]; exact hSτ.trans hSτS'
  have hbH : ∀ b : Bool, henkinConstsIn (L'' := L'') (cond b τ.not τ) ⊆ ↑H' := by
    intro b; cases b
    · exact hHτ.trans hHτH'
    · rw [Bool.cond_true, henkinConstsIn_not]; exact hHτ.trans hHτH'
  -- The uniform choice over `Bool`, per target level via re-homogenization.
  have hstep : ∀ β, β < Ordinal.omega 1 →
      ∃ α, β ≤ α ∧ α < Ordinal.omega 1 ∧
        ∃ b : Bool, MarkerHenkinBody M α S'
          (↑(insert (cond b τ.not τ) F) : Set ((L''[[J]])[[ℕ]]).Sentenceω) := by
    intro β hβ
    obtain ⟨α', hβ'α', hα', hbody⟩ :=
      hcof (β + ((2 * S'.card + 2 : ℕ) : Ordinal)) (add_natCast_lt_omega_one hβ (2 * S'.card + 2))
    have hbody' : MarkerHenkinBody M α' S' (↑F : Set ((L''[[J]])[[ℕ]]).Sentenceω) :=
      hbody.enlarge_support (Finset.subset_union_left)
    obtain ⟨b, hb⟩ := hbody'.branch_choice hβ'α'
      (fun ρ hρ => (hS ρ hρ).trans hSS') (fun b => cond b τ.not τ) hbJ
      (fun σ hk _ => by
        by_cases hτr : realizeWith σ hk τ (Empty.elim : Empty → M) Fin.elim0
        · exact ⟨false, hτr⟩
        · exact ⟨true, (realizeWith_not σ hk τ _ _).mpr hτr⟩)
    exact ⟨β, le_rfl, hβ, b, by rwa [Finset.coe_insert]⟩
  obtain ⟨b, hb⟩ := exists_uniform_of_cofinal_countable
    (fun α b => MarkerHenkinBody M α S'
      (↑(insert (cond b τ.not τ) F) : Set ((L''[[J]])[[ℕ]]).Sentenceω)) hstep
  have hcons : MarkerHenkinConsistent M (insert (cond b τ.not τ) F) := by
    refine ⟨S', H', ?_, ?_, hb⟩
    · rw [Finset.coe_insert]; rintro ρ (rfl | hρ)
      · exact hbJ b
      · exact (hS ρ hρ).trans hSS'
    · rw [Finset.coe_insert]; rintro ρ (rfl | hρ)
      · exact hbH b
      · exact (hH ρ hρ).trans hHH'
  cases b
  · exact Or.inl hcons
  · exact Or.inr hcons

/-! ## Layer 6b: the equality closure rules (C5/C6)

The equality rules the term-model quotient and truth lemma will need on the restricted
maximal theory. Both are proved semantically (certification is realizability in `M`, whose
equality is genuine) via unconditional/entailed insertion, with finite constant support
tracked through the syntactic support API. -/

omit [LinearOrder J] in
/-- A sentence mentioning only finitely many function symbols has finite constant support:
`expJConstsIn`/`henkinConstsIn` are preimages of `functionsIn` under injective maps. -/
theorem HasFiniteConstSupport_of_functionsIn_finite {τ : ((L''[[J]])[[ℕ]]).Sentenceω}
    (hfin : (BoundedFormulaω.functionsIn τ).Finite) : HasFiniteConstSupport (L'' := L'') τ := by
  have hgexp : Function.Injective
      (fun j : J => (⟨0, Sum.inl (Sum.inr j)⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l)) := by
    intro a b hab; injection hab with _ h2; exact Sum.inr_injective (Sum.inl_injective h2)
  have hghen : Function.Injective
      (fun m : ℕ => (⟨0, Sum.inr m⟩ : Σ l, ((L''[[J]])[[ℕ]]).Functions l)) := by
    intro a b hab; injection hab with _ h2; exact Sum.inr_injective h2
  refine ⟨(hfin.preimage hgexp.injOn).toFinset, (hfin.preimage hghen.injOn).toFinset, ?_, ?_⟩
  · rw [Set.Finite.coe_toFinset]; exact subset_rfl
  · rw [Set.Finite.coe_toFinset]; exact subset_rfl

/-- **Body-level entailed insertion**: if the members of `F` semantically entail `new` under
every interpretation, adjoining `new` preserves the body (same suborder, same witnesses). -/
theorem MarkerHenkinBody.insert_of_entailed {α : Ordinal.{0}} {S : Finset J}
    {F : Set ((L''[[J]])[[ℕ]].Sentenceω)} (hb : MarkerHenkinBody M α S F)
    (new : ((L''[[J]])[[ℕ]]).Sentenceω)
    (hent : ∀ (σ : J → M) (hk : ℕ → M),
      (∀ ρ ∈ F, realizeWith σ hk ρ (Empty.elim : Empty → M) Fin.elim0) →
      realizeWith σ hk new (Empty.elim : Empty → M) Fin.elim0) :
    MarkerHenkinBody M α S (insert new F) := by
  obtain ⟨e, hsat⟩ := hb
  refine ⟨e, fun σ hm hr => ?_⟩
  obtain ⟨h, hh⟩ := hsat σ hm hr
  refine ⟨h, ?_⟩
  rintro ρ (rfl | hρ)
  · exact hent σ h hh
  · exact hh ρ hρ

open scoped Classical in
/-- **Consistency-level entailed insertion**: a finite-support sentence entailed by `F` (under
every interpretation) can be adjoined; the uniform support grows by the new sentence's finite
supports. No re-homogenization (the entailment is unconditional over the branch). -/
theorem MarkerHenkinConsistent.insert_entailed
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    (new : ((L''[[J]])[[ℕ]]).Sentenceω) (hnew : HasFiniteConstSupport (L'' := L'') new)
    (hent : ∀ (σ : J → M) (hk : ℕ → M),
      (∀ ρ ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)), realizeWith σ hk ρ
        (Empty.elim : Empty → M) Fin.elim0) →
      realizeWith σ hk new (Empty.elim : Empty → M) Fin.elim0) :
    MarkerHenkinConsistent M (insert new F) := by
  obtain ⟨S, H, hS, hH, hcof⟩ := h
  obtain ⟨Snew, Hnew, hSnew, hHnew⟩ := hnew
  refine ⟨S ∪ Snew, H ∪ Hnew, ?_, ?_, fun β hβ => ?_⟩
  · rw [Finset.coe_insert]; rintro ρ (rfl | hρ)
    · exact hSnew.trans (Finset.coe_subset.mpr Finset.subset_union_right)
    · exact (hS ρ hρ).trans (Finset.coe_subset.mpr Finset.subset_union_left)
  · rw [Finset.coe_insert]; rintro ρ (rfl | hρ)
    · exact hHnew.trans (Finset.coe_subset.mpr Finset.subset_union_right)
    · exact (hH ρ hρ).trans (Finset.coe_subset.mpr Finset.subset_union_left)
  · obtain ⟨α, hβα, hα, hbody⟩ := hcof β hβ
    refine ⟨α, hβα, hα, ?_⟩
    rw [Finset.coe_insert]
    exact (hbody.enlarge_support Finset.subset_union_left).insert_of_entailed new hent

open scoped Classical in
/-- **`C5` (equality reflexivity)**: `t = t` can always be adjoined — it is valid, so any
realizing interpretation realizes it too. -/
theorem MarkerHenkinConsistent.eq_refl
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    (t : ((L''[[J]])[[ℕ]]).Term (Empty ⊕ Fin 0)) :
    MarkerHenkinConsistent M (insert (BoundedFormulaω.equal t t) F) := by
  refine h.insert_entailed (BoundedFormulaω.equal t t) ?_ (fun σ hk _ => ?_)
  · exact HasFiniteConstSupport_of_functionsIn_finite
      ((Term.functionsIn_finite t).union (Term.functionsIn_finite t))
  · rw [realizeWith_equal]

omit [LinearOrder J] [LinearOrder M] in
/-- The `C6` substitution instance mentions no symbol beyond the old instance `φ(t₁)` and the
equality sentence — the syntactic support bound behind `eq_subst`'s finite support. -/
theorem functionsIn_eq_subst_subset (t₁ t₂ : ((L''[[J]])[[ℕ]]).Term Empty)
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω (Fin 1) 0) :
    BoundedFormulaω.functionsIn (φ.subst (fun _ => t₂)) ⊆
      BoundedFormulaω.functionsIn (φ.subst (fun _ => t₁)) ∪
        BoundedFormulaω.functionsIn (BoundedFormulaω.equal
          (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
          (t₂.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))) := by
  refine (BoundedFormulaω.functionsIn_subst (fun _ => t₂) φ).trans (Set.union_subset ?_ ?_)
  · exact (BoundedFormulaω.functionsIn_subset_subst (fun _ => t₁) φ).trans Set.subset_union_left
  · refine Set.iUnion_subset fun _ => ?_
    rw [← Term.functionsIn_relabel (Sum.inl : Empty → Empty ⊕ Fin 0) t₂]
    exact Set.subset_union_of_subset_right Set.subset_union_right _

omit [LinearOrder J] [LinearOrder M] in
/-- Realizing a relabel of a closed term is realizing the term (the extra bound slot is
vacuous). -/
theorem termValueWith_relabel_inl (σ : J → M) (hk : ℕ → M)
    (t : ((L''[[J]])[[ℕ]]).Term Empty) :
    termValueWith σ hk (t.relabel Sum.inl) (Sum.elim (Empty.elim : Empty → M) Fin.elim0)
      = termValueWith σ hk t (Empty.elim : Empty → M) := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  let : (constantsOn ℕ).Structure M := constantsOn.structure hk
  show (t.relabel Sum.inl).realize (Sum.elim Empty.elim Fin.elim0) = t.realize Empty.elim
  rw [Term.realize_relabel]
  exact congrArg (fun v => Term.realize v t) (Subsingleton.elim _ _)

omit [LinearOrder J] [LinearOrder M] in
/-- The substitution-of-a-closed-term bridge: realizing `φ(t)` is realizing `φ` with its bound
variable set to the value of `t`. -/
theorem realizeWith_subst_const (σ : J → M) (hk : ℕ → M)
    (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω (Fin 1) 0) (t : ((L''[[J]])[[ℕ]]).Term Empty) :
    realizeWith σ hk (φ.subst (fun _ => t)) (Empty.elim : Empty → M) Fin.elim0 ↔
      realizeWith σ hk φ (fun _ => termValueWith σ hk t (Empty.elim : Empty → M)) Fin.elim0 := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  let : (constantsOn ℕ).Structure M := constantsOn.structure hk
  show (φ.subst (fun _ => t)).Realize Empty.elim Fin.elim0 ↔
    φ.Realize (fun _ => t.realize Empty.elim) Fin.elim0
  rw [BoundedFormulaω.realize_subst]

open scoped Classical in
/-- **`C6` (equality substitution)**: from `t₁ = t₂ ∈ F` and `φ(t₁) ∈ F`, the instance `φ(t₂)`
can be adjoined — the equality forces equal term values, and `realizeWith_subst_const`
transports `φ`. The support of `φ(t₂)` stays inside `F`'s uniform support
(`functionsIn_eq_subst_subset`). -/
theorem MarkerHenkinConsistent.eq_subst
    {F : Finset ((L''[[J]])[[ℕ]].Sentenceω)} (h : MarkerHenkinConsistent M F)
    (t₁ t₂ : ((L''[[J]])[[ℕ]]).Term Empty) (φ : ((L''[[J]])[[ℕ]]).BoundedFormulaω (Fin 1) 0)
    (hmem_eq : BoundedFormulaω.equal (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
      (t₂.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ F)
    (hmem_φ : φ.subst (fun _ => t₁) ∈ F) :
    MarkerHenkinConsistent M (insert (φ.subst (fun _ => t₂)) F) := by
  have hmem_eq' : BoundedFormulaω.equal (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
      (t₂.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈
      (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)) := Finset.mem_coe.mpr hmem_eq
  have hmem_φ' : φ.subst (fun _ => t₁) ∈ (↑F : Set ((L''[[J]])[[ℕ]].Sentenceω)) :=
    Finset.mem_coe.mpr hmem_φ
  have hnew : HasFiniteConstSupport (L'' := L'') (φ.subst (fun _ => t₂)) := by
    obtain ⟨S, H, hS, hH, -⟩ := h
    refine ⟨S, H, fun j hj => ?_, fun m hm => ?_⟩
    · rcases functionsIn_eq_subst_subset t₁ t₂ φ hj with h1 | h2
      · exact hS _ hmem_φ' h1
      · exact hS _ hmem_eq' h2
    · rcases functionsIn_eq_subst_subset t₁ t₂ φ hm with h1 | h2
      · exact hH _ hmem_φ' h1
      · exact hH _ hmem_eq' h2
  refine h.insert_entailed (φ.subst (fun _ => t₂)) hnew (fun σ hk hF => ?_)
  have heq := hF _ hmem_eq'
  have hφ1 := hF _ hmem_φ'
  rw [realizeWith_equal, termValueWith_relabel_inl, termValueWith_relabel_inl] at heq
  rw [realizeWith_subst_const] at hφ1 ⊢
  rw [← heq]
  exact hφ1

/-! ## Layer 6c: the maximal finite-support theory (Zorn)

The finite closure calculus (C0–C7) is turned into a complete theory over the finite-support
universe by a finite-character Zorn argument, mirroring `ConsistencyProperty.chain_closure`
but with completeness only for finite-support sentences — exactly what the restricted truth
lemma will need. Parameterized by a consistent seed (the base consistency hook is a separate
cross-file integration; the abstract machinery here fixes the shape it must feed). -/

/-- Negation on the finite-support universe. -/
def FSentence.not (τ : FSentence (L'' := L'') (J := J)) : FSentence (L'' := L'') (J := J) :=
  ⟨τ.1.not, τ.2.not⟩

variable (M)

open scoped Classical in
/-- **Finite-character Marker consistency** of a set of finite-support sentences: every finite
subset is Marker–Henkin consistent. This is the family Zorn runs over. -/
def MarkerConsistentFamily (X : Set (FSentence (L'' := L'') (J := J))) : Prop :=
  ∀ F : Finset (FSentence (L'' := L'') (J := J)), ↑F ⊆ X →
    MarkerHenkinConsistent M (F.image Subtype.val)

variable {M}

/-- Finite-character consistency is downward-closed in the set. -/
theorem MarkerConsistentFamily.mono {X X' : Set (FSentence (L'' := L'') (J := J))}
    (hXX : X' ⊆ X) (h : MarkerConsistentFamily M X) : MarkerConsistentFamily M X' :=
  fun F hF => h F (hF.trans hXX)

open scoped Classical in
/-- **Chain closure**: the union of a nonempty `⊆`-chain of finite-character-consistent sets is
finite-character consistent — a finite subset of the union lies in one chain member. -/
theorem MarkerConsistentFamily.sUnion_chain
    {𝒞 : Set (Set (FSentence (L'' := L'') (J := J)))}
    (h𝒞 : ∀ Y ∈ 𝒞, MarkerConsistentFamily M Y) (hchain : IsChain (· ⊆ ·) 𝒞)
    (hne : 𝒞.Nonempty) : MarkerConsistentFamily M (⋃₀ 𝒞) := by
  have key : ∀ F : Finset (FSentence (L'' := L'') (J := J)),
      (↑F : Set _) ⊆ ⋃₀ 𝒞 → ∃ Y ∈ 𝒞, (↑F : Set _) ⊆ Y := by
    intro F
    induction F using Finset.induction with
    | empty => intro _; obtain ⟨Y, hY⟩ := hne; exact ⟨Y, hY, by simp⟩
    | insert a s ha ih =>
      intro hsub
      have hsub' : (↑s : Set _) ⊆ ⋃₀ 𝒞 :=
        (Finset.coe_subset.mpr (Finset.subset_insert a s)).trans hsub
      obtain ⟨Y₁, hY₁, hsY₁⟩ := ih hsub'
      have haU : a ∈ ⋃₀ 𝒞 := hsub (by simp)
      obtain ⟨Y₂, hY₂, haY₂⟩ := haU
      rcases eq_or_ne Y₁ Y₂ with rfl | hne12
      · refine ⟨Y₁, hY₁, ?_⟩
        rw [Finset.coe_insert, Set.insert_subset_iff]; exact ⟨haY₂, hsY₁⟩
      · rcases hchain.total hY₁ hY₂ with h12 | h21
        · refine ⟨Y₂, hY₂, ?_⟩
          rw [Finset.coe_insert, Set.insert_subset_iff]; exact ⟨haY₂, hsY₁.trans h12⟩
        · refine ⟨Y₁, hY₁, ?_⟩
          rw [Finset.coe_insert, Set.insert_subset_iff]; exact ⟨h21 haY₂, hsY₁⟩
  intro F hF
  obtain ⟨Y, hYmem, hFY⟩ := key F hF
  exact h𝒞 Y hYmem F hFY

open scoped Classical in
/-- **The maximal finite-support theory**: any finite-character-consistent seed extends to a
maximal one (Zorn, chain closure supplying the upper bounds). -/
theorem exists_maximal_markerConsistent (X₀ : Set (FSentence (L'' := L'') (J := J)))
    (hX₀ : MarkerConsistentFamily M X₀) :
    ∃ m, X₀ ⊆ m ∧ Maximal (MarkerConsistentFamily M) m := by
  refine zorn_subset_nonempty {X | MarkerConsistentFamily M X} (fun 𝒞 h𝒞S hchain hne => ?_)
    X₀ hX₀
  exact ⟨⋃₀ 𝒞, MarkerConsistentFamily.sUnion_chain (fun Y hY => h𝒞S hY) hchain hne,
    fun s hs => Set.subset_sUnion_of_mem hs⟩

/-! ### Membership calculus of the maximal theory -/

open scoped Classical in
/-- A sentence outside a maximal theory is refuted by some finite fragment: adjoining it to
that fragment breaks consistency. -/
theorem not_mem_of_maximal {m : Set (FSentence (L'' := L'') (J := J))}
    (hmax : Maximal (MarkerConsistentFamily M) m) {τ : FSentence (L'' := L'') (J := J)}
    (hτ : τ ∉ m) :
    ∃ F : Finset (FSentence (L'' := L'') (J := J)), ↑F ⊆ m ∧
      ¬ MarkerHenkinConsistent M (insert τ.val (F.image Subtype.val)) := by
  have h1 : ¬ MarkerConsistentFamily M (insert τ m) := fun hc =>
    hτ (hmax.2 hc (Set.subset_insert τ m) (Set.mem_insert τ m))
  simp only [MarkerConsistentFamily, not_forall] at h1
  obtain ⟨F, hFsub, hFncon⟩ := h1
  by_cases hτF : τ ∈ F
  · refine ⟨F.erase τ, ?_, ?_⟩
    · intro x hx
      obtain ⟨hxτ, hxF⟩ := Finset.mem_erase.mp (Finset.mem_coe.mp hx)
      exact (Set.mem_insert_iff.mp (hFsub (Finset.mem_coe.mpr hxF))).resolve_left hxτ
    · have heq : F.image Subtype.val = insert τ.val ((F.erase τ).image Subtype.val) := by
        rw [← Finset.image_insert, Finset.insert_erase hτF]
      rw [heq] at hFncon; exact hFncon
  · exact absurd (hmax.1 F (fun x hx => (Set.mem_insert_iff.mp (hFsub hx)).resolve_left
      (fun heq => hτF (heq ▸ Finset.mem_coe.mp hx)))) hFncon

open scoped Classical in
/-- **Restricted completeness**: a maximal finite-support theory decides every finite-support
sentence. From maximality, `insert τ m` and `insert τ.not m` are both inconsistent as families
when `τ, τ.not ∉ m`; combining the two refuting fragments and applying the extension rule
yields a contradiction. -/
theorem MarkerConsistentFamily.mem_or_not_mem {m : Set (FSentence (L'' := L'') (J := J))}
    (hmax : Maximal (MarkerConsistentFamily M) m) (τ : FSentence (L'' := L'') (J := J)) :
    τ ∈ m ∨ FSentence.not τ ∈ m := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨hτ, hτn⟩ := hcon
  obtain ⟨F₁, hF₁sub, hF₁ncon⟩ := not_mem_of_maximal hmax hτ
  obtain ⟨F₂, hF₂sub, hF₂ncon⟩ := not_mem_of_maximal hmax hτn
  have hGsub : (↑(F₁ ∪ F₂) : Set _) ⊆ m := by
    rw [Finset.coe_union]; exact Set.union_subset hF₁sub hF₂sub
  have hGcon : MarkerHenkinConsistent M ((F₁ ∪ F₂).image Subtype.val) := hmax.1 _ hGsub
  have h₁ : (F₁.image Subtype.val) ⊆ (F₁ ∪ F₂).image Subtype.val :=
    Finset.image_subset_image Finset.subset_union_left
  have h₂ : (F₂.image Subtype.val) ⊆ (F₁ ∪ F₂).image Subtype.val :=
    Finset.image_subset_image Finset.subset_union_right
  rcases hGcon.extension τ.val τ.2 with hc | hc
  · exact hF₁ncon (hc.mono (Finset.insert_subset_insert _ h₁))
  · exact hF₂ncon (hc.mono (Finset.insert_subset_insert _ h₂))

open scoped Classical in
/-- **The membership-insertion principle** for the maximal theory: a finite-support sentence
whose adjunction to every fragment of `m` stays consistent is a member of `m`. This turns each
fragment-level closure rule into a membership rule. -/
theorem MarkerConsistentFamily.mem_of_insert_consistent
    {m : Set (FSentence (L'' := L'') (J := J))}
    (hmax : Maximal (MarkerConsistentFamily M) m) (new : FSentence (L'' := L'') (J := J))
    (hins : ∀ F : Finset (FSentence (L'' := L'') (J := J)), ↑F ⊆ m →
      MarkerHenkinConsistent M (insert new.val (F.image Subtype.val))) : new ∈ m := by
  have hcons : MarkerConsistentFamily M (insert new m) := by
    intro F hF
    by_cases hnew : new ∈ F
    · have heq : F.image Subtype.val = insert new.val ((F.erase new).image Subtype.val) := by
        rw [← Finset.image_insert, Finset.insert_erase hnew]
      rw [heq]
      refine hins (F.erase new) (fun x hx => ?_)
      obtain ⟨hxnew, hxF⟩ := Finset.mem_erase.mp (Finset.mem_coe.mp hx)
      exact (Set.mem_insert_iff.mp (hF (Finset.mem_coe.mpr hxF))).resolve_left hxnew
    · exact hmax.1 F (fun x hx => (Set.mem_insert_iff.mp (hF hx)).resolve_left
        (fun heq => hnew (heq ▸ Finset.mem_coe.mp hx)))
  exact hmax.2 hcons (Set.subset_insert new m) (Set.mem_insert new m)

open scoped Classical in
/-- **The membership-closure engine**: a fragment-level closure rule (adjoining `new` to any
consistent fragment containing the trigger stays consistent) lifts, given `trigger ∈ m`, to
`new ∈ m`. Every named closure membership rule below is a one-line instance. -/
theorem MarkerConsistentFamily.mem_of_trigger {m : Set (FSentence (L'' := L'') (J := J))}
    (hmax : Maximal (MarkerConsistentFamily M) m) {trigger : FSentence (L'' := L'') (J := J)}
    (htrig : trigger ∈ m) (new : FSentence (L'' := L'') (J := J))
    (rule : ∀ (G : Finset ((L''[[J]])[[ℕ]].Sentenceω)), trigger.val ∈ G →
      MarkerHenkinConsistent M G → MarkerHenkinConsistent M (insert new.val G)) : new ∈ m := by
  refine MarkerConsistentFamily.mem_of_insert_consistent hmax new (fun F hF => ?_)
  have hsub : (↑(insert trigger F) : Set _) ⊆ m := by
    rw [Finset.coe_insert]; exact Set.insert_subset_iff.mpr ⟨htrig, hF⟩
  have hGcon : MarkerHenkinConsistent M ((insert trigger F).image Subtype.val) := hmax.1 _ hsub
  rw [Finset.image_insert] at hGcon
  exact (rule _ (Finset.mem_insert_self trigger.val (F.image Subtype.val)) hGcon).mono
    (Finset.insert_subset_insert _ (Finset.subset_insert _ _))

/-- **`C2` in membership form**: `¬¬φ ∈ m` implies `φ ∈ m`. -/
theorem MarkerConsistentFamily.mem_not_not {m : Set (FSentence (L'' := L'') (J := J))}
    (hmax : Maximal (MarkerConsistentFamily M) m) {φ : FSentence (L'' := L'') (J := J)}
    (hmem : FSentence.not (FSentence.not φ) ∈ m) : φ ∈ m :=
  MarkerConsistentFamily.mem_of_trigger hmax hmem φ (fun _ htg hG => hG.not_not htg)

end FiniteClosure

end FirstOrder.Language

end

end _Consolidated_001

-- Source: InfinitaryLogic.Methods.Skolem
section _Consolidated_002

/-!
# L_{ω₁ω} Skolem functions

Infinitary analogue of Mathlib's `Language.skolem₁`: a Skolem function symbol for each L_{ω₁ω}
formula `ψ(x₀, …, x_{n-1}, x_n)`, interpreted by Hilbert choice to witness `∃ x_n, ψ`. This is the
ambient one-layer Skolem language iterated by the `skolemStage`/`skolemColim` tower
(`SkolemColimit.lean`) and consumed by the Ehrenfeucht–Mostowski term model (`EMTermModel.lean`),
whose Skolem-witness transport (`skWitness_universal`) is powered by `skolem₁ω_funMap_spec`.
Note `skolem₁ω L` is **uncountable** (a symbol per `BoundedFormulaω`); the countable
*family-restricted* variant is `localSkolem` (`LocalSkolem.lean`), which adjoins symbols only for
a countable family `Γ` and is the basis of the `Llocal`/`Γlocal` re-base.

**Only `∃` is Skolemized here.** The countable connectives `⋁`/`⋀` are *not* given object-language
selectors — witnessing them is external (the EM term model's `OmegaComplete` mixin). So this layer
adds function symbols only; `iSup`/`iInf` are untouched.

## Main definitions

* `skolem₁ω L` — the Skolem language (arity-`n` symbol per `L.BoundedFormulaω Empty (n+1)`).
* `skolem₁ωStructure` — the Hilbert-choice interpretation on any `L`-structure.
* `skolemTerm ψ ts` — the Skolem witness term in `L.sum (skolem₁ω L)`.

## Main result

* `skolem₁ω_funMap_spec` — the **Skolem axiom schema** (semantic form): if `∃ a, ψ(x, a)` then
  `ψ` holds at `x` extended by the Skolem value. Consumed by the EM term model's
  `skWitness_universal` (the `all`-case Skolem input of `truthLemmaStage`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u' w

namespace FirstOrder.Language

variable (L : Language.{u, v})

/-- The **L_{ω₁ω} Skolem language**: an arity-`n` function symbol for every formula
`ψ : L.BoundedFormulaω Empty (n+1)` (to witness the last variable `x_n`), and no relation symbols.
Infinitary analogue of `Language.skolem₁`. -/
def skolem₁ω : Language :=
  ⟨fun n => L.BoundedFormulaω Empty (n + 1), fun _ => Empty⟩

variable {L} {M : Type w} [L.Structure M] [Nonempty M]

/-- The Skolem structure on `M`: each Skolem symbol `ψ` is interpreted as a Hilbert-choice witness
for `∃ x_n, ψ(x, x_n)` (junk choice when no witness exists). -/
noncomputable instance skolem₁ωStructure : (skolem₁ω L).Structure M where
  funMap {_} ψ x := Classical.epsilon fun a => ψ.Realize (Empty.elim : Empty → M) (Fin.snoc x a)
  RelMap {_} r := r.elim

/-- The **Skolem witness term** for `∃ x_n, ψ(ts, x_n)`: the Skolem function symbol `ψ` (in the
`skolem₁ω` summand) applied to the argument terms `ts`, as a term of `L.sum (skolem₁ω L)`. -/
def skolemTerm {γ : Type u'} {n : ℕ} (ψ : L.BoundedFormulaω Empty (n + 1))
    (ts : Fin n → (L.sum (skolem₁ω L)).Term γ) : (L.sum (skolem₁ω L)).Term γ :=
  Term.func (Sum.inr ψ : (L.sum (skolem₁ω L)).Functions n) ts

/-- **Skolem axiom schema** (semantic form). If `∃ a, ψ(x, a)` holds in `M`, then `ψ` holds at `x`
extended by the Skolem value `funMap ψ x`. This is `Classical.epsilon_spec`; it is exactly what
lets the `C7` quantifier-witness rule be discharged by a `skolemTerm`. -/
theorem skolem₁ω_funMap_spec {n : ℕ} (ψ : L.BoundedFormulaω Empty (n + 1)) (x : Fin n → M)
    (h : ∃ a, ψ.Realize (Empty.elim : Empty → M) (Fin.snoc x a)) :
    ψ.Realize (Empty.elim : Empty → M)
      (Fin.snoc x (Structure.funMap (L := skolem₁ω L) ψ x)) := by
  show ψ.Realize (Empty.elim : Empty → M)
    (Fin.snoc x (Classical.epsilon fun a => ψ.Realize (Empty.elim : Empty → M) (Fin.snoc x a)))
  exact Classical.epsilon_spec h

/-! ### Syntactic-to-semantic bridge: the Skolem term realizes to the chosen witness

These connect the *syntactic* `skolemTerm` to the *semantic* Skolem function of
`skolem₁ωStructure`. **Currently unused API**: the envisioned consistency-property consumer (a
`C7` quantifier-witness discharge) never materialized — the live consumer of this file is the EM
term model, which uses `skolem₁ω_funMap_spec` directly. Kept as the natural entry points for any
future syntactic Skolemization. -/

/-- The syntactic Skolem term evaluates to the semantic Skolem function value: realizing
`skolemTerm ψ ts` under `v` is `funMap ψ` applied to the realized arguments. Definitional, via
`Term.realize_func` and `funMap_sumInr`. -/
theorem realize_skolemTerm {γ : Type u'} {n : ℕ} (ψ : L.BoundedFormulaω Empty (n + 1))
    (ts : Fin n → (L.sum (skolem₁ω L)).Term γ) (v : γ → M) :
    (skolemTerm ψ ts).realize v
      = Structure.funMap (L := skolem₁ω L) ψ (fun i => (ts i).realize v) := by
  simp only [skolemTerm]
  rfl

/-- **Skolem witness lemma** (currently unused). If, under the assignment given by `ts`, the
formula `ψ` has a witness for its last variable, then the Skolem term `skolemTerm ψ ts` *is* such
a witness: `ψ` holds at the realized arguments extended by the realized Skolem term. -/
theorem exists_witness_skolemTerm {γ : Type u'} {n : ℕ} (ψ : L.BoundedFormulaω Empty (n + 1))
    (ts : Fin n → (L.sum (skolem₁ω L)).Term γ) (v : γ → M)
    (h : ∃ a, ψ.Realize (Empty.elim : Empty → M) (Fin.snoc (fun i => (ts i).realize v) a)) :
    ψ.Realize (Empty.elim : Empty → M)
      (Fin.snoc (fun i => (ts i).realize v) ((skolemTerm ψ ts).realize v)) := by
  rw [realize_skolemTerm]
  exact skolem₁ω_funMap_spec ψ (fun i => (ts i).realize v) h

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Methods.SkolemColimit
section _Consolidated_003

/-!
# Iterated Skolemization: the staged language tower and its colimit `L^Sk`

The bespoke Ehrenfeucht–Mostowski term model needs a language in which *every* formula's
existential has a Skolem function (so the term-model truth lemma can witness nested `∃`'s). One
layer (`skolem₁ω`) is not closed under its own witness formulas, so we iterate:

* `L₀ = L`, `L_{k+1} = L_k.sum (skolem₁ω L_k)` (`skolemStage`);
* the colimit `L^Sk = colim_k L_k` (next) is **Skolem-complete**: an `L^Sk`-formula lives at some
  finite stage `k`, and its existential's Skolem function appears at stage `k+1`.

This is *ambient* infrastructure: the family `Γ*` consumed by the truth lemma is a **countable**
staged closure inside `L^Sk`. Caveat: the EM term model's `EMContext` also needs the **full atom
diagram** over `L^Sk`, which *does* enumerate its continuum-many symbols — the reason for the
countable family-restricted re-base (`localSkolem` and the `Llocal`/`Γlocal` tower in
`LocalSkolem.lean`/`LocalTower.lean`); `skolemColim` is retained as exploratory infrastructure.

For `L : Language.{0,0}` every stage stays in `Type 0` (`BoundedFormulaω Empty n` over a `{0,0}`
language is `Type 0`), so the tower has no universe blowup.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable (L : Language.{0, 0})

/-- The **staged Skolem language tower**: `skolemStage L 0 = L` and
`skolemStage L (k+1) = (skolemStage L k).sum (skolem₁ω (skolemStage L k))`. Each step adjoins a
Skolem function symbol for every formula of the previous stage. -/
def skolemStage : ℕ → Language.{0, 0}
  | 0 => L
  | k + 1 => (skolemStage k).sum (skolem₁ω (skolemStage k))

@[simp] theorem skolemStage_zero : skolemStage L 0 = L := rfl

@[simp] theorem skolemStage_succ (k : ℕ) :
    skolemStage L (k + 1) = (skolemStage L k).sum (skolem₁ω (skolemStage L k)) := rfl

/-- The stage-`k` → stage-`(k+1)` language embedding: the left injection of the sum. Its
`onFunction`/`onRelation` carry stage-`k` symbols into stage-`(k+1)`. -/
def skolemStageHom (k : ℕ) : skolemStage L k →ᴸ skolemStage L (k + 1) :=
  LHom.sumInl

/-! ### Sequential colimit of types -/

/-- The sequential colimit of a tower of types `F 0 → F 1 → …` along maps `φ`, as the quotient of
`Σ k, F k` identifying `⟨k, x⟩` with `⟨k+1, φ k x⟩`. -/
def DirectedColim (F : ℕ → Type) (φ : ∀ k, F k → F (k + 1)) : Type :=
  Quot (fun a b : Σ k, F k => b = ⟨a.1 + 1, φ a.1 a.2⟩)

/-- The canonical inclusion of stage `k` into the colimit. -/
def DirectedColim.incl {F : ℕ → Type} {φ : ∀ k, F k → F (k + 1)} (k : ℕ) (x : F k) :
    DirectedColim F φ :=
  Quot.mk _ ⟨k, x⟩

/-- Inclusions commute with the tower maps: a stage-`k` element and its image at stage `k+1` have
the same colimit class. -/
theorem DirectedColim.incl_step {F : ℕ → Type} {φ : ∀ k, F k → F (k + 1)} (k : ℕ) (x : F k) :
    DirectedColim.incl (φ := φ) (k + 1) (φ k x) = DirectedColim.incl (φ := φ) k x := by
  symm
  exact Quot.sound rfl

/-! ### The colimit language `L^Sk` and the stage cocone -/

/-- The **iterated-Skolemization colimit language** `L^Sk = colim_k (skolemStage L k)`. Its
function/relation symbols at each arity are the sequential colimits of the staged symbol types. An
`L^Sk`-symbol lives at a finite stage; in particular every `L^Sk`-formula's existential acquires a
Skolem function at the next stage, so `L^Sk` is Skolem-complete. -/
def skolemColim : Language.{0, 0} where
  Functions m :=
    DirectedColim (fun k => (skolemStage L k).Functions m) (fun k x =>
        (skolemStageHom L k).onFunction x)
  Relations m :=
    DirectedColim (fun k => (skolemStage L k).Relations m) (fun k x =>
        (skolemStageHom L k).onRelation x)

/-- The cocone: the inclusion of stage `k` into the colimit language `L^Sk`. On symbols it is the
colimit inclusion `DirectedColim.incl k`. -/
def skolemStageInclusion (k : ℕ) : skolemStage L k →ᴸ skolemColim L where
  onFunction {m} f :=
    DirectedColim.incl (F := fun j => (skolemStage L j).Functions m)
      (φ := fun j x => (skolemStageHom L j).onFunction x) k f
  onRelation {m} r :=
    DirectedColim.incl (F := fun j => (skolemStage L j).Relations m)
      (φ := fun j x => (skolemStageHom L j).onRelation x) k r

/-! ### Stage structures on a fixed model -/

section Structures

variable {M : Type} [L.Structure M] [Nonempty M]

/-- The **stage-`k` structure** on a fixed `L`-model `M`: stage `0` is `M`'s own `L`-structure, and
each successor stage adds the Hilbert-choice interpretation of the new Skolem symbols
(`skolem₁ωStructure`) on top of the previous stage, via the sum structure. -/
@[implicit_reducible] noncomputable def skolemStageStructure : (k : ℕ) →
    (skolemStage L k).Structure M
  | 0 => ‹L.Structure M›
  | k + 1 =>
      letI := skolemStageStructure k
      inferInstanceAs (((skolemStage L k).sum (skolem₁ω (skolemStage L k))).Structure M)

/-- Stage coherence (functions): a stage-`k` symbol pushed to stage `k+1` interprets the same way.
This is the cocone-compatibility witnessing the colimit interpretation is well-defined. -/
theorem skolemStageStructure_funMap_succ {k m : ℕ}
    (f : (skolemStage L k).Functions m) (x : Fin m → M) :
    @Structure.funMap (skolemStage L (k + 1)) M (skolemStageStructure L (k + 1)) m
        ((skolemStageHom L k).onFunction f) x
      = @Structure.funMap (skolemStage L k) M (skolemStageStructure L k) m f x :=
  rfl

/-- Stage coherence (relations). -/
theorem skolemStageStructure_relMap_succ {k m : ℕ}
    (r : (skolemStage L k).Relations m) (x : Fin m → M) :
    @Structure.RelMap (skolemStage L (k + 1)) M (skolemStageStructure L (k + 1)) m
        ((skolemStageHom L k).onRelation r) x
      = @Structure.RelMap (skolemStage L k) M (skolemStageStructure L k) m r x :=
  rfl

/-- The **colimit structure** `L^Sk`-structure on `M`: a colimit symbol is interpreted through any
stage representative, well-defined by the (definitional) stage coherence above. -/
@[implicit_reducible] noncomputable def skolemColimStructure : (skolemColim L).Structure M where
  funMap {m} f x :=
    Quot.lift
      (fun p => @Structure.funMap (skolemStage L p.1) M (skolemStageStructure L p.1) m p.2 x)
      (fun a b hab => by subst hab; exact (skolemStageStructure_funMap_succ L a.2 x).symm) f
  RelMap {m} r x :=
    Quot.lift
      (fun p => @Structure.RelMap (skolemStage L p.1) M (skolemStageStructure L p.1) m p.2 x)
      (fun a b hab => by subst hab; exact (skolemStageStructure_relMap_succ L a.2 x).symm) r

/-- The stage inclusion is an **expansion**: the colimit structure restricts to the stage
structure along `skolemStageInclusion` (the colimit `funMap`/`RelMap` on an included symbol
computes — by `rfl` — to the stage interpretation). -/
theorem skolemStageInclusion_isExpansionOn (k : ℕ) :
    letI : (skolemStage L k).Structure M := skolemStageStructure L k
    letI : (skolemColim L).Structure M := skolemColimStructure L
    (skolemStageInclusion L k).IsExpansionOn M :=
  letI : (skolemStage L k).Structure M := skolemStageStructure L k
  letI : (skolemColim L).Structure M := skolemColimStructure L
  ⟨fun _ _ => rfl, fun _ _ => rfl⟩

/-- **Semantic preservation by stage inclusion** (deliverable 4): transporting a stage-`k` formula
into `L^Sk` along `skolemStageInclusion` preserves its realization in `M`. Immediate from
`realize_mapLanguage` and the expansion property above. -/
theorem realize_map_stageInclusion (k : ℕ) {n : ℕ}
    (φ : (skolemStage L k).BoundedFormulaω Empty n) (v : Empty → M) (xs : Fin n → M) :
    letI : (skolemStage L k).Structure M := skolemStageStructure L k
    letI : (skolemColim L).Structure M := skolemColimStructure L
    (φ.mapLanguage (skolemStageInclusion L k)).Realize v xs ↔ φ.Realize v xs := by
  let : (skolemStage L k).Structure M := skolemStageStructure L k
  let : (skolemColim L).Structure M := skolemColimStructure L
  have := skolemStageInclusion_isExpansionOn (L := L) (M := M) k
  exact BoundedFormulaω.realize_mapLanguage (skolemStageInclusion L k) φ v xs

end Structures

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Methods.SkolemClosure
section _Consolidated_004

/-!
# Staged set-closure (generic core for the Skolem-closed family `Γ*`)

The bespoke EM truth lemma inducts over a countable formula family `Γ*` that is closed under
subformulas, countable-connective components, existential Skolem-witness instances, and the
template renamings. This file provides the **language-agnostic** staged-closure machinery — closing
a seed set `Γ₀` under a pointwise expansion `stepOne : α → Set α` via explicit stages (no
impredicative least-closure) — together with countability and the consumer-facing closure lemma.

The concrete formula `stepOne` (subformulas / components / Skolem witnesses / renamings) inside
`skolemColim L` is layered on top in a later chunk; `Γ*` will be `setClosure` of that step applied
to the lifted EM starting family.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable {α : Type*}

/-- Stages of closing `Γ₀` under the pointwise expansion `stepOne`: stage `0` is the seed, each
successor adds `stepOne x` for every `x` already present. Increasing by construction. -/
def iterClosure (stepOne : α → Set α) (Γ₀ : Set α) : ℕ → Set α
  | 0 => Γ₀
  | k + 1 => iterClosure stepOne Γ₀ k ∪ ⋃ x ∈ iterClosure stepOne Γ₀ k, stepOne x

/-- The **staged closure** of `Γ₀` under `stepOne`: the union over all finite stages. -/
def setClosure (stepOne : α → Set α) (Γ₀ : Set α) : Set α :=
  ⋃ k, iterClosure stepOne Γ₀ k

/-- The seed is contained in the closure (it is stage `0`). -/
theorem subset_setClosure (stepOne : α → Set α) (Γ₀ : Set α) : Γ₀ ⊆ setClosure stepOne Γ₀ :=
  Set.subset_iUnion (iterClosure stepOne Γ₀) 0

/-- **Closure property** (consumer-facing): the expansion of any member stays in the closure. If
`x ∈ Γ*` then `stepOne x ⊆ Γ*`. -/
theorem stepOne_subset_setClosure (stepOne : α → Set α) (Γ₀ : Set α) {x : α}
    (hx : x ∈ setClosure stepOne Γ₀) : stepOne x ⊆ setClosure stepOne Γ₀ := by
  obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hx
  intro y hy
  exact Set.mem_iUnion.mpr ⟨k + 1, Or.inr (Set.mem_biUnion hk hy)⟩

/-- Each stage is countable, given a countable seed and a pointwise-countable step. -/
theorem iterClosure_countable (stepOne : α → Set α) {Γ₀ : Set α} (hΓ₀ : Γ₀.Countable)
    (hstep : ∀ x, (stepOne x).Countable) : ∀ k, (iterClosure stepOne Γ₀ k).Countable := by
  intro k
  induction k with
  | zero => exact hΓ₀
  | succ k ih => exact ih.union (ih.biUnion fun x _ => hstep x)

/-- The closure is countable, given a countable seed and a pointwise-countable step. -/
theorem setClosure_countable (stepOne : α → Set α) {Γ₀ : Set α} (hΓ₀ : Γ₀.Countable)
    (hstep : ∀ x, (stepOne x).Countable) : (setClosure stepOne Γ₀).Countable :=
  Set.countable_iUnion (iterClosure_countable stepOne hΓ₀ hstep)

/-! ### Subformula / connective-component step (any language) -/

/-- Immediate subformulas and countable-connective components of a formula, over **any** language:
`imp` gives both parts, `all` gives the body (one higher arity), `iSup`/`iInf` give all
countably-many components, and the atomic forms give none. -/
def bfSubformulas {Λ : Language.{0, 0}} :
    (Σ n, Λ.BoundedFormulaω Empty n) → Set (Σ n, Λ.BoundedFormulaω Empty n)
  | ⟨_, .imp φ ψ⟩ => {⟨_, φ⟩, ⟨_, ψ⟩}
  | ⟨_, .all φ⟩ => {⟨_, φ⟩}
  | ⟨_, .iSup φs⟩ => Set.range fun k => ⟨_, φs k⟩
  | ⟨_, .iInf φs⟩ => Set.range fun k => ⟨_, φs k⟩
  | _ => ∅

/-- `bfSubformulas` is pointwise countable. -/
theorem bfSubformulas_countable {Λ : Language.{0, 0}} (χ : Σ n, Λ.BoundedFormulaω Empty n) :
    (bfSubformulas χ).Countable := by
  obtain ⟨n, φ⟩ := χ
  cases φ with
  | imp φ ψ => exact (Set.countable_singleton _).insert _
  | all φ => exact Set.countable_singleton _
  | iSup φs => exact Set.countable_range _
  | iInf φs => exact Set.countable_range _
  | falsum => exact Set.countable_empty
  | equal _ _ => exact Set.countable_empty
  | rel _ _ => exact Set.countable_empty

/-! ### Staged formulas and the colimit projection -/

variable (L : Language.{0, 0})

/-- A colimit-language formula packaged with its arity. -/
abbrev ColimFormula := Σ n, (skolemColim L).BoundedFormulaω Empty n

/-- A formula tagged with the finite language **stage** at which it lives. The closure works at
this staged level — so the existential-witness Skolem term is directly available at the next stage
— and projects to a colimit formula only via `toColimFormula`. This avoids ever inverting the
colimit quotient. -/
abbrev SkFormula := Σ k : ℕ, Σ n : ℕ, (skolemStage L k).BoundedFormulaω Empty n

/-- Project a staged formula to a colimit-language formula, transporting along the stage inclusion
`skolemStageInclusion L k`. `Γ*` in the colimit language is the image of the staged closure under
this map. -/
def toColimFormula : SkFormula L → ColimFormula L
  | ⟨k, n, φ⟩ => ⟨n, φ.mapLanguage (skolemStageInclusion L k)⟩

/-- The subformula/component step at the **staged** level: take `bfSubformulas` of the stage-`k`
formula, keeping the stage `k` fixed. -/
def skSubStep : SkFormula L → Set (SkFormula L)
  | ⟨k, χ⟩ => (fun p => (⟨k, p⟩ : SkFormula L)) '' bfSubformulas χ

/-- The staged subformula step is pointwise countable. -/
theorem skSubStep_countable (χ : SkFormula L) : (skSubStep L χ).Countable := by
  obtain ⟨k, χ⟩ := χ
  exact (bfSubformulas_countable χ).image _

/-! ### Existential Skolem-witness step (stage `k` → `k+1`) -/

/-- The **Skolem-witness body** of `∃x ψ` (with `ψ` the `(n+1)`-ary matrix at stage `k`): substitute
the stage-`(k+1)` Skolem term `skolemTerm ψ` (of the remaining `n` variables) for the witnessed
variable. Built with the template substitution pattern `openBounds → subst → relabel`, placing the
Skolem term in the last slot. Lives at stage `k+1` and arity `n`. -/
def skolemWitnessFormula {k n : ℕ} (ψ : (skolemStage L k).BoundedFormulaω Empty (n + 1)) :
    (skolemStage L (k + 1)).BoundedFormulaω Empty n :=
  (((ψ.openBounds.mapLanguage (skolemStageHom L k)).subst
    (Fin.snoc (fun i => Term.var i) (skolemTerm ψ (fun i => Term.var i)))).relabel Sum.inr)

/-- The **Skolem-witness step**: Skolemize the (primitive) universal quantifier. For `∀x φ` at
stage `k`, add the witness body of its negation `∃x ¬φ`, namely `(¬φ)[skolemTerm (¬φ)]`, at stage
`k+1`. Since `∃xψ = ¬∀x¬ψ`, this covers existentials too. Other forms add nothing. -/
def skWitnessStep : SkFormula L → Set (SkFormula L)
  | ⟨k, n, .all φ⟩ => {⟨k + 1, n, skolemWitnessFormula L φ.not⟩}
  | _ => ∅

/-- The Skolem-witness step is pointwise countable (a singleton on `∀`, empty otherwise). -/
theorem skWitnessStep_countable (χ : SkFormula L) : (skWitnessStep L χ).Countable := by
  obtain ⟨k, n, φ⟩ := χ
  cases φ <;> first | exact Set.countable_singleton _ | exact Set.countable_empty

/-! ### The Skolem-closed staged family `Γ*` -/

/-- The full staged closure step: subformulas/components together with Skolem witnesses. (Template
renamings are added where the truth lemma needs them, in a later chunk.) -/
def skStep (χ : SkFormula L) : Set (SkFormula L) := skSubStep L χ ∪ skWitnessStep L χ

theorem skStep_countable (χ : SkFormula L) : (skStep L χ).Countable :=
  (skSubStep_countable L χ).union (skWitnessStep_countable L χ)

/-- The **Skolem-closed staged family** generated by a seed set of staged formulas. -/
def Γstar (Γ₀ : Set (SkFormula L)) : Set (SkFormula L) := setClosure (skStep L) Γ₀

/-- `Γ*` is countable when the seed is. -/
theorem Γstar_countable {Γ₀ : Set (SkFormula L)} (hΓ₀ : Γ₀.Countable) : (Γstar L Γ₀).Countable :=
  setClosure_countable (skStep L) hΓ₀ (skStep_countable L)

/-- The seed is contained in `Γ*`. -/
theorem subset_Γstar (Γ₀ : Set (SkFormula L)) : Γ₀ ⊆ Γstar L Γ₀ := subset_setClosure _ _

/-- **Closure property** of `Γ*`: the full step of any member stays in `Γ*`. -/
theorem skStep_subset_Γstar {Γ₀ : Set (SkFormula L)} {χ : SkFormula L} (hχ : χ ∈ Γstar L Γ₀) :
    skStep L χ ⊆ Γstar L Γ₀ := stepOne_subset_setClosure _ _ hχ

/-- Subformulas/components of a `Γ*` member stay in `Γ*`. -/
theorem skSubStep_subset_Γstar {Γ₀ : Set (SkFormula L)} {χ : SkFormula L} (hχ : χ ∈ Γstar L Γ₀) :
    skSubStep L χ ⊆ Γstar L Γ₀ :=
  (Set.subset_union_left).trans (skStep_subset_Γstar L hχ)

/-- The Skolem witness of a `Γ*` member stays in `Γ*`. -/
theorem skWitnessStep_subset_Γstar {Γ₀ : Set (SkFormula L)} {χ : SkFormula L}
    (hχ : χ ∈ Γstar L Γ₀) : skWitnessStep L χ ⊆ Γstar L Γ₀ :=
  (Set.subset_union_right).trans (skStep_subset_Γstar L hχ)

/-! ### Colimit image and enumeration -/

/-- The colimit-language image of `Γ*` is countable. -/
theorem toColimFormula_image_Γstar_countable {Γ₀ : Set (SkFormula L)} (hΓ₀ : Γ₀.Countable) :
    (toColimFormula L '' Γstar L Γ₀).Countable :=
  (Γstar_countable L hΓ₀).image _

/-- An **enumeration** of `Γ*`'s colimit image as a sequence `ℕ → ColimFormula L`, suitable as the
formula family fed to `morleyHanfExtractionTail_holds`
(whose extraction yields tail-indiscernibility
on `Set.range`). Exists since the image is countable and nonempty. -/
theorem exists_ΓEnum {Γ₀ : Set (SkFormula L)} (hΓ₀ : Γ₀.Countable)
    (hne : (toColimFormula L '' Γstar L Γ₀).Nonempty) :
    ∃ ΓEnum : ℕ → ColimFormula L, toColimFormula L '' Γstar L Γ₀ = Set.range ΓEnum :=
  (toColimFormula_image_Γstar_countable L hΓ₀).exists_eq_range hne

end FirstOrder.Language

end

end _Consolidated_004

-- Source: InfinitaryLogic.Methods.LocalSkolem
section _Consolidated_005

/-!
# Local (family-restricted) Skolem language `localSkolem`

The full Skolem language `skolem₁ω L` adjoins a function symbol for **every** `L_{ω₁ω}` formula, so
it is **uncountable** (`BoundedFormulaω` is uncountable). That makes the colimit `skolemColim L` and
its de-substituted atom diagram uncountable, which is fatal for the Ehrenfeucht–Mostowski term
model:
the extracted tail-indiscernible family `Γ` would have to be uncountable,
but the cheap infinite-Ramsey
extraction (`MorleyHanfExtractionTail`) only produces indiscernibility over a **countable** family.

The fix is to Skolemize only a **countable family** `Γ` of formulas. `localSkolem L Γ` adjoins one
arity-`n` function symbol per `(n+1)`-ary formula *in `Γ`*. When `Γ` is countable, `localSkolem L Γ`
is countable — the first ingredient of the countable local Skolem tower `Llocal`/`Γlocal` that will
re-base the EM term model (keeping `skolemColim` as exploratory infrastructure).

This file builds the language, its Hilbert-choice structure, and its countability. The mutually
recursive language/closure tower is a later chunk.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

variable (L : Language.{0, 0})

/-- The **local Skolem language** over a family `Γ` of `L`-formulas: an arity-`n` function symbol
for
each `(n+1)`-ary formula **that lies in `Γ`** (witnessing its last existential), and no relation
symbols. Unlike `skolem₁ω L` (which Skolemizes *all* formulas and is uncountable), this stays
countable whenever `Γ` is. -/
def localSkolem (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) : Language.{0, 0} where
  Functions n := {φ : L.BoundedFormulaω Empty (n + 1) //
    (⟨n + 1, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ Γ}
  Relations _ := Empty

variable {L}

/-- The **local Skolem structure** on `M`: each symbol (a formula `φ` of `Γ`) is interpreted as a
Hilbert-choice witness for `∃ xₙ, φ`, exactly as in `skolem₁ωStructure` but only for the symbols of
the restricted family. -/
noncomputable instance localSkolemStructure {M : Type w} [L.Structure M] [Nonempty M]
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) : (localSkolem L Γ).Structure M where
  funMap {_} φ x := Classical.epsilon fun a => φ.1.Realize (Empty.elim : Empty → M) (Fin.snoc x a)
  RelMap {_} r := r.elim

/-- **Local Skolem axiom schema** (semantic form). If `∃ a, φ(x, a)` holds in `M`,
then the witnessed
body `φ` holds at `x` extended by the Skolem value `funMap φ x`. This is `Classical.epsilon_spec`;
the local analogue of `skolem₁ω_funMap_spec`, powering the local EM term model's Skolem-witness
transport. -/
theorem localSkolem_funMap_spec {M : Type w} [L.Structure M] [Nonempty M]
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} {n : ℕ}
    (φ : (localSkolem L Γ).Functions n) (x : Fin n → M)
    (h : ∃ a, φ.1.Realize (Empty.elim : Empty → M) (Fin.snoc x a)) :
    φ.1.Realize (Empty.elim : Empty → M)
      (Fin.snoc x (Structure.funMap (L := localSkolem L Γ) φ x)) := by
  show φ.1.Realize (Empty.elim : Empty → M)
    (Fin.snoc x (Classical.epsilon fun a => φ.1.Realize (Empty.elim : Empty → M) (Fin.snoc x a)))
  exact Classical.epsilon_spec h

/-- The arity-`n` function symbols of `localSkolem L Γ` are countable when `Γ` is: each is a formula
of `Γ`, so they inject into `↥Γ`. -/
theorem localSkolem_functions_countable (Γ : Set (Σ n, L.BoundedFormulaω Empty n))
    (hΓ : Γ.Countable) (n : ℕ) : Countable ((localSkolem L Γ).Functions n) := by
  have : Countable ↥Γ := hΓ.to_subtype
  have hinj : Function.Injective
      (fun φ : (localSkolem L Γ).Functions n => (⟨⟨n + 1, φ.1⟩, φ.2⟩ : ↥Γ)) := by
    rintro ⟨φa, ha⟩ ⟨φb, hb⟩ h
    simp only [Subtype.mk.injEq, Sigma.mk.injEq, heq_eq_eq, true_and] at h
    exact Subtype.ext h
  exact hinj.countable

/-- The full (all-arity) function-symbol type of `localSkolem L Γ` is countable when `Γ` is. -/
theorem localSkolem_sigma_functions_countable (Γ : Set (Σ n, L.BoundedFormulaω Empty n))
    (hΓ : Γ.Countable) : Countable (Σ n, (localSkolem L Γ).Functions n) := by
  have : Countable ↥Γ := hΓ.to_subtype
  have hinj : Function.Injective
      (fun p : (Σ n, (localSkolem L Γ).Functions n) => (⟨⟨p.1 + 1, p.2.1⟩, p.2.2⟩ : ↥Γ)) := by
    rintro ⟨na, φa, ha⟩ ⟨nb, φb, hb⟩ h
    simp only [Subtype.mk.injEq, Sigma.mk.injEq] at h
    obtain ⟨hn, hφ⟩ := h
    obtain rfl : na = nb := Nat.succ_injective hn
    obtain rfl : φa = φb := eq_of_heq hφ
    rfl
  exact hinj.countable

/-- `localSkolem L Γ` has no relation symbols, so its relation-symbol type is
(trivially) countable. -/
theorem localSkolem_sigma_relations_countable
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Countable (Σ n, (localSkolem L Γ).Relations n) :=
  (show Function.Injective
      (fun p : (Σ n, (localSkolem L Γ).Relations n) => (p.2.elim : ℕ)) from
    fun a _ _ => a.2.elim).countable

end FirstOrder.Language

end

end _Consolidated_005

-- Source: InfinitaryLogic.Methods.LocalTower
section _Consolidated_006

/-!
# The countable local Skolem tower `Llocal` / `Γlocal`

`localSkolem L Γ` (in `LocalSkolem.lean`) adjoins a Skolem function symbol only for the formulas
of a
**countable** family `Γ`, and so stays countable. But one layer is not closed under its own witness
formulas, so — exactly as `skolemStage`/`skolemColim` do for the *uncountable* full Skolemization —
we iterate. The difference is that here the family `Γ` grows *in lock-step* with the language,
so the
language and the family are **mutually recursive**:

* `L₀ = L`, `Γ₀` = the seed family;
* `L_{k+1} = L_k.sum (localSkolem L_k (skolemNeed Γ_k))` — adjoin Skolem symbols for the
  **Skolem-need family** `skolemNeed Γ_k = Γ_k ∪ {¬ψ | ∀ψ ∈ Γ_k}`: the EM truth lemma's `all` case
  consumes the witness symbol of the *negated body* `¬ψ` (cf. `skWitnessStep` in
  `SkolemClosure.lean` and `skWitnessTerm … ψ₀.not` in `EMTermModel.lean`), so Skolemizing `Γ_k`
  alone would miss exactly the symbol the rebased truth lemma needs;
* `Γ_{k+1}` = the subformula/component closure of a seed built from `skolemNeed Γ_k` (lifted along
  the language inclusion), the Skolem-witness bodies of the new symbols, and a reserved
  deForm-closure slot.

The mutual recursion is packaged as a single `ℕ`-indexed sequence of `LocalStage` bundles
(language +
family + countability certificates), sidestepping dependent-recursion sprawl. The **deliverable of
this chunk** is that every stage is countable — both the language's symbol types and the family
`Γ_k` — which is what keeps the eventual local colimit `L_Γ` countable (the fatal size problem that
`localSkolem` was introduced to fix). The local colimit, its cocone inclusions, and the transported
countability live in `LocalColimit.lean`; here we stop at the tower and its stagewise countability.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

/-! ### Countability of `Language.sum` symbol types

A sum language's arity-graded symbol type is the fibrewise disjoint sum, so its total `Σ`-type is
countable as soon as both summands' `Σ`-types are. These feed the successor-language countability
certificate in `LocalStage.succ`. -/

/-- The full function-symbol type of `L.sum L'` is countable when both summands' are. -/
theorem sum_sigma_functions_countable {L L' : Language.{0, 0}}
    (h : Countable (Σ n, L.Functions n)) (h' : Countable (Σ n, L'.Functions n)) :
    Countable (Σ n, (L.sum L').Functions n) := by
  have := h; have := h'
  exact (Equiv.sigmaSumDistrib (fun n => L.Functions n)
      (fun n => L'.Functions n)).injective.countable

/-- The full relation-symbol type of `L.sum L'` is countable when both summands' are. -/
theorem sum_sigma_relations_countable {L L' : Language.{0, 0}}
    (h : Countable (Σ n, L.Relations n)) (h' : Countable (Σ n, L'.Relations n)) :
    Countable (Σ n, (L.sum L').Relations n) := by
  have := h; have := h'
  exact (Equiv.sigmaSumDistrib (fun n => L.Relations n)
      (fun n => L'.Relations n)).injective.countable

variable {L : Language.{0, 0}}

/-! ### The local Skolem witness term and formula

For a symbol of `localSkolem L Γ` — that is, a formula `φ ∈ Γ` of arity `n+1` — the witness body of
`∃ xₙ, φ` is `φ[skolemTerm]`, built with the template pattern `openBounds → subst → relabel` exactly
as `skolemWitnessFormula` does in `SkolemClosure.lean`, but using the *local* Skolem symbol (which
exists precisely because `φ ∈ Γ`). This is the arity-`n` formula, over `L.sum (localSkolem L Γ)`,
added to the successor family. -/

/-- The **local Skolem witness term** for the symbol `sym` (a formula `φ ∈ Γ` of arity `n+1`): the
function symbol `sym` — in the `localSkolem` summand — applied to the argument terms `ts`, as a term
of `L.sum (localSkolem L Γ)`. Local analogue of `skolemTerm`. -/
def localSkolemTerm {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} {γ : Type*} {n : ℕ}
    (sym : (localSkolem L Γ).Functions n)
    (ts : Fin n → (L.sum (localSkolem L Γ)).Term γ) : (L.sum (localSkolem L Γ)).Term γ :=
  Term.func (Sum.inr sym : (L.sum (localSkolem L Γ)).Functions n) ts

/-- The **local Skolem witness formula** for the symbol `sym` (a formula `φ ∈ Γ` of arity `n+1`):
substitute the local Skolem term for the witnessed last variable of `φ`, yielding the arity-`n`
formula `φ[skolemTerm]` over `L.sum (localSkolem L Γ)`. Local analogue of `skolemWitnessFormula`. -/
def localSkolemWitnessFormula {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} {n : ℕ}
    (sym : (localSkolem L Γ).Functions n) : (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n :=
  ((sym.1.openBounds.mapLanguage (LHom.sumInl : L →ᴸ L.sum (localSkolem L Γ))).subst
    (Fin.snoc (fun i => Term.var i) (localSkolemTerm sym (fun i => Term.var i)))).relabel Sum.inr

/-! ### The Skolem-need family: `Γ` plus the negated bodies of its universals

The EM truth lemma's `all` case for `∀ψ` uses the Skolem witness of the **negation** of the body:
`skWitnessTerm … ψ.not` (mirroring `skWitnessStep` in the full `Γ*`, which adds the witness body of
`¬ψ` for every `.all ψ`). So the successor language must carry a local Skolem symbol for `¬ψ`, not
just for the members of `Γ` themselves. `skolemNeed Γ` is the countable enlargement that provisions
exactly these symbols. -/

/-- The negated body contributed by a single family member: a universal `∀ψ` (arity `n`)
contributes `¬ψ` (arity `n+1`) — the formula whose local Skolem symbol the EM `all`-case consumes;
every other form contributes nothing. -/
def allNegBody : (Σ n, L.BoundedFormulaω Empty n) → Set (Σ n, L.BoundedFormulaω Empty n)
  | ⟨_, .all ψ⟩ => {⟨_, ψ.not⟩}
  | _ => ∅

/-- `allNegBody` is pointwise countable (a singleton on `∀`, empty otherwise). -/
theorem allNegBody_countable (p : Σ n, L.BoundedFormulaω Empty n) : (allNegBody p).Countable := by
  obtain ⟨n, φ⟩ := p
  cases φ <;> first | exact Set.countable_singleton _ | exact Set.countable_empty

/-- The **Skolem-need family**: `Γ` together with the negated bodies of its universal members.
This — not `Γ` itself — is the family the successor stage Skolemizes. -/
def skolemNeed (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, L.BoundedFormulaω Empty n) :=
  Γ ∪ ⋃ p ∈ Γ, allNegBody p

/-- The Skolem-need family is countable when `Γ` is. -/
theorem skolemNeed_countable {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable) :
    (skolemNeed Γ).Countable :=
  hΓ.union (hΓ.biUnion fun p _ => allNegBody_countable p)

/-- `Γ` is contained in its Skolem-need family. -/
theorem subset_skolemNeed (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) : Γ ⊆ skolemNeed Γ :=
  Set.subset_union_left

/-- **The guarantee the EM `all`-case needs**: if `∀ψ ∈ Γ` then `¬ψ ∈ skolemNeed Γ`, so the local
Skolem language over `skolemNeed Γ` carries a witness symbol for `∃ xₙ, ¬ψ`. -/
theorem not_mem_skolemNeed_of_all_mem {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} {n : ℕ}
    {ψ : L.BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ Γ) :
    (⟨n + 1, ψ.not⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ skolemNeed Γ :=
  Or.inr (Set.mem_biUnion h rfl)

/-- The local Skolem **witness symbol** for (the negated body of) a universal family member — the
arity-`n` function symbol of `localSkolem L (skolemNeed Γ)` witnessing `∃ xₙ, ¬ψ`. -/
def skolemNeedSymbol {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} {n : ℕ}
    {ψ : L.BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ Γ) :
    (localSkolem L (skolemNeed Γ)).Functions n :=
  ⟨ψ.not, not_mem_skolemNeed_of_all_mem h⟩

/-! ### Seed of the successor family

The seed of `Γ_{k+1}` (before the subformula/component closure) has three parts. Each is countable
when `Γ` is, so the whole seed is. -/

/-- The **lift** of `Γ` into the successor language `L.sum (localSkolem L Γ)` along the left
injection `LHom.sumInl`. Arity is preserved. -/
def liftGamma (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n) :=
  (fun p : Σ n, L.BoundedFormulaω Empty n =>
    (⟨p.1, p.2.mapLanguage (LHom.sumInl : L →ᴸ L.sum (localSkolem L Γ))⟩ :
      Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n)) '' Γ

/-- The lift of a countable family is countable (image of a countable set). -/
theorem liftGamma_countable {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable) :
    (liftGamma Γ).Countable := hΓ.image _

/-- The **Skolem-witness seed**: the witness formula of every local Skolem symbol. Indexed by the
symbol type `Σ n, (localSkolem L Γ).Functions n`, which is countable when `Γ` is. -/
def localSkWitnessSeed (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n) :=
  Set.range fun sym : Σ n, (localSkolem L Γ).Functions n =>
    (⟨sym.1, localSkolemWitnessFormula sym.2⟩ :
      Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n)

/-- The Skolem-witness seed is countable: it is the range of a map out of the (countable) local
Skolem symbol type. -/
theorem localSkWitnessSeed_countable {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable) :
    (localSkWitnessSeed Γ).Countable := by
  have := localSkolem_sigma_functions_countable Γ hΓ
  exact Set.countable_range _

/-- **Reserved deForm-closure seed** (placeholder). The truth lemma's family must be closed under
the
*de-substituted* formulas `deForm S φ ts` of its members; but `deForm` is defined over a term-model
carrier `J` (see `EMTermModel.deForm`), which does not exist at the pure language-tower level. So
this
slot is currently empty and will be filled once the local colimit and its term model are in place.
It is named (not left implicit) so the closure and its countability certificate already route
through
it. -/
def deFormSeed (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n) := ∅

/-- The reserved deForm seed is (trivially) countable. -/
theorem deFormSeed_countable (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    (deFormSeed Γ).Countable := Set.countable_empty

/-- The full **seed** of the successor family: the lift of `Γ`, the Skolem-witness bodies, and the
reserved deForm slot. -/
def localSeed (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n) :=
  liftGamma Γ ∪ localSkWitnessSeed Γ ∪ deFormSeed Γ

/-- The successor seed is countable when `Γ` is. -/
theorem localSeed_countable {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable) :
    (localSeed Γ).Countable :=
  ((liftGamma_countable hΓ).union (localSkWitnessSeed_countable hΓ)).union (deFormSeed_countable Γ)

/-! ### The successor family `Γ_{k+1}` -/

/-- The **successor family**: the subformula/component closure (`setClosure bfSubformulas`) of the
successor seed. Closing under `bfSubformulas` makes `Γ_{k+1}` closed under immediate subformulas and
countable-connective components — the structural-induction requirement of the truth lemma — while
the
Skolem-witness and (reserved) deForm generators sit in the seed. -/
def localGammaNext (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    Set (Σ n, (L.sum (localSkolem L Γ)).BoundedFormulaω Empty n) :=
  setClosure bfSubformulas (localSeed Γ)

/-- The successor family is countable when `Γ` is: `setClosure` of a countable seed under the
pointwise-countable subformula step. -/
theorem localGammaNext_countable {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable) :
    (localGammaNext Γ).Countable :=
  setClosure_countable bfSubformulas (localSeed_countable hΓ) bfSubformulas_countable

/-- The seed is contained in the successor family. -/
theorem localSeed_subset_localGammaNext (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    localSeed Γ ⊆ localGammaNext Γ := subset_setClosure _ _

/-! ### The stage bundle and the tower -/

/-- A single **stage** of the local Skolem tower: a language, a family of its formulas, and
countability certificates for the family and the language's symbol types. Bundling these keeps the
mutual language/family recursion a plain `ℕ`-indexed sequence rather than a dependent recursion. -/
structure LocalStage where
  /-- The stage language. -/
  Lang : Language.{0, 0}
  /-- The stage family of formulas of `Lang`. -/
  Gamma : Set (Σ n, Lang.BoundedFormulaω Empty n)
  /-- The stage family is countable. -/
  gamma_countable : Gamma.Countable
  /-- The stage language has countably many function symbols. -/
  fun_countable : Countable (Σ n, Lang.Functions n)
  /-- The stage language has countably many relation symbols. -/
  rel_countable : Countable (Σ n, Lang.Relations n)

/-- The **successor stage**: Skolemize the current **Skolem-need** family
(`Lang.sum (localSkolem Lang (skolemNeed Gamma))` — `skolemNeed` so the EM `all`-case witness
symbol for `¬ψ` of each `∀ψ ∈ Gamma` exists) and replace the family by its successor closure.
Every countability certificate is carried forward: the family via `localGammaNext_countable`, the
language via `sum_sigma_functions_countable` / `sum_sigma_relations_countable` together with
`localSkolem`'s own countability (fed by `skolemNeed_countable`). -/
def LocalStage.succ (s : LocalStage) : LocalStage where
  Lang := s.Lang.sum (localSkolem s.Lang (skolemNeed s.Gamma))
  Gamma := localGammaNext (skolemNeed s.Gamma)
  gamma_countable := localGammaNext_countable (skolemNeed_countable s.gamma_countable)
  fun_countable :=
    sum_sigma_functions_countable s.fun_countable
      (localSkolem_sigma_functions_countable (skolemNeed s.Gamma)
        (skolemNeed_countable s.gamma_countable))
  rel_countable :=
    sum_sigma_relations_countable s.rel_countable
      (localSkolem_sigma_relations_countable (skolemNeed s.Gamma))

/-- The **local Skolem tower** seeded at `s₀`: stage `0` is the seed and each successor Skolemizes
the current stage. -/
def localStage (s₀ : LocalStage) : ℕ → LocalStage
  | 0 => s₀
  | k + 1 => (localStage s₀ k).succ

@[simp] theorem localStage_zero (s₀ : LocalStage) : localStage s₀ 0 = s₀ := rfl

@[simp] theorem localStage_succ (s₀ : LocalStage) (k : ℕ) :
    localStage s₀ (k + 1) = (localStage s₀ k).succ := rfl

/-! ### Projections consumed by the later local-colimit chunk -/

/-- The **stage-`k` local language** `L_k`. -/
def Llocal (s₀ : LocalStage) (k : ℕ) : Language.{0, 0} := (localStage s₀ k).Lang

/-- The **stage-`k` local family** `Γ_k`. -/
def Γlocal (s₀ : LocalStage) (k : ℕ) : Set (Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) :=
  (localStage s₀ k).Gamma

@[simp] theorem Llocal_zero (s₀ : LocalStage) : Llocal s₀ 0 = s₀.Lang := rfl

@[simp] theorem Llocal_succ (s₀ : LocalStage) (k : ℕ) :
    Llocal s₀ (k + 1)
      = (Llocal s₀ k).sum (localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k))) := rfl

/-- The **stage-`k` → stage-`(k+1)` language inclusion**: the left injection of the Skolemizing sum.
The later colimit's cocone is assembled from these. -/
def LlocalHom (s₀ : LocalStage) (k : ℕ) : Llocal s₀ k →ᴸ Llocal s₀ (k + 1) := LHom.sumInl

/-- Each stage-`k` family is countable. -/
theorem Γlocal_countable (s₀ : LocalStage) (k : ℕ) : (Γlocal s₀ k).Countable :=
  (localStage s₀ k).gamma_countable

/-- Each stage-`k` language has countably many function symbols. -/
theorem Llocal_fun_countable (s₀ : LocalStage) (k : ℕ) :
    Countable (Σ n, (Llocal s₀ k).Functions n) := (localStage s₀ k).fun_countable

/-- Each stage-`k` language has countably many relation symbols. -/
theorem Llocal_rel_countable (s₀ : LocalStage) (k : ℕ) :
    Countable (Σ n, (Llocal s₀ k).Relations n) := (localStage s₀ k).rel_countable

/-! ### Family-membership coherence up the tower -/

/-- **Lift stability**: a stage-`k` family member, lifted along the stage inclusion `LlocalHom`,
lies in the successor family (via `subset_skolemNeed`, the `liftGamma` part of the seed, and
`localSeed_subset_localGammaNext`). -/
theorem liftGamma_mem_Γlocal_succ (s₀ : LocalStage) {k : ℕ}
    {p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n} (hp : p ∈ Γlocal s₀ k) :
    (⟨p.1, p.2.mapLanguage (LlocalHom s₀ k)⟩ :
      Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) :=
  localSeed_subset_localGammaNext _
    (Or.inl (Or.inl (Set.mem_image_of_mem _ (subset_skolemNeed _ hp))))

/-- **Successor-stage closure**: every successor family is closed under immediate
subformulas/components (it is a `setClosure bfSubformulas`). Stage `0` — the raw seed — need not
be closed, hence the lift wrapper `bfSubformulas_lift_subset_Γlocal_succ` below. -/
theorem bfSubformulas_subset_Γlocal_succ (s₀ : LocalStage) {k : ℕ}
    {p : Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n} (hp : p ∈ Γlocal s₀ (k + 1)) :
    bfSubformulas p ⊆ Γlocal s₀ (k + 1) :=
  stepOne_subset_setClosure _ _ hp

/-- **Lift-into-closure wrapper**: the subformulas/components of the lift of any stage-`k` member
lie in the (subformula-closed) successor family. Working one stage up always makes closure
available, even from the unclosed seed stage. -/
theorem bfSubformulas_lift_subset_Γlocal_succ (s₀ : LocalStage) {k : ℕ}
    {p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n} (hp : p ∈ Γlocal s₀ k) :
    bfSubformulas (⟨p.1, p.2.mapLanguage (LlocalHom s₀ k)⟩ :
        Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n)
      ⊆ Γlocal s₀ (k + 1) :=
  bfSubformulas_subset_Γlocal_succ s₀ (liftGamma_mem_Γlocal_succ s₀ hp)

/-- The lift of the **negated body** of a universal family member is in the successor family (the
seed lifts the whole `skolemNeed` enlargement, not just `Γ_k`). Feeds the local truth lemma's
`all` case, whose Skolemized body `¬ψ` lives one stage up. -/
theorem liftNegBody_mem_Γlocal_succ (s₀ : LocalStage) {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k) :
    (⟨n + 1, (ψ.not).mapLanguage (LlocalHom s₀ k)⟩ :
      Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) :=
  localSeed_subset_localGammaNext _
    (Or.inl (Or.inl (Set.mem_image_of_mem _ (not_mem_skolemNeed_of_all_mem h))))

/-- **Witness-body membership**: for every universal member `∀ψ` of the stage-`k` family, the local
Skolem witness body of `¬ψ` (built from the `skolemNeed` symbol) lies in the successor family — the
formula the rebased EM truth lemma's `all` case will need in its readiness data. -/
theorem localSkolemWitnessFormula_mem_Γlocal_succ (s₀ : LocalStage) {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k) :
    (⟨n, localSkolemWitnessFormula (skolemNeedSymbol h)⟩ :
      Σ n, (Llocal s₀ (k + 1)).BoundedFormulaω Empty n) ∈ Γlocal s₀ (k + 1) :=
  localSeed_subset_localGammaNext _
    (Or.inl (Or.inr ⟨⟨n, skolemNeedSymbol h⟩, rfl⟩))

end FirstOrder.Language

end

end _Consolidated_006

-- Source: InfinitaryLogic.Methods.LocalColimit
section _Consolidated_007

/-!
# The countable local colimit language `L_Γ` (`localColim`) and its cocone

The hinge of the L_Γ pivot. `LocalTower.lean` builds the mutually recursive tower
`Llocal s₀ k` / `Γlocal s₀ k` and proves every *stage* countable; this file assembles the tower
into an actual colimit language and shows countability **survives to the colimit** — the object
the EM term model must be re-based over (the full `skolemColim` is uncountable, so its atom
diagram cannot fit inside the countable family the tail extraction delivers).

Mirrors the `skolemColim` layer of `SkolemColimit.lean` exactly (same `DirectedColim` quotient,
same `Quot.lift` colimit structure, same definitional stage coherence), plus what `skolemColim`
cannot have: countability of the colimit symbol types and of the colimit image `ΓlocalColim` of
the staged families.

* `localColim s₀` — the colimit language `L_Γ = colim_k (Llocal s₀ k)`.
* `LlocalInclusion s₀ k` — the cocone `Llocal s₀ k →ᴸ localColim s₀`, with symbol-level
  cocone-compatibility (`LlocalInclusion_onFunction_step`/`_onRelation_step`).
* `localColim_fun_countable` / `localColim_rel_countable` — **the payoff**: the colimit language
  is countable (via `DirectedColim.countable`, a sequential colimit of countable types).
* `localStageStructure` / `localColimStructure` / `LlocalInclusion_isExpansionOn` /
  `realize_map_LlocalInclusion` — the semantic-transport API on a fixed `s₀.Lang`-model `M`.
* `toLocalColimFormula` / `ΓlocalColim` / `ΓlocalColim_countable` — the (countable) colimit image
  of the staged families, the family the truth lemma will consume.
* Formula-level cocone coherence for the EM rebase: `LlocalInclusion_comp_LlocalHom`,
  `toLocalColimFormula_step`, `toLocalColimFormula_lift_mem_ΓlocalColim`, and
  `localSkolemWitnessFormula_mem_ΓlocalColim` (the `skolemNeed` witness body of every family
  universal lands in `ΓlocalColim`).

Next chunks (not here): the local atom/deForm seed and its countability, then the `EMContext`
re-base over `localColim`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-- A sequential colimit of countable types is countable: the colimit is a quotient of the
countable total space `Σ k, F k`. (Generic companion to `DirectedColim`; the reason the *local*
colimit stays countable while `skolemColim` does not.) -/
theorem DirectedColim.countable {F : ℕ → Type} {φ : ∀ k, F k → F (k + 1)}
    (h : ∀ k, Countable (F k)) : Countable (DirectedColim F φ) := by
  have : ∀ k, Countable (F k) := h
  exact inferInstanceAs (Countable (Quot _))

/-- `mapLanguage` composes: transporting along `g` then `h` is transporting along `h.comp g`.
(A Mathlib-gap-style generic lemma; belongs in `Lomega1omega/Operations.lean` eventually —
localized here, where the cocone coherence needs it, to keep the default build path untouched.) -/
theorem BoundedFormulaω.mapLanguage_mapLanguage {L₁ L₂ L₃ : Language} (g : L₁ →ᴸ L₂)
    (h : L₂ →ᴸ L₃) {α : Type*} {n : ℕ} (φ : L₁.BoundedFormulaω α n) :
    (φ.mapLanguage g).mapLanguage h = φ.mapLanguage (h.comp g) := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [BoundedFormulaω.mapLanguage, LHom.comp_onTerm, Function.comp_apply]
  | rel R ts =>
    simp only [BoundedFormulaω.mapLanguage, LHom.comp_onTerm, Function.comp_apply]
    rfl
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.mapLanguage, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.mapLanguage, ih]
  | iSup φs ih => simp only [BoundedFormulaω.mapLanguage]; exact congrArg _ (funext ih)
  | iInf φs ih => simp only [BoundedFormulaω.mapLanguage]; exact congrArg _ (funext ih)

variable (s₀ : LocalStage)

/-- Per-arity function-symbol countability at each stage (the fibre of the stagewise all-arity
certificate `Llocal_fun_countable`). -/
theorem Llocal_functions_countable (k m : ℕ) : Countable ((Llocal s₀ k).Functions m) := by
  have := Llocal_fun_countable s₀ k
  exact (sigma_mk_injective (i := m)).countable

/-- Per-arity relation-symbol countability at each stage. -/
theorem Llocal_relations_countable (k m : ℕ) : Countable ((Llocal s₀ k).Relations m) := by
  have := Llocal_rel_countable s₀ k
  exact (sigma_mk_injective (i := m)).countable

/-! ### The colimit language `L_Γ` and the stage cocone -/

/-- The **local colimit language** `L_Γ = colim_k (Llocal s₀ k)`: function/relation symbols at
each arity are the sequential colimits of the staged symbol types along `LlocalHom`. Every
`L_Γ`-symbol lives at a finite stage; in particular every family formula's existential acquires
its local Skolem function at the next stage, so `L_Γ` is Skolem-complete *for the family*. -/
def localColim : Language.{0, 0} where
  Functions m :=
    DirectedColim (fun k => (Llocal s₀ k).Functions m)
      (fun k x => (LlocalHom s₀ k).onFunction x)
  Relations m :=
    DirectedColim (fun k => (Llocal s₀ k).Relations m)
      (fun k x => (LlocalHom s₀ k).onRelation x)

/-- The cocone: the inclusion of stage `k` into the local colimit language `L_Γ`. On symbols it
is the colimit inclusion `DirectedColim.incl k`. -/
def LlocalInclusion (k : ℕ) : Llocal s₀ k →ᴸ localColim s₀ where
  onFunction {m} f :=
    DirectedColim.incl (F := fun j => (Llocal s₀ j).Functions m)
      (φ := fun j x => (LlocalHom s₀ j).onFunction x) k f
  onRelation {m} r :=
    DirectedColim.incl (F := fun j => (Llocal s₀ j).Relations m)
      (φ := fun j x => (LlocalHom s₀ j).onRelation x) k r

/-- Cocone compatibility on function symbols: pushing a stage-`k` symbol one stage up and then
into the colimit is the same as including it directly. -/
theorem LlocalInclusion_onFunction_step {k m : ℕ} (f : (Llocal s₀ k).Functions m) :
    (LlocalInclusion s₀ (k + 1)).onFunction ((LlocalHom s₀ k).onFunction f)
      = (LlocalInclusion s₀ k).onFunction f :=
  DirectedColim.incl_step (F := fun j => (Llocal s₀ j).Functions m)
    (φ := fun j x => (LlocalHom s₀ j).onFunction x) k f

/-- Cocone compatibility on relation symbols. -/
theorem LlocalInclusion_onRelation_step {k m : ℕ} (r : (Llocal s₀ k).Relations m) :
    (LlocalInclusion s₀ (k + 1)).onRelation ((LlocalHom s₀ k).onRelation r)
      = (LlocalInclusion s₀ k).onRelation r :=
  DirectedColim.incl_step (F := fun j => (Llocal s₀ j).Relations m)
    (φ := fun j x => (LlocalHom s₀ j).onRelation x) k r

/-- **Cocone compatibility as an `LHom` equation**: including stage `k` via stage `k+1` is the
direct inclusion. The formula-level coherence (`toLocalColimFormula_step`) is this plus
`mapLanguage` composition. -/
theorem LlocalInclusion_comp_LlocalHom (k : ℕ) :
    (LlocalInclusion s₀ (k + 1)).comp (LlocalHom s₀ k) = LlocalInclusion s₀ k :=
  LHom.funext
    (funext fun _m => funext fun f => LlocalInclusion_onFunction_step s₀ f)
    (funext fun _m => funext fun r => LlocalInclusion_onRelation_step s₀ r)

/-! ### Countability of the colimit language — the payoff of the pivot -/

/-- Per-arity: the colimit function symbols are countable. -/
theorem localColim_functions_countable (m : ℕ) : Countable ((localColim s₀).Functions m) :=
  DirectedColim.countable (F := fun k => (Llocal s₀ k).Functions m)
    (φ := fun k x => (LlocalHom s₀ k).onFunction x)
    (fun k => Llocal_functions_countable s₀ k m)

/-- Per-arity: the colimit relation symbols are countable. -/
theorem localColim_relations_countable (m : ℕ) : Countable ((localColim s₀).Relations m) :=
  DirectedColim.countable (F := fun k => (Llocal s₀ k).Relations m)
    (φ := fun k x => (LlocalHom s₀ k).onRelation x)
    (fun k => Llocal_relations_countable s₀ k m)

/-- **The local colimit language has countably many function symbols** — in contrast to
`skolemColim`, whose function-symbol type has the cardinality of the continuum. -/
theorem localColim_fun_countable : Countable (Σ n, (localColim s₀).Functions n) := by
  have : ∀ n, Countable ((localColim s₀).Functions n) := localColim_functions_countable s₀
  infer_instance

/-- **The local colimit language has countably many relation symbols.** -/
theorem localColim_rel_countable : Countable (Σ n, (localColim s₀).Relations n) := by
  have : ∀ n, Countable ((localColim s₀).Relations n) := localColim_relations_countable s₀
  infer_instance

/-! ### Stage structures on a fixed model and the colimit structure -/

section Structures

variable {M : Type} [s₀.Lang.Structure M] [Nonempty M]

/-- The **stage-`k` structure** on a fixed `s₀.Lang`-model `M`: stage `0` is `M`'s own structure,
and each successor stage adds the Hilbert-choice interpretation of the new *local* Skolem symbols
(`localSkolemStructure`) on top of the previous stage, via the sum structure. -/
@[implicit_reducible] noncomputable def localStageStructure :
    (k : ℕ) → (Llocal s₀ k).Structure M
  | 0 => ‹s₀.Lang.Structure M›
  | k + 1 =>
      letI := localStageStructure k
      inferInstanceAs
        (((Llocal s₀ k).sum
          (localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k)))).Structure M)

/-- Stage coherence (functions): a stage-`k` symbol pushed to stage `k+1` interprets the same
way. This is the cocone-compatibility witnessing the colimit interpretation is well-defined. -/
theorem localStageStructure_funMap_succ {k m : ℕ}
    (f : (Llocal s₀ k).Functions m) (x : Fin m → M) :
    @Structure.funMap (Llocal s₀ (k + 1)) M (localStageStructure s₀ (k + 1)) m
        ((LlocalHom s₀ k).onFunction f) x
      = @Structure.funMap (Llocal s₀ k) M (localStageStructure s₀ k) m f x :=
  rfl

/-- Stage coherence (relations). -/
theorem localStageStructure_relMap_succ {k m : ℕ}
    (r : (Llocal s₀ k).Relations m) (x : Fin m → M) :
    @Structure.RelMap (Llocal s₀ (k + 1)) M (localStageStructure s₀ (k + 1)) m
        ((LlocalHom s₀ k).onRelation r) x
      = @Structure.RelMap (Llocal s₀ k) M (localStageStructure s₀ k) m r x :=
  rfl

/-- The **colimit structure**: an `L_Γ`-symbol is interpreted through any stage representative,
well-defined by the (definitional) stage coherence above. -/
@[implicit_reducible] noncomputable def localColimStructure : (localColim s₀).Structure M where
  funMap {m} f x :=
    Quot.lift
      (fun p => @Structure.funMap (Llocal s₀ p.1) M (localStageStructure s₀ p.1) m p.2 x)
      (fun a b hab => by subst hab; exact (localStageStructure_funMap_succ s₀ a.2 x).symm) f
  RelMap {m} r x :=
    Quot.lift
      (fun p => @Structure.RelMap (Llocal s₀ p.1) M (localStageStructure s₀ p.1) m p.2 x)
      (fun a b hab => by subst hab; exact (localStageStructure_relMap_succ s₀ a.2 x).symm) r

/-- The stage inclusion is an **expansion**: the colimit structure restricts to the stage
structure along `LlocalInclusion` (the colimit `funMap`/`RelMap` on an included symbol computes —
by `rfl` — to the stage interpretation). -/
theorem LlocalInclusion_isExpansionOn (k : ℕ) :
    letI : (Llocal s₀ k).Structure M := localStageStructure s₀ k
    letI : (localColim s₀).Structure M := localColimStructure s₀
    (LlocalInclusion s₀ k).IsExpansionOn M :=
  letI : (Llocal s₀ k).Structure M := localStageStructure s₀ k
  letI : (localColim s₀).Structure M := localColimStructure s₀
  ⟨fun _ _ => rfl, fun _ _ => rfl⟩

/-- **Semantic preservation by stage inclusion**: transporting a stage-`k` formula into `L_Γ`
along `LlocalInclusion` preserves its realization in `M`. Immediate from `realize_mapLanguage`
and the expansion property above. -/
theorem realize_map_LlocalInclusion (k : ℕ) {n : ℕ}
    (φ : (Llocal s₀ k).BoundedFormulaω Empty n) (v : Empty → M) (xs : Fin n → M) :
    letI : (Llocal s₀ k).Structure M := localStageStructure s₀ k
    letI : (localColim s₀).Structure M := localColimStructure s₀
    (φ.mapLanguage (LlocalInclusion s₀ k)).Realize v xs ↔ φ.Realize v xs := by
  let : (Llocal s₀ k).Structure M := localStageStructure s₀ k
  let : (localColim s₀).Structure M := localColimStructure s₀
  have := LlocalInclusion_isExpansionOn (s₀ := s₀) (M := M) k
  exact BoundedFormulaω.realize_mapLanguage (LlocalInclusion s₀ k) φ v xs

end Structures

/-! ### The colimit image of the staged families -/

/-- Transport an arity-tagged stage-`k` formula into the local colimit language along the
cocone inclusion. -/
def toLocalColimFormula (k : ℕ) (p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) :
    Σ n, (localColim s₀).BoundedFormulaω Empty n :=
  ⟨p.1, p.2.mapLanguage (LlocalInclusion s₀ k)⟩

/-- The **colimit family** `Γ_Γ ⊆ L_Γ`-formulas: the union over all stages of the colimit images
of the staged families `Γlocal s₀ k`. This is the family over which the re-based EM term model's
truth lemma will run. -/
def ΓlocalColim : Set (Σ n, (localColim s₀).BoundedFormulaω Empty n) :=
  ⋃ k, toLocalColimFormula s₀ k '' Γlocal s₀ k

/-- Stage membership transports into the colimit family. -/
theorem toLocalColimFormula_mem_ΓlocalColim {k : ℕ}
    {p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n} (hp : p ∈ Γlocal s₀ k) :
    toLocalColimFormula s₀ k p ∈ ΓlocalColim s₀ :=
  Set.mem_iUnion.mpr ⟨k, Set.mem_image_of_mem _ hp⟩

/-- **The colimit family is countable**: a countable union of images of the (stagewise countable)
families. Together with `localColim_fun_countable`/`_rel_countable`, this says the local Skolem
construction really does produce a countable language *and* family in the colimit — the exact
size interface the tail extraction (`MorleyHanfExtractionTail`) can serve. -/
theorem ΓlocalColim_countable : (ΓlocalColim s₀).Countable :=
  Set.countable_iUnion fun k => (Γlocal_countable s₀ k).image _

/-! ### Formula-level cocone coherence

The wrappers the EM rebase will consume, so its proofs never touch raw `mapLanguage` equalities. -/

/-- **Formula-level cocone coherence**: a stage-`k` formula lifted one stage (along `LlocalHom`)
and then included into the colimit is the same colimit formula as including it directly. -/
theorem toLocalColimFormula_step (k : ℕ) (p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) :
    toLocalColimFormula s₀ (k + 1) ⟨p.1, p.2.mapLanguage (LlocalHom s₀ k)⟩
      = toLocalColimFormula s₀ k p := by
  show (⟨p.1, (p.2.mapLanguage (LlocalHom s₀ k)).mapLanguage (LlocalInclusion s₀ (k + 1))⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n)
    = ⟨p.1, p.2.mapLanguage (LlocalInclusion s₀ k)⟩
  rw [BoundedFormulaω.mapLanguage_mapLanguage, LlocalInclusion_comp_LlocalHom]

/-- **Lifted membership**: the stage-`(k+1)` lift of a stage-`k` family member has its colimit
image in `ΓlocalColim` — and by `toLocalColimFormula_step` that image coincides with the direct
stage-`k` image, so the two membership routes agree. -/
theorem toLocalColimFormula_lift_mem_ΓlocalColim {k : ℕ}
    {p : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n} (hp : p ∈ Γlocal s₀ k) :
    toLocalColimFormula s₀ (k + 1) ⟨p.1, p.2.mapLanguage (LlocalHom s₀ k)⟩ ∈ ΓlocalColim s₀ :=
  toLocalColimFormula_mem_ΓlocalColim s₀ (liftGamma_mem_Γlocal_succ s₀ hp)

/-- **Witness-body membership in the colimit family**: for every universal member `∀ψ` of a stage
family, the local Skolem witness body of `¬ψ` (available at the next stage thanks to `skolemNeed`)
has its colimit image in `ΓlocalColim` — the closure fact the rebased truth lemma's `all`-case
readiness will cite. -/
theorem localSkolemWitnessFormula_mem_ΓlocalColim {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k) :
    toLocalColimFormula s₀ (k + 1)
        ⟨n, localSkolemWitnessFormula (skolemNeedSymbol h)⟩ ∈ ΓlocalColim s₀ :=
  toLocalColimFormula_mem_ΓlocalColim s₀ (localSkolemWitnessFormula_mem_Γlocal_succ s₀ h)

end FirstOrder.Language

end

end _Consolidated_007

-- Source: InfinitaryLogic.Methods.LocalEMFamily
section _Consolidated_008

/-!
# The countable local atom/deForm family `ΓEMlocal`

The size bottleneck of the EM re-base, resolved. The EM term model's `EMContext` needs a
tail-indiscernible family `Γ` containing every de-substituted atom (`atom_mem`/`rel_mem`) and the
deForms of the truth-lemma family (`DeFormClosedForGammaStar`); the tail extraction
(`MorleyHanfExtractionTail`) delivers indiscernibility only over a **countable** `Γ`. Over
`skolemColim L` the atom diagram is uncountable and the context cannot be instantiated; this file
builds the countable replacement over `localColim s₀`.

**The factoring insight**: a de-substituted atom/deForm over a support `S : Finset J` depends on
its `Λ[[J]]`-terms only *through* their de-substitutions to `Fin S.card`-variable `Λ`-terms. So
the family of ALL such formulas — over EVERY linear order `J`, every support, every closed term —
factors through the **canonical (J-free) seeds** indexed by `Σ m, Λ.Term (Fin m)`-data, which are
countable whenever `Λ` is. Concretely, the local `locDeEqAtom`/`locDeRelAtom`/`locDeForm` are
*defined* as canonical seeds applied to `locDeTermFin`-images, so factoring is definitional and
membership in the canonical seeds is by construction.

Contents:
* Canonical seeds over any `Λ : Language.{0,0}`: `canonEqAtom(s)`, `canonRelAtom(s)`,
  `canonDeForm(s)` + countability (`canonEqAtoms_countable` etc.) from countable symbol types.
* The `J`-side de-substitution pipeline over any `Λ` (mirroring the `skolemColim`-specific chain
  in `EMTermModel.lean`; the generic pieces `deepRank`/`Term.varFinset_relabel` live in the
  shared `LocalEMSupport.lean`): `locJConstOf`, `locJSupport`, `locDeTermPos`, `locDeTermFin`,
  and the local atoms/deForm `locDeEqAtom`/`locDeRelAtom`/`locDeForm` with membership in the
  canonical seeds.
* The assembled family `ΓEMlocal s₀ = ΓlocalColim ∪ eq-atoms ∪ rel-atoms ∪ deForms(ΓlocalColim)`
  over `localColim s₀`, with `ΓEMlocal_countable`, the membership interface the future local
  `EMContext` instantiation will discharge (`locDeEqAtom_mem_ΓEMlocal` = `atom_mem`,
  `locDeRelAtom_mem_ΓEMlocal` = `rel_mem`, `locDeForm_mem_ΓEMlocal` = the deForm closure), and
  the enumeration `exists_ΓEMlocalEnum` in the exact shape the tail extraction consumes.

The GENERIC semantic (realize) bridges live in `LocalEMContext.lean`; the old
`skolemColim`-specific ones remain in `EMTermModel.lean`. This file is deliberately purely
syntactic.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-! ### Canonical (J-free) seeds over a countable language -/

variable (Λ : Language.{0, 0})

/-- The **canonical equality atom** of two `Fin m`-variable terms: the arity-`m` formula
`t = u` with the variables rebound. Every de-substituted equality atom (over any `J`, any
support) is definitionally of this shape. -/
def canonEqAtom {m : ℕ} (t u : Λ.Term (Fin m)) : Λ.BoundedFormulaω Empty m :=
  BoundedFormulaω.equal (t.relabel Sum.inr) (u.relabel Sum.inr)

/-- The **canonical equality-atom seed**: all canonical equality atoms, over all arities. -/
def canonEqAtoms : Set (Σ n, Λ.BoundedFormulaω Empty n) :=
  Set.range fun p : Σ m, Λ.Term (Fin m) × Λ.Term (Fin m) =>
    (⟨p.1, canonEqAtom Λ p.2.1 p.2.2⟩ : Σ n, Λ.BoundedFormulaω Empty n)

/-- The canonical equality-atom seed is countable when `Λ`'s function symbols are: it is the
range of a map from `Σ m, (Λ.Term (Fin m))²`, countable by Mathlib's term encoding. -/
theorem canonEqAtoms_countable (hf : Countable (Σ n, Λ.Functions n)) :
    (canonEqAtoms Λ).Countable := by
  have := hf
  have : ∀ m : ℕ, Countable (Λ.Term (Fin m)) := fun _ => inferInstance
  exact Set.countable_range _

/-- The **canonical relation atom**: a relation symbol applied to rebound `Fin m`-variable
terms. -/
def canonRelAtom {m l : ℕ} (R : Λ.Relations l) (ts : Fin l → Λ.Term (Fin m)) :
    Λ.BoundedFormulaω Empty m :=
  BoundedFormulaω.rel R fun i => (ts i).relabel Sum.inr

/-- The **canonical relation-atom seed**: all canonical relation atoms, over all arities and all
relation symbols. -/
def canonRelAtoms : Set (Σ n, Λ.BoundedFormulaω Empty n) :=
  Set.range fun q : Σ (m l : ℕ), Λ.Relations l × (Fin l → Λ.Term (Fin m)) =>
    (⟨q.1, canonRelAtom Λ q.2.2.1 q.2.2.2⟩ : Σ n, Λ.BoundedFormulaω Empty n)

/-- The canonical relation-atom seed is countable when `Λ`'s symbol types are. -/
theorem canonRelAtoms_countable (hf : Countable (Σ n, Λ.Functions n))
    (hr : Countable (Σ n, Λ.Relations n)) : (canonRelAtoms Λ).Countable := by
  have := hf
  have := hr
  have : ∀ m : ℕ, Countable (Λ.Term (Fin m)) := fun _ => inferInstance
  have : ∀ l : ℕ, Countable (Λ.Relations l) := fun _ => sigma_mk_injective.countable
  exact Set.countable_range _

/-- The **canonical deForm** of a formula `φ` (arity `n`) along a tuple of `Fin p`-variable
terms: open the bound variables, substitute the terms, rebind the `p` positions — the
`openBounds → subst → relabel` template of `EMTermModel.deForm`, with the `J`-dependence already
factored out. -/
def canonDeForm {n : ℕ} (φ : Λ.BoundedFormulaω Empty n) {p : ℕ} (g : Fin n → Λ.Term (Fin p)) :
    Λ.BoundedFormulaω Empty p :=
  (φ.openBounds.subst g).relabel Sum.inr

/-- The **canonical deForm closure** of a base family `Γc`: all canonical deForms of its members,
over all target arities and term tuples. -/
def canonDeForms (Γc : Set (Σ n, Λ.BoundedFormulaω Empty n)) :
    Set (Σ n, Λ.BoundedFormulaω Empty n) :=
  ⋃ q ∈ Γc, Set.range fun r : Σ p, Fin q.1 → Λ.Term (Fin p) =>
    (⟨r.1, canonDeForm Λ q.2 r.2⟩ : Σ n, Λ.BoundedFormulaω Empty n)

/-- The canonical deForm closure of a countable family is countable. -/
theorem canonDeForms_countable {Γc : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (hΓc : Γc.Countable) (hf : Countable (Σ n, Λ.Functions n)) :
    (canonDeForms Λ Γc).Countable := by
  have := hf
  have : ∀ m : ℕ, Countable (Λ.Term (Fin m)) := fun _ => inferInstance
  exact hΓc.biUnion fun _ _ => Set.countable_range _

/-- Membership constructor for the canonical deForm closure. -/
theorem canonDeForm_mem_canonDeForms {Γc : Set (Σ n, Λ.BoundedFormulaω Empty n)} {n : ℕ}
    {φ : Λ.BoundedFormulaω Empty n} (hφ : (⟨n, φ⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γc)
    {p : ℕ} (g : Fin n → Λ.Term (Fin p)) :
    (⟨p, canonDeForm Λ φ g⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ canonDeForms Λ Γc :=
  Set.mem_biUnion hφ ⟨⟨p, g⟩, rfl⟩

/-! ### The `J`-side de-substitution pipeline

Mirrors the `skolemColim`-specific chain of `EMTermModel.lean` over an arbitrary `Λ` (the generic
pieces `deepRank`, `deepRank_lt_card`, `Term.varFinset_relabel` live in the shared
`LocalEMSupport.lean`). The `loc` prefix disambiguates from the `skolemColim` versions. -/

variable (J : Type) [LinearOrder J]

/-- The `J`-constant carried by a function symbol of `Λ[[J]]`: only an arity-`0` symbol from the
`constantsOn J` summand is a skeleton constant. -/
def locJConstOf : {n : ℕ} → Λ[[J]].Functions n → Finset J
  | 0, Sum.inr j => {j}
  | _, _ => ∅

/-- The finite set of `J`-constants (skeleton constants) mentioned in a `Λ[[J]]`-term. -/
def locJSupport {α : Type} : Λ[[J]].Term α → Finset J
  | .var _ => ∅
  | .func f ts => (Finset.univ.biUnion fun i => locJSupport (ts i)) ∪ locJConstOf Λ J f

/-- The de-substituted term `constantsToVars t` uses only the variables `Sum.inl j` for `j` a
skeleton constant of `t`. -/
theorem locConstantsToVars_varFinset_subset (t : Λ[[J]].Term Empty) :
    t.constantsToVars.varFinset ⊆ (locJSupport Λ J t).image Sum.inl := by
  induction t with
  | var e => exact e.elim
  | @func l f ts ih =>
    rcases l with _ | l
    · rcases f with f' | c
      · simp only [Term.constantsToVars, Term.varFinset, Finset.univ_eq_empty,
          Finset.biUnion_empty, Finset.empty_subset]
      · simp only [Term.constantsToVars, locJSupport, locJConstOf, Term.varFinset]; rfl
    · rcases f with f' | c
      · simp only [Term.constantsToVars, Term.varFinset, locJSupport,
          show locJConstOf Λ J (Sum.inl f' : Λ[[J]].Functions (l + 1)) = ∅ from rfl,
          Finset.union_empty]
        intro x hx
        simp only [Finset.mem_biUnion, Finset.mem_univ, true_and] at hx
        obtain ⟨i, hxi⟩ := hx
        obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp (ih i hxi)
        exact Finset.mem_image.mpr ⟨y, Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hy⟩, rfl⟩
      · exact c.elim

/-- The **de-substituted term at ordered support positions**: each skeleton constant `c_j`
becomes the `ℕ`-variable `deepRank S j`. -/
def locDeTermPos (S : Finset J) (t : Λ[[J]].Term Empty) : Λ.Term ℕ :=
  t.constantsToVars.relabel (Sum.elim (fun j => deepRank J S j) Empty.elim)

/-- The ordered-position term uses only variables `< S.card` once `S` covers the term's skeleton
constants. -/
theorem locDeTermPos_varFinset_subset {S : Finset J} {t : Λ[[J]].Term Empty}
    (hsub : locJSupport Λ J t ⊆ S) :
    (locDeTermPos Λ J S t).varFinset ⊆ Finset.range S.card := by
  rw [locDeTermPos, Term.varFinset_relabel]
  intro n hn
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hn
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp (locConstantsToVars_varFinset_subset Λ J t hx)
  simp only [Sum.elim_inl]
  exact Finset.mem_range.mpr (deepRank_lt_card (J := J) (hsub hj))

/-- The **de-substituted term at `Fin S.card` positions**: `locDeTermPos` with its variables
packaged as genuine `Fin S.card` indices. The finite-variable term through which every
`J`-dependent atom/deForm factors. -/
def locDeTermFin (S : Finset J) (t : Λ[[J]].Term Empty) (hsub : locJSupport Λ J t ⊆ S) :
    Λ.Term (Fin S.card) :=
  (locDeTermPos Λ J S t).restrictVar
    (fun x => ⟨x.1, Finset.mem_range.mp (locDeTermPos_varFinset_subset (Λ := Λ) (J := J) hsub x.2)⟩)

/-! ### Local atoms and deForm — canonical seeds applied to de-substituted terms -/

/-- The **local de-substituted equality atom**: definitionally a canonical equality atom, so its
membership in `canonEqAtoms` is by construction. -/
def locDeEqAtom (S : Finset J) (t u : Λ[[J]].Term Empty)
    (ht : locJSupport Λ J t ⊆ S) (hu : locJSupport Λ J u ⊆ S) :
    Λ.BoundedFormulaω Empty S.card :=
  canonEqAtom Λ (locDeTermFin Λ J S t ht) (locDeTermFin Λ J S u hu)

/-- **Factoring, equality case**: every local equality atom lies in the canonical (J-free) seed. -/
theorem locDeEqAtom_mem_canonEqAtoms (S : Finset J) (t u : Λ[[J]].Term Empty)
    (ht : locJSupport Λ J t ⊆ S) (hu : locJSupport Λ J u ⊆ S) :
    (⟨S.card, locDeEqAtom Λ J S t u ht hu⟩ : Σ n, Λ.BoundedFormulaω Empty n)
      ∈ canonEqAtoms Λ :=
  ⟨⟨S.card, (locDeTermFin Λ J S t ht, locDeTermFin Λ J S u hu)⟩, rfl⟩

/-- The **local de-substituted relation atom**: definitionally a canonical relation atom. -/
def locDeRelAtom (S : Finset J) {l : ℕ} (R : Λ.Relations l)
    (ts : Fin l → Λ[[J]].Term Empty) (ht : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    Λ.BoundedFormulaω Empty S.card :=
  canonRelAtom Λ R fun i => locDeTermFin Λ J S (ts i) (ht i)

/-- **Factoring, relation case**: every local relation atom lies in the canonical seed. -/
theorem locDeRelAtom_mem_canonRelAtoms (S : Finset J) {l : ℕ} (R : Λ.Relations l)
    (ts : Fin l → Λ[[J]].Term Empty) (ht : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    (⟨S.card, locDeRelAtom Λ J S R ts ht⟩ : Σ n, Λ.BoundedFormulaω Empty n)
      ∈ canonRelAtoms Λ :=
  ⟨⟨S.card, l, (R, fun i => locDeTermFin Λ J S (ts i) (ht i))⟩, rfl⟩

/-- The **local general de-substituted formula**: definitionally a canonical deForm of `φ`. -/
def locDeForm (S : Finset J) {n : ℕ} (φ : Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    Λ.BoundedFormulaω Empty S.card :=
  canonDeForm Λ φ fun i => locDeTermFin Λ J S (ts i) (hsub i)

/-- **Factoring, deForm case**: the local deForm of any member of a base family lies in that
family's canonical deForm closure. -/
theorem locDeForm_mem_canonDeForms {Γc : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (S : Finset J) {n : ℕ} {φ : Λ.BoundedFormulaω Empty n}
    (hφ : (⟨n, φ⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γc)
    (ts : Fin n → Λ[[J]].Term Empty) (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    (⟨S.card, locDeForm Λ J S φ ts hsub⟩ : Σ n, Λ.BoundedFormulaω Empty n)
      ∈ canonDeForms Λ Γc :=
  canonDeForm_mem_canonDeForms Λ hφ _

/-! ### The assembled family `ΓEMlocal` over the local colimit -/

variable (s₀ : LocalStage)

/-- **The extracted-family candidate**: the colimit family together with the full canonical atom
seeds and the canonical deForm closure of the colimit family — everything the local `EMContext`'s
`hind`/`atom_mem`/`rel_mem`/deForm-closure obligations will quantify over. -/
def ΓEMlocal : Set (Σ n, (localColim s₀).BoundedFormulaω Empty n) :=
  ΓlocalColim s₀ ∪ canonEqAtoms (localColim s₀) ∪ canonRelAtoms (localColim s₀)
    ∪ canonDeForms (localColim s₀) (ΓlocalColim s₀)

/-- **The size bottleneck, resolved**: `ΓEMlocal` is countable — the family the tail extraction
(`MorleyHanfExtractionTail`) can actually serve, in contrast to the uncountable `skolemColim`
atom diagram. -/
theorem ΓEMlocal_countable : (ΓEMlocal s₀).Countable :=
  (((ΓlocalColim_countable s₀).union
      (canonEqAtoms_countable _ (localColim_fun_countable s₀))).union
    (canonRelAtoms_countable _ (localColim_fun_countable s₀) (localColim_rel_countable s₀))).union
    (canonDeForms_countable _ (ΓlocalColim_countable s₀) (localColim_fun_countable s₀))

/-- The colimit family sits inside `ΓEMlocal`. -/
theorem ΓlocalColim_subset_ΓEMlocal : ΓlocalColim s₀ ⊆ ΓEMlocal s₀ := fun _ hx =>
  Or.inl (Or.inl (Or.inl hx))

/-- **`atom_mem` discharger**: every local equality atom — over every `J`, support, and pair of
closed terms — lies in `ΓEMlocal`. -/
theorem locDeEqAtom_mem_ΓEMlocal (S : Finset J) (t u : (localColim s₀)[[J]].Term Empty)
    (ht : locJSupport (localColim s₀) J t ⊆ S) (hu : locJSupport (localColim s₀) J u ⊆ S) :
    (⟨S.card, locDeEqAtom (localColim s₀) J S t u ht hu⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀ :=
  Or.inl (Or.inl (Or.inr (locDeEqAtom_mem_canonEqAtoms _ J S t u ht hu)))

/-- **`rel_mem` discharger**: every local relation atom lies in `ΓEMlocal`. -/
theorem locDeRelAtom_mem_ΓEMlocal (S : Finset J) {l : ℕ} (R : (localColim s₀).Relations l)
    (ts : Fin l → (localColim s₀)[[J]].Term Empty)
    (ht : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) :
    (⟨S.card, locDeRelAtom (localColim s₀) J S R ts ht⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀ :=
  Or.inl (Or.inr (locDeRelAtom_mem_canonRelAtoms _ J S R ts ht))

/-- **deForm-closure discharger**: the local deForm of every colimit-family member lies in
`ΓEMlocal` — the content of the future local `DeFormClosedForGammaStar`. -/
theorem locDeForm_mem_ΓEMlocal (S : Finset J) {n : ℕ}
    {φ : (localColim s₀).BoundedFormulaω Empty n}
    (hφ : (⟨n, φ⟩ : Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓlocalColim s₀)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty)
    (hsub : ∀ i, locJSupport (localColim s₀) J (ts i) ⊆ S) :
    (⟨S.card, locDeForm (localColim s₀) J S φ ts hsub⟩ :
      Σ n, (localColim s₀).BoundedFormulaω Empty n) ∈ ΓEMlocal s₀ :=
  Or.inr (locDeForm_mem_canonDeForms _ J S hφ ts hsub)

/-- `ΓEMlocal` is nonempty (the arity-`1` atom `x = x` is a canonical equality atom). -/
theorem ΓEMlocal_nonempty : (ΓEMlocal s₀).Nonempty :=
  ⟨⟨1, canonEqAtom (localColim s₀) (Term.var (0 : Fin 1)) (Term.var (0 : Fin 1))⟩,
    Or.inl (Or.inl (Or.inr ⟨⟨1, (Term.var 0, Term.var 0)⟩, rfl⟩))⟩

/-- An **enumeration** of `ΓEMlocal` as a sequence — the exact shape the tail extraction
(`morleyHanfExtractionTail_holds`, whose extraction yields tail-indiscernibility on `Set.range`)
consumes. -/
theorem exists_ΓEMlocalEnum :
    ∃ e : ℕ → Σ n, (localColim s₀).BoundedFormulaω Empty n, ΓEMlocal s₀ = Set.range e :=
  (ΓEMlocal_countable s₀).exists_eq_range (ΓEMlocal_nonempty s₀)

end FirstOrder.Language

end

end _Consolidated_008

-- Source: InfinitaryLogic.Methods.SymbSublangExpansion
section _Consolidated_009

/-!
# Semantic expansion of a two-sorted generated sublanguage (neutral prerequisite)

`GeneratedSublanguage.lean` is purely syntactic; this neutral companion adds the **semantic**
side of the two-sorted symbol-generated sublanguage `symbSublang F R`: the base-language
expansion of a sublanguage structure and its realization/entailment transport.  Kept separate
from `GeneratedSublanguage.lean` (which has no `Structure`/`Realize` dependency) and independent
of any `Conditional` file.

* `expandSymbStructureBase` — from a `(symbSublang F R).Structure M` build an `L.Structure M`
  (symbols outside the generating sets interpreted arbitrarily / as `False`); the base analogue
  of the constants-expanded `expandSymbStructure`.
* `reduct_expandSymbStructureBase` — the reduct along `symbSublangIncl F R` recovers the original
  sublanguage structure.
* `realize_restrictSymbols_expandSymbStructureBase` — realizing `φ.restrictSymbols` in the
  sublanguage structure is realizing `φ` in the expansion (the high-leverage transport lemma).
* `entails_restrictSymbols_singleton` — a base-`L` entailment restricts to the sublanguage,
  via the expansion of an arbitrary sublanguage model.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Classical

variable {L : Language.{0, 0}}

/-- **Base expansion of a two-sorted sublanguage structure.** Function/relation symbols in the
generating sets are interpreted by the sublanguage structure; the rest are filled in arbitrarily
(functions) / as `False` (relations). -/
@[reducible] noncomputable def expandSymbStructureBase
    (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) {M : Type} [Nonempty M]
    [instM : (symbSublang (L := L) F R).Structure M] : L.Structure M where
  funMap := fun {m} f xs =>
    if h : (⟨m, f⟩ : Σ n, L.Functions n) ∈ F then
      Structure.funMap (L := symbSublang (L := L) F R)
        (⟨f, h⟩ : (symbSublang (L := L) F R).Functions m) xs
    else Classical.arbitrary M
  RelMap := fun {m} r xs =>
    if h : (⟨m, r⟩ : Σ n, L.Relations n) ∈ R then
      Structure.RelMap (L := symbSublang (L := L) F R)
        (⟨r, h⟩ : (symbSublang (L := L) F R).Relations m) xs
    else False

/-- The reduct along `symbSublangIncl` recovers the original sublanguage structure. -/
theorem reduct_expandSymbStructureBase
    (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) {M : Type} [Nonempty M]
    [instM : (symbSublang (L := L) F R).Structure M] :
    @LHom.reduct (symbSublang (L := L) F R) L (symbSublangIncl F R) M (expandSymbStructureBase F R)
      = instM := by
  apply Structure.ext
  · funext m f xs
    show (expandSymbStructureBase F R).funMap ((symbSublangIncl F R).onFunction f) xs = _
    show (if h : (⟨m, f.1⟩ : Σ n, L.Functions n) ∈ F then
        Structure.funMap (L := symbSublang (L := L) F R) (⟨f.1, h⟩ : _) xs
      else Classical.arbitrary M) = Structure.funMap f xs
    exact dite_eq_left f.2
  · funext m r xs
    show (expandSymbStructureBase F R).RelMap ((symbSublangIncl F R).onRelation r) xs = _
    show (if h : (⟨m, r.1⟩ : Σ n, L.Relations n) ∈ R then
        Structure.RelMap (L := symbSublang (L := L) F R) (⟨r.1, h⟩ : _) xs
      else False) = Structure.RelMap r xs
    exact dite_eq_left r.2

/-- **Realization transport**: realizing `φ.restrictSymbols` in the sublanguage structure is
realizing `φ` in the base expansion. -/
theorem realize_restrictSymbols_expandSymbStructureBase
    (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) {M : Type} [Nonempty M]
    [instM : (symbSublang (L := L) F R).Structure M]
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (hF : φ.functionsIn ⊆ F) (hR : φ.relationsIn ⊆ R)
    (v : Empty → M) (xs : Fin n → M) :
    @BoundedFormulaω.Realize (symbSublang (L := L) F R) M instM Empty n
        (φ.restrictSymbols hF hR) v xs
      ↔ @BoundedFormulaω.Realize L M (expandSymbStructureBase F R) Empty n φ v xs := by
  let : L.Structure M := expandSymbStructureBase F R
  have : (symbSublangIncl F R).IsExpansionOn M := by
    constructor
    · intro m f xs
      show (if h : (⟨m, f.1⟩ : Σ n, L.Functions n) ∈ F then
          Structure.funMap (L := symbSublang (L := L) F R) (⟨f.1, h⟩ : _) xs
        else Classical.arbitrary M) = _
      exact dite_eq_left f.2
    · intro m r xs
      show (if h : (⟨m, r.1⟩ : Σ n, L.Relations n) ∈ R then
          Structure.RelMap (L := symbSublang (L := L) F R) (⟨r.1, h⟩ : _) xs
        else False) = _
      exact dite_eq_left r.2
  have h := BoundedFormulaω.realize_mapLanguage (M := M) (symbSublangIncl F R)
    (φ.restrictSymbols hF hR) v xs
  rw [BoundedFormulaω.mapLanguage_restrictSymbols] at h
  exact h.symm

/-- **Entailment transport (singleton form)**: a base-`L` entailment restricts to the
sublanguage, via the base expansion of any sublanguage model. -/
theorem entails_restrictSymbols_singleton
    (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) (r₁ r₂ : L.Sentenceω)
    (hr₁F : r₁.functionsIn ⊆ F) (hr₁R : r₁.relationsIn ⊆ R)
    (hr₂F : r₂.functionsIn ⊆ F) (hr₂R : r₂.relationsIn ⊆ R)
    (hE : Sentenceω.Entails r₁ r₂) :
    Sentenceω.Entails (r₁.restrictSymbols hr₁F hr₁R) (r₂.restrictSymbols hr₂F hr₂R) := by
  intro N _ neN hmodel
  let : L.Structure N := expandSymbStructureBase F R
  have hr₁N : @Sentenceω.Realize L r₁ N _ :=
    (realize_restrictSymbols_expandSymbStructureBase F R r₁ hr₁F hr₁R Empty.elim Fin.elim0).mp
      (hmodel _ (Set.mem_singleton _))
  have hr₂N : @Sentenceω.Realize L r₂ N _ :=
    hE N (fun ψ hψ => by rw [Set.mem_singleton_iff] at hψ; subst hψ; exact hr₁N)
  exact (realize_restrictSymbols_expandSymbStructureBase F R r₂ hr₂F hr₂R
    Empty.elim Fin.elim0).mpr hr₂N

end FirstOrder.Language

end

end _Consolidated_009

-- Source: InfinitaryLogic.Methods.TailIndiscernible
section _Consolidated_010

/-!
# Tail-restricted `L_{ω₁ω}` indiscernibility (neutral definition)

The bare definition of tail-restricted indiscernibility, factored out so both the EM stretching
pipeline (`Methods/EM/TailAdapter.lean`, which keeps every EM-dependent downstream lemma) and the
deliberately EM-free local `EMContext` re-base (`Methods/LocalEMContext.lean`) can refer to it
without either importing the other.

The definition depends only on `BoundedFormulaω.Realize`, `StrictMono`, and `ℕ`/`Fin` — nothing
from the EM/Admissible stack — so this file sits low in the import graph. It is on the default
surface (imported by `TailAdapter.lean` → `Admissible.lean`); being neutral and tiny, that is
harmless, unlike routing the def through the WIP-excluded `LocalEMSupport.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

variable {L : Language.{u, v}} {M : Type*} [L.Structure M]

/-- **Tail-restricted indiscernibility**: for every formula of the family there is a cutoff
beyond which all strictly monotone tuples of the sequence agree. Weaker than
`IsLomega1omegaIndiscernibleOn` (which is the cutoff-`0` case), and the form actually
produced by Erdős–Rado extraction arguments. -/
def IsLomega1omegaIndiscernibleOnTail (a : ℕ → M)
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) : Prop :=
  ∀ {n : ℕ} {φ : L.BoundedFormulaω Empty n}, ⟨n, φ⟩ ∈ Γ →
    ∃ N : ℕ, ∀ s t : Fin n → ℕ, StrictMono s → StrictMono t →
      (∀ k, N ≤ s k) → (∀ k, N ≤ t k) →
      (φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
       φ.Realize (Empty.elim : Empty → M) (a ∘ t))

end FirstOrder.Language

end

end _Consolidated_010

-- Source: InfinitaryLogic.Methods.EM.TailAdapter
section _Consolidated_011

/-!
# Tail-indiscernibility: the eventually-form EM adapter

The EM stretching pipeline consumes source-side indiscernibility in exactly one place: the
finite-satisfiability lemma interprets the finitely many constants of a finite piece of the
template theory by a **freely chosen** strictly monotone tuple of the source sequence, and
collapses template truth to realization at that tuple. Consequently full indiscernibility
(all tuples agree) is more than is needed: it suffices that for each formula of the family
there is a cutoff beyond which all strictly monotone tuples agree — **tail
indiscernibility** — because the interpreting tuple may simply be chosen beyond the maximum
cutoff of the finitely many formulas involved.

This matters for Morley–Hanf: the classical Erdős–Rado extraction from a model of size
`≥ ℶ_ω₁` produces (per arity, after finitely many partition steps) exactly tail
indiscernibility of an ℕ-indexed sequence, while full simultaneous indiscernibility across
all arities is not what the classical argument yields in the source model. This file
weakens the EM interface accordingly:

* `IsLomega1omegaIndiscernibleOnTail a Γ` — per-formula cutoffs beyond which strictly
  monotone tuples agree (`ℕ`-indexed sequences);
* `tailTemplateOfSeq a` — the eventually-form template: a formula is true if all
  sufficiently deep strictly monotone tuples realize it;
* `tailTemplateOfSeq_truth_iff` — the truth collapse at any tuple beyond a cutoff;
* `IsLomega1omegaIndiscernibleOnTail.templateTheoryOn_finitelySatisfiable` — the deep-tuple
  finite-satisfiability lemma (mirroring the full-indiscernibility proof, with the
  interpreting embedding placed beyond the joint cutoff);
* `…templateTheoryOfSeq_isFinitelySatisfiable` and `…templateTheoryOfSeq_model_of_compact` —
  finite satisfiability of the tail-template theory, and the one application of a
  `Theoryω.OrdinaryCompactness` oracle that turns it into a model;
* `…stretch_restricted_of_model` and `…stretch_restricted_sequence_of_model` — stretching from
  that model, the honest residual which assumes no compactness at all.

The downstream consumer is `hasArbLargeModels_of_tail_extraction` in
`InfinitaryLogic/Conditional/MorleyHanfTransfer.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

open Lomega1omegaTemplate

variable {L : Language.{u, v}}

/-! ### Tail indiscernibility and the eventually-form template -/

section TailTemplate

variable {M : Type*} [L.Structure M]

/-- Full restricted indiscernibility gives tail indiscernibility (cutoff `0`). -/
theorem IsLomega1omegaIndiscernibleOn.isLomega1omegaIndiscernibleOnTail {a : ℕ → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ) :
    IsLomega1omegaIndiscernibleOnTail (L := L) a Γ :=
  fun hφ => ⟨0, fun s t hs ht _ _ => h hφ s t hs ht⟩

/-- Strictly monotone tuples exist above any cutoff. -/
theorem exists_strictMono_of_le (n N : ℕ) :
    ∃ s : Fin n → ℕ, StrictMono s ∧ ∀ k, N ≤ s k := by
  refine ⟨fun k => N + k, fun p q hpq => ?_, fun k => Nat.le_add_right _ _⟩
  have h : (p : ℕ) < q := hpq
  show N + (p : ℕ) < N + (q : ℕ)
  omega

/-- The **eventually-form template** of a sequence: a formula is true if all sufficiently
deep strictly monotone tuples realize it. For a tail-indiscernible sequence this is
well-defined in the sense of `tailTemplateOfSeq_truth_iff`. -/
def tailTemplateOfSeq (a : ℕ → M) : Lomega1omegaTemplate L where
  truth {n} φ :=
    letI := ‹L.Structure M›
    ∃ N : ℕ, ∀ s : Fin n → ℕ, StrictMono s → (∀ k, N ≤ s k) →
      φ.Realize (Empty.elim : Empty → M) (a ∘ s)

/-- **Truth collapse for the tail template**: beyond a suitable cutoff, the template's value
at a formula of the family equals the truth value at any strictly monotone tuple. -/
theorem IsLomega1omegaIndiscernibleOnTail.tailTemplateOfSeq_truth_iff {a : ℕ → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a Γ)
    {n : ℕ} {φ : L.BoundedFormulaω Empty n} (hφ : ⟨n, φ⟩ ∈ Γ) :
    ∃ N : ℕ, ∀ s : Fin n → ℕ, StrictMono s → (∀ k, N ≤ s k) →
      ((tailTemplateOfSeq (L := L) a).truth φ ↔
        φ.Realize (Empty.elim : Empty → M) (a ∘ s)) := by
  obtain ⟨N, hN⟩ := h hφ
  refine ⟨N, fun s hs hdeep => ⟨?_, ?_⟩⟩
  · rintro ⟨N', hN'⟩
    obtain ⟨t, ht, htdeep⟩ := exists_strictMono_of_le n (max N N')
    exact (hN t s ht hs (fun k => le_trans (le_max_left _ _) (htdeep k)) hdeep).mp
      (hN' t ht (fun k => le_trans (le_max_right _ _) (htdeep k)))
  · intro hr
    exact ⟨N, fun t ht htdeep => (hN s t hs ht hdeep htdeep).mp hr⟩

end TailTemplate

/-! ### Deep-tuple finite satisfiability -/

/-- **Finite satisfiability in the source model from tail indiscernibility**: every finite
subset of the tail-template theory is satisfiable in the source model. Mirrors
`IsLomega1omegaIndiscernibleOn.templateTheoryOn_finitelySatisfiable`, with the interpreting
order embedding placed beyond the joint cutoff of the finitely many formulas involved. -/
theorem IsLomega1omegaIndiscernibleOnTail.templateTheoryOn_finitelySatisfiable
    {M : Type*} [L.Structure M] {a : ℕ → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a Γ)
    {J : Type u} [LinearOrder J]
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite) (hSub : F ⊆ (tailTemplateOfSeq (L := L) a).templateTheoryOn Γ J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M := by
  classical
  let m₀ : M := a 0
  -- Witness extraction carrying membership in Γ
  have witness : ∀ τ : F, ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty n)
      (t : Fin n ↪o J), ⟨n, φ⟩ ∈ Γ ∧
      (((tailTemplateOfSeq (L := L) a).truth φ ∧
        (τ : L[[J]].Sentenceω) = Lomega1omegaTemplate.templateSentence φ t) ∨
       (¬ (tailTemplateOfSeq (L := L) a).truth φ ∧
        (τ : L[[J]].Sentenceω) = (Lomega1omegaTemplate.templateSentence φ t).not)) := by
    intro τ
    obtain ⟨n, φ, t, hΓmem, hcase⟩ := hSub τ.property
    exact ⟨n, φ, t, hΓmem, hcase⟩
  choose nOf phiOf tOf hΓOf hOf using witness
  have : Fintype ↥F := hFin.fintype
  -- Per-formula truth-collapse cutoffs, and their joint maximum
  choose cutOf hcutOf using fun τ : F => h.tailTemplateOfSeq_truth_iff (hΓOf τ)
  let N₀ : ℕ := (Finset.univ : Finset ↥F).sup cutOf
  have hN₀ : ∀ τ : ↥F, cutOf τ ≤ N₀ := fun τ => Finset.le_sup (Finset.mem_univ τ)
  -- The finitely many constants mentioned by F
  let S : Finset J := (Finset.univ : Finset ↥F).biUnion
    (fun τ => (Finset.univ : Finset (Fin (nOf τ))).image (fun i => tOf τ i))
  let k : ℕ := S.card
  let orderIso : Fin k ≃o ↥S := S.orderIsoOfFin rfl
  -- The deep interpreting embedding
  let f : Fin k ↪o ℕ := OrderEmbedding.ofStrictMono (fun i => N₀ + i)
    (fun p q hpq => by
      have h : (p : ℕ) < q := hpq
      show N₀ + (p : ℕ) < N₀ + (q : ℕ)
      omega)
  have hf_deep : ∀ i : Fin k, N₀ ≤ f i := fun i => Nat.le_add_right _ _
  let σ : J → M := fun j =>
    if hj : j ∈ S then a (f (orderIso.symm ⟨j, hj⟩)) else m₀
  refine ⟨σ, ?_⟩
  let : (constantsOn J).Structure M := constantsOn.structure σ
  have htS : ∀ (τ : ↥F) (i : Fin (nOf τ)), tOf τ i ∈ S := by
    intro τ i
    exact Finset.mem_biUnion.mpr ⟨τ, Finset.mem_univ _,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩
  let t'Of : ∀ (τ : ↥F), Fin (nOf τ) → Fin k :=
    fun τ i => orderIso.symm ⟨tOf τ i, htS τ i⟩
  have t'Of_strictMono : ∀ (τ : ↥F), StrictMono (t'Of τ) := by
    intro τ i j hij
    have h1 : (tOf τ i : J) < tOf τ j := (tOf τ).strictMono hij
    show orderIso.symm ⟨tOf τ i, htS τ i⟩ < orderIso.symm ⟨tOf τ j, htS τ j⟩
    rw [orderIso.symm.lt_iff_lt]
    exact h1
  have ft'_strictMono : ∀ (τ : ↥F), StrictMono (fun i => f (t'Of τ i)) :=
    fun τ => f.strictMono.comp (t'Of_strictMono τ)
  have ft'_deep : ∀ (τ : ↥F) (i : Fin (nOf τ)), cutOf τ ≤ f (t'Of τ i) :=
    fun τ i => le_trans (hN₀ τ) (hf_deep _)
  have sigma_eq : ∀ (τ : ↥F),
      (σ ∘ (fun i => tOf τ i) : Fin (nOf τ) → M) =
      (fun i => a (f (t'Of τ i))) := by
    intro τ
    funext i
    show σ (tOf τ i) = a (f (t'Of τ i))
    show (if hj : tOf τ i ∈ S then a (f (orderIso.symm ⟨tOf τ i, hj⟩)) else m₀) =
         a (f (orderIso.symm ⟨tOf τ i, htS τ i⟩))
    rw [dite_eq_left (htS τ i)]
  intro τ hτ
  let τ' : ↥F := ⟨τ, hτ⟩
  show Sentenceω.Realize (↑τ' : L[[J]].Sentenceω) M
  rcases hOf τ' with ⟨hpos, heq⟩ | ⟨hneg, heq⟩
  · rw [heq, realize_templateSentence σ (phiOf τ') (tOf τ')]
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    show (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    exact (hcutOf τ' _ (ft'_strictMono τ') (ft'_deep τ')).mp hpos
  · rw [heq]
    show ¬ Sentenceω.Realize (Lomega1omegaTemplate.templateSentence (phiOf τ') (tOf τ')) M
    rw [realize_templateSentence σ (phiOf τ') (tOf τ')]
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    show ¬ (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    intro hrealize
    apply hneg
    exact (hcutOf τ' _ (ft'_strictMono τ') (ft'_deep τ')).mpr hrealize

/-- Sequence-indexed wrapper. -/
theorem IsLomega1omegaIndiscernibleOnTail.templateTheoryOfSeq_finitelySatisfiable
    {M : Type*} [L.Structure M] {a : ℕ → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a (Set.range s))
    {J : Type u} [LinearOrder J]
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite)
    (hSub : F ⊆ (tailTemplateOfSeq (L := L) a).templateTheoryOfSeq s J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M :=
  h.templateTheoryOn_finitelySatisfiable hFin hSub

/-- **Finite satisfiability of the tail-template theory**, as the named property.

The `Nonempty` component of `Theoryω.IsSatisfiable` is supplied by the source sequence itself:
`a : ℕ → M` inhabits `M`.  No extra hypothesis is needed, and none should be added — a
template built from an indiscernible sequence always has a witness. -/
theorem IsLomega1omegaIndiscernibleOnTail.templateTheoryOfSeq_isFinitelySatisfiable
    {M : Type} [L.Structure M] {a : ℕ → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a (Set.range s))
    {J : Type u} [LinearOrder J] :
    Theoryω.IsFinitelySatisfiable
      ((tailTemplateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) := by
  intro F hFsub hFfinite
  obtain ⟨σ, hσ⟩ := h.templateTheoryOfSeq_finitelySatisfiable s hFfinite hFsub
  let : (constantsOn J).Structure M := constantsOn.structure σ
  exact ⟨M, inferInstance, ⟨a 0⟩, hσ⟩

/-! ### Compact-oracle stretching from tail indiscernibility -/

/-- Compact-oracle adapter under tail indiscernibility. -/
theorem IsLomega1omegaIndiscernibleOnTail.templateTheoryOfSeq_model_of_compact
    {M : Type} [L.Structure M] {a : ℕ → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOnTail (L := L) a (Set.range s))
    {J : Type u} [LinearOrder J]
    (hCompact : Theoryω.OrdinaryCompactness L[[J]]) :
    Theoryω.IsSatisfiable
      ((tailTemplateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) :=
  hCompact _ (h.templateTheoryOfSeq_isFinitelySatisfiable s)

/-! ### Stretching from a model of the tail-template theory (honest residual)

The compact-oracle lemmas above assume full `L_{ω₁ω}` compactness for `L[[J]]` (false in general).
But the pipeline only ever needs that the *specific* tail-template theory — which is finitely
satisfiable by `templateTheoryOn_finitelySatisfiable` — has *some* model. The lemmas below take
exactly that model as input; the broad compactness oracle factors through them. -/

/-- **EM stretching (sentence form) from a model of the tail-template theory.** Needs only that
the (proved finitely-satisfiable) tail-template theory over `J` has a model — not a compactness
oracle. -/
theorem IsLomega1omegaIndiscernibleOnTail.stretch_restricted_of_model
    {M : Type} [L.Structure M] {a : ℕ → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    {J : Type u} [LinearOrder J]
    (hModel : ∃ (N : Type) (_ : L[[J]].Structure N),
      Theoryω.Model ((tailTemplateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) N) :
    ∃ (N : Type) (_ : L[[J]].Structure N),
      ∀ (i : ℕ) (t : Fin (s i).1 ↪o J),
        Sentenceω.Realize (Lomega1omegaTemplate.templateSentence (s i).2 t) N ↔
          (tailTemplateOfSeq a : Lomega1omegaTemplate L).truth (s i).2 := by
  classical
  obtain ⟨N, _, hModel⟩ := hModel
  refine ⟨N, inferInstance, ?_⟩
  intro i t
  have hmem : ⟨(s i).1, (s i).2⟩ ∈ Set.range s := ⟨i, rfl⟩
  by_cases htruth : (tailTemplateOfSeq a : Lomega1omegaTemplate L).truth (s i).2
  · refine ⟨fun _ => htruth, fun _ => ?_⟩
    exact hModel _ ⟨(s i).1, (s i).2, t, hmem, Or.inl ⟨htruth, rfl⟩⟩
  · refine ⟨fun hreal => ?_, fun hT => absurd hT htruth⟩
    exact absurd hreal
      (hModel _ ⟨(s i).1, (s i).2, t, hmem, Or.inr ⟨htruth, rfl⟩⟩)

/-- **EM stretching (sequence form) from a model of the tail-template theory.** -/
theorem IsLomega1omegaIndiscernibleOnTail.stretch_restricted_sequence_of_model
    {M : Type} [L.Structure M] {a : ℕ → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    {J : Type u} [LinearOrder J]
    (hModel : ∃ (N : Type) (_ : L[[J]].Structure N),
      Theoryω.Model ((tailTemplateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) N) :
    ∃ (N : Type) (_ : L[[J]].Structure N) (b : J → N),
      letI : L.Structure N := (L.lhomWithConstants J).reduct N
      ∀ (i : ℕ) (t : Fin (s i).1 ↪o J),
        ((s i).2).Realize (Empty.elim : Empty → N) (b ∘ t) ↔
          (tailTemplateOfSeq a : Lomega1omegaTemplate L).truth (s i).2 := by
  obtain ⟨N, _inst, hBase⟩ :=
    IsLomega1omegaIndiscernibleOnTail.stretch_restricted_of_model s hModel
  let b : J → N := fun j =>
    (Term.func (Sum.inr j : L[[J]].Functions 0) Fin.elim0 : L[[J]].Term Empty).realize
      (Empty.elim : Empty → N)
  refine ⟨N, inferInstance, b, ?_⟩
  let : L.Structure N := (L.lhomWithConstants J).reduct N
  intro i t
  have hBridge :=
    realize_templateSentence_of_structure (L := L) (J := J) (N := N) (s i).2 t
  exact hBridge.symm.trans (hBase i t)

end FirstOrder.Language

end

end _Consolidated_011

-- Source: InfinitaryLogic.Methods.LocalEMContext
section _Consolidated_012

/-!
# The local EM context, layer 1: deep interpretation and realize bridges

The semantic layer of the `EMContext` re-base, **generic over `Λ`**: the deep interpretation of
closed `Λ[[J]]`-terms in a source model and the realize bridges connecting it to the syntactic
de-substitution pipeline of `LocalEMFamily.lean`. Mirrors the `skolemColim`-specific chain of
`EMTermModel.lean`, with one systematic simplification: every original proof touched the language
structure only through `letI := skolemColimStructure L`, so here the structure is simply the
ambient instance `[Λ.Structure M]` — `localColimStructure` enters only at instantiation sites
(as in `LocalEMExtraction.lean`). No `[Nonempty M]` is needed (no Hilbert choice in this layer).

Contents (source lemma in `EMTermModel.lean` in parentheses):
* `locDeepInterp` (`deepInterp`) + `locDeepInterp_func`, and the realization bridges
  `locDeepInterp_eq_realize`, `locDeepInterp_subst`, `locDeepInterp_onTerm_subst`;
* the support bridge `locJSupport_onTerm_subst_subset` (`jSupport_onTerm_subst_subset`);
* the ordered-position/`Fin`-arity bridges `locDeepInterp_eq_realize_pos`,
  `locDeTermFin_realize` (`deepInterp_eq_realize_fin`), and the **superset realization
  invariance** `locDeTermFin_realize_superset`;
* the atom bridges `realize_locDeEqAtom(_superset)`, `realize_locDeRelAtom(_superset)` — the
  superset variants route through `locDeTermFin_realize_superset` instead of re-deriving the
  per-term key inline as the originals do;
* the general formula bridge `realize_locDeForm` (`realize_deForm`), consuming
  `realize_openBounds` (imported explicitly from `Methods/Henkin/Construction.lean`) and
  `realize_relabel_sumInr_zero` (from the `Lomega1omega` core).

This file also carries the generic quotient layer: `locDeepInterp_snoc`, the eventual-equality
relation `LocalEMEq` (refl/symm) with its support-enlargement engine
(`LocalEMEq_eventually_on_superset`, `eventually_locDeepInterp_superset_iff`,
`eventually_locRelMap_superset_iff`), the `LocalEMContext` standing-data structure, and (in the
`Quotient` section) the carrier + `Λ[[J]]`-`Structure`. The tail-indiscernibility predicate
`IsLomega1omegaIndiscernibleOnTail` comes from the neutral `Methods/TailIndiscernible.lean`, so this
file stays EM-free.

Next layers (subsequent chunks): the `skolemNeedSymbol` witness-term transport and the
family-membership-carrying restricted truth lemma.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable (Λ : Language.{0, 0}) (J : Type) [LinearOrder J]

/-! ### Support of substituted base-language terms (syntactic) -/

/-- **Support of a base-language term after substitution**: substituting the closed terms `ts`
for the free variables of a base-language term `(onTerm t)` (which itself carries no
`J`-constants, being a `Λ`-image) produces only the `J`-constants of the `ts`. The bridge from a
uniform support hypothesis `S ⊇ ⋃ locJSupport (ts i)` to the per-atom support hypotheses of the
congruence layer. -/
theorem locJSupport_onTerm_subst_subset {n : ℕ} (t : Λ.Term (Empty ⊕ Fin n))
    (ts : Fin n → Λ[[J]].Term Empty) :
    locJSupport Λ J (((lhomWithConstants Λ J).onTerm t).subst (Sum.elim (fun e => e.elim) ts))
      ⊆ Finset.univ.biUnion fun i => locJSupport Λ J (ts i) := by
  induction t with
  | var x =>
    cases x with
    | inl e => exact e.elim
    | inr i =>
      exact Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i)
  | @func l f args ih =>
    have hjc : locJConstOf Λ J ((lhomWithConstants Λ J).onFunction f) = ∅ := by
      cases l <;> rfl
    show locJSupport Λ J (Term.func ((lhomWithConstants Λ J).onFunction f) _) ⊆ _
    rw [locJSupport, hjc, Finset.union_empty]
    exact Finset.biUnion_subset.mpr fun i _ => ih i

/-! ### Deep interpretation -/

section DeepInterp

variable {M : Type} [Λ.Structure M] (a : ℕ → M)

/-- The **deep interpretation** of a closed `Λ[[J]]`-term at depth `d` relative to a support `S`:
interpret each `J`-constant `c_j` by the source sequence at position `d + deepRank S j` (so
support constants map to a strictly-increasing deep tuple of `a`), and evaluate in `M`'s ambient
`Λ`-structure. -/
noncomputable def locDeepInterp (d : ℕ) (S : Finset J) (t : Λ[[J]].Term Empty) : M :=
  letI : (constantsOn J).Structure M := constantsOn.structure (fun j => a (d + deepRank J S j))
  t.realize Empty.elim

/-- Deep interpretation commutes with function application (same depth and support): it is the
structure's `funMap` of the argument interpretations. Immediate from `Term.realize`. -/
theorem locDeepInterp_func (d : ℕ) (S : Finset J) {n : ℕ}
    (f : Λ[[J]].Functions n) (ts : Fin n → Λ[[J]].Term Empty) :
    locDeepInterp Λ J a d S (.func f ts) =
      letI : (constantsOn J).Structure M := constantsOn.structure (fun j => a (d + deepRank J S j))
      Structure.funMap f (fun i => locDeepInterp Λ J a d S (ts i)) :=
  rfl

/-- **De-substitution bridge**: the deep interpretation of a closed term equals the
*de-substituted* `Λ`-term `constantsToVars t` (each skeleton constant `c_j` turned into the
variable `Sum.inl j`) realized with `j ↦ a (d + deepRank S j)`. Turns the support machinery from
combinatorial into semantic — the right-hand side is a genuine formula realization, so tail
indiscernibility applies. -/
theorem locDeepInterp_eq_realize (d : ℕ) (S : Finset J) (t : Λ[[J]].Term Empty) :
    locDeepInterp Λ J a d S t =
      t.constantsToVars.realize (Sum.elim (fun j => a (d + deepRank J S j)) Empty.elim) := by
  let : (constantsOn J).Structure M := constantsOn.structure (fun j => a (d + deepRank J S j))
  show t.realize Empty.elim = _
  exact (Term.realize_constantsToVars (t := t) (v := Empty.elim)).symm

/-- **M-side term substitution**: the deep interpretation of a substituted term is the
realization (in `M`'s `[[J]]`-structure at depth `d`) of the body on the deep interpretations of
the substituted terms. Mostly `Term.realize_subst` (deep interpretation *is* realization in the
depth-`d` structure). -/
theorem locDeepInterp_subst (d : ℕ) (S : Finset J) {n : ℕ}
    (t : Λ[[J]].Term (Empty ⊕ Fin n)) (ts : Fin n → Λ[[J]].Term Empty) :
    letI : (constantsOn J).Structure M := constantsOn.structure fun j => a (d + deepRank J S j)
    locDeepInterp Λ J a d S (t.subst (Sum.elim (fun e => e.elim) ts)) =
      t.realize (Sum.elim Empty.elim fun i => locDeepInterp Λ J a d S (ts i)) := by
  let : (constantsOn J).Structure M := constantsOn.structure fun j => a (d + deepRank J S j)
  show (t.subst (Sum.elim (fun e => e.elim) ts)).realize Empty.elim = _
  rw [Term.realize_subst]
  congr 1
  funext x
  cases x with
  | inl e => exact e.elim
  | inr i => rfl

/-- **Deep interpretation of a base-language substituted term**: combining `locDeepInterp_subst`
with `realize_onTerm`, the deep interpretation of `(onTerm t).subst ts` equals `t` realized in
`M`'s ambient `Λ`-structure on the deep interpretations of the substituted terms. -/
theorem locDeepInterp_onTerm_subst (d : ℕ) (S : Finset J) {n : ℕ}
    (t : Λ.Term (Empty ⊕ Fin n)) (ts : Fin n → Λ[[J]].Term Empty) :
    locDeepInterp Λ J a d S
        (((lhomWithConstants Λ J).onTerm t).subst (Sum.elim (fun e => e.elim) ts)) =
      t.realize (Sum.elim Empty.elim fun i => locDeepInterp Λ J a d S (ts i)) := by
  let : (constantsOn J).Structure M := constantsOn.structure fun j => a (d + deepRank J S j)
  rw [locDeepInterp_subst]
  exact LHom.realize_onTerm (lhomWithConstants Λ J) t _

/-! ### Ordered-position and `Fin`-arity realize bridges -/

/-- **Ordered-position realize bridge**: the deep interpretation is the realize of the
ordered-position de-substituted term on the *consecutive* deep tuple `n ↦ a (d + n)` — exactly
the shape tail indiscernibility consumes (a strictly-increasing deep tuple). -/
theorem locDeepInterp_eq_realize_pos (d : ℕ) (S : Finset J) (t : Λ[[J]].Term Empty) :
    locDeepInterp Λ J a d S t = (locDeTermPos Λ J S t).realize (fun n => a (d + n)) := by
  rw [locDeepInterp_eq_realize, locDeTermPos, Term.realize_relabel]
  congr 1
  funext x
  cases x with
  | inl j => rfl
  | inr e => exact e.elim

/-- **`Fin`-arity realize bridge**: the deep interpretation is the realize of the
`Fin S.card`-indexed de-substituted term on the consecutive deep tuple `i ↦ a (d + i)`, directly
feeding the atoms. -/
theorem locDeTermFin_realize (d : ℕ) (S : Finset J) (t : Λ[[J]].Term Empty)
    (hsub : locJSupport Λ J t ⊆ S) :
    locDeepInterp Λ J a d S t
      = (locDeTermFin Λ J S t hsub).realize (fun i : Fin S.card => a (d + i)) := by
  rw [locDeepInterp_eq_realize_pos, locDeTermFin]
  symm
  exact Term.realize_restrictVar (fun n => a (d + n)) (fun _ => rfl)

/-- **Superset realization invariance**: the `Fin`-arity de-substituted term over `S`, realized
on the `T`-induced deep tuple `i ↦ a (d + deepRank T (orderEmbOfFin S i))`, equals the deep
interpretation over the larger support `T`. The core shared by the equality- and relation-atom
superset bridges (restrictVar realize with a `dite`-extended assignment, then
`realize_eq_of_eq_on_varFinset` to discard the junk, then `orderEmbOfFin_deepRank`). -/
theorem locDeTermFin_realize_superset (d : ℕ) (S T : Finset J) (w : Λ[[J]].Term Empty)
    (hw : locJSupport Λ J w ⊆ S) :
    (locDeTermFin Λ J S w hw).realize
        (fun i : Fin S.card => a (d + deepRank J T (S.orderEmbOfFin rfl i)))
      = locDeepInterp Λ J a d T w := by
  have hrv : (locDeTermFin Λ J S w hw).realize
        (fun i : Fin S.card => a (d + deepRank J T (S.orderEmbOfFin rfl i)))
      = (locDeTermPos Λ J S w).realize
        (fun n => a (d + if h : n < S.card then deepRank J T (S.orderEmbOfFin rfl ⟨n,
            h⟩) else 0)) := by
    rw [locDeTermFin]
    refine Term.realize_restrictVar
      (fun n => a (d + if h : n < S.card then deepRank J T (S.orderEmbOfFin rfl ⟨n, h⟩) else 0))
      (fun x => ?_)
    simp only [dite_eq_left (Finset.mem_range.mp (locDeTermPos_varFinset_subset (Λ := Λ) (J :=
        J) hw x.2))]
  rw [hrv, locDeepInterp_eq_realize, locDeTermPos, Term.realize_relabel]
  apply Term.realize_eq_of_eq_on_varFinset
  intro x hx
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp (locConstantsToVars_varFinset_subset Λ J w hx)
  have hjS : j ∈ S := hw hj
  have hlt : deepRank J S j < S.card := deepRank_lt_card (J := J) hjS
  have hdite : (if h : deepRank J S j < S.card then
      deepRank J T (S.orderEmbOfFin rfl ⟨deepRank J S j, h⟩) else 0) = deepRank J T j := by
    rw [dite_eq_left hlt, orderEmbOfFin_deepRank J S rfl hjS hlt]
  simp only [Function.comp_apply, Sum.elim_inl]
  exact congrArg (fun m => a (d + m)) hdite

/-! ### Atom and formula realize bridges -/

/-- **Equality-atom realize bridge**: the local de-substituted equality atom holds on the
consecutive deep tuple `i ↦ a (d + i)` iff `t` and `u` have equal deep interpretations at depth
`d` over `S`. -/
theorem realize_locDeEqAtom (d : ℕ) (S : Finset J) (t u : Λ[[J]].Term Empty)
    (ht : locJSupport Λ J t ⊆ S) (hu : locJSupport Λ J u ⊆ S) :
    (locDeEqAtom Λ J S t u ht hu).Realize Empty.elim (fun i : Fin S.card => a (d + i)) ↔
      locDeepInterp Λ J a d S t = locDeepInterp Λ J a d S u := by
  rw [locDeEqAtom, canonEqAtom, BoundedFormulaω.realize_equal, Term.realize_relabel,
    Term.realize_relabel, Sum.elim_comp_inr, ← locDeTermFin_realize (t := t) (hsub := ht),
    ← locDeTermFin_realize (t := u) (hsub := hu)]

/-- **Superset equality-atom bridge**: the *same* atom over `S`, realized on the `T`-induced deep
tuple (`S ⊆ T`), holds iff `t` and `u` have equal deep interpretations over `T`. One
arity-`S.card` formula carries both the `S`-truth (consecutive tuple) and the `T`-truth (this
strictly-increasing tuple) — the input to tail indiscernibility. -/
theorem realize_locDeEqAtom_superset (d : ℕ) {S T : Finset J} (_hST : S ⊆ T)
    (t u : Λ[[J]].Term Empty)
    (ht : locJSupport Λ J t ⊆ S) (hu : locJSupport Λ J u ⊆ S) :
    (locDeEqAtom Λ J S t u ht hu).Realize Empty.elim
        (fun i : Fin S.card => a (d + deepRank J T (S.orderEmbOfFin rfl i))) ↔
      locDeepInterp Λ J a d T t = locDeepInterp Λ J a d T u := by
  rw [locDeEqAtom, canonEqAtom, BoundedFormulaω.realize_equal, Term.realize_relabel,
    Term.realize_relabel, Sum.elim_comp_inr,
    locDeTermFin_realize_superset (w := t) (hw := ht),
    locDeTermFin_realize_superset (w := u) (hw := hu)]

/-- **Relation-atom realize bridge**: the local de-substituted relation atom holds on the
consecutive deep tuple iff `R` holds in `M` on the deep interpretations over `S`. -/
theorem realize_locDeRelAtom (d : ℕ) (S : Finset J) {l : ℕ} (R : Λ.Relations l)
    (ts : Fin l → Λ[[J]].Term Empty) (ht : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    (locDeRelAtom Λ J S R ts ht).Realize Empty.elim (fun i : Fin S.card => a (d + i)) ↔
      Structure.RelMap R fun i => locDeepInterp Λ J a d S (ts i) := by
  rw [locDeRelAtom, canonRelAtom, BoundedFormulaω.realize_rel]
  apply Iff.of_eq
  congr 1
  funext i
  rw [Term.realize_relabel, Sum.elim_comp_inr, ← locDeTermFin_realize]

/-- **Superset relation-atom bridge**: the same relation atom over `S`, realized on the
`T`-induced deep tuple (`S ⊆ T`), holds iff `R` holds in `M` on the deep interpretations over
`T`. Via `locDeTermFin_realize_superset`. -/
theorem realize_locDeRelAtom_superset (d : ℕ) {S T : Finset J} (_hST : S ⊆ T) {l : ℕ}
    (R : Λ.Relations l) (ts : Fin l → Λ[[J]].Term Empty)
    (ht : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    (locDeRelAtom Λ J S R ts ht).Realize Empty.elim
        (fun i : Fin S.card => a (d + deepRank J T (S.orderEmbOfFin rfl i))) ↔
      Structure.RelMap R fun i => locDeepInterp Λ J a d T (ts i) := by
  rw [locDeRelAtom, canonRelAtom, BoundedFormulaω.realize_rel]
  apply Iff.of_eq
  congr 1
  funext i
  rw [Term.realize_relabel, Sum.elim_comp_inr, locDeTermFin_realize_superset]

/-- **General formula realize bridge** (generalizes the atom bridges): the local de-substituted
formula holds on the consecutive deep tuple `i ↦ a (d + i)` iff `φ` holds in `M`'s ambient
`Λ`-structure on the deep interpretations of `ts` at depth `d` over `S`. -/
theorem realize_locDeForm (d : ℕ) (S : Finset J) {n : ℕ}
    (φ : Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S) :
    (locDeForm Λ J S φ ts hsub).Realize Empty.elim (fun i : Fin S.card => a (d + i)) ↔
      φ.Realize Empty.elim (fun i => locDeepInterp Λ J a d S (ts i)) := by
  have hassign : (fun i => (locDeTermFin Λ J S (ts i) (hsub i)).realize
        (fun i : Fin S.card => a (d + i)))
      = (fun i => locDeepInterp Λ J a d S (ts i)) :=
    funext fun i => (locDeTermFin_realize Λ J a d S (ts i) (hsub i)).symm
  rw [locDeForm, canonDeForm, BoundedFormulaω.realize_relabel_sumInr_zero]
  simp only [Formulaω.realize_def, BoundedFormulaω.realize_subst]
  rw [hassign]
  exact realize_openBounds φ _

/-- Deep interpretation commutes with `Fin.snoc`: interpreting the one-point extension
`Fin.snoc ts u` gives the snoc of the interpretations. Semantic prep for the later truth lemma's
`all` case (relating the carrier's `∀x` over term-classes to the body's argument tuple). -/
theorem locDeepInterp_snoc (d : ℕ) (S : Finset J) {n : ℕ}
    (ts : Fin n → Λ[[J]].Term Empty) (u : Λ[[J]].Term Empty) :
    (fun i => locDeepInterp Λ J a d S
        ((Fin.snoc ts u : Fin (n + 1) → Λ[[J]].Term Empty) i))
      = Fin.snoc (fun i => locDeepInterp Λ J a d S (ts i)) (locDeepInterp Λ J a d S u) := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp only [Fin.snoc_last]
  · simp only [Fin.snoc_castSucc]

/-! ### Eventual deep equality `LocalEMEq` and the support-enlargement engine -/

/-- **Eventual deep equality**: closed terms `t, u` are identified when, for all sufficiently deep
interpretations of their **combined** skeleton support, they evaluate equally in `M`. (The combined
support means both terms are read against the same ordered finite skeleton.) -/
def LocalEMEq (t u : Λ[[J]].Term Empty) : Prop :=
  ∀ᶠ d in Filter.atTop,
    locDeepInterp Λ J a d (locJSupport Λ J t ∪ locJSupport Λ J u) t =
      locDeepInterp Λ J a d (locJSupport Λ J t ∪ locJSupport Λ J u) u

theorem LocalEMEq.refl (t : Λ[[J]].Term Empty) : LocalEMEq Λ J a t t :=
  Filter.Eventually.of_forall fun _ => rfl

theorem LocalEMEq.symm {t u : Λ[[J]].Term Empty} (h : LocalEMEq Λ J a t u) :
    LocalEMEq Λ J a u t := by
  unfold LocalEMEq
  rw [Finset.union_comm (locJSupport Λ J u) (locJSupport Λ J t)]
  exact h.mono fun _ hd => hd.symm

/-- **Support-enlargement invariance** (the atom-slice payoff): if `t, u` are eventually deep-equal
on their combined support `S₀` (i.e. `LocalEMEq t u`) and the de-substituted equality atom of `S₀`
lies in a tail-indiscernible family `Γ`, then they are eventually deep-equal on *any* larger support
`S ⊇ S₀`. Tail indiscernibility identifies the truth of the one arity-`S₀.card` atom on the
consecutive `S₀`-tuple and on the strictly-increasing `S`-tuple; the two atom bridges convert those
to the `S₀`- and `S`-deep equalities. The unlock for `LocalEMContext.trans` and congruence. -/
theorem LocalEMEq_eventually_on_superset
    {Γ : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (hind : IsLomega1omegaIndiscernibleOnTail (L := Λ) a Γ)
    {t u : Λ[[J]].Term Empty}
    (hmem : (⟨(locJSupport Λ J t ∪ locJSupport Λ J u).card,
        locDeEqAtom Λ J (locJSupport Λ J t ∪ locJSupport Λ J u) t u Finset.subset_union_left
          Finset.subset_union_right⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ)
    (h : LocalEMEq Λ J a t u) {S : Finset J} (hS : locJSupport Λ J t ∪ locJSupport Λ J u ⊆ S) :
    ∀ᶠ d in Filter.atTop, locDeepInterp Λ J a d S t = locDeepInterp Λ J a d S u := by
  set S₀ := locJSupport Λ J t ∪ locJSupport Λ J u with hS₀def
  obtain ⟨N, hN⟩ := hind hmem
  rw [LocalEMEq, Filter.eventually_atTop] at h
  obtain ⟨N₀, hN₀⟩ := h
  rw [Filter.eventually_atTop]
  refine ⟨max N N₀, fun d hd => ?_⟩
  have hdN : N ≤ d := le_trans (le_max_left _ _) hd
  have hdN₀ : N₀ ≤ d := le_trans (le_max_right _ _) hd
  have hsmono : StrictMono (fun i : Fin S₀.card => d + (i : ℕ)) :=
    fun i i' hii' => Nat.add_lt_add_left hii' d
  have hs'mono : StrictMono (fun i : Fin S₀.card => d + deepRank J S (S₀.orderEmbOfFin rfl i)) := by
    intro i i' hii'
    refine Nat.add_lt_add_left
      (deepRank_lt_of_lt (J := J) ?_ ((S₀.orderEmbOfFin rfl).strictMono hii')) d
    exact hS (Finset.orderEmbOfFin_mem S₀ rfl i)
  have hiff := hN (fun i => d + (i : ℕ)) (fun i => d + deepRank J S (S₀.orderEmbOfFin rfl i))
    hsmono hs'mono (fun k => le_trans hdN (Nat.le_add_right d k))
    (fun k => le_trans hdN (Nat.le_add_right d _))
  have hb0 := realize_locDeEqAtom Λ J a d S₀ t u Finset.subset_union_left Finset.subset_union_right
  have hbS := realize_locDeEqAtom_superset Λ J a d hS t u Finset.subset_union_left
    Finset.subset_union_right
  exact hbS.mp (hiff.mp (hb0.mpr (hN₀ d hdN₀)))

/-- **Support-enlargement *iff*** (the symmetric core): on the deep tail the deep equality over the
combined support `S₀` is *equivalent* to the deep equality over any larger support `S ⊇ S₀`. Both
directions — descending from a larger support back to `S₀` is what `LocalEMContext.trans` needs. -/
theorem eventually_locDeepInterp_superset_iff
    {Γ : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (hind : IsLomega1omegaIndiscernibleOnTail (L := Λ) a Γ)
    {t u : Λ[[J]].Term Empty}
    (hmem : (⟨(locJSupport Λ J t ∪ locJSupport Λ J u).card,
        locDeEqAtom Λ J (locJSupport Λ J t ∪ locJSupport Λ J u) t u Finset.subset_union_left
          Finset.subset_union_right⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ)
    {S : Finset J} (hS : locJSupport Λ J t ∪ locJSupport Λ J u ⊆ S) :
    ∀ᶠ d in Filter.atTop,
      (locDeepInterp Λ J a d (locJSupport Λ J t ∪ locJSupport Λ J u) t
            = locDeepInterp Λ J a d (locJSupport Λ J t ∪ locJSupport Λ J u) u ↔
          locDeepInterp Λ J a d S t = locDeepInterp Λ J a d S u) := by
  obtain ⟨N, hN⟩ := hind hmem
  rw [Filter.eventually_atTop]
  refine ⟨N, fun d hd => ?_⟩
  set S₀ := locJSupport Λ J t ∪ locJSupport Λ J u with hS₀def
  have hsmono : StrictMono (fun i : Fin S₀.card => d + (i : ℕ)) :=
    fun i i' hii' => Nat.add_lt_add_left hii' d
  have hs'mono : StrictMono (fun i : Fin S₀.card => d + deepRank J S (S₀.orderEmbOfFin rfl i)) := by
    intro i i' hii'
    refine Nat.add_lt_add_left
      (deepRank_lt_of_lt (J := J) ?_ ((S₀.orderEmbOfFin rfl).strictMono hii')) d
    exact hS (Finset.orderEmbOfFin_mem S₀ rfl i)
  have hiff := hN (fun i => d + (i : ℕ)) (fun i => d + deepRank J S (S₀.orderEmbOfFin rfl i))
    hsmono hs'mono (fun k => le_trans hd (Nat.le_add_right d k))
    (fun k => le_trans hd (Nat.le_add_right d _))
  have hb0 := realize_locDeEqAtom Λ J a d S₀ t u Finset.subset_union_left Finset.subset_union_right
  have hbS := realize_locDeEqAtom_superset Λ J a d hS t u Finset.subset_union_left
    Finset.subset_union_right
  exact Iff.trans hb0.symm (Iff.trans hiff hbS)

/-- **Relation support-independence** (the relation analogue of the previous *iff*): on the deep
tail, the truth of `R` on the deep interpretations over the combined support `S₀` of the
arguments is
equivalent to its truth over any larger support `S ⊇ S₀`. Makes the quotient `RelMap` independent of
the chosen common support. -/
theorem eventually_locRelMap_superset_iff
    {Γ : Set (Σ n, Λ.BoundedFormulaω Empty n)}
    (hind : IsLomega1omegaIndiscernibleOnTail (L := Λ) a Γ)
    {l : ℕ} (R : Λ.Relations l) {ts : Fin l → Λ[[J]].Term Empty}
    (hmem : (⟨(Finset.univ.biUnion fun i => locJSupport Λ J (ts i)).card,
        locDeRelAtom Λ J (Finset.univ.biUnion fun i => locJSupport Λ J (ts i)) R ts
          fun i => Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i))
            (Finset.mem_univ i)⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ)
    {S : Finset J} (hS : (Finset.univ.biUnion fun i => locJSupport Λ J (ts i)) ⊆ S) :
    ∀ᶠ d in Filter.atTop,
      (Structure.RelMap R
            (fun i => locDeepInterp Λ J a d
              (Finset.univ.biUnion fun i => locJSupport Λ J (ts i)) (ts i)) ↔
        Structure.RelMap R (fun i => locDeepInterp Λ J a d S (ts i))) := by
  obtain ⟨N, hN⟩ := hind hmem
  rw [Filter.eventually_atTop]
  refine ⟨N, fun d hd => ?_⟩
  set S₀ := Finset.univ.biUnion fun i => locJSupport Λ J (ts i) with hS₀def
  have hsmono : StrictMono (fun i : Fin S₀.card => d + (i : ℕ)) :=
    fun i i' hii' => Nat.add_lt_add_left hii' d
  have hs'mono : StrictMono (fun i : Fin S₀.card => d + deepRank J S (S₀.orderEmbOfFin rfl i)) := by
    intro i i' hii'
    refine Nat.add_lt_add_left
      (deepRank_lt_of_lt (J := J) ?_ ((S₀.orderEmbOfFin rfl).strictMono hii')) d
    exact hS (Finset.orderEmbOfFin_mem S₀ rfl i)
  have hiff := hN (fun i => d + (i : ℕ)) (fun i => d + deepRank J S (S₀.orderEmbOfFin rfl i))
    hsmono hs'mono (fun k => le_trans hd (Nat.le_add_right d k))
    (fun k => le_trans hd (Nat.le_add_right d _))
  have hb0 := realize_locDeRelAtom Λ J a d S₀ R ts
    fun i => Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i)
  have hbS := realize_locDeRelAtom_superset Λ J a d hS R ts
    fun i => Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i)
  exact Iff.trans hb0.symm (Iff.trans hiff hbS)

end DeepInterp

/-! ### The local EM quotient context

To avoid threading the indiscernible sequence, its tail-indiscernible family, and the atomic-diagram
membership through every congruence proof, we bundle them in a `LocalEMContext`. Every quotient
operation then uses `LocalEMEq_eventually_on_superset` (via the support-enlargement *iff*) as its
standing congruence engine. Generic over `Λ` and `[Λ.Structure M]`; the countable local instance is
built in `LocalEMExtraction.lean`. -/

section Quotient

variable {M : Type} [Λ.Structure M]

/-- The **standing data** for the local EM quotient over a fixed source model `M`: a sequence `a` of
deep indiscernibles, a tail-indiscernible family `Γ`, and the fact that every de-substituted atom
lies in `Γ`. The structure accepts an *arbitrary* `Γ`; the countable local family `ΓEMlocal` and its
tail-indiscernible sequence discharge these fields at instantiation (`LocalEMExtraction.lean`). -/
structure LocalEMContext where
  /-- The deep indiscernible sequence. -/
  a : ℕ → M
  /-- The tail-indiscernible formula family. -/
  Γ : Set (Σ n, Λ.BoundedFormulaω Empty n)
  /-- Tail indiscernibility of `a` on `Γ`. -/
  hind : IsLomega1omegaIndiscernibleOnTail (L := Λ) a Γ
  /-- Every de-substituted equality atom is in `Γ`. -/
  atom_mem : ∀ (S : Finset J) (t u : Λ[[J]].Term Empty)
    (ht : locJSupport Λ J t ⊆ S) (hu : locJSupport Λ J u ⊆ S),
    (⟨S.card, locDeEqAtom Λ J S t u ht hu⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ
  /-- Every de-substituted relation atom is in `Γ`. -/
  rel_mem : ∀ (S : Finset J) {l : ℕ} (R : Λ.Relations l)
    (ts : Fin l → Λ[[J]].Term Empty) (ht : ∀ i, locJSupport Λ J (ts i) ⊆ S),
    (⟨S.card, locDeRelAtom Λ J S R ts ht⟩ : Σ n, Λ.BoundedFormulaω Empty n) ∈ Γ

/-- Support monotonicity: an argument's skeleton support is contained in the whole term's. -/
theorem locJSupport_subterm {α : Type} {n : ℕ} (f : Λ[[J]].Functions n)
    (ts : Fin n → Λ[[J]].Term α) (i : Fin n) :
    locJSupport Λ J (ts i) ⊆ locJSupport Λ J (.func f ts) := fun _ hx =>
  Finset.mem_union_left _ (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hx⟩)

/-- **Transitivity of `LocalEMEq`** (the congruence engine's first payoff): enlarge to the union of
all three supports, transport both hypotheses up to it via the enlargement *iff*, chain the
equalities in `M`, and descend back to the `(t,v)`-support. -/
theorem LocalEMContext.trans (ctx : LocalEMContext Λ J (M := M))
    {t u v : Λ[[J]].Term Empty}
    (h1 : LocalEMEq Λ J ctx.a t u) (h2 : LocalEMEq Λ J ctx.a u v) : LocalEMEq Λ J ctx.a t v := by
  set S := locJSupport Λ J t ∪ locJSupport Λ J u ∪ locJSupport Λ J v with hSdef
  have hsub_tu : locJSupport Λ J t ∪ locJSupport Λ J u ⊆ S := Finset.subset_union_left
  have hsub_uv : locJSupport Λ J u ∪ locJSupport Λ J v ⊆ S :=
    Finset.union_subset
      ((Finset.subset_union_right).trans Finset.subset_union_left) Finset.subset_union_right
  have hsub_tv : locJSupport Λ J t ∪ locJSupport Λ J v ⊆ S :=
    Finset.union_subset
      ((Finset.subset_union_left).trans Finset.subset_union_left) Finset.subset_union_right
  have iff_tu := eventually_locDeepInterp_superset_iff Λ J ctx.a ctx.hind
    (ctx.atom_mem _ t u Finset.subset_union_left Finset.subset_union_right) hsub_tu
  have iff_uv := eventually_locDeepInterp_superset_iff Λ J ctx.a ctx.hind
    (ctx.atom_mem _ u v Finset.subset_union_left Finset.subset_union_right) hsub_uv
  have iff_tv := eventually_locDeepInterp_superset_iff Λ J ctx.a ctx.hind
    (ctx.atom_mem _ t v Finset.subset_union_left Finset.subset_union_right) hsub_tv
  have hS_tu := (h1.and iff_tu).mono (fun _ p => p.2.mp p.1)
  have hS_uv := (h2.and iff_uv).mono (fun _ p => p.2.mp p.1)
  have hS_tv := (hS_tu.and hS_uv).mono (fun _ p => p.1.trans p.2)
  exact (iff_tv.and hS_tv).mono (fun _ p => p.1.mpr p.2)

/-- **Function congruence**: if the arguments are pairwise `LocalEMEq`, so are the function terms.
Enlarge every argument's deep equality up to the whole term's support, combine the finitely many
eventual equalities, and apply `locDeepInterp_func`. -/
theorem LocalEMContext.func_congr (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (f : Λ[[J]].Functions n) {ts ts' : Fin n → Λ[[J]].Term Empty}
    (h : ∀ i, LocalEMEq Λ J ctx.a (ts i) (ts' i)) :
    LocalEMEq Λ J ctx.a (.func f ts) (.func f ts') := by
  unfold LocalEMEq
  set S₀ := locJSupport Λ J (.func f ts) ∪ locJSupport Λ J (.func f ts') with hS₀
  have hi : ∀ i, ∀ᶠ d in Filter.atTop,
      locDeepInterp Λ J ctx.a d S₀ (ts i) = locDeepInterp Λ J ctx.a d S₀ (ts' i) := by
    intro i
    refine LocalEMEq_eventually_on_superset Λ J ctx.a ctx.hind
      (ctx.atom_mem _ (ts i) (ts' i) Finset.subset_union_left Finset.subset_union_right) (h i) ?_
    exact Finset.union_subset
      ((locJSupport_subterm Λ J f ts i).trans Finset.subset_union_left)
      ((locJSupport_subterm Λ J f ts' i).trans Finset.subset_union_right)
  refine (Filter.eventually_all.mpr hi).mono (fun d hd => ?_)
  rw [locDeepInterp_func, locDeepInterp_func]
  congr 1
  funext i
  exact hd i

/-- `LocalEMEq` is an equivalence relation on closed terms (refl/symm need no context; trans is
`LocalEMContext.trans`). -/
def LocalEMContext.setoid (ctx : LocalEMContext Λ J (M := M)) :
    Setoid (Λ[[J]].Term Empty) where
  r := LocalEMEq Λ J ctx.a
  iseqv := ⟨fun t => LocalEMEq.refl Λ J ctx.a t, fun h => LocalEMEq.symm Λ J ctx.a h,
    fun h1 h2 => LocalEMContext.trans (Λ := Λ) (J := J) ctx h1 h2⟩

/-- The **local EM term-model carrier** for a context: closed `Λ[[J]]`-terms modulo `LocalEMEq`. -/
def LocalEMContext.Carrier (ctx : LocalEMContext Λ J (M := M)) : Type :=
  Quotient ctx.setoid

/-- A closed term as an element of the carrier. -/
def LocalEMContext.mkClass (ctx : LocalEMContext Λ J (M := M)) (t : Λ[[J]].Term Empty) :
    ctx.Carrier :=
  Quotient.mk ctx.setoid t

/-- A common support covering all argument representatives — the support over which a relation's
deep
truth is read. -/
noncomputable def LocalEMContext.commonSupport (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (xs : Fin n → ctx.Carrier) : Finset J :=
  Finset.univ.biUnion fun i => locJSupport Λ J (Quotient.out (xs i))

/-- The **local EM term-model structure** on the carrier: function symbols act by term formation
`f([t̄]) := [func f t̄]` (skeleton constants are the arity-0 case), and a relation holds iff it
holds
in `M` on the deep interpretations for all sufficiently deep `d` (read over a common support of the
arguments). Well-definedness is proved separately via the enlargement-invariance congruence
engine. -/
@[reducible] noncomputable def LocalEMContext.structure (ctx : LocalEMContext Λ J (M := M)) :
    Λ[[J]].Structure ctx.Carrier where
  funMap {_} f xs := Quotient.mk ctx.setoid (Term.func f fun i => Quotient.out (xs i))
  RelMap {n} R xs :=
    ∀ᶠ d in Filter.atTop,
      letI : (constantsOn J).Structure M :=
        constantsOn.structure fun j => ctx.a (d + deepRank J (ctx.commonSupport (xs := xs)) j)
      @Structure.RelMap (Λ[[J]]) M _ n R
        fun i => locDeepInterp Λ J ctx.a d (ctx.commonSupport (xs := xs)) (Quotient.out (xs i))

/-- **Function interpretation computes on classes** (well-definedness): applying the interpreted
function symbol to a tuple of term-classes gives the class of the function term. Immediate from
`func_congr` and `Quotient.out_eq`. (The arity-0 case is `constMap_mkClass`.) -/
theorem LocalEMContext.funMap_mkClass (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (f : Λ[[J]].Functions n) (ts : Fin n → Λ[[J]].Term Empty) :
    @Structure.funMap (Λ[[J]]) ctx.Carrier ctx.structure n f
        (fun i => ctx.mkClass (t := ts i)) = ctx.mkClass (t := .func f ts) := by
  apply Quotient.sound
  apply ctx.func_congr
  exact fun i => Quotient.exact (Quotient.out_eq (ctx.mkClass (t := ts i)))

/-- The arity-0 case: a skeleton constant `c_j` (or any `Λ`-constant) interprets as the class of its
constant term. -/
theorem LocalEMContext.constMap_mkClass (ctx : LocalEMContext Λ J (M := M))
    (c : Λ[[J]].Functions 0) :
    @Structure.funMap (Λ[[J]]) ctx.Carrier ctx.structure 0 c Fin.elim0
      = ctx.mkClass (t := .func c Fin.elim0) := by
  apply Quotient.sound
  apply ctx.func_congr
  exact fun i => i.elim0

/-- **Relation congruence on terms** (helper): changing a finite tuple of argument terms by
`LocalEMEq`, all over a fixed covering support `T`, preserves the eventual deep truth of a relation.
Combines the per-term equality invariance over `T` with `Filter.eventually_all`. -/
theorem LocalEMContext.eventually_relMap_congr_terms (ctx : LocalEMContext Λ J (M := M)) {l : ℕ}
    (R : Λ.Relations l) {ts ts' : Fin l → Λ[[J]].Term Empty}
    (h : ∀ i, LocalEMEq Λ J ctx.a (ts i) (ts' i)) {T : Finset J}
    (hts : ∀ i, locJSupport Λ J (ts i) ⊆ T) (hts' : ∀ i, locJSupport Λ J (ts' i) ⊆ T) :
    (∀ᶠ d in Filter.atTop, Structure.RelMap R fun i => locDeepInterp Λ J ctx.a d T (ts i)) ↔
      (∀ᶠ d in Filter.atTop, Structure.RelMap R fun i => locDeepInterp Λ J ctx.a d T (ts' i)) := by
  have hcong : ∀ᶠ d in Filter.atTop, ∀ i,
      locDeepInterp Λ J ctx.a d T (ts i) = locDeepInterp Λ J ctx.a d T (ts' i) :=
    Filter.eventually_all.mpr fun i =>
      LocalEMEq_eventually_on_superset Λ J ctx.a ctx.hind
        (ctx.atom_mem _ (ts i) (ts' i) Finset.subset_union_left Finset.subset_union_right) (h i)
        (Finset.union_subset (hts i) (hts' i))
  exact Filter.eventually_congr (hcong.mono fun _ hd => Iff.of_eq (congrArg _ (funext hd)))

/-- **Relation interpretation computes on classes** (well-definedness): the interpreted relation
holds on a tuple of term-classes iff it holds in `M` on the deep interpretations for all
sufficiently
deep `d`, over *any* support `S` covering the arguments — independent of the representatives and of
the chosen support. The relation analogue of `funMap_mkClass`, via a bridge support `T = S ∪
Sout`. -/
theorem LocalEMContext.relMap_mkClass_iff (ctx : LocalEMContext Λ J (M := M)) {l : ℕ}
    (R : Λ.Relations l) (ts : Fin l → Λ[[J]].Term Empty)
    {S : Finset J} (hS : (Finset.univ.biUnion fun i => locJSupport Λ J (ts i)) ⊆ S) :
    @Structure.RelMap (Λ[[J]]) ctx.Carrier ctx.structure l (Sum.inl R)
        (fun i => ctx.mkClass (t := ts i)) ↔
      ∀ᶠ d in Filter.atTop, Structure.RelMap R fun i => locDeepInterp Λ J ctx.a d S (ts i) := by
  show (∀ᶠ d in Filter.atTop, Structure.RelMap R fun i =>
        locDeepInterp Λ J ctx.a d
          (Finset.univ.biUnion fun i => locJSupport Λ J (Quotient.out (ctx.mkClass (t := ts i))))
          (Quotient.out (ctx.mkClass (t := ts i)))) ↔ _
  set rep : Fin l → Λ[[J]].Term Empty :=
    fun i => Quotient.out (ctx.mkClass (t := ts i)) with hrep
  set Sout : Finset J := Finset.univ.biUnion fun i => locJSupport Λ J (rep i) with hSout
  set T : Finset J := S ∪ Sout with hT
  have hrep_eq : ∀ i, LocalEMEq Λ J ctx.a (rep i) (ts i) :=
    fun i => Quotient.exact (Quotient.out_eq (ctx.mkClass (t := ts i)))
  have hSout_T : Sout ⊆ T := Finset.subset_union_right
  have hS_T : S ⊆ T := Finset.subset_union_left
  have hrep_T : ∀ i, locJSupport Λ J (rep i) ⊆ T := fun i =>
    (Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (rep i)) (Finset.mem_univ i)).trans
      hSout_T
  have hts_S : ∀ i, locJSupport Λ J (ts i) ⊆ S := fun i =>
    (Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i)).trans hS
  have hts_T : ∀ i, locJSupport Λ J (ts i) ⊆ T := fun i => (hts_S i).trans hS_T
  -- (a) move the rep-side from Sout up to T
  have ha := Filter.eventually_congr
    (eventually_locRelMap_superset_iff Λ J ctx.a ctx.hind R (ts := rep)
      (ctx.rel_mem _ R rep fun i =>
        Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (rep i))
            (Finset.mem_univ i)) hSout_T)
  -- (b) swap reps for ts over T
  have hb := LocalEMContext.eventually_relMap_congr_terms (Λ := Λ) (J :=
      J) ctx R hrep_eq hrep_T hts_T
  -- (c) relate the ts-side over T and over S
  have hcT := Filter.eventually_congr
    (eventually_locRelMap_superset_iff Λ J ctx.a ctx.hind R (ts := ts)
      (ctx.rel_mem _ R ts fun i =>
        Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i))
      (hS.trans hS_T))
  have hcS := Filter.eventually_congr
    (eventually_locRelMap_superset_iff Λ J ctx.a ctx.hind R (ts := ts)
      (ctx.rel_mem _ R ts fun i =>
        Finset.subset_biUnion_of_mem (fun i => locJSupport Λ J (ts i)) (Finset.mem_univ i)) hS)
  exact ha.trans (hb.trans (hcT.symm.trans hcS))

/-- The **base `Λ`-structure** on the carrier: the reduct of the term-model `[[J]]`-structure along
the skeleton-constant inclusion (a base function/relation symbol acts as its `Sum.inl` image). -/
@[reducible] noncomputable def LocalEMContext.structureBase (ctx : LocalEMContext Λ J (M := M)) :
    Λ.Structure ctx.Carrier where
  funMap {n} f xs := @Structure.funMap (Λ[[J]]) ctx.Carrier ctx.structure n (Sum.inl f) xs
  RelMap {n} R xs := @Structure.RelMap (Λ[[J]]) ctx.Carrier ctx.structure n (Sum.inl R) xs

/-- **Map-language plumbing**: the skeleton-constant inclusion `Λ → Λ[[J]]` is an expansion of the
carrier's base structure to its term-model `[[J]]`-structure (definitional, as the `[[J]]`-structure
interprets `Sum.inl` symbols by the base reduct). Lets `realize_mapLanguage` transfer
realizations of
base-language formulas. -/
theorem LocalEMContext.lhomWithConstants_isExpansionOn (ctx : LocalEMContext Λ J (M := M)) :
    @LHom.IsExpansionOn Λ (Λ[[J]])
      (lhomWithConstants Λ J) ctx.Carrier ctx.structureBase ctx.structure := by
  let : Λ.Structure ctx.Carrier := ctx.structureBase
  let : (Λ[[J]]).Structure ctx.Carrier := ctx.structure
  exact ⟨fun _ _ => rfl, fun _ _ => rfl⟩

end Quotient

end FirstOrder.Language

end

end _Consolidated_012

-- Source: InfinitaryLogic.Methods.LocalEMTruth
section _Consolidated_013

/-!
# The local EM truth lemma, layer 1: truth kernel + Skolem-witness transport

This file assembles the pieces the restricted local truth lemma consumes, in two parts.

**The generic truth kernel** (`section TruthKernel`, over any `[Λ.Structure M]`): the eventual-deep-
truth predicate `LocalEMContext.eventualDeepTruth`, the carrier substitution bridge
`realize_term_mkClass`, the atom cases `eventualDeepTruth_equal_iff`/`_rel_iff`, the 0-1 decidedness
law `eventualDeepTruth_decided`, the `imp`/`falsum` connective cases
(`eventually_imp_iff_imp_eventually`,
`eventualDeepTruth_falsum_iff`, `eventualDeepTruth_imp_iff`), and the `all`-case class/snoc bridge
`mkClass_snoc`. Ported from `EMTermModel.lean:820–1115`. These are generic over `Λ` (they touch only
the generic quotient structure + realize bridges), so no `localColim`-specific plumbing is needed.

**The Skolem-witness transport** (`section WitnessTransport`, over `localColim s₀`): the restricted
truth lemma's `all` case (`∀ψ`) needs, in the source model, the Hilbert-choice witness of `¬ψ` as an
actual closed term of `(localColim s₀)[[J]]`, together with the semantic "witness universality" it
delivers. This part builds exactly that transport, mirroring the
`skWitnessTerm`/`deepInterp_skWitness`/`skWitness_universal` chain of `EMTermModel.lean` but over
the
**countable** local tower:

* `locSkWitnessTerm` — the colimit-level witness term for a stage-`k` universal `∀ψ ∈ Γlocal s₀ k`,
  built from the local Skolem symbol `skolemNeedSymbol h` (witnessing `∃ xₙ, ¬ψ`), included through
  `LlocalInclusion s₀ (k+1)` and then `lhomWithConstants`;
* `locJSupport_locSkWitnessTerm` — its head is an `L`-function symbol, not a `J`-constant, so its
  `J`-support is just the union of the arguments';
* `locDeepInterp_skWitness` — its deep interpretation is exactly the Hilbert-choice value for `¬ψ`
  on the deep interpretations of the arguments (the `localColimStructure`/`localStageStructure`/
  `localSkolemStructure` funMap coherence is fully definitional, so this is `rfl` after unfolding);
* `locSkWitness_universal` — the Skolem-axiom transport: if `ψ` holds at the deep tuple extended by
  the witness's deep value, then it holds at *every* `M`-element. Powered by
      `localSkolem_funMap_spec`
  (in `LocalSkolem.lean`) and the realization transport `realize_map_LlocalInclusion`.

This is the local analogue of `EMTermModel.lean:114–180`. It is a pure file (imports
`LocalEMContext`, not the Conditional-touching `LocalEMExtraction`) so the local context/truth stack
stays off the EM stack.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-! ## The generic truth kernel

The atom/connective rewrite API and the eventual-deep-truth decidedness fact, generic over any
`[Λ.Structure M]` (they only touch the generic quotient structure of `LocalEMContext.lean` plus the
`realize_locDeForm`/`locDeepInterp_onTerm_subst` bridges — no `localColim`-specific plumbing). The
`OmegaComplete` mixin, `TLReady`, and the staged induction are later layers. -/

section TruthKernel

variable (Λ : Language.{0, 0}) (J : Type) [LinearOrder J] {M : Type} [Λ.Structure M]

/-- **Eventual deep truth** of a base-language formula `φ` on a tuple of closed argument terms
over a
support `S`: `φ` holds in `M` on the deep interpretations of the terms, for all sufficiently deep
`d`.
The right-hand side of the restricted truth lemma. Local analogue of
`EMContext.eventualDeepTruth`. -/
def LocalEMContext.eventualDeepTruth (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (φ : Λ.BoundedFormulaω Empty n) (ts : Fin n → Λ[[J]].Term Empty) (S : Finset J) : Prop :=
  ∀ᶠ d in Filter.atTop, φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S (ts i)

/-- **Carrier-side term substitution**: realizing a term in the local EM term model under the
assignment `Sum.elim Empty.elim (mkClass ∘ ts)` gives the class of the substituted closed term. By
induction on the term, using `funMap_mkClass`. Local analogue of
`EMContext.realize_term_mkClass`. -/
theorem LocalEMContext.realize_term_mkClass (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (ts : Fin n → Λ[[J]].Term Empty)
    (t : Λ[[J]].Term (Empty ⊕ Fin n)) :
    @Term.realize (Λ[[J]]) ctx.Carrier ctx.structure (Empty ⊕ Fin n)
        (Sum.elim Empty.elim fun i => ctx.mkClass (t := ts i)) t
      = ctx.mkClass (t := t.subst (Sum.elim (fun e => e.elim) ts)) := by
  induction t with
  | var x => cases x with
    | inl e => exact e.elim
    | inr i => rfl
  | func f args ih =>
    have hargs : (fun j => @Term.realize (Λ[[J]]) ctx.Carrier ctx.structure _
          (Sum.elim Empty.elim fun i => ctx.mkClass (t := ts i)) (args j))
        = (fun j => ctx.mkClass (t := (args j).subst (Sum.elim (fun e => e.elim) ts))) := funext ih
    show @Structure.funMap (Λ[[J]]) ctx.Carrier ctx.structure _ f _ = _
    rw [hargs, ctx.funMap_mkClass]
    rfl

/-- **Truth lemma, equality-atom case**: realizing a base-language equality atom in the local EM
term
model on a tuple of term-classes is equivalent to its eventual deep truth. Carrier side via
`realize_term_mkClass`; quotient side via `Quotient.eq`; deep side via
`eventually_locDeepInterp_superset_iff` and `locDeepInterp_onTerm_subst`. -/
theorem LocalEMContext.eventualDeepTruth_equal_iff (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (t₁ t₂ : Λ.Term (Empty ⊕ Fin n))
    (ts : Fin n → Λ[[J]].Term Empty) {S : Finset J}
    (hS : locJSupport Λ J (((lhomWithConstants Λ J).onTerm t₁).subst
            (Sum.elim (fun e => e.elim) ts))
          ∪ locJSupport Λ J (((lhomWithConstants Λ J).onTerm t₂).subst
            (Sum.elim (fun e => e.elim) ts)) ⊆ S) :
    @BoundedFormulaω.Realize (Λ[[J]]) ctx.Carrier ctx.structure Empty n
        ((BoundedFormulaω.equal t₁ t₂).mapLanguage (lhomWithConstants Λ J))
        Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
      LocalEMContext.eventualDeepTruth (Λ := Λ) (J :=
          J) ctx (BoundedFormulaω.equal t₁ t₂) ts S := by
  have hcarrier : @BoundedFormulaω.Realize (Λ[[J]]) ctx.Carrier ctx.structure Empty n
        ((BoundedFormulaω.equal t₁ t₂).mapLanguage (lhomWithConstants Λ J))
        Empty.elim (fun i => ctx.mkClass (t := ts i))
      ↔ ctx.mkClass (t := ((lhomWithConstants Λ J).onTerm t₁).subst
            (Sum.elim (fun e => e.elim) ts))
        = ctx.mkClass (t := ((lhomWithConstants Λ J).onTerm t₂).subst
            (Sum.elim (fun e => e.elim) ts)) := by
    let : Λ[[J]].Structure ctx.Carrier := ctx.structure
    rw [show (BoundedFormulaω.equal t₁ t₂).mapLanguage (lhomWithConstants Λ J)
        = BoundedFormulaω.equal ((lhomWithConstants Λ J).onTerm t₁)
            ((lhomWithConstants Λ J).onTerm t₂) from rfl,
      BoundedFormulaω.realize_equal, LocalEMContext.realize_term_mkClass (Λ := Λ) (J := J) ctx ts,
      LocalEMContext.realize_term_mkClass (Λ := Λ) (J := J) ctx ts]
  have hcommon : LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx
        (BoundedFormulaω.equal t₁ t₂) ts S ↔
      (∀ᶠ d in Filter.atTop,
        locDeepInterp Λ J ctx.a d S (((lhomWithConstants Λ J).onTerm t₁).subst
            (Sum.elim (fun e => e.elim) ts))
          = locDeepInterp Λ J ctx.a d S (((lhomWithConstants Λ J).onTerm t₂).subst
            (Sum.elim (fun e => e.elim) ts))) := by
    refine Filter.eventually_congr (Filter.Eventually.of_forall fun d => ?_)
    rw [BoundedFormulaω.realize_equal, ← locDeepInterp_onTerm_subst, ← locDeepInterp_onTerm_subst]
  rw [hcarrier, hcommon]
  show Quotient.mk ctx.setoid _ = Quotient.mk ctx.setoid _ ↔ _
  rw [Quotient.eq]
  show LocalEMEq Λ J ctx.a _ _ ↔ _
  unfold LocalEMEq
  exact Filter.eventually_congr (eventually_locDeepInterp_superset_iff Λ J ctx.a ctx.hind
    (ctx.atom_mem _ _ _ Finset.subset_union_left Finset.subset_union_right) hS)

/-- **Truth lemma, relation-atom case**: realizing a base-language relation atom in the local EM
term
model on a tuple of term-classes is equivalent to its eventual deep truth. Carrier side via
`realize_term_mkClass`; then `relMap_mkClass_iff`; deep side via `locDeepInterp_onTerm_subst`. -/
theorem LocalEMContext.eventualDeepTruth_rel_iff (ctx : LocalEMContext Λ J (M := M)) {n l : ℕ}
    (R : Λ.Relations l) (args : Fin l → Λ.Term (Empty ⊕ Fin n))
    (ts : Fin n → Λ[[J]].Term Empty) {S : Finset J}
    (hS : (Finset.univ.biUnion fun i => locJSupport Λ J
            (((lhomWithConstants Λ J).onTerm (args i)).subst
              (Sum.elim (fun e => e.elim) ts))) ⊆ S) :
    @BoundedFormulaω.Realize (Λ[[J]]) ctx.Carrier ctx.structure Empty n
        ((BoundedFormulaω.rel R args).mapLanguage (lhomWithConstants Λ J))
        Empty.elim (fun i => ctx.mkClass (t := ts i)) ↔
      LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.rel R args) ts S := by
  have hcarrier : @BoundedFormulaω.Realize (Λ[[J]]) ctx.Carrier ctx.structure Empty n
        ((BoundedFormulaω.rel R args).mapLanguage (lhomWithConstants Λ J))
        Empty.elim (fun i => ctx.mkClass (t := ts i))
      ↔ @Structure.RelMap (Λ[[J]]) ctx.Carrier ctx.structure l (Sum.inl R)
          (fun i => ctx.mkClass (t := ((lhomWithConstants Λ J).onTerm (args i)).subst
            (Sum.elim (fun e => e.elim) ts))) := by
    let : Λ[[J]].Structure ctx.Carrier := ctx.structure
    rw [show (BoundedFormulaω.rel R args).mapLanguage (lhomWithConstants Λ J)
        = BoundedFormulaω.rel (Sum.inl R)
            (fun i => (lhomWithConstants Λ J).onTerm (args i)) from rfl]
    refine Iff.of_eq (congrArg
      (@Structure.RelMap (Λ[[J]]) ctx.Carrier ctx.structure l (Sum.inl R)) ?_)
    funext i
    exact LocalEMContext.realize_term_mkClass (Λ := Λ) (J := J) ctx ts _
  have hcommon : LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx
        (BoundedFormulaω.rel R args) ts S ↔
      (∀ᶠ d in Filter.atTop,
        Structure.RelMap R fun i => locDeepInterp Λ J ctx.a d S
          (((lhomWithConstants Λ J).onTerm (args i)).subst
            (Sum.elim (fun e => e.elim) ts))) := by
    refine Filter.eventually_congr (Filter.Eventually.of_forall fun d => ?_)
    rw [BoundedFormulaω.realize_rel]
    apply Iff.of_eq
    congr 1
    funext i
    exact (locDeepInterp_onTerm_subst Λ J ctx.a d S (args i) ts).symm
  rw [hcarrier, hcommon]
  exact LocalEMContext.relMap_mkClass_iff (Λ := Λ) (J := J) ctx R
    (fun i => ((lhomWithConstants Λ J).onTerm (args i)).subst
      (Sum.elim (fun e => e.elim) ts)) hS

/-- **0-1 law for eventual deep truth** (the unlock for the truth lemma's `imp`/connective
cases): if
the de-substituted formula `locDeForm S φ ts` lies in the tail-indiscernible family `Γ`, then `φ`'s
eventual deep truth is *decided*. The value is eventually constant because tail indiscernibility
makes
all sufficiently-deep consecutive tuples agree on the single arity-`S.card` formula. Local
analogue of
`EMContext.eventualDeepTruth_decided`. -/
theorem LocalEMContext.eventualDeepTruth_decided (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (φ : Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) (S : Finset J)
    (hsub : ∀ i, locJSupport Λ J (ts i) ⊆ S)
    (hmem : (⟨S.card, locDeForm Λ J S φ ts hsub⟩ :
        Σ n, Λ.BoundedFormulaω Empty n) ∈ ctx.Γ) :
    (∀ᶠ d in Filter.atTop, φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S (ts i)) ∨
      (∀ᶠ d in Filter.atTop, ¬ φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S
          (ts i)) := by
  obtain ⟨N, hN⟩ := ctx.hind hmem
  have hmono : ∀ d : ℕ, StrictMono (fun i : Fin S.card => d + (i : ℕ)) :=
    fun d _ _ hii' => Nat.add_lt_add_left hii' d
  by_cases hbase :
      (locDeForm Λ J S φ ts hsub).Realize Empty.elim (fun i : Fin S.card => ctx.a (N + (i : ℕ)))
  · refine Or.inl (Filter.eventually_atTop.mpr ⟨N, fun d hd => ?_⟩)
    rw [← realize_locDeForm Λ J ctx.a d S φ ts hsub]
    exact (hN (fun i => d + (i : ℕ)) (fun i => N + (i : ℕ)) (hmono d) (hmono N)
      (fun k => le_trans hd (Nat.le_add_right d k)) (fun k => Nat.le_add_right N k)).mpr hbase
  · refine Or.inr (Filter.eventually_atTop.mpr ⟨N, fun d hd hPd => hbase ?_⟩)
    rw [← realize_locDeForm Λ J ctx.a d S φ ts hsub] at hPd
    exact (hN (fun i => N + (i : ℕ)) (fun i => d + (i : ℕ)) (hmono N) (hmono d)
      (fun k => Nat.le_add_right N k) (fun k => le_trans hd (Nat.le_add_right d k))).mpr hPd

/-- An eventual implication splits as an implication of eventuals exactly when the antecedent's
eventual truth is *decided*. The Filter fact behind the truth lemma's `imp` case — only the
antecedent's decidedness is needed. -/
theorem eventually_imp_iff_imp_eventually {α : Type*} {f : Filter α} {P Q : α → Prop}
    (hP : (∀ᶠ x in f, P x) ∨ (∀ᶠ x in f, ¬ P x)) :
    (∀ᶠ x in f, P x → Q x) ↔ ((∀ᶠ x in f, P x) → (∀ᶠ x in f, Q x)) := by
  constructor
  · intro h hP'
    exact (h.and hP').mono fun _ p => p.1 p.2
  · intro h
    rcases hP with hP | hP
    · exact (h hP).mono fun _ hQ _ => hQ
    · exact hP.mono fun _ hnp hp => absurd hp hnp

/-- **Truth lemma, falsum case** (eventual-deep-truth side): `falsum` has no eventual deep truth.
Immediate from `Filter.eventually_const` (`atTop` on `ℕ` is `NeBot`). -/
theorem LocalEMContext.eventualDeepTruth_falsum_iff (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (ts : Fin n → Λ[[J]].Term Empty) (S : Finset J) :
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (BoundedFormulaω.falsum) ts S ↔
        False := by
  simp only [LocalEMContext.eventualDeepTruth, BoundedFormulaω.realize_falsum]
  exact Filter.eventually_const

/-- **Truth lemma, imp case** (eventual-deep-truth side): the eventual deep truth of `φ ⟹ ψ` is the
implication of their eventual deep truths, *provided* `φ`'s eventual deep truth is decided
(supplied by
`eventualDeepTruth_decided`). Local analogue of `EMContext.eventualDeepTruth_imp_iff`. -/
theorem LocalEMContext.eventualDeepTruth_imp_iff (ctx : LocalEMContext Λ J (M := M)) {n : ℕ}
    (φ ψ : Λ.BoundedFormulaω Empty n)
    (ts : Fin n → Λ[[J]].Term Empty) (S : Finset J)
    (hdec :
      (∀ᶠ d in Filter.atTop, φ.Realize Empty.elim fun i => locDeepInterp Λ J ctx.a d S (ts i)) ∨
        (∀ᶠ d in Filter.atTop, ¬ φ.Realize Empty.elim
          fun i => locDeepInterp Λ J ctx.a d S (ts i))) :
    LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx (φ.imp ψ) ts S ↔
      (LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx φ ts S →
        LocalEMContext.eventualDeepTruth (Λ := Λ) (J := J) ctx ψ ts S) := by
  simp only [LocalEMContext.eventualDeepTruth, BoundedFormulaω.realize_imp]
  exact eventually_imp_iff_imp_eventually hdec

/-- Forming classes commutes with `Fin.snoc`: the carrier tuple obtained by snocing `mkClass u` onto
`mkClass ∘ ts` is `mkClass ∘ (Fin.snoc ts u)`. The bridge between the carrier-side `∀x` (over
term-classes) and the term-side `Fin.snoc ts u` in the `all` case. Local analogue of
`EMContext.mkClass_snoc`. -/
theorem LocalEMContext.mkClass_snoc (ctx : LocalEMContext Λ J (M := M)) {m : ℕ}
    (ts : Fin m → Λ[[J]].Term Empty) (u : Λ[[J]].Term Empty) :
    Fin.snoc (fun i => ctx.mkClass (t := ts i)) (ctx.mkClass (t := u))
      = fun i => ctx.mkClass
          (t := (Fin.snoc ts u : Fin (m + 1) → Λ[[J]].Term Empty) i) := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp only [Fin.snoc_last]
  · simp only [Fin.snoc_castSucc]

end TruthKernel

/-! ## Local Skolem-witness transport (over `localColim s₀`) -/

section WitnessTransport

variable (s₀ : LocalStage) (J : Type) [LinearOrder J]

/-- The **colimit-level local Skolem-witness term** for a stage-`k` universal `∀ψ ∈ Γlocal s₀ k`:
the local Skolem symbol `skolemNeedSymbol h` (witnessing `∃ xₙ, ¬ψ`),
in the `localSkolem` summand of
`Llocal s₀ (k+1)`, included through `LlocalInclusion s₀ (k+1)` and then `lhomWithConstants`, applied
to the closed argument terms `ts`. Local analogue of `skWitnessTerm`. -/
def locSkWitnessTerm {k n : ℕ} {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) : (localColim s₀)[[J]].Term Empty :=
  Term.func ((lhomWithConstants (localColim s₀) J).onFunction
    ((LlocalInclusion s₀ (k + 1)).onFunction
      (Sum.inr (skolemNeedSymbol h) : (Llocal s₀ (k + 1)).Functions n))) ts

/-- The witness term mentions only the `J`-constants of its arguments (its head is an
`L`-function symbol, not a skeleton constant), so its support is covered whenever the arguments' is.
Local analogue of `jSupport_skWitnessTerm`. -/
theorem locJSupport_locSkWitnessTerm {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) :
    locJSupport (localColim s₀) J (locSkWitnessTerm s₀ J h ts)
      = Finset.univ.biUnion fun i => locJSupport (localColim s₀) J (ts i) := by
  have hjc : locJConstOf (localColim s₀) J ((lhomWithConstants (localColim s₀) J).onFunction
      ((LlocalInclusion s₀ (k + 1)).onFunction (Sum.inr (skolemNeedSymbol h)))) = ∅ := by
    cases n <;> rfl
  rw [locSkWitnessTerm,
    show locJSupport (localColim s₀) J
        (Term.func ((lhomWithConstants (localColim s₀) J).onFunction
          ((LlocalInclusion s₀ (k + 1)).onFunction (Sum.inr (skolemNeedSymbol h)))) ts)
      = (Finset.univ.biUnion fun i => locJSupport (localColim s₀) J (ts i))
        ∪ locJConstOf (localColim s₀) J ((lhomWithConstants (localColim s₀) J).onFunction
            ((LlocalInclusion s₀ (k + 1)).onFunction (Sum.inr (skolemNeedSymbol h)))) from rfl,
    hjc, Finset.union_empty]

section Semantic

variable {M : Type} [s₀.Lang.Structure M] [Nonempty M] (a : ℕ → M)

/-- **Deep value of the local Skolem-witness term**: it is exactly the Hilbert-choice value for `¬ψ`
on the deep interpretations of the arguments (read in the source model's stage-`k` structure). The
`localColimStructure`/`localStageStructure`/`localSkolemStructure` funMap coherence is fully
definitional, so this is `rfl` after the term/funMap unfolding. Local analogue of
`deepInterp_skWitness`. -/
theorem locDeepInterp_skWitness (d : ℕ) (S : Finset J) {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) :
    letI : (Llocal s₀ k).Structure M := localStageStructure s₀ k
    letI : (localColim s₀).Structure M := localColimStructure s₀
    locDeepInterp (localColim s₀) J a d S (locSkWitnessTerm s₀ J h ts)
      = Classical.epsilon (fun b => ψ.not.Realize (Empty.elim : Empty → M)
          (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i)) b)) := by
  let : (Llocal s₀ k).Structure M := localStageStructure s₀ k
  let : (localColim s₀).Structure M := localColimStructure s₀
  rw [locSkWitnessTerm, locDeepInterp_func]; rfl

/-- **Local Skolem-witness universality** (the contrapositive Skolem axiom, transported to the deep
tuple): if the body `ψ` holds at the deep interpretation of its Skolem-witness term (for `¬ψ`), then
it holds at *every* `M`-element. The Skolem input consumed inline by the `all` case of the local
truth lemma. Local analogue of `skWitness_universal`. -/
theorem locSkWitness_universal (d : ℕ) (S : Finset J) {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M)
        (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i))
          (locDeepInterp (localColim s₀) J a d S (locSkWitnessTerm s₀ J h ts))) →
      ∀ x : M, (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M)
          (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i)) x) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  let : (Llocal s₀ k).Structure M := localStageStructure s₀ k
  simp only [realize_map_LlocalInclusion]
  intro hψw x
  by_contra hcon
  have hex : ∃ b, (ψ.not).Realize (Empty.elim : Empty → M)
      (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i)) b) :=
    ⟨x, by rw [BoundedFormulaω.realize_not]; exact hcon⟩
  have hspec : (ψ.not).Realize (Empty.elim : Empty → M)
      (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i))
        (Structure.funMap (L := localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k)))
          (skolemNeedSymbol h) (fun i => locDeepInterp (localColim s₀) J a d S (ts i)))) :=
    localSkolem_funMap_spec (skolemNeedSymbol h) _ hex
  rw [show Structure.funMap (L := localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k)))
        (skolemNeedSymbol h) (fun i => locDeepInterp (localColim s₀) J a d S (ts i))
      = locDeepInterp (localColim s₀) J a d S (locSkWitnessTerm s₀ J h ts) from
      (locDeepInterp_skWitness s₀ J a d S h ts).symm,
    BoundedFormulaω.realize_not] at hspec
  exact hspec hψw

end Semantic

end WitnessTransport

end FirstOrder.Language

end

end _Consolidated_013

-- Source: InfinitaryLogic.Methods.LocalSkolemUniversal
section _Consolidated_014

/-!
# The local Skolem-universality mixin

The `all` case of the local EM truth lemma (`LocalEMContext.truthLemmaStage`) consumes ONE special
property of the canonical source structure: every staged local-Skolem symbol has the universal
witness property (body true at the Skolem value ⟹ body true everywhere). Today that property is
discharged inline from `localColimStructure`'s Hilbert-choice interpretations — which pins the
truth lemma's source to the canonical structure. The schema route needs the same truth lemma over
`schemaTermStructure`, which is NOT definitionally canonical.

This file isolates the property as the assignment-level mixin `LocalSkolemUniversalForColim` —
independent of `J` and of terms, quantifying over a raw value tuple `xs` — and proves:

* `localSkolemUniversalForColim_canonical`: the canonical `localColimStructure` satisfies it
  (the current inline argument, via `localSkolem_funMap_spec`);
* `locSkWitness_universal_of_mixin`: the deep-term transport `locSkWitness_universal` consumed by
  the truth lemma's `all` case follows from the mixin alone — term evaluation supplies `xs`.

The follow-up refactor threads the mixin through `truthLemmaStage` (keeping the current theorems
as wrappers supplying the canonical proof) and discharges it for `schemaTermStructure` from the
restricted schema truth lemma.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-- **The Skolem-universality mixin**: in a given `localColim` structure, every staged
local-Skolem symbol (keyed by a family universal `∀ψ ∈ Γlocal s₀ k`) has the universal witness
property at every value assignment: if the body holds at the symbol's value on `xs`, it holds at
every element. Independent of `J` and of terms — the truth lemma supplies `xs` by term
evaluation. -/
structure LocalSkolemUniversalForColim (s₀ : LocalStage) {M : Type}
    [(localColim s₀).Structure M] : Prop where
  universal : ∀ {k n : ℕ} {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
      (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
      (xs : Fin n → M),
    (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M)
        (Fin.snoc xs
          (Structure.funMap
            ((LlocalInclusion s₀ (k + 1)).onFunction
              (Sum.inr (skolemNeedSymbol h) : (Llocal s₀ (k + 1)).Functions n)) xs)) →
      ∀ x : M,
        (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M) (Fin.snoc xs x)

/-- **The canonical structure satisfies the mixin**: `localColimStructure`'s Skolem symbols are
Hilbert-choice values, so `localSkolem_funMap_spec` supplies the universal property — the exact
inline argument of the current truth lemma, factored out. -/
theorem localSkolemUniversalForColim_canonical (s₀ : LocalStage) {M : Type}
    [s₀.Lang.Structure M] [Nonempty M] :
    letI : (localColim s₀).Structure M := localColimStructure s₀
    LocalSkolemUniversalForColim s₀ (M := M) := by
  let : (localColim s₀).Structure M := localColimStructure s₀
  refine ⟨?_⟩
  intro k n ψ h xs
  let : (Llocal s₀ k).Structure M := localStageStructure s₀ k
  simp only [realize_map_LlocalInclusion]
  intro hψw x
  by_contra hcon
  have hex : ∃ b, (ψ.not).Realize (Empty.elim : Empty → M) (Fin.snoc xs b) :=
    ⟨x, by rw [BoundedFormulaω.realize_not]; exact hcon⟩
  have hspec : (ψ.not).Realize (Empty.elim : Empty → M)
      (Fin.snoc xs
        (Structure.funMap (L := localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k)))
          (skolemNeedSymbol h) xs)) :=
    localSkolem_funMap_spec (skolemNeedSymbol h) xs hex
  have hwval : Structure.funMap
        ((LlocalInclusion s₀ (k + 1)).onFunction
          (Sum.inr (skolemNeedSymbol h) : (Llocal s₀ (k + 1)).Functions n)) xs
      = Structure.funMap (L := localSkolem (Llocal s₀ k) (skolemNeed (Γlocal s₀ k)))
          (skolemNeedSymbol h) xs := rfl
  rw [hwval] at hψw
  rw [BoundedFormulaω.realize_not] at hspec
  exact hspec hψw

/-- **Deep-term transport from the mixin**: the exact Skolem input the truth lemma's `all` case
consumes (`locSkWitness_universal`), derived from the mixin alone — the deep interpretations of
the argument terms supply the value assignment, and the witness term's value is the symbol's
value on them by `locDeepInterp_func`. -/
theorem locSkWitness_universal_of_mixin (s₀ : LocalStage) (J : Type) [LinearOrder J]
    {M : Type} [(localColim s₀).Structure M]
    (hsk : LocalSkolemUniversalForColim s₀ (M := M))
    (a : ℕ → M) (d : ℕ) (S : Finset J) {k n : ℕ}
    {ψ : (Llocal s₀ k).BoundedFormulaω Empty (n + 1)}
    (h : (⟨n, .all ψ⟩ : Σ n, (Llocal s₀ k).BoundedFormulaω Empty n) ∈ Γlocal s₀ k)
    (ts : Fin n → (localColim s₀)[[J]].Term Empty) :
    (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M)
        (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i))
          (locDeepInterp (localColim s₀) J a d S (locSkWitnessTerm s₀ J h ts))) →
      ∀ x : M,
        (ψ.mapLanguage (LlocalInclusion s₀ k)).Realize (Empty.elim : Empty → M)
          (Fin.snoc (fun i => locDeepInterp (localColim s₀) J a d S (ts i)) x) := by
  intro hw
  have hwval : locDeepInterp (localColim s₀) J a d S (locSkWitnessTerm s₀ J h ts)
      = Structure.funMap
          ((LlocalInclusion s₀ (k + 1)).onFunction
            (Sum.inr (skolemNeedSymbol h) : (Llocal s₀ (k + 1)).Functions n))
          (fun i => locDeepInterp (localColim s₀) J a d S (ts i)) := by
    rw [locSkWitnessTerm, locDeepInterp_func]
    rfl
  apply hsk.universal h (fun i => locDeepInterp (localColim s₀) J a d S (ts i))
  simpa only [hwval] using hw

end FirstOrder.Language

end

end _Consolidated_014
