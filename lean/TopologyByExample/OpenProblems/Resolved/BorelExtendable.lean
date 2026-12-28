/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.RudinPart02
import TopologyByExample.OpenProblems.Resolved.ClopenExtension
import TopologyByExample.OpenProblems.Resolved.RudinClopen

/-!
# Baire measures that extend to Borel measures but not to regular ones

The space is Rudin's Dowker space `R`. Its Baire sets are its clopen sets. Let `T` be the dense
subspace of the points all of whose coordinates have cofinality `ω₁`. For closed subsets of `T`,
countable intersections commute with the closure in the realcompactification of `R`, and this
realcompactification is paracompact. So a finite Baire measure on `R` gives a Borel measure on
`T`, whose image in `R` is a Borel measure that extends the given one.

The realcompactification contains the point with coordinates `ω_{n+1}`, which is not in `R`. Let
`μ A = 1` for a clopen set `A` with this point in its closure and `μ A = 0` for the other clopen
sets. A closed-regular Borel extension of `μ` would take the value `1` on each member of Rudin's
decreasing sequence of closed sets with empty intersection. This settles TBE-OP-2980, a question
of P. J. Szeptycki.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology MeasureTheory
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.BorelExtendable

open Opit2Ch18To37 RudinDowker RudinFusion

private abbrev R : Type := RudinDowker.Space

/-! ### Baire and Borel sets -/

private theorem isClopen_iUnion {A : ℕ → Set R} (h : ∀ n, IsClopen (A n)) :
    IsClopen (⋃ n, A n) := by
  refine ⟨?_, isOpen_iUnion fun n => (h n).isOpen⟩
  rw [← isOpen_compl_iff, compl_iUnion]
  exact PSpace.isOpen_iInter _ fun n => (h n).compl.isOpen

private theorem isClopen_of_isZeroSet {Z : Set R} (hZ : IsZeroSet Z) : IsClopen Z := by
  obtain ⟨f, rfl⟩ := hZ
  exact ⟨isClosed_singleton.preimage f.continuous, PSpace.isOpen_fiber f.continuous 0⟩

private theorem isClopen_of_mem {A : Set R} (hA : A ∈ BaireSigmaAlgebra R) : IsClopen A :=
  hA {A | IsClopen A} (fun _ hZ => isClopen_of_isZeroSet hZ) (fun _ h => h.compl)
    fun _ h => isClopen_iUnion h

private theorem mem_of_isClopen {A : Set R} (hA : IsClopen A) : A ∈ BaireSigmaAlgebra R := by
  classical
  intro 𝒮 h1 _ _
  refine h1 A ⟨⟨Aᶜ.indicator 1, ?_⟩, ?_⟩
  · exact hA.compl.continuous_indicator continuous_one
  · ext x
    by_cases hx : x ∈ A <;> simp [hx]

private theorem mem_borel {A : Set R} : A ∈ BorelSigmaAlgebra R ↔ MeasurableSet[borel R] A := by
  constructor
  · intro h
    refine h {A | MeasurableSet[borel R] A} (fun F hF => ?_) (fun A hA => ?_) fun A hA => ?_
    · rw [borel_eq_generateFrom_isClosed]
      exact MeasurableSpace.measurableSet_generateFrom hF
    · exact @MeasurableSet.compl _ _ (borel R) hA
    · exact @MeasurableSet.iUnion _ _ (borel R) _ _ hA
  · intro h 𝒮 h1 h2 h3
    let M : MeasurableSpace R :=
      { MeasurableSet' := fun A => A ∈ 𝒮
        measurableSet_empty := h1 _ isClosed_empty
        measurableSet_compl := h2
        measurableSet_iUnion := h3 }
    rw [borel_eq_generateFrom_isClosed] at h
    exact (MeasurableSpace.generateFrom_le (m := M) fun F hF => h1 F hF) A h

/-! ### Extension of Baire measures -/

