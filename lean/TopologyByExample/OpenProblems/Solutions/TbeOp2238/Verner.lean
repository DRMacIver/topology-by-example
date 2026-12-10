/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Basic

/-!
# A point outside the closure of every discrete set avoiding it

Let `X` be a nonempty countable `T₁` space whose clopen sets form a basis, and suppose `X` is
irresolvable: no set and its complement are both dense. Then some point `p` of `X` is not in the
closure of any discrete subset of `X \ {p}` (`exists_forall_isDiscrete_not_mem_closure`).

Suppose instead that every point `x` is in the closure of a discrete set `D x` not containing it.
Enumerate `X` as `s 0, s 1, …`. Starting from `{s 0}`, build discrete sets `D n` such that
`s n ∈ closure (D n)`, `D n ⊆ closure (D (n + 1))` and `D (n + 1)` misses `closure (D n)`. The
step (`exists_step`) separates the points `d` of a discrete set by pairwise disjoint open sets,
each meeting `closure (D n)` only in `d`, and replaces `d` by the part of `D d` inside its open
set; the next point of the enumeration is added if it is not yet in the closure. The sets `D n`
are then pairwise disjoint, every point lies in the closure of all but finitely many of them, and
the union of the even-indexed ones and its complement are both dense, a contradiction.

