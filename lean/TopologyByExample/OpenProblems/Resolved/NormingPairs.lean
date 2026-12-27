/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.DoubleDual
public import TopologyByExample.OpenProblems.Resolved.WeaklyNull
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Reflexivity and norming pairs

If decreasing sequences of nonempty bounded closed convex sets in a Banach space `E` have a common
point, then every functional on the dual space is the evaluation at a point of `E`. This is a part
of the theorem of W. Eberlein and V. Šmulian.

In such a space let `A ⊆ E` and `B ⊆ E*` be sets that are closed under rational combinations and
such that each contains elements of the unit ball at which the elements of the other attain their
norms. Then every point of `E` has the same values as some point of the closure of `A` on all
elements of `B`, and dually. This is the lemma of J. Lindenstrauss behind the projections in
nonseparable reflexive spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric NormedSpace

namespace TopologyByExample.OpenProblems.Resolved.NormingPairs

open WeaklyNull

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A point outside a closed subspace is separated from it by a functional. -/
public theorem exists_separating {M : Submodule ℝ E} (hM : IsClosed (M : Set E)) {x : E}
    (hx : x ∉ M) : ∃ φ : StrongDual ℝ E, (∀ y ∈ M, φ y = 0) ∧ φ x ≠ 0 := by
  obtain ⟨φ, u, hu, hux⟩ := geometric_hahn_banach_closed_point M.convex hM hx
  have h0 : 0 < u := by simpa using hu 0 M.zero_mem
  refine ⟨φ, fun y hy ↦ ?_, (h0.trans hux).ne'⟩
  by_contra hy0
  have := hu _ (M.smul_mem (u / φ y) hy)
  rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hy0] at this
  exact lt_irrefl _ this

/-! ### Functionals on the dual space -/

