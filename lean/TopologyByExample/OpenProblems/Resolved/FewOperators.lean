/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.OpenProblems.Resolved.AlmostInvariant
import TopologyByExample.OpenProblems.Resolved.TaskSpace

/-!
# A compact space `X` such that `C_p(X)` is not linearly homeomorphic to `C_p(X) × ℝ`

The space is the compactification `X` of the natural numbers from `TaskSpace`. Suppose that
`C_p(X)` and `C_p(X ⊕ 1)` are linearly homeomorphic. A dimension count gives points `x k` and
disjoint finite sets `G k` with `x k ∉ G k` such that the row of `x k` has much mass on `G k`. We
replace the points by natural numbers `n i` and the finite sets by disjoint clopen sets `W i`. The
space `X` has a clopen set `E` which is almost the union of the sets `W i`, `i ∈ B`, while the
points `n i` with `i ∈ B` are not separated from the others. But the image of the characteristic
function of `E` under the linear homeomorphism separates them.

The first compact space `X` such that `C_p(X)` is not linearly homeomorphic to `C_p(X) × ℝ` was
found by W. Marciszewski (*A function space `C_p(X)` not linearly homeomorphic to `C_p(X) × ℝ`*,
Fund. Math. 153 (1997), 125–140). His proof is not used here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FewOperators

open MutualClosed

variable {X : Type}

private noncomputable def chi (A : Set X) : X → ℝ := A.indicator 1

private theorem chi_mem {A : Set X} {x : X} (h : x ∈ A) : chi A x = 1 := indicator_of_mem h _

private theorem chi_notMem {A : Set X} {x : X} (h : x ∉ A) : chi A x = 0 := indicator_of_notMem h _

private theorem abs_pair_sub_le {r : X →₀ ℝ} {A B D : Set X}
    (h : ∀ x ∈ r.support, x ∉ D → (x ∈ A ↔ x ∈ B)) :
    |pair r (chi A) - pair r (chi B)| ≤ mass r D := by
  have h1 : pair r (chi A) - pair r (chi B) = pair r fun x ↦ chi A x - chi B x := by
    simp only [pair, mul_sub, Finset.sum_sub_distrib]
  rw [h1, ← mul_one (mass r D)]
  refine abs_pair_le (fun x ↦ ?_) fun x hx hD ↦ ?_
  · by_cases hA : x ∈ A <;> by_cases hB : x ∈ B <;> simp [chi, hA, hB]
  · have h2 := h x hx hD
    by_cases hA : x ∈ A
    · rw [chi_mem hA, chi_mem (h2.1 hA), sub_self]
    · rw [chi_notMem hA, chi_notMem (mt h2.2 hA), sub_self]

private theorem abs_pair_chi_le {r : X →₀ ℝ} {A D : Set X} (h : ∀ x ∈ r.support, x ∈ A → x ∈ D) :
    |pair r (chi A)| ≤ mass r D := by
  rw [← mul_one (mass r D)]
  refine abs_pair_le (fun x ↦ ?_) fun x hx hD ↦ chi_notMem (mt (h x hx) hD)
  by_cases hA : x ∈ A <;> simp [chi, hA]

