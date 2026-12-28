/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionDense
public import TopologyByExample.OpenProblems.Resolved.RetractionSigma

/-!
# Retractions of the one-point compactification of a discrete space of size `ω₁`

Let `D` be a discrete space whose points are indexed injectively by the countable ordinals. The
maps of the one-point compactification of `D` which keep the points with index below `ξ` and send
all other points to infinity form a system of retractions. The compactification and its function
space have compatible structures of Lindelöf `Σ`-spaces and countably many invariant compact sets
with a dense union.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order OnePoint

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

/-- The points with index below `ξ` are kept, and all other points are sent to infinity. -/
noncomputable def cut (e : D → OmegaOne) (ξ : OmegaOne) : OnePoint D → OnePoint D :=
  OnePoint.rec ∞ fun i ↦ if e i < ξ then (i : OnePoint D) else ∞

omit [TopologicalSpace D] [DiscreteTopology D] in
private theorem cut_infty (e : D → OmegaOne) (ξ) : cut e ξ ∞ = ∞ := rfl

omit [TopologicalSpace D] [DiscreteTopology D] in
private theorem cut_coe (e : D → OmegaOne) (ξ) (i : D) :
    cut e ξ i = if e i < ξ then (i : OnePoint D) else ∞ := rfl

private theorem tendsto_coe : Tendsto (fun i : D ↦ (i : OnePoint D)) cofinite (𝓝 ∞) :=
  (OnePoint.continuous_iff_from_discrete id).mp continuous_id

/-- The maps form a system. -/
theorem isSystem_cut {e : D → OmegaOne} (he : Injective e) : IsSystem (cut e) where
  continuous ξ := (OnePoint.continuous_iff_from_discrete _).mpr
    (tendsto_coe.if' tendsto_const_nhds)
  comp ξ η t := by
    cases t using OnePoint.rec with
    | infty => rfl
    | coe i =>
      by_cases h : e i < η
      · by_cases h' : e i < ξ <;> simp [cut_coe, h, h']
      · simp [cut_coe, cut_infty, h]
  tendsto l hl t := by
    cases t using OnePoint.rec with
    | infty => exact tendsto_const_nhds
    | coe i =>
      refine tendsto_const_nhds.congr' ?_
      by_cases h : e i < l
      · filter_upwards [Ioo_mem_nhdsLT h] with ξ hξ
        rw [cut_coe, cut_coe, ite_eq_left h, ite_eq_left hξ.1]
      · filter_upwards [self_mem_nhdsWithin] with ξ hξ
        rw [cut_coe, cut_coe, ite_eq_right h, ite_eq_right fun h' ↦ h (h'.trans hξ)]
  network ξ := by
    have h1 : (range (cut e ξ)).Countable := by
      refine ((((OmegaOne.countable_Iio ξ).preimage he).image
        (fun i : D ↦ (i : OnePoint D))).insert ∞).mono ?_
      rintro _ ⟨t, rfl⟩
      cases t using OnePoint.rec with
      | infty => exact mem_insert _ _
      | coe i =>
        by_cases h : e i < ξ
        · exact mem_insert_of_mem _ ⟨i, h, by rw [cut_coe, ite_eq_left h]⟩
        · exact mem_insert_iff.mpr (.inl (by rw [cut_coe, ite_eq_right h]))
    have := h1.to_subtype
    exact ⟨range fun x ↦ {x}, countable_range _, fun U _ x hx ↦
      ⟨{x}, mem_range_self x, mem_singleton x, singleton_subset_iff.mpr hx⟩⟩

omit [TopologicalSpace D] [DiscreteTopology D] in
/-- Each point is fixed by some map. -/
theorem exists_cut_eq (e : D → OmegaOne) (t : OnePoint D) : ∃ ξ, cut e ξ t = t := by
  cases t using OnePoint.rec with
  | infty => exact ⟨⊥, rfl⟩
  | coe i =>
    obtain ⟨ξ, hξ⟩ := exists_gt (e i)
    exact ⟨ξ, by rw [cut_coe, ite_eq_left hξ]⟩

/-- A compact space has a compatible structure. -/
theorem nonempty_sigma_of_compactSpace {T : Type} [TopologicalSpace T] [CompactSpace T]
    (r : OmegaOne → T → T) : Nonempty (Sigma r) :=
  nonempty_sigma (Homeomorph.prodPUnit T).symm.isClosedEmbedding continuous_id surjective_id
    fun ξ q ↦ ⟨r ξ q, rfl, rfl⟩

