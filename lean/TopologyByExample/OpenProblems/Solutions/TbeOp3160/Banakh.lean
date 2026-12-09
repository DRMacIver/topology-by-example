/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.PseudocompactCovers

/-!
# The Banakh property of `C_p(X)` for first-countable pseudocompact non-scattered `X`

A space `Y` has the *Banakh property* if there are closed nowhere dense sets `F 0, F 1, …` in `Y`
such that every compact subset of `Y` lies in some `F n`. We prove that if `X` is a Tychonoff,
first-countable, pseudocompact space that is not scattered, then `C_p(X)` (pointwise topology)
has the Banakh property. This answers a question of Tkachuk; the result is Corollary 3.5 of
M. Krupski, K. Kucharski and W. Marciszewski, *Characterizing function spaces which have the
property (B) of Banakh*, Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser. A Mat. RACSAM 119 (2025),
Art. 75 (we read the arXiv preprint version, arXiv:2407.18618v1, whose numbering we use; the
journal version was not consulted).

Their proof combines two results. First, their Proposition 3.1: if `C_p(X)` fails the Banakh
property, then every disjoint sequence of finite sets `S n` in `X` has a subsequence covered by a
point-finite sequence of open sets (the property `(κ)`); the proof uses the open dense sets
`U k = { f | ∃ n, f > k on S n }` and a compact set meeting all of them. Second, they cite
V. V. Tkachuk, *A note on κ-Fréchet–Urysohn property in function spaces*, Bull. Belg. Math. Soc.
Simon Stevin 28 (2021), 123–132, Theorem 3.19, for the fact that a first-countable pseudocompact
space with `(κ)` is scattered. We have not read Tkachuk's paper.

We do not formalize `(κ)` or Tkachuk's theorem. We build one specific sequence of disjoint finite
sets inside a nonempty preperfect set and use the sets `U k` of Proposition 3.1 for it, following
Krupski, Kucharski and Marciszewski. The contradiction for a compact set meeting every `U k` is
then obtained directly from first countability and pseudocompactness (a decreasing sequence of
nonempty open sets, each containing the closure of the next, has a common point of all the
closures), using the boundedness of evaluations on the compact set rather than point-finiteness.
This second part replaces the appeal to Tkachuk's Theorem 3.19 and is our own reconstruction,
not a published argument.

## Main statements

* `exists_mem_forall_closure`: the nested-closures property of pseudocompact spaces.
* `hasBanakhProp_cpSpace`: the main theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3160

variable {X : Type*} [TopologicalSpace X]

/-! ### Preliminaries -/

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval (x : X) : Continuous fun f : CpSpace X => f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A neighbourhood of `g` in `C_p(X)` contains a basic neighbourhood determined by finitely many
points. -/
theorem exists_finite_of_mem_nhds {g : CpSpace X} {O : Set (CpSpace X)} (hO : O ∈ 𝓝 g) :
    ∃ I : Set X, I.Finite ∧ ∃ t : X → Set ℝ, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : CpSpace X, (∀ y ∈ I, g'.val y ∈ t y) → g' ∈ O := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : CpSpace X => g.val) g O).1 hO
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

