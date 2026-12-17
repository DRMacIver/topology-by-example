/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.SparseTwin023
public import TopologyByExample.Spaces.SparseTwin043
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.TinyBundle021

/-!
# `TopologyByExample.Spaces.TinyBundle010`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompleteErdosSpace
section _Consolidated_001

/-!
# A complete Erdős-type space

The allowed coordinates are zero and the nonnegative powers of one half.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample

/-- The convergent sequence of positive dyadic values, together with its limit. -/
def dyadicValues : Set ℝ := insert 0 (range fun n : ℕ ↦ (1 / 2 : ℝ) ^ n)

/-- The permitted coordinate values form a closed subset of the real line. -/
theorem isClosed_dyadicValues : IsClosed dyadicValues :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1)).isCompact_insert_range.isClosed

/-- Square-summable sequences with zero or positive dyadic coordinates. -/
def CompleteErdosSpace := {x : ℓ²(ℕ, ℝ) // ∀ n, x n ∈ dyadicValues}

namespace CompleteErdosSpace
instance : MetricSpace CompleteErdosSpace := inferInstanceAs (MetricSpace (Subtype _))

/-- The defining coordinate conditions are closed in Hilbert space. -/
theorem isClosed_carrier : IsClosed {x : ℓ²(ℕ, ℝ) | ∀ n, x n ∈ dyadicValues} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_dyadicValues.preimage
    (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous

instance : CompleteSpace CompleteErdosSpace := by
  have : IsClosed {x : ℓ²(ℕ, ℝ) | ∀ n, x n ∈ dyadicValues} := isClosed_carrier
  exact this.isComplete.completeSpace_coe

instance : Zero CompleteErdosSpace := ⟨⟨0, fun _ ↦ by simp [dyadicValues]⟩⟩

/-- Inclusion into the rational-coordinate Erdős space. -/
def inclusion (x : CompleteErdosSpace) : ErdosSpace := ⟨x.val, fun n ↦ by
  rcases x.property n with h | ⟨m, hm⟩
  · exact ⟨0, by simpa using h⟩
  · exact ⟨(1 / 2 : ℚ) ^ m, by simpa using hm.symm⟩⟩

/-- Inclusion preserves the Hilbert metric. -/
theorem isometry_inclusion : Isometry inclusion := fun _ _ ↦ rfl

instance : SecondCountableTopology CompleteErdosSpace :=
  isometry_inclusion.isEmbedding.isInducing.secondCountableTopology

@[simp] theorem inclusion_zero : inclusion 0 = 0 := rfl

instance : TotallySeparatedSpace CompleteErdosSpace := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated
    (isometry_inclusion.injective.ne hxy)
  exact ⟨inclusion ⁻¹' U, hU.preimage isometry_inclusion.continuous, hx, hy⟩

/-- Append a dyadic value in a coordinate that is currently zero. -/
def append (x : CompleteErdosSpace) (n m : ℕ) (hx : x.val n = 0) : CompleteErdosSpace :=
  ⟨x.val + lp.single 2 n ((1 / 2 : ℝ) ^ m), fun k ↦ by
    by_cases hk : k = n
    · subst k
      simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hx, zero_add]
      exact Or.inr ⟨m, rfl⟩
    · simpa [lp.single_apply, hk] using x.property k⟩

@[simp] theorem inclusion_append (x : CompleteErdosSpace) (n m : ℕ) (hx : x.val n = 0) :
    inclusion (append x n m hx) = inclusion x + ErdosSpace.single n ((1 / 2 : ℚ) ^ m) := by
  apply Subtype.ext
  simp [inclusion, append, ErdosSpace.single]

/-- Dyadic appends tend to the original point. -/
theorem tendsto_append (x : CompleteErdosSpace) (n : ℕ) (hx : x.val n = 0) :
    Tendsto (fun m ↦ append x n m hx) atTop (𝓝 x) := by
  apply isometry_inclusion.isEmbedding.tendsto_nhds_iff.mpr
  have hpow : Tendsto (fun m : ℕ ↦ (1 / 2 : ℚ) ^ m) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [Function.comp_def, inclusion_append, ErdosSpace.single_zero, add_zero] using
    (ErdosSpace.continuous_line (inclusion x) n).continuousAt.tendsto.comp hpow

/-- An open neighbourhood contains a dyadic append in any currently zero coordinate. -/
theorem exists_dyadic_append {U : Set CompleteErdosSpace} (hU : IsOpen U)
    {x : CompleteErdosSpace} (hxU : x ∈ U) (n : ℕ) (hx : x.val n = 0) :
    ∃ m : ℕ, append x n m hx ∈ U :=
  ((tendsto_append x n hx).eventually (hU.mem_nhds hxU)).exists

/-- Binary sequences give points with geometrically decreasing coordinates. -/
def binaryPoint (b : ℕ → Bool) : CompleteErdosSpace :=
  ⟨ErdosSpace.inclusion (ErdosSpace.binaryPoint b), fun n ↦ by
    rw [ErdosSpace.binaryPoint_apply]
    cases h : b n
    · exact Or.inl rfl
    · exact Or.inr ⟨n, rfl⟩⟩

@[simp] theorem inclusion_binaryPoint (b : ℕ → Bool) :
    inclusion (binaryPoint b) = ErdosSpace.binaryPoint b := rfl

/-- Distinct binary sequences determine distinct points. -/
theorem binaryPoint_injective : Function.Injective binaryPoint := by
  intro b c h
  apply ErdosSpace.binaryPoint_injective
  simpa only [inclusion_binaryPoint] using congrArg inclusion h

/-- The complete Erdős-type space has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CompleteErdosSpace := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have h := Cardinal.mk_le_of_injective binaryPoint_injective
  simpa only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_ofNat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0] using h

