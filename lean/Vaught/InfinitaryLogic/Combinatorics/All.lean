/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.InitialSeg
public import Mathlib.Order.WellFounded
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# `InfinitaryLogic.Combinatorics.All`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Combinatorics.InfiniteRamsey
section _Consolidated_001

/-!
# Infinite Ramsey on `ℕ` for finite-arity `Bool` colorings

This file isolates the *pure* combinatorial residual consumed by the tail-weakened
Morley–Hanf extraction (`MorleyHanfExtractionTail`). The statement audit (2026-06-14)
established that the tail residual asks only for a **countable** sequence that is
**tail**-indiscernible for **countably many** finite-arity `Bool` colorings. That is an
*infinite Ramsey* fact on `ℕ` — **not** an `ℶ_{ω₁}` Erdős–Rado / partition-calculus theorem.
(The `ℶ_{ω₁}` beth schedule is a strictly stronger statement, needed only for full/uncountable
indiscernibility; it is not consumed by this bridge. See
`InfinitaryLogic/Conditional/MorleyHanfTransfer.lean`.)

## Main statement

* `infinite_ramsey_nat_arity` — single-coloring `n`-ary infinite Ramsey on `ℕ`: a `Bool`
  coloring of strictly-increasing `n`-tuples of `ℕ` has an order-embedding `f : ℕ ↪o ℕ` whose
  image is monochromatic. This is the genuine new combinatorics (to be proved by induction on
  the arity `n`, generalizing `infinite_ramsey_unary_nat`/`infinite_ramsey_pair_nat`).

The countable-family diagonal form `infinite_ramsey_nat_family` lives in
`InfiniteRamseyFamily.lean` and is derived from this single-coloring lemma. The model-side
extraction (`MorleyHanfExtractionTail`) is proved against the family form, verifying that the
cheap route discharges the conditional surface.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

open Set Classical in
/-- Prepend a head `a` to an `n`-tuple `w : Fin n ↪o ℕ` whose entries all exceed `a`,
producing the strictly-increasing `(n+1)`-tuple `(a, w 0, …, w (n-1))`. -/
private def consOEmb {n : ℕ} (a : ℕ) (w : Fin n ↪o ℕ) (h : ∀ k, a < w k) :
    Fin (n + 1) ↪o ℕ :=
  OrderEmbedding.ofStrictMono (Fin.cons a (w : Fin n → ℕ)) (by
    intro p q hpq
    induction p using Fin.cases with
    | zero => induction q using Fin.cases with
      | zero => exact absurd hpq (lt_irrefl _)
      | succ j => simpa only [Fin.cons_zero, Fin.cons_succ] using h j
    | succ i => induction q using Fin.cases with
      | zero => exact absurd hpq (by simp only [not_lt_zero, not_false_eq_true])
      | succ j =>
        simp only [Fin.cons_succ]; rw [w.lt_iff_lt]; exact (Fin.succ_lt_succ_iff).mp hpq)

open Classical in
/-- The `n`-ary coloring induced from an `(n+1)`-ary coloring `c` by fixing a head `a`:
on tuples whose entries all exceed `a` it returns `c` of the `cons`-extension, and is
otherwise junk (the junk values are never inspected). -/
private noncomputable def headColoring {n : ℕ} (c : (Fin (n + 1) ↪o ℕ) → Bool) (a : ℕ) :
    (Fin n ↪o ℕ) → Bool :=
  fun w => if h : ∀ k, a < w k then c (consOEmb a w h) else false

private lemma headColoring_spec {n : ℕ} (c : (Fin (n + 1) ↪o ℕ) → Bool) (a : ℕ)
    (w : Fin n ↪o ℕ) (h : ∀ k, a < w k) : headColoring c a w = c (consOEmb a w h) := by
  simp only [headColoring, dite_eq_left h]

