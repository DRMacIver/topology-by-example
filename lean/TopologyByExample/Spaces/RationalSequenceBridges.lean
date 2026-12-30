/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Theorems.SubmetrizableMaps

/-!
# Two sheets joined at one point of each rational column

Join a sheet over the rational sequence space to an ordinary plane along
a closed discrete graph hitting every rational column. The resulting
connected set meets an extra line over each irrational point. These
lines prevent separability. The final topology is locally compact and
finer than a Euclidean subspace topology in four coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.RationalSequenceBridges

open RationalSequence

/-- A sheet of real lines with an extra transverse line at each irrational point. -/
def sheet : Set (RationalSequence × ℝ × ℝ) :=
  {p | p.2.2 = 0 ∨ p.1 ∈ irrationals ∧ p.2.1 = 0}

private theorem closed_sheet : IsClosed sheet :=
  (isClosed_singleton.preimage (continuous_snd.comp continuous_snd)).union
    ((isClosed_irrationals.preimage continuous_fst).inter
      (isClosed_singleton.preimage (continuous_fst.comp continuous_snd)))

/-- An enumeration of the rationals. -/
def rat : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- A point in the ordinary plane for each rational column. -/
def joint (n : ℕ) : ℝ × ℝ := (rat n, n)

private theorem separated {m n : ℕ} (h : m ≠ n) : 1 ≤ dist (joint m) (joint n) := by
  rw [Prod.dist_eq]
  exact le_max_of_le_right (by simpa [joint] using Nat.pairwise_one_le_dist h)

private theorem closed_joints : IsClosed (range joint) := by
  apply Metric.isClosed_of_pairwise_le_dist zero_lt_one
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
  exact separated (fun e ↦ h (congrArg joint e))

/-- Two planar coordinates, distance to the attaching set, and a transverse coordinate. -/
abbrev Ambient := (ℝ × ℝ) × ℝ × ℝ

/-- The sheet in four coordinates. -/
def lower (p : sheet) : Ambient := ((toReal p.val.1, p.val.2.1), 0, p.val.2.2)

/-- The ordinary plane as the graph of distance to the attaching set. -/
def upper (p : ℝ × ℝ) : Ambient := (p, Metric.infDist p (range joint), 0)

/-- The union of the two images, given the final topology below. -/
structure Space where
  /-- Coordinates in four-dimensional Euclidean space. -/
  pos : Ambient
  /-- Each point comes from at least one sheet. -/
  mem : pos ∈ range lower ∪ range upper

/-- Include the sheet over the rational sequence space. -/
def left (p : sheet) : Space := ⟨lower p, Or.inl (mem_range_self p)⟩

/-- Include the ordinary plane. -/
def right (p : ℝ × ℝ) : Space := ⟨upper p, Or.inr (mem_range_self p)⟩

/-- Openness is tested on the two sheets. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (left ⁻¹' U) ∧ IsOpen (right ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, h.2.inter k.2⟩
  isOpen_sUnion _ h := by
    rw [preimage_sUnion, preimage_sUnion]
    exact ⟨isOpen_biUnion fun _ hU ↦ (h _ hU).1, isOpen_biUnion fun _ hU ↦ (h _ hU).2⟩

private theorem pos_injective : Function.Injective Space.pos := by
  rintro ⟨_, _⟩ ⟨_, _⟩ h
  cases h
  rfl

private theorem continuous_pos : Continuous Space.pos := by
  have hl : Continuous lower := by
    unfold lower
    exact ((continuous_toReal.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal))).prodMk
        (continuous_const.prodMk (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))
  have hu : Continuous upper :=
    continuous_id.prodMk ((Metric.continuous_infDist_pt _).prodMk continuous_const)
  exact continuous_def.mpr fun _ h ↦ ⟨h.preimage hl, h.preimage hu⟩

private theorem continuous_left : Continuous left := continuous_def.mpr fun _ h ↦ h.1

private theorem continuous_right : Continuous right := continuous_def.mpr fun _ h ↦ h.2

private theorem left_injective : Function.Injective left := by
  intro a b he
  have h : lower a = lower b := congrArg Space.pos he
  simp only [lower, Prod.mk.injEq, toReal.injective.eq_iff] at h
  exact Subtype.ext (Prod.ext h.1.1 (Prod.ext h.1.2 h.2.2))

private theorem right_injective : Function.Injective right :=
  fun _ _ he ↦ congrArg (fun x : Space ↦ x.pos.1) he

/-- The ordinary plane supplies two distinct points. -/
theorem nontrivial : Nontrivial Space :=
  ⟨right (0, 0), right (0, 1), right_injective.ne (by simp)⟩

/-- The coordinates give a continuous injection into a metric space. -/
theorem submetrizable : SubmetrizableSpace Space :=
  SubmetrizableSpace.of_injection continuous_pos pos_injective

private theorem covered (x : Space) : x ∈ range left ∪ range right := by
  rcases x.mem with ⟨a, ha⟩ | ⟨b, hb⟩
  · exact Or.inl ⟨a, pos_injective ha⟩
  · exact Or.inr ⟨b, pos_injective hb⟩

