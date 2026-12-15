/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.CuratedHundredResolutions
import Mathlib.Topology.Constructions.SumProd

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
