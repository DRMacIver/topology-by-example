/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.CofiniteLayer
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness

/-!
# Properties of the cofinite layer extension

In Deklan Webster's construction the closed copy detects compactness. It also
detects saturation and the way-below relation on nested open sets. Consequently
coherence, local compactness and core-compactness are all preserved and reflected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteLayer

universe u v

variable {X : Type u} {Y : Type v}

/-- The trace of an enlarged set recovers the original set. -/
theorem trace_enlarge (A : Set X) :
    old ⁻¹' (enlarge A : Set (CofiniteLayer X Y)) = A := by
  ext
  simp [enlarge]

variable [TopologicalSpace X]

/-- A fresh point is closed regardless of the separation properties of the original space. -/
theorem isClosed_fresh (y : Y) : IsClosed ({fresh y} : Set (CofiniteLayer X Y)) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, Or.inr ?_⟩ <;> simp [preimage]

/-- Every fresh point is minimal in the specialisation preorder. -/
theorem eq_of_specLE_fresh {z : CofiniteLayer X Y} {y : Y} (h : SpecLE z (fresh y)) :
    z = fresh y := by
  rwa [SpecLE, (isClosed_fresh _).closure_eq, mem_singleton_iff] at h

/-- Every fresh point is maximal in the specialisation preorder. -/
theorem eq_of_fresh_specLE {z : CofiniteLayer X Y} {y : Y} (h : SpecLE (fresh y) z) :
    z = fresh y := by
  cases z with
  | old x =>
    have hm := specLE_iff_forall_isOpen.mp h _ (open_enlarge isOpen_empty)
      (Or.inr (mem_range_self y))
    simp [enlarge] at hm
  | fresh _ => exact (eq_of_specLE_fresh h).symm

/-- The original space has the induced specialisation preorder. -/
theorem specLE_old_iff {x y : X} :
    SpecLE (old x : CofiniteLayer X Y) (old y) ↔ SpecLE x y := by
  rw [specLE_iff_specializes, specLE_iff_specializes, closed_old.isInducing.specializes_iff]

/-- The T₀ axiom passes in both directions. -/
theorem t0Space_iff : T0Space (CofiniteLayer X Y) ↔ T0Space X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).isEmbedding.t0Space, fun _ ↦ ?_⟩
  apply (t0Space_iff_inseparable _).mpr
  rintro (x | y) (z | w) h
  · exact congrArg old (closed_old.isInducing.inseparable_iff.mp h).eq
  · exact eq_of_specLE_fresh (specLE_iff_specializes.mpr h.symm.specializes)
  · exact (eq_of_specLE_fresh (specLE_iff_specializes.mpr h.specializes)).symm
  · exact eq_of_specLE_fresh (specLE_iff_specializes.mpr h.symm.specializes)

/-- The T₁ axiom passes in both directions. -/
theorem t1Space_iff : T1Space (CofiniteLayer X Y) ↔ T1Space X :=
  ⟨fun _ ↦ (closed_old (Y := Y)).isEmbedding.t1Space, fun _ ↦ inferInstance⟩

/-- Local closedness of singletons passes in both directions. -/
theorem tdSpace_iff : TDSpace (CofiniteLayer X Y) ↔ TDSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h ↦ ⟨?_⟩⟩
  · simpa [preimage] using
      (h.isLocallyClosed_singleton (old x)).preimage closed_old.continuous
  rintro (x | y)
  · simpa using (h.isLocallyClosed_singleton x).image
      (closed_old (Y := Y)).isInducing closed_old.isClosed_range.isLocallyClosed
  · exact (isClosed_fresh _).isLocallyClosed