private theorem joint_coordinates {x : Space} (h : x ∈ range left ∩ range right) :
    ∃ n, x.pos = (joint n, 0, 0) := by
  obtain ⟨⟨a, ha⟩, ⟨b, rfl⟩⟩ := h
  have he : Metric.infDist b (range joint) = 0 := congrArg (fun z : Space ↦ z.pos.2.1) ha.symm
  obtain ⟨n, rfl⟩ := (closed_joints.mem_iff_infDist_zero (range_nonempty _)).mpr he
  exact ⟨n, Prod.ext rfl (Prod.ext he rfl)⟩

private theorem closed_on_joints {S : Set Space} (hs : S ⊆ range left ∩ range right) :
    IsClosed S := by
  have hc : IsClosed (Space.pos '' S) := by
    apply Metric.isClosed_of_pairwise_le_dist zero_lt_one
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
    obtain ⟨m, hm⟩ := joint_coordinates (hs hx)
    obtain ⟨n, hn⟩ := joint_coordinates (hs hy)
    rw [hm, hn, Prod.dist_eq]
    exact le_max_of_le_left (separated (fun e ↦ hxy (by rw [hm, hn, e])))
  simpa only [preimage_image_eq _ pos_injective] using hc.preimage continuous_pos

private theorem closed_iff {S : Set Space} :
    IsClosed S ↔ IsClosed (left ⁻¹' S) ∧ IsClosed (right ⁻¹' S) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, ← isOpen_compl_iff,
    ← preimage_compl, ← preimage_compl]
  exact Iff.rfl

private theorem closed_left : IsClosedMap left := by
  intro A ha
  refine closed_iff.mpr ⟨by rwa [preimage_image_eq _ left_injective], ?_⟩
  have h : IsClosed (left '' A ∩ range right) :=
    closed_on_joints (inter_subset_inter_left _ (image_subset_range left A))
  simpa only [preimage_inter, preimage_range, inter_univ] using h.preimage continuous_right

private theorem closed_right : IsClosedMap right := by
  intro A ha
  refine closed_iff.mpr ⟨?_, by rwa [preimage_image_eq _ right_injective]⟩
  have h : IsClosed (range left ∩ right '' A) :=
    closed_on_joints (inter_subset_inter_right _ (image_subset_range right A))
  simpa only [preimage_inter, preimage_range, univ_inter] using h.preimage continuous_left

private theorem compact_and_remainder {A : Type*} [TopologicalSpace A] [WeaklyLocallyCompactSpace A]
    {f : A → Space} (hc : Continuous f) (hi : Function.Injective f) (hf : IsClosedMap f)
    (x : Space) : ∃ K C : Set Space, IsCompact K ∧ IsClosed C ∧ x ∉ C ∧ range f ⊆ K ∪ C := by
  by_cases hx : x ∈ range f
  · obtain ⟨y, rfl⟩ := hx
    obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
    refine ⟨f '' K, f '' (interior K)ᶜ, hk.image hc, hf _ isOpen_interior.isClosed_compl,
      ?_, range_subset_iff.mpr fun z ↦ ?_⟩
    · rintro ⟨a, ha, he⟩
      exact ha (hi he ▸ mem_interior_iff_mem_nhds.mpr hy)
    · by_cases h : z ∈ interior K
      · exact Or.inl (mem_image_of_mem _ (interior_subset h))
      · exact Or.inr (mem_image_of_mem _ h)
  exact ⟨∅, range f, isCompact_empty, hf.isClosed_range, hx, subset_union_right⟩

/-- The images are closed locally compact pieces and the coordinate map
guarantees Hausdorffness. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have := T2Space.of_injective_continuous pos_injective continuous_pos
  have := closed_sheet.weaklyLocallyCompactSpace
  have : WeaklyLocallyCompactSpace Space := by
    constructor
    intro x
    obtain ⟨K, C, hk, hc, hx, hs⟩ := compact_and_remainder continuous_left left_injective
      closed_left x
    obtain ⟨L, D, hl, hd, hy, ht⟩ := compact_and_remainder continuous_right right_injective
      closed_right x
    refine ⟨K ∪ L, hk.union hl, Filter.mem_of_superset
      ((hc.union hd).isOpen_compl.mem_nhds (show x ∉ C ∪ D from not_or.mpr ⟨hx, hy⟩)) ?_⟩
    intro y hm
    rcases covered y with h | h
    · exact Or.inl ((hs h).resolve_right fun k ↦ hm (Or.inl k))
    · exact Or.inr ((ht h).resolve_right fun k ↦ hm (Or.inr k))
  infer_instance

private def column (x : RationalSequence) (t : ℝ) : Space :=
  left ⟨(x, t, 0), Or.inl rfl⟩

private theorem continuous_column (x : RationalSequence) : Continuous (column x) :=
  continuous_left.comp
    ((continuous_const.prodMk (continuous_id.prodMk continuous_const)).subtype_mk _)

private theorem continuous_level (t : ℝ) : Continuous (fun x ↦ column x t) :=
  continuous_left.comp
    ((continuous_id.prodMk (continuous_const.prodMk continuous_const)).subtype_mk _)

