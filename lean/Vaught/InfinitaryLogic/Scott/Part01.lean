/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Lomega1omega.All
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Ordinal.Arithmetic

/-!
# `InfinitaryLogic.Scott.Part01`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Scott.AtomicDiagram
section _Consolidated_001

/-!
# Atomic Diagrams for Relational Languages

This file defines atomic types and atomic diagrams for relational first-order languages.
These are the building blocks for Scott formulas.

## Main Definitions

- `AtomicIdx`: An index type for atomic formulas over a relational language.
- `atomicFormula`: Builds an atomic formula from an index.
- `atomicDiagram`: The conjunction of all true/false atomic facts about a tuple.
- `SameAtomicType`: Two tuples have the same atomic type iff they satisfy the same atomics.

## Implementation Notes

We restrict to relational languages (`L.IsRelational`) so that the atomic diagram of a finite
tuple is determined by equality and relation holding information.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable {M : Type w} [L.Structure M]
variable {n : ℕ}

open FirstOrder Structure Fin

/-- Index type for atomic formulas in a relational language with `n` free variables.
Either an equality between two variables, or a relation applied to variables. -/
inductive AtomicIdx (L : Language.{u, v}) (n : ℕ) : Type max u v where
  /-- Equality between variable i and variable j. -/
  | eq (i j : Fin n) : AtomicIdx L n
  /-- Relation R applied to variables given by f. -/
  | rel {l : ℕ} (R : L.Relations l) (f : Fin l → Fin n) : AtomicIdx L n

namespace AtomicIdx

/-- Countable instance for AtomicIdx. -/
instance [Countable (Σ l, L.Relations l)] : Countable (L.AtomicIdx n) := by
  have (l : ℕ) : Countable (L.Relations l) :=
    Function.Injective.countable (f := fun R => (⟨l, R⟩ : Σ l, L.Relations l))
      (fun _ _ h => by injection h)
  have : Countable (Σ l, L.Relations l × (Fin l → Fin n)) := inferInstance
  apply Countable.of_equiv (Fin n × Fin n ⊕ (Σ l, L.Relations l × (Fin l → Fin n)))
  exact {
    toFun := fun | .inl ⟨i, j⟩ => .eq i j | .inr ⟨_, R, f⟩ => .rel R f
    invFun := fun | .eq i j => .inl ⟨i, j⟩ | .rel R f => .inr ⟨_, R, f⟩
    left_inv := fun | .inl ⟨_, _⟩ => rfl | .inr ⟨_, _, _⟩ => rfl
    right_inv := fun | .eq _ _ => rfl | .rel _ _ => rfl
  }

omit [L.IsRelational] in
/-- Evaluates whether an atomic formula indexed by `idx` holds for a tuple `a`. -/
def holds (idx : L.AtomicIdx n) (a : Fin n → M) : Prop :=
  match idx with
  | eq i j => a i = a j
  | rel R f => RelMap R (a ∘ f)

omit [L.IsRelational] in
/-- Pushforward an atomic index through a function σ : Fin m → Fin n.
This transforms an atomic index over m variables to one over n variables by composing indices. -/
def pushforward {m : ℕ} (idx : L.AtomicIdx m) (σ : Fin m → Fin n) : L.AtomicIdx n :=
  match idx with
  | eq i j => eq (σ i) (σ j)
  | rel R f => rel R (σ ∘ f)

omit [L.IsRelational] in
/-- The key lemma: holds on composed tuple equals holds of pushforward on original tuple. -/
theorem holds_comp_eq_holds_pushforward {m : ℕ} (idx : L.AtomicIdx m)
    (a : Fin n → M) (σ : Fin m → Fin n) :
    idx.holds (a ∘ σ) = (idx.pushforward σ).holds a := by
  cases idx with
  | eq i j => simp only [holds, pushforward, Function.comp_apply]
  | rel R f => simp only [holds, pushforward, Function.comp_assoc]

end AtomicIdx

/-- Builds an atomic formula from an index. The formula uses free variables for the tuple. -/
def atomicFormula (idx : L.AtomicIdx n) : L.BoundedFormula (Fin n) 0 :=
  match idx with
  | .eq i j => Term.equal (Term.var i) (Term.var j)
  | .rel R f => R.formula fun k => Term.var (f k)

/-- The atomic formula as an Lω₁ω formula. -/
def atomicFormulaω (idx : L.AtomicIdx n) : L.BoundedFormulaω (Fin n) 0 :=
  (atomicFormula idx).toLω

omit [L.IsRelational] in
@[simp]
theorem realize_atomicFormula (idx : L.AtomicIdx n) (a : Fin n → M) :
    (atomicFormula idx).Realize a Fin.elim0 ↔ idx.holds a := by
  cases idx with
  | eq i j => simp [atomicFormula, AtomicIdx.holds, Term.equal, Term.realize]
  | rel R f =>
    simp only [atomicFormula, AtomicIdx.holds, Relations.formula, BoundedFormula.realize_rel]
    refine iff_of_eq (congrArg (Structure.RelMap R) ?_)
    funext i
    simp

omit [L.IsRelational] in
@[simp]
theorem realize_atomicFormulaω (idx : L.AtomicIdx n) (a : Fin n → M) :
    (atomicFormulaω idx).Realize a Fin.elim0 ↔ idx.holds a := by
  simp [atomicFormulaω, BoundedFormula.realize_toLω, realize_atomicFormula]

/-- The atomic diagram of a tuple: the conjunction over all atomic indices of either the
atomic formula or its negation, depending on whether it holds. -/
noncomputable def atomicDiagram [Countable (Σ l, L.Relations l)] (a : Fin n → M) :
    L.Formulaω (Fin n) := by
  classical
  haveI (l : ℕ) : Countable (L.Relations l) :=
    Function.Injective.countable (f := fun R => (⟨l, R⟩ : Σ l, L.Relations l))
      (fun _ _ h => by injection h)
  haveI : Countable (L.AtomicIdx n) := inferInstance
  haveI : Encodable (L.AtomicIdx n) := Encodable.ofCountable _
  exact BoundedFormulaω.einf fun idx : L.AtomicIdx n =>
    if idx.holds a then atomicFormulaω idx else (atomicFormulaω idx).not

omit [L.IsRelational] in
/-- Two tuples have the same atomic type if they satisfy exactly the same atomic formulas.