end CompleteErdosSpace
end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableCoreExample
section _Consolidated_002

/-!
# Failure of local compactness in the countable space of rational heights

Every compact set is bounded in height. If it also contained a basic open set,
its missed fibres would determine a cut. The corresponding closed branch meets
the set exactly in the lower sequence, which no single open ray strictly below
the cut covers. Hence no compact set has interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

/-- Strict lower height rays are open. -/
theorem isOpen_ray (a : ℝ) : IsOpen {x : Point | height x < a} := by
  simpa [basic] using isOpen_basic a ∅ ∅

/-- Each branch is a closed set. -/
theorem isClosed_branch (k : Index) : IsClosed (branch k) := by
  classical
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_basic (height x + 1) {k} ∅, ?_⟩
  · exact fun y hy ↦ hy.2.2 k (Finset.mem_singleton_self _)
  · simpa [basic] using hx

/-- A compact set strictly below a height is bounded away from it. -/
theorem bounded_below_cut {K : Set Point} (hK : IsCompact K) {t : ℝ}
    (ht : ∀ x ∈ K, height x < t) : ∃ a < t, ∀ x ∈ K, height x < a := by
  have : Nonempty (Iio t) := ⟨⟨t - 1, sub_lt_self _ zero_lt_one⟩⟩
  let U := fun a : Iio t ↦ {x : Point | height x < a.val}
  have hcov : K ⊆ ⋃ a, U a := by
    intro x hx
    obtain ⟨a, ha, ha'⟩ := exists_between (ht x hx)
    exact mem_iUnion.mpr ⟨⟨a, ha'⟩, ha⟩
  have hd : Directed (· ⊆ ·) U := by
    intro a b
    refine ⟨⟨max a.val b.val, max_lt a.property b.property⟩, ?_, ?_⟩
    · exact fun z h ↦ (show height z < a.val from h).trans_le (le_max_left a.val b.val)
    · exact fun z h ↦ (show height z < b.val from h).trans_le (le_max_right a.val b.val)
  obtain ⟨a, ha⟩ := hK.elim_directed_cover U (fun a ↦ isOpen_ray a.val) hcov hd
  exact ⟨a.val, a.property, fun _ hx ↦ ha hx⟩

/-- The branch selected for a set witnesses its failure of compactness. -/
theorem not_isCompact_carrier (k : Index) : ¬IsCompact k.carrier := by
  intro h
  have ht (x : Point) (hx : x ∈ k.carrier ∩ branch k) : height x < cut k := by
    rcases hx with ⟨hx, (⟨n, rfl⟩ | ⟨n, rfl⟩)⟩
    · exact lower_lt k n
    · exact (upper_notMem k n hx).elim
  obtain ⟨a, ha, hb⟩ := bounded_below_cut (h.inter_right (isClosed_branch k)) ht
  obtain ⟨n, hn⟩ := ((lower_tendsto k).eventually (lt_mem_nhds ha)).exists
  exact (hb (lower k n) ⟨lower_mem k n, Or.inl (mem_range_self _)⟩).not_ge
    (show a < height (lower k n) from hn).le

