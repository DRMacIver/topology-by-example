/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.MarikDowker
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.MeasureTheory.Constructions.BorelSpace.Metrizable
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# A Mařík Dowker space

There is a Dowker space of size `𝔠` in which every finite Baire measure extends to a closed-regular
finite Borel measure.

The space is a normal topology on `𝔠 × ω` that is defined by recursion. For every set `B` of
columns the set `B × ω` is a Baire set. The columns can be coloured with `ω₁ × ω` in such a way that
the points in the columns of one colour form a relatively discrete set. By Ulam's theorem on `ω₁` a
finite Baire measure `μ` is concentrated on the columns of countably many colours, and by regularity
it is concentrated on the union `D` of countably many closed discrete sets. All subsets of these
sets are Baire sets because the space is normal. Hence `μ (Q ∩ D)` is defined for every set `Q`, and
this is the extension.

This settles TBE-OP-2129, a question of P. J. Szeptycki. The first Dowker space of size `𝔠` in ZFC
is due to Z. Balogh.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology MeasureTheory
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.MarikSpace

open Opit2Ch18To37

/-! ### Measures -/

/-- Ulam's theorem: a finite measure on all subsets of `ω₁` is concentrated on a countable set. -/
private theorem ulam (m : @Measure OmegaOne ⊤) (hm : @IsFiniteMeasure OmegaOne ⊤ m) :
    ∃ N : Set OmegaOne, N.Countable ∧ m Nᶜ = 0 := by
  let _ : MeasurableSpace OmegaOne := ⊤
  by_contra! h
  choose e he using fun b : OmegaOne => countable_iff_exists_injOn.mp (OmegaOne.countable_Iio b)
  let A (n : ℕ) (a : OmegaOne) : Set OmegaOne := {b | a < b ∧ e b a = n}
  have h1 (n : ℕ) : {a | 0 < m (A n a)}.Countable := by
    refine Measure.countable_meas_pos_of_disjoint_iUnion (fun a => trivial) fun a a' hne => ?_
    refine disjoint_left.mpr fun b hb hb' => hne ?_
    exact he b hb.1 hb'.1 (hb.2.trans hb'.2.symm)
  refine not_countable_univ ((countable_iUnion h1).mono fun a _ => ?_)
  by_contra ha
  simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_lt, nonpos_iff_eq_zero] at ha
  refine h (Iic a) (OmegaOne.countable_Iic a) (measure_mono_null ?_ (measure_iUnion_null ha))
  intro b hb
  exact mem_iUnion.mpr ⟨e b a, not_le.mp hb, rfl⟩

section Measure

variable {X : Type} [MeasurableSpace X] {μ : Set X → ℝ}