private theorem exists_sign {r : X →₀ ℝ} {G : Finset X} {ε : ℝ} (h : ε < mass r G) :
    ∃ G' ⊆ G, ε / 2 < |pair r (chi (G' : Set X))| := by
  classical
  have h1 (s : Finset X) : pair r (chi (s : Set X)) = ∑ x ∈ s, r x := by
    rw [pair_eq_sum (s := s) fun x hx ↦ by rw [chi_notMem (by simpa using hx), mul_zero]]
    exact Finset.sum_congr rfl fun x hx ↦ by rw [chi_mem (by simpa using hx), mul_one]
  rw [mass_coe, ← Finset.sum_filter_add_sum_filter_not G (0 ≤ r ·)] at h
  by_contra! h2
  have h3 := h2 _ (Finset.filter_subset (0 ≤ r ·) G)
  have h4 := h2 _ (Finset.filter_subset (¬ 0 ≤ r ·) G)
  rw [h1] at h3 h4
  have h5 : ∑ x ∈ G with 0 ≤ r x, |r x| = ∑ x ∈ G with 0 ≤ r x, r x :=
    Finset.sum_congr rfl fun x hx ↦ abs_of_nonneg (Finset.mem_filter.1 hx).2
  have h6 : ∑ x ∈ G with ¬ 0 ≤ r x, |r x| = -∑ x ∈ G with ¬ 0 ≤ r x, r x := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun x hx ↦ abs_of_neg (not_le.1 (Finset.mem_filter.1 hx).2)
  linarith [(abs_le.1 h3).2, (abs_le.1 h4).1]

variable [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X]

omit [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] in
private theorem continuous_chi {W : Set X} (h : IsClopen W) : Continuous (chi W) :=
  continuous_one.indicator fun x hx ↦ by simp [h.frontier_eq] at hx

/-- Disjoint finite sets with much mass are replaced by disjoint clopen sets. -/
private theorem exists_clopen_step {r : ℕ → X →₀ ℝ} {z : ℕ → X} {C : ℝ}
    (hC : ∀ k, mass (r k) univ ≤ C) {G : ℕ → Finset X} (hG : Pairwise (Disjoint on G))
    (hz : ∀ k, z k ∉ G k) {ε : ℝ} (hε : 0 < ε)
    (h : ∀ k, ε < |pair (r k) (chi (G k : Set X))|) :
    ∃ (k : ℕ → ℕ) (W : ℕ → Set X), (∀ i, IsClopen (W i)) ∧ Pairwise (Disjoint on W) ∧
      (∀ i j, z (k i) ∉ W j) ∧ (∀ i, 3 * ε / 4 < |pair (r (k i)) (chi (W i))|) ∧
      ∀ i, mass (r (k i)) (⋃ (j) (_ : j ≠ i), W j) ≤ ε / 4 := by
  classical
  let w (k : ℕ) : X →₀ ℝ := (r k).mapRange abs abs_zero + Finsupp.single (z k) 1
  have hw (k : ℕ) (x : X) : w k x = |r k x| + Finsupp.single (z k) 1 x := rfl
  have hs (k : ℕ) (x : X) : 0 ≤ (Finsupp.single (z k) 1 : X →₀ ℝ) x := by
    rw [Finsupp.single_apply]
    split_ifs <;> norm_num
  have hrw (k : ℕ) (x : X) : |r k x| ≤ |w k x| := by
    rw [hw, abs_of_nonneg (add_nonneg (abs_nonneg _) (hs k x))]
    exact le_add_of_nonneg_right (hs k x)
  have hsupp (k : ℕ) {x : X} (hx : x ∈ (r k).support) : x ∈ (w k).support :=
    Finsupp.mem_support_iff.2 fun h2 ↦ Finsupp.mem_support_iff.1 hx (abs_nonpos_iff.1 (by
      simpa [h2] using hrw k x))
  have hzw (k : ℕ) : 1 ≤ |w k (z k)| := by
    rw [hw, abs_of_nonneg (add_nonneg (abs_nonneg _) (hs k _)), Finsupp.single_eq_same]
    exact le_add_of_nonneg_left (abs_nonneg _)
  have hwC (k : ℕ) : mass (w k) univ ≤ C + 1 := by
    refine (mass_add_le _ _ _).trans
      (add_le_add ((mass_le_of_abs_le (fun x ↦ ?_) _).trans (hC k)) ?_)
    · simp
    · rw [mass_eq_sum univ Finsupp.support_single_subset]
      simp
  obtain ⟨k, W, -, hWc, hWd, hWG, hGW, hcross⟩ := exists_disjoint_clopen hwC hG
    (δ := min (ε / 4) (1 / 2)) (by positivity)
  refine ⟨k, W, hWc, hWd, fun i j hj ↦ ?_, fun i ↦ ?_, fun i ↦
    (mass_le_of_abs_le (hrw _) _).trans ((hcross i).trans (min_le_left _ _))⟩
  · by_cases hij : j = i
    · subst hij
      refine hz _ (hWG j _ (Finsupp.mem_support_iff.2 fun h ↦ ?_) hj)
      have := hzw (k j)
      rw [h, abs_zero] at this
      linarith
    · have h1 := (hzw (k i)).trans ((abs_le_mass (mem_iUnion₂.2 ⟨j, hij, hj⟩)).trans
        ((hcross i).trans (min_le_right _ _)))
      norm_num at h1
  · have h1 : |pair (r (k i)) (chi (G (k i) : Set X)) - pair (r (k i)) (chi (W i))| ≤ ε / 4 :=
      (abs_pair_sub_le (D := (G (k i) : Set X) \ W i) fun x hx hD ↦
        ⟨fun h ↦ by_contra fun h' ↦ hD ⟨h, h'⟩, fun h ↦ hWG i x (hsupp _ hx) h⟩).trans
        ((mass_le_of_abs_le (hrw _) _).trans ((hGW i).trans (min_le_left _ _)))
    have h2 := abs_sub_abs_le_abs_sub (pair (r (k i)) (chi (G (k i) : Set X)))
      (pair (r (k i)) (chi (W i)))
    linarith [h (k i)]

