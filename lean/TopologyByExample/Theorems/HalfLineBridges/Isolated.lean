/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Orbit
public import TopologyByExample.Theorems.HalfLineBridges.Dispersion

/-!
# Uncountably many homeomorphism orbits

A set contained in the kernel of the first pole and meeting the
centres has an isolated point. In particular every orbit through
a non-leaf is discrete. Countable spread then gives the bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Invariance

open Circles Bands

attribute [local instance] Bands.two_pos

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem alone_junction {S : Set (Space T)} (ha : Disjoint S (range (blocks T)))
    (ij : T.leaf × T.leaf) :
    ∃ U ∈ 𝓝 (bridges T (block ij 0)), U ∩ S ⊆ {bridges T (block ij 0)} := by
  let f := bridges T ∘ block ij
  have hf : IsOpenEmbedding f := (open_bridges T).comp (block_embedding ij)
  refine ⟨f '' Ioo (-1 : ℝ) 1, hf.image_mem_nhds.mpr
    (isOpen_Ioo.mem_nhds ⟨neg_one_lt_zero, zero_lt_one⟩), ?_⟩
  rintro _ ⟨⟨t, ht, rfl⟩, hs⟩
  rcases lt_trichotomy t 0 with hl | rfl | hr
  · exact (disjoint_left.mp ha hs ((shared T _).mpr ⟨(ij, false, ⟨t, ht.1, hl⟩), rfl⟩)).elim
  · exact rfl
  refine (disjoint_left.mp ha hs ((shared T _).mpr
    ⟨(ij, true, ⟨-t, neg_lt_neg ht.2, neg_neg_of_pos hr⟩), ?_⟩)).elim
  change block ij (- -t) = block ij t
  rw [neg_neg]

variable [TopologicalSpace X]

theorem isolated (h : Realizes T) {S : Set (Space T)} (hs : S ⊆ kernel (p T))
    (hx : (embed T ⁻¹' S).Nonempty) : ∃ y ∈ S, ∃ V ∈ 𝓝 y, V ∩ S ⊆ {y} := by
  by_cases ha : Disjoint S (range (blocks T))
  · obtain ⟨x, hx, U, hu, hu'⟩ :=
      (scatteredSpace_iff_exists_isolated.mp (scattered T h)) _ hx
    by_cases hj : ∃ ij : T.leaf × T.leaf, bridges T (block ij 0) ∈ S
    · obtain ⟨ij, hij⟩ := hj
      exact ⟨_, hij, alone_junction T ha ij⟩
    refine ⟨embed T x, hx, _, region_nhds T h hu, ?_⟩
    rintro y ⟨⟨z, hz, hz'⟩, hy⟩
    change y ∈ cell T.leaf z at hz'
    rcases hz' with he | ⟨i, -, b, ⟨s, -, he⟩ | ⟨-, j, he⟩⟩
    · have he' : y = embed T z := he
      rw [he'] at hy ⊢
      exact congrArg (embed T) (show z = x from hu' ⟨hz, hy⟩)
    · exact (disjoint_left.mp ha hy ⟨block (i, b) s, he⟩).elim
    have he' : y = bridges T (block (i, j) 0) := he
    exact (hj ⟨(i, j), he' ▸ hy⟩).elim
  obtain ⟨_, hy, v, rfl⟩ := not_disjoint_iff.mp ha
  refine ⟨_, hy, range (blocks T),
    (open_blocks T).isOpen_range.mem_nhds (mem_range_self v), ?_⟩
  rintro _ ⟨⟨w, rfl⟩, hw⟩
  exact congrArg (blocks T) ((hausdorff (open_blocks T) (hs hw)).trans
    (hausdorff (open_blocks T) (hs hy)).symm)

theorem many_orbits [T1Space X] [CountableSpread (Space T)] (h : Realizes T)
    (hl : ¬T.leafᶜ.Countable) (hs : ∀ x : X, ∃ U ∈ 𝓝 x, (closure U).Countable) :
    ¬Countable (Quotient (homeoOrbitSetoid (Space T))) := by
  have hu : ¬(embed T '' T.leafᶜ).Countable := by
    intro hc
    exact hl ((hc.preimage (embedding T h).injective).mono (subset_preimage_image _ _))
  refine uncountable_orbits hu ?_
  rintro _ ⟨x, hx, rfl⟩
  refine CountableSpread.out _ (orbit_discrete (isolated T h ?_
    ⟨x, Homeomorph.refl _, rfl⟩))
  rintro _ ⟨e, rfl⟩
  have hy := invariant e (show embed T x ∈ kernel (p T) from closure_at_first T h hx)
  rwa [fixed T h hl hs e] at hy

end Invariance

end TopologyByExample.HalfLineBridges
