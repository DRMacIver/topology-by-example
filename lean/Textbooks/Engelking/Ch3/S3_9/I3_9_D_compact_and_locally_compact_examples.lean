import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_9.I3_9_6
open Set Topology
namespace Engelking

universe u

section Helpers

/-- If every point of a space `Z` has a compact neighbourhood, then for every compactification `K` of `Z` the
image of `Z` is open in `K.Y`: a locally compact dense subspace of a Hausdorff space is open. -/
private lemma isOpen_range_of_compact_nbhds {Z : Type u} [TopologicalSpace Z] (K : Compactification Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsOpen (Set.range K.c) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨z, rfl⟩
  obtain ⟨N, hNc, hN⟩ := hloc z
  obtain ⟨V, hVN, hVo, hzV⟩ := mem_nhds_iff.1 hN
  obtain ⟨O, hO, hVpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hVo
  have hC : IsClosed (K.c '' N) := (hNc.image K.isEmbedding.continuous).isClosed
  refine ⟨O, ?_, hO, ?_⟩
  · intro y hy
    have hy' : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact mem_univ y
    have h1 : y ∈ closure (O ∩ Set.range K.c) := hO.inter_closure ⟨hy, hy'⟩
    have h2 : O ∩ Set.range K.c ⊆ K.c '' N := by
      rintro w ⟨hwO, a, rfl⟩
      have ha : a ∈ V := by
        rw [← hVpre]
        exact hwO
      exact ⟨a, hVN ha, rfl⟩
    have h3 : closure (O ∩ Set.range K.c) ⊆ K.c '' N := closure_minimal h2 hC
    obtain ⟨a, _, rfl⟩ := h3 h1
    exact ⟨a, rfl⟩
  · rw [← hVpre] at hzV
    exact hzV

/-- A Tychonoff space in which every point has a compact neighbourhood is Čech-complete. -/
private lemma isCechComplete_of_locally_compact_tychonoff {Z : Type u} [TopologicalSpace Z]
    (hZ : IsTychonoff Z) [LocallyCompactSpace Z] : IsCechComplete Z := by
  refine ⟨hZ, fun K => ?_⟩
  have hc : IsClosed K.remainder := by
    unfold Compactification.remainder
    exact (isOpen_range_of_compact_nbhds K (fun z => exists_compact_mem_nhds z)).isClosed_compl
  exact IsClosed.isFsigma hc

/-- If every point has an open neighbourhood with Hausdorff closure, the space is Hausdorff. -/
private lemma t2Space_of_closure_t2 {Z : Type u} [TopologicalSpace Z]
    (hloc : ∀ z : Z, ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ T2Space (closure U)) : T2Space Z := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hUo, hxU, hT2⟩ := hloc x
  by_cases hyK : y ∈ closure U
  · -- Separate `x`, `y` inside the Hausdorff closure, then push the separation out to `Z`.
    have hne : (⟨x, subset_closure hxU⟩ : closure U) ≠ ⟨y, hyK⟩ :=
      fun e => hxy (congrArg Subtype.val e)
    obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hne
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hA
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hB
    refine ⟨U ∩ O, O', hUo.inter hO, hO', ⟨hxU, hxA⟩, hyB, ?_⟩
    rw [Set.disjoint_left]
    rintro w ⟨hwU, hwO⟩ hwO'
    exact Set.disjoint_left.1 hAB
      (show (⟨w, subset_closure hwU⟩ : closure U) ∈ Subtype.val ⁻¹' O from hwO)
      (show (⟨w, subset_closure hwU⟩ : closure U) ∈ Subtype.val ⁻¹' O' from hwO')
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hyK, ?_⟩
    rw [Set.disjoint_left]
    intro w hwU hwc
    exact hwc (subset_closure hwU)

/-- A Hausdorff locally compact space is completely regular. -/
private lemma completelyRegular_of_t2_locallyCompact {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : CompletelyRegularSpace Z := by
  rw [completelyRegularSpace_iff_isOpen]
  intro x K hK hxK
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isCompact (isCompact_singleton (x := x))
    hK.isClosed_compl (Set.disjoint_singleton_left.2 (by simpa using hxK))
  refine ⟨fun y => ⟨f y, hfI y⟩, f.continuous.subtype_mk _, ?_, ?_⟩
  · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
  · intro y hy
    exact Subtype.ext (by simpa using hf1 hy)

/-- A Hausdorff locally compact space is Čech-complete. -/
private lemma isCechComplete_of_t2_locally_compact {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : IsCechComplete Z :=
  isCechComplete_of_locally_compact_tychonoff
    (isTychonoff_iff.2 ⟨inferInstance, completelyRegular_of_t2_locallyCompact⟩)

end Helpers

/-- Engelking 3.9.D.compact-and-locally-compact-examples. Every compact space is Čech-complete. -/
theorem isCechComplete_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) : IsCechComplete X := by
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 h
  have := hT2
  have := hC
  refine ⟨isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩, fun K => ?_⟩
  -- The image of the compact space `X` is compact, hence closed in `cX`; it is dense, so it is all of `cX`.
  have hcl : IsClosed (Set.range K.c) := by
    rw [← Set.image_univ]
    exact (isCompact_univ.image K.isEmbedding.continuous).isClosed
  have hrange : Set.range K.c = univ := by
    have h1 := hcl.closure_eq
    rw [K.dense.closure_range] at h1
    exact h1.symm
  have hrem : K.remainder = ∅ := by
    unfold Compactification.remainder
    rw [hrange, compl_univ]
  rw [hrem]
  exact IsClosed.isFsigma isClosed_empty

/-- Engelking 3.9.D.compact-and-locally-compact-examples. Every locally compact space is Čech-complete. -/
theorem isCechComplete_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : IsCechComplete X := by
  have hT2 : T2Space X := t2Space_of_closure_t2 (fun x => by
    obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
    exact ⟨U, hUo, hxU, (isCompactSpace_iff.1 hc).1⟩)
  have := hT2
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 h
  exact isCechComplete_of_t2_locally_compact

/-- Engelking 3.9.D.compact-and-locally-compact-examples. The space of all irrational numbers, with the
subspace topology from the real line, is Čech-complete. -/
theorem isCechComplete_irrationals : IsCechComplete {x : ℝ // Irrational x} := by
  -- The real line is Tychonoff and locally compact, hence Čech-complete.
  have hR : IsCechComplete ℝ :=
    isCechComplete_of_locally_compact_tychonoff (isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩)
  -- The irrationals are the complement of the countable set of rationals, hence a `G_δ` in `ℝ`.
  have hG : IsGδ {x : ℝ | Irrational x} := by
    have hset : {x : ℝ | Irrational x} = (Set.range ((↑) : ℚ → ℝ))ᶜ := by
      ext x
      simp [Irrational]
    rw [hset]
    exact (Set.countable_range _).isGδ_compl
  exact isCechComplete_of_isGdelta hR hG

/-- Engelking 3.9.D.compact-and-locally-compact-examples. The space of all irrational numbers, with the
subspace topology from the real line, is not locally compact. -/
theorem not_isLocallyCompactSpace_irrationals :
    ¬ IsLocallyCompactSpace {x : ℝ // Irrational x} := by
  intro h
  obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := h ⟨√2, irrational_sqrt_two⟩
  -- The image of the compact set `closure U` in `ℝ` is compact, hence closed.
  have hcpt : IsCompact (Subtype.val '' closure U) :=
    (isCompact_iff_compactSpace.2 hUc.2).image continuous_subtype_val
  have hclosed : IsClosed (Subtype.val '' closure U) := hcpt.isClosed
  -- `U` is the preimage of an open set `V` of `ℝ`.
  obtain ⟨V, hV, hUV⟩ := isOpen_induced_iff.mp hUo
  have hsub : V ∩ {x : ℝ | Irrational x} ⊆ Subtype.val '' closure U := by
    rintro y ⟨hyV, hy⟩
    have hmem : (⟨y, hy⟩ : {x : ℝ // Irrational x}) ∈ U := by
      rw [← hUV]
      exact hyV
    exact ⟨⟨y, hy⟩, subset_closure hmem, rfl⟩
  -- The irrationals are dense, so the open set `V` lies in the closure of its irrational points.
  have hVC : V ⊆ Subtype.val '' closure U :=
    (dense_irrational.open_subset_closure_inter hV).trans (closure_minimal hsub hclosed)
  -- The open set `V` contains a rational number.
  have hxV : √2 ∈ V := by
    have hx' := hxU
    rw [← hUV] at hx'
    exact hx'
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV _ hxV
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show √2 < √2 + ε by linarith)
  have hqV : (q : ℝ) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  -- That point of `V` lies in the image of `closure U`, so it is irrational: contradiction.
  obtain ⟨⟨y, hy⟩, -, hyq⟩ := hVC hqV
  exact Rat.not_irrational q (by rw [← hyq]; exact hy)

end Engelking
