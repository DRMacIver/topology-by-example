/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Tail

/-!
# Category and fixed points in the finite-support cube with a vertex

Each nonempty open set meets every neighbourhood of the vertex. In the old open
Hausdorff part any two distinct points have disjoint open neighbourhoods. These
two facts, together with the closedness of points, force every map moving the
vertex to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.PilotTail

open Space

instance : Nonempty Y := ⟨⟨0, by simp⟩⟩

instance : Nonempty Space := ⟨vertex⟩

instance : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    cases x with
    | vertex => simp [show pt ⁻¹' ({vertex} : Set Space) = ∅ by ext; simp]
    | pt y =>
      obtain ⟨n, hn⟩ := exists_E y
      refine ⟨?_, fun _ ↦ ⟨n, ?_⟩⟩
      · rw [preimage_compl, show pt ⁻¹' ({pt y} : Set Space) = {y} by ext; simp]
        exact isClosed_singleton.isOpen_compl
      · rintro z hz h
        exact hz (pt_injective h ▸ hn)

/-- A finite-coordinate level is a closed subspace of the Hilbert cube. -/
theorem isCompact_E (n : ℕ) : IsCompact (E n) := by
  rw [Subtype.isCompact_iff]
  have he : Subtype.val '' E n = ⋂ i : ℕ, ⋂ _ : n ≤ i, {x : ℕ → I | x i = 0} := by
    ext f
    simp only [mem_iInter, mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hx
    · intro h
      have hf : (support f).Finite :=
        (finite_lt_nat n).subset fun i hi ↦ lt_of_not_ge fun hn ↦ hi (h i hn)
      exact ⟨⟨f, hf⟩, h, rfl⟩
  rw [he]
  exact (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const).isCompact

/-- A neighbourhood of the vertex leaves at most a finite-coordinate cube to cover. -/
instance : CompactSpace Space where
  isCompact_univ := by
    classical
    rw [isCompact_iff_finite_subcover]
    intro ι U ho hu
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hu (mem_univ vertex))
    obtain ⟨n, hn⟩ := ((isOpen_iff _).mp (ho j)).2 hj
    obtain ⟨t, ht⟩ := ((isCompact_E n).image isOpenEmbedding_pt.continuous).elim_finite_subcover
      U ho (fun x _ ↦ hu (mem_univ x))
    refine ⟨insert j t, fun x _ ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    cases x with
    | vertex => exact Or.inl hj
    | pt x =>
      by_cases hx : x ∈ E n
      · exact Or.inr (ht (mem_image_of_mem _ hx))
      · exact Or.inl (hn x hx)

instance : SecondCountableTopology Y :=
  secondCountableTopology_induced Y (ℕ → I) Subtype.val

/-- The old basis and the countably many tails form a countable basis. -/
instance : SecondCountableTopology Space := by
  let B := image pt '' countableBasis Y ∪ range (fun n ↦ (pt '' E n)ᶜ)
  have hb : IsTopologicalBasis B := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ (⟨v, hv, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpenEmbedding_pt.isOpenMap _ (isOpen_of_mem_countableBasis hv)
      · exact isOpen_tail n
    · intro x U hx hu
      cases x with
      | vertex =>
        obtain ⟨n, hn⟩ := ((isOpen_iff _).mp hu).2 hx
        refine ⟨(pt '' E n)ᶜ, Or.inr (mem_range_self n), by simp, ?_⟩
        rintro (_ | ⟨y⟩) hy
        · exact hx
        · exact hn y (fun h ↦ hy (mem_image_of_mem _ h))
      | pt x =>
        obtain ⟨V, hv, hV, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
          (show x ∈ pt ⁻¹' U from hx) (hu.preimage isOpenEmbedding_pt.continuous)
        exact ⟨_, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hV, image_subset_iff.mpr hs⟩
  exact hb.secondCountableTopology
    (((countable_countableBasis _).image _).union (countable_range _))

/-- Adding a distant nonzero coordinate leaves the point finitely supported. -/
def bump (x : Y) (n : ℕ) : Y :=
  ⟨update x.val n 1, (x.property.insert n).subset fun i hi ↦ by
    rcases eq_or_ne i n with rfl|h
    · exact Or.inl rfl
    · exact Or.inr (by simpa [mem_support, update_of_ne h] using hi)⟩

/-- A sequence tending to x in the ordinary part. -/
theorem tendsto_bump (x : Y) : Tendsto (bump x) atTop (𝓝 x) := by
  rw [IsEmbedding.subtypeVal.tendsto_nhds_iff, tendsto_pi_nhds]
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (update_of_ne hn.ne _ _).symm

/-- The same sequence tends to the new vertex. -/
theorem tendsto_bump_vertex (x : Y) : Tendsto (fun n ↦ pt (bump x n)) atTop (𝓝 vertex) := by
  rw [tendsto_nhds]
  intro U ho hx
  obtain ⟨k, hk⟩ := ((isOpen_iff _).mp ho).2 hx
  filter_upwards [eventually_ge_atTop k] with n hn
  refine hk _ (fun h ↦ ?_)
  have he := h n hn
  simp [bump] at he

/-- Every point and the vertex have a common convergent sequence. -/
theorem shared_sequence (x : Space) :
    ∃ a : ℕ → Space, Tendsto a atTop (𝓝 x) ∧ Tendsto a atTop (𝓝 vertex) := by
  cases x with
  | vertex => exact ⟨fun _ ↦ vertex, tendsto_const_nhds, tendsto_const_nhds⟩
  | pt x => exact ⟨_, isOpenEmbedding_pt.continuous.continuousAt.tendsto.comp
      (tendsto_bump x), tendsto_bump_vertex x⟩

/-- Every neighbourhood of the vertex meets every nonempty open set. -/
theorem meet {U V : Set Space} {x : Space} (hu : IsOpen U) (hx : x ∈ U)
    (hv : IsOpen V) (ha : vertex ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨a, h, h'⟩ := shared_sequence x
  obtain ⟨n, hU, hV⟩ := ((h.eventually (hu.mem_nhds hx)).and
    (h'.eventually (hv.mem_nhds ha))).exists
  exact ⟨a n, hU, hV⟩


/-- Moving the vertex into the Hausdorff part forces the map to be constant. -/
theorem constant_of_moves_vertex {f : Space → Space} (hf : Continuous f) (y : Y)
    (hy : f vertex = pt y) (x : Space) : f x = pt y := by
  have dichotomy (z : Space) : f z = vertex ∨ f z = pt y := by
    cases hz : f z with
    | vertex => exact Or.inl rfl
    | pt w =>
      right
      by_contra h
      obtain ⟨U, V, hu, hv, hw, hvy, hd⟩ :=
        t2_separation (show w ≠ y from fun he ↦ h (congrArg pt he))
      have hu' := isOpenEmbedding_pt.isOpenMap _ hu
      have hv' := isOpenEmbedding_pt.isOpenMap _ hv
      obtain ⟨a, ha, hb⟩ := meet (hu'.preimage hf)
        (show z ∈ f ⁻¹' (pt '' U) by rw [mem_preimage, hz]; exact mem_image_of_mem _ hw)
        (hv'.preimage hf)
        (show vertex ∈ f ⁻¹' (pt '' V) by rw [mem_preimage, hy]; exact mem_image_of_mem _ hvy)
      exact (disjoint_left.mp (disjoint_image_of_injective pt_injective hd)) ha hb
  rcases dichotomy x with h|h
  · obtain ⟨a, ha, hb⟩ := meet
      ((isClosed_singleton (x := pt y)).isOpen_compl.preimage hf)
      (show x ∈ f ⁻¹' {pt y}ᶜ by simp [h])
      ((isClosed_singleton (x := vertex)).isOpen_compl.preimage hf)
      (show vertex ∈ f ⁻¹' {vertex}ᶜ by simp [hy])
    exact ((dichotomy a).elim hb ha).elim
  · exact h

/-- The finite-support space with a vertex has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  cases he : f vertex with
  | vertex => exact ⟨vertex, he⟩
  | pt y => exact ⟨pt y, constant_of_moves_vertex hf y he _⟩

/-- The image of each finite-coordinate cube is nowhere dense. -/
theorem nowhereDense_E (n : ℕ) : IsNowhereDense (pt '' E n) := by
  rw [(isOpen_compl_iff.mp (isOpen_tail n)).isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨z, hz, hz'⟩ := meet isOpen_interior hx (isOpen_tail n) (by simp)
  exact hz' (interior_subset hz)

/-- The vertex is also nowhere dense. -/
theorem nowhereDense_vertex : IsNowhereDense ({vertex} : Set Space) := by
  rw [isClosed_singleton.isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain rfl : x = vertex := interior_subset hx
  obtain ⟨z, hz, hz'⟩ := meet isOpenEmbedding_pt.isOpen_range
    (mem_range_self (f := pt) (Classical.ofNonempty : Y)) isOpen_interior hx
  obtain ⟨y, rfl⟩ := hz
  exact Space.noConfusion (show pt y = vertex from interior_subset hz')

/-- A countable union of nowhere dense sets covers the space. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  refine IsMeagre.mono ?_ (nowhereDense_vertex.isMeagre.union
    (isMeagre_iUnion fun n ↦ (nowhereDense_E n).isMeagre))
  rintro (_ | ⟨x⟩) _
  · exact Or.inl rfl
  · obtain ⟨n, hn⟩ := exists_E x
    exact Or.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩)

/-- A nonempty meagre space is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Space :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty meagre

end TopologyByExample.PilotTail