private theorem exists_bad {K : Set Point} (hK : IsCompact K) : (bad K).Nonempty := by
  have hcov : K ⊆ ⋃ a : ℝ, {x : Point | height x < a} :=
    fun x _ ↦ mem_iUnion.mpr ⟨height x + 1, lt_add_of_pos_right _ zero_lt_one⟩
  have hd : Directed (· ⊆ ·) (fun a : ℝ ↦ {x : Point | height x < a}) :=
    fun a b ↦ ⟨max a b, fun z h ↦ (show height z < a from h).trans_le (le_max_left a b),
      fun z h ↦ (show height z < b from h).trans_le (le_max_right a b)⟩
  obtain ⟨a, ha⟩ := hK.elim_directed_cover _ isOpen_ray hcov hd
  obtain ⟨q, hq, _⟩ := exists_rat_btwn (show a < a + 1 from lt_add_of_pos_right _ zero_lt_one)
  exact ⟨_, q, rfl, 0, fun _ h ↦ hq.not_ge (le_of_lt (ha h))⟩

/-- Every compact subset has empty interior. -/
theorem interior_eq_empty {K : Set Point} (hK : IsCompact K) : interior K = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨_, ⟨a, s, F, rfl⟩, _, hsub⟩ := basis.exists_subset_of_mem_open hx isOpen_interior
  have hbd : BddBelow (bad K) := by
    refine ⟨a, ?_⟩
    rintro _ ⟨q, rfl, i, hi⟩
    by_contra! hq
    obtain ⟨j, hj, hk⟩ := fresh q i s F
    exact hi j (interior_subset (hsub ⟨hq, hj, hk⟩))
  exact not_isCompact_carrier ⟨K, exists_bad hK, hbd⟩ hK

/-- The countable space of rational heights is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace Point := by
  intro h
  obtain ⟨K, hK, hx, _⟩ := exists_compact_subset isOpen_univ (mem_univ (⟨0, 0, 0⟩ : Point))
  rw [interior_eq_empty hK] at hx
  exact hx

end TopologyByExample.CountableCoreExample
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedOrdinalFunctions
section _Consolidated_003

/-!
# Continuous functions near the deleted ordinal corner

Every continuous metric-valued map on the deleted ordinal square is constant
on some deleted neighbourhood of its missing corner. Interlacing countable
ordinal sequences first bounds oscillation on interior tails; continuity then
determines the two boundary edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.DeletedOrdinalSquare

/-- The interior square of countable ordinals, as a map into the deleted square. -/
def interior (p : OmegaOne × OmegaOne) : DeletedOrdinalSquare := left p.1 p.2

/-- The inclusion of the interior square is continuous. -/
theorem continuous_interior : Continuous interior :=
  continuous_left.comp (continuous_fst.prodMk (WithTop.continuous_coe.comp continuous_snd))

