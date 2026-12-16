/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Filter.Bases.Finite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Separation.Regular

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.HomogeneousED`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HomogeneousED/Frolik.lean
section _Consolidated_001

/-!
# Frolík's comparability lemma for discrete sequences in extremally disconnected spaces

A sequence `a : ℕ → X` is *discrete* (`IsDiscreteSeq`) if every term `a n` has a neighbourhood
containing no other term `a m`; in particular `a` is injective. For an ultrafilter `p` on `ℕ`, the
`p`-limit of `a` is a point `x` with `Tendsto a p (𝓝 x)`.

The main result, `frolik_comparable`, says that in a regular extremally disconnected space, if two
discrete sequences `a` and `b` have the same limit `x` along ultrafilters `p` and `q`, then `p` and
`q` are comparable in the Rudin–Keisler order: `p` is an image `q.map f`, or `q` is an image
`p.map g`. This is Frolík's theorem that the types of a point of an extremally disconnected space
are linearly ordered (Z. Frolík, *Homogeneity problems for extremally disconnected spaces*,
Comment. Math. Univ. Carolin. 8 (1967), 757–763, Lemma 1 and Theorem 2, read in a scan; quoted
without proof as Proposition 2 of E. Reznichenko, *Homogeneous subspaces of products of
extremally disconnected spaces*, Topology Appl. 284 (2020), arXiv:1807.01549, also read).
Frolík states his result for spaces embeddable in an extremally disconnected space, in terms of
germs of countable discrete sets and his order on types; the formulation here, directly for the
Rudin–Keisler order on ultrafilters on `ℕ` and for regular extremally disconnected spaces, is
ours. The proof below is our own reconstruction: it follows the idea of Frolík's Lemma 1
(countable discrete sets in an extremally disconnected space are normally embedded, so two
separated ones have disjoint closures), but the details are not taken from his text.

## Proof

* In a regular space two countable separated sets have disjoint open neighbourhoods (the usual
  shrinking argument), so in a regular extremally disconnected space they have disjoint closures
  (`disjoint_closure_image_of_separated`).
* Hence a discrete sequence `b` converging to `x` along `q` determines `q`: a set `Q` belongs to `q`
  as soon as `x` lies in the closure of `b '' Q` (`mem_of_mem_closure_image`).
* If `p`-many terms of `a` lie outside the closure of the range of `b` and `q`-many terms of `b`
  lie outside the closure of the range of `a`, these two countable sets are separated and both
  accumulate at `x`, which is impossible. Otherwise, say, `p`-many `a n` lie in the closure of the
  range of `b`. Choose pairwise disjoint open sets `U n ∋ a n`, and let `f m` be the index `n` with
  `b m ∈ U n` (when there is one). Then `q.map f = p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

variable {X : Type*} [TopologicalSpace X]

/-- A sequence is *discrete* if every term has a neighbourhood containing no other term. Such a
sequence is injective and its range is a discrete subspace. -/
def IsDiscreteSeq (a : ℕ → X) : Prop :=
  ∀ n, ∃ U ∈ 𝓝 (a n), ∀ m, a m ∈ U → m = n

/-- A discrete sequence is injective. -/
theorem IsDiscreteSeq.injective {a : ℕ → X} (ha : IsDiscreteSeq a) : Injective a := by
  intro m n h
  obtain ⟨U, hU, hUa⟩ := ha n
  exact hUa m (h ▸ mem_of_mem_nhds hU)

/-- The image of a discrete sequence under a homeomorphism is discrete. -/
theorem IsDiscreteSeq.homeomorph {Y : Type*} [TopologicalSpace Y] {a : ℕ → X}
    (ha : IsDiscreteSeq a) (h : X ≃ₜ Y) : IsDiscreteSeq (h ∘ a) := by
  intro n
  obtain ⟨U, hU, hUa⟩ := ha n
  refine ⟨h '' U, h.isOpenMap.image_mem_nhds hU, fun m hm ↦ hUa m ?_⟩
  obtain ⟨y, hy, hya⟩ := hm
  rwa [← h.injective hya]

/-- A limit along an ultrafilter of a sequence whose terms lie in a set `Q ∈ p` (indexwise) is in
the closure of the image of `Q`. -/
theorem mem_closure_image_of_tendsto {a : ℕ → X} {p : Ultrafilter ℕ} {x : X}
    (hpa : Tendsto a p (𝓝 x)) {Q : Set ℕ} (hQ : Q ∈ p) : x ∈ closure (a '' Q) :=
  mem_closure_of_tendsto hpa (Filter.mem_of_superset hQ fun _ hn ↦ mem_image_of_mem a hn)

section Regular

variable [RegularSpace X]

/-- In a regular space a point outside a closed set has an open neighbourhood whose closure misses
the closed set. -/
theorem exists_isOpen_closure_disjoint {C : Set X} (hC : IsClosed C) {x : X} (hx : x ∉ C) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) C := by
  obtain ⟨N, ⟨hN, hNc⟩, hNC⟩ := (closed_nhds_basis x).mem_iff.1 (hC.isOpen_compl.mem_nhds hx)
  refine ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN, ?_⟩
  exact subset_compl_iff_disjoint_right.1 ((closure_minimal interior_subset hNc).trans hNC)

