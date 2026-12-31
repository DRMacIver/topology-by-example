/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Outer character and countable type for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

variable {X I : Type*} [TopologicalSpace X] {p : X → I}

namespace Rows

/-- A nonempty set has countable outer character precisely when
its complement meets only countably many rows. -/
theorem outer_iff (h : Rows p) {A : Set X} (hn : A.Nonempty) :
    (𝓝ˢ A).IsCountablyGenerated ↔ (p '' Aᶜ).Countable := by
  constructor
  · intro hc
    have := h.t1
    obtain ⟨V, hv⟩ := (𝓝ˢ A).exists_antitone_basis
    choose U ho hu hs using fun n ↦ mem_nhdsSet_iff_exists.mp (hv.mem n)
    refine (countable_iUnion fun n ↦ ((h _).mp (ho n) (hn.mono (hu n))).countable).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    have ha : ({x}ᶜ : Set X) ∈ 𝓝ˢ A :=
      isOpen_compl_singleton.mem_nhdsSet.mpr (fun y hy he ↦ hx ((show y = x from he) ▸ hy))
    obtain ⟨n, hm⟩ := hv.mem_iff.mp ha
    exact mem_iUnion.mpr ⟨n, mem_image_of_mem p (show x ∈ (U n)ᶜ from
      fun h ↦ hm (hs n h) rfl)⟩
  intro hc
  let J := {s : Set I // s.Finite ∧ s ⊆ p '' Aᶜ}
  have : Countable J := (countable_ofPred_finite_subset hc).to_subtype
  let V (s : J) := A ∪ (p ⁻¹' s.val)ᶜ
  have hb : (𝓝ˢ A).HasBasis (fun _ : J ↦ True) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, ho, ha, hu⟩ := mem_nhdsSet_iff_exists.mp hw
      let s : J := ⟨_, (h _).mp ho (hn.mono ha), image_mono (compl_subset_compl.mpr ha)⟩
      refine ⟨s, trivial, union_subset (ha.trans hu) fun x hx ↦ hu ?_⟩
      exact by_contra fun h ↦ hx (mem_image_of_mem p h)
    rintro ⟨s, _, hs⟩
    have ho : IsOpen (V s) := by
      refine (h _).mpr fun _ ↦ s.property.1.subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact by_contra fun hm ↦ hx (.inr hm)
    exact mem_of_superset (ho.mem_nhdsSet.mpr subset_union_left) hs
  exact hb.isCountablyGenerated

/-- Every infinite row must leave some point outside a compact set. -/
theorem large_subset (h : Rows p) {K : Set X} (hk : IsCompact K) :
    large p ⊆ p '' Kᶜ := by
  intro i hi
  by_contra hn
  exact hi ((h.row_finite hk i).subset fun x hx ↦
    ⟨by_contra fun he ↦ hn ⟨x, he, hx⟩, hx⟩)

/-- Countable type is equivalent to having at most countably many
infinite rows, with no assumption on the sizes of those rows. -/
theorem countable_type_iff (h : Rows p) : CountableTypeSpace X ↔ (large p).Countable := by
  constructor
  · intro ht
    rcases (large p).eq_empty_or_nonempty with he | ⟨i, hi⟩
    · exact he.symm ▸ countable_empty
    obtain ⟨x, _⟩ := Set.Infinite.nonempty hi
    obtain ⟨K, hx, hk, hc⟩ := ht {x} isCompact_singleton
    exact ((h.outer_iff ((singleton_nonempty x).mono hx)).mp hc).mono (h.large_subset hk)
  intro hl K hk
  let A := K ∪ smallPart p
  refine ⟨A, subset_union_left, hk.union h.compact_smallPart, ?_⟩
  rcases A.eq_empty_or_nonempty with he | hn
  · rw [he, nhdsSet_empty]
    infer_instance
  refine (h.outer_iff hn).mpr (hl.mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  exact by_contra fun he ↦ hx (.inr he)

/-- Even asking for an enlargement of each singleton is equivalent. -/
theorem pointwise_iff (h : Rows p) : PointwiseCountableType X ↔ CountableTypeSpace X := by
  constructor
  · intro ht
    apply h.countable_type_iff.mpr
    rcases (large p).eq_empty_or_nonempty with he | ⟨i, hi⟩
    · exact he.symm ▸ countable_empty
    obtain ⟨x, _⟩ := Set.Infinite.nonempty hi
    obtain ⟨K, hx, hk, hc⟩ := ht x
    exact ((h.outer_iff ⟨x, hx⟩).mp hc).mono (h.large_subset hk)
  intro ht x
  obtain ⟨K, hx, hk, hc⟩ := ht {x} isCompact_singleton
  exact ⟨K, hx rfl, hk, hc⟩

/-- On a nonempty space it suffices to have just one nonempty
compact set of countable character. -/
theorem one_iff [Nonempty X] (h : Rows p) :
    HasCompactSetOfCountableCharacter X ↔ CountableTypeSpace X := by
  constructor
  · rintro ⟨K, hn, hk, hc⟩
    exact h.countable_type_iff.mpr (((h.outer_iff hn).mp hc).mono (h.large_subset hk))
  intro ht
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨K, hx, hk, hc⟩ := h.pointwise_iff.mpr ht x
  exact ⟨K, ⟨x, hx⟩, hk, hc⟩

/-- All three countable type conditions say that at most countably many rows are infinite,
the last one for nonempty spaces. -/
theorem countable_types (h : Rows p) :
    (CountableTypeSpace X ↔ (large p).Countable) ∧
      (PointwiseCountableType X ↔ (large p).Countable) ∧
      (Nonempty X → (HasCompactSetOfCountableCharacter X ↔ (large p).Countable)) :=
  ⟨h.countable_type_iff, h.pointwise_iff.trans h.countable_type_iff,
    fun _ ↦ h.one_iff.trans h.countable_type_iff⟩

end Rows

end TopologyByExample.FiniteRows
