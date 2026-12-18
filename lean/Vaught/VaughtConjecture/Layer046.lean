/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer035
public import VaughtConjecture.Layer043

/-!
# `VaughtConjecture.Layer046`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.EmptySeedBoundary
section _Consolidated_001

/-! # The empty-seed boundary (#57 — the rank-zero branch of the terminal boundary)

Companion to `Knight/TraceBoundary.lean` (kept stable as merged by PR #198): the RANK-ZERO
branch of the terminal trace/menu boundary.

## Scope correction (2026-08-26)

PR #199 supplies, for every countable block-zero source model, the disjunction
`RankZeroStoppedReceipt R ∨ Nonempty (StoppedReceipt R)` — but `TraceBoundary`'s
`exists_seed_iso_of_menuIntersection` consumes two POSITIVE `StoppedReceipt`s, so its
"menu intersection is the only missing hypothesis" record covers the positive branch only.
This module closes the gap: on the rank-zero branch NO receipt data are needed to seed the
pairing —

* `exists_eval_empty`: every block-zero model evaluates the empty tuple (`hR.covering`
  pulled back along the empty embedding);
* `exists_empty_pairedSeed`: any TWO countable block-zero source models admit the EMPTY
  `PairedCover` seed — the empty common chart.  `S α 0` is a subsingleton
  (`subsingleton_zero`), so the two empty labels agree and the `red_eq` matching field is
  definitional; no run level, no cutoff, no `RankZeroCode` payload enters;
* `exists_empty_seed_iso_of_menuIntersection` — **the rank-zero boundary record**: from the
  empty seed, two-sided `MenuIntersectionSupply` is the ONLY hypothesis missing for
  `Nonempty (R₁.Iso R₂)`.  The proof consumes the SAME conditional bridge as the positive
  record (`menuIntersection_iff_jointSupply` + `nonempty_iso_of_jointTraceSupply`, with the
  sources as their own witnesses through `Realization.reduct_refl`): no new Karp machinery,
  no separate back-and-forth, no rank-zero classifier.

## The completed boundary story

Together, `TraceBoundary.exists_seed_iso_of_menuIntersection` (positive receipts, the
code-matched seed) and this module's `exists_empty_seed_iso_of_menuIntersection` (the empty
seed, receipt-free) cover BOTH branches of #199's disjunction: for ANY two countable
block-zero source models there is a paired seed for which two-sided menu intersection is
the only missing hypothesis for isomorphism.  This module therefore covers the RANK-ZERO
CONDITIONAL KARP INTERFACE — it does not complete rank-zero classification.  The empty
seed is ONE sufficient receipt-free rank-zero route: the eventual producer/selector
theorem for `MenuIntersectionSupply` — the open residual, whatever genuinely new input
reopens it (see the terminal ruling in `Knight/TraceBoundary.lean`) — may supply the
two-sided intersection from this empty seed or from another construction-selected seed
covering the rank-zero branch; rank zero adds no other obligation.

Staleness note (#179): the pre-#181 `RankZeroWitness` (¬STP-based, `origin/e7/rankzero-class`)
is a stale witness basis — post-#181 a certified block-zero stop may have `SourceTopProduction`
(`RankZeroStoppedReceipt.ofNoProlongation` vs the demoted `ofNotSourceTopProduction`) — and
cannot be treated as the completed rank-zero branch; this module is its replacement.

**Mainline placement**: like `Knight/PairedTrace.lean` and `Knight/TraceBoundary.lean`,
deliberately NOT root-exported (construction-facing); mainline, fully compiled, covered by
the build and the axiom audit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M M₁ M₂ : Type w}

/-- **Every block-zero model evaluates the empty tuple**: covering at the empty embedding
produces some evaluated extension, and exact consistency pulls its label back along the
empty face — no receipt data are involved. -/
theorem exists_eval_empty {R : KnightRealization (blockStage 0) M} (hR : R.IsModel) :
    ∃ p₀ : S (blockStage 0).1 0,
      R.eval (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) = some p₀ := by
  obtain ⟨k, s, -, hsome⟩ := hR.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hsome
  let f : Fin 0 ↪ Fin (0 + k) := Function.Embedding.ofIsEmpty
  have hcons := hR.consistent s Q f hQ
  have hsome' : (knightTower.pull f Q).isSome := by
    change (typeMap f Q).isSome
    apply (typeMap_isSome_iff f Q).mpr
    have h0 : Finset.univ.image f = (∅ : Finset (Fin (0 + k))) := by
      simp [Finset.univ_eq_empty]
    rw [h0]
    exact Q.scheme.scheme.isPlan.empty_mem
  obtain ⟨p₀, hp₀⟩ := Option.isSome_iff_exists.mp hsome'
  have hft : f.trans s = (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) :=
    Function.Embedding.ext fun i => i.elim0
  exact ⟨p₀, by rw [← hft, hcons, hp₀]; rfl⟩

/-- **The empty paired seed**: any two block-zero source models — as their own witnesses,
at the identity stage links — admit the empty `PairedCover`.  The two empty labels agree
because `S α 0` is a subsingleton, so the `red_eq` matching field is definitional; no
receipt, code, or `RankZeroCode` payload enters. -/
theorem exists_empty_pairedSeed {R₁ : KnightRealization (blockStage 0) M₁}
    {R₂ : KnightRealization (blockStage 0) M₂} (hR₁ : R₁.IsModel) (hR₂ : R₂.IsModel) :
    ∃ s : PairedCover (le_refl (blockStage 0)) (le_refl (blockStage 0)) R₁ R₂,
      s.arity = 0 := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty hR₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty hR₂
  have hp : p₁ = p₂ := Subsingleton.elim _ _
  subst p₂
  exact ⟨⟨0, Function.Embedding.ofIsEmpty, Function.Embedding.ofIsEmpty,
    p₁, p₁, hp₁, hp₂, rfl⟩, rfl⟩