private theorem ofReal_iUnion_le {μ : Set R → ℝ} (hμ : IsFiniteMeasureOn (BaireSigmaAlgebra R) μ)
    {A : ℕ → Set R} (hA : ∀ n, IsClopen (A n)) :
    ENNReal.ofReal (μ (⋃ n, A n)) ≤ ∑' n, ENNReal.ofReal (μ (A n)) := by
  obtain ⟨h0, hpos, hadd, hlim⟩ := hμ
  let U (n : ℕ) : Set R := ⋃ k ∈ Finset.range n, A k
  have hU (n : ℕ) : IsClopen (U n) := (Finset.range n).finite_toSet.isClopen_biUnion
    fun k _ => hA k
  have hmono {C E : Set R} (hC : IsClopen C) (hE : IsClopen E) (h : C ⊆ E) : μ C ≤ μ E := by
    have h1 := hadd C (mem_of_isClopen hC) (E \ C) (mem_of_isClopen (hE.diff hC))
      disjoint_sdiff_right
    rw [union_sdiff_cancel h] at h1
    linarith [hpos _ (mem_of_isClopen (hE.diff hC))]
  have hsub {C E : Set R} (hC : IsClopen C) (hE : IsClopen E) : μ (C ∪ E) ≤ μ C + μ E := by
    have h1 := hadd C (mem_of_isClopen hC) (E \ C) (mem_of_isClopen (hE.diff hC))
      disjoint_sdiff_right
    rw [union_sdiff_self] at h1
    linarith [hmono (hE.diff hC) hE sdiff_subset]
  have hsum (n : ℕ) : μ (U n) ≤ ∑ k ∈ Finset.range n, μ (A k) := by
    induction n with
    | zero => simp [U, h0]
    | succ n ih =>
      have h1 : U (n + 1) = U n ∪ A n := by
        simp only [U, Finset.range_add_one, Finset.set_biUnion_insert]
        exact union_comm _ _
      rw [h1, Finset.sum_range_succ]
      linarith [hsub (hU n) (hA n)]
  have hV := isClopen_iUnion hA
  have hrest : Tendsto (fun n => μ ((⋃ n, A n) \ U n)) atTop (𝓝 0) := by
    refine hlim _ (fun n => mem_of_isClopen (hV.diff (hU n))) (fun m n hmn => ?_) ?_
    · refine sdiff_subset_sdiff_right (biUnion_subset_biUnion_left fun k hk => ?_)
      exact Finset.mem_range.mpr ((Finset.mem_range.mp hk).trans_le hmn)
    · refine eq_empty_of_forall_notMem fun x hx => ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp (mem_iInter.mp hx 0).1
      exact (mem_iInter.mp hx (n + 1)).2 (mem_biUnion (Finset.self_mem_range_succ n) hn)
  have hle (n : ℕ) : ENNReal.ofReal (μ (⋃ n, A n)) ≤
      ∑' n, ENNReal.ofReal (μ (A n)) + ENNReal.ofReal (μ ((⋃ n, A n) \ U n)) := by
    have h1 : U n ⊆ ⋃ n, A n := iUnion₂_subset fun k _ => subset_iUnion A k
    have h2 := hsub (hU n) (hV.diff (hU n))
    rw [union_sdiff_cancel h1] at h2
    calc _ ≤ ENNReal.ofReal (∑ k ∈ Finset.range n, μ (A k) + μ ((⋃ n, A n) \ U n)) :=
          ENNReal.ofReal_le_ofReal (h2.trans (by gcongr; exact hsum n))
      _ ≤ ENNReal.ofReal (∑ k ∈ Finset.range n, μ (A k)) + _ := ENNReal.ofReal_add_le
      _ ≤ _ := by
        gcongr
        rw [ENNReal.ofReal_sum_of_nonneg fun k _ => hpos _ (mem_of_isClopen (hA k))]
        exact sum_le_tsum _
  have h3 := (ENNReal.tendsto_ofReal hrest).const_add (∑' n, ENNReal.ofReal (μ (A n)))
  rw [ENNReal.ofReal_zero, add_zero] at h3
  exact ge_of_tendsto' h3 hle

private theorem exists_extension {μ : Set R → ℝ}
    (hμ : IsFiniteMeasureOn (BaireSigmaAlgebra R) μ) :
    ∃ ν : Set R → ℝ, IsFiniteMeasureOn (BorelSigmaAlgebra R) ν ∧
      ∀ A ∈ BaireSigmaAlgebra R, ν A = μ A := by
  have hpos {A : Set R} (hA : IsClopen A) : 0 ≤ μ A := hμ.2.1 A (mem_of_isClopen hA)
  have hadd {A B : Set R} (hA : IsClopen A) (hB : IsClopen B) (h : Disjoint A B) :
      μ (A ∪ B) = μ A + μ B := hμ.2.2.1 A (mem_of_isClopen hA) B (mem_of_isClopen hB) h
  let m : OuterMeasure R := inducedOuterMeasure (P := IsClopen)
    (fun A _ => ENNReal.ofReal (μ A)) isClopen_empty (by simp [hμ.1])
  have hm {A : Set R} (hA : IsClopen A) : m A = ENNReal.ofReal (μ A) := by
    refine inducedOuterMeasure_eq' (P := IsClopen) (fun _ h => isClopen_iUnion h)
      (fun _ h => ofReal_iUnion_le hμ h) (fun A B hA hB h => ?_) hA
    have h1 := hadd hA (hB.diff hA) disjoint_sdiff_right
    rw [union_sdiff_cancel h] at h1
    exact ENNReal.ofReal_le_ofReal (by linarith [hpos (hB.diff hA)])
  obtain ⟨ν, hν⟩ := ClopenExtension.exists_borel_measure m continuous_toRudin denseRange_toRudin
    (fun C E hC hE h => by
      rw [hm (hC.union hE), hm hC, hm hE, hadd hC hE h, ENNReal.ofReal_add (hpos hC) (hpos hE)])
    fun C hC G hG hCG => exists_clopen_cover hC G hG hCG
  let : MeasurableSpace R := borel R
  have hfin : IsFiniteMeasure ν := ⟨by
    rw [hν _ isClopen_univ, hm isClopen_univ]
    exact ENNReal.ofReal_lt_top⟩
  refine ⟨fun A => (ν A).toReal, ⟨by simp, fun _ _ => ENNReal.toReal_nonneg, ?_, ?_⟩, ?_⟩
  · intro A hA B hB h
    change (ν (A ∪ B)).toReal = _
    rw [measure_union h (mem_borel.mp hB), ENNReal.toReal_add (measure_ne_top _ _)
      (measure_ne_top _ _)]
  · intro A hA hmono hempty
    have h1 := tendsto_measure_iInter_atTop (μ := ν)
      (fun n => (mem_borel.mp (hA n)).nullMeasurableSet) hmono ⟨0, measure_ne_top _ _⟩
    rw [hempty, measure_empty] at h1
    exact (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h1
  · intro A hA
    have hA := isClopen_of_mem hA
    change (ν A).toReal = _
    rw [hν A hA, hm hA, ENNReal.toReal_ofReal (hpos hA)]

/-! ### A measure without a regular extension -/

open RudinRealcompactification in
/-- The point with all coordinates maximal is in the closure of the set. -/
private def Large (A : Set R) : Prop := topPoint ∈ closure (inclusion '' A)

open RudinRealcompactification in
private theorem Large.exists_open {A : Set R} (hA : IsClopen A) (h : Large A) :
    ∃ U, IsOpen U ∧ topPoint ∈ U ∧ inclusion ⁻¹' U ⊆ A := by
  obtain ⟨U, hU, hp, h1 | h1⟩ := exists_trace_subset hA topPoint
  · exact ⟨U, hU, hp, h1⟩
  · obtain ⟨_, hx, x, hxA, rfl⟩ := mem_closure_iff.mp h U hU hp
    exact absurd hxA (h1 hx)

open RudinRealcompactification in
private theorem Large.not_disjoint {A B : Set R} (hA : IsClopen A) (h : Large A)
    (hB : Large B) : ¬ Disjoint A B := by
  obtain ⟨U, hU, hp, h1⟩ := h.exists_open hA
  obtain ⟨_, hx, x, hxB, rfl⟩ := mem_closure_iff.mp hB U hU hp
  exact not_disjoint_iff.mpr ⟨x, h1 hx, hxB⟩

open RudinRealcompactification in
private theorem large_closedTail (n : ℕ) : Large (closedTail n) := by
  refine mem_closure_iff.mpr fun U hU hp => ?_
  obtain ⟨g, hg, hgU⟩ := exists_box_self_subset hU hp
  obtain ⟨y, hy⟩ := exists_original_in_box topPoint g fun k => (hg k).1
  have htop : ℵ₀ < (ordinal (top n)).cof := topPoint.cofinalities n
  refine ⟨_, hgU ?_, replaceCoordinate y n (top n) htop, ⟨n, le_rfl, ?_⟩, rfl⟩
  · intro k
    change g k < Function.update y.coord n (top n) k ∧ Function.update y.coord n (top n) k ≤ _
    by_cases hk : k = n
    · subst hk
      rw [Function.update_self]
      exact ⟨(hg k).1, le_rfl⟩
    · rw [Function.update_of_ne hk]
      exact hy k
  · exact Function.update_self _ _ _

open scoped Classical in
/-- The two-valued measure given by the maximal point. -/
private noncomputable def point (A : Set R) : ℝ := if Large A then 1 else 0

private theorem isFiniteMeasureOn_point : IsFiniteMeasureOn (BaireSigmaAlgebra R) point := by
  refine ⟨ite_eq_right fun h => ?_, fun A _ => ?_, fun A hA B hB h => ?_, fun A hA hmono h => ?_⟩
  · simp [Large] at h
  · unfold point
    split_ifs <;> norm_num
  · have h1 : Large (A ∪ B) ↔ Large A ∨ Large B := by
      unfold Large
      rw [image_union, closure_union]
      rfl
    unfold point
    by_cases hLA : Large A
    · have hLB : ¬ Large B := fun hLB => hLA.not_disjoint (isClopen_of_mem hA) hLB h
      simp [h1, hLA, hLB]
    · by_cases hLB : Large B <;> simp [h1, hLA, hLB]
  · have h1 : ∃ n, ¬ Large (A n) := by
      by_contra! h2
      choose U hU hp hUA using fun n => (h2 n).exists_open (isClopen_of_mem (hA n))
      obtain ⟨x, hx⟩ := RudinRealcompactification.denseRange_inclusion.exists_mem_open
        (PSpace.isOpen_iInter U hU) ⟨_, mem_iInter.mpr hp⟩
      have : x ∈ ⋂ n, A n := mem_iInter.mpr fun n => hUA n (mem_iInter.mp hx n)
      rwa [h] at this
    obtain ⟨n, hn⟩ := h1
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop n] with k hk
    refine (ite_eq_right fun h1 => hn ?_).symm
    exact closure_mono (image_mono (hmono hk)) h1

private theorem point_not_regular (ν : Set R → ℝ)
    (hν : IsFiniteMeasureOn (BorelSigmaAlgebra R) ν)
    (h : ∀ A ∈ BaireSigmaAlgebra R, ν A = point A) :
    ∃ A ∈ BorelSigmaAlgebra R, ∃ ε : ℝ, 0 < ε ∧
      ∀ F : Set R, IsClosed F → F ⊆ A → ε ≤ ν A - ν F := by
  obtain ⟨-, hpos, hadd, hlim⟩ := hν
  let : MeasurableSpace R := borel R
  have : BorelSpace R := ⟨rfl⟩
  have htail (n : ℕ) : MeasurableSet (closedTail n) := (isClosed_closedTail n).measurableSet
  have hcompl {A : Set R} (hA : MeasurableSet A) : ν A + ν Aᶜ = 1 := by
    rw [← hadd A (mem_borel.mpr hA) Aᶜ (mem_borel.mpr hA.compl) disjoint_compl_right,
      union_compl_self, h _ (mem_of_isClopen isClopen_univ)]
    refine ite_eq_left ?_
    exact closure_mono (image_mono (subset_univ _)) (large_closedTail 0)
  obtain ⟨n, hn⟩ := ((hlim closedTail (fun n => mem_borel.mpr (htail n)) closedTail_antitone
    iInter_closedTail).eventually_lt_const zero_lt_one).exists
  have h1 := hcompl (htail n)
  refine ⟨(closedTail n)ᶜ, mem_borel.mpr (htail n).compl, ν (closedTail n)ᶜ, by linarith,
    fun F hF hFn => ?_⟩
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_closedTail n) hF
    (subset_compl_iff_disjoint_left.mp hFn)
  let C : Set R := {x | f x = 0}
  have hC : IsClopen C := isClopen_of_isZeroSet ⟨f, rfl⟩
  have h2 : ν C = 1 := by
    rw [h C (mem_of_isClopen hC)]
    refine ite_eq_left ?_
    exact closure_mono (image_mono fun x hx => hf0 hx) (large_closedTail n)
  have h3 := hcompl hC.isOpen.measurableSet
  have hFC : F ⊆ Cᶜ := fun x hx h4 => by
    have h5 : f x = 1 := hf1 hx
    rw [show f x = 0 from h4] at h5
    exact zero_ne_one h5
  have hd : MeasurableSet (Cᶜ \ F) := hC.isOpen.measurableSet.compl.diff hF.measurableSet
  have h4 := hadd F (mem_borel.mpr hF.measurableSet) _ (mem_borel.mpr hd) disjoint_sdiff_right
  rw [union_sdiff_cancel hFC] at h4
  have h5 := hpos _ (mem_borel.mpr hd)
  linarith

/-- There is a normal space such that all finite Baire measures extend to Borel measures, but not
all of them extend to closed-regular Borel measures. -/
theorem op2980 : SzeptyckiNormalBorelExtendableNotMarikZfc :=
  ⟨R, inferInstance, inferInstance, inferInstance, fun _ hμ => exists_extension hμ,
    point, isFiniteMeasureOn_point, point_not_regular⟩

end TopologyByExample.OpenProblems.Resolved.BorelExtendable
