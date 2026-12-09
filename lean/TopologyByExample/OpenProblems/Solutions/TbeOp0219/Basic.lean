/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Order.Filter.Pi
public import Mathlib.Order.WellFounded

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
  intro x; simp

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
  · subst hrx; simp at hx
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
  · simp [IsBroom]
  have hsub : _root_.closure P ⊆ {q | ∀ i ∈ S, q i = p₀ i} := by
    apply closure_minimal
    · exact fun q hq i hi => h q hq p₀ hp₀ i hi
    · have : {q : ∀ i, X i | ∀ i ∈ S, q i = p₀ i} = ⋂ i ∈ S, (fun q => q i) ⁻¹' {p₀ i} := by
        ext q; simp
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
  simpa using hcov

end ReverseInduction

end TopologyByExample.Patrakeev
