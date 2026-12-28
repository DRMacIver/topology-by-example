/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Closure
public import Mathlib.Logic.Pairwise
import Mathlib.Order.Zorn
import Mathlib.Tactic

/-!
# Resolvable subsets of a space

A set `A` in a topological space is resolvable with index type `ι` if it has pairwise disjoint
subsets `D i` (`i : ι`), each of them dense in `A`. This file collects the general facts that are
used for spaces of small extent:

* `Res.of_local`: Elkin's theorem, that `A` is resolvable if every nonempty relatively open part of
  `A` contains a nonempty resolvable set;
* `Res.nat_of_fin`: Illanes' theorem, that a set which is resolvable into `n` dense subsets for
  every `n` is resolvable into infinitely many dense subsets.

## References

* A. G. El'kin, *Resolvable spaces which are not maximally resolvable*, Vestnik Moskov. Univ. Ser. I
  Mat. Meh. 24 (1969), 66–70.
* A. Illanes, *Finite and ω-resolvability*, Proc. Amer. Math. Soc. 124 (1996), 1243–1246.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

universe u v w

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type u}

/-- For any property of sets there is a disjoint family of sets with the property that meets every
nonempty set with the property. -/
theorem exists_maximal_family (P : Set X → Prop) :
    ∃ S : Set (Set X), (∀ B ∈ S, P B) ∧ (∀ B ∈ S, ∀ C ∈ S, (B ∩ C).Nonempty → B = C) ∧
      ∀ B, P B → B.Nonempty → ∃ C ∈ S, (B ∩ C).Nonempty := by
  obtain ⟨S, hS⟩ := zorn_subset
    {S : Set (Set X) | (∀ B ∈ S, P B) ∧ ∀ B ∈ S, ∀ C ∈ S, (B ∩ C).Nonempty → B = C} (by
      intro c hc hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
      · rintro B ⟨s, hs, hB⟩
        exact (hc hs).1 B hB
      · rintro B ⟨s, hs, hB⟩ C ⟨t, ht, hC⟩ h
        rcases hch.total hs ht with hst | hst
        · exact (hc ht).2 B (hst hB) C hC h
        · exact (hc hs).2 B hB C (hst hC) h)
  refine ⟨S, hS.prop.1, hS.prop.2, fun B hB hne ↦ ?_⟩
  by_contra! h
  have hmem : insert B S ∈
      {S : Set (Set X) | (∀ B ∈ S, P B) ∧ ∀ B ∈ S, ∀ C ∈ S, (B ∩ C).Nonempty → B = C} := by
    refine ⟨?_, ?_⟩
    · rintro C (rfl | hC)
      exacts [hB, hS.prop.1 C hC]
    · rintro C (rfl | hC) D (rfl | hD) hCD
      · rfl
      · exact absurd (h D hD) hCD.ne_empty
      · exact absurd (h C hC) (by rw [inter_comm]; exact hCD.ne_empty)
      · exact hS.prop.2 C hC D hD hCD
  have hBS : B ∈ S := hS.le_of_ge hmem (subset_insert B S) (mem_insert B S)
  have := h B hBS
  rw [inter_self] at this
  exact hne.ne_empty this

variable [TopologicalSpace X]

