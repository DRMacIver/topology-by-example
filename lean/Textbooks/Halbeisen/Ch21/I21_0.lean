/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.0: a dominating real yields a splitting real

The item says that if a forcing extension contains a real dominating the ground-model reals, then it contains a
real splitting every infinite ground-model set. The book's proof follows its Theorem 9.3: from a real `f` it
builds the set `σ_f` of naturals, the union of the blocks `[f^(2n) 0, f^(2n+1) 0)`, and it shows that `σ_f`
splits every infinite set whose increasing enumeration is dominated by `f`.

The Lean statements are about the combinatorial core, relativised to a family `M` of functions `ℕ → ℕ`. A
member of `M` plays the role of the increasing enumeration of a ground-model infinite set, and the domination
hypothesis is required only on `M`. The Lean statement also records the book's normalisation step, that a
dominating function may be replaced by a strictly increasing one with positive value at `0`. The set `σ_f` is a
local construction (`dominatingBlockSet`), since the item names it only in its proof.

Not formalized: the meta-level statement about the ground model `V` and the generic extension `V[G]`, namely
that the generic extension contains such a real and that `σ_f` then lies in `V[G]`. These claims are
deferred-meta (they concern forcing extensions, not combinatorics), and the relativised statement below is the
in-scope content they reduce to.