/-- **THE RANK-ZERO BOUNDARY RECORD** (the empty-seed analogue of
`exists_seed_iso_of_menuIntersection`), a CONDITIONAL theorem: any two countable
block-zero source models admit the EMPTY paired seed, for which the two-sided
menu-intersection property is the ONLY hypothesis missing for isomorphism of the sources.
Together with the positive-receipt record this covers BOTH branches of #199's
`RankZeroStoppedReceipt ∨ Nonempty StoppedReceipt` disjunction — see the module
docstring.  Same conditional bridge, no new machinery; `MenuIntersectionSupply` itself
remains the open residual. -/
theorem exists_empty_seed_iso_of_menuIntersection [Countable M₁] [Countable M₂]
    {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}
    (hR₁ : R₁.IsModel) (hR₂ : R₂.IsModel) :
    ∃ s : PairedCover (le_refl (blockStage 0)) (le_refl (blockStage 0)) R₁ R₂,
      s.arity = 0 ∧
      (MenuIntersectionSupply R₁ R₂ s → MenuIntersectionSupply R₂ R₁ s.swap →
        Nonempty (R₁.Iso R₂)) := by
  obtain ⟨s, hs⟩ := exists_empty_pairedSeed hR₁ hR₂
  refine ⟨s, hs, fun hf hb => ?_⟩
  exact nonempty_iso_of_jointTraceSupply hR₁ hR₂
    (Realization.reduct_refl R₁) (Realization.reduct_refl R₂) s
    ((menuIntersection_iff_jointSupply (Realization.reduct_refl R₁)
      (Realization.reduct_refl R₂) s).mp hf)
    ((menuIntersection_iff_jointSupply (Realization.reduct_refl R₂)
      (Realization.reduct_refl R₁) s.swap).mp hb)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FairPairedChain
section _Consolidated_002

/-! # The fair paired chain: the single-chain classification consumer

**The consumer kernel of the fair-chain reduction** (review-directed graduation,
2026-08-29): the universal joint supply (`JointTraceSupply`: every traced node and every
scheduled point extends) is replaced, on the consumer side, by ONE monotone chain of
actual paired whole occurrences covering both carriers — and such a chain already yields
the isomorphism of the sources.

* `FairPairedChain` — one ω-sequence of paired covers from the seed, consecutive paired
  steps, eventually covering both carriers; `FairPairedChain.emb` is the composite step
  embedding with tuple-stability (`emb_tuple₁`/`emb_tuple₂`).
* `nonempty_iso_of_fairPairedChain` — the chain yields the source isomorphism from exact
  parent consistency of the two witnesses and the reduct links alone: no modelhood, no
  supply, no menu intersection.  Forth/back are pure bookkeeping — the prescribed point
  is covered by some chain node, and the composite embedding projects any family member
  into a common later node; back is forth of the mirrored chain.
* `fairPairedChain_of_jointTraceSupply` — the adapter preserving the old route: the
  two-sided joint supply constructs a fair paired chain (alternating absorption along one
  surjective enumeration of `M₁ ⊕ M₂`).  Hence the chain hypothesis is FORMALLY WEAKER
  (lower quantifier surface) than the universal boundary: every consumer of
  `nonempty_iso_of_jointTraceSupply` is served through the chain.  (Reverse
  non-implication is NOT proved; "strictly weaker" is deliberately not claimed.)
* `exists_seed_iso_of_fairPairedChain` — the revised equal-code boundary: equal complete
  receipt codes provide a paired seed for which ONE fair paired chain is the sole open
  hypothesis for isomorphism of the sources.  (The RANK-ZERO branch needs no receipt
  data: `exists_empty_pairedSeed` in `Knight/EmptySeedBoundary.lean` (#200) supplies the
  empty paired seed, and `nonempty_iso_of_fairPairedChain` is seed-generic, so the chain
  consumer covers that branch unchanged.)

The open producer theorem on this route: **same-code receipt sources admit one
producer-selected fair paired chain** — a single ω-sequence of jointly chosen paired
events, not universal extension from every abstract paired node (the latter is equivalent
to `MenuIntersectionSupply`, `menuIntersection_iff_jointSupply`).  The terminal ruling in
`Knight/TraceBoundary.lean` is amended accordingly: menu intersection stays the exact
residual of the universal trace-family route, and is no longer the weakest known
classification hypothesis.

No producer machinery graduates with this module (the #57/producer stacks are untouched);
like the trace vocabulary it consumes, this module is deliberately not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- **The fair paired chain**: one ω-sequence of paired covers, consecutive paired steps,
starting at the seed and eventually covering BOTH carriers.  Formally weaker than
`JointTraceSupply` (lower quantifier surface): nothing is demanded of unreached nodes or
unscheduled extensions. -/
structure FairPairedChain (s : PairedCover hβ₁ hβ₂ W₁ W₂) where
  /-- The chain of paired covers. -/
  node : ℕ → PairedCover hβ₁ hβ₂ W₁ W₂
  /-- The chain starts at the seed. -/
  node_zero : node 0 = s
  /-- Consecutive nodes are joined by paired steps (shared embeddings). -/
  step : ∀ k, PairedStep (node k) (node (k + 1))
  /-- Every left carrier point is eventually covered. -/
  covers_left : ∀ x : M₁, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₁ i = x
  /-- Every right carrier point is eventually covered. -/
  covers_right : ∀ y : M₂, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₂ i = y

namespace FairPairedChain

variable {s : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The composite step embedding of the chain. -/
noncomputable def emb (c : FairPairedChain s) {j k : ℕ} (h : j ≤ k) :
    Fin (c.node j).arity ↪ Fin (c.node k).arity :=
  Nat.leRecOn h (fun {i} e => e.trans (c.step i).emb) (Function.Embedding.refl _)

theorem emb_self (c : FairPairedChain s) {j : ℕ} (h : j ≤ j) :
    c.emb h = Function.Embedding.refl _ :=
  Nat.leRecOn_self _

theorem emb_succ (c : FairPairedChain s) {j k : ℕ} (h1 : j ≤ k) (h2 : j ≤ k + 1) :
    c.emb h2 = (c.emb h1).trans (c.step k).emb :=
  Nat.leRecOn_succ h1 _

/-- Left tuples are stable along the composite embedding. -/
theorem emb_tuple₁ (c : FairPairedChain s) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₁ (c.emb h i) = (c.node j).tuple₁ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [emb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.emb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.step k).trans₁ (c.emb hk i)).trans (ih i)

/-- Right tuples are stable along the composite embedding. -/
theorem emb_tuple₂ (c : FairPairedChain s) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₂ (c.emb h i) = (c.node j).tuple₂ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [emb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.emb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.step k).trans₂ (c.emb hk i)).trans (ih i)

/-- The mirrored chain: back is symmetry. -/
def swap (c : FairPairedChain s) : FairPairedChain s.swap where
  node k := (c.node k).swap
  node_zero := by rw [c.node_zero]
  step k := (c.step k).swap
  covers_left := c.covers_right
  covers_right := c.covers_left

/-- **The chain-generated chart family** — the σ-projections of chain nodes: the
membership shape the Karp bridge consumes. -/
def family (c : FairPairedChain s) : Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ (k : ℕ) (σ : Fin x.1 → Fin (c.node k).arity),
    (c.node k).tuple₁ ∘ σ = x.2.1 ∧ (c.node k).tuple₂ ∘ σ = x.2.2}

