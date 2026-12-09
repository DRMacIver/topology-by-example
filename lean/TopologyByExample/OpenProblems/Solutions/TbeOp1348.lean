/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Topology.Separation.Regular

/-!
# TBE-OP-1348: subsequential completeness implies a `𝔠`-sized independent family

This file formalizes a negative ZFC resolution of TBE-OP-1348
(`KoszmiderSubsequentialCompleteNoIndependentC`, Question 11 of Koszmider in
*Open Problems in Topology II*, Ch. 52, p. 574), following the theorem of
P. Koszmider and S. Shelah, *Independent families in Boolean algebras with some
separation properties*, Algebra Universalis 69 (2013), 305–312 (Theorem 1.4).
This formalization is of a known published proof and is not claimed as new.

Working directly in the Stone space `K` (an infinite, compact, Hausdorff, totally
disconnected space whose clopen algebra satisfies the subsequential completeness
property), the proof proceeds in six steps:

1. **Subsequential completeness implies the weak subsequential separation property
   (WSSP):** every pairwise disjoint sequence of clopen sets can be separated by a
   clopen set containing infinitely many terms and disjoint from infinitely many.
2. **No nontrivial convergent sequences:** WSSP rules out any sequence in `K`
   converging to a point outside its range.
3. **Existence of a dense-in-itself closed subset `P`:** otherwise `K` is scattered,
   so the set `K'` of non-isolated points has an isolated point `a`, and an injective
   sequence of isolated points in a clopen neighbourhood of `a` converges to `a`.
4. **A continuous map `f : K → (ℕ → Bool)` with dense range:** built by recursively
   splitting clopen sets meeting `P` into pairs of disjoint clopen sets meeting `P`.
5. **A tree of clopen sets `A : List Bool → Set K`:** pulling back an explicit
   clopen tree in `ℕ → Bool` along `f` yields clopen sets such that proper prefixes
   give disjoint sets while every finite antichain has nonempty intersection.
6. **An independent family of cardinality `𝔠`:** applying WSSP along each branch
   `x : ℕ → Bool` produces clopen sets `a x` forming an independent family of size
   `#(ℕ → Bool) = 𝔠`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348

open Set Filter Function Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.Opit2Ch38To55

section Helpers

/-- Every infinite set of natural numbers contains an element at least as large as any bound. -/
private lemma exists_mem_ge_of_infinite {S : Set ℕ} (hS : S.Infinite) (N : ℕ) :
    ∃ n ∈ S, N ≤ n := by
  by_contra h
  push Not at h
  exact hS ((Set.finite_Iio N).subset fun n hn => h n hn)

/-- The length-`n` prefix of a binary sequence `y : ℕ → Bool`. -/
private def prefixList (y : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => prefixList y n ++ [y n]

private lemma prefixList_length (y : ℕ → Bool) : ∀ n, (prefixList y n).length = n
  | 0 => rfl
  | n + 1 => by simp [prefixList, prefixList_length y n]

private lemma prefixList_take {y : ℕ → Bool} {m n : ℕ} (h : m ≤ n) :
    (prefixList y n).take m = prefixList y m := by
  induction h with
  | refl =>
    exact List.take_of_length_le (by rw [prefixList_length])
  | @step k hmk ih =>
    rw [prefixList, List.take_append_of_le_length (by rw [prefixList_length]; exact hmk), ih]

private lemma prefixList_isPrefix {y : ℕ → Bool} {m n : ℕ} (h : m ≤ n) :
    prefixList y m <+: prefixList y n := by
  rw [← prefixList_take h]
  exact List.take_prefix m _

private lemma eq_of_prefixList_eq {y z : ℕ → Bool} :
    ∀ {n : ℕ}, prefixList y n = prefixList z n → ∀ {k : ℕ}, k < n → y k = z k
  | 0, _, _, hk => absurd hk (Nat.not_lt_zero _)
  | n + 1, h, k, hk => by
    have hinj := List.append_inj h (by simp [prefixList_length])
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
    · exact eq_of_prefixList_eq hinj.1 hlt
    · exact (List.cons.inj hinj.2).1

/-- All `List Bool` of a fixed length `n`, as a `Finset`. -/
private def listsOfLen : ℕ → Finset (List Bool)
  | 0 => {[]}
  | n + 1 => (listsOfLen n).biUnion fun s => {s ++ [false], s ++ [true]}

private lemma mem_listsOfLen_iff (n : ℕ) (s : List Bool) :
    s ∈ listsOfLen n ↔ s.length = n := by
  induction n generalizing s with
  | zero =>
    simp [listsOfLen]
  | succ n ih =>
    simp only [listsOfLen, Finset.mem_biUnion, Finset.mem_insert, Finset.mem_singleton, ih]
    constructor
    · rintro ⟨t, rfl, rfl | rfl⟩ <;> simp
    · intro hlen
      cases s using List.reverseRecOn with
      | nil => simp at hlen
      | append_singleton t b =>
        refine ⟨t, by simpa using hlen, ?_⟩
        cases b <;> simp

end Helpers

section Proof

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] [TotallyDisconnectedSpace K]

/-- In a compact Hausdorff totally disconnected space, clopen sets form a topological basis. -/
private lemma exists_isClopen_subset_of_mem_open {x : K} {U : Set K}
    (hx : x ∈ U) (hU : IsOpen U) : ∃ V : Set K, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  have hbasis : IsTopologicalBasis {s : Set K | IsClopen s} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp inferInstance
  exact hbasis.exists_subset_of_mem_open hx hU