/-- **Countable separated sets.** In a regular space, if the terms `a n` (`n ∈ S`) lie outside
the closure of `b '' T` and the terms `b n` (`n ∈ T`) lie outside the closure of `a '' S`, then
`a '' S` and `b '' T` have disjoint open neighbourhoods. -/
theorem exists_open_separation {a b : ℕ → X} {S T : Set ℕ}
    (hS : ∀ n ∈ S, a n ∉ closure (b '' T)) (hT : ∀ n ∈ T, b n ∉ closure (a '' S)) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a '' S ⊆ U ∧ b '' T ⊆ V ∧ Disjoint U V := by
  classical
  have hU : ∀ n, ∃ U : Set X, IsOpen U ∧ (n ∈ S → a n ∈ U) ∧ Disjoint (closure U)
      (closure (b '' T)) := by
    intro n
    by_cases hn : n ∈ S
    · obtain ⟨U, hUo, haU, hUd⟩ := exists_isOpen_closure_disjoint isClosed_closure (hS n hn)
      exact ⟨U, hUo, fun _ ↦ haU, hUd⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ (hn h).elim, by simp⟩
  have hV : ∀ n, ∃ V : Set X, IsOpen V ∧ (n ∈ T → b n ∈ V) ∧ Disjoint (closure V)
      (closure (a '' S)) := by
    intro n
    by_cases hn : n ∈ T
    · obtain ⟨V, hVo, hbV, hVd⟩ := exists_isOpen_closure_disjoint isClosed_closure (hT n hn)
      exact ⟨V, hVo, fun _ ↦ hbV, hVd⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ (hn h).elim, by simp⟩
  choose U hUo haU hUd using hU
  choose V hVo hbV hVd using hV
  let U' : ℕ → Set X := fun n ↦ U n \ ⋃ m ∈ Finset.range (n + 1), closure (V m)
  let V' : ℕ → Set X := fun n ↦ V n \ ⋃ m ∈ Finset.range (n + 1), closure (U m)
  refine ⟨⋃ n, U' n, ⋃ n, V' n, isOpen_iUnion fun n ↦ ?_, isOpen_iUnion fun n ↦ ?_, ?_, ?_, ?_⟩
  · exact (hUo n).sdiff (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure)
  · exact (hVo n).sdiff (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure)
  · rintro _ ⟨n, hn, rfl⟩
    refine mem_iUnion.2 ⟨n, haU n hn, ?_⟩
    simp only [mem_iUnion, not_exists]
    intro m _ hm
    exact (hVd m).ne_of_mem hm (subset_closure (mem_image_of_mem a hn)) rfl
  · rintro _ ⟨n, hn, rfl⟩
    refine mem_iUnion.2 ⟨n, hbV n hn, ?_⟩
    simp only [mem_iUnion, not_exists]
    intro m _ hm
    exact (hUd m).ne_of_mem hm (subset_closure (mem_image_of_mem b hn)) rfl
  · rw [disjoint_iUnion_left]
    intro n
    rw [disjoint_iUnion_right]
    intro m
    rw [Set.disjoint_left]
    rintro x ⟨hxU, hxU'⟩ ⟨hxV, hxV'⟩
    rcases le_total m n with hmn | hnm
    · exact hxU' (mem_biUnion (Finset.mem_range.2 (Nat.lt_succ_of_le hmn)) (subset_closure hxV))
    · exact hxV' (mem_biUnion (Finset.mem_range.2 (Nat.lt_succ_of_le hnm)) (subset_closure hxU))

/-- A discrete sequence in a regular space has pairwise disjoint open neighbourhoods of its
terms. -/
theorem IsDiscreteSeq.exists_disjoint_open {a : ℕ → X} (ha : IsDiscreteSeq a) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, a n ∈ U n) ∧ Pairwise (Disjoint on U) := by
  classical
  have hW : ∀ n, ∃ W : Set X, IsOpen W ∧ a n ∈ W ∧ ∀ m, a m ∈ closure W → m = n := by
    intro n
    obtain ⟨N, hN, hNa⟩ := ha n
    obtain ⟨C, ⟨hC, hCc⟩, hCN⟩ := (closed_nhds_basis (a n)).mem_iff.1 hN
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.2 hC,
      fun m hm ↦ hNa m (hCN (closure_minimal interior_subset hCc hm))⟩
  choose W hWo haW hWa using hW
  let U : ℕ → Set X := fun n ↦ W n \ ⋃ m ∈ Finset.range n, closure (W m)
  refine ⟨U, fun n ↦ (hWo n).sdiff (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure),
    fun n ↦ ⟨haW n, ?_⟩, ?_⟩
  · simp only [mem_iUnion, not_exists]
    intro m hm hmem
    exact (Finset.mem_range.1 hm).ne (hWa m n hmem).symm
  · intro m n hmn
    rw [onFun, Set.disjoint_left]
    rintro x ⟨hxm, hxm'⟩ ⟨hxn, hxn'⟩
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hxn' (mem_biUnion (Finset.mem_range.2 h) (subset_closure hxm))
    · exact hxm' (mem_biUnion (Finset.mem_range.2 h) (subset_closure hxn))

end Regular

section ED

variable [RegularSpace X] [ExtremallyDisconnected X]