theorem family_empty_mem (c : FairPairedChain s) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨0, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every family member carries a common projected chart of the sources. -/
theorem family_commonChart (c : FairPairedChain s)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    ∀ x ∈ c.family, HasCommonChart R₁ R₂ x.2.1 x.2.2 := by
  rintro x ⟨k, σ, hσ₁, hσ₂⟩
  exact ⟨(c.node k).arity, (c.node k).tuple₁, (c.node k).tuple₂, σ, (c.node k).sourceType,
    (c.node k).source_eval₁ hred₁, (c.node k).source_eval₂ hred₂, hσ₁, hσ₂⟩

theorem family_swap_mem {c : FairPairedChain s}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} (hx : x ∈ c.family) :
    (⟨x.1, x.2.2, x.2.1⟩ : Σ n : ℕ, (Fin n → M₂) × (Fin n → M₁)) ∈ c.swap.family := by
  obtain ⟨k, σ, hσ₁, hσ₂⟩ := hx
  exact ⟨k, σ, hσ₂, hσ₁⟩

/-- **Forth is pure bookkeeping** — no supply, no modelhood: the prescribed left point is
covered by some chain node; the composite embedding carries the current projection and
the covering index into a common later node. -/
theorem family_forth (c : FairPairedChain s) :
    ∀ x ∈ c.family, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ m
  obtain ⟨k', i, hi⟩ := c.covers_left m
  refine ⟨(c.node (max k k')).tuple₂ (c.emb (le_max_right k k') i), max k k',
    Fin.snoc (fun j => c.emb (le_max_left k k') (σ j)) (c.emb (le_max_right k k') i),
    funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.emb_tuple₁ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.emb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.emb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

/-- Back is forth of the mirrored chain. -/
theorem family_back (c : FairPairedChain s) :
    ∀ x ∈ c.family, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  intro x hx n'
  obtain ⟨m, hm⟩ := c.swap.family_forth _ (family_swap_mem hx) n'
  exact ⟨m, family_swap_mem hm⟩

end FairPairedChain