/-- Distinct points in a compact Hausdorff totally disconnected space are separated by a clopen
set. -/
private lemma exists_isClopen_sep {x y : K} (hxy : x ≠ y) :
    ∃ D : Set K, IsClopen D ∧ x ∈ D ∧ y ∉ D := by
  obtain ⟨D, hD, hxD, hDy⟩ :=
    exists_isClopen_subset_of_mem_open (U := ({y} : Set K)ᶜ) hxy isClosed_singleton.isOpen_compl
  exact ⟨D, hD, hxD, fun hyD => hDy hyD rfl⟩

omit [CompactSpace K] [T2Space K] [TotallyDisconnectedSpace K] in
/-- **Step 1 (SCP ⇒ WSSP):** Under the subsequential completeness property, every pairwise
disjoint sequence of clopen sets is separated by a clopen set containing infinitely many terms
and disjoint from infinitely many terms. -/
private lemma wssp_of_scp
    (hSCP : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) → Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n)))
    (U : ℕ → Set K) (hU_clopen : ∀ n, IsClopen (U n))
    (hU_disj : Pairwise (fun m n => Disjoint (U m) (U n))) :
    ∃ C : Set K, IsClopen C ∧ {n : ℕ | U n ⊆ C}.Infinite ∧ {n : ℕ | Disjoint (U n) C}.Infinite := by
  have hEven_disj : Pairwise (fun m n => Disjoint (U (2 * m)) (U (2 * n))) := fun m n hmn =>
    hU_disj (by omega)
  obtain ⟨M, hM_inf, hOpen⟩ := hSCP (fun n => U (2 * n)) (fun n => hU_clopen (2 * n)) hEven_disj
  refine ⟨closure (⋃ n ∈ M, U (2 * n)), ⟨isClosed_closure, hOpen⟩, ?_, ?_⟩
  · have hmul2 : Function.Injective (fun n : ℕ => 2 * n) := fun a b (h : 2 * a = 2 * b) => by omega
    refine (hM_inf.image hmul2.injOn).mono ?_
    rintro _ ⟨n, hnM, rfl⟩
    change U (2 * n) ⊆ closure (⋃ n ∈ M, U (2 * n))
    exact subset_trans (subset_biUnion_of_mem (u := fun n => U (2 * n)) hnM) subset_closure
  · have hodd : Function.Injective (fun k : ℕ => 2 * k + 1) :=
      fun a b (h : 2 * a + 1 = 2 * b + 1) => by omega
    refine (Set.infinite_univ.image hodd.injOn).mono ?_
    rintro _ ⟨k, -, rfl⟩
    have hsub : (⋃ n ∈ M, U (2 * n)) ⊆ (U (2 * k + 1))ᶜ := by
      refine iUnion₂_subset fun n _ => ?_
      exact (hU_disj (by omega)).subset_compl_left
    have hcl : closure (⋃ n ∈ M, U (2 * n)) ⊆ (U (2 * k + 1))ᶜ :=
      closure_minimal hsub (hU_clopen (2 * k + 1)).isOpen.isClosed_compl
    exact Set.disjoint_left.mpr fun x hx1 hx2 => hcl hx2 hx1