open Set in
/-- Removing the least element of an infinite set of naturals (equivalently, intersecting
with the strictly-larger naturals) leaves an infinite set. -/
private lemma tailRegion_infinite {U : Set ℕ} (hU : U.Infinite) :
    (U ∩ {x | sInf U < x}).Infinite := by
  have hsub : U ∩ {x | sInf U < x} = U \ {sInf U} := by
    ext x
    simp only [mem_inter_iff, mem_ofPred_eq, mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨hxU, hlt⟩; exact ⟨hxU, by rintro rfl; exact absurd hlt (lt_irrefl _)⟩
    · rintro ⟨hxU, hne⟩
      refine ⟨hxU, ?_⟩
      rcases (Nat.sInf_le hxU).lt_or_eq with h | h
      · exact h
      · exact absurd h.symm hne
  rw [hsub]; exact hU.sdiff (Set.finite_singleton _)

open Classical in
/-- **Set-form finite-arity infinite Ramsey on `ℕ`** (the inductive core).

For any `Bool` coloring `c` of strictly-increasing `n`-tuples and any infinite `S ⊆ ℕ`,
there is an infinite `T ⊆ S` on which `c` is constant (every increasing `n`-tuple drawn
from `T` gets the same colour `b`). Proved by induction on the arity `n` via the classical
pre-homogeneous "reservoir" construction. -/
private theorem ramsey_infinite_subset :
    ∀ (n : ℕ) (c : (Fin n ↪o ℕ) → Bool) {S : Set ℕ}, S.Infinite →
    ∃ T ⊆ S, T.Infinite ∧ ∃ b, ∀ u : Fin n ↪o ℕ, (∀ k, u k ∈ T) → c u = b := by
  intro n
  induction n with
  | zero =>
    -- `Fin 0 ↪o ℕ` is a subsingleton, so any single colour works; take `T = S`.
    intro c S hS
    have hsub : Subsingleton (Fin 0 ↪o ℕ) :=
      ⟨fun u v => by apply RelEmbedding.ext; intro x; exact Fin.elim0 x⟩
    refine ⟨S, le_refl S, hS, c (Classical.choice ⟨OrderEmbedding.ofStrictMono Fin.elim0
      (fun p => Fin.elim0 p)⟩), ?_⟩
    intro u _
    rw [Subsingleton.elim u]
  | succ n IH =>
    intro c S hS
    -- Reservoir recursion: `R 0 = S`, and `R (k+1)` is the IH-homogeneous infinite subset
    -- of the tail-region of `R k` for the `n`-ary head-coloring at `a k = sInf (R k)`.
    let R : ℕ → {U : Set ℕ // U.Infinite} := fun k => Nat.rec ⟨S, hS⟩ (fun _ Rk =>
      ⟨(IH (headColoring c (sInf Rk.1)) (tailRegion_infinite Rk.2)).choose,
       (IH (headColoring c (sInf Rk.1)) (tailRegion_infinite Rk.2)).choose_spec.2.1⟩) k
    set a : ℕ → ℕ := fun k => sInf (R k).1 with ha_def
    set γ : ℕ → Bool := fun k =>
      (IH (headColoring c (sInf (R k).1)) (tailRegion_infinite (R k).2)).choose_spec.2.2.choose
      with hγ_def
    -- `R (k+1)` sits inside the tail-region of `R k`, and `c` of any head-`(a k)` extension
    -- of an `n`-tuple drawn from `R (k+1)` has the constant colour `γ k`.
    have hstep_sub : ∀ k, (R (k + 1)).1 ⊆ (R k).1 ∩ {x | a k < x} := fun k =>
      (IH (headColoring c (sInf (R k).1)) (tailRegion_infinite (R k).2)).choose_spec.1
    have hstep_homog : ∀ k (u : Fin n ↪o ℕ), (∀ j, u j ∈ (R (k + 1)).1) →
        headColoring c (a k) u = γ k := fun k u hu =>
      (IH (headColoring c (sInf (R k).1))
        (tailRegion_infinite (R k).2)).choose_spec.2.2.choose_spec u hu
    -- Nesting of reservoirs and monotonicity of the heads.
    have hnested : ∀ k, (R (k + 1)).1 ⊆ (R k).1 := fun k x hx => (hstep_sub k hx).1
    have hantitone : ∀ {i j : ℕ}, i ≤ j → (R j).1 ⊆ (R i).1 := by
      intro i j hij
      induction j with
      | zero => simp_all only [le_inf_iff, Bool.exists_bool, true_and, Subtype.coe_le_coe,
          nonpos_iff_eq_zero, Std.le_refl]
      | succ k ih =>
        rcases Nat.lt_or_ge i (k + 1) with h | h
        · exact (hnested k).trans (ih (Nat.lt_succ_iff.mp h))
        · have : i = k + 1 := le_antisymm hij h
          subst this; rfl
    have ha_mem : ∀ k, a k ∈ (R k).1 := fun k => Nat.sInf_mem (R k).2.nonempty
    have ha_lt_succ : ∀ k, a k < a (k + 1) := fun k => (hstep_sub k (ha_mem (k + 1))).2
    have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_lt_succ
    have ha_mem_res : ∀ {i j : ℕ}, i < j → a j ∈ (R (i + 1)).1 := fun {i j} hij =>
      hantitone hij (ha_mem j)
    -- Unary pigeonhole: the head-colour sequence `γ` is constant on an infinite index set.
    have hpigeon : ∃ (b : Bool) (I : Set ℕ), I.Infinite ∧ ∀ k ∈ I, γ k = b := by
      by_cases hT : {k | γ k = true}.Infinite
      · exact ⟨true, _, hT, fun k hk => hk⟩
      · refine ⟨false, {k | γ k = false}, ?_, fun k hk => hk⟩
        have hcover : {k | γ k = true} ∪ {k | γ k = false} = Set.univ := by
          ext k; cases γ k <;> simp
        have hunion : ({k | γ k = true} ∪ {k | γ k = false}).Infinite := by
          rw [hcover]; exact Set.infinite_univ
        exact (Set.infinite_union.mp hunion).resolve_left hT
    obtain ⟨b, I, hI_inf, hI_const⟩ := hpigeon
    refine ⟨a '' I, ?_, hI_inf.image (ha_mono.injective.injOn), b, ?_⟩
    · rintro _ ⟨k, _, rfl⟩
      exact hantitone (Nat.zero_le k) (ha_mem k)
    · -- Any increasing `(n+1)`-tuple `t` from `a '' I` is `(a (idx 0), …, a (idx n))` with
      -- `idx` strictly increasing and `idx 0 ∈ I`; its colour is `γ (idx 0) = b`.
      intro t ht
      have hidx : ∀ p, ∃ k ∈ I, a k = t p := fun p => ht p
      let idx : Fin (n + 1) → ℕ := fun p => (hidx p).choose
      have hidx_mem : ∀ p, idx p ∈ I := fun p => (hidx p).choose_spec.1
      have hidx_eq : ∀ p, a (idx p) = t p := fun p => (hidx p).choose_spec.2
      have hidx_mono : StrictMono idx := by
        intro p q hpq
        have : a (idx p) < a (idx q) := by rw [hidx_eq p, hidx_eq q]; exact t.lt_iff_lt.mpr hpq
        exact ha_mono.lt_iff_lt.mp this
      let w : Fin n ↪o ℕ := OrderEmbedding.ofStrictMono (fun j => t j.succ) (by
        intro p q hpq; exact t.lt_iff_lt.mpr (Fin.succ_lt_succ_iff.mpr hpq))
      have hw_lt : ∀ j, t 0 < w j := fun j => t.lt_iff_lt.mpr (Fin.succ_pos j)
      have ht_eq : t = consOEmb (t 0) w hw_lt := by
        apply RelEmbedding.ext
        intro p
        induction p using Fin.cases with
        | zero => rfl
        | succ j => rfl
      have h0 : t 0 = a (idx 0) := (hidx_eq 0).symm
      have hw_mem : ∀ j, w j ∈ (R (idx 0 + 1)).1 := by
        intro j
        show t j.succ ∈ (R (idx 0 + 1)).1
        rw [← hidx_eq j.succ]
        exact ha_mem_res (hidx_mono (Fin.succ_pos j))
      rw [ht_eq, ← headColoring_spec c (t 0) w hw_lt, h0]
      rw [hstep_homog (idx 0) w hw_mem]
      exact hI_const (idx 0) (hidx_mem 0)

/-- **Single-coloring finite-arity infinite Ramsey on `ℕ`.**

For any `Bool` coloring `c` of strictly-increasing `n`-tuples of `ℕ` (presented as order
embeddings `Fin n ↪o ℕ`), there is an order embedding `f : ℕ ↪o ℕ` such that `c` is constant on
all `n`-tuples drawn from the range of `f` (every such tuple has the form `u.trans f`).

This is the genuine combinatorial residual of the cheap Morley–Hanf route: it generalizes the
unary (`infinite_ramsey_unary_nat`) and pair (`infinite_ramsey_pair_nat`) cases in
`ErdosRado.lean` to all finite arities, and is provable by induction on `n`. It does **not**
require any beth/partition-calculus machinery. -/
theorem infinite_ramsey_nat_arity (n : ℕ) (c : (Fin n ↪o ℕ) → Bool) :
    ∃ f : ℕ ↪o ℕ, ∀ u v : Fin n ↪o ℕ, c (u.trans f) = c (v.trans f) := by
  -- Extract an infinite monochromatic `T ⊆ ℕ` from the set-form helper, then enumerate it.
  obtain ⟨T, -, hT_inf, b, hb⟩ := ramsey_infinite_subset n c (S := Set.univ) Set.infinite_univ
  let f : ℕ ↪o ℕ := OrderEmbedding.ofStrictMono (Nat.nth (· ∈ T)) (Nat.nth_strictMono hT_inf)
  have hf_mem : ∀ k, f k ∈ T := fun k => Nat.nth_mem_of_infinite hT_inf k
  refine ⟨f, fun u v => ?_⟩
  rw [hb (u.trans f) (fun k => hf_mem (u k)), hb (v.trans f) (fun k => hf_mem (v k))]

end

end _Consolidated_001

-- Source: InfinitaryLogic.Combinatorics.InfiniteRamseyFamily
section _Consolidated_002

/-!
# Countable-family diagonal infinite Ramsey on `ℕ`

This file derives the countable-family ("eventually homogeneous for every coloring") form of
infinite Ramsey from the single-coloring lemma `infinite_ramsey_nat_arity`, by diagonalizing a
descending chain of order-embeddings — one homogenization step per coloring.

This is the pure combinatorial residual consumed by `MorleyHanfExtractionTail` (the cheap route
of the tail-weakened Morley–Hanf extraction; see
`InfinitaryLogic/Conditional/MorleyHanfTransfer.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

/-- The descending chain of homogenizing embeddings: `familyEmb c (k+1)` homogenizes coloring
`c k` (post-composed with the previous step), so `Set.range (familyEmb c (k+1)) ⊆
Set.range (familyEmb c k)`. -/
private noncomputable def familyEmb (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) : ℕ → (ℕ ↪o ℕ)
  | 0 => RelEmbedding.refl (· ≤ ·)
  | k + 1 =>
      (infinite_ramsey_nat_arity (c k).1
        (fun w => (c k).2 (w.trans (familyEmb c k)))).choose.trans (familyEmb c k)

/-- Definitional unfolding of `familyEmb` at a successor. -/
private theorem familyEmb_succ (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) (k : ℕ) :
    familyEmb c (k + 1) =
      (infinite_ramsey_nat_arity (c k).1
        (fun w => (c k).2 (w.trans (familyEmb c k)))).choose.trans (familyEmb c k) := rfl

/-- Per-step homogeneity: at level `k`, coloring `c k` is constant on tuples drawn through
`familyEmb c (k+1)`. -/
private theorem familyEmb_homog (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) (k : ℕ)
    (u v : Fin (c k).1 ↪o ℕ) :
    (c k).2 (u.trans (familyEmb c (k + 1))) = (c k).2 (v.trans (familyEmb c (k + 1))) := by
  set fk := (infinite_ramsey_nat_arity (c k).1
    (fun w => (c k).2 (w.trans (familyEmb c k)))).choose with hfk
  have hspec := (infinite_ramsey_nat_arity (c k).1
    (fun w => (c k).2 (w.trans (familyEmb c k)))).choose_spec
  rw [← hfk] at hspec
  have key : ∀ (w : Fin (c k).1 ↪o ℕ),
      w.trans (familyEmb c (k + 1)) = (w.trans fk).trans (familyEmb c k) := by
    intro w; rw [familyEmb_succ]; ext x; rfl
  rw [key u, key v]
  exact hspec _ _

/-- One step of the descending chain: the range shrinks. -/
private theorem familyEmb_range_succ_subset (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) (k : ℕ) :
    Set.range (familyEmb c (k + 1)) ⊆ Set.range (familyEmb c k) := by
  rintro x ⟨j, rfl⟩; rw [familyEmb_succ]; exact ⟨_, rfl⟩

/-- The ranges form an antitone chain. -/
private theorem familyEmb_range_antitone (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) :
    Antitone (fun k => Set.range (familyEmb c k)) :=
  antitone_nat_of_succ_le (familyEmb_range_succ_subset c)

/-- The diagonal of the chain: `diag c m` lands in `Set.range (familyEmb c m)` and is strictly
increasing in `m`. -/
private noncomputable def diag (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) : ℕ → ℕ
  | 0 => familyEmb c 0 0
  | k + 1 => familyEmb c (k + 1) (diag c k + 1)

/-- The diagonal is strictly increasing. -/
private theorem diag_strictMono (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) : StrictMono (diag c) := by
  apply strictMono_nat_of_lt_succ
  intro k
  show diag c k < familyEmb c (k + 1) (diag c k + 1)
  have h1 : diag c k + 1 ≤ familyEmb c (k + 1) (diag c k + 1) :=
    (familyEmb c (k + 1)).strictMono.le_apply
  omega

/-- Each diagonal value lives in the range of the corresponding chain embedding. -/
private theorem diag_mem_range (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) (m : ℕ) :
    diag c m ∈ Set.range (familyEmb c m) := by
  cases m with
  | zero => exact ⟨0, rfl⟩
  | succ k => exact ⟨diag c k + 1, rfl⟩

/-- A tuple whose entries all lie in `Set.range p` factors as `w'.trans p` for some `w'`. -/
private theorem factor_through_range {m : ℕ} (p : ℕ ↪o ℕ) (w : Fin m ↪o ℕ)
    (hmem : ∀ k, w k ∈ Set.range p) : ∃ w' : Fin m ↪o ℕ, w = w'.trans p := by
  choose g hg using hmem
  have hg_sm : StrictMono g := by
    intro a b hab
    have : p (g a) < p (g b) := by rw [hg a, hg b]; exact w.strictMono hab
    exact p.lt_iff_lt.mp this
  refine ⟨OrderEmbedding.ofStrictMono g hg_sm, ?_⟩
  ext k
  rw [RelEmbedding.trans_apply]
  show w k = p ((OrderEmbedding.ofStrictMono g hg_sm) k)
  rw [OrderEmbedding.coe_ofStrictMono]
  exact (hg k).symm

/-- **Countable-family diagonal infinite Ramsey on `ℕ`.**

Given countably many finite-arity `Bool` colorings `c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool`, there is
a single order embedding `g : ℕ ↪o ℕ` and, for each coloring `c i`, a cutoff `N` beyond which
`c i` is constant on all `n`-tuples `u.trans g` whose underlying indices are all `≥ N`.

Diagonalization of `infinite_ramsey_nat_arity`: build a descending chain of embeddings
`p 0 ⊇ p 1 ⊇ …` (in the sense `Set.range (p (k+1)) ⊆ Set.range (p k)`), where `p (k+1)`
homogenizes coloring `c k`; then read off a strictly increasing diagonal `g` with
`g j ∈ Set.range (p j)`. Every order-embedding `ℕ ↪o ℕ` has unbounded range, so the diagonal is
well-defined and strictly increasing, and a deep tuple `u` (indices `≥ i+1`) has `u.trans g`
landing in `Set.range (p (i+1))`, where `c i` is constant. -/
theorem infinite_ramsey_nat_family (c : ℕ → Σ n, (Fin n ↪o ℕ) → Bool) :
    ∃ g : ℕ ↪o ℕ, ∀ i : ℕ, ∃ N : ℕ,
      ∀ u v : Fin (c i).1 ↪o ℕ,
        (∀ k, N ≤ u k) → (∀ k, N ≤ v k) →
        (c i).2 (u.trans g) = (c i).2 (v.trans g) := by
  refine ⟨OrderEmbedding.ofStrictMono (diag c) (diag_strictMono c), ?_⟩
  set g := OrderEmbedding.ofStrictMono (diag c) (diag_strictMono c) with hg
  intro i
  refine ⟨i + 1, ?_⟩
  intro u v hu hv
  -- A deep tuple (entries `≥ i+1`) lands in `Set.range (familyEmb c (i+1))`.
  have hgval : ∀ (w : Fin (c i).1 ↪o ℕ), (∀ k, i + 1 ≤ w k) →
      ∀ k, (w.trans g) k ∈ Set.range (familyEmb c (i + 1)) := by
    intro w hw k
    rw [RelEmbedding.trans_apply]
    show g (w k) ∈ Set.range (familyEmb c (i + 1))
    rw [hg, OrderEmbedding.coe_ofStrictMono]
    exact familyEmb_range_antitone c (hw k) (diag_mem_range c (w k))
  obtain ⟨u', hu'⟩ := factor_through_range (familyEmb c (i + 1)) (u.trans g) (hgval u hu)
  obtain ⟨v', hv'⟩ := factor_through_range (familyEmb c (i + 1)) (v.trans g) (hgval v hv)
  rw [hu', hv']
  exact familyEmb_homog c i u' v'

end

end _Consolidated_002

-- Source: InfinitaryLogic.Combinatorics.PairErdosRadoGeneral
section _Consolidated_003

/-!
# Pair Erdős–Rado, parameterized by the color bound `κ`

The color-parameterized pair Erdős–Rado theorem: for any infinite cardinal `κ` and any
color type `C` with `#C ≤ κ`, every pair coloring `cR : (Fin 2 ↪o Source κ) → C` of the
source order `Source κ = (Order.succ (2 ^ κ)).ord.ToType` (the initial well-order of the
successor of `2 ^ κ`) admits a `(Order.succ κ).ord`-indexed strict-mono suborder on which
`cR` is constant. In partition-calculus notation: `(2 ^ κ)⁺ → (κ⁺)²_κ`.

This is a fresh-namespace (`PairERGen`) port of the proven Bool/ℵ₀ theorem
`FirstOrder.Combinatorics.erdos_rado_pair_omega1` from `Combinatorics/ErdosRado.lean`,
with the renaming table `Bool → C`, `ℶ_1 → 2 ^ κ`, `ℵ_1 → Order.succ κ`,
`ω_1 → (Order.succ κ).ord`. The legacy theorem's shape is recovered as the `κ = ℵ₀`
specialization `erdos_rado_pair_omega1_from_general`. The consumers are the
end-homogenization engine (`EndHomogeneousErdosRado.lean`) and the finite-arity induction
(`FiniteArityErdosRadoInduction.lean`, culminating in the bounded
`finiteArityErdosRadoBounded`), which need the color bound at `κ = ℶ_1` (colors = functions
on continuum-indexed positions); the all-arity `FiniteArityErdosRadoOmega1` is false-shaped
(statement audit 2026-07-07 — see its docstring).

## Structure

- **`CardinalHelpers`**: all cardinal arithmetic isolated — source cardinality,
  the level-count bound `#(β.ToType → C) ≤ 2 ^ κ` for `β < (succ κ).ord`, the
  counting-core product `succ κ * 2 ^ κ = 2 ^ κ`, and the subset order-iso lemma.
- **EHMR canonical partition tree** (sections mirroring the source A–H): nodes are
  recorded-color sequences `β.ToType → C`, reps are chosen minima of successor sets,
  the coverage `y`-path shows every source element is some node's chosen rep, counting
  forces a live node of length `≥ (succ κ).ord`, and the resulting branch assembles
  into a `CoherentMajorityBranch` feeding the chain + pigeonhole endgame.
- **Headline**: `pairErdosRado_general`; regression: `erdos_rado_pair_omega1_from_general`;
  abstract-source wrapper: `pairErdosRado_general_of_large`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace FirstOrder.Combinatorics.PairERGen

/-! ### Generic toolbox (no `κ`): `pairEmbed`, pigeonhole, embeddings, order isos -/

section Toolbox

/-- Pair embedding: from an ordered pair `a < b` in a linearly-ordered
type, produce the canonical `Fin 2 ↪o α`. -/
noncomputable def pairEmbed {α : Type*} [LinearOrder α]
    {a b : α} (h : a < b) : Fin 2 ↪o α :=
  OrderEmbedding.ofStrictMono ![a, b] (by
    intro p q hpq
    match p, q, hpq with
    | ⟨0, _⟩, ⟨1, _⟩, _ => simpa only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero, Fin.mk_one,
        Matrix.cons_val_one, Matrix.cons_val_fin_one, gt_iff_lt] using h
    | ⟨0, _⟩, ⟨0, _⟩, hp => exact absurd hp (lt_irrefl _)
    | ⟨1, _⟩, ⟨1, _⟩, hp => exact absurd hp (lt_irrefl _)
    | ⟨1, _⟩, ⟨0, _⟩, hp =>
      have hval : (1 : ℕ) < 0 := hp
      exact absurd hval (by omega))

/-- Path-counting pigeonhole. A function out of a set of cardinality `≥ succ μ` into a
codomain of cardinality `≤ μ` (with `μ ≥ ℵ_0`) has some fiber of cardinality `≥ succ μ`.

Routes through `Cardinal.infinite_pigeonhole_card` with parameter `θ := succ μ`. The
regularity of `succ μ` (successor cardinals are regular) supplies the cofinality
hypothesis. -/
theorem exists_large_fiber_of_small_codomain
    {α β : Type u} {μ : Cardinal.{u}}
    (hμ : Cardinal.aleph0 ≤ μ)
    (hα : Cardinal.mk α ≥ Order.succ μ)
    (hβ : Cardinal.mk β ≤ μ)
    (f : α → β) :
    ∃ b : β, Order.succ μ ≤ Cardinal.mk (f ⁻¹' {b}) := by
  have hReg : (Order.succ μ).IsRegular := Cardinal.isRegular_succ hμ
  have hθ_le_α : Order.succ μ ≤ Cardinal.mk α := hα
  have hθ_ge_aleph0 : Cardinal.aleph0 ≤ Order.succ μ :=
    hμ.trans (Order.le_succ μ)
  -- `#β ≤ μ < succ μ = (succ μ).ord.cof`.
  have hcof : Cardinal.mk β < (Order.succ μ).ord.cof := by
    rw [hReg.cof_ord]
    exact hβ.trans_lt (Order.lt_succ_of_le le_rfl)
  exact Cardinal.infinite_pigeonhole_card f (Order.succ μ)
    hθ_le_α hθ_ge_aleph0 hcof

/-- Project-local replacement for the deprecated `Ordinal.initialSegToType` (deprecated in
favor of `Ordinal.type_le_iff`, from which this is extracted): the initial segment
embedding of `α.ToType` into `β.ToType` from `α ≤ β`. -/
noncomputable def initialSegOfLe {α β : Ordinal.{u}} (h : α ≤ β) : α.ToType ≤i β.ToType := by
  apply Classical.choice (Ordinal.type_le_iff.mp _)
  rwa [Ordinal.type_toType, Ordinal.type_toType]

/-- A well-ordered source of cardinality at least `c` admits an order-embedding from the
initial-ordinal well-order of cardinality `c`. Used by the abstract-source wrapper
`pairErdosRado_general_of_large` to pull the coloring back to `Source κ`. -/
theorem exists_ordToType_embedding_of_card_ge
    {I : Type} [LinearOrder I] [WellFoundedLT I]
    {c : Cardinal} (hI : Cardinal.mk I ≥ c) :
    Nonempty (c.ord.ToType ↪o I) := by
  -- `β := type (<_I) : Ordinal`.  `β.card = #I ≥ c`, hence `c.ord ≤ β`.
  set β : Ordinal := Ordinal.type (· < · : I → I → Prop) with hβ
  have hβ_card : β.card = Cardinal.mk I := Ordinal.card_type (· < ·)
  have hord_le : c.ord ≤ β := by
    rw [Cardinal.ord_le, hβ_card]; exact hI
  -- Initial-segment embedding `c.ord.ToType ≤i β.ToType`.
  have seg : c.ord.ToType ≤i β.ToType := initialSegOfLe hord_le
  -- `β.ToType` ≃o `I` via `type_toType β = β = type (<_I)`.
  have htype : @Ordinal.type β.ToType (· < ·) _ =
      @Ordinal.type I (· < ·) _ := by
    rw [Ordinal.type_toType]
  have hiso : Nonempty
      ((· < · : β.ToType → β.ToType → Prop) ≃r (· < · : I → I → Prop)) :=
    Ordinal.type_eq.mp htype
  obtain ⟨r⟩ := hiso
  exact ⟨seg.toOrderEmbedding.trans (OrderIso.ofRelIsoLT r).toOrderEmbedding⟩

/-- Any subset of `c.ord.ToType` of cardinality at least `c` is order-isomorphic to
`c.ord.ToType` (the generalization of the legacy `ℵ_1`-subset-of-`ω_1` lemma).

Proof outline: the subset's order type `β` satisfies `β ≤ c.ord` (suborder) and
`β.card ≥ c`; since `c.ord` is the *least* ordinal of cardinality `c`, any `β < c.ord`
would force `β.card < c` (`Cardinal.lt_ord`), a contradiction. So `β = c.ord`, giving a
`RelIso` transported to an `OrderIso`. -/
theorem ordIso_ordToType_of_card_ge {c : Cardinal.{0}}
    {S : Set c.ord.ToType}
    (hS : Cardinal.mk S ≥ c) :
    Nonempty (S ≃o c.ord.ToType) := by
  have : IsWellOrder S (· < ·) := inferInstance
  set β : Ordinal.{0} := @Ordinal.type S (· < ·) _ with hβ
  -- The inclusion `S ↪o c.ord.ToType`.
  let incl : S ↪o c.ord.ToType := OrderEmbedding.subtype _
  -- `β ≤ c.ord`.
  have hβ_le : β ≤ c.ord := by
    have : @Ordinal.type c.ord.ToType (· < ·) _ = c.ord := Ordinal.type_toType _
    rw [← this]
    exact Ordinal.type_le_iff'.mpr ⟨incl.ltEmbedding⟩
  -- `β.card = #S ≥ c`.
  have hβ_card : β.card = Cardinal.mk S := Ordinal.card_type (· < ·)
  have hβ_card_ge : c ≤ β.card := hβ_card ▸ hS
  -- `β ≥ c.ord`: if `β < c.ord`, then `β.card < c`, contradicting the above.
  have hβ_ge : c.ord ≤ β := by
    by_contra hne
    push Not at hne
    have : β.card < c := Cardinal.lt_ord.mp hne
    exact absurd hβ_card_ge (not_le.mpr this)
  have hβ_eq : β = c.ord := le_antisymm hβ_le hβ_ge
  -- So `type (<_S) = type (<_{c.ord.ToType})`, giving a `RelIso`.
  have htype : @Ordinal.type S (· < ·) _ =
      @Ordinal.type c.ord.ToType (· < ·) _ := by
    show β = _; rw [hβ_eq, Ordinal.type_toType]
  obtain ⟨r⟩ := (Ordinal.type_eq.mp htype :
    Nonempty ((· < · : S → S → Prop) ≃r
      (· < · : c.ord.ToType → c.ord.ToType → Prop)))
  exact ⟨OrderIso.ofRelIsoLT r⟩

/-- Composition of `initialSegOfLe` via `InitialSeg.eq` uniqueness on well-orders.
Two initial segments from `α.ToType` to `γ.ToType` (both well-ordered) agree
pointwise.  (Shared with `EndHomogER`, which previously carried a private copy.) -/
lemma initialSegOfLe_compose
    {α β γ : Ordinal.{0}} (h_αβ : α ≤ β) (h_βγ : β ≤ γ) (x : α.ToType) :
    haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    haveI : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
    (initialSegOfLe h_βγ).toOrderEmbedding
        ((initialSegOfLe h_αβ).toOrderEmbedding x) =
      (initialSegOfLe (h_αβ.trans h_βγ)).toOrderEmbedding x := by
  have : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
  rw [InitialSeg.toOrderEmbedding_apply, InitialSeg.toOrderEmbedding_apply,
      InitialSeg.toOrderEmbedding_apply,
      ← InitialSeg.trans_apply (initialSegOfLe h_αβ)
        (initialSegOfLe h_βγ) x]
  exact ((initialSegOfLe h_αβ).trans
    (initialSegOfLe h_βγ)).eq
    (initialSegOfLe (h_αβ.trans h_βγ)) x

end Toolbox

/-! ### Cardinal helpers: all the `κ`-arithmetic the EHMR port consumes -/

section CardinalHelpers

/-- **Pair-ER source at color bound `κ`.** The initial ordinal of the regular successor
cardinal `succ (2 ^ κ)`, viewed as a linearly-ordered `Type`. All pair-Erdős–Rado
recursion happens inside `Source κ`; the specialization `κ = ℵ₀` recovers the legacy
`PairERSource` (since `2 ^ ℵ₀ = ℶ_1`). -/
abbrev Source (κ : Cardinal.{0}) : Type :=
  (Order.succ ((2 : Cardinal.{0}) ^ κ)).ord.ToType

/-- Cardinality of the source: `#(Source κ) = succ (2 ^ κ)`. -/
lemma mk_source (κ : Cardinal.{0}) :
    Cardinal.mk (Source κ) = Order.succ ((2 : Cardinal.{0}) ^ κ) :=
  Cardinal.mk_ord_toType _

instance (κ : Cardinal.{0}) : Nonempty (Source κ) :=
  Ordinal.nonempty_toType_iff.mpr fun h =>
    Cardinal.succ_ne_zero _ (Cardinal.ord_eq_zero.mp h)

/-- `2 ^ κ ≠ 0` (needed for `power_le_power_left` monotonicity). -/
lemma two_power_ne_zero (κ : Cardinal.{0}) : (2 : Cardinal.{0}) ^ κ ≠ 0 :=
  Cardinal.power_ne_zero κ two_ne_zero

/-- `succ κ ≤ 2 ^ κ` — Cantor plus successor minimality; holds for every `κ`. -/
lemma succ_le_two_power (κ : Cardinal.{0}) :
    Order.succ κ ≤ 2 ^ κ :=
  Order.succ_le_of_lt (Cardinal.cantor κ)

variable {κ : Cardinal.{0}}

/-- `ℵ_0 ≤ 2 ^ κ` for infinite `κ` (via Cantor). -/
lemma aleph0_le_two_power (hκ : Cardinal.aleph0 ≤ κ) :
    Cardinal.aleph0 ≤ (2 : Cardinal.{0}) ^ κ :=
  hκ.trans (Cardinal.cantor κ).le

/-- `ℵ_0 ≤ succ (2 ^ κ)` for infinite `κ`. -/
lemma aleph0_le_succ_two_power (hκ : Cardinal.aleph0 ≤ κ) :
    Cardinal.aleph0 ≤ Order.succ ((2 : Cardinal.{0}) ^ κ) :=
  (aleph0_le_two_power hκ).trans (Order.le_succ _)

/-- `ℵ_0 ≤ succ κ` for infinite `κ`. -/
lemma aleph0_le_succ_self (hκ : Cardinal.aleph0 ≤ κ) :
    Cardinal.aleph0 ≤ Order.succ κ :=
  hκ.trans (Order.le_succ κ)

/-- Ordinals below `(succ κ).ord` have `ToType` of cardinality `≤ κ` (the generalization
of "ordinals below `ω_1` are countable"). -/
theorem toType_card_le_of_lt_succ_ord {α : Ordinal.{0}}
    (hα : α < (Order.succ κ).ord) :
    Cardinal.mk α.ToType ≤ κ := by
  rw [Cardinal.mk_toType]
  exact Order.lt_succ_iff.mp (Cardinal.lt_ord.mp hα)

/-- `(succ κ).ord` is closed under ordinal successor for infinite `κ` (it is a limit
ordinal, being the initial ordinal of an uncountable-cofinality cardinal). -/
theorem succ_lt_ord_of_lt (hκ : Cardinal.aleph0 ≤ κ) {δ : Ordinal.{0}}
    (hδ : δ < (Order.succ κ).ord) :
    Order.succ δ < (Order.succ κ).ord :=
  (Cardinal.isSuccLimit_ord (aleph0_le_succ_self hκ)).succ_lt hδ

/-- **Node-count bound.** For `β < (succ κ).ord` and `#C ≤ κ`, the level of
recorded-color sequences has at most `2 ^ κ` nodes:
`#(β.ToType → C) = #C ^ #β.ToType ≤ (2 ^ κ) ^ κ = 2 ^ (κ * κ) = 2 ^ κ`. -/
theorem mk_node_le {C : Type} (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) {β : Ordinal.{0}}
    (hβ : β < (Order.succ κ).ord) :
    Cardinal.mk (β.ToType → C) ≤ 2 ^ κ :=
  calc Cardinal.mk (β.ToType → C)
      = Cardinal.mk C ^ Cardinal.mk β.ToType := (Cardinal.power_def C β.ToType).symm
    _ ≤ ((2 : Cardinal.{0}) ^ κ) ^ Cardinal.mk β.ToType :=
        Cardinal.power_le_power_right (hC.trans (Cardinal.cantor κ).le)
    _ ≤ ((2 : Cardinal.{0}) ^ κ) ^ κ :=
        Cardinal.power_le_power_left (two_power_ne_zero κ)
          (toType_card_le_of_lt_succ_ord hβ)
    _ = (2 : Cardinal.{0}) ^ (κ * κ) := Cardinal.power_mul.symm
    _ = (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.mul_eq_self hκ]

/-- **Counting-core product.** `succ κ * 2 ^ κ = 2 ^ κ` for infinite `κ`
(the generalization of `ℵ_1 * ℶ_1 = ℶ_1`). -/
theorem succ_mul_two_power (hκ : Cardinal.aleph0 ≤ κ) :
    Order.succ κ * (2 : Cardinal.{0}) ^ κ = 2 ^ κ := by
  rw [Cardinal.mul_eq_max (aleph0_le_succ_self hκ) (aleph0_le_two_power hκ)]
  exact max_eq_right (succ_le_two_power κ)

/-- Any coloring on `Source κ` witnesses `Nonempty C`: the source is nontrivial
(`#(Source κ) = succ (2 ^ κ) ≥ 2`), so it contains a strict pair, whose color inhabits
`C`. Supplies the junk value the coverage `y`-path needs. -/
theorem nonempty_color {C : Type} (cR : (Fin 2 ↪o Source κ) → C) :
    Nonempty C := by
  have hnontriv : Nontrivial (Source κ) := by
    rw [← Cardinal.one_lt_iff_nontrivial, mk_source]
    exact Order.lt_succ_iff.mpr (Cardinal.one_le_iff_ne_zero.mpr (two_power_ne_zero κ))
  obtain ⟨a, b, hab⟩ := hnontriv
  rcases lt_or_gt_of_ne hab with h | h
  · exact ⟨cR (pairEmbed h)⟩
  · exact ⟨cR (pairEmbed h)⟩

end CardinalHelpers

/-! ### Branch structures: `validFiber`, `CoherentMajorityBranch`, `EHMRBranch` -/

section BranchStructures

variable {κ : Cardinal.{0}} {C : Type}

/-- **Valid fiber (quantifier form).** The set of elements `y ∈ Source κ` strictly above
every `p β`, whose pair color with each `p β` matches `τ β`. Kept in quantifier form so
that successor rewriting and restriction lemmas do not have to commute big intersections
through the recursion. -/
def validFiber (cR : (Fin 2 ↪o Source κ) → C) {α : Ordinal.{0}}
    (p : α.ToType ↪o Source κ) (τ : α.ToType → C) : Set (Source κ) :=
  { y | ∀ β : α.ToType, ∃ h : p β < y, cR (pairEmbed h) = τ β }

/-- **`CoherentMajorityBranch cR`**: globally coherent prefix + branch data of length
`(succ κ).ord` — the object the pair Erdős–Rado endgame consumes. Produced from an
`EHMRBranch` by `exists_coherentMajorityBranch_of_ehmrBranch`. -/
structure CoherentMajorityBranch (cR : (Fin 2 ↪o Source κ) → C) where
  /-- Prefix at each level `α < (succ κ).ord`. -/
  prefixAt : ∀ α : Ordinal.{0},
    α < (Order.succ κ).ord → α.ToType ↪o Source κ
  /-- Type function at each level `α < (succ κ).ord`. -/
  branch : ∀ α : Ordinal.{0},
    α < (Order.succ κ).ord → α.ToType → C
  /-- Prefix coherence: prefix at α restricted to β-level via the
  initial-segment inclusion equals prefix at β. -/
  prefix_restrict : ∀ {β α : Ordinal.{0}} (hβα : β ≤ α)
    (hβ : β < (Order.succ κ).ord) (hα : α < (Order.succ κ).ord)
    (x : β.ToType),
    haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    prefixAt α hα ((initialSegOfLe hβα).toOrderEmbedding x) =
      prefixAt β hβ x
  /-- Branch coherence: branch at α restricted to β-level equals
  branch at β. -/
  branch_restrict : ∀ {β α : Ordinal.{0}} (hβα : β ≤ α)
    (hβ : β < (Order.succ κ).ord) (hα : α < (Order.succ κ).ord)
    (x : β.ToType),
    haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    branch α hα ((initialSegOfLe hβα).toOrderEmbedding x) =
      branch β hβ x
  /-- **Chain extension**: the value at the top of `(succ γ).ToType` is in the
  `validFiber` for the lower-level chain at γ. This is the within-chain pair-color
  consistency that pair-homogeneity needs. -/
  top_in_validFiber : ∀ (γ : Ordinal.{0}) (hγ : γ < (Order.succ κ).ord)
      (hsγ : Order.succ γ < (Order.succ κ).ord),
    haveI : IsWellOrder (Order.succ γ).ToType (· < ·) := isWellOrder_lt
    prefixAt (Order.succ γ) hsγ (⊤ : (Order.succ γ).ToType) ∈
      validFiber cR (prefixAt γ hγ) (branch γ hγ)

/-- **`EHMRBranch cR`**: a strictly increasing `(succ κ).ord`-indexed family of reps with
recorded colors — `cR({rep β, rep γ}) = bit β` for `β < γ` (EHMR fact (8) content).
Produced by the tree-counting theorem `ehmr_tree_has_branch`. -/
structure EHMRBranch (cR : (Fin 2 ↪o Source κ) → C) where
  /-- The rep at each position `β < (succ κ).ord`. -/
  rep : ∀ β : Ordinal.{0}, β < (Order.succ κ).ord → Source κ
  /-- The recorded color at each position `β < (succ κ).ord`. -/
  bit : ∀ β : Ordinal.{0}, β < (Order.succ κ).ord → C
  /-- The reps strictly increase. -/
  rep_strictMono : ∀ {β γ : Ordinal.{0}} (hβ : β < (Order.succ κ).ord)
    (hγ : γ < (Order.succ κ).ord), β < γ → rep β hβ < rep γ hγ
  /-- End-homogeneity: the pair color of `{rep β, rep γ}` is `bit β` for `β < γ`. -/
  coloring : ∀ {β γ : Ordinal.{0}} (hβ : β < (Order.succ κ).ord)
    (hγ : γ < (Order.succ κ).ord) (hβγ : β < γ),
    cR (pairEmbed (rep_strictMono hβ hγ hβγ)) = bit β hβ

end BranchStructures

/-! ### EHMR canonical-tree skeleton

Nodes are recorded-color sequences `β.ToType → C` (Type 0, so the counting stays in
`Cardinal.{0}`); reps `s(h↾γ) = min S(h↾γ)` are derived by well-founded recursion on
length; live = nonempty successor set. -/

section TreeSkeleton

/-- A node at level `β`: the recorded colors at the positions `β.ToType`. The eventual
branch is a cofinal chain through these of length `< (succ κ).ord`. -/
abbrev EHMRNodeAt (C : Type) (β : Ordinal.{0}) : Type := β.ToType → C

/-- Restrict a node to a shorter length `δ ≤ β`, via the initial-segment embedding. -/
noncomputable def EHMRNodeAt.restrict {C : Type} {β : Ordinal.{0}} (h : EHMRNodeAt C β)
    {δ : Ordinal.{0}} (hδβ : δ ≤ β) : EHMRNodeAt C δ :=
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  haveI : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  fun x => h ((initialSegOfLe hδβ).toOrderEmbedding x)

variable {κ : Cardinal.{0}} {C : Type}

/-- **[EHMR §14, Lemma 14.2 + |E| counting — coverage/counting engine]** If the
"used-up" sets `R i` cover `Source κ` and each is a subsingleton, then the node index
set has cardinality `≥ succ (2 ^ κ) = #(Source κ)`. This is the counting feeding the
branch-length theorem. -/
theorem ehmr_partitionTree_card_lower
    {ι : Type} (R : ι → Set (Source κ))
    (hcover : ∀ y : Source κ, ∃ i : ι, y ∈ R i)
    (hsub : ∀ i : ι, (R i).Subsingleton) :
    Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ Cardinal.mk ι := by
  classical
  -- The choice function `y ↦ (some i with y ∈ R i)` is injective: subsingleton fibers.
  have hf : ∀ y : Source κ, y ∈ R (hcover y).choose := fun y => (hcover y).choose_spec
  have hinj : Function.Injective (fun y : Source κ => (hcover y).choose) := by
    intro y₁ y₂ h
    change (hcover y₁).choose = (hcover y₂).choose at h
    have h2 : y₂ ∈ R (hcover y₁).choose := by rw [h]; exact hf y₂
    exact hsub _ (hf y₁) h2
  calc Order.succ ((2 : Cardinal.{0}) ^ κ) = Cardinal.mk (Source κ) := (mk_source κ).symm
    _ ≤ Cardinal.mk ι := Cardinal.mk_le_of_injective hinj

/-- The successor set `S(h)`: points above all the reps respecting the recorded
colors. (`β.ToType`-indexed `validFiber` shape, with a plain-function `rep`.) -/
def ehmrFiber (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (rep : β.ToType → Source κ) (col : EHMRNodeAt C β) : Set (Source κ) :=
  { y | ∀ x : β.ToType, ∃ h : rep x < y, cR (pairEmbed h) = col x }

/-- **Chosen representative** `s(h) = min S(h)` — the `<`-least element of the successor
set (via `Source κ`'s well-order), by well-founded recursion on the node length: the rep
at position `x : β.ToType` is the chosen rep of the restriction to `typein x`. Junk
default on dead (empty-fiber) nodes. -/
noncomputable def ehmrChosen (cR : (Fin 2 ↪o Source κ) → C)
    (β : Ordinal.{0}) (h : EHMRNodeAt C β) : Source κ := by
  classical
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact
    if hne : (ehmrFiber cR
        (fun x => ehmrChosen cR (Ordinal.typein (· < ·) x)
          (h.restrict (le_of_lt (by
            have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
            rwa [Ordinal.type_toType] at hh)))) h).Nonempty then
      (wellFounded_lt : WellFounded (· < · : Source κ → Source κ → Prop)).min _ hne
    else
      Classical.arbitrary (Source κ)
termination_by β
decreasing_by

    have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
    rwa [Ordinal.type_toType] at hh

/-- The reps along a node: the chosen rep of the restriction to each position. -/
noncomputable def ehmrRep (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) : β.ToType → Source κ := by
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact fun x => ehmrChosen cR (Ordinal.typein (· < ·) x)
    (h.restrict (le_of_lt (by
      have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
      rwa [Ordinal.type_toType] at hh)))

/-- `S(h)` as a set, via `ehmrRep`. -/
noncomputable def ehmrS (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}} (h : EHMRNodeAt C β) :
    Set (Source κ) := ehmrFiber cR (ehmrRep cR h) h

/-- A node is **live** iff its successor set is nonempty. -/
def ehmrLive (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) : Prop := (ehmrS cR h).Nonempty

/-- The used/remainder set `R(h)`: `{s(h)}` on live nodes, else `∅`. -/
noncomputable def ehmrR (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) : Set (Source κ) := by
  classical
  exact if ehmrLive cR h then {ehmrChosen cR β h} else ∅

/-- `R(h)` is a subsingleton (it is `{s(h)}` or `∅`). -/
theorem ehmrR_subsingleton (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) : (ehmrR cR h).Subsingleton := by
  classical
  rw [ehmrR]
  split_ifs with hlive
  · exact Set.subsingleton_singleton
  · exact Set.subsingleton_empty

/-- On a live node, the chosen rep lies in the successor set. -/
theorem ehmrChosen_mem (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) (hlive : ehmrLive cR h) :
    ehmrChosen cR β h ∈ ehmrS cR h := by
  classical
  have hcond : (ehmrFiber cR
      (fun x => ehmrChosen cR (Ordinal.typein (· < ·) x)
        (h.restrict (le_of_lt (by
          have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
          rwa [Ordinal.type_toType] at hh)))) h).Nonempty := hlive
  rw [ehmrChosen, dite_eq_left hcond]
  exact WellFounded.min_mem _ _ hcond

/-- On a live node, `ehmrChosen` is exactly the well-order minimum of the successor set
(the defining unfold). -/
theorem ehmrChosen_eq_min (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) (hlive : ehmrLive cR h) :
    ehmrChosen cR β h =
      (wellFounded_lt : WellFounded (· < · : Source κ → Source κ → Prop)).min
        (ehmrS cR h) hlive := by
  classical
  have hcond : (ehmrFiber cR
      (fun x => ehmrChosen cR (Ordinal.typein (· < ·) x)
        (h.restrict (le_of_lt (by
          have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
          rwa [Ordinal.type_toType] at hh)))) h).Nonempty := hlive
  rw [ehmrChosen, dite_eq_left hcond]
  -- `rw`'s closing `rfl` is reducible-only; `ehmrS`/`ehmrRep` are regular defs, so the
  -- raw fiber and `ehmrS cR h` are defeq only at default transparency. Close it manually.
  rfl

/-- The chosen min is `≤` every successor (the `<`-least element of `S(h)` in the
linear well-order). -/
theorem ehmrChosen_le_of_mem (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) {y : Source κ} (hy : y ∈ ehmrS cR h) :
    ehmrChosen cR β h ≤ y := by
  have hlive : ehmrLive cR h := ⟨y, hy⟩
  rw [ehmrChosen_eq_min cR h hlive]
  exact not_lt.mp (WellFounded.not_lt_min _ _ hy)

/-- Level cardinality: for `β < (succ κ).ord` the level (all length-`β` nodes) has
cardinality `≤ 2 ^ κ` — `β.ToType` of size `≤ κ`, `C`-valued with `#C ≤ κ`. -/
theorem ehmr_level_card_le (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C ≤ κ)
    {β : Ordinal.{0}} (hβ : β < (Order.succ κ).ord) :
    Cardinal.mk (EHMRNodeAt C β) ≤ (2 : Cardinal.{0}) ^ κ :=
  mk_node_le hκ hC hβ

/-- `ehmrChosen` transported along a level equality: equal levels plus
heterogeneously-equal nodes give equal chosen reps. -/
theorem ehmrChosen_congr (cR : (Fin 2 ↪o Source κ) → C) {δ₁ δ₂ : Ordinal.{0}}
    (hδ : δ₁ = δ₂) {n₁ : EHMRNodeAt C δ₁} {n₂ : EHMRNodeAt C δ₂} (hn : HEq n₁ n₂) :
    ehmrChosen cR δ₁ n₁ = ehmrChosen cR δ₂ n₂ := by
  subst hδ
  rw [eq_of_heq hn]

/-- Level smallness: for `β < (succ κ).ord` there are `≤ 2 ^ κ` live length-`β` nodes
(a fortiori `≤ 2 ^ κ` nodes, by `ehmr_level_card_le`). -/
theorem ehmr_live_level_small (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C ≤ κ)
    (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (hβ : β < (Order.succ κ).ord) :
    Cardinal.mk {h : EHMRNodeAt C β // ehmrLive cR h} ≤ (2 : Cardinal.{0}) ^ κ :=
  (Cardinal.mk_subtype_le _).trans (ehmr_level_card_le hκ hC hβ)

end TreeSkeleton

/-! ### Coverage (EHMR Lemma 14.2) — the canonical `y`-path

Rather than build the `y`-path by transfinite recursion with an explicit limit step, we
define the whole path at once: `yNode cR y β` is the length-`β` node recording, at each
position `x`, the pair-color of `y` against the chosen rep of the path so far — or junk
(an arbitrary color) once that rep is no longer `< y`. Restriction-coherence then
becomes a lemma, and the stopping argument is pure well-foundedness. -/

section YPath

variable {κ : Cardinal.{0}} {C : Type} [Nonempty C]

/-- The chosen rep of the canonical `y`-path at level `γ`, defined by well-founded
recursion: it is the chosen min of the node whose recorded color at each position `x` is
`cR({yRep(typein x), y})` (or junk once that rep is `≥ y`). Because the recursion lands
in `Source κ` (non-dependent), restriction-coherence later needs only `congrArg`, not a
heterogeneous transport. -/
noncomputable def yRep (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    (γ : Ordinal.{0}) : Source κ := by
  classical
  haveI : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
  exact ehmrChosen cR γ (fun x =>
    if hlt : yRep cR y (Ordinal.typein (· < ·) x) < y then cR (pairEmbed hlt)
    else Classical.arbitrary C)
termination_by γ
decreasing_by

    have : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
    exact lt_of_lt_of_eq (Ordinal.typein_lt_type _ _) (Ordinal.type_toType γ)

/-- The canonical `y`-path node of length `β` (a *plain* def over `yRep`): at position
`x` it records the pair-color of `y` against `yRep (typein x)` (junk once that rep is
`≥ y`). -/
noncomputable def yNode (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    (β : Ordinal.{0}) : EHMRNodeAt C β := by
  classical
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact fun x =>
    if hlt : yRep cR y (Ordinal.typein (· < ·) x) < y then cR (pairEmbed hlt)
    else Classical.arbitrary C

/-- The defining fixpoint equation: `yRep` is the chosen min of `yNode`. -/
theorem yRep_eq (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ) (γ : Ordinal.{0}) :
    yRep cR y γ = ehmrChosen cR γ (yNode cR y γ) := by
  classical
  conv_lhs => rw [yRep]
  rfl

/-- Restriction-coherence: every restriction of a `yNode` is again the `yNode` of that
length. (Each color depends only on `yRep (typein x)`, and `typein` is preserved by the
initial-segment embedding.) -/
theorem yNode_restrict (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    {β δ : Ordinal.{0}} (hδ : δ ≤ β) :
    (yNode cR y β).restrict hδ = yNode cR y δ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  funext x'
  have htx : Ordinal.typein (· < ·) ((initialSegOfLe hδ).toOrderEmbedding x')
      = Ordinal.typein (· < ·) x' := Ordinal.typein_apply (initialSegOfLe hδ) x'
  show yNode cR y β ((initialSegOfLe hδ).toOrderEmbedding x') = yNode cR y δ x'
  simp only [yNode, htx]

/-- The reps of `yNode cR y β` are exactly `yRep cR y (typein x)`. (The `IsWellOrder`
binder lets `typein` appear in the signature; call sites discharge it with
`isWellOrder_lt`.) -/
theorem ehmrRep_yNode (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    {β : Ordinal.{0}} [IsWellOrder β.ToType (· < ·)] (x : β.ToType) :
    ehmrRep cR (yNode cR y β) x = yRep cR y (Ordinal.typein (· < ·) x) := by
  classical
  have hlt : Ordinal.typein (· < ·) x < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x) (Ordinal.type_toType β)
  show ehmrChosen cR (Ordinal.typein (· < ·) x) ((yNode cR y β).restrict (le_of_lt hlt))
     = yRep cR y (Ordinal.typein (· < ·) x)
  rw [yRep_eq, yNode_restrict]

/-- Liveness criterion: if every earlier rep stays `< y`, then `y` is a successor of
`yNode cR y β` (so the node is live and `y ∈ S`). -/
theorem yNode_mem_of (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    {β : Ordinal.{0}} (hbelow : ∀ δ : Ordinal.{0}, δ < β → yRep cR y δ < y) :
    y ∈ ehmrS cR (yNode cR y β) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  intro x
  have hrep : ehmrRep cR (yNode cR y β) x = yRep cR y (Ordinal.typein (· < ·) x) :=
    ehmrRep_yNode cR y x
  have htx_lt : Ordinal.typein (· < ·) x < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x) (Ordinal.type_toType β)
  have hlt : yRep cR y (Ordinal.typein (· < ·) x) < y := hbelow _ htx_lt
  rw [hrep]
  refine ⟨hlt, ?_⟩
  show cR (pairEmbed hlt) = yNode cR y β x
  simp only [yNode]
  rw [dite_eq_left hlt]

/-- As long as `yNode cR y γ₂` is live (every earlier rep stays `< y`), the canonical
reps strictly increase: `yRep γ₁ < yRep γ₂` for `γ₁ < γ₂`. (The rep at the position `γ₁`
of `yNode γ₂` is `yRep γ₁`, and it lies strictly below the chosen min `yRep γ₂`.) -/
theorem yRep_strictMono (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ)
    {γ₁ γ₂ : Ordinal.{0}} (h12 : γ₁ < γ₂)
    (hlive : ∀ δ : Ordinal.{0}, δ < γ₂ → yRep cR y δ < y) :
    yRep cR y γ₁ < yRep cR y γ₂ := by
  classical
  have : IsWellOrder γ₂.ToType (· < ·) := isWellOrder_lt
  have hlive2 : ehmrLive cR (yNode cR y γ₂) := ⟨y, yNode_mem_of cR y hlive⟩
  have hγ₁ : γ₁ < Ordinal.type (· < · : γ₂.ToType → γ₂.ToType → Prop) := by
    rw [Ordinal.type_toType]; exact h12
  obtain ⟨hlt, _⟩ :=
    ehmrChosen_mem cR (yNode cR y γ₂) hlive2 (Ordinal.enum (· < ·) ⟨γ₁, hγ₁⟩)
  rw [ehmrRep_yNode cR y, Ordinal.typein_enum] at hlt
  rwa [← yRep_eq] at hlt

/-- **Stopping.** The canonical `y`-path stops: there is a *least* level `γ` where the
chosen rep reaches `y` (`y ≤ yRep γ`), with all earlier reps strictly below `y`.
Existence is pure well-foundedness — if every `yRep γ` stayed `< y` then `yRep` would be
a strictly increasing `Ordinal → Source κ`, and composing with `typein` gives a strictly
increasing `Ordinal → Ordinal` exceeding the order type of `Source κ`, impossible. -/
theorem exists_yRep_ge (cR : (Fin 2 ↪o Source κ) → C) (y : Source κ) :
    ∃ γ : Ordinal.{0}, y ≤ yRep cR y γ ∧ ∀ δ : Ordinal.{0}, δ < γ → yRep cR y δ < y := by
  classical
  have hexists : ∃ γ : Ordinal.{0}, y ≤ yRep cR y γ := by
    by_contra hcon
    push Not at hcon
    have : IsWellOrder (Source κ) (· < ·) := isWellOrder_lt
    have hmono : StrictMono (yRep cR y) := fun a b hab =>
      yRep_strictMono cR y hab (fun δ _ => hcon δ)
    have hmono_g : StrictMono (fun γ => Ordinal.typein (· < ·) (yRep cR y γ)) :=
      fun a b hab => (Ordinal.typein_lt_typein (· < ·)).mpr (hmono hab)
    have hself : ∀ a : Ordinal.{0}, a ≤ Ordinal.typein (· < ·) (yRep cR y a) := by
      intro a
      induction a using WellFoundedLT.induction with
      | _ a ih =>
        by_contra hlt
        push Not at hlt
        exact absurd ((ih _ hlt).trans_lt (hmono_g hlt)) (lt_irrefl _)
    have hΩ := hself (Ordinal.type (· < · : Source κ → Source κ → Prop))
    exact absurd (hΩ.trans_lt (Ordinal.typein_lt_type (· < ·) _)) (lt_irrefl _)
  obtain ⟨γ₀, hγ₀⟩ := hexists
  refine ⟨Ordinal.lt_wf.min {γ | y ≤ yRep cR y γ} ⟨γ₀, hγ₀⟩, ?_, ?_⟩
  · exact Ordinal.lt_wf.min_mem {γ | y ≤ yRep cR y γ} ⟨γ₀, hγ₀⟩
  · intro δ hδ
    exact not_le.mp (fun ha => Ordinal.lt_wf.not_lt_min {γ | y ≤ yRep cR y γ} ha hδ)

/-- **Coverage (EHMR Lemma 14.2).** Every source element is the chosen representative of
some node (`y ∈ R(h)`): take the least level `γ` where the canonical `y`-path reaches
`y` (`exists_yRep_ge`). There every earlier rep is `< y`, so the node is live
(`yNode_mem_of`) and its chosen min is `≤ y` (`ehmrChosen_le_of_mem`); combined with
`y ≤ yRep γ` this forces `y = s(yNode γ)`, i.e. `y ∈ R(yNode γ)`. -/
theorem exists_node_choosing_source (cR : (Fin 2 ↪o Source κ) → C)
    (y : Source κ) :
    ∃ (β : Ordinal.{0}) (h : EHMRNodeAt C β), y ∈ ehmrR cR h := by
  classical
  obtain ⟨γ, hge, hbelow⟩ := exists_yRep_ge cR y
  have hmem : y ∈ ehmrS cR (yNode cR y γ) := yNode_mem_of cR y hbelow
  have hle : yRep cR y γ ≤ y := by
    rw [yRep_eq]; exact ehmrChosen_le_of_mem cR (yNode cR y γ) hmem
  have heq : y = ehmrChosen cR γ (yNode cR y γ) := by
    rw [← yRep_eq]; exact le_antisymm hge hle
  have hlive : ehmrLive cR (yNode cR y γ) := ⟨y, hmem⟩
  refine ⟨γ, yNode cR y γ, ?_⟩
  rw [ehmrR, ite_eq_left hlive, Set.mem_singleton_iff]
  exact heq

end YPath

/-! ### End-homogeneity of live nodes (EHMR fact (8)) -/

section EndHomogeneity

variable {κ : Cardinal.{0}} {C : Type}

/-- Restriction is transitive (initial segments compose). -/
theorem EHMRNodeAt.restrict_trans {β : Ordinal.{0}} (h : EHMRNodeAt C β)
    {δ ε : Ordinal.{0}} (hδ : δ ≤ β) (hε : ε ≤ δ) :
    (h.restrict hδ).restrict hε = h.restrict (hε.trans hδ) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder ε.ToType (· < ·) := isWellOrder_lt
  funext z
  show h ((initialSegOfLe hδ).toOrderEmbedding
        ((initialSegOfLe hε).toOrderEmbedding z))
     = h ((initialSegOfLe (hε.trans hδ)).toOrderEmbedding z)
  rw [initialSegOfLe_compose]

/-- `EHMRNodeAt.restrict` at heterogeneously-equal lengths. -/
theorem EHMRNodeAt.restrict_heq {β : Ordinal.{0}} (h : EHMRNodeAt C β)
    {δ₁ δ₂ : Ordinal.{0}} (hδ : δ₁ = δ₂) (h1 : δ₁ ≤ β) (h2 : δ₂ ≤ β) :
    HEq (h.restrict h1) (h.restrict h2) := by
  subst hδ; exact heq_of_eq rfl

/-- The reps of a restriction agree with the parent's reps at the lifted positions. -/
theorem ehmrRep_restrict (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    (h : EHMRNodeAt C β) {δ : Ordinal.{0}} (hδ : δ ≤ β) (x : δ.ToType) :
    ehmrRep cR (h.restrict hδ) x =
      ehmrRep cR h ((initialSegOfLe hδ).toOrderEmbedding x) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  set lx := (initialSegOfLe hδ).toOrderEmbedding x with hlx_def
  have htx : Ordinal.typein (· < ·) lx = Ordinal.typein (· < ·) x := by
    rw [hlx_def]; exact Ordinal.typein_apply (initialSegOfLe hδ) x
  have hx_lt : Ordinal.typein (· < ·) x < δ :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x) (Ordinal.type_toType δ)
  have hlx_lt : Ordinal.typein (· < ·) lx < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) lx) (Ordinal.type_toType β)
  show ehmrChosen cR (Ordinal.typein (· < ·) x) ((h.restrict hδ).restrict (le_of_lt hx_lt))
     = ehmrChosen cR (Ordinal.typein (· < ·) lx) (h.restrict (le_of_lt hlx_lt))
  refine ehmrChosen_congr cR htx.symm ?_
  rw [EHMRNodeAt.restrict_trans h hδ (le_of_lt hx_lt)]
  exact EHMRNodeAt.restrict_heq h htx.symm ((le_of_lt hx_lt).trans hδ) (le_of_lt hlx_lt)

/-- A restriction of a live node is live (the same witness `y` serves, since the reps
and recorded colors only shrink). -/
theorem ehmrLive_restrict (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    {h : EHMRNodeAt C β} (hlive : ehmrLive cR h) {δ : Ordinal.{0}} (hδ : δ ≤ β) :
    ehmrLive cR (h.restrict hδ) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  obtain ⟨y, hy⟩ := hlive
  refine ⟨y, ?_⟩
  intro x
  obtain ⟨hlt, hcol⟩ := hy ((initialSegOfLe hδ).toOrderEmbedding x)
  rw [ehmrRep_restrict cR h hδ x]
  exact ⟨hlt, hcol⟩

/-- `cR ∘ pairEmbed` depends only on the two endpoints, not on the `<`-proof: equal
endpoints give equal colors. -/
theorem cR_pairEmbed_congr (cR : (Fin 2 ↪o Source κ) → C)
    {a a' b b' : Source κ} (ha : a = a') (hb : b = b') (p : a < b) (q : a' < b') :
    cR (pairEmbed p) = cR (pairEmbed q) := by
  subst ha; subst hb; rfl

/-- **End-homogeneity, strict monotonicity.** On a live node the chosen reps strictly
increase: the rep at `x₁` is the rep of the restriction-to-`x₂` at the position of `x₁`,
hence strictly below that restriction's chosen min `= rep x₂`. -/
theorem ehmrRep_strictMono (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    {h : EHMRNodeAt C β} (hlive : ehmrLive cR h) {x₁ x₂ : β.ToType} (hx : x₁ < x₂) :
    ehmrRep cR h x₁ < ehmrRep cR h x₂ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder (Ordinal.typein (· < · : β.ToType → β.ToType → Prop) x₂).ToType (· < ·) :=
    isWellOrder_lt
  have hx₂lt : Ordinal.typein (· < ·) x₂ < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x₂) (Ordinal.type_toType β)
  have h₂live : ehmrLive cR (h.restrict (le_of_lt hx₂lt)) :=
    ehmrLive_restrict cR hlive (le_of_lt hx₂lt)
  have hx₁ty : Ordinal.typein (· < ·) x₁ <
      Ordinal.type (· < · : (Ordinal.typein (· < ·) x₂).ToType →
        (Ordinal.typein (· < ·) x₂).ToType → Prop) := by
    rw [Ordinal.type_toType]; exact (Ordinal.typein_lt_typein (· < ·)).mpr hx
  set z₁ := Ordinal.enum (· < ·) ⟨Ordinal.typein (· < ·) x₁, hx₁ty⟩ with hz₁_def
  have hlift : (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z₁ = x₁ := by
    refine (Ordinal.typein_inj (· < ·)).mp ?_
    have e1 : Ordinal.typein (· < ·)
          ((initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z₁) =
        Ordinal.typein (· < ·) z₁ :=
      Ordinal.typein_apply (initialSegOfLe (le_of_lt hx₂lt)) z₁
    have e2 : Ordinal.typein (· < ·) z₁ = Ordinal.typein (· < ·) x₁ := by
      rw [hz₁_def]; exact Ordinal.typein_enum (· < ·) _
    rw [e1, e2]
  obtain ⟨hlt, _⟩ := ehmrChosen_mem cR (h.restrict (le_of_lt hx₂lt)) h₂live z₁
  rw [ehmrRep_restrict cR h (le_of_lt hx₂lt) z₁, hlift] at hlt
  exact hlt

/-- **End-homogeneity, EHMR fact (8).** On a live node, the recorded color at `x₁` is
the pair-color of the reps `{rep x₁, rep x₂}` for any `x₁ < x₂`. -/
theorem ehmr_fact8 (cR : (Fin 2 ↪o Source κ) → C) {β : Ordinal.{0}}
    {h : EHMRNodeAt C β} (hlive : ehmrLive cR h) {x₁ x₂ : β.ToType} (hx : x₁ < x₂) :
    cR (pairEmbed (ehmrRep_strictMono cR hlive hx)) = h x₁ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder (Ordinal.typein (· < · : β.ToType → β.ToType → Prop) x₂).ToType (· < ·) :=
    isWellOrder_lt
  have hx₂lt : Ordinal.typein (· < ·) x₂ < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x₂) (Ordinal.type_toType β)
  have h₂live : ehmrLive cR (h.restrict (le_of_lt hx₂lt)) :=
    ehmrLive_restrict cR hlive (le_of_lt hx₂lt)
  have hx₁ty : Ordinal.typein (· < ·) x₁ <
      Ordinal.type (· < · : (Ordinal.typein (· < ·) x₂).ToType →
        (Ordinal.typein (· < ·) x₂).ToType → Prop) := by
    rw [Ordinal.type_toType]; exact (Ordinal.typein_lt_typein (· < ·)).mpr hx
  set z₁ := Ordinal.enum (· < ·) ⟨Ordinal.typein (· < ·) x₁, hx₁ty⟩ with hz₁_def
  have hlift : (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z₁ = x₁ := by
    refine (Ordinal.typein_inj (· < ·)).mp ?_
    have e1 : Ordinal.typein (· < ·)
          ((initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z₁) =
        Ordinal.typein (· < ·) z₁ :=
      Ordinal.typein_apply (initialSegOfLe (le_of_lt hx₂lt)) z₁
    have e2 : Ordinal.typein (· < ·) z₁ = Ordinal.typein (· < ·) x₁ := by
      rw [hz₁_def]; exact Ordinal.typein_enum (· < ·) _
    rw [e1, e2]
  obtain ⟨hlt, hcol⟩ := ehmrChosen_mem cR (h.restrict (le_of_lt hx₂lt)) h₂live z₁
  have hrep_z : ehmrRep cR (h.restrict (le_of_lt hx₂lt)) z₁ = ehmrRep cR h x₁ := by
    rw [ehmrRep_restrict cR h (le_of_lt hx₂lt) z₁, hlift]
  have hcol_z : (h.restrict (le_of_lt hx₂lt)) z₁ = h x₁ := by
    show h ((initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z₁) = h x₁
    rw [hlift]
  rw [← hcol_z, ← hcol]
  exact cR_pairEmbed_congr cR hrep_z.symm rfl (ehmrRep_strictMono cR hlive hx) hlt

end EndHomogeneity

/-! ### Branch extraction from a high live node

EHMR Theorem 13.1 realized concretely: the `succ (2 ^ κ)`-many live nodes (coverage)
cannot all sit at levels `< (succ κ).ord` (each such level has `≤ 2 ^ κ` nodes, and
there are only `succ κ` of them), so some live node has length `≥ (succ κ).ord`;
reading it off at the first `(succ κ).ord` positions yields an `EHMRBranch`. -/

section BranchExtraction

variable {κ : Cardinal.{0}} {C : Type}

/-- The position `enum β'` of a length-`β` node, for `β' < (succ κ).ord ≤ β`. -/
noncomputable def ehmrBranchPos {β : Ordinal.{0}} (hβ : (Order.succ κ).ord ≤ β)
    (β' : Ordinal.{0}) (hβ' : β' < (Order.succ κ).ord) : β.ToType := by
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact Ordinal.enum (· < ·) ⟨β', by rw [Ordinal.type_toType]; exact hβ'.trans_le hβ⟩

/-- Positions are strictly monotone in the level. -/
theorem ehmrBranchPos_strictMono {β : Ordinal.{0}} (hβ : (Order.succ κ).ord ≤ β)
    {β' γ' : Ordinal.{0}} (hβ' : β' < (Order.succ κ).ord)
    (hγ' : γ' < (Order.succ κ).ord) (h' : β' < γ') :
    ehmrBranchPos hβ β' hβ' < ehmrBranchPos hβ γ' hγ' := by
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  show Ordinal.enum (· < ·) ⟨β', _⟩ < Ordinal.enum (· < ·) ⟨γ', _⟩
  exact Ordinal.enum_lt_enum.mpr h'

/-- A live node of length `≥ (succ κ).ord` *is* an `EHMRBranch`: its reps (read off at
the positions `enum β'`) strictly increase (`ehmrRep_strictMono`) and satisfy fact (8)
(`ehmr_fact8`). -/
noncomputable def ehmrBranch_of_live {β : Ordinal.{0}}
    (cR : (Fin 2 ↪o Source κ) → C) (h : EHMRNodeAt C β)
    (hβ : (Order.succ κ).ord ≤ β) (hlive : ehmrLive cR h) : EHMRBranch cR where
  rep β' hβ' := ehmrRep cR h (ehmrBranchPos hβ β' hβ')
  bit β' hβ' := h (ehmrBranchPos hβ β' hβ')
  rep_strictMono hβ' hγ' h' :=
    ehmrRep_strictMono cR hlive (ehmrBranchPos_strictMono hβ hβ' hγ' h')
  coloring hβ' hγ' h' :=
    ehmr_fact8 cR hlive (ehmrBranchPos_strictMono hβ hβ' hγ' h')

/-- **[THE COUNTING CORE — EHMR Theorem 13.1]** Some live node has length
`≥ (succ κ).ord`.

Suppose not: every live node has length `< (succ κ).ord`. Then the coverage map
(`exists_node_choosing_source`) injects `Source κ` into the Type-0 index
`Σ b : (succ κ).ord.ToType, EHMRNodeAt C (typein b)` via
`ehmr_partitionTree_card_lower`. But that index has size at most
`succ κ * 2 ^ κ = 2 ^ κ` (`mk_node_le` per fibre, `succ_mul_two_power`), so
`succ (2 ^ κ) ≤ 2 ^ κ`, contradiction. -/
theorem exists_live_node_ge [Nonempty C] (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) (cR : (Fin 2 ↪o Source κ) → C) :
    ∃ (β : Ordinal.{0}) (h : EHMRNodeAt C β),
      (Order.succ κ).ord ≤ β ∧ ehmrLive cR h := by
  classical
  by_contra hcon
  push Not at hcon
  have : IsWellOrder (Order.succ κ).ord.ToType (· < ·) := isWellOrder_lt
  -- The Type-0 index of live nodes of length `< (succ κ).ord`.
  have hlower : Order.succ ((2 : Cardinal.{0}) ^ κ) ≤
      Cardinal.mk (Σ b : (Order.succ κ).ord.ToType,
        { h : EHMRNodeAt C (Ordinal.typein (· < ·) b) // ehmrLive cR h }) := by
    apply ehmr_partitionTree_card_lower (R := fun n => ehmrR cR n.2.1)
    · -- Coverage: every `y` is the chosen rep of a live node, which (by `hcon`) has
      -- length `< (succ κ).ord`.
      intro y
      obtain ⟨β_y, h_y, hy⟩ := exists_node_choosing_source cR y
      have hlive_y : ehmrLive cR h_y := by
        by_contra hnl
        rw [ehmrR, ite_eq_right hnl] at hy
        exact (Set.mem_empty_iff_false y).mp hy
      have hβ_lt : β_y < (Order.succ κ).ord := by
        by_contra hge
        exact hcon β_y h_y (not_lt.mp hge) hlive_y
      have hβ_ty : β_y < Ordinal.type (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) := by
        rw [Ordinal.type_toType]; exact hβ_lt
      set b_y := Ordinal.enum (· < ·) ⟨β_y, hβ_ty⟩ with hb_def
      have htb : Ordinal.typein (· < ·) b_y = β_y := by rw [hb_def, Ordinal.typein_enum]
      -- Move the node to length `typein b_y` by substituting the length equality.
      have key : ∃ (h' : EHMRNodeAt C (Ordinal.typein (· < ·) b_y))
          (_ : ehmrLive cR h'), y ∈ ehmrR cR h' := by
        rw [htb]; exact ⟨h_y, hlive_y, hy⟩
      obtain ⟨h', hl', hy'⟩ := key
      exact ⟨⟨b_y, h', hl'⟩, hy'⟩
    · -- Each used-up set is a subsingleton.
      intro n
      exact ehmrR_subsingleton cR n.2.1
  -- The index has size `≤ succ κ * 2 ^ κ = 2 ^ κ`, contradicting the lower bound.
  have hupper : Cardinal.mk (Σ b : (Order.succ κ).ord.ToType,
      { h : EHMRNodeAt C (Ordinal.typein (· < ·) b) // ehmrLive cR h }) ≤
      (2 : Cardinal.{0}) ^ κ := by
    rw [Cardinal.mk_sigma]
    calc Cardinal.sum (fun b => Cardinal.mk
            { h : EHMRNodeAt C (Ordinal.typein (· < ·) b) // ehmrLive cR h })
        ≤ Cardinal.sum (fun _ : (Order.succ κ).ord.ToType => (2 : Cardinal.{0}) ^ κ) :=
          Cardinal.sum_le_sum _ _ (fun b => ehmr_live_level_small hκ hC cR
            (lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) b) (Ordinal.type_toType _)))
      _ = Cardinal.mk (Order.succ κ).ord.ToType * (2 : Cardinal.{0}) ^ κ :=
          Cardinal.sum_const' _ _
      _ = Order.succ κ * (2 : Cardinal.{0}) ^ κ := by rw [Cardinal.mk_ord_toType]
      _ = (2 : Cardinal.{0}) ^ κ := succ_mul_two_power hκ
  exact absurd (hlower.trans hupper)
    (not_le.mpr (Order.lt_succ ((2 : Cardinal.{0}) ^ κ)))

/-- **[EHMR §13 Theorem 13.1 / §14 Theorem 14.3 — branch-length]** The canonical
partition tree for `cR` has a branch of length `(succ κ).ord`: a live node of length
`≥ (succ κ).ord` (`exists_live_node_ge`) restricts to the sought `EHMRBranch`
(`ehmrBranch_of_live`). -/
theorem ehmr_tree_has_branch [Nonempty C] (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) (cR : (Fin 2 ↪o Source κ) → C) :
    Nonempty (EHMRBranch cR) := by
  obtain ⟨β, h, hβ, hlive⟩ := exists_live_node_ge hκ hC cR
  exact ⟨ehmrBranch_of_live cR h hβ hlive⟩

end BranchExtraction

/-! ### Assembly: EHMR branch → `CoherentMajorityBranch` -/

section Assembly

variable {κ : Cardinal.{0}} {C : Type}

/-- Assemble an `EHMRBranch` into a `CoherentMajorityBranch`. `prefixAt α` is the
embedding `α.ToType ↪o Source κ` sending position `β < α` to `rep β`; `branch α` reads
off `bit`; `prefix_restrict`/`branch_restrict` are immediate from the assembly;
`top_in_validFiber` is EHMR fact (8) (`coloring`). -/
theorem exists_coherentMajorityBranch_of_ehmrBranch
    {cR : (Fin 2 ↪o Source κ) → C} (b : EHMRBranch cR) :
    Nonempty (CoherentMajorityBranch cR) := by
  classical
  -- `typein x < (succ κ).ord` for `x : α.ToType` when `α < (succ κ).ord`.
  have htlt : ∀ {α : Ordinal.{0}} (_hα : α < (Order.succ κ).ord) (x : α.ToType),
      haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
      Ordinal.typein (· < ·) x < (Order.succ κ).ord := by
    intro α hα x
    have : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    have h := Ordinal.typein_lt_type (· < · : α.ToType → α.ToType → Prop) x
    rw [Ordinal.type_toType] at h
    exact h.trans hα
  -- `rep`/`bit` depend on the ordinal only (proof-irrelevant in the `< (succ κ).ord` arg).
  have repc : ∀ {A B : Ordinal.{0}} (hA : A < (Order.succ κ).ord)
      (hB : B < (Order.succ κ).ord), A = B → b.rep A hA = b.rep B hB := by
    intro A B hA hB h; subst h; rfl
  have bitc : ∀ {A B : Ordinal.{0}} (hA : A < (Order.succ κ).ord)
      (hB : B < (Order.succ κ).ord), A = B → b.bit A hA = b.bit B hB := by
    intro A B hA hB h; subst h; rfl
  -- `typein ⊤ = γ` inside `(succ γ).ToType`.
  have htop : ∀ (γ : Ordinal.{0}),
      haveI : IsWellOrder (Order.succ γ).ToType (· < ·) := isWellOrder_lt
      Ordinal.typein (· < ·) (⊤ : (Order.succ γ).ToType) = γ := by
    intro γ
    have : IsWellOrder (Order.succ γ).ToType (· < ·) := isWellOrder_lt
    rw [show (⊤ : (Order.succ γ).ToType) = Ordinal.enum (α := (Order.succ γ).ToType) (· < ·)
          ⟨γ, by simp only [Set.mem_Iio, Ordinal.type_toType]; exact Order.lt_succ γ⟩ from
        Ordinal.enum_succ_eq_top.symm]
    exact Ordinal.typein_enum _ _
  -- The assembled prefix embedding at each level.
  let pre : ∀ α : Ordinal.{0}, α < (Order.succ κ).ord → α.ToType ↪o Source κ :=
    fun α hα =>
      haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
      OrderEmbedding.ofStrictMono
        (fun x => b.rep (Ordinal.typein (· < ·) x) (htlt hα x))
        (fun _ _ hxy => b.rep_strictMono _ _ ((Ordinal.typein_lt_typein (· < ·)).mpr hxy))
  let br : ∀ α : Ordinal.{0}, α < (Order.succ κ).ord → α.ToType → C :=
    fun α hα x =>
      haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
      b.bit (Ordinal.typein (· < ·) x) (htlt hα x)
  have pre_apply : ∀ (α : Ordinal.{0}) (hα : α < (Order.succ κ).ord) (x : α.ToType),
      haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
      pre α hα x = b.rep (Ordinal.typein (· < ·) x) (htlt hα x) := by
    intro α hα x; have : IsWellOrder α.ToType (· < ·) := isWellOrder_lt; rfl
  have br_apply : ∀ (α : Ordinal.{0}) (hα : α < (Order.succ κ).ord) (x : α.ToType),
      haveI : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
      br α hα x = b.bit (Ordinal.typein (· < ·) x) (htlt hα x) := by
    intro α hα x; rfl
  refine ⟨{
    prefixAt := pre
    branch := br
    prefix_restrict := ?_
    branch_restrict := ?_
    top_in_validFiber := ?_ }⟩
  · -- prefix_restrict
    intro β α hβα hβ hα x
    have : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    rw [pre_apply α hα, pre_apply β hβ]
    exact repc _ _ (Ordinal.typein_apply _ x)
  · -- branch_restrict
    intro β α hβα hβ hα x
    have : IsWellOrder α.ToType (· < ·) := isWellOrder_lt
    have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    rw [br_apply α hα, br_apply β hβ]
    exact bitc _ _ (Ordinal.typein_apply _ x)
  · -- top_in_validFiber
    intro γ hγ hsγ
    have : IsWellOrder (Order.succ γ).ToType (· < ·) := isWellOrder_lt
    have : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
    intro x
    have hx_lt : Ordinal.typein (· < ·) x < γ := by
      have h := Ordinal.typein_lt_type (· < · : γ.ToType → γ.ToType → Prop) x
      rwa [Ordinal.type_toType] at h
    have hpx : pre γ hγ x = b.rep (Ordinal.typein (· < ·) x) (htlt hγ x) := pre_apply γ hγ x
    have hpt : pre (Order.succ γ) hsγ (⊤ : (Order.succ γ).ToType) = b.rep γ hγ := by
      rw [pre_apply (Order.succ γ) hsγ]; exact repc _ _ (htop γ)
    have h₀ : pre γ hγ x < pre (Order.succ γ) hsγ (⊤ : (Order.succ γ).ToType) := by
      rw [hpx, hpt]; exact b.rep_strictMono _ _ hx_lt
    refine ⟨h₀, ?_⟩
    have hpe : pairEmbed h₀ = pairEmbed (b.rep_strictMono (htlt hγ x) hγ hx_lt) := by
      apply RelEmbedding.ext
      intro i
      match i with
      | ⟨0, _⟩ => simp only [pairEmbed]; exact hpx
      | ⟨1, _⟩ => simp only [pairEmbed]; exact hpt
    rw [hpe, br_apply γ hγ]
    exact b.coloring (htlt hγ x) hγ hx_lt

/-- Existence of a `CoherentMajorityBranch` — a coherent branch (prefix/branch
restriction coherence + `top_in_validFiber`) of length `(succ κ).ord`, the object the
pair Erdős–Rado endgame consumes. Derived directly from the EHMR canonical partition
tree. -/
theorem exists_coherentMajorityBranch (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) (cR : (Fin 2 ↪o Source κ) → C) :
    Nonempty (CoherentMajorityBranch cR) := by
  have : Nonempty C := nonempty_color cR
  obtain ⟨b⟩ := ehmr_tree_has_branch hκ hC cR
  exact exists_coherentMajorityBranch_of_ehmrBranch b

end Assembly

/-! ### Chain + pigeonhole endgame -/

section Endgame

variable {κ : Cardinal.{0}} {C : Type}

/-- **`treeCommitOfBranch`**: canonical commit at position `δ` using B. Reads off
`B.prefixAt (succ δ) ⊤` (the top of the succ δ chain). -/
noncomputable def treeCommitOfBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) (δ : Ordinal.{0})
    (hδ : δ < (Order.succ κ).ord) : Source κ :=
  haveI : IsWellOrder (Order.succ δ).ToType (· < ·) := isWellOrder_lt
  have hsδ : Order.succ δ < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ
  B.prefixAt (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType)

/-- **`treeCommitColorOfBranch`**: canonical color at position `δ` using B. Reads off
`B.branch (succ δ) ⊤`. -/
noncomputable def treeCommitColorOfBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) (δ : Ordinal.{0})
    (hδ : δ < (Order.succ κ).ord) : C :=
  haveI : IsWellOrder (Order.succ δ).ToType (· < ·) := isWellOrder_lt
  have hsδ : Order.succ δ < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ
  B.branch (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType)

/-- **`treeCommitOfBranch_strictMono`**: strict monotonicity of the branch-driven chain
values, inherited from `B.prefixAt`'s order embedding structure + `prefix_restrict` to
identify levels. -/
lemma treeCommitOfBranch_strictMono
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) {δ₁ δ₂ : Ordinal.{0}}
    (hδ₁ : δ₁ < (Order.succ κ).ord) (hδ₂ : δ₂ < (Order.succ κ).ord)
    (h : δ₁ < δ₂) :
    treeCommitOfBranch hκ B δ₁ hδ₁ < treeCommitOfBranch hκ B δ₂ hδ₂ := by
  have : IsWellOrder (Order.succ δ₁).ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder (Order.succ δ₂).ToType (· < ·) := isWellOrder_lt
  have hsδ₁ : Order.succ δ₁ < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ₁
  have hsδ₂ : Order.succ δ₂ < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ₂
  have hsδ₁_le_sδ₂ : Order.succ δ₁ ≤ Order.succ δ₂ :=
    Order.succ_le_succ (le_of_lt h)
  show B.prefixAt (Order.succ δ₁) hsδ₁ (⊤ : (Order.succ δ₁).ToType) <
    B.prefixAt (Order.succ δ₂) hsδ₂ (⊤ : (Order.succ δ₂).ToType)
  -- Use prefix_restrict to convert LHS to a (succ δ₂)-level expression.
  rw [← B.prefix_restrict hsδ₁_le_sδ₂ hsδ₁ hsδ₂
      (⊤ : (Order.succ δ₁).ToType)]
  -- Now both sides are B.prefixAt (succ δ₂) hsδ₂ applied at two
  -- elements of (succ δ₂).ToType; apply OrderEmbedding strict-mono.
  apply (B.prefixAt (Order.succ δ₂) hsδ₂).strictMono
  -- Compare typein values: initialSegOfLe ⊤_(succ δ₁) has typein δ₁;
  -- ⊤_(succ δ₂) has typein δ₂. Since δ₁ < δ₂, < holds.
  have h_typein_init :
      Ordinal.typein (α := (Order.succ δ₂).ToType) (· < ·)
        ((initialSegOfLe hsδ₁_le_sδ₂).toOrderEmbedding
          (⊤ : (Order.succ δ₁).ToType)) = δ₁ := by
    rw [show Ordinal.typein (α := (Order.succ δ₂).ToType) (· < ·)
          ((initialSegOfLe hsδ₁_le_sδ₂).toOrderEmbedding
            (⊤ : (Order.succ δ₁).ToType)) =
        Ordinal.typein (α := (Order.succ δ₁).ToType) (· < ·)
          (⊤ : (Order.succ δ₁).ToType) from
      Ordinal.typein_apply (initialSegOfLe hsδ₁_le_sδ₂) _]
    rw [show (⊤ : (Order.succ δ₁).ToType) =
        Ordinal.enum (α := (Order.succ δ₁).ToType) (· < ·)
          ⟨δ₁, (Ordinal.type_toType _).symm ▸ Order.lt_succ δ₁⟩ from
      Ordinal.enum_succ_eq_top.symm]
    exact Ordinal.typein_enum _ _
  have h_typein_top :
      Ordinal.typein (α := (Order.succ δ₂).ToType) (· < ·)
        (⊤ : (Order.succ δ₂).ToType) = δ₂ := by
    rw [show (⊤ : (Order.succ δ₂).ToType) =
        Ordinal.enum (α := (Order.succ δ₂).ToType) (· < ·)
          ⟨δ₂, (Ordinal.type_toType _).symm ▸ Order.lt_succ δ₂⟩ from
      Ordinal.enum_succ_eq_top.symm]
    exact Ordinal.typein_enum _ _
  -- typein-order corresponds to <.
  rw [← Ordinal.typein_lt_typein
    (· < · : (Order.succ δ₂).ToType → (Order.succ δ₂).ToType → Prop)]
  rw [h_typein_init, h_typein_top]
  exact h

/-- **`treeCommitColorFnOfBranch`**: indexed color function on `(succ κ).ord.ToType`
using B. -/
noncomputable def treeCommitColorFnOfBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) :
    (Order.succ κ).ord.ToType → C := fun x =>
  haveI : IsWellOrder (Order.succ κ).ord.ToType (· < ·) := isWellOrder_lt
  treeCommitColorOfBranch hκ B (Ordinal.typein (· < ·) x) (by
    simpa [Ordinal.type_toType] using
      Ordinal.typein_lt_type
        (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) x)

/-- **`treeChainEmbeddingOfBranch`**: `(succ κ).ord.ToType ↪o Source κ` embedding
driven by B. -/
noncomputable def treeChainEmbeddingOfBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) :
    (Order.succ κ).ord.ToType ↪o Source κ := by
  haveI : IsWellOrder (Order.succ κ).ord.ToType (· < ·) := isWellOrder_lt
  refine OrderEmbedding.ofStrictMono
    (fun x =>
      treeCommitOfBranch hκ B (Ordinal.typein (· < ·) x) (by
        simpa [Ordinal.type_toType] using
          Ordinal.typein_lt_type
            (· < · : (Order.succ κ).ord.ToType →
              (Order.succ κ).ord.ToType → Prop) x))
    ?_
  intro x y hxy
  have hx : Ordinal.typein (· < ·) x < (Order.succ κ).ord := by
    simpa [Ordinal.type_toType] using
      Ordinal.typein_lt_type
        (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) x
  have hy : Ordinal.typein (· < ·) y < (Order.succ κ).ord := by
    simpa [Ordinal.type_toType] using
      Ordinal.typein_lt_type
        (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) y
  exact treeCommitOfBranch_strictMono hκ B hx hy
    ((Ordinal.typein_lt_typein (· < ·)).mpr hxy)

/-- **`treeChain_pair_homogeneous_ofBranch`**: pair-homogeneity along the branch-driven
chain. For `δ < η < (succ κ).ord`,
`cR (pair (treeCommitOfBranch B δ) (treeCommitOfBranch B η)) = treeCommitColorOfBranch B δ`.

Proof: by `B.top_in_validFiber η`, `commit η = B.prefixAt (succ η) ⊤` is in
`validFiber cR (B.prefixAt η hη) (B.branch η hη)`. Apply at position `enum δ : η.ToType`;
use `B.prefix_restrict` / `B.branch_restrict` to identify the constraint values with
`commit δ` and `commit color δ`. -/
theorem treeChain_pair_homogeneous_ofBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (B : CoherentMajorityBranch cR) {δ η : Ordinal.{0}}
    (hδη : δ < η) (hη : η < (Order.succ κ).ord) :
    cR (pairEmbed (treeCommitOfBranch_strictMono hκ B
        (hδη.trans hη) hη hδη)) =
      treeCommitColorOfBranch hκ B δ (hδη.trans hη) := by
  have : IsWellOrder η.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder (Order.succ δ).ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder (Order.succ η).ToType (· < ·) := isWellOrder_lt
  have hδ : δ < (Order.succ κ).ord := hδη.trans hη
  have hsδ : Order.succ δ < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ
  have hsη : Order.succ η < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hη
  have hsδ_le_η : Order.succ δ ≤ η := Order.succ_le_of_lt hδη
  -- The top of (succ η)-chain is in the validFiber for level η.
  have h_top_in :=
    B.top_in_validFiber η hη hsη
  set x_η : η.ToType :=
    Ordinal.enum (α := η.ToType) (· < ·)
      ⟨δ, (Ordinal.type_toType η).symm ▸ hδη⟩
  obtain ⟨h_lt, h_col⟩ := h_top_in x_η
  -- Helper: x_η = initialSegOfLe (⊤ : (succ δ).ToType).
  have h_x_η_eq :
      (initialSegOfLe hsδ_le_η).toOrderEmbedding
          (⊤ : (Order.succ δ).ToType) = x_η := by
    have h_typein_init :
        Ordinal.typein (α := η.ToType) (· < ·)
          ((initialSegOfLe hsδ_le_η).toOrderEmbedding
            (⊤ : (Order.succ δ).ToType)) = δ := by
      rw [show Ordinal.typein (α := η.ToType) (· < ·)
            ((initialSegOfLe hsδ_le_η).toOrderEmbedding
              (⊤ : (Order.succ δ).ToType)) =
          Ordinal.typein (α := (Order.succ δ).ToType) (· < ·)
            (⊤ : (Order.succ δ).ToType) from
        Ordinal.typein_apply (initialSegOfLe hsδ_le_η) _]
      rw [show (⊤ : (Order.succ δ).ToType) =
          Ordinal.enum (α := (Order.succ δ).ToType) (· < ·)
            ⟨δ, (Ordinal.type_toType _).symm ▸ Order.lt_succ δ⟩ from
        Ordinal.enum_succ_eq_top.symm]
      exact Ordinal.typein_enum _ _
    rw [← Ordinal.enum_typein
        (· < · : η.ToType → η.ToType → Prop)
        ((initialSegOfLe hsδ_le_η).toOrderEmbedding
          (⊤ : (Order.succ δ).ToType))]
    congr 1
    apply Subtype.ext
    exact h_typein_init
  -- B.prefixAt η hη x_η = B.prefixAt (succ δ) hsδ ⊤ = commit δ.
  have h_prefix_η_x : B.prefixAt η hη x_η =
      B.prefixAt (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType) := by
    rw [← h_x_η_eq]
    exact B.prefix_restrict hsδ_le_η hsδ hη
      (⊤ : (Order.succ δ).ToType)
  -- Similar for branch.
  have h_branch_η_x : B.branch η hη x_η =
      B.branch (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType) := by
    rw [← h_x_η_eq]
    exact B.branch_restrict hsδ_le_η hsδ hη
      (⊤ : (Order.succ δ).ToType)
  -- Combine. Goal: cR(pair our_witness) = commit color δ.
  show cR _ = B.branch (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType)
  rw [← h_branch_η_x]
  -- pairEmbed of our_witness equals pairEmbed h_lt (same values).
  have h_pair_eq :
      (pairEmbed (treeCommitOfBranch_strictMono hκ B hδ hη hδη) :
        Fin 2 ↪o Source κ) = pairEmbed h_lt := by
    apply DFunLike.ext
    intro k
    match k with
    | ⟨0, _⟩ =>
      show treeCommitOfBranch hκ B δ hδ = B.prefixAt η hη x_η
      show B.prefixAt (Order.succ δ) hsδ (⊤ : (Order.succ δ).ToType) =
        B.prefixAt η hη x_η
      exact h_prefix_η_x.symm
    | ⟨1, _⟩ => rfl
  rw [h_pair_eq]
  exact h_col

/-- **[THE FINAL PIGEONHOLE]** Color pigeonhole on `treeCommitColorFnOfBranch B`: some
color has a `succ κ`-sized preimage (domain of size `succ κ`, codomain of size
`≤ κ`). -/
theorem exists_large_treeCommitColorFn_fiber_ofBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) (B : CoherentMajorityBranch cR) :
    ∃ b : C,
      Order.succ κ ≤
        Cardinal.mk ((treeCommitColorFnOfBranch hκ B) ⁻¹' {b}) := by
  have hα_card :
      Cardinal.mk (Order.succ κ).ord.ToType ≥ Order.succ κ := by
    rw [Cardinal.mk_ord_toType]
  exact exists_large_fiber_of_small_codomain hκ hα_card hC
    (treeCommitColorFnOfBranch hκ B)

/-- **[CONDITIONAL HEADLINE]** Parameterized pair Erdős–Rado, assuming a
`CoherentMajorityBranch`: there is a color `b` and a `(succ κ).ord`-indexed strict-mono
sequence into `Source κ` whose every pair has `cR`-color `b`.

Proof: color pigeonhole (`exists_large_treeCommitColorFn_fiber_ofBranch`) gives a
`succ κ`-sized preimage of some `b`; `ordIso_ordToType_of_card_ge` gives an order iso
preimage ≃ `(succ κ).ord.ToType`. Compose with `treeChainEmbeddingOfBranch B` to get the
embedding; pair-homogeneity comes from `treeChain_pair_homogeneous_ofBranch` + constancy
of `treeCommitColorFnOfBranch B` on the preimage. -/
theorem pairErdosRado_general_of_coherentMajorityBranch
    {cR : (Fin 2 ↪o Source κ) → C} (hκ : Cardinal.aleph0 ≤ κ)
    (hC : Cardinal.mk C ≤ κ) (B : CoherentMajorityBranch cR) :
    ∃ (f : (Order.succ κ).ord.ToType ↪o Source κ) (b : C),
      ∀ {x y : (Order.succ κ).ord.ToType} (hxy : x < y),
        cR (pairEmbed (f.strictMono hxy)) = b := by
  have : IsWellOrder (Order.succ κ).ord.ToType (· < ·) := isWellOrder_lt
  obtain ⟨b, hb⟩ := exists_large_treeCommitColorFn_fiber_ofBranch hκ hC B
  obtain ⟨iso⟩ := ordIso_ordToType_of_card_ge hb
  -- f : (succ κ).ord.ToType → Source κ via iso.symm + value extraction +
  -- treeChainEmbeddingOfBranch.
  have h_strict : StrictMono
      (fun z : (Order.succ κ).ord.ToType =>
        treeChainEmbeddingOfBranch hκ B (iso.symm z).val) := by
    intro a b hab
    apply (treeChainEmbeddingOfBranch hκ B).strictMono
    have h_iso_lt : iso.symm a < iso.symm b := iso.symm.lt_iff_lt.mpr hab
    exact h_iso_lt
  let f : (Order.succ κ).ord.ToType ↪o Source κ :=
    OrderEmbedding.ofStrictMono
      (fun z => treeChainEmbeddingOfBranch hκ B (iso.symm z).val) h_strict
  refine ⟨f, b, ?_⟩
  intro x y hxy
  -- f x = treeChainEmbeddingOfBranch B (iso.symm x).val.
  -- f y = treeChainEmbeddingOfBranch B (iso.symm y).val.
  -- By treeChain_pair_homogeneous_ofBranch + commitColorFn = b on preimage.
  have h_iso_x_in : (iso.symm x).val ∈
      (treeCommitColorFnOfBranch hκ B) ⁻¹' {b} := (iso.symm x).property
  have h_iso_x_eq : treeCommitColorFnOfBranch hκ B (iso.symm x).val = b :=
    h_iso_x_in
  have h_lt_typein :
      Ordinal.typein (· < ·) (iso.symm x).val <
        Ordinal.typein (· < ·) (iso.symm y).val := by
    have h_iso_lt : iso.symm x < iso.symm y := iso.symm.lt_iff_lt.mpr hxy
    exact (Ordinal.typein_lt_typein (· < ·)).mpr h_iso_lt
  have h_xval_lt : Ordinal.typein (· < ·) (iso.symm x).val <
      (Order.succ κ).ord := by
    simpa [Ordinal.type_toType] using
      Ordinal.typein_lt_type
        (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) _
  have h_yval_lt : Ordinal.typein (· < ·) (iso.symm y).val <
      (Order.succ κ).ord := by
    simpa [Ordinal.type_toType] using
      Ordinal.typein_lt_type
        (· < · : (Order.succ κ).ord.ToType →
          (Order.succ κ).ord.ToType → Prop) _
  have h_pair := treeChain_pair_homogeneous_ofBranch hκ B h_lt_typein h_yval_lt
  have h_color_eq : treeCommitColorOfBranch hκ B
      (Ordinal.typein (· < ·) (iso.symm x).val) h_xval_lt = b := by
    show treeCommitColorFnOfBranch hκ B _ = b
    exact h_iso_x_eq
  have h_pair_eq :
      (pairEmbed (f.strictMono hxy) : Fin 2 ↪o Source κ) =
      pairEmbed (treeCommitOfBranch_strictMono hκ B h_xval_lt h_yval_lt
        h_lt_typein) := by
    ext k
    match k with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
  rw [h_pair_eq, h_pair]
  exact h_color_eq

end Endgame

/-! ### The headline, the regression specialization, and the abstract-source wrapper -/

/-- **[HEADLINE — parameterized pair Erdős–Rado]** For infinite `κ` and any color type
`C` with `#C ≤ κ`, every pair coloring of `Source κ = (succ (2 ^ κ)).ord.ToType` is
constant on a `(succ κ).ord`-indexed strict-mono suborder: `(2 ^ κ)⁺ → (κ⁺)²_κ`.
The `κ = ℵ₀`, `C = Bool` case is the legacy `erdos_rado_pair_omega1`. -/
theorem pairErdosRado_general (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ)
    {C : Type} (hC : Cardinal.mk C ≤ κ) (cR : (Fin 2 ↪o Source κ) → C) :
    ∃ (f : (Order.succ κ).ord.ToType ↪o Source κ) (b : C),
      ∀ {x y : (Order.succ κ).ord.ToType} (hxy : x < y),
        cR (pairEmbed (f.strictMono hxy)) = b :=
  pairErdosRado_general_of_coherentMajorityBranch hκ hC
    (exists_coherentMajorityBranch hκ hC cR).some

/-- **[REGRESSION]** The legacy Bool/ℵ₀ shape, recovered from the general theorem at
`κ = ℵ₀` via `succ ℵ₀ = ℵ_1` and `(ℵ_1).ord = ω_1` (stated with this file's own
`Source`/`pairEmbed`; `Source ℵ₀ = (succ (2 ^ ℵ₀)).ord.ToType` matches the legacy
`PairERSource = (succ ℶ_1).ord.ToType` up to `2 ^ ℵ₀ = ℶ_1`). -/
theorem erdos_rado_pair_omega1_from_general
    (cR : (Fin 2 ↪o Source Cardinal.aleph0) → Bool) :
    ∃ (f : (Ordinal.omega.{0} 1).ToType ↪o Source Cardinal.aleph0) (b : Bool),
      ∀ {x y : (Ordinal.omega.{0} 1).ToType} (hxy : x < y),
        cR (pairEmbed (f.strictMono hxy)) = b := by
  have hord : (Order.succ Cardinal.aleph0).ord = Ordinal.omega.{0} 1 := by
    rw [Cardinal.succ_aleph0, Cardinal.ord_aleph]
  rw [← hord]
  exact pairErdosRado_general Cardinal.aleph0 le_rfl Cardinal.mk_le_aleph0 cR

/-- **[ABSTRACT SOURCE]** The parameterized pair Erdős–Rado over any well-ordered source
`I` of cardinality `≥ succ (2 ^ κ)`: embed `Source κ` into `I`
(`exists_ordToType_embedding_of_card_ge`), pull the coloring back, and transport the
homogeneous chain forward. -/
theorem pairErdosRado_general_of_large (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ)
    {C : Type} (hC : Cardinal.mk C ≤ κ)
    {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ Cardinal.mk I)
    (cR : (Fin 2 ↪o I) → C) :
    ∃ (f : (Order.succ κ).ord.ToType ↪o I) (b : C),
      ∀ {x y : (Order.succ κ).ord.ToType} (hxy : x < y),
        cR (pairEmbed (f.strictMono hxy)) = b := by
  obtain ⟨e⟩ : Nonempty (Source κ ↪o I) := exists_ordToType_embedding_of_card_ge hI
  obtain ⟨f, b, hf⟩ := pairErdosRado_general κ hκ hC (fun t => cR (t.trans e))
  refine ⟨f.trans e, b, ?_⟩
  intro x y hxy
  have key := hf hxy
  -- `key : cR ((pairEmbed (f.strictMono hxy)).trans e) = b`; the goal's pair embedding
  -- has the same two values `e (f x) < e (f y)`, so `cR` agrees.
  rw [← key]
  congr 1
  ext k
  match k with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl

end FirstOrder.Combinatorics.PairERGen

end

end _Consolidated_003

-- Source: InfinitaryLogic.Combinatorics.EndHomogeneousErdosRado
section _Consolidated_004

/-!
# End-homogeneous Erdős–Rado: the arity-general EHMR engine (ER hard chunk 2a)

The **end-homogenization Erdős–Rado theorem** at every finite arity: for an infinite
cardinal `lam`, a color type `C` with `#C ≤ lam`, and a coloring
`G : (Fin (n + 2) ↪o I) → C` of `(n+2)`-tuples in a well-ordered source `I` of size
`≥ succ (2 ^ lam)`, there is a `(succ lam).ord`-indexed suborder on which `G` is
**end-homogeneous**: the color of `s ⌢ x` depends only on the prefix `(n+1)`-tuple `s`,
not on the final point `x` above it (`exists_endHomogeneous_of_large`).

This is a port-with-modification of the proven pair engine
`Combinatorics/PairErdosRadoGeneral.lean` (namespace `PairERGen`, whose generic toolbox and
cardinal helpers are reused here, not re-proven). The single structural change: an EHMR
tree node at level `β` records the new point's color against every prefix **`(n+1)`-tuple**
(`NodeAt C n β = (Fin (n+1) ↪o β.ToType) → C`) instead of against every prefix **point**
(`EHMRNodeAt C β = β.ToType → C`). The endgame is *shorter* than the pair file's:
end-homogeneity is read directly off the branch (`Branch.coloring` = EHMR fact (8)); no
majority/pigeonhole layers are needed.

**Why pair colors cannot do this job.** One could try to prove the induction step by
pair-coloring `{x, y}` with "the induced tuple-color functions of `x` and `y` agree" — but
that comparison ranges over *all* lower `(n+1)`-tuples, a varying domain of size up to the
full source, so the color type explodes past every fixed bound. The EHMR tree never makes
that global comparison: a node only records colors against the `≤ lam`-sized branch prefix
below it, and that restriction *is* the proof — level counting stays at `2 ^ lam`, so the
`succ (2 ^ lam)`-sized source forces a branch of length `(succ lam).ord`.

The pair file is the `n = 0` shadow of this engine: the regression theorem
`pairER_from_endHomogeneous` re-derives the exact conclusion of
`PairERGen.pairErdosRado_general_of_large` from `exists_endHomogeneous_of_large` at `n = 0`
plus a point pigeonhole, protecting the statement against drift.

**Consumer** (ER hard chunk 2b, the finite-arity induction step): from an end-homogeneous
suborder, the induced arity-`(n+1)` coloring `c' s := G (s ⌢ any-point-above)` is
well-defined (end-homogeneity + the no-max lemma supply and identify the above-points), and
feeding `c'` to the arity-`(n+1)` inductive hypothesis homogenizes `G` outright.

## Structure

- **Tuple utilities**: `appendLastOE` (append a strict upper bound to an `(n+1)`-tuple),
  its evaluation/congruence/composition lemmas, and the arity-1 bridges to `pairEmbed`.
- **Cardinal helpers**: `mk_finTupleEmb_le` (`#(Fin m ↪o α) ≤ lam`) and `mk_tupleNode_le`
  (the tuple-node level bound `≤ 2 ^ lam`), plus `nonempty_color_tuple`.
- **EHMR tree with tuple-typed nodes**: `NodeAt`/`NodeAt.restrict` (restriction is tuple
  precomposition with the initial-segment embedding), the fiber/chosen-rep recursion, the
  coverage `y`-path, end-homogeneity of live nodes (`node_fact8`), and branch extraction
  (`exists_live_node_ge`, `tree_has_branch`).
- **Headline**: `exists_endHomogeneous` (concrete source), `exists_endHomogeneous_of_large`
  (abstract well-ordered source); **regression**: `pairER_from_endHomogeneous`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace FirstOrder.Combinatorics.EndHomogER

open FirstOrder.Combinatorics.PairERGen

/-! ### Tuple utilities: appending a strict upper bound to an `(n+1)`-tuple -/

section TupleUtils

variable {I : Type*} [LinearOrder I] {n : ℕ}

/-- Append a strict upper bound `x` to an `(n+1)`-tuple `s`, giving an `(n+2)`-tuple.
The underlying function is `Fin.snoc s x`; the `<`-proof `hx` enters only the
strict-monotonicity argument, so the embedding's data depends on `s` and `x` alone. -/
def appendLastOE (s : Fin (n + 1) ↪o I) (x : I) (hx : ∀ k, s k < x) :
    Fin (n + 2) ↪o I :=
  OrderEmbedding.ofStrictMono (Fin.snoc (⇑s) x) (by
    intro p q hpq
    induction p using Fin.lastCases with
    | last => exact absurd hpq (not_lt.mpr (Fin.le_last q))
    | cast p =>
      induction q using Fin.lastCases with
      | last =>
        rw [Fin.snoc_castSucc, Fin.snoc_last]
        exact hx p
      | cast q =>
        rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
        exact s.strictMono (Fin.castSucc_lt_castSucc_iff.mp hpq))

/-- The underlying function of `appendLastOE` is `Fin.snoc s x`. -/
@[simp] theorem appendLastOE_coe (s : Fin (n + 1) ↪o I) (x : I) (hx : ∀ k, s k < x) :
    ⇑(appendLastOE s x hx) = Fin.snoc (⇑s) x := rfl

/-- `appendLastOE` at a prefix position gives the prefix value. -/
theorem appendLastOE_castSucc (s : Fin (n + 1) ↪o I) (x : I) (hx : ∀ k, s k < x)
    (k : Fin (n + 1)) : appendLastOE s x hx k.castSucc = s k := by
  simp only [appendLastOE_coe, Fin.snoc_castSucc]

/-- `appendLastOE` at the last position gives the appended point. -/
theorem appendLastOE_last (s : Fin (n + 1) ↪o I) (x : I) (hx : ∀ k, s k < x) :
    appendLastOE s x hx (Fin.last (n + 1)) = x := by
  simp only [appendLastOE_coe, Fin.snoc_last]

/-- `appendLastOE` depends only on the underlying points (in particular it is
proof-irrelevant in the `<`-hypothesis). -/
theorem appendLastOE_congr {s s' : Fin (n + 1) ↪o I} {x x' : I}
    (hs : ∀ k, s k = s' k) (hxx : x = x')
    (hx : ∀ k, s k < x) (hx' : ∀ k, s' k < x') :
    appendLastOE s x hx = appendLastOE s' x' hx' := by
  have hcoe : (⇑s : Fin (n + 1) → I) = ⇑s' := funext hs
  refine DFunLike.ext _ _ fun i => ?_
  simp only [appendLastOE_coe]
  rw [hcoe, hxx]

/-- `appendLastOE` commutes with postcomposition by an order embedding
(`Fin.snoc` naturality). -/
theorem appendLastOE_trans {J : Type*} [LinearOrder J]
    (s : Fin (n + 1) ↪o I) (x : I) (hx : ∀ k, s k < x) (e : I ↪o J) :
    (appendLastOE s x hx).trans e =
      appendLastOE (s.trans e) (e x) (fun k => e.strictMono (hx k)) := by
  refine DFunLike.ext _ _ fun i => ?_
  simp only [RelEmbedding.trans_apply, appendLastOE_coe]
  exact congrFun (Fin.comp_snoc (⇑e) (⇑s) x) i

/-- The one-point order embedding `Fin 1 ↪o I` at `x` (strict monotonicity is vacuous). -/
def oneTupleOE (x : I) : Fin 1 ↪o I :=
  OrderEmbedding.ofStrictMono (fun _ => x) fun a b hab =>
    absurd (Subsingleton.elim a b) (ne_of_lt hab)

/-- Every `Fin 1 ↪o I` is the one-point embedding at its value. -/
theorem orderEmbedding_fin_one_eq' (t : Fin 1 ↪o I) : t = oneTupleOE (t 0) := by
  refine DFunLike.ext t _ fun k => ?_
  rw [Fin.eq_zero k]
  rfl

/-- Arity-1 bridge: appending `b` above the one-point tuple at `a` is exactly the pair
embedding of `a < b`. -/
theorem appendLastOE_oneTupleOE {a b : I} (h : a < b)
    (hab : ∀ k, oneTupleOE a k < b) :
    appendLastOE (oneTupleOE a) b hab = pairEmbed h := by
  refine DFunLike.ext _ _ fun i => ?_
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl

end TupleUtils

/-! ### Cardinal helpers: the tuple-domain bounds the tree port consumes -/

section CardinalHelpers

variable {lam : Cardinal.{0}}

/-- Finite tuple-embedding count: `#(Fin m ↪o α) ≤ lam` for `#α ≤ lam` and infinite `lam`
(inject into `Fin m → α` and collapse the finite power). -/
theorem mk_finTupleEmb_le (m : ℕ) {α : Type} [LinearOrder α]
    (hα : Cardinal.mk α ≤ lam) (hlam : Cardinal.aleph0 ≤ lam) :
    Cardinal.mk (Fin m ↪o α) ≤ lam := by
  have h1 : Cardinal.mk (Fin m ↪o α) ≤ Cardinal.mk (Fin m → α) :=
    Cardinal.mk_le_of_injective (f := fun t : Fin m ↪o α => ⇑t) DFunLike.coe_injective
  have h2 : Cardinal.mk (Fin m → α) = Cardinal.mk α ^ (m : Cardinal.{0}) := by
    rw [← Cardinal.power_def, Cardinal.mk_fin]
  calc Cardinal.mk (Fin m ↪o α) ≤ Cardinal.mk (Fin m → α) := h1
    _ = Cardinal.mk α ^ (m : Cardinal.{0}) := h2
    _ ≤ lam ^ (m : Cardinal.{0}) := Cardinal.power_le_power_right hα
    _ = lam ^ m := Cardinal.power_natCast lam m
    _ ≤ lam := Cardinal.power_nat_le hlam

/-- **Tuple-node count bound.** For `β < (succ lam).ord` and `#C ≤ lam`, the level of
recorded-color tuple nodes has at most `2 ^ lam` members:
`#((Fin (n+1) ↪o β.ToType) → C) ≤ (2 ^ lam) ^ lam = 2 ^ lam`. -/
theorem mk_tupleNode_le {C : Type} (hC : Cardinal.mk C ≤ lam)
    (hlam : Cardinal.aleph0 ≤ lam) (n : ℕ) {β : Ordinal.{0}}
    (hβ : β < (Order.succ lam).ord) :
    Cardinal.mk ((Fin (n + 1) ↪o β.ToType) → C) ≤ (2 : Cardinal.{0}) ^ lam :=
  calc Cardinal.mk ((Fin (n + 1) ↪o β.ToType) → C)
      = Cardinal.mk C ^ Cardinal.mk (Fin (n + 1) ↪o β.ToType) :=
        (Cardinal.power_def _ _).symm
    _ ≤ ((2 : Cardinal.{0}) ^ lam) ^ Cardinal.mk (Fin (n + 1) ↪o β.ToType) :=
        Cardinal.power_le_power_right (hC.trans (Cardinal.cantor lam).le)
    _ ≤ ((2 : Cardinal.{0}) ^ lam) ^ lam :=
        Cardinal.power_le_power_left (two_power_ne_zero lam)
          (mk_finTupleEmb_le (n + 1) (toType_card_le_of_lt_succ_ord hβ) hlam)
    _ = (2 : Cardinal.{0}) ^ (lam * lam) := Cardinal.power_mul.symm
    _ = (2 : Cardinal.{0}) ^ lam := by rw [Cardinal.mul_eq_self hlam]

/-- Any `(n+2)`-tuple coloring on `Source lam` witnesses `Nonempty C`: the source's order
type is at least `ω`, so it contains an increasing `(n+2)`-tuple. -/
theorem nonempty_color_tuple (hlam : Cardinal.aleph0 ≤ lam) {C : Type} {n : ℕ}
    (G : (Fin (n + 2) ↪o Source lam) → C) : Nonempty C := by
  have homega : Ordinal.omega0 ≤ (Order.succ ((2 : Cardinal.{0}) ^ lam)).ord := by
    rw [← Cardinal.ord_aleph0]
    exact Cardinal.ord_le_ord.mpr (aleph0_le_succ_two_power hlam)
  have hlt : ∀ k : Fin (n + 2),
      ((k : ℕ) : Ordinal.{0}) < (Order.succ ((2 : Cardinal.{0}) ^ lam)).ord :=
    fun k => lt_of_lt_of_le (Ordinal.natCast_lt_omega0 (k : ℕ)) homega
  exact ⟨G (OrderEmbedding.ofStrictMono
    (fun k => Ordinal.ToType.mk ⟨((k : ℕ) : Ordinal.{0}), hlt k⟩)
    (fun a b hab => Ordinal.ToType.mk.lt_iff_lt.mpr
      (Subtype.mk_lt_mk.mpr (by exact_mod_cast hab))))⟩

end CardinalHelpers

/-! ### The tuple-node EHMR tree skeleton

Nodes at level `β` are recorded-color assignments to prefix `(n+1)`-tuples
`(Fin (n+1) ↪o β.ToType) → C`; reps are chosen minima of successor sets by well-founded
recursion on the length, exactly as in `PairERGen` — only the node domain changes. -/

section TreeSkeleton

/-- A node at level `β`: the recorded colors at the prefix-position `(n+1)`-tuples of
`β.ToType`. -/
abbrev NodeAt (C : Type) (n : ℕ) (β : Ordinal.{0}) : Type :=
  (Fin (n + 1) ↪o β.ToType) → C

/-- Restrict a node to a shorter length `δ ≤ β`: precompose every position tuple with the
initial-segment embedding. -/
noncomputable def NodeAt.restrict {C : Type} {n : ℕ} {β : Ordinal.{0}} (h : NodeAt C n β)
    {δ : Ordinal.{0}} (hδβ : δ ≤ β) : NodeAt C n δ :=
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  haveI : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  fun τ => h (τ.trans (initialSegOfLe hδβ).toOrderEmbedding)

variable {lam : Cardinal.{0}} {C : Type} {n : ℕ}

/-- Restriction is transitive (initial segments compose). -/
theorem NodeAt.restrict_trans {β : Ordinal.{0}} (h : NodeAt C n β)
    {δ ε : Ordinal.{0}} (hδ : δ ≤ β) (hε : ε ≤ δ) :
    (h.restrict hδ).restrict hε = h.restrict (hε.trans hδ) := by
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder ε.ToType (· < ·) := isWellOrder_lt
  funext τ
  show h ((τ.trans (initialSegOfLe hε).toOrderEmbedding).trans
        (initialSegOfLe hδ).toOrderEmbedding)
     = h (τ.trans (initialSegOfLe (hε.trans hδ)).toOrderEmbedding)
  refine congrArg h (DFunLike.ext _ _ fun k => ?_)
  exact initialSegOfLe_compose hε hδ (τ k)

/-- `NodeAt.restrict` at heterogeneously-equal lengths. -/
theorem NodeAt.restrict_heq {β : Ordinal.{0}} (h : NodeAt C n β)
    {δ₁ δ₂ : Ordinal.{0}} (hδ : δ₁ = δ₂) (h1 : δ₁ ≤ β) (h2 : δ₂ ≤ β) :
    HEq (h.restrict h1) (h.restrict h2) := by
  subst hδ; exact heq_of_eq rfl

/-- Level cardinality: for `β < (succ lam).ord` and `#C ≤ lam` the level (all length-`β`
tuple nodes) has cardinality `≤ 2 ^ lam`. -/
theorem level_card_le (hlam : Cardinal.aleph0 ≤ lam) (hC : Cardinal.mk C ≤ lam)
    {β : Ordinal.{0}} (hβ : β < (Order.succ lam).ord) :
    Cardinal.mk (NodeAt C n β) ≤ (2 : Cardinal.{0}) ^ lam :=
  mk_tupleNode_le hC hlam n hβ

variable [Nonempty C]

/-- The color of the tuple `r ⌢ y` when `r` is strictly monotone and bounded by `y`
(junk otherwise). Factoring the tree's recorded colors through `colorAbove` makes every
"the color depends only on the underlying points" step a `congrArg`. -/
noncomputable def colorAbove (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    (r : Fin (n + 1) → Source lam) : C := by
  classical
  exact if h : StrictMono r ∧ ∀ k, r k < y then
    G (appendLastOE (OrderEmbedding.ofStrictMono r h.1) y h.2)
  else Classical.arbitrary C

/-- On an actual bounded order embedding, `colorAbove` computes the appended color. -/
theorem colorAbove_eq (G : (Fin (n + 2) ↪o Source lam) → C) {y : Source lam}
    (remb : Fin (n + 1) ↪o Source lam) (hlt : ∀ k, remb k < y) :
    colorAbove G y ⇑remb = G (appendLastOE remb y hlt) := by
  classical
  have hpos : StrictMono (⇑remb) ∧ ∀ k, remb k < y := ⟨remb.strictMono, hlt⟩
  rw [colorAbove, dite_eq_left hpos]
  exact congrArg G (appendLastOE_congr (fun k => rfl) rfl _ _)

/-- The successor set `S(h)` of a node with reps `rep`: points `y` strictly above every
rep whose appended tuple colors all match the recorded ones. -/
def nodeFiber (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (rep : β.ToType → Source lam) (col : NodeAt C n β) : Set (Source lam) :=
  { y | (∀ x : β.ToType, rep x < y) ∧
        ∀ τ : Fin (n + 1) ↪o β.ToType, colorAbove G y (fun k => rep (τ k)) = col τ }

/-- **Chosen representative** `s(h) = min S(h)` — the `<`-least element of the successor
set, by well-founded recursion on the node length: the rep at position `x : β.ToType` is
the chosen rep of the restriction to `typein x`. Junk default on dead nodes. -/
noncomputable def nodeChosen (G : (Fin (n + 2) ↪o Source lam) → C)
    (β : Ordinal.{0}) (h : NodeAt C n β) : Source lam := by
  classical
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact
    if hne : (nodeFiber G
        (fun x => nodeChosen G (Ordinal.typein (· < ·) x)
          (h.restrict (le_of_lt (by
            have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
            rwa [Ordinal.type_toType] at hh)))) h).Nonempty then
      (wellFounded_lt : WellFounded (· < · : Source lam → Source lam → Prop)).min _ hne
    else
      Classical.arbitrary (Source lam)
termination_by β
decreasing_by

    have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
    have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
    rwa [Ordinal.type_toType] at hh

/-- The reps along a node: the chosen rep of the restriction to each position. -/
noncomputable def nodeRep (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) : β.ToType → Source lam := by
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact fun x => nodeChosen G (Ordinal.typein (· < ·) x)
    (h.restrict (le_of_lt (by
      have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
      rwa [Ordinal.type_toType] at hh)))

/-- `S(h)` as a set, via `nodeRep`. -/
noncomputable def nodeS (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}} (h : NodeAt C n β) :
    Set (Source lam) := nodeFiber G (nodeRep G h) h

/-- A node is **live** iff its successor set is nonempty. -/
def nodeLive (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) : Prop := (nodeS G h).Nonempty

/-- The used/remainder set `R(h)`: `{s(h)}` on live nodes, else `∅`. -/
noncomputable def nodeR (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) : Set (Source lam) := by
  classical
  exact if nodeLive G h then {nodeChosen G β h} else ∅

/-- `R(h)` is a subsingleton (it is `{s(h)}` or `∅`). -/
theorem nodeR_subsingleton (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) : (nodeR G h).Subsingleton := by
  classical
  rw [nodeR]
  split_ifs with hlive
  · exact Set.subsingleton_singleton
  · exact Set.subsingleton_empty

/-- On a live node, the chosen rep lies in the successor set. -/
theorem nodeChosen_mem (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) (hlive : nodeLive G h) :
    nodeChosen G β h ∈ nodeS G h := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have hcond : (nodeFiber G
      (fun x => nodeChosen G (Ordinal.typein (· < ·) x)
        (h.restrict (le_of_lt (by
          have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
          rwa [Ordinal.type_toType] at hh)))) h).Nonempty := hlive
  rw [nodeChosen, dite_eq_left hcond]
  exact WellFounded.min_mem _ _ hcond

/-- On a live node, `nodeChosen` is exactly the well-order minimum of the successor set. -/
theorem nodeChosen_eq_min (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) (hlive : nodeLive G h) :
    nodeChosen G β h =
      (wellFounded_lt : WellFounded (· < · : Source lam → Source lam → Prop)).min
        (nodeS G h) hlive := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have hcond : (nodeFiber G
      (fun x => nodeChosen G (Ordinal.typein (· < ·) x)
        (h.restrict (le_of_lt (by
          have hh := Ordinal.typein_lt_type (· < · : β.ToType → β.ToType → Prop) x
          rwa [Ordinal.type_toType] at hh)))) h).Nonempty := hlive
  rw [nodeChosen, dite_eq_left hcond]
  rfl

/-- The chosen min is `≤` every successor. -/
theorem nodeChosen_le_of_mem (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) {y : Source lam} (hy : y ∈ nodeS G h) :
    nodeChosen G β h ≤ y := by
  have hlive : nodeLive G h := ⟨y, hy⟩
  rw [nodeChosen_eq_min G h hlive]
  exact not_lt.mp (WellFounded.not_lt_min _ _ hy)

/-- `nodeChosen` transported along a level equality. -/
theorem nodeChosen_congr (G : (Fin (n + 2) ↪o Source lam) → C) {δ₁ δ₂ : Ordinal.{0}}
    (hδ : δ₁ = δ₂) {n₁ : NodeAt C n δ₁} {n₂ : NodeAt C n δ₂} (hn : HEq n₁ n₂) :
    nodeChosen G δ₁ n₁ = nodeChosen G δ₂ n₂ := by
  subst hδ
  rw [eq_of_heq hn]

/-- Level smallness: for `β < (succ lam).ord` there are `≤ 2 ^ lam` live length-`β`
tuple nodes. -/
theorem live_level_small (hlam : Cardinal.aleph0 ≤ lam) (hC : Cardinal.mk C ≤ lam)
    (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (hβ : β < (Order.succ lam).ord) :
    Cardinal.mk {h : NodeAt C n β // nodeLive G h} ≤ (2 : Cardinal.{0}) ^ lam :=
  (Cardinal.mk_subtype_le _).trans (level_card_le hlam hC hβ)

end TreeSkeleton

/-! ### Coverage — the canonical `y`-path

As in `PairERGen`, the whole `y`-path is defined at once: `yNode G y β` is the length-`β`
node recording, at each prefix tuple `τ`, the color of `y` appended above the chosen reps
of the path so far (junk once a rep is no longer `< y`, or the reps fail monotonicity —
both absorbed by `colorAbove`). -/

section YPath

variable {lam : Cardinal.{0}} {C : Type} {n : ℕ} [Nonempty C]

/-- The chosen rep of the canonical `y`-path at level `γ`, by well-founded recursion:
the chosen min of the node recording `colorAbove` of `y` over the earlier path reps. -/
noncomputable def yRep (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    (γ : Ordinal.{0}) : Source lam := by
  classical
  haveI : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
  exact nodeChosen G γ (fun τ =>
    colorAbove G y (fun k => yRep G y (Ordinal.typein (· < ·) (τ k))))
termination_by γ
decreasing_by

    have : IsWellOrder γ.ToType (· < ·) := isWellOrder_lt
    exact lt_of_lt_of_eq (Ordinal.typein_lt_type _ _) (Ordinal.type_toType γ)

/-- The canonical `y`-path node of length `β` (a *plain* def over `yRep`). -/
noncomputable def yNode (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    (β : Ordinal.{0}) : NodeAt C n β := by
  classical
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  exact fun τ => colorAbove G y (fun k => yRep G y (Ordinal.typein (· < ·) (τ k)))

/-- The defining fixpoint equation: `yRep` is the chosen min of `yNode`. -/
theorem yRep_eq (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    (γ : Ordinal.{0}) :
    yRep G y γ = nodeChosen G γ (yNode G y γ) := by
  classical
  conv_lhs => rw [yRep]
  rfl

/-- Restriction-coherence: every restriction of a `yNode` is again the `yNode` of that
length (`typein` is preserved by the initial-segment embedding). -/
theorem yNode_restrict (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    {β δ : Ordinal.{0}} (hδ : δ ≤ β) :
    (yNode G y β).restrict hδ = yNode G y δ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  funext τ
  show colorAbove G y (fun k => yRep G y (Ordinal.typein (· < ·)
        ((τ.trans (initialSegOfLe hδ).toOrderEmbedding) k)))
     = colorAbove G y (fun k => yRep G y (Ordinal.typein (· < ·) (τ k)))
  refine congrArg (colorAbove G y) (funext fun k => ?_)
  exact congrArg (yRep G y) (Ordinal.typein_apply (initialSegOfLe hδ) (τ k))

/-- The reps of `yNode G y β` are exactly `yRep G y (typein x)`. -/
theorem nodeRep_yNode (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    {β : Ordinal.{0}} [IsWellOrder β.ToType (· < ·)] (x : β.ToType) :
    nodeRep G (yNode G y β) x = yRep G y (Ordinal.typein (· < ·) x) := by
  classical
  have hlt : Ordinal.typein (· < ·) x < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x) (Ordinal.type_toType β)
  show nodeChosen G (Ordinal.typein (· < ·) x) ((yNode G y β).restrict (le_of_lt hlt))
     = yRep G y (Ordinal.typein (· < ·) x)
  rw [yRep_eq, yNode_restrict]

/-- Liveness criterion: if every earlier rep stays `< y`, then `y` is a successor of
`yNode G y β` (so the node is live and `y ∈ S`). -/
theorem yNode_mem_of (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    {β : Ordinal.{0}} (hbelow : ∀ δ : Ordinal.{0}, δ < β → yRep G y δ < y) :
    y ∈ nodeS G (yNode G y β) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  constructor
  · intro x
    rw [nodeRep_yNode]
    exact hbelow _ (lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x)
      (Ordinal.type_toType β))
  · intro τ
    have hfun : (fun k => nodeRep G (yNode G y β) (τ k))
        = fun k => yRep G y (Ordinal.typein (· < ·) (τ k)) :=
      funext fun k => nodeRep_yNode G y (τ k)
    rw [hfun]
    rfl

/-- As long as every rep below `γ₂` stays `< y`, the canonical reps strictly increase. -/
theorem yRep_strictMono (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam)
    {γ₁ γ₂ : Ordinal.{0}} (h12 : γ₁ < γ₂)
    (hlive : ∀ δ : Ordinal.{0}, δ < γ₂ → yRep G y δ < y) :
    yRep G y γ₁ < yRep G y γ₂ := by
  classical
  have : IsWellOrder γ₂.ToType (· < ·) := isWellOrder_lt
  have hlive2 : nodeLive G (yNode G y γ₂) := ⟨y, yNode_mem_of G y hlive⟩
  have hγ₁ : γ₁ < Ordinal.type (· < · : γ₂.ToType → γ₂.ToType → Prop) := by
    rw [Ordinal.type_toType]; exact h12
  have hlt := (nodeChosen_mem G (yNode G y γ₂) hlive2).1 (Ordinal.enum (· < ·) ⟨γ₁, hγ₁⟩)
  rw [nodeRep_yNode G y, Ordinal.typein_enum] at hlt
  rwa [← yRep_eq] at hlt

/-- **Stopping.** The canonical `y`-path stops: there is a *least* level `γ` where the
chosen rep reaches `y`, with all earlier reps strictly below `y` (pure
well-foundedness, as in `PairERGen`). -/
theorem exists_yRep_ge (G : (Fin (n + 2) ↪o Source lam) → C) (y : Source lam) :
    ∃ γ : Ordinal.{0}, y ≤ yRep G y γ ∧ ∀ δ : Ordinal.{0}, δ < γ → yRep G y δ < y := by
  classical
  have hexists : ∃ γ : Ordinal.{0}, y ≤ yRep G y γ := by
    by_contra hcon
    push Not at hcon
    have : IsWellOrder (Source lam) (· < ·) := isWellOrder_lt
    have hmono : StrictMono (yRep G y) := fun a b hab =>
      yRep_strictMono G y hab (fun δ _ => hcon δ)
    have hmono_g : StrictMono (fun γ => Ordinal.typein (· < ·) (yRep G y γ)) :=
      fun a b hab => (Ordinal.typein_lt_typein (· < ·)).mpr (hmono hab)
    have hself : ∀ a : Ordinal.{0}, a ≤ Ordinal.typein (· < ·) (yRep G y a) := by
      intro a
      induction a using WellFoundedLT.induction with
      | _ a ih =>
        by_contra hlt
        push Not at hlt
        exact absurd ((ih _ hlt).trans_lt (hmono_g hlt)) (lt_irrefl _)
    have hΩ := hself (Ordinal.type (· < · : Source lam → Source lam → Prop))
    exact absurd (hΩ.trans_lt (Ordinal.typein_lt_type (· < ·) _)) (lt_irrefl _)
  obtain ⟨γ₀, hγ₀⟩ := hexists
  refine ⟨Ordinal.lt_wf.min {γ | y ≤ yRep G y γ} ⟨γ₀, hγ₀⟩, ?_, ?_⟩
  · exact Ordinal.lt_wf.min_mem {γ | y ≤ yRep G y γ} ⟨γ₀, hγ₀⟩
  · intro δ hδ
    exact not_le.mp (fun ha => Ordinal.lt_wf.not_lt_min {γ | y ≤ yRep G y γ} ha hδ)

/-- **Coverage.** Every source element is the chosen representative of some node
(`y ∈ R(h)`), at the least level where the canonical `y`-path reaches `y`. -/
theorem exists_node_choosing_source (G : (Fin (n + 2) ↪o Source lam) → C)
    (y : Source lam) :
    ∃ (β : Ordinal.{0}) (h : NodeAt C n β), y ∈ nodeR G h := by
  classical
  obtain ⟨γ, hge, hbelow⟩ := exists_yRep_ge G y
  have hmem : y ∈ nodeS G (yNode G y γ) := yNode_mem_of G y hbelow
  have hle : yRep G y γ ≤ y := by
    rw [yRep_eq]; exact nodeChosen_le_of_mem G (yNode G y γ) hmem
  have heq : y = nodeChosen G γ (yNode G y γ) := by
    rw [← yRep_eq]; exact le_antisymm hge hle
  have hlive : nodeLive G (yNode G y γ) := ⟨y, hmem⟩
  refine ⟨γ, yNode G y γ, ?_⟩
  rw [nodeR, ite_eq_left hlive, Set.mem_singleton_iff]
  exact heq

end YPath

/-! ### End-homogeneity of live nodes (EHMR fact (8), tuple form) -/

section EndHomogeneity

variable {lam : Cardinal.{0}} {C : Type} {n : ℕ} [Nonempty C]

/-- The reps of a restriction agree with the parent's reps at the lifted positions. -/
theorem nodeRep_restrict (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) {δ : Ordinal.{0}} (hδ : δ ≤ β) (x : δ.ToType) :
    nodeRep G (h.restrict hδ) x =
      nodeRep G h ((initialSegOfLe hδ).toOrderEmbedding x) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  set lx := (initialSegOfLe hδ).toOrderEmbedding x with hlx_def
  have htx : Ordinal.typein (· < ·) lx = Ordinal.typein (· < ·) x := by
    rw [hlx_def]; exact Ordinal.typein_apply (initialSegOfLe hδ) x
  have hx_lt : Ordinal.typein (· < ·) x < δ :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x) (Ordinal.type_toType δ)
  have hlx_lt : Ordinal.typein (· < ·) lx < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) lx) (Ordinal.type_toType β)
  show nodeChosen G (Ordinal.typein (· < ·) x) ((h.restrict hδ).restrict (le_of_lt hx_lt))
     = nodeChosen G (Ordinal.typein (· < ·) lx) (h.restrict (le_of_lt hlx_lt))
  refine nodeChosen_congr G htx.symm ?_
  rw [NodeAt.restrict_trans h hδ (le_of_lt hx_lt)]
  exact NodeAt.restrict_heq h htx.symm ((le_of_lt hx_lt).trans hδ) (le_of_lt hlx_lt)

/-- A restriction of a live node is live (the same witness serves: the constraints of the
restriction are a subset of the parent's, transported along `nodeRep_restrict`). -/
theorem nodeLive_restrict (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    {h : NodeAt C n β} (hlive : nodeLive G h) {δ : Ordinal.{0}} (hδ : δ ≤ β) :
    nodeLive G (h.restrict hδ) := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have : IsWellOrder δ.ToType (· < ·) := isWellOrder_lt
  obtain ⟨y, hy1, hy2⟩ := hlive
  refine ⟨y, ?_, ?_⟩
  · intro x
    rw [nodeRep_restrict G h hδ x]
    exact hy1 _
  · intro τ
    have hfun : (fun k => nodeRep G (h.restrict hδ) (τ k))
        = fun k => nodeRep G h
            ((τ.trans (initialSegOfLe hδ).toOrderEmbedding) k) :=
      funext fun k => nodeRep_restrict G h hδ (τ k)
    rw [hfun]
    exact hy2 (τ.trans (initialSegOfLe hδ).toOrderEmbedding)

/-- Lift a point strictly below `x₂` into the initial segment of length `typein x₂`. -/
private lemma exists_seg_preimage {β : Ordinal.{0}} [IsWellOrder β.ToType (· < ·)]
    {x₁ x₂ : β.ToType} (hx : x₁ < x₂) (hx₂lt : Ordinal.typein (· < ·) x₂ < β) :
    ∃ z : (Ordinal.typein (· < ·) x₂).ToType,
      (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z = x₁ := by
  have : IsWellOrder (Ordinal.typein (· < · : β.ToType → β.ToType → Prop) x₂).ToType
      (· < ·) := isWellOrder_lt
  have hx₁ty : Ordinal.typein (· < ·) x₁ <
      Ordinal.type (· < · : (Ordinal.typein (· < ·) x₂).ToType →
        (Ordinal.typein (· < ·) x₂).ToType → Prop) := by
    rw [Ordinal.type_toType]
    exact (Ordinal.typein_lt_typein (· < ·)).mpr hx
  set z := Ordinal.enum (· < ·) ⟨Ordinal.typein (· < ·) x₁, hx₁ty⟩ with hz_def
  refine ⟨z, (Ordinal.typein_inj (· < ·)).mp ?_⟩
  have e1 : Ordinal.typein (· < ·)
        ((initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding z) =
      Ordinal.typein (· < ·) z :=
    Ordinal.typein_apply (initialSegOfLe (le_of_lt hx₂lt)) z
  have e2 : Ordinal.typein (· < ·) z = Ordinal.typein (· < ·) x₁ := by
    rw [hz_def]; exact Ordinal.typein_enum (· < ·) _
  rw [e1, e2]

/-- Lift a tuple strictly below `x₂` into the initial segment of length `typein x₂`. -/
private lemma exists_seg_tuple {β : Ordinal.{0}} [IsWellOrder β.ToType (· < ·)]
    (τ : Fin (n + 1) ↪o β.ToType) {x₂ : β.ToType} (hx : ∀ k, τ k < x₂)
    (hx₂lt : Ordinal.typein (· < ·) x₂ < β) :
    ∃ σ : Fin (n + 1) ↪o (Ordinal.typein (· < ·) x₂).ToType,
      ∀ k, (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding (σ k) = τ k := by
  choose z hz using fun k => exists_seg_preimage (hx k) hx₂lt
  have hmono : StrictMono z := by
    intro a b hab
    have hτ : τ a < τ b := τ.strictMono hab
    rw [← hz a, ← hz b] at hτ
    exact (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding.lt_iff_lt.mp hτ
  exact ⟨OrderEmbedding.ofStrictMono z hmono, hz⟩

/-- **End-homogeneity, strict monotonicity.** On a live node the chosen reps strictly
increase. -/
theorem nodeRep_strictMono (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    {h : NodeAt C n β} (hlive : nodeLive G h) {x₁ x₂ : β.ToType} (hx : x₁ < x₂) :
    nodeRep G h x₁ < nodeRep G h x₂ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have hx₂lt : Ordinal.typein (· < ·) x₂ < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x₂) (Ordinal.type_toType β)
  have h₂live : nodeLive G (h.restrict (le_of_lt hx₂lt)) :=
    nodeLive_restrict G hlive (le_of_lt hx₂lt)
  obtain ⟨z, hz⟩ := exists_seg_preimage hx hx₂lt
  have hlt := (nodeChosen_mem G (h.restrict (le_of_lt hx₂lt)) h₂live).1 z
  rw [nodeRep_restrict G h (le_of_lt hx₂lt) z, hz] at hlt
  exact hlt

/-- **End-homogeneity, EHMR fact (8) in tuple form.** On a live node, the recorded color
at the prefix tuple `τ` is the actual appended color of `{rep ∘ τ, rep x₂}` for any
position `x₂` strictly above all of `τ`. -/
theorem node_fact8 (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    {h : NodeAt C n β} (hlive : nodeLive G h) {τ : Fin (n + 1) ↪o β.ToType}
    {x₂ : β.ToType} (hx : ∀ k, τ k < x₂) :
    colorAbove G (nodeRep G h x₂) (fun k => nodeRep G h (τ k)) = h τ := by
  classical
  have : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  have hx₂lt : Ordinal.typein (· < ·) x₂ < β :=
    lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) x₂) (Ordinal.type_toType β)
  have h₂live : nodeLive G (h.restrict (le_of_lt hx₂lt)) :=
    nodeLive_restrict G hlive (le_of_lt hx₂lt)
  obtain ⟨σ, hσ⟩ := exists_seg_tuple τ hx hx₂lt
  have hcol := (nodeChosen_mem G (h.restrict (le_of_lt hx₂lt)) h₂live).2 σ
  have hreps : (fun k => nodeRep G (h.restrict (le_of_lt hx₂lt)) (σ k))
      = fun k => nodeRep G h (τ k) := by
    funext k
    rw [nodeRep_restrict G h (le_of_lt hx₂lt) (σ k), hσ k]
  have hcolval : (h.restrict (le_of_lt hx₂lt)) σ = h τ := by
    show h (σ.trans (initialSegOfLe (le_of_lt hx₂lt)).toOrderEmbedding) = h τ
    exact congrArg h (DFunLike.ext _ _ hσ)
  rw [hreps, hcolval] at hcol
  exact hcol

end EndHomogeneity

/-! ### Branch extraction from a high live node

The counting core: `succ (2 ^ lam)`-many live nodes (coverage) cannot all sit at levels
`< (succ lam).ord` (each such level has `≤ 2 ^ lam` tuple nodes and there are only
`succ lam` levels), so some live node has length `≥ (succ lam).ord`; reading it off along
the initial segment yields a `Branch`. -/

section BranchExtraction

variable {lam : Cardinal.{0}} {C : Type} {n : ℕ} [Nonempty C]

/-- **`Branch G`**: a strictly increasing `(succ lam).ord.ToType`-indexed family of reps
together with the recorded tuple colors — end-homogeneity holds along it: the appended
color of `{rep ∘ τ, rep q}` is `nodeFn τ` for every position tuple `τ` and every level `q`
strictly above all of `τ`. Produced by `tree_has_branch`. -/
structure Branch (G : (Fin (n + 2) ↪o Source lam) → C) where
  /-- The rep at each position of `(succ lam).ord.ToType`. -/
  rep : (Order.succ lam).ord.ToType → Source lam
  /-- The reps strictly increase. -/
  rep_strictMono : StrictMono rep
  /-- The recorded color at each prefix position tuple. -/
  nodeFn : (Fin (n + 1) ↪o (Order.succ lam).ord.ToType) → C
  /-- End-homogeneity along the branch (EHMR fact (8) read off the live node). -/
  coloring : ∀ (τ : Fin (n + 1) ↪o (Order.succ lam).ord.ToType)
      (q : (Order.succ lam).ord.ToType), (∀ k, τ k < q) →
    colorAbove G (rep q) (fun k => rep (τ k)) = nodeFn τ

/-- A live node of length `≥ (succ lam).ord` *is* a `Branch`: its reps (read off along
the initial-segment embedding) strictly increase (`nodeRep_strictMono`) and satisfy fact
(8) (`node_fact8`). -/
noncomputable def branchOfLive (G : (Fin (n + 2) ↪o Source lam) → C) {β : Ordinal.{0}}
    (h : NodeAt C n β) (hβ : (Order.succ lam).ord ≤ β) (hlive : nodeLive G h) :
    Branch G :=
  haveI : IsWellOrder β.ToType (· < ·) := isWellOrder_lt
  haveI : IsWellOrder (Order.succ lam).ord.ToType (· < ·) := isWellOrder_lt
  { rep := fun z => nodeRep G h ((initialSegOfLe hβ).toOrderEmbedding z)
    rep_strictMono := fun _ _ hab => nodeRep_strictMono G hlive
      ((initialSegOfLe hβ).toOrderEmbedding.strictMono hab)
    nodeFn := fun τ => h (τ.trans (initialSegOfLe hβ).toOrderEmbedding)
    coloring := fun τ q hq =>
      node_fact8 G hlive
        (τ := τ.trans (initialSegOfLe hβ).toOrderEmbedding)
        (x₂ := (initialSegOfLe hβ).toOrderEmbedding q)
        (fun k => (initialSegOfLe hβ).toOrderEmbedding.strictMono (hq k)) }

/-- **[THE COUNTING CORE]** Some live node has length `≥ (succ lam).ord`. Otherwise the
coverage map injects `Source lam` (size `succ (2 ^ lam)`) into the index
`Σ b : (succ lam).ord.ToType, {live nodes of length typein b}` of size
`≤ succ lam * 2 ^ lam = 2 ^ lam`, contradiction. -/
theorem exists_live_node_ge (hlam : Cardinal.aleph0 ≤ lam)
    (hC : Cardinal.mk C ≤ lam) (G : (Fin (n + 2) ↪o Source lam) → C) :
    ∃ (β : Ordinal.{0}) (h : NodeAt C n β),
      (Order.succ lam).ord ≤ β ∧ nodeLive G h := by
  classical
  by_contra hcon
  push Not at hcon
  have : IsWellOrder (Order.succ lam).ord.ToType (· < ·) := isWellOrder_lt
  have hlower : Order.succ ((2 : Cardinal.{0}) ^ lam) ≤
      Cardinal.mk (Σ b : (Order.succ lam).ord.ToType,
        { h : NodeAt C n (Ordinal.typein (· < ·) b) // nodeLive G h }) := by
    apply ehmr_partitionTree_card_lower (R := fun nd => nodeR G nd.2.1)
    · intro y
      obtain ⟨β_y, h_y, hy⟩ := exists_node_choosing_source G y
      have hlive_y : nodeLive G h_y := by
        by_contra hnl
        rw [nodeR, ite_eq_right hnl] at hy
        exact (Set.mem_empty_iff_false y).mp hy
      have hβ_lt : β_y < (Order.succ lam).ord := by
        by_contra hge
        exact hcon β_y h_y (not_lt.mp hge) hlive_y
      have hβ_ty : β_y < Ordinal.type (· < · : (Order.succ lam).ord.ToType →
          (Order.succ lam).ord.ToType → Prop) := by
        rw [Ordinal.type_toType]; exact hβ_lt
      set b_y := Ordinal.enum (· < ·) ⟨β_y, hβ_ty⟩ with hb_def
      have htb : Ordinal.typein (· < ·) b_y = β_y := by rw [hb_def, Ordinal.typein_enum]
      have key : ∃ (h' : NodeAt C n (Ordinal.typein (· < ·) b_y))
          (_ : nodeLive G h'), y ∈ nodeR G h' := by
        rw [htb]; exact ⟨h_y, hlive_y, hy⟩
      obtain ⟨h', hl', hy'⟩ := key
      exact ⟨⟨b_y, h', hl'⟩, hy'⟩
    · intro nd
      exact nodeR_subsingleton G nd.2.1
  have hupper : Cardinal.mk (Σ b : (Order.succ lam).ord.ToType,
      { h : NodeAt C n (Ordinal.typein (· < ·) b) // nodeLive G h }) ≤
      (2 : Cardinal.{0}) ^ lam := by
    rw [Cardinal.mk_sigma]
    calc Cardinal.sum (fun b => Cardinal.mk
            { h : NodeAt C n (Ordinal.typein (· < ·) b) // nodeLive G h })
        ≤ Cardinal.sum (fun _ : (Order.succ lam).ord.ToType => (2 : Cardinal.{0}) ^ lam) :=
          Cardinal.sum_le_sum _ _ (fun b => live_level_small hlam hC G
            (lt_of_lt_of_eq (Ordinal.typein_lt_type (· < ·) b) (Ordinal.type_toType _)))
      _ = Cardinal.mk (Order.succ lam).ord.ToType * (2 : Cardinal.{0}) ^ lam :=
          Cardinal.sum_const' _ _
      _ = Order.succ lam * (2 : Cardinal.{0}) ^ lam := by rw [Cardinal.mk_ord_toType]
      _ = (2 : Cardinal.{0}) ^ lam := succ_mul_two_power hlam
  exact absurd (hlower.trans hupper)
    (not_le.mpr (Order.lt_succ ((2 : Cardinal.{0}) ^ lam)))

/-- **Branch-length.** The canonical tuple partition tree for `G` has a branch of length
`(succ lam).ord`. -/
theorem tree_has_branch (hlam : Cardinal.aleph0 ≤ lam) (hC : Cardinal.mk C ≤ lam)
    (G : (Fin (n + 2) ↪o Source lam) → C) :
    Nonempty (Branch G) := by
  obtain ⟨β, h, hβ, hlive⟩ := exists_live_node_ge hlam hC G
  exact ⟨branchOfLive G h hβ hlive⟩

end BranchExtraction

/-! ### The endgame: end-homogeneity read directly off the branch -/

section Endgame

variable {lam : Cardinal.{0}} {C : Type} {n : ℕ}

/-- **[CONCRETE HEADLINE]** End-homogenization over `Source lam`: there is a
`(succ lam).ord`-indexed suborder on which the color of `s ⌢ x` depends only on the
prefix tuple `s` — both branch-coherence instances at the position tuple of `s` give the
recorded `nodeFn` value. -/
theorem exists_endHomogeneous (lam : Cardinal.{0}) (hlam : Cardinal.aleph0 ≤ lam)
    {C : Type} (hC : Cardinal.mk C ≤ lam) (n : ℕ)
    (G : (Fin (n + 2) ↪o Source lam) → C) :
    ∃ f : (Order.succ lam).ord.ToType ↪o Source lam,
      ∀ (s : Fin (n + 1) ↪o Source lam) (x y : Source lam)
        (_ : ∀ k, s k ∈ Set.range f) (_ : x ∈ Set.range f) (_ : y ∈ Set.range f)
        (hx : ∀ k, s k < x) (hy : ∀ k, s k < y),
        G (appendLastOE s x hx) = G (appendLastOE s y hy) := by
  have : Nonempty C := nonempty_color_tuple hlam G
  obtain ⟨B⟩ := tree_has_branch hlam hC G
  refine ⟨OrderEmbedding.ofStrictMono B.rep B.rep_strictMono, ?_⟩
  intro s x y hs hx_mem hy_mem hx hy
  choose p hp using hs
  obtain ⟨q, hq⟩ := hx_mem
  obtain ⟨q', hq'⟩ := hy_mem
  have hq₀ : B.rep q = x := hq
  have hq'₀ : B.rep q' = y := hq'
  have hpmono : StrictMono p := by
    intro a b hab
    have : B.rep (p a) < B.rep (p b) := by
      rw [show B.rep (p a) = s a from hp a, show B.rep (p b) = s b from hp b]
      exact s.strictMono hab
    exact B.rep_strictMono.lt_iff_lt.mp this
  have hτq : ∀ k, (OrderEmbedding.ofStrictMono p hpmono) k < q := by
    intro k
    have : B.rep (p k) < B.rep q := by
      rw [show B.rep (p k) = s k from hp k, hq₀]
      exact hx k
    exact B.rep_strictMono.lt_iff_lt.mp this
  have hτq' : ∀ k, (OrderEmbedding.ofStrictMono p hpmono) k < q' := by
    intro k
    have : B.rep (p k) < B.rep q' := by
      rw [show B.rep (p k) = s k from hp k, hq'₀]
      exact hy k
    exact B.rep_strictMono.lt_iff_lt.mp this
  have h1 := B.coloring (OrderEmbedding.ofStrictMono p hpmono) q hτq
  have h2 := B.coloring (OrderEmbedding.ofStrictMono p hpmono) q' hτq'
  have hfun : (fun k => B.rep ((OrderEmbedding.ofStrictMono p hpmono) k)) = ⇑s :=
    funext fun k => hp k
  rw [hfun, hq₀] at h1
  rw [hfun, hq'₀] at h2
  calc G (appendLastOE s x hx) = colorAbove G x ⇑s := (colorAbove_eq G s hx).symm
    _ = B.nodeFn (OrderEmbedding.ofStrictMono p hpmono) := h1
    _ = colorAbove G y ⇑s := h2.symm
    _ = G (appendLastOE s y hy) := colorAbove_eq G s hy

/-- **[HEADLINE — end-homogeneous Erdős–Rado, abstract source]** For infinite `lam`, a
color type `C` with `#C ≤ lam`, and any well-ordered source `I` of cardinality
`≥ succ (2 ^ lam)`: every `(n+2)`-tuple coloring admits a `(succ lam).ord`-indexed
suborder on which the color of `s ⌢ x` is independent of the final point `x` above the
prefix tuple `s`. -/
theorem exists_endHomogeneous_of_large
    (lam : Cardinal.{0}) (hlam : Cardinal.aleph0 ≤ lam)
    {C : Type} (hC : Cardinal.mk C ≤ lam) (n : ℕ)
    {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : Order.succ ((2 : Cardinal.{0}) ^ lam) ≤ Cardinal.mk I)
    (G : (Fin (n + 2) ↪o I) → C) :
    ∃ f : (Order.succ lam).ord.ToType ↪o I,
      ∀ (s : Fin (n + 1) ↪o I) (x y : I)
        (_ : ∀ k, s k ∈ Set.range f) (_ : x ∈ Set.range f) (_ : y ∈ Set.range f)
        (hx : ∀ k, s k < x) (hy : ∀ k, s k < y),
        G (appendLastOE s x hx) = G (appendLastOE s y hy) := by
  obtain ⟨e⟩ : Nonempty (Source lam ↪o I) := exists_ordToType_embedding_of_card_ge hI
  obtain ⟨f', hf'⟩ := exists_endHomogeneous lam hlam hC n (fun t => G (t.trans e))
  refine ⟨f'.trans e, ?_⟩
  intro s x y hs hx_mem hy_mem hx hy
  choose p hp using hs
  obtain ⟨q, hq⟩ := hx_mem
  obtain ⟨q', hq'⟩ := hy_mem
  have hpmono : StrictMono p := by
    intro a b hab
    have : (f'.trans e) (p a) < (f'.trans e) (p b) := by
      rw [hp a, hp b]; exact s.strictMono hab
    exact (OrderEmbedding.lt_iff_lt (f'.trans e)).mp this
  set s' : Fin (n + 1) ↪o Source lam := (OrderEmbedding.ofStrictMono p hpmono).trans f'
    with hs'_def
  have hs'e : ∀ k, e (s' k) = s k := fun k => hp k
  have hx' : ∀ k, s' k < f' q := by
    intro k
    have : e (s' k) < e (f' q) := by rw [hs'e k]; exact hq ▸ hx k
    exact e.lt_iff_lt.mp this
  have hy' : ∀ k, s' k < f' q' := by
    intro k
    have : e (s' k) < e (f' q') := by rw [hs'e k]; exact hq' ▸ hy k
    exact e.lt_iff_lt.mp this
  have key := hf' s' (f' q) (f' q') (fun k => ⟨p k, rfl⟩) ⟨q, rfl⟩ ⟨q', rfl⟩ hx' hy'
  have e1 : (fun t : Fin (n + 2) ↪o Source lam => G (t.trans e))
        (appendLastOE s' (f' q) hx') = G (appendLastOE s x hx) := by
    show G ((appendLastOE s' (f' q) hx').trans e) = G (appendLastOE s x hx)
    rw [appendLastOE_trans]
    exact congrArg G (appendLastOE_congr (fun k => hs'e k) hq _ _)
  have e2 : (fun t : Fin (n + 2) ↪o Source lam => G (t.trans e))
        (appendLastOE s' (f' q') hy') = G (appendLastOE s y hy) := by
    show G ((appendLastOE s' (f' q') hy').trans e) = G (appendLastOE s y hy)
    rw [appendLastOE_trans]
    exact congrArg G (appendLastOE_congr (fun k => hs'e k) hq' _ _)
  calc G (appendLastOE s x hx)
      = (fun t : Fin (n + 2) ↪o Source lam => G (t.trans e)) (appendLastOE s' (f' q) hx') :=
        e1.symm
    _ = (fun t : Fin (n + 2) ↪o Source lam => G (t.trans e)) (appendLastOE s' (f' q') hy') := key
    _ = G (appendLastOE s y hy) := e2

end Endgame

/-! ### Regression: the pair theorem's exact conclusion from the `n = 0` engine -/

section Regression

/-- The output order `(succ κ).ord.ToType` has no maximum for infinite `κ` (local copy of
the scaffold's no-max lemma, avoiding an import of the induction scaffold). -/
private theorem exists_gt_ordToType {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ)
    (x : (Order.succ κ).ord.ToType) : ∃ y : (Order.succ κ).ord.ToType, x < y := by
  set d : Set.Iio (Order.succ κ).ord := Ordinal.ToType.mk.symm x
  have hδ : d.1 < (Order.succ κ).ord := d.2
  have hsucc : Order.succ d.1 < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ
  refine ⟨Ordinal.ToType.mk ⟨Order.succ d.1, hsucc⟩, ?_⟩
  have hx : x = Ordinal.ToType.mk d := (Ordinal.ToType.mk.apply_symm_apply x).symm
  rw [hx]
  exact Ordinal.ToType.mk.lt_iff_lt.mpr
    (show d < ⟨Order.succ d.1, hsucc⟩ from Order.lt_succ d.1)

/-- **[REGRESSION]** The exact conclusion of `PairERGen.pairErdosRado_general_of_large`,
re-derived from `exists_endHomogeneous_of_large` at `n = 0` plus the point pigeonhole:
end-homogenize the pair coloring, pigeonhole the induced point color
`p ↦ cR {f₀ p, f₀ (canonical point above p)}` (well-defined up to the choice of
above-point by end-homogeneity), and re-well-order the large monochromatic fiber. -/
theorem pairER_from_endHomogeneous (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ)
    {C : Type} (hC : Cardinal.mk C ≤ κ)
    {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ Cardinal.mk I)
    (cR : (Fin 2 ↪o I) → C) :
    ∃ (f : (Order.succ κ).ord.ToType ↪o I) (b : C),
      ∀ {x y : (Order.succ κ).ord.ToType} (hxy : x < y),
        cR (pairEmbed (f.strictMono hxy)) = b := by
  obtain ⟨f₀, hf₀⟩ := exists_endHomogeneous_of_large κ hκ hC 0 hI cR
  choose nxt hnxt using exists_gt_ordToType hκ
  have hcard : Order.succ κ ≤ Cardinal.mk (Order.succ κ).ord.ToType := by
    rw [Cardinal.mk_ord_toType]
  obtain ⟨b, hb⟩ := exists_large_fiber_of_small_codomain hκ hcard hC
    (fun z => cR (pairEmbed (f₀.strictMono (hnxt z))))
  obtain ⟨iso⟩ := ordIso_ordToType_of_card_ge hb
  have hg : StrictMono (fun z : (Order.succ κ).ord.ToType => f₀ (iso.symm z).val) := by
    intro a b' hab
    exact f₀.strictMono (iso.symm.lt_iff_lt.mpr hab)
  refine ⟨OrderEmbedding.ofStrictMono _ hg, b, ?_⟩
  intro x y hxy
  have hpxy : (iso.symm x).val < (iso.symm y).val := iso.symm.lt_iff_lt.mpr hxy
  -- End-homogeneity at the one-point prefix `f₀ (iso.symm x).val`: swap the canonical
  -- above-point `f₀ (nxt _)` for `f₀ (iso.symm y).val`.
  have hkey := hf₀ (oneTupleOE (f₀ (iso.symm x).val))
      (f₀ (nxt (iso.symm x).val)) (f₀ (iso.symm y).val)
      (fun _ => ⟨(iso.symm x).val, rfl⟩) ⟨nxt (iso.symm x).val, rfl⟩ ⟨(iso.symm y).val, rfl⟩
      (fun _ => f₀.strictMono (hnxt (iso.symm x).val)) (fun _ => f₀.strictMono hpxy)
  rw [appendLastOE_oneTupleOE (f₀.strictMono (hnxt (iso.symm x).val))
        (fun _ => f₀.strictMono (hnxt (iso.symm x).val)),
      appendLastOE_oneTupleOE (f₀.strictMono hpxy) (fun _ => f₀.strictMono hpxy)] at hkey
  have hb_x : cR (pairEmbed (f₀.strictMono (hnxt (iso.symm x).val))) = b := (iso.symm x).2
  calc cR (pairEmbed ((OrderEmbedding.ofStrictMono _ hg).strictMono hxy))
      = cR (pairEmbed (f₀.strictMono hpxy)) := rfl
    _ = cR (pairEmbed (f₀.strictMono (hnxt (iso.symm x).val))) := hkey.symm
    _ = b := hb_x

end Regression

end FirstOrder.Combinatorics.EndHomogER

end

end _Consolidated_004

-- Source: InfinitaryLogic.Combinatorics.FiniteArityErdosRadoInduction
section _Consolidated_005

/-!
# Finite-arity Erdős–Rado: the induction scaffold

The finite-arity induction toward the bounded finite-arity Erdős–Rado theorem:
the cardinal ladder `finiteERBound` (with its arithmetic validated against the beth scale),
the validated API (`FiniteArityHomogeneousUpTo`, `FiniteArityErdosRadoBounded`), the easy
arities `0`, `1`, `2` (`finiteArityHomogeneousUpTo_zero`/`_one`/`_two`), the last consuming the
proven generalized pair theorem `pairErdosRado_general_of_large`, the hard `n → n+1` induction
step `finiteArityHomogeneousUpTo_step` (end-homogenization via
`exists_endHomogeneous_of_large` + the induced top-arity color fed to the IH), and the
assembled bounded theorem `finiteArityErdosRadoBounded` with its `ℶ₁` instance.

The previously envisaged continuation
`FiniteArityErdosRadoBounded ℶ₁ → FiniteArityErdosRadoOmega1 ℶ₁ → morley_hanf` is DEAD at the
first arrow (statement audit 2026-07-07): the all-arity `FiniteArityErdosRadoOmega1` is
refutable in ZFC — it is the Erdős-cardinal partition relation `ℶ_ω₁ → (ω₁)^{<ω}`, whose
order-type-`ω` weakening already requires the inaccessible `κ(ω) ≤ ℶ_ω₁` (see the fences on
`FiniteArityErdosRadoOmega1` and `PureColoringHypothesis`). The obstruction the earlier
docstring flagged (per-`N` outputs cannot be iterated; an `ω`-schedule of passes needs an
infinite descending sequence of ladder levels) is that refutation's shadow. The bounded
theorem here is instead the per-stage approximation supply of the classical Morley/Hanf
template route (Marker §5.2): instantiating the color/output parameter at `κ := ℶ_α` gives
`ℶ_α⁺`-sized homogeneous-up-to-`N` suborders for the consistency-property certification, with
the indiscernible sequence materializing in the constructed model, not in the source.

## The ladder

Level `N` of `finiteERBound κ` is enough source to homogenize all arities `≤ N` with output
`κ⁺`. The recursion `level (n+2) = succ (2 ^ level (n+1))` is sized so that generalized pair
ER at color bound `finiteERBound κ (n+1)`, applied to a source of size `finiteERBound κ (n+2)`,
outputs a suborder of size `succ (finiteERBound κ (n+1))` — ample source for stage `n+1`.
At `κ = ℶ₁` every level sits below `ℶ_{ω₁}` (`finiteERBound_le_beth_omega1`): each ladder step
`succ ∘ (2 ^ ·)` is absorbed by two beth steps (`finiteERBound_beth_one_le`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open FirstOrder.Combinatorics.PairERGen
open FirstOrder.Combinatorics.EndHomogER

/-! ## The cardinal ladder -/

/-- Source-size ladder; level `N` is enough source to homogenize all arities `≤ N` with
output `κ⁺`. Level `0`/`1` = `κ⁺` (nothing to do / point pigeonhole);
level `n+2` = `succ (2 ^ level (n+1))`, sized so that generalized pair ER **at color bound
`finiteERBound κ (n+1)`** applied to a source of size `finiteERBound κ (n+2)` outputs a
suborder of size `succ (finiteERBound κ (n+1))`, ample source for stage `n+1`. -/
noncomputable def finiteERBound (κ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => Order.succ κ
  | 1 => Order.succ κ
  | (n + 2) => Order.succ ((2 : Cardinal.{0}) ^ finiteERBound κ (n + 1))

/-! ## Ladder lemmas -/

section LadderLemmas

/-- Ladder level `0` is `κ⁺`. -/
theorem finiteERBound_zero (κ : Cardinal.{0}) : finiteERBound κ 0 = Order.succ κ := rfl

/-- Ladder level `1` is `κ⁺`. -/
theorem finiteERBound_one (κ : Cardinal.{0}) : finiteERBound κ 1 = Order.succ κ := rfl

/-- The ladder recursion, as an equality: level `n+2` is exactly the generalized-pair-ER
source bound for color bound `finiteERBound κ (n+1)`. -/
theorem finiteERBound_succ_succ (κ : Cardinal.{0}) (n : ℕ) :
    finiteERBound κ (n + 2) = Order.succ ((2 : Cardinal.{0}) ^ finiteERBound κ (n + 1)) := rfl

/-- Every ladder level dominates `κ⁺`. -/
theorem succ_le_finiteERBound (κ : Cardinal.{0}) : ∀ n : ℕ, Order.succ κ ≤ finiteERBound κ n
  | 0 => le_rfl
  | 1 => le_rfl
  | (n + 2) => by
    rw [finiteERBound_succ_succ]
    have hκ : κ ≤ (2 : Cardinal.{0}) ^ finiteERBound κ (n + 1) :=
      ((Order.le_succ κ).trans (succ_le_finiteERBound κ (n + 1))).trans (Cardinal.cantor _).le
    exact Order.succ_le_succ hκ

/-- The ladder is monotone in the arity. -/
theorem finiteERBound_mono (κ : Cardinal.{0}) : Monotone (finiteERBound κ) := by
  apply monotone_nat_of_le_succ
  intro n
  match n with
  | 0 => exact le_rfl
  | (m + 1) =>
    show finiteERBound κ (m + 1) ≤ finiteERBound κ (m + 2)
    rw [finiteERBound_succ_succ]
    exact (Cardinal.cantor _).le.trans (Order.le_succ _)

/-- Every ladder level of index `≥ 2` dominates the generalized pair-ER source bound
`succ (2 ^ κ)` — this is what lets the arity-2 theorem consume any level `≥ 2`. -/
theorem pair_source_le_finiteERBound (κ : Cardinal.{0}) (n : ℕ) :
    Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ finiteERBound κ (n + 2) := by
  rw [finiteERBound_succ_succ]
  have hκ : κ ≤ finiteERBound κ (n + 1) :=
    (Order.le_succ κ).trans (succ_le_finiteERBound κ (n + 1))
  exact Order.succ_le_succ (Cardinal.power_le_power_left two_ne_zero hκ)

/-- `ℵ₀ ≤ ℶ₁` — the infinite-cardinal hypothesis for the ladder at the Morley–Hanf color
bound. -/
theorem aleph0_le_beth_one : Cardinal.aleph0 ≤ Cardinal.beth 1 := Cardinal.aleph0_le_beth 1

/-- `ℶ_{o+1} = 2 ^ ℶ_o`, with the successor index written additively. -/
private lemma beth_add_one (o : Ordinal.{0}) :
    Cardinal.beth (o + 1) = 2 ^ Cardinal.beth o := by
  rw [Cardinal.beth_add_one]

/-- `(ℶ_o)⁺ ≤ ℶ_{o+1}`: one beth step absorbs a cardinal successor (Cantor). -/
private lemma succ_beth_le (o : Ordinal.{0}) :
    Order.succ (Cardinal.beth o) ≤ Cardinal.beth (o + 1) := by
  rw [beth_add_one]
  exact succ_le_two_power _

/-- At `κ = ℶ₁`, ladder level `n` is bounded by `ℶ_{2n+2}`: each ladder step
`succ ∘ (2 ^ ·)` costs strictly more than one beth step (the inner `succ`), but two beth
steps absorb it. -/
theorem finiteERBound_beth_one_le :
    ∀ n : ℕ, finiteERBound (Cardinal.beth 1) n ≤ Cardinal.beth ((2 * n + 2 : ℕ) : Ordinal)
  | 0 => by
    have h : ((2 * 0 + 2 : ℕ) : Ordinal.{0}) = (1 : Ordinal) + 1 := by
      rw [show (2 * 0 + 2 : ℕ) = 2 from rfl, Nat.cast_ofNat, one_add_one_eq_two]
    rw [finiteERBound_zero, h]
    exact succ_beth_le 1
  | 1 => by
    have h0 : finiteERBound (Cardinal.beth 1) 0 ≤ Cardinal.beth ((2 * 0 + 2 : ℕ) : Ordinal) :=
      finiteERBound_beth_one_le 0
    have hle : ((2 * 0 + 2 : ℕ) : Ordinal.{0}) ≤ ((2 * 1 + 2 : ℕ) : Ordinal.{0}) :=
      Nat.mono_cast (by omega)
    exact h0.trans (Cardinal.beth_le_beth.mpr hle)
  | (n + 2) => by
    have ih : finiteERBound (Cardinal.beth 1) (n + 1)
        ≤ Cardinal.beth ((2 * (n + 1) + 2 : ℕ) : Ordinal) := finiteERBound_beth_one_le (n + 1)
    calc finiteERBound (Cardinal.beth 1) (n + 2)
        = Order.succ (2 ^ finiteERBound (Cardinal.beth 1) (n + 1)) :=
          finiteERBound_succ_succ _ n
      _ ≤ Order.succ (2 ^ Cardinal.beth ((2 * (n + 1) + 2 : ℕ) : Ordinal)) :=
          Order.succ_le_succ (Cardinal.power_le_power_left two_ne_zero ih)
      _ = Order.succ (Cardinal.beth (((2 * (n + 1) + 2 : ℕ) : Ordinal) + 1)) := by
          rw [beth_add_one]
      _ ≤ Cardinal.beth ((((2 * (n + 1) + 2 : ℕ) : Ordinal) + 1) + 1) := succ_beth_le _
      _ = Cardinal.beth ((2 * (n + 2) + 2 : ℕ) : Ordinal) := by
          -- `↑(2*(n+1)+2) + 1 + 1` and `↑(2*(n+2)+2)` are definitionally equal ordinals.
          congr 1

/-- At `κ = ℶ₁`, every ladder level is strictly below `ℶ_{ω₁}` — the source size the
Morley–Hanf chain supplies dominates every finite stage. -/
theorem finiteERBound_lt_beth_omega1 (n : ℕ) :
    finiteERBound (Cardinal.beth 1) n < Cardinal.beth (Ordinal.omega 1) :=
  (finiteERBound_beth_one_le n).trans_lt (Cardinal.beth_lt_beth.mpr
    ((Ordinal.natCast_lt_omega0 _).trans Ordinal.omega0_lt_omega_one))

/-- At `κ = ℶ₁`, every ladder level is at most `ℶ_{ω₁}` (the form consumed when feeding a
`ℶ_{ω₁}`-sized source into a finite ladder stage). -/
theorem finiteERBound_le_beth_omega1 (n : ℕ) :
    finiteERBound (Cardinal.beth 1) n ≤ Cardinal.beth (Ordinal.omega 1) :=
  (finiteERBound_lt_beth_omega1 n).le

/-- **The general beth-scheduled ladder bound**: at `κ = ℶ_α`, ladder level `N` is bounded by
`ℶ_{α + 2N + 2}` — each ladder step `succ ∘ (2 ^ ·)` is absorbed by two beth steps, uniformly
in the base index `α` (the `α = 1` bound above is the sharper special case; this one is loose
on purpose — the goal is a reusable scheduled estimate, not sharpness). This is the arithmetic
behind the Marker-style consistency-property schedule: per-arity Erdős–Rado approximations at
every base `ℶ_α`, `α < ω₁`, all fed from a `ℶ_{ω₁}`-sized source. -/
theorem finiteERBound_beth_le (α : Ordinal.{0}) :
    ∀ N : ℕ, finiteERBound (Cardinal.beth α) N ≤ Cardinal.beth (α + ((2 * N + 2 : ℕ) : Ordinal))
  | 0 => by
    rw [finiteERBound_zero]
    have h1 : (1 : Ordinal.{0}) ≤ ((2 * 0 + 2 : ℕ) : Ordinal) := by simp only [mul_zero, zero_add,
        Nat.cast_ofNat, Nat.one_le_ofNat]
    exact (succ_beth_le α).trans (Cardinal.beth_le_beth.mpr (add_le_add le_rfl h1))
  | 1 => by
    have h0 : finiteERBound (Cardinal.beth α) 0
        ≤ Cardinal.beth (α + ((2 * 0 + 2 : ℕ) : Ordinal)) := finiteERBound_beth_le α 0
    have hle : ((2 * 0 + 2 : ℕ) : Ordinal.{0}) ≤ ((2 * 1 + 2 : ℕ) : Ordinal) :=
      Nat.mono_cast (by omega)
    exact h0.trans (Cardinal.beth_le_beth.mpr (add_le_add le_rfl hle))
  | (n + 2) => by
    have ih : finiteERBound (Cardinal.beth α) (n + 1)
        ≤ Cardinal.beth (α + ((2 * (n + 1) + 2 : ℕ) : Ordinal)) := finiteERBound_beth_le α (n + 1)
    calc finiteERBound (Cardinal.beth α) (n + 2)
        = Order.succ (2 ^ finiteERBound (Cardinal.beth α) (n + 1)) :=
          finiteERBound_succ_succ _ n
      _ ≤ Order.succ (2 ^ Cardinal.beth (α + ((2 * (n + 1) + 2 : ℕ) : Ordinal))) :=
          Order.succ_le_succ (Cardinal.power_le_power_left two_ne_zero ih)
      _ = Order.succ (Cardinal.beth ((α + ((2 * (n + 1) + 2 : ℕ) : Ordinal)) + 1)) := by
          rw [beth_add_one]
      _ ≤ Cardinal.beth ((α + ((2 * (n + 1) + 2 : ℕ) : Ordinal)) + 1 + 1) := succ_beth_le _
      _ = Cardinal.beth (α + ((2 * (n + 2) + 2 : ℕ) : Ordinal)) := by
          have h : ((2 * (n + 2) + 2 : ℕ) : Ordinal.{0})
              = ((2 * (n + 1) + 2 : ℕ) : Ordinal) + 1 + 1 := by
            rw [show (2 * (n + 2) + 2 : ℕ) = (2 * (n + 1) + 2) + 1 + 1 from by omega,
              Nat.cast_add, Nat.cast_add, Nat.cast_one]
          rw [h, ← add_assoc, ← add_assoc]

end LadderLemmas

/-! ## The API -/

/-- Homogeneity up to arity `N`: the exact statement the finite-arity induction will prove.
Any well-ordered source of size `≥ finiteERBound κ N` and any `ℕ`-indexed family of colorings
with color types of size `≤ κ` admit a single `κ⁺`-suborder homogeneous for **all** arities
`≤ N` simultaneously. The family is `ℕ`-indexed from the start, per the design note that the
all-arity theorem must recurse internally over arity, not iterate over the external
sequence. -/
def FiniteArityHomogeneousUpTo (κ : Cardinal.{0}) (N : ℕ) : Prop :=
  ∀ (I : Type) [LinearOrder I] [WellFoundedLT I],
    Cardinal.mk I ≥ finiteERBound κ N →
    ∀ (C : ℕ → Type) (_ : ∀ n, Cardinal.mk (C n) ≤ κ) (c : ∀ n, (Fin n ↪o I) → C n),
    ∃ e : (Order.succ κ).ord.ToType ↪o I,
      ∀ n, n ≤ N → ∀ t t' : Fin n ↪o I,
        (∀ k, t k ∈ Set.range e) → (∀ k, t' k ∈ Set.range e) →
        c n t = c n t'

/-- The bounded finite-arity residual: homogeneity up to every finite arity, each stage fed
by its own ladder level. This is the target of the finite-arity induction; the arrow
`FiniteArityErdosRadoBounded ℶ₁ → FiniteArityErdosRadoOmega1 ℶ₁` (one `ω₁`-suborder for all
arities at once from a `ℶ_{ω₁}`-sized source) is a separate, careful step — the per-`N`
outputs cannot be iterated. -/
def FiniteArityErdosRadoBounded (κ : Cardinal.{0}) : Prop :=
  ∀ N : ℕ, FiniteArityHomogeneousUpTo κ N

/-! ## Small utilities: arity-0/1/2 order embeddings and no-max output -/

section Utilities

variable {I : Type*} [LinearOrder I]

instance : Subsingleton (Fin 0 ↪o I) :=
  ⟨fun t t' => DFunLike.ext t t' fun k => k.elim0⟩

/-- The one-point order embedding `Fin 1 ↪o I` at `x` (strict monotonicity is vacuous on the
subsingleton `Fin 1`). -/
def singletonOE (x : I) : Fin 1 ↪o I :=
  OrderEmbedding.ofStrictMono (fun _ => x) fun a b hab =>
    absurd (Subsingleton.elim a b) (ne_of_lt hab)

/-- Every `Fin 1 ↪o I` is the one-point embedding at its value. -/
theorem orderEmbedding_fin_one_eq (t : Fin 1 ↪o I) : t = singletonOE (t 0) := by
  refine DFunLike.ext t _ fun k => ?_
  rw [Fin.eq_zero k]
  rfl

/-- Every `Fin 2 ↪o I` with prescribed endpoint values is the corresponding `pairEmbed`
(stated flexibly so the `<`-proof can be supplied through the endpoints of any suborder). -/
theorem orderEmbedding_fin_two_eq_pairEmbed (t : Fin 2 ↪o I) {u v : I} (h : u < v)
    (h0 : t 0 = u) (h1 : t 1 = v) : t = pairEmbed h := by
  refine DFunLike.ext t _ fun k => ?_
  match k with
  | ⟨0, _⟩ => exact h0
  | ⟨1, _⟩ => exact h1

/-- The output order `(succ κ).ord.ToType` has no maximum for infinite `κ`: `(succ κ).ord`
is closed under ordinal successor (`succ_lt_ord_of_lt`), so every element has a strict
upper bound. Supplies the second pair element the arity-1 endgame of the arity-2 theorem
needs. -/
theorem exists_gt_succOrdToType {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ)
    (x : (Order.succ κ).ord.ToType) : ∃ y : (Order.succ κ).ord.ToType, x < y := by
  set d : Set.Iio (Order.succ κ).ord := Ordinal.ToType.mk.symm x
  have hδ : d.1 < (Order.succ κ).ord := d.2
  have hsucc : Order.succ d.1 < (Order.succ κ).ord := succ_lt_ord_of_lt hκ hδ
  refine ⟨Ordinal.ToType.mk ⟨Order.succ d.1, hsucc⟩, ?_⟩
  have hx : x = Ordinal.ToType.mk d := (Ordinal.ToType.mk.apply_symm_apply x).symm
  rw [hx]
  exact Ordinal.ToType.mk.lt_iff_lt.mpr
    (show d < ⟨Order.succ d.1, hsucc⟩ from Order.lt_succ d.1)

end Utilities

/-! ## Tuple factoring and decomposition -/

section Factoring

/-- Factor a finite tuple through an order embedding: a tuple whose values lie in the range
of `f : J ↪o I` is the `f`-image of a (unique) tuple in `J`. The order structure transports
back through `f.lt_iff_lt`, so the preimage tuple is again an order embedding. -/
theorem exists_orderEmbedding_factor {J I : Type*} [LinearOrder J] [LinearOrder I]
    {m : ℕ} (f : J ↪o I) (t : Fin m ↪o I) (ht : ∀ k, t k ∈ Set.range f) :
    ∃ s : Fin m ↪o J, s.trans f = t := by
  choose g hg using ht
  have hmono : StrictMono g := fun a b hab =>
    f.lt_iff_lt.mp (by rw [hg a, hg b]; exact t.strictMono hab)
  exact ⟨OrderEmbedding.ofStrictMono g hmono, DFunLike.ext _ _ hg⟩

/-- Every `(n+2)`-tuple is its `castSucc`-prefix extended by its last point — the
decomposition through which end-homogeneity reaches an arbitrary top-arity tuple. -/
theorem eq_appendLastOE {I : Type*} [LinearOrder I] {n : ℕ} (t : Fin (n + 2) ↪o I) :
    t = appendLastOE (Fin.castSuccOrderEmb.trans t) (t (Fin.last (n + 1)))
      (fun k => t.strictMono (Fin.castSucc_lt_last k)) := by
  refine DFunLike.ext _ _ fun k => ?_
  refine Fin.lastCases ?_ (fun j => ?_) k
  · rw [appendLastOE_last (Fin.castSuccOrderEmb.trans t) (t (Fin.last (n + 1)))
      (fun k => t.strictMono (Fin.castSucc_lt_last k))]
  · rw [appendLastOE_castSucc (Fin.castSuccOrderEmb.trans t) (t (Fin.last (n + 1)))
      (fun k => t.strictMono (Fin.castSucc_lt_last k))]
    rfl

end Factoring

/-! ## The easy arities: `0`, `1`, `2` -/

/-- **Arity `≤ 0`.** Homogeneity up to arity `0` from a `κ⁺`-sized source: there is nothing
to homogenize (`Fin 0 ↪o I` is a subsingleton), so any `κ⁺`-suborder works. -/
theorem finiteArityHomogeneousUpTo_zero (κ : Cardinal.{0}) (_hκ : Cardinal.aleph0 ≤ κ) :
    FiniteArityHomogeneousUpTo κ 0 := by
  intro I _ _ hI C hC c
  have hI' : Order.succ κ ≤ Cardinal.mk I := hI
  obtain ⟨e⟩ := exists_ordToType_embedding_of_card_ge hI'
  refine ⟨e, ?_⟩
  intro n hn t t' ht ht'
  match n, hn with
  | 0, _ => exact congrArg (c 0) (Subsingleton.elim t t')
  | (m + 1), h => exact absurd h (by omega)

/-- **Arity `≤ 1`.** Homogeneity up to arity `1` from a `κ⁺`-sized source: point pigeonhole
(`exists_large_fiber_of_small_codomain`) on the point coloring `x ↦ c 1 (singletonOE x)`
yields a `κ⁺`-sized monochromatic fiber, which re-well-orders into a `κ⁺`-suborder. -/
theorem finiteArityHomogeneousUpTo_one (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) :
    FiniteArityHomogeneousUpTo κ 1 := by
  intro I _ _ hI C hC c
  have hI' : Order.succ κ ≤ Cardinal.mk I := hI
  obtain ⟨b, hb⟩ := exists_large_fiber_of_small_codomain hκ hI' (hC 1)
    (fun x => c 1 (singletonOE x))
  obtain ⟨e₀⟩ := exists_ordToType_embedding_of_card_ge hb
  refine ⟨e₀.trans (OrderEmbedding.subtype _), ?_⟩
  have key : ∀ t : Fin 1 ↪o I,
      (∀ k, t k ∈ Set.range (e₀.trans (OrderEmbedding.subtype _))) → c 1 t = b := by
    intro t ht
    obtain ⟨m, hm⟩ := ht 0
    have hmem : c 1 (singletonOE (t 0)) = b := by
      rw [← hm]
      exact (e₀ m).2
    rw [orderEmbedding_fin_one_eq t]
    exact hmem
  intro n hn t t' ht ht'
  match n, hn with
  | 0, _ => exact congrArg (c 0) (Subsingleton.elim t t')
  | 1, _ => rw [key t ht, key t' ht']
  | (m + 2), h => exact absurd h (by omega)

/-- **Arity `≤ 2`.** Homogeneity up to arity `2` from a `finiteERBound κ 2`-sized source:
pack the pair color and the induced point color into `C 2 × C 1` (still of size `≤ κ`),
apply the generalized pair theorem `pairErdosRado_general_of_large`, and read the two
components back off the homogeneous suborder — arity `1` via the no-max lemma
(`exists_gt_succOrdToType` supplies a second pair element above any given point). -/
theorem finiteArityHomogeneousUpTo_two (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) :
    FiniteArityHomogeneousUpTo κ 2 := by
  intro I _ _ hI C hC c
  have hD : Cardinal.mk (C 2 × C 1) ≤ κ := by
    calc Cardinal.mk (C 2 × C 1)
        = Cardinal.mk (C 2) * Cardinal.mk (C 1) := by simp only [Cardinal.mk_prod,
            Cardinal.lift_eq_id, id_eq]
      _ ≤ κ * κ := mul_le_mul' (hC 2) (hC 1)
      _ = κ := Cardinal.mul_eq_self hκ
  have hI' : Order.succ ((2 : Cardinal.{0}) ^ κ) ≤ Cardinal.mk I :=
    (pair_source_le_finiteERBound κ 0).trans hI
  obtain ⟨f, b, hb⟩ := pairErdosRado_general_of_large κ hκ hD hI'
    (fun t => (c 2 t, c 1 (singletonOE (t 0))))
  refine ⟨f, ?_⟩
  have key1 : ∀ t : Fin 1 ↪o I, (∀ k, t k ∈ Set.range f) → c 1 t = b.2 := by
    intro t ht
    obtain ⟨x, hx⟩ := ht 0
    obtain ⟨y, hxy⟩ := exists_gt_succOrdToType hκ x
    have hcp := hb hxy
    have h0 : pairEmbed (f.strictMono hxy) 0 = f x := rfl
    rw [orderEmbedding_fin_one_eq t, ← hx, ← h0]
    exact congrArg Prod.snd hcp
  have key2 : ∀ t : Fin 2 ↪o I, (∀ k, t k ∈ Set.range f) → c 2 t = b.1 := by
    intro t ht
    obtain ⟨x, hx⟩ := ht 0
    obtain ⟨y, hy⟩ := ht 1
    have ht01 : t 0 < t 1 := t.strictMono (by decide)
    have hxy : x < y := f.lt_iff_lt.mp (by rw [hx, hy]; exact ht01)
    rw [orderEmbedding_fin_two_eq_pairEmbed t (f.strictMono hxy) hx.symm hy.symm]
    exact congrArg Prod.fst (hb hxy)
  intro n hn t t' ht ht'
  match n, hn with
  | 0, _ => exact congrArg (c 0) (Subsingleton.elim t t')
  | 1, _ => rw [key1 t ht, key1 t' ht']
  | 2, _ => rw [key2 t ht, key2 t' ht']
  | (m + 3), h => exact absurd h (by omega)

/-! ## The induction step -/

/-- **The induction step.** Homogeneity up to arity `n+1` implies homogeneity up to arity
`n+2`, from the next ladder level: end-homogenize the top-arity coloring with the engine
(`exists_endHomogeneous_of_large` at `lam := finiteERBound κ (n+1)` — the ladder recursion
is sized exactly so the level-`n+2` source meets the engine's `succ (2 ^ lam)` demand and
the engine's `lam⁺`-sized output meets the level-`n+1` demand), pull the coloring family
back to the end-homogeneous suborder together with the **induced top-arity color**
`ind s := c (n+2) (s ⌢ chosen-point-above)` — well-defined by end-homogeneity plus the
no-max lemma `exists_gt_succOrdToType` — and feed everything to the inductive hypothesis.
An arity-`(n+2)` tuple from the final suborder is then handled by decomposing it as
prefix-plus-last (`eq_appendLastOE`), swapping the last point for the chosen point above
its prefix (end-homogeneity), and reading off the induced color's constancy from the IH. -/
theorem finiteArityHomogeneousUpTo_step (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) (n : ℕ)
    (ih : FiniteArityHomogeneousUpTo κ (n + 1)) : FiniteArityHomogeneousUpTo κ (n + 2) := by
  intro I _ _ hI C hC c
  set lam := finiteERBound κ (n + 1) with hlam_def
  have hκlam : κ ≤ lam := (Order.le_succ κ).trans (succ_le_finiteERBound κ (n + 1))
  have hlam : Cardinal.aleph0 ≤ lam := hκ.trans hκlam
  have hI' : Order.succ ((2 : Cardinal.{0}) ^ lam) ≤ Cardinal.mk I := by
    simpa only [hlam_def, Order.succ_le_iff, finiteERBound_succ_succ, ge_iff_le] using hI
  -- End-homogenize the top-arity coloring.
  obtain ⟨f, hf⟩ := exists_endHomogeneous_of_large lam hlam ((hC (n + 2)).trans hκlam) n hI'
    (c (n + 2))
  -- The no-max choice on the engine's output order.
  choose nxt hnxt using exists_gt_succOrdToType hlam
  have habove : ∀ (s : Fin (n + 1) ↪o (Order.succ lam).ord.ToType) (k : Fin (n + 1)),
      s k < nxt (s (Fin.last n)) :=
    fun s k => (s.monotone (Fin.le_last k)).trans_lt (hnxt _)
  -- The induced top-arity color of an `(n+1)`-tuple in the suborder.
  let ind : (Fin (n + 1) ↪o (Order.succ lam).ord.ToType) → C (n + 2) := fun s =>
    c (n + 2) (appendLastOE (s.trans f) (f (nxt (s (Fin.last n))))
      (fun k => f.strictMono (habove s k)))
  -- The second component of the pulled-back family: the induced color at arity `n+1`,
  -- `none` elsewhere.
  let extra : ∀ m, (Fin m ↪o (Order.succ lam).ord.ToType) → Option (C (n + 2)) :=
    Function.update (fun _ _ => none) (n + 1) (fun s => some (ind s))
  have hextra : extra (n + 1) = fun s => some (ind s) := Function.update_self _ _ _
  have hD : ∀ m, Cardinal.mk (C m × Option (C (n + 2))) ≤ κ := by
    intro m
    calc Cardinal.mk (C m × Option (C (n + 2)))
        = Cardinal.mk (C m) * (Cardinal.mk (C (n + 2)) + 1) := by
          simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, id_eq, Cardinal.mk_option]
      _ ≤ κ * (κ + 1) := mul_le_mul' (hC m) (add_le_add (hC (n + 2)) le_rfl)
      _ = κ * κ := by rw [Cardinal.add_one_eq hκ]
      _ = κ := Cardinal.mul_eq_self hκ
  have hJ : Cardinal.mk ((Order.succ lam).ord.ToType) ≥ finiteERBound κ (n + 1) := by
    rw [Cardinal.mk_ord_toType]
    exact Order.le_succ lam
  -- Feed the pulled-back family (original colors + induced color) to the IH.
  obtain ⟨e, he⟩ := ih ((Order.succ lam).ord.ToType) hJ
    (fun m => C m × Option (C (n + 2))) hD
    (fun m s => (c m (s.trans f), extra m s))
  refine ⟨e.trans f, ?_⟩
  -- Factor a tuple from the final suborder through the composite embedding.
  have factor : ∀ {m : ℕ} (t : Fin m ↪o I), (∀ k, t k ∈ Set.range (e.trans f)) →
      ∃ s : Fin m ↪o (Order.succ lam).ord.ToType,
        (∀ k, s k ∈ Set.range e) ∧ s.trans f = t := by
    intro m t ht
    obtain ⟨w, hw⟩ := exists_orderEmbedding_factor (e.trans f) t ht
    exact ⟨w.trans e, fun k => ⟨w k, rfl⟩, hw⟩
  -- Every top-arity tuple from the suborder carries the induced color of its prefix.
  have key : ∀ (t : Fin (n + 2) ↪o I), (∀ k, t k ∈ Set.range (e.trans f)) →
      ∃ s : Fin (n + 1) ↪o (Order.succ lam).ord.ToType,
        (∀ k, s k ∈ Set.range e) ∧ c (n + 2) t = ind s := by
    intro t ht
    obtain ⟨s, hsr, hs⟩ := factor (Fin.castSuccOrderEmb.trans t) (fun k => ht k.castSucc)
    refine ⟨s, hsr, ?_⟩
    have hxlt : ∀ k : Fin (n + 1), (s.trans f) k < t (Fin.last (n + 1)) := fun k => by
      rw [DFunLike.congr_fun hs k]
      exact t.strictMono (Fin.castSucc_lt_last k)
    obtain ⟨u, hu⟩ := ht (Fin.last (n + 1))
    calc c (n + 2) t
        = c (n + 2) (appendLastOE (Fin.castSuccOrderEmb.trans t) (t (Fin.last (n + 1)))
            (fun k => t.strictMono (Fin.castSucc_lt_last k))) :=
          congrArg (c (n + 2)) (eq_appendLastOE t)
      _ = c (n + 2) (appendLastOE (s.trans f) (t (Fin.last (n + 1))) hxlt) :=
          congrArg (c (n + 2))
            (appendLastOE_congr (fun k => (DFunLike.congr_fun hs k).symm) rfl _ _)
      _ = c (n + 2) (appendLastOE (s.trans f) (f (nxt (s (Fin.last n))))
            (fun k => f.strictMono (habove s k))) :=
          hf (s.trans f) (t (Fin.last (n + 1))) (f (nxt (s (Fin.last n))))
            (fun k => ⟨s k, rfl⟩) ⟨e u, hu⟩ ⟨nxt (s (Fin.last n)), rfl⟩
            hxlt (fun k => f.strictMono (habove s k))
      _ = ind s := rfl
  -- The homogeneity conclusion, per arity.
  intro m hm t t' ht ht'
  obtain hlt | rfl := hm.lt_or_eq
  · -- Arities `≤ n+1`: the first component of the pulled-back family through the IH.
    have hm' : m ≤ n + 1 := Nat.lt_succ_iff.mp hlt
    obtain ⟨s, hsr, hs⟩ := factor t ht
    obtain ⟨s', hsr', hs'⟩ := factor t' ht'
    have h1 : c m (s.trans f) = c m (s'.trans f) :=
      congrArg Prod.fst (he m hm' s s' hsr hsr')
    rw [← hs, ← hs']
    exact h1
  · -- Arity `n+2`: end-homogeneity reduces to the induced color, constant by the IH.
    obtain ⟨s, hsr, hcs⟩ := key t ht
    obtain ⟨s', hsr', hcs'⟩ := key t' ht'
    have h2 : extra (n + 1) s = extra (n + 1) s' :=
      congrArg Prod.snd (he (n + 1) le_rfl s s' hsr hsr')
    have hxs : extra (n + 1) s = some (ind s) := congrFun hextra s
    have hxs' : extra (n + 1) s' = some (ind s') := congrFun hextra s'
    rw [hcs, hcs']
    exact Option.some_inj.mp ((hxs.symm.trans h2).trans hxs')

/-! ## The bounded finite-arity theorem -/

/-- Homogeneity up to every finite arity: ladder levels `0`/`1` are the proven base cases
and each higher level is one application of the induction step. (The step at `n = 0`
subsumes the independently validated `finiteArityHomogeneousUpTo_two`, which is kept as a
regression check on the statement.) -/
theorem finiteArityHomogeneousUpTo_all (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) :
    ∀ N : ℕ, FiniteArityHomogeneousUpTo κ N
  | 0 => finiteArityHomogeneousUpTo_zero κ hκ
  | 1 => finiteArityHomogeneousUpTo_one κ hκ
  | (n + 2) =>
    finiteArityHomogeneousUpTo_step κ hκ n (finiteArityHomogeneousUpTo_all κ hκ (n + 1))

/-- **The bounded finite-arity Erdős–Rado theorem**: for every infinite color bound `κ` and
every finite arity bound `N`, any well-ordered source of size `≥ finiteERBound κ N` and any
`ℕ`-indexed coloring family with color types of size `≤ κ` admit a single `κ⁺`-suborder
homogeneous for all arities `≤ N` simultaneously. -/
theorem finiteArityErdosRadoBounded (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) :
    FiniteArityErdosRadoBounded κ :=
  finiteArityHomogeneousUpTo_all κ hκ

/-- The bounded finite-arity Erdős–Rado theorem at the Morley–Hanf color bound `ℶ₁`, where
every ladder level sits below `ℶ_{ω₁}` (`finiteERBound_le_beth_omega1`). -/
theorem finiteArityErdosRadoBounded_beth_one :
    FiniteArityErdosRadoBounded (Cardinal.beth 1) :=
  finiteArityErdosRadoBounded _ aleph0_le_beth_one

/-- **The Marker-stage Erdős–Rado supply**: from a source of size `≥ ℶ_{α + 2N + 2}` and any
`ℕ`-indexed coloring family with color types of size `≤ ℶ_α`, one `(ℶ_α)⁺`-suborder
homogeneous for all arities `≤ N` simultaneously.

This is the TRUE replacement for the false all-arity jump
(`FiniteArityErdosRadoOmega1` — refutable in ZFC, see its docstring and
`PureColoringHypothesis`): per-`α`, per-finite-`N` approximations, NOT one `ω₁`-suborder
homogeneous for all arities at once. It is exactly the per-stage lemma the classical
Morley/Hanf consistency-property schedule consumes [Marker, *Lectures on Infinitary Model
Theory*, §5.2]: for each finite formula/arity budget `N` and cofinally many `α < ω₁`, a
`ℶ_{ω₁}`-sized source dominates the demanded `ℶ_{α + 2N + 2}` (the beth index stays below
`ω₁`), yielding `ℶ_α`-large approximations of the EM template; the indiscernible sequence
itself materializes only in the model built by Model Existence, never in the source. -/
theorem finiteArityHomogeneousUpTo_beth_stage (α : Ordinal.{0}) (N : ℕ)
    {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : Cardinal.beth (α + ((2 * N + 2 : ℕ) : Ordinal)) ≤ Cardinal.mk I)
    (C : ℕ → Type) (hC : ∀ n, Cardinal.mk (C n) ≤ Cardinal.beth α)
    (c : ∀ n, (Fin n ↪o I) → C n) :
    ∃ e : (Order.succ (Cardinal.beth α)).ord.ToType ↪o I,
      ∀ n, n ≤ N → ∀ t t' : Fin n ↪o I,
        (∀ k, t k ∈ Set.range e) → (∀ k, t' k ∈ Set.range e) →
        c n t = c n t' :=
  finiteArityHomogeneousUpTo_all (Cardinal.beth α) (Cardinal.aleph0_le_beth α) N I
    ((finiteERBound_beth_le α N).trans hI) C hC c

end

end _Consolidated_005
