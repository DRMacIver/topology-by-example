/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.LindelofCones.Tower
import TopologyByExample.Theorems.LeafBundle030

/-!
# Towers of closed sets from a small nonmeagre set

We assume that for each measure and each countable set of coordinates there are `ℵ₁` sequences of
clopen sets such that every closed set `F` is contained, for infinitely many `j`, in the `j`-th
member of one of the sequences with an error less than `r j` (`ClosedLists`). This holds if there is
a nonmeagre set of reals of size `ℵ₁`.

Then there is a tower `K` of closed sets with the following property (`ListTower`). For each closed
set `F` which depends on the coordinates below some `b`, every nonempty relatively open subset of
`K a ∩ F` has positive measure, for all but countably many `a`.

A nonmeagre family actually gives a single sequence which approximates every member of a
given countable family infinitely often. Keeping the lower bounds on the measures of the
intersections lets us apply this simultaneous approximation to finite selections.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter Cardinal
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

open CardinalCharacteristics

/-! ### Lists -/

/-- Every closed set which depends on the coordinates in `s` is contained, for some `ξ` and
infinitely many `j`, in the clopen set `C ξ j` with an error less than `r j`. -/
structure CapturesClosed (μ : Measure Pt) (s : Set OmegaOne) (r : ℕ → ℝ≥0∞)
    (C : OmegaOne → ℕ → Set Pt) : Prop where
  clop : ∀ ξ j, C ξ j ∈ Clop s
  capture : ∀ F, IsClosed F → Det s F → ∃ ξ, ∃ᶠ j in atTop, F ⊆ C ξ j ∧ μ (C ξ j \ F) < r j

/-- For each probability measure and each countable set of coordinates there are `ℵ₁` sequences of
clopen sets which capture all closed sets with prescribed errors. -/
def ClosedLists : Prop :=
  ∀ r : ℕ → ℝ≥0∞, (∀ j, 0 < r j) → ∀ (μ : Measure Pt) (s : Set OmegaOne),
    IsProbabilityMeasure μ → s.Countable → ∃ C, CapturesClosed μ s r C

/-- One list index works simultaneously for countably many closed sets. -/
structure CapturesMany (μ : Measure Pt) (s : Set OmegaOne) (r : ℕ → ℝ≥0∞)
    (C : OmegaOne → ℕ → Set Pt) : Prop where
  clop : ∀ ξ j, C ξ j ∈ Clop s
  capture : ∀ F : ℕ → Set Pt, (∀ n, IsClosed (F n)) → (∀ n, Det s (F n)) →
    ∃ ξ, ∀ n, ∃ᶠ j in atTop, F n ⊆ C ξ j ∧ μ (C ξ j \ F n) < r j

theorem CapturesMany.single {μ s r C} (h : CapturesMany μ s r C) :
    CapturesClosed μ s r C := by
  refine ⟨h.clop, fun F hF hd ↦ ?_⟩
  obtain ⟨ξ, hξ⟩ := h.capture (fun _ ↦ F) (fun _ ↦ hF) (fun _ ↦ hd)
  exact ⟨ξ, hξ 0⟩