/-- The set `A` has pairwise disjoint subsets indexed by `ι`, each of them dense in `A`. -/
def Res (ι : Type v) (A : Set X) : Prop :=
  ∃ D : ι → Set X, (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧ ∀ i, D i ⊆ A ∧ A ⊆ closure (D i)

/-- Fewer dense sets can be chosen among more. -/
theorem Res.comp {ι : Type v} {ι' : Type w} {A : Set X} (h : Res ι A) (f : ι' → ι)
    (hf : Injective f) : Res ι' A := by
  obtain ⟨D, hD, h⟩ := h
  exact ⟨D ∘ f, fun i j hij ↦ hD _ _ (hf.ne hij), fun i ↦ h (f i)⟩

/-- A set is resolvable if a dense part of it is. -/
theorem Res.of_dense {ι : Type v} {A B : Set X} (h : Res ι B) (hBA : B ⊆ A) (hAB : A ⊆ closure B) :
    Res ι A := by
  obtain ⟨D, hD, h⟩ := h
  exact ⟨D, hD, fun i ↦ ⟨(h i).1.trans hBA,
    hAB.trans (closure_minimal (h i).2 isClosed_closure)⟩⟩

/-- A dense part of a set is dense in every relatively open part. -/
theorem inter_subset_closure_inter {U A B : Set X} (hU : IsOpen U) (h : A ⊆ closure B) :
    U ∩ A ⊆ closure (U ∩ B) := fun _ hx ↦ hU.inter_closure ⟨hx.1, h hx.2⟩

/-- Relatively open parts of a resolvable set are resolvable. -/
theorem Res.inter_open {ι : Type v} {A U : Set X} (h : Res ι A) (hU : IsOpen U) :
    Res ι (U ∩ A) := by
  obtain ⟨D, hD, h⟩ := h
  exact ⟨fun i ↦ U ∩ D i, fun i j hij ↦ (hD i j hij).mono inter_subset_right inter_subset_right,
    fun i ↦ ⟨inter_subset_inter_right _ (h i).1, inter_subset_closure_inter hU (h i).2⟩⟩

/-- The dense subsets of two disjoint dense resolvable parts can be taken together. -/
theorem Res.sum {ι : Type v} {ι' : Type w} {A B C : Set X} (hA : Res ι A) (hB : Res ι' B)
    (hAB : Disjoint A B) (hAC : A ⊆ C) (hBC : B ⊆ C) (hCA : C ⊆ closure A) (hCB : C ⊆ closure B) :
    Res (ι ⊕ ι') C := by
  obtain ⟨D, hD, h⟩ := hA
  obtain ⟨E, hE, h'⟩ := hB
  refine ⟨Sum.elim D E, ?_, ?_⟩
  · rintro (i | i) (j | j) hij
    · exact hD i j fun h ↦ hij (by rw [h])
    · exact hAB.mono (h i).1 (h' j).1
    · exact (hAB.mono (h j).1 (h' i).1).symm
    · exact hE i j fun h ↦ hij (by rw [h])
  · rintro (i | i)
    · exact ⟨(h i).1.trans hAC, hCA.trans (closure_minimal (h i).2 isClosed_closure)⟩
    · exact ⟨(h' i).1.trans hBC, hCB.trans (closure_minimal (h' i).2 isClosed_closure)⟩

/-- Every set is resolvable into one dense subset. -/
theorem Res.one (A : Set X) : Res (Fin 1) A :=
  ⟨fun _ ↦ A, fun i j hij ↦ absurd (Subsingleton.elim i j) hij, fun _ ↦ ⟨subset_rfl,
    subset_closure⟩⟩

/-- Every set is resolvable into no dense subset. -/
theorem Res.zero (A : Set X) : Res (Fin 0) A :=
  ⟨fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩

/-- A dense set that is disjoint from a dense set with `n` disjoint dense subsets makes one more. -/
theorem Res.succ {n : ℕ} {A B C : Set X} (hA : Res (Fin n) A)
    (hAB : Disjoint A B) (hAC : A ⊆ C) (hBC : B ⊆ C) (hCA : C ⊆ closure A) (hCB : C ⊆ closure B) :
    Res (Fin (n + 1)) C :=
  (hA.sum (Res.one B) hAB hAC hBC hCA hCB).comp finSumFinEquiv.symm finSumFinEquiv.symm.injective

theorem Res.mono_fin {m n : ℕ} {A : Set X} (h : Res (Fin n) A) (hmn : m ≤ n) : Res (Fin m) A :=
  h.comp (Fin.castLE hmn) (Fin.castLE_injective hmn)

theorem Res.fin_of_nat {A : Set X} (h : Res ℕ A) (n : ℕ) : Res (Fin n) A :=
  h.comp Fin.val Fin.val_injective

/-- **Elkin's theorem.** A set is resolvable if every nonempty relatively open part of it contains a
nonempty resolvable set. -/
theorem Res.of_local {ι : Type v} {A : Set X}
    (h : ∀ U, IsOpen U → (U ∩ A).Nonempty → ∃ B ⊆ U ∩ A, B.Nonempty ∧ Res ι B) : Res ι A := by
  obtain ⟨S, hS, hd, hm⟩ := exists_maximal_family fun B : Set X ↦ B ⊆ A ∧ B.Nonempty ∧ Res ι B
  have hr : ∀ B : S, ∃ D : ι → Set X, (∀ i j, i ≠ j → Disjoint (D i) (D j)) ∧
      ∀ i, D i ⊆ B.val ∧ B.val ⊆ closure (D i) := fun B ↦ (hS B.val B.property).2.2
  choose D hD hB using hr
  refine Res.of_dense (B := ⋃ B : S, B.val) ⟨fun i ↦ ⋃ B : S, D B i, fun i j hij ↦ ?_, fun i ↦ ?_⟩
    (iUnion_subset fun B ↦ (hS B.val B.property).1) ?_
  · rw [disjoint_left]
    intro x hx hx'
    obtain ⟨B, hxB⟩ := mem_iUnion.mp hx
    obtain ⟨C, hxC⟩ := mem_iUnion.mp hx'
    obtain rfl : B = C := Subtype.ext
      (hd _ B.property _ C.property ⟨x, (hB B i).1 hxB, (hB C j).1 hxC⟩)
    exact disjoint_left.mp (hD B i j hij) hxB hxC
  · refine ⟨iUnion_mono fun B ↦ (hB B i).1, iUnion_subset fun B ↦ (hB B i).2.trans ?_⟩
    exact closure_mono (subset_iUnion (fun B ↦ D B i) B)
  · intro x hx
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨B, hBU, hBn, hBr⟩ := h U hU ⟨x, hxU, hx⟩
    obtain ⟨C, hC, y, hyB, hyC⟩ := hm B ⟨hBU.trans inter_subset_right, hBn, hBr⟩ hBn
    exact ⟨y, (hBU hyB).1, mem_iUnion.mpr ⟨⟨C, hC⟩, hyC⟩⟩

/-- If a set is not resolvable, then some nonempty relatively open part of it contains no nonempty
resolvable set. -/
theorem exists_open_of_not_res {ι : Type v} {A : Set X} (h : ¬ Res ι A) :
    ∃ U, IsOpen U ∧ (U ∩ A).Nonempty ∧ ∀ B ⊆ U ∩ A, B.Nonempty → ¬ Res ι B := by
  by_contra! h'
  exact h (Res.of_local fun U hU hne ↦ h' U hU hne)

/-- If a set contains no nonempty set with two disjoint dense subsets, then any given set contains
or misses some nonempty relatively open part of it. -/
theorem exists_open_split {E : Set X} (hE : ∀ B ⊆ E, B.Nonempty → ¬ Res (Fin 2) B) (A : Set X)
    {G : Set X} (hG : IsOpen G) (hne : (G ∩ E).Nonempty) :
    ∃ H ⊆ G, IsOpen H ∧ (H ∩ E).Nonempty ∧ (H ∩ E ⊆ A ∨ Disjoint (H ∩ E) A) := by
  by_contra! h
  refine hE (G ∩ E) inter_subset_right hne
    (Res.succ (Res.one (G ∩ E ∩ A)) (B := (G ∩ E) \ A) ?_ inter_subset_left sdiff_subset ?_ ?_)
  · exact disjoint_left.mpr fun x hx hx' ↦ hx'.2 hx.2
  · intro x hx
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨y, hy, hyA⟩ := not_disjoint_iff.mp (h (G ∩ U) inter_subset_left (hG.inter hU)
      ⟨x, ⟨hx.1, hxU⟩, hx.2⟩).2
    exact ⟨y, hy.1.2, ⟨hy.1.1, hy.2⟩, hyA⟩
  · intro x hx
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨y, hy, hyA⟩ := not_subset.mp (h (G ∩ U) inter_subset_left (hG.inter hU)
      ⟨x, ⟨hx.1, hxU⟩, hx.2⟩).1
    exact ⟨y, hy.1.2, ⟨hy.1.1, hy.2⟩, hyA⟩

/-- If every dense subset of `A` has two disjoint dense subsets, then `A` has infinitely many. -/
theorem Res.nat_of_dense_two {A : Set X}
    (h : ∀ E ⊆ A, A ⊆ closure E → Res (Fin 2) E) : Res ℕ A := by
  have hs : ∀ E : {E : Set X // E ⊆ A ∧ A ⊆ closure E}, ∃ F : {E : Set X // E ⊆ A ∧ A ⊆ closure E},
      ∃ D ⊆ E.val, A ⊆ closure D ∧ F.val ⊆ E.val ∧ Disjoint D F.val := by
    rintro ⟨E, hEA, hAE⟩
    obtain ⟨D, hD, hDE⟩ := h E hEA hAE
    exact ⟨⟨D 1, (hDE 1).1.trans hEA, hAE.trans (closure_minimal (hDE 1).2 isClosed_closure)⟩,
      D 0, (hDE 0).1, hAE.trans (closure_minimal (hDE 0).2 isClosed_closure), (hDE 1).1,
      hD 0 1 (by simp)⟩
  choose F D hDE hAD hFE hDF using hs
  let e : ℕ → {E : Set X // E ⊆ A ∧ A ⊆ closure E} := fun n ↦ F^[n] ⟨A, subset_rfl, subset_closure⟩
  have he : ∀ n, e (n + 1) = F (e n) := fun n ↦ iterate_succ_apply' F n _
  have hanti : Antitone fun n ↦ (e n).val := antitone_nat_of_succ_le fun n ↦ by
    simp only [he]
    exact hFE _
  have hlt : ∀ i j, i < j → Disjoint (D (e i)) (D (e j)) := fun i j hij ↦
    (hDF (e i)).mono_right ((hDE _).trans (by rw [← he]; exact hanti hij))
  refine ⟨fun n ↦ D (e n), fun i j hij ↦ ?_, fun n ↦ ⟨(hDE _).trans (e n).property.1, hAD _⟩⟩
  rcases hij.lt_or_gt with h | h
  exacts [hlt i j h, (hlt j i h).symm]

/-- The local step in Illanes' theorem. -/
theorem exists_open_dense_remainder {A : Set X} (hA : ∀ n, Res (Fin n) A)
    (hn : ∀ B ⊆ A, B.Nonempty → ¬ Res ℕ B) {U : Set X} (hU : IsOpen U) (hne : (U ∩ A).Nonempty) :
    ∃ G ⊆ U, IsOpen G ∧ (G ∩ A).Nonempty ∧ ∃ E ⊆ G ∩ A, G ∩ A ⊆ closure E ∧
      ∀ (n : ℕ) (H : Set X), IsOpen H → (H ∩ (G ∩ A)).Nonempty →
        ∃ B ⊆ H ∩ ((G ∩ A) \ E), B.Nonempty ∧ Res (Fin (n + 1)) B := by
  obtain ⟨E, hEA, hAE, hE⟩ : ∃ E ⊆ U ∩ A, U ∩ A ⊆ closure E ∧ ¬ Res (Fin 2) E := by
    by_contra! h
    exact hn _ inter_subset_right hne (Res.nat_of_dense_two h)
  obtain ⟨V, hV, hVE, hVn⟩ := exists_open_of_not_res hE
  have hdense : (V ∩ U) ∩ A ⊆ closure (V ∩ E) := by
    rw [inter_assoc]
    exact inter_subset_closure_inter hV hAE
  refine ⟨V ∩ U, inter_subset_right, hV.inter hU, ?_, V ∩ E, ?_, hdense, ?_⟩
  · obtain ⟨x, hx⟩ := hVE
    exact ⟨x, ⟨hx.1, (hEA hx.2).1⟩, (hEA hx.2).2⟩
  · exact fun x hx ↦ ⟨⟨hx.1, (hEA hx.2).1⟩, (hEA hx.2).2⟩
  rintro n H hH ⟨x, hxH, hxA⟩
  obtain ⟨D, hD, hDA⟩ := hA (n + 1 + 1)
  have hmeet : ∀ W, IsOpen W → W ⊆ V ∩ U → (W ∩ A).Nonempty → (W ∩ (V ∩ E)).Nonempty := by
    rintro W hW hWV ⟨y, hyW, hyA⟩
    exact mem_closure_iff.mp (hdense ⟨hWV hyW, hyA⟩) W hW hyW
  have hfin : ∀ s : Finset (Fin (n + 1 + 1)), ∃ W ⊆ H ∩ (V ∩ U), IsOpen W ∧
      (W ∩ (V ∩ E)).Nonempty ∧ ∀ i ∈ s, W ∩ (V ∩ E) ⊆ D i ∨ Disjoint (W ∩ (V ∩ E)) (D i) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      exact ⟨H ∩ (V ∩ U), subset_rfl, hH.inter (hV.inter hU),
        hmeet _ (hH.inter (hV.inter hU)) inter_subset_right ⟨x, ⟨hxH, hxA.1⟩, hxA.2⟩, by simp⟩
    | insert a s _ ih =>
      obtain ⟨W, hWH, hW, hWE, hWs⟩ := ih
      obtain ⟨W', hW'W, hW', hW'E, h'⟩ := exists_open_split hVn (D a) hW hWE
      refine ⟨W', hW'W.trans hWH, hW', hW'E, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact h'
      · exact (hWs i hi).imp (inter_subset_inter_left _ hW'W).trans
          fun h ↦ h.mono_left (inter_subset_inter_left _ hW'W)
  obtain ⟨W, hWH, hW, ⟨y, hyW, hyE⟩, hWs⟩ := hfin Finset.univ
  obtain ⟨a, ha⟩ : ∃ a, ∀ i, i ≠ a → Disjoint (W ∩ (V ∩ E)) (D i) := by
    by_cases h : ∃ a, W ∩ (V ∩ E) ⊆ D a
    · obtain ⟨a, ha⟩ := h
      refine ⟨a, fun i hi ↦ (hWs i (Finset.mem_univ i)).resolve_left fun h ↦ ?_⟩
      exact disjoint_left.mp (hD i a hi) (h ⟨hyW, hyE⟩) (ha ⟨hyW, hyE⟩)
    · push Not at h
      exact ⟨0, fun i _ ↦ (hWs i (Finset.mem_univ i)).resolve_left (h i)⟩
  have hsub : ∀ i, W ∩ D (a.succAbove i) ⊆ (W ∩ A) \ (V ∩ E) := fun i z hz ↦
    ⟨⟨hz.1, (hDA _).1 hz.2⟩, fun hzE ↦
      disjoint_left.mp (ha _ (Fin.succAbove_ne a i)) ⟨hz.1, hzE⟩ hz.2⟩
  have hyA : y ∈ A := (hEA hyE.2).2
  refine ⟨(W ∩ A) \ (V ∩ E), ?_, ?_, fun i ↦ W ∩ D (a.succAbove i), fun i j hij ↦ ?_,
    fun i ↦ ⟨hsub i, ?_⟩⟩
  · exact fun z hz ↦ ⟨(hWH hz.1.1).1, ⟨(hWH hz.1.1).2, hz.1.2⟩, hz.2⟩
  · obtain ⟨z, hzW, hzD⟩ := mem_closure_iff.mp ((hDA (a.succAbove 0)).2 hyA) W hW hyW
    exact ⟨z, hsub 0 ⟨hzW, hzD⟩⟩
  · exact (hD _ _ (Fin.succAbove_right_injective.ne hij)).mono inter_subset_right inter_subset_right
  · exact sdiff_subset.trans (inter_subset_closure_inter hW (hDA _).2)

/-- The global step in Illanes' theorem. -/
theorem exists_dense_remainder {A : Set X} (hA : ∀ n, Res (Fin n) A)
    (hn : ∀ B ⊆ A, B.Nonempty → ¬ Res ℕ B) :
    ∃ E ⊆ A, A ⊆ closure E ∧ A ⊆ closure (A \ E) ∧ ∀ n, Res (Fin n) (A \ E) := by
  obtain ⟨S, hS, hd, hm⟩ := exists_maximal_family fun B : Set X ↦ ∃ G, IsOpen G ∧ B = G ∩ A ∧
    ∃ E ⊆ B, B ⊆ closure E ∧ ∀ (n : ℕ) (H : Set X), IsOpen H → (H ∩ B).Nonempty →
        ∃ C ⊆ H ∩ (B \ E), C.Nonempty ∧ Res (Fin (n + 1)) C
  have hr : ∀ B : S, ∃ E ⊆ B.val, B.val ⊆ closure E ∧ ∀ (n : ℕ) (H : Set X), IsOpen H →
      (H ∩ B.val).Nonempty → ∃ C ⊆ H ∩ (B.val \ E), C.Nonempty ∧ Res (Fin (n + 1)) C := fun B ↦ by
    obtain ⟨G, _, _, h⟩ := hS B.val B.property
    exact h
  choose E hEB hBE hEr using hr
  have hmeet : ∀ U, IsOpen U → (U ∩ A).Nonempty → ∃ B : S, (U ∩ B.val).Nonempty := by
    intro U hU hne
    obtain ⟨G, hGU, hG, hGA, h⟩ := exists_open_dense_remainder hA hn hU hne
    obtain ⟨C, hC, y, hyG, hyC⟩ := hm (G ∩ A) ⟨G, hG, rfl, h⟩ hGA
    exact ⟨⟨C, hC⟩, y, hGU hyG.1, hyC⟩
  have hBA : ∀ B : S, B.val ⊆ A := fun B ↦ by
    obtain ⟨G, _, h, _⟩ := hS B.val B.property
    rw [h]
    exact inter_subset_right
  have key : ∀ (n : ℕ) (U : Set X), IsOpen U → (U ∩ A).Nonempty →
      ∃ C ⊆ U ∩ (A \ ⋃ B, E B), C.Nonempty ∧ Res (Fin (n + 1)) C := by
    intro n U hU hne
    obtain ⟨B, hB⟩ := hmeet U hU hne
    obtain ⟨C, hCU, h⟩ := hEr B n U hU hB
    refine ⟨C, hCU.trans fun z hz ↦ ⟨hz.1, hBA B hz.2.1, fun hzE ↦ ?_⟩, h⟩
    obtain ⟨B', hzB'⟩ := mem_iUnion.mp hzE
    obtain rfl : B = B' := Subtype.ext (hd _ B.property _ B'.property ⟨z, hz.2.1, hEB B' hzB'⟩)
    exact hz.2.2 hzB'
  refine ⟨⋃ B, E B, iUnion_subset fun B ↦ (hEB B).trans (hBA B), fun x hx ↦ ?_, fun x hx ↦ ?_, ?_⟩
  · rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨B, y, hyU, hyB⟩ := hmeet U hU ⟨x, hxU, hx⟩
    obtain ⟨z, hzU, hzE⟩ := mem_closure_iff.mp (hBE B hyB) U hU hyU
    exact ⟨z, hzU, mem_iUnion.mpr ⟨B, hzE⟩⟩
  · rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨C, hC, ⟨y, hy⟩, _⟩ := key 0 U hU ⟨x, hxU, hx⟩
    exact ⟨y, hC hy⟩
  rintro (_ | n)
  · exact Res.zero _
  exact Res.of_local fun U hU ⟨x, hxU, hxA⟩ ↦ key n U hU ⟨x, hxU, hxA.1⟩

/-- **Illanes' theorem.** A set that has `n` pairwise disjoint dense subsets for every `n` has
infinitely many pairwise disjoint dense subsets. -/
theorem Res.nat_of_fin {A : Set X} (hA : ∀ n, Res (Fin n) A) : Res ℕ A := by
  by_contra hnot
  obtain ⟨U, hU, hUA, hUn⟩ := exists_open_of_not_res hnot
  let P : Set X → Prop := fun B ↦ B ⊆ U ∩ A ∧ U ∩ A ⊆ closure B ∧ ∀ n, Res (Fin n) B
  have hs : ∀ B : {B // P B}, ∃ F : {B // P B}, ∃ D ⊆ B.val, U ∩ A ⊆ closure D ∧
      F.val ⊆ B.val ∧ Disjoint D F.val := by
    rintro ⟨B, hBU, hUB, hB⟩
    obtain ⟨E, hEB, hBE, hBE', hr⟩ := exists_dense_remainder hB fun C hC ↦ hUn C (hC.trans hBU)
    exact ⟨⟨B \ E, sdiff_subset.trans hBU, hUB.trans (closure_minimal hBE' isClosed_closure), hr⟩,
      E, hEB, hUB.trans (closure_minimal hBE isClosed_closure), sdiff_subset,
      disjoint_sdiff_self_right⟩
  choose F D hDB hUD hFB hDF using hs
  let e : ℕ → {B // P B} := fun n ↦
    F^[n] ⟨U ∩ A, subset_rfl, subset_closure, fun n ↦ (hA n).inter_open hU⟩
  have he : ∀ n, e (n + 1) = F (e n) := fun n ↦ iterate_succ_apply' F n _
  have hanti : Antitone fun n ↦ (e n).val := antitone_nat_of_succ_le fun n ↦ by
    simp only [he]
    exact hFB _
  have hlt : ∀ i j, i < j → Disjoint (D (e i)) (D (e j)) := fun i j hij ↦
    (hDF (e i)).mono_right ((hDB _).trans (by rw [← he]; exact hanti hij))
  refine hUn _ subset_rfl hUA ⟨fun n ↦ D (e n), fun i j hij ↦ ?_,
    fun n ↦ ⟨(hDB _).trans (e n).property.1, hUD _⟩⟩
  rcases hij.lt_or_gt with h | h
  exacts [hlt i j h, (hlt j i h).symm]

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
