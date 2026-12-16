/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.WeakPPointDeletion
public import TopologyByExample.Operators.ConsolidatedPart01
import Mathlib.Topology.Piecewise

/-!
# A compact sequentially discrete KC space which is not Hausdorff

Collapse the spine `Y × {p}` in `Y × K` and take the one-point compactification.
For the concrete example, `Y` is the punctured Stone–Čech remainder obtained by
removing a weak P-point and `K` is the space of ultrafilters on the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollapsedSpine

variable {Y K : Type*} (y₀ : Y) (p : K)

/-- The quotient of `Y × K` collapsing `Y × {p}` to the representative `(y₀,p)`. -/
@[ext]
structure Space where
  /-- The first coordinate, normalised to `y₀` on the spine. -/
  base : Y
  /-- The second coordinate. -/
  height : K
  /-- The fibre over `p` is a singleton. -/
  spine : height = p → base = y₀

open Classical in
/-- The quotient map. -/
def collapse (z : Y × K) : Space y₀ p :=
  ⟨if z.2 = p then y₀ else z.1, z.2, fun h ↦ ite_eq_left h⟩

/-- The collapsed point. -/
def apex : Space y₀ p := ⟨y₀, p, fun _ ↦ rfl⟩

@[simp] theorem collapse_spine (y : Y) : collapse y₀ p (y, p) = apex y₀ p := by
  ext <;> simp [collapse, apex]

@[simp] theorem collapse_coords (z : Space y₀ p) : collapse y₀ p (z.base, z.height) = z := by
  ext
  · simp only [collapse]
    split
    · exact (z.spine ‹_›).symm
    · rfl
  · rfl

variable [TopologicalSpace Y] [TopologicalSpace K]

instance : TopologicalSpace (Space y₀ p) :=
  TopologicalSpace.coinduced (collapse y₀ p) inferInstance

/-- The collapse is continuous by the quotient topology. -/
theorem continuous_collapse : Continuous (collapse y₀ p) := continuous_coinduced_rng

/-- The height projection descends to the quotient. -/
theorem continuous_height : Continuous (Space.height : Space y₀ p → K) :=
  continuous_coinduced_dom.mpr continuous_snd

variable [TotallySeparatedSpace K]

/-- Away from `p`, a clopen neighbourhood of the specified height allows us to
recover the first coordinate by a continuous map on the entire quotient. -/
theorem exists_retraction (b : K) (hb : b ≠ p) :
    ∃ r : Space y₀ p → Y, Continuous r ∧ ∀ z, z.height = b → r z = z.base := by
  classical
  obtain ⟨U, hU, hbU, hpU⟩ := exists_isClopen_of_totally_separated hb
  refine ⟨fun z ↦ if z.height ∈ U then z.base else y₀, ?_, fun z hz ↦ ite_eq_left (hz ▸ hbU)⟩
  apply continuous_coinduced_dom.mpr
  have he : (fun z : Space y₀ p ↦ if z.height ∈ U then z.base else y₀) ∘ collapse y₀ p =
      fun z : Y × K ↦ if z.2 ∈ U then z.1 else y₀ := by
    funext z
    by_cases h : z.2 = p
    · simp [collapse, h, show p ∉ U from hpU]
    · simp [collapse, h]
  rw [he]
  apply Continuous.if _ continuous_fst continuous_const
  intro z hz
  exact ((hU.preimage (continuous_snd (X := Y))).frontier_eq.subset hz).elim

variable [T2Space Y] [T2Space K]

instance : T2Space (Space y₀ p) where
  t2 x z h := by
    by_cases he : x.height = z.height
    · have hn : x.height ≠ p := fun hp ↦ h (Space.ext
        ((x.spine hp).trans (z.spine (he.symm.trans hp)).symm) he)
      obtain ⟨r, hr, hrb⟩ := exists_retraction y₀ p x.height hn
      apply separated_by_continuous hr
      rw [hrb x rfl, hrb z he.symm]
      exact fun h' ↦ h (Space.ext h' he)
    · exact separated_by_continuous (continuous_height y₀ p) he