/-- A nonmeagre family meets countably many requirements of infinite agreement at once. -/
theorem capturesMany_of_nonmeagre (h : meagreUniformityNumber = ℵ₁) (r : ℕ → ℝ≥0∞)
    (hr : ∀ j, 0 < r j) (μ : Measure Pt) (s : Set OmegaOne) [IsProbabilityMeasure μ]
    (hs : s.Countable) : ∃ C, CapturesMany μ s r C := by
  have hne : {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨S, hS, hSc⟩ : ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = meagreUniformityNumber :=
    csInf_mem hne
  obtain ⟨g⟩ : Nonempty (OmegaOne ≃ S) := Cardinal.eq.mp (by simp [OmegaOne, hSc, h])
  obtain ⟨c, hc⟩ := (countable_clop hs).exists_eq_range ⟨∅, empty_mem_clop⟩
  refine ⟨fun ξ j ↦ c ((g ξ).val j), fun ξ j ↦ hc.symm.subset (mem_range_self _),
    fun F hF hFd ↦ ?_⟩
  have approx (n j : ℕ) : ∃ i, F n ⊆ c i ∧ μ (c i \ F n) < r j := by
    obtain ⟨L, hLm, hL, hLF⟩ := exists_exhaustion hs (hF n).isOpen_compl (hFd n).compl
    have hm := measurableSet_of_isOpen hs (hF n).isOpen_compl (hFd n).compl
    have ht : Tendsto (fun k ↦ μ ((F n)ᶜ \ L k)) atTop (𝓝 0) := by
      have := tendsto_measure_iInter_atTop (μ := μ) (s := fun k ↦ (F n)ᶜ \ L k)
        (fun k ↦ (hm.diff (measurableSet_of_mem_clop (hL k))).nullMeasurableSet)
        (fun i j hij ↦ sdiff_subset_sdiff_right (hLm hij)) ⟨0, measure_ne_top _ _⟩
      rwa [← sdiff_iUnion, hLF, Set.sdiff_self, measure_empty] at this
    obtain ⟨k, hk⟩ := (ht.eventually_lt_const (hr j)).exists
    obtain ⟨i, hi⟩ := hc.subset (Clop.compl (hL k))
    refine ⟨i, ?_⟩
    rw [hi]
    refine ⟨subset_compl_comm.mp ((subset_iUnion L _).trans hLF.subset), ?_⟩
    rw [Set.sdiff_eq, inter_comm, ← Set.sdiff_eq]
    exact hk
  choose x hx using approx
  obtain ⟨f, hf, hfx⟩ : ∃ f ∈ S, ∀ n, ∃ᶠ j in atTop, f j = x n j := by
    by_contra! hn
    apply hS
    refine (isMeagre_iUnion (fun n ↦ RearrangementNumber.isMeagre_eventually_ne (x n))).mono ?_
    intro f hf
    obtain ⟨n, hn⟩ := hn f hf
    exact mem_iUnion.2 ⟨n, hn⟩
  refine ⟨g.symm ⟨f, hf⟩, fun n ↦ (hfx n).mono fun j hj ↦ ?_⟩
  simpa only [Equiv.apply_symm_apply, hj] using hx n j

/-- A nonmeagre family of size aleph one supplies lists for single closed sets. -/
theorem closedLists_of_nonmeagre (h : meagreUniformityNumber = ℵ₁) : ClosedLists := by
  intro r hr μ s hμ hs
  obtain ⟨C, hC⟩ := capturesMany_of_nonmeagre h r hr μ s hs
  exact ⟨C, hC.single⟩

/-! ### Regular closed sets -/

/-- Countably many sequences of clopen sets are given, and bounds `r j` with a finite sum. Then
there is a closed set `L` of positive measure such that, for each of the sequences and almost all
`j`, the `j`-th set is disjoint from `L` or meets it in a set of measure at least `r j`. -/
theorem exists_regular (μ : Measure Pt) [IsProbabilityMeasure μ] {s : Set OmegaOne}
    {ι : Type*} [Countable ι] (A : ι → ℕ → Set Pt) (hA : ∀ i j, A i j ∈ Clop s)
    {r : ℕ → ℝ≥0∞} (hr : ∑' j, r j ≠ ∞) :
    ∃ L : Set Pt, IsClosed L ∧ Det s L ∧ μ L ≠ 0 ∧
      ∀ i, ∀ᶠ j in atTop, (A i j ∩ L).Nonempty → r j ≤ μ (A i j ∩ L) := by
  classical
  obtain ⟨ε, hε, hε1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ι
  choose n hn using fun i ↦
    ((ENNReal.tendsto_sum_nat_add r hr).eventually_lt_const (hε i)).exists
  -- An enumeration in which every pair occurs infinitely often.
  obtain ⟨e, he⟩ : ∃ e : ℕ → Option (ι × ℕ), ∀ q m, ∃ k ≥ m, e k = some q := by
    have := Encodable.ofCountable (ι × ℕ)
    exact ⟨fun k ↦ Encodable.decode k.unpair.1, fun q m ↦
      ⟨Nat.pair (Encodable.encode q) m, Nat.right_le_pair _ _, by simp⟩⟩
  -- Remove, one after the other, the sets which meet the remaining set in a small set.
  let Used (k : ℕ) (Q : Set Pt) (q : ι × ℕ) : Prop :=
    e k = some q ∧ n q.1 ≤ q.2 ∧ μ (A q.1 q.2 ∩ Q) < r q.2
  let P : ℕ → Set Pt := fun k ↦
    Nat.rec univ (fun k Q ↦ Q \ {x | ∃ q, Used k Q q ∧ x ∈ A q.1 q.2}) k
  have hP (k : ℕ) : P (k + 1) = P k \ {x | ∃ q, Used k (P k) q ∧ x ∈ A q.1 q.2} := rfl
  have hPc (k : ℕ) : P k ∈ Clop s := by
    induction k with
    | zero =>
      have h := Clop.compl (s := s) empty_mem_clop
      rwa [compl_empty] at h
    | succ k ih =>
      rw [hP]
      refine Clop.diff ih ?_
      by_cases h : ∃ q, Used k (P k) q
      · obtain ⟨q, hq⟩ := h
        convert hA q.1 q.2 using 1
        ext x
        refine ⟨fun ⟨q', hq', hx⟩ ↦ ?_, fun hx ↦ ⟨q, hq, hx⟩⟩
        obtain rfl := Option.some.inj (hq.1.symm.trans hq'.1)
        exact hx
      · convert empty_mem_clop (s := s) using 1
        exact eq_empty_of_forall_notMem fun x ⟨q, hq, _⟩ ↦ h ⟨q, hq⟩
  have hanti : Antitone P := antitone_nat_of_succ_le fun k ↦ (hP k).trans_subset sdiff_subset
  refine ⟨⋂ k, P k, isClosed_iInter fun k ↦ (isClopen_of_mem_clop (hPc k)).isClosed,
    fun x y hxy hx ↦ mem_iInter.2 fun k ↦ Clop.det (hPc k) hxy (mem_iInter.1 hx k), fun h0 ↦ ?_,
    fun i ↦ eventually_atTop.2 ⟨n i, fun j hj hne ↦ ?_⟩⟩
  · -- The set removed has measure less than `1`.
    let D (i : ι) (m : ℕ) : Set Pt :=
      if h : ∃ k, Used k (P k) (i, m + n i) then A i (m + n i) ∩ P (Nat.find h) else ∅
    have hD (i : ι) (m : ℕ) : μ (D i m) ≤ r (m + n i) := by
      by_cases h : ∃ k, Used k (P k) (i, m + n i)
      · simp only [D, dite_eq_left h]
        exact (Nat.find_spec h).2.2.le
      · simp only [D, dite_eq_right h, measure_empty, zero_le]
    have hsub : (⋂ k, P k)ᶜ ⊆ ⋃ i, ⋃ m, D i m := by
      intro x hx
      obtain ⟨k, hxk, hx1⟩ : ∃ k, x ∈ P k ∧ x ∉ P (k + 1) := by
        by_contra! hn
        refine hx (mem_iInter.2 fun k ↦ ?_)
        induction k with
        | zero => exact mem_univ x
        | succ k ih => exact hn k ih
      rw [hP] at hx1
      obtain ⟨⟨i, j⟩, hq, hxA⟩ : ∃ q, Used k (P k) q ∧ x ∈ A q.1 q.2 :=
        by_contra fun h ↦ hx1 ⟨hxk, h⟩
      obtain ⟨m, rfl⟩ : ∃ m, j = m + n i := Nat.exists_eq_add_of_le' hq.2.1
      refine mem_iUnion₂.2 ⟨i, m, ?_⟩
      have h : ∃ k, Used k (P k) (i, m + n i) := ⟨k, hq⟩
      simp only [D, dite_eq_left h]
      exact ⟨hxA, hanti (Nat.find_min' h hq) hxk⟩
    have h1 : μ (⋂ k, P k)ᶜ < 1 := by
      refine (measure_mono hsub).trans_lt ((measure_iUnion_le _).trans_lt ?_)
      refine (tsum_le_tsum fun i ↦ ?_).trans_lt hε1
      exact ((measure_iUnion_le _).trans (tsum_le_tsum (hD i))).trans (hn i).le
    refine h1.not_ge ?_
    have hu := measure_union_le (μ := μ) (⋂ k, P k) (⋂ k, P k)ᶜ
    rwa [union_compl_self, measure_univ, h0, zero_add] at hu
  · -- A set which meets the limit was never removed.
    have hle (m : ℕ) : r j ≤ μ (A i j ∩ P m) := by
      obtain ⟨k, hk, hek⟩ := he (i, j) m
      refine le_trans ?_ (measure_mono (inter_subset_inter_right _ (hanti hk)))
      by_contra! hlt
      obtain ⟨x, hxA, hx⟩ := hne
      have := mem_iInter.1 hx (k + 1)
      rw [hP] at this
      exact this.2 ⟨(i, j), ⟨hek, hj, hlt⟩, hxA⟩
    rw [inter_iInter]
    refine ge_of_tendsto' (tendsto_measure_iInter_atTop (fun k ↦ ((measurableSet_of_mem_clop
      (hA i j)).inter (measurableSet_of_mem_clop (hPc k))).nullMeasurableSet)
        (fun k l h ↦ inter_subset_inter_right _ (hanti h)) ⟨0, measure_ne_top _ _⟩) hle