private theorem exists_measure (hμ : IsFiniteMeasureOn {A | MeasurableSet A} μ) :
    ∃ m : Measure X, IsFiniteMeasure m ∧ ∀ A, MeasurableSet A → m A = ENNReal.ofReal (μ A) := by
  obtain ⟨h0, hpos, hadd, hlim⟩ := hμ
  have hsum (f : ℕ → Set X) (hf : ∀ i, MeasurableSet (f i))
      (hd : Pairwise (Function.onFun Disjoint f)) :
      HasSum (fun i => μ (f i)) (μ (⋃ i, f i)) := by
    rw [hasSum_iff_tendsto_nat_of_nonneg fun i => hpos _ (hf i)]
    let T (n : ℕ) : Set X := ⋃ i, ⋃ (_ : n ≤ i), f i
    have hT (n : ℕ) : MeasurableSet (T n) :=
      MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun _ => hf i
    have h1 (n : ℕ) : μ (T n) = μ (f n) + μ (T (n + 1)) := by
      rw [← hadd _ (hf n) _ (hT _)]
      · congr 1
        ext x
        simp only [T, mem_iUnion, mem_union]
        constructor
        · rintro ⟨i, hi, hx⟩
          rcases hi.eq_or_lt with rfl | hi
          · exact .inl hx
          · exact .inr ⟨i, hi, hx⟩
        · rintro (hx | ⟨i, hi, hx⟩)
          · exact ⟨n, le_rfl, hx⟩
          · exact ⟨i, by lia, hx⟩
      · simp only [T, disjoint_iUnion_right]
        exact fun i hi => hd (by lia)
    have h2 (n : ℕ) : ∑ i ∈ Finset.range n, μ (f i) = μ (⋃ i, f i) - μ (T n) := by
      induction n with
      | zero => simp [T]
      | succ n ih => rw [Finset.sum_range_succ, ih, h1 n]; ring
    have h3 : Tendsto (fun n => μ (T n)) atTop (𝓝 0) := by
      refine hlim T hT (fun a b hab => ?_) ?_
      · exact iUnion_mono fun i => iUnion_mono' fun hi => ⟨hab.trans hi, subset_rfl⟩
      · refine eq_empty_of_forall_notMem fun x hx => ?_
        rw [mem_iInter] at hx
        obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (hx 0)
        obtain ⟨i', hi1, hi2⟩ := mem_iUnion₂.mp (hx (i + 1))
        exact disjoint_left.mp (hd (show i ≠ i' by lia)) hi hi2
    simp only [h2]
    simpa using h3.const_sub (μ (⋃ i, f i))
  let m : Measure X := Measure.ofMeasurable (fun A _ => ENNReal.ofReal (μ A)) (by simp [h0])
    fun f hf hd => by
      rw [← (hsum f hf hd).tsum_eq]
      exact ENNReal.ofReal_tsum_of_nonneg (fun i => hpos _ (hf i)) (hsum f hf hd).summable
  have hm (A : Set X) (hA : MeasurableSet A) : m A = ENNReal.ofReal (μ A) :=
    Measure.ofMeasurable_apply A hA
  exact ⟨m, ⟨by rw [hm _ .univ]; exact ENNReal.ofReal_lt_top⟩, hm⟩

variable [TopologicalSpace X]

/-- A measure which is concentrated on countably many closed sets all of whose subsets are closed
and measurable has a closed-regular extension. -/
private theorem exists_regular (hμ : IsFiniteMeasureOn {A | MeasurableSet A} μ) {W : ℕ → Set X}
    (hW : ∀ n, ∀ S ⊆ W n, IsClosed S ∧ MeasurableSet S) (hμW : μ (⋃ n, W n)ᶜ = 0) :
    ∃ ν : Set X → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra X) ν ∧
      (∀ A, MeasurableSet A → ν A = μ A) ∧
      ∀ A ∈ BorelSigmaAlgebra X, ∀ ε : ℝ, 0 < ε →
        ∃ F : Set X, IsClosed F ∧ F ⊆ A ∧ ν A - ν F < ε := by
  obtain ⟨h0, hpos, hadd, hlim⟩ := hμ
  have hD (Q : Set X) : MeasurableSet (Q ∩ ⋃ n, W n) := by
    rw [inter_iUnion]
    exact MeasurableSet.iUnion fun n => (hW n _ inter_subset_right).2
  refine ⟨fun Q => μ (Q ∩ ⋃ n, W n), ⟨by simp [h0], fun A _ => hpos _ (hD A), fun A _ B _ h => ?_,
    fun A _ hA hA' => ?_⟩, fun A hA => ?_, fun A _ ε hε => ?_⟩
  · dsimp only
    rw [union_inter_distrib_right]
    exact hadd _ (hD A) _ (hD B) (h.mono inter_subset_left inter_subset_left)
  · refine hlim _ (fun n => hD _) (fun a b hab => inter_subset_inter_left _ (hA hab)) ?_
    rw [← iInter_inter, hA', empty_inter]
  · have hu : MeasurableSet (⋃ n, W n) := by simpa using hD univ
    have h1 := hadd _ (hD A) _ (hA.diff hu) (disjoint_left.mpr fun x hx hx' => hx'.2 hx.2)
    rw [inter_union_sdiff] at h1
    have h2 := hadd _ (hA.diff hu) _ (hu.compl.diff hA)
      (disjoint_left.mpr fun x hx hx' => hx'.2 hx.1)
    have h3 : A \ (⋃ n, W n) ∪ (⋃ n, W n)ᶜ \ A = (⋃ n, W n)ᶜ := by
      ext x
      simp only [mem_union, Set.mem_sdiff, mem_compl_iff]
      tauto
    rw [h3, hμW] at h2
    have h4 := hpos _ (hA.diff hu)
    have h5 := hpos _ (hu.compl.diff hA)
    dsimp only
    linarith
  · let F (n : ℕ) : Set X := A ∩ ⋃ i ∈ Finset.range n, W i
    have hF (n : ℕ) : IsClosed (F n) := by
      simp only [F, inter_iUnion]
      exact isClosed_biUnion_finset fun i _ => (hW i _ inter_subset_right).1
    have hFD (n : ℕ) : F n ⊆ ⋃ n, W n := fun x hx => by
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx.2
      exact mem_iUnion.mpr ⟨i, hi⟩
    have hFm (n : ℕ) : MeasurableSet (F n) := by
      rw [← inter_eq_left.mpr (hFD n)]
      exact hD _
    have h1 : Tendsto (fun n => μ ((A ∩ ⋃ n, W n) \ F n)) atTop (𝓝 0) := by
      refine hlim _ (fun n => (hD A).diff (hFm n)) (fun a b hab => ?_) ?_
      · refine sdiff_subset_sdiff_right (inter_subset_inter_right _ ?_)
        exact biUnion_subset_biUnion_left fun i hi =>
          Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le hab)
      · refine eq_empty_of_forall_notMem fun x hx => ?_
        rw [mem_iInter] at hx
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hx 0).1.2
        exact (hx (i + 1)).2 ⟨(hx 0).1.1, mem_biUnion (Finset.mem_range.mpr i.lt_succ_self) hi⟩
    obtain ⟨n, hn⟩ := (h1.eventually (gt_mem_nhds hε)).exists
    refine ⟨F n, hF n, inter_subset_left, ?_⟩
    have h2 := hadd _ (hFm n) _ ((hD A).diff (hFm n)) disjoint_sdiff_right
    rw [union_sdiff_cancel (subset_inter inter_subset_left (hFD n))] at h2
    dsimp only
    rw [inter_eq_left.mpr (hFD n), h2]
    linarith