private theorem not_lEquivalent [T35Space X] {ι : ℕ → X} (hι : DenseRange ι)
    (hP : ∀ (n : ℕ → ℕ) (W : ℕ → Set X), (∀ i j, ι (n i) ∉ W j) → Pairwise (Disjoint on W) →
      (∀ i, IsClopen (W i)) → ∃ (B : Set ℕ) (E : Set X), IsClopen E ∧
        (∀ k, ι k ∈ E ↔ ∃ i ∈ B, ι k ∈ W i) ∧
        ∀ V, IsClopen V → (∀ i ∈ B, ι (n i) ∈ V) → ∃ j ∉ B, ι (n j) ∈ V) :
    ¬ LEquivalent X (X ⊕ Unit) := by
  classical
  intro h
  obtain ⟨a, ε, x, G, ha, hε, hG, hxG, hmass⟩ := exists_bad_sequence h
  obtain ⟨C, -, hC⟩ := exists_uniform_bound ha
  choose G₁ hG₁ hG₁' using fun k ↦ exists_sign (hmass k)
  obtain ⟨k, W, hWc, hWd, hxW, hW, -⟩ := exists_clopen_step (r := fun k ↦ a (x k)) (z := x)
    (fun k ↦ hC _) (fun i j hij ↦ Finset.disjoint_of_subset_left (hG₁ i)
      (Finset.disjoint_of_subset_right (hG₁ j) (hG hij))) (fun k hk ↦ hxG k (hG₁ k hk))
    (half_pos hε) hG₁'
  set ε₁ : ℝ := 3 * (ε / 2) / 4 with hε₁
  have hε₁0 : 0 < ε₁ := by positivity
  have hchi (E : Set X) (hE : IsClopen E) : Continuous fun y ↦ |pair (a y) (chi E)| :=
    (ha _ (continuous_chi hE)).abs
  have hn (i : ℕ) : ∃ n, ε₁ < |pair (a (ι n)) (chi (W i))| ∧ ι n ∉ W i :=
    hι.exists_mem_open ((isOpen_lt continuous_const (hchi _ (hWc i))).inter
      (hWc i).compl.isOpen) ⟨x (k i), hW i, hxW i i⟩
  choose n hn hnW using hn
  obtain ⟨l, U, hUc, hUd, hnU, hU, hcross⟩ := exists_clopen_step (r := fun i ↦ a (ι (n i)))
    (z := fun i ↦ ι (n i)) (G := fun i ↦ (a (ι (n i))).support.filter (· ∈ W i))
    (fun k ↦ hC _) (fun i j hij ↦ Finset.disjoint_left.2 fun y hy hy' ↦
      disjoint_left.1 (hWd hij) (Finset.mem_filter.1 hy).2 (Finset.mem_filter.1 hy').2)
    (fun i hi ↦ hnW i (Finset.mem_filter.1 hi).2) hε₁0 (fun i ↦ by
      refine (hn i).trans_eq (congrArg _ (Finset.sum_congr rfl fun y hy ↦ congrArg _ ?_))
      by_cases hyW : y ∈ W i
      · rw [chi_mem hyW, chi_mem (by simp [hyW, Finsupp.mem_support_iff.1 hy])]
      · rw [chi_notMem hyW, chi_notMem (by simp [hyW])])
  -- the tasks for an almost disjoint family of subsequences
  let J (b : ℕ → Bool) : Set ℕ := (Ellentuck.branch b).val
  have hJ (b : ℕ → Bool) : (J b).Infinite := (Ellentuck.branch b).property
  let s (b : ℕ → Bool) : ℕ → ℕ := Nat.nth (· ∈ J b)
  have hs (b : ℕ → Bool) : Injective (s b) := Nat.nth_injective (hJ b)
  have hsJ (b : ℕ → Bool) (i : ℕ) : s b i ∈ J b := Nat.nth_mem_of_infinite (hJ b) i
  choose B E hE hEB hsep using fun b ↦ hP (fun i ↦ n (l (s b i))) (fun i ↦ U (s b i))
    (fun i j ↦ hnU _ _) (fun i j hij ↦ hUd ((hs b).ne hij)) fun i ↦ hUc _
  have hUE (b : ℕ → Bool) {i : ℕ} (hi : i ∈ B b) : U (s b i) ⊆ E b := by
    by_contra h
    obtain ⟨y, hy, hy'⟩ := not_subset.1 h
    obtain ⟨m, hm⟩ := hι.exists_mem_open ((hUc (s b i)).isOpen.sdiff (hE b).isClosed) ⟨y, hy, hy'⟩
    exact hm.2 ((hEB b m).2 ⟨i, hi, hm.1⟩)
  let R (b : ℕ → Bool) : Set X := E b \ ⋃ i ∈ B b, U (s b i)
  have hR {b c : ℕ → Bool} (hbc : b ≠ c) : Disjoint (R b) (R c) := by
    rw [disjoint_left]
    rintro y ⟨hy, hyU⟩ ⟨hy', -⟩
    have hfin : (J b ∩ J c).Finite := Ellentuck.finite_inter_branch hbc
    have hfin' : (s b ⁻¹' (J b ∩ J c)).Finite := hfin.preimage (hs b).injOn
    obtain ⟨m, hm⟩ := hι.exists_mem_open (((hE b).isOpen.inter (hE c).isOpen).sdiff
      ((hfin'.inter_of_right (B b)).isClosed_biUnion fun i _ ↦ (hUc (s b i)).isClosed))
      ⟨y, ⟨hy, hy'⟩, fun h ↦ hyU (biUnion_subset_biUnion_left inter_subset_left h)⟩
    obtain ⟨i, hi, hmi⟩ := (hEB b m).1 hm.1.1
    obtain ⟨j, hj, hmj⟩ := (hEB c m).1 hm.1.2
    have hij : s b i = s c j := by
      by_contra h
      exact disjoint_left.1 (hUd h) hmi hmj
    exact hm.2 (mem_biUnion (x := i) ⟨hi, hsJ b i, hij ▸ hsJ c j⟩ hmi)
  obtain ⟨b, hb⟩ : ∃ b, ∀ i, ∀ y ∈ (a (ι (n (l i)))).support, y ∉ R b := by
    by_contra! h
    choose i y hy hyR using h
    have h1 : (⋃ i, ((a (ι (n (l i)))).support : Set X)).Countable :=
      countable_iUnion fun i ↦ (Finset.finite_toSet _).countable
    have h2 : (range y).Countable := h1.mono (by
      rintro _ ⟨b, rfl⟩
      exact mem_iUnion.2 ⟨i b, hy b⟩)
    have h3 : Injective y := fun b c hbc ↦ by
      by_contra h
      exact disjoint_left.1 (hR h) (hyR b) (hbc ▸ hyR c)
    have h4 : (univ : Set (ℕ → Bool)).Countable :=
      countable_of_injective_of_countable_image h3.injOn (by rwa [image_univ])
    have h5 := h4.le_aleph0
    rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_uzero, Cardinal.lift_uzero,
      Cardinal.mk_bool, Cardinal.mk_nat] at h5
    exact h5.not_gt (Cardinal.cantor _)
  have hin (i : ℕ) (hi : i ∈ B b) : 1 / 2 * ε₁ ≤ |pair (a (ι (n (l (s b i))))) (chi (E b))| := by
    have h1 := (abs_pair_sub_le (r := a (ι (n (l (s b i))))) (A := U (s b i)) (B := E b)
      (D := ⋃ (j) (_ : j ≠ s b i), U j) fun y hy hD ↦ ⟨fun h ↦ hUE b hi h, fun h ↦ ?_⟩).trans
        (hcross _)
    · have h2 := abs_sub_abs_le_abs_sub (pair (a (ι (n (l (s b i))))) (chi (U (s b i))))
        (pair (a (ι (n (l (s b i))))) (chi (E b)))
      linarith [hU (s b i)]
    · have h2 := hb _ y hy
      by_contra h3
      refine h2 ⟨h, fun h4 ↦ ?_⟩
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 h4
      exact hD (mem_iUnion₂.2 ⟨s b j, fun h5 ↦ h3 (h5 ▸ hyj), hyj⟩)
  have hout (i : ℕ) (hi : i ∉ B b) : |pair (a (ι (n (l (s b i))))) (chi (E b))| ≤ ε₁ / 4 := by
    refine (abs_pair_chi_le fun y hy hyE ↦ ?_).trans (hcross _)
    by_contra h3
    refine hb _ y hy ⟨hyE, fun h4 ↦ ?_⟩
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 h4
    exact h3 (mem_iUnion₂.2 ⟨s b j, fun h5 ↦ hi (hs b h5 ▸ hj), hyj⟩)
  obtain ⟨V, hV, hV1, hV2⟩ := exists_clopen_between
    (A := {y | 1 / 2 * ε₁ ≤ |pair (a y) (chi (E b))|})
    (U := {y | ε₁ / 4 < |pair (a y) (chi (E b))|})
    (isClosed_le continuous_const (hchi _ (hE b))) (isOpen_lt continuous_const (hchi _ (hE b)))
    fun y (hy : 1 / 2 * ε₁ ≤ |pair (a y) (chi (E b))|) ↦
      show ε₁ / 4 < |pair (a y) (chi (E b))| by linarith
  obtain ⟨j, hj, hjV⟩ := hsep b V hV fun i hi ↦ hV1 (hin i hi)
  exact (hout j hj).not_gt (hV2 hjV)

/-- **TBE-OP-0431**, negative answer. -/
theorem op0431 : ¬ CpTheoryAndFunctionSpaces.CpProdRealLinearHomeoCompact := by
  intro h
  obtain ⟨X, _, _, _, _, ι, hι, hd, hP⟩ := exists_space
  exact not_lEquivalent hd hP (h X inferInstance (Infinite.of_injective ι hι) inferInstance
    inferInstance)

end TopologyByExample.OpenProblems.Resolved.FewOperators

end
