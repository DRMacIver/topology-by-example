/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Topology.Separation.Regular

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
