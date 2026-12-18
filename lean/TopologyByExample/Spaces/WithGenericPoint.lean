/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.HereditaryCovering

/-!
# A hereditarily separable space with a dispersion point that is not hereditarily Lindelöf

Given a space `Y`, adjoin a point `g` that lies in every nonempty open set: the open sets of
`WithGeneric Y` are the empty set and the sets `{g} ∪ V` with `V` open in `Y`. The space `Y` sits
in it as a subspace, the complement of `g`, and the new space is connected, since any two nonempty
open sets meet in `g`. A subspace containing `g` has the dense point `g`; a subspace avoiding `g` is
a subspace of `Y`. So:

* if `Y` is totally disconnected, then `g` is a dispersion point;
* if `Y` is hereditarily separable, so is `WithGeneric Y`;
* if `Y` is not Lindelöf, then `WithGeneric Y` is not hereditarily Lindelöf.

The countable ordinals with the Cantor topology refined by initial segments
(`TopologyByExample.OmegaOneInitialCantor`) are totally separated, hereditarily separable and not
Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WithGenericPoint

universe u

/-- A space `Y` with an added point lying in every nonempty open set. -/
def WithGeneric (Y : Type u) : Type u := Option Y

variable {Y : Type u} [TopologicalSpace Y]

/-- The added point. -/
def gen : WithGeneric Y := none

/-- The inclusion of `Y`. -/
def emb : Y → WithGeneric Y := some

/-- The open sets are the empty set and the sets `{g} ∪ V` with `V` open in `Y`. -/
instance : TopologicalSpace (WithGeneric Y) where
  IsOpen U := U = ∅ ∨ (gen ∈ U ∧ IsOpen (emb ⁻¹' U))
  isOpen_univ := Or.inr ⟨trivial, isOpen_univ⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨hs1, hs2⟩
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ⟨ht1, ht2⟩
    · exact Or.inl (inter_empty s)
    exact Or.inr ⟨⟨hs1, ht1⟩, hs2.inter ht2⟩
  isOpen_sUnion F hF := by
    by_cases h : ∃ U ∈ F, gen ∈ U
    · obtain ⟨U, hU, hgU⟩ := h
      refine Or.inr ⟨⟨U, hU, hgU⟩, ?_⟩
      rw [preimage_sUnion]
      exact isOpen_biUnion fun V hV ↦ (hF V hV).elim (fun h ↦ h ▸ isOpen_empty) (·.2)
    · push Not at h
      exact Or.inl (sUnion_eq_empty.2 fun U hU ↦ (hF U hU).resolve_right fun h' ↦ h U hU h'.1)

/-- Open sets of `WithGeneric Y`, unfolded. -/
theorem isOpen_iff {U : Set (WithGeneric Y)} :
    IsOpen U ↔ U = ∅ ∨ (gen ∈ U ∧ IsOpen (emb ⁻¹' U)) := Iff.rfl

/-- Every nonempty open set contains the added point. -/
theorem gen_mem {U : Set (WithGeneric Y)} (hU : IsOpen U) (hne : U.Nonempty) : gen ∈ U := by
  rcases hU with rfl | ⟨h, -⟩
  · exact (not_nonempty_empty hne).elim
  · exact h

omit [TopologicalSpace Y] in
/-- Every point other than the added one lies in the image of `Y`. -/
theorem exists_emb_eq {x : WithGeneric Y} (hx : x ≠ gen) : ∃ y, emb y = x := by
  rcases x with _ | y
  · exact (hx rfl).elim
  · exact ⟨y, rfl⟩

/-- `Y` is a subspace of `WithGeneric Y`. -/
theorem isInducing_emb : IsInducing (emb : Y → WithGeneric Y) := by
  refine ⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    have h : emb ⁻¹' insert gen (emb '' V) = V := by
      ext y
      constructor
      · rintro (h | ⟨z, hz, hzy⟩)
        · cases h
        · rwa [← Option.some_injective _ hzy]
      · exact fun hy ↦ Or.inr ⟨y, hy, rfl⟩
    exact ⟨insert gen (emb '' V), Or.inr ⟨mem_insert _ _, by rwa [h]⟩, h⟩
  · rintro ⟨U, hU | ⟨-, hU⟩, rfl⟩
    · rw [hU, preimage_empty]
      exact isOpen_empty
    · exact hU

/-- The space with the added point is preconnected. -/
instance : PreconnectedSpace (WithGeneric Y) where
  isPreconnected_univ := by
    intro U V hU hV _ hUne hVne
    rw [univ_inter] at hUne hVne ⊢
    exact ⟨gen, gen_mem hU hUne, gen_mem hV hVne⟩

/-- If `Y` is totally disconnected, the added point is a dispersion point. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace Y] : HasDispersionPoint (WithGeneric Y) := by
  refine ⟨⟨gen, fun t ht htc ↦ ?_⟩⟩
  have ht' : emb '' (emb ⁻¹' t) = t := by
    refine image_preimage_eq_of_subset fun x hx ↦ ?_
    exact exists_emb_eq (ht hx)
  rw [← ht'] at htc ⊢
  have := (isInducing_emb.isPreconnected_image).1 htc
  exact (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) this).image _

/-- If `Y` is hereditarily separable, so is `WithGeneric Y`. -/
theorem hereditarilySeparableSpace [HereditarilySeparableSpace Y] :
    HereditarilySeparableSpace (WithGeneric Y) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  by_cases hg : gen ∈ S
  · refine ⟨{gen}, singleton_subset_iff.2 hg, countable_singleton _, fun x _ ↦ ?_⟩
    refine mem_closure_iff.2 fun o ho hxo ↦ ⟨gen, gen_mem ho ⟨x, hxo⟩, rfl⟩
  · obtain ⟨E, hES, hEc, hSE⟩ :=
      HereditarilySeparableSpace.exists_countable_subset_closure (emb ⁻¹' S)
    refine ⟨emb '' E, image_subset_iff.2 hES, hEc.image _, fun x hx ↦ ?_⟩
    obtain ⟨y, rfl⟩ := exists_emb_eq (fun h : x = gen ↦ hg (h ▸ hx))
    exact image_closure_subset_closure_image isInducing_emb.continuous ⟨y, hSE hx, rfl⟩

/-- If `Y` is not Lindelöf, then `WithGeneric Y` is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace (hY : ¬ LindelofSpace Y) :
    ¬ HereditarilyLindelofSpace (WithGeneric Y) := by
  intro h
  have := HereditarilyLindelofSpace.isLindelof (emb '' (univ : Set Y))
  exact hY (isLindelof_univ_iff.1 ((isInducing_emb.isLindelof_iff).2 this))

end TopologyByExample.WithGenericPoint
