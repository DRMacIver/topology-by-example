/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Topology.Separation.Regular
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Finitely supported measures and disjoint clopen sets

Let `w k` be finitely supported measures of bounded mass on a zero-dimensional compact space, and
let `G k` be disjoint finite sets. After passing to a subsequence there are disjoint clopen sets
`W i` which contain almost all of the mass of `w i` on `G i`, such that the mass of `w i` on the
union of the other sets `W j` is small. This is a form of a lemma of H. P. Rosenthal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FewOperators

variable {X : Type}

/-- The mass of a finitely supported measure on a set. -/
@[expose] noncomputable def mass (r : X →₀ ℝ) (A : Set X) : ℝ :=
  ∑ x ∈ r.support, A.indicator (fun x ↦ |r x|) x

theorem mass_eq (r : X →₀ ℝ) (A : Set X) :
    mass r A = ∑ x ∈ r.support, A.indicator (fun x ↦ |r x|) x := rfl

theorem mass_nonneg (r : X →₀ ℝ) (A : Set X) : 0 ≤ mass r A :=
  Finset.sum_nonneg fun _ _ ↦ indicator_nonneg (fun _ _ ↦ abs_nonneg _) _

theorem mass_mono {r : X →₀ ℝ} {A B : Set X} (h : ∀ x ∈ r.support, x ∈ A → x ∈ B) :
    mass r A ≤ mass r B := by
  classical
  refine Finset.sum_le_sum fun x hx ↦ ?_
  by_cases hA : x ∈ A
  · rw [indicator_of_mem hA, indicator_of_mem (h x hx hA)]
  · rw [indicator_of_notMem hA]
    exact indicator_nonneg (fun _ _ ↦ abs_nonneg _) _

theorem mass_univ (r : X →₀ ℝ) : mass r univ = ∑ x ∈ r.support, |r x| := by
  simp [mass]

theorem mass_coe (r : X →₀ ℝ) (s : Finset X) : mass r s = ∑ x ∈ s, |r x| := by
  classical
  rw [mass, Finset.sum_indicator_eq_sum_filter]
  refine Finset.sum_subset (fun x hx ↦ (Finset.mem_filter.1 hx).2) fun x hx hx' ↦ ?_
  have h : x ∉ r.support := fun h ↦ hx' (Finset.mem_filter.2 ⟨h, hx⟩)
  rw [Finsupp.notMem_support_iff.1 h, abs_zero]

theorem mass_eq_sum {r : X →₀ ℝ} (A : Set X) {s : Finset X} (h : r.support ⊆ s) :
    mass r A = ∑ x ∈ s, A.indicator (fun x ↦ |r x|) x :=
  Finset.sum_subset h fun x _ hx ↦ by
    by_cases hA : x ∈ A
    · rw [indicator_of_mem hA, Finsupp.notMem_support_iff.1 hx, abs_zero]
    · exact indicator_of_notMem hA _

