/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# Point star covering under Hausdorff separation

Pairwise separation within finite blocks of increasing size is enough
to rule out finite point selections over an infinite closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- In a collectionwise Hausdorff space, countable point star selections
force countable extent. -/
theorem StronglyStarLindelof.countableExtent [CollectionwiseHausdorffSpace X]
    (h : StronglyStarLindelof X) : ∀ A : Set X, ¬A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine countableExtent_iff.mpr fun D hc hd ↦ ?_
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  obtain ⟨A, ha, hh⟩ := PointStar.hit_discrete h hc hd (f := (Subtype.val : D → X))
    Subtype.val_injective (fun d ↦ d.property) U ho hm
  choose f hf he using hh
  have hi : Function.Injective f := by
    intro d e hde
    by_contra hn
    exact disjoint_left.mp (hp hn) (he d) (hde.symm ▸ he e)
  have hA : A.Countable := ha
  exact countable_coe_iff.mp (countable_univ_iff.mp ((hA.preimage hi).mono fun d _ ↦ hf d))

/-- Each block needs as many selected points as it has disjoint neighbourhoods. -/
private theorem impossible_blocks [T2Space X] (h : StronglyStarCompact X) {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) (hi : D.Infinite) : False := by
  let I := Σ n : ℕ, Fin n
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat I
  let e := hi.natEmbedding D
  let f (i : I) := (e (g i)).val
  have hf : Function.Injective f := Subtype.val_injective.comp (e.injective.comp hg)
  let F (n : ℕ) (i : Fin n) := f ⟨n, i⟩
  choose V hv hp using fun n ↦ (finite_range (F n)).t2_separation
  let U (i : I) := V i.1 (f i)
  obtain ⟨A, ha, hh⟩ := PointStar.hit_discrete h hc hd hf (fun i ↦ (e (g i)).property)
    U (fun i ↦ (hv _ _).2) (fun i ↦ (hv _ _).1)
  let := Set.Finite.fintype (show A.Finite from ha)
  let m := Fintype.card A + 1
  choose p hpA hpU using fun i : Fin m ↦ hh ⟨m, i⟩
  let q (i : Fin m) := (⟨p i, hpA i⟩ : A)
  have hq : Function.Injective q := by
    intro i j he
    have he' : p i = p j := congrArg Subtype.val he
    have hdis : F m i = F m j := by
      by_contra hne
      exact disjoint_left.mp (hp m (mem_range_self i) (mem_range_self j) hne)
        (hpU i) (he'.symm ▸ hpU j)
    exact Sigma.mk.inj_iff.mp (hf hdis) |>.2 |> eq_of_heq
  have hle := Fintype.card_le_of_injective q hq
  rw [Fintype.card_fin] at hle
  exact Nat.not_succ_le_self _ hle

/-- For Hausdorff spaces strong star-compactness implies countable compactness. -/
theorem StronglyStarCompact.countablyCompact [T2Space X] (h : StronglyStarCompact X) :
    CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr ?_)
  intro D _ hi
  by_contra hn
  have hn' : ∀ x, ¬AccPt x (𝓟 D) := fun x hx ↦ hn ⟨x, mem_univ _, hx⟩
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn'
  exact impossible_blocks h hc hd hi

end TopologyByExample.StarCover