end Measure

/-! ### The space -/

section Space

variable {J : Type} [LinearOrder J] [WellFoundedLT J] {F : Frame J}

/-- The `σ`-algebra of the Baire sets. -/
private abbrev baire (F : Frame J) : MeasurableSpace (Space F) where
  MeasurableSet' A := A ∈ BaireSigmaAlgebra (Space F)
  measurableSet_empty := by
    intro 𝒮 h1 _ _
    refine h1 ∅ ⟨⟨fun _ => 1, continuous_const⟩, ?_⟩
    ext x
    simp
  measurableSet_compl A hA 𝒮 h1 h2 h3 := h2 A (hA 𝒮 h1 h2 h3)
  measurableSet_iUnion A hA 𝒮 h1 h2 h3 := h3 A fun n => hA n 𝒮 h1 h2 h3

attribute [local instance] baire

private theorem measurableSet_of_isClopen {A : Set (Space F)} (hA : IsClopen A) :
    MeasurableSet A := by
  classical
  intro 𝒮 h1 _ _
  refine h1 A ⟨⟨Aᶜ.indicator 1, ?_⟩, ?_⟩
  · exact hA.compl.continuous_indicator continuous_one
  · ext x
    by_cases hx : x ∈ A <;> simp [hx]

private theorem measurable_bits (j : J) : Measurable fun (x : Space F) i => bit F j x.1 i := by
  refine measurable_pi_iff.mpr fun i => measurable_to_countable' fun b => ?_
  exact measurableSet_of_isClopen ((isClopen_discrete {b}).preimage (continuous_bit j i))

omit [WellFoundedLT J] in
private theorem column_eq (j : J) : {x : Space F | x.1 ∈ F.toSet j} =
    (fun (x : Space F) i => bit F j x.1 i) ⁻¹' {s | ∃ n, ∀ i, n ≤ i → s i = true} := by
  classical
  ext x
  simp only [mem_ofPred_eq, mem_preimage]
  constructor
  · intro h
    refine ⟨(F.val x.1 j).2.length, fun i hi => ?_⟩
    simp [bit, List.getD, List.getElem?_eq_none hi, h]
  · rintro ⟨n, hn⟩
    have h := hn (max n (F.val x.1 j).2.length) (le_max_left _ _)
    simpa [bit, List.getD, List.getElem?_eq_none (le_max_right n (F.val x.1 j).2.length)] using h

private theorem measurableSet_eventually :
    MeasurableSet {s : ℕ → Bool | ∃ n, ∀ i, n ≤ i → s i = true} := by
  have h : {s : ℕ → Bool | ∃ n, ∀ i, n ≤ i → s i = true} =
      ⋃ n, ⋂ i, ⋂ (_ : n ≤ i), (fun s : ℕ → Bool => s i) ⁻¹' {true} := by
    ext s
    simp
  rw [h]
  exact MeasurableSet.iUnion fun n => MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    measurable_pi_apply i (MeasurableSet.singleton true)