/-- The oscillation of a continuous metric-valued map is small on a sufficiently late
interior quadrant. -/
theorem exists_forall_ge_dist_lt {Y : Type*} [PseudoMetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaOne, a ≤ p.1 → a ≤ p.2 →
      ∀ q : OmegaOne × OmegaOne, a ≤ q.1 → a ≤ q.2 →
        dist (f (interior p)) (f (interior q)) < ε := by
  by_contra! h
  choose p hp₁ hp₂ q hq₁ hq₂ hpq using h
  let next (a : OmegaOne) := Order.succ (max (p a).1 (max (p a).2 (max (q a).1 (q a).2)))
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ a ↦ next a) n
  have h₁ (n : ℕ) : (p (t n)).1 < t (n + 1) :=
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  have h₂ (n : ℕ) : (p (t n)).2 < t (n + 1) :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (Order.lt_succ _)
  have h₃ (n : ℕ) : (q (t n)).1 < t (n + 1) :=
    (((le_max_left _ _).trans (le_max_right _ _)).trans (le_max_right _ _)).trans_lt
      (Order.lt_succ _)
  have h₄ (n : ℕ) : (q (t n)).2 < t (n + 1) :=
    (((le_max_right _ _).trans (le_max_right _ _)).trans (le_max_right _ _)).trans_lt
      (Order.lt_succ _)
  have hmono : Monotone t := monotone_nat_of_le_succ fun n ↦ (hp₁ (t n)).trans (h₁ n).le
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  have ht : Tendsto t atTop (𝓝 (⨆ n, t n)) := tendsto_atTop_isLUB hmono (isLUB_ciSup hbdd)
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  have hp₁' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hp₁ (t n)) (fun n ↦ (h₁ n).le)
  have hp₂' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hp₂ (t n)) (fun n ↦ (h₂ n).le)
  have hq₁' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hq₁ (t n)) (fun n ↦ (h₃ n).le)
  have hq₂' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hq₂ (t n)) (fun n ↦ (h₄ n).le)
  have hfp := ((hf.comp continuous_interior).tendsto _).comp (hp₁'.prodMk_nhds hp₂')
  have hfq := ((hf.comp continuous_interior).tendsto _).comp (hq₁'.prodMk_nhds hq₂')
  have hd : Tendsto (fun n ↦ dist (f (interior (p (t n)))) (f (interior (q (t n)))))
      atTop (𝓝 0) := by simpa using hfp.dist hfq
  obtain ⟨n, hn⟩ := (hd.eventually (gt_mem_nhds hε)).exists
  exact (hpq (t n)).not_gt hn

/-- A continuous metric-valued map is constant on a sufficiently late interior quadrant. -/
theorem exists_forall_interior_eq {Y : Type*} [MetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaOne, a ≤ p.1 → a ≤ p.2 →
      f (interior p) = f (diagonal a) := by
  choose a ha using fun n : ℕ ↦ exists_forall_ge_dist_lt hf (Nat.one_div_pos_of_nat (n := n))
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨⨆ n, a n, fun p hp₁ hp₂ ↦ dist_le_zero.mp (le_of_forall_gt fun ε hε ↦ ?_)⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have han : a n ≤ ⨆ n, a n := le_ciSup hbdd n
  exact (ha n p (han.trans hp₁) (han.trans hp₂) (_, _) han han).trans hn

/-- A continuous metric-valued map is constant on a deleted neighbourhood of the corner. -/
theorem exists_forall_tail_eq {Y : Type*} [MetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ a : OmegaOne, ∀ p : DeletedOrdinalSquare,
      (a : WithTop OmegaOne) ≤ p.val.1 → (a : WithTop OmegaOne) ≤ p.val.2 →
        f p = f (diagonal a) := by
  obtain ⟨a, ha⟩ := exists_forall_interior_eq hf
  have hleft (b : OmegaOne) (hb : a ≤ b) : f (left b ⊤) = f (diagonal a) := by
    have ht : Tendsto (fun c : OmegaOne ↦ f (left b c)) atTop (𝓝 (f (left b ⊤))) :=
      ((hf.comp (continuous_left.comp (continuous_const.prodMk continuous_id))).tendsto
        (⊤ : WithTop OmegaOne)).comp WithTop.tendsto_coe_atTop
    have he : ∀ᶠ c : OmegaOne in atTop, f (left b c) = f (diagonal a) :=
      (eventually_ge_atTop a).mono fun c hc ↦ ha (b, c) hb hc
    exact tendsto_nhds_unique ht (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm))
  have hright (b : OmegaOne) (hb : a ≤ b) : f (right ⊤ b) = f (diagonal a) := by
    have ht : Tendsto (fun c : OmegaOne ↦ f (right c b)) atTop (𝓝 (f (right ⊤ b))) :=
      ((hf.comp (continuous_right.comp (continuous_id.prodMk continuous_const))).tendsto
        (⊤ : WithTop OmegaOne)).comp WithTop.tendsto_coe_atTop
    have he : ∀ᶠ c : OmegaOne in atTop, f (right c b) = f (diagonal a) :=
      (eventually_ge_atTop a).mono fun c hc ↦ ha (c, b) hc hb
    exact tendsto_nhds_unique ht (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm))
  refine ⟨a, fun ⟨⟨x, y⟩, hxy⟩ hx hy ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact False.elim (hxy rfl)
    | coe y => exact hright y (WithTop.coe_le_coe.mp hy)
  | coe x =>
    induction y using WithTop.recTopCoe with
    | top => exact hleft x (WithTop.coe_le_coe.mp hx)
    | coe y => exact ha (x, y) (WithTop.coe_le_coe.mp hx) (WithTop.coe_le_coe.mp hy)

