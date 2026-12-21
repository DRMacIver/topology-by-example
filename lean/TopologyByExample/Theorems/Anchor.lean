/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Compactness.Compact

/-!
# An extension indexed by countable subsets

Adjoin a point for every countable subset. Its neighbourhoods contain a
fixed original point and cover the indexing set up to a closed countable
exception. This makes the projection back onto the original space continuous
on maps from sequential spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.Anchor

variable {X : Type}

/-- The added points are indexed by countable subsets of the original space. -/
abbrev Index (X : Type) := {D : Set X // D.Countable}

/-- The extension anchored at a point of the original space. -/
def Space (_o : X) := X ⊕ Index X

variable (o : X)

/-- The open copy of the original space. -/
def old (x : X) : Space o := Sum.inl x

/-- The point associated to a countable set. -/
def tip (D : Index X) : Space o := Sum.inr D

/-- Project every new point to the anchor. -/
def down : Space o → X := Sum.elim id (fun _ ↦ o)

@[simp] theorem down_old (x : X) : down o (old o x) = x := rfl

@[simp] theorem down_tip (D : Index X) : down o (tip o D) = o := rfl

theorem old_injective : Function.Injective (old o) := Sum.inl_injective

@[simp] theorem old_ne_tip (x : X) (D : Index X) : old o x ≠ tip o D := by intro h; cases h

variable [TopologicalSpace X]

instance : TopologicalSpace (Space o) where
  IsOpen U := IsOpen (old o ⁻¹' U) ∧ ∀ D, tip o D ∈ U → o ∈ old o ⁻¹' U ∧
    (closure (D.val \ (old o ⁻¹' U))).Countable ∧ ∀ E : Index X, E.val ⊆ D.val → tip o E ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun D hd ↦ ?_⟩
    obtain ⟨ho, hc, hs⟩ := hu.2 D hd.1
    obtain ⟨ho', hc', hs'⟩ := hv.2 D hd.2
    refine ⟨⟨ho, ho'⟩, ?_, fun E h ↦ ⟨hs E h, hs' E h⟩⟩
    apply (hc.union hc').mono
    rw [← closure_union, preimage_inter]
    exact closure_mono (by grind)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro D ⟨U, hu, hd⟩
    obtain ⟨ho, hc, he⟩ := (hs U hu).2 D hd
    have h := subset_sUnion_of_mem hu
    exact ⟨h ho, hc.mono (closure_mono (sdiff_subset_sdiff_right (preimage_mono h))),
      fun E hE ↦ h (he E hE)⟩

theorem isOpen_iff {U : Set (Space o)} : IsOpen U ↔
    IsOpen (old o ⁻¹' U) ∧ ∀ D, tip o D ∈ U → o ∈ old o ⁻¹' U ∧
      (closure (D.val \ (old o ⁻¹' U))).Countable ∧ ∀ E : Index X, E.val ⊆ D.val → tip o E ∈ U :=
  Iff.rfl

theorem old_embedding : IsOpenEmbedding (old o) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (old_injective o) fun U hu ↦ ?_
  rw [isOpen_iff, preimage_image_eq _ (old_injective o)]
  exact ⟨hu, by simp [mem_image]⟩

theorem specializes (z : Space o) : old o (down o z) ⤳ z := by
  cases z with
  | inl x => exact specializes_iff_nhds.mpr le_rfl
  | inr D => exact specializes_iff_forall_open.mpr fun _ h hz ↦ (h.2 D hz).1

/-- A neighbourhood obtained from one open set containing the anchor and the index. -/
theorem nhds_tip (D : Index X) {T : Set X}
    (hT : IsOpen T) (ho : o ∈ T) (hD : D.val ⊆ T) : down o ⁻¹' T ∈ 𝓝 (tip o D) := by
  let U : Set (Space o) := {z | Sum.elim (· ∈ T) (fun E : Index X ↦ E.val ⊆ D.val) z}
  refine mem_of_superset (IsOpen.mem_nhds (s := U) ?_ (show D.val ⊆ D.val from Subset.rfl)) ?_
  · refine ⟨hT, fun E he ↦ ⟨ho, ?_, fun F hf ↦ hf.trans he⟩⟩
    change (closure (E.val \ T)).Countable
    have hs : E.val ⊆ D.val := he
    rw [sdiff_eq_empty.mpr (hs.trans hD), closure_empty]
    exact countable_empty
  · intro z hz
    cases z with
    | inl x => exact hz
    | inr E => exact ho

private theorem escape {D : Index X} {u : ℕ → X}
    (h : Tendsto (old o ∘ u) atTop (𝓝 (tip o D)))
    (K : Set X) (hk : IsClosed K) (hc : K.Countable) (ho : o ∉ K) :
    ∀ᶠ n in atTop, u n ∉ K := by
  let U := (old o '' K)ᶜ
  have hu : IsOpen U := by
    rw [isOpen_iff, show old o ⁻¹' U = Kᶜ by
      rw [show U = (old o '' K)ᶜ from rfl, preimage_compl, preimage_image_eq _ (old_injective o)]]
    refine ⟨hk.isOpen_compl, fun E _ ↦ ⟨ho, hc.mono (closure_minimal ?_ hk), ?_⟩⟩
    · exact fun _ h ↦ not_not.mp h.2
    · simp [U, mem_image]
  have hd : tip o D ∈ U := by simp [U, mem_image]
  exact (h.eventually (hu.eventually_mem hd)).mono fun _ hn hm ↦ hn (mem_image_of_mem _ hm)

/-- Projection is continuous after precomposition by any continuous map
from a sequential space, in particular by paths and their homotopies. -/
theorem continuous_down [T2Space X] [SequentialSpace X]
    {A : Type} [TopologicalSpace A] [SequentialSpace A] {f : A → Space o}
    (hf : Continuous f) : Continuous (down o ∘ f) := by
  refine continuous_iff_isClosed.mpr fun K hk ↦ IsSeqClosed.isClosed fun u a hu ht ↦ ?_
  have ht' := (hf.tendsto a).comp ht
  change Tendsto (f ∘ u) atTop (𝓝 (f a)) at ht'
  change down o (f a) ∈ K
  cases ha : f a with
  | inl x =>
    by_contra hx
    have hh : old o x ∈ old o '' Kᶜ := mem_image_of_mem _ hx
    rw [ha] at ht'
    obtain ⟨n, y, hy, he⟩ := (ht'.eventually
      (((old_embedding o).isOpenMap _ hk.isOpen_compl).eventually_mem hh)).exists
    have hn : down o (f (u n)) ∈ K := hu n
    exact hy (show down o (old o y) ∈ K from (congrArg (down o) he).symm ▸ hn)
  | inr D =>
    change o ∈ K
    by_contra ho
    let v := down o ∘ f ∘ u
    have hv (n) : v n ∈ K := hu n
    have he : old o ∘ v = f ∘ u := by
      funext n
      have hn : down o (f (u n)) ∈ K := hu n
      change old o (down o (f (u n))) = f (u n)
      cases h : f (u n) with
      | inl x => rfl
      | inr E => rw [h] at hn; exact (ho hn).elim
    rw [ha, ← he] at ht'
    have hcl : IsClosed (range v) := by
      apply isClosed_range_of_not_tendsto
      intro x φ hφ hx
      have hxK : x ∈ K := hk.mem_of_tendsto hx (Eventually.of_forall fun n ↦ hv (φ n))
      have hsub : insert x (range (v ∘ φ)) ⊆ K :=
        insert_subset hxK (range_subset_iff.mpr fun n ↦ hv (φ n))
      obtain ⟨n, hn⟩ := (hφ.tendsto_atTop.eventually (escape o ht' _
        hx.isCompact_insert_range.isClosed ((countable_range _).insert x)
        (fun h ↦ ho (hsub h)))).exists
      exact hn (Or.inr (mem_range_self n))
    obtain ⟨n, hn⟩ := (escape o ht' _ hcl (countable_range _)
      (fun h ↦ ho (range_subset_iff.mpr hv h))).exists
    exact hn (mem_range_self n)

end TopologyByExample.Anchor
