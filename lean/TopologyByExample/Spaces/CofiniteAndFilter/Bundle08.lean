/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Constructions.SumProd
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle07
import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle18
import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle08`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CocountableAttachment
section _Consolidated_001

/-!
# Adjoining a cocountable open subspace

The original space is closed. Every nonempty open set meets the added part in a
cocountable set. Compact sets can use only finitely many new points, so the square
is KC when the original space is Hausdorff. For an uncountable added part the
whole space is hyperconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function

namespace TopologyByExample

/-- Adjoin a copy of the set `D` with the cocountable topology to a space `X`. -/
inductive CocountableAttachment (X D : Type*) where
  /-- A point of the original space. -/
  | old : X → CocountableAttachment X D
  /-- A point in the open cocountable subspace. -/
  | fresh : CocountableTopology D → CocountableAttachment X D

namespace CocountableAttachment

variable {X D : Type*} [TopologicalSpace X]

instance [Nonempty X] : Nonempty (CocountableAttachment X D) := ⟨old (Classical.arbitrary X)⟩

instance : TopologicalSpace (CocountableAttachment X D) where
  IsOpen s := IsOpen (old ⁻¹' s) ∧ (s.Nonempty → (fresh ⁻¹' s)ᶜ.Countable)
  isOpen_univ := by simp
  isOpen_inter s t := by
    intro hs ht
    refine ⟨hs.1.inter ht.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    rw [preimage_inter, compl_inter]
    exact (hs.2 ⟨x, hx⟩).union (ht.2 ⟨x, hy⟩)
  isOpen_sUnion S := by
    intro h
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_iUnion fun s ↦ isOpen_iUnion fun hs ↦ (h s hs).1
    · rintro ⟨x, s, hs, hx⟩
      exact ((h s hs).2 ⟨x, hx⟩).mono
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hs)))

/-- The open sets are detected by their two traces. -/
theorem isOpen_iff {s : Set (CocountableAttachment X D)} :
    IsOpen s ↔ IsOpen (old ⁻¹' s) ∧ (s.Nonempty → (fresh ⁻¹' s)ᶜ.Countable) := Iff.rfl

/-- The original space embeds as a closed subspace. -/
theorem old_closed : IsClosedEmbedding (old : X → CocountableAttachment X D) := by
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun s hs ↦ (isOpen_iff.mp hs).1) (fun _ _ e ↦ old.inj e) ?_
  intro s hs
  rw [← isOpen_compl_iff, isOpen_iff]
  have h : Injective (old : X → CocountableAttachment X D) := fun _ _ e ↦ old.inj e
  rw [preimage_compl, h.preimage_image]
  exact ⟨hs.isOpen_compl, by simp [preimage]⟩

/-- The added points form an open cocountable subspace. -/
theorem fresh_open :
    IsOpenEmbedding (fresh : CocountableTopology D → CocountableAttachment X D) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun s hs ↦ ?_)
    (fun _ _ e ↦ fresh.inj e) ?_
  · apply CocountableTopology.isOpen_iff.mpr
    exact fun ⟨x, hx⟩ ↦ (isOpen_iff.mp hs).2 ⟨fresh x, hx⟩
  · intro s hs
    rw [isOpen_iff]
    have h : Injective (fresh : CocountableTopology D → CocountableAttachment X D) :=
      fun _ _ e ↦ fresh.inj e
    rw [h.preimage_image]
    exact ⟨by simp [preimage], fun hn ↦
      CocountableTopology.isOpen_iff.mp hs (image_nonempty.mp hn)⟩

/-- Countable subsets of the added part are closed even in the whole space. -/
theorem fresh_closed {s : Set (CocountableTopology D)} (hs : s.Countable) :
    IsClosed (fresh '' s : Set (CocountableAttachment X D)) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_compl, compl_compl,
    fresh_open.injective.preimage_image]
  exact ⟨by simp [preimage], fun _ ↦ hs⟩

/-- Compact subsets use finitely many added points. -/
theorem finite_fresh {s : Set (CocountableAttachment X D)} (hs : IsCompact s) :
    (fresh ⁻¹' s).Finite := by
  by_contra hi
  obtain ⟨t, hts, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hi
  apply hti
  apply CocountableTopology.isCompact_iff_finite.mp
  rw [(fresh_open (X := X)).isEmbedding.isCompact_iff]
  rw [← inter_eq_self_of_subset_right (image_subset_iff.mpr hts)]
  exact hs.inter_right (fresh_closed htc)

private theorem finite_sum (t : Set (CocountableTopology D)) (ht : t.Finite) :
    IsClosedEmbedding (Sum.elim old (fun y : t ↦ fresh y.val) :
      (X ⊕ t) → CocountableAttachment X D) := by
  have h : IsClosedEmbedding (fun y : t ↦ (fresh y.val : CocountableAttachment X D)) :=
    ⟨fresh_open.isEmbedding.comp IsEmbedding.subtypeVal, by
      rw [show (fun y : t ↦ (fresh y.val : CocountableAttachment X D)) = fresh ∘
        (Subtype.val : t → CocountableTopology D) from rfl, range_comp, Subtype.range_val]
      exact fresh_closed ht.countable⟩
  exact old_closed.sumElim h (old_closed.injective.sumElim h.injective (fun _ _ e ↦ nomatch e))

/-- A compact subspace lies in the topological sum of the original space and
a finite discrete space. -/
instance [T2Space X] : KCSquare (CocountableAttachment X D) := by
  constructor
  constructor
  intro s hs
  let t := (fresh ⁻¹' (Prod.fst '' s)) ∪ (fresh ⁻¹' (Prod.snd '' s))
  have ht : t.Finite :=
    (finite_fresh (hs.image continuous_fst)).union (finite_fresh (hs.image continuous_snd))
  have := ht.to_subtype
  let f : X ⊕ t → CocountableAttachment X D := Sum.elim old (fun y ↦ fresh y.val)
  have hf : IsClosedEmbedding f := finite_sum t ht
  have hr {z : CocountableAttachment X D} (hz : z ∈ Prod.fst '' s ∪ Prod.snd '' s) :
      z ∈ range f := by
    cases z with
    | old x => exact ⟨.inl x, rfl⟩
    | fresh y => exact ⟨.inr ⟨y, hz⟩, rfl⟩
  have hsub : s ⊆ range (Prod.map f f) := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨a, rfl⟩ := hr (z := x) (Or.inl ⟨(x, y), hxy, rfl⟩)
    obtain ⟨b, rfl⟩ := hr (z := y) (Or.inr ⟨(f a, y), hxy, rfl⟩)
    exact ⟨(a, b), rfl⟩
  have he := hf.prodMap hf
  exact (he.isClosed_iff_preimage_isClosed hsub).mpr (he.isCompact_preimage hs).isClosed

instance [Uncountable D] : PreirreducibleSpace (CocountableAttachment X D) := by
  constructor
  rintro U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have h := ((isOpen_iff.mp hU).2 ⟨x, hx⟩).union ((isOpen_iff.mp hV).2 ⟨y, hy⟩)
  have := CocountableTopology.uncountable (X := D)
  by_contra hn
  apply not_countable_univ (α := CocountableTopology D)
  apply h.mono
  intro d _
  by_contra hd
  exact hn ⟨fresh d, mem_univ _, not_not.mp (fun a ↦ hd (.inl a)),
    not_not.mp (fun a ↦ hd (.inr a))⟩

instance [HereditarilyLindelofSpace X] :
    HereditarilyLindelofSpace (CocountableAttachment X D) := by
  have := CoverMore.cocountable D
  refine ⟨fun s _ ↦ ?_⟩
  have h : s = old '' (old ⁻¹' s) ∪ fresh '' (fresh ⁻¹' s) := by
    ext z
    cases z <;> simp
  rw [h]
  exact ((HereditarilyLindelofSpace.isLindelof _).image old_closed.continuous).union
    ((HereditarilyLindelofSpace.isLindelof _).image fresh_open.continuous)

/-- The interval with more than two to the continuum many new points. -/
abbrev Large := CocountableAttachment unitInterval (Set (Set ℝ))

/-- With uncountably many new points, the attachment to the interval is hyperconnected. -/
instance Large.preirreducibleSpace : PreirreducibleSpace Large := by
  have : Uncountable (Set (Set ℝ)) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
    exact (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)).trans (Cardinal.cantor _)
  infer_instance

/-- The new points alone already exceed the indicated bound. -/
theorem Large.large : ¬ #Large ≤ 2 ^ 𝔠 := by
  have h : Injective (fresh ∘ CocountableTopology.of : Set (Set ℝ) → Large) :=
    fresh_open.injective.comp CocountableTopology.of.injective
  have hle := mk_le_of_injective h
  rw [mk_set, mk_set, mk_real] at hle
  exact (cantor _).not_ge ∘ hle.trans

/-- The original interval remains a nonconstant path. -/
theorem Large.not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace Large := by
  intro h
  have : InjectivelyPathConnectedSpace unitInterval := injectivelyPathConnectedSpace_unitInterval
  have hj := (PathPreconnectedSpace.joined (0 : unitInterval) 1).map
    (old_closed (D := Set (Set ℝ))).continuous
  exact zero_ne_one (old.inj (h.eq_of_joined _ _ hj))

/-- Injective convergent sequences distinguish the original interval from new points. -/
theorem Large.not_homogeneous : ¬HomogeneousSpace Large := by
  intro h
  have hseq : HasNontrivialConvergentSequence unitInterval := by
    by_contra hn
    have : InjectivelyPathConnectedSpace unitInterval := injectivelyPathConnectedSpace_unitInterval
    have := injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton hn
    exact zero_ne_one (Subsingleton.elim (0 : unitInterval) 1)
  obtain ⟨u, x, hu, ht⟩ := hseq
  let d : CocountableTopology (Set (Set ℝ)) := CocountableTopology.of ∅
  obtain ⟨e, he⟩ := h.out (old x) (fresh d)
  let v : ℕ → Large := e ∘ old ∘ u
  have hi : Injective v := e.injective.comp (old_closed.injective.comp hu)
  have hv : Filter.Tendsto v Filter.atTop (𝓝 (fresh d)) := by
    rw [← he]
    exact ((e.continuous.comp old_closed.continuous).tendsto _).comp ht
  have hfin := finite_fresh hv.isCompact_insert_range
  have hopen : IsOpen (range (old : unitInterval → Large) ∪
      fresh '' ((fresh ⁻¹' insert (fresh d) (range v)) \ {d}))ᶜ :=
    (old_closed.isClosed_range.union (fresh_closed (hfin.sdiff.countable))).isOpen_compl
  have hm : fresh d ∈ (range (old : unitInterval → Large) ∪
      fresh '' ((fresh ⁻¹' insert (fresh d) (range v)) \ {d}))ᶜ := by simp
  have hev : ∀ᶠ n in Filter.atTop, v n = fresh d := by
    filter_upwards [hv (hopen.mem_nhds hm)] with n hn
    have hr : v n ∈ insert (fresh d) (range v) := Or.inr (mem_range_self n)
    change v n ∉ range (old : unitInterval → Large) ∪
      fresh '' ((fresh ⁻¹' insert (fresh d) (range v)) \ {d}) at hn
    generalize v n = y at hn hr ⊢
    cases y with
    | old z => exact (hn (.inl ⟨z, rfl⟩)).elim
    | fresh z =>
      by_contra hz
      exact hn (.inr ⟨z, ⟨hr, fun hzd ↦ hz (congrArg fresh hzd)⟩, rfl⟩)
  obtain ⟨n, hn⟩ := Filter.eventually_atTop.1 hev
  exact Nat.ne_of_lt (Nat.lt_succ_self n)
    (hi ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

/-- The analogous attachment to the ultrafilter space of the natural numbers. -/
abbrev WithBeta := CocountableAttachment (Ultrafilter ℕ) ℝ

/-- The ultrafilter space embeds in the extension. -/
theorem WithBeta.containsBetaNat : ContainsBetaNat WithBeta :=
  ⟨old, old_closed.isEmbedding⟩

end CocountableAttachment
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CofinitePointExamples
section _Consolidated_002

/-!
# Countable compact core-compact spaces without local compactness

Adjoin a cofinite point to the countable branch space and to its Alexandroff
duplicate. Both spaces are compact, but only the second is Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.CountableCoreExample

/-- The extension of the duplicate has two distinct points. -/
theorem duplicate_extension_nontrivial :
    Nontrivial (CofinitePoint (AlexandroffDuplicate Point)) := by
  have : Nonempty (AlexandroffDuplicate Point) := AlexandroffDuplicate.nonempty
  infer_instance

private theorem not_baire : ¬ BaireSpace Point := by
  intro h
  have hi : HasIsolatedPoint Point :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
  have he := interior_eq_empty (isCompact_singleton (x := x))
  rw [hx.interior_eq] at he
  exact (Set.singleton_nonempty _).ne_empty he

/-- The cofinite point over the branch space gives a non-Baire example. -/
theorem exists_compact_nonbaire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ ¬ BaireSpace X :=
  ⟨CofinitePoint Point, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr inferInstance,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
    fun h ↦ not_locallyCompactSpace (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ not_coherentSpace (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ not_firstCountableTopology (CofinitePoint.reflectFirstCountable h),
    fun h ↦ not_baire (CofinitePoint.baireSpace_iff.mp h)⟩

/-- The cofinite point over the duplicate gives a Baire example. -/
theorem exists_compact_baire : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ T1Space X ∧ CompactSpace X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧ ¬ FirstCountableTopology X ∧ BaireSpace X := by
  obtain ⟨X, t, hc, ht, hb, hcc, hl, _, hn, hf⟩ := exists_baire_counterexample
  exact ⟨CofinitePoint X, inferInstance, inferInstance, CofinitePoint.t1Space_iff.mpr ht,
    CofinitePoint.compactSpace, CofinitePoint.coreCompactSpace_iff.mpr hcc,
    fun h ↦ hl (CofinitePoint.locallyCompactSpace_iff.mp h),
    fun h ↦ hn (CofinitePoint.reflectCoherentSpace h),
    fun h ↦ hf (CofinitePoint.reflectFirstCountable h), CofinitePoint.baireSpace_iff.mpr hb⟩

end TopologyByExample.CountableCoreExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FiniteSupportCocountable
section _Consolidated_003

/-!
# Finite support extensions of cocountable spaces

The support condition on open sets is preserved by arbitrary intersections.
Thus the finite support extension of a P-space is again a P-space. Starting from
an uncountable set with the cocountable topology gives an anticompact example
without countable tightness or weak local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteSupportExtension

/-- The trace of a Gδ set on the original P-space is open, and the vertex condition
on open sets passes to the intersection. -/
instance {Y : Type*} [TopologicalSpace Y] [PSpace Y] : PSpace (FiniteSupportExtension Y) where
  isOpen_of_isGδ s hs := by
    refine isOpen_iff.mpr ⟨isOpen_of_isGδ (hs.preimage continuous_base), ?_⟩
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    intro F hF x hx
    exact mem_iInter.mpr fun n ↦ (isOpen_iff.mp (ho n)).2 F (mem_iInter.mp hF n) x hx

/-- The finite support extension of the reals with the cocountable topology. -/
abbrev CocountableReals := FiniteSupportExtension (CocountableTopology ℝ)

namespace CocountableReals

/-- Countable intersections of open sets remain open. -/
theorem pSpace : PSpace CocountableReals := by
  have : PSpace (CocountableTopology ℝ) := SampleTrivialResolutions.cocountableTopology_pSpace
  infer_instance

/-- The embedded cocountable subspace witnesses failure of countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace CocountableReals := by
  intro h
  exact FamilyMainClosures.cocountable_not_countablyTightSpace (X := ℝ)
    (CompactHausdorff.countablyTight_of_isEmbedding isOpenEmbedding_base.isEmbedding)

/-- Weak local compactness would make this anticompact space Alexandrov discrete,
hence first countable and countably tight. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace CocountableReals := by
  intro h
  have : AlexandrovDiscrete CocountableReals :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  exact not_countablyTightSpace CompactHausdorff.sequential_countablyTight

end CocountableReals

end TopologyByExample.FiniteSupportExtension

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.UltrafilterCofinite
section _Consolidated_004

/-!
# Isolated points accumulating along an ultrafilter on a cofinite copy of the naturals

The compact subsets meet the isolated copy in only finitely many points.
This gives coherence both before and after adjoining a cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Two copies of the naturals, one cofinite and one isolated. -/
inductive UltrafilterCofinite
  | core (n : ℕ)
  | isolated (n : ℕ)

namespace UltrafilterCofinite

instance : Nonempty UltrafilterCofinite := ⟨core 0⟩
instance : Nontrivial UltrafilterCofinite := ⟨core 0, isolated 0, by simp⟩

private def code : UltrafilterCofinite → ℕ ⊕ ℕ
  | core n => .inl n
  | isolated n => .inr n

instance : Countable UltrafilterCofinite :=
  (show Function.Injective code by rintro (_ | _) (_ | _) <;> simp [code]).countable

instance : TopologicalSpace UltrafilterCofinite where
  IsOpen U := ∀ n, core n ∈ U → core ⁻¹' U ∈ cofinite ∧ isolated ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := by simp [← Ultrafilter.mem_coe]
  isOpen_inter U V hu hv n hn :=
    ⟨inter_mem (hu n hn.1).1 (hv n hn.2).1, inter_mem (hu n hn.1).2 (hv n hn.2).2⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn⟩ := hn
    have h := subset_sUnion_of_mem hu
    exact ⟨mem_of_superset (hs U hu n hn).1 (preimage_mono h),
      mem_of_superset (hs U hu n hn).2 (preimage_mono h)⟩

instance : T1Space UltrafilterCofinite where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro n _
    constructor
    · cases x <;> simp [preimage]
    · apply hyperfilter_le_cofinite
      cases x <;> simp [preimage]

private theorem open_isolated (n : ℕ) : IsOpen {isolated n} :=
  fun _ h ↦ by simp at h

instance : BaireSpace UltrafilterCofinite where
  baire_property f _ hd := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    have hex : (isolated ⁻¹' U).Nonempty := by
      obtain ⟨(_ | n), hx⟩ := hn
      · exact Ultrafilter.nonempty_of_mem (hu _ hx).2
      · exact ⟨n, hx⟩
    obtain ⟨n, hn⟩ := hex
    refine ⟨isolated n, hn, mem_iInter.mpr fun i ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := dense_iff_inter_open.mp (hd i) _ (open_isolated n) (singleton_nonempty _)
    exact (show x = isolated n from hx) ▸ h

private theorem compact_core (S : Set ℕ) : IsCompact (core '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · simp
  have ht : Tendsto core cofinite (𝓝 (core n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho n hx).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa [range_comp, insert_eq_of_mem (mem_image_of_mem core hn)] using hc

/-- Compactness is exactly finiteness on the isolated copy. -/
theorem isCompact_iff {K : Set UltrafilterCofinite} :
    IsCompact K ↔ (isolated ⁻¹' K).Finite := by
  constructor
  · intro hk
    by_contra h
    obtain ⟨B, hb, hi, hnot⟩ := exists_infinite_subset_notMem h (hyperfilter ℕ)
    have hi' : Function.Injective isolated := fun _ _ ↦ isolated.inj
    have hc : IsClosed (isolated '' B) := by
      apply isOpen_compl_iff.mp
      intro n _
      constructor
      · simp [preimage]
      · rwa [preimage_compl, preimage_image_eq _ hi', Ultrafilter.compl_mem_iff_notMem]
    have hd : IsDiscrete (isolated '' B) := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨{isolated n}, open_isolated _, inter_eq_left.mpr
        (singleton_subset_iff.mpr (mem_image_of_mem _ hn))⟩
    exact (hi.image hi'.injOn) ((hk.of_isClosed_subset hc (image_subset_iff.mpr hb)).finite hd)
  intro hf
  have he : core '' (core ⁻¹' K) ∪ isolated '' (isolated ⁻¹' K) = K := by
    ext x
    cases x <;> simp
  exact he ▸ (compact_core _).union (hf.image isolated).isCompact

/-- The space has no compact neighbourhood at any point in the cofinite copy. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace UltrafilterCofinite := by
  intro h
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (core 0)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  exact notMem_hyperfilter_of_finite (isCompact_iff.mp hk)
    (mem_of_superset (ho 0 hx).2 (preimage_mono hu))

instance : CoherentSpace UltrafilterCofinite where
  isCompact_inter _ _ hk _ _ _ :=
    isCompact_iff.mpr ((isCompact_iff.mp hk).subset (preimage_mono inter_subset_left))

private theorem not_wf {X : Type*} [TopologicalSpace X] [T1Space X]
    (f : ℕ → X) (hf : Function.Injective f) (hc : ∀ S, IsCompact (f '' S)) :
    ¬WellFilteredSpace X := by
  intro h
  let F := (fun S ↦ f '' S) '' {S | S ∈ (cofinite : Filter ℕ)}
  have hne : F.Nonempty := ⟨_, univ, univ_mem, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨S, hs, rfl⟩ _ ⟨T, ht, rfl⟩
    exact ⟨_, ⟨S ∩ T, inter_mem hs ht, rfl⟩, image_mono inter_subset_left,
      image_mono inter_subset_right⟩
  have hprop : ∀ K ∈ F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨S, _, rfl⟩
    exact ⟨hc _, SmythPowerdomain.isSaturated_of_t1Space _⟩
  have hem : ⋂₀ F ⊆ (∅ : Set X) := by
    intro x hx
    obtain ⟨n, _, rfl⟩ := hx _ ⟨univ, univ_mem, rfl⟩
    exact hf.mem_set_image.mp (hx _ ⟨{n}ᶜ, (finite_singleton _).compl_mem_cofinite, rfl⟩) rfl
  obtain ⟨_, ⟨S, hs, rfl⟩, hempty⟩ :=
    h.exists_subset_of_sInter_subset F hne hd hprop ∅ isOpen_empty hem
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (show S ∈ cofinite from hs)
  exact hempty (mem_image_of_mem f hn)

/-- The cofinite copy gives a filtered family of compact saturated sets with empty meet. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace UltrafilterCofinite :=
  not_wf core (fun _ _ ↦ core.inj) compact_core

open CofinitePoint

/-- The same family witnesses failure of well-filteredness after adjoining a point. -/
theorem extension_not_wellFilteredSpace :
    ¬WellFilteredSpace (CofinitePoint UltrafilterCofinite) := by
  have : T1Space (CofinitePoint UltrafilterCofinite) := CofinitePoint.t1Space_iff.mpr inferInstance
  apply not_wf (base ∘ core) (openEmbedding.injective.comp (fun _ _ ↦ core.inj))
  intro S
  rw [image_comp]
  exact (compact_core _).image openEmbedding.continuous

private theorem compact_subset {K L : Set (CofinitePoint UltrafilterCofinite)}
    (hk : IsCompact K) (hp : point ∉ K) (hl : L ⊆ K) : IsCompact L := by
  have he (A : Set (CofinitePoint UltrafilterCofinite)) (ha : A ⊆ K) :
      base '' (base ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, inter_eq_left]
    rintro (_ | x) hx
    · exact (hp (ha hx)).elim
    · exact ⟨x, rfl⟩
  have hc : IsCompact (base ⁻¹' K) := openEmbedding.isEmbedding.isCompact_iff.mpr
    (by rwa [he K Subset.rfl])
  have hd := isCompact_iff.mpr ((isCompact_iff.mp hc).subset (preimage_mono (preimage_mono hl)))
  simpa only [he L hl] using hd.image openEmbedding.continuous

/-- In the extension, intersecting two compact sets again gives a compact set. -/
theorem extension_coherentSpace : CoherentSpace (CofinitePoint UltrafilterCofinite) where
  isCompact_inter K L hk _ hl _ := by
    by_cases h : point ∈ K
    · by_cases h' : point ∈ L
      · exact compact_of_mem ⟨h, h'⟩
      exact compact_subset hl h' inter_subset_right
    exact compact_subset hk h inter_subset_left

end UltrafilterCofinite

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CofiniteWhiskers
section _Consolidated_005

/-!
# A cofinite core with separate convergent sequences

Attaching isolated points to each member of a cofinite space gives regular open
separators while retaining a filtered family of compact saturated sets missing
its intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The limit points and their respective sequences. -/
inductive CofiniteWhiskers
  | root (n : ℕ)
  | isolated (n k : ℕ)

namespace CofiniteWhiskers

instance : Nonempty CofiniteWhiskers := ⟨root 0⟩
instance : Nontrivial CofiniteWhiskers := ⟨root 0, isolated 0 0, by simp⟩

instance : TopologicalSpace CofiniteWhiskers where
  IsOpen U := ∀ n, root n ∈ U → root ⁻¹' U ∈ cofinite ∧ isolated n ⁻¹' U ∈ cofinite
  isOpen_univ := by simp
  isOpen_inter U V hu hv n hn :=
    ⟨inter_mem (hu n hn.1).1 (hv n hn.2).1, inter_mem (hu n hn.1).2 (hv n hn.2).2⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn⟩ := hn
    have h := subset_sUnion_of_mem hu
    exact ⟨mem_of_superset (hs U hu n hn).1 (preimage_mono h),
      mem_of_superset (hs U hu n hn).2 (preimage_mono h)⟩

private theorem clopen_point (n k : ℕ) : IsClopen {isolated n k} := by
  refine ⟨isOpen_compl_iff.mp ?_, fun _ h ↦ by simp at h⟩
  intro i _
  by_cases h : i = n <;> simp [preimage, h]

private def branch : CofiniteWhiskers → ℕ
  | root n | isolated n _ => n

private theorem regular {U : Set CofiniteWhiskers} (h : IsClopen U) : IsRegularOpen U := by
  rw [isRegularOpen_iff, h.1.closure_eq, h.2.interior_eq]

/-- The complement of any single branch separates all other roots from that root. -/
instance : SemiHausdorffSpace CofiniteWhiskers where
  out := by
    rintro (i | ⟨i, k⟩) (j | ⟨j, l⟩) hn
    · let U := {x | branch x ≠ j}
      have ho : IsOpen U := by
        intro n h
        have hne : n ≠ j := h
        simp [preimage, U, branch, hne]
      refine ⟨_, isRegularOpen_interior_closure U,
        interior_maximal subset_closure ho
          (show root i ∈ U from fun he ↦ hn (congrArg root he)), ?_⟩
      intro h
      obtain ⟨k, hk⟩ := Filter.nonempty_of_mem
        ((show IsOpen (interior (closure U)) from isOpen_interior) j h).2
      obtain ⟨x, hx, hxu⟩ := mem_closure_iff.mp (interior_subset
        (show isolated j k ∈ interior (closure U) from hk)) _ (clopen_point j k).2 rfl
      exact hxu (congrArg branch (show x = isolated j k from hx))
    · exact ⟨_, regular (clopen_point j l).compl, hn, fun h ↦ h rfl⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩
    · exact ⟨_, regular (clopen_point i k), rfl, Ne.symm hn⟩

private theorem compact_root (S : Set ℕ) : IsCompact (root '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · simp
  have ht : Tendsto root cofinite (𝓝 (root n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho n hx).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ S))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  simpa [range_comp, insert_eq_of_mem (mem_image_of_mem root hn)] using hc

/-- Cofinite subsets of the core give a counterexample to well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace CofiniteWhiskers := by
  have : T1Space CofiniteWhiskers := SemiHausdorffSpace.t1
  exact UltrafilterCofinite.not_wf root (fun _ _ ↦ root.inj) compact_root

end CofiniteWhiskers
end TopologyByExample

end

end _Consolidated_005
