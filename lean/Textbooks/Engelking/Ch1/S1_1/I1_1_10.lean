import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

/-! Engelking 1.1.10. The unit interval `I = [0,1]` with the topology induced from `ℝ`.
The local families below are the sets of intervals used in the example. -/

-- LOCAL DEF: the intervals `(q, r)` with rationals `0 < q < r < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the open intervals `(q, r)`, `0 < q < r < 1`. -/
def unitIntervalOpenBasic : Set (Set unitInterval) :=
  {W | ∃ q r : ℚ, 0 < q ∧ q < r ∧ r < 1 ∧ W = Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ)}

-- LOCAL DEF: the intervals `[0, r)`, with rational `0 < r < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the intervals `[0, r)`, `r` rational in `(0, 1)`. -/
def unitIntervalLeftBasic : Set (Set unitInterval) :=
  {W | ∃ r : ℚ, 0 < r ∧ r < 1 ∧ W = Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ)}

-- LOCAL DEF: the intervals `(q, 1]`, with rational `0 < q < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the intervals `(q, 1]`, `q` rational in `(0, 1)`. -/
def unitIntervalRightBasic : Set (Set unitInterval) :=
  {W | ∃ q : ℚ, 0 < q ∧ q < 1 ∧ W = Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ)}

-- LOCAL DEF: the candidate base of the example, the union of the three families of intervals.
/-- Engelking 1.1.10 (local): all intervals of the three forms listed in the example. -/
def unitIntervalBase : Set (Set unitInterval) :=
  unitIntervalOpenBasic ∪ unitIntervalLeftBasic ∪ unitIntervalRightBasic

-- LOCAL DEF: the candidate subbase of the example, the intervals of the last two forms.
/-- Engelking 1.1.10 (local): the intervals of the forms `[0, r)` and `(q, 1]`. -/
def unitIntervalSubbase : Set (Set unitInterval) :=
  unitIntervalLeftBasic ∪ unitIntervalRightBasic

/-! Auxiliary facts. The traces of `ℝ`-open sets are open; the sets `[0, r)` and `(q, 1]` are
open because on `I` they coincide with the traces of the open rays `(-∞, r)` and `(q, ∞)`. -/

private theorem trace_isOpen {U : Set ℝ} (hU : IsOpen U) :
    IsOpen (Subtype.val ⁻¹' U : Set unitInterval) :=
  (isOpen_unitInterval_iff _).2 ⟨U, hU, rfl⟩

private theorem left_isOpen (r : ℝ) :
    IsOpen (Subtype.val ⁻¹' Ico (0 : ℝ) r : Set unitInterval) := by
  have h : (Subtype.val ⁻¹' Ico (0 : ℝ) r : Set unitInterval) = Subtype.val ⁻¹' Iio r := by
    ext y
    simp only [Set.mem_preimage, Set.mem_Ico, Set.mem_Iio]
    exact ⟨fun h => h.2, fun h => ⟨unitInterval.nonneg y, h⟩⟩
  rw [h]
  exact trace_isOpen isOpen_Iio

private theorem right_isOpen (q : ℝ) :
    IsOpen (Subtype.val ⁻¹' Ioc q (1 : ℝ) : Set unitInterval) := by
  have h : (Subtype.val ⁻¹' Ioc q (1 : ℝ) : Set unitInterval) = Subtype.val ⁻¹' Ioi q := by
    ext y
    simp only [Set.mem_preimage, Set.mem_Ioc, Set.mem_Ioi]
    exact ⟨fun h => h.1, fun h => ⟨h, unitInterval.le_one y⟩⟩
  rw [h]
  exact trace_isOpen isOpen_Ioi

-- Membership of the three forms of intervals in each family.
private theorem memO {q r : ℚ} (h0 : 0 < q) (hqr : q < r) (hr : r < 1) :
    (Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ) : Set unitInterval) ∈ unitIntervalOpenBasic := by
  simp only [unitIntervalOpenBasic, Set.mem_ofPred_eq]
  exact ⟨q, r, h0, hqr, hr, rfl⟩

private theorem memL {r : ℚ} (h0 : 0 < r) (hr : r < 1) :
    (Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ) : Set unitInterval) ∈ unitIntervalLeftBasic := by
  simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq]
  exact ⟨r, h0, hr, rfl⟩

private theorem memR {q : ℚ} (h0 : 0 < q) (hq : q < 1) :
    (Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ) : Set unitInterval) ∈ unitIntervalRightBasic := by
  simp only [unitIntervalRightBasic, Set.mem_ofPred_eq]
  exact ⟨q, h0, hq, rfl⟩

/-- Engelking 1.1.10. The topology of the unit interval `I` is the family of traces `I ∩ U` of
open sets `U ⊆ ℝ`: a subset of `I` is open exactly when it is such a trace. -/
theorem isOpen_unitInterval_iff_trace (W : Set unitInterval) :
    IsOpen W ↔ ∃ U : Set ℝ, IsOpen U ∧ Subtype.val ⁻¹' U = W :=
  isOpen_unitInterval_iff W

/-- Engelking 1.1.10. The intervals `(q, r)`, `[0, r)` and `(q, 1]` with rational endpoints as
specified form a base of the unit interval. -/
theorem isBase_unitIntervalBase : Engelking.IsBase unitIntervalBase := by
  rw [Engelking.isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · intro W hW
    simp only [unitIntervalBase, Set.mem_union] at hW
    rcases hW with (hW | hW) | hW
    · simp only [unitIntervalOpenBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, r, -, -, -, rfl⟩ := hW
      exact trace_isOpen isOpen_Ioo
    · simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨r, -, -, rfl⟩ := hW
      exact left_isOpen _
    · simp only [unitIntervalRightBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, -, -, rfl⟩ := hW
      exact right_isOpen _
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨U, hUo, rfl⟩ := (isOpen_unitInterval_iff V).1 hVo
    obtain ⟨ε, hε, hεU⟩ := (isOpen_real_iff U).1 hUo x.1 hxV
    rcases (unitInterval.nonneg x).eq_or_lt with h0 | h0
    · -- the point `0`: use `[0, r)` with `0 < r < min ε 1`
      obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hε one_pos : (0 : ℝ) < min ε 1)
      have hrε : (r : ℝ) < ε := lt_of_lt_of_le hr (min_le_left _ _)
      have hr1 : (r : ℝ) < 1 := lt_of_lt_of_le hr (min_le_right _ _)
      have hr0' : (0 : ℚ) < r := by exact_mod_cast hr0
      have hr1' : r < 1 := by exact_mod_cast hr1
      refine ⟨Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ), ?_, ?_, ?_⟩
      · exact Set.mem_union_left _ (Set.mem_union_right _ (memL hr0' hr1'))
      · exact Set.mem_preimage.2 (Set.mem_Ico.2 ⟨unitInterval.nonneg x, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ico.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    rcases (unitInterval.le_one x).eq_or_lt with h1 | h1
    · -- the point `1`: use `(q, 1]` with `max (1 - ε) 0 < q < 1`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) one_pos : max (1 - ε) 0 < (1 : ℝ))
      have hq1 : 1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hq1' : q < 1 := by exact_mod_cast hq.2
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ), ?_, ?_, ?_⟩
      · exact Set.mem_union_right _ (memR hq0' hq1')
      · exact Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨by linarith, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ioc.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    · -- an interior point: use `(q, r)` with `q < x < r`, inside `(x - ε, x + ε)`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) h0 : max (x.1 - ε) 0 < x.1)
      obtain ⟨r, hr⟩ := exists_rat_btwn (lt_min (by linarith : x.1 < x.1 + ε) h1)
      have hq1 : x.1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hqx : (q : ℝ) < x.1 := hq.2
      have hxr : x.1 < (r : ℝ) := hr.1
      have hr1 : (r : ℝ) < x.1 + ε := lt_of_lt_of_le hr.2 (min_le_left _ _)
      have hr1' : (r : ℝ) < 1 := lt_of_lt_of_le hr.2 (min_le_right _ _)
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      have hqr : q < r := by exact_mod_cast (show (q : ℝ) < r by linarith)
      have hr1'' : r < 1 := by exact_mod_cast hr1'
      refine ⟨Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ),
        Set.mem_union_left _ (Set.mem_union_left _ (memO hq0' hqr hr1'')), ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨hqx, hxr⟩)
      · intro y hy
        have hy' := Set.mem_Ioo.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU

/-- Engelking 1.1.10. The intervals `[0, r)` and `(q, 1]` with rational endpoints as specified
form a subbase of the unit interval. -/
theorem isSubbase_unitIntervalSubbase : Engelking.IsSubbase unitIntervalSubbase := by
  have hP : ∀ U ∈ unitIntervalSubbase, IsOpen U := by
    intro W hW
    simp only [unitIntervalSubbase, Set.mem_union] at hW
    rcases hW with hW | hW
    · simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨r, -, -, rfl⟩ := hW
      exact left_isOpen _
    · simp only [unitIntervalRightBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, -, -, rfl⟩ := hW
      exact right_isOpen _
  -- intersections of two members of the subbase lie in the family of finite intersections
  have hFI : ∀ A B : Set unitInterval, A ∈ unitIntervalSubbase → B ∈ unitIntervalSubbase →
      A ∩ B ∈ Engelking.finiteIntersections unitIntervalSubbase := by
    intro A B hA hB
    classical
    simp only [Engelking.finiteIntersections, Set.mem_ofPred_eq]
    refine ⟨{A, B}, by simp, ?_, ?_⟩
    · rw [Finset.coe_pair]
      exact Set.insert_subset_iff.2 ⟨hA, Set.singleton_subset_iff.2 hB⟩
    · rw [Finset.coe_pair, Set.sInter_pair]
  have hFI1 : ∀ A : Set unitInterval, A ∈ unitIntervalSubbase →
      A ∈ Engelking.finiteIntersections unitIntervalSubbase := by
    intro A hA
    have := hFI A A hA hA
    rwa [Set.inter_self] at this
  refine ⟨hP, ?_⟩
  rw [Engelking.isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro W ⟨F, -, hFP, rfl⟩
    exact F.finite_toSet.isOpen_sInter fun s hs => hP s (hFP hs)
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨U, hUo, rfl⟩ := (isOpen_unitInterval_iff V).1 hVo
    obtain ⟨ε, hε, hεU⟩ := (isOpen_real_iff U).1 hUo x.1 hxV
    rcases (unitInterval.nonneg x).eq_or_lt with h0 | h0
    · -- the point `0`: the single member `[0, r)`
      obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hε one_pos : (0 : ℝ) < min ε 1)
      have hrε : (r : ℝ) < ε := lt_of_lt_of_le hr (min_le_left _ _)
      have hr1 : (r : ℝ) < 1 := lt_of_lt_of_le hr (min_le_right _ _)
      have hr0' : (0 : ℚ) < r := by exact_mod_cast hr0
      have hr1' : r < 1 := by exact_mod_cast hr1
      refine ⟨Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ), hFI1 _ (Set.mem_union_left _ (memL hr0' hr1')),
        ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ico.2 ⟨unitInterval.nonneg x, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ico.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    rcases (unitInterval.le_one x).eq_or_lt with h1 | h1
    · -- the point `1`: the single member `(q, 1]`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) one_pos : max (1 - ε) 0 < (1 : ℝ))
      have hq1 : 1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hq1' : q < 1 := by exact_mod_cast hq.2
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ), hFI1 _ (Set.mem_union_right _ (memR hq0' hq1')),
        ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨by linarith, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ioc.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    · -- an interior point: the intersection of `(q, 1]` and `[0, r)` is `(q, r)`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) h0 : max (x.1 - ε) 0 < x.1)
      obtain ⟨r, hr⟩ := exists_rat_btwn (lt_min (by linarith : x.1 < x.1 + ε) h1)
      have hq1 : x.1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hqx : (q : ℝ) < x.1 := hq.2
      have hxr : x.1 < (r : ℝ) := hr.1
      have hr1 : (r : ℝ) < x.1 + ε := lt_of_lt_of_le hr.2 (min_le_left _ _)
      have hr1' : (r : ℝ) < 1 := lt_of_lt_of_le hr.2 (min_le_right _ _)
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      have hr0' : (0 : ℚ) < r := by exact_mod_cast (show (0 : ℝ) < r by linarith)
      have hq1'' : q < 1 := by exact_mod_cast (show (q : ℝ) < 1 by linarith)
      have hr1'' : r < 1 := by exact_mod_cast hr1'
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ) ∩ Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ),
        hFI _ _ (Set.mem_union_right _ (memR hq0' hq1'')) (Set.mem_union_left _ (memL hr0' hr1'')),
        Set.mem_inter (Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨hqx, by linarith⟩))
          (Set.mem_preimage.2 (Set.mem_Ico.2 ⟨by linarith, hxr⟩)), ?_⟩
      · intro y hy
        obtain ⟨hA, hB⟩ := hy
        have hA' := Set.mem_Ioc.1 (Set.mem_preimage.1 hA)
        have hB' := Set.mem_Ico.1 (Set.mem_preimage.1 hB)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hA'.1], by linarith [hB'.2]⟩)
        exact hyU

/-- Engelking 1.1.10. The unit interval satisfies the first axiom of countability. -/
theorem firstCountable_unitInterval : Engelking.FirstCountable unitInterval :=
  Engelking.firstCountable_iff.2 inferInstance

/-- Engelking 1.1.10. The unit interval satisfies the second axiom of countability. -/
theorem secondCountable_unitInterval : Engelking.SecondCountable unitInterval :=
  Engelking.secondCountable_iff.2 inferInstance

/-- Engelking 1.1.10. A subset of the unit interval is closed in the unit interval if and only
if it is closed as a subset of the real line. -/
theorem isClosed_iff_isClosed_image_val (A : Set unitInterval) :
    IsClosed A ↔ IsClosed (Subtype.val '' A : Set ℝ) :=
  (isClosed_Icc.isClosedEmbedding_subtypeVal).isClosed_iff_image_isClosed

end Engelking