/-- The deleted ordinal square is not normal: the diagonal and a boundary edge cannot
be separated by a real-valued continuous function. -/
theorem not_normalSpace : ¬NormalSpace DeletedOrdinalSquare := by
  intro h
  have hD : IsClosed {p : DeletedOrdinalSquare | p.val.1 = p.val.2} :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal)
      (continuous_snd.comp continuous_subtypeVal)
  have hE : IsClosed {p : DeletedOrdinalSquare | p.val.2 = ⊤} :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hDE : Disjoint {p : DeletedOrdinalSquare | p.val.1 = p.val.2}
      {p : DeletedOrdinalSquare | p.val.2 = ⊤} := by
    apply disjoint_left.mpr
    intro p hp hq
    exact p.property (Prod.ext (hp.trans hq) hq)
  obtain ⟨f, hfD, hfE, -⟩ := exists_continuous_zero_one_of_isClosed hD hE hDE
  obtain ⟨a, ha⟩ := exists_forall_tail_eq f.continuous
  have heq := ha (left a ⊤) le_rfl le_top
  have hz : f (diagonal a) = 0 := hfD rfl
  have ho : f (left a ⊤) = 1 := hfE rfl
  exact zero_ne_one (hz.symm.trans (heq.symm.trans ho))

end TopologyByExample.DeletedOrdinalSquare
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IrrationalCoordinateArcs
section _Consolidated_004

/-!
# Global and local arcs in the irrational-coordinate plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.IrrationalCoordinatePlane

/-- The irrational-coordinate plane is nonempty. -/
instance : Nonempty IrrationalCoordinatePlane := by
  obtain ⟨a, ha, _⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 by norm_num)
  exact ⟨⟨(a, 0), Or.inl ha⟩⟩

/-- The irrational-coordinate plane is arc connected. -/
instance : InjectivelyPathConnectedSpace IrrationalCoordinatePlane := by
  obtain ⟨a, ha, _⟩ := exists_irrational_btwn (show (0 : ℝ) < 1 by norm_num)
  have he : frame univ univ = irrationalCoordinateSet := by
    ext p
    simp [frame, irrationalCoordinateSet]
  change InjectivelyPathConnectedSpace irrationalCoordinateSet
  rw [← he]
  exact injectivelyPathConnectedSpace_frame convex_univ convex_univ (mem_univ a) (mem_univ a) ha ha

/-- The trace of a rectangle containing an irrational grid point is arc connected. -/
theorem injectivelyPathConnectedSpace_rectangle {s t : Set ℝ} (hs : Convex ℝ s) (ht : Convex ℝ t)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ t) (hia : Irrational a) (hib : Irrational b) :
    InjectivelyPathConnectedSpace {p : IrrationalCoordinatePlane | p.val.1 ∈ s ∧ p.val.2 ∈ t} := by
  let V : Set IrrationalCoordinatePlane := {p | p.val.1 ∈ s ∧ p.val.2 ∈ t}
  let e := IsEmbedding.subtypeVal.homeomorphImage V
  apply (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr
  have he : Subtype.val '' V = frame s t := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨hx.1, hx.2, x.property⟩
    · rintro ⟨hp, hq, hi⟩
      exact ⟨⟨p, hi⟩, ⟨hp, hq⟩, rfl⟩
  rw [he]
  exact injectivelyPathConnectedSpace_frame hs ht ha hb hia hib

/-- Small open rectangles give a basis of arc-connected neighbourhoods. -/
instance : LocallyInjectivelyPathConnectedSpace IrrationalCoordinatePlane := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp hU
  have hxW : x.val ∈ W := by change x ∈ Subtype.val ⁻¹' W; rwa [hWU]
  obtain ⟨s, t, hs, ht, hxs, hxt, hst⟩ := isOpen_prod_iff.mp hW x.val.1 x.val.2 hxW
  obtain ⟨l, r, hxlr, hlr⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hs.mem_nhds hxs)
  obtain ⟨d, u, hxdu, hdu⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ht.mem_nhds hxt)
  let V : Set IrrationalCoordinatePlane := {p | p.val.1 ∈ Ioo l r ∧ p.val.2 ∈ Ioo d u}
  have hVo : IsOpen V := (isOpen_Ioo.prod isOpen_Ioo).preimage continuous_subtypeVal
  refine ⟨V, hVo, ⟨hxlr, hxdu⟩, ?_, ?_⟩
  · intro p hp
    rw [← hWU]
    exact hst ⟨hlr hp.1, hdu hp.2⟩
  · obtain ⟨a, ha, hal, har⟩ := exists_irrational_btwn (hxlr.1.trans hxlr.2)
    obtain ⟨b, hb, hbd, hbu⟩ := exists_irrational_btwn (hxdu.1.trans hxdu.2)
    exact injectivelyPathConnectedSpace_rectangle (convex_Ioo l r) (convex_Ioo d u)
      ⟨hal, har⟩ ⟨hbd, hbu⟩ ha hb