/-- **The single-chain consumer**: one fair paired chain from the seed yields the
isomorphism of the sources — no supply, no modelhood, no menu intersection; exact parent
consistency of the witnesses and the reduct links suffice. -/
theorem nonempty_iso_of_fairPairedChain [Countable M₁] [Countable M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (c : FairPairedChain s) :
    Nonempty (R₁.Iso R₂) := by
  have hR₁c : R₁.IsExactParentConsistent := hred₁ ▸ hW₁c.reduct hβ₁
  have hR₂c : R₂.IsExactParentConsistent := hred₂ ▸ hW₂c.reduct hβ₂
  exact nonempty_iso_of_commonCharts hR₁c hR₂c c.family (c.family_empty_mem)
    (c.family_commonChart hred₁ hred₂) c.family_forth c.family_back

/-! ### Certification: the chain hypothesis strictly weakens the current boundary -/

open Classical in
/-- **The adapter from the universal boundary**: the two-sided joint supply constructs a
fair paired chain — alternate absorption along one surjective enumeration of `M₁ ⊕ M₂`,
rebuilding the trace step by step.  Hence the chain hypothesis is formally weaker (lower
quantifier surface): every consumer of the universal boundary is served through the
chain, and the open producer theorem shrinks to: same-code sources admit ONE
producer-selected fair paired chain. -/
theorem fairPairedChain_of_jointTraceSupply [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hf : JointTraceSupply s) (hb : JointTraceSupply s.swap) :
    Nonempty (FairPairedChain s) := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  -- one absorption step, left or right, rebuilding the trace
  have absorb : ∀ (nd : PairedCover hβ₁ hβ₂ W₁ W₂), PairedTrace s nd → ∀ z : M₁ ⊕ M₂,
      ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
        Nonempty (PairedTrace s nd') ∧
        (∀ x : M₁, z = Sum.inl x → ∃ i, nd'.tuple₁ i = x) ∧
        (∀ y : M₂, z = Sum.inr y → ∃ i, nd'.tuple₂ i = y) := by
    intro nd tr z
    match z with
    | Sum.inl x =>
      obtain ⟨nd', st, hi, -⟩ := pairedTrace_absorb_of_jointSupply hW₁c hW₂c hf tr x
      refine ⟨nd', st, ⟨tr.step st⟩, ?_, ?_⟩
      · intro x' hx'
        obtain rfl : x = x' := Sum.inl.inj hx'
        exact hi
      · intro y hy
        exact absurd hy Sum.inl_ne_inr
    | Sum.inr y =>
      obtain ⟨nd'', st'', hi, -⟩ :=
        pairedTrace_absorb_of_jointSupply hW₂c hW₁c hb tr.swap y
      refine ⟨nd''.swap, st''.swap, ⟨tr.step st''.swap⟩, ?_, ?_⟩
      · intro x hx
        exact absurd hx.symm Sum.inl_ne_inr
      · intro y' hy'
        obtain rfl : y = y' := Sum.inr.inj hy'
        exact hi
  -- the chain state: node with its trace
  let state : ℕ → Σ' (nd : PairedCover hβ₁ hβ₂ W₁ W₂), Nonempty (PairedTrace s nd) :=
    Nat.rec ⟨s, ⟨.refl⟩⟩ (fun k prev =>
      ⟨(absorb prev.1 prev.2.some (e k)).choose,
        (absorb prev.1 prev.2.some (e k)).choose_spec.choose_spec.1⟩)
  have hstep : ∀ k, ∃ (_ : PairedStep (state k).1 (state (k + 1)).1),
      (∀ x : M₁, e k = Sum.inl x → ∃ i, (state (k + 1)).1.tuple₁ i = x) ∧
      (∀ y : M₂, e k = Sum.inr y → ∃ i, (state (k + 1)).1.tuple₂ i = y) := by
    intro k
    have h := (absorb (state k).1 (state k).2.some (e k)).choose_spec
    exact ⟨h.choose, h.choose_spec.2.1, h.choose_spec.2.2⟩
  refine ⟨{
    node := fun k => (state k).1
    node_zero := rfl
    step := fun k => (hstep k).choose
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }⟩
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (hstep k).choose_spec.1 x hk
    exact ⟨k + 1, i, hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (hstep k).choose_spec.2 y hk
    exact ⟨k + 1, i, hi⟩

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CommonChartChain
section _Consolidated_003

/-! # The source-level common-chart chain: the lowest classification consumer

**Review-directed graduation, queue item 3** (2026-08-31; scratch-compiled by the
reviewer across two rounds, adapted with credit; graduation review verified the
acceptance test: THE ISOMORPHISM PROOF CONSUMES NO CONSECUTIVE LABEL-MAP
COMPATIBILITY — `FairCommonChartChain` carries only tuple-restriction laws, each family
member's chart certificate uses only its own node's shared source type, and forth/back
are coordinate bookkeeping).

* `CommonChartNode` / `FairCommonChartChain` — one common full source chart per node (no
  higher-stage witness attached); a monotone exhaustive chain with unrelated consecutive
  labels; `nonempty_iso_of_fairCommonChartChain` gives the source isomorphism.
* `CommonChartStepSupply` / `RestrictedCommonChartStepSupply Good` — forcing-lite local
  density (Rasiowa–Sikorski without set-theoretic machinery), and its
  construction-selected restriction: `RestrictedCommonChartStepSupply Good` is THE
  LOWEST CLASSIFICATION PRODUCER; `nonempty_iso_of_commonChartStepSupply_of_isModel` is
  the final boundary with the empty seed from model covering.
* `HeightFlexibleCommonChartExtension` and its adapters — each scheduled step may
  independently choose convenient higher stages and fresh linked witnesses, prove one
  finite paired occurrence, and forget all high data after projecting the next common
  source chart: NO compatibility between successive high witnesses is consumed, so
  persistent high recurrence is off the classification route.
* The paired-occurrence/`ScheduledPairedRun` layer and
  `FairPairedChain.toFairCommonChartChain` — the merged high-witness chain FORGETS onto
  this quotient: its inter-node label maps are certification scaffolding, not consumed
  classification data.

`CommonChartNode` and the step-supply vocabulary live in `Knight/CommonChartSupply.lean`
(re-exported here, names unchanged). The `Nonempty` classification cashouts below go through the
direct selected-chart consumer (`Knight/SelectedCommonCharts.lean`) and build no chain; the chain
constructors remain for applications that want an actual chain.

Not root-exported, like the boundary vocabulary it serves.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower
open Value

universe w

namespace KnightRealization

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁}
variable {R₂ : KnightRealization (blockStage 0) M₂}

/-- The occurrence data before the one genuinely cross-source equation is supplied.
This is the most literal interface a Knight-VC producer can return. -/
structure PairedOccurrences where
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type₁ : S β₁.1 arity
  type₂ : S β₂.1 arity
  eval₁ : W₁.eval tuple₁ = some type₁
  eval₂ : W₂.eval tuple₂ = some type₂

namespace PairedOccurrences

/-- To match two high occurrences, one does not need their high labels to
agree.  The paired consumer asks only for the same owned row scheme and the
same labels after strict reduction to the source stage. -/
theorem reduced_eq_of_scheme_and_truncatedLabels
    (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (hScheme : d.type₁.scheme = d.type₂.scheme)
    (hLabel : HEq
      (fun c : Cell d.type₁.scheme.scheme =>
        truncExt (blockStage 0).1 (d.type₁.label c))
      (fun c : Cell d.type₂.scheme.scheme =>
        truncExt (blockStage 0).1 (d.type₂.label c))) :
    reduceType (blockStage 0).2 hβ₁ d.type₁ =
      reduceType (blockStage 0).2 hβ₂ d.type₂ :=
  StageType.ext hScheme hLabel

/-- Equality of source reductions is the only cross-source field needed to turn
two evaluated occurrences into a paired cover. -/
def toPairedCover (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (hred : reduceType (blockStage 0).2 hβ₁ d.type₁ =
      reduceType (blockStage 0).2 hβ₂ d.type₂) :
    PairedCover hβ₁ hβ₂ W₁ W₂ where
  arity := d.arity
  tuple₁ := d.tuple₁
  tuple₂ := d.tuple₂
  type₁ := d.type₁
  type₂ := d.type₂
  eval₁ := d.eval₁
  eval₂ := d.eval₂
  red_eq := hred

/-- The retained-face portion of the source-reduction equation is automatic.
It uses only the old paired cover, the shared embedding, and exact parent
consistency.  Thus a producer's new semantic work is confined to fresh cells. -/
theorem reductions_agree_on_retainedFace
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (nd : PairedCover hβ₁ hβ₂ W₁ W₂)
    (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (f : Fin nd.arity ↪ Fin d.arity)
    (h₁ : f.trans d.tuple₁ = nd.tuple₁) (h₂ : f.trans d.tuple₂ = nd.tuple₂) :
    typeMap f (reduceType (blockStage 0).2 hβ₂ d.type₂) =
      typeMap f (reduceType (blockStage 0).2 hβ₁ d.type₁) :=
  red_agree_on_base hW₁c hW₂c nd h₁ d.eval₁ h₂ d.eval₂

end PairedOccurrences

/-- The exact construction-facing datum for one successor of a paired node.
The target-label face equations are deliberately absent: exact parent consistency
reconstructs them from the two tuple equations. -/
structure PairedExtensionData
    (nd : PairedCover hβ₁ hβ₂ W₁ W₂) where
  next : PairedCover hβ₁ hβ₂ W₁ W₂
  emb : Fin nd.arity ↪ Fin next.arity
  trans₁ : emb.trans next.tuple₁ = nd.tuple₁
  trans₂ : emb.trans next.tuple₂ = nd.tuple₂

namespace PairedExtensionData

/-- Exact consistency supplies all label-restriction plumbing. -/
def toStep {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (d : PairedExtensionData nd)
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent) :
    PairedStep nd d.next :=
  PairedStep.ofEmb hW₁c hW₂c d.emb d.trans₁ d.trans₂

end PairedExtensionData

/-- A synchronized run only records what a producer naturally proves at each
scheduled step.  Global coverage is not an input. -/
structure ScheduledPairedRun
    (s : PairedCover hβ₁ hβ₂ W₁ W₂)
    (e : ℕ → M₁ ⊕ M₂) where
  node : ℕ → PairedCover hβ₁ hβ₂ W₁ W₂
  node_zero : node 0 = s
  step : ∀ k, PairedStep (node k) (node (k + 1))
  serves_left : ∀ k x, e k = Sum.inl x →
    ∃ i : Fin (node (k + 1)).arity, (node (k + 1)).tuple₁ i = x
  serves_right : ∀ k y, e k = Sum.inr y →
    ∃ i : Fin (node (k + 1)).arity, (node (k + 1)).tuple₂ i = y

namespace ScheduledPairedRun

/-- Alternating fair scheduling is the entire remaining recursion cashout. -/
def toFair {s : PairedCover hβ₁ hβ₂ W₁ W₂} {e : ℕ → M₁ ⊕ M₂}
    (r : ScheduledPairedRun s e) (he : Function.Surjective e) :
    FairPairedChain s where
  node := r.node
  node_zero := r.node_zero
  step := r.step
  covers_left := by
    intro x
    obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := r.serves_left k x hk
    exact ⟨k + 1, i, hi⟩
  covers_right := by
    intro y
    obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := r.serves_right k y hk
    exact ⟨k + 1, i, hi⟩

end ScheduledPairedRun

/-- Backward cashout: the scheduled-run interface already reaches the merged
classification theorem; no WAP, menu, or transcript datum appears. -/
theorem nonempty_iso_of_scheduledPairedRun [Countable M₁] [Countable M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} {e : ℕ → M₁ ⊕ M₂}
    (r : ScheduledPairedRun s e) (he : Function.Surjective e) :
    Nonempty (R₁.Iso R₂) :=
  nonempty_iso_of_fairPairedChain hW₁c hW₂c hred₁ hred₂ (r.toFair he)

/-! ## A still smaller, source-level consumer

The proof of `nonempty_iso_of_fairPairedChain` does not consume the label-map
fields of `PairedStep`.  It only consumes a monotone sequence of common source
charts.  The following direct formulation makes that quotient explicit; its nodes
are the `CommonChartNode`s of `Knight/CommonChartSupply.lean`. -/

variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- A monotone exhaustive chain of common source charts.  Consecutive chart
labels need not be related: only their tuple coordinates are retained. -/
structure FairCommonChartChain where
  node : ℕ → CommonChartNode (A₁ := A₁) (A₂ := A₂)
  emb : ∀ k, Fin (node k).arity ↪ Fin (node (k + 1)).arity
  trans₁ : ∀ k, (emb k).trans (node (k + 1)).tuple₁ = (node k).tuple₁
  trans₂ : ∀ k, (emb k).trans (node (k + 1)).tuple₂ = (node k).tuple₂
  covers_left : ∀ x : M₁, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₁ i = x
  covers_right : ∀ y : M₂, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₂ i = y

/-! ## Height-flexible certification scaffolding

The source-level consumer never compares the higher witnesses used at two
successive construction steps.  A producer may therefore choose fresh stages
and fresh linked witnesses for each scheduled requirement, prove one paired
occurrence there, and immediately forget them after projecting its common
source chart.  This is strictly an adapter statement: it does not construct
the paired occurrence. -/

/-- A literal reduct link automatically supplies the source evaluation field
used below.  It is included in the structure only to avoid dependent transport
noise, not as additional producer mathematics. -/
theorem sourceEval_of_linked {A B : LimitStage} {N : Type w}
    {R : KnightRealization A N} {W : KnightRealization B N}
    (h : A ≤ B) (hred : W.reduct h = R) {n : ℕ} {t : Fin n ↪ N}
    {q : S B.1 n} (hq : W.eval t = some q) :
    R.eval t = some (reduceType A.2 h q) := by
  have hfun : (W.reduct h).eval t = R.eval t :=
    congrArg (fun X : KnightRealization A N => X.eval t) hred
  rw [← hfun, Realization.reduct_eval, hq]
  rfl

/-- One common-chart extension certified at arbitrary convenient higher
stages.  The stages and witnesses are existential scaffolding local to this
single step. -/
structure HeightFlexibleCommonChartExtension
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  β₁ : LimitStage
  β₂ : LimitStage
  hβ₁ : α ≤ β₁
  hβ₂ : α ≤ β₂
  W₁ : KnightRealization β₁ M₁
  W₂ : KnightRealization β₂ M₂
  reduct₁ : W₁.reduct hβ₁ = A₁
  reduct₂ : W₂.reduct hβ₂ = A₂
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type₁ : S β₁.1 arity
  type₂ : S β₂.1 arity
  eval₁ : W₁.eval tuple₁ = some type₁
  eval₂ : W₂.eval tuple₂ = some type₂
  reduced_eq :
    reduceType α.2 hβ₁ type₁ = reduceType α.2 hβ₂ type₂
  source_eval₁ : A₁.eval tuple₁ = some (reduceType α.2 hβ₁ type₁)
  source_eval₂ : A₂.eval tuple₂ = some (reduceType α.2 hβ₂ type₂)
  emb : Fin nd.arity ↪ Fin arity
  trans₁ : emb.trans tuple₁ = nd.tuple₁
  trans₂ : emb.trans tuple₂ = nd.tuple₂
  serves_left : ∀ x, z = Sum.inl x → ∃ i, tuple₁ i = x
  serves_right : ∀ y, z = Sum.inr y → ∃ i, tuple₂ i = y

namespace HeightFlexibleCommonChartExtension

/-- **The smart constructor**: the source evaluations are DERIVED from the reduct links
(`sourceEval_of_linked`) — a producer supplies only the linked witnesses, the finite
occurrence, its reduced-label equality, the restriction, and the served point; the
`source_eval` fields are never independent obligations. -/
noncomputable def ofLinked {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} {z : M₁ ⊕ M₂}
    (β₁ β₂ : LimitStage) (hβ₁ : α ≤ β₁) (hβ₂ : α ≤ β₂)
    (W₁ : KnightRealization β₁ M₁) (W₂ : KnightRealization β₂ M₂)
    (reduct₁ : W₁.reduct hβ₁ = A₁) (reduct₂ : W₂.reduct hβ₂ = A₂)
    (arity : ℕ) (tuple₁ : Fin arity ↪ M₁) (tuple₂ : Fin arity ↪ M₂)
    (type₁ : S β₁.1 arity) (type₂ : S β₂.1 arity)
    (eval₁ : W₁.eval tuple₁ = some type₁) (eval₂ : W₂.eval tuple₂ = some type₂)
    (reduced_eq : reduceType α.2 hβ₁ type₁ = reduceType α.2 hβ₂ type₂)
    (emb : Fin nd.arity ↪ Fin arity)
    (trans₁ : emb.trans tuple₁ = nd.tuple₁) (trans₂ : emb.trans tuple₂ = nd.tuple₂)
    (serves_left : ∀ x, z = Sum.inl x → ∃ i, tuple₁ i = x)
    (serves_right : ∀ y, z = Sum.inr y → ∃ i, tuple₂ i = y) :
    HeightFlexibleCommonChartExtension nd z :=
  { β₁ := β₁, β₂ := β₂, hβ₁ := hβ₁, hβ₂ := hβ₂, W₁ := W₁, W₂ := W₂
    reduct₁ := reduct₁, reduct₂ := reduct₂
    arity := arity, tuple₁ := tuple₁, tuple₂ := tuple₂
    type₁ := type₁, type₂ := type₂, eval₁ := eval₁, eval₂ := eval₂
    reduced_eq := reduced_eq
    source_eval₁ := sourceEval_of_linked hβ₁ reduct₁ eval₁
    source_eval₂ := sourceEval_of_linked hβ₂ reduct₂ eval₂
    emb := emb, trans₁ := trans₁, trans₂ := trans₂
    serves_left := serves_left, serves_right := serves_right }

/-- Forget the per-step higher stages and witnesses. -/
noncomputable def toCommonChartExtension
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} {z : M₁ ⊕ M₂}
    (d : HeightFlexibleCommonChartExtension nd z) : CommonChartExtension nd z := by
  exact {
    next := {
      arity := d.arity
      tuple₁ := d.tuple₁
      tuple₂ := d.tuple₂
      type := reduceType α.2 d.hβ₁ d.type₁
      eval₁ := d.source_eval₁
      eval₂ := by rw [d.reduced_eq]; exact d.source_eval₂ }
    emb := d.emb
    trans₁ := d.trans₁
    trans₂ := d.trans₂
    serves_left := d.serves_left
    serves_right := d.serves_right }

end HeightFlexibleCommonChartExtension

/-- A per-request high-occurrence theorem, allowed to rebuild its higher
certification scaffolding independently at every call. -/
def HeightFlexibleCommonChartStepSupply : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)) (z : M₁ ⊕ M₂),
    Nonempty (HeightFlexibleCommonChartExtension nd z)

/-- Height-flexible certification supplies the source-level density theorem;
no compatibility between the chosen stages or higher witnesses is consumed. -/
theorem commonChartStepSupply_of_heightFlexible
    (h : HeightFlexibleCommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    CommonChartStepSupply (A₁ := A₁) (A₂ := A₂) := by
  intro nd z
  exact ⟨(h nd z).some.toCommonChartExtension⟩

/-- Construction-relative version: the projected next source chart must
preserve the selected invariant, but the higher scaffolding remains local. -/
def RestrictedHeightFlexibleCommonChartStepSupply
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)), Good nd →
    ∀ z : M₁ ⊕ M₂,
      ∃ d : HeightFlexibleCommonChartExtension nd z,
        Good d.toCommonChartExtension.next

/-- Restricted height-flexible certification feeds the selected closed
subcategory consumer. -/
theorem restrictedCommonChartStepSupply_of_heightFlexible
    {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (h : RestrictedHeightFlexibleCommonChartStepSupply
      (A₁ := A₁) (A₂ := A₂) Good) :
    RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good := by
  intro nd hnd z
  obtain ⟨d, hd⟩ := h nd hnd z
  exact ⟨⟨d.toCommonChartExtension, hd⟩⟩

namespace FairCommonChartChain

noncomputable def compositeEmb (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j k : ℕ} (h : j ≤ k) : Fin (c.node j).arity ↪ Fin (c.node k).arity :=
  Nat.leRecOn h (fun {i} e => e.trans (c.emb i)) (Function.Embedding.refl _)

theorem compositeEmb_self (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j : ℕ} (h : j ≤ j) : c.compositeEmb h = Function.Embedding.refl _ :=
  Nat.leRecOn_self _

theorem compositeEmb_succ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j k : ℕ} (h1 : j ≤ k) (h2 : j ≤ k + 1) :
    c.compositeEmb h2 = (c.compositeEmb h1).trans (c.emb k) :=
  Nat.leRecOn_succ h1 _

theorem compositeEmb_tuple₁ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₁ (c.compositeEmb h i) = (c.node j).tuple₁ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [compositeEmb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.compositeEmb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.trans₁ k) (c.compositeEmb hk i)).trans (ih i)

theorem compositeEmb_tuple₂ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₂ (c.compositeEmb h i) = (c.node j).tuple₂ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [compositeEmb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.compositeEmb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.trans₂ k) (c.compositeEmb hk i)).trans (ih i)