/-- A set is saturated exactly when its old trace is saturated. -/
theorem saturated_iff (K : Set (CofiniteLayer X Y)) :
    IsSaturated K ↔ IsSaturated (old ⁻¹' K) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  refine ⟨fun h x hx y hy ↦ h _ hx _ (hy.map closed_old.continuous), ?_⟩
  rintro h (x | y) hx z hz
  · cases z with
    | old w => exact h _ hx _ (specLE_old_iff.mp hz)
    | fresh _ => cases eq_of_specLE_fresh hz
  · exact (eq_of_fresh_specLE hz).symm ▸ hx

/-- Coherence passes in both directions, without a separation assumption. -/
theorem coherentSpace_iff : CoherentSpace (CofiniteLayer X Y) ↔ CoherentSpace X := by
  constructor
  · intro h
    refine ⟨fun A B ha hsa hb hsb ↦ ?_⟩
    have hc := h.isCompact_inter (enlarge A) (enlarge B)
      ((compact_iff _).mpr (by rwa [trace_enlarge]))
      ((saturated_iff _).mpr (by rwa [trace_enlarge]))
      ((compact_iff _).mpr (by rwa [trace_enlarge]))
      ((saturated_iff _).mpr (by rwa [trace_enlarge]))
    simpa only [preimage_inter, trace_enlarge] using (compact_iff _).mp hc
  · intro h
    refine ⟨fun A B ha hsa hb hsb ↦ (compact_iff _).mpr ?_⟩
    exact h.isCompact_inter _ _ ((compact_iff _).mp ha) ((saturated_iff _).mp hsa)
      ((compact_iff _).mp hb) ((saturated_iff _).mp hsb)

/-- The Lindelöf property of a subset is determined by the old trace. -/
theorem lindelof_iff (S : Set (CofiniteLayer X Y)) :
    IsLindelof S ↔ IsLindelof (old ⁻¹' S) := by
  refine ⟨closed_old.isLindelof_preimage, fun h ↦ ?_⟩
  have he : old '' (old ⁻¹' S) ∪ fresh '' (fresh ⁻¹' S) = S := by
    ext z
    cases z <;> simp
  exact he ▸ (h.image closed_old.continuous).union (compact_fresh _).isLindelof

/-- The extension is Lindelöf exactly when the original space is. -/
theorem lindelofSpace_iff : LindelofSpace (CofiniteLayer X Y) ↔ LindelofSpace X := by
  rw [← isLindelof_univ_iff, lindelof_iff, preimage_univ, isLindelof_univ_iff]

/-- Hereditary Lindelöfness passes in both directions. -/
theorem hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (CofiniteLayer X Y) ↔ HereditarilyLindelofSpace X := by
  refine ⟨fun _ ↦ ⟨fun S _ ↦ ?_⟩, fun _ ↦ ⟨fun S _ ↦ ?_⟩⟩
  · exact (closed_old (Y := Y)).isEmbedding.isLindelof_iff.mpr
      (HereditarilyLindelofSpace.isLindelof _)
  · exact (lindelof_iff _).mpr (HereditarilyLindelofSpace.isLindelof _)

/-- The extension is Noetherian exactly when the original space is. -/
theorem noetherianSpace_iff :
    NoetherianSpace (CofiniteLayer X Y) ↔ NoetherianSpace X :=
  ⟨fun _ ↦ (closed_old (Y := Y)).isInducing.noetherianSpace,
    fun _ ↦ noetherianSpace_iff_isCompact.mpr fun _ ↦
      (compact_iff _).mpr (NoetherianSpace.isCompact _)⟩

/-- Countable compactness passes in both directions. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (CofiniteLayer X Y) ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff (E := X),
    (closed_old (Y := Y)).isEmbedding.isCountablyCompact_iff, image_univ]
  refine ⟨fun _ ↦ closed_old.isClosed_range.isCountablyCompact, fun h ↦ ⟨?_⟩⟩
  have he : range old ∪ fresh '' (univ : Set Y) = (univ : Set (CofiniteLayer X Y)) := by
    ext z
    cases z <;> simp
  exact he ▸ h.union (compact_fresh _).isCountablyCompact

/-- A countable compact cover can be enlarged one member at a time. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (CofiniteLayer X Y) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).sigmaCompactSpace, fun h ↦ ?_⟩
  obtain ⟨K, hc, he⟩ := h.isSigmaCompact_univ
  refine ⟨fun n ↦ enlarge (K n), fun n ↦ (compact_iff _).mpr (by rw [trace_enlarge]; exact hc n),
    eq_univ_of_forall ?_⟩
  rintro (x | y)
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, K n)
    exact mem_iUnion.mpr ⟨n, Or.inl (mem_image_of_mem _ hn)⟩
  · exact mem_iUnion.mpr ⟨0, Or.inr (mem_range_self y)⟩

/-- A neighbourhood of an original point extends to one in the enlarged space. -/
theorem enlarge_mem_nhds {x : X} {N : Set X} (hn : N ∈ 𝓝 x) :
    enlarge N ∈ 𝓝 (old x : CofiniteLayer X Y) := by
  obtain ⟨V, hvn, hv, hx⟩ := mem_nhds_iff.mp hn
  exact mem_of_superset ((open_enlarge hv).mem_nhds (Or.inl (mem_image_of_mem _ hx)))
    (union_subset_union (image_mono hvn) subset_rfl)

