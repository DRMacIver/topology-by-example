/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch16
import Halbeisen.Glossary.Ch21

/-!
# `Halbeisen.Ch21`

This module consolidates 5 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch21.I21_0`: Halbeisen 21.0: a dominating real yields a splitting real
* `Halbeisen.Ch21.S_h_kappa_basic`: Halbeisen 21.S.h_kappa_basic: the sets H_κ and their basic description
* `Halbeisen.Ch21.I21_16`: Halbeisen 21.16: a large family with a common kernel
* `Halbeisen.Ch21.S_dominance_k_facts`: Halbeisen 21.S.dominance_k_facts: the relations `≤_k` and `≤*` on functions from ω to ω
* `Halbeisen.Ch21.RR146`: Halbeisen, Related Result 146: Axiom A for forcing notions

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I21_0

/-!
## Halbeisen 21.0: a dominating real yields a splitting real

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

end I21_0

section S_h_kappa_basic

/-!
## Halbeisen 21.S.h_kappa_basic: the sets H_κ and their basic description

The item records four facts about the classes `H_κ` of Chapter 21, for an infinite regular cardinal `κ`:
that `H_κ` is transitive; that a set lies in `H_κ` exactly when the cardinality of its transitive closure
is below `κ`, so that `H_κ` contains every set that is hereditarily of cardinality below `κ`; and that the
instances `H_ω` and `H_ω₁` are the hereditarily finite and the hereditarily countable sets. The regularity
of `κ` is the standing hypothesis of the book's definition of `H_κ`, so each statement about an arbitrary
`κ` carries it explicitly, as the glossary's dropped-condition list requires. The instances at `ω` and `ω₁`
use the regularity of those cardinals, which Mathlib provides, so they carry no hypothesis. The notions
"hereditarily finite" and "hereditarily countable" are not in the glossary; they are rendered below by the
cardinality of the transitive closure, which is the form the item uses for hereditary cardinality.

The class `H_κ` also has a second definition, Chapter 16's glossary `hereditarilyLT κ` (the sets whose
transitive closure has cardinality below `κ`). The last theorem of the file, `mem_hKappa_iff_mem_hereditarilyLT`,
shows that the two agree for every infinite regular cardinal `κ`.

No part of the item is deferred.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily finite when its transitive closure
has finite cardinality. new. -/
def IsHereditarilyFinite (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) < Cardinal.aleph0

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily countable when its transitive closure
has cardinality at most that of the natural numbers, that is, is finite or countably infinite. new. -/
def IsHereditarilyCountable (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) ≤ Cardinal.aleph0

/-- Helper: every ordinal below the rank of `y` is the rank of some member of the transitive closure of `y`.
Induction on `y`: an ordinal below `rank y` is below the rank of some member `w` of `y`, and then it is either
the rank of `w` or below the rank of `w`, in which case an induction hypothesis for `w` supplies a witness in
`TC(w)`, which lies in `TC(y)`. -/
private theorem exists_rank_eq_of_lt (y : ZFSet.{u}) :
    ∀ α < ZFSet.rank y, ∃ z ∈ transitiveClosure y, ZFSet.rank z = α := by
  refine ZFSet.inductionOn y ?_
  intro y ih α hα
  have hex : ∃ w ∈ y, α ≤ ZFSet.rank w := by
    by_contra hc
    have hc' : ∀ w ∈ y, ZFSet.rank w < α := fun w hw => lt_of_not_ge fun h => hc ⟨w, hw, h⟩
    exact absurd (ZFSet.rank_le_iff.2 hc') (not_le.2 hα)
  obtain ⟨w, hw, hαw⟩ := hex
  rcases hαw.eq_or_lt with h | h
  · exact ⟨w, subset_transitiveClosure y hw, h.symm⟩
  · obtain ⟨z, hz, hzr⟩ := ih w hw α h
    have hwTC : w ∈ transitiveClosure y := subset_transitiveClosure y hw
    have hsub : w ⊆ transitiveClosure y := fun v hv => (isTransitive_transitiveClosure y).mem_trans hv hwTC
    exact ⟨z, transitiveClosure_subset hsub (isTransitive_transitiveClosure y) hz, hzr⟩

/-- Helper: if the transitive closure of `x` has cardinality below `κ`, then the rank of `x` is below `κ`
as an ordinal. The ranks below `rank x` are realised by members of `TC(x)`, so they inject into `TC(x)`,
and their number is therefore at most `|TC(x)|`. -/
private theorem rank_lt_ord_of_card_lt (κ : Cardinal.{u}) (x : ZFSet.{u})
    (h : ZFSet.card (transitiveClosure x) < κ) : ZFSet.rank x < κ.ord := by
  rw [Cardinal.lt_ord]
  refine lt_of_le_of_lt ?_ h
  have key : ∀ α : Set.Iio (ZFSet.rank x), ∃ z ∈ transitiveClosure x, ZFSet.rank z = α.1 :=
    fun α => exists_rank_eq_of_lt x α.1 α.2
  choose g hgmem hgrank using key
  let f : Set.Iio (ZFSet.rank x) → ↥(transitiveClosure x) := fun α => ⟨g α, hgmem α⟩
  have hf : Function.Injective f := by
    intro a b hab
    have hgg : g a = g b := congrArg Subtype.val hab
    apply Subtype.ext
    calc (a.1 : Ordinal.{u}) = ZFSet.rank (g a) := (hgrank a).symm
      _ = ZFSet.rank (g b) := by rw [hgg]
      _ = b.1 := hgrank b
  have hcard := Cardinal.mk_le_of_injective hf
  rw [Ordinal.cardinalMk_Iio, ZFSet.cardinalMk_coe_sort] at hcard
  exact Cardinal.lift_le.1 hcard

/-- Halbeisen 21.S.h_kappa_basic (transitivity). For an infinite regular cardinal `κ`, every member of a
member of `H_κ` is again a member of `H_κ`. new. -/
theorem hKappa_members_mem_hKappa (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : x ∈ hKappa κ) : ∀ y ∈ x, y ∈ hKappa κ := by
  -- The regularity of `κ` is the standing hypothesis of the definition and is not used by this step.
  have _hreg := hκ
  exact fun _ hy => hKappa_transitive κ hx _ hy

/-- Halbeisen 21.S.h_kappa_basic (membership). For an infinite regular cardinal `κ`, a set `x` lies in
`H_κ` exactly when the cardinality of its transitive closure is below `κ`. new. -/
theorem mem_hKappa_iff_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ ZFSet.card (transitiveClosure x) < κ := by
  -- The regularity of `κ` is not needed: the rank bound uses only that `|TC(x)| < κ`.
  have _hreg := hκ
  rw [mem_hKappa_iff, vLevel_toZFSet, ZFSet.mem_vonNeumann]
  exact ⟨fun h => h.2, fun h => ⟨rank_lt_ord_of_card_lt κ x h, h⟩⟩

/-- Halbeisen 21.S.h_kappa_basic (the book's gloss that `H_κ` contains all sets hereditarily of
cardinality below `κ`). For an infinite regular cardinal `κ`, every set whose transitive closure has
cardinality below `κ` lies in `H_κ`. new. -/
theorem hKappa_contains_of_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : ZFSet.card (transitiveClosure x) < κ) : x ∈ hKappa κ :=
  (mem_hKappa_iff_card_transitiveClosure_lt κ hκ x).2 hx

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω`). The sets in `H_ω` are exactly the hereditarily
finite sets. The cardinal `ω` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph0_iff_isHereditarilyFinite (x : ZFSet.{u}) :
    x ∈ hKappa Cardinal.aleph0.{u} ↔ IsHereditarilyFinite x :=
  mem_hKappa_iff_card_transitiveClosure_lt _ Cardinal.isRegular_aleph0 x

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω₁`). The sets in `H_{ω₁}` are exactly the hereditarily
countable sets. The cardinal `ω₁` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph_one_iff_isHereditarilyCountable (x : ZFSet.{u}) :
    x ∈ hKappa (Cardinal.aleph 1) ↔ IsHereditarilyCountable x := by
  rw [mem_hKappa_iff_card_transitiveClosure_lt _ Cardinal.isRegular_aleph_one x]
  exact Cardinal.lt_aleph_one_iff

/-- Halbeisen 21.S.h_kappa_basic (bridge between the two definitions of `H_κ`). For an infinite regular
cardinal `κ`, Chapter 21's `hKappa κ` and Chapter 16's `hereditarilyLT κ` have the same members: both are
the sets whose transitive closure has cardinality below `κ`. -/
theorem mem_hKappa_iff_mem_hereditarilyLT (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ x ∈ hereditarilyLT κ :=
  (mem_hKappa_iff_card_transitiveClosure_lt κ hκ x).trans mem_hereditarilyLT.symm

end Halbeisen

end S_h_kappa_basic

section I21_16

/-!
## Halbeisen 21.16: a large family with a common kernel

The item takes a family `A` of countably infinite subsets of `ω₂` with `|A| = ω₂` such that, for each
`α < ω₂`, the traces `x ∩ α` for `x ∈ A` form fewer than `ω₂` sets. It concludes that some subfamily
`B ⊆ A` of size `ω₂` and some set `Δ` of countable size satisfy `x ∩ y = Δ` for all distinct `x, y ∈ B`.
The ordinal `ω₂` is `Ordinal.omega 2` (the least ordinal of cardinality `ℵ₂`), and the set of ordinals
below `α` is `Set.Iio α`. The family `[ω₂]^ω` is the glossary's `infSubsets`, which asks for countably
infinite subsets. The item is a generalisation of the Δ-system lemma of Chapter 14, which it cites in its
text; the statement here does not use that lemma.
-/

namespace Halbeisen

section Proof

open Cardinal Ordinal Set

-- Strategy of the argument. Order types of the countable members give a uniform index: for each
-- member `x` of a large subfamily the enumeration `enAt x` of its elements is indexed by a countable
-- ordinal. A least index `ξ0` at which the values are unbounded splits off a bound `α0` below which all
-- earlier values lie. A transfinite recursion then picks members whose `ξ0`-th elements increase, so
-- any two chosen members meet only below `α0`, and a pigeonhole on the traces at `α0` gives the kernel.

private noncomputable def enAt (x : Set Ordinal.{0}) (ξ : Ordinal.{0}) : Ordinal.{0} :=
  if h : Ordinal.lift.{1} ξ < typeLT x then
    (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).1 else 0

private theorem enAt_mem {x : Set Ordinal.{0}} {ξ : Ordinal.{0}} (h : Ordinal.lift.{1} ξ < typeLT x) :
    enAt x ξ ∈ x := by
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).1 := by
    unfold enAt
    simp only [h, ↓reduceDIte]
  rw [key]
  exact (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).2

private theorem enAt_lt {x : Set Ordinal.{0}} {ξ ξ' : Ordinal.{0}}
    (h : Ordinal.lift.{1} ξ' < typeLT x) (hl : Ordinal.lift.{1} ξ < Ordinal.lift.{1} ξ') :
    enAt x ξ < enAt x ξ' := by
  have hξ : Ordinal.lift.{1} ξ < typeLT x := hl.trans h
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, hξ⟩).1 := by
    unfold enAt
    simp only [hξ, ↓reduceDIte]
  have key' : enAt x ξ' = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ', h⟩).1 := by
    unfold enAt
    simp only [h, ↓reduceDIte]
  rw [key, key']
  exact (Subtype.coe_lt_coe).2 ((Ordinal.enum_lt_enum (α := x) (r := (· < ·))
    (o₁ := ⟨Ordinal.lift.{1} ξ, hξ⟩) (o₂ := ⟨Ordinal.lift.{1} ξ', h⟩)).2 hl)

private theorem enAt_surj {x : Set Ordinal.{0}} {ρ : Ordinal.{0}} (hρ : typeLT x = Ordinal.lift.{1} ρ)
    {β : Ordinal.{0}} (hβ : β ∈ x) :
    ∃ ξ < ρ, enAt x ξ = β := by
  have h1 : Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩ < typeLT x := Ordinal.typein_lt_type _ _
  obtain ⟨ξ, hξ⟩ := Ordinal.mem_range_lift_of_le (a := ρ) (b := Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩)
    (by rw [← hρ]; exact h1.le)
  have hl : Ordinal.lift.{1} ξ < typeLT x := by rw [hξ]; exact h1
  refine ⟨ξ, Ordinal.lift_lt.1 (by rw [hξ, ← hρ]; exact h1), ?_⟩
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, hl⟩).1 := by
    unfold enAt
    simp only [hl, ↓reduceDIte]
  rw [key]
  have key2 : (⟨Ordinal.lift.{1} ξ, hl⟩ : Set.Iio (typeLT x)) =
      ⟨Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩, h1⟩ := Subtype.ext hξ
  rw [key2]
  exact congrArg Subtype.val (Ordinal.enum_typein (α := x) (· < ·) ⟨β, hβ⟩)

private theorem hb_reg1 : (aleph.{1} 2).IsRegular := by
  have h := Cardinal.isRegular_aleph_add_one.{1} 1
  rwa [one_add_one_eq_two] at h

private theorem hb_reg0 : (aleph.{0} 2).IsRegular := by
  have h := Cardinal.isRegular_aleph_add_one.{0} 1
  rwa [one_add_one_eq_two] at h

private theorem hb_lim : Order.IsSuccLimit (Ordinal.omega.{0} 2) := by
  rw [← Cardinal.ord_aleph]
  exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph _)

private theorem hb_cof : (Ordinal.lift.{1} (Ordinal.omega.{0} 2)).cof = aleph.{1} 2 := by
  rw [← Ordinal.lift_cof, hb_reg0.cof_omega_eq, Cardinal.lift_aleph]
  simp

private theorem hb_aleph0_lt : aleph0.{1} < aleph.{1} 2 :=
  Cardinal.aleph0_lt_aleph_one.trans (Cardinal.aleph_lt_aleph.2 one_lt_two)

private theorem hb_Iio_le_aleph0 (ρ : Ordinal.{0}) (hρ : ρ < Ordinal.omega.{0} 1) :
    Cardinal.mk (Set.Iio ρ) ≤ aleph0.{1} := by
  rw [← Cardinal.ord_aleph] at hρ
  have hc : card ρ < aleph.{0} 1 := Cardinal.lt_ord.1 hρ
  have hc' : card ρ ≤ aleph0.{0} := Cardinal.lt_aleph_one_iff.1 hc
  rw [Ordinal.cardinalMk_Iio]
  calc Cardinal.lift.{1} (card ρ) ≤ Cardinal.lift.{1} aleph0.{0} := Cardinal.lift_le.2 hc'
    _ = aleph0.{1} := by simp

private theorem hb_Iio_lt (ν : Ordinal.{0}) (hν : ν < Ordinal.omega.{0} 2) :
    Cardinal.mk (Set.Iio ν) < aleph.{1} 2 := by
  rw [← Cardinal.ord_aleph] at hν
  have hc : card ν < aleph.{0} 2 := Cardinal.lt_ord.1 hν
  rw [Ordinal.cardinalMk_Iio]
  calc Cardinal.lift.{1} (card ν) < Cardinal.lift.{1} (aleph.{0} 2) := Cardinal.lift_lt.2 hc
    _ = aleph.{1} 2 := by rw [Cardinal.lift_aleph]; simp

private theorem hb_index (x : Set Ordinal.{0}) (hx : x.Countable) :
    ∃ ρ : Ordinal.{0}, typeLT x = Ordinal.lift.{1} ρ ∧ ρ < Ordinal.omega.{0} 1 := by
  have hcard : Cardinal.mk x ≤ aleph0.{1} := by
    have := hx.to_subtype
    exact Cardinal.mk_le_aleph0
  have hc : card (typeLT x) ≤ aleph0.{1} := by
    rw [show typeLT x = Ordinal.type ((· < ·) : x → x → Prop) from rfl, Ordinal.card_type]
    exact hcard
  have hl : card (typeLT x) ≤ Cardinal.lift.{1, 0} aleph0.{0} := by
    rw [Cardinal.lift_aleph0]; exact hc
  obtain ⟨ρ, hρ⟩ := Ordinal.mem_range_lift_of_card_le hl
  refine ⟨ρ, hρ.symm, ?_⟩
  have hcρ : card ρ ≤ aleph0.{0} := by
    have h2 : Cardinal.lift.{1} (card ρ) ≤ Cardinal.lift.{1} aleph0.{0} := by
      rw [Ordinal.lift_card, hρ, Cardinal.lift_aleph0]; exact hc
    exact Cardinal.lift_le.1 h2
  rw [← Cardinal.ord_aleph]
  exact Cardinal.lt_ord.2 (lt_of_le_of_lt hcρ Cardinal.aleph0_lt_aleph_one)

private theorem hb_prod_card (s t : Set Ordinal.{0}) :
    Cardinal.mk (s ×ˢ t : Set (Ordinal.{0} × Ordinal.{0})) = Cardinal.mk s * Cardinal.mk t := by
  rw [Cardinal.mk_congr (Equiv.Set.prod s t), Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]

private theorem hb_bound {ι : Type 1} (I : Set ι) (g : ι → Ordinal.{0}) (hI : Cardinal.mk I < aleph.{1} 2) :
    ∃ δ < Ordinal.omega.{0} 2, ∀ i ∈ I, g i < Ordinal.omega.{0} 2 → g i < δ := by
  set S : Set Ordinal.{0} := g '' (I ∩ {i | g i < Ordinal.omega.{0} 2}) with hS
  have hSsub : S ⊆ Set.Iio (Ordinal.omega.{0} 2) := by
    rintro _ ⟨i, hi, rfl⟩
    exact hi.2
  have hcard : Cardinal.mk S < aleph.{1} 2 :=
    lt_of_le_of_lt (Cardinal.mk_image_le.trans (Cardinal.mk_le_mk_of_subset Set.inter_subset_left)) hI
  have hS' : Cardinal.mk S < (Ordinal.lift.{1} (Ordinal.omega.{0} 2)).cof := by
    rw [hb_cof]
    exact hcard
  have hlt := Ordinal.sSup_add_one_lt_of_lt_cof hS' (by
    intro s hs
    exact hSsub hs)
  have hbdd : BddAbove ((fun x => x + 1) '' S) := by
    refine ⟨Ordinal.omega.{0} 2, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (hb_lim.succ_lt (hSsub hs)).le
  refine ⟨sSup ((fun x => x + 1) '' S), hlt, fun i hi hgi => ?_⟩
  have hmem : g i ∈ S := ⟨i, ⟨hi, hgi⟩, rfl⟩
  have h1 : g i + 1 ≤ sSup ((fun x => x + 1) '' S) :=
    le_csSup hbdd ⟨g i, hmem, rfl⟩
  exact lt_of_lt_of_le (lt_add_one _) h1

private theorem hb_pigeon (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2) :
    ∃ ρ : Ordinal.{0}, ρ < Ordinal.omega.{0} 1 ∧ ∃ Aρ ⊆ A, aleph.{1} 2 ≤ Cardinal.mk Aρ ∧
      ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ := by
  have hidx : ∀ x ∈ A, ∃ ρ : Ordinal.{0}, typeLT x = Ordinal.lift.{1} ρ ∧ ρ < Ordinal.omega.{0} 1 :=
    fun x hx => hb_index x (hA hx).2.2
  choose! ind hind using hidx
  let f : ↥A → ↥(Set.Iio (Ordinal.omega.{0} 1)) := fun p => ⟨ind p.1, (hind p.1 p.2).2⟩
  have hθ : aleph.{1} 2 ≤ Cardinal.mk ↥A := le_of_eq hcard.symm
  have hcod : Cardinal.mk ↥(Set.Iio (Ordinal.omega.{0} 1)) < aleph.{1} 2 := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph]
    simp only [Ordinal.lift_one]
    exact Cardinal.aleph_lt_aleph.2 one_lt_two
  obtain ⟨a, ha⟩ := Cardinal.infinite_pigeonhole_card f (aleph.{1} 2) hθ
    (Cardinal.aleph0_le_aleph _) (by rw [hb_reg1.cof_ord]; exact hcod)
  refine ⟨a.1, a.2, Subtype.val '' (f ⁻¹' {a}), ?_, ?_, ?_⟩
  · rintro _ ⟨p, _, rfl⟩
    exact p.2
  · rw [Cardinal.mk_image_eq Subtype.val_injective]
    exact ha
  · rintro _ ⟨p, hp, rfl⟩
    have hp' : f p = a := hp
    have h1 : ind p.1 = a.1 := congrArg Subtype.val hp'
    rw [(hind p.1 p.2).1, h1]

private theorem hb_enAt_lt_omega {x : Set Ordinal.{0}} (hx : x ⊆ Set.Iio (Ordinal.omega.{0} 2))
    (ξ : Ordinal.{0}) : enAt x ξ < Ordinal.omega.{0} 2 := by
  by_cases h : Ordinal.lift.{1} ξ < typeLT x
  · exact hx (enAt_mem h)
  · unfold enAt
    simp only [h, ↓reduceDIte]
    exact Ordinal.omega_pos 2

private theorem hb_enAt_lt_iff {x : Set Ordinal.{0}} {ρ : Ordinal.{0}}
    (hρ : typeLT x = Ordinal.lift.{1} ρ) {ξ ξ' : Ordinal.{0}} (hξ : ξ < ρ) (hξ' : ξ' < ρ) :
    enAt x ξ < enAt x ξ' ↔ ξ < ξ' := by
  have hl' : Ordinal.lift.{1} ξ' < typeLT x := by rw [hρ]; exact Ordinal.lift_lt.2 hξ'
  have hl : Ordinal.lift.{1} ξ < typeLT x := by rw [hρ]; exact Ordinal.lift_lt.2 hξ
  constructor
  · intro h
    by_contra hc
    rw [not_lt] at hc
    rcases hc.eq_or_lt with rfl | hlt
    · exact lt_irrefl _ h
    · exact lt_asymm h (enAt_lt hl (Ordinal.lift_lt.2 hlt))
  · intro h
    exact enAt_lt hl' (Ordinal.lift_lt.2 h)

private theorem hb_unb (A : Set (Set Ordinal.{0}))
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega.{0} 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2)
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (hAρc : aleph.{1} 2 ≤ Cardinal.mk Aρ)
    (ρ : Ordinal.{0}) (hρ : ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ) (hρω : ρ < Ordinal.omega.{0} 1) :
    ∃ ξ < ρ, ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ := by
  by_contra H
  push Not at H
  choose! g hgω hg using H
  obtain ⟨δ, hδ, hgδ⟩ := hb_bound (Set.Iio ρ) g
    (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  have hsub : ∀ x ∈ Aρ, x ⊆ Set.Iio δ := by
    intro x hx β hβ
    obtain ⟨ζ, hζ, rfl⟩ := enAt_surj (hρ x hx) hβ
    exact (hg ζ hζ x hx).trans (hgδ ζ (Set.mem_Iio.2 hζ) (hgω ζ hζ))
  have hle : Cardinal.mk Aρ ≤ Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio δ) '' A) := by
    refine Cardinal.mk_le_of_injective (f := fun x : ↥Aρ =>
      (⟨x.1 ∩ Set.Iio δ, ⟨x.1, hAρA x.2, rfl⟩⟩ :
        ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio δ) '' A))) ?_
    rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
    have hxy' : x ∩ Set.Iio δ = y ∩ Set.Iio δ := congrArg Subtype.val hxy
    apply Subtype.ext
    calc x = x ∩ Set.Iio δ := (Set.inter_eq_left.2 (hsub x hx)).symm
      _ = y ∩ Set.Iio δ := hxy'
      _ = y := Set.inter_eq_left.2 (hsub y hy)
  exact absurd (lt_of_le_of_lt hle (htrace δ hδ)) (not_lt.2 hAρc)

private theorem hb_first (A : Set (Set Ordinal.{0}))
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega.{0} 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2)
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (hAρc : aleph.{1} 2 ≤ Cardinal.mk Aρ)
    (ρ : Ordinal.{0}) (hρ : ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ) (hρω : ρ < Ordinal.omega.{0} 1) :
    ∃ ξ0 < ρ, (∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0) ∧
      ∃ α0 < Ordinal.omega.{0} 2, ∀ ξ < ξ0, ∀ x ∈ Aρ, enAt x ξ < α0 := by
  have hne := hb_unb A htrace Aρ hAρA hAρc ρ hρ hρω
  set S : Set Ordinal.{0} := {ξ | ξ < ρ ∧ ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ} with hS
  have hSne : S.Nonempty := by
    obtain ⟨ξ, h1, h2⟩ := hne
    exact ⟨ξ, h1, h2⟩
  obtain ⟨hξ0ρ, hξ0u⟩ := csInf_mem hSne
  set ξ0 := sInf S with hξ0
  refine ⟨ξ0, hξ0ρ, hξ0u, ?_⟩
  have hbd : ∀ ξ < ξ0, ∃ γ < Ordinal.omega.{0} 2, ∀ x ∈ Aρ, enAt x ξ < γ := by
    intro ξ hξ
    have hξρ : ξ < ρ := hξ.trans hξ0ρ
    have hnot : ¬ (∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ) := fun h =>
      absurd (csInf_le' (show ξ ∈ S from ⟨hξρ, h⟩)) (not_le.2 hξ)
    push Not at hnot
    exact hnot
  choose! g hgω hg using hbd
  have hIξ : Cardinal.mk (Set.Iio ξ0) < aleph.{1} 2 :=
    lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset (Set.Iio_subset_Iio hξ0ρ.le))
      (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  obtain ⟨α0, hα0, hgα⟩ := hb_bound (Set.Iio ξ0) g hIξ
  exact ⟨α0, hα0, fun ξ hξ x hx => (hg ξ hξ x hx).trans (hgα ξ (Set.mem_Iio.2 hξ) (hgω ξ hξ))⟩

private theorem hb_next (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (ρ : Ordinal.{0}) (hρω : ρ < Ordinal.omega.{0} 1)
    (ξ0 : Ordinal.{0}) (hunb : ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0)
    (ν : Ordinal.{0}) (hν : ν < Ordinal.omega.{0} 2) (ih : (μ : Ordinal.{0}) → μ < ν → Set Ordinal.{0})
    (hih : ∀ μ (hμ : μ < ν), ih μ hμ ∈ Aρ) :
    ∃ x ∈ Aρ, ∀ μ (hμ : μ < ν), ∀ ζ < ρ, enAt (ih μ hμ) ζ < enAt x ξ0 := by
  set f : Ordinal.{0} → Set Ordinal.{0} := fun μ => if h : μ < ν then ih μ h else ∅ with hf
  have hfsub : ∀ μ, f μ ⊆ Set.Iio (Ordinal.omega.{0} 2) := by
    intro μ
    by_cases h : μ < ν
    · have hf' : f μ = ih μ h := by simp only [hf, h, ↓reduceDIte]
      rw [hf']
      exact (hA (hAρA (hih μ h))).1
    · have hf' : f μ = ∅ := by simp only [hf, h, ↓reduceDIte]
      rw [hf']
      exact Set.empty_subset _
  have hI : Cardinal.mk (Set.Iio ν ×ˢ Set.Iio ρ : Set (Ordinal.{0} × Ordinal.{0})) < aleph.{1} 2 := by
    rw [hb_prod_card]
    exact Cardinal.mul_lt_of_lt (Cardinal.aleph0_le_aleph _) (hb_Iio_lt ν hν)
      (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  obtain ⟨δ, hδ, hδb⟩ := hb_bound (Set.Iio ν ×ˢ Set.Iio ρ) (fun p => enAt (f p.1) p.2) hI
  obtain ⟨x, hxA, hxδ⟩ := hunb δ hδ
  refine ⟨x, hxA, fun μ hμ ζ hζ => ?_⟩
  have hfμ : f μ = ih μ hμ := by simp only [hf, hμ, ↓reduceDIte]
  have hlt : enAt (f μ) ζ < δ :=
    hδb (μ, ζ) ⟨Set.mem_Iio.2 hμ, Set.mem_Iio.2 hζ⟩ (hb_enAt_lt_omega (hfsub μ) ζ)
  rw [← hfμ]
  exact lt_of_lt_of_le hlt hxδ

private theorem hb_sequence (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (ρ : Ordinal.{0}) (hρω : ρ < Ordinal.omega.{0} 1)
    (ξ0 : Ordinal.{0}) (hunb : ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0) :
    ∃ seq : Ordinal.{0} → Set Ordinal.{0}, ∀ ν < Ordinal.omega.{0} 2, seq ν ∈ Aρ ∧
      ∀ μ < ν, ∀ ζ < ρ, enAt (seq μ) ζ < enAt (seq ν) ξ0 := by
  classical
  let G : (ν : Ordinal.{0}) → ((μ : Ordinal.{0}) → μ < ν → Set Ordinal.{0}) → Set Ordinal.{0} :=
    fun ν ih => if h : ν < Ordinal.omega.{0} 2 ∧ ∀ μ (hμ : μ < ν), ih μ hμ ∈ Aρ then
      Classical.choose (hb_next A hA Aρ hAρA ρ hρω ξ0 hunb ν h.1 ih h.2) else ∅
  obtain ⟨seq, hfix⟩ : ∃ seq : Ordinal.{0} → Set Ordinal.{0},
      ∀ ν, seq ν = G ν (fun μ _ => seq μ) :=
    ⟨WellFounded.fix wellFounded_lt G, fun ν => WellFounded.fix_eq _ _ _⟩
  refine ⟨seq, ?_⟩
  intro ν
  induction ν using WellFoundedLT.induction with
  | _ ν ihν =>
    intro hν
    have hguard : ν < Ordinal.omega.{0} 2 ∧ ∀ μ (hμ : μ < ν), seq μ ∈ Aρ :=
      ⟨hν, fun μ hμ => (ihν μ hμ (hμ.trans hν)).1⟩
    have hex := hb_next A hA Aρ hAρA ρ hρω ξ0 hunb ν hν (fun μ _ => seq μ) hguard.2
    have hG : seq ν = Classical.choose hex := by
      rw [hfix ν]
      exact dite_eq_left hguard
    have hspec := Classical.choose_spec hex
    rw [hG]
    exact ⟨hspec.1, fun μ hμ ζ hζ => hspec.2 μ hμ ζ hζ⟩

private theorem hb_main
    (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2)
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2) :
    ∃ B ⊆ A, Cardinal.mk ↥B = Cardinal.aleph 2 ∧
      ∃ Δ : Set Ordinal.{0}, Δ ⊆ Set.Iio (Ordinal.omega 2) ∧ Cardinal.mk ↥Δ ≤ Cardinal.aleph0 ∧
        ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = Δ := by
  obtain ⟨ρ, hρω, Aρ, hAρA, hAρc, hρ⟩ := hb_pigeon A hA hcard
  obtain ⟨ξ0, hξ0, hunb, α0, hα0, hbelow⟩ := hb_first A htrace Aρ hAρA hAρc ρ hρ hρω
  obtain ⟨seq, hinv⟩ := hb_sequence A hA Aρ hAρA ρ hρω ξ0 hunb
  have hmem : ∀ ν, ν < Ordinal.omega.{0} 2 → seq ν ∈ A := fun ν hν => hAρA (hinv ν hν).1
  have hdisj : ∀ μ ν, μ < ν → ν < Ordinal.omega.{0} 2 → seq μ ∩ seq ν ⊆ Set.Iio α0 := by
    intro μ ν hμν hν β hβ
    have hμ : μ < Ordinal.omega.{0} 2 := hμν.trans hν
    obtain ⟨ζ', hζ', hζ'eq⟩ := enAt_surj (hρ (seq μ) (hinv μ hμ).1) hβ.1
    have h1 : β < enAt (seq ν) ξ0 := by
      rw [← hζ'eq]
      exact (hinv ν hν).2 μ hμν ζ' hζ'
    obtain ⟨ζ, hζ, hζeq⟩ := enAt_surj (hρ (seq ν) (hinv ν hν).1) hβ.2
    have h2 : ζ < ξ0 := (hb_enAt_lt_iff (hρ (seq ν) (hinv ν hν).1) hζ hξ0).1
      (by rw [hζeq]; exact h1)
    rw [Set.mem_Iio, ← hζeq]
    exact hbelow ζ h2 (seq ν) (hinv ν hν).1
  have hseqinj : ∀ μ ν, μ < Ordinal.omega.{0} 2 → ν < Ordinal.omega.{0} 2 → seq μ = seq ν → μ = ν := by
    intro μ ν hμ hν heq
    rcases lt_trichotomy μ ν with h | h | h
    · have := (hinv ν hν).2 μ h ξ0 hξ0
      rw [heq] at this
      exact absurd this (lt_irrefl _)
    · exact h
    · have := (hinv μ hμ).2 ν h ξ0 hξ0
      rw [heq] at this
      exact absurd this (lt_irrefl _)
  have hcardω : Cardinal.mk ↥(Set.Iio (Ordinal.omega.{0} 2)) = aleph.{1} 2 := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph]
    simp
  let f : ↥(Set.Iio (Ordinal.omega.{0} 2)) →
      ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α0) '' A) :=
    fun ν => ⟨seq ν.1 ∩ Set.Iio α0, ⟨seq ν.1, hmem ν.1 ν.2, rfl⟩⟩
  obtain ⟨a, ha⟩ := Cardinal.infinite_pigeonhole_card f (aleph.{1} 2) (le_of_eq hcardω.symm)
    (Cardinal.aleph0_le_aleph _) (by rw [hb_reg1.cof_ord]; exact htrace α0 hα0)
  set Fib := f ⁻¹' {a} with hFib
  have hfib : ∀ ν ∈ Fib, seq ν.1 ∩ Set.Iio α0 = a.1 := fun ν hν =>
    congrArg Subtype.val (show f ν = a from hν)
  have hinj : Function.Injective (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) :=
    fun μ ν heq => Subtype.ext (hseqinj μ.1 ν.1 μ.2 ν.2 heq)
  have hBsub : (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) '' Fib ⊆ A := by
    rintro _ ⟨ν, _, rfl⟩
    exact hmem ν.1 ν.2
  obtain ⟨x0, hx0A, hx0⟩ := a.2
  refine ⟨(fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) '' Fib, hBsub, ?_, ?_⟩
  · refine le_antisymm ((Cardinal.mk_le_mk_of_subset hBsub).trans hcard.le) ?_
    rw [Cardinal.mk_image_eq hinj]
    exact ha
  · have hΔsub : a.1 ⊆ x0 := by
      intro β hβ
      rw [← hx0] at hβ
      exact hβ.1
    have hΔc : a.1.Countable := Set.Countable.mono hΔsub (hA hx0A).2.2
    refine ⟨a.1, ?_, Cardinal.mk_le_aleph0_iff.2 hΔc.to_subtype, ?_⟩
    · intro β hβ
      exact (hA hx0A).1 (hΔsub hβ)
    · have hpair : ∀ p q : ↥(Set.Iio (Ordinal.omega.{0} 2)), p.1 < q.1 → p ∈ Fib → q ∈ Fib →
          seq p.1 ∩ seq q.1 = a.1 := by
        intro p q hpq hp hq
        have hp' := hfib p hp
        have hq' := hfib q hq
        ext β
        constructor
        · intro hβ
          have hlt : β ∈ Set.Iio α0 := hdisj p.1 q.1 hpq q.2 hβ
          rw [← hp']
          exact ⟨hβ.1, hlt⟩
        · intro hβ
          have h1 : β ∈ seq p.1 ∩ Set.Iio α0 := by rw [hp']; exact hβ
          have h2 : β ∈ seq q.1 ∩ Set.Iio α0 := by rw [hq']; exact hβ
          exact ⟨h1.1, h2.1⟩
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
      dsimp only
      rcases lt_trichotomy p.1 q.1 with h | h | h
      · exact hpair p q h hp hq
      · exact absurd (congrArg (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) (Subtype.ext h)) hne
      · rw [Set.inter_comm]
        exact hpair q p h hq hp

end Proof

/-- Halbeisen 21.16. If a family `A` of countably infinite subsets of `ω₂` has size `ℵ₂` and every
initial segment of `ω₂` meets fewer than `ℵ₂` of its members in a trace, then there are a subfamily
`B` of size `ℵ₂` and a set `Δ` of ordinals below `ω₂`, of cardinality at most `ℵ₀`, such that any two
distinct members of `B` intersect exactly in `Δ`. -/
theorem exists_large_subfamily_with_countable_kernel
    (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2)
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2) :
    ∃ B ⊆ A, Cardinal.mk ↥B = Cardinal.aleph 2 ∧
      ∃ Δ : Set Ordinal.{0}, Δ ⊆ Set.Iio (Ordinal.omega 2) ∧ Cardinal.mk ↥Δ ≤ Cardinal.aleph0 ∧
        ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = Δ := by
  exact hb_main A hA hcard htrace

end Halbeisen

end I21_16

section S_dominance_k_facts

/-!
## Halbeisen 21.S.dominance_k_facts: the relations `≤_k` and `≤*` on functions from ω to ω

The item records two elementary facts about the relation `f ≤_k g`, which holds when `f n ≤ g n` for
every `n ≥ k`, and the eventual non-strict domination `f ≤* g`. The first fact says that the case
`k = 0` is the pointwise inequality. The second says that `f ≤* g` holds exactly when `f ≤_k g` for some
`k`. Both are stated about the glossary notions `LeFrom` and `EventuallyLE`. The book uses `≤*` without
defining it; the glossary takes the standard reading, that `f n ≤ g n` holds for all but finitely many
`n`, and the second fact is therefore a genuine statement about that definition.

Not formalized: none (the item has no deferred parts).
-/

namespace Halbeisen

/-- Halbeisen 21.S.dominance_k_facts. The relation `f ≤_0 g` holds exactly when `f n ≤ g n` for every
natural number `n`. -/
theorem dominance_k_zero_iff_forall (f g : ℕ → ℕ) :
    LeFrom 0 f g ↔ ∀ n : ℕ, f n ≤ g n :=
  ⟨fun h n => h n (Nat.zero_le n), fun h n _ => h n⟩

/-- Halbeisen 21.S.dominance_k_facts. The relation `f ≤_0 g` holds exactly when `f ≤ g` in the pointwise
order on functions from `ℕ` to `ℕ`. -/
theorem dominance_k_zero_iff_pi_le (f g : ℕ → ℕ) :
    LeFrom 0 f g ↔ f ≤ g :=
  (dominance_k_zero_iff_forall f g).trans Pi.le_def.symm

/-- Halbeisen 21.S.dominance_k_facts. The eventual non-strict domination `f ≤* g` holds exactly when
`f ≤_k g` for some natural number `k`. -/
theorem dominance_k_eventuallyLE_iff_exists_leFrom (f g : ℕ → ℕ) :
    EventuallyLE f g ↔ ∃ k : ℕ, LeFrom k f g :=
  Iff.rfl

end Halbeisen

end S_dominance_k_facts

section RR146

/-!
## Halbeisen, Related Result 146: Axiom A for forcing notions

This file records the claims of the Related Result that introduces a strengthening of properness, called here
`SatisfiesAxiomA`. The notion is not in the glossary and only this item uses it, so it is a local definition. A
preorder satisfies it when it carries a family of relations `≤_n`, indexed by the natural numbers, each reflexive and
not required to be transitive (only transitivity is relaxed from an ordering), with three clauses: a stronger
relation at level `n + 1` implies the weaker relation at level `n` and the forcing order; every sequence that climbs
through the levels has a common bound; and every antichain can be approached, at each level, by an extension that
meets only countably many members of the antichain.

The Related Result makes two claims in the text, both stated here: every σ-closed forcing notion satisfies this
notion, and so does every forcing notion satisfying the countable chain condition. The Chapter 15 notion
`IsSigmaClosed` and the Chapter 14 notion `CCC` are used unchanged, so this file imports the Chapter 15 glossary
as well as the Chapter 21 one. The other claim of the item, that every forcing notion satisfying the notion is
proper but not conversely, depends on the definition of properness, which the book gives in terms of elementary
submodels; it is recorded as a deferred part and is not stated here.

Forcing notions are taken to be preorders in the sense of Chapter 14, with the order `≤` meaning that the larger
condition is the stronger one. Nothing in this file is proved.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 146 (local notion). A preorder `P` satisfies the notion when there is a sequence
of relations `le n` on `P`, each reflexive and not required to be transitive, such that: a relation at level `n + 1`
between `q` and `p` gives the relation at level `n` and the forcing order `q ≤ p`; every sequence with `p n` related
to `p (n + 1)` at level `n` has a common bound `q` related to each `p n` at level `n`; and for each antichain `A`,
each `p` and each `n` there is `q` with `p` related to `q` at level `n` such that the members of `A` compatible with
`q` form a countable set. -/
def SatisfiesAxiomA (P : Type u) [Preorder P] : Prop :=
  ∃ le : ℕ → P → P → Prop,
    (∀ (n : ℕ) (p : P), le n p p) ∧
    (∀ (n : ℕ) (p q : P), le (n + 1) q p → le n q p ∧ q ≤ p) ∧
    (∀ f : ℕ → P, (∀ n : ℕ, le n (f n) (f (n + 1))) → ∃ q : P, ∀ n : ℕ, le n (f n) q) ∧
    (∀ A : Set P, Halbeisen.IsForcingAntichain (· ≤ ·) A → ∀ (p : P) (n : ℕ), ∃ q : P,
      le n p q ∧ {r ∈ A | Halbeisen.Compatible (· ≤ ·) r q}.Countable)

/-- Halbeisen, Related Result 146. Every σ-closed preorder satisfies the notion of Axiom A. This is the book's
claim that σ-closed forcing notions satisfy the axiom, read for every preorder `P` in the universe of the
forcing notion. -/
def RelatedResult.sigma_closed_satisfies_axiomA : Prop :=
  ∀ (P : Type u) [Preorder P], Halbeisen.IsSigmaClosed P → SatisfiesAxiomA P

/-- Halbeisen, Related Result 146. Every preorder satisfying the countable chain condition satisfies the notion of
Axiom A. This is the book's claim that forcing notions with the ccc satisfy the axiom, read for every preorder `P`
in the universe of the forcing notion. -/
def RelatedResult.ccc_satisfies_axiomA : Prop :=
  ∀ (P : Type u) [Preorder P], Halbeisen.CCC P → SatisfiesAxiomA P

end Halbeisen

end RR146