/-- Finitely many values of a functional on the dual space are approximated by a point. -/
private theorem exists_approx (F : StrongDual ℝ (StrongDual ℝ E)) (Φ : Finset (StrongDual ℝ E))
    {η : ℝ} (hη : 0 < η) : ∃ x : E, ‖x‖ ≤ ‖F‖ + 1 ∧ ∀ φ ∈ Φ, |φ x - F φ| < η := by
  classical
  let T : E →L[ℝ] (Φ → ℝ) := ContinuousLinearMap.pi fun φ ↦ φ.val
  let v : Φ → ℝ := fun φ ↦ F φ.val
  have hv : v ∈ closure (T '' closedBall 0 (‖F‖ + 1)) := by
    by_contra hv
    obtain ⟨g, u, hu, huv⟩ := geometric_hahn_banach_closed_point
      (((convex_closedBall (0 : E) (‖F‖ + 1)).linear_image T.toLinearMap).closure)
      isClosed_closure hv
    let ψ : StrongDual ℝ E := ∑ φ : Φ, g (Pi.single φ 1) • φ.val
    have hg (w : Φ → ℝ) : g w = ∑ φ : Φ, w φ * g (Pi.single φ 1) := by
      conv_lhs => rw [← Finset.univ_sum_single w]
      rw [map_sum]
      refine Finset.sum_congr rfl fun φ _ ↦ ?_
      rw [← smul_eq_mul, ← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]
    have hψ (x : E) : g (T x) = ψ x := by
      rw [hg]
      simp [ψ, T, mul_comm]
    have hFψ : g v = F ψ := by
      rw [hg]
      simp [ψ, v, map_sum, mul_comm]
    have hF0 : 0 < ‖F‖ + 1 := by positivity
    have hle : (‖F‖ + 1) * ‖ψ‖ ≤ u := by
      by_contra h
      rw [not_le, ← div_lt_iff₀' hF0] at h
      obtain ⟨x, hx1, hx⟩ := ψ.exists_lt_apply_of_lt_opNorm h
      have hball (s : ℝ) (hs : |s| = 1) : (‖F‖ + 1) * (s * ψ x) < u := by
        have h1 := hu (T ((s * (‖F‖ + 1)) • x)) (subset_closure ⟨_, by
          rw [mem_closedBall_zero_iff, norm_smul, norm_mul, Real.norm_eq_abs, hs, one_mul,
            Real.norm_of_nonneg hF0.le]
          exact mul_le_of_le_one_right hF0.le hx1.le, rfl⟩)
        rw [hψ, map_smul, smul_eq_mul] at h1
        linarith
      have h2 : (‖F‖ + 1) * ‖ψ x‖ < u := by
        rcases abs_choice (ψ x) with h3 | h3
        · have := hball 1 (by simp)
          rwa [one_mul, ← h3] at this
        · have := hball (-1) (by simp)
          rwa [neg_one_mul, ← h3] at this
      rw [div_lt_iff₀' hF0] at hx
      linarith
    have h3 : F ψ ≤ ‖F‖ * ‖ψ‖ := (le_abs_self _).trans (F.le_opNorm ψ)
    rw [hFψ] at huv
    linarith [norm_nonneg ψ]
  obtain ⟨_, ⟨x, hx, rfl⟩, hxv⟩ := Metric.mem_closure_iff.mp hv η hη
  refine ⟨x, mem_closedBall_zero_iff.mp hx, fun φ hφ ↦ ?_⟩
  have h1 := (dist_le_pi_dist v (T x) ⟨φ, hφ⟩).trans_lt hxv
  rwa [dist_comm, Real.dist_eq] at h1

/-- A finite set of functionals that norms a finite-dimensional space up to the factor `2`. -/
private theorem exists_norming {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (L : Submodule ℝ (StrongDual ℝ V)) [FiniteDimensional ℝ L] :
    ∃ Φ : Finset V, ∀ G ∈ L, ∃ φ ∈ Φ, ‖φ‖ ≤ 1 ∧ ‖G‖ ≤ 2 * |G φ| := by
  classical
  have : ProperSpace L := FiniteDimensional.proper ℝ L
  obtain ⟨t, ht⟩ := (isCompact_sphere (0 : L) 1).elim_finite_subcover
    (fun φ : {φ : V // ‖φ‖ ≤ 1} ↦ {G : L | 1 / 2 < |G.val φ.val|})
    (fun φ ↦ isOpen_lt continuous_const
      ((ContinuousLinearMap.apply ℝ ℝ φ.val).continuous.comp continuous_subtypeVal).abs)
    fun G hG ↦ by
      have h1 : ‖G.val‖ = 1 := by simpa using hG
      obtain ⟨φ, hφ, hφG⟩ := G.val.exists_lt_apply_of_lt_opNorm (r := 1 / 2) (by rw [h1]; norm_num)
      exact mem_iUnion.mpr ⟨⟨φ, hφ.le⟩, hφG⟩
  refine ⟨insert 0 (t.image Subtype.val), fun G hG ↦ ?_⟩
  rcases eq_or_ne G 0 with rfl | hG0
  · exact ⟨0, Finset.mem_insert_self _ _, by simp⟩
  have hn : 0 < ‖G‖ := norm_pos_iff.mpr hG0
  have h1 : (‖G‖⁻¹ • ⟨G, hG⟩ : L) ∈ sphere (0 : L) 1 := by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm]
    exact inv_mul_cancel₀ hn.ne'
  obtain ⟨φ, hφ, hφG⟩ := mem_iUnion₂.mp (ht h1)
  refine ⟨φ.val, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hφ), φ.property, ?_⟩
  have h2 : 1 / 2 < |‖G‖⁻¹ * G φ.val| := hφG
  rw [abs_mul, abs_inv, abs_norm, lt_inv_mul_iff₀ hn] at h2
  linarith

/-- A weak limit point of a bounded sequence. -/
private theorem exists_weakLimit (hE : Smulian E) {x : ℕ → E} {R : ℝ} (hR : ∀ n, ‖x n‖ ≤ R) :
    ∃ w ∈ closure (Submodule.span ℝ (range x) : Set E), ∀ (φ : StrongDual ℝ E) (c : ℝ),
      Tendsto (fun n ↦ φ (x n)) atTop (𝓝 c) → φ w = c := by
  let K (m : ℕ) : Set E := closure (convexHull ℝ (x '' Ici m))
  have hKs {S : Set E} (hS : IsClosed S) (hSc : Convex ℝ S) (m : ℕ) (h : ∀ i ≥ m, x i ∈ S) :
      K m ⊆ S := closure_minimal (convexHull_min (image_subset_iff.mpr h) hSc) hS
  obtain ⟨w, hw⟩ := hE K
    (fun m n h ↦ closure_mono (convexHull_mono (image_mono (Ici_subset_Ici.mpr h))))
    fun m ↦ ⟨⟨x m, subset_closure (subset_convexHull ℝ _ ⟨m, mem_Ici.mpr le_rfl, rfl⟩)⟩,
      isClosed_closure, (convex_convexHull ℝ _).closure, R, fun y hy ↦ mem_closedBall_zero_iff.mp
        (hKs isClosed_closedBall (convex_closedBall 0 R) m
          (fun i _ ↦ mem_closedBall_zero_iff.mpr (hR i)) hy)⟩
  have hw' := mem_iInter.mp hw
  refine ⟨w, hKs isClosed_closure (Submodule.convex _).closure 0
    (fun i _ ↦ subset_closure (Submodule.subset_span (mem_range_self i))) (hw' 0), fun φ c hφ ↦ ?_⟩
  refine eq_of_forall_dist_le fun η hη ↦ ?_
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hφ.eventually (closedBall_mem_nhds c hη))
  exact hKs (isClosed_closedBall.preimage φ.continuous)
    ((convex_closedBall c η).linear_preimage φ.toLinearMap) m hm (hw' m)

/-- Every functional on the dual space is an evaluation. -/
public theorem exists_eval (hE : Smulian E) (F : StrongDual ℝ (StrongDual ℝ E)) :
    ∃ x : E, ∀ φ : StrongDual ℝ E, F φ = φ x := by
  classical
  let J := inclusionInDoubleDual ℝ E
  choose X hX hXF using fun (Φ : Finset (StrongDual ℝ E)) (n : ℕ) ↦
    exists_approx F Φ (η := 1 / ((n : ℝ) + 1)) (by positivity)
  let L (l : Finset E) : Submodule ℝ (StrongDual ℝ (StrongDual ℝ E)) :=
    Submodule.span ℝ (insert F (J '' l))
  have hfin (l : Finset E) : FiniteDimensional ℝ (L l) :=
    FiniteDimensional.span_of_finite ℝ ((l.finite_toSet.image _).insert F)
  choose N hN using fun l : Finset E ↦ exists_norming (L l)
  let S (n : ℕ) : Finset E × Finset (StrongDual ℝ E) := Nat.rec (∅, N ∅)
    (fun n s ↦ (insert (X s.2 n) s.1, s.2 ∪ N (insert (X s.2 n) s.1))) n
  let x (n : ℕ) : E := X (S n).2 n
  have hS1 (n : ℕ) : (S (n + 1)).1 = insert (x n) (S n).1 := rfl
  have hS2 (n : ℕ) : (S (n + 1)).2 = (S n).2 ∪ N (S (n + 1)).1 := rfl
  have hm1 : Monotone fun n ↦ (S n).1 := monotone_nat_of_le_succ fun n ↦ by
    rw [hS1]; exact Finset.subset_insert _ _
  have hm2 : Monotone fun n ↦ (S n).2 := monotone_nat_of_le_succ fun n ↦ by
    rw [hS2]; exact Finset.subset_union_left
  have hNS (n : ℕ) : N (S n).1 ⊆ (S n).2 := by
    cases n with
    | zero => exact Finset.Subset.refl _
    | succ n => rw [hS2]; exact Finset.subset_union_right
  obtain ⟨w, hw, hwφ⟩ := exists_weakLimit hE (x := x) fun n ↦ hX _ n
  have hval (n : ℕ) (φ) (hφ : φ ∈ (S n).2) : φ w = F φ := by
    refine hwφ φ _ (tendsto_iff_dist_tendsto_zero.mpr ?_)
    refine squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_
      tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [eventually_ge_atTop n] with m hm
    rw [Real.dist_eq]
    exact (hXF _ m φ (hm2 hm hφ)).le
  have hspan (y : E) (hy : y ∈ Submodule.span ℝ (range x)) :
      ∃ n, y ∈ Submodule.span ℝ ((S n).1 : Set E) := by
    have hmono : Monotone fun n ↦ Submodule.span ℝ ((S n).1 : Set E) := fun m n h ↦
      Submodule.span_mono (Finset.coe_subset.mpr (hm1 h))
    refine Submodule.span_induction ?_ ⟨0, Submodule.zero_mem _⟩ ?_ ?_ hy
    · rintro _ ⟨n, rfl⟩
      exact ⟨n + 1, Submodule.subset_span (by rw [hS1]; simp)⟩
    · rintro a b - - ⟨m, hm⟩ ⟨n, hn⟩
      exact ⟨max m n, Submodule.add_mem _ (hmono (le_max_left _ _) hm)
        (hmono (le_max_right _ _) hn)⟩
    · rintro r a - ⟨m, hm⟩
      exact ⟨m, Submodule.smul_mem _ _ hm⟩
  have hFw : F - J w = 0 := by
    refine norm_le_zero_iff.mp (le_of_forall_pos_le_add fun ε hε ↦ ?_)
    obtain ⟨y, hy, hwy⟩ := Metric.mem_closure_iff.mp hw (ε / 3) (by positivity)
    obtain ⟨n, hn⟩ := hspan y hy
    have hJy : F - J y ∈ L (S n).1 := by
      refine Submodule.sub_mem _ (Submodule.subset_span (mem_insert _ _)) ?_
      have h1 : J y ∈ (Submodule.span ℝ ((S n).1 : Set E)).map J.toLinearMap :=
        Submodule.mem_map_of_mem hn
      rw [Submodule.map_span] at h1
      exact Submodule.span_mono (subset_insert _ _) h1
    obtain ⟨φ, hφ, hφ1, hφG⟩ := hN _ _ hJy
    have h2 : (F - J y) φ = φ (w - y) := by
      rw [sub_apply, ← hval n φ (hNS n hφ), map_sub]
      rfl
    have h3 : |φ (w - y)| ≤ ‖w - y‖ := by
      simpa using φ.le_of_opNorm_le hφ1 (w - y)
    rw [dist_eq_norm] at hwy
    have h4 : ‖J y - J w‖ ≤ ‖w - y‖ := by
      rw [← map_sub, norm_sub_rev]
      exact double_dual_bound ℝ E _
    have h5 : F - J w = (F - J y) + (J y - J w) := by abel
    rw [h2] at hφG
    rw [h5]
    linarith [norm_add_le (F - J y) (J y - J w)]
  exact ⟨w, fun φ ↦ by rw [sub_eq_zero.mp hFw]; rfl⟩

/-! ### Norming pairs -/

/-- Two sets closed under rational combinations, each norming the other. -/
public structure IsPair (A : Set E) (B : Set (StrongDual ℝ E)) : Prop where
  /-- The first set contains `0`. -/
  zero_left : (0 : E) ∈ A
  /-- The second set contains `0`. -/
  zero_right : (0 : StrongDual ℝ E) ∈ B
  /-- The first set is closed under rational combinations. -/
  comb_left : ∀ a ∈ A, ∀ a' ∈ A, ∀ q : ℚ, a + (q : ℝ) • a' ∈ A
  /-- The second set is closed under rational combinations. -/
  comb_right : ∀ b ∈ B, ∀ b' ∈ B, ∀ q : ℚ, b + (q : ℝ) • b' ∈ B
  /-- The second set norms the first. -/
  norm_left : ∀ a ∈ A, ∃ b ∈ B, ‖b‖ ≤ 1 ∧ b a = ‖a‖
  /-- The first set norms the second. -/
  norm_right : ∀ b ∈ B, ∃ a ∈ A, ‖a‖ ≤ 1 ∧ b a = ‖b‖

namespace IsPair

variable {A : Set E} {B : Set (StrongDual ℝ E)}

public theorem norm_le (h : IsPair A B) {a : E} (ha : a ∈ closure A) {C : ℝ}
    (hC : ∀ b ∈ B, ‖b‖ ≤ 1 → b a ≤ C) : ‖a‖ ≤ C := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  obtain ⟨a', ha', haa⟩ := Metric.mem_closure_iff.mp ha (δ / 2) (half_pos hδ)
  obtain ⟨b, hb, hb1, hba⟩ := h.norm_left a' ha'
  rw [dist_eq_norm] at haa
  have h1 : |b (a - a')| ≤ ‖a - a'‖ := by simpa using b.le_of_opNorm_le hb1 (a - a')
  have h2 := norm_sub_norm_le a a'
  have h3 := hC b hb hb1
  rw [map_sub] at h1
  linarith [(abs_le.mp h1).1]

private theorem norm_le' (h : IsPair A B) {b : StrongDual ℝ E} (hb : b ∈ closure B) {C : ℝ}
    (hC : ∀ a ∈ A, ‖a‖ ≤ 1 → b a ≤ C) : ‖b‖ ≤ C := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  obtain ⟨b', hb', hbb⟩ := Metric.mem_closure_iff.mp hb (δ / 2) (half_pos hδ)
  obtain ⟨a, ha, ha1, hba⟩ := h.norm_right b' hb'
  rw [dist_eq_norm] at hbb
  have h1 : |(b - b') a| ≤ ‖b - b'‖ :=
    ((b - b').le_opNorm a).trans (mul_le_of_le_one_right (norm_nonneg _) ha1)
  have h2 := norm_sub_norm_le b b'
  have h3 := hC a ha ha1
  rw [sub_apply] at h1
  linarith [(abs_le.mp h1).1]

/-- A sum of closed subspaces is closed if the first projection has norm at most `1`. -/
private theorem isClosed_sup {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
    {M N : Submodule ℝ V} (hM : IsClosed (M : Set V)) (hN : IsClosed (N : Set V))
    (hMN : ∀ a ∈ M, ∀ c ∈ N, ‖a‖ ≤ ‖a + c‖) : IsClosed ((M ⊔ N : Submodule ℝ V) : Set V) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨u, hu, huy⟩ := mem_closure_iff_seq_limit.mp hy
  choose a ha c hc hac using fun n ↦ Submodule.mem_sup.mp (hu n)
  have hcau : CauchySeq a := by
    refine Metric.cauchySeq_iff'.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := Metric.cauchySeq_iff'.mp huy.cauchySeq ε hε
    refine ⟨n, fun m hm ↦ lt_of_le_of_lt ?_ (hn m hm)⟩
    rw [dist_eq_norm, dist_eq_norm, ← hac m, ← hac n, add_sub_add_comm]
    exact hMN _ (M.sub_mem (ha m) (ha n)) _ (N.sub_mem (hc m) (hc n))
  obtain ⟨a₀, ha₀⟩ := cauchySeq_tendsto_of_complete hcau
  have h1 : a₀ ∈ M := hM.mem_of_tendsto ha₀ (.of_forall ha)
  have h2 : y - a₀ ∈ N := hN.mem_of_tendsto (huy.sub ha₀) (.of_forall fun n ↦ by
    rw [← hac n, add_sub_cancel_left]
    exact hc n)
  exact Submodule.mem_sup.mpr ⟨a₀, h1, _, h2, add_sub_cancel _ _⟩

/-- The common kernel of a set of functionals. -/
private def ann (B : Set (StrongDual ℝ E)) : Submodule ℝ E where
  carrier := {x | ∀ b ∈ B, b x = 0}
  zero_mem' := fun b _ ↦ map_zero b
  add_mem' hx hy b hb := by rw [map_add, hx b hb, hy b hb, add_zero]
  smul_mem' r x hx b hb := by rw [map_smul, hx b hb, smul_zero]

private theorem isClosed_ann (B : Set (StrongDual ℝ E)) : IsClosed (ann B : Set E) := by
  have : (ann B : Set E) = ⋂ b ∈ B, {x | b x = 0} := by
    ext x
    simp [ann]
  rw [this]
  exact isClosed_biInter fun b _ ↦ isClosed_eq b.continuous continuous_const

/-- The functionals that vanish on a set. -/
private def ann' (A : Set E) : Submodule ℝ (StrongDual ℝ E) where
  carrier := {φ | ∀ a ∈ A, φ a = 0}
  zero_mem' := fun _ _ ↦ rfl
  add_mem' hx hy a ha := by rw [add_apply, hx a ha, hy a ha, add_zero]
  smul_mem' r x hx a ha := by rw [smul_apply, hx a ha, smul_zero]

private theorem isClosed_ann' (A : Set E) : IsClosed (ann' A : Set (StrongDual ℝ E)) := by
  have : (ann' A : Set (StrongDual ℝ E)) = ⋂ a ∈ A, {φ | φ a = 0} := by
    ext x
    simp [ann']
  rw [this]
  exact isClosed_biInter fun a _ ↦
    isClosed_eq (ContinuousLinearMap.apply ℝ ℝ a).continuous continuous_const

variable [CompleteSpace E]

/-- Every point has the values of some point of the closure of `A` on `B`. -/
public theorem exists_left (h : IsPair A B) (hE : Smulian E) (x : E) :
    ∃ a ∈ closure A, ∀ b ∈ B, b a = b x := by
  obtain ⟨M, hM⟩ := exists_submodule h.zero_left h.comb_left
  obtain ⟨M', hM'⟩ := exists_submodule h.zero_right h.comb_right
  have hcl : IsClosed ((M ⊔ ann B : Submodule ℝ E) : Set E) := by
    refine isClosed_sup (hM ▸ isClosed_closure) (isClosed_ann B) fun a ha c hc ↦ ?_
    refine h.norm_le (hM ▸ ha) fun b hb hb1 ↦ ?_
    have h1 : b a = b (a + c) := by rw [map_add, hc b hb, add_zero]
    rw [h1]
    simpa using (le_abs_self _).trans (b.le_of_opNorm_le hb1 (a + c))
  by_cases hx : x ∈ M ⊔ ann B
  · obtain ⟨a, ha, c, hc, rfl⟩ := Submodule.mem_sup.mp hx
    exact ⟨a, hM ▸ ha, fun b hb ↦ by rw [map_add, hc b hb, add_zero]⟩
  obtain ⟨φ, hφ, hφx⟩ := exists_separating hcl hx
  have hφB : φ ∈ M' := by
    by_contra hφB
    obtain ⟨F, hF, hFφ⟩ := exists_separating (hM' ▸ isClosed_closure) hφB
    obtain ⟨y, hy⟩ := exists_eval hE F
    refine hFφ ((hy φ).trans (hφ y (Submodule.mem_sup_right fun b hb ↦ ?_)))
    rw [← hy b]
    exact hF b (hM'.ge (subset_closure hb))
  have h0 : ‖φ‖ ≤ 0 := h.norm_le' (hM'.le hφB) fun a ha _ ↦
    (hφ a (Submodule.mem_sup_left (hM.ge (subset_closure ha)))).le
  rw [norm_le_zero_iff.mp h0] at hφx
  exact absurd rfl hφx

omit [CompleteSpace E] in
/-- Every functional has the values of some element of the closure of `B` on `A`. -/
public theorem exists_right (h : IsPair A B) (hE : Smulian E) (φ : StrongDual ℝ E) :
    ∃ b ∈ closure B, ∀ a ∈ A, b a = φ a := by
  obtain ⟨M, hM⟩ := exists_submodule h.zero_left h.comb_left
  obtain ⟨M', hM'⟩ := exists_submodule h.zero_right h.comb_right
  have hcl : IsClosed ((M' ⊔ ann' A : Submodule ℝ (StrongDual ℝ E)) : Set (StrongDual ℝ E)) := by
    refine isClosed_sup (hM' ▸ isClosed_closure) (isClosed_ann' A) fun b hb c hc ↦ ?_
    refine h.norm_le' (hM' ▸ hb) fun a ha ha1 ↦ ?_
    have h1 : b a = (b + c) a := by rw [add_apply, hc a ha, add_zero]
    rw [h1]
    exact (le_abs_self _).trans
      (((b + c).le_opNorm a).trans (mul_le_of_le_one_right (norm_nonneg _) ha1))
  by_cases hx : φ ∈ M' ⊔ ann' A
  · obtain ⟨b, hb, c, hc, rfl⟩ := Submodule.mem_sup.mp hx
    exact ⟨b, hM' ▸ hb, fun a ha ↦ by rw [add_apply, hc a ha, add_zero]⟩
  obtain ⟨F, hF, hFφ⟩ := exists_separating hcl hx
  obtain ⟨y, hy⟩ := exists_eval hE F
  have hyA : y ∈ M := by
    by_contra hyA
    obtain ⟨ψ, hψ, hψy⟩ := exists_separating (hM ▸ isClosed_closure) hyA
    refine hψy ((hy ψ).symm.trans (hF ψ (Submodule.mem_sup_right fun a ha ↦ ?_)))
    exact hψ a (hM.ge (subset_closure ha))
  have h0 : ‖y‖ ≤ 0 := h.norm_le (hM.le hyA) fun b hb _ ↦ by
    rw [← hy b]
    exact (hF b (Submodule.mem_sup_left (hM'.ge (subset_closure hb)))).le
  refine absurd ?_ hFφ
  rw [hy φ, norm_le_zero_iff.mp h0, map_zero]

end IsPair

end TopologyByExample.OpenProblems.Resolved.NormingPairs