/-- A compact space is an invariant compact set. -/
theorem isDenseFamily_univ {T : Type} [TopologicalSpace T] [CompactSpace T]
    (r : OmegaOne → T → T) : IsDenseFamily r fun _ : ℕ ↦ univ where
  isCompact _ := isCompact_univ
  invariant _ _ := mapsTo_univ _ _
  dense := by
    rw [iUnion_const]
    exact dense_univ

/-- The function space has countably many invariant compact sets with a dense union. -/
theorem exists_isDenseFamily_cut {e : D → OmegaOne} (he : Injective e) :
    ∃ K : ℕ → Set (CpSpace (OnePoint D)),
      IsDenseFamily (dual _ (isSystem_cut he).continuous) K := by
  classical
  let χ (a b : OnePoint D) : ℝ := if a = b ∧ a ≠ ∞ then 1 else 0
  have hsymm (a b) : χ a b = χ b a := by
    by_cases h : a = b
    · rw [h]
    · simp [χ, h, Ne.symm h]
  have hχ (a) : Continuous (χ a) := by
    refine (OnePoint.continuous_iff_from_discrete _).mpr (tendsto_const_nhds.congr' ?_)
    have h1 : χ a ∞ = 0 := ite_eq_right fun h ↦ h.2 h.1
    rw [h1]
    cases a using OnePoint.rec with
    | infty => exact .of_forall fun i ↦ (ite_eq_right fun h ↦ h.2 rfl).symm
    | coe j =>
      filter_upwards [(finite_singleton j).compl_mem_cofinite] with i hi
      exact (ite_eq_right fun h ↦ hi (OnePoint.coe_injective h.1).symm).symm
  let c (a : OnePoint D) : CpSpace (OnePoint D) := ⟨χ a, hχ a⟩
  have hc : Continuous c := continuous_of_eval fun b ↦ by
    simpa only [c, hsymm _ b] using hχ b
  have hcut (ξ) (a b : OnePoint D) : χ a (cut e ξ b) = χ (cut e ξ a) b := by
    have h1 (i : D) (h : ¬ e i < ξ) (b : OnePoint D) : χ i (cut e ξ b) = 0 := by
      refine ite_eq_right fun h' ↦ ?_
      cases b using OnePoint.rec with
      | infty => exact h'.2 h'.1
      | coe j =>
        rw [cut_coe] at h'
        split_ifs at h' with hj
        · exact h (OnePoint.coe_injective h'.1 ▸ hj)
        · exact h'.2 h'.1
    have h2 (b) : χ ∞ b = 0 := ite_eq_right fun h ↦ h.2 rfl
    cases a using OnePoint.rec with
    | infty => rw [cut_infty, h2, h2]
    | coe i =>
      by_cases hi : e i < ξ
      · rw [cut_coe, ite_eq_left hi]
        cases b using OnePoint.rec with
        | infty => rfl
        | coe j =>
          rw [cut_coe]
          split_ifs with hj
          · rfl
          · rw [hsymm, h2, hsymm]
            refine (ite_eq_right fun h ↦ hj ?_).symm
            exact OnePoint.coe_injective h.1 ▸ hi
      · rw [h1 i hi, cut_coe, ite_eq_right hi, h2]
  refine exists_isDenseFamily _ (J := Unit) (Q := fun _ ↦ range c) (fun _ ↦ isCompact_range hc)
    (fun _ ξ ↦ ?_) fun t t' ht ↦ ?_
  · rintro _ ⟨a, rfl⟩
    exact ⟨cut e ξ a, Subtype.ext (funext fun b ↦ (hcut ξ a b).symm)⟩
  · by_cases h : t = ∞
    · have h' : t' ≠ ∞ := fun h' ↦ ht (h.trans h'.symm)
      refine ⟨(), _, mem_range_self t', ?_⟩
      change χ t' t ≠ χ t' t'
      simp [χ, h', ht.symm]
    · refine ⟨(), _, mem_range_self t, ?_⟩
      change χ t t ≠ χ t t'
      simp [χ, h, ht]

/-- The function space has a compatible structure. The compact space is a power of `[-1, 1]`, and a
point of the second countable space consists of a factor and a bound for the numbers of coordinates
which differ from the value at infinity by more than `1 / (n + 1)`. -/
theorem nonempty_sigma_cut {e : D → OmegaOne} (he : Injective e) :
    Nonempty (Sigma (dual _ (isSystem_cut he).continuous)) := by
  let A : Type := OnePoint D → Icc (-1 : ℝ) 1
  let F : Set (A × (ℕ × (ℕ → ℕ))) := {q | ∀ (n : ℕ) (s : Finset D),
    (∀ i ∈ s, 1 / ((n : ℝ) + 1) < |(q.1 i : ℝ) - q.1 ∞|) → s.card ≤ q.2.2 n}
  have hev (t : OnePoint D) : Continuous fun q : A × (ℕ × (ℕ → ℕ)) ↦ (q.1 t : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply t).comp continuous_fst)
  have hF : IsClosed F := by
    simp only [F, ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_iInter fun s ↦ ?_
    have ho : IsOpen {q : A × (ℕ × (ℕ → ℕ)) |
        ∀ i ∈ s, 1 / ((n : ℝ) + 1) < |(q.1 i : ℝ) - q.1 ∞|} := by
      simp only [ofPred_forall]
      exact isOpen_biInter_finset fun i _ ↦
        isOpen_lt continuous_const ((hev (i : OnePoint D)).sub (hev ∞)).abs
    exact isClosed_imp ho (isClosed_le continuous_const
      ((continuous_apply n).comp (continuous_snd.comp continuous_snd)))
  have hfin (q : F) : Continuous fun t ↦ (q.val.1 t : ℝ) := by
    refine (OnePoint.continuous_iff_from_discrete _).mpr (Metric.tendsto_nhds.mpr fun ε hε ↦ ?_)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have h1 : {i : D | 1 / ((n : ℝ) + 1) < |(q.val.1 i : ℝ) - q.val.1 ∞|}.Finite := by
      by_contra h
      obtain ⟨s, hs, hsc⟩ := Set.Infinite.exists_subset_card_eq h (q.val.2.2 n + 1)
      have h2 := q.property n s fun i hi ↦ hs hi
      lia
    filter_upwards [h1.compl_mem_cofinite] with i hi
    exact (not_lt.mp hi).trans_lt hn
  let p (q : F) : CpSpace (OnePoint D) :=
    ⟨fun t ↦ (q.val.2.1 : ℝ) * q.val.1 t, continuous_const.mul (hfin q)⟩
  have hp : Continuous p := continuous_of_eval fun t ↦
    ((continuous_of_discreteTopology (f := fun n : ℕ ↦ (n : ℝ))).comp
      (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).mul
        ((hev t).comp continuous_subtypeVal)
  refine nonempty_sigma hF.isClosedEmbedding_subtypeVal hp (fun f ↦ ?_) fun ξ q ↦ ?_
  · obtain ⟨B, hB⟩ := (isCompact_range f.property).isBounded.exists_norm_le
    obtain ⟨N, hN⟩ := exists_nat_ge (max B 1)
    have hN1 : (1 : ℝ) ≤ N := (le_max_right _ _).trans hN
    have hN0 : (0 : ℝ) < N := zero_lt_one.trans_le hN1
    have ha (t) : f.val t / N ∈ Icc (-1 : ℝ) 1 := by
      refine abs_le.mp ?_
      rw [abs_div, abs_of_pos hN0, div_le_one hN0]
      exact (hB _ (mem_range_self t)).trans ((le_max_left _ _).trans hN)
    have hfc : Continuous fun t ↦ f.val t / N := f.property.div_const _
    have hfn (n : ℕ) : {i : D | 1 / ((n : ℝ) + 1) < |f.val i / N - f.val ∞ / N|}.Finite := by
      have h1 := Metric.tendsto_nhds.mp ((OnePoint.continuous_iff_from_discrete _).mp hfc) _
        (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
      refine (mem_cofinite.mp h1).subset fun i hi hi' ↦ ?_
      exact (show 1 / ((n : ℝ) + 1) < |f.val i / N - f.val ∞ / N| from hi).not_gt hi'
    refine ⟨⟨(fun t ↦ ⟨f.val t / N, ha t⟩, N, fun n ↦ (hfn n).toFinset.card), fun n s hs ↦ ?_⟩, ?_⟩
    · exact Finset.card_le_card fun i hi ↦ (hfn n).mem_toFinset.mpr (hs i hi)
    · exact Subtype.ext (funext fun t ↦ mul_div_cancel₀ _ hN0.ne')
  · refine ⟨⟨(fun t ↦ q.val.1 (cut e ξ t), q.val.2), fun n s hs ↦ ?_⟩, rfl, rfl⟩
    refine q.property n s fun i hi ↦ ?_
    have h1 := hs i hi
    simp only [cut_infty, cut_coe] at h1
    split_ifs at h1 with h
    · exact h1
    · rw [sub_self, abs_zero] at h1
      exact absurd h1 (not_lt.mpr (by positivity))

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