/-- Restrict an enlargement to a neighbourhood without changing its old trace. -/
theorem compact_enlarge_inter {K : Set X} {U : Set (CofiniteLayer X Y)}
    (hk : IsCompact K) (hku : K ⊆ old ⁻¹' U) : IsCompact (enlarge K ∩ U) := by
  rwa [compact_iff, preimage_inter, trace_enlarge, inter_eq_self_of_subset_left hku]

/-- Local compactness passes in both directions. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (CofiniteLayer X Y) ↔ LocallyCompactSpace X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).locallyCompactSpace, fun h ↦ ⟨?_⟩⟩
  intro z U hu
  cases z with
  | old x =>
    obtain ⟨K, hk, hku, hc⟩ := h.local_compact_nhds x _
      (closed_old.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, inter_mem (enlarge_mem_nhds hk) hu, inter_subset_right,
      compact_enlarge_inter hc hku⟩
  | fresh y =>
    exact ⟨_, inter_mem ((open_enlarge isOpen_empty).mem_nhds (Or.inr (mem_range_self y))) hu,
      inter_subset_right, compact_enlarge_inter isCompact_empty (empty_subset _)⟩

/-- Existence of a compact neighbourhood at every point passes in both directions. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (CofiniteLayer X Y) ↔ WeaklyLocallyCompactSpace X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).weaklyLocallyCompactSpace, fun _ ↦ ⟨?_⟩⟩
  rintro (x | y)
  · obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
    exact ⟨_, (compact_iff _).mpr (by rw [trace_enlarge]; exact hk), enlarge_mem_nhds hm⟩
  · exact ⟨_, (compact_iff _).mpr (by rw [trace_enlarge]; exact isCompact_empty),
      (open_enlarge isOpen_empty).mem_nhds (Or.inr (mem_range_self y))⟩

/-- Having a basis of compact open sets passes in both directions. -/
theorem prespectralSpace_iff :
    PrespectralSpace (CofiniteLayer X Y) ↔ PrespectralSpace X := by
  refine ⟨fun _ ↦ PrespectralSpace.of_isClosedEmbedding _ (closed_old (Y := Y)), fun h ↦ ⟨?_⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun z U hz hu ↦ ?_
  cases z with
  | old x =>
    obtain ⟨K, ⟨ho, hc⟩, hx, hku⟩ :=
      h.isTopologicalBasis.exists_subset_of_mem_open hz hu.1
    exact ⟨_, ⟨(open_enlarge ho).inter hu, compact_enlarge_inter hc hku⟩,
      ⟨Or.inl (mem_image_of_mem _ hx), hz⟩, inter_subset_right⟩
  | fresh y =>
    exact ⟨_, ⟨(open_enlarge isOpen_empty).inter hu,
      compact_enlarge_inter isCompact_empty (empty_subset _)⟩,
      ⟨Or.inr (mem_range_self y), hz⟩, inter_subset_right⟩

/-- On nested pairs the old traces detect the way-below relation. -/
theorem wayBelowOpen_iff {V U : Set (CofiniteLayer X Y)} (hvu : V ⊆ U) :
    WayBelowOpen V U ↔ WayBelowOpen (old ⁻¹' V) (old ⁻¹' U) := by
  refine ⟨fun h ↦ ⟨preimage_mono hvu, fun S ho hc ↦ ?_⟩, below_of_trace hvu⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨W, hw⟩
  · exact ⟨∅, subset_rfl, finite_empty, (preimage_mono hvu).trans hc⟩
  have hcov : U ⊆ ⋃₀ (enlarge '' S) := by
    rintro (x | y) hz
    · obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (hc hz)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ ha, Or.inl (mem_image_of_mem _ hx)⟩
    · exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, Or.inr (mem_range_self y)⟩
  obtain ⟨F, hf, hfin, hcov'⟩ := h.2 _ (by
    rintro _ ⟨A, ha, rfl⟩
    exact open_enlarge (ho _ ha)) hcov
  refine ⟨(preimage old) '' F, ?_, hfin.image _, ?_⟩
  · rintro _ ⟨A, ha, rfl⟩
    obtain ⟨B, hb, rfl⟩ := hf ha
    rwa [trace_enlarge]
  · intro x hx
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hcov' hx)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ ha, hm⟩