def family (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ (k : ℕ) (σ : Fin x.1 → Fin (c.node k).arity),
    (c.node k).tuple₁ ∘ σ = x.2.1 ∧ (c.node k).tuple₂ ∘ σ = x.2.2}

theorem family_empty_mem (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨0, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

theorem family_commonChart (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, HasCommonChart A₁ A₂ x.2.1 x.2.2 := by
  rintro x ⟨k, σ, hσ₁, hσ₂⟩
  exact ⟨(c.node k).arity, (c.node k).tuple₁, (c.node k).tuple₂, σ,
    (c.node k).type, (c.node k).eval₁, (c.node k).eval₂, hσ₁, hσ₂⟩

theorem family_forth (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ m
  obtain ⟨k', i, hi⟩ := c.covers_left m
  refine ⟨(c.node (max k k')).tuple₂ (c.compositeEmb (le_max_right k k') i),
    max k k', Fin.snoc (fun j => c.compositeEmb (le_max_left k k') (σ j))
      (c.compositeEmb (le_max_right k k') i), funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.compositeEmb_tuple₁ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

theorem family_back (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ n'
  obtain ⟨k', i, hi⟩ := c.covers_right n'
  refine ⟨(c.node (max k k')).tuple₁ (c.compositeEmb (le_max_right k k') i),
    max k k', Fin.snoc (fun j => c.compositeEmb (le_max_left k k') (σ j))
      (c.compositeEmb (le_max_right k k') i), funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.compositeEmb_tuple₂ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

end FairCommonChartChain

open Classical in
/-- Rasiowa--Sikorski without set-theoretic machinery: one local density
theorem plus a surjective schedule produces the exhaustive chain, and the chain
starts at the seed. -/
theorem exists_fairCommonChartChain_of_stepSupply'
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    ∃ c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂), c.node 0 = seed := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  let node : ℕ → CommonChartNode (A₁ := A₁) (A₂ := A₂) :=
    Nat.rec seed (fun k nd => (supply nd (e k)).some.next)
  let ext (k : ℕ) : CommonChartExtension (node k) (e k) :=
    (supply (node k) (e k)).some
  have node_succ (k : ℕ) : node (k + 1) = (ext k).next := rfl
  refine ⟨{
    node := node
    emb := fun k => (node_succ k) ▸ (ext k).emb
    trans₁ := fun k => ?_
    trans₂ := fun k => ?_
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }, rfl⟩
  · simpa only [node_succ k] using (ext k).trans₁
  · simpa only [node_succ k] using (ext k).trans₂
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (ext k).serves_left x hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (ext k).serves_right y hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩

/-- The exhaustive chain, in its original interface (the seed is forgotten). -/
theorem exists_fairCommonChartChain_of_stepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    Nonempty (FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :=
  let ⟨c, _⟩ := exists_fairCommonChartChain_of_stepSupply' seed supply
  ⟨c⟩

open Classical in
/-- Restricted Rasiowa--Sikorski cashout.  A good seed and density preserving
`Good` suffice; the ambient class of all common charts need not amalgamate.  The
chain starts at the seed. -/
theorem exists_fairCommonChartChain_of_restrictedStepSupply'
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂), c.node 0 = seed := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  let selected (nd : { nd : CommonChartNode (A₁ := A₁) (A₂ := A₂) // Good nd })
      (z : M₁ ⊕ M₂) : GoodCommonChartExtension Good nd.1 z :=
    (supply nd.1 nd.2 z).some
  let state : ℕ → { nd : CommonChartNode (A₁ := A₁) (A₂ := A₂) // Good nd } :=
    Nat.rec ⟨seed, seed_good⟩ fun k nd =>
      ⟨(selected nd (e k)).extension.next, (selected nd (e k)).good_next⟩
  let node (k : ℕ) : CommonChartNode (A₁ := A₁) (A₂ := A₂) := (state k).1
  let ext (k : ℕ) : CommonChartExtension (node k) (e k) :=
    (selected (state k) (e k)).extension
  have node_succ (k : ℕ) : node (k + 1) = (ext k).next := rfl
  refine ⟨{
    node := node
    emb := fun k => (node_succ k) ▸ (ext k).emb
    trans₁ := fun k => ?_
    trans₂ := fun k => ?_
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }, rfl⟩
  · simpa only [node_succ k] using (ext k).trans₁
  · simpa only [node_succ k] using (ext k).trans₂
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (ext k).serves_left x hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (ext k).serves_right y hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩

/-- The restricted chain, in its original interface (the seed is forgotten). -/
theorem exists_fairCommonChartChain_of_restrictedStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    Nonempty (FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :=
  let ⟨c, _⟩ := exists_fairCommonChartChain_of_restrictedStepSupply' Good seed seed_good supply
  ⟨c⟩

/-- Every node's tuple pair belongs to the chain's extension family. -/
theorem FairCommonChartChain.node_mem_family
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) (k : ℕ) :
    (⟨(c.node k).arity, ⇑(c.node k).tuple₁, ⇑(c.node k).tuple₂⟩ :
      Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨k, id, rfl, rfl⟩

/-- Backward-minimal classification cashout: an exhaustive monotone sequence
of common source charts already gives the isomorphism. -/
theorem nonempty_iso_of_fairCommonChartChain [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) : Nonempty (A₁.Iso A₂) :=
  nonempty_iso_of_commonCharts hA₁ hA₂ c.family c.family_empty_mem
    c.family_commonChart c.family_forth c.family_back

/-- Complete one-step-density cashout: the local common-chart extension
theorem alone yields the source isomorphism.  Proved by the direct selected-chart
consumer with every chart good; the `Nonempty` instances are no longer used. -/
theorem nonempty_iso_of_commonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    Nonempty (A₁.Iso A₂) :=
  let ⟨e, _⟩ := exists_iso_of_selectedCommonCharts hA₁ hA₂ (fun _ => True) seed trivial
    (restrictedCommonChartStepSupply_true supply)
  ⟨e⟩

/-- The same classification cashout on a construction-selected closed
subcategory.  This is the direct consumer for a weak-ready-arrow invariant; it is
proved by `exists_iso_of_selectedCommonCharts`, and the `Nonempty` instances are no
longer used. -/
theorem nonempty_iso_of_restrictedCommonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    Nonempty (A₁.Iso A₂) :=
  let ⟨e, _⟩ := exists_iso_of_selectedCommonCharts hA₁ hA₂ Good seed seed_good supply
  ⟨e⟩

/-- Final forcing-lite boundary: for two countable models, local density of
common source charts is the only open hypothesis.  The seed is the empty
common chart supplied by model covering. -/
theorem nonempty_iso_of_commonChartStepSupply_of_isModel
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {B₁ : KnightRealization (blockStage 0) M₁}
    {B₂ : KnightRealization (blockStage 0) M₂}
    (hB₁ : B₁.IsModel) (hB₂ : B₂.IsModel)
    (supply : CommonChartStepSupply (A₁ := B₁) (A₂ := B₂)) :
    Nonempty (B₁.Iso B₂) := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty hB₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty hB₂
  have hp : p₁ = p₂ := Subsingleton.elim _ _
  subst p₂
  let seed : CommonChartNode (A₁ := B₁) (A₂ := B₂) := {
    arity := 0
    tuple₁ := Function.Embedding.ofIsEmpty
    tuple₂ := Function.Embedding.ofIsEmpty
    type := p₁
    eval₁ := hp₁
    eval₂ := hp₂ }
  exact nonempty_iso_of_commonChartStepSupply hB₁.consistent hB₂.consistent seed supply

/-- The merged high-witness fair chain forgets to the source-level quotient.
In particular its inter-node label-map fields are certification scaffolding,
not data consumed by classification. -/
noncomputable def FairPairedChain.toFairCommonChartChain
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (c : FairPairedChain s)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    FairCommonChartChain (A₁ := R₁) (A₂ := R₂) where
  node k := {
    arity := (c.node k).arity
    tuple₁ := (c.node k).tuple₁
    tuple₂ := (c.node k).tuple₂
    type := (c.node k).sourceType
    eval₁ := (c.node k).source_eval₁ hred₁
    eval₂ := (c.node k).source_eval₂ hred₂ }
  emb k := (c.step k).emb
  trans₁ k := (c.step k).trans₁
  trans₂ k := (c.step k).trans₂
  covers_left := c.covers_left
  covers_right := c.covers_right

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.RootedKarp
section _Consolidated_004

/-! # Root-preserving classification: chain adapters and compatibility signatures

This module is the historical import path for root-preserving classification. It re-exports

* `Knight/RootedPotentialIso.lean` — `rootedPotentialIso`, `exists_equiv_of_mem`,
  `exists_iso_of_potentialIso_mem`, `exists_iso_of_commonCharts_mem`: a potential isomorphism
  yields, on countable carriers, an isomorphism extending any member pair literally;
* `Knight/SelectedCommonCharts.lean` — the direct consumer
  `exists_iso_of_selectedCommonCharts`: one good seed and restricted one-step supply already
  give the root-preserving isomorphism, with no fair chart chain and no `Nonempty` carriers;
* `Knight/CommonChartChain.lean` — the historical fair-chain vocabulary.

It keeps the chain adapter `exists_iso_of_fairCommonChartChain`, for applications that have an
actual chain, and the compatibility signatures `exists_iso_of_commonChartStepSupply` and
`exists_iso_of_restrictedCommonChartStepSupply`, which are now proved by the direct consumer and
build no chain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w} {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- Root-preserving classification cashout: the isomorphism from an exhaustive chain extends
every node's tuple correspondence literally. -/
theorem exists_iso_of_fairCommonChartChain [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) (k : ℕ) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 ((c.node k).tuple₁ i) = (c.node k).tuple₂ i :=
  exists_iso_of_commonCharts_mem hA₁ hA₂ c.family c.family_empty_mem c.family_commonChart
    c.family_forth c.family_back (c.node_mem_family k)

/-- Root-preserving one-step-density cashout: the isomorphism extends the seed chart. This is
the direct consumer with every chart good; the `Nonempty` instances are no longer used. -/
theorem exists_iso_of_commonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_selectedCommonCharts hA₁ hA₂ (fun _ => True) seed trivial
    (restrictedCommonChartStepSupply_true supply)

/-- Root-preserving restricted cashout: the isomorphism extends the good seed chart. Kept as the
compatibility signature of `exists_iso_of_selectedCommonCharts`; the `Nonempty` instances are no
longer used. -/
theorem exists_iso_of_restrictedCommonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_selectedCommonCharts hA₁ hA₂ Good seed seed_good supply

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_004
