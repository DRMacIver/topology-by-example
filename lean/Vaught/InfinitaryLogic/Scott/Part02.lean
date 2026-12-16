/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import InfinitaryLogic.Karp.All
public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Scott.Part01
public import Mathlib.ModelTheory.PartialEquiv
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# `InfinitaryLogic.Scott.Part02`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Scott.QuantifierRank
section _Consolidated_001

/-!
# Quantifier Rank of Scott Formulas

This file proves bounds on the quantifier rank of Scott formulas and connects
BF-equivalence to agreement on Lω₁ω formulas of bounded quantifier rank.

## Main Results

- `scottFormula_qrank_le`: The Scott formula at level α has quantifier rank ≤ α.
- `BFEquiv_iff_EquivQRω_formulas`: BF-equivalence at level α between tuples is
  equivalent to agreement on all Lω₁ω formulas of quantifier rank ≤ α (for α < ω₁).

## References

- [Mar16]
- [KK04]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal BoundedFormulaω

-- Derive Encodable from Countable for use in einf/esup
attribute [local instance] Encodable.ofCountable

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Each atomic formula has qrank 0. -/
private theorem atomicFormulaω_qrank (idx : L.AtomicIdx n) :
    (atomicFormulaω idx).qrank = 0 := by
  cases idx with
  | eq i j => rfl
  | rel R f => rfl

omit [L.IsRelational] in
/-- The atomic diagram has quantifier rank 0. -/
theorem atomicDiagram_qrank_eq_zero {M : Type w} [L.Structure M]
    {n : ℕ} (a : Fin n → M) :
    (atomicDiagram (L := L) a).qrank = 0 := by
  classical
  simp only [atomicDiagram, Formulaω.qrank, qrank_einf]
  apply le_antisymm
  · apply Ordinal.iSup_le; intro idx
    split_ifs with h
    · exact le_of_eq (atomicFormulaω_qrank idx)
    · simp only [qrank_not]; exact le_of_eq (atomicFormulaω_qrank idx)
  · exact bot_le

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- `existsLastVar` adds 1 to quantifier rank. -/
theorem qrank_existsLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) :
    (existsLastVar φ).qrank = φ.qrank + 1 := by
  simp only [existsLastVar, BoundedFormulaω.qrank_ex, BoundedFormulaω.qrank_relabel]

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- `forallLastVar` adds 1 to quantifier rank. -/
theorem qrank_forallLastVar {n : ℕ} (φ : L.Formulaω (Fin (n + 1))) :
    (forallLastVar φ).qrank = φ.qrank + 1 := by
  simp only [forallLastVar, BoundedFormulaω.qrank_all, BoundedFormulaω.qrank_relabel]

omit [L.IsRelational] in
/-- The Scott formula at level α has quantifier rank ≤ α.

This is proved by ordinal induction:
- At level 0: the atomic diagram has rank 0.
- At successor α + 1: the formula at α has rank ≤ α, and the forth/back
  conditions add one quantifier, giving rank ≤ α + 1.
- At limit λ: the conjunction over β < λ has rank ≤ λ. -/
theorem scottFormula_qrank_le {M : Type w} [L.Structure M] [Countable M]
    {n : ℕ} (a : Fin n → M) (α : Ordinal) (hα : α < Ordinal.omega 1) :
    (scottFormula (L := L) a α).qrank ≤ α := by
  induction α using Ordinal.limitRecOn generalizing n a with
  | zero =>
    rw [scottFormula_zero, atomicDiagram_qrank_eq_zero]
  | add_one β ih =>
    rw [← Order.succ_eq_add_one] at hα ⊢
    have hβ : β < Ordinal.omega 1 := lt_of_lt_of_le (Order.lt_succ β) (le_of_lt hα)
    rw [scottFormula_succ]
    -- Goal: ((scottFormula a β ⊓ einf ...) ⊓ forallLastVar ...).qrank ≤ Order.succ β
    -- `⊓` is `Min.min` = `BoundedFormulaω.and`, unfold and use qrank_and
    show (BoundedFormulaω.and _ _).qrank ≤ _
    rw [qrank_and]
    apply max_le
    · -- (scottFormula a β ⊓ einf (fun m => existsLastVar ...)).qrank ≤ succ β
      show (BoundedFormulaω.and _ _).qrank ≤ _
      rw [qrank_and]
      apply max_le
      · -- scottFormula a β has qrank ≤ β ≤ succ β
        exact le_trans (ih a hβ) (Order.le_succ β)
      · -- einf (fun m => existsLastVar (scottFormula (snoc a m) β))
        -- qrank = sup_m (qrank(scottFormula(snoc a m) β) + 1)
        simp only [qrank_einf, qrank_existsLastVar]
        rw [Order.succ_eq_add_one]
        apply Ordinal.iSup_le; intro m
        exact add_le_add_left (ih (Fin.snoc a m) hβ) 1
    · -- forallLastVar (esup (fun m => scottFormula (snoc a m) β))
      -- qrank = qrank(esup ...) + 1 = (sup_m qrank(scottFormula(snoc a m) β)) + 1
      simp only [qrank_forallLastVar, qrank_esup]
      rw [Order.succ_eq_add_one]
      exact add_le_add_left (Ordinal.iSup_le fun m => ih (Fin.snoc a m) hβ) 1
  | limit β hβlimit ih =>
    unfold scottFormula
    rw [Ordinal.limitRecOn_limit _ _ _ _ hβlimit]
    simp only [hα, dite_true]
    simp only [Formulaω.qrank, qrank_einf]
    apply Ordinal.iSup_le; intro ⟨γ, hγ⟩
    exact le_trans (ih γ hγ a (lt_trans hγ hα)) (le_of_lt hγ)

omit [Countable (Σ l, L.Relations l)] in
/-- BF-equivalence at level α implies agreement on Lω₁ω formulas of quantifier rank ≤ α.

