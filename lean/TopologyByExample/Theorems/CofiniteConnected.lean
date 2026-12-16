/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Connectedness of the cofinite-point extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real function agrees with its value at the new point
outside a countable set. -/
theorem countable_range (f : C(CofinitePoint X, ℝ)) : (range f).Countable := by
  have h := countable_compl_ker (((f.continuous.tendsto point).mono_left cofinite_le).le_comap)
  rw [ker_comap, ker_nhds] at h
  refine ((h.image f).insert (f point)).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases he : f x = f point
  · exact Or.inl he
  exact Or.inr ⟨x, he, rfl⟩

/-- On these extensions connectedness forces every real-valued continuous function
to be constant. -/
theorem stronglyConnected [PreconnectedSpace (CofinitePoint X)] :
    StronglyConnectedSpace (CofinitePoint X) where
  apply_eq_apply f x y :=
    (countable_range f).isTotallyDisconnected _ subset_rfl (isPreconnected_range f.continuous)
      (mem_range_self x) (mem_range_self y)

/-- The original space is dense when infinite. -/
theorem dense_base [Infinite X] : DenseRange (base : X → CofinitePoint X) := by
  intro x
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨a, ha⟩ := trace_nonempty ho ⟨x, hx⟩
  exact ⟨base a, ha, mem_range_self _⟩

/-- Adding the point preserves connectedness for infinite spaces. -/
theorem preconnected [Infinite X] [PreconnectedSpace X] :
    PreconnectedSpace (CofinitePoint X) := by
  rw [preconnectedSpace_iff_univ, ← (dense_base (X := X)).closure_range]
  exact (isPreconnected_range openEmbedding.continuous).closure

/-- An isolated old point stays isolated. -/
theorem isolated [HasIsolatedPoint X] : HasIsolatedPoint (CofinitePoint X) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨base x, by simpa using openEmbedding.isOpenMap _ hx⟩

/-- In the infinite case every isolated point comes from the old space. -/
theorem reflectIsolated [Infinite X] (h : HasIsolatedPoint (CofinitePoint X)) :
    HasIsolatedPoint X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨a, ha⟩ := trace_nonempty hx (singleton_nonempty x)
  rw [← show base a = x from ha] at hx
  exact ⟨a, by simpa [Set.preimage_singleton] using openEmbedding.continuous.isOpen_preimage _ hx⟩