/-- **Step 2 (WSSP ⇒ no nontrivial convergent sequence):** A space with WSSP has no sequence
converging to a point outside its range. -/
private lemma no_nontrivial_convergent_seq
    (hSCP : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) → Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n)))
    {x : ℕ → K} {a : K} (hx_lim : Tendsto x atTop (𝓝 a)) (hx_ne : ∀ n, x n ≠ a) : False := by
  classical
  have hstep : ∀ (n : ℕ) (prev : Fin n → ℕ × Set K),
      (∀ i : Fin n, IsClopen (prev i).2 ∧ a ∉ (prev i).2) →
      ∃ p : ℕ × Set K, IsClopen p.2 ∧ x p.1 ∈ p.2 ∧ a ∉ p.2 ∧ n ≤ p.1 ∧
        ∀ i : Fin n, Disjoint (prev i).2 p.2 := by
    intro n prev hprev
    let F : Set K := ⋃ i : Fin n, (prev i).2
    have hF_closed : IsClosed F := isClosed_iUnion_of_finite fun i => (hprev i).1.isClosed
    have haF : a ∉ F := by
      simp only [F, mem_iUnion, not_exists]
      exact fun i => (hprev i).2
    have hev : ∀ᶠ m in atTop, x m ∈ Fᶜ := hx_lim.eventually (hF_closed.isOpen_compl.mem_nhds haF)
    rw [eventually_atTop] at hev
    obtain ⟨N, hN⟩ := hev
    let m := max n N
    have hm_ge : n ≤ m := le_max_left n N
    have hxmF : x m ∉ F := hN m (le_max_right n N)
    have hxm_mem : x m ∈ (F ∪ {a})ᶜ := fun h => h.elim hxmF (hx_ne m)
    have hopen : IsOpen (F ∪ {a})ᶜ := (hF_closed.union isClosed_singleton).isOpen_compl
    obtain ⟨V, hV_clopen, hxmV, hVsub⟩ := exists_isClopen_subset_of_mem_open hxm_mem hopen
    refine ⟨(m, V), hV_clopen, hxmV, fun haV => hVsub haV (Or.inr rfl), hm_ge, fun i => ?_⟩
    rw [Set.disjoint_left]
    intro y hyi hyV
    exact hVsub hyV (Or.inl (mem_iUnion.mpr ⟨i, hyi⟩))
  let nextPair (n : ℕ) (prev : Fin n → ℕ × Set K) : ℕ × Set K :=
    if h : ∀ i : Fin n, IsClopen (prev i).2 ∧ a ∉ (prev i).2 then
      (hstep n prev h).choose
    else
      (n, ∅)
  let build : (n : ℕ) → Fin n → ℕ × Set K :=
    Nat.rec Fin.elim0 fun n prev => Fin.snoc (α := fun _ => ℕ × Set K) prev (nextPair n prev)
  have hbuild_last : ∀ n, build (n + 1) (Fin.last n) = nextPair n (build n) :=
    fun n => Fin.snoc_last (α := fun _ => ℕ × Set K) (nextPair n (build n)) (build n)
  have hbuild_cast : ∀ n (i : Fin n), build (n + 1) i.castSucc = build n i :=
    fun n i => Fin.snoc_castSucc (α := fun _ => ℕ × Set K) (nextPair n (build n)) (build n) i
  have hbuild_good : ∀ n (i : Fin n),
      IsClopen (build n i).2 ∧ x (build n i).1 ∈ (build n i).2 ∧ a ∉ (build n i).2 ∧
        i.val ≤ (build n i).1 ∧ ∀ j : Fin n, j < i → Disjoint (build n j).2 (build n i).2 := by
    intro n
    induction n with
    | zero => exact fun i => i.elim0
    | succ n ih =>
      intro i
      refine Fin.lastCases ?_ ?_ i
      · have hprev : ∀ j : Fin n, IsClopen (build n j).2 ∧ a ∉ (build n j).2 :=
          fun j => ⟨(ih j).1, (ih j).2.2.1⟩
        have hspec := (hstep n (build n) hprev).choose_spec
        have hnp : nextPair n (build n) = (hstep n (build n) hprev).choose := by
          simp [nextPair, hprev]
        rw [hbuild_last, hnp]
        refine ⟨hspec.1, hspec.2.1, hspec.2.2.1, hspec.2.2.2.1, fun j hj => ?_⟩
        obtain ⟨j', rfl⟩ := Fin.eq_castSucc_of_ne_last (ne_of_lt hj)
        rw [hbuild_cast]
        exact hspec.2.2.2.2 j'
      · intro i'
        rw [hbuild_cast]
        refine ⟨(ih i').1, (ih i').2.1, (ih i').2.2.1, (ih i').2.2.2.1, fun j hj => ?_⟩
        obtain ⟨j', rfl⟩ :=
          Fin.eq_castSucc_of_ne_last (ne_of_lt (lt_trans hj (Fin.castSucc_lt_last i')))
        rw [hbuild_cast]
        exact (ih i').2.2.2.2 j' (Fin.castSucc_lt_castSucc_iff.mp hj)
  have hbuild_eq : ∀ {n m : ℕ} (hnm : n ≤ m) (j : ℕ) (hjn : j < n),
      build m ⟨j, lt_of_lt_of_le hjn hnm⟩ = build n ⟨j, hjn⟩ := by
    intro n m hnm j hjn
    induction hnm with
    | refl => rfl
    | @step k hnk ih =>
      have : (⟨j, lt_of_lt_of_le hjn (Nat.le_succ_of_le hnk)⟩ : Fin (k + 1)) =
          (⟨j, lt_of_lt_of_le hjn hnk⟩ : Fin k).castSucc := rfl
      rw [this, hbuild_cast]
      exact ih
  let idx : ℕ → ℕ := fun k => (build (k + 1) (Fin.last k)).1
  let U : ℕ → Set K := fun k => (build (k + 1) (Fin.last k)).2
  have hU_clopen : ∀ k, IsClopen (U k) := fun k => (hbuild_good (k + 1) (Fin.last k)).1
  have hU_mem : ∀ k, x (idx k) ∈ U k := fun k => (hbuild_good (k + 1) (Fin.last k)).2.1
  have hidx_ge : ∀ k, k ≤ idx k := fun k => (hbuild_good (k + 1) (Fin.last k)).2.2.2.1
  have hU_disj : Pairwise (fun j k => Disjoint (U j) (U k)) := by
    have hlt : ∀ {j k : ℕ}, j < k → Disjoint (U j) (U k) := by
      intro j k hjk
      have h1 := (hbuild_good (k + 1) (Fin.last k)).2.2.2.2
        ⟨j, lt_trans hjk (Nat.lt_succ_self k)⟩ (Fin.mk_lt_mk.mpr hjk)
      have heq : build (k + 1) ⟨j, lt_trans hjk (Nat.lt_succ_self k)⟩ =
          build (j + 1) (Fin.last j) :=
        hbuild_eq (Nat.succ_le_succ (Nat.le_of_lt hjk)) j (Nat.lt_succ_self j)
      simpa only [U, heq] using h1
    intro j k hjk
    rcases lt_or_gt_of_ne hjk with h | h
    · exact hlt h
    · exact (hlt h).symm
  obtain ⟨A, hA_clopen, hS1, hS2⟩ := wssp_of_scp hSCP U hU_clopen hU_disj
  have hidx_top : Tendsto idx atTop atTop := tendsto_atTop_mono hidx_ge tendsto_id
  have hsub_lim : Tendsto (x ∘ idx) atTop (𝓝 a) := hx_lim.comp hidx_top
  by_cases ha : a ∈ A
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hsub_lim.eventually (hA_clopen.isOpen.mem_nhds ha))
    obtain ⟨k, hkS2, hkN⟩ := exists_mem_ge_of_infinite hS2 N
    exact Set.disjoint_left.mp hkS2 (hU_mem k) (hN k hkN)
  · obtain ⟨N, hN⟩ :=
      eventually_atTop.mp (hsub_lim.eventually (hA_clopen.isClosed.isOpen_compl.mem_nhds ha))
    obtain ⟨k, hkS1, hkN⟩ := exists_mem_ge_of_infinite hS1 N
    exact hN k hkN (hkS1 (hU_mem k))

/-- **Step 3:** An infinite compact Hausdorff totally disconnected space with SCP contains a
nonempty closed subset with no isolated points. -/
private lemma exists_dense_in_itself_closed [Infinite K]
    (hSCP : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) → Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n))) :
    ∃ P : Set K, IsClosed P ∧ P.Nonempty ∧
      ∀ x ∈ P, ∀ U : Set K, IsOpen U → x ∈ U → ∃ y ∈ U ∩ P, y ≠ x := by
  classical
  by_contra h
  push Not at h
  -- Every nonempty closed subset `F` has an isolated point in `F`.
  let K' : Set K := {x : K | ¬ IsOpen ({x} : Set K)}
  have hK'_closed : IsClosed K' := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun x hx => ⟨{x}, ?_, ?_, rfl⟩
    · intro y hy
      rw [mem_singleton_iff.mp hy]
      exact hx
    · simpa [K'] using hx
  have hK'_ne : K'.Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hall : ∀ x : K, IsOpen ({x} : Set K) := fun x => by
      by_contra hno
      have : x ∈ K' := hno
      rw [hempty] at this
      exact this
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x : K => ({x} : Set K)) hall
      (fun x _ => mem_iUnion.mpr ⟨x, rfl⟩)
    have hfin_univ : (Set.univ : Set K).Finite := by
      refine t.finite_toSet.subset fun x _ => ?_
      obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ x))
      rwa [mem_singleton_iff.mp hxy]
    have : Finite K := Set.finite_univ_iff.mp hfin_univ
    exact not_finite K
  obtain ⟨a, haK', U, hU_open, haU, hU_iso⟩ := h K' hK'_closed hK'_ne
  obtain ⟨V, hV_clopen, haV, hVU⟩ := exists_isClopen_subset_of_mem_open haU hU_open
  have hV_iso : ∀ y ∈ V, y ≠ a → IsOpen ({y} : Set K) := by
    intro y hyV hya
    by_contra hno
    exact hya (hU_iso y ⟨hVU hyV, hno⟩)
  have hV_inf : (V \ {a}).Infinite := by
    intro hfin
    have heq : ({a} : Set K) = V \ (V \ {a}) := by
      ext y
      simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl
        exact ⟨haV, fun _ => rfl⟩
      · rintro ⟨hyV, hy⟩
        exact hy hyV
    have hopen_a : IsOpen ({a} : Set K) := by
      rw [heq]
      exact hV_clopen.isOpen.sdiff hfin.isClosed
    exact haK' hopen_a
  have : Infinite ↥(V \ {a}) := Set.infinite_coe_iff.mpr hV_inf
  let e : ℕ ↪ ↥(V \ {a}) := Infinite.natEmbedding ↥(V \ {a})
  let x : ℕ → K := fun n => (e n).val
  have hx_inj : Function.Injective x := Subtype.val_injective.comp e.injective
  have hx_memV : ∀ n, x n ∈ V := fun n => (e n).property.1
  have hx_ne : ∀ n, x n ≠ a := fun n => (e n).property.2
  have hx_lim : Tendsto x atTop (𝓝 a) := by
    rw [tendsto_nhds]
    intro W hW haW
    let E : Set K := V \ W
    have hE_comp : IsCompact E := (hV_clopen.isClosed.sdiff hW).isCompact
    obtain ⟨t, ht⟩ := hE_comp.elim_finite_subcover
      (fun y : E => ({y.val} : Set K))
      (fun y => hV_iso y.val y.property.1 (fun heq => y.property.2 (heq ▸ haW)))
      (fun y hy => mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩)
    have hE_fin : E.Finite := by
      refine (t.image Subtype.val).finite_toSet.subset ?_
      intro y hy
      obtain ⟨z, hzt, hyz⟩ := mem_iUnion₂.mp (ht hy)
      rw [Finset.mem_coe, Finset.mem_image]
      exact ⟨z, hzt, (mem_singleton_iff.mp hyz).symm⟩
    have hpre_fin : (x ⁻¹' E).Finite := hE_fin.preimage hx_inj.injOn
    change ∀ᶠ n in atTop, x n ∈ W
    rw [eventually_atTop]
    refine ⟨hpre_fin.toFinset.sup id + 1, fun n hn => ?_⟩
    by_contra hxnW
    have hn_mem : n ∈ hpre_fin.toFinset := hpre_fin.mem_toFinset.mpr ⟨hx_memV n, hxnW⟩
    have hle : n ≤ hpre_fin.toFinset.sup id := Finset.le_sup (f := id) hn_mem
    omega
  exact no_nontrivial_convergent_seq hSCP hx_lim hx_ne

/-- **Step 4:** Given a nonempty subset `P ⊆ K` with no isolated points, there is a continuous map
`f : K → (ℕ → Bool)` with dense range. -/
private lemma exists_continuous_denseRange_cantor {P : Set K} (hP_ne : P.Nonempty)
    (hP_perf : ∀ x ∈ P, ∀ U : Set K, IsOpen U → x ∈ U → ∃ y ∈ U ∩ P, y ≠ x) :
    ∃ f : K → (ℕ → Bool), Continuous f ∧ DenseRange f := by
  classical
  have hsplit : ∀ S : Set K, IsClopen S ∧ (S ∩ P).Nonempty →
      ∃ p : Set K × Set K,
        IsClopen p.1 ∧ IsClopen p.2 ∧ (p.1 ∩ P).Nonempty ∧ (p.2 ∩ P).Nonempty ∧
          p.1 ∪ p.2 = S ∧ Disjoint p.1 p.2 := by
    rintro S ⟨hS_clopen, ⟨x, hxS, hxP⟩⟩
    obtain ⟨y, ⟨hyS, hyP⟩, hyx⟩ := hP_perf x hxP S hS_clopen.isOpen hxS
    obtain ⟨D, hD_clopen, hxD, hyD⟩ := exists_isClopen_sep hyx.symm
    refine ⟨(S ∩ D, S \ D), hS_clopen.inter hD_clopen,
      ⟨hS_clopen.isClosed.sdiff hD_clopen.isOpen, hS_clopen.isOpen.sdiff hD_clopen.isClosed⟩,
      ⟨x, ⟨hxS, hxD⟩, hxP⟩, ⟨y, ⟨hyS, hyD⟩, hyP⟩, ?_, ?_⟩
    · ext z
      simp only [mem_union, mem_inter_iff, Set.mem_sdiff]
      tauto
    · exact Set.disjoint_left.mpr fun z hz1 hz2 => hz2.2 hz1.2
  let splitClopen (S : Set K) : Set K × Set K :=
    if h : IsClopen S ∧ (S ∩ P).Nonempty then (hsplit S h).choose else (S, ∅)
  let C_rev : List Bool → Set K := fun s =>
    List.rec Set.univ (fun b _ prev => if b then (splitClopen prev).2 else (splitClopen prev).1) s
  let C : List Bool → Set K := fun s => C_rev s.reverse
  have hC_nil : C [] = Set.univ := rfl
  have hC_snoc_false : ∀ s, C (s ++ [false]) = (splitClopen (C s)).1 := fun s => by
    simp [C, C_rev]
  have hC_snoc_true : ∀ s, C (s ++ [true]) = (splitClopen (C s)).2 := fun s => by
    simp [C, C_rev]
  have hC_good : ∀ s : List Bool, IsClopen (C s) ∧ (C s ∩ P).Nonempty := by
    intro s
    induction s using List.reverseRecOn with
    | nil =>
      refine ⟨isClopen_univ, ?_⟩
      simpa [hC_nil] using hP_ne
    | append_singleton t b ih =>
      have hsp := (hsplit (C t) ih).choose_spec
      have hdef : splitClopen (C t) = (hsplit (C t) ih).choose := by
        simp [splitClopen, ih]
      cases b
      · rw [hC_snoc_false, hdef]
        exact ⟨hsp.1, hsp.2.2.1⟩
      · rw [hC_snoc_true, hdef]
        exact ⟨hsp.2.1, hsp.2.2.2.1⟩
  have hC_union : ∀ s : List Bool, C (s ++ [false]) ∪ C (s ++ [true]) = C s := fun s => by
    rw [hC_snoc_false, hC_snoc_true]
    have hdef : splitClopen (C s) = (hsplit (C s) (hC_good s)).choose := by
      simp [splitClopen, hC_good s]
    rw [hdef]
    exact (hsplit (C s) (hC_good s)).choose_spec.2.2.2.2.1
  have hC_disj : ∀ s : List Bool, Disjoint (C (s ++ [false])) (C (s ++ [true])) := fun s => by
    rw [hC_snoc_false, hC_snoc_true]
    have hdef : splitClopen (C s) = (hsplit (C s) (hC_good s)).choose := by
      simp [splitClopen, hC_good s]
    rw [hdef]
    exact (hsplit (C s) (hC_good s)).choose_spec.2.2.2.2.2
  have hC_sub : ∀ s b, C (s ++ [b]) ⊆ C s := fun s b => by
    rw [← hC_union s]
    cases b
    · exact subset_union_left
    · exact subset_union_right
  -- Define `path x n` inductively so `x ∈ C (path x n)` at every level `n`.
  let nextBit (x : K) (s : List Bool) : Bool :=
    @ite Bool (x ∈ C (s ++ [true])) (Classical.propDecidable _) true false
  have hnextBit_pos : ∀ {x s}, x ∈ C (s ++ [true]) → nextBit x s = true := fun {x s} h => by
    dsimp only [nextBit]
    cases Classical.propDecidable (x ∈ C (s ++ [true])) with
    | isTrue _ => rfl
    | isFalse hn => exact (hn h).elim
  have hnextBit_neg : ∀ {x s}, x ∉ C (s ++ [true]) → nextBit x s = false := fun {x s} h => by
    dsimp only [nextBit]
    cases Classical.propDecidable (x ∈ C (s ++ [true])) with
    | isTrue hp => exact (h hp).elim
    | isFalse _ => rfl
  let path : K → ℕ → List Bool := fun x =>
    Nat.rec (motive := fun _ => List Bool) [] fun _ prev => prev ++ [nextBit x prev]
  let f : K → (ℕ → Bool) := fun x n => nextBit x (path x n)
  have hpath_eq : ∀ x n, path x n = prefixList (f x) n := by
    intro x n
    induction n with
    | zero => rfl
    | succ n ih =>
      change path x n ++ [nextBit x (path x n)] = prefixList (f x) n ++ [f x n]
      exact congrArg₂ (fun l b => l ++ [b]) ih rfl
  have hmem_path : ∀ x n, x ∈ C (path x n) := by
    intro x n
    induction n with
    | zero =>
      rw [show path x 0 = [] from rfl, hC_nil]
      trivial
    | succ n ih =>
      change x ∈ C (path x n ++ [nextBit x (path x n)])
      rcases Classical.em (x ∈ C (path x n ++ [true])) with h | h
      · rw [hnextBit_pos h]
        exact h
      · rw [hnextBit_neg h]
        have hu : x ∈ C (path x n ++ [false]) ∪ C (path x n ++ [true]) := by
          rw [hC_union]
          exact ih
        exact hu.resolve_right h
  have hmem_C_iff : ∀ (s : List Bool) (x : K), x ∈ C s ↔ prefixList (f x) s.length = s := by
    intro s x
    induction s using List.reverseRecOn with
    | nil =>
      simp [hC_nil, prefixList]
    | append_singleton t b ih =>
      simp only [List.length_append, List.length_singleton, prefixList]
      constructor
      · intro hx
        have hxt : x ∈ C t := hC_sub t b hx
        have hpt : prefixList (f x) t.length = t := ih.mp hxt
        have hpatht : path x t.length = t := (hpath_eq x t.length).trans hpt
        have hfb : f x t.length = b := by
          change nextBit x (path x t.length) = b
          rw [hpatht]
          cases b
          · exact hnextBit_neg (Set.disjoint_left.mp (hC_disj t) hx)
          · exact hnextBit_pos hx
        rw [hpt, hfb]
      · intro heq
        have hinj := List.append_inj heq (by simp [prefixList_length])
        have hpt : prefixList (f x) t.length = t := hinj.1
        have hfb : f x t.length = b := (List.cons.inj hinj.2).1
        have hmem := hmem_path x (t.length + 1)
        rw [hpath_eq x (t.length + 1), prefixList, hpt, hfb] at hmem
        exact hmem
  refine ⟨f, ?_, ?_⟩
  · -- Continuity of `f : K → (ℕ → Bool)`
    rw [continuous_pi_iff]
    intro n
    rw [continuous_discrete_rng]
    intro b
    have hpre : (fun x => f x n) ⁻¹' {b} = ⋃ s ∈ listsOfLen n, C (s ++ [b]) := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, mem_iUnion, mem_listsOfLen_iff]
      constructor
      · intro hfx
        refine ⟨prefixList (f x) n, prefixList_length (f x) n, ?_⟩
        rw [hmem_C_iff]
        simp [prefixList_length, prefixList, hfx]
      · rintro ⟨s, hlen, hx⟩
        rw [hmem_C_iff] at hx
        simp only [List.length_append, List.length_singleton, hlen, prefixList] at hx
        have hinj := List.append_inj hx (by simp [prefixList_length, hlen])
        exact (List.cons.inj hinj.2).1
    rw [hpre]
    exact isOpen_biUnion fun s _ => (hC_good (s ++ [b])).1.isOpen
  · -- Dense range of `f : K → (ℕ → Bool)`
    intro y
    rw [mem_closure_iff]
    intro O hO hyO
    obtain ⟨I, u, hyu, huO⟩ := isOpen_pi_iff.mp hO y hyO
    let n : ℕ := I.sup id + 1
    obtain ⟨x, hxC, -⟩ := (hC_good (prefixList y n)).2
    have hfx : prefixList (f x) n = prefixList y n := by
      have := (hmem_C_iff (prefixList y n) x).mp hxC
      rwa [prefixList_length] at this
    refine ⟨f x, ?_, mem_range_self x⟩
    refine huO fun i hi => ?_
    have hil : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    rw [eq_of_prefixList_eq hfx hil]
    exact (hyu i hi).2

omit [CompactSpace K] [T2Space K] [TotallyDisconnectedSpace K] in
/-- **Step 5:** From a continuous map `f : K → (ℕ → Bool)` with dense range, build a tree of
clopen sets `A : List Bool → Set K` such that proper prefixes yield disjoint sets while every
finite prefix-incomparable family has nonempty intersection. -/
private lemma exists_clopen_tree {f : K → (ℕ → Bool)} (hf_cont : Continuous f)
    (hf_dense : DenseRange f) :
    ∃ A : List Bool → Set K,
      (∀ s, IsClopen (A s)) ∧
      (∀ s t, s <+: t → s ≠ t → Disjoint (A s) (A t)) ∧
      (∀ U : Finset (List Bool),
        (∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ (u <+: v)) → (⋂ u ∈ U, A u).Nonempty) := by
  classical
  let code : List Bool → ℕ := Encodable.encode
  have hcode_inj : Function.Injective code := Encodable.encode_injective
  let B : List Bool → Set (ℕ → Bool) := fun s =>
    {y : ℕ → Bool | y (code s) = true ∧ ∀ i : Fin s.length, y (code (s.take i.val)) = false}
  have hB_clopen : ∀ s, IsClopen (B s) := fun s => by
    have hcoord : ∀ (k : ℕ) (b : Bool), IsClopen {y : ℕ → Bool | y k = b} := fun k b =>
      isClopen_discrete {b} |>.preimage (continuous_apply k)
    have heq : B s = {y : ℕ → Bool | y (code s) = true} ∩
        ⋂ i : Fin s.length, {y : ℕ → Bool | y (code (s.take i.val)) = false} := by
      ext y
      simp [B]
    rw [heq]
    exact (hcoord _ _).inter ⟨isClosed_iInter fun i => (hcoord _ _).isClosed,
      isOpen_iInter_of_finite fun i => (hcoord _ _).isOpen⟩
  have hB_disj : ∀ s t, s <+: t → s ≠ t → Disjoint (B s) (B t) := by
    rintro s t ⟨r, rfl⟩ hne
    have hlt : s.length < (s ++ r).length := by
      cases r with
      | nil => exact absurd (by simp) hne
      | cons _ _ => simp
    refine Set.disjoint_left.mpr fun y hys hyt => ?_
    have h1 : y (code s) = true := hys.1
    have h2 : y (code ((s ++ r).take s.length)) = false := hyt.2 ⟨s.length, hlt⟩
    rw [List.take_left] at h2
    rw [h1] at h2
    exact Bool.noConfusion h2
  have hB_inter : ∀ U : Finset (List Bool),
      (∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ (u <+: v)) → (⋂ u ∈ U, B u).Nonempty := by
    intro U hU
    let y : ℕ → Bool := fun m => decide (∃ u ∈ U, code u = m)
    refine ⟨y, mem_iInter₂.mpr fun u hu => ⟨?_, fun i => ?_⟩⟩
    · exact decide_eq_true ⟨u, hu, rfl⟩
    · refine decide_eq_false ?_
      rintro ⟨v, hv, hcv⟩
      have hvu : v = u.take i.val := hcode_inj hcv
      have hpref : v <+: u := hvu ▸ List.take_prefix i.val u
      have hne : v ≠ u := by
        intro heq
        have hlen : v.length = u.length := congrArg List.length heq
        rw [hvu, List.length_take, Nat.min_eq_left (Nat.le_of_lt i.isLt)] at hlen
        exact Nat.ne_of_lt i.isLt hlen
      exact hU v hv u hu hne hpref
  refine ⟨fun s => f ⁻¹' B s, fun s => (hB_clopen s).preimage hf_cont,
    fun s t hst hne => (hB_disj s t hst hne).preimage f, fun U hU => ?_⟩
  have hO_open : IsOpen (⋂ u ∈ U, B u) :=
    U.finite_toSet.isOpen_biInter fun u _ => (hB_clopen u).isOpen
  obtain ⟨x, hx⟩ := hf_dense.exists_mem_open hO_open (hB_inter U hU)
  exact ⟨x, by simpa using hx⟩

/-- **Step 6:** Every infinite compact Hausdorff totally disconnected space with SCP admits an
independent family of clopen sets of cardinality `𝔠`. -/
private lemma exists_independent_family_continuum [Infinite K]
    (hSCP : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) → Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n))) :
    ∃ ℐ : Set (Set K), #ℐ = 𝔠 ∧ (∀ U ∈ ℐ, IsClopen U) ∧
      ∀ (F G : Finset (Set K)), (↑F : Set (Set K)) ⊆ ℐ → (↑G : Set (Set K)) ⊆ ℐ →
        Disjoint F G → ((⋂ U ∈ F, U) ∩ (⋂ V ∈ G, Vᶜ)).Nonempty := by
  classical
  obtain ⟨P, -, hP_ne, hP_perf⟩ := exists_dense_in_itself_closed hSCP
  obtain ⟨f, hf_cont, hf_dense⟩ := exists_continuous_denseRange_cantor hP_ne hP_perf
  obtain ⟨A, hA_clopen, hA_disj, hA_inter⟩ := exists_clopen_tree hf_cont hf_dense
  have hbranch : ∀ x : ℕ → Bool, ∃ C : Set K, IsClopen C ∧
      {n : ℕ | A (prefixList x n) ⊆ C}.Infinite ∧
      {n : ℕ | Disjoint (A (prefixList x n)) C}.Infinite := fun x => by
    refine wssp_of_scp hSCP (fun n => A (prefixList x n)) (fun n => hA_clopen _) ?_
    have hlt : ∀ {m n : ℕ}, m < n → Disjoint (A (prefixList x m)) (A (prefixList x n)) := by
      intro m n hmn
      refine hA_disj _ _ (prefixList_isPrefix (Nat.le_of_lt hmn)) fun heq => ?_
      have hlen := congrArg List.length heq
      rw [prefixList_length, prefixList_length] at hlen
      exact Nat.ne_of_lt hmn hlen
    intro m n hmn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hlt h
    · exact (hlt h).symm
  let a : (ℕ → Bool) → Set K := fun x => (hbranch x).choose
  have ha_clopen : ∀ x, IsClopen (a x) := fun x => (hbranch x).choose_spec.1
  have ha_sub : ∀ x, {n : ℕ | A (prefixList x n) ⊆ a x}.Infinite :=
    fun x => (hbranch x).choose_spec.2.1
  have ha_disj : ∀ x, {n : ℕ | Disjoint (A (prefixList x n)) (a x)}.Infinite :=
    fun x => (hbranch x).choose_spec.2.2
  have hindep_a : ∀ (F G : Finset (ℕ → Bool)), Disjoint F G →
      ((⋂ x ∈ F, a x) ∩ (⋂ y ∈ G, (a y)ᶜ)).Nonempty := by
    intro F G hFG
    let diffIdx : (ℕ → Bool) → (ℕ → Bool) → ℕ := fun x y =>
      if h : x ≠ y then (Function.ne_iff.mp h).choose else 0
    let S : Finset (ℕ → Bool) := F ∪ G
    let m : ℕ := (S ×ˢ S).sup (fun p => diffIdx p.1 p.2) + 1
    have hpref_ne : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → prefixList x m ≠ prefixList y m := by
      intro x hx y hy hxy heq
      have hdiff : diffIdx x y = (Function.ne_iff.mp hxy).choose := by
        simp [diffIdx, hxy]
      have hspec : x (diffIdx x y) ≠ y (diffIdx x y) := by
        rw [hdiff]
        exact (Function.ne_iff.mp hxy).choose_spec
      have hlt : diffIdx x y < m :=
        Nat.lt_succ_of_le (Finset.le_sup (f := fun p : (ℕ → Bool) × (ℕ → Bool) => diffIdx p.1 p.2)
          (b := (x, y)) (Finset.mem_product.mpr ⟨hx, hy⟩))
      exact hspec (eq_of_prefixList_eq heq hlt)
    let mx : (ℕ → Bool) → ℕ := fun x =>
      if x ∈ F then
        (exists_mem_ge_of_infinite (ha_sub x) m).choose
      else
        (exists_mem_ge_of_infinite (ha_disj x) m).choose
    have hmx_ge : ∀ x, m ≤ mx x := fun x => by
      dsimp only [mx]
      split_ifs
      · exact (exists_mem_ge_of_infinite (ha_sub x) m).choose_spec.2
      · exact (exists_mem_ge_of_infinite (ha_disj x) m).choose_spec.2
    have hmx_F : ∀ x ∈ F, A (prefixList x (mx x)) ⊆ a x := fun x hx => by
      simp only [mx, hx, ↓reduceIte]
      exact (exists_mem_ge_of_infinite (ha_sub x) m).choose_spec.1
    have hmx_G : ∀ y ∈ G, Disjoint (A (prefixList y (mx y))) (a y) := fun y hy => by
      have hyF : y ∉ F := Finset.disjoint_right.mp hFG hy
      simp only [mx, hyF, ↓reduceIte]
      exact (exists_mem_ge_of_infinite (ha_disj y) m).choose_spec.1
    let U : Finset (List Bool) := S.image fun x => prefixList x (mx x)
    have hU_incomp : ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ (u <+: v) := by
      intro u hu v hv huv hpref
      obtain ⟨x, hxS, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨y, hyS, rfl⟩ := Finset.mem_image.mp hv
      have hxy : x ≠ y := fun h => huv (by rw [h])
      obtain ⟨r, hr⟩ := hpref
      have htake : (prefixList y (mx y)).take m = (prefixList x (mx x)).take m := by
        rw [← hr, List.take_append_of_le_length (by rw [prefixList_length]; exact hmx_ge x)]
      rw [prefixList_take (hmx_ge y), prefixList_take (hmx_ge x)] at htake
      exact hpref_ne x hxS y hyS hxy htake.symm
    obtain ⟨z, hz⟩ := hA_inter U hU_incomp
    refine ⟨z, mem_iInter₂.mpr fun x hx => ?_, mem_iInter₂.mpr fun y hy => ?_⟩
    · have hmemU : prefixList x (mx x) ∈ U :=
        Finset.mem_image.mpr ⟨x, Finset.mem_union_left G hx, rfl⟩
      exact hmx_F x hx (mem_iInter₂.mp hz _ hmemU)
    · have hmemU : prefixList y (mx y) ∈ U :=
        Finset.mem_image.mpr ⟨y, Finset.mem_union_right F hy, rfl⟩
      exact Set.disjoint_left.mp (hmx_G y hy) (mem_iInter₂.mp hz _ hmemU)
  have ha_inj : Function.Injective a := by
    intro x y hxy
    by_contra hne
    obtain ⟨z, hz1, hz2⟩ := hindep_a {x} {y} (Finset.disjoint_singleton.mpr hne)
    simp only [Finset.mem_singleton, iInter_iInter_eq_left] at hz1 hz2
    rw [hxy] at hz1
    exact hz2 hz1
  refine ⟨Set.range a, ?_, ?_, ?_⟩
  · rw [Cardinal.mk_range_eq a ha_inj, Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
  · rintro _ ⟨x, rfl⟩
    exact ha_clopen x
  · intro F G hF hG hFG
    let inv : Set K → (ℕ → Bool) := Function.invFun a
    have hinv_eq : ∀ U ∈ Set.range a, a (inv U) = U := fun _ hU => Function.invFun_eq hU
    let F' : Finset (ℕ → Bool) := F.image inv
    let G' : Finset (ℕ → Bool) := G.image inv
    have hFG' : Disjoint F' G' := by
      rw [Finset.disjoint_left]
      intro x hxF hxG
      obtain ⟨U, hUF, rfl⟩ := Finset.mem_image.mp hxF
      obtain ⟨V, hVG, hUV⟩ := Finset.mem_image.mp hxG
      have heq : U = V := by
        rw [← hinv_eq U (hF hUF), ← hinv_eq V (hG hVG), hUV]
      exact Finset.disjoint_left.mp hFG hUF (heq ▸ hVG)
    obtain ⟨z, hzF, hzG⟩ := hindep_a F' G' hFG'
    refine ⟨z, mem_iInter₂.mpr fun U hUF => ?_, mem_iInter₂.mpr fun V hVG => ?_⟩
    · have h := mem_iInter₂.mp hzF (inv U) (Finset.mem_image_of_mem inv hUF)
      rwa [hinv_eq U (hF hUF)] at h
    · have h := mem_iInter₂.mp hzG (inv V) (Finset.mem_image_of_mem inv hVG)
      rwa [hinv_eq V (hG hVG)] at h

end Proof

/-- Verified ZFC disproof of TBE-OP-1348 (`KoszmiderSubsequentialCompleteNoIndependentC`),
formalizing Theorem 1.4 of Koszmider and Shelah (2013): every infinite compact Hausdorff
totally disconnected space with the subsequential completeness property admits an independent
family of clopen subsets of cardinality `𝔠`. -/
public theorem disproved : ¬ KoszmiderSubsequentialCompleteNoIndependentC := by
  rintro ⟨K, _, _, _, _, _, hSCP, hno⟩
  exact hno (exists_independent_family_continuum hSCP)

end TopologyByExample.OpenProblems.Solutions.TbeOp1348