The recursion follows J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54
(2013) 105–110, proof of Theorem 3.5 (first claim), which was read. There the claim is stated for
countable maximal regular spaces, as a step towards van Douwen's theorem on open perfectly
disconnected subspaces; the version here assumes only what the argument uses (`T₁`, a clopen
basis and irresolvability). The pairwise disjoint open sets are obtained by removing from the
clopen neighbourhood of each point those of the points earlier in a fixed injection into `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

variable {X : Type*} [TopologicalSpace X]

/-- Adding a point outside the closure of a discrete set keeps it discrete (in a `T₁` space). -/
theorem isDiscrete_insert_of_notMem_closure [T1Space X] {E : Set X} {x : X} (hE : IsDiscrete E)
    (hx : x ∉ closure E) : IsDiscrete (insert x E) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hE ⊢
  rintro y (rfl | hy)
  · refine ⟨(closure E)ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hz, rfl | hz'⟩
      · rfl
      · exact absurd (subset_closure hz') hz
    · rintro rfl
      exact ⟨hx, Or.inl rfl⟩
  · obtain ⟨O, hO, hOE⟩ := hE y hy
    have hxy : y ≠ x := fun h => hx (h ▸ subset_closure hy)
    refine ⟨O ∩ {x}ᶜ, hO.inter isOpen_compl_singleton, ?_⟩
    ext z
    simp only [mem_inter_iff, mem_compl_iff, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hzO, hzx⟩, rfl | hz⟩
      · exact absurd rfl hzx
      · have : z ∈ O ∩ E := ⟨hzO, hz⟩
        rw [hOE] at this
        exact this
    · rintro rfl
      have : z ∈ O ∩ E := by rw [hOE]; rfl
      exact ⟨⟨this.1, hxy⟩, Or.inr this.2⟩

/-- **The step of the recursion.** If every point `x` is in the closure of a discrete set `Dx x`
not containing `x`, then every discrete set `D` admits a discrete set `E` missing the closure of
`D` and with `D` in its closure. -/
theorem exists_step [T1Space X] (hB : IsTopologicalBasis {U : Set X | IsClopen U}) {f : X → ℕ}
    (hf : Function.Injective f) {Dx : X → Set X}
    (hDx : ∀ x, Dx x ⊆ {x}ᶜ ∧ IsDiscrete (Dx x) ∧ x ∈ closure (Dx x)) {D : Set X}
    (hD : IsDiscrete D) : ∃ E, IsDiscrete E ∧ Disjoint E (closure D) ∧ D ⊆ closure E := by
  classical
  have hU : ∀ x, ∃ U : Set X, IsClopen U ∧ (x ∈ D → x ∈ U ∧ U ∩ closure D ⊆ {x}) := by
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨V, hV, hVD⟩ := (isDiscrete_iff_forall_mem_exists_isOpen.1 hD) x hx
      have hxV : x ∈ V := (hVD.symm ▸ mem_singleton x : x ∈ V ∩ D).1
      obtain ⟨U, hUc, hxU, hUV⟩ := hB.exists_subset_of_mem_open hxV hV
      refine ⟨U, hUc, fun _ => ⟨hxU, ?_⟩⟩
      calc U ∩ closure D ⊆ V ∩ closure D := inter_subset_inter_left _ hUV
        _ ⊆ closure (V ∩ D) := hV.inter_closure
        _ = {x} := by rw [hVD, closure_singleton]
    · exact ⟨∅, isClopen_empty, fun h => absurd h hx⟩
  choose U hUc hUD using hU
  set U' : X → Set X := fun x => U x \ ⋃ y ∈ {y | y ∈ D ∧ f y < f x}, U y with hU'
  have hfin : ∀ x, {y | y ∈ D ∧ f y < f x}.Finite := fun x =>
    ((finite_Iio (f x)).preimage hf.injOn).subset fun y hy => hy.2
  have hU'o : ∀ x, IsOpen (U' x) := fun x =>
    (hUc x).isOpen.sdiff ((hfin x).isClosed_biUnion fun y _ => (hUc y).isClosed)
  have hmem : ∀ x ∈ D, x ∈ U' x := by
    intro x hx
    refine ⟨(hUD x hx).1, ?_⟩
    simp only [mem_iUnion, not_exists]
    rintro y ⟨hy, hlt⟩ hxy
    have : x ∈ ({y} : Set X) := (hUD y hy).2 ⟨hxy, subset_closure hx⟩
    rw [mem_singleton_iff] at this
    subst this
    exact lt_irrefl _ hlt
  have hdisj : ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint (U' x) (U' y) := by
    have key : ∀ x ∈ D, ∀ y ∈ D, f y < f x → Disjoint (U' x) (U' y) := by
      intro x hx y hy hlt
      refine disjoint_left.2 fun z hzx hzy => hzx.2 ?_
      exact mem_biUnion (show y ∈ {y | y ∈ D ∧ f y < f x} from ⟨hy, hlt⟩) hzy.1
    intro x hx y hy hxy
    rcases lt_or_gt_of_ne (hf.ne hxy) with h | h
    · exact (key y hy x hx h).symm
    · exact key x hx y hy h
  set E : Set X := ⋃ x ∈ D, Dx x ∩ U' x with hE
  refine ⟨E, ?_, ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro z hz
    simp only [hE, mem_iUnion] at hz
    obtain ⟨x, hx, hzD, hzU⟩ := hz
    obtain ⟨O, hO, hOD⟩ := (isDiscrete_iff_forall_mem_exists_isOpen.1 (hDx x).2.1) z hzD
    refine ⟨O ∩ U' x, hO.inter (hU'o x), ?_⟩
    ext w
    simp only [hE, mem_inter_iff, mem_iUnion, mem_singleton_iff]
    constructor
    · rintro ⟨⟨hwO, hwU⟩, y, hy, hwD, hwU'⟩
      have hyx : y = x := by
        by_contra hne
        exact (hdisj y hy x hx hne).ne_of_mem hwU' hwU rfl
      subst hyx
      have : w ∈ O ∩ Dx y := ⟨hwO, hwD⟩
      rwa [hOD] at this
    · rintro rfl
      have : w ∈ O ∩ Dx x := by rw [hOD]; rfl
      exact ⟨⟨this.1, hzU⟩, x, hx, hzD, hzU⟩
  · refine disjoint_left.2 fun z hz hzc => ?_
    simp only [hE, mem_iUnion] at hz
    obtain ⟨x, hx, hzD, hzU⟩ := hz
    have : z ∈ ({x} : Set X) := (hUD x hx).2 ⟨hzU.1, hzc⟩
    exact (hDx x).1 hzD this
  · intro x hx
    have h1 : x ∈ U' x ∩ closure (Dx x) := ⟨hmem x hx, (hDx x).2.2⟩
    refine closure_mono ?_ ((hU'o x).inter_closure h1)
    intro z hz
    simp only [hE, mem_iUnion]
    exact ⟨x, hx, hz.2, hz.1⟩

/-- The recursion: `D 0 = {s 0}`, and `D (n + 1)` is `S (D n)`, with `s (n + 1)` added when it
is not already in the closure of `S (D n)`. -/
noncomputable def vernerSeq (S : Set X → Set X) (s : ℕ → X) : ℕ → Set X
  | 0 => {s 0}
  | n + 1 => by
    classical
    exact if s (n + 1) ∈ closure (S (vernerSeq S s n)) then S (vernerSeq S s n)
      else insert (s (n + 1)) (S (vernerSeq S s n))

/-- In a nonempty countable irresolvable `T₁` space with a clopen basis, some point `p` is not in
the closure of any discrete subset of `X \ {p}`. -/
theorem exists_forall_isDiscrete_not_mem_closure [T1Space X] [Countable X] [Nonempty X]
    (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    (hirr : ∀ A : Set X, Dense A → ¬ Dense Aᶜ) :
    ∃ p : X, ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D := by
  classical
  by_contra hcon
  push Not at hcon
  choose Dx hDsub hDdisc hDcl using hcon
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  obtain ⟨s, hs⟩ := exists_surjective_nat X
  have hstep : ∀ D : Set X, ∃ E, IsDiscrete D →
      IsDiscrete E ∧ Disjoint E (closure D) ∧ D ⊆ closure E := by
    intro D
    by_cases hD : IsDiscrete D
    · obtain ⟨E, hE⟩ := exists_step hB hf (fun x => ⟨hDsub x, hDdisc x, hDcl x⟩) hD
      exact ⟨E, fun _ => hE⟩
    · exact ⟨∅, fun h => absurd h hD⟩
  choose S hS using hstep
  set D := vernerSeq S s with hDdef
  have hsucc : ∀ n, D (n + 1) = if s (n + 1) ∈ closure (S (D n)) then S (D n)
      else insert (s (n + 1)) (S (D n)) := fun n => rfl
  -- the main induction: each `D n` is discrete and has `s n` in its closure
  have hmain : ∀ n, IsDiscrete (D n) ∧ s n ∈ closure (D n) := by
    intro n
    induction n with
    | zero =>
      refine ⟨?_, subset_closure (mem_singleton _)⟩
      change IsDiscrete ({s 0} : Set X)
      exact Set.subsingleton_singleton.isDiscrete
    | succ n ih =>
      obtain ⟨hE, -, -⟩ := hS (D n) ih.1
      rw [hsucc]
      split_ifs with h
      · exact ⟨hE, h⟩
      · exact ⟨isDiscrete_insert_of_notMem_closure hE h, subset_closure (mem_insert _ _)⟩
  have hsub : ∀ n, D n ⊆ closure (D (n + 1)) := by
    intro n
    obtain ⟨-, -, hDE⟩ := hS (D n) (hmain n).1
    refine hDE.trans (closure_mono ?_)
    rw [hsucc]
    split_ifs
    · exact subset_rfl
    · exact subset_insert _ _
  have hnew : ∀ n, Disjoint (D (n + 1)) (closure (D n)) := by
    intro n
    obtain ⟨-, hdE, hDE⟩ := hS (D n) (hmain n).1
    rw [hsucc]
    split_ifs with h
    · exact hdE
    · refine disjoint_insert_left.2 ⟨fun hc => h ?_, hdE⟩
      exact closure_minimal hDE isClosed_closure hc
  have hmono : Monotone fun n => closure (D n) :=
    monotone_nat_of_le_succ fun n => closure_minimal (hsub n) isClosed_closure
  have hlt : ∀ i j, i < j → Disjoint (D i) (D j) := by
    intro i j hij
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hij
    refine ((hnew (i + k)).mono_right ?_).symm
    exact subset_closure.trans (hmono (Nat.le_add_right i k))
  have hne : ∀ i j, i ≠ j → Disjoint (D i) (D j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hlt i j h
    · exact (hlt j i h).symm
  have hdense : ∀ g : ℕ → ℕ, (∀ i, i ≤ g i) → Dense (⋃ k, D (g k)) := by
    intro g hg y
    obtain ⟨i, rfl⟩ := hs y
    exact closure_mono (subset_iUnion (fun k => D (g k)) i) (hmono (hg i) (hmain i).2)
  set A := ⋃ k, D (2 * k) with hA
  have hAd : Dense A := hdense (fun k => 2 * k) fun i => by omega
  have hBd : Dense (⋃ k, D (2 * k + 1)) := hdense (fun k => 2 * k + 1) fun i => by omega
  refine hirr A hAd (hBd.mono ?_)
  refine iUnion_subset fun k => ?_
  rw [subset_compl_iff_disjoint_right, hA, disjoint_iUnion_right]
  intro k'
  exact hne _ _ (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp2238