/-- Core-compactness passes in both directions. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (CofiniteLayer X Y) ↔ CoreCompactSpace X := by
  refine ⟨fun h ↦ ⟨fun U hu x hx ↦ ?_⟩, fun _ ↦ inferInstance⟩
  obtain ⟨V, hv, hm, hw⟩ := h.exists_wayBelowOpen _ (open_enlarge hu) (old x)
    (Or.inl (mem_image_of_mem _ hx))
  refine ⟨_, hv.1, hm, ?_⟩
  simpa only [trace_enlarge] using (wayBelowOpen_iff hw.1).mp hw

section Infinite

variable [Infinite Y]

/-- Every two nonempty open sets meet on the added layer. -/
theorem hyperconnected : PreirreducibleSpace (CofiniteLayer X Y) := by
  refine PreirreducibleSpace.of_forall_nonempty_inter fun _ _ hu hv hn hm ↦ ?_
  obtain ⟨y, hy⟩ := ((misses_finite hu hn).union (misses_finite hv hm)).exists_notMem
  exact ⟨fresh y, by_contra fun h ↦ hy (Or.inl h), by_contra fun h ↦ hy (Or.inr h)⟩

/-- A disjoint family of nonempty open sets has at most one member. -/
theorem ccc : ∀ S : Set (Set (CofiniteLayer X Y)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let : PreirreducibleSpace (CofiniteLayer X Y) := hyperconnected
  intro S ho hd
  apply Set.Subsingleton.countable
  intro U hu V hv
  by_contra h
  obtain ⟨z, hz, hz'⟩ := nonempty_preirreducible_inter (ho U hu).1 (ho V hv).1
    (ho U hu).2 (ho V hv).2
  exact Set.disjoint_left.mp (hd hu hv h) hz hz'

/-- Any countably infinite set of fresh points is dense. -/
theorem separable : SeparableSpace (CofiniteLayer X Y) := by
  let f : ℕ ↪ Y := Infinite.natEmbedding Y
  refine ⟨_, (countable_range f).image fresh, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨y, hy, hm⟩ := (infinite_range_of_injective f.injective).exists_notMem_finite
    (misses_finite hu hn)
  exact ⟨fresh y, by_contra hm, mem_image_of_mem _ hy⟩

/-- No point has dense closure in the extension. -/
theorem not_quasiSober : ¬ QuasiSober (CofiniteLayer X Y) := by
  intro h
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  obtain ⟨x, hx⟩ := h.sober ⟨⟨fresh y, mem_univ _⟩, hyperconnected.isPreirreducible_univ⟩
    isClosed_univ
  have he (w : Y) : x = fresh w :=
    eq_of_fresh_specLE (show fresh w ∈ closure {x} by rw [hx]; exact mem_univ _)
  exact hyz (fresh.inj ((he y).symm.trans (he z)))

/-- The nonempty open subsets of the added layer form a filtered family with empty intersection. -/
theorem not_wellFilteredSpace : ¬ WellFilteredSpace (CofiniteLayer X Y) := by
  intro h
  let : PreirreducibleSpace (CofiniteLayer X Y) := hyperconnected
  let F := {U : Set (CofiniteLayer X Y) | IsOpen U ∧ U.Nonempty ∧ old ⁻¹' U = ∅}
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have hd : enlarge ∅ ∈ F :=
    ⟨open_enlarge isOpen_empty, ⟨fresh y, Or.inr (mem_range_self y)⟩, trace_enlarge _⟩
  have hdir : DirectedOn (· ⊇ ·) F := by
    rintro U ⟨hu, hn, he⟩ V ⟨hv, hm, _⟩
    exact ⟨_, ⟨hu.inter hv, nonempty_preirreducible_inter hu hv hn hm,
      by rw [preimage_inter, he, empty_inter]⟩, inter_subset_left, inter_subset_right⟩
  have hc : ∀ U ∈ F, IsCompact U ∧ IsSaturated U := by
    rintro U ⟨hu, _, he⟩
    exact ⟨(compact_iff U).mpr (he.symm ▸ isCompact_empty), IsOpen.isSaturated hu⟩
  have he : ⋂₀ F ⊆ ∅ := by
    rintro (x | z) hx
    · have := hx _ hd
      simp [enlarge] at this
    · have ho := (open_enlarge (X := X) isOpen_empty).inter (isClosed_fresh z).isOpen_compl
      have hn := nonempty_preirreducible_inter hd.1 (isClosed_fresh z).isOpen_compl hd.2.1
        (by obtain ⟨w, hw⟩ := exists_ne z; exact ⟨fresh w, fun h ↦ hw (fresh.inj h)⟩)
      exact (hx _ ⟨ho, hn, by rw [preimage_inter, trace_enlarge, empty_inter]⟩).2 rfl
  obtain ⟨_, hu, hs⟩ := h.exists_subset_of_sInter_subset F ⟨_, hd⟩ hdir hc ∅ isOpen_empty he
  exact (hu.2.1.mono hs).ne_empty rfl

/-- A fresh singleton is Scott-open but is not open. -/
theorem not_scottTopologySpace : ¬ ScottTopologySpace (CofiniteLayer X Y) := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have ho : IsOpen ({fresh y} : Set (CofiniteLayer X Y)) := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · rintro _ rfl _ hz
      exact eq_of_fresh_specLE hz
    · rintro D ⟨d, hd⟩ _ _ hs rfl
      exact ⟨d, hd, eq_of_specLE_fresh (hs.1 d hd)⟩
  obtain ⟨z, hz⟩ := ((misses_finite ho (singleton_nonempty _)).insert y).exists_notMem
  exact hz (Or.inr fun e ↦ hz (Or.inl (fresh.inj e)))

end Infinite

section Uncountable

variable [Uncountable Y]

/-- A countable intersection of nonempty open sets contains a fresh point outside any singleton. -/
theorem exists_fresh_iInter_ne (f : ℕ → Set (CofiniteLayer X Y))
    (ho : ∀ n, IsOpen (f n)) (hn : ∀ n, (f n).Nonempty) (z : CofiniteLayer X Y) :
    ∃ y : Y, fresh y ≠ z ∧ fresh y ∈ ⋂ n, f n := by
  have hi : Function.Injective (fresh : Y → CofiniteLayer X Y) := fun _ _ h ↦ fresh.inj h
  have hc := ((countable_singleton z).preimage hi).union
    (countable_iUnion fun n ↦ (misses_finite (ho n) (hn n)).countable)
  have hne : ∀ {S : Set Y}, S.Countable → ∃ y, y ∉ S := fun {S} h ↦
    (ne_univ_iff_exists_notMem S).mp (fun e ↦ not_countable_univ (e ▸ h))
  obtain ⟨y, hy⟩ := hne hc
  exact ⟨y, fun h ↦ hy (Or.inl h), mem_iInter.mpr fun n ↦
    by_contra fun h ↦ hy (Or.inr (mem_iUnion.mpr ⟨n, h⟩))⟩

/-- No singleton is a countable intersection of open sets. -/
theorem not_gdelta_singleton (z : CofiniteLayer X Y) : ¬ IsGδ ({z} : Set (CofiniteLayer X Y)) := by
  intro h
  obtain ⟨f, ho, he⟩ := h.eq_iInter_nat
  have hz : z ∈ ⋂ n, f n := he ▸ mem_singleton z
  obtain ⟨y, hy, hm⟩ := exists_fresh_iInter_ne f ho (fun n ↦ ⟨z, mem_iInter.mp hz n⟩) z
  exact hy (he.symm ▸ hm : fresh y ∈ ({z} : Set (CofiniteLayer X Y)))

/-- The extension fails the countable pseudocharacter condition. -/
theorem not_gdeltaPoints : ¬ ∀ z : CofiniteLayer X Y, IsGδ ({z} : Set (CofiniteLayer X Y)) :=
  fun h ↦ not_gdelta_singleton (fresh (Classical.arbitrary Y)) (h _)

/-- No countable local basis at a fresh point can omit every other fresh point. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology (CofiniteLayer X Y) := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨U, hu, hb⟩ :=
    (nhds_basis_opens (fresh y : CofiniteLayer X Y)).exists_antitone_subbasis
  obtain ⟨z, hz, hm⟩ := exists_fresh_iInter_ne U (fun n ↦ (hu n).2)
    (fun n ↦ ⟨_, (hu n).1⟩) (fresh y)
  obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp ((isClosed_fresh z).isOpen_compl.mem_nhds
    (show fresh y ∈ ({fresh z}ᶜ : Set (CofiniteLayer X Y)) from Ne.symm hz))
  exact hn (mem_iInter.mp hm n) rfl

omit [TopologicalSpace X] in
/-- The fresh points witness uncountability. -/
theorem not_countable : ¬ Countable (CofiniteLayer X Y) := fun _ ↦
  (not_countable_iff.mpr (inferInstance : Uncountable Y)) (Function.Injective.countable
    (show Function.Injective (fresh : Y → CofiniteLayer X Y) from fun _ _ h ↦ fresh.inj h))

end Uncountable

/-- The new points are incomparable with the old ones, so they add no directed limits. -/
theorem dSpace_iff : DSpace (CofiniteLayer X Y) ↔ DSpace X := by
  constructor
  · intro h
    refine ⟨t0Space_iff.mp h.t0, fun D hn hd ↦ ?_⟩
    have hd' : DirectedOn SpecLE (old '' D : Set (CofiniteLayer X Y)) := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
      exact ⟨old z, mem_image_of_mem _ hz, specLE_old_iff.mpr hxz, specLE_old_iff.mpr hyz⟩
    obtain ⟨s, hs, hm⟩ := h.exists_lub_and_mem_closure _ (hn.image _) hd'
    rw [closed_old.closure_image_eq] at hm
    obtain ⟨z, hz, rfl⟩ := hm
    refine ⟨z, ⟨fun _ hx ↦ specLE_old_iff.mp (hs.1 _ (mem_image_of_mem _ hx)), ?_⟩, hz⟩
    intro x hx
    apply (specLE_old_iff (Y := Y)).mp
    apply hs.2
    rintro _ ⟨y, hy, rfl⟩
    exact specLE_old_iff.mpr (hx _ hy)
  · intro h
    refine ⟨t0Space_iff.mpr h.t0, fun D hn hd ↦ ?_⟩
    by_cases hf : ∃ y, fresh y ∈ D
    · obtain ⟨y, hy⟩ := hf
      refine ⟨fresh y, ⟨?_, fun z hz ↦ hz _ hy⟩, subset_closure hy⟩
      intro x hx
      obtain ⟨z, _, hxz, hyz⟩ := hd _ hx _ hy
      exact eq_of_fresh_specLE hyz ▸ hxz
    have ho : ∀ z ∈ D, ∃ x, old x = z := by
      rintro (x | y) hz
      · exact ⟨x, rfl⟩
      · exact (hf ⟨y, hz⟩).elim
    obtain ⟨w, hw⟩ := hn
    obtain ⟨a, rfl⟩ := ho _ hw
    have hd' : DirectedOn SpecLE (old ⁻¹' D) := by
      intro x hx y hy
      obtain ⟨z, hz, hxz, hyz⟩ := hd (old x) hx (old y) hy
      obtain ⟨b, rfl⟩ := ho z hz
      exact ⟨b, hz, specLE_old_iff.mp hxz, specLE_old_iff.mp hyz⟩
    obtain ⟨s, hs, hm⟩ := h.exists_lub_and_mem_closure _ ⟨a, hw⟩ hd'
    refine ⟨old s, ⟨?_, ?_⟩, ?_⟩
    · intro z hz
      obtain ⟨x, rfl⟩ := ho z hz
      exact specLE_old_iff.mpr (hs.1 _ hz)
    · rintro (x | y) hx
      · exact specLE_old_iff.mpr (hs.2 x fun _ hz ↦ specLE_old_iff.mp (hx _ hz))
      · cases eq_of_specLE_fresh (hx _ hw)
    · exact (closure_mono (image_preimage_subset old D))
        (image_closure_subset_closure_image closed_old.continuous (mem_image_of_mem old hm))

/-- An injective sequence of fresh points tends to every point. -/
theorem tendsto_fresh {f : ℕ → Y} (hf : Function.Injective f) (z : CofiniteLayer X Y) :
    Tendsto (fresh ∘ f) atTop (𝓝 z) := by
  intro N hn
  obtain ⟨U, hsub, ho, hz⟩ := mem_nhds_iff.mp hn
  apply atTop_le_cofinite
  exact ((misses_finite ho ⟨z, hz⟩).preimage hf.injOn).subset
    (compl_subset_compl.mpr (preimage_mono hsub))

/-- The same sequence converges to two distinct fresh points. -/
theorem not_uniqueSequentialLimits [Infinite Y] :
    ¬ UniqueSequentialLimitsSpace (CofiniteLayer X Y) := by
  intro h
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  have ht := tendsto_fresh (X := X) (Infinite.natEmbedding Y).injective
  exact hyz (fresh.inj (h.eq_of_tendsto (ht (fresh y)) (ht (fresh z))))

/-- Maps to spaces with unique sequential limits are constant. -/
theorem constant_of_continuous [Infinite Y] {Z : Type*} [TopologicalSpace Z]
    [UniqueSequentialLimitsSpace Z] {f : CofiniteLayer X Y → Z} (hf : Continuous f)
    (x y : CofiniteLayer X Y) : f x = f y := by
  have ht (z : CofiniteLayer X Y) :=
    (hf.tendsto z).comp (tendsto_fresh (Infinite.natEmbedding Y).injective z)
  exact UniqueSequentialLimitsSpace.eq_of_tendsto (ht x) (ht y)

/-- The added layer supplies a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence [Infinite Y] :
    HasNontrivialConvergentSequence (CofiniteLayer X Y) := by
  let e := Infinite.natEmbedding Y
  exact ⟨_, fresh (e 0), (fun _ _ h ↦ e.injective (fresh.inj h)), tendsto_fresh e.injective _⟩

/-- Every closure point either comes from the old closure or is already a sequence limit. -/
theorem closure_cases {S : Set (CofiniteLayer X Y)} {z : CofiniteLayer X Y}
    (hz : z ∈ closure S) : z ∈ seqClosure S ∨ z ∈ old '' closure (old ⁻¹' S) := by
  rcases (fresh ⁻¹' S).finite_or_infinite with hf | hi
  · have hc : IsClosed (fresh '' (fresh ⁻¹' S) : Set (CofiniteLayer X Y)) := by
      rw [image_eq_iUnion]
      exact hf.isClosed_biUnion fun y _ ↦ isClosed_fresh y
    have hsub : S ⊆ old '' (old ⁻¹' S) ∪ fresh '' (fresh ⁻¹' S) := by
      rintro (x | y) h
      exacts [Or.inl ⟨x, h, rfl⟩, Or.inr ⟨y, h, rfl⟩]
    have hm := closure_mono hsub hz
    rw [closure_union, hc.closure_eq, closed_old.closure_image_eq] at hm
    exact hm.elim Or.inr fun h ↦ Or.inl (subset_seqClosure (image_preimage_subset _ _ h))
  · let e := hi.natEmbedding _
    exact Or.inl ⟨_, fun n ↦ (e n).property,
      tendsto_fresh (Subtype.val_injective.comp e.injective) z⟩

/-- The Fréchet–Urysohn property passes in both directions. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (CofiniteLayer X Y) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).isInducing.frechetUrysohnSpace,
    fun _ ↦ ⟨fun S z hz ↦ ?_⟩⟩
  rcases closure_cases hz with h | ⟨x, hx, rfl⟩
  · exact h
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨_, hu, (closed_old.continuous.tendsto x).comp ht⟩

/-- Sequentiality passes in both directions. -/
theorem sequentialSpace_iff : SequentialSpace (CofiniteLayer X Y) ↔ SequentialSpace X := by
  constructor
  · intro h
    refine ⟨fun S hs ↦ ?_⟩
    have hi : IsSeqClosed (old '' S : Set (CofiniteLayer X Y)) := by
      intro u z hu ht
      choose v hv he using hu
      obtain ⟨x, rfl⟩ := closed_old.isClosed_range.mem_of_tendsto ht
        (Eventually.of_forall fun i ↦ ⟨v i, he i⟩)
      refine ⟨x, hs hv ?_, rfl⟩
      rw [(closed_old (Y := Y)).isInducing.tendsto_nhds_iff]
      simpa only [Function.comp_def, he] using ht
    simpa only [closed_old.injective.preimage_image] using
      hi.isClosed.preimage closed_old.continuous
  · intro h
    refine ⟨fun S hs ↦ isClosed_of_closure_subset fun z hz ↦ ?_⟩
    rcases closure_cases hz with hm | ⟨x, hx, rfl⟩
    · rwa [hs.seqClosure_eq] at hm
    · rwa [(hs.preimage closed_old.continuous.seqContinuous).isClosed.closure_eq] at hx

/-- Countable tightness passes in both directions. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (CofiniteLayer X Y) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun S x hx ↦ ?_⟩
    have he := closed_old (X := X) (Y := Y)
    rw [he.isEmbedding.closure_eq_preimage_closure_image] at hx
    obtain ⟨C, hc, hf, hm⟩ := h.out _ _ hx
    refine ⟨old ⁻¹' C, (preimage_mono hc).trans (he.injective.preimage_image S).subset,
      hf.preimage he.injective, ?_⟩
    rw [he.isEmbedding.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hc.trans (image_subset_range _ _))]
    exact hm
  · intro h
    refine ⟨fun S z hz ↦ ?_⟩
    rcases closure_cases hz with ⟨u, hu, ht⟩ | ⟨x, hx, rfl⟩
    · exact ⟨_, range_subset_iff.mpr hu, countable_range u, mem_closure_of_tendsto ht
        (Eventually.of_forall (mem_range_self (f := u)))⟩
    · obtain ⟨C, hc, hf, hm⟩ := h.out _ _ hx
      exact ⟨_, image_subset_iff.mpr hc, hf.image old,
        image_closure_subset_closure_image closed_old.continuous (mem_image_of_mem _ hm)⟩

/-- The fresh layer is sequentially compact. -/
theorem isSeqCompact_fresh : IsSeqCompact (range fresh : Set (CofiniteLayer X Y)) := by
  intro u hu
  by_cases h : ∃ y, ∃ᶠ n in atTop, u n = fresh y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hy
    exact ⟨_, mem_range_self y, φ, hφ, tendsto_const_nhds.congr fun n ↦ (he n).symm⟩
  refine ⟨_, hu 0, id, strictMono_id, ?_⟩
  intro U hm
  obtain ⟨W, hw, ho, hn⟩ := mem_nhds_iff.mp hm
  have hev : ∀ᶠ n in atTop, ∀ y ∈ (fresh ⁻¹' W)ᶜ, u n ≠ fresh y :=
    (eventually_all_finite (misses_finite ho ⟨_, hn⟩)).mpr fun y _ ↦
      not_frequently.mp (fun hh ↦ h ⟨y, hh⟩)
  refine hev.mono fun n he ↦ hw ?_
  obtain ⟨y, hy⟩ := hu n
  exact by_contra fun hz ↦ he y (by rw [mem_compl_iff, mem_preimage, hy]; exact hz) hy.symm

/-- Sequential compactness passes in both directions. -/
theorem seqCompactSpace_iff : SeqCompactSpace (CofiniteLayer X Y) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ (closed_old (Y := Y)).seqCompactSpace, fun h ↦ ⟨?_⟩⟩
  have he : old '' (univ : Set X) ∪ range fresh = (univ : Set (CofiniteLayer X Y)) := by
    ext z
    cases z <;> simp
  rw [← he]
  exact (closed_old.isInducing.isSeqCompact_iff.mp h.isSeqCompact_univ).union isSeqCompact_fresh

/-- Hereditary separability passes in both directions. -/
theorem hereditarilySeparableSpace_iff :
    HereditarilySeparableSpace (CofiniteLayer X Y) ↔ HereditarilySeparableSpace X := by
  refine ⟨fun h ↦ ⟨fun S ↦ ?_⟩, fun h ↦ ⟨fun S ↦ ?_⟩⟩
  · exact (Homeomorph.separableSpace_iff
      ((closed_old (Y := Y)).isEmbedding.homeomorphImage S)).mpr (h.out _)
  let j : (fresh ⁻¹' S) → S := fun y ↦ ⟨fresh y.val, y.property⟩
  rcases (fresh ⁻¹' S).finite_or_infinite with hf | hi
  · let i : (old ⁻¹' S) → S := fun x ↦ ⟨old x.val, x.property⟩
    have hc : Continuous i :=
      (closed_old.continuous.comp continuous_subtypeVal).subtype_mk fun x ↦ x.property
    have he : range i ∪ range j = univ := by
      apply eq_univ_of_forall
      rintro ⟨(x | y), hz⟩
      · exact Or.inl ⟨⟨x, hz⟩, rfl⟩
      · exact Or.inr ⟨⟨y, hz⟩, rfl⟩
    let := hf.to_subtype
    let := h.out (old ⁻¹' S)
    rw [← isSeparable_univ_iff, ← he]
    exact (isSeparable_range hc).union (finite_range j).isSeparable
  · let e := hi.natEmbedding _
    refine ⟨_, countable_range (j ∘ e), fun z ↦ ?_⟩
    have ht : Tendsto (j ∘ e) atTop (𝓝 z) :=
      tendsto_subtype_rng.mpr (tendsto_fresh (Subtype.val_injective.comp e.injective) z.val)
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _)

end TopologyByExample.CofiniteLayer
