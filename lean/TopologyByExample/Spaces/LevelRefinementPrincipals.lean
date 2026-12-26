/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementBeta
public import TopologyByExample.Spaces.LevelRefinementFacts
public import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.CountableChainCondition

/-!
# The principal ultrafilters in a level refinement

The principal ultrafilters stay dense when they use only finitely many levels.
When they have distinct heights the free ultrafilters form an open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- The underlying set has the full cardinality of βℕ. -/
theorem cardinal : Cardinal.mk (Space h) = κ :=
  (Cardinal.mk_congr (equiv h)).trans cardinal_ambient

/-- The two principal points at zero and one are distinct. -/
theorem nontrivial : Nontrivial (Space h) :=
  ⟨⟨pure 0⟩, ⟨pure 1⟩, fun e ↦ zero_ne_one (Ultrafilter.pure_injective (congrArg Space.val e))⟩

/-- Any set of principal ultrafilters is open in the ordinary compactification. -/
theorem open_principals {S : Set (Ultrafilter ℕ)} (hs : S ⊆ principals) : IsOpen S := by
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  obtain ⟨n, rfl⟩ := hs hp
  refine ⟨_, ?_, ultrafilter_isOpen_basic {n}, by exact rfl⟩
  intro q hq
  obtain ⟨m, hm, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hq
  exact (show m = n from hm).symm ▸ hp

/-- Bounded height on the principal ultrafilters preserves their density. -/
theorem dense_principals (hp : (h '' principals).Finite) :
    Dense ((Space.val : Space h → _) ⁻¹' principals) := by
  intro p
  rw [closure_bounded hp]
  exact denseRange_pure p.val

/-- A countable dense set of isolated points remains. -/
theorem separable (hp : (h '' principals).Finite) : SeparableSpace (Space h) :=
  ⟨_, principals_countable.preimage (equiv h).injective, dense_principals hp⟩

/-- The closure of an open set is determined by the principal points in it. -/
theorem extremallyDisconnected (hp : (h '' principals).Finite) :
    ExtremallyDisconnected (Space h) := by
  let D := (Space.val : Space h → _) ⁻¹' principals
  constructor
  intro U hu
  have he : closure U = closure (U ∩ D) := Subset.antisymm
    (closure_minimal ((dense_principals hp).open_subset_closure_inter hu) isClosed_closure)
    (closure_mono inter_subset_left)
  have hi : Space.val '' (U ∩ D) ⊆ principals := image_subset_iff.mpr inter_subset_right
  have := StoneCechNaturals.extremallyDisconnected
  rw [he, ← preimage_image_eq (U ∩ D) (equiv h).injective,
    show ⇑(equiv h) = Space.val from rfl, closure_bounded (hp.subset (image_mono hi))]
  exact (ExtremallyDisconnected.open_closure _ (open_principals hi)).preimage continuous_val

/-- For injective heights the isolated points form a small set. -/
theorem small_principals (hp : InjOn h principals) : Small h principals := by
  refine ⟨fun n ↦ Set.Subsingleton.finite ?_, (fun x ↦ {x}),
    fun x hx ↦ ⟨open_principals (singleton_subset_iff.mpr hx), rfl⟩, fun y ↦ ?_⟩
  · intro x hx y hy
    exact hp hx.1 hy.1 (hx.2.trans hy.2.symm)
  exact (finite_singleton y).subset fun x hx ↦ (show y = x from hx.2).symm

/-- The free ultrafilters in a refinement. -/
def free (h : Ultrafilter ℕ → ℕ) : Set (Space h) := Space.val ⁻¹' principalsᶜ

/-- The identity on free ultrafilters, from the refined to the ordinary topology. -/
def forget (p : free h) : StoneCechRemainder := ⟨p.val.val, p.property⟩

/-- The original remainder is a continuous image of the refined one. -/
theorem forget_continuous : Continuous (forget (h := h)) :=
  (continuous_val.comp continuous_subtypeVal).subtype_mk _

/-- Each original free ultrafilter is still a point of the refinement. -/
theorem forget_surjective : Surjective (forget (h := h)) :=
  fun p ↦ ⟨⟨⟨p.val⟩, p.property⟩, rfl⟩

/-- The remainder is open when the principal ultrafilters have distinct heights. -/
theorem open_free (hp : InjOn h principals) : IsOpen (free h) :=
  (small_principals hp).isClosed.isOpen_compl

/-- The disjoint open family in the ordinary remainder persists in the refinement. -/
theorem not_ccc (hp : InjOn h principals) :
    ¬∀ S : Set (Set (Space h)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun hc ↦ StoneCechRemainder.not_countableChainCondition
    (ccc_of_continuous_surjective (forget_continuous (h := h)) forget_surjective
      (ccc_of_isOpenEmbedding (open_free hp).isOpenEmbedding_subtypeVal hc))

end TopologyByExample.LevelRefinement.Beta
