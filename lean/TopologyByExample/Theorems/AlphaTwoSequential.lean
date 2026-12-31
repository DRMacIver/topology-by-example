/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing the α properties on sequentially open subspaces

Every convergent set has only finitely many points outside a
sequentially open set containing its limit. Restrict the rows to
the subspace, make the selection there and take its image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- Each point of X belongs to an embedded copy of Y which contains
the tail of any sequence converging to a point of that copy. -/
@[expose] def SequentialCopies (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ x : X, ∃ f : Y → X, IsEmbedding f ∧ x ∈ range f ∧
    ∀ (y : Y) (v : ℕ → X), Tendsto v atTop (𝓝 (f y)) → ∀ᶠ i in atTop, v i ∈ range f

/-- All five α properties are local for covers by sequentially open copies. -/
theorem SequentialCopies.space (h : SequentialCopies X Y) (hy : Space k Y) : Space k X := by
  refine ⟨fun x s hs hd ↦ ?_⟩
  obtain ⟨f, hf, ⟨y, rfl⟩, hv⟩ := h x
  have he (i) : (s i \ range f).Finite := by
    by_contra hi
    have hc : Converges (f y) (s i \ range f) := fun U hu ↦
      ((hs i).2.2 U hu).subset (sdiff_subset_sdiff sdiff_subset Subset.rfl)
    obtain ⟨v, -, hm, ht⟩ := tendsto_of_infinite hc hi
    obtain ⟨j, hj⟩ := (hv y v ht).exists
    exact (hm j).2 hj
  let t (i) := f ⁻¹' s i
  have hi (i) : (t i).Infinite := by
    intro h
    apply (hs i).2.1
    apply ((h.image f).union (he i)).subset
    intro z hz
    by_cases hr : z ∈ range f
    · obtain ⟨w, rfl⟩ := hr
      exact .inl ⟨w, hz, rfl⟩
    exact .inr ⟨hz, hr⟩
  obtain ⟨A, ha, hc, hinf, ht, hk⟩ := hy.out y t
    (fun i ↦ ⟨(hs i).1.preimage hf.injective, hi i, (hs i).2.2.trace hf⟩)
    (fun h _ _ hij ↦ (hd h hij).preimage _)
  refine ⟨f '' A, ?_, hc.image _, hinf.image hf.injective.injOn, ht.map hf.continuous, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨i, hi⟩
  have ha' (i) (h : (t i \ A).Finite) : (s i \ f '' A).Finite := by
    apply ((h.image f).union (he i)).subset
    rintro z ⟨hz, h'⟩
    by_cases hr : z ∈ range f
    · obtain ⟨w, rfl⟩ := hr
      exact .inl ⟨w, ⟨hz, fun h ↦ h' ⟨w, h, rfl⟩⟩, rfl⟩
    exact .inr ⟨hz, hr⟩
  have he' (n) : s n ∩ f '' A = f '' (t n ∩ A) := (image_preimage_inter _ _ _).symm
  cases k <;> simp only [Captures, he'] at hk ⊢
  · exact fun n ↦ ha' n (hk n)
  · exact hk.mono fun n hn ↦ ha' n hn
  · exact fun n ↦ (hk n).image hf.injective.injOn
  · exact hk.mono fun _ hn ↦ Set.Infinite.image hf.injective.injOn hn
  exact hk.mono fun _ hn ↦ Set.Nonempty.image f hn

/-- On a nonempty space covered this way the converse follows by heredity. -/
theorem SequentialCopies.space_iff [Nonempty X] (h : SequentialCopies X Y) :
    Space k X ↔ Space k Y := by
  obtain ⟨f, hf, -⟩ := h (Classical.arbitrary X)
  exact ⟨fun _ ↦ of_embedding hf, h.space⟩

end TopologyByExample.Alpha
