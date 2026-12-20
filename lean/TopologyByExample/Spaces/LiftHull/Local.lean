/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Hull
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Small heights and fixed levels in the lift topology

All nonempty opens contain sufficiently low points, so any sequence of
heights tending to zero gives simultaneous convergence. In a single level,
however, uncountable sets of leaves give closure points that no countable
subset can detect.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

instance : Nonempty Point := by
  obtain ⟨q, _⟩ := exists_height_between (le_refl 0) (le_refl 1) zero_lt_one
  exact ⟨Point.leaf q 0⟩

/-- The height set of all points is bounded below by zero, as are all generator levels. -/
theorem Gen.level_nonneg (A : Gen) : 0 ≤ A.level := by
  by_contra! hn
  exact A.infinite ((A.limit _ (Iio_mem_nhds hn)).subset
    fun x hx ↦ ⟨hx, not_lt.mpr (height_pos x).le⟩)

/-- Every positive cutoff contains points. -/
theorem nonempty_below {b : ℝ} (hb : 0 < b) : {x | height x < b}.Nonempty := by
  obtain ⟨q, _, hq⟩ := exists_height_between (le_refl _) (min_le_right b 1) (lt_min hb zero_lt_one)
  exact ⟨Point.leaf q 0, hq.trans_le (min_le_left _ _)⟩

