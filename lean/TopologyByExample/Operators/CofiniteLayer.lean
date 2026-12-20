/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin047

/-!
# Changing the Baire property of coherent core-compact T₁ spaces

Adjoin an infinite set of points so that every nonempty open set meets it in a
cofinite set. A subset is compact exactly when its trace on the original closed
subspace is compact. The same finite subcover argument lifts the way-below
relation. With uncountably many new points the extension is Baire. With countably
many, their singleton complements are dense open but their intersection misses
the open set of new points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster. Codex moved the construction into the operator library
under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-- The extension of X by a set Y meeting every nonempty open in a cofinite set. -/
inductive CofiniteLayer (X : Type u) (Y : Type v) where
  /-- A point of the closed copy of X. -/
  | old (x : X)
  /-- A point of the open cofinite subspace. -/
  | fresh (y : Y)

namespace CofiniteLayer

variable {X : Type u} {Y : Type v} [TopologicalSpace X]

instance : TopologicalSpace (CofiniteLayer X Y) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (U = ∅ ∨ (fresh ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, Or.inr (by simp)⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, ?_⟩
    rcases hU.2 with rfl | hu
    · exact Or.inl (empty_inter _)
    rcases hV.2 with rfl | hv
    · exact Or.inl (inter_empty _)
    exact Or.inr (by rw [preimage_inter, compl_inter]; exact hu.union hv)
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    by_cases h : ⋃₀ S = ∅
    · exact Or.inl h
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp h
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    exact Or.inr (((hS U hU).2.resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)).subset
      (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU))))

/-- A nonempty open set omits only finitely many new points. -/
theorem misses_finite {U : Set (CofiniteLayer X Y)} (ho : IsOpen U) (hn : U.Nonempty) :
    (fresh ⁻¹' U)ᶜ.Finite :=
  ho.2.resolve_left hn.ne_empty

instance [T1Space X] : T1Space (CofiniteLayer X Y) where
  t1 z := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, Or.inr ?_⟩
    · cases z with
      | old x =>
        simp only [preimage, mem_compl_iff, mem_singleton_iff, old.injEq]
        exact isOpen_compl_singleton
      | fresh _ => simp [preimage]
    · cases z <;> simp [preimage]

/-- Add the full fresh layer to the image of a set. -/
def enlarge (V : Set X) : Set (CofiniteLayer X Y) :=
  (old '' V) ∪ range fresh

/-- Enlarging an open set gives an open set in the extension. -/
theorem open_enlarge {V : Set X} (h : IsOpen V) :
    IsOpen (enlarge V : Set (CofiniteLayer X Y)) := by
  refine ⟨?_, Or.inr ?_⟩
  · simpa [enlarge, preimage] using h
  · simp [enlarge, preimage]

/-- The original space embeds as a closed subspace. -/
theorem closed_old : IsClosedEmbedding (old : X → CofiniteLayer X Y) := by
  refine ⟨⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, fun _ _ h ↦ old.inj h⟩, ?_⟩
  · change IsOpen U ↔ ∃ W : Set (CofiniteLayer X Y), IsOpen W ∧ old ⁻¹' W = U
    constructor
    · exact fun h ↦ ⟨enlarge U, open_enlarge h, by ext; simp [enlarge]⟩
    · rintro ⟨W, hW, rfl⟩
      exact hW.1
  · rw [← isOpen_compl_iff]
    refine ⟨?_, Or.inr ?_⟩ <;> simp [preimage]

/-- All subsets of the added layer are compact. -/
theorem compact_fresh (V : Set Y) : IsCompact (fresh '' V : Set (CofiniteLayer X Y)) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  rcases V.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact ⟨∅, by simp⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_image_of_mem fresh hy))
  have hf : (fresh '' V \ U i).Finite := by
    refine ((misses_finite (hU i) ⟨_, hi⟩).image fresh).subset ?_
    rintro _ ⟨⟨z, _, rfl⟩, hz⟩
    exact ⟨z, hz, rfl⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun z hz ↦ ?_⟩
  by_cases h : z ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hs ⟨hz, h⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hj'