Two readings are recorded. The book's splitting real splits each infinite ground-model set `y`; the Lean
statement takes `x` infinite with increasing enumeration in `M`, which is the same set of conditions read
through the enumeration. The book's `x ∈ [ω]^ω` clause is kept as the hypothesis `x.Infinite` (it is redundant,
since the range of a strictly increasing map is infinite).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 21.0 (the set `σ_f` of the proof, a local construction). For `f : ω → ω`, `σ_f` is the union
over `n` of the blocks `[f^(2n)(0), f^(2n+1)(0))`, where `f^k(0)` is the `k`-th iterate of `f` applied to `0`
(Mathlib's `f^[k] 0`, with `f^[0] 0 = 0`). -/
-- LOCAL DEF
def dominatingBlockSet (f : ℕ → ℕ) : Set ℕ :=
  ⋃ n : ℕ, Set.Ico (f^[2 * n] 0) (f^[2 * n + 1] 0)

/-- The iterates `f^[k] 0` form a strictly increasing sequence when `f` is strictly increasing and
`f 0 > 0`. -/
private theorem iterate_zero_strictMono {f : ℕ → ℕ} (hf : StrictMono f) (hf0 : 0 < f 0) :
    StrictMono (fun k => f^[k] 0) := by
  apply strictMono_nat_of_lt_succ
  intro k
  induction k with
  | zero => simpa using hf0
  | succ k ih =>
    show f^[k+1] 0 < f^[k+1+1] 0
    have e0 : f^[k+1] 0 = f (f^[k] 0) := Function.iterate_succ_apply' f k 0
    have e1 : f^[k+1+1] 0 = f (f^[k+1] 0) := Function.iterate_succ_apply' f (k+1) 0
    rw [e0, e1]
    exact hf ih

/-- Membership in the block set: for `f^[j] 0 ≤ y < f^[j+1] 0`, the number `y` lies in `σ_f` exactly
when `j` is even. The strict monotonicity of the iterates makes the block containing `y` unique. -/
private theorem mem_dominatingBlockSet_of_block {f : ℕ → ℕ} (hf : StrictMono (fun k => f^[k] 0))
    {j y : ℕ} (h1 : f^[j] 0 ≤ y) (h2 : y < f^[j+1] 0) :
    y ∈ dominatingBlockSet f ↔ Even j := by
  constructor
  · intro hy
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hy
    obtain ⟨hn1, hn2⟩ := hn
    have hlt1 : f^[2 * n] 0 < f^[j+1] 0 := lt_of_le_of_lt hn1 h2
    have hlt2 : f^[j] 0 < f^[2 * n + 1] 0 := lt_of_le_of_lt h1 hn2
    have e1 : 2 * n < j + 1 := hf.lt_iff_lt.mp hlt1
    have e2 : j < 2 * n + 1 := hf.lt_iff_lt.mp hlt2
    exact ⟨n, by omega⟩
  · rintro ⟨r, hr⟩
    refine Set.mem_iUnion.mpr ⟨r, ?_⟩
    have e : 2 * r = j := by omega
    rw [Set.mem_Ico, e]
    exact ⟨h1, h2⟩

/-- Halbeisen 21.0 (normalisation, the book's "without loss of generality"). If `f` dominates every member of
`M`, then some strictly increasing `f'` with `f' 0 > 0` dominates every member of `M`. -/
theorem exists_strictMono_dominating_on (M : Set (ℕ → ℕ)) (f : ℕ → ℕ)
    (hdom : ∀ g ∈ M, EventuallyLT g f) :
    ∃ f' : ℕ → ℕ, StrictMono f' ∧ 0 < f' 0 ∧ ∀ g ∈ M, EventuallyLT g f' := by
  refine ⟨fun n => ∑ i ∈ Finset.range (n + 1), (f i + 1), ?_, ?_, ?_⟩
  · apply strictMono_nat_of_lt_succ
    intro n
    show ∑ i ∈ Finset.range (n + 1), (f i + 1) < ∑ i ∈ Finset.range (n + 1 + 1), (f i + 1)
    rw [Finset.sum_range_succ (fun i => f i + 1) (n + 1)]
    omega
  · show 0 < ∑ i ∈ Finset.range (0 + 1), (f i + 1)
    simp
  · intro g hg
    obtain ⟨n0, hn0⟩ := hdom g hg
    refine ⟨n0, fun k hk => ?_⟩
    have h1 := hn0 k hk
    have hle : f k + 1 ≤ ∑ i ∈ Finset.range (k + 1), (f i + 1) :=
      Finset.single_le_sum (f := fun i => f i + 1) (fun i _ => Nat.zero_le _)
        (Finset.self_mem_range_succ k)
    show g k < ∑ i ∈ Finset.range (k + 1), (f i + 1)
    omega

/-- Halbeisen 21.0 (the core of the proof, relativised to `M`). Let `f` be strictly increasing with `f 0 > 0`,
and let `M` be a family of functions each eventually below `f`. Each infinite `x ⊆ ω` whose increasing
enumeration `g` belongs to `M` is cut by `σ_f` into two infinite pieces, `x ∩ σ_f` and `x \ σ_f`. -/
theorem dominating_block_set_splits (M : Set (ℕ → ℕ)) (f : ℕ → ℕ) (hf : StrictMono f) (hf0 : 0 < f 0)
    (hdom : ∀ g ∈ M, EventuallyLT g f) :
    ∀ x : Set ℕ, x.Infinite → ∀ g ∈ M, StrictMono g → Set.range g = x →
      Splits (dominatingBlockSet f) x := by
  intro x hx g hgM hgmono hgx
  subst hgx
  obtain ⟨n0, hn0⟩ := hdom g hgM
  have ha := iterate_zero_strictMono hf hf0
  have hk : ∀ k, k ≤ f^[k] 0 := fun k => ha.id_le k
  -- For `j ≥ n0`, the point `g (f^[j] 0)` lies in the block `[f^[j] 0, f^[j+1] 0)`.
  have key : ∀ j, n0 ≤ j → f^[j] 0 ≤ g (f^[j] 0) ∧ g (f^[j] 0) < f^[j+1] 0 := by
    intro j hj
    refine ⟨hgmono.id_le _, ?_⟩
    rw [Function.iterate_succ_apply']
    apply hn0
    exact le_trans hj (hk j)
  have hbig : ∀ j N, N < j → N < g (f^[j] 0) := fun j N hNj =>
    lt_of_lt_of_le (lt_of_lt_of_le hNj (hk j)) (hgmono.id_le _)
  constructor
  · apply Set.infinite_of_forall_exists_gt
    intro N
    have hj : n0 ≤ 2 * (n0 + N + 1) := by omega
    refine ⟨g (f^[2 * (n0 + N + 1)] 0), ⟨⟨f^[2 * (n0 + N + 1)] 0, rfl⟩, ?_⟩, ?_⟩
    · exact (mem_dominatingBlockSet_of_block ha (key _ hj).1 (key _ hj).2).mpr
        ⟨n0 + N + 1, by omega⟩
    · exact hbig _ N (by omega)
  · apply Set.infinite_of_forall_exists_gt
    intro N
    have hj : n0 ≤ 2 * (n0 + N + 1) + 1 := by omega
    refine ⟨g (f^[2 * (n0 + N + 1) + 1] 0), ⟨⟨f^[2 * (n0 + N + 1) + 1] 0, rfl⟩, ?_⟩, ?_⟩
    · intro hmem
      have hev := (mem_dominatingBlockSet_of_block ha (key _ hj).1 (key _ hj).2).mp hmem
      obtain ⟨r, hr⟩ := hev
      omega
    · exact hbig _ N (by omega)

end Halbeisen