instance [SequentiallyDiscreteSpace Y] [SequentiallyDiscreteSpace K] :
    SequentiallyDiscreteSpace (Space y₀ p) where
  eventually_eq_of_tendsto u z hu := by
    have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      (((continuous_height y₀ p).tendsto z).comp hu)
    by_cases hp : z.height = p
    · filter_upwards [he] with n hn
      exact Space.ext (((u n).spine (hn.trans hp)).trans (z.spine hp).symm) hn
    · obtain ⟨r, hr, hrb⟩ := exists_retraction y₀ p z.height hp
      have hr' := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
        ((hr.tendsto z).comp hu)
      filter_upwards [he, hr'] with n hn hn'
      exact Space.ext (((hrb _ hn).symm.trans hn').trans (hrb _ rfl)) hn

variable [CompactSpace K]

/-- If countable subsets of the base have compact closure, the same holds on the quotient. -/
theorem omegaBounded (hb : ∀ s : Set Y, s.Countable → IsCompact (closure s))
    (s : Set (Space y₀ p)) (hs : s.Countable) : IsCompact (closure s) := by
  have hc := ((hb _ (hs.image Space.base)).prod (isCompact_univ (X := K))).image
    (continuous_collapse y₀ p)
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  intro z hz
  exact ⟨(z.base, z.height), ⟨subset_closure (mem_image_of_mem _ hz), trivial⟩,
    collapse_coords _ _ z⟩

variable [CountablyCompactSpace Y]

omit [T2Space Y] [T2Space K] [CompactSpace K] in
/-- A compact neighbourhood of the apex would project along countably many slices
to a finite compact cover of the base. -/
theorem not_weaklyLocallyCompactSpace (hn : ¬CompactSpace Y)
    (b : ℕ → K) (hb : ∀ n, b n ≠ p) (hp : p ∈ closure (range b)) :
    ¬WeaklyLocallyCompactSpace (Space y₀ p) := by
  intro h
  obtain ⟨A, hA, ha⟩ := exists_compact_mem_nhds (apex y₀ p)
  let U (n : ℕ) := {y : Y | collapse y₀ p (y, b n) ∈ interior A}
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_interior.preimage ((continuous_collapse y₀ p).comp
      (continuous_id.prodMk continuous_const))
  have hcov : univ ⊆ ⋃ n, U n := by
    intro y _
    have ht : Continuous (fun k ↦ collapse y₀ p (y, k)) :=
      (continuous_collapse y₀ p).comp (continuous_const.prodMk continuous_id)
    have hm : collapse y₀ p (y, p) ∈ interior A := by
      rw [collapse_spine]
      exact mem_interior_iff_mem_nhds.mpr ha
    obtain ⟨k, hk, n, rfl⟩ := mem_closure_iff.mp hp _
      (isOpen_interior.preimage ht) hm
    exact mem_iUnion.mpr ⟨n, hk⟩
  obtain ⟨t, ht⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover ho hcov
  choose r hr he using fun n ↦ exists_retraction y₀ p (b n) (hb n)
  have heq : univ = ⋃ n ∈ t, r n '' A := by
    refine Subset.antisymm (ht.trans ?_) (subset_univ _)
    refine iUnion₂_mono fun n _ y hy ↦ ⟨collapse y₀ p (y, b n), interior_subset hy, ?_⟩
    rw [he n _ rfl]
    simp [collapse, hb n]
  apply hn
  rw [← isCompact_univ_iff, heq]
  exact t.isCompact_biUnion fun n _ ↦ hA.image (hr n)

omit [T2Space Y] [T2Space K] [CompactSpace K] in
/-- The compactification is not Hausdorff, by failure of local compactness at the apex. -/
theorem not_t2Space_onePoint (hn : ¬CompactSpace Y)
    (b : ℕ → K) (hb : ∀ n, b n ≠ p) (hp : p ∈ closure (range b)) :
    ¬T2Space (OnePoint (Space y₀ p)) :=
  fun _ ↦ not_weaklyLocallyCompactSpace y₀ p hn b hb hp
    weaklyLocallyCompactSpace_of_t2Space_onePoint

variable [LocallyCompactSpace Y]

omit [CountablyCompactSpace Y] in
/-- The quotient topology is compactly generated, so the compactification is KC. -/
theorem kcSpace_onePoint : KCSpace (OnePoint (Space y₀ p)) := by
  have : CompactlyGeneratedSpace (Space y₀ p) :=
    compactlyGeneratedSpace_of_coinduced (continuous_collapse y₀ p) rfl
  have : KCSpace (Space y₀ p) := kcSpace_of_t2Space
  exact kcSpace_onePoint_of_compactlyGeneratedSpace

/-- Each sequence visits some compact part of the quotient infinitely often, so the point
at infinity adds no nontrivial convergent sequences. -/
theorem sequentiallyDiscreteSpace_onePoint [SequentiallyDiscreteSpace Y]
    [SequentiallyDiscreteSpace K] : SequentiallyDiscreteSpace (OnePoint (Space y₀ p)) := by
  apply sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact
  intro v
  obtain ⟨y, _, hy⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    CountablyCompactSpace.isCountablyCompact_univ (Space.base ∘ v)
    (.of_forall fun _ ↦ trivial)
  obtain ⟨A, hA, ha⟩ := exists_compact_mem_nhds y
  have hc := (hA.prod (isCompact_univ (X := K))).image (continuous_collapse y₀ p)
  refine ⟨_, hc.isClosed, hc, (mapClusterPt_iff_frequently.mp hy A ha).mono ?_⟩
  intro n hn
  exact ⟨((v n).base, (v n).height), ⟨hn, trivial⟩, collapse_coords _ _ _⟩

/-- A representative of the collapsed fibre in the punctured remainder. -/
def chosen : WeakPPointDeletion := Classical.arbitrary _

/-- The quotient using the punctured remainder and the Stone–Čech space of the naturals. -/
abbrev QuotientSpace := Space chosen DoubleUltrafilter.point

/-- The compact KC example. -/
abbrev Compactification := OnePoint QuotientSpace

/-- The deleted point from the base prevents local compactness at the apex. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace QuotientSpace :=
  not_weaklyLocallyCompactSpace _ _ WeakPPointDeletion.not_compactSpace pure
    (fun n he ↦ DoubleUltrafilter.point_notMem_range_pure ⟨n, he⟩) (denseRange_pure _)

/-- Countable sets in the quotient have compact closure. -/
theorem omegaBounded_quotient (s : Set QuotientSpace) (hs : s.Countable) :
    IsCompact (closure s) :=
  omegaBounded _ _ WeakPPointDeletion.omegaBounded s hs

/-- The example is compact. -/
theorem compactSpace : CompactSpace Compactification := inferInstance

/-- Every compact subset of the example is closed. -/
theorem kcSpace : KCSpace Compactification := kcSpace_onePoint _ _

/-- The example fails the Hausdorff property. -/
theorem not_t2Space : ¬T2Space Compactification :=
  fun _ ↦ not_weaklyLocallyCompact weaklyLocallyCompactSpace_of_t2Space_onePoint

/-- Every convergent sequence is eventually equal to its limit. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Compactification := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact sequentiallyDiscreteSpace_onePoint_of_omegaBounded omegaBounded_quotient

/-- Infinity is in the closure of the quotient but not of any countable part of it. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Compactification :=
  not_countablyTightSpace_onePoint_of_omegaBounded omegaBounded_quotient
    fun _ ↦ not_weaklyLocallyCompact inferInstance

end TopologyByExample.CollapsedSpine
