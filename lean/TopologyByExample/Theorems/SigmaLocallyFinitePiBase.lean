/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Sigma-locally finite π-bases

A π-base only has to refine each nonempty open set somewhere. Countable
π-weight and the existence of a sigma-locally finite base both suffice
for the existence of such a π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A π-base that is a countable union of locally finite families. -/
def SigmaLocallyFinitePiBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), Cardinals.IsPiBase (⋃ n, B n) ∧
    ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))

namespace SigmaLocallyFinitePiBase

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- It suffices to give indexed families of open sets, allowing empty members. -/
theorem of_indexed {ι : ℕ → Type*} {F : ∀ n, ι n → Set X}
    (ho : ∀ n i, IsOpen (F n i)) (hl : ∀ n, LocallyFinite (F n))
    (hr : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n i, (F n i).Nonempty ∧ F n i ⊆ U) :
    SigmaLocallyFinitePiBase X := by
  let g (n : ℕ) (i : {i // (F n i).Nonempty}) := F n i.val
  refine ⟨fun n ↦ range (g n), ⟨?_, ?_⟩, ?_⟩
  · intro V hv
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
    exact ⟨ho n i, i.property⟩
  · intro U hu hn
    obtain ⟨n, i, hi, hs⟩ := hr U hu hn
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (f := g n) ⟨i, hi⟩⟩, hs⟩
  · intro n
    have h : LocallyFinite (g n) := (hl n).comp_injective Subtype.val_injective
    exact h.on_range

/-- A countable π-base splits into singleton families. -/
theorem of_countable [h : CountablePiWeight X] : SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hc⟩ := h.out
  rcases B.eq_empty_or_nonempty with he | hn
  · subst B
    exact ⟨fun _ ↦ ∅, by simpa using hb, fun _ ↦ locallyFinite_of_finite _⟩
  obtain ⟨b, rfl⟩ := hc.exists_eq_range hn
  exact ⟨fun n ↦ {b n}, by simpa only [iUnion_singleton_eq_range] using hb,
    fun _ ↦ locallyFinite_of_finite _⟩

/-- Every sigma-locally finite base gives a sigma-locally finite π-base. -/
theorem of_base [SigmaLocallyFiniteBase X] : SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine of_indexed (fun n i ↦ hb.isOpen (mem_iUnion.mpr ⟨n, i.property⟩)) hl ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hs⟩ := hb.mem_nhds_iff.mp (hu.mem_nhds hx)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨n, ⟨V, hn⟩, ⟨x, hxv⟩, hs⟩

/-- A weakly Lindelöf space with a sigma-locally finite π-base has countable π-weight. -/
theorem countable_of_weaklyLindelof [WeaklyLindelofSpace X] (h : SigmaLocallyFinitePiBase X) :
    CountablePiWeight X := by
  obtain ⟨B, hb, hl⟩ := h
  refine ⟨⋃ n, B n, hb, countable_iUnion fun n ↦ ?_⟩
  have hc := WeaklyLindelofSpace.countable_nonempty (hl n)
    (fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1)
  exact countable_univ_iff.mp (hc.mono fun b _ ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).2)

/-- A continuous map pulls a π-base back when every nonempty open set contains
the full preimage of some open set meeting the range, with the same true of
all nonempty open subsets of that set. -/
private theorem pull {f : X → Y} (hc : Continuous f) (h : SigmaLocallyFinitePiBase Y)
    (hr : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ V : Set Y, IsOpen V ∧ V.Nonempty ∧
      f ⁻¹' V ⊆ U ∧ ∀ W ⊆ V, IsOpen W → W.Nonempty → (f ⁻¹' W).Nonempty) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hl⟩ := h
  refine of_indexed (fun n i ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, i.property⟩)).1.preimage hc)
    (fun n ↦ (hl n).preimage_continuous hc) ?_
  intro U hu hn
  obtain ⟨V, hv, hnv, hs, hr'⟩ := hr U hu hn
  obtain ⟨W, hw, hsub⟩ := hb.2 V hv hnv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact ⟨n, ⟨W, hn⟩, hr' W hsub (hb.1 W hw).1 (hb.1 W hw).2, (preimage_mono hsub).trans hs⟩

/-- Open subspaces inherit sigma-locally finite π-bases. -/
theorem of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : SigmaLocallyFinitePiBase Y) :
    SigmaLocallyFinitePiBase X := by
  refine pull hf.continuous h fun U hu hn ↦ ⟨_, hf.isOpenMap _ hu, hn.image f,
    (preimage_image_eq _ hf.injective).subset, ?_⟩
  rintro W hs _ ⟨y, hy⟩
  obtain ⟨x, _, rfl⟩ := hs hy
  exact ⟨x, hy⟩

/-- Dense inducing maps pull back sigma-locally finite π-bases. -/
theorem of_dense_inducing {f : X → Y} (hf : IsInducing f) (hd : DenseRange f)
    (h : SigmaLocallyFinitePiBase Y) : SigmaLocallyFinitePiBase X := by
  refine pull hf.continuous h ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  refine ⟨V, hv, ⟨f x, hx⟩, Subset.rfl, fun W _ hw hn ↦ ?_⟩
  obtain ⟨y, hy, z, rfl⟩ := dense_iff_inter_open.mp hd _ hw hn
  exact ⟨z, hy⟩

/-- A surjection inducing the topology on its source preserves and reflects the property. -/
theorem induced_iff {f : X → Y} (hf : IsInducing f) (hs : Function.Surjective f) :
    SigmaLocallyFinitePiBase X ↔ SigmaLocallyFinitePiBase Y := by
  refine ⟨fun h ↦ ?_, of_dense_inducing hf hs.denseRange⟩
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  have hi : IsInducing g := hf.of_comp_iff.mp (by
    rw [show f ∘ g = id from funext hg]
    exact IsInducing.id)
  refine of_dense_inducing hi (fun x ↦ ?_) h
  rw [hf.closure_eq_preimage_closure_image]
  exact subset_closure (show f x ∈ f '' range g from ⟨g (f x), mem_range_self _, hg _⟩)

/-- Existence of a sigma-locally finite π-base is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : SigmaLocallyFinitePiBase X ↔ SigmaLocallyFinitePiBase Y :=
  induced_iff e.isInducing e.surjective

end SigmaLocallyFinitePiBase

end TopologyByExample
