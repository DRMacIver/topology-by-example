/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1443.Rank
public import Mathlib.NumberTheory.Real.Irrational

/-!
# No assignment of compact sets to clopen and compact subsets of `ℚ` hits every meeting

Let `F` send each set `W ⊆ ℚ` to a compact subset of `W`, and `φ` send each set to a compact set.
`not_hitting` shows that for every family `𝒦` of subsets of a bounded part of `ℚ` that is not
thin (in the sense of `IsThin`) there are a member `K ∈ 𝒦` and a clopen set `W` meeting `K` with
`F W` disjoint from `φ K`.

The proof builds clopen sets `B₀, B₁, …` and shrinking subfamilies `𝒦₀ ⊇ 𝒦₁ ⊇ ⋯` such that
`φ K` misses `B_i` for `K ∈ 𝒦_{i+1}`, some member of `𝒦_n` meets `B_n`, and `B_m` misses a clopen
neighbourhood `V_n` of the `n`-th rational for `m > n`; the last condition makes `W = ⋃ B_n`
clopen. The compact set `F W` lies in finitely many of the `B_i`, which gives the contradiction.
Each `B_n` is the set of rationals near an irrational point in the closure of the current family's
union, minus the neighbourhoods `V_i` chosen so far.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- The rationals at distance less than `r` from a real number `c`. -/
def ballQ (c r : ℝ) : Set ℚ := {x | |(x : ℝ) - c| < r}

/-- The set `ballQ c r` is open in `ℚ`. -/
theorem isOpen_ballQ (c r : ℝ) : IsOpen (ballQ c r) :=
  isOpen_lt (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const)) continuous_const

/-- If no rational lies at distance exactly `r` from `c`, then `ballQ c r` is clopen. -/
theorem isClopen_ballQ {c r : ℝ} (h : ∀ x : ℚ, |(x : ℝ) - c| ≠ r) : IsClopen (ballQ c r) := by
  refine ⟨?_, isOpen_ballQ c r⟩
  have : ballQ c r = {x : ℚ | |(x : ℝ) - c| ≤ r} := by
    ext x
    exact ⟨fun hlt ↦ (show |(x : ℝ) - c| < r from hlt).le, fun hle ↦ lt_of_le_of_ne hle (h x)⟩
  rw [this]
  exact isClosed_le (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const))
    continuous_const

/-- No rational lies at a rational distance from an irrational number. -/
theorem abs_sub_ne_of_irrational {y : ℝ} (hy : Irrational y) (r x : ℚ) :
    |(x : ℝ) - y| ≠ r := by
  intro h
  have hr : (0 : ℝ) ≤ r := h ▸ abs_nonneg _
  rcases (abs_eq hr).1 h with h1 | h1
  · exact hy ⟨x - r, by push_cast; linarith⟩
  · exact hy ⟨x + r, by push_cast; linarith⟩

/-- No rational lies at an irrational distance from a rational number. -/
theorem abs_sub_ne_irrational {r : ℝ} (hr : Irrational r) (c x : ℚ) : |(x : ℝ) - c| ≠ r := by
  intro h
  exact hr ⟨|x - c|, by push_cast; exact h⟩

