/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Sequences

/-!
# Adjoining a sequence that converges to every original point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A copy of the original space together with a row of isolated points. -/
inductive CofiniteRow (X : Type*)
  /-- A point of the original space. -/
  | base (x : X)
  /-- An isolated point. -/
  | dot (n : ℕ)

namespace CofiniteRow

variable {X : Type*}

instance : Nontrivial (CofiniteRow X) := ⟨dot 0, dot 1, by simp⟩

/-- Adjoining the row preserves countability. -/
theorem countable [Countable X] : Countable (CofiniteRow X) := by
  let f : CofiniteRow X → X ⊕ ℕ
    | base x => .inl x
    | dot n => .inr n
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

variable [TopologicalSpace X]

instance : TopologicalSpace (CofiniteRow X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x, base x ∈ U → ∀ᶠ n in atTop, dot n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1, fun x hx ↦ (ha.2 x hx.1).and (hb.2 x hx.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A ha ↦ (h A ha).1
    rintro x ⟨A, ha, hx⟩
    exact ((h _ ha).2 _ hx).mono fun _ hn ↦ subset_sUnion_of_mem ha hn

/-- The original space maps continuously into the extension. -/
theorem continuous_base : Continuous (base : X → CofiniteRow X) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- The original space is closed and carries its original topology. -/
theorem closed_base : IsClosedEmbedding (base : X → CofiniteRow X) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_base, fun _ _ ↦ base.inj, fun A ha ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ (show Function.Injective (base : X → CofiniteRow X)
      from fun _ _ ↦ base.inj)]
    exact ha.isOpen_compl
  exact fun _ _ ↦ Eventually.of_forall fun _ ⟨_, _, h⟩ ↦ by cases h

/-- The isolated row converges to each original point. -/
theorem tendsto_dot (x : X) : Tendsto dot atTop (𝓝 (base x)) :=
  tendsto_nhds.mpr fun _ h hx ↦ h.2 _ hx

/-- Every nonempty open set meets the row. -/
theorem dense_dot : Dense (range (dot : ℕ → CofiniteRow X)) := by
  rintro (x | n)
  · exact mem_closure_of_tendsto (tendsto_dot x) (.of_forall mem_range_self)
  exact subset_closure (mem_range_self n)

/-- The row is a countable dense set. -/
theorem separable : SeparableSpace (CofiniteRow X) :=
  ⟨range dot, countable_range _, dense_dot⟩

/-- Each isolated point is clopen even when the original space is not T₁. -/
theorem clopen_dot (n : ℕ) : IsClopen ({dot n} : Set (CofiniteRow X)) := by
  refine ⟨isOpen_compl_iff.mp ⟨by simp [preimage], fun _ _ ↦ ?_⟩,
    by simp [preimage], fun _ h ↦ by cases h⟩
  exact (eventually_gt_atTop n).mono fun _ h he ↦ h.ne' (dot.inj he)

/-- Singletons remain closed. -/
theorem t1 [T1Space X] : T1Space (CofiniteRow X) := by
  constructor
  rintro (x | n)
  · simpa using closed_base.isClosedMap _ (isClosed_singleton (x := x))
  exact (clopen_dot n).isClosed

/-- A connected set meeting the new row is a singleton. -/
theorem totallyDisconnected [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (CofiniteRow X) := by
  refine ⟨fun S _ hs ↦ ?_⟩
  by_cases h : ∃ n, dot n ∈ S
  · obtain ⟨n, hn⟩ := h
    exact subsingleton_singleton.anti (hs.subset_isClopen (clopen_dot n) ⟨_, hn, rfl⟩)
  have he : base '' (base ⁻¹' S) = S := by
    refine image_preimage_eq_of_subset ?_
    rintro (x | n) hx
    · exact mem_range_self _
    exact (h ⟨n, hx⟩).elim
  have ht := closed_base.isInducing.isPreconnected_image.mp (he.symm ▸ hs :
    IsPreconnected (base '' (base ⁻¹' S)))
  exact he ▸ ht.subsingleton.image base

/-- The original space inherits scatteredness. -/
theorem scattered_of_extension [ScatteredSpace (CofiniteRow X)] : ScatteredSpace X :=
  ScatteredSpace.of_injective closed_base.injective continuous_base

/-- Every continuous real function takes the same value at all original points. -/
theorem pseudocompact [Nonempty X] : PseudocompactSpace (CofiniteRow X) := by
  constructor
  intro f
  let a := Classical.arbitrary X
  have ht (x : X) := (f.continuous.tendsto _).comp (tendsto_dot x)
  have hc := (ht a).isCompact_insert_range
  have h : range f ⊆ insert (f (base a)) (range (f ∘ dot)) := by
    rintro _ ⟨x | n, rfl⟩
    · exact .inl (tendsto_nhds_unique (ht x) (ht a))
    exact .inr (mem_range_self _)
  exact ⟨hc.bddAbove.mono h, hc.bddBelow.mono h⟩

private theorem nhds_base (x : X) :
    𝓝 (base x) = map base (𝓝 x) ⊔ map dot atTop := by
  refine le_antisymm ?_ (sup_le (continuous_base.tendsto x) (tendsto_dot x))
  intro U h
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (show base ⁻¹' U ∈ 𝓝 x from h.1)
  let W := base '' V ∪ dot '' (dot ⁻¹' U)
  have hw : IsOpen W := by
    constructor
    · have he : base ⁻¹' W = V := by
        ext y
        simp [W]
      rwa [he]
    exact fun _ _ ↦ (show ∀ᶠ n in atTop, dot n ∈ U from h.2).mono
      fun _ hn ↦ Or.inr (mem_image_of_mem _ hn)
  exact mem_of_superset (hw.mem_nhds (Or.inl (mem_image_of_mem _ hx)))
    (union_subset (image_subset_iff.mpr hv) (image_preimage_subset _ _))

/-- A countable local basis remains countable after adjoining the row. -/
theorem firstCountable [FirstCountableTopology X] : FirstCountableTopology (CofiniteRow X) := by
  constructor
  rintro (x | n)
  · rw [nhds_base]
    infer_instance
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (clopen_dot n).isOpen]
  infer_instance

/-- A sequentially closed set containing infinitely many dots contains all original points. -/
theorem sequential [SequentialSpace X] : SequentialSpace (CofiniteRow X) := by
  refine ⟨fun S hs ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · exact (hs.preimage continuous_base.seqContinuous).isClosed.isOpen_compl
  intro x hx
  by_contra hn
  obtain ⟨φ, hm, hφ⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ n in atTop, dot n ∈ S from hn)
  exact hx (hs hφ ((tendsto_dot x).comp hm.tendsto_atTop))

/-- A point of the closure is approached either inside the copy or along the row. -/
theorem frechetUrysohn [FrechetUrysohnSpace X] : FrechetUrysohnSpace (CofiniteRow X) := by
  constructor
  rintro S (x | n) hx
  · by_cases h : ∀ᶠ n in atTop, dot n ∉ S
    · have hc : x ∈ closure (base ⁻¹' S) := by
        by_contra he
        have ha : Sᶜ ∈ 𝓝 (base x) := by
          rw [nhds_base]
          exact ⟨show (base ⁻¹' S)ᶜ ∈ 𝓝 x from
            mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds he)
            (compl_subset_compl.mpr subset_closure), h⟩
        exact (mem_closure_iff_nhds.mp hx _ ha).elim fun _ hy ↦ hy.1 hy.2
      obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hc
      exact ⟨base ∘ u, hu, (continuous_base.tendsto _).comp ht⟩
    obtain ⟨φ, hm, hφ⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, dot n ∈ S from h)
    exact ⟨dot ∘ φ, hφ, (tendsto_dot x).comp hm.tendsto_atTop⟩
  obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hx _ (clopen_dot n).isOpen rfl
  exact ⟨_, fun _ ↦ h, tendsto_const_nhds⟩

end CofiniteRow
end TopologyByExample
