/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Topology.Separation.GDelta

/-!
# Complete Baireness via uncountable compact sets

A subspace of a Polish space that meets every uncountable
compact set is completely Baire. By taking closures it suffices
to prove the Baire assertion for dense subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CompletelyBaire

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PolishSpace Y]

/-- A dense embedding with range meeting each uncountable compact
subset of a Polish space has a Baire domain. -/
theorem baire_of_dense_hits {f : X → Y} (hf : IsEmbedding f) (hd : DenseRange f)
    (hits : ∀ K : Set Y, IsCompact K → ¬ K.Countable → (K ∩ range f).Nonempty) :
    BaireSpace X := by
  constructor
  intro U ho hu
  choose V hv he using fun n ↦ hf.isInducing.isOpen_iff.mp (ho n)
  have hdv (n : ℕ) : Dense (V n) := by
    refine (hd.dense_image hf.continuous (hu n)).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    exact (show x ∈ f ⁻¹' V n by rw [he]; exact hx)
  refine dense_iff_inter_open.mpr ?_
  rintro W hw ⟨x, hx⟩
  obtain ⟨A, ha, rfl⟩ := hf.isInducing.isOpen_iff.mp hw
  let T := A ∩ ⋂ n, V n
  have hg := IsGδ.iInter_of_isOpen hv
  suffices h : (T ∩ range f).Nonempty by
    obtain ⟨_, ⟨hy, hv'⟩, y, rfl⟩ := h
    exact ⟨y, hy, mem_iInter.mpr fun n ↦ he n ▸ mem_iInter.mp hv' n⟩
  by_contra hn
  have htc : T.Countable := by
    by_contra h
    have : PolishSpace T := (ha.isGδ.inter hg).polishSpace
    obtain ⟨g, hge⟩ := ContainsCantorSet.of_polish (X := T) (fun hc ↦ h hc.to_set)
    let z := (Subtype.val : T → Y) ∘ g
    have hz : IsEmbedding z := IsEmbedding.subtypeVal.comp hge
    have hu : ¬ (range z).Countable := by
      intro hc
      have : Countable (ℕ → Bool) :=
        countable_univ_iff.mp (by simpa using hc.preimage hz.injective)
      exact ContainsCantorSet.not_compactSetsCountable (X := ℕ → Bool)
        ⟨id, IsEmbedding.id⟩ CompactSetsCountable.of_countable
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hits _ (isCompact_range hz.continuous) hu
    exact hn ⟨_, (g p).property, hp⟩
  have hdt : Dense Tᶜ := hd.mono fun y hy ht ↦ hn ⟨y, ht, hy⟩
  have hdg := Dense.inter_of_Gδ hg htc.isGδ_compl (dense_iInter_of_isOpen_nat hv hdv) hdt
  obtain ⟨y, hy, hyg, hyt⟩ := hdg.inter_open_nonempty A ha ⟨_, hx⟩
  exact hyt ⟨hy, hyg⟩

/-- Meeting all uncountable compact sets of a Polish space forces
complete Baireness of the subspace. -/
theorem of_hits {f : X → Y} (hf : IsEmbedding f)
    (hits : ∀ K : Set Y, IsCompact K → ¬ K.Countable → (K ∩ range f).Nonempty) :
    CompletelyBaire X := by
  intro F hs
  let K := closure (f '' F)
  let g : F → K := fun x ↦ ⟨f x.val, subset_closure (mem_image_of_mem _ x.property)⟩
  have he : IsEmbedding g :=
    IsEmbedding.subtypeVal.of_comp_iff.mp (hf.comp IsEmbedding.subtypeVal)
  have : PolishSpace K := isClosed_closure.isGδ.polishSpace
  have hd : DenseRange g := by
    intro p
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    change p.val ∈ closure (range (f ∘ (Subtype.val : F → X)))
    rw [range_comp, Subtype.range_val]
    exact p.property
  refine baire_of_dense_hits he hd ?_
  intro C hc hu
  have hu' : ¬ (Subtype.val '' C : Set Y).Countable :=
    fun h ↦ hu (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
  obtain ⟨_, ⟨p, hp, rfl⟩, x, hx⟩ := hits _ (hc.image continuous_subtypeVal) hu'
  have hfx : x ∈ F := hf.isInducing.isClosed_iff'.mp hs x (hx.symm ▸ p.property)
  exact ⟨p, hp, ⟨x, hfx⟩, Subtype.ext hx⟩

end TopologyByExample.CompletelyBaire
