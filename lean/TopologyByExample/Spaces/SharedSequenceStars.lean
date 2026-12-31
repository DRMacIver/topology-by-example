/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedSequenceNetworks
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Analysis.Real.Cardinality

/-!
# Star covers and the density of the shared sequence spaces

When every private joint sees the shared sequence, the sequence has full
star for any open cover. If only the inner joints see it, a countable
family of basic sets misses the outer joints of all but countably many
branches even after taking the star. In both spaces the private isolated
points force the density to be at least the number of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.SharedSequence

open Space StarCover

variable {I : Type} {full : Bool}

/-- The shared sequence has full star when all branches attach at both joints. -/
theorem stronglyStarLindelof : StronglyStarLindelof (Space I true) := by
  intro U ho hu
  let d (n : ℕ) : Space I true := pt (.inl n)
  have hit (s : Index I) (b : Bool) (V : Set (Space I true)) (hv : V ∈ U)
      (h : joint s b ∈ V) : (range d ∩ V).Nonempty ∧ pt s ∈ V := by
    obtain ⟨k, hk⟩ := ho V hv s b h
    have hy : pt s ∈ V := hk (Or.inl (Or.inl (Or.inl rfl)))
    refine ⟨?_, hy⟩
    rcases s with n | ⟨i, c⟩
    · exact ⟨d n, mem_range_self n, hy⟩
    exact ⟨d k, mem_range_self k, hk (Or.inr ⟨Or.inr rfl, k, le_rfl, rfl⟩)⟩
  refine ⟨range d, countable_range _, eq_univ_of_forall ?_⟩
  rintro (s | ⟨s, b⟩)
  · obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hu ▸ mem_univ (joint s false))
    exact mem_sUnion.mpr ⟨V, ⟨hv, (hit s false V hv hx).1⟩, (hit s false V hv hx).2⟩
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hu ▸ mem_univ (joint s b))
  exact mem_sUnion.mpr ⟨V, ⟨hv, (hit s b V hv hx).1⟩, hx⟩

private def label : Space I full → Option I
  | pt (.inl _) | joint (.inl _) _ => none
  | pt (.inr (i, _)) | joint (.inr (i, _)) _ => some i

private theorem finite_labels (s : Index I) :
    (label '' block false s 0).Finite := by
  refine (((finite_fixed false s).image label).insert none).subset ?_
  rintro _ ⟨x, h | ⟨_, n, _, rfl⟩, rfl⟩
  · exact Or.inr (mem_image_of_mem _ h)
  exact Or.inl rfl

private theorem outer_label {i : I} {x : Space I false} (h : x ∈ block false (.inr (i, false)) 0) :
    label x = some i := by
  rcases h with ((rfl | rfl) | ⟨b, rfl⟩) | ⟨h | h, _⟩
  · rfl
  · rfl
  · rfl
  · cases h
  cases h

/-- If the outer joint does not see the sequence, even a countable subfamily
cannot reach all outer joints when there are uncountably many branches. -/
theorem not_starLindelof [Uncountable I] : ¬ StarLindelof (Space I false) := by
  let U (s : Index I) := block false s 0
  have hc : ⋃₀ range U = Set.univ := by
    apply eq_univ_of_forall
    rintro (s | ⟨s, b⟩)
    · exact mem_sUnion.mpr ⟨_, mem_range_self s, Or.inl (Or.inl (Or.inl rfl))⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self s, joint_mem⟩
  intro h
  obtain ⟨F, hf, hF, he⟩ := h (range U) (forall_mem_range.mpr fun s ↦ isOpen_block _ s _) hc
  have hl : (label '' ⋃₀ F).Countable := by
    rw [sUnion_eq_biUnion, image_iUnion₂]
    refine (show F.Countable from hF).biUnion fun V hv ↦ ?_
    obtain ⟨s, rfl⟩ := hf hv
    exact (finite_labels s).countable
  apply not_countable_univ (α := I)
  refine (hl.preimage (Option.some_injective I)).mono fun i _ ↦ ?_
  have hi : joint (.inr (i, false)) false ∈ StarCover.star (⋃₀ F) (range U) := he ▸ mem_univ _
  obtain ⟨_, ⟨⟨s, rfl⟩, x, hx, hxs⟩, hs⟩ := mem_sUnion.mp hi
  obtain rfl := (joint_mem_iff.mp hs).symm
  exact ⟨x, hx, outer_label hxs⟩

/-- For real labels the isolated points give the density upper bound. -/
theorem smallDensity : Cardinals.density (Space ℝ full) ≤ 𝔠 := by
  have hd : Dense (range (pt : Index ℝ → Space ℝ full)) := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨s | ⟨s, b⟩, h⟩
    · exact ⟨_, h, mem_range_self s⟩
    obtain ⟨k, hk⟩ := hu s b h
    exact ⟨_, hk (Or.inl (Or.inl (Or.inl rfl))), mem_range_self s⟩
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, hd, mk_range_le.trans ?_⟩
  simp only [Index, mk_sum, mk_prod, lift_id, mk_nat, mk_real, mk_bool,
    continuum_mul_ofNat, aleph0_add_continuum, le_refl]

/-- The private singletons with labels in the power set of the reals
preclude a dense set of size at most the continuum. -/
theorem not_smallDensity : ¬ Cardinals.density (Space (Set ℝ) full) ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hD⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let f (i : Set ℝ) : D := ⟨pt (.inr (i, true)), hd.mem_of_isOpen_singleton (isOpen_pt _ _)⟩
  have hi : Function.Injective f := by
    intro i j e
    exact (Prod.mk.inj (Sum.inr.inj (pt.inj (congrArg Subtype.val e)))).1
  have hle := (mk_le_of_injective hi).trans hD
  rw [mk_set, mk_real] at hle
  exact (cantor _).not_ge hle

end TopologyByExample.SharedSequence