/-- There is a sequence of available heights tending to zero. -/
theorem exists_low_heights : ∃ q : ℕ → Height, Tendsto (fun n ↦ ((q n).val : ℝ)) atTop (𝓝 0) := by
  obtain ⟨a, _, ha, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  choose q hq hq' using fun n ↦ exists_height_between (le_refl 0) (min_le_right (a n) 1)
    (lt_min (ha n) zero_lt_one)
  exact ⟨q, tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (fun n ↦ (hq n).le) (fun n ↦ (hq' n).le.trans (min_le_left _ _))⟩

-- The topological results hold for an arbitrary admissible family.
set_option linter.concreteInstances false

variable [F : Family]

/-- Admissibility excludes descending generators of level zero. -/
theorem Gen.level_pos {A : Gen} (ha : A ∈ F.member) : 0 < A.level := by
  obtain ⟨x, hx⟩ := A.infinite.nonempty
  by_cases h : A.down = true
  · obtain ⟨B, _, hl, _⟩ := F.ok.witness A ha h x hx
    exact B.level_nonneg.trans_lt hl
  · have hle : height x ≤ A.level := by simpa [h] using A.side x hx
    exact (height_pos x).trans_le hle

/-- Low enough points miss the whole hull, including its primitive part. -/
theorem Gen.eventually_miss_hull {A : Gen} (ha : A ∈ F.member) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ x, height x < t → x ∉ hull A.carrier := by
  obtain ⟨b, hb, hb'⟩ := exists_between (Gen.level_pos ha)
  have hf := A.limit _ (Ioi_mem_nhds hb')
  have he : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ x ∈ {x ∈ A.carrier | height x ∉ Ioi b}, t < height x :=
    hf.eventually_all.mpr fun x _ ↦ Iio_mem_nhds (height_pos x)
  filter_upwards [he, Iio_mem_nhds hb] with t ht htb x hx h
  rcases mem_hull.mp h with h | h
  · exact (ht x ⟨h, not_lt.mpr (hx.trans htb).le⟩).not_ge hx.le
  · exact (A.lt_height_of_mem_desc h).not_ge (hx.trans (htb.trans hb')).le

/-- Every neighbourhood contains a positive height cutoff. -/
theorem exists_cutoff {U : Set Point} {x : Point} (hu : U ∈ 𝓝 x) :
    ∃ b : ℝ, 0 < b ∧ {y | height y < b} ⊆ U := by
  obtain ⟨_, ⟨a, L, P, hl, rfl⟩, ⟨ha, _⟩, hs⟩ := basis.mem_nhds_iff.mp hu
  have he : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ A ∈ L, ∀ y, height y < t → y ∉ hull A.carrier :=
    (eventually_all_finset L).mpr fun A hA ↦ Gen.eventually_miss_hull (hl A hA)
  have hp : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ y ∈ P, t < height y :=
    (eventually_all_finset P).mpr fun y _ ↦ Iio_mem_nhds (height_pos y)
  obtain ⟨u, _, hu, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  obtain ⟨n, hn, hn', h⟩ :=
    (ht.eventually (he.and (hp.and (Iio_mem_nhds ((height_pos x).trans ha))))).exists
  exact ⟨u n, hu n, fun y hy ↦ hs ⟨hy.trans h, fun A hA ↦ hn A hA y hy,
    fun he ↦ (hn' y he).not_ge hy.le⟩⟩

/-- All points are limits along any filter for which the heights tend to zero. -/
theorem tendsto_of_low {ι : Type*} {l : Filter ι} {u : ι → Point}
    (h : Tendsto (height ∘ u) l (𝓝 0)) (x : Point) : Tendsto u l (𝓝 x) := by
  intro S hs
  obtain ⟨b, hb, hb'⟩ := exists_cutoff hs
  exact mem_of_superset (h (Iio_mem_nhds hb)) fun _ hi ↦ hb' hi

/-- A single injective sequence converges to every point. -/
theorem exists_universal_sequence :
    ∃ u : ℕ → Point, Function.Injective u ∧ ∀ x, Tendsto u atTop (𝓝 x) := by
  obtain ⟨q, ht⟩ := exists_low_heights
  exact ⟨fun n ↦ Point.leaf (q n) n, fun _ _ h ↦
    Nat.cast_injective (R := ℝ) (Point.leaf.inj h).2, tendsto_of_low ht⟩

instance : HasNontrivialConvergentSequence Point where
  out := by
    obtain ⟨u, hu, h⟩ := exists_universal_sequence
    exact ⟨u, u 0, hu, h _⟩

instance : SeparableSpace Point where
  exists_countable_dense := by
    obtain ⟨u, _, h⟩ := exists_universal_sequence
    exact ⟨range u, countable_range _, fun x ↦ mem_closure_of_tendsto
      (h x) (Eventually.of_forall fun i ↦ mem_range_self i)⟩

instance : PreirreducibleSpace Point where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨u, _, h⟩ := exists_universal_sequence
    obtain ⟨n, hn, hn'⟩ := ((h x).eventually (hu.mem_nhds hx) |>.and
      ((h y).eventually (hv.mem_nhds hy))).exists
    exact ⟨u n, trivial, hn, hn'⟩

/-- Positive cutoffs tending to zero form a sequence of dense opens with empty intersection. -/
theorem not_baireSpace : ¬ BaireSpace Point := by
  intro h
  obtain ⟨a, _, ha, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let U (n : ℕ) := {x | height x < a n}
  have ho (n) : IsOpen (U n) := by
    simpa [basic, U] using open_basic (a n) ∅ ∅ (by simp)
  have hd (n) : Dense (U n) := (ho n).dense (nonempty_below (ha n))
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨n, hn⟩ := (ht.eventually (Iio_mem_nhds (height_pos x))).exists
  exact hn.not_ge (show height x < a n from mem_iInter.mp hx n).le

omit F in
private theorem height_tag (x : Point) : ∃ q : Height, height x = (q.val : ℝ) := by
  cases x with
  | leaf q | node q => exact ⟨q, rfl⟩

private theorem countable_omitted {x : Point} {U : Set Point} (hu : U ∈ 𝓝 x)
    {q : Height} (hq : height x = (q.val : ℝ)) :
    {t | Point.leaf q t ∉ U}.Countable := by
  obtain ⟨_, ⟨a, L, P, _, rfl⟩, ⟨ha, _⟩, hs⟩ := basis.mem_nhds_iff.mp hu
  have hc := P.finite_toSet.countable.union (L.finite_toSet.countable.biUnion
    (fun A _ ↦ A.countable))
  have hi : Function.Injective (Point.leaf q) := fun _ _ h ↦ (Point.leaf.inj h).2
  exact (hc.preimage hi).mono fun t ht ↦ by
    by_contra hn
    exact ht (hs ⟨hq.symm.trans_lt ha, fun A hA h ↦ hn (.inr (mem_iUnion₂.mpr ⟨A, hA, h⟩)),
      fun h ↦ hn (.inl h)⟩)

/-- Every nonempty countable intersection of opens is uncountable. -/
theorem not_countable_of_isGδ {S : Set Point} (hs : IsGδ S) (hn : S.Nonempty) :
    ¬ S.Countable := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨q, hq⟩ := height_tag x
  obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
  have hc := countable_iUnion fun i ↦ countable_omitted ((ho i).mem_nhds
    (mem_iInter.mp hx i)) hq
  have hi : Function.Injective (Point.leaf q) := fun _ _ h ↦ (Point.leaf.inj h).2
  intro h
  refine not_countable_univ (((h.preimage hi).union hc).mono fun t _ ↦ ?_)
  exact or_iff_not_imp_right.mpr fun h' ↦ mem_iInter.mpr fun i ↦
    Classical.byContradiction fun h ↦ h' (mem_iUnion.mpr ⟨i, h⟩)

/-- No point has a countable neighbourhood basis. -/
theorem not_countablyGenerated (x : Point) : ¬ IsCountablyGenerated (𝓝 x) := by
  intro h
  have hg : IsGδ ({x} : Set Point) := by
    obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    rw [← biInter_basis_nhds hb.toHasBasis]
    exact .biInter (to_countable {_i : ℕ | True}) fun n _ ↦ (hu n).2.isGδ
  exact not_countable_of_isGδ hg (singleton_nonempty _) (countable_singleton _)

/-- The lift space is nowhere first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Point := by
  intro h
  obtain ⟨x⟩ : Nonempty Point := inferInstance
  exact not_countablyGenerated x inferInstance

/-- Every point has uncountable tightness, witnessed by the points at its own height. -/
theorem punctured_level (x : Point) :
    let S := {y | height y = height x ∧ y ≠ x}
    x ∈ closure S ∧ ∀ C ⊆ S, C.Countable → x ∉ closure C := by
  obtain ⟨q, hq⟩ := height_tag x
  have hi : Function.Injective (Point.leaf q) := fun _ _ h ↦ (Point.leaf.inj h).2
  constructor
  · refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    have hc := (countable_omitted (ho.mem_nhds hu) hq).union
      ((countable_singleton x).preimage hi)
    obtain ⟨t, _, ht⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
    exact ⟨Point.leaf q t, Classical.byContradiction fun h ↦ ht (.inl h),
      hq.symm, fun h ↦ ht (.inr h)⟩
  intro C hs hc
  rcases C.finite_or_infinite with hf | hin
  · rw [hf.isClosed.closure_eq]
    exact fun h ↦ (hs h).2 rfl
  let A : Gen := {
    carrier := C
    level := height x
    down := false
    infinite := hin
    countable := hc
    limit := fun V hv ↦ finite_empty.subset fun _ h ↦ (h.2 ((hs h.1).1.symm ▸
      mem_of_mem_nhds hv)).elim
    side := fun _ h ↦ (hs h).1.le }
  have hsub : closure C ⊆ hull A.carrier :=
    closure_minimal (subset_hull _) (closed_hull (F.ok.up A rfl))
  intro h
  rcases mem_hull.mp (hsub h) with h | h
  · exact (hs h).2 rfl
  · exact (A.lt_height_of_mem_desc h).false

/-- The lift space fails countable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace Point := by
  intro h
  obtain ⟨x⟩ : Nonempty Point := inferInstance
  obtain ⟨C, hs, hc, hx⟩ := h.out _ _ (punctured_level x).1
  exact (punctured_level x).2 C hs hc hx

end TopologyByExample.LiftHull