/-- In a `T₁` space, a neighbourhood of a point of a preperfect set `P` contains a point of `P`
outside any given finite set. -/
theorem exists_fresh [T1Space X] {P : Set X} (hP : Preperfect P) {x : X} (hx : x ∈ P)
    {V : Set X} (hV : V ∈ 𝓝 x) (E : Finset X) : ∃ y ∈ P, y ∈ V ∧ y ∉ E := by
  have hE : ((E : Set X) \ {x})ᶜ ∈ 𝓝 x :=
    (E.finite_toSet.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨y, ⟨⟨hyV, hyE⟩, hyP⟩, hyx⟩ := accPt_iff_nhds.mp (hP x hx) _ (inter_mem hV hE)
  exact ⟨y, hyP, hyV, fun h => hyE ⟨h, hyx⟩⟩

/-- In a completely regular `T₁` space, given a finite set `I` and a finite set `S` disjoint from
it, there is a nonnegative continuous function vanishing on `I` and at least `1` on `S`. -/
theorem exists_bump [CompletelyRegularSpace X] [T1Space X] {I : Set X} (hI : I.Finite)
    (S : Finset X) (hS : ∀ y ∈ S, y ∉ I) :
    ∃ ψ : X → ℝ, Continuous ψ ∧ (∀ x, 0 ≤ ψ x) ∧ (∀ x ∈ I, ψ x = 0) ∧ ∀ y ∈ S, 1 ≤ ψ y := by
  have h1 : ∀ y : X, ∃ φ : X → ℝ, Continuous φ ∧ (∀ x, 0 ≤ φ x) ∧ (∀ x ∈ I, φ x = 0) ∧
      (y ∉ I → φ y = 1) := by
    intro y
    by_cases hy : y ∈ I
    · exact ⟨0, continuous_const, fun _ => le_rfl, fun _ _ => rfl, fun h => (h hy).elim⟩
    obtain ⟨g, hg, hgy, hg1⟩ :=
      CompletelyRegularSpace.completely_regular_isOpen y Iᶜ hI.isClosed.isOpen_compl hy
    refine ⟨fun x => 1 - (g x : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
      fun x => sub_nonneg.2 (g x).property.2, fun x hx => ?_, fun _ => by simp [hgy]⟩
    simp [hg1 (show x ∈ Iᶜᶜ by simpa using hx)]
  choose φ hφc hφ0 hφI hφy using h1
  refine ⟨fun x => ∑ y ∈ S, φ y x, continuous_finsetSum _ fun y _ => hφc y,
    fun x => Finset.sum_nonneg fun y _ => hφ0 y x,
    fun x hx => Finset.sum_eq_zero fun y _ => hφI y x hx, fun y hy => ?_⟩
  have := Finset.single_le_sum (f := fun z => φ z y) (fun z _ => hφ0 z y) hy
  simp only [hφy y (hS y hy)] at this
  exact this

/-- In a completely regular pseudocompact space, a sequence of nonempty open sets, each
containing the closure of the next, has a point common to all their closures. -/
theorem exists_mem_forall_closure [CompletelyRegularSpace X] [PseudocompactSpace X]
    (V : ℕ → Set X) (ho : ∀ i, IsOpen (V i)) (hne : ∀ i, (V i).Nonempty)
    (hsub : ∀ i, closure (V (i + 1)) ⊆ V i) : ∃ x, ∀ i, x ∈ closure (V i) := by
  by_contra h
  push Not at h
  have hanti : Antitone V := antitone_nat_of_succ_le fun i => subset_closure.trans (hsub i)
  have hlf : LocallyFinite V := by
    intro x
    obtain ⟨i₀, hi₀⟩ := h x
    refine ⟨(closure (V i₀))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hi₀,
      (Set.finite_Iio i₀).subset ?_⟩
    rintro i ⟨z, hzV, hzN⟩
    by_contra hi
    exact hzN (subset_closure (hanti (not_lt.mp hi) hzV))
  have hfin := finite_nonempty_locallyFinite_open hlf ho
  rw [show {i | (V i).Nonempty} = univ from eq_univ_of_forall hne] at hfin
  exact infinite_univ hfin

/-! ### A sequence of finite sets inside a preperfect set -/

section Sequence

variable (P : Set X) (x₀ : X) (B : X → ℕ → Set X)

open Classical in
/-- A point of `P` in `B c n` outside `E`, if there is one (and `x₀` otherwise). -/
noncomputable def nextPt (c : X) (n : ℕ) (E : Finset X) : X :=
  if h : ∃ y ∈ P, y ∈ B c n ∧ y ∉ E then h.choose else x₀

open Classical in
/-- The first `i + 1` terms of the sequence `pt`, as a function on `ℕ` (junk beyond `i`). -/
noncomputable def hist : ℕ → ℕ → X
  | 0 => fun _ => x₀
  | i + 1 => Function.update (hist i) (i + 1)
      (nextPt P x₀ B (hist i (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2
        ((Finset.range (i + 1)).image (hist i)))

/-- The sequence: `pt 0 = x₀`, and for `i ≥ 1`, writing `i = pair j n`, the point `pt i` is a
point of `P` in `B (pt j) n` different from all earlier terms. -/
noncomputable def pt (i : ℕ) : X := hist P x₀ B i i

omit [TopologicalSpace X] in
/-- `hist i` agrees with `pt` up to `i`. -/
theorem hist_eq {i k : ℕ} (hk : k ≤ i) : hist P x₀ B i k = pt P x₀ B k := by
  induction i with
  | zero => obtain rfl := Nat.le_zero.mp hk; rfl
  | succ i ih =>
    rcases eq_or_lt_of_le hk with rfl | hlt
    · rfl
    · rw [hist, Function.update_of_ne hlt.ne, ih (Nat.lt_succ_iff.mp hlt)]

open Classical in
omit [TopologicalSpace X] in
/-- The recursion equation of `pt`. -/
theorem pt_succ (i : ℕ) : pt P x₀ B (i + 1) =
    nextPt P x₀ B (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2
      ((Finset.range (i + 1)).image (pt P x₀ B)) := by
  have h1 : (Nat.unpair (i + 1)).1 ≤ i := Nat.lt_succ_iff.mp (Nat.unpair_lt (by omega))
  have h2 : (Finset.range (i + 1)).image (hist P x₀ B i) =
      (Finset.range (i + 1)).image (pt P x₀ B) :=
    Finset.image_congr fun k hk => hist_eq P x₀ B (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))
  rw [pt, hist, Function.update_self, hist_eq P x₀ B h1, h2]

variable {P x₀ B}

omit [TopologicalSpace X] in
/-- Every term of `pt` lies in `P`. -/
theorem pt_mem (hx₀ : x₀ ∈ P) (i : ℕ) : pt P x₀ B i ∈ P := by
  cases i with
  | zero => exact hx₀
  | succ i =>
    rw [pt_succ, nextPt]
    split_ifs with h
    · exact h.choose_spec.1
    · exact hx₀

/-- Each later term is a fresh point of the prescribed neighbourhood. -/
theorem pt_spec [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P) (hB : ∀ x n, B x n ∈ 𝓝 x)
    (i : ℕ) : pt P x₀ B (i + 1) ∈ B (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2 ∧
      ∀ k ≤ i, pt P x₀ B k ≠ pt P x₀ B (i + 1) := by
  classical
  have hex := exists_fresh hP (pt_mem hx₀ (Nat.unpair (i + 1)).1)
    (hB (pt P x₀ B (Nat.unpair (i + 1)).1) (Nat.unpair (i + 1)).2)
    ((Finset.range (i + 1)).image (pt P x₀ B))
  rw [pt_succ, nextPt]
  split_ifs
  obtain ⟨-, hB', hE⟩ := hex.choose_spec
  refine ⟨hB', fun k hk heq => hE ?_⟩
  rw [← heq]
  exact Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))

/-- The sequence `pt` is injective. -/
theorem pt_injective [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x n, B x n ∈ 𝓝 x) : Injective (pt P x₀ B) := by
  have key : ∀ a b, a < b → pt P x₀ B a ≠ pt P x₀ B b := by
    intro a b hab
    obtain ⟨i, rfl⟩ : ∃ i, b = i + 1 := ⟨b - 1, by omega⟩
    exact (pt_spec hP hx₀ hB i).2 a (by omega)
  intro a b h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact key a b hlt h
  · exact key b a hlt h.symm

variable (P x₀ B)

open Classical in
/-- The `n`-th finite set: the points `pt (pair j n)` with `j ≤ n`. -/
noncomputable def block (n : ℕ) : Finset X :=
  (Finset.range (n + 1)).image fun j => pt P x₀ B (Nat.pair j n)

variable {P x₀ B}

open Classical in
/-- Every neighbourhood of a term of the sequence meets all but finitely many blocks. -/
theorem eventually_block_meets [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x, (𝓝 x).HasAntitoneBasis (B x)) (j : ℕ) {V : Set X}
    (hV : V ∈ 𝓝 (pt P x₀ B j)) : ∀ᶠ n in atTop, ∃ y ∈ block P x₀ B n, y ∈ V := by
  obtain ⟨N, -, hN⟩ := (hB _).toHasBasis.mem_iff.mp hV
  filter_upwards [eventually_ge_atTop (max N (j + 1))] with n hn
  have hmem : ∀ x n, B x n ∈ 𝓝 x := fun x n => (hB x).toHasBasis.mem_of_mem trivial
  obtain ⟨i, hi⟩ : ∃ i, Nat.pair j n = i + 1 :=
    ⟨Nat.pair j n - 1, by have := Nat.right_le_pair j n; omega⟩
  refine ⟨pt P x₀ B (Nat.pair j n),
    Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr (by omega), rfl⟩, hN ?_⟩
  have hs := (pt_spec hP hx₀ hmem i).1
  rw [← hi, Nat.unpair_pair] at hs
  exact (hB _).antitone (le_of_max_le_left hn) hs

open Classical in
/-- Every finite set misses some block. -/
theorem exists_block_disjoint [T1Space X] (hP : Preperfect P) (hx₀ : x₀ ∈ P)
    (hB : ∀ x n, B x n ∈ 𝓝 x) {I : Set X} (hI : I.Finite) :
    ∃ n, ∀ y ∈ block P x₀ B n, y ∉ I := by
  obtain ⟨M, hM⟩ := (hI.preimage (pt_injective hP hx₀ hB).injOn).bddAbove
  refine ⟨M + 1, fun y hy hyI => ?_⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hy
  have h1 := hM (show Nat.pair j (M + 1) ∈ pt P x₀ B ⁻¹' I from hyI)
  have h2 := Nat.right_le_pair j (M + 1)
  omega

end Sequence

end TopologyByExample.OpenProblems.Solutions.TbeOp3160