/-- A family of subsets of a bounded part of `ℚ` that is not thin has an irrational point in the
closure of its union. -/
theorem exists_irrational_mem_closure {𝒢 : Set (Set ℚ)} {A : Set ℚ}
    (hA : A ⊆ Metric.ball 0 1) (h : ¬ IsThin 𝒢) (h𝒢 : ∀ K ∈ 𝒢, K ⊆ A) :
    ∃ y : ℝ, Irrational y ∧ y ∈ closure (((↑) : ℚ → ℝ) '' A) := by
  by_contra! hcon
  set S := closure (((↑) : ℚ → ℝ) '' A) with hSdef
  have hSr : S ⊆ range ((↑) : ℚ → ℝ) := fun y hy ↦ by
    by_contra hy'
    exact hcon y hy' hy
  have hb : Bornology.IsBounded S := by
    refine (Metric.isBounded_ball (x := (0 : ℝ)) (r := 1)).subset ?_ |>.closure
    rintro _ ⟨x, hx, rfl⟩
    have := hA hx
    rw [Metric.mem_ball] at this ⊢
    rw [← Rat.cast_zero, Rat.dist_cast]
    exact this
  have hS : IsCompact S := Metric.isCompact_of_isClosed_isBounded isClosed_closure hb
  have hM : IsCompact (((↑) : ℚ → ℝ) ⁻¹' S) :=
    (Rat.isUniformEmbedding_coe_real.isInducing.isCompact_preimage_iff hSr).2 hS
  refine h (isThin_of_subset_compact hM (Set.to_countable _) fun K hK ↦ (h𝒢 K hK).trans ?_)
  intro x hx
  exact subset_closure ⟨x, hx, rfl⟩

/-- The irrational radii used for the neighbourhoods of the rationals. -/
noncomputable def rad (j : ℕ) : ℝ := √2 / ((j + 1 : ℕ) : ℝ)

/-- The radii `rad j` are irrational. -/
theorem irrational_rad (j : ℕ) : Irrational (rad j) :=
  irrational_sqrt_two.div_natCast (Nat.succ_ne_zero j)

/-- The radii `rad j` are positive. -/
theorem rad_pos (j : ℕ) : 0 < rad j := by
  unfold rad
  positivity

/-- The radii `rad j` tend to `0`. -/
theorem tendsto_rad : Tendsto rad atTop (𝓝 0) :=
  (tendsto_add_atTop_iff_nat 1).2 (tendsto_const_div_atTop_nhds_zero_nat √2)

/-- The balls `ballQ q (rad j)` shrink to the point `q`. -/
theorem iInter_ballQ_rad_subset (q : ℚ) : ⋂ j, ballQ q (rad j) ⊆ {q} := by
  intro x hx
  have hle : |(x : ℝ) - q| ≤ 0 :=
    ge_of_tendsto' tendsto_rad fun j ↦ (mem_iInter.1 hx j : |(x : ℝ) - q| < rad j).le
  have : (x : ℝ) - q = 0 := abs_nonpos_iff.1 hle
  have : (x : ℝ) = q := by linarith
  exact_mod_cast this

/-- One step of the construction. -/
theorem exists_step (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ))
    (D : Set ℚ) (hD : IsClopen D) (hthick : ¬ IsThin ((· \ D) '' 𝒦))
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) (q : ℚ) :
    ∃ B V : Set ℚ, ∃ 𝒦' : Set (Set ℚ), 𝒦' ⊆ 𝒦 ∧ IsClopen B ∧ Disjoint B D ∧
      (∃ K ∈ 𝒦, (B ∩ K).Nonempty) ∧ (∀ K ∈ 𝒦', Disjoint (φ K) B) ∧ IsClopen V ∧ q ∈ V ∧
      ¬ IsThin ((· \ (D ∪ V)) '' 𝒦') := by
  set A := ⋃ K ∈ 𝒦, K \ D with hAdef
  have hA : A ⊆ Metric.ball 0 1 := iUnion₂_subset fun K hK ↦ sdiff_subset.trans (hbdd K hK)
  obtain ⟨y, hy, hycl⟩ := exists_irrational_mem_closure hA hthick (by
    rintro _ ⟨K, hK, rfl⟩
    exact subset_iUnion₂ (s := fun K _ ↦ K \ D) K hK)
  set r : ℕ → ℚ := fun j ↦ 1 / (j + 1) with hr
  set C : ℕ → Set ℚ := fun j ↦ ballQ y (r j) with hC
  have hCcl : ∀ j, IsClopen (C j) := fun j ↦ isClopen_ballQ fun x ↦
    abs_sub_ne_of_irrational hy (r j) x
  have hmiss : ∀ K, ∃ j, Disjoint (φ K) (C j) := by
    intro K
    have hSc : IsClosed (((↑) : ℚ → ℝ) '' φ K) :=
      ((hφ K).image Rat.continuous_coe_real).isClosed
    have hyS : y ∉ ((↑) : ℚ → ℝ) '' φ K := by
      rintro ⟨x, -, hx⟩
      exact hy ⟨x, hx⟩
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hSc.isOpen_compl y hyS
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hδ
    refine ⟨j, disjoint_left.2 fun x hxφ hxC ↦ hball ?_ ⟨x, hxφ, rfl⟩⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have : |(x : ℝ) - y| < ((r j : ℚ) : ℝ) := hxC
    refine this.trans ?_
    simp only [hr]
    push_cast
    exact hj
  have hcover : (· \ D) '' 𝒦 ⊆ ⋃ j, (· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)} := by
    rintro _ ⟨K, hK, rfl⟩
    obtain ⟨j, hj⟩ := hmiss K
    exact mem_iUnion.2 ⟨j, K, ⟨hK, hj⟩, rfl⟩
  obtain ⟨j₀, hj₀⟩ : ∃ j, ¬ IsThin ((· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)}) := by
    by_contra! hall
    exact hthick ((isThin_iUnion hall).mono hcover)
  set 𝒦' := {K ∈ 𝒦 | Disjoint (φ K) (C j₀)} with h𝒦'
  obtain ⟨j, hj⟩ : ∃ j, ¬ IsThin ((· \ ballQ q (rad j)) '' ((· \ D) '' 𝒦')) := by
    by_contra! hall
    exact hj₀ (isThin_of_forall_diff
      (fun j ↦ (isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x).isClosed)
      (iInter_ballQ_rad_subset q) hall)
  refine ⟨C j₀ \ D, ballQ q (rad j), 𝒦', fun K hK ↦ hK.1, (hCcl j₀).diff ?_, ?_, ?_,
    fun K hK ↦ hK.2.mono_right sdiff_subset,
    isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x, ?_, ?_⟩
  · exact hD
  · exact disjoint_sdiff_left
  · obtain ⟨a, ha, hya⟩ := Metric.mem_closure_iff.1 hycl ((r j₀ : ℚ) : ℝ) (by
      simp only [hr]; positivity)
    obtain ⟨x, hxA, rfl⟩ := ha
    obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 hxA
    refine ⟨K, hK, x, ⟨?_, hxK.2⟩, hxK.1⟩
    change |(x : ℝ) - y| < ((r j₀ : ℚ) : ℝ)
    rw [abs_sub_comm]
    exact hya
  · change |((q : ℚ) : ℝ) - q| < rad j
    simpa using rad_pos j
  · rw [image_image] at hj
    simpa only [sdiff_sdiff] using hj


/-- For every family `𝒦` of subsets of the unit ball of `ℚ` that is not thin, every assignment
`F` of a compact subset `F W ⊆ W` to each `W`, and every compact-valued `φ`, some clopen set `W`
meets a member `K ∈ 𝒦` while `F W` misses `φ K`. -/
theorem not_hitting (F : Set ℚ → Set ℚ) (hF : ∀ W, IsCompact (F W) ∧ F W ⊆ W)
    (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ)) (h𝒦 : ¬ IsThin 𝒦)
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) :
    ∃ K ∈ 𝒦, ∃ W, IsClopen W ∧ (W ∩ K).Nonempty ∧ Disjoint (F W) (φ K) := by
  by_contra! hGR
  obtain ⟨q, hq⟩ : ∃ q : ℕ → ℚ, Function.Surjective q := exists_surjective_nat ℚ
  let Good : Set (Set ℚ) × Set ℚ → Prop := fun s ↦
    s.1 ⊆ 𝒦 ∧ IsClopen s.2 ∧ ¬ IsThin ((· \ s.2) '' s.1)
  have hstep : ∀ (n : ℕ) (s : {s // Good s}), ∃ t : {s // Good s} × Set ℚ × Set ℚ,
      t.1.val.1 ⊆ s.val.1 ∧ t.1.val.2 = s.val.2 ∪ t.2.2 ∧ IsClopen t.2.1 ∧
      Disjoint t.2.1 s.val.2 ∧ (∃ K ∈ s.val.1, (t.2.1 ∩ K).Nonempty) ∧
      (∀ K ∈ t.1.val.1, Disjoint (φ K) t.2.1) ∧ IsOpen t.2.2 ∧ q n ∈ t.2.2 := by
    rintro n ⟨⟨𝒦₁, D⟩, h𝒦₁, hD, hthick⟩
    obtain ⟨B, V, 𝒦', hsub, hB, hBD, hmeet, hdisj, hV, hqV, hthick'⟩ :=
      exists_step φ hφ 𝒦₁ D hD hthick (fun K hK ↦ hbdd K (h𝒦₁ hK)) (q n)
    exact ⟨(⟨(𝒦', D ∪ V), hsub.trans h𝒦₁, hD.union hV, hthick'⟩, B, V), hsub, rfl, hB, hBD,
      hmeet, hdisj, hV.isOpen, hqV⟩
  choose next hnext using hstep
  have h0 : Good (𝒦, ∅) := ⟨subset_rfl, isClopen_empty, by simpa using h𝒦⟩
  let seq : ℕ → {s // Good s} := fun n ↦ Nat.rec ⟨(𝒦, ∅), h0⟩ (fun n s ↦ (next n s).1) n
  have hseq : ∀ n, seq (n + 1) = (next n (seq n)).1 := fun n ↦ rfl
  set B : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.1 with hBdef
  set V : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.2 with hVdef
  have hKanti : Antitone fun n ↦ (seq n).val.1 := antitone_nat_of_succ_le fun n ↦ by
    rw [hseq]
    exact (hnext n (seq n)).1
  have hDmono : Monotone fun n ↦ (seq n).val.2 := monotone_nat_of_le_succ fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_left
  have hVD : ∀ n, V n ⊆ (seq (n + 1)).val.2 := fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_right
  have hBopen : ∀ n, IsClopen (B n) := fun n ↦ (hnext n (seq n)).2.2.1
  set W := ⋃ n, B n with hWdef
  have hWopen : IsOpen W := isOpen_iUnion fun n ↦ (hBopen n).isOpen
  have hWclosed : IsClosed W := by
    refine LocallyFinite.isClosed_iUnion ?_ fun n ↦ (hBopen n).isClosed
    intro x
    obtain ⟨i, rfl⟩ := hq x
    obtain ⟨-, -, -, -, -, -, hVo, hqV⟩ := hnext i (seq i)
    refine ⟨V i, hVo.mem_nhds hqV, (finite_le_nat i).subset fun m hm ↦ ?_⟩
    by_contra hmi
    obtain ⟨z, hzB, hzV⟩ := hm
    have hdisj := (hnext m (seq m)).2.2.2.1
    exact disjoint_left.1 hdisj hzB
      (hDmono (Nat.succ_le_of_lt (not_le.1 hmi)) (hVD i hzV))
  obtain ⟨t, ht⟩ := (hF W).1.elim_finite_subcover B (fun n ↦ (hBopen n).isOpen) (hF W).2
  set N := t.sup id
  obtain ⟨K, hK, hKB⟩ := (hnext (N + 1) (seq (N + 1))).2.2.2.2.1
  have hK𝒦 : K ∈ 𝒦 := (seq (N + 1)).property.1 hK
  refine hGR K hK𝒦 W ⟨hWclosed, hWopen⟩ ?_ ?_
  · obtain ⟨z, hzB, hzK⟩ := hKB
    exact ⟨z, mem_iUnion.2 ⟨N + 1, hzB⟩, hzK⟩
  · rw [disjoint_left]
    intro z hzF hzφ
    obtain ⟨m, hmt, hzm⟩ := mem_iUnion₂.1 (ht hzF)
    have hmN : m ≤ N := Finset.le_sup (f := id) hmt
    have hKm : K ∈ (seq (m + 1)).val.1 := hKanti (by omega : m + 1 ≤ N + 1) hK
    rw [hseq] at hKm
    exact disjoint_left.1 ((hnext m (seq m)).2.2.2.2.2.1 K hKm) hzφ hzm

end TopologyByExample.OpenProblems.Solutions.TbeOp1443