omit [RegularSpace X] in
/-- In an extremally disconnected space disjoint open sets have disjoint closures. -/
theorem disjoint_closure_of_isOpen {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (h : Disjoint U V) : Disjoint (closure U) (closure V) :=
  ((h.closure_left hV).symm.closure_left
    (ExtremallyDisconnected.open_closure U hU)).symm

/-- In a regular extremally disconnected space two countable separated sets have disjoint
closures. -/
theorem disjoint_closure_image_of_separated {a b : ℕ → X} {S T : Set ℕ}
    (hS : ∀ n ∈ S, a n ∉ closure (b '' T)) (hT : ∀ n ∈ T, b n ∉ closure (a '' S)) :
    Disjoint (closure (a '' S)) (closure (b '' T)) := by
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ := exists_open_separation hS hT
  exact (disjoint_closure_of_isOpen hU hV hUV).mono (closure_mono hSU) (closure_mono hTV)

/-- **A discrete sequence determines its limit type.** In a regular extremally disconnected space,
if a discrete sequence `b` converges to `x` along `q` and `x` lies in the closure of `b '' Q`, then
`Q ∈ q`. -/
theorem mem_of_mem_closure_image {b : ℕ → X} (hb : IsDiscreteSeq b) {q : Ultrafilter ℕ} {x : X}
    (hqb : Tendsto b q (𝓝 x)) {Q : Set ℕ} (hx : x ∈ closure (b '' Q)) : Q ∈ q := by
  by_contra hQ
  have hQc : Qᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.2 hQ
  have hsep : ∀ {A B : Set ℕ}, Disjoint A B → ∀ n ∈ A, b n ∉ closure (b '' B) := by
    intro A B hAB n hn hcl
    obtain ⟨U, hU, hUb⟩ := hb n
    obtain ⟨_, hyU, m, hm, rfl⟩ := mem_closure_iff_nhds.1 hcl U hU
    exact Set.disjoint_left.1 hAB hn (hUb m hyU ▸ hm)
  exact (disjoint_closure_image_of_separated (hsep disjoint_compl_right)
    (hsep disjoint_compl_left)).ne_of_mem hx (mem_closure_image_of_tendsto hqb hQc) rfl

/-- The half of Frolík's lemma in which `p`-many terms of `a` lie in the closure of the range of
`b`: then `p` is an image of `q`. -/
theorem exists_map_eq_of_mem_closure_range {a b : ℕ → X} (ha : IsDiscreteSeq a)
    (hb : IsDiscreteSeq b) {p q : Ultrafilter ℕ} {x : X} (hpa : Tendsto a p (𝓝 x))
    (hqb : Tendsto b q (𝓝 x)) (hA : {n | a n ∈ closure (range b)} ∈ p) :
    ∃ f : ℕ → ℕ, q.map f = p := by
  classical
  obtain ⟨U, hUo, haU, hUd⟩ := ha.exists_disjoint_open
  let f : ℕ → ℕ := fun m ↦ if h : ∃ n, b m ∈ U n then h.choose else 0
  have hf : ∀ m n, b m ∈ U n → f m = n := by
    intro m n hmn
    have h : ∃ n, b m ∈ U n := ⟨n, hmn⟩
    simp only [f, h, ↓reduceDIte]
    by_contra hne
    exact Set.disjoint_left.1 (hUd hne) h.choose_spec hmn
  refine ⟨f, Ultrafilter.eq_of_le fun P hP ↦ ?_⟩
  change f ⁻¹' P ∈ q
  set P' := P ∩ {n | a n ∈ closure (range b)}
  have hP' : P' ∈ p := Filter.inter_mem hP hA
  set Q := {m | ∃ n ∈ P', b m ∈ U n}
  have hQP : Q ⊆ f ⁻¹' P := by
    rintro m ⟨n, hn, hbm⟩
    rw [mem_preimage, hf m n hbm]
    exact hn.1
  refine Filter.mem_of_superset (mem_of_mem_closure_image hb hqb ?_) hQP
  have hsub : a '' P' ⊆ closure (b '' Q) := by
    rintro _ ⟨n, hn, rfl⟩
    have h1 : a n ∈ U n ∩ closure (range b) := ⟨haU n, hn.2⟩
    refine closure_mono ?_ ((hUo n).inter_closure h1)
    rintro _ ⟨hbU, m, rfl⟩
    exact ⟨m, ⟨n, hn, hbU⟩, rfl⟩
  exact closure_minimal hsub isClosed_closure (mem_closure_image_of_tendsto hpa hP')

/-- **Frolík's comparability lemma.** In a regular extremally disconnected space, if two discrete
sequences `a` and `b` converge to the same point along ultrafilters `p` and `q`, then `p` and `q`
are comparable in the Rudin–Keisler order. -/
theorem frolik_comparable {a b : ℕ → X} (ha : IsDiscreteSeq a) (hb : IsDiscreteSeq b)
    {p q : Ultrafilter ℕ} {x : X} (hpa : Tendsto a p (𝓝 x)) (hqb : Tendsto b q (𝓝 x)) :
    (∃ f : ℕ → ℕ, q.map f = p) ∨ ∃ g : ℕ → ℕ, p.map g = q := by
  by_cases hA : {n | a n ∈ closure (range b)} ∈ p
  · exact Or.inl (exists_map_eq_of_mem_closure_range ha hb hpa hqb hA)
  by_cases hB : {n | b n ∈ closure (range a)} ∈ q
  · exact Or.inr (exists_map_eq_of_mem_closure_range hb ha hqb hpa hB)
  exfalso
  have hS : {n | a n ∈ closure (range b)}ᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hA
  have hT : {n | b n ∈ closure (range a)}ᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.2 hB
  have hd := disjoint_closure_image_of_separated (a := a) (b := b)
    (S := {n | a n ∈ closure (range b)}ᶜ) (T := {n | b n ∈ closure (range a)}ᶜ)
    (fun n hn h ↦ hn (closure_mono (image_subset_range _ _) h))
    (fun n hn h ↦ hn (closure_mono (image_subset_range _ _) h))
  exact hd.ne_of_mem (mem_closure_image_of_tendsto hpa hS) (mem_closure_image_of_tendsto hqb hT) rfl

end ED


end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_001

-- Source: HomogeneousED/Independent.lean
section _Consolidated_002

/-!
# An independent family of continuum many Boolean functions on `ℕ`

We construct a family `χ A : ℕ → Bool`, indexed by the subsets `A` of `ℕ`, which is
*independent*: for finitely many distinct indices and arbitrary prescribed values there is a
point `n` at which every function of the family takes its prescribed value.

The construction is the classical one by codes. A *code* is a pair `(k, φ)` with `φ` a Boolean
function on the subsets of `{0, …, k - 1}` (given as characteristic functions); a set `A ⊆ ℕ`
evaluates the code `(k, φ)` to `φ (A ∩ {0, …, k - 1})`. Finitely many distinct sets have distinct
traces on some initial segment, so any finite pattern of values is realised by some code. The
codes form a countable set, and we transport the family to `ℕ` along an injection.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

/-- Boolean codes `(k, φ)`: a length `k` and a Boolean function on the subsets of
`{0, …, k - 1}`, given as characteristic functions. -/
abbrev BoolCode : Type := Σ k : ℕ, (Fin k → Bool) → Bool

open Classical in
/-- The trace of `A ⊆ ℕ` on `{0, …, k - 1}`, as a characteristic function. -/
def boolTrace (k : ℕ) (A : Set ℕ) : Fin k → Bool := fun i ↦ decide ((i : ℕ) ∈ A)

/-- The value of a Boolean code at a set `A ⊆ ℕ`. -/
def evalBoolCode (A : Set ℕ) (c : BoolCode) : Bool := c.2 (boolTrace c.1 A)

/-- Finitely many sets of naturals are separated by their traces on some initial segment. -/
theorem exists_boolTrace_injOn {I : Set (Set ℕ)} (hI : I.Finite) :
    ∃ k, ∀ A ∈ I, ∀ B ∈ I, boolTrace k A = boolTrace k B → A = B := by
  classical
  have hk : ∀ p : Set ℕ × Set ℕ, ∃ m : ℕ, p.1 ≠ p.2 → ¬ (m ∈ p.1 ↔ m ∈ p.2) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨0, fun h' ↦ (h' h).elim⟩
    · obtain ⟨m, hm⟩ : ∃ m, ¬ (m ∈ p.1 ↔ m ∈ p.2) := by
        by_contra hcon
        push Not at hcon
        exact h (Set.ext hcon)
      exact ⟨m, fun _ ↦ hm⟩
  choose m hm using hk
  obtain ⟨N, hN⟩ := ((hI.prod hI).image m).bddAbove
  refine ⟨N + 1, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hle : m (A, B) ≤ N := hN ⟨(A, B), ⟨hA, hB⟩, rfl⟩
  have := congrFun hAB ⟨m (A, B), Nat.lt_succ_of_le hle⟩
  simp only [boolTrace, decide_eq_decide] at this
  exact hm (A, B) hne this

/-- Every finite pattern of values on finitely many sets is realised by some code. -/
theorem exists_boolCode (P : Finset (Set ℕ)) (s : Set ℕ → Bool) :
    ∃ c : BoolCode, ∀ A ∈ P, evalBoolCode A c = s A := by
  classical
  obtain ⟨k, hk⟩ := exists_boolTrace_injOn P.finite_toSet
  let φ : (Fin k → Bool) → Bool := fun t ↦
    if h : ∃ A ∈ P, boolTrace k A = t then s h.choose else false
  refine ⟨⟨k, φ⟩, fun A hA ↦ ?_⟩
  have hex : ∃ B ∈ P, boolTrace k B = boolTrace k A := ⟨A, hA, rfl⟩
  have hB : hex.choose = A := hk _ hex.choose_spec.1 _ hA hex.choose_spec.2
  change φ (boolTrace k A) = s A
  simp only [φ, dite_eq_left hex, hB]

/-- **An independent family.** There are Boolean functions `χ A` on `ℕ`, one for each `A ⊆ ℕ`,
such that for every finite set `P` of indices and every assignment `s` of values some point `n`
has `χ A n = s A` for all `A ∈ P`. -/
theorem exists_independent :
    ∃ χ : Set ℕ → ℕ → Bool, ∀ (P : Finset (Set ℕ)) (s : Set ℕ → Bool), ∃ n, ∀ A ∈ P,
      χ A n = s A := by
  obtain ⟨e, he⟩ := exists_injective_nat BoolCode
  have : Nonempty BoolCode := ⟨⟨0, fun _ ↦ false⟩⟩
  refine ⟨fun A n ↦ evalBoolCode A (invFun e n), fun P s ↦ ?_⟩
  obtain ⟨c, hc⟩ := exists_boolCode P s
  exact ⟨e c, fun A hA ↦ by simp only [leftInverse_invFun he c, hc A hA]⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_002

-- Source: HomogeneousED/Homogeneous.lean
section _Consolidated_003

/-!
# Homogeneous extremally disconnected spaces have no infinite compact subsets

This file reduces Reznichenko's theorem (E. Reznichenko, *Homogeneous subspaces of products of
extremally disconnected spaces*, Topology Appl. 284 (2020), arXiv:1807.01549, Theorem 2 and
Corollary 4, read directly) to the existence of two Rudin–Keisler incomparable ultrafilters on `ℕ`.

Let `X` be a homogeneous regular Hausdorff extremally disconnected space with an infinite compact
subset `K`. Then `K` contains a discrete sequence `d`, which has a limit `x r ∈ K` along every
ultrafilter `r`. Given two ultrafilters `p` and `q`, homogeneity gives a homeomorphism `h` with
`h (x q) = x p`; then `d` converges to `x p` along `p` and the discrete sequence `h ∘ d` converges
to `x p` along `q`, so by Frolík's lemma (`frolik_comparable`) `p` and `q` are Rudin–Keisler
comparable. This follows the outline of Reznichenko's Proposition 1 and Theorem 2, specialised
to extremally disconnected spaces, with two departures: we apply Frolík's lemma directly in `X`
instead of passing, as in his Proposition 3, to the closure of a discrete sequence (a copy of
`βℕ`), and we work with regular rather than Tychonoff spaces (a regular extremally disconnected
space has a base of clopen sets, so nothing is lost).

## Main results

* `IsDiscreteSeq.exists_of_infinite`: an infinite subset of a Hausdorff space contains a discrete
  sequence.
* `rudinKeisler_comparable_of_infinite_compact`: in a homogeneous regular Hausdorff extremally
  disconnected space with an infinite compact subset, any two ultrafilters on `ℕ` are
  Rudin–Keisler comparable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

variable {X : Type*} [TopologicalSpace X]

/-- An infinite subset of a Hausdorff space contains (the range of) a discrete sequence. -/
theorem IsDiscreteSeq.exists_of_infinite [T2Space X] {K : Set X} (hK : K.Infinite) :
    ∃ d : ℕ → X, IsDiscreteSeq d ∧ ∀ n, d n ∈ K := by
  have : Infinite K := hK.to_subtype
  obtain ⟨U, hUi, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose y hy using fun n ↦ (hUi n).nonempty
  refine ⟨fun n ↦ (y n : X), fun n ↦ ?_, fun n ↦ (y n).property⟩
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.1 (hUo n)
  have hyV : (y n : X) ∈ V := by
    have : y n ∈ Subtype.val ⁻¹' V := hVU ▸ hy n
    exact this
  refine ⟨V, hVo.mem_nhds hyV, fun m hm ↦ ?_⟩
  by_contra hmn
  have hmU : y m ∈ U n := hVU ▸ (show y m ∈ Subtype.val ⁻¹' V from hm)
  exact Set.disjoint_left.1 (hUd hmn) (hy m) hmU

/-- **Reznichenko's reduction.** In a homogeneous regular Hausdorff extremally disconnected space
with an infinite compact subset, any two ultrafilters on `ℕ` are comparable in the Rudin–Keisler
order. -/
theorem rudinKeisler_comparable_of_infinite_compact [T2Space X] [RegularSpace X]
    [ExtremallyDisconnected X] (hhom : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {K : Set X}
    (hK : IsCompact K) (hKi : K.Infinite) (p q : Ultrafilter ℕ) :
    (∃ f : ℕ → ℕ, q.map f = p) ∨ ∃ g : ℕ → ℕ, p.map g = q := by
  obtain ⟨d, hd, hdK⟩ := IsDiscreteSeq.exists_of_infinite hKi
  have hlim : ∀ r : Ultrafilter ℕ, ∃ x, Tendsto d r (𝓝 x) := by
    intro r
    obtain ⟨x, -, hx⟩ := hK.ultrafilter_le_nhds (r.map d)
      (by rw [Ultrafilter.coe_map, le_principal_iff]; exact Filter.mem_map.2 (univ_mem' hdK))
    exact ⟨x, hx⟩
  obtain ⟨xp, hxp⟩ := hlim p
  obtain ⟨xq, hxq⟩ := hlim q
  obtain ⟨h, hh⟩ := hhom xq xp
  have hb : Tendsto (h ∘ d) q (𝓝 xp) := hh ▸ (h.continuous.tendsto xq).comp hxq
  exact frolik_comparable hd (hd.homeomorph h) hxp hb

/-- In a homogeneous regular Hausdorff extremally disconnected space, if there are two
Rudin–Keisler incomparable ultrafilters on `ℕ`, then every compact subset is finite. -/
theorem finite_of_isCompact_of_incomparable [T2Space X] [RegularSpace X]
    [ExtremallyDisconnected X] (hhom : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y)
    {p q : Ultrafilter ℕ} (hpq : ∀ f : ℕ → ℕ, p.map f ≠ q) (hqp : ∀ g : ℕ → ℕ, q.map g ≠ p)
    {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  rcases rudinKeisler_comparable_of_infinite_compact hhom hK hKi p q with ⟨f, hf⟩ | ⟨g, hg⟩
  · exact hqp f hf
  · exact hpq g hg

end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_003

-- Source: HomogeneousED/RudinKeisler.lean
section _Consolidated_004

/-!
# Two Rudin–Keisler incomparable ultrafilters on `ℕ`

We prove in ZFC that there are ultrafilters `p` and `q` on `ℕ` which are incomparable in the
Rudin–Keisler order: neither is the image of the other under a map `ℕ → ℕ`.

The existence of Rudin–Keisler incomparable ultrafilters in ZFC is due to K. Kunen
(*Ultrafilters and independent sets*, Trans. Amer. Math. Soc. 172 (1972)), by a construction with
independent families. Kunen's paper was not read for this file (it is known here only through
citations), and the recursion below is our own reconstruction of an independent-family argument
in that style; it is not taken from Kunen's text. Reznichenko's proof of the theorem in
`Theorem.lean` uses instead P. Simon's theorem that there are `2 ^ 𝔠` pairwise Rudin–Keisler
incomparable weak P-points (cited there, not read here); only two incomparable ultrafilters are
needed in our argument. In the notation of `TopologyByExample.OpenProblems.IsRudinKeislerBelow`,
the conclusion of `exists_rudinKeisler_incomparable` says that neither `q ≤_RK p` nor
`p ≤_RK q`.

Fix an independent family `χ A : ℕ → Bool` indexed by the `𝔠` subsets `A` of `ℕ`
(`exists_independent`). A *cell* is a set of the form `{n | χ i n = s i for all i ∈ P}` with `P`
finite. A family `F` of subsets of `ℕ` is *independent off* a set `J` of indices when every finite
intersection of members of `F` meets every cell whose support avoids `J`. We build, by a
transfinite recursion of length `𝔠` organised with Zorn's lemma, two families `F` and `G` that are
independent off sets `J` growing by finitely many indices at each step, while dealing at each step
with one map `f : ℕ → ℕ`: we add a set `S` to `G` and a set `W` to `F` with `W` disjoint from
`f ⁻¹' S`. Using a fresh index `ξ` and its atom `A = {n | χ ξ n = true}`, either the complement
of `f ⁻¹' A` can be added to `F` (and `A` to `G`), or some finite intersection of `F` with a cell
lies inside `f ⁻¹' A`, and then that intersection can be added to `F` and the complement of `A`
to `G` after freezing the indices of the cell. At the end, `F` and `G` have the finite
intersection property, and any ultrafilters `p ⊇ F` and `q ⊇ G` satisfy `p.map f ≠ q` and
`q.map g ≠ p` for all maps `f` and `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

/-- A fixed independent family of Boolean functions on `ℕ`, indexed by the subsets of `ℕ`. -/
def chi : Set ℕ → ℕ → Bool := Classical.choose exists_independent

/-- Independence of `chi`: every finite pattern of values is realised at some point. -/
theorem chi_spec (P : Finset (Set ℕ)) (s : Set ℕ → Bool) : ∃ n, ∀ A ∈ P, chi A n = s A :=
  Classical.choose_spec exists_independent P s

/-- The cell of a finite support `P` and signs `s`: the points where each `chi i`, `i ∈ P`, takes
the value `s i`. -/
def cell (P : Finset (Set ℕ)) (s : Set ℕ → Bool) : Set ℕ := {n | ∀ i ∈ P, chi i n = s i}

/-- `Indep F J`: every finite intersection of members of `F` meets every cell whose support
avoids `J`. -/
def Indep (F J : Set (Set ℕ)) : Prop :=
  ∀ Z : Finset (Set ℕ), (↑Z : Set (Set ℕ)) ⊆ F → ∀ (P : Finset (Set ℕ)) (s : Set ℕ → Bool),
    (∀ i ∈ P, i ∉ J) → (⋂₀ (↑Z : Set (Set ℕ)) ∩ cell P s).Nonempty

/-- The empty family is independent off the empty set of indices. -/
theorem indep_empty : Indep ∅ ∅ := by
  intro Z hZ P s _
  have hZe : (↑Z : Set (Set ℕ)) = ∅ := subset_empty_iff.1 hZ
  obtain ⟨n, hn⟩ := chi_spec P s
  exact ⟨n, by rw [hZe, sInter_empty]; exact ⟨mem_univ _, hn⟩⟩

/-- Independence passes to smaller families and larger sets of frozen indices. -/
theorem Indep.mono {F F' J J' : Set (Set ℕ)} (h : Indep F J) (hF : F' ⊆ F) (hJ : J ⊆ J') :
    Indep F' J' :=
  fun Z hZ P s hP ↦ h Z (hZ.trans hF) P s (fun i hi hiJ ↦ hP i hi (hJ hiJ))

/-- An independent family has the finite intersection property. -/
theorem Indep.fip {F J : Set (Set ℕ)} (h : Indep F J) :
    ∀ t ⊆ F, t.Finite → (⋂₀ t).Nonempty := by
  intro t ht hfin
  obtain ⟨n, hn, -⟩ := h hfin.toFinset (by simpa using ht) ∅ (fun _ ↦ false) (by simp)
  exact ⟨n, by simpa using hn⟩

open Classical in
/-- Two cells with disjoint supports intersect in a cell. -/
theorem cell_union_subset {P P' : Finset (Set ℕ)} (s s' : Set ℕ → Bool) (h : Disjoint P P') :
    cell (P ∪ P') (fun i ↦ if i ∈ P then s i else s' i) ⊆ cell P s ∩ cell P' s' := by
  intro n hn
  refine ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · have := hn i (Finset.mem_union_left _ hi)
    simpa [hi] using this
  · have hi' : i ∉ P := Finset.disjoint_right.1 h hi
    have := hn i (Finset.mem_union_right _ hi)
    simpa [hi'] using this

/-- Removing `T` from a finite family and intersecting with `T` again shrinks the intersection. -/
theorem sInter_erase_inter_subset (Z : Finset (Set ℕ)) (T : Set ℕ) :
    ⋂₀ (↑(Z.erase T) : Set (Set ℕ)) ∩ T ⊆ ⋂₀ (↑Z : Set (Set ℕ)) := by
  classical
  rintro n ⟨h1, h2⟩ U hU
  by_cases hUT : U = T
  · exact hUT ▸ h2
  · exact h1 U (Finset.mem_coe.2 (Finset.mem_erase.2 ⟨hUT, hU⟩))

/-- If a finite family lies in `insert T F`, removing `T` leaves a family in `F`. -/
theorem coe_erase_subset {Z : Finset (Set ℕ)} {T : Set ℕ} {F : Set (Set ℕ)}
    (h : (↑Z : Set (Set ℕ)) ⊆ insert T F) : (↑(Z.erase T) : Set (Set ℕ)) ⊆ F := by
  classical
  intro U hU
  obtain ⟨hUT, hUZ⟩ := Finset.mem_erase.1 (Finset.mem_coe.1 hU)
  exact (h hUZ).resolve_left hUT

/-- An atom `{n | chi ξ n = b}` of a non-frozen index `ξ` can be added to an independent family,
provided `ξ` is frozen afterwards. -/
theorem Indep.insert_atom {G J K : Set (Set ℕ)} (h : Indep G J) {ξ : Set ℕ} (hξ : ξ ∉ J)
    (hξK : ξ ∈ K) (hJK : J ⊆ K) (b : Bool) : Indep (insert {n | chi ξ n = b} G) K := by
  classical
  intro Z hZ P s hP
  obtain ⟨n, hn1, hn2⟩ := h (Z.erase {n | chi ξ n = b}) (coe_erase_subset hZ) (insert ξ P)
    (fun i ↦ if i = ξ then b else s i) (by
      intro i hi hiJ
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact hξ hiJ
      · exact hP i hi (hJK hiJ))
  refine ⟨n, sInter_erase_inter_subset _ _ ⟨hn1, ?_⟩, fun i hi ↦ ?_⟩
  · have := hn2 ξ (Finset.mem_insert_self _ _)
    simpa using this
  · have hne : i ≠ ξ := fun he ↦ hP i hi (he ▸ hξK)
    have := hn2 i (Finset.mem_insert_of_mem hi)
    simpa [hne] using this

/-- The witness that the map `f` has been dealt with: some `S` contains a member of `G` and has
preimage under `f` disjoint from a member of `F`. -/
def Wit (f : ℕ → ℕ) (F G : Set (Set ℕ)) : Prop :=
  ∃ S : Set ℕ, (∃ V ∈ G, V ⊆ S) ∧ ∃ W ∈ F, W ⊆ (f ⁻¹' S)ᶜ

/-- Witnesses persist when the families grow. -/
theorem Wit.mono {f : ℕ → ℕ} {F G F' G' : Set (Set ℕ)} (h : Wit f F G) (hF : F ⊆ F')
    (hG : G ⊆ G') : Wit f F' G' := by
  obtain ⟨S, ⟨V, hV, hVS⟩, W, hW, hWS⟩ := h
  exact ⟨S, ⟨V, hG hV, hVS⟩, W, hF hW, hWS⟩

/-- A witness separates `p.map f` from `q` whenever `p ⊇ F` and `q ⊇ G`. -/
theorem Wit.map_ne {f : ℕ → ℕ} {F G : Set (Set ℕ)} (h : Wit f F G) {p q : Ultrafilter ℕ}
    (hp : ∀ U ∈ F, U ∈ p) (hq : ∀ U ∈ G, U ∈ q) : p.map f ≠ q := by
  intro hpq
  obtain ⟨S, ⟨V, hV, hVS⟩, W, hW, hWS⟩ := h
  have hS : S ∈ q := mem_of_superset (hq V hV) hVS
  rw [← hpq, Ultrafilter.mem_map] at hS
  have hc : (f ⁻¹' S)ᶜ ∈ p := mem_of_superset (hp W hW) hWS
  exact (Ultrafilter.compl_notMem_iff.2 hS) hc

/-- **The step lemma.** Given families `F` and `G` independent off `J`, a non-frozen index `ξ` and
a map `f`, both families can be enlarged, freezing finitely many more indices, so that `f` is
dealt with. -/
theorem step {F G J : Set (Set ℕ)} (hF : Indep F J) (hG : Indep G J) {ξ : Set ℕ} (hξ : ξ ∉ J)
    (f : ℕ → ℕ) :
    ∃ F' G' : Set (Set ℕ), ∃ E : Finset (Set ℕ), F ⊆ F' ∧ G ⊆ G' ∧ Indep F' (J ∪ ↑E) ∧
      Indep G' (J ∪ ↑E) ∧ Wit f F' G' := by
  classical
  set A : Set ℕ := {n | chi ξ n = true} with hA
  set T : Set ℕ := (f ⁻¹' A)ᶜ with hT
  by_cases h1 : Indep (insert T F) (J ∪ ↑({ξ} : Finset (Set ℕ)))
  · exact ⟨insert T F, insert A G, {ξ}, subset_insert _ _, subset_insert _ _, h1,
      hG.insert_atom hξ (by simp) subset_union_left true,
      A, ⟨A, mem_insert _ _, subset_rfl⟩, T, mem_insert _ _, subset_rfl⟩
  · simp only [Indep, not_forall, exists_prop] at h1
    obtain ⟨Z, hZ, P, s, hP, hempty⟩ := h1
    set W : Set ℕ := ⋂₀ (↑(Z.erase T) : Set (Set ℕ)) ∩ cell P s with hWdef
    have hW : W ⊆ f ⁻¹' A := by
      intro n hn
      by_contra hnA
      exact hempty ⟨n, sInter_erase_inter_subset Z T ⟨hn.1, hnA⟩, hn.2⟩
    refine ⟨insert W F, insert {n | chi ξ n = false} G, insert ξ P, subset_insert _ _,
      subset_insert _ _, ?_, hG.insert_atom hξ (by simp) subset_union_left false,
      {n | chi ξ n = false}, ⟨_, mem_insert _ _, subset_rfl⟩, W, mem_insert _ _, ?_⟩
    · intro Z' hZ' P' s' hP'
      have hdisj : Disjoint P P' :=
        Finset.disjoint_left.2 fun i hi hi' ↦ hP' i hi' (Or.inr (by simp [hi]))
      obtain ⟨n, hn1, hn2⟩ := hF (Z'.erase W ∪ Z.erase T)
        (by rw [Finset.coe_union]
            exact union_subset (coe_erase_subset hZ') (coe_erase_subset hZ))
        (P ∪ P') (fun i ↦ if i ∈ P then s i else s' i) (by
          intro i hi hiJ
          rcases Finset.mem_union.1 hi with hi | hi
          · exact hP i hi (Or.inl hiJ)
          · exact hP' i hi (Or.inl hiJ))
      rw [Finset.coe_union, sInter_union] at hn1
      obtain ⟨hc, hc'⟩ := cell_union_subset s s' hdisj hn2
      exact ⟨n, sInter_erase_inter_subset Z' W ⟨hn1.1, hn1.2, hc⟩, hc'⟩
    · intro n hn
      have h' : chi ξ (f n) = true := hW hn
      change ¬ chi ξ (f n) = false
      simp [h']

/-- Each family that is independent off some set of indices extends to an ultrafilter. -/
theorem exists_ultrafilter_of_indep {F J : Set (Set ℕ)} (h : Indep F J) :
    ∃ p : Ultrafilter ℕ, ∀ U ∈ F, U ∈ p := by
  have : (generate F).NeBot := generate_neBot_iff.2 h.fip
  exact ⟨Ultrafilter.of (generate F),
    fun U hU ↦ Ultrafilter.of_le (generate F) (mem_generate_of_mem hU)⟩

/-- The steps of the recursion: maps `f` with `p.map f ≠ q` to be ensured (left), and maps `g`
with `q.map g ≠ p` to be ensured (right). -/
abbrev Steps : Type := (ℕ → ℕ) ⊕ (ℕ → ℕ)

/-- There are continuum many steps. -/
theorem mk_steps : #Steps = 𝔠 := by
  have h : #(ℕ → ℕ) = 𝔠 := by rw [← power_def, mk_nat, aleph0_power_aleph0]
  rw [mk_sum, lift_id, h, add_eq_self aleph0_le_continuum]

/-- The requirement attached to a step, for the families `F` (for `p`) and `G` (for `q`). -/
def StepDone (F G : Set (Set ℕ)) : Steps → Prop
  | .inl f => Wit f F G
  | .inr g => Wit g G F

/-- Requirements persist when the families grow. -/
theorem StepDone.mono {F G F' G' : Set (Set ℕ)} {t : Steps} (h : StepDone F G t)
    (hF : F ⊆ F') (hG : G ⊆ G') : StepDone F' G' t := by
  cases t with
  | inl f => exact Wit.mono h hF hG
  | inr g => exact Wit.mono h hG hF

/-- The indices frozen by the steps in `S`, with `u t` the indices frozen at step `t`. -/
def support (S : Set Steps) (u : Steps → Finset (Set ℕ)) : Set (Set ℕ) :=
  ⋃ t ∈ S, (↑(u t) : Set (Set ℕ))

/-- A partial stage of the recursion along the well-order `r` of the steps: a downward closed set
`S` of steps already dealt with, the two families, and the indices frozen at each step. -/
structure State (r : Steps → Steps → Prop) where
  /-- The steps dealt with. -/
  S : Set Steps
  /-- The family to be contained in `p`. -/
  F : Set (Set ℕ)
  /-- The family to be contained in `q`. -/
  G : Set (Set ℕ)
  /-- The indices frozen at each step. -/
  u : Steps → Finset (Set ℕ)
  /-- The steps done form an initial segment. -/
  down : ∀ ⦃t t' : Steps⦄, r t t' → t' ∈ S → t ∈ S
  /-- `F` is independent off the frozen indices. -/
  indepF : Indep F (support S u)
  /-- `G` is independent off the frozen indices. -/
  indepG : Indep G (support S u)
  /-- Every step done has its requirement met. -/
  done : ∀ t ∈ S, StepDone F G t

variable {r : Steps → Steps → Prop}

/-- Stages are preordered by extension. -/
instance : Preorder (State r) where
  le a b := a.S ⊆ b.S ∧ a.F ⊆ b.F ∧ a.G ⊆ b.G ∧ ∀ t ∈ a.S, a.u t = b.u t
  le_refl _ := ⟨subset_rfl, subset_rfl, subset_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ hab hbc := ⟨hab.1.trans hbc.1, hab.2.1.trans hbc.2.1,
    hab.2.2.1.trans hbc.2.2.1, fun t ht ↦ (hab.2.2.2 t ht).trans (hbc.2.2.2 t (hab.1 ht))⟩

/-- The initial stage: nothing done, empty families. -/
def State.init (r : Steps → Steps → Prop) : State r where
  S := ∅
  F := ∅
  G := ∅
  u := fun _ ↦ ∅
  down := fun _ _ _ h ↦ h.elim
  indepF := indep_empty.mono subset_rfl (empty_subset _)
  indepG := indep_empty.mono subset_rfl (empty_subset _)
  done := fun _ h ↦ h.elim

open Classical in
/-- The frozen indices of the union of a chain of stages. -/
def chainU (c : Set (State r)) (t : Steps) : Finset (Set ℕ) :=
  if h : ∃ x ∈ c, t ∈ x.S then h.choose.u t else ∅

/-- On a member of a chain, the frozen indices of the union agree with those of the member. -/
theorem chainU_eq {c : Set (State r)} (hc : IsChain (· ≤ ·) c) {x : State r} (hx : x ∈ c)
    {t : Steps} (ht : t ∈ x.S) : chainU c t = x.u t := by
  have h : ∃ x ∈ c, t ∈ x.S := ⟨x, hx, ht⟩
  rw [chainU, dite_eq_left h]
  obtain ⟨hy, hty⟩ := h.choose_spec
  rcases hc.total hy hx with hle | hle
  · exact hle.2.2.2 t hty
  · exact (hle.2.2.2 t ht).symm

/-- The frozen indices of a member of a chain are frozen in the union. -/
theorem support_subset_chain {c : Set (State r)} (hc : IsChain (· ≤ ·) c) {x : State r}
    (hx : x ∈ c) : support x.S x.u ⊆ support (⋃ y ∈ c, y.S) (chainU c) := by
  intro i hi
  obtain ⟨t, ht, hit⟩ := mem_iUnion₂.1 hi
  exact mem_iUnion₂.2 ⟨t, mem_iUnion₂.2 ⟨x, hx, ht⟩, by rwa [chainU_eq hc hx ht]⟩

/-- A finite subset of the union of a monotone selection along a nonempty chain lies in the
selection of a single member. -/
theorem exists_mem_chain_of_finset {c : Set (State r)} (hc : IsChain (· ≤ ·) c)
    (hne : c.Nonempty) (sel : State r → Set (Set ℕ)) (hsel : ∀ x y, x ≤ y → sel x ⊆ sel y)
    (Z : Finset (Set ℕ)) (hZ : ∀ z ∈ Z, ∃ x ∈ c, z ∈ sel x) :
    ∃ x ∈ c, (↑Z : Set (Set ℕ)) ⊆ sel x := by
  classical
  induction Z using Finset.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    exact ⟨x, hx, by simp⟩
  | insert z Z _ ih =>
    obtain ⟨x, hx, hxZ⟩ := ih (fun w hw ↦ hZ w (Finset.mem_insert_of_mem hw))
    obtain ⟨y, hy, hzy⟩ := hZ z (Finset.mem_insert_self _ _)
    rw [Finset.coe_insert]
    rcases hc.total hx hy with hle | hle
    · exact ⟨y, hy, insert_subset hzy (hxZ.trans (hsel _ _ hle))⟩
    · exact ⟨x, hx, insert_subset (hsel _ _ hle hzy) hxZ⟩

/-- Independence passes to unions of chains. -/
theorem indep_chain {c : Set (State r)} (hc : IsChain (· ≤ ·) c) (hne : c.Nonempty)
    (sel : State r → Set (Set ℕ)) (hsel : ∀ x y, x ≤ y → sel x ⊆ sel y)
    (hind : ∀ x : State r, Indep (sel x) (support x.S x.u)) :
    Indep (⋃ x ∈ c, sel x) (support (⋃ y ∈ c, y.S) (chainU c)) := by
  intro Z hZ P s hP
  obtain ⟨x, hx, hxZ⟩ := exists_mem_chain_of_finset hc hne sel hsel Z
    (fun z hz ↦ by simpa using hZ hz)
  exact ((hind x).mono subset_rfl (support_subset_chain hc hx)) Z hxZ P s hP

/-- The union of a nonempty chain of stages. -/
def chainSup (c : Set (State r)) (hc : IsChain (· ≤ ·) c) (hne : c.Nonempty) : State r where
  S := ⋃ x ∈ c, x.S
  F := ⋃ x ∈ c, x.F
  G := ⋃ x ∈ c, x.G
  u := chainU c
  down := by
    intro t t' h ht'
    obtain ⟨x, hx, ht'x⟩ := mem_iUnion₂.1 ht'
    exact mem_iUnion₂.2 ⟨x, hx, x.down h ht'x⟩
  indepF := indep_chain hc hne State.F (fun _ _ h ↦ h.2.1) (fun x ↦ x.indepF)
  indepG := indep_chain hc hne State.G (fun _ _ h ↦ h.2.2.1) (fun x ↦ x.indepG)
  done := by
    intro t ht
    obtain ⟨x, hx, htx⟩ := mem_iUnion₂.1 ht
    exact (x.done t htx).mono (subset_biUnion_of_mem (u := State.F) hx)
      (subset_biUnion_of_mem (u := State.G) hx)

/-- The union of a chain bounds each of its members. -/
theorem le_chainSup {c : Set (State r)} (hc : IsChain (· ≤ ·) c) (hne : c.Nonempty)
    {x : State r} (hx : x ∈ c) : x ≤ chainSup c hc hne :=
  ⟨subset_biUnion_of_mem (u := State.S) hx, subset_biUnion_of_mem (u := State.F) hx,
    subset_biUnion_of_mem (u := State.G) hx, fun _ ht ↦ (chainU_eq hc hx ht).symm⟩

/-- A stage can be extended by a step `s` all of whose predecessors are done, given an index `ξ`
not yet frozen. -/
theorem State.exists_extend (x : State r) {s : Steps} (hs : s ∉ x.S)
    (hmin : ∀ t, r t s → t ∈ x.S) {ξ : Set ℕ} (hξ : ξ ∉ support x.S x.u) :
    ∃ y : State r, x ≤ y ∧ s ∈ y.S := by
  classical
  obtain ⟨F', G', E, hFF, hGG, hF', hG', hdone⟩ : ∃ F' G' : Set (Set ℕ), ∃ E : Finset (Set ℕ),
      x.F ⊆ F' ∧ x.G ⊆ G' ∧ Indep F' (support x.S x.u ∪ ↑E) ∧
      Indep G' (support x.S x.u ∪ ↑E) ∧ StepDone F' G' s := by
    cases s with
    | inl f => exact step x.indepF x.indepG hξ f
    | inr g =>
      obtain ⟨G', F', E, h1, h2, h3, h4, h5⟩ := step x.indepG x.indepF hξ g
      exact ⟨F', G', E, h2, h1, h4, h3, h5⟩
  have hsupp : support x.S x.u ∪ ↑E ⊆ support (insert s x.S) (Function.update x.u s E) := by
    rintro i (hi | hi)
    · obtain ⟨t, ht, hit⟩ := mem_iUnion₂.1 hi
      have hts : t ≠ s := fun h ↦ hs (h ▸ ht)
      exact mem_iUnion₂.2 ⟨t, mem_insert_of_mem _ ht, by rwa [Function.update_of_ne hts]⟩
    · exact mem_iUnion₂.2 ⟨s, mem_insert _ _, by rwa [Function.update_self]⟩
  refine ⟨State.mk (insert s x.S) F' G' (Function.update x.u s E) ?_
      (hF'.mono subset_rfl hsupp) (hG'.mono subset_rfl hsupp) ?_,
    ⟨subset_insert _ _, hFF, hGG, fun t ht ↦ ?_⟩, mem_insert _ _⟩
  · intro t t' h ht'
    rcases ht' with rfl | ht'
    · exact mem_insert_of_mem _ (hmin t h)
    · exact mem_insert_of_mem _ (x.down h ht')
  · intro t ht
    rcases ht with rfl | ht
    · exact hdone
    · exact (x.done t ht).mono hFF hGG
  · exact (Function.update_of_ne (fun h : t = s ↦ hs (h ▸ ht)) _ _).symm

/-- The recursion succeeds: there are families `F` and `G`, each independent off some set of
indices, meeting every requirement. -/
theorem exists_final_families : ∃ F G : Set (Set ℕ), (∃ J, Indep F J) ∧ (∃ J, Indep G J) ∧
    ∀ t, StepDone F G t := by
  obtain ⟨r, wo, hr⟩ := Cardinal.exists_ord_eq Steps
  have := wo
  obtain ⟨m, hm⟩ := zorn_le (α := State r) (fun c hc ↦ by
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨State.init r, by simp⟩
    · exact ⟨chainSup c hc hne, fun x hx ↦ le_chainSup hc hne hx⟩)
  refine ⟨m.F, m.G, ⟨_, m.indepF⟩, ⟨_, m.indepG⟩, fun t ↦ ?_⟩
  suffices hS : m.S = univ from m.done t (hS ▸ mem_univ t)
  by_contra hS
  obtain ⟨t₀, ht₀⟩ := (ne_univ_iff_exists_notMem _).1 hS
  set s := wo.wf.min {t | t ∉ m.S} ⟨t₀, ht₀⟩ with hsdef
  have hs : s ∉ m.S := wo.wf.min_mem {t | t ∉ m.S} ⟨t₀, ht₀⟩
  have hmin : ∀ t, r t s → t ∈ m.S := fun t h ↦ by
    by_contra ht
    exact wo.wf.not_lt_min {t | t ∉ m.S} ht h
  have hSsub : m.S ⊆ {t | r t s} := by
    intro t ht
    rcases trichotomous_of r t s with h | rfl | h
    · exact h
    · exact absurd ht hs
    · exact absurd (m.down h ht) hs
  have hScard : #m.S < 𝔠 := by
    refine (mk_le_mk_of_subset hSsub).trans_lt ?_
    rw [← mk_steps]
    have := card_typein_lt s hr
    rwa [Ordinal.card_typein] at this
  have hJ : #(support m.S m.u) < 𝔠 := by
    refine (mk_biUnion_le _ _).trans_lt ?_
    refine (mul_le_mul' le_rfl (ciSup_le' fun t ↦ ?_)).trans_lt
      (mul_lt_of_lt aleph0_le_continuum hScard aleph0_lt_continuum)
    exact mk_le_aleph0_iff.2 (Finset.finite_toSet _).countable.to_subtype
  have hne : support m.S m.u ≠ univ := fun h ↦ by
    rw [h, mk_univ, mk_set_nat] at hJ
    exact lt_irrefl _ hJ
  obtain ⟨ξ, hξ⟩ := (ne_univ_iff_exists_notMem _).1 hne
  obtain ⟨y, hxy, hsy⟩ := m.exists_extend hs hmin hξ
  exact hs ((hm hxy).1 hsy)

/-- **Rudin–Keisler incomparable ultrafilters (ZFC).** There are ultrafilters `p` and `q` on `ℕ`
neither of which is the image of the other under a map `ℕ → ℕ`. -/
theorem exists_rudinKeisler_incomparable :
    ∃ p q : Ultrafilter ℕ, (∀ f : ℕ → ℕ, p.map f ≠ q) ∧ (∀ g : ℕ → ℕ, q.map g ≠ p) := by
  obtain ⟨F, G, ⟨J, hF⟩, ⟨J', hG⟩, hdone⟩ := exists_final_families
  obtain ⟨p, hp⟩ := exists_ultrafilter_of_indep hF
  obtain ⟨q, hq⟩ := exists_ultrafilter_of_indep hG
  exact ⟨p, q, fun f ↦ Wit.map_ne (hdone (.inl f)) hp hq,
    fun g ↦ Wit.map_ne (hdone (.inr g)) hq hp⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousED

end
end _Consolidated_004