/-- The union of any set of columns is a Baire set. -/
private theorem measurableSet_columns (B : Set Pt) : MeasurableSet {x : Space F | x.1 ∈ B} := by
  obtain ⟨j, rfl⟩ := F.surj B
  rw [column_eq]
  exact measurable_bits j measurableSet_eventually

/-- The union of a set of columns is approximated by closed Baire sets. -/
private theorem exists_closed (m : Measure (Space F)) [IsFiniteMeasure m] (B : Set Pt)
    {ε : ℝ≥0∞} (hε : ε ≠ 0) : ∃ Z : Set (Space F), IsClosed Z ∧ MeasurableSet Z ∧
      Z ⊆ {x | x.1 ∈ B} ∧ m ({x | x.1 ∈ B} \ Z) < ε := by
  obtain ⟨j, rfl⟩ := F.surj B
  rw [column_eq]
  have h1 := measurable_bits (F := F) j
  have h2 : Continuous fun (x : Space F) i => bit F j x.1 i :=
    continuous_pi fun i => continuous_bit j i
  obtain ⟨C, hC1, hC2, hC3⟩ := measurableSet_eventually.exists_isClosed_sdiff_lt
    (measure_ne_top (m.map fun (x : Space F) i => bit F j x.1 i) _) hε
  rw [Measure.map_apply h1 (measurableSet_eventually.diff hC2.measurableSet)] at hC3
  exact ⟨_, hC2.preimage h2, h1 hC2.measurableSet, preimage_mono hC1, hC3⟩

/-- A subset of a closed Baire set in a relatively discrete union of columns is closed. -/
private theorem isClosed_of_subset {c : Pt → OmegaOne} {n : Pt → ℕ}
    (hc : ∀ a, ∀ b ∈ {β : Pt | ∃ j, F.toSet j = {β} ∧ (F.val a j).2 ≠ []}, b ≠ a →
      c b = c a → n b ≠ n a) {o : OmegaOne} {k : ℕ} {Z S : Set (Space F)} (hZ : IsClosed Z)
    (hZB : ∀ x ∈ Z, c x.1 = o ∧ n x.1 = k) (hS : S ⊆ Z) : IsClosed S := by
  classical
  refine isClosed_iff.mpr fun y hy => ?_
  by_cases hyZ : y ∈ Z
  · obtain ⟨j, hj⟩ := F.surj {y.1}
    refine ⟨{j}, (F.val y.1 j).2.length + 1, (Finset.range y.2).image fun i => (y.1, i), ?_⟩
    refine disjoint_left.mpr ?_
    rintro x (rfl | ⟨h1, h2, h3⟩) hx
    · exact hy hx
    · have h4 : y.1 ≠ x.1 := by
        intro h
        refine h2 (Finset.mem_image.mpr ⟨x.2, Finset.mem_range.mpr h1, ?_⟩)
        rw [h]
      have h5 := (h3 j (Finset.mem_singleton_self j)).2 _ (Nat.lt_succ_self _)
      have h6 : bit F j y.1 (F.val y.1 j).2.length = true := by
        simp [bit, List.getD, hj]
      rw [h6] at h5
      have h7 : (F.val x.1 j).2 ≠ [] := by
        intro h
        simp [bit, h, hj, h4.symm] at h5
      exact hc x.1 y.1 ⟨j, hj, h7⟩ h4 ((hZB y hyZ).1.trans (hZB x (hS hx)).1.symm)
        ((hZB y hyZ).2.trans (hZB x (hS hx)).2.symm)
  · obtain ⟨𝒢, l, E, h⟩ := isClosed_iff.mp hZ y hyZ
    exact ⟨𝒢, l, E, h.mono_right hS⟩

/-- A subset of a closed Baire set all of whose subsets are closed is a Baire set. -/
private theorem measurableSet_of_subset {Z S : Set (Space F)} (hZ : MeasurableSet Z)
    (h : ∀ S ⊆ Z, IsClosed S) (hS : S ⊆ Z) : MeasurableSet S := by
  obtain ⟨j, h1, h2⟩ := exists_sep (h S hS) (h (Z \ S) sdiff_subset) disjoint_sdiff_right
  have h3 : S = Z ∩ sep F j ⁻¹' {false} := by
    ext x
    refine ⟨fun hx => ⟨hS hx, h1 x hx⟩, fun hx => ?_⟩
    by_contra hxS
    have h4 : sep F j x = false := hx.2
    rw [h2 x ⟨hx.1, hxS⟩] at h4
    cases h4
  rw [h3]
  exact hZ.inter (measurableSet_of_isClopen ((isClopen_discrete _).preimage (continuous_sep j)))