theorem mass_add_le (r s : X →₀ ℝ) (A : Set X) : mass (r + s) A ≤ mass r A + mass s A := by
  classical
  rw [mass_eq_sum A (Finsupp.support_add (g₁ := r) (g₂ := s)),
    mass_eq_sum (r := r) A Finset.subset_union_left,
    mass_eq_sum (r := s) A Finset.subset_union_right, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun x _ ↦ ?_
  by_cases hA : x ∈ A
  · simp only [indicator_of_mem hA, Finsupp.add_apply]
    exact abs_add_le _ _
  · simp only [indicator_of_notMem hA, add_zero, le_refl]

theorem mass_le_of_abs_le {r s : X →₀ ℝ} (h : ∀ x, |r x| ≤ |s x|) (A : Set X) :
    mass r A ≤ mass s A := by
  have h1 : r.support ⊆ s.support := fun x hx ↦ Finsupp.mem_support_iff.2 fun h2 ↦
    Finsupp.mem_support_iff.1 hx (abs_nonpos_iff.1 (by simpa [h2] using h x))
  rw [mass_eq_sum (r := r) A h1]
  exact Finset.sum_le_sum fun x _ ↦ indicator_le_indicator (h x)

theorem abs_le_mass {r : X →₀ ℝ} {A : Set X} {x : X} (hx : x ∈ A) : |r x| ≤ mass r A := by
  classical
  by_cases h : x ∈ r.support
  · have h1 := Finset.single_le_sum (f := fun x ↦ A.indicator (fun x ↦ |r x|) x)
      (fun _ _ ↦ indicator_nonneg (fun _ _ ↦ abs_nonneg _) _) h
    rwa [indicator_of_mem hx] at h1
  · rw [Finsupp.notMem_support_iff.1 h, abs_zero]
    exact mass_nonneg _ _

theorem mass_biUnion_le {ι : Type} (r : X →₀ ℝ) (s : Finset ι) (A : ι → Set X) :
    mass r (⋃ i ∈ s, A i) ≤ ∑ i ∈ s, mass r (A i) := by
  classical
  simp only [mass]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun x _ ↦ ?_
  by_cases h : x ∈ ⋃ i ∈ s, A i
  · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 h
    rw [indicator_of_mem h]
    have h1 := Finset.single_le_sum (f := fun i ↦ (A i).indicator (fun x ↦ |r x|) x)
      (fun _ _ ↦ indicator_nonneg (fun _ _ ↦ abs_nonneg _) _) hi
    rwa [indicator_of_mem hx] at h1
  · rw [indicator_of_notMem h]
    exact Finset.sum_nonneg fun _ _ ↦ indicator_nonneg (fun _ _ ↦ abs_nonneg _) _

private theorem sum_mass_le {ι : Type} (r : X →₀ ℝ) (s : Finset ι) {A : ι → Set X}
    (h : (s : Set ι).PairwiseDisjoint A) : ∑ i ∈ s, mass r (A i) ≤ mass r univ := by
  classical
  simp only [mass]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun x _ ↦ ?_
  rw [indicator_of_mem (mem_univ x)]
  by_cases hx : ∃ i ∈ s, x ∈ A i
  · obtain ⟨i, hi, hx⟩ := hx
    rw [Finset.sum_eq_single_of_mem i hi fun j hj hij ↦
      indicator_of_notMem (fun hj' ↦ disjoint_left.1 (h hj hi hij) hj' hx) _, indicator_of_mem hx]
  · push Not at hx
    rw [Finset.sum_eq_zero fun i hi ↦ indicator_of_notMem (hx i hi) _]
    exact abs_nonneg _

variable [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X]

/-- Clopen sets between a closed set and an open set. -/
theorem exists_clopen_between {A U : Set X} (hA : IsClosed A) (hU : IsOpen U) (h : A ⊆ U) :
    ∃ V, IsClopen V ∧ A ⊆ V ∧ V ⊆ U := by
  choose V hV hxV hVU using fun x : A ↦ exists_isClopen_mem_of_isOpen hU (h x.property)
  obtain ⟨t, ht⟩ := hA.isCompact.elim_finite_subcover V (fun x ↦ (hV x).isOpen) fun x hx ↦
    mem_iUnion.2 ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩
  exact ⟨⋃ x ∈ t, V x, t.finite_toSet.isClopen_biUnion fun x _ ↦ hV x, ht,
    iUnion₂_subset fun x _ ↦ hVU x⟩

omit [CompactSpace X] [TotallyDisconnectedSpace X] in
private theorem exists_disjoint_open {ι : Type} (R : Finset ι) {G : ι → Finset X}
    (hG : Pairwise (Disjoint on G)) :
    ∃ V : ι → Set X, (∀ r, IsOpen (V r)) ∧ (R : Set ι).PairwiseDisjoint V ∧
      ∀ r, (G r : Set X) ⊆ V r := by
  classical
  obtain ⟨U, hU, hd⟩ := (R.biUnion G).finite_toSet.t2_separation
  refine ⟨fun r ↦ ⋃ x ∈ G r, U x, fun r ↦ isOpen_biUnion fun x _ ↦ (hU x).2,
    fun r hr s hs hrs ↦ ?_, fun r x hx ↦ mem_biUnion hx (hU x).1⟩
  simp only [Function.onFun, disjoint_iUnion_left, disjoint_iUnion_right]
  refine fun x hx y hy ↦ hd (Finset.mem_biUnion.2 ⟨_, ?_, hy⟩) (Finset.mem_biUnion.2 ⟨_, ?_, hx⟩) ?_
  · assumption
  · assumption
  · rintro rfl
    exact Finset.disjoint_left.1 (hG hrs) (by assumption) (by assumption)

private theorem exists_next {w : ℕ → X →₀ ℝ} {C : ℝ} (hC : ∀ k, mass (w k) univ ≤ C)
    {G : ℕ → Finset X} (hG : Pairwise (Disjoint on G)) {N : Set ℕ} (hN : N.Infinite) (F : Finset X)
    {η : ℝ} (hη : 0 < η) : ∃ k ∈ N, ∃ W : Set X, IsClopen W ∧ (G k : Set X) ⊆ W ∧
      (∀ x ∈ F, x ∉ W) ∧ (∀ x ∈ (w k).support, x ∈ W → x ∈ G k) ∧
      ∃ N' ⊆ N, N'.Infinite ∧ ∀ l ∈ N', k < l ∧ mass (w l) W ≤ η := by
  classical
  have h1 : {l | ¬ Disjoint (G l) F}.Finite := by
    have h2 : ∀ x ∈ F, {l | x ∈ G l}.Finite := fun x _ ↦ by
      refine Set.Subsingleton.finite fun l hl m hm ↦ ?_
      by_contra h
      exact Finset.disjoint_left.1 (hG h) hl hm
    refine (F.finite_toSet.biUnion h2).subset fun l hl ↦ ?_
    obtain ⟨x, hx, hx'⟩ := Finset.not_disjoint_iff.1 hl
    exact mem_biUnion hx' hx
  have hN1 := hN.sdiff h1
  obtain ⟨m, hm⟩ := exists_nat_gt (C / η)
  obtain ⟨R, hR, hRm⟩ := hN1.exists_subset_card_eq m
  obtain ⟨V, hVo, hVd, hGV⟩ := exists_disjoint_open R hG
  have h3 (l : ℕ) : ∃ r ∈ R, mass (w l) (V r) ≤ η := by
    by_contra! h
    have h4 := (Finset.card_nsmul_le_sum R _ η fun r hr ↦ (h r hr).le).trans
      ((sum_mass_le (w l) R hVd).trans (hC l))
    rw [hRm, nsmul_eq_mul] at h4
    rw [div_lt_iff₀ hη] at hm
    exact h4.not_gt hm
  have h4 : ∃ r ∈ R, {l ∈ N \ {l | ¬ Disjoint (G l) F} | mass (w l) (V r) ≤ η}.Infinite := by
    by_contra! h
    refine hN1 ((R.finite_toSet.biUnion fun r hr ↦ h r hr).subset fun l hl ↦ ?_)
    obtain ⟨r, hr, hr'⟩ := h3 l
    exact mem_biUnion hr ⟨hl, hr'⟩
  obtain ⟨r, hr, hinf⟩ := h4
  have hrN := hR hr
  have hrF : Disjoint (G r) F := not_not.1 hrN.2
  obtain ⟨W, hW, hGW, hWV⟩ := exists_clopen_between (A := (G r : Set X))
    (U := V r \ (((F ∪ (w r).support) \ G r : Finset X) : Set X)) (G r).finite_toSet.isClosed
    ((hVo r).sdiff (Finset.finite_toSet _).isClosed) fun x hx ↦ ⟨hGV r hx, fun h ↦
      (Finset.mem_sdiff.1 h).2 hx⟩
  refine ⟨r, hrN.1, W, hW, hGW, fun x hx hxW ↦ ?_, fun x hx hxW ↦ ?_, _, ?_,
    hinf.sdiff (finite_le_nat r), fun l hl ↦ ⟨not_le.1 hl.2, (mass_mono fun x _ hx ↦
      (hWV hx).1).trans hl.1.2⟩⟩
  · by_cases h : x ∈ G r
    · exact Finset.disjoint_left.1 hrF h hx
    · exact (hWV hxW).2 (Finset.mem_sdiff.2 ⟨Finset.mem_union_left _ hx, h⟩)
  · by_contra h
    exact (hWV hxW).2 (Finset.mem_sdiff.2 ⟨Finset.mem_union_right _ hx, h⟩)
  · exact fun l hl ↦ hl.1.1.1

/-- Disjoint clopen sets which carry most of the mass of a subsequence. -/
theorem exists_disjoint_clopen {w : ℕ → X →₀ ℝ} {C : ℝ} (hC : ∀ k, mass (w k) univ ≤ C)
    {G : ℕ → Finset X} (hG : Pairwise (Disjoint on G)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (k : ℕ → ℕ) (W : ℕ → Set X), StrictMono k ∧ (∀ i, IsClopen (W i)) ∧
      Pairwise (Disjoint on W) ∧ (∀ i, ∀ x ∈ (w (k i)).support, x ∈ W i → x ∈ G (k i)) ∧
      (∀ i, mass (w (k i)) (G (k i) \ W i) ≤ δ) ∧
      ∀ i, mass (w (k i)) (⋃ (j) (_ : j ≠ i), W j) ≤ δ := by
  classical
  let η (i : ℕ) : ℝ := δ / 2 / 2 ^ i
  have hη (i : ℕ) : 0 < η i := by positivity
  have hsum (i : ℕ) : ∑ j ∈ Finset.range i, η j ≤ δ :=
    (hasSum_geometric_two' δ).summable.sum_le_tsum _ (fun j _ ↦ (hη j).le) |>.trans_eq
      (hasSum_geometric_two' δ).tsum_eq
  choose kk hkN WW hWc hGW hFW hwW NN hNN hNi hl using
    fun (i : ℕ) (N : {N : Set ℕ // N.Infinite}) (F : Finset X) ↦
      exists_next hC hG N.property F (hη i)
  let S : ℕ → {N : Set ℕ // N.Infinite} × Finset X := fun i ↦
    Nat.rec (⟨univ, infinite_univ⟩, ∅)
      (fun i s ↦ (⟨NN i s.1 s.2, hNi i s.1 s.2⟩, s.2 ∪ (w (kk i s.1 s.2)).support)) i
  let k (i : ℕ) : ℕ := kk i (S i).1 (S i).2
  let W (i : ℕ) : Set X := WW i (S i).1 (S i).2
  have hanti : Antitone fun i ↦ (S i).1.val := antitone_nat_of_succ_le fun i ↦
    hNN i (S i).1 (S i).2
  have hmono : Monotone fun i ↦ (S i).2 := monotone_nat_of_le_succ fun i ↦
    Finset.subset_union_left
  have hsupp {j i : ℕ} (h : j < i) : (w (k j)).support ⊆ (S i).2 :=
    (Finset.subset_union_right : _ ⊆ (S (j + 1)).2).trans (hmono h)
  have hlater {j i : ℕ} (h : j < i) : k j < k i ∧ mass (w (k i)) (W j) ≤ η j :=
    hl j (S j).1 (S j).2 _ (hanti (show j + 1 ≤ i from h) (hkN i (S i).1 (S i).2))
  have hsmall (i : ℕ) : mass (w (k i)) (⋃ j ∈ Finset.range i, W j) ≤ δ :=
    (mass_biUnion_le _ _ _).trans ((Finset.sum_le_sum fun j hj ↦
      (hlater (Finset.mem_range.1 hj)).2).trans (hsum i))
  let W' (i : ℕ) : Set X := W i \ ⋃ j ∈ Finset.range i, W j
  have hd {i j : ℕ} (h : i < j) : Disjoint (W' i) (W' j) := disjoint_left.2 fun x hx hx' ↦
    hx'.2 (mem_biUnion (Finset.mem_range.2 h) hx.1)
  refine ⟨k, W', fun j i h ↦ (hlater h).1, fun i ↦ (hWc _ _ _).diff
    ((Finset.range i).finite_toSet.isClopen_biUnion fun j _ ↦ hWc _ _ _), fun i j hij ↦ ?_,
    fun i x hx hxW ↦ hwW _ _ _ x hx hxW.1, fun i ↦ (mass_mono fun x _ hx ↦ ?_).trans (hsmall i),
    fun i ↦ (mass_mono fun x hx hxW ↦ ?_).trans (hsmall i)⟩
  · rcases hij.lt_or_gt with h | h
    · exact hd h
    · exact (hd h).symm
  · by_contra h
    exact hx.2 ⟨hGW _ _ _ hx.1, h⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hxW
    rcases hj.lt_or_gt with h | h
    · exact mem_biUnion (Finset.mem_range.2 h) hxj.1
    · exact absurd hxj.1 (hFW _ _ _ x (hsupp h hx))

end TopologyByExample.OpenProblems.Resolved.FewOperators

end