/-- The singleton consisting of the extra point is closed. -/
theorem hasClosedPoint : HasClosedPoint (CofinitePoint X) :=
  ⟨point, isOpen_compl_iff.mp ⟨by
    rw [show base ⁻¹' ({point}ᶜ : Set (CofinitePoint X)) = univ by ext; simp]
    exact isOpen_univ, by simp⟩⟩

/-- The countable chain condition is unchanged. -/
theorem ccc_iff :
    (∀ S : Set (Set (CofinitePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  refine ⟨ccc_of_isOpenEmbedding openEmbedding, fun h S hs hd ↦ ?_⟩
  have hc := countable_setOf_preimage_nonempty_of_ccc openEmbedding.continuous h
    (fun s h ↦ (hs s h).1) hd
  refine (hc.insert {point}).mono fun s h ↦ ?_
  by_cases hx : (base ⁻¹' s).Nonempty
  · exact Or.inr ⟨h, hx⟩
  left
  have eq (x : CofinitePoint X) (hxs : x ∈ s) : x = point := by
    cases x with
    | point => rfl
    | base x => exact (hx ⟨x, hxs⟩).elim
  obtain ⟨x, hxs⟩ := (hs _ h).2
  exact Subset.antisymm (fun x hx ↦ eq x hx) (singleton_subset_iff.mpr (eq x hxs ▸ hxs))

private theorem sep_of_range {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [SeparableSpace A] {f : A → B} (hf : Continuous f) (hs : (range f)ᶜ.Subsingleton) :
    SeparableSpace B := by
  apply isSeparable_univ_iff.mp
  rw [← union_compl_self (range f)]
  exact (isSeparable_range hf).union hs.countable.isSeparable

omit [TopologicalSpace X] in
private theorem small_complement : (range (base : X → CofinitePoint X))ᶜ.Subsingleton := by
  rintro (_ | x) hx (_ | y) hy <;> simp_all

/-- The countable dense set only needs one more point. -/
theorem separable_iff : SeparableSpace (CofinitePoint X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ openEmbedding.separableSpace, fun _ ↦
    sep_of_range openEmbedding.continuous small_complement⟩

/-- Hereditary separability is unchanged. -/
theorem hereditarilySeparable_iff :
    HereditarilySeparableSpace (CofinitePoint X) ↔ HereditarilySeparableSpace X := by
  constructor
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : S → CofinitePoint X := fun x ↦ base x.val
    have he : IsEmbedding f := openEmbedding.isEmbedding.comp IsEmbedding.subtypeVal
    have := h.out (range f)
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr inferInstance
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : (base ⁻¹' S) → S := fun x ↦ ⟨base x.val, x.property⟩
    have := h.out (base ⁻¹' S)
    refine sep_of_range (f := f)
      ((openEmbedding.continuous.comp continuous_subtypeVal).subtype_mk _) ?_
    have mem (x : S) (hx : x ∈ (range f)ᶜ) : x.val ∈ (range base)ᶜ := by
      rintro ⟨a, ha⟩
      exact hx ⟨⟨a, show base a ∈ S by rw [ha]; exact x.property⟩, Subtype.ext ha⟩
    exact fun x hx y hy ↦ Subtype.ext (small_complement (mem x hx) (mem y hy))

/-- An arbitrary subspace consists of a subspace of the original space
and at most one extra point. -/
theorem hereditarilyLindelof_iff :
    HereditarilyLindelofSpace (CofinitePoint X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    exact ⟨fun S _ ↦ openEmbedding.isEmbedding.isLindelof_iff.mpr
      (HereditarilyLindelofSpace.isLindelof _)⟩
  intro h
  refine ⟨fun S _ ↦ ?_⟩
  have ht := (HereditarilyLindelofSpace.isLindelof (base ⁻¹' S)).image openEmbedding.continuous
  have he : S = base '' (base ⁻¹' S) ∪ (S ∩ {point}) := by
    ext x
    cases x <;> simp
  rw [he]
  exact ht.union ((finite_singleton _).subset inter_subset_right).isCompact.isLindelof

/-- With no isolated points in a T₁ space, no nonempty open set is finite.
Thus there is no clopen piece avoiding the new point. -/
theorem preconnected_of_no_isolated [T1Space X] (h : ¬ HasIsolatedPoint X) :
    PreconnectedSpace (CofinitePoint X) := by
  have empty (S : Set (CofinitePoint X)) (hs : IsClopen S) (hp : point ∉ S) : S = ∅ := by
    have hf : S.Finite := by simpa using hs.compl.isOpen.2 hp
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    apply eq_empty_iff_forall_notMem.mpr
    rintro (_ | x) hx
    · exact hp hx
    have ho := hs.isOpen.sdiff (hf.sdiff (t := {base x})).isClosed
    rw [sdiff_sdiff_right_self, inter_eq_self_of_subset_right (singleton_subset_iff.mpr hx)] at ho
    exact h ⟨x, by simpa [Set.preimage_singleton] using
      openEmbedding.continuous.isOpen_preimage _ ho⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases hp : point ∈ S
  · exact Or.inr (compl_empty_iff.mp (empty _ hs.compl (not_not.mpr hp)))
  exact Or.inl (empty S hs hp)

/-- Every injection of the naturals into the extension tends to its added point. -/
theorem tendsto_point {f : ℕ → CofinitePoint X} (hf : Function.Injective f) :
    Tendsto f atTop (𝓝 point) := by
  rw [← Nat.cofinite_eq_atTop]
  exact hf.tendsto_cofinite.mono_right cofinite_le

/-- The new point always admits injective sequences in the infinite case. -/
theorem hasSequence [Infinite X] : HasNontrivialConvergentSequence (CofinitePoint X) :=
  let e := Infinite.natEmbedding X
  let hi := (openEmbedding (X := X)).injective.comp e.injective
  ⟨base ∘ e, point, hi, tendsto_point hi⟩

private theorem point_seq {A : Set (CofinitePoint X)} (ha : point ∈ closure A) :
    point ∈ seqClosure A := by
  rcases A.finite_or_infinite with h | h
  · have he : A = ⋃ a ∈ A, ({a} : Set (CofinitePoint X)) := by ext; simp
    rw [he, h.closure_biUnion] at ha
    obtain ⟨x, hx⟩ := mem_iUnion.mp ha
    obtain ⟨hxA, hx⟩ := mem_iUnion.mp hx
    exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds.mono_right
      (specializes_iff_mem_closure.mpr hx)⟩
  let e := h.natEmbedding A
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    tendsto_point (Subtype.val_injective.comp e.injective)⟩

/-- Every closure point can be reached by a sequence exactly when this holds on the base. -/
theorem frechet_iff : FrechetUrysohnSpace (CofinitePoint X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ openEmbedding.isEmbedding.isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  rintro A (_ | x) hx
  · exact point_seq hx
  have ht : x ∈ closure (base ⁻¹' A) :=
    openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨base ∘ u, hu, (openEmbedding.continuous.tendsto x).comp hlim⟩

/-- Countable tightness is unchanged. -/
theorem tight_iff : CountablyTightSpace (CofinitePoint X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    rw [openEmbedding.isEmbedding.closure_eq_preimage_closure_image] at hx
    obtain ⟨C, hC, hc, hx⟩ := h.out _ _ hx
    refine ⟨base ⁻¹' C,
      (preimage_mono hC).trans (preimage_image_eq _ (openEmbedding (X := X)).injective).subset,
      hc.preimage (openEmbedding (X := X)).injective, ?_⟩
    exact openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  intro h
  constructor
  rintro A (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ⟨range u, range_subset_iff.mpr hu, Set.countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C, hC, hc, hx⟩ := h.out (base ⁻¹' A) x
    (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)
  exact ⟨base '' C, image_subset_iff.mpr hC, hc.image _,
    image_closure_subset_closure_image openEmbedding.continuous ⟨x, hx, rfl⟩⟩

/-- The cofinite-point extension preserves and reflects sequentiality. -/
theorem sequential_iff : SequentialSpace (CofinitePoint X) ↔ SequentialSpace X := by
  constructor
  · intro h
    constructor
    intro A ha
    have hc : IsSeqClosed (insert point (base '' A)) := by
      intro u x hu hx
      cases x with
      | point => exact mem_insert _ _
      | base x =>
        obtain ⟨N, hN⟩ := eventually_atTop.1
          (hx.eventually (openEmbedding.isOpen_range.eventually_mem (mem_range_self x)))
        have step (n : ℕ) : ∃ a ∈ A, base a = u (n + N) := by
          rcases hu (n + N) with e | e
          · obtain ⟨y, hy⟩ := hN (n + N) (by omega)
            exact (show base y ≠ point by simp) (hy.trans e) |>.elim
          exact e
        choose v hv he using step
        have ht : Tendsto v atTop (𝓝 x) := by
          rw [openEmbedding.isEmbedding.isInducing.tendsto_nhds_iff]
          simpa only [Function.comp_def, he] using hx.comp (tendsto_add_atTop_nat N)
        exact Or.inr ⟨x, ha hv ht, rfl⟩
    have he : base ⁻¹' insert point (base '' A) = A := by
      ext x
      simp
    exact he ▸ hc.isClosed.preimage openEmbedding.continuous
  intro h
  constructor
  intro A ha
  rw [← closure_subset_iff_isClosed]
  rintro (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ha hu ht
  have hc := (ha.preimage openEmbedding.continuous.seqContinuous).isClosed
  exact hc.closure_subset (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)

/-- The new point is isolated over a finite space. -/
theorem isolatedPoint_of_finite (h : Finite X) : HasIsolatedPoint (CofinitePoint X) := by
  have : Finite (CofinitePoint X) := finite_iff.mpr h
  refine ⟨point, ?_, fun _ ↦ Set.toFinite _⟩
  rw [show base ⁻¹' ({point} : Set (CofinitePoint X)) = ∅ by ext; simp]
  exact isOpen_empty

end TopologyByExample.CofinitePoint
