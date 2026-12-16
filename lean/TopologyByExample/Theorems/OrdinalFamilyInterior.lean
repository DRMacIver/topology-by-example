/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Interval.Set.Infinite

/-!
# Interior in the remainder of a separated omega-one family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

/-- Every neighborhood of the limiting point contains an infinite subfamily remainder. -/
theorem infinite_nhds_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a)
    (O : Set ↥(closure (range f) \ range f)) (hO : O ∈ 𝓝 p) : O.Infinite := by
  classical
  let R := closure (range f) \ range f
  obtain ⟨W, hW, hWO⟩ := (mem_nhds_subtype R p O).mp hO
  obtain ⟨V, hVW, hV, hpV⟩ := mem_nhds_iff.mp hW
  obtain ⟨D, hD, hpD, hDV⟩ := exists_isClopen_mem_of_isOpen hV hpV
  obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
  let a : ℕ → OmegaOne := fun n ↦ (Infinite.natEmbedding (Ici m) n).val
  have hai : Function.Injective a := Subtype.val_injective.comp (Infinite.natEmbedding _).injective
  have ham (n) : m ≤ a n := (Infinite.natEmbedding (Ici m) n).property
  have hpair : Pairwise fun i j : ℕ ↦ Disjoint (U (a i) : Set X) (U (a j) : Set X) :=
    fun _ _ h ↦ hU (hai.ne h)
  let Q := closure (range (f ∘ a)) \ range (f ∘ a)
  let e : StoneCechRemainder ≃ₜ Q :=
    sequenceRemainderHomeomorph hS (f ∘ a) (U ∘ a) (fun n ↦ hf (a n)) hpair
  have hQR : Q ⊆ R := by
    change closure (range (f ∘ a)) \ range (f ∘ a) ⊆ R
    rw [range_comp]
    exact subfamily_remainder_subset f U hf hU (range a)
  have hQC : Q ⊆ (C m : Set X) := by
    apply (sdiff_subset : Q ⊆ closure (range (f ∘ a))).trans
    apply closure_minimal _ (C m).isClosed
    rintro _ ⟨n, rfl⟩
    exact htail m (a n) (ham n)
  let g : StoneCechRemainder → R := inclusion hQR ∘ e
  have hgi : Function.Injective g := (inclusion_injective hQR).comp e.injective
  have hgo : range g ⊆ O := by
    rintro _ ⟨u, rfl⟩
    apply hWO
    apply hVW
    apply hDV
    change (e u).val ∈ D
    have hc := hQC (e u).property
    simpa only [hm, Clopens.coe_mk] using hc
  exact (infinite_range_of_injective hgi).mono hgo

/-- Away from the limiting point, a separated omega-one family has countable local models. -/
theorem local_models_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a)
    (x : ↥(closure (range f) \ range f)) (hxp : x ≠ p) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (g : Y → ↥(closure (range f) \ range f)),
      IsOpenEmbedding g ∧ InfiniteGdeltaInterior Y ∧ x ∈ range g := by
  have hpx : p.val ≠ x.val := fun h ↦ hxp (Subtype.ext h.symm)
  obtain ⟨D, hD, hpD, hDx⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := x.val)).isOpen_compl hpx
  obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
  have hxC : x.val ∉ C m := by
    intro hx
    rw [hm] at hx
    exact hDx hx rfl
  exact exists_local_remainder_model hS f U hf hU (OmegaOne.countable_Iio m) (C m)
    (fun a ha ↦ htail m a (le_of_not_gt ha)) x hxC

/-- If the limiting point is a P-point of the remainder, every nonempty G-delta
has infinite interior. -/
theorem infiniteGdeltaInterior_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a) (hp : SpecialPoints.IsPPoint p) :
    InfiniteGdeltaInterior ↥(closure (range f) \ range f) :=
  infiniteGdeltaInterior_of_local hp
    (infinite_nhds_ordinal_remainder hS f U hf hU C p hCov htail)
    (local_models_ordinal_remainder hS f U hf hU C p hCov htail)

end TopologyByExample.ClopenPatterns
