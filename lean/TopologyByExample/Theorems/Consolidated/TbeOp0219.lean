/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Spaces.SorgenfreyLine
import Aesop.Frontend.Tactic
import Aesop.Main
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0219`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0219/Basic.lean
section _Consolidated_001

/-!
# Reverse induction for the D property of countable products

A neighbourhood assignment `N` on a space `X` is *correct* on a set `Y` when some closed discrete
`D ⊆ Y` has `Y ⊆ ⋃ d ∈ D, N d`; `X` is a D-space when every neighbourhood assignment is correct on
`X`. For a product `∀ i : ℕ, X i`, a set `P` is an `S`-*broom* (`S ⊆ ℕ`) when all its points agree
on the coordinates in `S`.

This file proves the *principle of reverse induction* for countable products of `T₁` spaces:
if, for every neighbourhood assignment `N`, every `n` and every closed `{0, …, n-1}`-broom `P`,
correctness of `N` on every closed `{0, …, m-1}`-broom `Q ⊆ P` with `m > n` implies correctness
on `P`, then the product is a D-space (`reverse_induction`).

It also sets up a working notion of closed discrete set, `IsClosedDiscrete D`: no point of the
space is an accumulation point of `D` (`isClosed_and_isDiscrete`). Unlike the paper, which asks
for `D` closed discrete in the subspace `Y`, `Correct N Y` asks for `D` closed discrete in the
whole space; the two agree when `Y` is closed, the only case in which correctness is used.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Definition 2.1, Remark 2.2,
  Notations 2.3–2.4 and Theorem 2.5. Read directly; the proof follows Theorem 2.5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Patrakeev

section ClosedDiscrete

variable {X : Type*} [TopologicalSpace X]

/-- A set is *closed discrete* when no point of the space is an accumulation point of it. -/
def IsClosedDiscrete (D : Set X) : Prop :=
  ∀ x, x ∉ closure (D \ {x})

theorem IsClosedDiscrete.isClosed_and_isDiscrete {D : Set X} (h : IsClosedDiscrete D) :
    IsClosed D ∧ IsDiscrete D := by
  rw [isClosed_and_discrete_iff]
  intro x
  rw [disjoint_principal_right]
  have hx := h x
  rw [mem_closure_iff] at hx
  push Not at hx
  obtain ⟨o, ho, hxo, hod⟩ := hx
  rw [mem_nhdsWithin]
  refine ⟨o, ho, hxo, fun y ⟨hyo, hyx⟩ hyD => ?_⟩
  exact (hod.subset ⟨hyo, hyD, hyx⟩ :)

theorem isClosedDiscrete_empty : IsClosedDiscrete (∅ : Set X) := by
  intro x; simp only [mem_empty_iff_false, not_false_eq_true, sdiff_singleton_eq_self,
      isClosed_empty, IsClosed.closure_eq]

theorem IsClosedDiscrete.mono {D E : Set X} (h : IsClosedDiscrete D) (hED : E ⊆ D) :
    IsClosedDiscrete E :=
  fun x hx => h x (closure_mono (sdiff_subset_sdiff_left hED) hx)

theorem IsClosedDiscrete.union {D E : Set X} (hD : IsClosedDiscrete D)
    (hE : IsClosedDiscrete E) : IsClosedDiscrete (D ∪ E) := by
  intro x hx
  rw [union_sdiff_distrib, closure_union] at hx
  exact hx.elim (hD x) (hE x)

theorem isClosedDiscrete_singleton [T1Space X] (r : X) : IsClosedDiscrete ({r} : Set X) := by
  intro x hx
  by_cases hrx : r = x
  · subst hrx; simp only [_root_.sdiff_self, bot_eq_empty, finite_empty, Finite.isClosed,
      IsClosed.closure_eq, mem_empty_iff_false] at hx
  · have : ({r} : Set X) \ {x} = {r} := by
      ext y; simp only [Set.mem_sdiff, mem_singleton_iff]; constructor
      · exact fun h => h.1
      · rintro rfl; exact ⟨rfl, hrx⟩
    rw [this, closure_singleton] at hx
    exact hrx hx.symm

theorem isClosedDiscrete_biUnion_finset {ι : Type*} (s : Finset ι) (D : ι → Set X)
    (hD : ∀ i ∈ s, IsClosedDiscrete (D i)) : IsClosedDiscrete (⋃ i ∈ s, D i) := by
  intro x hx
  have he : (⋃ i ∈ s, D i) \ {x} = ⋃ i ∈ s, (D i \ {x}) := by
    ext y; simp only [Set.mem_sdiff, mem_iUnion, exists_prop]; aesop
  rw [he, Finset.closure_biUnion] at hx
  simp only [mem_iUnion] at hx
  obtain ⟨i, hi, hx⟩ := hx
  exact hD i hi x hx

/-- A set is closed discrete when each point has a neighbourhood on which it agrees with some
closed discrete set. -/
theorem isClosedDiscrete_of_local {D : Set X}
    (h : ∀ x, ∃ U ∈ 𝓝 x, ∃ E : Set X, IsClosedDiscrete E ∧ D ∩ U ⊆ E) :
    IsClosedDiscrete D := by
  intro x hx
  obtain ⟨U, hU, E, hE, hDE⟩ := h x
  apply hE x
  rw [mem_closure_iff_nhds] at hx ⊢
  intro t ht
  obtain ⟨y, hyt, hyD, hyx⟩ := hx (t ∩ U) (inter_mem ht hU)
  exact ⟨y, hyt.1, hDE ⟨hyD, hyt.2⟩, hyx⟩

/-- The accumulation form of closed discreteness, for use with neighbourhoods. -/
theorem IsClosedDiscrete.eventually {D : Set X} (h : IsClosedDiscrete D) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ y ∈ U, y ∈ D → y = x := by
  have hx := h x
  rw [mem_closure_iff_nhds] at hx
  push Not at hx
  obtain ⟨t, ht, hte⟩ := hx
  refine ⟨t, ht, fun y hyt hyD => ?_⟩
  by_contra hyx
  exact (hte.subset ⟨hyt, hyD, hyx⟩ :)

end ClosedDiscrete

section Brooms

variable {X : ℕ → Type*}

/-- `P` is an `S`-*broom*: all points of `P` agree on the coordinates in `S`. -/
def IsBroom (S : Set ℕ) (P : Set (∀ i, X i)) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ∀ i ∈ S, p i = q i

theorem IsBroom.mono {S : Set ℕ} {P Q : Set (∀ i, X i)} (h : IsBroom S P) (hQ : Q ⊆ P) :
    IsBroom S Q :=
  fun p hp q hq i hi => h p (hQ hp) q (hQ hq) i hi

theorem IsBroom.mono_left {S S' : Set ℕ} {P : Set (∀ i, X i)} (h : IsBroom S P)
    (hS : S' ⊆ S) : IsBroom S' P :=
  fun p hp q hq i hi => h p hp q hq i (hS hi)

theorem IsBroom.union {S S' : Set ℕ} {P : Set (∀ i, X i)} (h : IsBroom S P)
    (h' : IsBroom S' P) : IsBroom (S ∪ S') P :=
  fun p hp q hq i hi => hi.elim (h p hp q hq i) (h' p hp q hq i)

theorem IsBroom.closure [∀ i, TopologicalSpace (X i)] [∀ i, T1Space (X i)] {S : Set ℕ}
    {P : Set (∀ i, X i)}
    (h : IsBroom S P) : IsBroom S (_root_.closure P) := by
  rcases P.eq_empty_or_nonempty with rfl | ⟨p₀, hp₀⟩
  · simp only [IsBroom, finite_empty, Finite.isClosed, IsClosed.closure_eq, mem_empty_iff_false,
      IsEmpty.forall_iff, implies_true]
  have hsub : _root_.closure P ⊆ {q | ∀ i ∈ S, q i = p₀ i} := by
    apply closure_minimal
    · exact fun q hq i hi => h q hq p₀ hp₀ i hi
    · have : {q : ∀ i, X i | ∀ i ∈ S, q i = p₀ i} = ⋂ i ∈ S, (fun q => q i) ⁻¹' {p₀ i} := by
        ext q; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      rw [this]
      exact isClosed_biInter fun i _ => isClosed_singleton.preimage (continuous_apply i)
  intro p hp q hq i hi
  rw [hsub hp i hi, hsub hq i hi]

/-- A neighbourhood of a point of a countable product contains every point that agrees with it
on an initial segment of coordinates. -/
theorem exists_initial_of_mem_nhds [∀ i, TopologicalSpace (X i)] {r : ∀ i, X i}
    {s : Set (∀ i, X i)} (hs : s ∈ 𝓝 r) :
    ∃ M : ℕ, ∀ q : ∀ i, X i, (∀ i < M, q i = r i) → q ∈ s := by
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t, ht, hIt⟩ := hs
  refine ⟨I.sup id + 1, fun q hq => hIt fun i hi => ?_⟩
  have : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [hq i this]
  exact mem_of_mem_nhds (ht i)

end Brooms

section ReverseInduction

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]

/-- A neighbourhood assignment `N` is *correct* on `Y`: some closed discrete `D ⊆ Y` has
`Y ⊆ ⋃ d ∈ D, N d`. -/
def Correct {Y₀ : Type*} [TopologicalSpace Y₀] (N : Y₀ → Set Y₀) (Y : Set Y₀) : Prop :=
  ∃ D ⊆ Y, IsClosedDiscrete D ∧ Y ⊆ ⋃ d ∈ D, N d

/-- The reverse induction hypothesis `RIH(N, n, P)`: `N` is correct on every closed
`{0, …, m-1}`-broom `Q ⊆ P` with `m > n`. -/
def RIH (N : (∀ i, X i) → Set (∀ i, X i)) (n : ℕ) (P : Set (∀ i, X i)) : Prop :=
  ∀ m, n < m → ∀ Q ⊆ P, IsClosed Q → IsBroom (Iio m) Q → Correct N Q

/-- A neighbourhood assignment: `x ∈ N x` and `N x` is open. -/
def IsNA {Y₀ : Type*} [TopologicalSpace Y₀] (N : Y₀ → Set Y₀) : Prop :=
  ∀ x, x ∈ N x ∧ IsOpen (N x)

theorem correct_empty {Y₀ : Type*} [TopologicalSpace Y₀] (N : Y₀ → Set Y₀) :
    Correct N ∅ :=
  ⟨∅, subset_rfl, isClosedDiscrete_empty, empty_subset _⟩

/-- A state of the recursion in `reverse_induction`: a closed `{0, …, n-1}`-broom on which `N`
is not correct. -/
structure BadBroom (N : (∀ i, X i) → Set (∀ i, X i)) where
  /-- The length of the initial segment of fixed coordinates. -/
  n : ℕ
  /-- The broom. -/
  P : Set (∀ i, X i)
  isClosed : IsClosed P
  isBroom : IsBroom (Iio n) P
  not_correct : ¬Correct N P

/-- **Reverse induction** for the D property of countable products of `T₁` spaces. -/
theorem reverse_induction [∀ i, T1Space (X i)]
    (h : ∀ N : (∀ i, X i) → Set (∀ i, X i), IsNA N → ∀ n P, IsClosed P →
      IsBroom (Iio n) P → RIH N n P → Correct N P)
    (N : (∀ i, X i) → Set (∀ i, X i)) (hN : IsNA N) : Correct N univ := by
  by_contra hbad
  have hstep : ∀ s : BadBroom N, ∃ s' : BadBroom N, s.n < s'.n ∧ s'.P ⊆ s.P := by
    rintro ⟨n, P, hP, hPb, hPc⟩
    have hR : ¬RIH N n P := fun hR => hPc (h N hN n P hP hPb hR)
    simp only [RIH, not_forall] at hR
    obtain ⟨m, hm, Q, hQP, hQ, hQb, hQc⟩ := hR
    exact ⟨⟨m, Q, hQ, hQb, hQc⟩, hm, hQP⟩
  choose g hg using hstep
  let s₀ : BadBroom N := ⟨0, univ, isClosed_univ, by simp [IsBroom], hbad⟩
  let s : ℕ → BadBroom N := fun k => g^[k] s₀
  have hs_succ : ∀ k, s (k + 1) = g (s k) := fun k => by
    simp only [s, Function.iterate_succ_apply']
  let n : ℕ → ℕ := fun k => (s k).n
  let P : ℕ → Set (∀ i, X i) := fun k => (s k).P
  have hn : StrictMono n := strictMono_nat_of_lt_succ fun k => by
    simp only [n, hs_succ]; exact (hg _).1
  have hP : Antitone P := antitone_nat_of_succ_le fun k => by
    simp only [P, hs_succ]; exact (hg _).2
  have hkn : ∀ k, k ≤ n k := fun k => hn.le_apply
  have hne : ∀ k, (P k).Nonempty := fun k => by
    rw [← ne_empty_iff_nonempty]
    intro he
    exact (s k).not_correct (by simpa [P, he] using correct_empty N)
  choose p hp using hne
  have hbroom : ∀ k, IsBroom (Iio (n k)) (P k) := fun k => (s k).isBroom
  let r : ∀ i, X i := fun i => p (i + 1) i
  have hagree : ∀ k, ∀ i < n k, p k i = r i := by
    intro k i hi
    let j := max (i + 1) k
    have hpj1 : p j ∈ P (i + 1) := hP (le_max_left _ _) (hp j)
    have hpjk : p j ∈ P k := hP (le_max_right _ _) (hp j)
    have h1 : p (i + 1) i = p j i :=
      hbroom (i + 1) _ (hp _) _ hpj1 i (lt_of_lt_of_le (Nat.lt_succ_self i) (hkn _))
    have h2 : p k i = p j i := hbroom k _ (hp k) _ hpjk i hi
    simp only [r]; rw [h1, h2]
  have hrP : ∀ k, r ∈ P k := by
    intro k
    change r ∈ (s k).P
    rw [← (s k).isClosed.closure_eq, mem_closure_iff_nhds]
    intro t ht
    obtain ⟨M, hM⟩ := exists_initial_of_mem_nhds ht
    let j := max k M
    refine ⟨p j, hM _ fun i hi => hagree j i ?_, hP (le_max_left _ _) (hp j)⟩
    exact lt_of_lt_of_le hi ((le_max_right _ _).trans (hkn j))
  obtain ⟨M, hM⟩ := exists_initial_of_mem_nhds ((hN r).2.mem_nhds (hN r).1)
  have hcov : P M ⊆ N r := by
    intro q hq
    apply hM
    intro i hi
    rw [hbroom M q hq (p M) (hp M) i (lt_of_lt_of_le hi (hkn M)), hagree M i]
    exact lt_of_lt_of_le hi (hkn M)
  refine (s M).not_correct ⟨{r}, singleton_subset_iff.2 (hrP M), isClosedDiscrete_singleton r, ?_⟩
  simpa only [mem_singleton_iff, iUnion_iUnion_eq_left] using hcov

end ReverseInduction

end TopologyByExample.Patrakeev

end
end _Consolidated_001

-- Source: TbeOp0219/Cube.lean
section _Consolidated_002

/-!
# Cubes, crowns, edges and bottoms in the countable power of the Sorgenfrey line

Working material for Patrakeev's proof that `ℕ → ℝₗ` is a D-space. We work directly in
`ℕ → ℝₗ` (rather than in the power of `[0, 1)` as the paper does). For a finite set `A` of
coordinates we use the coordinatewise relations on `A`:

* `Le A x y`: `x i ≤ y i` for `i ∈ A`; `Lt A x y`: `x i < y i` for `i ∈ A`;
* `Rel A B x y` (the paper's `x ⊑_B y`): equality on `A ∩ B`, strict inequality on `A \ B`.

A *cube* is given by `A`, an exponent `m` and a corner `f`; its points are those `p` with
`f i ≤ p i < f i + 2⁻ᵐ` for `i ∈ A`. Every set below is a set of points of `ℕ → ℝₗ` that depends
only on the coordinates in `A`, which replaces the paper's passage between `Z` and its preimage.
For `T` contained in the cube, `crown T` is the set of points of the cube strictly above (on `A`)
some point of `T`, `edge T` is the closure of the crown minus the crown, and `bottom T` is the set
of `Le A`-minimal points of the edge.

The *boxes* `box q M` (`q i ≤ y i < q i + 2⁻ᴹ` for `i < M`) form a neighbourhood basis
(`exists_box_subset`); the condition `box q m ⊆ N q` replaces "`rank(q, N) ≤ m`".

Accumulation arguments by subsequences are replaced by *pieces*: near `r`, every point lies in
one of the finitely many sets `{y | Rel A B r y}`, `B ⊆ A` (`exists_good_piece`, `pair_lemma`).

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notations 3.3, 4.1–4.6,
  Remarks 4.3, 4.5, 4.7, 5.2, 5.3. Read directly. The pieces lemmas are our reformulation of the
  paper's subsequence extractions (Remark 5.3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The countable power of the Sorgenfrey line. -/
abbrev SPow : Type := ℕ → ℝₗ

/-- The side `2⁻ᵐ` of the cubes and boxes of rank `m`. -/
def side (m : ℕ) : ℝₗ := (2 : ℝₗ)⁻¹ ^ m

theorem side_pos (m : ℕ) : 0 < side m := pow_pos (inv_pos.2 two_pos) m

theorem side_anti {m m' : ℕ} (h : m ≤ m') : side m' ≤ side m :=
  pow_le_pow_of_le_one (inv_nonneg.2 zero_le_two) (inv_le_one_of_one_le₀ one_le_two) h

theorem exists_side_lt {c : ℝₗ} (hc : 0 < c) : ∃ n, side n < c :=
  exists_pow_lt_of_lt_one hc (inv_lt_one_of_one_lt₀ one_lt_two)

theorem isOpen_setOf_forall_finset (A : Finset ℕ) {p : ℕ → ℝₗ → Prop}
    (h : ∀ i, IsOpen {a | p i a}) : IsOpen {y : SPow | ∀ i ∈ A, p i (y i)} := by
  have : {y : SPow | ∀ i ∈ A, p i (y i)} = ⋂ i ∈ A, (fun y : SPow => y i) ⁻¹' {a | p i a} := by
    ext y; simp only [mem_ofPred_eq, preimage_ofPred_eq, mem_iInter]
  rw [this]
  exact isOpen_biInter_finset fun i _ => (h i).preimage (continuous_apply i)

/-! ### Boxes -/

/-- The box of rank `M` at `q`: `q i ≤ y i < q i + 2⁻ᴹ` for `i < M`. -/
def box (q : SPow) (M : ℕ) : Set SPow := {y | ∀ i < M, q i ≤ y i ∧ y i < q i + side M}

theorem mem_box_self (q : SPow) (M : ℕ) : q ∈ box q M :=
  fun _ _ => ⟨le_rfl, lt_add_of_pos_right _ (side_pos M)⟩

theorem isOpen_box (q : SPow) (M : ℕ) : IsOpen (box q M) := by
  have : box q M = {y : SPow | ∀ i ∈ Finset.range M, y i ∈ Ico (q i) (q i + side M)} := by
    ext y; simp only [box, mem_ofPred_eq, Finset.mem_range, mem_Ico]
  rw [this]
  exact isOpen_setOf_forall_finset _ fun i => isOpen_Ico _ _

theorem box_mem_nhds (q : SPow) (M : ℕ) : box q M ∈ 𝓝 q :=
  (isOpen_box q M).mem_nhds (mem_box_self q M)

theorem box_anti (q : SPow) {M M' : ℕ} (h : M ≤ M') : box q M' ⊆ box q M := by
  intro y hy i hi
  obtain ⟨h1, h2⟩ := hy i (lt_of_lt_of_le hi h)
  have := side_anti (m := M) h
  exact ⟨h1, by linarith⟩

/-- Boxes form a neighbourhood basis. -/
theorem exists_box_subset {q : SPow} {s : Set SPow} (hs : s ∈ 𝓝 q) : ∃ M, box q M ⊆ s := by
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t, ht, hIt⟩ := hs
  have hb : ∀ i, ∃ b, q i < b ∧ Ico (q i) b ⊆ t i := fun i =>
    (nhds_basis_Ico (q i)).mem_iff.1 (ht i)
  choose b hb hbt using hb
  have hn : ∀ i, ∃ n, side n < b i - q i := fun i => exists_side_lt (sub_pos.2 (hb i))
  choose n hn using hn
  refine ⟨I.sup fun i => max (n i) (i + 1), fun y hy => hIt fun i hi => ?_⟩
  have hle : max (n i) (i + 1) ≤ I.sup fun i => max (n i) (i + 1) :=
    Finset.le_sup (f := fun i => max (n i) (i + 1)) hi
  obtain ⟨h1, h2⟩ := hy i (lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_right _ _).trans hle))
  apply hbt i
  refine ⟨h1, lt_of_lt_of_le h2 ?_⟩
  have := side_anti ((le_max_left (n i) (i + 1)).trans hle)
  linarith [hn i]

/-! ### Coordinatewise relations on a finite set of coordinates -/

/-- `x ≤ y` on the coordinates in `A`. -/
def Le (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i ≤ y i

/-- `x < y` on every coordinate in `A`. -/
def Lt (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i < y i

/-- `x = y` on the coordinates in `A`. -/
def EqOn (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i = y i

/-- The paper's `x ⊑_B y`: equality on `A ∩ B`, strict inequality on `A \ B`. -/
def Rel (A B : Finset ℕ) (x y : SPow) : Prop :=
  ∀ i ∈ A, (i ∈ B → x i = y i) ∧ (i ∉ B → x i < y i)

variable {A : Finset ℕ}

theorem Lt.le {x y : SPow} (h : Lt A x y) : Le A x y := fun i hi => (h i hi).le

theorem Le.trans {x y z : SPow} (h : Le A x y) (h' : Le A y z) : Le A x z :=
  fun i hi => (h i hi).trans (h' i hi)

theorem Lt.trans_le {x y z : SPow} (h : Lt A x y) (h' : Le A y z) : Lt A x z :=
  fun i hi => lt_of_lt_of_le (h i hi) (h' i hi)

theorem Le.trans_lt {x y z : SPow} (h : Le A x y) (h' : Lt A y z) : Lt A x z :=
  fun i hi => lt_of_le_of_lt (h i hi) (h' i hi)

theorem Lt.trans {x y z : SPow} (h : Lt A x y) (h' : Lt A y z) : Lt A x z :=
  h.trans_le h'.le

theorem EqOn.symm {x y : SPow} (h : EqOn A x y) : EqOn A y x := fun i hi => (h i hi).symm

theorem EqOn.le {x y : SPow} (h : EqOn A x y) : Le A x y := fun i hi => (h i hi).le

theorem Rel.le {B : Finset ℕ} {x y : SPow} (h : Rel A B x y) : Le A x y := by
  intro i hi
  by_cases hiB : i ∈ B
  · exact ((h i hi).1 hiB).le
  · exact ((h i hi).2 hiB).le

theorem Rel.trans {B C : Finset ℕ} {x y z : SPow} (h : Rel A B x y) (h' : Rel A C y z) :
    Rel A (B ∩ C) x z := by
  intro i hi
  constructor
  · intro hiBC
    rw [Finset.mem_inter] at hiBC
    exact ((h i hi).1 hiBC.1).trans ((h' i hi).1 hiBC.2)
  · intro hiBC
    rw [Finset.mem_inter, not_and_or] at hiBC
    rcases hiBC with hB | hC
    · exact lt_of_lt_of_le ((h i hi).2 hB) (h'.le i hi)
    · exact lt_of_le_of_lt (h.le i hi) ((h' i hi).2 hC)

theorem rel_empty_iff {x y : SPow} : Rel A ∅ x y ↔ Lt A x y := by
  simp only [Rel, Finset.notMem_empty, IsEmpty.forall_iff, not_false_eq_true, forall_const,
      true_and, Lt]

/-- `Le` refines to `Rel` with `B` the set of coordinates of equality. -/
theorem Le.rel {x y : SPow} (h : Le A x y) :
    Rel A (A.filter fun i => x i = y i) x y := by
  intro i hi
  simp only [Finset.mem_filter, hi, true_and]
  exact ⟨id, fun hne => lt_of_le_of_ne (h i hi) hne⟩

theorem isOpen_lt_left (x : SPow) : IsOpen {y : SPow | Lt A x y} :=
  isOpen_setOf_forall_finset A fun i => isOpen_Ioi (a := x i)

theorem isOpen_lt_right (x : SPow) : IsOpen {y : SPow | Lt A y x} :=
  isOpen_setOf_forall_finset A fun i => isOpen_Iio (a := x i)

/-- The paper's Remark 4.3(d). -/
theorem exists_lt_of_mem_closure {Y : Set SPow} {x y : SPow} (hy : y ∈ closure Y)
    (hyx : Lt A y x) : ∃ z ∈ Y, Lt A z x := by
  obtain ⟨z, hz, hzY⟩ := mem_closure_iff.1 hy _ (isOpen_lt_right x) hyx
  exact ⟨z, hzY, hz⟩

/-! ### Pieces near a point -/

theorem le_mem_nhds (r : SPow) : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∈ 𝓝 r :=
  (isOpen_setOf_forall_finset A fun i => isOpen_Ici (r i)).mem_nhds fun _ _ => le_rfl

theorem below_mem_nhds {B : Finset ℕ} {r p : SPow} (hp : Rel A B r p) :
    {y : SPow | ∀ i ∈ A, i ∉ B → y i < p i} ∈ 𝓝 r := by
  refine (isOpen_setOf_forall_finset A (p := fun i a => i ∉ B → a < p i) fun i => ?_).mem_nhds
    fun i hi hiB => (hp i hi).2 hiB
  by_cases hiB : i ∈ B
  · simp only [hiB, not_true_eq_false, IsEmpty.forall_iff, ofPred_true, isOpen_univ]
  · have : {a : ℝₗ | i ∉ B → a < p i} = Iio (p i) := by ext a; simp only [hiB, not_false_eq_true,
      forall_const, mem_ofPred_eq, mem_Iio]
    rw [this]; exact isOpen_Iio

/-- If `r` is in the closure of every tail `⋃ β > β₀, S β`, then for one `B ⊆ A` it is in the
closure of every tail intersected with the piece `{y | Rel A B r y}`. -/
theorem exists_good_piece (A : Finset ℕ) (r : SPow) {ι : Type*} [LinearOrder ι] [Nonempty ι]
    (S : ι → Set SPow) (h : ∀ β₀, r ∈ closure (⋃ β > β₀, S β)) :
    ∃ B ∈ A.powerset, ∀ β₀, r ∈ closure (⋃ β > β₀, S β ∩ {y | Rel A B r y}) := by
  classical
  by_contra hno
  push Not at hno
  choose! g hg using hno
  obtain ⟨β, hβ⟩ := Finset.exists_le (A.powerset.image g)
  have hloc : ∀ B ∈ A.powerset, ∃ t ∈ 𝓝 r, ∀ y ∈ t, ∀ β' > g B, y ∈ S β' → ¬Rel A B r y := by
    intro B hB
    have := hg B hB
    rw [mem_closure_iff_nhds] at this
    push Not at this
    obtain ⟨t, ht, hte⟩ := this
    refine ⟨t, ht, fun y hyt β' hβ' hyS hyr => ?_⟩
    exact (hte.subset ⟨hyt, mem_iUnion₂.2 ⟨β', hβ', hyS, hyr⟩⟩ :)
  choose! t ht htd using hloc
  have hU : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∩ ⋂ B ∈ A.powerset, t B ∈ 𝓝 r :=
    inter_mem (le_mem_nhds r) ((Filter.biInter_finset_mem _).2 ht)
  obtain ⟨y, ⟨hyle, hyt⟩, hyS⟩ := mem_closure_iff_nhds.1 (h β) _ hU
  obtain ⟨β', hβ', hyS⟩ := mem_iUnion₂.1 hyS
  let B := A.filter fun i => r i = y i
  have hB : B ∈ A.powerset := Finset.mem_powerset.2 (Finset.filter_subset _ _)
  have hrel : Rel A B r y := Le.rel hyle
  refine htd B hB y (mem_iInter₂.1 hyt B hB) β' ?_ hyS hrel
  exact lt_of_le_of_lt (hβ _ (Finset.mem_image_of_mem g hB)) hβ'

/-- Two points of the same piece with increasing indices, the later one below the earlier one:
our replacement for the paper's monotone subsequences (Remark 5.3). -/
theorem pair_of_good_piece {B : Finset ℕ} {r : SPow} {ι : Type*} [LinearOrder ι] [Nonempty ι]
    {S : ι → Set SPow} (hB : ∀ β₀, r ∈ closure (⋃ β > β₀, S β ∩ {y | Rel A B r y})) :
    ∃ β₀ β₁, β₀ < β₁ ∧ ∃ p₀ ∈ S β₀, ∃ p₁ ∈ S β₁,
      Rel A B r p₀ ∧ Rel A B r p₁ ∧ Rel A B p₁ p₀ := by
  obtain ⟨β⟩ := ‹Nonempty ι›
  obtain ⟨p₀, -, hp₀⟩ := mem_closure_iff_nhds.1 (hB β) univ univ_mem
  obtain ⟨β₀, -, hp₀S, hp₀r⟩ := mem_iUnion₂.1 hp₀
  obtain ⟨p₁, hp₁V, hp₁⟩ := mem_closure_iff_nhds.1 (hB β₀) _ (below_mem_nhds hp₀r)
  obtain ⟨β₁, hβ₁, hp₁S, hp₁r⟩ := mem_iUnion₂.1 hp₁
  refine ⟨β₀, β₁, hβ₁, p₀, hp₀S, p₁, hp₁S, hp₀r, hp₁r, fun i hi => ⟨fun hiB => ?_, ?_⟩⟩
  · rw [← (hp₁r i hi).1 hiB, (hp₀r i hi).1 hiB]
  · exact hp₁V i hi

/-- Combination of `exists_good_piece` and `pair_of_good_piece`. -/
theorem pair_lemma (A : Finset ℕ) (r : SPow) {ι : Type*} [LinearOrder ι] [Nonempty ι]
    (S : ι → Set SPow) (h : ∀ β₀, r ∈ closure (⋃ β > β₀, S β)) :
    ∃ B ∈ A.powerset, ∃ β₀ β₁, β₀ < β₁ ∧ ∃ p₀ ∈ S β₀, ∃ p₁ ∈ S β₁,
      Rel A B r p₀ ∧ Rel A B r p₁ ∧ Rel A B p₁ p₀ := by
  obtain ⟨B, hB, hgood⟩ := exists_good_piece A r S h
  exact ⟨B, hB, pair_of_good_piece hgood⟩

/-- Near `r`, a set is closed discrete as soon as each of its pieces is. -/
theorem not_mem_closure_of_pieces {r : SPow} {Y : Set SPow}
    (h : ∀ B ∈ A.powerset, r ∉ closure (Y ∩ {y | Rel A B r y})) : r ∉ closure Y := by
  classical
  intro hr
  have hloc : ∀ B ∈ A.powerset, ∃ t ∈ 𝓝 r, ∀ y ∈ t, y ∈ Y → ¬Rel A B r y := by
    intro B hB
    have := h B hB
    rw [mem_closure_iff_nhds] at this
    push Not at this
    obtain ⟨t, ht, hte⟩ := this
    exact ⟨t, ht, fun y hyt hyY hyr => (hte.subset ⟨hyt, hyY, hyr⟩ :)⟩
  choose! t ht htd using hloc
  have hU : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∩ ⋂ B ∈ A.powerset, t B ∈ 𝓝 r :=
    inter_mem (le_mem_nhds r) ((Filter.biInter_finset_mem _).2 ht)
  obtain ⟨y, ⟨hyle, hyt⟩, hyY⟩ := mem_closure_iff_nhds.1 hr _ hU
  let B := A.filter fun i => r i = y i
  have hB : B ∈ A.powerset := Finset.mem_powerset.2 (Finset.filter_subset _ _)
  exact htd B hB y (mem_iInter₂.1 hyt B hB) hyY (Le.rel hyle)

/-! ### The sum metric on the coordinates in `A` -/

/-- The paper's `ρ_Σ`: the `ℓ¹` distance of the coordinates in `A`, computed in `ℝ`. -/
def rho (A : Finset ℕ) (x y : SPow) : ℝ := ∑ i ∈ A, |toReal (x i) - toReal (y i)|

theorem rho_comm (x y : SPow) : rho A x y = rho A y x := by
  simp only [rho]; exact Finset.sum_congr rfl fun i _ => abs_sub_comm _ _

theorem rho_triangle (x y z : SPow) : rho A x z ≤ rho A x y + rho A y z := by
  simp only [rho, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i _ => abs_sub_le _ _ _

theorem rho_nonneg (x y : SPow) : 0 ≤ rho A x y :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem rho_add {x y z : SPow} (h : Le A x y) (h' : Le A y z) :
    rho A x z = rho A x y + rho A y z := by
  simp only [rho, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i hi => ?_
  have h1 : toReal (x i) ≤ toReal (y i) := toReal_le_toReal.2 (h i hi)
  have h2 : toReal (y i) ≤ toReal (z i) := toReal_le_toReal.2 (h' i hi)
  rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]
  ring

theorem rho_le_left {x y z : SPow} (h : Le A x y) (h' : Le A y z) : rho A y z ≤ rho A x z := by
  rw [rho_add h h']; linarith [rho_nonneg (A := A) x y]

theorem rho_le_right {x y z : SPow} (h : Le A x y) (h' : Le A y z) : rho A x y ≤ rho A x z := by
  rw [rho_add h h']; linarith [rho_nonneg (A := A) y z]

theorem rho_pos {x y : SPow} (h : ¬EqOn A x y) : 0 < rho A x y := by
  simp only [EqOn, not_forall] at h
  obtain ⟨i, hi, hne⟩ := h
  refine Finset.sum_pos' (fun _ _ => abs_nonneg _) ⟨i, hi, abs_pos.2 (sub_ne_zero.2 ?_)⟩
  exact fun he => hne (toReal.injective he)

theorem rho_pos_of_lt (hA : A.Nonempty) {x y : SPow} (h : Lt A x y) : 0 < rho A x y := by
  refine rho_pos fun he => ?_
  obtain ⟨i, hi⟩ := hA
  exact (h i hi).ne (he i hi)

theorem continuous_rho_right (x : SPow) : Continuous fun y => rho A x y :=
  continuous_finsetSum _ fun i _ =>
    (continuous_const.sub (continuous_toReal.comp (continuous_apply i))).abs

theorem isOpen_rho_lt (x : SPow) (c : ℝ) : IsOpen {y : SPow | rho A x y < c} :=
  isOpen_lt (continuous_rho_right x) continuous_const

/-! ### Cubes -/

/-- A cube: coordinates `A`, rank `m`, corner `f`. Its points satisfy `f i ≤ p i < f i + 2⁻ᵐ`
for `i ∈ A`. -/
structure Cube where
  /-- The coordinates of the cube. -/
  A : Finset ℕ
  /-- The rank (side `2⁻ᵐ`). -/
  m : ℕ
  /-- The corner. -/
  f : SPow

namespace Cube

variable (K : Cube)

/-- The points of the cube (the paper's `Z̆`). -/
def Z : Set SPow := {p | ∀ i ∈ K.A, K.f i ≤ p i ∧ p i < K.f i + side K.m}

theorem isClopen_Z : IsClopen K.Z := by
  have : K.Z = ⋂ i ∈ K.A, (fun y : SPow => y i) ⁻¹' Ico (K.f i) (K.f i + side K.m) := by
    ext y; simp only [Z, mem_ofPred_eq, mem_iInter, mem_preimage, mem_Ico]
  rw [this]
  refine ⟨isClosed_biInter fun i _ => (isClopen_Ico _ _).isClosed.preimage (continuous_apply i),
    isOpen_biInter_finset fun i _ => (isOpen_Ico _ _).preimage (continuous_apply i)⟩

theorem isClosed_Z : IsClosed K.Z := K.isClopen_Z.isClosed

theorem isOpen_Z : IsOpen K.Z := K.isClopen_Z.isOpen

/-- The crown of `T`: points of the cube strictly above (on `A`) some point of `T`. -/
def crown (T : Set SPow) : Set SPow := {y | y ∈ K.Z ∧ ∃ t ∈ T, Lt K.A t y}

/-- The edge of `T`: the boundary of its crown. -/
def edge (T : Set SPow) : Set SPow := closure (K.crown T) \ K.crown T

/-- The bottom of `T`: the `Le`-minimal points of its edge. -/
def bottom (T : Set SPow) : Set SPow :=
  {x | x ∈ K.edge T ∧ ∀ y ∈ K.edge T, Le K.A y x → EqOn K.A y x}

variable {K}

theorem isOpen_crown (T : Set SPow) : IsOpen (K.crown T) := by
  have : K.crown T = K.Z ∩ ⋃ t ∈ T, {y | Lt K.A t y} := by
    ext y; simp only [crown, mem_ofPred_eq, mem_inter_iff, mem_iUnion, exists_prop]
  rw [this]
  exact K.isOpen_Z.inter (isOpen_biUnion fun t _ => isOpen_lt_left t)

theorem crown_subset_Z (T : Set SPow) : K.crown T ⊆ K.Z := fun _ h => h.1

theorem closure_crown_subset_Z (T : Set SPow) : closure (K.crown T) ⊆ K.Z :=
  closure_minimal (crown_subset_Z T) K.isClosed_Z

theorem edge_subset_closure (T : Set SPow) : K.edge T ⊆ closure (K.crown T) := fun _ h => h.1

theorem edge_subset_Z (T : Set SPow) : K.edge T ⊆ K.Z :=
  (edge_subset_closure T).trans (closure_crown_subset_Z T)

theorem bottom_subset_edge (T : Set SPow) : K.bottom T ⊆ K.edge T := fun _ h => h.1

theorem crown_mono {T T' : Set SPow} (h : T ⊆ T') : K.crown T ⊆ K.crown T' := by
  rintro y ⟨hy, t, ht, hty⟩; exact ⟨hy, t, h ht, hty⟩

/-- The paper's Remark 4.7(b). -/
theorem mem_crown_of_le {T : Set SPow} {x y : SPow} (hy : y ∈ K.crown T) (hyx : Le K.A y x)
    (hx : x ∈ K.Z) : x ∈ K.crown T := by
  obtain ⟨-, t, ht, hty⟩ := hy
  exact ⟨hx, t, ht, hty.trans_le hyx⟩

/-- The paper's Remark 4.7(e). -/
theorem subset_closure_crown {T : Set SPow} (hT : T ⊆ K.Z) : T ⊆ closure (K.crown T) := by
  intro q hq
  rw [mem_closure_iff_nhds]
  intro s hs
  have hV : {y : SPow | ∀ i ∈ K.A, y i < K.f i + side K.m} ∈ 𝓝 q :=
    (isOpen_setOf_forall_finset K.A fun i => isOpen_Iio).mem_nhds fun i hi => (hT hq i hi).2
  obtain ⟨M, hM⟩ := exists_box_subset (inter_mem hs hV)
  have hpos : 0 < side M / 2 := half_pos (side_pos M)
  have hlt : side M / 2 < side M := half_lt_self (side_pos M)
  let y : SPow := fun i => q i + side M / 2
  have hy : y ∈ box q M := fun i _ => ⟨by simp only [y]; linarith, by simp only [y]; linarith⟩
  obtain ⟨hys, hyV⟩ := hM hy
  refine ⟨y, hys, fun i hi => ⟨?_, hyV i hi⟩, q, hq, fun i _ => ?_⟩
  · have := (hT hq i hi).1; simp only [y]; linarith
  · simp only [y]; linarith

/-- The paper's Remark 4.7(h). -/
theorem closure_subset_closure_crown {T : Set SPow} (hT : T ⊆ K.Z) :
    closure T ⊆ closure (K.crown T) :=
  closure_minimal (subset_closure_crown hT) isClosed_closure

/-- The paper's Remark 4.7(f). -/
theorem subset_crown_of_inter_edge {T : Set SPow} (hT : T ⊆ K.Z) (h : T ∩ K.edge T = ∅) :
    T ⊆ K.crown T := by
  intro q hq
  by_contra hc
  exact (h.subset ⟨hq, subset_closure_crown hT hq, hc⟩ :)

/-- The paper's Remark 4.7(g). -/
theorem mem_edge_of_le {T : Set SPow} (hT : T ⊆ K.Z) {q y : SPow} (hq : q ∈ T)
    (hqy : Le K.A q y) (hy : y ∈ K.edge T) : q ∈ K.edge T :=
  ⟨subset_closure_crown hT hq, fun hc => hy.2 (mem_crown_of_le hc hqy (edge_subset_Z T hy))⟩

/-- The paper's Remark 4.7(i). -/
theorem not_mem_closure_of_bottom {T : Set SPow} (hT : T ⊆ K.Z) {p y : SPow}
    (hy : y ∈ K.bottom T) (hpy : Le K.A p y) (hne : ¬EqOn K.A p y) : p ∉ closure T := by
  intro hp
  have hpc := closure_subset_closure_crown hT hp
  have hpe : p ∈ K.edge T :=
    ⟨hpc, fun hc => hy.1.2 (mem_crown_of_le hc hpy (edge_subset_Z T hy.1))⟩
  exact hne (hy.2 p hpe hpy)

/-- The paper's Remark 4.7(j), with "`rank(q, N) = m`" weakened to `box q m ⊆ N q`. -/
theorem mem_of_lt_of_box {N : SPow → Set SPow} {Q : Set SPow}
    (hQZ : Q ⊆ K.Z) (hQb : IsBroom {i | i < K.m ∧ i ∉ K.A} Q) {q s : SPow} (hq : q ∈ Q)
    (hqN : box q K.m ⊆ N q) (hs : s ∈ Q) (hqs : Lt K.A q s) : s ∈ N q := by
  apply hqN
  intro i hi
  by_cases hiA : i ∈ K.A
  · refine ⟨(hqs i hiA).le, ?_⟩
    have h1 := (hQZ hs i hiA).2
    have h2 := (hQZ hq i hiA).1
    linarith
  · rw [hQb s hs q hq i ⟨hi, hiA⟩]
    exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos _)⟩

/-! ### Dependence on the coordinates in `A` only -/

/-- A set depends only on the coordinates in `K.A`. -/
def Sat (K : Cube) (C : Set SPow) : Prop := ∀ y ∈ C, ∀ y', EqOn K.A y y' → y' ∈ C

theorem sat_Z : K.Sat K.Z := by
  intro y hy y' he i hi
  rw [← he i hi]; exact hy i hi

theorem sat_crown (T : Set SPow) : K.Sat (K.crown T) := by
  rintro y ⟨hy, t, ht, hty⟩ y' he
  refine ⟨sat_Z y hy y' he, t, ht, fun i hi => ?_⟩
  rw [← he i hi]; exact hty i hi

theorem Sat.closure {C : Set SPow} (hC : K.Sat C) : K.Sat (closure C) := by
  classical
  intro y hy y' he
  rw [mem_closure_iff_nhds] at hy ⊢
  intro s hs
  obtain ⟨M, hM⟩ := exists_box_subset hs
  obtain ⟨c, hcb, hcC⟩ := hy _ (box_mem_nhds y M)
  let c' : SPow := fun i => if i ∈ K.A then c i else y' i
  have hc' : c' ∈ C := hC c hcC c' fun i hi => by simp only [hi, ↓reduceIte, c']
  refine ⟨c', hM fun i hi => ?_, hc'⟩
  by_cases hiA : i ∈ K.A
  · simp only [c', hiA, ite_true]; rw [← he i hiA]; exact hcb i hi
  · simp only [c', hiA, ite_false]; exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos _)⟩

theorem Sat.diff {C C' : Set SPow} (hC : K.Sat C) (hC' : K.Sat C') : K.Sat (C \ C') :=
  fun y hy y' he => ⟨hC y hy.1 y' he, fun h => hy.2 (hC' y' h y he.symm)⟩

theorem sat_edge (T : Set SPow) : K.Sat (K.edge T) :=
  (sat_crown T).closure.diff (sat_crown T)

theorem sat_bottom (T : Set SPow) : K.Sat (K.bottom T) := by
  intro x hx x' he
  refine ⟨sat_edge T x hx.1 x' he, fun y hy hyx => ?_⟩
  have h1 : Le K.A y x := fun i hi => (hyx i hi).trans_eq (he i hi).symm
  have := hx.2 y hy h1
  exact fun i hi => (this i hi).trans (he i hi)

end Cube

end TopologyByExample.Patrakeev

end
end _Consolidated_002

-- Source: TbeOp0219/Lemma410.lean
section _Consolidated_003

/-!
# Patrakeev's Lemma 4.10

Let `K` be a cube with nonempty coordinate set `A`, and `Q` a subset of the cube on which all
points agree on the coordinates `< m` outside `A`, with `box q m ⊆ N q` for `q ∈ Q`. If `Q` lies in
its own crown and no point of the closure of `Q` is in the bottom of `Q`, then `N` is correct on
`Q`: some closed discrete `E ⊆ Q` has `Q ⊆ ⋃ e ∈ E, N e` (`lemma_4_10`).

The proof follows the paper. A countable family `p i` of points of `Q` has cones covering the crown
of `Q` (the Euclidean topology is second countable). Then `q i ∈ Q` is chosen below `p i`, not
weakly-but-not-strictly below any earlier `q j`, and with every point of `Q` strictly below `q i`
within `1/(i+1)` of it. Where the paper builds `q i` by a recursion `u₀, u₁, …` that steps down
only while some earlier `q j` is in the way, we take a strictly descending chain
`v₀ = t′, v₁, …, vᵢ` in `Q` and choose a good `v_k` by counting: each earlier `q j` is in the way of
at most one `v_k`. The closed discreteness argument replaces subsequences by
`exists_good_piece`.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Lemma 4.10 and its proof in
  Section 5. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- Countably many points of `Q` whose strict upper cones (on `A`) cover those of all of `Q`. -/
theorem exists_countable_lt_cover (A : Finset ℕ) (Q : Set SPow) :
    ∃ S ⊆ Q, S.Countable ∧ ∀ y, (∃ t ∈ Q, Lt A t y) → ∃ p ∈ S, Lt A p y := by
  let U : Q → Set (ℕ → ℝ) := fun p => {z | ∀ i ∈ A, toReal ((p : SPow) i) < z i}
  have hU : ∀ p, IsOpen (U p) := by
    intro p
    have : U p = ⋂ i ∈ A, (fun z : ℕ → ℝ => z i) ⁻¹' Ioi (toReal ((p : SPow) i)) := by
      ext z; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_Ioi, U]
    rw [this]
    exact isOpen_biInter_finset fun i _ => isOpen_Ioi.preimage (continuous_apply i)
  obtain ⟨T, hT, hTU⟩ := TopologicalSpace.isOpen_iUnion_countable U hU
  refine ⟨Subtype.val '' T, by rintro _ ⟨p, -, rfl⟩; exact p.property, hT.image _, ?_⟩
  rintro y ⟨t, ht, hty⟩
  have hz : (fun i => toReal (y i)) ∈ ⋃ p, U p :=
    mem_iUnion.2 ⟨⟨t, ht⟩, fun i hi => toReal_lt_toReal.2 (hty i hi)⟩
  rw [← hTU] at hz
  obtain ⟨p, hpT, hp⟩ := mem_iUnion₂.1 hz
  exact ⟨p, ⟨p, hpT, rfl⟩, fun i hi => toReal_lt_toReal.1 (hp i hi)⟩

theorem rho_self (A : Finset ℕ) (x : SPow) : rho A x x = 0 := by simp only [rho, sub_self,
    abs_zero, Finset.sum_const_zero]

namespace Cube

variable {K : Cube}

/-- One step of the construction of the sequence `q` in Lemma 4.10. -/
theorem exists_next {Q : Set SPow} (hQZ : Q ⊆ K.Z) (hc : Q ⊆ K.crown Q) {p : SPow}
    (hp : p ∈ K.crown Q) (i : ℕ) (prev : ℕ → SPow) :
    ∃ q ∈ Q, Lt K.A q p ∧ (∀ j < i, Le K.A q (prev j) → Lt K.A q (prev j)) ∧
      ∀ s ∈ Q, Lt K.A s q → rho K.A s q < 1 / (i + 1) := by
  classical
  obtain ⟨-, t, ht, htp⟩ := hp
  let V : Set ℝ := (fun s => rho K.A s p) '' {s | s ∈ Q ∧ Lt K.A s p}
  have hVne : V.Nonempty := ⟨_, t, ⟨ht, htp⟩, rfl⟩
  have hVbdd : BddAbove V := by
    refine ⟨rho K.A K.f p, ?_⟩
    rintro _ ⟨s, ⟨hs, hsp⟩, rfl⟩
    exact rho_le_left (fun i hi => (hQZ hs i hi).1) hsp.le
  have hi1 : (0 : ℝ) < 1 / (i + 1) := by positivity
  obtain ⟨_, ⟨t', ⟨ht', ht'p⟩, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hVne
    (sub_lt_self (sSup V) hi1)
  -- a strictly descending chain in `Q`
  have hdown : ∀ x : Q, ∃ y : Q, Lt K.A (y : SPow) x := by
    rintro ⟨x, hx⟩
    obtain ⟨-, y, hy, hyx⟩ := hc hx
    exact ⟨⟨y, hy⟩, hyx⟩
  choose g hg using hdown
  let v : ℕ → Q := fun k => g^[k] ⟨t', ht'⟩
  have hv_succ : ∀ k, v (k + 1) = g (v k) := fun k => Function.iterate_succ_apply' g k _
  have hv_lt : ∀ k k', k < k' → Lt K.A (v k' : SPow) (v k) := by
    intro k k' hkk'
    induction k', hkk' using Nat.le_induction with
    | base => rw [hv_succ]; exact hg _
    | succ k' _ ih => rw [hv_succ]; exact (hg _).trans ih
  have hv_le : ∀ k, Le K.A (v k : SPow) t' := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact fun _ _ => le_rfl
    · exact (hv_lt 0 k hk).le
  -- a good element of the chain
  let bad : ℕ → ℕ → Prop := fun k j =>
    Le K.A (v k : SPow) (prev j) ∧ ¬Lt K.A (v k : SPow) (prev j)
  have hbad_unique : ∀ j k k', bad k j → bad k' j → k = k' := by
    intro j k k' hk hk'
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hk'.2 ((hv_lt k k' h).trans_le hk.1)
    · exact hk.2 ((hv_lt k' k h).trans_le hk'.1)
  have hgood : ∃ k ∈ Finset.range (i + 1), ∀ j < i, ¬bad k j := by
    by_contra hno
    push Not at hno
    choose! J hJ hJbad using hno
    have hmaps : ∀ k ∈ Finset.range (i + 1), J k ∈ Finset.range i :=
      fun k hk => Finset.mem_range.2 (hJ k hk)
    have hinj : Set.InjOn J (Finset.range (i + 1) : Set ℕ) := by
      intro k hk k' hk' he
      exact hbad_unique (J k) k k' (hJbad k hk) (he ▸ hJbad k' hk')
    have := Finset.card_le_card_of_injOn J hmaps hinj
    simp only [Finset.card_range, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
  obtain ⟨k, -, hk⟩ := hgood
  refine ⟨v k, (v k).property, (hv_le k).trans_lt ht'p, fun j hj hle => ?_, fun s hs hsq => ?_⟩
  · by_contra hnlt; exact hk j hj ⟨hle, hnlt⟩
  · have hst' : Le K.A s t' := (hsq.le).trans (hv_le k)
    have hsp : Lt K.A s p := hst'.trans_lt ht'p
    have hsV : rho K.A s p ≤ sSup V := le_csSup hVbdd ⟨s, ⟨hs, hsp⟩, rfl⟩
    have hadd := rho_add hst' ht'p.le
    have hle := rho_le_right hsq.le (hv_le k)
    linarith

/-- **Patrakeev's Lemma 4.10.** -/
theorem lemma_4_10 (hA : K.A.Nonempty) {N : SPow → Set SPow} {Q : Set SPow} (hQZ : Q ⊆ K.Z)
    (hQb : IsBroom {i | i < K.m ∧ i ∉ K.A} Q) (hQN : ∀ q ∈ Q, box q K.m ⊆ N q)
    (hc : Q ⊆ K.crown Q) (hd : closure Q ∩ K.bottom Q = ∅) :
    ∃ E ⊆ Q, IsClosedDiscrete E ∧ Q ⊆ ⋃ e ∈ E, N e := by
  classical
  rcases Q.eq_empty_or_nonempty with rfl | ⟨q₀, hq₀⟩
  · exact ⟨∅, subset_rfl, isClosedDiscrete_empty, empty_subset _⟩
  obtain ⟨S, hSQ, hSc, hScov⟩ := exists_countable_lt_cover K.A Q
  have hSne : S.Nonempty := by
    obtain ⟨-, t, ht, htq⟩ := hc hq₀
    obtain ⟨p, hp, -⟩ := hScov q₀ ⟨t, ht, htq⟩
    exact ⟨p, hp⟩
  obtain ⟨p, rfl⟩ := hSc.exists_eq_range hSne
  have hpc : ∀ i, p i ∈ K.crown Q := fun i => hc (hSQ ⟨i, rfl⟩)
  choose nxt hnxtQ hnxtp hnxt2 hnxt3 using fun i prev => exists_next hQZ hc (hpc i) i prev
  -- the sequence `q`
  let F : ℕ → ℕ → SPow := fun k => Nat.rec (fun _ => q₀)
    (fun i Fi => Function.update Fi i (nxt i Fi)) k
  have hF_succ : ∀ k, F (k + 1) = Function.update (F k) k (nxt k (F k)) := fun _ => rfl
  let q : ℕ → SPow := fun i => F (i + 1) i
  have hFq : ∀ k j, j < k → F k j = q j := by
    intro k
    induction k with
    | zero => intro j hj; omega
    | succ k ih =>
      intro j hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · rw [hF_succ, Function.update_of_ne hj.ne, ih j hj]
      · rfl
  have hq_def : ∀ i, q i = nxt i (F i) := fun i => by
    simp only [q, hF_succ, Function.update_self]
  have hqQ : ∀ i, q i ∈ Q := fun i => hq_def i ▸ hnxtQ _ _
  have hq1 : ∀ i, Lt K.A (q i) (p i) := fun i => hq_def i ▸ hnxtp _ _
  have hq2 : ∀ i, ∀ j < i, Le K.A (q i) (q j) → Lt K.A (q i) (q j) := by
    intro i j hj
    have := hnxt2 i (F i) j hj
    rw [hFq i j hj, ← hq_def] at this
    exact this
  have hq3 : ∀ i, ∀ s ∈ Q, Lt K.A s (q i) → rho K.A s (q i) < 1 / (i + 1) := by
    intro i; rw [hq_def]; exact hnxt3 _ _
  refine ⟨range q, by rintro _ ⟨i, rfl⟩; exact hqQ i, ?_, ?_⟩
  swap
  · -- covering
    intro y hy
    obtain ⟨-, t, ht, hty⟩ := hc hy
    obtain ⟨_, ⟨i, rfl⟩, hpy⟩ := hScov y ⟨t, ht, hty⟩
    exact mem_iUnion₂.2 ⟨q i, ⟨i, rfl⟩,
      mem_of_lt_of_box hQZ hQb (hqQ i) (hQN _ (hqQ i)) hy ((hq1 i).trans hpy)⟩
  -- closed discreteness
  intro r hr
  have htail : ∀ n : ℕ, r ∈ closure (⋃ i > n, ({q i} : Set SPow)) := by
    intro n
    have hsub : range q \ {r} ⊆
        (((Finset.range (n + 1)).image q : Set SPow) \ {r}) ∪ ⋃ i > n, ({q i} : Set SPow) := by
      rintro _ ⟨⟨i, rfl⟩, hir⟩
      by_cases hin : i ≤ n
      · exact Or.inl ⟨Finset.mem_coe.2 (Finset.mem_image_of_mem q
          (Finset.mem_range.2 (Nat.lt_succ_of_le hin))), hir⟩
      · exact Or.inr (mem_iUnion₂.2 ⟨i, (not_le.1 hin : n < i), rfl⟩)
    have h1 := closure_mono hsub hr
    rw [closure_union] at h1
    rcases h1 with h1 | h1
    · have hcl : IsClosed (((Finset.range (n + 1)).image q : Set SPow) \ {r}) :=
        ((Finset.finite_toSet _).sdiff).isClosed
      rw [hcl.closure_eq] at h1
      exact absurd rfl h1.2
    · exact h1
  obtain ⟨B, hB, hgood⟩ := exists_good_piece K.A r (fun i => ({q i} : Set SPow)) htail
  have hBe : B = ∅ := by
    by_contra hne
    obtain ⟨j, hj⟩ := Finset.ne_empty_iff_nonempty.1 hne
    have hjA : j ∈ K.A := Finset.mem_powerset.1 hB hj
    obtain ⟨β₀, β₁, hβ, _, rfl, _, rfl, -, -, hrel⟩ := pair_of_good_piece hgood
    have := hq2 β₁ β₀ hβ hrel.le
    exact (this j hjA).ne ((hrel j hjA).1 hj)
  subst hBe
  have hgood' : ∀ n, ∀ U ∈ 𝓝 r, ∃ i > n, q i ∈ U ∧ Lt K.A r (q i) := by
    intro n U hU
    obtain ⟨y, hyU, hy⟩ := mem_closure_iff_nhds.1 (hgood n) U hU
    obtain ⟨i, hi, rfl, hir⟩ := mem_iUnion₂.1 hy
    exact ⟨i, hi, hyU, rel_empty_iff.1 hir⟩
  have hrQ : r ∈ closure Q :=
    closure_mono (fun _ h => by obtain ⟨⟨i, rfl⟩, -⟩ := h; exact hqQ i) hr
  have hrcrown : r ∉ K.crown Q := by
    rintro ⟨-, s, hs, hsr⟩
    have hpos := rho_pos_of_lt hA hsr
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    obtain ⟨i, hi, -, hri⟩ := hgood' n univ univ_mem
    have h3 := hq3 i s hs (hsr.trans hri)
    have h4 := rho_le_right hsr.le hri.le
    have h5 : (1 : ℝ) / (i + 1) ≤ 1 / (n + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hi.le)
    linarith
  have hredge : r ∈ K.edge Q := ⟨closure_mono hc hrQ, hrcrown⟩
  have hrbot : r ∉ K.bottom Q := fun h => (hd.subset ⟨hrQ, h⟩ :)
  simp only [bottom, mem_ofPred_eq, not_and, not_forall] at hrbot
  obtain ⟨y, hy, hyr, hyne⟩ := hrbot hredge
  have hε : 0 < rho K.A y r / 3 := by have := rho_pos hyne; positivity
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hU : {x | rho K.A r x < rho K.A y r / 3} ∈ 𝓝 r :=
    (isOpen_rho_lt r _).mem_nhds (by simp only [mem_ofPred_eq, rho_self]; exact hε)
  obtain ⟨i, hi, hqiU, hri⟩ := hgood' n _ hU
  have hyq : Lt K.A y (q i) := hyr.trans_lt hri
  obtain ⟨z, ⟨hzy, hzq⟩, hzc⟩ := mem_closure_iff.1 (edge_subset_closure Q hy)
    ({z | rho K.A y z < rho K.A y r / 3} ∩ {z | Lt K.A z (q i)})
    ((isOpen_rho_lt y _).inter (isOpen_lt_right (q i)))
    ⟨by simp only [mem_ofPred_eq, rho_self]; exact hε, hyq⟩
  obtain ⟨-, s, hs, hsz⟩ := hzc
  have h3 := hq3 i s hs (hsz.trans hzq)
  have h4 := rho_le_left hsz.le hzq.le
  have h5 : (1 : ℝ) / (i + 1) ≤ 1 / (n + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hi.le)
  have ht1 := rho_triangle (A := K.A) y z r
  have ht2 := rho_triangle (A := K.A) z (q i) r
  have hc' : rho K.A (q i) r = rho K.A r (q i) := rho_comm _ _
  simp only [mem_ofPred_eq] at hqiU hzy
  linarith

end Cube

end TopologyByExample.Patrakeev

end
end _Consolidated_003

-- Source: TbeOp0219/Lemma55.lean
section _Consolidated_004

/-!
# Patrakeev's Lemma 5.5 and the statement of Proposition 3.5

`Star N P l` is the statement of Patrakeev's Proposition 3.5 for coordinate sets `A` of
cardinality `l` (the paper's `✪(φ, n, P, l)`), with "`rank(r, φ) = m`" replaced by the weaker
`box r m ⊆ N r`: for every `m`, every `A ⊆ {0, …, m-1}` with `|A| = l` and every closed
`({0, …, m-1} \ A)`-broom `R ⊆ P`, some closed discrete `D ⊆ R` has `N`-neighbourhoods covering
every `r ∈ R` with `box r m ⊆ N r`.

`lemma_5_5` is the paper's Lemma 5.5: under the reverse induction hypothesis, the part of the
closure of `T` in the bottom of `T` is covered by a closed discrete subset of itself. As in the
paper, the bottom is split into the fibres of the points with given coordinates on `A`; each
fibre is a closed `{0, …, m-1}`-broom inside `P`, to which the reverse induction hypothesis
applies. The closed discreteness argument uses pieces instead of subsequences.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notation 4.8 and Lemma 5.5
  with its proof in Section 6. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The statement of Proposition 3.5 for coordinate sets of cardinality `l`. -/
def Star (N : SPow → Set SPow) (P : Set SPow) (l : ℕ) : Prop :=
  ∀ (m : ℕ) (A : Finset ℕ), A.card = l → (∀ i ∈ A, i < m) → ∀ R ⊆ P, IsClosed R →
    IsBroom {i | i < m ∧ i ∉ A} R →
    ∃ D ⊆ R, IsClosedDiscrete D ∧ ∀ r ∈ R, box r m ⊆ N r → r ∈ ⋃ d ∈ D, N d

theorem mem_closure_inter_of_mem_nhds {X : Type*} [TopologicalSpace X] {Y V : Set X} {r : X}
    (hr : r ∈ closure Y) (hV : V ∈ 𝓝 r) : r ∈ closure (Y ∩ V) := by
  rw [mem_closure_iff_nhds] at hr ⊢
  intro t ht
  obtain ⟨y, ⟨hyt, hyV⟩, hyY⟩ := hr (t ∩ V) (inter_mem ht hV)
  exact ⟨y, hyt, hyY, hyV⟩

theorem isClosed_eqOn (A : Finset ℕ) (x : SPow) : IsClosed {y : SPow | EqOn A y x} := by
  have : {y : SPow | EqOn A y x} = ⋂ i ∈ A, (fun y : SPow => y i) ⁻¹' {x i} := by
    ext y; simp only [EqOn, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [this]
  exact isClosed_biInter fun i _ => isClosed_singleton.preimage (continuous_apply i)

/-- If `r` is in the closure of `Y`, some piece of `Y` at `r` has `r` in its closure. -/
theorem exists_piece_of_mem_closure {A : Finset ℕ} {r : SPow} {Y : Set SPow}
    (hr : r ∈ closure Y) : ∃ B ∈ A.powerset, r ∈ closure (Y ∩ {y | Rel A B r y}) := by
  by_contra h
  push Not at h
  exact not_mem_closure_of_pieces h hr

namespace Cube

variable {K : Cube}

/-- **Patrakeev's Lemma 5.5.** -/
theorem lemma_5_5 {N : SPow → Set SPow} {n : ℕ} {P : Set SPow} (hP : IsClosed P)
    (hRIH : RIH N n P) (hnm : n < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) :
    ∃ G, IsClosedDiscrete G ∧ G ⊆ closure T ∩ K.bottom T ∧
      closure T ∩ K.bottom T ⊆ ⋃ g ∈ G, N g := by
  classical
  let fib : SPow → Set SPow := fun x => closure T ∩ {y | EqOn K.A y x}
  let 𝒬 : Set (Set SPow) := fib '' K.bottom T
  have hfib : ∀ Q ∈ 𝒬, Correct N Q := by
    rintro _ ⟨x, -, rfl⟩
    refine hRIH K.m hnm _ (inter_subset_left.trans (closure_minimal hTP hP))
      (isClosed_closure.inter (isClosed_eqOn _ _)) ?_
    intro p hp q hq i hi
    by_cases hiA : i ∈ K.A
    · rw [hp.2 i hiA, hq.2 i hiA]
    · exact hTb.closure p hp.1 q hq.1 i ⟨hi, hiA⟩
  choose! G' hG'Q hG'cd hG'cov using hfib
  have hfib_eq : ∀ x x', EqOn K.A x x' → fib x = fib x' := by
    intro x x' he
    ext y
    simp only [fib, mem_inter_iff, mem_ofPred_eq]
    exact and_congr_right fun _ =>
      ⟨fun h i hi => (h i hi).trans (he i hi), fun h i hi => (h i hi).trans (he i hi).symm⟩
  have hfib_bot : ∀ x ∈ K.bottom T, fib x ⊆ closure T ∩ K.bottom T :=
    fun x hx y hy => ⟨hy.1, sat_bottom T x hx y (EqOn.symm hy.2)⟩
  refine ⟨⋃ Q ∈ 𝒬, G' Q, ?_, ?_, ?_⟩
  rotate_left
  · rintro y hy
    obtain ⟨Q, ⟨x, hx, rfl⟩, hyQ⟩ := mem_iUnion₂.1 hy
    exact hfib_bot x hx (hG'Q _ ⟨x, hx, rfl⟩ hyQ)
  · rintro y ⟨hyT, hyb⟩
    have hy : y ∈ fib y := ⟨hyT, fun _ _ => rfl⟩
    obtain ⟨d, hd, hyd⟩ := mem_iUnion₂.1 (hG'cov _ ⟨y, hyb, rfl⟩ hy)
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨_, ⟨y, hyb, rfl⟩, hd⟩, hyd⟩
  -- closed discreteness
  intro r hr
  refine not_mem_closure_of_pieces (A := K.A) (fun B _ hrB => ?_) hr
  obtain ⟨p₀, -, ⟨hp₀G, -⟩, hp₀r⟩ := mem_closure_iff_nhds.1 hrB univ univ_mem
  obtain ⟨Q₀, ⟨x₀, hx₀, rfl⟩, hp₀Q⟩ := mem_iUnion₂.1 hp₀G
  have hp₀b : p₀ ∈ K.bottom T := hfib_bot x₀ hx₀ (hG'Q _ ⟨x₀, hx₀, rfl⟩ hp₀Q) |>.2
  have hQ₀ : fib p₀ ∈ 𝒬 := ⟨p₀, hp₀b, rfl⟩
  apply hG'cd (fib p₀) hQ₀ r
  refine closure_mono ?_ (mem_closure_inter_of_mem_nhds hrB (below_mem_nhds hp₀r))
  rintro y ⟨⟨⟨hyG, hyr⟩, hyB⟩, hyV⟩
  refine ⟨?_, hyr⟩
  obtain ⟨Q, ⟨x, hx, rfl⟩, hyQ⟩ := mem_iUnion₂.1 hyG
  have hyx : EqOn K.A y x := (hG'Q _ ⟨x, hx, rfl⟩ hyQ).2
  have hyb : y ∈ K.bottom T := sat_bottom T x hx y hyx.symm
  have hyp₀ : Rel K.A B y p₀ := fun i hi =>
    ⟨fun hiB => ((hyB i hi).1 hiB).symm.trans ((hp₀r i hi).1 hiB), hyV i hi⟩
  have he : EqOn K.A y p₀ := hp₀b.2 y hyb.1 hyp₀.le
  have : fib x = fib p₀ := hfib_eq x p₀ fun i hi => ((hyx i hi).symm.trans (he i hi))
  rw [← this]
  exact hyQ

end Cube

end TopologyByExample.Patrakeev

end
end _Consolidated_004

-- Source: TbeOp0219/Lemma54.lean
section _Consolidated_005

/-!
# Patrakeev's Lemmas 6.4, 6.5 and 5.4: facets of the edge

For `T` in a cube `K`, a point `x` of the edge of `T` is `B`-*mobile* if some point `y` of the
edge has `y ⊑_B x`; the `B`-*facet* through `w` consists of the edge points that agree with `w`
on `B`, are `B`-mobile, and are `E`-mobile for no proper subset `E ⊂ B`.

* `mem_facet_self` (Lemma 6.4): every edge point lies in a facet with nonempty `B`;
* `lemma_6_5` (Lemma 6.5): under the induction hypothesis on `|A|`, the points of `T` in a facet
  are covered by a closed discrete subset of the closure of those points (the closure is a
  `({0, …, m-1} \ (A \ B))`-broom, to which the induction hypothesis applies);
* `lemma_5_4` (Lemma 5.4): the same for the points of `T` in the edge of `T`.

The facets are indexed by `B` and by points `w`; to keep the union of the chosen sets closed
discrete we choose one set per facet, normalising `w` off `B`. The closed discreteness argument of
Lemma 5.4 follows the paper with pieces in place of subsequences; to keep the paper's set `D`
fixed we split the points by the piece in which they are approximated.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notations 6.1–6.2,
  Remark 6.3, Lemmas 6.4, 6.5 (Section 7) and Lemma 5.4 (Section 6). Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

namespace Cube

variable (K : Cube)

/-- `x` is `B`-mobile (for `T`): `x` is in the edge and some edge point `y` has `y ⊑_B x`. -/
def Mobile (T : Set SPow) (B : Finset ℕ) (x : SPow) : Prop :=
  x ∈ K.edge T ∧ ∃ y ∈ K.edge T, Rel K.A B y x

/-- The `B`-facet through `w`. -/
def facet (T : Set SPow) (B : Finset ℕ) (w : SPow) : Set SPow :=
  {x | x ∈ K.edge T ∧ EqOn B x w ∧ K.Mobile T B x ∧ ∀ E ⊂ B, ¬K.Mobile T E x}

variable {K}

theorem facet_subset_edge (T : Set SPow) (B : Finset ℕ) (w : SPow) :
    K.facet T B w ⊆ K.edge T := fun _ h => h.1

theorem facet_congr (T : Set SPow) (B : Finset ℕ) {w w' : SPow} (h : EqOn B w w') :
    K.facet T B w = K.facet T B w' := by
  ext x
  simp only [facet, mem_ofPred_eq]
  refine and_congr_right fun _ => and_congr_left fun _ => ?_
  exact ⟨fun hx i hi => (hx i hi).trans (h i hi), fun hx i hi => (hx i hi).trans (h i hi).symm⟩

/-- The closed plane through `w` parallel to the coordinates outside `B`. -/
theorem facet_subset_plane (T : Set SPow) (B : Finset ℕ) (w : SPow) :
    K.facet T B w ⊆ K.Z ∩ {y | EqOn B y w} :=
  fun _ hx => ⟨edge_subset_Z T hx.1, hx.2.1⟩

theorem isClosed_plane (B : Finset ℕ) (w : SPow) : IsClosed (K.Z ∩ {y | EqOn B y w}) :=
  K.isClosed_Z.inter (isClosed_eqOn B w)

/-- **Patrakeev's Lemma 6.4.** -/
theorem mem_facet_self {T : Set SPow} {x : SPow} (hx : x ∈ K.edge T) :
    ∃ B ∈ K.A.powerset, B.Nonempty ∧ x ∈ K.facet T B x := by
  classical
  let bset : SPow → Finset ℕ := fun y => K.A.filter fun i => y i = x i
  let 𝓑 := K.A.powerset.filter fun B => ∃ y ∈ K.edge T, Le K.A y x ∧ bset y = B
  have hne : 𝓑.Nonempty :=
    ⟨bset x, Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _),
      x, hx, fun _ _ => le_rfl, rfl⟩⟩
  obtain ⟨B, hB, hmin⟩ := 𝓑.exists_min_image Finset.card hne
  obtain ⟨hBA, y', hy', hy'x, rfl⟩ := Finset.mem_filter.1 hB
  have hrel : Rel K.A (bset y') y' x := Le.rel hy'x
  refine ⟨bset y', hBA, ?_, hx, fun _ _ => rfl, ⟨hx, y', hy', hrel⟩, ?_⟩
  · rw [← Finset.ne_empty_iff_nonempty]
    intro he
    rw [he, rel_empty_iff] at hrel
    obtain ⟨z, hz, hzx⟩ := exists_lt_of_mem_closure (edge_subset_closure T hy') hrel
    exact hx.2 (mem_crown_of_le hz hzx.le (edge_subset_Z T hx))
  · rintro E hE ⟨-, y, hy, hyx⟩
    have hEA : E ⊆ K.A := hE.subset.trans (Finset.mem_powerset.1 hBA)
    have hbE : bset y = E := by
      ext i
      simp only [bset, Finset.mem_filter]
      constructor
      · rintro ⟨hiA, heq⟩
        by_contra hiE
        exact ((hyx i hiA).2 hiE).ne heq
      · intro hiE
        exact ⟨hEA hiE, (hyx i (hEA hiE)).1 hiE⟩
    have hmem : bset y ∈ 𝓑 :=
      Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _), y, hy, hyx.le, rfl⟩
    have := hmin _ hmem
    rw [hbE] at this
    exact absurd (Finset.card_lt_card hE) (not_lt.2 this)

/-- **Patrakeev's Lemma 6.5.** -/
theorem lemma_6_5 {N : SPow → Set SPow} {P : Set SPow} (hP : IsClosed P) {l : ℕ}
    (hIH : ∀ k < l, Star N P k) (hl : K.A.card = l) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) (hTN : ∀ t ∈ T, box t K.m ⊆ N t)
    {B : Finset ℕ} (hBA : B ⊆ K.A) (hB : B.Nonempty) (w : SPow) :
    ∃ H, IsClosedDiscrete H ∧ H ⊆ closure (T ∩ K.facet T B w) ∧
      T ∩ K.facet T B w ⊆ ⋃ h ∈ H, N h := by
  classical
  let R := closure (T ∩ K.facet T B w)
  have hRP : R ⊆ P := closure_minimal (inter_subset_left.trans hTP) hP
  have hRpl : R ⊆ K.Z ∩ {y | EqOn B y w} :=
    closure_minimal (inter_subset_right.trans (facet_subset_plane T B w)) (isClosed_plane B w)
  have hRT : R ⊆ closure T := closure_mono inter_subset_left
  have hRb : IsBroom {i | i < K.m ∧ i ∉ K.A \ B} R := by
    intro p hp q hq i ⟨hi, hiC⟩
    by_cases hiB : i ∈ B
    · rw [(hRpl hp).2 i hiB, (hRpl hq).2 i hiB]
    · have hiA : i ∉ K.A := fun hiA => hiC (Finset.mem_sdiff.2 ⟨hiA, hiB⟩)
      exact hTb.closure p (hRT hp) q (hRT hq) i ⟨hi, hiA⟩
  have hcard : (K.A \ B).card < l := hl ▸ Finset.card_lt_card (Finset.sdiff_ssubset hBA hB)
  obtain ⟨D, hDR, hD, hcov⟩ := hIH _ hcard K.m (K.A \ B) rfl
    (fun i hi => hAm i (Finset.mem_sdiff.1 hi).1) R hRP isClosed_closure hRb
  exact ⟨D, hD, hDR, fun t ht => hcov t (subset_closure ht) (hTN t ht.1)⟩

/-- **Patrakeev's Lemma 5.4.** -/
theorem lemma_5_4 {N : SPow → Set SPow} {P : Set SPow} (hP : IsClosed P) {l : ℕ}
    (hIH : ∀ k < l, Star N P k) (hl : K.A.card = l) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) (hTN : ∀ t ∈ T, box t K.m ⊆ N t) :
    ∃ F, IsClosedDiscrete F ∧ F ⊆ closure (T ∩ K.edge T) ∧ T ∩ K.edge T ⊆ ⋃ f ∈ F, N f := by
  classical
  let nrm : Finset ℕ → SPow → SPow := fun B w i => if i ∈ B then w i else 0
  have hnrm : ∀ B w, EqOn B (nrm B w) w := by intro B w i hi; simp only [hi, ↓reduceIte, nrm]
  choose! H hHcd hHsub hHcov using fun B (hBA : B ⊆ K.A) (hB : B.Nonempty) w =>
    lemma_6_5 hP hIH hl hAm hTP hTb hTN hBA hB w
  let 𝓑 := K.A.powerset.filter Finset.Nonempty
  have h𝓑 : ∀ B ∈ 𝓑, B ⊆ K.A ∧ B.Nonempty := fun B hB =>
    ⟨Finset.mem_powerset.1 (Finset.mem_filter.1 hB).1, (Finset.mem_filter.1 hB).2⟩
  let FB : Finset ℕ → Set SPow := fun B => ⋃ w, H B (nrm B w)
  have hFBplane : ∀ B ∈ 𝓑, ∀ w, ∀ p ∈ H B (nrm B w), EqOn B p (nrm B w) := by
    intro B hB w p hp
    have := closure_minimal (inter_subset_right.trans (facet_subset_plane T B (nrm B w)))
      (isClosed_plane B (nrm B w)) (hHsub B (h𝓑 B hB).1 (h𝓑 B hB).2 _ hp)
    exact this.2
  refine ⟨⋃ B ∈ 𝓑, FB B, ?_, ?_, ?_⟩
  rotate_left
  · intro p hp
    obtain ⟨B, hB, hp⟩ := mem_iUnion₂.1 hp
    obtain ⟨w, hp⟩ := mem_iUnion.1 hp
    exact closure_mono (inter_subset_inter_right _ (facet_subset_edge T B _))
      (hHsub B (h𝓑 B hB).1 (h𝓑 B hB).2 _ hp)
  · rintro t ⟨htT, hte⟩
    obtain ⟨B, hBA, hB, htf⟩ := mem_facet_self hte
    have hB𝓑 : B ∈ 𝓑 := Finset.mem_filter.2 ⟨hBA, hB⟩
    rw [facet_congr T B (hnrm B t).symm] at htf
    obtain ⟨h, hh, hth⟩ := mem_iUnion₂.1
      (hHcov B (h𝓑 B hB𝓑).1 (h𝓑 B hB𝓑).2 (nrm B t) ⟨htT, htf⟩)
    exact mem_iUnion₂.2 ⟨h, mem_iUnion₂.2 ⟨B, hB𝓑, mem_iUnion.2 ⟨t, hh⟩⟩, hth⟩
  -- closed discreteness
  intro r hr
  have hsplit : (⋃ B ∈ 𝓑, FB B) \ {r} = ⋃ B ∈ 𝓑, (FB B \ {r}) := by
    ext y
    constructor
    · rintro ⟨hy, hyr⟩
      obtain ⟨B, hB, hyB⟩ := mem_iUnion₂.1 hy
      exact mem_iUnion₂.2 ⟨B, hB, hyB, hyr⟩
    · intro hy
      obtain ⟨B, hB, hyB, hyr⟩ := mem_iUnion₂.1 hy
      exact ⟨mem_iUnion₂.2 ⟨B, hB, hyB⟩, hyr⟩
  rw [hsplit, Finset.closure_biUnion] at hr
  obtain ⟨B, hB𝓑, hrB⟩ := mem_iUnion₂.1 hr
  obtain ⟨hBA, hBne⟩ := h𝓑 B hB𝓑
  obtain ⟨C, -, hrC⟩ := exists_piece_of_mem_closure (A := K.A) hrB
  let Y : Finset ℕ → Set SPow := fun D => {p | p ∈ (FB B \ {r}) ∩ {y | Rel K.A C r y} ∧
    ∃ w, p ∈ H B (nrm B w) ∧ p ∈ closure (T ∩ K.facet T B (nrm B w) ∩ {y | Rel K.A D p y})}
  have hYcov : (FB B \ {r}) ∩ {y | Rel K.A C r y} ⊆ ⋃ D ∈ K.A.powerset, Y D := by
    intro p hp
    obtain ⟨w, hpw⟩ := mem_iUnion.1 hp.1.1
    obtain ⟨D, hD, hpD⟩ := exists_piece_of_mem_closure (A := K.A) (hHsub B hBA hBne _ hpw)
    exact mem_iUnion₂.2 ⟨D, hD, hp, w, hpw, hpD⟩
  have hrY := closure_mono hYcov hrC
  rw [Finset.closure_biUnion] at hrY
  obtain ⟨D, -, hrD⟩ := mem_iUnion₂.1 hrY
  -- two points of `Y D`
  obtain ⟨p₀, -, ⟨-, hp₀C⟩, w₀, hp₀H, hp₀cl⟩ := mem_closure_iff_nhds.1 hrD univ univ_mem
  obtain ⟨p₁, hp₁V, ⟨-, hp₁C⟩, w₁, -, hp₁cl⟩ :=
    mem_closure_iff_nhds.1 hrD _ (below_mem_nhds hp₀C)
  have hp₁₀ : Rel K.A C p₁ p₀ := fun i hi =>
    ⟨fun hiC => ((hp₁C i hi).1 hiC).symm.trans ((hp₀C i hi).1 hiC), hp₁V i hi⟩
  obtain ⟨q₀, -, ⟨⟨-, hq₀f⟩, hq₀D⟩⟩ := mem_closure_iff_nhds.1 hp₀cl univ univ_mem
  have hp₁q₀ : Rel K.A (C ∩ D) p₁ q₀ := hp₁₀.trans hq₀D
  obtain ⟨q₁, hq₁W, ⟨⟨-, hq₁f⟩, hq₁D⟩⟩ :=
    mem_closure_iff_nhds.1 hp₁cl _ (below_mem_nhds hp₁q₀)
  have hq₁₀ : Rel K.A (C ∩ D) q₁ q₀ := by
    intro i hi
    refine ⟨fun hiCD => ?_, hq₁W i hi⟩
    rw [← (hq₁D i hi).1 (Finset.mem_inter.1 hiCD).2]
    exact (hp₁q₀ i hi).1 hiCD
  obtain ⟨-, y, hy, hyq₁⟩ := hq₁f.2.2.1
  have hmob : K.Mobile T (B ∩ (C ∩ D)) q₀ := ⟨hq₀f.1, y, hy, hyq₁.trans hq₁₀⟩
  have hBsub : B ⊆ C := by
    have hnot : ¬B ∩ (C ∩ D) ⊂ B := fun h => hq₀f.2.2.2 _ h hmob
    have heq : B ∩ (C ∩ D) = B := by
      by_contra hne
      exact hnot (Finset.ssubset_iff_subset_ne.2 ⟨Finset.inter_subset_left, hne⟩)
    intro i hi
    rw [← heq] at hi
    exact (Finset.mem_inter.1 (Finset.mem_inter.1 hi).2).1
  -- all of `Y D` lies in one chosen set
  apply hHcd B hBA hBne (nrm B r) r
  refine closure_mono ?_ hrD
  rintro p ⟨⟨⟨hpFB, hpr⟩, hpC⟩, -⟩
  refine ⟨?_, hpr⟩
  obtain ⟨w, hpw⟩ := mem_iUnion.1 hpFB
  have hpw' := hFBplane B hB𝓑 w p hpw
  have hnr : nrm B w = nrm B r := by
    funext i
    by_cases hiB : i ∈ B
    · have h1 := hpw' i hiB
      have h2 := (hpC i (hBA hiB)).1 (hBsub hiB)
      simp only [nrm, hiB, ite_true] at h1 ⊢
      rw [← h1, h2]
    · simp only [hiB, ↓reduceIte, nrm]
  rw [← hnr]
  exact hpw

end Cube

end TopologyByExample.Patrakeev

end
end _Consolidated_005

-- Source: TbeOp0219/Lemma49.lean
section _Consolidated_006

/-!
# Patrakeev's Lemma 4.9: transfinite peeling

Under the reverse induction hypothesis and the induction hypothesis on `|A|`, a subset `T` of a
cube (inside `P`, an `({0, …, m-1} \ A)`-broom, with `box t m ⊆ N t` on `T`) splits as `T \ Q`,
covered by the `N`-neighbourhoods of a closed discrete subset of the closure of `T`, and a rest
`Q ⊆ T` lying in its own crown with no closure point in its bottom (`lemma_4_9`).

As in the paper, `T` is peeled transfinitely: `T_α` is `T` minus the neighbourhoods of the sets
given by Lemmas 5.4 and 5.5 at all earlier stages (`T_α := T ∩ ⋂ β < α, step T_β`, a single
formula covering successor and limit stages). The sequence is indexed by all of `Ordinal.{0}`;
it must stop (`T_γ` disjoint from the neighbourhoods chosen at stage `γ`) because there is no
injection of the ordinals into the space. Any such `γ` works (the paper takes the least). The
closed discreteness of the union of the chosen sets is proved by taking the least stage at which
`r` becomes an accumulation point and then using `pair_lemma`, in place of the paper's
subsequences.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Lemma 4.9 and its proof in
  Section 5. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

namespace Cube

variable {K : Cube}

theorem biUnion_closure_subset {ι : Type*} (p : ι → Prop) (E : ι → Set SPow) :
    (⋃ (β) (_ : p β), closure (E β)) ⊆ closure (⋃ (β) (_ : p β), E β) :=
  iUnion₂_subset fun β h => closure_mono (subset_iUnion₂ (s := fun β (_ : p β) => E β) β h)

/-- **Patrakeev's Lemma 4.9.** -/
theorem lemma_4_9 {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow}
    (hP : IsClosed P) (hRIH : RIH N n P) {l : ℕ} (hIH : ∀ k < l, Star N P k)
    (hl : K.A.card = l) (hnm : n < K.m) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTZ : T ⊆ K.Z) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T)
    (hTN : ∀ t ∈ T, box t K.m ⊆ N t) :
    ∃ Q ⊆ T, ∃ D, IsClosedDiscrete D ∧ D ⊆ closure T ∧ T \ Q ⊆ ⋃ d ∈ D, N d ∧
      Q ⊆ K.crown Q ∧ closure Q ∩ K.bottom Q = ∅ := by
  classical
  have hF : ∀ T' ⊆ T, ∃ F, IsClosedDiscrete F ∧ F ⊆ closure (T' ∩ K.edge T') ∧
      T' ∩ K.edge T' ⊆ ⋃ f ∈ F, N f := fun T' h =>
    lemma_5_4 hP hIH hl hAm (h.trans hTP) (hTb.mono h) fun t ht => hTN t (h ht)
  have hG : ∀ T' ⊆ T, ∃ G, IsClosedDiscrete G ∧ G ⊆ closure T' ∩ K.bottom T' ∧
      closure T' ∩ K.bottom T' ⊆ ⋃ g ∈ G, N g := fun T' h =>
    lemma_5_5 hP hRIH hnm (h.trans hTP) (hTb.mono h)
  choose! Ff hFcd hFsub hFcov using hF
  choose! Gf hGcd hGsub hGcov using hG
  let cov : Set SPow → Set SPow := fun T' => ⋃ d ∈ Ff T' ∪ Gf T', N d
  have hcov_open : ∀ T', IsOpen (cov T') := fun T' => isOpen_biUnion fun d _ => (hN d).2
  let step : Set SPow → Set SPow := fun T' => T' \ cov T'
  let seq : Ordinal.{0} → Set SPow := wellFounded_lt.fix
    (fun α IH => T ∩ ⋂ (β : Ordinal.{0}) (h : β < α), step (IH β h))
  have hseq : ∀ α, seq α = T ∩ ⋂ (β : Ordinal.{0}) (_ : β < α), step (seq β) :=
    fun α => wellFounded_lt.fix_eq _ α
  have hseqT : ∀ α, seq α ⊆ T := fun α => by rw [hseq α]; exact inter_subset_left
  have hseq_step : ∀ β α, β < α → seq α ⊆ step (seq β) := by
    intro β α h x hx
    rw [hseq α] at hx
    exact mem_iInter₂.1 hx.2 β h
  have hseq_anti : ∀ β α, β ≤ α → seq α ⊆ seq β := by
    intro β α h
    rcases h.lt_or_eq with h | rfl
    · exact (hseq_step β α h).trans sdiff_subset
    · exact subset_rfl
  -- a stage where nothing is removed
  obtain ⟨γ, hγ⟩ : ∃ γ, ∀ x ∈ seq γ, x ∉ cov (seq γ) := by
    by_contra hno
    push Not at hno
    choose x hxs hxc using hno
    refine not_injective_of_ordinal x fun β α he => ?_
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hseq_step β α h (hxs α)).2 (he ▸ hxc β)
    · exact (hseq_step α β h (hxs β)).2 (he.symm ▸ hxc α)
  let Fa : Ordinal.{0} → Set SPow := fun α => Ff (seq α)
  let Ga : Ordinal.{0} → Set SPow := fun α => Gf (seq α)
  let Dle : Ordinal.{0} → Set SPow := fun α => ⋃ (β) (_ : β ≤ α), (Fa β ∪ Ga β)
  refine ⟨seq γ, hseqT γ, Dle γ, ?_, ?_, ?_, ?_, ?_⟩
  rotate_left
  · -- (a)
    intro d hd
    obtain ⟨β, -, hd⟩ := mem_iUnion₂.1 hd
    rcases hd with hd | hd
    · exact closure_mono (inter_subset_left.trans (hseqT β)) (hFsub _ (hseqT β) hd)
    · exact closure_mono (hseqT β) (hGsub _ (hseqT β) hd).1
  · -- (b)
    rintro t ⟨htT, htγ⟩
    obtain ⟨α, hα, hmin⟩ := wellFounded_lt.has_min {α | t ∉ seq α} ⟨γ, htγ⟩
    have hαγ : α ≤ γ := not_lt.1 fun h => hmin γ htγ h
    have hα' : t ∉ seq α := hα
    rw [hseq α] at hα'
    simp only [mem_inter_iff, htT, true_and, mem_iInter₂, not_forall] at hα'
    obtain ⟨β, hβ, htβ⟩ := hα'
    have htseqβ : t ∈ seq β := by
      by_contra h; exact hmin β h hβ
    have htc : t ∈ cov (seq β) := by
      by_contra h; exact htβ ⟨htseqβ, h⟩
    obtain ⟨d, hd, htd⟩ := mem_iUnion₂.1 htc
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨β, (hβ.trans_le hαγ).le, hd⟩, htd⟩
  · -- (c)
    refine subset_crown_of_inter_edge ((hseqT γ).trans hTZ) ?_
    rw [eq_empty_iff_forall_notMem]
    rintro x ⟨hxs, hxe⟩
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 (hFcov _ (hseqT γ) ⟨hxs, hxe⟩)
    exact hγ x hxs (mem_iUnion₂.2 ⟨d, Or.inl hd, hxd⟩)
  · -- (d)
    rw [eq_empty_iff_forall_notMem]
    rintro x hx
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 (hGcov _ (hseqT γ) hx)
    have hxc : x ∈ cov (seq γ) := mem_iUnion₂.2 ⟨d, Or.inr hd, hxd⟩
    obtain ⟨y, hyc, hys⟩ := mem_closure_iff.1 hx.1 _ (hcov_open _) hxc
    exact hγ y hys hyc
  -- closed discreteness
  have hFaZ : ∀ β, Fa β ⊆ K.Z := fun β =>
    (hFsub _ (hseqT β)).trans (closure_minimal (inter_subset_left.trans
      ((hseqT β).trans hTZ)) K.isClosed_Z)
  have hcd : ∀ β, IsClosedDiscrete (Fa β ∪ Ga β) := fun β =>
    (hFcd _ (hseqT β)).union (hGcd _ (hseqT β))
  intro r hr
  obtain ⟨α, ⟨hαγ, hrα⟩, hmin⟩ := wellFounded_lt.has_min
    {α | α ≤ γ ∧ r ∈ closure (Dle α \ {r})} ⟨γ, le_rfl, hr⟩
  have hbefore : ∀ β < α, r ∉ closure (Dle β \ {r}) := fun β hβ h =>
    hmin β ⟨(hβ.trans_le hαγ).le, h⟩ hβ
  -- the accumulation comes from earlier stages
  let DF : Set SPow := ⋃ (β) (_ : β < α), Fa β
  let DG : Set SPow := ⋃ (β) (_ : β < α), Ga β
  have hsplit : Dle α \ {r} ⊆ (DF \ {r}) ∪ (DG \ {r}) ∪ ((Fa α ∪ Ga α) \ {r}) := by
    rintro y ⟨hy, hyr⟩
    obtain ⟨β, hβ, hyβ⟩ := mem_iUnion₂.1 hy
    rcases hβ.lt_or_eq with hβ | hβ
    · rcases hyβ with hyβ | hyβ
      · exact Or.inl (Or.inl ⟨mem_iUnion₂.2 ⟨β, hβ, hyβ⟩, hyr⟩)
      · exact Or.inl (Or.inr ⟨mem_iUnion₂.2 ⟨β, hβ, hyβ⟩, hyr⟩)
    · exact Or.inr ⟨hβ ▸ hyβ, hyr⟩
  have hr' := closure_mono hsplit hrα
  rw [closure_union, closure_union] at hr'
  -- tails of the earlier stages
  have htail : ∀ (S : Ordinal.{0} → Set SPow), (∀ β, S β ⊆ Fa β ∪ Ga β) →
      r ∈ closure ((⋃ (β) (_ : β < α), S β) \ {r}) →
      ∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), S β) := by
    intro S hS hrS β₀ hβ₀
    have hsub : (⋃ (β) (_ : β < α), S β) \ {r} ⊆
        (Dle β₀ \ {r}) ∪ ⋃ (β) (_ : β₀ < β ∧ β < α), S β := by
      rintro y ⟨hy, hyr⟩
      obtain ⟨β, hβ, hy⟩ := mem_iUnion₂.1 hy
      by_cases hle : β ≤ β₀
      · exact Or.inl ⟨mem_iUnion₂.2 ⟨β, hle, hS β hy⟩, hyr⟩
      · exact Or.inr (mem_iUnion₂.2 ⟨β, ⟨not_le.1 hle, hβ⟩, hy⟩)
    have := closure_mono hsub hrS
    rw [closure_union] at this
    exact this.resolve_left (hbefore β₀ hβ₀)
  -- the index type of earlier stages
  have hne : ∀ (S : Ordinal.{0} → Set SPow), r ∈ closure ((⋃ (β) (_ : β < α), S β) \ {r}) →
      Nonempty {β : Ordinal.{0} // β < α} := by
    intro S hS
    obtain ⟨y, -, hy, -⟩ := mem_closure_iff_nhds.1 hS univ univ_mem
    obtain ⟨β, hβ, -⟩ := mem_iUnion₂.1 hy
    exact ⟨⟨β, hβ⟩⟩
  have hreindex : ∀ (S : Ordinal.{0} → Set SPow),
      (∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), S β)) →
      ∀ β₀ : {β : Ordinal.{0} // β < α},
        r ∈ closure (⋃ (β : {β : Ordinal.{0} // β < α}) (_ : β > β₀), S β) := by
    intro S hS β₀
    refine closure_mono ?_ (hS β₀ β₀.property)
    intro y hy
    obtain ⟨β, ⟨h1, h2⟩, hy⟩ := mem_iUnion₂.1 hy
    exact mem_iUnion₂.2 ⟨⟨β, h2⟩, h1, hy⟩
  rcases hr' with (hrF | hrG) | hrα'
  · -- accumulation of the `F`-sets: points of `T_β` in the edge of `T_β`
    let E : Ordinal.{0} → Set SPow := fun β => seq β ∩ K.edge (seq β)
    have htF := htail Fa (fun β => subset_union_left) hrF
    have htE : ∀ β₀ < α, r ∈ closure (⋃ (β) (_ : β₀ < β ∧ β < α), E β) := by
      intro β₀ hβ₀
      refine closure_minimal ?_ isClosed_closure (htF β₀ hβ₀)
      exact (iUnion₂_mono fun β _ => hFsub _ (hseqT β)).trans (biUnion_closure_subset _ _)
    have := hne Fa hrF
    obtain ⟨B, -, β₀, β₁, hβ, q₀, hq₀, q₁, hq₁, -, -, hrel⟩ :=
      pair_lemma K.A r (fun β : {β : Ordinal.{0} // β < α} => E β) (hreindex E htE)
    have hq₁s : q₁ ∈ seq β₀ := hseq_anti _ _ hβ.le hq₁.1
    have hq₁e : q₁ ∈ K.edge (seq β₀) :=
      mem_edge_of_le ((hseqT _).trans hTZ) hq₁s hrel.le hq₀.2
    obtain ⟨d, hd, hq₁d⟩ := mem_iUnion₂.1 (hFcov _ (hseqT _) ⟨hq₁s, hq₁e⟩)
    exact (hseq_step _ _ hβ hq₁.1).2 (mem_iUnion₂.2 ⟨d, Or.inl hd, hq₁d⟩)
  · -- accumulation of the `G`-sets: points in bottoms
    have htG := htail Ga (fun β => subset_union_right) hrG
    have := hne Ga hrG
    obtain ⟨B, -, β₀, β₁, hβ, p₀, hp₀, p₁, hp₁, -, -, hrel⟩ :=
      pair_lemma K.A r (fun β : {β : Ordinal.{0} // β < α} => Ga β) (hreindex Ga htG)
    have hp₀b := (hGsub _ (hseqT _) hp₀).2
    have hp₁cl : p₁ ∈ closure (step (seq β₀)) :=
      closure_mono (hseq_step _ _ hβ) (hGsub _ (hseqT _) hp₁).1
    have hp₁cl' : p₁ ∈ closure (seq β₀) := closure_mono sdiff_subset hp₁cl
    by_cases he : EqOn K.A p₁ p₀
    · have hp₁b : p₁ ∈ K.bottom (seq β₀) := sat_bottom _ p₀ hp₀b p₁ he.symm
      obtain ⟨d, hd, hp₁d⟩ := mem_iUnion₂.1 (hGcov _ (hseqT _) ⟨hp₁cl', hp₁b⟩)
      have hc : p₁ ∈ cov (seq β₀) := mem_iUnion₂.2 ⟨d, Or.inr hd, hp₁d⟩
      obtain ⟨y, hyc, hys⟩ := mem_closure_iff.1 hp₁cl _ (hcov_open _) hc
      exact hys.2 hyc
    · exact not_mem_closure_of_bottom ((hseqT _).trans hTZ) hp₀b hrel.le he hp₁cl'
  · exact hcd α r hrα'

end Cube

end TopologyByExample.Patrakeev

end
end _Consolidated_006

-- Source: TbeOp0219/Prop35.lean
section _Consolidated_007

/-!
# Patrakeev's Proposition 3.5

Let `N` be a neighbourhood assignment on `ℕ → ℝₗ`, and `P` a closed `{0, …, n-1}`-broom satisfying
the reverse induction hypothesis. Then for every `m`, every `A ⊆ {0, …, m-1}` and every closed
`({0, …, m-1} \ A)`-broom `R ⊆ P`, some closed discrete `D ⊆ R` has `N`-neighbourhoods covering
every `r ∈ R` with `box r m ⊆ N r` (`prop_3_5`).

The proof is the paper's induction on `|A|`. For `A ∩ {0, …, n-1} ≠ ∅` we pass to `A \ n`. For
`A ∩ {0, …, n-1} = ∅` the paper covers its bounded space by finitely many cubes; here the space
is all of `ℕ → ℝₗ`, and we use instead the partition into the grid cubes of side `2⁻ᵐ` on the
coordinates in `A`. These cubes are open, so a union of closed discrete subsets of distinct grid
cubes is closed discrete, which replaces the finiteness of the cover. In each cube Lemma 4.9 and
then Lemma 4.10 apply.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Proposition 3.5 and its proof
  in Section 4. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

section Grid

attribute [local instance] Archimedean.floorRing

/-- The index of the grid cube of side `2⁻ᵐ` containing `p`, normalised to `0` off `A`. -/
def gridIdx (A : Finset ℕ) (m : ℕ) (p : SPow) : ℕ → ℤ :=
  fun i => if i ∈ A then ⌊p i / side m⌋ else 0

/-- The grid cube containing `p`. -/
def gridCube (A : Finset ℕ) (m : ℕ) (p : SPow) : Cube :=
  ⟨A, m, fun i => (gridIdx A m p i : ℝₗ) * side m⟩

theorem mem_gridCube (A : Finset ℕ) (m : ℕ) (p : SPow) : p ∈ (gridCube A m p).Z := by
  intro i hi
  have hi' : i ∈ A := hi
  simp only [gridCube, gridIdx, hi', ite_true]
  have hs := side_pos m
  refine ⟨?_, ?_⟩
  · have := Int.floor_le (p i / side m)
    rwa [le_div_iff₀ hs] at this
  · have := Int.lt_floor_add_one (p i / side m)
    rw [div_lt_iff₀ hs] at this
    linarith

theorem gridCube_eq_of_mem {A : Finset ℕ} {m : ℕ} {p y : SPow} (hy : y ∈ (gridCube A m p).Z) :
    gridCube A m y = gridCube A m p := by
  have hidx : gridIdx A m y = gridIdx A m p := by
    funext i
    by_cases hi : i ∈ A
    · have h := hy i hi
      simp only [gridCube, gridIdx, hi, ite_true] at h
      simp only [gridIdx, hi, ite_true]
      have hs := side_pos m
      rw [Int.floor_eq_iff, le_div_iff₀ hs, div_lt_iff₀ hs]
      constructor
      · exact h.1
      · linarith [h.2]
    · simp only [gridIdx, hi, ↓reduceIte]
  simp only [gridCube, hidx]

end Grid

/-- **Patrakeev's Proposition 3.5.** -/
theorem prop_3_5 {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow} (hP : IsClosed P)
    (hPb : IsBroom (Iio n) P) (hRIH : RIH N n P) (l : ℕ) : Star N P l := by
  classical
  induction l using Nat.strong_induction_on with
  | _ l hIH =>
  intro m A hcard hAm R hRP hR hRb
  rcases Nat.eq_zero_or_pos l with rfl | hl
  · -- Case 1: `A = ∅`
    have hA : A = ∅ := Finset.card_eq_zero.1 hcard
    subst hA
    by_cases hex : ∃ r₀ ∈ R, box r₀ m ⊆ N r₀
    · obtain ⟨r₀, hr₀, hr₀N⟩ := hex
      refine ⟨{r₀}, singleton_subset_iff.2 hr₀, isClosedDiscrete_singleton r₀, fun r hr _ => ?_⟩
      refine mem_iUnion₂.2 ⟨r₀, rfl, hr₀N fun i hi => ?_⟩
      rw [hRb r hr r₀ hr₀ i ⟨hi, Finset.notMem_empty i⟩]
      exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos m)⟩
    · push Not at hex
      exact ⟨∅, empty_subset _, isClosedDiscrete_empty, fun r hr hrN => absurd hrN (hex r hr)⟩
  by_cases hAn : ∃ i ∈ A, i < n
  · -- Case 2.1: `A` meets `{0, …, n-1}`
    let B := A.filter fun i => n ≤ i
    have hBA : B ⊂ A := by
      refine Finset.ssubset_iff_subset_ne.2 ⟨Finset.filter_subset _ _, fun he => ?_⟩
      obtain ⟨i, hi, hin⟩ := hAn
      have : i ∈ B := he ▸ hi
      exact absurd (Finset.mem_filter.1 this).2 (not_le.2 hin)
    have hRb' : IsBroom {i | i < m ∧ i ∉ B} R := by
      intro p hp q hq i ⟨hi, hiB⟩
      by_cases hiA : i ∈ A
      · have : i < n := by
          by_contra h; exact hiB (Finset.mem_filter.2 ⟨hiA, not_lt.1 h⟩)
        exact hPb p (hRP hp) q (hRP hq) i this
      · exact hRb p hp q hq i ⟨hi, hiA⟩
    exact hIH _ (hcard ▸ Finset.card_lt_card hBA) m B rfl
      (fun i hi => hAm i (Finset.mem_filter.1 hi).1) R hRP hR hRb'
  -- Case 2.2: `A` misses `{0, …, n-1}`
  push Not at hAn
  obtain ⟨i₀, hi₀⟩ : A.Nonempty := Finset.card_pos.1 (hcard ▸ hl)
  have hnm : n < m := lt_of_le_of_lt (hAn i₀ hi₀) (hAm i₀ hi₀)
  let TK : Cube → Set SPow := fun K => {r | r ∈ R ∩ K.Z ∧ box r m ⊆ N r}
  have hcube : ∀ K : Cube, K.A = A → K.m = m → ∃ Dc, IsClosedDiscrete Dc ∧
      Dc ⊆ closure (TK K) ∧ TK K ⊆ ⋃ d ∈ Dc, N d := by
    rintro K rfl rfl
    have hTP : TK K ⊆ P := fun r hr => hRP hr.1.1
    have hTZ : TK K ⊆ K.Z := fun r hr => hr.1.2
    have hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} (TK K) := hRb.mono fun r hr => hr.1.1
    have hTN : ∀ t ∈ TK K, box t K.m ⊆ N t := fun t ht => ht.2
    obtain ⟨Q, hQT, D, hD, hDT, hTQ, hc, hd⟩ :=
      Cube.lemma_4_9 hN hP hRIH (fun k hk => hIH k (hcard ▸ hk)) rfl hnm hAm hTP hTZ hTb hTN
    obtain ⟨E, hEQ, hE, hQE⟩ := Cube.lemma_4_10 ⟨i₀, hi₀⟩ (hQT.trans hTZ) (hTb.mono hQT)
      (fun q hq => hTN q (hQT hq)) hc hd
    refine ⟨D ∪ E, hD.union hE, union_subset hDT ((hEQ.trans hQT).trans subset_closure), ?_⟩
    intro t ht
    by_cases htQ : t ∈ Q
    · obtain ⟨e, he, hte⟩ := mem_iUnion₂.1 (hQE htQ)
      exact mem_iUnion₂.2 ⟨e, Or.inr he, hte⟩
    · obtain ⟨d, hd, htd⟩ := mem_iUnion₂.1 (hTQ ⟨ht, htQ⟩)
      exact mem_iUnion₂.2 ⟨d, Or.inl hd, htd⟩
  choose! Dc hDccd hDcsub hDccov using hcube
  let G : SPow → Cube := gridCube A m
  have hGA : ∀ p, (G p).A = A := fun _ => rfl
  have hGm : ∀ p, (G p).m = m := fun _ => rfl
  have hTKR : ∀ K, closure (TK K) ⊆ R := fun K =>
    closure_minimal (fun r hr => hr.1.1) hR
  have hTKZ : ∀ K, closure (TK K) ⊆ K.Z := fun K =>
    closure_minimal (fun r hr => hr.1.2) K.isClosed_Z
  refine ⟨⋃ p ∈ R, Dc (G p), ?_, ?_, ?_⟩
  · intro d hd
    obtain ⟨p, -, hd⟩ := mem_iUnion₂.1 hd
    exact hTKR _ (hDcsub _ (hGA p) (hGm p) hd)
  · refine isClosedDiscrete_of_local fun x => ⟨(G x).Z, (G x).isOpen_Z.mem_nhds
      (mem_gridCube A m x), Dc (G x), hDccd _ (hGA x) (hGm x), ?_⟩
    rintro y ⟨hy, hyx⟩
    obtain ⟨p, -, hyp⟩ := mem_iUnion₂.1 hy
    have hyZ : y ∈ (G p).Z := hTKZ _ (hDcsub _ (hGA p) (hGm p) hyp)
    have h1 : G y = G p := gridCube_eq_of_mem hyZ
    have h2 : G y = G x := gridCube_eq_of_mem hyx
    rw [← h2, h1]
    exact hyp
  · intro r hr hrN
    have hrT : r ∈ TK (G r) := ⟨⟨hr, mem_gridCube A m r⟩, hrN⟩
    obtain ⟨d, hd, hrd⟩ := mem_iUnion₂.1 (hDccov _ (hGA r) (hGm r) hrT)
    exact mem_iUnion₂.2 ⟨d, mem_iUnion₂.2 ⟨r, hr, hd⟩, hrd⟩

end TopologyByExample.Patrakeev

end
end _Consolidated_007