private theorem meet (n : ℕ) : column (toReal.symm (rat n)) n = right (joint n) := by
  apply pos_injective
  have he : Metric.infDist (joint n) (range joint) = 0 :=
    Metric.infDist_zero_of_mem (mem_range_self n)
  change ((toReal (toReal.symm (rat n)), (n : ℝ)), (0 : ℝ), (0 : ℝ)) =
    (joint n, Metric.infDist (joint n) (range joint), 0)
  rw [he, Equiv.apply_symm_apply]
  rfl

private def transverse (x : RationalSequence) (hx : x ∈ irrationals) (s : ℝ) : Space :=
  left ⟨(x, 0, s), Or.inr ⟨hx, rfl⟩⟩

private theorem continuous_transverse (x : RationalSequence) (hx : x ∈ irrationals) :
    Continuous (transverse x hx) :=
  continuous_left.comp
    ((continuous_const.prodMk (continuous_const.prodMk continuous_id)).subtype_mk _)

private theorem full_of_clopen {U : Set Space} (hu : IsClopen U) (h0 : right (0, 0) ∈ U) :
    U = univ := by
  have hr : ∀ p, right p ∈ U :=
    eq_univ_iff_forall.mp ((hu.preimage continuous_right).eq_univ ⟨_, h0⟩)
  have hq (q : ℚ) (t : ℝ) : column (toReal.symm q) t ∈ U := by
    obtain ⟨n, rfl⟩ := rat.surjective q
    have hm : column (toReal.symm (rat n)) n ∈ U := (meet n).symm ▸ hr _
    exact eq_univ_iff_forall.mp
      ((hu.preimage (continuous_column _)).eq_univ ⟨_, hm⟩) t
  have hl (x : RationalSequence) (t : ℝ) : column x t ∈ U := by
    have hs : range (fun q : ℚ ↦ toReal.symm q) ⊆ (fun z ↦ column z t) ⁻¹' U :=
      range_subset_iff.mpr (fun q ↦ hq q t)
    exact closure_minimal hs (hu.1.preimage (continuous_level t)) (dense_range_ratCast x)
  apply eq_univ_of_forall
  intro z
  rcases covered z with ⟨⟨⟨x, t, s⟩, h⟩, rfl⟩ | ⟨p, rfl⟩
  · change s = 0 ∨ x ∈ irrationals ∧ t = 0 at h
    rcases h with rfl | ⟨hx, rfl⟩
    · exact hl x t
    exact eq_univ_iff_forall.mp
      ((hu.preimage (continuous_transverse x hx)).eq_univ ⟨0, hl x 0⟩) s
  · exact hr p

/-- All rational columns meet the plane. Their closure contains every
column, and the transverse lines meet these columns. -/
theorem connected : PreconnectedSpace Space := by
  rw [preconnectedSpace_iff_clopen]
  intro U hu
  by_cases h : right (0, 0) ∈ U
  · exact Or.inr (full_of_clopen hu h)
  · have he := full_of_clopen hu.compl h
    exact Or.inl (eq_empty_of_forall_notMem fun x ↦ eq_univ_iff_forall.mp he x)

private def offAxis (x : RationalSequence) : Set Space :=
  {z | z.pos.1.1 = toReal x ∧ z.pos.2.2 ≠ 0}

private theorem open_offAxis (x : RationalSequence) : IsOpen (offAxis x) := by
  constructor
  · have he : left ⁻¹' offAxis x =
        {p : sheet | p.val.1 ∈ basicNhd x 0 ∧ p.val.2.2 ≠ 0} := by
      ext p
      change (toReal p.val.1 = toReal x ∧ p.val.2.2 ≠ 0) ↔ _
      constructor
      · rintro ⟨hh, hn⟩
        exact ⟨toReal.injective hh ▸ mem_basicNhd_self x 0, hn⟩
      · rintro ⟨hh, hn⟩
        have hs := (p.property.resolve_left hn).1
        exact ⟨congrArg toReal (show p.val.1 = x from
          basicNhd_inter_irrationals_subset _ _ ⟨hh, hs⟩), hn⟩
    rw [he]
    exact ((isOpen_basicNhd x 0).preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (isClosed_singleton.isOpen_compl.preimage
        (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))
  · have he : right ⁻¹' offAxis x = ∅ := eq_empty_of_forall_notMem fun _ h ↦ h.2 rfl
    rw [he]
    exact isOpen_empty

/-- A dense set would have to meet the nonzero part of each transverse line. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Space
  apply not_countable_irrationals
  apply (hc.image (fun z ↦ toReal.symm z.pos.1.1)).mono
  intro x hx
  obtain ⟨z, hz, hm⟩ := dense_iff_inter_open.mp hd _ (open_offAxis x)
    ⟨transverse x hx 1, rfl, one_ne_zero⟩
  exact ⟨z, hm, (congrArg toReal.symm hz.1).trans (toReal.symm_apply_apply x)⟩

end TopologyByExample.RationalSequenceBridges