/-! ### The tower -/

variable {K : OmegaOne → Set Pt}

/-- A sequence of closed sets for the construction of cones. For each closed set `F` which depends
on the coordinates below some `b`, the nonempty relatively open subsets of `K a ∩ F` have positive
measure for all but countably many `a`. -/
structure ListTower (K : OmegaOne → Set Pt) : Prop where
  closed : ∀ a, IsClosed (K a)
  det : ∀ a, Det (Iio a) (K a)
  ne_zero : ∀ a, mass K (K a) ≠ 0
  pos : ∀ b F, IsClosed F → Det (Iio b) F → ∃ a', ∀ a ≥ a', ∀ c ∈ Clop (Iio a),
    (c ∩ K a ∩ F).Nonempty → mass K (c ∩ K a ∩ F) ≠ 0

/-- The closed sets of such a sequence are measurable. -/
theorem ListTower.measurableSet (h : ListTower K) (a : OmegaOne) : MeasurableSet (K a) :=
  measurableSet_of_isClosed (OmegaOne.countable_Iio a) (h.closed a) (h.det a)

/-- Keep the quantitative lower bound for each list in the tower construction. -/
theorem exists_listTower_with_bounds {r : ℕ → ℝ≥0∞} (hr : ∑' j, r j ≠ ∞)
    (C : Measure Pt → OmegaOne → OmegaOne → ℕ → Set Pt)
    (hC : ∀ μ b, IsProbabilityMeasure μ → CapturesClosed μ (Iio b) r (C μ b)) :
    ∃ K, ListTower K ∧ ∀ b ξ a, b ≤ a → ξ ≤ a → ∀ᶠ j in atTop,
      (C (mass (trunc b K)) b ξ j ∩ K a).Nonempty →
        r j ≤ mass K (C (mass (trunc b K)) b ξ j ∩ K a) := by
  classical
  let P (a : OmegaOne) (K : OmegaOne → Set Pt) (L : Set Pt) : Prop :=
    IsClosed L ∧ Det (Iio a) L ∧ mass (trunc a K) L ≠ 0 ∧
      ∀ b ≤ a, ∀ ξ ≤ a, ∀ c ∈ Clop (Iio a), ∀ᶠ j in atTop,
        (c ∩ C (mass (trunc b K)) b ξ j ∩ L).Nonempty →
          r j ≤ mass (trunc a K) (c ∩ C (mass (trunc b K)) b ξ j ∩ L)
  have hcap (b : OmegaOne) (K : OmegaOne → Set Pt) :
      CapturesClosed (mass (trunc b K)) (Iio b) r (C (mass (trunc b K)) b) := hC _ _ inferInstance
  obtain ⟨K, hK⟩ : ∃ K, ∀ a, P a K (K a) := by
    refine exists_rec P (fun a K K' L hKK h ↦ ?_) fun a K hK ↦ ?_
    · obtain ⟨h1, h2, h3, h4⟩ := h
      rw [trunc_congr hKK] at h3 h4
      refine ⟨h1, h2, h3, fun b hb ξ hξ c hc ↦ ?_⟩
      rw [← trunc_congr fun c hc ↦ hKK c (hc.trans_le hb)]
      exact h4 b hb ξ hξ c hc
    · have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
      have : Countable (Clop (Iio a)) := (countable_clop (OmegaOne.countable_Iio a)).to_subtype
      obtain ⟨L, h1, h2, h3, h4⟩ := exists_regular (mass (trunc a K)) (s := Iio a)
        (ι := Iic a × Iic a × Clop (Iio a))
        (fun i j ↦ i.2.2.val ∩ C (mass (trunc i.1 K)) i.1 i.2.1 j)
        (fun i j ↦ Clop.inter i.2.2.property
          (Clop.mono (Iio_subset_Iio i.1.property) ((hcap i.1 K).clop _ _)))
        hr
      exact ⟨L, h1, h2, h3, fun b hb ξ hξ c hc ↦ h4 (⟨b, hb⟩, ⟨ξ, hξ⟩, ⟨c, hc⟩)⟩
  have hmK (a : OmegaOne) : MeasurableSet (K a) :=
    measurableSet_of_isClosed (OmegaOne.countable_Iio a) (hK a).1 (hK a).2.1
  have hm (a b : OmegaOne) : MeasurableSet (trunc a K b) := by
    by_cases hb : b < a
    · rw [trunc_of_lt hb]
      exact hmK b
    · simp only [trunc, ite_eq_right hb, MeasurableSet.univ]
  have he (a : OmegaOne) {A : Set Pt} (hA : MeasurableSet A) (hd : Det (Iio a) A) :
      mass (trunc a K) A = mass K A := mass_congr (hm a) hmK (fun b hb ↦ trunc_of_lt hb K) hA hd
  refine ⟨K, ⟨fun a ↦ (hK a).1, fun a ↦ (hK a).2.1, fun a ↦ ?_, fun b F hF hFd ↦ ?_⟩, ?_⟩
  · rw [← he a (hmK a) (hK a).2.1]
    exact (hK a).2.2.1
  · obtain ⟨ξ, hξ⟩ := (hcap b K).capture F hF hFd
    refine ⟨max b ξ, fun a ha c hc hne h0 ↦ ?_⟩
    have hba : b ≤ a := (le_max_left _ _).trans ha
    obtain ⟨j, ⟨hFC, hjr⟩, hj⟩ :=
      (hξ.and_eventually ((hK a).2.2.2 b hba ξ ((le_max_right _ _).trans ha) c hc)).exists
    set E := C (mass (trunc b K)) b ξ j
    have hE : E ∈ Clop (Iio b) := (hcap b K).clop ξ j
    have hcE : c ∩ E ∈ Clop (Iio a) := Clop.inter hc (Clop.mono (Iio_subset_Iio hba) hE)
    obtain ⟨x, hx⟩ := hne
    have h1 := hj ⟨x, ⟨hx.1.1, hFC hx.2⟩, hx.1.2⟩
    rw [he a ((measurableSet_of_mem_clop hcE).inter (hmK a)) ((Clop.det hcE).inter (hK a).2.1)]
      at h1
    rw [he b ((measurableSet_of_mem_clop hE).diff (measurableSet_of_isClosed
      (OmegaOne.countable_Iio b) hF hFd)) ((Clop.det hE).diff hFd)] at hjr
    refine (h1.trans ?_).not_gt hjr
    have hsub : c ∩ E ∩ K a ⊆ (c ∩ K a ∩ F) ∪ (E \ F) := fun x hx ↦ by
      by_cases hxF : x ∈ F
      · exact .inl ⟨⟨hx.1.1, hx.2⟩, hxF⟩
      · exact .inr ⟨hx.1.2, hxF⟩
    refine (measure_mono hsub).trans ((measure_union_le _ _).trans ?_)
    rw [h0, zero_add]
  · intro b ξ a hb hξ
    have hu : Set.univ ∈ Clop (Iio a) := by simpa using Clop.compl (empty_mem_clop (s := Iio a))
    filter_upwards [(hK a).2.2.2 b hb ξ hξ Set.univ hu] with j hj
    rw [univ_inter] at hj
    have hc := Clop.mono (Iio_subset_Iio hb) ((hcap b K).clop ξ j)
    rwa [he a ((measurableSet_of_mem_clop hc).inter (hmK a))
      ((Clop.det hc).inter (hK a).2.1)] at hj

/-- If closed sets are captured by `ℵ₁` sequences of clopen sets, then there is a tower. -/
theorem ClosedLists.exists_listTower (h : ClosedLists) : ∃ K, ListTower K := by
  classical
  obtain ⟨r, hr, hr1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  have hC (μ : Measure Pt) (b : OmegaOne) :
      ∃ C, IsProbabilityMeasure μ → CapturesClosed μ (Iio b) r C := by
    by_cases hμ : IsProbabilityMeasure μ
    · obtain ⟨C, hC⟩ := h r hr μ (Iio b) hμ (OmegaOne.countable_Iio b)
      exact ⟨C, fun _ ↦ hC⟩
    · exact ⟨fun _ _ ↦ ∅, fun h ↦ (hμ h).elim⟩
  choose C hC using hC
  obtain ⟨K, hK, -⟩ := exists_listTower_with_bounds (hr1.trans ENNReal.one_lt_top).ne C hC
  exact ⟨K, hK⟩

end TopologyByExample.ConeSpaces