/-- The trace on the closed copy detects compactness. -/
theorem compact_iff (K : Set (CofiniteLayer X Y)) : IsCompact K ↔ IsCompact (old ⁻¹' K) := by
  refine ⟨closed_old.isCompact_preimage, fun h ↦ ?_⟩
  have he : old '' (old ⁻¹' K) ∪ fresh '' (fresh ⁻¹' K) = K := by
    ext z
    cases z <;> simp
  exact he ▸ (h.image closed_old.continuous).union (compact_fresh (fresh ⁻¹' K))

instance [T1Space X] [CoherentSpace X] : CoherentSpace (CofiniteLayer X Y) where
  isCompact_inter A B ha _ hb _ := by
    have hs : ∀ V : Set X, IsSaturated V := fun _ ↦
      isSaturated_iff_forall_specLE.mpr fun x hx y h ↦ by
        have he : x = y := by simpa [SpecLE] using h
        exact he ▸ hx
    exact (compact_iff _).mpr (CoherentSpace.isCompact_inter _ _
      ((compact_iff A).mp ha) (hs _) ((compact_iff B).mp hb) (hs _))

/-- Inside a larger set the way-below test lifts from the old part. -/
theorem below_of_trace {U V : Set (CofiniteLayer X Y)} (hVU : V ⊆ U)
    (h : WayBelowOpen (old ⁻¹' V) (old ⁻¹' U)) : WayBelowOpen V U := by
  refine ⟨hVU, fun S ho hc ↦ ?_⟩
  let tr : Set (CofiniteLayer X Y) → Set X := fun W ↦ old ⁻¹' W
  have ht : old ⁻¹' U ⊆ ⋃₀ (tr '' S) := by
    intro x hx
    obtain ⟨W, hw, hxw⟩ := mem_sUnion.mp (hc hx)
    exact mem_sUnion.mpr ⟨tr W, mem_image_of_mem tr hw, hxw⟩
  obtain ⟨A, hA, ha, hcov⟩ := h.2 (tr '' S) (by
    rintro _ ⟨W, hw, rfl⟩
    exact (ho W hw).1) ht
  obtain ⟨B, hb, hi, he⟩ := Set.SurjOn.exists_subset_injOn_image_eq
    (show SurjOn tr S A from hA)
  have hfin : B.Finite := Finite.of_finite_image (he.symm ▸ ha) hi
  rw [← he] at hcov
  have hnew : fresh '' (fresh ⁻¹' V) ⊆ ⋃ W ∈ S, W := by
    rw [← sUnion_eq_biUnion]
    exact (image_preimage_subset _ _).trans (hVU.trans hc)
  obtain ⟨C, hC, hcf, hcov'⟩ :=
    (compact_fresh _).elim_finite_subcover_image (c := id) ho hnew
  refine ⟨B ∪ C, union_subset hb hC, hfin.union hcf, ?_⟩
  rintro (x | y) hz
  · obtain ⟨_, ⟨W, hW, rfl⟩, hx⟩ := mem_sUnion.mp (hcov hz)
    exact mem_sUnion.mpr ⟨W, Or.inl hW, hx⟩
  · obtain ⟨W, hw, hy⟩ := mem_iUnion₂.mp (hcov' ⟨y, hz, rfl⟩)
    exact mem_sUnion.mpr ⟨W, Or.inr hw, hy⟩

instance [CoreCompactSpace X] : CoreCompactSpace (CofiniteLayer X Y) where
  exists_wayBelowOpen U hu z hz := by
    obtain ⟨V, hv, hmem, hw⟩ :
        ∃ V : Set X, IsOpen V ∧ z ∈ enlarge V ∧ WayBelowOpen V (old ⁻¹' U) := by
      cases z with
      | old x =>
        obtain ⟨V, hv, hx, hw⟩ :=
          CoreCompactSpace.exists_wayBelowOpen (old ⁻¹' U) hu.1 x hz
        exact ⟨V, hv, Or.inl (mem_image_of_mem _ hx), hw⟩
      | fresh y =>
        exact ⟨∅, isOpen_empty, Or.inr (mem_range_self _), empty_subset _,
          fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩⟩
    refine ⟨enlarge V ∩ U, (open_enlarge hv).inter hu, ⟨hmem, hz⟩,
      below_of_trace inter_subset_right (WayBelowOpen.mono ?_ hw subset_rfl)⟩
    intro x hx
    simpa [enlarge] using hx.1

/-- An uncountable cofinite layer makes the whole space Baire. -/
theorem baire [Uncountable Y] : BaireSpace (CofiniteLayer X Y) where
  baire_property f ho hd := by
    refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
    have hf : ∀ n, (fresh ⁻¹' f n)ᶜ.Finite := fun n ↦
      misses_finite (ho n) ((dense_iff_inter_open.mp (hd n) U hU hne).mono inter_subset_right)
    have hc := (misses_finite hU hne).countable.union
      (countable_iUnion fun n ↦ (hf n).countable)
    by_contra h
    apply not_countable_univ (hc.mono ?_)
    intro y _
    by_contra hy
    apply h
    refine ⟨fresh y, by_contra fun h' ↦ hy (Or.inl h'), mem_iInter.mpr fun n ↦ ?_⟩
    exact by_contra fun h' ↦ hy (Or.inr (mem_iUnion.mpr ⟨n, h'⟩))

/-- With countably infinitely many new points the Baire property fails. -/
theorem nonbaire [T1Space X] : ¬ BaireSpace (CofiniteLayer X ℕ) := by
  intro hb
  let f : ℕ → Set (CofiniteLayer X ℕ) := fun n ↦ {fresh n}ᶜ
  have hd : ∀ n, Dense (f n) := by
    intro n
    refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨m, hm⟩ := ((misses_finite ho hn).insert n).exists_notMem
    exact ⟨fresh m, by_contra fun h ↦ hm (Or.inr h), fun h ↦ hm (Or.inl (fresh.inj h))⟩
  have h := hb.baire_property f (fun _ ↦ isOpen_compl_singleton) hd
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp h (enlarge ∅) (open_enlarge isOpen_empty)
    ⟨fresh 0, Or.inr (mem_range_self 0)⟩
  rcases hz with ⟨_, h, _⟩ | ⟨n, rfl⟩
  · exact h
  · exact mem_iInter.mp hz' n rfl

/-- Adjoining the layer preserves and reflects compactness. -/
theorem compactSpace_iff : CompactSpace (CofiniteLayer X Y) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, compact_iff, preimage_univ, isCompact_univ_iff]

/-- A failure of local compactness survives. -/
theorem not_locallyCompact (h : ¬ LocallyCompactSpace X) :
    ¬ LocallyCompactSpace (CofiniteLayer X Y) :=
  fun _ ↦ h (closed_old (Y := Y)).locallyCompactSpace

/-- A failure of first countability survives. -/
theorem not_first (h : ¬ FirstCountableTopology X) :
    ¬ FirstCountableTopology (CofiniteLayer X Y) :=
  fun _ ↦ h (closed_old (Y := Y)).toIsEmbedding.firstCountableTopology

/-- A failure of second countability survives. -/
theorem not_second (h : ¬ SecondCountableTopology X) :
    ¬ SecondCountableTopology (CofiniteLayer X Y) :=
  fun _ ↦ h (closed_old (Y := Y)).toIsEmbedding.secondCountableTopology

/-- The extension of an uncountable space is uncountable. -/
theorem not_countable_ext (h : ¬ Countable X) : ¬ Countable (CofiniteLayer X Y) :=
  fun _ ↦ h (Function.Injective.countable (closed_old (Y := Y)).injective)

/-- The Scott topology on a T₁ extension would force local compactness. -/
theorem not_scott [T1Space X] (h : ¬ LocallyCompactSpace X) :
    ¬ ScottTopologySpace (CofiniteLayer X Y) := by
  intro hs
  have : TDSpace (CofiniteLayer X Y) := tdSpace_of_t1Space
  have : AlexandrovDiscrete (CofiniteLayer X Y) := alexandrovDiscrete_of_tdSpace_of_scott
  exact not_locallyCompact (Y := Y) h inferInstance

/-- Well-filteredness in the core-compact case would force local compactness. -/
theorem not_wellFiltered [CoreCompactSpace X] (h : ¬ LocallyCompactSpace X) :
    ¬ WellFilteredSpace (CofiniteLayer X Y) :=
  fun _ ↦ not_locallyCompact (Y := Y) h locallyCompactSpace_of_wellFiltered_of_coreCompact

end CofiniteLayer

end TopologyByExample
