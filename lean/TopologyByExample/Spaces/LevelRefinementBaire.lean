/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementRemainder
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The Baire property for ideal refinements of βℕ

A dense open set in the refined remainder contains an ordinary dense
open set. The Baire property follows first for the refined remainder
and then for the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- A dense refined open set in the remainder has dense ordinary interior. -/
theorem dense_interior {D : Set (free h)} (ho : IsOpen D) (hd : Dense D) :
    Dense (interior (forget '' D)) := by
  refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
  obtain ⟨V', hv', hi, ht⟩ := ordinary_interior ((hv.preimage forget_continuous).inter ho).isGδ
    (hd.inter_open_nonempty _ (hv.preimage forget_continuous) (hn.preimage forget_surjective))
  have hs : V' ⊆ V ∩ (forget '' D) := by
    intro q hq
    obtain ⟨x, rfl⟩ := forget_surjective (h := h) q
    exact ⟨(ht hq).1, x, (ht hq).2, rfl⟩
  obtain ⟨p, hp⟩ := hi.nonempty
  exact ⟨p, (hs hp).1, hv'.subset_interior_iff.mpr (hs.trans inter_subset_right) hp⟩

/-- Baire's theorem for the ordinary remainder controls the refined one. -/
theorem baire_free : BaireSpace (free h) := by
  constructor
  intro D ho hd
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨V, hv, hi, ht⟩ := ordinary_interior hu.isGδ hn
  have hd' := dense_iInter_of_isOpen_nat (fun _ ↦ isOpen_interior)
    (fun n ↦ dense_interior (ho n) (hd n))
  obtain ⟨p, hp, hp'⟩ := hd'.inter_open_nonempty V hv hi.nonempty
  obtain ⟨x, rfl⟩ := forget_surjective (h := h) p
  exact ⟨x, ht hp, mem_iInter.mpr fun n ↦
    forget_injective.mem_set_image.mp (interior_subset (mem_iInter.mp hp' n))⟩

/-- Each principal point is isolated in every refinement. -/
theorem isolated {p : Space h} (hp : p.val ∈ principals) : IsOpen ({p} : Set (Space h)) := by
  have he : ({p} : Set (Space h)) = Space.val ⁻¹' {p.val} :=
    Set.ext fun _ ↦ ⟨fun e ↦ congrArg Space.val e, fun e ↦ Space.ext e⟩
  rw [he]
  exact (open_principals (singleton_subset_iff.mpr hp)).preimage continuous_val

/-- Every refinement is a Baire space, independently of the behaviour of the principals. -/
theorem baire : BaireSpace (Space h) := by
  constructor
  intro D ho hd
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_cases hs : U ⊆ free h
  · have := baire_free (h := h)
    have : BaireSpace U :=
      (IsOpenEmbedding.inclusion hs (hu.preimage continuous_subtypeVal)).baireSpace
    have hd' := dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage continuous_subtypeVal)
      (fun n ↦ (hd n).preimage hu.isOpenMap_subtypeVal)
    have : Nonempty U := hn.to_subtype
    obtain ⟨p, hp⟩ := hd'.nonempty
    exact ⟨p.val, p.property, mem_iInter.mpr fun n ↦ mem_iInter.mp hp n⟩
  obtain ⟨p, hp, hx⟩ := not_subset.mp hs
  have hi := isolated (p := p) (not_not.mp hx)
  refine ⟨p, hp, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨q, hq, hdq⟩ := (hd n).inter_open_nonempty _ hi (singleton_nonempty p)
  exact (show q = p from hq) ▸ hdq

end TopologyByExample.LevelRefinement.Beta