end TopologyByExample.IrrationalCoordinatePlane
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KuleszaComposition
section _Consolidated_005

/-!
# Discontinuity of composition on Kulesza's space

After an initial segment of zeroes we can interchange zero and a successor
ordinal without affecting the codes for limit ordinals. This gives an orbit
escaping every compact set in every neighbourhood of each of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private noncomputable def origin : KuleszaSpace :=
  ⟨fun _ ↦ ⊥, not_isSuccLimit_bot, fun _ hk ↦ (not_isSuccLimit_bot hk).elim⟩

open Classical in
private noncomputable def flip (b : OmegaOne) := Equiv.swap (⊥ : OmegaOne) (succ b)

private theorem continuous_flip (b : OmegaOne) : Continuous (flip b) := by
  classical
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y ∈ ({⊥, succ b} : Set OmegaOne)
  · have ho : IsOpen ({y} : Set OmegaOne) := by
      apply SuccOrder.isOpen_singleton_of_not_isSuccLimit
      rcases hy with rfl | hy
      · exact not_isSuccLimit_bot
      · rw [show y = succ b from hy]
        exact not_isSuccLimit_succ _
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  · apply continuousAt_id.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
      (show y ∈ ({⊥, succ b}ᶜ : Set OmegaOne) from hy)] with z hz
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm

private theorem flip_limit (b : OmegaOne) {t : OmegaOne} (ht : IsSuccLimit t) :
    flip b t = t := by
  classical
  apply Equiv.swap_apply_of_ne_of_ne
  · rintro rfl
    exact not_isSuccLimit_bot ht
  · rintro rfl
    exact not_isSuccLimit_succ _ ht

private theorem flip_twice (b t : OmegaOne) : flip b (flip b t) = t :=
  open Classical in DFunLike.congr_fun (Equiv.swap_swap (⊥ : OmegaOne) (succ b)) t