**Note on `IsRelational`**: While this definition is well-formed without `[L.IsRelational]`,
the notion of "same atomic type" only captures the full atomic equivalence for relational
languages. With function symbols, `AtomicIdx` doesn't cover terms built from functions,
so this would be a weaker notion than the standard "same atomic type" in model theory.
For Scott analysis, we restrict to relational languages where this captures the full notion. -/
def SameAtomicType {N : Type w'} [L.Structure N] (a : Fin n → M) (b : Fin n → N) : Prop :=
  ∀ idx : L.AtomicIdx n, idx.holds a ↔ idx.holds b

omit [L.IsRelational] in
/-- The correspondence between atomic diagrams and same atomic type. -/
theorem sameAtomicType_iff_realize_atomicDiagram [Countable (Σ l, L.Relations l)]
    {N : Type w'} [L.Structure N] (a : Fin n → M) (b : Fin n → N) :
    SameAtomicType (L := L) (M := M) (N := N) a b ↔
      Formulaω.Realize (atomicDiagram (L := L) (M := M) a) b := by
  classical
  -- keep the formula-level interface intact: unfolding `Formulaω.Realize` would expose the raw
  -- ℕ-indexed `iInf` semantics and lose the `AtomicIdx` index type
  simp only [atomicDiagram, Formulaω.realize_einf]
  constructor
  · intro h idx
    specialize h idx
    by_cases ha : idx.holds a
    · simp only [ha, ↓reduceIte]
      exact (realize_atomicFormulaω (M := N) idx b).mpr (h.mp ha)
    · simp only [ha, ↓reduceIte, Formulaω.realize_not]
      exact fun hb => ha (h.mpr ((realize_atomicFormulaω (M := N) idx b).mp hb))
  · intro h idx
    have hidx := h idx
    constructor
    · intro ha
      simp only [ha, ↓reduceIte] at hidx
      exact (realize_atomicFormulaω (M := N) idx b).mp hidx
    · intro hb
      by_contra ha
      simp only [ha, ↓reduceIte, Formulaω.realize_not] at hidx
      exact hidx ((realize_atomicFormulaω (M := N) idx b).mpr hb)

omit [L.IsRelational] in
/-- Same atomic type is reflexive. -/
@[refl]
theorem SameAtomicType.refl (a : Fin n → M) : SameAtomicType (L := L) (M := M) (N := M) a a :=
  fun _ => Iff.rfl

omit [L.IsRelational] in
/-- Same atomic type is symmetric. -/
@[symm]
theorem SameAtomicType.symm {N : Type w'} [L.Structure N]
    {a : Fin n → M} {b : Fin n → N} (h : SameAtomicType (L := L) (M := M) (N := N) a b) :
    SameAtomicType (L := L) (M := N) (N := M) b a :=
  fun idx => (h idx).symm

omit [L.IsRelational] in
/-- Same atomic type is transitive. -/
@[trans]
theorem SameAtomicType.trans {N P : Type*} [L.Structure N] [L.Structure P]
    {a : Fin n → M} {b : Fin n → N} {c : Fin n → P}
    (hab : SameAtomicType (L := L) (M := M) (N := N) a b)
    (hbc : SameAtomicType (L := L) (M := N) (N := P) b c) :
    SameAtomicType (L := L) (M := M) (N := P) a c :=
  fun idx => (hab idx).trans (hbc idx)

omit [L.IsRelational] in
/-- Same atomic type is preserved under relabeling.
If `SameAtomicType a b` and `σ : Fin m → Fin n`, then `SameAtomicType (a ∘ σ) (b ∘ σ)`. -/
theorem SameAtomicType.relabel {N : Type w'} [L.Structure N] {n m : ℕ}
    {a : Fin n → M} {b : Fin n → N} (h : SameAtomicType (L := L) a b) (σ : Fin m → Fin n) :
    SameAtomicType (L := L) (a ∘ σ) (b ∘ σ) := by
  intro idx
  -- Use holds_comp_eq_holds_pushforward to relate to the original tuples
  rw [AtomicIdx.holds_comp_eq_holds_pushforward, AtomicIdx.holds_comp_eq_holds_pushforward]
  exact h (idx.pushforward σ)

/-- Atomic types are transported along isomorphisms.

The explicit universe list preserves the positional universe order the lemma had before its
relocation, so explicit instantiations keep working. -/
theorem SameAtomicType.map_equiv.{v₀, u₀, w₀, w₀', u_1, u_2} {L : Language.{u₀, v₀}}
    {M : Type w₀} [L.Structure M] {N : Type w₀'} [L.Structure N] {M' : Type u_1} {N' : Type u_2}
    [L.Structure M'] [L.Structure N']
    (e : M ≃[L] M') (e' : N ≃[L] N') {n : ℕ} {a : Fin n → M} {b : Fin n → N} :
    SameAtomicType (L := L) (⇑e ∘ a) (⇑e' ∘ b) ↔ SameAtomicType (L := L) a b := by
  constructor <;> intro h idx <;> have hidx := h idx <;> cases idx with
  | eq i j =>
    simp only [AtomicIdx.holds, Function.comp] at hidx ⊢
    first
    | exact ⟨fun hij => e'.injective (hidx.mp (congrArg e hij)),
        fun hij => e.injective (hidx.mpr (congrArg e' hij))⟩
    | exact ⟨fun hij => congrArg e' (hidx.mp (e.injective hij)),
        fun hij => congrArg e (hidx.mpr (e'.injective hij))⟩
  | rel R f =>
    simp only [AtomicIdx.holds] at hidx ⊢
    first
    | rwa [Function.comp_assoc, Function.comp_assoc, e.map_rel, e'.map_rel] at hidx
    | rwa [Function.comp_assoc, Function.comp_assoc, e.map_rel, e'.map_rel]

end Language

end FirstOrder

end

end _Consolidated_001

-- Source: InfinitaryLogic.Scott.BackAndForth
section _Consolidated_002

/-!
# Back-and-Forth Equivalence

This file defines the back-and-forth equivalence relation between tuples in structures,
indexed by ordinals. This is the semantic predicate that corresponds to Scott formulas.

## Main Definitions

- `BFEquiv`: The α-back-and-forth equivalence between tuples, indexed by ordinal α.

## Main Results

- `BFEquiv.zero_iff_sameAtomicType`: At level 0, BF-equivalence is atomic type equivalence.
- `BFEquiv.monotone`: BF-equivalence at higher ordinals implies equivalence at lower ordinals.
- `BFEquiv.forth`/`BFEquiv.back`: Extension properties at successor ordinals.
- `BFEquiv.symm`: BF-equivalence is symmetric.

## Implementation Notes

We use `Ordinal.limitRecOn` for the definition, which requires handling three cases:
- Zero: same atomic type
- Successor `Order.succ α`: equivalence at α plus forth and back conditions
- Limit (with `Order.IsSuccLimit`): equivalence at all smaller ordinals

## Known Limitation: ω-Level Coherence and Quantifier Swap

A natural approach to proving `BFEquiv_omega_implies_equiv` (BF-equivalence at ω implies
isomorphism) is to define a "strategy" type that carries explicit witnesses instead of
just existence claims. The inductive definition:

```
inductive BFStrategy : (k : ℕ) → ... → Type
  | zero : SameAtomicType a b → BFStrategy 0 n a b
  | succ : BFStrategy k n a b →
           (forth : (m : M) → Σ n', BFStrategy k (n+1) ...) → ...
```

fails Lean's nested-inductive check. However, we CAN define BFStrategy by recursion on k
(this compiles and avoids the kernel restriction). See `BFStrategy` below.

We then define `BFStrategyOmega n a b := ∀ k, BFStrategy k n a b`, a coherent family of
strategies at all finite levels. This is the "winning strategy in the ω-round EF game."

**The real mathematical issue**: Even with these definitions, we have:
- `BFStrategyOmega → isomorphism` is provable (the strategy gives coherent witnesses)
- `BFEquiv ω → BFStrategyOmega` is the open problem (possibly false without extra assumptions)

This is the standard model-theory distinction: "BFEquiv holds at all finite levels"
(∀ k, Duplicator wins the k-round game) does NOT imply "Duplicator has a winning strategy
in the ω-round game," even for countable structures.

The obstruction is the quantifier swap:

```
From BFEquiv ω: ∀ k, ∃ n'_k, BFEquiv k (snoc a m) (snoc b n'_k)
Need:          ∃ n', ∀ k, BFEquiv k (snoc a m) (snoc b n')
```

**Concrete counterexample** to such swaps: Let S_k = {n ∈ ℕ | n ≥ k}. Each S_k is non-empty,
and S_0 ⊇ S_1 ⊇ S_2 ⊇ ..., but ⋂_k S_k = ∅. The witnesses keep shifting as k grows.

In our setting, S_k = {n' ∈ N | BFEquiv k (snoc a m) (snoc b n')}. By monotonicity of
BFEquiv, these sets are decreasing. But without a stabilization property, their
intersection may be empty.

**Note on alternative approaches**:
- Dependent choice does NOT help: even with full AC, ∀ k, ∃ n'_k doesn't yield ∃ n', ∀ k
  when the sets strictly decrease to empty intersection.
- König's lemma would require finite branching or compactness; not available here since
  the "tree" of valid witnesses lacks the necessary finiteness properties.
- A game-theoretic formulation (strategy as function on finite plays) might help but
  still requires proving a winning strategy exists from BFEquiv ω.

**Resolution (in Sentence.lean)**: We use the stabilization approach:
1. `StabilizesForTuples M α n`: BFEquiv α ↔ BFEquiv (succ α) for n-tuples from M
2. `StabilizesCompletely M α`: All tuple sizes stabilize at α
3. `exists_complete_stabilization`: For countable M, such α < ω₁ exists
4. `BFEquiv_stabilization_implies_equiv`: At stabilization, BFEquiv → isomorphism

At a complete stabilization ordinal, forth/back witnesses stay at the same level,
so the standard back-and-forth closes without quantifier swap issues.

**Important**: BFEquiv ω is equivalent to elementary equivalence (winning all finite EF games),
which does NOT imply isomorphism. Potential counterexamples in relational languages include
equivalence relations with matching finite-class structure but different arrangements of
infinite classes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable {M : Type w} [L.Structure M]
variable {N : Type w'} [L.Structure N]

open FirstOrder Structure Fin Ordinal

/-- Back-and-forth equivalence at ordinal α between tuples a in M and b in N.

At level 0: same atomic type.
At successor α + 1: same atomic type, plus:
  - (forth) for every m in M, there exists n in N with BFEquiv α (snoc a m) (snoc b n)
  - (back) for every n in N, there exists m in M with BFEquiv α (snoc a m) (snoc b n)
At limit λ: BFEquiv β for all β < λ.

The definition itself needs no relational language: the file's `[L.IsRelational]` variable
does not enter it, and `BFEquiv.zero`, `succ`, `limit`, `of_succ`, `forth`, `back` and
`monotone` (like `refl`, `symm`, `trans` and the ordinal-lift transports) carry
`omit [L.IsRelational] in`.  Relationality is required by the consumers that compare `BFEquiv`
with agreement on formulas of bounded quantifier rank, e.g. `BFEquiv_implies_agreeQR`
(`Karp/CarrierTheorem.lean`).  Without relationality the level-0 clause `SameAtomicType` sees
only atoms whose arguments are variables (see its docstring), so the comparison with formula
agreement fails: with one unary function symbol `f`, the empty tuples of `(ℕ, id)` and
`(ℕ, succ)` are `BFEquiv` at every level, yet `∀ x, f x = x`, of rank `1`, separates them.
-/

noncomputable def BFEquiv (α : Ordinal) (n : ℕ) (a : Fin n → M) (b : Fin n → N) : Prop :=
  Ordinal.limitRecOn α
    -- Zero case: same atomic type
    (fun (k : ℕ) (a' : Fin k → M) (b' : Fin k → N) =>
      SameAtomicType (L := L) (M := M) (N := N) a' b')
    -- Successor case
    (fun _β ih (k : ℕ) (a' : Fin k → M) (b' : Fin k → N) =>
      ih k a' b' ∧
      (∀ m : M, ∃ n' : N, ih (k + 1) (snoc a' m) (snoc b' n')) ∧
      (∀ n' : N, ∃ m : M, ih (k + 1) (snoc a' m) (snoc b' n')))
    -- Limit case
    (fun _β _hβ ih (k : ℕ) (a' : Fin k → M) (b' : Fin k → N) =>
      ∀ γ (hγ : γ < _β), ih γ hγ k a' b')
    n a b

variable {n : ℕ}

omit [L.IsRelational] in
theorem BFEquiv.zero (a : Fin n → M) (b : Fin n → N) :
    BFEquiv (L := L) 0 n a b ↔ SameAtomicType (L := L) (M := M) (N := N) a b := by
  simp only [BFEquiv, Ordinal.limitRecOn_zero]

omit [L.IsRelational] in
theorem BFEquiv.zero_iff_sameAtomicType (a : Fin n → M) (b : Fin n → N) :
    BFEquiv (L := L) 0 n a b ↔ SameAtomicType (L := L) (M := M) (N := N) a b :=
  BFEquiv.zero a b

omit [L.IsRelational] in
theorem BFEquiv.succ (α : Ordinal) (a : Fin n → M) (b : Fin n → N) :
    BFEquiv (L := L) (Order.succ α) n a b ↔
      BFEquiv (L := L) α n a b ∧
      (∀ m : M, ∃ n' : N, BFEquiv (L := L) α (n + 1) (snoc a m) (snoc b n')) ∧
      (∀ n' : N, ∃ m : M, BFEquiv (L := L) α (n + 1) (snoc a m) (snoc b n')) := by
  simp only [BFEquiv, Order.succ_eq_add_one, Ordinal.limitRecOn_add_one]

omit [L.IsRelational] in
theorem BFEquiv.limit (α : Ordinal) (hα : Order.IsSuccLimit α) (a : Fin n → M) (b : Fin n → N) :
    BFEquiv (L := L) α n a b ↔ ∀ β, β < α → BFEquiv (L := L) β n a b := by
  unfold BFEquiv
  rw [Ordinal.limitRecOn_limit _ _ _ _ hα]

omit [L.IsRelational] in
/-- BF-equivalence at level α + 1 implies BF-equivalence at level α. -/
theorem BFEquiv.of_succ {α : Ordinal} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv (L := L) (Order.succ α) n a b) : BFEquiv (L := L) α n a b :=
  ((BFEquiv.succ α a b).mp h).1

omit [L.IsRelational] in
/-- BF-equivalence is monotone: higher ordinals imply lower ordinals. -/
theorem BFEquiv.monotone {α β : Ordinal} (hαβ : α ≤ β)
    {a : Fin n → M} {b : Fin n → N} (h : BFEquiv (L := L) β n a b) :
    BFEquiv (L := L) α n a b := by
  induction β using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    simp only [nonpos_iff_eq_zero] at hαβ
    rwa [hαβ]
  | add_one γ ih =>
    rw [← Order.succ_eq_add_one] at hαβ h
    rcases hαβ.lt_or_eq with hαβ' | rfl
    · rw [Order.lt_succ_iff] at hαβ'
      exact ih hαβ' (BFEquiv.of_succ h)
    · exact h
  | limit γ hγ _ih =>
    rcases hαβ.lt_or_eq with hαβ' | rfl
    · exact (BFEquiv.limit γ hγ a b).mp h α hαβ'
    · exact h

omit [L.IsRelational] in
/-- The "forth" property at a successor level. -/
theorem BFEquiv.forth {α : Ordinal} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv (L := L) (Order.succ α) n a b) (m : M) :
    ∃ n' : N, BFEquiv (L := L) α (n + 1) (snoc a m) (snoc b n') :=
  ((BFEquiv.succ α a b).mp h).2.1 m

omit [L.IsRelational] in
/-- The "back" property at a successor level. -/
theorem BFEquiv.back {α : Ordinal} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv (L := L) (Order.succ α) n a b) (n' : N) :
    ∃ m : M, BFEquiv (L := L) α (n + 1) (snoc a m) (snoc b n') :=
  ((BFEquiv.succ α a b).mp h).2.2 n'

omit [L.IsRelational] in
/-- BF-equivalence at level 0 is reflexive. -/
theorem BFEquiv.refl_zero (a : Fin n → M) :
    BFEquiv (L := L) (M := M) (N := M) (0 : Ordinal) n a a :=
  (BFEquiv.zero a a).mpr (SameAtomicType.refl a)

omit [L.IsRelational] in
/-- BF-equivalence is reflexive at all levels. -/
theorem BFEquiv.refl (α : Ordinal) (a : Fin n → M) :
    BFEquiv (L := L) (M := M) (N := M) α n a a := by
  induction α using Ordinal.limitRecOn generalizing n a with
  | zero => exact (BFEquiv.zero a a).mpr (SameAtomicType.refl a)
  | add_one β ih =>
    rw [← Order.succ_eq_add_one, BFEquiv.succ]
    exact ⟨ih a, fun m => ⟨m, ih (snoc a m)⟩, fun m => ⟨m, ih (snoc a m)⟩⟩
  | limit β hβ ih =>
    rw [BFEquiv.limit β hβ]
    exact fun γ hγ => ih γ hγ a

omit [L.IsRelational] in
/-- BF-equivalence is symmetric at all levels. -/
theorem BFEquiv.symm {α : Ordinal} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv (L := L) α n a b) : BFEquiv (L := L) (M := N) (N := M) α n b a := by
  induction α using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    rw [BFEquiv.zero] at h ⊢
    exact h.symm
  | add_one β ih =>
    rw [← Order.succ_eq_add_one, BFEquiv.succ] at h ⊢
    exact ⟨ih h.1, fun n' => let ⟨m, hm⟩ := h.2.2 n'; ⟨m, ih hm⟩,
           fun m => let ⟨n', hn'⟩ := h.2.1 m; ⟨n', ih hn'⟩⟩
  | limit β hβ ih =>
    rw [BFEquiv.limit β hβ] at h ⊢
    exact fun γ hγ => ih γ hγ (h γ hγ)

omit [L.IsRelational] in
/-- BF-equivalence is transitive at all levels.
If a and b are BF-equivalent, and b and c are BF-equivalent, then a and c are BF-equivalent.
Note that a, b, c may be tuples in different structures. -/
theorem BFEquiv.trans {P : Type*} [L.Structure P]
    {α : Ordinal} {a : Fin n → M} {b : Fin n → N} {c : Fin n → P}
    (hab : BFEquiv (L := L) α n a b) (hbc : BFEquiv (L := L) α n b c) :
    BFEquiv (L := L) α n a c := by
  induction α using Ordinal.limitRecOn generalizing n a b c with
  | zero =>
    rw [BFEquiv.zero] at hab hbc ⊢
    exact fun idx => (hab idx).trans (hbc idx)
  | add_one β ih =>
    rw [← Order.succ_eq_add_one, BFEquiv.succ] at hab hbc ⊢
    refine ⟨ih hab.1 hbc.1, fun m => ?_, fun p => ?_⟩
    · let ⟨nb, hnb⟩ := hab.2.1 m; let ⟨p, hp⟩ := hbc.2.1 nb; exact ⟨p, ih hnb hp⟩
    · let ⟨nb, hnb⟩ := hbc.2.2 p; let ⟨m, hm⟩ := hab.2.2 nb; exact ⟨m, ih hm hnb⟩
  | limit β hβ ih =>
    rw [BFEquiv.limit β hβ] at hab hbc ⊢
    exact fun γ hγ => ih γ hγ (hab γ hγ) (hbc γ hγ)

/-! ### BFStrategy: Explicit Witness Strategies

A back-and-forth strategy at level k provides explicit witnesses for extensions.
Unlike `BFEquiv` which only asserts existence, a strategy carries the actual witnesses.

The key insight is that `BFStrategy` can be defined by recursion on k (not as an
inductive type), avoiding Lean's nested-inductive check that blocks inductive definitions.

The open problem is `BFEquiv ω → BFStrategyOmega`: this is the quantifier swap obstruction.
Having a strategy implies BFEquiv, but the converse requires choosing coherent witnesses.

**Important**: `BFEquiv ω` (winning all finite games) does NOT imply isomorphism in general.
Winning all finite back-and-forth games does not give an ω-round strategy. The Type-valued
`BFStrategyT` below is genuinely stronger than `BFEquiv ω` because it carries witnesses. -/

/-- Type-valued back-and-forth strategy at level k. Carries actual witnesses for extensions.

At level 0: a proof that tuples have the same atomic type (as a subtype of Unit).
At level k+1: strategy at level k, plus witness FUNCTIONS (not just existence) for forth/back.

This is STRONGER than `BFEquiv k` because it provides computational witnesses, not just
existence proofs. The converse `BFEquiv k → BFStrategyT k` requires Choice and loses coherence.

We use a recursive `def` (not `inductive`) to avoid Lean's nested-inductive restrictions.
The base case uses `{ _ : Unit // SameAtomicType a b }` to lift Prop to Type in a universe-
polymorphic way (Subtype lives in the same universe as the carrier type). -/
def BFStrategyT (L : Language.{u, v}) [L.IsRelational] (M : Type w) (N : Type w')
    [L.Structure M] [L.Structure N] : ℕ → (n : ℕ) → (Fin n → M) → (Fin n → N) → Type (max w w') :=
  fun k => match k with
  | 0 => fun _n a b => Subtype (fun _ : PUnit.{max w w' + 1} => SameAtomicType (L := L) a b)
  | k + 1 => fun n a b =>
    (BFStrategyT L M N k n a b) ×
    (∀ m : M, (n' : N) × BFStrategyT L M N k (n + 1) (Fin.snoc a m) (Fin.snoc b n')) ×
    (∀ n' : N, (m : M) × BFStrategyT L M N k (n + 1) (Fin.snoc a m) (Fin.snoc b n'))

/-- A coherent family of Type-valued strategies at all finite levels.
This is the "winning strategy in the ω-round EF game" with actual witnesses.

This is STRONGER than `BFEquiv ω`. The existence of `BFStrategyOmegaT` implies isomorphism
(provable by standard back-and-forth), but `BFEquiv ω` alone does not. -/
def BFStrategyOmegaT (n : ℕ) (a : Fin n → M) (b : Fin n → N) : Type _ :=
  ∀ k : ℕ, BFStrategyT L M N k n a b

/-- A Type-valued strategy at level k implies BF-equivalence at level k.
This direction is straightforward: just forget the witnesses. -/
theorem BFStrategyT_implies_BFEquiv {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (k : ℕ) (strat : BFStrategyT L M N k n a b) :
    BFEquiv (L := L) (k : Ordinal.{0}) n a b := by
  induction k generalizing n a b with
  | zero =>
    simp only [Nat.cast_zero]
    rw [BFEquiv.zero]
    exact strat.property
  | succ k ih =>
    have hsucc : ((k + 1 : ℕ) : Ordinal.{0}) = Order.succ (k : Ordinal.{0}) := by
      rw [Order.succ_eq_add_one]; norm_cast
    rw [hsucc, BFEquiv.succ]
    obtain ⟨strat_k, forth, back⟩ := strat
    refine ⟨ih strat_k, ?_, ?_⟩
    · intro m
      obtain ⟨n', strat_ext⟩ := forth m
      exact ⟨n', ih strat_ext⟩
    · intro n'
      obtain ⟨m, strat_ext⟩ := back n'
      exact ⟨m, ih strat_ext⟩

/-- A coherent ω-strategy implies BF-equivalence at level ω. -/
theorem BFStrategyOmegaT_implies_BFEquiv_omega {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hstrat : BFStrategyOmegaT (L := L) n a b) :
    BFEquiv (L := L) (ω : Ordinal.{0}) n a b := by
  rw [BFEquiv.limit ω Ordinal.isSuccLimit_omega0]
  intro γ hγ
  have ⟨k, hk⟩ := Ordinal.lt_omega0.mp hγ
  subst hk
  exact BFStrategyT_implies_BFEquiv k (hstrat k)

/-! ### Universe Lifting for BFEquiv

BFEquiv is defined by `Ordinal.limitRecOn`, which is universe-specific. These lemmas
transport BFEquiv between ordinal universes via `Ordinal.lift`. -/

omit [L.IsRelational] in
/-- Lift BFEquiv from `Ordinal.{0}` to `Ordinal.{w}` at a specific ordinal.
If `BFEquiv β n a b` holds at `β : Ordinal.{0}`, then it holds at
`Ordinal.lift β : Ordinal.{w}`. -/
theorem BFEquiv.ofOrdinalLift
    {M : Type w} [L.Structure M] {N : Type w} [L.Structure N]
    {β : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv.{u, v, w, w, 0} (L := L) β n a b) :
    BFEquiv.{u, v, w, w, w} (L := L) (Ordinal.lift.{w, 0} β) n a b := by
  induction β using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    rw [Ordinal.lift_zero, BFEquiv.zero] at *; exact h
  | add_one γ ih =>
    rw [Ordinal.lift_add_one, ← Order.succ_eq_add_one, BFEquiv.succ] at *
    exact ⟨ih h.1,
           fun m => let ⟨n', hn'⟩ := h.2.1 m; ⟨n', ih hn'⟩,
           fun n' => let ⟨m, hm⟩ := h.2.2 n'; ⟨m, ih hm⟩⟩
  | limit γ hγ ih =>
    rw [BFEquiv.limit _ (Ordinal.isSuccLimit_lift.mpr hγ)]
    intro δ hδ
    obtain ⟨γ', hγ'lt, rfl⟩ := Ordinal.lt_lift_iff.mp hδ
    exact ih γ' hγ'lt ((BFEquiv.limit γ hγ a b).mp h γ' hγ'lt)

omit [L.IsRelational] in
/-- Lower BFEquiv from `Ordinal.{w}` back to `Ordinal.{0}` at a specific ordinal.
If `BFEquiv (Ordinal.lift β) n a b` holds at the lifted ordinal, then
`BFEquiv β n a b` holds at the original. -/
theorem BFEquiv.toOrdinalLift
    {M : Type w} [L.Structure M] {N : Type w} [L.Structure N]
    {β : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv.{u, v, w, w, w} (L := L) (Ordinal.lift.{w, 0} β) n a b) :
    BFEquiv.{u, v, w, w, 0} (L := L) β n a b := by
  induction β using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    rw [Ordinal.lift_zero, BFEquiv.zero] at *; exact h
  | add_one γ ih =>
    rw [Ordinal.lift_add_one, ← Order.succ_eq_add_one, BFEquiv.succ] at h
    rw [← Order.succ_eq_add_one, BFEquiv.succ]
    exact ⟨ih h.1,
           fun m => let ⟨n', hn'⟩ := h.2.1 m; ⟨n', ih hn'⟩,
           fun n' => let ⟨m, hm⟩ := h.2.2 n'; ⟨m, ih hm⟩⟩
  | limit γ hγ ih =>
    rw [BFEquiv.limit _ hγ]
    intro γ' hγ'lt
    apply ih γ' hγ'lt
    exact (BFEquiv.limit _ (Ordinal.isSuccLimit_lift.mpr hγ) a b).mp h
      (Ordinal.lift γ') (Ordinal.lift_lt.mpr hγ'lt)

end Language

end FirstOrder

end

end _Consolidated_002

-- Source: InfinitaryLogic.Scott.Formula
section _Consolidated_003

/-!
# Scott Formulas

This file defines Scott formulas, which are Lω₁ω formulas that capture back-and-forth
equivalence at each ordinal level.

## Main Definitions

- `scottFormula`: The Scott formula for a tuple at a given ordinal level.
- `scottSentenceAt`: the Scott formula of the empty tuple of a structure at a given level, as a
  sentence.

## Main Results

- `realize_scottFormula_iff_BFEquiv`: A tuple b satisfies the Scott formula for a at level α
  if and only if a and b are BF-equivalent at level α.
- `realize_scottSentenceAt_iff_BFEquiv`: for `α < ω₁`, a structure satisfies
  `scottSentenceAt M α` iff it is BF-equivalent to `M` at level `α` on the empty tuple.

## Implementation Notes

The Scott formula at ordinal α is defined by recursion on α:
- At 0: the atomic diagram of the tuple
- At successor α + 1: the formula at α, plus forth and back conditions
- At limit λ: the conjunction over all β < λ

For the forth and back conditions, we need to quantify over elements of M, which requires
`[Countable M]` to form the countable conjunction/disjunction.

The key technical challenge is handling the variable binding correctly. When we have
a formula φ(x₀,...,xₙ) with n+1 free variables and want to existentially quantify
over the last variable, we use `relabel` to move it into a bound position.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable {M : Type w} [L.Structure M]
variable [Countable (Σ l, L.Relations l)]
variable [Countable M]

-- Derive Encodable from Countable for use in einf/esup
attribute [local instance] Encodable.ofCountable

open FirstOrder Structure Fin Ordinal BoundedFormulaω

/-- Existentially quantify over the last free variable of a formula. -/
def existsLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) : L.Formulaω (Fin n) :=
  (φ.relabel insertLastBound).ex

/-- Universally quantify over the last free variable of a formula. -/
def forallLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) : L.Formulaω (Fin n) :=
  (φ.relabel insertLastBound).all

section Semantics

variable {N : Type w'} [L.Structure N]

/-- Helper: snoc Fin.elim0 x evaluated at 0 gives x. -/
private theorem snoc_elim0_zero {α : Type*} (x : α) :
    (snoc (α := fun _ => α) Fin.elim0 x) 0 = x :=
  congrFun (Fin.snoc_elim0_eq x) 0

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Semantics of existsLastVar: existentially quantifies over the last variable.

Uses `realize_relabel_insertLastBound_zero` to show that:
- `existsLastVar φ = (φ.relabel insertLastBound).ex`
- This quantifies existentially over the last (n-th) free variable
-/
theorem realize_existsLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) (v : Fin n → N) :
    (existsLastVar φ).Realize v ↔ ∃ x : N, φ.Realize (snoc v x) := by
  -- keep the formula-level interface intact: apply the quantifier lemma at the empty tuple the
  -- sentence semantics actually supplies (`default`), rather than unfolding `Formulaω.Realize`
  have h := BoundedFormulaω.realize_ex (M := N) (v := v) (xs := (default : Fin 0 → N))
    (φ.relabel insertLastBound)
  refine h.trans (exists_congr fun x => ?_)
  have hz : (snoc (α := fun _ => N) (default : Fin 0 → N) x) 0 = x := snoc_elim0_zero x
  rw [realize_relabel_insertLastBound_zero, hz]

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Semantics of forallLastVar: universally quantifies over the last variable. -/
theorem realize_forallLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) (v : Fin n → N) :
    (forallLastVar φ).Realize v ↔ ∀ x : N, φ.Realize (snoc v x) := by
  have h := BoundedFormulaω.realize_all (M := N) (v := v) (xs := (default : Fin 0 → N))
    (φ.relabel insertLastBound)
  refine h.trans (forall_congr' fun x => ?_)
  have hz : (snoc (α := fun _ => N) (default : Fin 0 → N) x) 0 = x := snoc_elim0_zero x
  rw [realize_relabel_insertLastBound_zero, hz]

end Semantics

/-- The Scott formula for a tuple a at ordinal level α.

At level 0: the atomic diagram of a.
At successor α + 1: formula at α ∧ (forth condition) ∧ (back condition)
At limit λ: conjunction over all β < λ.

The formula has free variables indexed by `Fin n` (representing the positions in the tuple).
Requires `[Countable M]` to quantify over elements of M in the forth/back conditions.

The definition uses `Ordinal.limitRecOn` with a motive that is constant in the ordinal
(always `(n : ℕ) → (Fin n → M) → L.Formulaω (Fin n)`), allowing uniform treatment of
tuples of different lengths in the recursion.
-/

noncomputable def scottFormula {n : ℕ} (a : Fin n → M) (α : Ordinal) : L.Formulaω (Fin n) :=
  haveI : Encodable M := Encodable.ofCountable M
  Ordinal.limitRecOn (motive := fun _ => (k : ℕ) → (Fin k → M) → L.Formulaω (Fin k)) α
    -- Zero case: atomic diagram
    (fun k a' => atomicDiagram (L := L) a')
    -- Successor case: previous formula ∧ forth ∧ back
    (fun _β ih k a' =>
      ih k a' ⊓
      einf (fun m : M => existsLastVar (ih (k + 1) (snoc a' m))) ⊓
      forallLastVar (esup (fun m : M => ih (k + 1) (snoc a' m))))
    -- Limit case: conjunction over all smaller ordinals
    -- Note: This requires {γ // γ < β} to be encodable, which holds for β < ω₁.
    -- For Scott analysis, we only use ordinals < ω₁, so this is always valid.
    -- For β ≥ ω₁, we return a trivial formula (this case is never used in practice).
    (fun _β _hβ ih k a' =>
      if h_lt : _β < Ordinal.omega 1 then
        haveI : Countable {γ // γ < _β} := by
          -- β.ToType is countable for β < ω₁
          have : Countable _β.ToType := by
            rw [← Cardinal.mk_le_aleph0_iff]
            rw [Cardinal.mk_toType]
            have h_card : _β.card < Cardinal.aleph 1 := Cardinal.lt_omega_iff_card_lt.mp h_lt
            have h1 : Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0) := by
              rw [Cardinal.succ_aleph, zero_add]
            rw [h1, Cardinal.aleph_zero] at h_card
            exact Order.lt_succ_iff.mp h_card
          -- Use equivalence Set.Iio β ≃ β.ToType
          exact Countable.of_equiv _β.ToType (Ordinal.ToType.mk).symm.toEquiv
        haveI : Encodable {γ // γ < _β} := Encodable.ofCountable _
        einf (fun (x : {γ // γ < _β}) => ih x.1 x.2 k a')
      else
        -- For β ≥ ω₁, return ⊤ (true). This case is never invoked for Scott analysis.
        ⊤)
    n a

omit [L.IsRelational] in
theorem scottFormula_zero {n : ℕ} (a : Fin n → M) :
    scottFormula (L := L) a 0 = atomicDiagram a := by
  simp only [scottFormula, Ordinal.limitRecOn_zero]

omit [L.IsRelational] in
theorem scottFormula_succ {n : ℕ} (a : Fin n → M) (α : Ordinal) :
    scottFormula (L := L) a (Order.succ α) =
      scottFormula a α ⊓
      einf (fun m : M => existsLastVar (scottFormula (snoc a m) α)) ⊓
      forallLastVar (esup (fun m : M => scottFormula (snoc a m) α)) := by
  have : Encodable M := Encodable.ofCountable M
  simp only [scottFormula, Order.succ_eq_add_one, Ordinal.limitRecOn_add_one]

omit [L.IsRelational] in
/-- The fundamental correspondence: a tuple b realizes the Scott formula for a at level α
if and only if a and b are BF-equivalent at level α.

**Important**: This theorem only holds for α < ω₁. For α ≥ ω₁, `scottFormula` returns ⊤
(which is always realized) while `BFEquiv` may fail, so the equivalence breaks down.
For Scott analysis of countable structures, we only use ordinals < ω₁.

The proof proceeds by ordinal induction using `limitRecOn`:
- Zero case: follows from `sameAtomicType_iff_realize_atomicDiagram`
- Successor case: uses `realize_existsLastVar` and `realize_forallLastVar`
- Limit case: uses `realize_einf`
-/

theorem realize_scottFormula_iff_BFEquiv
    {N : Type w'} [L.Structure N] {n : ℕ}
    (a : Fin n → M) (b : Fin n → N) (α : Ordinal) (hα : α < Ordinal.omega 1) :
    (scottFormula (L := L) a α).Realize b ↔ BFEquiv (L := L) α n a b := by
  induction α using Ordinal.limitRecOn generalizing n a b with
  | zero =>
    rw [scottFormula_zero, BFEquiv.zero]
    exact (sameAtomicType_iff_realize_atomicDiagram (L := L) (M := M) (N := N) a b).symm
  | add_one β ih =>
    rw [← Order.succ_eq_add_one] at hα ⊢
    have hβ : β < Ordinal.omega 1 := lt_of_lt_of_le (Order.lt_succ β) (le_of_lt hα)
    rw [scottFormula_succ, BFEquiv.succ]
    simp only [Formulaω.realize_inf]
    constructor
    · intro ⟨⟨hbase, hforth⟩, hback⟩
      simp only [Formulaω.realize_einf, realize_existsLastVar] at hforth
      simp only [realize_forallLastVar, Formulaω.realize_esup] at hback
      refine ⟨(ih a b hβ).mp hbase, fun m => ?_, fun n' => ?_⟩
      · let ⟨n', hn'⟩ := hforth m
        exact ⟨n', (ih (snoc a m) (snoc b n') hβ).mp hn'⟩
      · let ⟨m, hm⟩ := hback n'
        exact ⟨m, (ih (snoc a m) (snoc b n') hβ).mp hm⟩
    · intro ⟨hbase, hforth, hback⟩
      refine ⟨⟨(ih a b hβ).mpr hbase, ?_⟩, ?_⟩
      · rw [Formulaω.realize_einf]
        intro m
        rw [realize_existsLastVar]
        let ⟨n', hn'⟩ := hforth m
        exact ⟨n', (ih (snoc a m) (snoc b n') hβ).mpr hn'⟩
      · rw [realize_forallLastVar]
        intro n'
        rw [Formulaω.realize_esup]
        let ⟨m, hm⟩ := hback n'
        exact ⟨m, (ih (snoc a m) (snoc b n') hβ).mpr hm⟩
  | limit β hβlimit ih =>
    rw [BFEquiv.limit β hβlimit]
    unfold scottFormula
    rw [Ordinal.limitRecOn_limit _ _ _ _ hβlimit]
    -- do not unfold `Formulaω.Realize`: that exposes the raw ℕ-indexed `iInf` and loses the
    -- `Set.Iio`-style index type of the limit conjunction
    simp only [hα, dite_true, Formulaω.realize_einf]
    exact ⟨fun h γ hγ => (ih γ hγ a b (lt_trans hγ hα)).mp (h ⟨γ, hγ⟩),
           fun h ⟨γ, hγ⟩ => (ih γ hγ a b (lt_trans hγ hα)).mpr (h γ hγ)⟩

end Language

/-! ### The Scott sentence of a structure at a level -/

namespace Language

/-- **The level-`α` Scott sentence of `M`**: `scottFormula` of the empty tuple of `M` at level
`α`, as a sentence.  For `α < ω₁` it axiomatizes the structures that are back-and-forth
equivalent to `M` at level `α` on the empty tuple (`realize_scottSentenceAt_iff_BFEquiv`).  The
equivalence is this library's `BFEquiv` (single-element extension steps); no other hierarchy of
infinitary equivalence is meant.  At limit levels `α ≥ ω₁` the formula is `⊤`, so the
characterization needs `α < ω₁`.

`scottSentence M` (`Scott/Sentence.lean`, which imports `Karp.PotentialIso`) is the case
`α = stabilizationOrdinal M`, as a `Formulaω (Fin 0)`.  No relational instance is needed.

The universe parameters are explicit, in the order: function symbols, relation symbols, the
carrier of `M`, the level. -/
noncomputable def scottSentenceAt.{uL, vL, wM, uO} {L : Language.{uL, vL}}
    [Countable (Σ l, L.Relations l)] (M : Type wM) [L.Structure M] [Countable M]
    (α : Ordinal.{uO}) : L.Sentenceω :=
  (scottFormula (L := L) (Fin.elim0 : Fin 0 → M) α).toSentenceω

/-- **A structure satisfies the level-`α` Scott sentence of `M` iff it is back-and-forth
equivalent to `M` at level `α`** on the empty tuple, for `α < ω₁`.  The carrier universe of `N`
is independent of that of `M`, and the level lives in any ordinal universe.  The hypothesis
`α < ω₁` is the one of `realize_scottFormula_iff_BFEquiv`; at `α = ω₁` the sentence is `⊤`.

The universe parameters are explicit, in the order: function symbols, relation symbols, the
carrier of `M`, the carrier of `N`, the level. -/
theorem realize_scottSentenceAt_iff_BFEquiv.{uL, vL, wM, wN, uO} {L : Language.{uL, vL}}
    [Countable (Σ l, L.Relations l)] (M : Type wM) [L.Structure M] [Countable M]
    (N : Type wN) [L.Structure N] {α : Ordinal.{uO}} (hα : α < Ordinal.omega 1) :
    (scottSentenceAt (L := L) M α).Realize N ↔
      BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
  rw [scottSentenceAt, Formulaω.realize_toSentenceω]
  exact realize_scottFormula_iff_BFEquiv _ _ α hα

end Language

end FirstOrder

end

end _Consolidated_003

-- Source: InfinitaryLogic.Scott.GradedMatching
section _Consolidated_004

/-!
# Graded matching families imply back-and-forth equivalence

Let `R α n a b` be a family of relations between `n`-tuples `a` of `M` and `b` of `N`, graded by
ordinals `α` up to a height bound `height`.  Suppose that `R` is atomic at level `0` (it implies
`SameAtomicType`), that it lowers, and that at successor levels it has the forth and back
extension properties one level down.  Then every pair related at a level `α ≤ height` is
`α`-back-and-forth equivalent: `R α n a b → BFEquiv α n a b`.  This is the only ordinal
induction of the module (`bfEquiv_of_gradedSystem`); every other theorem is derived from it.

This is ordinal-budget matching: the height is an arbitrary ordinal budget, not required to be
countable; countable budgets are the immediate application.

No new notion of back-and-forth equivalence is introduced: the conclusion is the existing
`BFEquiv` of `Scott/BackAndForth.lean`, unfolded through `BFEquiv.zero`, `BFEquiv.succ` and
`BFEquiv.limit`.  Bundled graded systems are intended to instantiate this theorem with
`height := α`.

## The seed is a separate premise

The laws (atomic, lowering, forth, back) are closure conditions, and the empty family
`R := fun _ _ _ _ ↦ False` satisfies all of them vacuously.  They therefore say nothing about any
particular pair: each theorem takes, besides the laws, a *seed* `R α n a b` at the pair and
level of interest, and concludes `BFEquiv` only there.

## Conventions

* **Ordinals.**  The ordinal universe `uι` is free, as in `BFEquiv`; `Ordinal.{0}` is one
  instance.  The core theorem states successors as `Order.succ α`, the form `BFEquiv.succ` uses;
  the one-law form `bfEquiv_of_gradedMatching` and the receipt forms state them as `α + 1`,
  which is `Order.succ α` by `Order.succ_eq_add_one`.
* **Height.**  Every law is required only at levels `≤ height`.  The core theorem has separate
  `down` and `limit` clauses, the shape of a bundled graded system.  They imply lowering on
  levels `≤ height`, but a consumer supplies them without its own ordinal induction, in
  particular with `height := α`.
* **Generality.**  The statements are proved without the `[L.IsRelational]` instance, because
  `BFEquiv`'s own lemmas omit it.  For languages with function symbols, `SameAtomicType` covers
  only equalities and relation atoms on coordinates, so the conclusion is this repository's
  `BFEquiv`, not `L∞ω`-equivalence.  The carrier universes `w` and `w'` are independent; there is
  no countability or nonemptiness assumption on `M`, `N` or `L`; tuples may be empty or have
  repeated coordinates; `R` need not be symmetric; and receipts need not be unique and may change
  under lowering.

## Main declarations

* `bfEquiv_of_gradedSystem`: the core.  From `atomic` (`R 0 → SameAtomicType`), `down`
  (`R (succ α) → R α` for `succ α ≤ height`), `limit` (`R α → R β` for `β < α`, when
  `Order.IsSuccLimit α` and `α ≤ height`), `forth` and `back` (for `succ α ≤ height`, an
  `R (succ α)` pair extends by any point on one side to an `R α` pair), `α ≤ height` and a seed
  `R α n a b`, conclude `BFEquiv α n a b`.
* `bfEquiv_of_gradedMatching`: the same with one lowering law `lower` (`β ≤ α ≤ height` and
  `R α → R β`) in place of `down` and `limit`, and with successors written `α + 1`.
* `bfEquiv_of_nonempty_gradedReceipt`: for a `Type r`-valued family `Receipt` whose laws consume
  a receipt and return `Nonempty` receipts, a seed `Nonempty (Receipt α n a b)` gives
  `BFEquiv α n a b`.
* `bfEquiv_of_gradedReceipt`: the same from an actual receipt `Receipt α n a b`.

## Import boundary

The module imports only `Scott/BackAndForth.lean`: no Karp theory, no Scott-formula or
Scott-sentence construction, no descriptive set theory, no model-theoretic, method, admissible
or conditional module.

## References

- [Mar16]
- [KK04]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w' uι r

namespace FirstOrder.Language

variable {L : Language.{u, v}} {M : Type w} {N : Type w'} [L.Structure M] [L.Structure N]

/-- **Graded systems give back-and-forth equivalence.**  A family `R`, graded by ordinals up to
`height`, that is atomic at level `0`, lowers one step at successors (`down`), lowers to every
smaller level at successor limits (`limit`), and has the forth and back properties one level
down at successors, relates only `BFEquiv` pairs: a seed `R α n a b` with `α ≤ height` gives
`BFEquiv α n a b`. -/
theorem bfEquiv_of_gradedSystem
    (R : Ordinal.{uι} → (n : ℕ) → (Fin n → M) → (Fin n → N) → Prop) {height : Ordinal.{uι}}
    (atomic : ∀ {n a b}, R 0 n a b → SameAtomicType (L := L) a b)
    (down : ∀ {α n a b}, Order.succ α ≤ height → R (Order.succ α) n a b → R α n a b)
    (limit : ∀ {α}, Order.IsSuccLimit α → α ≤ height →
      ∀ {n a b}, R α n a b → ∀ β < α, R β n a b)
    (forth : ∀ {α n a b}, Order.succ α ≤ height → R (Order.succ α) n a b →
      ∀ x : M, ∃ y : N, R α (n + 1) (Fin.snoc a x) (Fin.snoc b y))
    (back : ∀ {α n a b}, Order.succ α ≤ height → R (Order.succ α) n a b →
      ∀ y : N, ∃ x : M, R α (n + 1) (Fin.snoc a x) (Fin.snoc b y))
    {α : Ordinal.{uι}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hα : α ≤ height) (seed : R α n a b) : BFEquiv (L := L) α n a b := by
  induction α using Ordinal.limitRecOn generalizing n a b with
  | zero => exact (BFEquiv.zero a b).2 (atomic seed)
  | add_one β ih =>
    rw [← Order.succ_eq_add_one] at hα seed ⊢
    have hβ : β ≤ height := (Order.le_succ β).trans hα
    refine (BFEquiv.succ β a b).2 ⟨ih hβ (down hα seed), fun x ↦ ?_, fun y ↦ ?_⟩
    · obtain ⟨y, hy⟩ := forth hα seed x
      exact ⟨y, ih hβ hy⟩
    · obtain ⟨x, hx⟩ := back hα seed y
      exact ⟨x, ih hβ hx⟩
  | limit β hβ ih =>
    exact (BFEquiv.limit β hβ a b).2 fun γ hγ ↦
      ih γ hγ (hγ.le.trans hα) (limit hβ hα seed γ hγ)

/-- **Graded matching families give back-and-forth equivalence.**  A family `R`, graded by
ordinals up to `height`, that is atomic at level `0`, lowers (`β ≤ α ≤ height` and `R α` give
`R β`), and has the forth and back properties from level `α + 1 ≤ height` to level `α`, relates
only `BFEquiv` pairs: a seed `R α n a b` with `α ≤ height` gives `BFEquiv α n a b`. -/
theorem bfEquiv_of_gradedMatching
    (R : Ordinal.{uι} → (n : ℕ) → (Fin n → M) → (Fin n → N) → Prop) {height : Ordinal.{uι}}
    (atomic : ∀ {n a b}, R 0 n a b → SameAtomicType (L := L) a b)
    (lower : ∀ {α β n a b}, β ≤ α → α ≤ height → R α n a b → R β n a b)
    (forth : ∀ {α n a b}, α + 1 ≤ height → R (α + 1) n a b →
      ∀ x : M, ∃ y : N, R α (n + 1) (Fin.snoc a x) (Fin.snoc b y))
    (back : ∀ {α n a b}, α + 1 ≤ height → R (α + 1) n a b →
      ∀ y : N, ∃ x : M, R α (n + 1) (Fin.snoc a x) (Fin.snoc b y))
    {α : Ordinal.{uι}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hα : α ≤ height) (seed : R α n a b) : BFEquiv (L := L) α n a b :=
  bfEquiv_of_gradedSystem R atomic (fun h hR ↦ lower (Order.le_succ _) h hR)
    (fun _ h _ _ _ hR β hβ ↦ lower hβ.le h hR)
    (fun h hR ↦ by rw [Order.succ_eq_add_one] at h hR; exact forth h hR)
    (fun h hR ↦ by rw [Order.succ_eq_add_one] at h hR; exact back h hR)
    hα seed

/-- **Graded receipts give back-and-forth equivalence.**  `Receipt α n a b` is data witnessing
that `a` and `b` match at level `α`; the laws consume a receipt and return `Nonempty` receipts,
which need not be unique and may change under lowering.  A seed `Nonempty (Receipt α n a b)`
with `α ≤ height` gives `BFEquiv α n a b`. -/
theorem bfEquiv_of_nonempty_gradedReceipt
    (Receipt : Ordinal.{uι} → (n : ℕ) → (Fin n → M) → (Fin n → N) → Type r)
    {height : Ordinal.{uι}}
    (atomic : ∀ {n a b}, Receipt 0 n a b → SameAtomicType (L := L) a b)
    (lower : ∀ {α β n a b}, β ≤ α → α ≤ height → Receipt α n a b → Nonempty (Receipt β n a b))
    (forth : ∀ {α n a b}, α + 1 ≤ height → Receipt (α + 1) n a b →
      ∀ x : M, ∃ y : N, Nonempty (Receipt α (n + 1) (Fin.snoc a x) (Fin.snoc b y)))
    (back : ∀ {α n a b}, α + 1 ≤ height → Receipt (α + 1) n a b →
      ∀ y : N, ∃ x : M, Nonempty (Receipt α (n + 1) (Fin.snoc a x) (Fin.snoc b y)))
    {α : Ordinal.{uι}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hα : α ≤ height) (seed : Nonempty (Receipt α n a b)) : BFEquiv (L := L) α n a b :=
  bfEquiv_of_gradedMatching (fun α n a b ↦ Nonempty (Receipt α n a b))
    (fun ⟨ρ⟩ ↦ atomic ρ) (fun hβα h ⟨ρ⟩ ↦ lower hβα h ρ)
    (fun h ⟨ρ⟩ ↦ forth h ρ) (fun h ⟨ρ⟩ ↦ back h ρ) hα seed

/-- **A graded receipt gives back-and-forth equivalence**: the laws of
`bfEquiv_of_nonempty_gradedReceipt`, with an actual receipt `Receipt α n a b` as the seed. -/
theorem bfEquiv_of_gradedReceipt
    (Receipt : Ordinal.{uι} → (n : ℕ) → (Fin n → M) → (Fin n → N) → Type r)
    {height : Ordinal.{uι}}
    (atomic : ∀ {n a b}, Receipt 0 n a b → SameAtomicType (L := L) a b)
    (lower : ∀ {α β n a b}, β ≤ α → α ≤ height → Receipt α n a b → Nonempty (Receipt β n a b))
    (forth : ∀ {α n a b}, α + 1 ≤ height → Receipt (α + 1) n a b →
      ∀ x : M, ∃ y : N, Nonempty (Receipt α (n + 1) (Fin.snoc a x) (Fin.snoc b y)))
    (back : ∀ {α n a b}, α + 1 ≤ height → Receipt (α + 1) n a b →
      ∀ y : N, ∃ x : M, Nonempty (Receipt α (n + 1) (Fin.snoc a x) (Fin.snoc b y)))
    {α : Ordinal.{uι}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hα : α ≤ height) (seed : Receipt α n a b) : BFEquiv (L := L) α n a b :=
  bfEquiv_of_nonempty_gradedReceipt Receipt atomic lower forth back hα ⟨seed⟩

end FirstOrder.Language

end

end _Consolidated_004