private theorem exists_extension {μ : Set (Space F) → ℝ}
    (hμ : IsFiniteMeasureOn (BaireSigmaAlgebra (Space F)) μ) :
    ∃ ν : Set (Space F) → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra (Space F)) ν ∧
      (∀ A ∈ BaireSigmaAlgebra (Space F), ν A = μ A) ∧
      ∀ A ∈ BorelSigmaAlgebra (Space F), ∀ ε : ℝ, 0 < ε →
        ∃ C : Set (Space F), IsClosed C ∧ C ⊆ A ∧ ν A - ν C < ε := by
  obtain ⟨m, _, hm⟩ := exists_measure (X := Space F) hμ
  obtain ⟨c, n, hc⟩ := exists_colouring F.countable_val
  let _ : MeasurableSpace OmegaOne := ⊤
  have hcm : Measurable fun x : Space F => c x.1 := by
    intro N _
    exact measurableSet_columns (c ⁻¹' N)
  obtain ⟨N, hN, hmN⟩ := ulam (m.map fun x : Space F => c x.1) inferInstance
  rw [Measure.map_apply hcm trivial] at hmN
  obtain ⟨e, he⟩ := (hN.insert ⊥).exists_eq_range (insert_nonempty _ _)
  have h1 (p : (ℕ × ℕ) × ℕ) := exists_closed m {α | c α = e p.1.1 ∧ n α = p.1.2}
    (ε := ((p.2 : ℝ≥0∞) + 1)⁻¹) (by simp)
  choose Z hZ1 hZ2 hZ3 hZ4 using h1
  have h2 (p : (ℕ × ℕ) × ℕ) : ∀ S ⊆ Z p, IsClosed S :=
    fun S hS => isClosed_of_subset hc (hZ1 p) (hZ3 p) hS
  let f := (Denumerable.eqv ((ℕ × ℕ) × ℕ)).symm
  refine exists_regular (X := Space F) hμ (W := fun t => Z (f t)) (fun t S hS => ⟨h2 _ S hS,
    measurableSet_of_subset (hZ2 _) (h2 _) hS⟩) ?_
  have h3 : ⋃ t, Z (f t) = ⋃ p, Z p := f.surjective.iUnion_comp Z
  rw [h3]
  have h4 : m (⋃ p, Z p)ᶜ = 0 := by
    have h5 (q : ℕ × ℕ) : m ({x | x.1 ∈ {α | c α = e q.1 ∧ n α = q.2}} \ ⋃ k, Z (q, k)) = 0 := by
      by_contra h
      obtain ⟨k, hk⟩ := ENNReal.exists_inv_nat_lt h
      refine absurd (hZ4 (q, k)) (not_lt.mpr ?_)
      refine le_trans ?_ (measure_mono (sdiff_subset_sdiff_right
        (subset_iUnion (fun k => Z (q, k)) k)))
      refine le_trans ?_ hk.le
      exact ENNReal.inv_le_inv.mpr le_self_add
    refine measure_mono_null (fun x hx => ?_)
      (measure_union_null hmN (measure_iUnion_null h5))
    by_cases hxN : c x.1 ∈ N
    · right
      have h6 : c x.1 ∈ range e := he ▸ mem_insert_of_mem _ hxN
      obtain ⟨i, hi⟩ := h6
      refine mem_iUnion.mpr ⟨(i, n x.1), ⟨hi.symm, rfl⟩, fun h => hx ?_⟩
      obtain ⟨k, hk⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨_, hk⟩
    · exact .inl hxN
  have h5 : MeasurableSet (⋃ p, Z p)ᶜ := (MeasurableSet.iUnion hZ2).compl
  rw [hm _ h5, ENNReal.ofReal_eq_zero] at h4
  exact le_antisymm h4 (hμ.2.1 _ h5)

end Space

/-- There is a Dowker space in which every finite Baire measure extends to a closed-regular finite
Borel measure. -/
theorem op2129 : SzeptyckiMarikDowkerSpaceZfc := by
  obtain ⟨J, _, _, ⟨F⟩⟩ := exists_frame
  exact ⟨Space F, inferInstance, ⟨inferInstance, inferInstance, not_countablyParacompactSpace⟩,
    fun μ hμ => exists_extension hμ⟩

end TopologyByExample.OpenProblems.Resolved.MarikSpace