open Classical in
private noncomputable def raw (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :=
  if x ∈ nbhd m origin ∧ i = m then flip b (x.val i) else x.val i

private theorem raw_limit (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :
    IsSuccLimit (raw m b x i) ↔ IsSuccLimit (x.val i) := by
  unfold raw
  split
  · constructor
    · intro h
      rwa [← flip_limit b h, flip_twice] at h
    · intro h
      rwa [flip_limit b h]
  · rfl

private theorem raw_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : raw m b x ∈ kSet := by
  refine ⟨fun h ↦ x.property.1 ((raw_limit m b x 0).mp h), ?_⟩
  intro k h
  have hk := (raw_limit m b x k).mp h
  have eq (i : ℕ) (hi : k ≤ i) : raw m b x i = x.val i := by
    unfold raw
    split
    · next h =>
        obtain ⟨hx, rfl⟩ := h
        have hmk : i ≤ k := by
          by_contra! hlt
          rw [eq_of_mem_nbhd hx hlt not_isSuccLimit_bot] at hk
          exact not_isSuccLimit_bot hk
        obtain rfl := le_antisymm hi hmk
        exact flip_limit b hk
    · rfl
  obtain ⟨hu, hc, ht⟩ := x.property.2 k hk
  refine ⟨fun j hj ↦ hu j ((raw_limit m b x j).mp hj), ?_, fun i ↦ ?_⟩
  · rwa [eq _ (by omega), eq _ le_rfl]
  · rw [eq _ (by omega)]
    exact ht i

private noncomputable def act (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : KuleszaSpace :=
  ⟨raw m b x, raw_mem m b x⟩

private theorem act_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) :
    act m b x ∈ nbhd m origin ↔ x ∈ nbhd m origin := by
  have eq (i : ℕ) (hi : i < m) : (act m b x).val i = x.val i := by
    simp [act, raw, hi.ne]
  exact ⟨fun h ↦ mem_nbhd_of_eq h fun i hi ↦ (eq i hi).symm, fun h ↦ mem_nbhd_of_eq h eq⟩

private theorem act_twice (m : ℕ) (b : OmegaOne) : Function.Involutive (act m b) := by
  intro x
  apply Subtype.ext
  funext i
  change raw m b (act m b x) i = x.val i
  unfold raw
  rw [act_mem]
  split <;> rename_i h <;> simp [act, raw, h, flip_twice]

private theorem continuous_act (m : ℕ) (b : OmegaOne) : Continuous (act m b) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  rw [continuous_iff_continuousAt]
  intro x
  by_cases h : x ∈ nbhd m origin ∧ i = m
  · apply ((continuous_flip b).comp (continuous_coord i)).continuousAt.congr
    filter_upwards [(isClopen_nbhd m origin).isOpen.mem_nhds h.1] with y hy
    simp [raw, hy, h.2]
  · apply (continuous_coord i).continuousAt.congr
    by_cases hi : i = m
    · filter_upwards [(isClopen_nbhd m origin).isClosed.isOpen_compl.mem_nhds
        (show x ∈ (nbhd m origin)ᶜ from fun hx ↦ h ⟨hx, hi⟩)] with y hy
      simp [raw, show y ∉ nbhd m origin from hy]
    · filter_upwards with y
      simp [raw, hi]

private theorem escape_origin (K V : Set KuleszaSpace) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : KuleszaSpace ≃ₜ KuleszaSpace, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nbhd origin).mem_iff.mp (hV.mem_nhds h)
  obtain ⟨b, hb⟩ := (hK.image (continuous_coord m)).bddAbove
  let e : KuleszaSpace ≃ₜ KuleszaSpace :=
    ⟨⟨act m b, act m b, act_twice m b, act_twice m b⟩, continuous_act m b, continuous_act m b⟩
  refine ⟨e, hm ((act_mem m b origin).mpr (mem_nbhd_self m origin)), ?_⟩
  intro hk
  have hy : (e origin).val m ≤ b := hb (mem_image_of_mem _ hk)
  have hh : (e origin).val m = succ b := by
    change raw m b origin m = succ b
    rw [raw, ite_eq_left ⟨mem_nbhd_self m origin, rfl⟩]
    classical
    exact Equiv.swap_apply_left _ _
  rw [hh] at hy
  exact (lt_succ b).not_ge hy

/-- Composition is discontinuous on the compact-open homeomorphism group of Kulesza's space. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup KuleszaSpace := by
  have : ZeroDimensionalSpace KuleszaSpace := zeroDimensionalSpace
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.OpenProblems.Solutions.Kulesza
end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.LongOrderBounds
section _Consolidated_006

/-!
# Countable closures in the long line and the long ray

Every countable subset lies in a compact closed interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The long line is ω-bounded. -/
theorem LongLine.omegaBounded (s : Set LongLine) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨⟨b, hb⟩, ⟨a, ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact (isCompact_Icc (a := a) (b := b)).of_isClosed_subset isClosed_closure
    (closure_minimal (fun _ hx ↦ ⟨ha hx, hb hx⟩) isClosed_Icc)

/-- The long ray is ω-bounded. -/
theorem LongRay.omegaBounded : ∀ s : Set LongRay, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ hs ↦ LongRay.bddAbove_of_countable hs

end TopologyByExample
end

end _Consolidated_006