This is the carrier-`ℕ` case of the forward direction of the Karp lemma
(`BFEquiv_implies_agreeQR`). There is no embedding step: `L.Formulaω` *is*
`L.BoundedFormulaInf ℕ` and the ω rank *is* the carrier-generic rank, so specializing the
carrier is the whole proof. -/
theorem BFEquiv_implies_agree_formulas_omega {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    {n : ℕ} (a : Fin n → M) (b : Fin n → N)
    (α : Ordinal) (_hα : α < Ordinal.omega 1) :
    BFEquiv (L := L) α n a b →
    ∀ (φ : L.Formulaω (Fin n)), φ.qrank ≤ α →
      (Formulaω.Realize φ a ↔ Formulaω.Realize φ b) := by
  intro hBF φ hφ
  exact BFEquiv_implies_agreeQR α a b hBF φ hφ

omit [L.IsRelational] in
/-- Agreement on all Lω₁ω formulas of quantifier rank ≤ α implies BF-equivalence.

This direction uses the Scott formula: if all rank-≤-α formulas agree, then in particular
the Scott formula at level α agrees, which by `realize_scottFormula_iff_BFEquiv` gives
BFEquiv at level α. -/
theorem agree_formulas_omega_implies_BFEquiv {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    {n : ℕ} (a : Fin n → M) (b : Fin n → N)
    (α : Ordinal) (hα : α < Ordinal.omega 1) :
    (∀ (φ : L.Formulaω (Fin n)), φ.qrank ≤ α →
      (Formulaω.Realize φ a ↔ Formulaω.Realize φ b)) →
    BFEquiv (L := L) α n a b := by
  intro hAgree
  -- The Scott formula at level α has qrank ≤ α
  have hqr := scottFormula_qrank_le (L := L) a α hα
  -- M satisfies its own Scott formula (by BFEquiv.refl)
  have hRealize : Formulaω.Realize (scottFormula (L := L) a α) a :=
    (realize_scottFormula_iff_BFEquiv a a α hα).mpr (BFEquiv.refl α a)
  -- By hypothesis, b also satisfies the Scott formula
  have hRealize' := (hAgree _ hqr).mp hRealize
  -- By the fundamental correspondence, this gives BFEquiv
  exact (realize_scottFormula_iff_BFEquiv a b α hα).mp hRealize'

/-- BF-equivalence at level α between tuples is equivalent to agreement on all
Lω₁ω formulas of quantifier rank ≤ α (for α < ω₁).

This is the Lω₁ω version of the Karp lemma. -/
theorem BFEquiv_iff_agree_formulas_omega {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    {n : ℕ} (a : Fin n → M) (b : Fin n → N)
    (α : Ordinal) (hα : α < Ordinal.omega 1) :
    BFEquiv (L := L) α n a b ↔
    ∀ (φ : L.Formulaω (Fin n)), φ.qrank ≤ α →
      (Formulaω.Realize φ a ↔ Formulaω.Realize φ b) := by
  exact ⟨BFEquiv_implies_agree_formulas_omega a b α hα,
         agree_formulas_omega_implies_BFEquiv a b α hα⟩

end Language

end FirstOrder

end

end _Consolidated_001

-- Source: InfinitaryLogic.Scott.Sentence
section _Consolidated_002

/-!
# Scott Sentences

This file proves the main theorem about Scott sentences: every countable structure
in a relational countable language has a Scott sentence characterizing it up to isomorphism.

## Main Definitions

- `scottSentence`: The Scott sentence of a countable structure.

## Main Results

- `scottSentence_characterizes`: A countable structure N satisfies the Scott sentence of M
  if and only if M and N are isomorphic.

## Implementation Notes

The proof proceeds by showing:
1. High enough BF-equivalence (with the empty tuple) implies `IsExtensionPair` in both directions.
2. `IsExtensionPair` in both directions between countable structures implies isomorphism
   (using mathlib's `equiv_between_cg`).
3. The Scott formula at the stabilization ordinal captures exactly this.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal BoundedFormulaω Substructure

-- We fix the ordinal universe to avoid metavariable issues
-- In practice, we typically work with Ordinal.{0}

/-! ### Helper definitions to reduce repetition -/

/-- BFEquiv at the empty tuple level. This is the key semantic predicate for Scott sentences. -/
abbrev BFEquiv0 (M : Type w) (N : Type w') [L.Structure M] [L.Structure N] (α : Ordinal) : Prop :=
  BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)

/-- The ordinal α stabilizes for M if BFEquiv0 at level α characterizes isomorphism
with M among all countable structures of the same type. -/
def StabilizesAt (M : Type w) [L.Structure M] (α : Ordinal) : Prop :=
  ∀ (N : Type w) [L.Structure N] [Countable N], BFEquiv0 (L := L) M N α ↔ Nonempty (M ≃[L] N)

/-- BFEquiv α on n-tuples from M equals BFEquiv (succ α) for all countable N.
This captures when the BFEquiv relation has stopped distinguishing tuples at level α. -/
def StabilizesForTuples (M : Type w) [L.Structure M] (α : Ordinal) (n : ℕ) : Prop :=
  ∀ (N : Type w) [L.Structure N] [Countable N] (a : Fin n → M) (b : Fin n → N),
    BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) (Order.succ α) n a b

/-- All tuple sizes stabilize at α. This is the key condition for the back-and-forth
argument to yield an isomorphism. -/
def StabilizesCompletely (M : Type w) [L.Structure M] (α : Ordinal) : Prop :=
  ∀ n : ℕ, StabilizesForTuples (L := L) M α n

/-- Strong stabilization: BFEquiv is constant for all β ≥ α.
This is a priori stronger than `StabilizesForTuples` (which only compares α to succ α),
but the two are equivalent. The strong form is more convenient for upgrading BFEquiv
to arbitrary higher ordinals. -/
def StrongStabilizesForTuples (M : Type w) [L.Structure M] (α : Ordinal) (n : ℕ) : Prop :=
  ∀ (N : Type w) [L.Structure N] [Countable N] (a : Fin n → M) (b : Fin n → N)
    (β : Ordinal), α ≤ β → (BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) β n a b)

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Strong stabilization implies weak stabilization (take β = succ α). -/
theorem StrongStabilizesForTuples.toStabilizesForTuples {M : Type w} [L.Structure M]
    {α : Ordinal} {n : ℕ} (h : StrongStabilizesForTuples (L := L) M α n) :
    StabilizesForTuples (L := L) M α n := by
  intro N _ _ a b
  exact h N a b (Order.succ α) (Order.le_succ α)

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- An isomorphism induces BF-equivalence at all ordinal levels. -/
theorem equiv_implies_BFEquiv {M N : Type w} [L.Structure M] [L.Structure N]
    (e : M ≃[L] N) (α : Ordinal) (n : ℕ) (a : Fin n → M) :
    BFEquiv (L := L) α n a (e ∘ a) := by
  induction α using Ordinal.limitRecOn generalizing n a with
  | zero =>
    rw [BFEquiv.zero]
    intro idx
    cases idx with
    | eq i j =>
      simp only [AtomicIdx.holds, Function.comp_apply]
      exact ⟨congrArg e, fun h => e.injective h⟩
    | rel R f =>
      simp only [AtomicIdx.holds, Function.comp_assoc]
      exact (e.map_rel R (a ∘ f)).symm
  | add_one β ih =>
    rw [← Order.succ_eq_add_one, BFEquiv.succ]
    refine ⟨ih n a, ?_, ?_⟩
    · intro m
      use e m
      rw [← Fin.comp_snoc]
      exact ih (n + 1) (Fin.snoc a m)
    · intro n'
      use e.symm n'
      have h1 := ih (n + 1) (Fin.snoc a (e.symm n'))
      rwa [Fin.comp_snoc, e.apply_symm_apply] at h1
  | limit β hβ ih =>
    rw [BFEquiv.limit β hβ]
    intro γ hγ
    exact ih γ hγ n a

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- **`StabilizesAt` is invariant under isomorphism**: a level at which `BFEquiv0`
characterizes isomorphism with `M` among countable structures does so for any `M' ≃[L] M`.  No
relational or countability hypothesis on the language is used. -/
theorem stabilizesAt_of_equiv {M M' : Type w} [L.Structure M] [L.Structure M'] (e : M ≃[L] M')
    (α : Ordinal) : StabilizesAt (L := L) M α → StabilizesAt (L := L) M' α := by
  intro h N _ _
  have hMM' : BFEquiv0 (L := L) M M' α := by
    unfold BFEquiv0; rw [← comp_fin_elim0 e]; exact equiv_implies_BFEquiv e α 0 Fin.elim0
  constructor
  · intro hBF
    obtain ⟨f⟩ := (h N).mp (BFEquiv.trans hMM' hBF)
    exact ⟨f.comp e.symm⟩
  · rintro ⟨f⟩
    unfold BFEquiv0; rw [← comp_fin_elim0 f]; exact equiv_implies_BFEquiv f α 0 Fin.elim0

/-! ### Stabilization Theory

The key insight is that for countable structures, the BFEquiv equivalence classes form
a refining sequence of partitions on tuples. Since there are only countably many tuples,
this sequence must stabilize before ω₁.

**Partition Argument**: For each α, BFEquiv α defines an equivalence relation on pairs
(a, N, b) where a is an n-tuple from M and b is an n-tuple from some countable N.
As α increases, this relation becomes finer (more distinguishing). But a decreasing
chain of partitions on a countable set has cardinality at most ω, so must stabilize
at some countable ordinal.

**Key Properties of Stabilization**:
1. If StabilizesForTuples M α n, then BFEquiv α n a b ↔ BFEquiv β n a b for all β ≥ α
2. StabilizesCompletely allows the back-and-forth to close: witnesses at level α stay at level α
3. This resolves the quantifier swap issue: we don't need ω, just any stable ordinal -/

/-! Note: StabilizesForTuples for a single tuple size n does NOT propagate to higher
ordinals without also having stabilization for (n+1)-tuples. This is because BFEquiv
at successor levels involves forth/back which creates tuples of size (n+1).

The correct approach is to use StabilizesCompletely which ensures all tuple sizes
stabilize simultaneously. See BFEquiv_upgrade_at_stabilization. -/

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Self-stabilization: BFEquiv α on n-tuples from M vs M equals BFEquiv (succ α)
for all n. This is weaker than `StabilizesCompletely` which requires the iff
to hold for all countable N, not just M itself. -/
def SelfStabilizesCompletely (M : Type w) [L.Structure M] (α : Ordinal) : Prop :=
  ∀ (n : ℕ) (a a' : Fin n → M),
    BFEquiv (L := L) α n a a' ↔ BFEquiv (L := L) (Order.succ α) n a a'

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- **Upgrade at a self-stabilization level**: if `M` self-stabilizes completely at `α₀`, then
back-and-forth equivalence at `α₀` of two tuples of `M` persists to every level `β ≥ α₀`.  The
one-structure counterpart of `BFEquiv_upgrade_at_stabilization`; the ordinals and the carrier
live in arbitrary universes, and no countability is assumed. -/
theorem BFEquiv_upgrade_at_selfStabilization {M : Type w} [L.Structure M] {α₀ : Ordinal}
    (hstab : SelfStabilizesCompletely (L := L) M α₀) {n : ℕ} {a a' : Fin n → M}
    (h : BFEquiv (L := L) α₀ n a a') (β : Ordinal) (hβ : α₀ ≤ β) :
    BFEquiv (L := L) β n a a' := by
  induction β using Ordinal.limitRecOn generalizing n a a' with
  | zero => rwa [le_antisymm hβ bot_le] at h
  | add_one γ ih =>
    rw [← Order.succ_eq_add_one] at hβ ⊢
    rcases hβ.lt_or_eq with hlt | heq
    · rw [Order.lt_succ_iff] at hlt
      have h_succ := (hstab n a a').mp h
      rw [BFEquiv.succ]
      refine ⟨ih h hlt, fun m ↦ ?_, fun m' ↦ ?_⟩
      · obtain ⟨m', hm'⟩ := BFEquiv.forth h_succ m
        exact ⟨m', ih hm' hlt⟩
      · obtain ⟨m, hm⟩ := BFEquiv.back h_succ m'
        exact ⟨m, ih hm hlt⟩
    · exact heq ▸ h
  | limit β hlim ih =>
    rw [BFEquiv.limit β hlim]
    intro γ hγ
    exact (le_or_gt α₀ γ).elim (ih γ hγ h) fun hαγ ↦ BFEquiv.monotone hαγ.le h

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- At a complete stabilization ordinal, BFEquiv upgrades to all higher ordinals.
This is the key lemma that resolves the quantifier swap problem.

The proof proceeds by ordinal induction on β. The key insight is that at stabilization,
forth/back witnesses stay at level α, so we can upgrade them along with the base BFEquiv. -/
theorem BFEquiv_upgrade_at_stabilization {M N : Type w} [L.Structure M] [L.Structure N]
    [Countable N]
    {α : Ordinal} (hstab : StabilizesCompletely (L := L) M α)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (h : BFEquiv (L := L) α n a b) (β : Ordinal) (hβ : α ≤ β) :
    BFEquiv (L := L) β n a b := by
  induction β using Ordinal.limitRecOn generalizing n a b with
  | zero => rwa [le_antisymm hβ bot_le] at h
  | add_one γ ih =>
    rw [← Order.succ_eq_add_one] at hβ ⊢
    rw [BFEquiv.succ]
    rcases hβ.lt_or_eq with hlt | heq
    · rw [Order.lt_succ_iff] at hlt
      have hγ := @ih n a b h hlt
      have h_succ := (hstab n N a b).mp h
      refine ⟨hγ, fun m => ?_, fun n' => ?_⟩
      · obtain ⟨n', hn'⟩ := BFEquiv.forth h_succ m
        exact ⟨n', @ih (n + 1) (Fin.snoc a m) (Fin.snoc b n') hn' hlt⟩
      · obtain ⟨m, hm⟩ := BFEquiv.back h_succ n'
        exact ⟨m, @ih (n + 1) (Fin.snoc a m) (Fin.snoc b n') hm hlt⟩
    · subst heq; exact (BFEquiv.succ γ a b).mp h
  | limit β hβlimit ih =>
    rw [BFEquiv.limit β hβlimit]
    intro γ hγ
    by_cases hαγ : α ≤ γ
    · exact @ih γ hγ n a b h hαγ
    · exact BFEquiv.monotone (le_of_lt (not_le.mp hαγ)) h

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- `StabilizesCompletely` implies `StrongStabilizesForTuples` for all tuple sizes.
This is the key property that allows upgrading BFEquiv to arbitrary higher ordinals.
This is essentially a restatement of `BFEquiv_upgrade_at_stabilization` in terms of
`StrongStabilizesForTuples`. -/
theorem StabilizesCompletely.toStrongStabilizesForTuples {M : Type w} [L.Structure M]
    {α : Ordinal} (hstab : StabilizesCompletely (L := L) M α) (n : ℕ) :
    StrongStabilizesForTuples (L := L) M α n := by
  intro N _ _ a b β hαβ
  exact ⟨fun h => BFEquiv_upgrade_at_stabilization hstab h β hαβ, BFEquiv.monotone hαβ⟩

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- **Downward propagation**: If (n+1)-tuples have full stabilization at α, then n-tuples
have full stabilization at succ α.

The key insight: BFEquiv (succ(succ α)) n a b requires BFEquiv (succ α) n a b plus
forth/back at level succ α. The forth/back at succ α involves BFEquiv (succ α) (n+1),
which by the (n+1)-stabilization hypothesis equals BFEquiv α (n+1). But BFEquiv (succ α) n a b
already implies forth/back involving BFEquiv α (n+1) (from the succ definition). So the
additional forth/back at succ α adds no new information, giving the iff. -/
theorem StabilizesForTuples.downward_propagation
    {M : Type w} [L.Structure M]
    {α : Ordinal} {n : ℕ}
    (hstab : StabilizesForTuples (L := L) M α (n + 1)) :
    StabilizesForTuples (L := L) M (Order.succ α) n := by
  intro N _ _ a b
  constructor
  · intro hBF
    rw [BFEquiv.succ]
    refine ⟨hBF, fun m => ?_, fun n' => ?_⟩
    · obtain ⟨n', hn'⟩ := BFEquiv.forth hBF m
      exact ⟨n', (hstab N (Fin.snoc a m) (Fin.snoc b n')).mp hn'⟩
    · obtain ⟨m, hm⟩ := BFEquiv.back hBF n'
      exact ⟨m, (hstab N (Fin.snoc a m) (Fin.snoc b n')).mp hm⟩
  · exact BFEquiv.of_succ

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- For countable M, there exists α < ω₁ where all tuple sizes self-stabilize
(BFEquiv α n a a' ↔ BFEquiv (succ α) n a a' for all n and all a, a' : Fin n → M).

**Proof idea**: For each triple (n, a, a'), the sequence α ↦ BFEquiv α n a a' is
antitone (by `BFEquiv.monotone`). Define the "change ordinal" as
`sInf {γ | ¬BFEquiv γ n a a'}` when this set is nonempty; this is the ordinal where
the truth value permanently drops from True to False. For α past the change ordinal,
both BFEquiv α and BFEquiv (succ α) are False, so the iff holds. If the change ordinal
does not exist (BFEquiv is True everywhere) or is ≥ ω₁, then for any α < ω₁ with
succ α < ω₁, both sides are True.

Take globalStab = sup of all change ordinals that are < ω₁ (one per triple).
By countability of the sigma type and regularity of ω₁, globalStab < ω₁.
At globalStab, for each triple, either the change ordinal is ≤ globalStab (both sides
False) or > globalStab (both sides True since succ globalStab < ω₁). -/

theorem exists_complete_self_stabilization (M : Type w) [L.Structure M] [Countable M] :
    ∃ α < (Ordinal.omega 1 : Ordinal.{0}), SelfStabilizesCompletely (L := L) M α := by
  -- For each triple (n, a, a'), define the "change ordinal":
  -- the first level where BFEquiv fails, or 0 if it never fails below ω₁.
  -- We collect an ordinal < ω₁ for each triple such that globalStab past all of them works.
  -- The key: for each triple, either BFEquiv fails at some γ < ω₁ (contribute γ to sup)
  -- or BFEquiv holds at all levels < ω₁ (contribute 0 to sup).
  -- At globalStab = sup + 1:
  --   Failing triples: change ordinal ≤ γ ≤ globalStab, so both sides False, iff holds.
  --   Non-failing triples: BFEquiv True at all < ω₁, and succ globalStab < ω₁, so both True.
  --
  -- Step 1: For each triple, extract a "bound ordinal" < ω₁
  have hTriple : ∀ (t : Σ n, (Fin n → M) × (Fin n → M)),
      ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
        ∀ α, γ ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
          (BFEquiv (L := L) α t.1 t.2.1 t.2.2 ↔ BFEquiv (L :=
              L) (Order.succ α) t.1 t.2.1 t.2.2) := by
    intro ⟨n, a, a'⟩
    simp only
    by_cases hFail : ∃ β < (Ordinal.omega 1 : Ordinal.{0}), ¬BFEquiv (L := L) β n a a'
    · obtain ⟨β, hβ_lt, hβ_fail⟩ := hFail
      set S := {δ : Ordinal.{0} | ¬BFEquiv (L := L) δ n a a'}
      have hCP := csInf_mem (show S.Nonempty from ⟨β, hβ_fail⟩)
      refine ⟨sInf S, lt_of_le_of_lt (csInf_le' hβ_fail) hβ_lt, fun α hα _ _ => ?_⟩
      exact ⟨fun h => absurd h (fun hBF => hCP (BFEquiv.monotone hα hBF)),
             fun h => absurd h (fun hBF => hCP (BFEquiv.monotone hα (BFEquiv.of_succ hBF)))⟩
    · -- BFEquiv holds at all levels < ω₁
      push Not at hFail
      use 0
      refine ⟨Ordinal.omega_pos 1, ?_⟩
      intro α _ hα_lt hsucc_lt
      exact ⟨fun _ => hFail (Order.succ α) hsucc_lt, fun _ => hFail α hα_lt⟩
  -- Step 2: Extract per-triple bound ordinals
  choose boundOrd hboundOrd_lt hboundOrd_spec using hTriple
  -- Step 3: Enumerate all triples
  have : Countable (Σ n, (Fin n → M) × (Fin n → M)) := inferInstance
  -- Handle empty M
  by_cases hM_nonempty : Nonempty M
  swap
  · have : IsEmpty M := not_nonempty_iff.mp hM_nonempty
    exact ⟨0, Ordinal.omega_pos 1, fun n a a' => match n with
      | 0 => ⟨fun h0 => (BFEquiv.succ 0 a a').mpr
          ⟨h0, fun m => isEmptyElim m, fun m' => isEmptyElim m'⟩, BFEquiv.of_succ⟩
      | _ + 1 => (IsEmpty.false (a 0)).elim⟩
  have : Nonempty M := hM_nonempty
  have : Nonempty (Σ n, (Fin n → M) × (Fin n → M)) :=
    ⟨⟨0, Fin.elim0, Fin.elim0⟩⟩
  obtain ⟨enumTriples, hTriples_surj⟩ :=
    exists_surjective_nat (Σ n, (Fin n → M) × (Fin n → M))
  -- Step 4: Define globalStab as supremum + 1
  let globalStab : Ordinal.{0} := ⨆ k, boundOrd (enumTriples k) + 1
  -- Step 5: Show globalStab < ω₁
  have hGlobalLt : globalStab < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one fun k =>
      Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) (hboundOrd_lt _)
  -- Step 6: succ globalStab < ω₁ (since ω₁ is a limit ordinal)
  have hSuccGlobalLt : Order.succ globalStab < Ordinal.omega 1 :=
    Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hGlobalLt
  -- Step 7: Show globalStab satisfies SelfStabilizesCompletely
  use globalStab, hGlobalLt
  intro n a a'
  obtain ⟨k, hk⟩ := hTriples_surj ⟨n, a, a'⟩
  have hBdd : BddAbove (Set.range fun k => boundOrd (enumTriples k) + 1) :=
    ⟨Ordinal.omega 1, fun _ ⟨m, hm⟩ => hm ▸ le_of_lt
      (Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) (hboundOrd_lt _))⟩
  have hbound_le : boundOrd ⟨n, a, a'⟩ ≤ globalStab :=
    le_trans (Order.le_succ _) (hk ▸ le_ciSup hBdd k)
  exact hboundOrd_spec ⟨n, a, a'⟩ globalStab hbound_le hGlobalLt hSuccGlobalLt

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- For countable M and N, BFEquiv at all ordinals below ω₁ implies BFEquiv at all ordinals.

The key step uses a sup + regularity argument: for FORTH (or BACK) at any ordinal β,
we need to find a witness n' (or m). By contradiction: if no witness works, each candidate
fails at some ordinal α_{candidate} < ω₁. Taking the sup over a countable enumeration
(which is < ω₁ by regularity since cof(ω₁) = ω₁ > ω) gives a level where the
forth/back condition does produce a witness, contradicting the assumed failure.

The enumeration via `exists_surjective_nat` avoids universe issues (both M and N may live
in arbitrary universes, but ℕ → Ordinal.{0} can always be bounded by
`iSup_sequence_lt_omega_one`). -/
private theorem BFEquiv_all_countable_ordinals_implies_all
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (h : ∀ α < (Ordinal.omega 1 : Ordinal.{0}), BFEquiv (L := L) α n a b) :
    ∀ α : Ordinal.{0}, BFEquiv (L := L) α n a b := by
  intro α
  induction α using Ordinal.limitRecOn generalizing n a b with
  | zero => exact h 0 (Ordinal.omega_pos 1)
  | add_one β ih =>
    rw [← Order.succ_eq_add_one, BFEquiv.succ]
    have hβ : BFEquiv (L := L) β n a b := ih (fun γ hγ => h γ hγ)
    refine ⟨hβ, ?_, ?_⟩
    · -- Forth: for each m : M, ∃ n' : N, BFEquiv β (n+1) (snoc a m) (snoc b n')
      intro m
      by_contra h_no
      push Not at h_no
      -- If N is empty, BFEquiv at succ level requires forth, giving ∃ n' : N which is False
      by_cases hN : IsEmpty N
      · have hsucc0_lt : Order.succ 0 < Ordinal.omega 1 :=
          Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) (Ordinal.omega_pos 1)
        exact hN.false (BFEquiv.forth (h _ hsucc0_lt) m).choose
      · rw [not_isEmpty_iff] at hN; have := hN
        choose αbad hαbad_lt hαbad_fail using show ∀ n' : N, ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
            ¬BFEquiv (L := L) γ (n + 1) (Fin.snoc a m) (Fin.snoc b n') from
          fun n' => by_contra fun hall => h_no n' (ih
              (fun γ hγ => by push Not at hall; exact hall γ hγ))
        obtain ⟨enum, henum⟩ := exists_surjective_nat N
        let αbad_seq := αbad ∘ enum
        have hbdd : BddAbove (Set.range αbad_seq) :=
          ⟨Ordinal.omega 1, fun _ ⟨k, hk⟩ => hk ▸ le_of_lt (hαbad_lt _)⟩
        have hS_lt : (⨆ k, αbad_seq k) < Ordinal.omega 1 := by
          exact Ordinal.iSup_lt_omega_one fun k => hαbad_lt _
        obtain ⟨n'₀, hn'₀⟩ := BFEquiv.forth
          (h _ (Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hS_lt)) m
        exact hαbad_fail n'₀ (BFEquiv.monotone
          (let ⟨k, hk⟩ := henum n'₀; hk ▸ le_ciSup hbdd k) hn'₀)
    · intro n'
      by_contra h_no
      push Not at h_no
      by_cases hM : IsEmpty M
      · exact hM.false (BFEquiv.back (h _ (Order.IsSuccLimit.succ_lt
          (Cardinal.isSuccLimit_omega 1) (Ordinal.omega_pos 1))) n').choose
      · rw [not_isEmpty_iff] at hM; have := hM
        choose αbad hαbad_lt hαbad_fail using show ∀ m : M, ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
            ¬BFEquiv (L := L) γ (n + 1) (Fin.snoc a m) (Fin.snoc b n') from
          fun m => by_contra fun hall => h_no m (ih
              (fun γ hγ => by push Not at hall; exact hall γ hγ))
        obtain ⟨enum, henum⟩ := exists_surjective_nat M
        let αbad_seq := αbad ∘ enum
        have hbdd : BddAbove (Set.range αbad_seq) :=
          ⟨Ordinal.omega 1, fun _ ⟨k, hk⟩ => hk ▸ le_of_lt (hαbad_lt _)⟩
        have hS_lt : (⨆ k, αbad_seq k) < Ordinal.omega 1 := by
          exact Ordinal.iSup_lt_omega_one fun k => hαbad_lt _
        obtain ⟨m₀, hm₀⟩ := BFEquiv.back
          (h _ (Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hS_lt)) n'
        exact hαbad_fail m₀ (BFEquiv.monotone
          (let ⟨k, hk⟩ := henum m₀; hk ▸ le_ciSup hbdd k) hm₀)
  | limit β hβlimit ih =>
    rw [BFEquiv.limit β hβlimit]
    intro γ hγ
    exact ih γ hγ (fun δ hδ => h δ hδ)

/-! ### Countable intersection and BFEquiv-to-PotentialIso lemmas -/

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- A decreasing ω₁-chain of nonempty subsets of a countable type has nonempty intersection.

More precisely: if `S : Ordinal → Set X` where `X` is countable, `S` is antitone
(S α ⊇ S β for α ≤ β), and each `S α` is nonempty for `α < ω₁`, then
`⋂ α < ω₁, S α` is nonempty.

**Proof**: For each `x ∈ S 0`, define `d(x) = sInf {α | x ∉ S α}` (the "departure ordinal").
If all `d(x) < ω₁`, then `sup {d(x)} < ω₁` by regularity of ω₁ and countability of X.
Let `γ = sup {d(x)}`. Then `S γ = ∅` (every element has departed), contradicting nonemptiness.
So some `x` has `d(x) ≥ ω₁`, meaning `x ∈ S α` for all `α < ω₁`. -/
theorem nonempty_iInter_of_antitone_of_nonempty {X : Type*} [Countable X]
    (S : Ordinal.{0} → Set X) (hAnti : Antitone S)
    (hNonempty : ∀ α < (Ordinal.omega 1 : Ordinal.{0}), (S α).Nonempty) :
    (⋂ α ∈ Set.Iio (Ordinal.omega 1 : Ordinal.{0}), S α).Nonempty := by
  classical
  -- For each x, define d(x) = sInf {α | x ∉ S α} (possibly = 0 if x ∉ S 0)
  -- If d(x) ≥ ω₁ for some x, then x ∈ S α for all α < ω₁ and we're done.
  by_contra hEmpty
  rw [Set.not_nonempty_iff_eq_empty] at hEmpty
  -- Every x eventually departs: for every x ∈ S 0, ∃ α < ω₁ with x ∉ S α
  have hAllDepart : ∀ x ∈ S 0, ∃ α < (Ordinal.omega 1 : Ordinal.{0}), x ∉ S α := by
    intro x hx0
    by_contra hall
    push Not at hall
    -- x ∈ S α for all α < ω₁
    have hxmem : x ∈ ⋂ α ∈ Set.Iio (Ordinal.omega 1 : Ordinal.{0}), S α := by
      simp only [Set.mem_iInter, Set.mem_Iio]
      exact fun α hα => hall α hα
    rw [hEmpty] at hxmem
    exact hxmem
  -- For each x ∈ S 0, choose a departure ordinal < ω₁
  have hS0nonempty : (S 0).Nonempty := hNonempty 0 (Ordinal.omega_pos 1)
  -- Get departure ordinals for ALL elements (set to 0 for x ∉ S 0)
  let depart : X → Ordinal.{0} := fun x =>
    if hx : x ∈ S 0 then (hAllDepart x hx).choose else 0
  have hdepart_lt : ∀ x ∈ S 0, depart x < Ordinal.omega 1 := by
    intro x hx
    simp only [depart]
    rw [dite_eq_left hx]
    exact (hAllDepart x hx).choose_spec.1
  have hdepart_spec : ∀ x ∈ S 0, x ∉ S (depart x) := by
    intro x hx
    simp only [depart]
    rw [dite_eq_left hx]
    exact (hAllDepart x hx).choose_spec.2
  -- Enumerate X (or rather S 0)
  -- Take sup of departure ordinals over all of X
  -- Enumerate X via ℕ to use iSup_sequence_lt_omega_one
  by_cases hX : IsEmpty X
  · -- If X is empty, S 0 = ∅, contradicting nonemptiness
    exact absurd (hNonempty 0 (Ordinal.omega_pos 1)) (by
      rw [Set.not_nonempty_iff_eq_empty, Set.eq_empty_iff_forall_notMem]
      intro x; exact hX.elim x)
  rw [not_isEmpty_iff] at hX; have := hX
  obtain ⟨enum, henum⟩ := exists_surjective_nat X
  -- Compose depart with enum to get ℕ → Ordinal.{0}
  let depart_seq : ℕ → Ordinal.{0} := depart ∘ enum
  have hdepart_seq_lt : ∀ k, depart_seq k < (Cardinal.aleph 1).ord := by
    intro k
    rw [Cardinal.ord_aleph]
    by_cases hx : enum k ∈ S 0
    · exact hdepart_lt (enum k) hx
    · show depart (enum k) < _
      simp only [depart]
      rw [dite_eq_right hx]
      exact Ordinal.omega_pos 1
  have hSup_lt : (⨆ k, depart_seq k) < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one fun k => by rw [← Cardinal.ord_aleph]; exact hdepart_seq_lt k
  have hBdd_seq : BddAbove (Set.range depart_seq) :=
    ⟨Ordinal.omega 1, fun _ ⟨k, hk⟩ => hk ▸ le_of_lt
      (by rw [Cardinal.ord_aleph] at hdepart_seq_lt; exact hdepart_seq_lt k)⟩
  have hle_sup : ∀ x : X, depart x ≤ ⨆ k, depart_seq k := by
    intro x
    obtain ⟨k, hk⟩ := henum x
    calc depart x = depart (enum k) := by rw [hk]
      _ = depart_seq k := rfl
      _ ≤ ⨆ k, depart_seq k := le_ciSup hBdd_seq k
  -- S (iSup depart_seq) is nonempty
  obtain ⟨x, hx⟩ := hNonempty (⨆ k, depart_seq k) hSup_lt
  -- x ∈ S (iSup depart_seq) ⊆ S 0
  have hx0 : x ∈ S 0 := hAnti bot_le hx
  -- But depart x ≤ iSup depart_seq, so S (iSup ...) ⊆ S (depart x)
  -- And x ∉ S (depart x), contradiction
  exact hdepart_spec x hx0 (hAnti (hle_sup x) hx)

omit [Countable (Σ l, L.Relations l)] in
/-- If two countable structures are BF-equivalent at all ordinal levels below ω₁
(for the empty tuple), then there exists a potential isomorphism between them,
and hence they are isomorphic.

**Proof**: Define the family
`F = {(k, a, b) | ∀ α < ω₁, BFEquiv α k a b}`.
This family contains the empty tuple (by hypothesis) and is compatible (BFEquiv 0 gives
SameAtomicType). For the forth property: given (k, a, b) ∈ F and m : M, for each α < ω₁,
from BFEquiv (succ α) k a b (since succ α < ω₁ by regularity), BFEquiv.forth gives
n'_α with BFEquiv α (k+1) (snoc a m) (snoc b n'_α). The sets
`S_α = {n' ∈ N | BFEquiv α (k+1) (snoc a m) (snoc b n')}` form a decreasing chain
(by BFEquiv.monotone) of nonempty subsets of the countable type N.
By `nonempty_iInter_of_antitone_of_nonempty`, ∃ n' in the intersection, giving
BFEquiv α (k+1) (snoc a m) (snoc b n') for all α < ω₁. The back property is symmetric.

The result then follows from `PotentialIso.countable_toEquiv`. -/
theorem BFEquiv_below_omega1_implies_potentialIso
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    (h : ∀ α < (Ordinal.omega 1 : Ordinal.{0}),
      BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)) :
    Nonempty (PotentialIso L M N) := by
  -- Define the family: tuples that are BF-equivalent at ALL levels < ω₁
  let F : Set (Σ n : ℕ, (Fin n → M) × (Fin n → N)) :=
    { p | ∀ α < (Ordinal.omega 1 : Ordinal.{0}), BFEquiv (L := L) α p.1 p.2.1 p.2.2 }
  -- empty_mem: by hypothesis
  have hempty : ⟨0, Fin.elim0, Fin.elim0⟩ ∈ F := h
  -- compatible: BFEquiv 0 gives SameAtomicType
  have hcompat : ∀ p ∈ F, SameAtomicType (L := L) p.2.1 p.2.2 := by
    intro p hp
    exact (BFEquiv.zero p.2.1 p.2.2).mp (hp 0 (Ordinal.omega_pos 1))
  -- forth: use the countable intersection lemma
  have hforth : ∀ p ∈ F, ∀ m : M, ∃ n' : N,
      ⟨p.1 + 1, Fin.snoc p.2.1 m, Fin.snoc p.2.2 n'⟩ ∈ F := by
    intro ⟨k, a, b⟩ hp m
    simp only [Set.mem_ofPred_eq, F] at hp ⊢
    -- For each α < ω₁, succ α < ω₁ (ω₁ is a limit), so BFEquiv (succ α) k a b holds.
    -- By forth, ∃ n'_α with BFEquiv α (k+1) (snoc a m) (snoc b n'_α).
    -- Define S_α = {n' | BFEquiv α (k+1) (snoc a m) (snoc b n')}
    let S : Ordinal.{0} → Set N := fun α =>
      { n' | BFEquiv (L := L) α (k + 1) (Fin.snoc a m) (Fin.snoc b n') }
    -- S is antitone
    have hAnti : Antitone S := by
      intro α β hαβ n' hn'
      simp only [Set.mem_ofPred_eq, S] at hn' ⊢
      exact BFEquiv.monotone hαβ hn'
    -- Each S α is nonempty for α < ω₁
    have hNonempty : ∀ α < (Ordinal.omega 1 : Ordinal.{0}), (S α).Nonempty := by
      intro α hα
      have hsucc_lt : Order.succ α < Ordinal.omega 1 :=
        Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hα
      obtain ⟨n', hn'⟩ := BFEquiv.forth (hp (Order.succ α) hsucc_lt) m
      exact ⟨n', hn'⟩
    -- By countable intersection lemma
    obtain ⟨n', hn'⟩ := nonempty_iInter_of_antitone_of_nonempty S hAnti hNonempty
    simp only [Set.mem_iInter, Set.mem_Iio, Set.mem_ofPred_eq, S] at hn'
    exact ⟨n', hn'⟩
  -- back: symmetric argument
  have hback : ∀ p ∈ F, ∀ n' : N, ∃ m : M,
      ⟨p.1 + 1, Fin.snoc p.2.1 m, Fin.snoc p.2.2 n'⟩ ∈ F := by
    intro ⟨k, a, b⟩ hp n'
    simp only [Set.mem_ofPred_eq, F] at hp ⊢
    let S : Ordinal.{0} → Set M := fun α =>
      { m | BFEquiv (L := L) α (k + 1) (Fin.snoc a m) (Fin.snoc b n') }
    have hAnti : Antitone S := by
      intro α β hαβ m hm
      simp only [Set.mem_ofPred_eq, S] at hm ⊢
      exact BFEquiv.monotone hαβ hm
    have hNonempty : ∀ α < (Ordinal.omega 1 : Ordinal.{0}), (S α).Nonempty := by
      intro α hα
      have hsucc_lt : Order.succ α < Ordinal.omega 1 :=
        Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hα
      obtain ⟨m, hm⟩ := BFEquiv.back (hp (Order.succ α) hsucc_lt) n'
      exact ⟨m, hm⟩
    obtain ⟨m, hm⟩ := nonempty_iInter_of_antitone_of_nonempty S hAnti hNonempty
    simp only [Set.mem_iInter, Set.mem_Iio, Set.mem_ofPred_eq, S] at hm
    exact ⟨m, hm⟩
  exact ⟨PotentialIso.mk F hempty hcompat hforth hback⟩

omit [Countable (Σ l, L.Relations l)] in
/-- Corollary: If BFEquiv at all levels below ω₁ for empty tuples between countable structures,
then they are isomorphic. Combines `BFEquiv_below_omega1_implies_potentialIso` with
`PotentialIso.countable_toEquiv`. -/
theorem BFEquiv_below_omega1_implies_iso
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    (h : ∀ α < (Ordinal.omega 1 : Ordinal.{0}),
      BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)) :
    Nonempty (M ≃[L] N) := by
  obtain ⟨P⟩ := BFEquiv_below_omega1_implies_potentialIso (L := L) h
  exact P.countable_toEquiv

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Strong stabilization from the extension iff: if the iff holds at all `α ≥ γ` for a
specific (n+1)-tuple, then BFEquiv at `γ` implies BFEquiv at all higher levels. -/
private theorem BFEquiv_upgrade_from_iff
    {M : Type w} [L.Structure M]
    {N : Type w} [L.Structure N] [Countable N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (γ : Ordinal.{0}) (_hγ_lt : γ < Ordinal.omega 1)
    (hiff : ∀ α, γ ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
        (BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) (Order.succ α) n a b))
    (hBF : BFEquiv (L := L) γ n a b) :
    ∀ β, γ ≤ β → β < Ordinal.omega 1 → BFEquiv (L := L) β n a b := by
  intro β hβ_ge hβ_lt
  induction β using Ordinal.limitRecOn with
  | zero => exact BFEquiv.monotone bot_le hBF
  | add_one δ ih =>
    rw [← Order.succ_eq_add_one] at hβ_ge hβ_lt ⊢
    rcases hβ_ge.lt_or_eq with hlt | heq
    · rw [Order.lt_succ_iff] at hlt
      have hδ_lt := lt_of_lt_of_le (Order.lt_succ δ) (le_of_lt hβ_lt)
      exact (hiff δ hlt hδ_lt hβ_lt).mp (ih hlt hδ_lt)
    · rw [← heq]; exact hBF
  | limit lim hlim ih =>
    rw [BFEquiv.limit lim hlim]
    intro δ hδ
    by_cases hge : γ ≤ δ
    · exact ih δ hδ hge (lt_trans hδ hβ_lt)
    · push Not at hge
      exact BFEquiv.monotone (le_of_lt hge) hBF

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Per-tuple stabilization from extensions: if each (n+1)-extension `(Fin.snoc a m)` has
a stabilization bound `γ m` (the iff `BFEquiv α ↔ BFEquiv (succ α)` holds for all `α ≥ γ m`
and all countable `(N, b)`), then `(n, a)` itself has a stabilization bound at
`Order.succ S` where `S = sup_m (γ m)`.

The key insight: at the (n+1)-level, the extension iff gives strong stabilization
(BFEquiv constant past `γ m`). So the forth/back witness sets stabilize: for `β ≥ γ m`,
the set of valid witnesses is the same as at `γ m`. This handles both successor `α`
(witnesses from forth/back at `δ ≥ S`) and limit `α` (intersection of stabilized sets). -/
private theorem per_tuple_stabilization_from_extensions
    {M : Type w} [L.Structure M]
    {n : ℕ} {a : Fin n → M}
    (γ : M → Ordinal.{0})
    (hγ : ∀ m, ∀ α, γ m ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
      ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin (n + 1) → N),
        (BFEquiv (L := L) α (n + 1) (Fin.snoc a m) b ↔
         BFEquiv (L := L) (Order.succ α) (n + 1) (Fin.snoc a m) b))
    (hγ_lt : ∀ m, γ m < Ordinal.omega 1)
    (S : Ordinal.{0}) (hS : ∀ m, γ m ≤ S)
    (_hS_lt : S < Ordinal.omega 1) :
    ∀ α, Order.succ S ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
      ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
        (BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) (Order.succ α) n a b) := by
  -- Helper: the extension iff for (snoc a m) gives strong stabilization:
  -- BFEquiv (γ m) (n+1) (snoc a m) c implies BFEquiv β (n+1) (snoc a m) c for all β ≥ γ m.
  have hstrong : ∀ (m : M) (N' : Type w) [L.Structure N'] [Countable N']
      (c : Fin (n + 1) → N'),
      BFEquiv (L := L) (γ m) (n + 1) (Fin.snoc a m) c →
      ∀ β, γ m ≤ β → β < Ordinal.omega 1 →
        BFEquiv (L := L) β (n + 1) (Fin.snoc a m) c := by
    intro m N' _ _ c hc β hβ hβ_lt
    exact BFEquiv_upgrade_from_iff (γ m) (hγ_lt m)
      (fun α hα hα_lt hsucc_lt => hγ m α hα hα_lt hsucc_lt N' c) hc β hβ hβ_lt
  intro α hα_ge hα_lt hsucc_lt N instN instCN b
  constructor
  · -- Forward: BFEquiv α n a b → BFEquiv (succ α) n a b
    intro hBF
    rw [BFEquiv.succ]
    refine ⟨hBF, ?_, ?_⟩
    · -- Forth at α: for m, ∃ n', BFEquiv α (n+1) (snoc a m) (snoc b n')
      intro m
      -- Get a witness from a level below α where we have BFEquiv (succ _)
      -- BFEquiv (succ S) n a b holds (since succ S ≤ α, monotonicity)
      have hBF_succS : BFEquiv (L := L) (Order.succ S) n a b :=
        BFEquiv.monotone hα_ge hBF
      -- Forth at S gives n' with BFEquiv S (n+1) (snoc a m) (snoc b n')
      obtain ⟨n', hn'⟩ := BFEquiv.forth hBF_succS m
      -- Since S ≥ γ m: strong stabilization upgrades to BFEquiv α (n+1)
      exact ⟨n', hstrong m N (Fin.snoc b n')
        (BFEquiv.monotone (hS m) hn') α (le_trans (hS m) (Order.le_succ S |>.trans hα_ge))
        hα_lt⟩
    · -- Back at α: for n', ∃ m, BFEquiv α (n+1) (snoc a m) (snoc b n')
      intro n'
      have hBF_succS : BFEquiv (L := L) (Order.succ S) n a b :=
        BFEquiv.monotone hα_ge hBF
      obtain ⟨m₀, hm₀⟩ := BFEquiv.back hBF_succS n'
      exact ⟨m₀, hstrong m₀ N (Fin.snoc b n')
        (BFEquiv.monotone (hS m₀) hm₀) α
        (le_trans (hS m₀) (Order.le_succ S |>.trans hα_ge)) hα_lt⟩
  · exact BFEquiv.of_succ

/-! ### Refinement Descent Lemmas

These lemmas decompose refinement failures at n-tuples into refinement failures at
(n+1)-tuples at strictly smaller ordinals. They are the key infrastructure for proving
`per_tuple_stabilization_below_omega1` without relying on the `FormulaCode` bridge. -/

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- At a successor refinement ordinal `succ δ`, the failure of `BFEquiv (succ(succ δ))`
(while `BFEquiv (succ δ)` holds) produces a refinement at the (n+1)-tuple level at ordinal δ.

The proof is by contradiction: if every (n+1)-extension with `BFEquiv δ` also satisfies
`BFEquiv (succ δ)`, then we can rebuild `BFEquiv (succ(succ δ))` from the forth/back
witnesses at level δ (which come from `BFEquiv (succ δ)`), contradicting the hypothesis. -/
theorem refinement_descent_succ
    {M : Type w} [L.Structure M] {N : Type w'} [L.Structure N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    {δ : Ordinal}
    (hBF : BFEquiv (L := L) (Order.succ δ) n a b)
    (hNotBF : ¬BFEquiv (L := L) (Order.succ (Order.succ δ)) n a b) :
    ∃ m : M, ∃ n' : N,
      BFEquiv (L := L) δ (n + 1) (Fin.snoc a m) (Fin.snoc b n') ∧
      ¬BFEquiv (L := L) (Order.succ δ) (n + 1) (Fin.snoc a m) (Fin.snoc b n') := by
  by_contra h
  push Not at h
  apply hNotBF
  rw [BFEquiv.succ]
  refine ⟨hBF, ?_, ?_⟩
  · intro m
    obtain ⟨n', hn'⟩ := BFEquiv.forth hBF m
    exact ⟨n', h m n' hn'⟩
  · intro n'
    obtain ⟨m, hm⟩ := BFEquiv.back hBF n'
    exact ⟨m, h m n' hm⟩

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- If BFEquiv holds at δ but fails at α (with δ < α), there exists a refinement
ordinal ε ∈ [δ, α) where BFEquiv ε holds but BFEquiv (succ ε) fails.

This follows from well-foundedness of ordinals: the first failure ordinal above δ
must be a successor (limits can't be first failures, since BFEquiv at a limit is the
conjunction of all lower levels). -/
theorem exists_refinement_between
    {M : Type w} [L.Structure M] {N : Type w'} [L.Structure N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    {δ α : Ordinal}
    (hδα : δ < α)
    (hBFδ : BFEquiv (L := L) δ n a b)
    (hNotBFα : ¬BFEquiv (L := L) α n a b) :
    ∃ ε, δ ≤ ε ∧ ε < α ∧
      BFEquiv (L := L) ε n a b ∧
      ¬BFEquiv (L := L) (Order.succ ε) n a b := by
  set S := Set.Ioi δ ∩ {γ | ¬BFEquiv (L := L) γ n a b}
  have hne : S.Nonempty := ⟨α, hδα, hNotBFα⟩
  set β := sInf S with hβ_def
  have hβ_mem : β ∈ S := csInf_mem hne
  have hβ_gt_δ : δ < β := hβ_mem.1
  have hβ_fail : ¬BFEquiv (L := L) β n a b := hβ_mem.2
  have hβ_le_α : β ≤ α :=
    csInf_le (OrderBot.bddBelow S) (Set.mem_inter hδα hNotBFα)
  have hβ_min : ∀ γ, δ < γ → γ < β → BFEquiv (L := L) γ n a b := by
    intro γ hγδ hγβ
    by_contra h
    exact not_lt.mpr (csInf_le (OrderBot.bddBelow S) (Set.mem_inter hγδ h)) hγβ
  by_cases hβ_sl : Order.IsSuccLimit β
  · exact absurd ((BFEquiv.limit β hβ_sl a b).mpr fun γ hγ =>
      (le_or_gt γ δ).elim (fun h => BFEquiv.monotone h hBFδ) (fun h => hβ_min γ h hγ)) hβ_fail
  · have hβ_notMin : ¬IsMin β := not_isMin_of_lt (lt_of_le_of_lt bot_le hβ_gt_δ)
    have : ¬Order.IsSuccPrelimit β := fun h => hβ_sl ⟨hβ_notMin, h⟩
    rw [Order.not_isSuccPrelimit_iff_succ_eq] at this
    obtain ⟨ε, _, hεβ⟩ := this
    have hBFε : BFEquiv (L := L) ε n a b :=
      (le_or_gt ε δ).elim (fun h => BFEquiv.monotone h hBFδ)
        (fun h => hβ_min ε h (hεβ ▸ Order.lt_succ ε))
    refine ⟨ε, ?_, ?_, hBFε, ?_⟩
    · exact Order.lt_succ_iff.mp (hεβ ▸ hβ_gt_δ)
    · calc ε < Order.succ ε := Order.lt_succ ε
        _ = β := hεβ
        _ ≤ α := hβ_le_α
    · rw [show (Order.succ ε) = β from hεβ]; exact hβ_fail

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- At a limit refinement ordinal α (BFEquiv α holds but BFEquiv (succ α) fails),
the forth/back failure at level α generates refinement ordinals below α for extensions.

The proof decomposes ¬BFEquiv (succ α) into forth or back failure at level α, then uses
`exists_refinement_between` to find a successor refinement ordinal for the extension. -/
theorem refinement_descent_limit
    {M : Type w} [L.Structure M] {N : Type w'} [L.Structure N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    {α : Ordinal} (hα_limit : Order.IsSuccLimit α)
    (hBF : BFEquiv (L := L) α n a b)
    (hNotBF : ¬BFEquiv (L := L) (Order.succ α) n a b) :
    ∃ m : M, ∃ n' : N, ∃ ε < α,
      BFEquiv (L := L) ε (n + 1) (Fin.snoc a m) (Fin.snoc b n') ∧
      ¬BFEquiv (L := L) (Order.succ ε) (n + 1) (Fin.snoc a m) (Fin.snoc b n') := by
  rw [BFEquiv.succ] at hNotBF
  have hFB : ¬((∀ m : M, ∃ n' : N,
      BFEquiv (L := L) α (n + 1) (Fin.snoc a m) (Fin.snoc b n')) ∧
      (∀ n' : N, ∃ m : M,
      BFEquiv (L := L) α (n + 1) (Fin.snoc a m) (Fin.snoc b n'))) := by
    intro ⟨hf, hb⟩; exact hNotBF ⟨hBF, hf, hb⟩
  rw [not_and_or] at hFB
  have hα_pos : (0 : Ordinal) < α := hα_limit.bot_lt
  have hBFsucc0 : BFEquiv (L := L) (Order.succ 0) n a b :=
    BFEquiv.monotone (Order.succ_le_of_lt hα_pos) hBF
  rcases hFB with hNotForth | hNotBack
  · -- Forth fails: ∃ m₀, ∀ n', ¬BFEquiv α (n+1) (snoc a m₀) (snoc b n')
    push Not at hNotForth
    obtain ⟨m₀, hm₀⟩ := hNotForth
    obtain ⟨n'₀, hn'₀⟩ := BFEquiv.forth hBFsucc0 m₀
    obtain ⟨ε, _, hε_lt, hBFε, hNotBFε⟩ :=
      exists_refinement_between hα_pos hn'₀ (hm₀ n'₀)
    exact ⟨m₀, n'₀, ε, hε_lt, hBFε, hNotBFε⟩
  · -- Back fails: ∃ n'₀, ∀ m, ¬BFEquiv α (n+1) (snoc a m) (snoc b n'₀)
    push Not at hNotBack
    obtain ⟨n'₀, hn'₀⟩ := hNotBack
    obtain ⟨m₀, hm₀⟩ := BFEquiv.back hBFsucc0 n'₀
    obtain ⟨ε, _, hε_lt, hBFε, hNotBFε⟩ :=
      exists_refinement_between hα_pos hm₀ (hn'₀ m₀)
    exact ⟨m₀, n'₀, ε, hε_lt, hBFε, hNotBFε⟩

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Combined refinement descent: at any refinement ordinal ε > 0
(BFEquiv ε holds but BFEquiv (succ ε) fails), the descent produces an extension
tuple with a TRUE refinement witness: BFEquiv ε' ∧ ¬BFEquiv (succ ε') with ε' < ε.

Combines `refinement_descent_succ` (successor ε) and `refinement_descent_limit`
(limit ε) into one lemma. -/
theorem refinement_descent
    {M : Type w} [L.Structure M] {N : Type w'} [L.Structure N]
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    {ε : Ordinal} (hε : 0 < ε)
    (hBF : BFEquiv (L := L) ε n a b)
    (hNotBF : ¬BFEquiv (L := L) (Order.succ ε) n a b) :
    ∃ m : M, ∃ n' : N, ∃ ε' < ε,
      BFEquiv (L := L) ε' (n + 1) (Fin.snoc a m) (Fin.snoc b n') ∧
      ¬BFEquiv (L := L) (Order.succ ε') (n + 1) (Fin.snoc a m) (Fin.snoc b n') := by
  by_cases hε_sl : Order.IsSuccLimit ε
  · -- Limit case: use refinement_descent_limit directly
    exact refinement_descent_limit hε_sl hBF hNotBF
  · -- Successor case: ε = succ δ for some δ
    have hε_notMin : ¬IsMin ε := not_isMin_of_lt (lt_of_le_of_lt bot_le hε)
    have : ¬Order.IsSuccPrelimit ε := fun h => hε_sl ⟨hε_notMin, h⟩
    rw [Order.not_isSuccPrelimit_iff_succ_eq] at this
    obtain ⟨δ, _, hδε⟩ := this
    -- hδε : Order.succ δ = ε
    subst hδε
    obtain ⟨m, n', hBFδ, hNotBFδ⟩ := refinement_descent_succ hBF hNotBF
    exact ⟨m, n', δ, Order.lt_succ δ, hBFδ, hNotBFδ⟩

/-! ### Conditional Pipeline (Code-free approach)

The counting hypothesis captures the key content that each refinement set is countable.
This decouples the Scott analysis pipeline from the `FormulaCode` bridge
(`agree_codes_implies_BFEquiv`), which has a known gap. All downstream results
(`per_tuple_stabilization_below_omega1_of`, `exists_complete_stabilization_of`,
`scottRank_le_implies_stabilizesCompletely_of`) hold conditional on this hypothesis.

The hypothesis is mathematically true: each refinement step corresponds to a split
in the formula-type partition, and countable structures admit only countably many
such splits. A full formal proof requires either a code-based bridge or a direct
game-theoretic counting argument. -/

/-- **Counting hypothesis** for per-tuple stabilization.

For a countable structure M in a countable relational language, the set of ordinals
below ω₁ where BFEquiv refinement occurs for a fixed tuple is countable.

This encapsulates the deep counting argument: each refinement step corresponds to a
split in the formula-type partition, and countable structures admit only countably many
such splits.

**Boundary**: This is the sole non-trivial hypothesis in the Scott analysis pipeline.
All other reasoning (descent lemmas, stabilization from countability, Scott rank bounds)
is fully formalized. -/
def CountableRefinementHypothesis (L : Language.{u, v})
    [L.IsRelational] [Countable (Σ l, L.Relations l)] : Prop :=
  ∀ (M : Type w) [L.Structure M] [Countable M] (n : ℕ) (a : Fin n → M),
    Set.Countable {ε : Ordinal.{0} | ε < Ordinal.omega 1 ∧
      ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
        BFEquiv (L := L) ε n a b ∧ ¬BFEquiv (L := L) (Order.succ ε) n a b}

/-- Per-tuple stabilization, conditional on `CountableRefinementHypothesis`. -/
theorem per_tuple_stabilization_below_omega1_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    (n : ℕ) (a : Fin n → M) :
    ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
      ∀ α, γ ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
        ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
          (BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) (Order.succ α) n a b) := by
  by_cases hAllHold : ∀ β < (Ordinal.omega 1 : Ordinal.{0}),
      ∀ (N : Type w) (instN : L.Structure N) (instCN : Countable N) (b : Fin n → N),
        BFEquiv (L := L) β n a b
  · exact ⟨0, Ordinal.omega_pos 1, fun α _ hα_lt hsucc_lt N instN instCN b =>
      ⟨fun _ => hAllHold (Order.succ α) hsucc_lt N instN instCN b, BFEquiv.of_succ⟩⟩
  · push Not at hAllHold
    obtain ⟨β₀, hβ₀_lt, N₀, instN₀, instCN₀, b₀, hβ₀_fail⟩ := hAllHold
    have hR := hcount M n a
    by_cases hRne : ({α : Ordinal.{0} | α < Ordinal.omega 1 ∧
        ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
          BFEquiv (L := L) α n a b ∧ ¬BFEquiv (L := L) (Order.succ α) n a b}).Nonempty
    · have := hR.to_subtype
      have := hRne.to_subtype
      obtain ⟨enum, henum⟩ := exists_surjective_nat
        ({α : Ordinal.{0} | α < Ordinal.omega 1 ∧
          ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
            BFEquiv (L := L) α n a b ∧ ¬BFEquiv (L := L) (Order.succ α) n a b})
      let seq : ℕ → Ordinal.{0} := fun k => (enum k).1
      have hseq_lt : ∀ k, seq k < Ordinal.omega 1 := fun k => (enum k).2.1
      have hsup_lt := Ordinal.iSup_lt_omega_one hseq_lt
      have hSuccSupLt : Order.succ (⨆ k, seq k) < Ordinal.omega 1 :=
        Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hsup_lt
      refine ⟨Order.succ (⨆ k, seq k), hSuccSupLt,
        fun α hα hα_lt hsucc_lt N instN instCN b => ?_⟩
      constructor
      · intro hBF
        by_contra hNot
        have hαR : α ∈ ({α : Ordinal.{0} | α < Ordinal.omega 1 ∧
            ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
              BFEquiv (L := L) α n a b ∧ ¬BFEquiv (L := L) (Order.succ α) n a b}) :=
          ⟨hα_lt, N, instN, instCN, b, hBF, hNot⟩
        obtain ⟨k, hk⟩ := henum ⟨α, hαR⟩
        have hα_eq : seq k = α := congr_arg Subtype.val hk
        have hBdd : BddAbove (Set.range seq) :=
          ⟨Ordinal.omega 1, fun x ⟨k, hk⟩ => hk ▸ le_of_lt (hseq_lt k)⟩
        have hα_le_sup : α ≤ ⨆ k, seq k := hα_eq ▸ le_ciSup hBdd k
        exact absurd (lt_of_lt_of_le (Order.lt_succ (⨆ k, seq k)) (le_trans hα hα_le_sup))
          (lt_irrefl _)
      · exact BFEquiv.of_succ
    · rw [Set.not_nonempty_iff_eq_empty] at hRne
      refine ⟨0, Ordinal.omega_pos 1, fun α _ hα_lt hsucc_lt N instN instCN b => ?_⟩
      constructor
      · intro hBF
        by_contra hNot
        have hmem : α ∈ ({α : Ordinal.{0} | α < Ordinal.omega 1 ∧
            ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
              BFEquiv (L := L) α n a b ∧ ¬BFEquiv (L := L) (Order.succ α) n a b}) :=
          ⟨hα_lt, N, instN, instCN, b, hBF, hNot⟩
        rw [hRne] at hmem
        exact hmem.elim
      · exact BFEquiv.of_succ

/-- Complete stabilization, conditional on `CountableRefinementHypothesis`. -/
theorem exists_complete_stabilization_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    ∃ α < (Ordinal.omega 1 : Ordinal.{0}), StabilizesCompletely (L := L) M α := by
  have hTuple : ∀ (t : Σ n, Fin n → M),
      ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
        ∀ α, γ ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
          ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin t.1 → N),
            (BFEquiv (L := L) α t.1 t.2 b ↔ BFEquiv (L := L) (Order.succ α) t.1 t.2 b) :=
    fun ⟨n, a⟩ => per_tuple_stabilization_below_omega1_of hcount n a
  choose boundOrd hboundOrd_lt hboundOrd_spec using hTuple
  have : Countable (Σ n, Fin n → M) := inferInstance
  by_cases hM_nonempty : Nonempty M
  swap
  · have : IsEmpty M := not_nonempty_iff.mp hM_nonempty
    use 1
    constructor
    · calc (1 : Ordinal) < ω := Ordinal.one_lt_omega0
        _ ≤ Ordinal.omega 1 := Ordinal.omega0_le_omega 1
    · intro n N _ _ a b
      cases n with
      | zero =>
        constructor
        · intro hBF
          have h1eq : (1 : Ordinal) = Order.succ 0 := by
            rw [Order.succ_eq_add_one]; simp
          rw [h1eq] at hBF ⊢
          rw [BFEquiv.succ] at hBF
          rw [BFEquiv.succ]
          refine ⟨(BFEquiv.succ 0 a b).mpr hBF, fun m => isEmptyElim m, fun n' => ?_⟩
          exact isEmptyElim (hBF.2.2 n').choose
        · exact BFEquiv.of_succ
      | succ k => exact (IsEmpty.false (a 0)).elim
  have : Nonempty M := hM_nonempty
  have : Nonempty (Σ n, Fin n → M) := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨enumTuples, hTuples_surj⟩ := exists_surjective_nat (Σ n, Fin n → M)
  let globalStab : Ordinal.{0} := ⨆ k, boundOrd (enumTuples k) + 1
  have hGlobalLt : globalStab < Ordinal.omega 1 := by
    have hEachLt : ∀ k, boundOrd (enumTuples k) + 1 < Ordinal.omega 1 := fun k =>
      Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) (hboundOrd_lt (enumTuples k))
    exact Ordinal.iSup_lt_omega_one hEachLt
  have hSuccGlobalLt : Order.succ globalStab < Ordinal.omega 1 :=
    Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) hGlobalLt
  use globalStab, hGlobalLt
  intro n N _ _ a b
  obtain ⟨k, hk⟩ := hTuples_surj ⟨n, a⟩
  have hBdd : BddAbove (Set.range fun k => boundOrd (enumTuples k) + 1) :=
    ⟨Ordinal.omega 1, fun _ ⟨m, hm⟩ => hm ▸ le_of_lt
      (Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1)
        (hboundOrd_lt (enumTuples m)))⟩
  have hk_le : boundOrd ⟨n, a⟩ + 1 ≤ globalStab := by
    have h := le_ciSup hBdd k
    simpa only [hk] using h
  have hbound_le : boundOrd ⟨n, a⟩ ≤ globalStab :=
    le_trans (Order.le_succ _) hk_le
  exact hboundOrd_spec ⟨n, a⟩ globalStab hbound_le hGlobalLt hSuccGlobalLt N b

omit [Countable (Σ l, L.Relations l)] in
/-- At a complete stabilization ordinal, BFEquiv0 implies isomorphism for countable structures.
This is the corrected version of BFEquiv_omega_implies_equiv. -/
theorem BFEquiv_stabilization_implies_equiv {M N : Type w} [L.Structure M] [L.Structure N]
    [Countable M] [Countable N]
    {α : Ordinal} (hstab : StabilizesCompletely (L := L) M α)
    (h : BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)) :
    Nonempty (M ≃[L] N) := by
  -- Construct PotentialIso from stabilization: the family of tuples with BFEquiv α
  -- At stabilization, BFEquiv α ↔ BFEquiv (succ α), so forth/back witnesses stay at level α
  exact (PotentialIso.mk
    { p | BFEquiv (L := L) α p.1 p.2.1 p.2.2 }
    h
    (fun p hp => (BFEquiv.zero p.2.1 p.2.2).mp (BFEquiv.monotone bot_le hp))
    (fun ⟨k, a, b⟩ hp m => by
      simp only [Set.mem_ofPred_eq] at hp ⊢
      exact BFEquiv.forth ((hstab k N a b).mp hp) m)
    (fun ⟨k, a, b⟩ hp n' => by
      simp only [Set.mem_ofPred_eq] at hp ⊢
      exact BFEquiv.back ((hstab k N a b).mp hp) n')
  ).countable_toEquiv

/-- The stabilization ordinal for a structure M: the least ordinal where the Scott analysis
stabilizes. We fix the ordinal universe to 0 for consistency with our BFEquiv definitions. -/

noncomputable def stabilizationOrdinal (M : Type w) [L.Structure M] [Countable M] :
    Ordinal.{0} :=
  sInf {α : Ordinal.{0} | StabilizesAt (L := L) M α}

/-- The Scott sentence of a countable structure M in a relational countable language.

A sentence is a formula with no free variables, which corresponds to `Formulaω (Fin 0)`
since `Fin 0` is empty. -/

noncomputable def scottSentence (M : Type w) [L.Structure M] [Countable M] : L.Formulaω (Fin 0) :=
  scottFormula (L := L) (M := M) (n := 0) Fin.elim0
    (stabilizationOrdinal (L := L) M)

/-- Realize a formula with no free variables as a sentence in a structure. -/
def Formulaω.realize_as_sentence (φ : L.Formulaω (Fin 0)) (N : Type w) [L.Structure N] : Prop :=
  φ.Realize (Fin.elim0 : Fin 0 → N)

omit [L.IsRelational] [Countable ((l : ℕ) × L.Relations l)] in
/-- Bridge between `realize_as_sentence` and `Sentenceω.Realize` via `toSentenceω`. -/
theorem Formulaω.realize_as_sentence_iff_toSentenceω
    (φ : L.Formulaω (Fin 0)) (N : Type w) [L.Structure N] :
    φ.realize_as_sentence N ↔ Sentenceω.Realize φ.toSentenceω N := by
  simpa [Formulaω.realize_as_sentence] using (Formulaω.realize_toSentenceω (M := N) φ).symm

/-! ### Conditional Scott Sentence Pipeline

Variants of the entire Scott sentence chain, conditional on
`CountableRefinementHypothesis`. The same `scottSentence` definition is used;
only the proof that it characterizes isomorphism is rebuilt. -/

/-- Conditional variant of `exists_stabilization`. -/
theorem exists_stabilization_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    ∃ α < (Ordinal.omega 1 : Ordinal.{0}), StabilizesAt (L := L) M α := by
  obtain ⟨α, hα_lt, hstab⟩ := exists_complete_stabilization_of hcount M
  use α, hα_lt
  intro N _ _
  constructor
  · exact BFEquiv_stabilization_implies_equiv hstab
  · intro ⟨e⟩
    show BFEquiv0 (L := L) M N α
    unfold BFEquiv0
    rw [← comp_fin_elim0 e]
    exact equiv_implies_BFEquiv e α 0 Fin.elim0

/-- Conditional variant of `stabilizationOrdinal_lt_omega1'`. -/
theorem stabilizationOrdinal_lt_omega1_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    stabilizationOrdinal (L := L) M < Ordinal.omega 1 := by
  obtain ⟨α, hα_lt, hα_spec⟩ := exists_stabilization_of hcount M
  exact lt_of_le_of_lt (csInf_le' hα_spec) hα_lt

/-- Conditional variant of `stabilizationOrdinal_stabilizes`. -/
theorem stabilizationOrdinal_stabilizes_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    StabilizesAt (L := L) M (stabilizationOrdinal (L := L) M) := by
  obtain ⟨α, _, hα_spec⟩ := exists_stabilization_of hcount M
  have h_nonempty : {α : Ordinal.{0} | StabilizesAt (L := L) M α}.Nonempty :=
    ⟨α, hα_spec⟩
  exact csInf_mem h_nonempty

/-- **Conditional Scott sentence characterization**: variant of
`scottSentence_characterizes`, conditional on `CountableRefinementHypothesis`.

A countable structure N satisfies the Scott sentence of M iff M ≅ N.
Uses the same `scottSentence M` definition; only the proof is rebuilt
through the conditional pipeline. -/

theorem scottSentence_characterizes_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M]
    (N : Type w) [L.Structure N] [Countable N] :
    (scottSentence (L := L) M).realize_as_sentence N ↔ Nonempty (M ≃[L] N) := by
  unfold scottSentence Formulaω.realize_as_sentence
  have h := realize_scottFormula_iff_BFEquiv (L := L) (M := M) (N := N)
    (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)
    (stabilizationOrdinal (L := L) M) (stabilizationOrdinal_lt_omega1_of hcount M)
  rw [h]
  exact stabilizationOrdinal_stabilizes_of hcount M N

/-- A countable structure satisfies its own Scott sentence. -/
theorem scottSentence_self_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    (scottSentence (L := L) M).realize_as_sentence M :=
  (scottSentence_characterizes_of hcount M M).mpr ⟨Equiv.refl L M⟩

/-- If N realizes the Scott sentence of M, then M ≅ N. -/
theorem scottSentence_realizes_implies_equiv_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M]
    (N : Type w) [L.Structure N] [Countable N] :
    (scottSentence (L := L) M).realize_as_sentence N → Nonempty (M ≃[L] N) :=
  (scottSentence_characterizes_of hcount M N).mp

/-- Isomorphic countable structures satisfy each other's Scott sentences. -/
theorem scottSentence_of_equiv_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    Nonempty (M ≃[L] N) → (scottSentence (L := L) M).realize_as_sentence N :=
  (scottSentence_characterizes_of hcount M N).mpr

end Language

end FirstOrder

end

end _Consolidated_002

-- Source: InfinitaryLogic.Scott.RefinementCount
section _Consolidated_003

/-!
# Proof of CountableRefinementHypothesis

This file proves `CountableRefinementHypothesis` and provides unconditional wrappers for
all Sentence.lean-level theorems. Together with the downstream wrappers in Rank.lean,
Height.lean, CountableCorollary.lean, and CountingModels.lean, this recovers the full
unconditional API.

## Strategy

The proof uses the "constant chain" argument:
1. Self-stabilization (`exists_complete_self_stabilization`) gives α₀ < ω₁ where the
   internal BFEquiv relation on M is frozen.
2. Under self-stabilization, forth/back witnesses chosen at level α₀ automatically work
   at all higher levels (`chain_step` + `witness_at_all_levels`).
3. By transfinite induction (`BFEquiv_of_all_finite_levels`), BFEquiv (α₀+k) for all k
   upgrades to BFEquiv ε for all ε.
4. Hence no refinement ordinals exist above γ = sup_k(α₀+k) < ω₁, and R(n,a) ⊆ [0,γ)
   is countable.

## Main Result

- `countableRefinementHypothesis` : `CountableRefinementHypothesis L`

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal BoundedFormulaω

/-! ### Self-stabilization to full stabilization

The key insight: `SelfStabilizesCompletely M α₀` (internal BFEquiv stabilization) implies
that the back-and-forth game cannot create new refinements above α₀ + ω, because any
forth/back witness at level α₀ already works at all higher levels (the "constant chain"
argument). This avoids the need to count external BFEquiv types directly. -/

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Chain-constant step: under self-stabilization at α₀, if BFEquiv ε holds at (n+1)-tuples
and BFEquiv (succ(succ ε)) holds at n-tuples, then BFEquiv (succ ε) holds at (n+1)-tuples.

The proof uses back at level succ ε to find an M-witness mw, then self-stabilization to
show the original and new M-witnesses are equivalent at all levels ≥ α₀. -/
private theorem chain_step
    {M : Type w} [L.Structure M]
    {N : Type w} [L.Structure N] [Countable N]
    {α₀ : Ordinal.{0}} (hstab : SelfStabilizesCompletely (L := L) M α₀)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} {m : M} {m' : N}
    {ε : Ordinal.{0}} (hε : α₀ ≤ ε)
    (hBF_ext : BFEquiv (L := L) ε (n + 1) (Fin.snoc a m) (Fin.snoc b m'))
    (hBF_base : BFEquiv (L := L) (Order.succ (Order.succ ε)) n a b) :
    BFEquiv (L := L) (Order.succ ε) (n + 1) (Fin.snoc a m) (Fin.snoc b m') := by
  obtain ⟨mw, hmw⟩ := BFEquiv.back hBF_base m'
  exact BFEquiv.trans
    (BFEquiv_upgrade_at_selfStabilization hstab
      (BFEquiv.monotone hε (BFEquiv.trans hBF_ext (BFEquiv.symm (BFEquiv.of_succ hmw))))
      (Order.succ ε) (le_of_lt (Order.lt_succ_of_le hε)))
    hmw

private theorem add_nat_succ (α : Ordinal.{0}) (k : ℕ) :
    α + ↑(k + 1) = Order.succ (α + ↑k) := by
  simp only [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one, add_assoc]

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- From a forth/back witness at level α₀, upgrade to BFEquiv (α₀+k) for all k.
Uses `chain_step` inductively: each level α₀+k upgrades to α₀+(k+1) because
self-stabilization forces the witness chain to be constant. -/
private theorem witness_at_all_levels
    {M : Type w} [L.Structure M]
    {N : Type w} [L.Structure N] [Countable N]
    {α₀ : Ordinal.{0}} (hstab : SelfStabilizesCompletely (L := L) M α₀)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} {m : M} {m' : N}
    (hbase : ∀ k : ℕ, BFEquiv (L := L) (α₀ + ↑k) n a b)
    (h0 : BFEquiv (L := L) α₀ (n + 1) (Fin.snoc a m) (Fin.snoc b m'))
    (k : ℕ) : BFEquiv (L := L) (α₀ + ↑k) (n + 1) (Fin.snoc a m) (Fin.snoc b m') := by
  induction k with
  | zero => simpa using h0
  | succ j ih =>
    rw [add_nat_succ]
    apply chain_step hstab le_self_add ih
    rw [Order.succ_eq_add_one, Order.succ_eq_add_one, add_assoc, add_assoc]
    convert hbase (j + 2) using 1; norm_cast

-- Main upgrade: from self-stabilization at α₀ and BFEquiv (α₀+k) for all k ∈ ℕ,
-- deduce BFEquiv ε for all ordinals ε. Uses transfinite induction on ε with
-- `witness_at_all_levels` to provide forth/back witnesses at successor steps.
omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
private theorem BFEquiv_of_all_finite_levels
    {M : Type w} [L.Structure M]
    {N : Type w} [L.Structure N] [Countable N]
    {α₀ : Ordinal.{0}} (hstab : SelfStabilizesCompletely (L := L) M α₀)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (h : ∀ k : ℕ, BFEquiv (L := L) (α₀ + ↑k) n a b)
    (ε : Ordinal.{0}) :
    BFEquiv (L := L) ε n a b := by
  induction ε using Ordinal.limitRecOn generalizing n a b with
  | zero => exact BFEquiv.monotone bot_le (by simpa using h 0)
  | add_one ε ih =>
    have hsucc_α₀ : BFEquiv (L := L) (Order.succ α₀) n a b := by
      have := h 1; rwa [Nat.cast_one, ← Order.succ_eq_add_one] at this
    rw [← Order.succ_eq_add_one, BFEquiv.succ]; refine ⟨@ih n a b h, fun m => ?_, fun m' => ?_⟩
    · let ⟨m'₀, hm'₀⟩ := BFEquiv.forth hsucc_α₀ m
      exact ⟨m'₀, @ih _ _ _ (witness_at_all_levels hstab h hm'₀)⟩
    · let ⟨m₀, hm₀⟩ := BFEquiv.back hsucc_α₀ m'
      exact ⟨m₀, @ih _ _ _ (witness_at_all_levels hstab h hm₀)⟩
  | limit ε hε ih => rw [BFEquiv.limit ε hε]; exact fun δ hδ => @ih δ hδ n a b h

/-! ### The Counting Lemma -/

/-- The countable refinement hypothesis holds for all countable relational languages.

For a countable structure M in a countable relational language, and any n-tuple a from M,
the set of refinement ordinals R(n, a) = {ε < ω₁ | ∃ (N, b), BFEquiv ε ∧ ¬BFEquiv (succ ε)}
is countable.

**Proof**: Self-stabilization (`exists_complete_self_stabilization`) gives α₀ < ω₁ where
internal BFEquiv on M is frozen. For any ε above γ = sup_k(α₀+k) with BFEquiv ε n a b,
the monotonicity of BFEquiv gives BFEquiv (α₀+k) for all k. The "constant chain" argument
(`witness_at_all_levels`) shows that forth/back witnesses at level α₀ work at all higher
levels (via self-stabilization + transitivity), so `BFEquiv_of_all_finite_levels` upgrades
BFEquiv to the successor. Hence no refinement ordinals exist above γ < ω₁. -/

theorem countableRefinementHypothesis : CountableRefinementHypothesis.{u, v, w} L := by
  intro M inst_struct inst_count n a
  obtain ⟨α₀, hα₀_lt, hstab⟩ := exists_complete_self_stabilization (L := L) M
  have hα_k_lt : ∀ k : ℕ, α₀ + ↑k < (Cardinal.aleph 1).ord := by
    intro k; rw [Cardinal.ord_aleph]
    induction k with
    | zero => simpa
    | succ j ih =>
      rw [Nat.cast_succ, ← add_assoc]
      exact Order.IsSuccLimit.succ_lt (Cardinal.isSuccLimit_omega 1) ih
  have hBdd : BddAbove (Set.range fun k : ℕ => α₀ + (↑k : Ordinal.{0})) :=
    ⟨(Cardinal.aleph 1).ord, fun _ ⟨k, hk⟩ => hk ▸ le_of_lt (hα_k_lt k)⟩
  set γ := ⨆ k : ℕ, (α₀ + (↑k : Ordinal.{0}))
  have hγ_lt : γ < Ordinal.omega 1 := by
    exact Ordinal.iSup_lt_omega_one fun k => by rw [← Cardinal.ord_aleph]; exact hα_k_lt k
  apply Set.Countable.mono (s₂ := Set.Iio γ) _ (InfinitaryLogic.setCountable_Iio_of_lt_omega1 γ
      hγ_lt)
  intro ε ⟨_, N, instN, instCN, b, hBF, hNot⟩
  simp only [Set.mem_Iio]
  by_contra hge; push Not at hge
  exact hNot (BFEquiv_of_all_finite_levels hstab
    (fun k => BFEquiv.monotone (le_trans (le_ciSup hBdd k) hge) hBF)
    (Order.succ ε))

/-! ### Unconditional Wrappers (Sentence.lean level)

Each theorem below is a one-liner applying `countableRefinementHypothesis` to the
corresponding `_of` variant in Sentence.lean. -/

/-- The set of refinement ordinals for any tuple is countable. -/
theorem countable_refinement_steps
    {M : Type w} [L.Structure M] [Countable M]
    (n : ℕ) (a : Fin n → M) :
    Set.Countable {α : Ordinal.{0} | α < Ordinal.omega 1 ∧
      ∃ (N : Type w) (_ : L.Structure N) (_ : Countable N) (b : Fin n → N),
        BFEquiv (L := L) α n a b ∧ ¬BFEquiv (L := L) (Order.succ α) n a b} :=
  countableRefinementHypothesis M n a

/-- Per-tuple stabilization below ω₁. -/
theorem per_tuple_stabilization_below_omega1
    {M : Type w} [L.Structure M] [Countable M]
    (n : ℕ) (a : Fin n → M) :
    ∃ γ < (Ordinal.omega 1 : Ordinal.{0}),
      ∀ α, γ ≤ α → α < Ordinal.omega 1 → Order.succ α < Ordinal.omega 1 →
        ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
          (BFEquiv (L := L) α n a b ↔ BFEquiv (L := L) (Order.succ α) n a b) :=
  per_tuple_stabilization_below_omega1_of countableRefinementHypothesis n a

/-- Complete stabilization below ω₁. -/
theorem exists_complete_stabilization (M : Type w) [L.Structure M] [Countable M] :
    ∃ α < (Ordinal.omega 1 : Ordinal.{0}), StabilizesCompletely (L := L) M α :=
  exists_complete_stabilization_of countableRefinementHypothesis M

/-- Existence of a stabilization ordinal (BFEquiv0 characterizes isomorphism). -/
theorem exists_stabilization (M : Type w) [L.Structure M] [Countable M] :
    ∃ α < (Ordinal.omega 1 : Ordinal.{0}), StabilizesAt (L := L) M α :=
  exists_stabilization_of countableRefinementHypothesis M

/-- The stabilization ordinal is below ω₁. -/
theorem stabilizationOrdinal_lt_omega1' (M : Type w) [L.Structure M] [Countable M] :
    stabilizationOrdinal (L := L) M < Ordinal.omega 1 :=
  stabilizationOrdinal_lt_omega1_of countableRefinementHypothesis M

/-- The characterization property holds at stabilizationOrdinal. -/
theorem stabilizationOrdinal_stabilizes (M : Type w) [L.Structure M] [Countable M] :
    StabilizesAt (L := L) M (stabilizationOrdinal (L := L) M) :=
  stabilizationOrdinal_stabilizes_of countableRefinementHypothesis M

/-- BFEquiv0 at stabilizationOrdinal characterizes isomorphism. -/
theorem stabilizationOrdinal_spec (M : Type w) [L.Structure M] [Countable M]
    (N : Type w) [L.Structure N] [Countable N] :
    BFEquiv0 (L := L) M N (stabilizationOrdinal (L := L) M) ↔ Nonempty (M ≃[L] N) :=
  stabilizationOrdinal_stabilizes M N

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- **Isomorphic structures have the same stabilization ordinal**, for every language: their
sets of stabilizing levels agree (`stabilizesAt_of_equiv` in both directions). -/
theorem stabilizationOrdinal_eq_of_equiv {M M' : Type w} [L.Structure M] [L.Structure M']
    [Countable M] [Countable M'] (e : M ≃[L] M') :
    stabilizationOrdinal (L := L) M = stabilizationOrdinal (L := L) M' :=
  congrArg sInf (Set.ext fun α ↦ ⟨stabilizesAt_of_equiv e α, stabilizesAt_of_equiv e.symm α⟩)

/-- The Scott sentence of M characterizes M up to isomorphism among countable structures. -/

theorem scottSentence_characterizes (M : Type w) [L.Structure M] [Countable M]
    (N : Type w) [L.Structure N] [Countable N] :
    (scottSentence (L := L) M).realize_as_sentence N ↔ Nonempty (M ≃[L] N) :=
  scottSentence_characterizes_of countableRefinementHypothesis M N

/-- If N realizes the Scott sentence of M, then M ≃[L] N. -/
theorem scottSentence_realizes_implies_equiv (M : Type w) [L.Structure M] [Countable M]
    (N : Type w) [L.Structure N] [Countable N]
    (h : (scottSentence (L := L) M).realize_as_sentence N) : Nonempty (M ≃[L] N) :=
  (scottSentence_characterizes M N).mp h

/-- M itself satisfies its own Scott sentence. -/
theorem scottSentence_self (M : Type w) [L.Structure M] [Countable M] :
    (scottSentence (L := L) M).realize_as_sentence M :=
  (scottSentence_characterizes M M).mpr ⟨Equiv.refl L M⟩

/-- Isomorphic structures satisfy each other's Scott sentences. -/
theorem scottSentence_of_equiv (M N : Type w) [L.Structure M] [L.Structure N]
    [Countable M] [Countable N] (e : M ≃[L] N) :
    (scottSentence (L := L) M).realize_as_sentence N :=
  (scottSentence_characterizes M N).mpr ⟨e⟩

end Language

end FirstOrder

end

end _Consolidated_003

-- Source: InfinitaryLogic.Scott.Rank
section _Consolidated_004

/-!
# Scott Rank

This file defines the Scott rank of a structure and proves that it is below ω₁
for countable structures.

## Main Definitions

- `scottRank`: The Scott rank of a structure, defined as the supremum of element ranks + 1.
- `elementRank`: The rank of an individual element (least ordinal where it's distinguished).

## Main Results

- `scottRank_lt_omega1`: For countable structures, Scott rank < ω₁.

## Implementation Notes

We define Scott rank as sup {elementRank m + 1 : m ∈ M}, where elementRank m is the least
ordinal α such that, for countable partners `b`, `b'` (in `M`'s carrier universe) that are both
α-equivalent to the singleton `![m]`, `b` is `succ α`-equivalent to `![m]` iff `b'` is.

This is **not** the same ordinal as `stabilizationOrdinal` (`Scott/Sentence.lean`), and the two
are not ordered either way: on the empty carrier `scottRank = 0` (an empty supremum) while
`stabilizationOrdinal = 1`, and on the infinite pure set `ℕ` `scottRank = ω + 1` while
`stabilizationOrdinal = ω` (`scripts/check_rank_convention_regressions.lean`).  Both are
cross-structure and live in `Ordinal.{0}` (`scottRank` is moreover element-based); the
convention table, with the internal (orbit) `internalScottRank`, is in the module docstring of
`Scott/Height/Defs.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal

/-- The rank of an element m in a structure M: the least ordinal α such that any two
partners of the singleton `![m]` agree one level up.  Precisely: whenever `b : Fin 1 → N` and
`b' : Fin 1 → N'` (with `N`, `N'` countable, in `M`'s carrier universe) are both
`α`-equivalent to `![m]`, then `b` is `succ α`-equivalent to `![m]` iff `b'` is.

This is element-based and cross-structure (it compares `M` with other structures); it is not
the internal (orbit) `orbitRank` of `Scott/OrbitRank.lean` (see the convention table in the
module docstring of `Scott/Height/Defs.lean`).

We use Ordinal.{0} for consistency with stabilizationOrdinal and BFEquiv in formulas. -/
noncomputable def elementRank {M : Type w} [L.Structure M] (m : M) : Ordinal.{0} :=
  sInf {α : Ordinal.{0} | ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin 1 → N),
    BFEquiv (L := L) (M := M) (N := N) α 1 ![m] b →
      ∀ (N' : Type w) [L.Structure N'] [Countable N'] (b' : Fin 1 → N'),
        BFEquiv (L := L) (M := M) (N := N') α 1 ![m] b' →
          (BFEquiv (L := L) (M := M) (N := N) (Order.succ α) 1 ![m] b ↔
           BFEquiv (L := L) (M := M) (N := N') (Order.succ α) 1 ![m] b')}

/-- The Scott rank of a structure M is the supremum of element ranks + 1.
We use Ordinal.{0} for consistency with elementRank and stabilizationOrdinal. -/

noncomputable def scottRank (M : Type w) [L.Structure M] [Countable M] : Ordinal.{0} :=
  ⨆ (m : M), elementRank (L := L) m + 1

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- At a complete stabilization ordinal, the elementRank defining set is satisfied trivially:
`StabilizesCompletely M α` gives `BFEquiv α ↔ BFEquiv (succ α)` for all tuples, so both
directions of the iff hold. -/
private theorem completeStab_mem_elementRank_set {M : Type w} [L.Structure M] [Countable M]
    {α : Ordinal.{0}} (hstab : StabilizesCompletely (L := L) M α) (m : M) :
    α ∈ {α : Ordinal.{0} | ∀ (N : Type w) [L.Structure N] [Countable N] (b : Fin 1 → N),
      BFEquiv (L := L) (M := M) (N := N) α 1 ![m] b →
        ∀ (N' : Type w) [L.Structure N'] [Countable N'] (b' : Fin 1 → N'),
          BFEquiv (L := L) (M := M) (N := N') α 1 ![m] b' →
            (BFEquiv (L := L) (M := M) (N := N) (Order.succ α) 1 ![m] b ↔
             BFEquiv (L := L) (M := M) (N := N') (Order.succ α) 1 ![m] b')} := by
  intro N _ _ b hBFN N' _ _ b' hBFN'
  exact ⟨fun _ => (hstab 1 N' ![m] b').mp hBFN', fun _ => (hstab 1 N ![m] b).mp hBFN⟩

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- The elementRank of any element is bounded by any complete stabilization ordinal. -/
theorem elementRank_le_completeStab {M : Type w} [L.Structure M] [Countable M]
    {α : Ordinal.{0}} (hstab : StabilizesCompletely (L := L) M α) (m : M) :
    elementRank (L := L) m ≤ α :=
  csInf_le' (completeStab_mem_elementRank_set hstab m)

/-- Conditional variant of `elementRank_lt_omega1`. -/
theorem elementRank_lt_omega1_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M] (m : M) :
    elementRank (L := L) m < (Ordinal.omega 1 : Ordinal.{0}) := by
  obtain ⟨α, hα_lt, hstab⟩ := exists_complete_stabilization_of hcount M
  exact lt_of_le_of_lt (elementRank_le_completeStab hstab m) hα_lt

/-- Conditional variant of `scottRank_lt_omega1`. -/
theorem scottRank_lt_omega1_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    scottRank (L := L) M < (Ordinal.omega 1 : Ordinal.{0}) := by
  obtain ⟨α, hα_lt, hstab⟩ := exists_complete_stabilization_of hcount M
  unfold scottRank
  have h_limit : Order.IsSuccLimit (Ordinal.omega (1 : Ordinal.{0})) :=
    Cardinal.isSuccLimit_omega 1
  have h_bound : ∀ m : M, elementRank (L := L) m ≤ α :=
    fun m => elementRank_le_completeStab hstab m
  have h_bound' : ∀ m : M, elementRank (L := L) m + 1 ≤ α + 1 := by
    intro m
    have h := (Ordinal.add_le_add_iff_right 1).mpr (h_bound m)
    convert h using 2 <;> simp [Nat.cast_one]
  by_cases h_nonempty : Nonempty M
  · calc ⨆ m, elementRank (L := L) m + 1 ≤ α + 1 := ciSup_le h_bound'
      _ < Ordinal.omega 1 := h_limit.succ_lt hα_lt
  · have : IsEmpty M := not_nonempty_iff.mp h_nonempty
    have h_zero : (⨆ (m : M), elementRank (L := L) m + 1) = 0 := by
      rw [Ordinal.iSup_eq_zero_iff]
      intro m
      exact isEmptyElim m
    rw [h_zero]
    exact Ordinal.omega_pos 1

/-! ### Unconditional Wrappers (via CRH) -/

/-- Element rank is below ω₁ for countable structures. -/
theorem elementRank_lt_omega1 {M : Type w} [L.Structure M] [Countable M] (m : M) :
    elementRank (L := L) m < (Ordinal.omega 1 : Ordinal.{0}) :=
  elementRank_lt_omega1_of countableRefinementHypothesis m

/-- Scott rank of a countable structure is a countable ordinal. -/

theorem scottRank_lt_omega1 (M : Type w) [L.Structure M] [Countable M] :
    scottRank (L := L) M < (Ordinal.omega 1 : Ordinal.{0}) :=
  scottRank_lt_omega1_of countableRefinementHypothesis M

end Language

end FirstOrder

end

end _Consolidated_004

-- Source: InfinitaryLogic.Scott.Height.Defs
section _Consolidated_005

/-!
# Scott Height: Definition and Core Properties

The Scott height of a structure M is the least ordinal at which the Scott
formula analysis stabilizes for all tuples simultaneously.

## Main Definitions

- `scottHeight`: The least ordinal where the Scott formulas stabilize for all tuples.

## Main Results

- `scottHeight_lt_omega1`: Scott height is a countable ordinal.
- `scottHeight_stabilizesCompletely`: At Scott height, all tuple sizes have stabilized.
- `scottHeight_eq_of_equiv`: Scott height is invariant under L-isomorphism.

## Rank conventions

The library has two families of Scott-rank ordinals.  The **cross-structure** ones compare
tuples of `M` with tuples of arbitrary countable `N` in `M`'s carrier universe and live in
`Ordinal.{0}`; among them `elementRank`, `scottRank` and `sr` are element-based (singletons),
`scottHeight` ranges over all tuples and `stabilizationOrdinal` over the empty tuple.  The
**internal (orbit)** ones compare tuples of `M` with tuples of `M` itself (automorphism orbits)
and live in `Ordinal.{w}` for `M : Type w`.

| Ordinal | What is compared | Universe | Module |
|---|---|---|---|
| `elementRank m` | the singleton `![m]` against countable partners | `Ordinal.{0}` | `Scott/Rank` |
| `scottRank M` | `⨆ m, elementRank m + 1` | `Ordinal.{0}` | `Scott/Rank` |
| `sr M` | `⨆ m, elementRank m` | `Ordinal.{0}` | `Scott/Height/RankBounds` |
| `scottHeight M` | all tuples of `M` against countable partners | `Ordinal.{0}` | here |
| `stabilizationOrdinal M` | the empty tuple, up to isomorphism | `Ordinal.{0}` | `Scott/Sentence` |
| `orbitRank a` | tuples of `M` against tuples of `M` | `Ordinal.{w}` | `Scott/OrbitRank` |
| `internalScottRank M` | `⨆ a, orbitRank a + 1` | `Ordinal.{w}` | `Scott/OrbitRank` |

Proved relations: `sr M ≤ scottRank M` (`sr_le_scottRank`), `sr M ≤ scottHeight M`
(`sr_le_scottHeight_of`, with `countableRefinementHypothesis`), `scottRank M ≤ scottHeight M + 1`
(`scottRank_le_scottHeight_succ_of`, with `countableRefinementHypothesis`), and
`elementRank m ≤ α` at every complete stabilization level `α` (`elementRank_le_completeStab`);
on the internal side, `orbitRank a + 1 ≤ internalScottRank M`
(`orbitRank_add_one_le_internalScottRank`) and, with `R = ⨆ a, orbitRank a`,
`R ≤ internalScottRank M ≤ R + 1` (`Scott/OrbitRankStabilization`).

Between the two families (`Scott/InternalRankBounds`, relational language with countably many
relation symbols, `M` countable, lifts on the `Ordinal.{0}` side):
`orbitRank a ≤ lift (scottHeight M)` (`orbitRank_le_lift_scottHeight`),
`internalScottRank M ≤ lift (scottHeight M) + 1`, the identity
`lift (scottHeight M) = max (lift (stabilizationOrdinal M)) R` (`lift_scottHeight_eq_max`), and
`lift (stabilizationOrdinal M) ≤ internalScottRank M + ω` and
`lift (scottHeight M) ≤ internalScottRank M + ω`
(`lift_stabilizationOrdinal_le_internalScottRank_add_omega0`,
`lift_scottHeight_le_internalScottRank_add_omega0`; `internalScottRank M + ω = R + ω`).
Within the cross-structure family, `Scott/Height/RankBounds` has
`stabilizationOrdinal M ≤ scottHeight M` (`stabilizationOrdinal_le_scottHeight`) and the
unconditional `sr_le_scottHeight` and `scottRank_le_scottHeight_succ`.
No bound of `internalScottRank` by `lift (stabilizationOrdinal M)` plus a constant is proved.

Refuted relations (`scripts/check_rank_convention_regressions.lean`):

* on the empty carrier, `scottRank = 0` while `scottHeight = stabilizationOrdinal = 1` and
  `internalScottRank > 0`, so `scottHeight M ≤ scottRank M`,
  `stabilizationOrdinal M ≤ scottRank M` and `internalScottRank M ≤ lift (scottRank M)` all
  fail;
* on the infinite pure set `ℕ`, `scottRank = ω + 1`, `stabilizationOrdinal = ω` and
  `internalScottRank = 1` (`internalScottRank_pureSet`), so
  `lift (stabilizationOrdinal M) ≤ internalScottRank M + n` fails for every finite `n` and
  `lift (scottRank M) ≤ internalScottRank M + ω` fails.

In particular `scottRank` and `stabilizationOrdinal` differ in both directions: one below on the
empty carrier, one above on `ℕ`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal

/-- The Scott height of a structure M: the least ordinal at which the Scott formula
analysis stabilizes for all tuples simultaneously.

This is defined as the least ordinal α such that for all n and all tuples a : Fin n → M,
if a structure N satisfies scottFormula a α, then it also satisfies scottFormula a (α + 1),
and vice versa.

Equivalently, this is the least α where BFEquiv α n a b implies BFEquiv (α + 1) n a b
for all tuples.

The level lives in `Ordinal.{0}`, and the quantification ranges over all tuples `a` of `M` and
all countable `N` in `M`'s carrier universe.  `scottHeight` is neither the element-based
`scottRank`/`sr` (`Scott/Rank.lean`, `Scott/Height/RankBounds.lean`) nor the internal (orbit)
finite-tuple `internalScottRank` (`Scott/OrbitRank.lean`).  Proved relations:
`sr M ≤ scottHeight M` (`sr_le_scottHeight_of`, with `countableRefinementHypothesis`) and
`scottRank M ≤ scottHeight M + 1` (`scottRank_le_scottHeight_succ_of`, with
`countableRefinementHypothesis`).  The reverse `scottHeight M ≤ scottRank M` does **not**
hold in general: on the empty carrier `scottRank = 0` (an empty supremum) while
`scottHeight = 1` (`scripts/check_rank_convention_regressions.lean`).  See the module
docstring for the full convention table. -/

noncomputable def scottHeight (M : Type w) [L.Structure M] [Countable M] : Ordinal.{0} :=
  sInf {α : Ordinal.{0} | ∀ {n : ℕ} (a : Fin n → M)
    (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
    BFEquiv (L := L) α n a b → BFEquiv (L := L) (Order.succ α) n a b}

/-- Conditional variant of `scottHeight_lt_omega1`. -/
theorem scottHeight_lt_omega1_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    scottHeight (L := L) M < Ordinal.omega 1 := by
  obtain ⟨α, hα_lt, hstab⟩ := exists_complete_stabilization_of hcount M
  have h_mem : α ∈ {α : Ordinal.{0} | ∀ {n : ℕ} (a : Fin n → M)
      (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
      BFEquiv (L := L) α n a b → BFEquiv (L := L) (Order.succ α) n a b} := by
    intro n a N _ _ b hBF
    exact (hstab n N a b).mp hBF
  exact lt_of_le_of_lt (csInf_le ⟨0, fun _ _ => bot_le⟩ h_mem) hα_lt

/-- Conditional variant of `scottHeight_stabilizesCompletely`. -/
theorem scottHeight_stabilizesCompletely_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    StabilizesCompletely (L := L) M (scottHeight (L := L) M) := by
  obtain ⟨α, _, hstab⟩ := exists_complete_stabilization_of hcount M
  intro n N _ _ a b
  constructor
  · intro hBF
    suffices h : ∀ {k : ℕ} (a' : Fin k → M) (N' : Type w) [L.Structure N']
        [Countable N'] (b' : Fin k → N'),
        BFEquiv (L := L) (scottHeight (L := L) M) k a' b' →
        BFEquiv (L := L) (Order.succ (scottHeight (L := L) M)) k a' b' from h a N b hBF
    show scottHeight (L := L) M ∈ {α : Ordinal.{0} | ∀ {n : ℕ} (a : Fin n → M)
        (N : Type w) [L.Structure N] [Countable N] (b : Fin n → N),
        BFEquiv (L := L) α n a b → BFEquiv (L := L) (Order.succ α) n a b}
    apply csInf_mem
    exact ⟨α, fun {k} a' N' _ _ b' hBF' => (hstab k N' a' b').mp hBF'⟩
  · exact BFEquiv.of_succ

/-- At any ordinal ≥ scottHeight, the structure stabilizes completely.
Conditional on `CountableRefinementHypothesis`. -/
theorem scottHeight_le_implies_stabilizesCompletely_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M]
    {α : Ordinal.{0}} (hα : scottHeight (L := L) M ≤ α) :
    StabilizesCompletely (L := L) M α := by
  have hstab := scottHeight_stabilizesCompletely_of hcount M
  intro n N _ _ a b
  constructor
  · intro hBF
    -- BFEquiv α → BFEquiv (scottHeight M) by monotonicity
    have hBF_sh := BFEquiv.monotone hα hBF
    -- Upgrade from scottHeight to succ α (succ α ≥ scottHeight M)
    exact BFEquiv_upgrade_at_stabilization hstab hBF_sh (Order.succ α)
      (le_trans hα (Order.le_succ α))
  · exact BFEquiv.of_succ

/-- Scott height is less than ω₁ for countable structures. -/

theorem scottHeight_lt_omega1 (M : Type w) [L.Structure M] [Countable M] :
    scottHeight (L := L) M < Ordinal.omega 1 :=
  scottHeight_lt_omega1_of countableRefinementHypothesis M

/-- At Scott height, all tuple sizes have stabilized (BFEquiv α ↔ BFEquiv (succ α)). -/
theorem scottHeight_stabilizesCompletely (M : Type w) [L.Structure M] [Countable M] :
    StabilizesCompletely (L := L) M (scottHeight (L := L) M) :=
  scottHeight_stabilizesCompletely_of countableRefinementHypothesis M

/-- Scott height is invariant under L-isomorphism. -/
theorem scottHeight_eq_of_equiv
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N]
    (e : M ≃[L] N) :
    scottHeight (L := L) M = scottHeight (L := L) N := by
  unfold scottHeight
  apply le_antisymm
  · -- scottHeight M ≤ scottHeight N: show S_N ⊆ S_M
    apply csInf_le_csInf
    · -- S_M is BddBelow
      exact ⟨0, fun _ _ => bot_le⟩
    · -- S_N is nonempty: exists_complete_stabilization N gives a member
      obtain ⟨α, _, hstab⟩ := exists_complete_stabilization (L := L) N
      exact ⟨α, fun {n} a P _ _ b hBF => (hstab n P a b).mp hBF⟩
    · -- S_N ⊆ S_M
      intro α hα_N
      simp only [Set.mem_ofPred_eq] at hα_N ⊢
      intro n a P _ _ b hBF
      -- Translate a to N via e: BFEquiv α (e ∘ a) b
      have h1 : BFEquiv (L := L) α n (e ∘ a) b :=
        (equiv_implies_BFEquiv e α n a).symm.trans hBF
      -- Use α ∈ S_N to upgrade: BFEquiv (succ α) (e ∘ a) b
      have h2 : BFEquiv (L := L) (Order.succ α) n (e ∘ a) b :=
        hα_N (e ∘ a) P b h1
      -- Translate back: BFEquiv (succ α) a b
      exact (equiv_implies_BFEquiv e (Order.succ α) n a).trans h2
  · -- scottHeight N ≤ scottHeight M: show S_M ⊆ S_N
    apply csInf_le_csInf
    · exact ⟨0, fun _ _ => bot_le⟩
    · obtain ⟨α, _, hstab⟩ := exists_complete_stabilization (L := L) M
      exact ⟨α, fun {n} a P _ _ b hBF => (hstab n P a b).mp hBF⟩
    · intro α hα_M
      simp only [Set.mem_ofPred_eq] at hα_M ⊢
      intro n a P _ _ b hBF
      have h1 : BFEquiv (L := L) α n (e.symm ∘ a) b :=
        (equiv_implies_BFEquiv e.symm α n a).symm.trans hBF
      have h2 : BFEquiv (L := L) (Order.succ α) n (e.symm ∘ a) b :=
        hα_M (e.symm ∘ a) P b h1
      exact (equiv_implies_BFEquiv e.symm (Order.succ α) n a).trans h2

end Language

end FirstOrder

end

end _Consolidated_005

-- Source: InfinitaryLogic.Scott.Height.CanonicalSentence
section _Consolidated_006

/-!
# Canonical Scott Sentence

The canonical Scott sentence of a structure M is the Scott formula at Scott
height level for the empty tuple. It is the "optimal" Scott sentence whose
quantifier rank is minimized among Scott formulas.

## Main Definitions

- `canonicalScottSentence`: The Scott formula at Scott height for the empty tuple.

## Main Results

- `canonicalScottSentence_iff_potentialIso`: Characterizes potential isomorphism.
- `canonicalScottSentence_characterizes`: For countable structures, characterizes isomorphism.
- `canonicalScottSentence_equiv_scottSentence`: Semantically equivalent to the standard Scott
sentence.
- `canonicalScottSentence_qrank`: Quantifier rank bounded by scottHeight + ω.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal

/-- The canonical Scott sentence of a structure M, defined as the Scott formula at Scott
height level for the empty tuple.

This is the "optimal" Scott sentence in the sense that its quantifier rank is minimized
(among Scott formulas). It characterizes the structure up to potential isomorphism,
and for countable structures, up to isomorphism. -/
noncomputable def canonicalScottSentence (M : Type w) [L.Structure M] [Countable M] :
    L.Formulaω (Fin 0) :=
  scottFormula (L := L) (M := M) Fin.elim0 (scottHeight (L := L) M)

/-- The canonical Scott sentence realizes in N iff BFEquiv at scottHeight. -/
private theorem canonicalScottSentence_iff_BFEquiv0
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w'} [L.Structure N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    BFEquiv (L := L) (scottHeight (L := L) M) 0
      (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
  unfold canonicalScottSentence Formulaω.realize_as_sentence
  exact realize_scottFormula_iff_BFEquiv _ _ _ (scottHeight_lt_omega1_of hcount M)

/-- Conditional variant of `canonicalScottSentence_iff_potentialIso`. -/
theorem canonicalScottSentence_iff_potentialIso_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    Nonempty (PotentialIso L M N) := by
  constructor
  · intro h
    rw [canonicalScottSentence_iff_BFEquiv0 hcount] at h
    have hstab := scottHeight_stabilizesCompletely_of hcount M
    exact ⟨{
      family := { p | BFEquiv (L := L) (scottHeight (L := L) M) p.1 p.2.1 p.2.2 }
      empty_mem := h
      compatible := fun p hp =>
        (BFEquiv.zero p.2.1 p.2.2).mp (BFEquiv.monotone bot_le hp)
      forth := fun ⟨k, a, b⟩ hp m => by
        simp only [Set.mem_ofPred_eq] at hp ⊢
        exact BFEquiv.forth ((hstab k N a b).mp hp) m
      back := fun ⟨k, a, b⟩ hp n' => by
        simp only [Set.mem_ofPred_eq] at hp ⊢
        exact BFEquiv.back ((hstab k N a b).mp hp) n'
    }⟩
  · intro ⟨P⟩
    rw [canonicalScottSentence_iff_BFEquiv0 hcount]
    exact P.implies_BFEquiv_all (scottHeight (L := L) M)

/-- Conditional variant of `canonicalScottSentence_characterizes`. -/
theorem canonicalScottSentence_characterizes_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    Nonempty (M ≃[L] N) := by
  rw [canonicalScottSentence_iff_BFEquiv0 hcount]
  constructor
  · exact BFEquiv_stabilization_implies_equiv (scottHeight_stabilizesCompletely_of hcount M)
  · intro ⟨e⟩
    rw [← comp_fin_elim0 e]
    exact equiv_implies_BFEquiv e _ 0 Fin.elim0

/-- Conditional variant of `canonicalScottSentence_equiv_scottSentence`. -/
theorem canonicalScottSentence_equiv_scottSentence_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    (scottSentence (L := L) M).realize_as_sentence N := by
  rw [canonicalScottSentence_characterizes_of hcount, scottSentence_characterizes_of hcount]

/-- Conditional variant of `canonicalScottSentence_qrank`. -/
theorem canonicalScottSentence_qrank_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    (canonicalScottSentence (L := L) M).qrank ≤
    scottHeight (L := L) M + Ordinal.omega0 :=
  le_trans
    (scottFormula_qrank_le Fin.elim0 _ (scottHeight_lt_omega1_of hcount M))
    le_self_add

/-- The canonical Scott sentence characterizes potential isomorphism. -/
theorem canonicalScottSentence_iff_potentialIso
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    Nonempty (PotentialIso L M N) :=
  canonicalScottSentence_iff_potentialIso_of countableRefinementHypothesis

/-- For countable structures, the canonical Scott sentence characterizes isomorphism. -/
theorem canonicalScottSentence_characterizes
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    Nonempty (M ≃[L] N) :=
  canonicalScottSentence_characterizes_of countableRefinementHypothesis

/-- The canonical Scott sentence is semantically equivalent to the standard Scott sentence. -/
theorem canonicalScottSentence_equiv_scottSentence
    {M : Type w} [L.Structure M] [Countable M]
    {N : Type w} [L.Structure N] [Countable N] :
    (canonicalScottSentence (L := L) M).realize_as_sentence N ↔
    (scottSentence (L := L) M).realize_as_sentence N :=
  canonicalScottSentence_equiv_scottSentence_of countableRefinementHypothesis

/-- The quantifier rank of the canonical Scott sentence is bounded. -/
theorem canonicalScottSentence_qrank
    (M : Type w) [L.Structure M] [Countable M] :
    (canonicalScottSentence (L := L) M).qrank ≤
    scottHeight (L := L) M + Ordinal.omega0 :=
  canonicalScottSentence_qrank_of countableRefinementHypothesis M

end Language

end FirstOrder

end

end _Consolidated_006

-- Source: InfinitaryLogic.Scott.Height.RankBounds
section _Consolidated_007

/-!
# Rank Bounds: sr, AttainedScottRank, and rank-height relations

This file defines `sr` (the supremum of element ranks without the +1 adjustment)
and `AttainedScottRank`, and proves bounds relating `sr`, `scottRank`, and
`scottHeight`.

## Main Definitions

- `sr`: Supremum of element ranks (without +1), as opposed to `scottRank` (with +1).
- `AttainedScottRank`: Whether the supremum in `sr` is attained by some element.

## Main Results

- `sr_le_scottRank`: sr ≤ scottRank always.
- `sr_le_scottHeight_of`: sr ≤ scottHeight (conditional on CRH), and the unconditional
  `sr_le_scottHeight` (through `countableRefinementHypothesis`).
- `scottRank_le_scottHeight_succ_of`: scottRank ≤ scottHeight + 1 (conditional on CRH), and the
  unconditional `scottRank_le_scottHeight_succ`.
- `stabilizationOrdinal_le_scottHeight`: whole-model recognition happens no later than complete
  stabilization.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Ordinal

/-- The supremum of element ranks without the +1 adjustment.

Compare with `scottRank`, which is `⨆ m, elementRank m + 1`.  Like `elementRank`, this `sr` is
element-based and cross-structure: each `elementRank m` compares the singleton `![m]` with
tuples of other countable structures.  It is not an internal (orbit) rank defined from the
automorphism orbits of `M` (for that, see `orbitRank` and `internalScottRank` in
`Scott/OrbitRank.lean`); on the infinite pure set `ℕ` every element has `elementRank = ω`
(`scripts/check_rank_convention_regressions.lean`), although every tuple has orbit rank `0`
(`orbitRank_pureSet`).
See the convention table in the module docstring of `Scott/Height/Defs.lean`. -/
noncomputable def sr (M : Type w) [L.Structure M] [Countable M] : Ordinal.{0} :=
  ⨆ (m : M), elementRank (L := L) m

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- sr ≤ scottRank always holds, since scottRank = ⨆ m, elementRank m + 1 ≥ ⨆ m, elementRank m. -/
theorem sr_le_scottRank (M : Type w) [L.Structure M] [Countable M] :
    sr (L := L) M ≤ scottRank (L := L) M := by
  unfold sr scottRank
  have : Small.{0} M := Countable.toSmall M
  apply Ordinal.iSup_le
  intro m
  calc elementRank (L := L) m
      ≤ elementRank (L := L) m + 1 := le_self_add
    _ ≤ ⨆ m, elementRank (L := L) m + 1 := Ordinal.le_iSup _ m

/-- The element-rank supremum `sr` is bounded by `scottHeight`.

Since `scottHeight M` is a complete stabilization ordinal (conditional on
`CountableRefinementHypothesis`), every `elementRank m ≤ scottHeight M`, so
the supremum `sr M = ⨆ m, elementRank m ≤ scottHeight M`. -/
theorem sr_le_scottHeight_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    sr (L := L) M ≤ scottHeight (L := L) M := by
  unfold sr
  have : Small.{0} M := Countable.toSmall M
  apply Ordinal.iSup_le
  intro m
  exact elementRank_le_completeStab (scottHeight_stabilizesCompletely_of hcount M) m

/-- `sr M ≤ scottHeight M`: the unconditional form of `sr_le_scottHeight_of`, through
`countableRefinementHypothesis`. -/
theorem sr_le_scottHeight (M : Type w) [L.Structure M] [Countable M] :
    sr (L := L) M ≤ scottHeight (L := L) M :=
  sr_le_scottHeight_of countableRefinementHypothesis M

/-- `scottRank M ≤ scottHeight M + 1`.

Since `scottRank M = ⨆ m, elementRank m + 1` and each `elementRank m ≤ scottHeight M`
(via `elementRank_le_completeStab` at the complete stabilization ordinal `scottHeight M`),
we get `scottRank M ≤ scottHeight M + 1`. Conditional on
`CountableRefinementHypothesis`. -/
theorem scottRank_le_scottHeight_succ_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    (M : Type w) [L.Structure M] [Countable M] :
    scottRank (L := L) M ≤ scottHeight (L := L) M + 1 := by
  unfold scottRank
  have : Small.{0} M := Countable.toSmall M
  apply Ordinal.iSup_le
  intro m
  have h_bound := elementRank_le_completeStab (scottHeight_stabilizesCompletely_of hcount M) m
  have h := (Ordinal.add_le_add_iff_right 1).mpr h_bound
  convert h using 2 <;> simp [Nat.cast_one]

/-- `scottRank M ≤ scottHeight M + 1`: the unconditional form of
`scottRank_le_scottHeight_succ_of`, through `countableRefinementHypothesis`. -/
theorem scottRank_le_scottHeight_succ (M : Type w) [L.Structure M] [Countable M] :
    scottRank (L := L) M ≤ scottHeight (L := L) M + 1 :=
  scottRank_le_scottHeight_succ_of countableRefinementHypothesis M

/-- Whole-model recognition happens no later than complete stabilization:
`stabilizationOrdinal M ≤ scottHeight M`. -/
theorem stabilizationOrdinal_le_scottHeight (M : Type w) [L.Structure M] [Countable M] :
    stabilizationOrdinal (L := L) M ≤ scottHeight (L := L) M := by
  refine csInf_le' fun N _ _ ↦ ⟨BFEquiv_stabilization_implies_equiv
    (scottHeight_stabilizesCompletely M), fun ⟨e⟩ ↦ ?_⟩
  simpa only [comp_fin_elim0] using equiv_implies_BFEquiv e (scottHeight (L := L) M) 0 Fin.elim0

/-- A structure has attained Scott rank if some element achieves the supremum `sr`.

This is an important distinction in the theory of Scott rank: when the rank is
attained, the structure has a "witness" element of maximal complexity. -/
def AttainedScottRank (M : Type w) [L.Structure M] [Countable M] : Prop :=
  ∃ (m : M), elementRank (L := L) m = sr (L := L) M

end Language

end FirstOrder

end

end _Consolidated_007

-- Source: InfinitaryLogic.Scott.Height
section _Consolidated_008

/-!
# Scott Height and Canonical Scott Sentence

This module re-exports the three components of the Scott height analysis:

- `Scott.Height.Defs`: `scottHeight` definition and core properties
  (stabilization, invariance under isomorphism, `scottHeight < ω₁`).
- `Scott.Height.CanonicalSentence`: `canonicalScottSentence` definition and
  characterization theorems (potential isomorphism, isomorphism for countable
  structures, equivalence to the standard Scott sentence, quantifier rank bound).
- `Scott.Height.RankBounds`: `sr` (element rank supremum without +1),
  `AttainedScottRank`, and bounds relating `sr`, `scottRank`, and `scottHeight`.

## References

- [KK04], §1.3
- [Mar16]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_008
