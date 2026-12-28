/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Forces.Truth
import TopologyByExample.Forcing.Names.Pools
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Extension.Decisions

/-!
# Uncountable sets added by a countable poset

Let `P` be a poset which is countable in the ground model. Then an uncountable set of the extension
which consists of elements of a set of the ground model contains an uncountable set of the ground
model (`exists_ground_subset_of_countable`): one of the countably many conditions in the generic
filter forces uncountably many elements into it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `P` be a poset which is countable in the ground model. An uncountable set of the extension
which consists of elements of a set of the ground model has an uncountable subset in the ground
model. -/
theorem exists_ground_subset_of_countable (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (hP : IsCountableIn M.carrier P.P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {Y Z : ZFSet.{u}}
    (hY : Y ∈ (M.extend P hG).carrier) (hZ : Z ∈ M.carrier) (hYZ : Y ⊆ Z)
    (hYu : ¬ IsCountableIn (M.extend P hG).carrier Y) :
    ∃ X ∈ M.carrier, X ⊆ Y ∧ ¬ IsCountableIn M.carrier X := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  obtain ⟨τ, hτ, hτn, rfl⟩ := id hY
  have hd := definable3_forcesMem_check M P hZ
  have hC := P.P_mem
  set W := ZFSet.pairSep (fun p x ↦ x ∈ Z ∧ ForcesMem P p (check P.one x) τ) P.P Z with hWd
  have hW : W ∈ M.carrier := pairSep_mem (by zfdef [hd]) hC hZ
  have hWN := hsub hW
  have htruth {x} (hx : x ∈ Z) :=
    truth_mem hG (check_mem P.one_mem (trans hZ hx)) hτ (isName_check P.one_mem_P x) hτn
  simp only [val_check hG.one_mem] at htruth
  obtain ⟨p, hp, hu⟩ := exists_uncountable_class hY (hsub hC)
    (hP.in_larger_model hsub) hYu (R := fun x p ↦ p ∈ genericSet P G ∧ ZFSet.pair p x ∈ W)
    (by zfdef) fun x hx ↦ by
      obtain ⟨p, hp, h⟩ := (htruth (hYZ hx)).mp hx
      exact ⟨p, hG.subset hp, (mem_genericSet hG.subset).mpr hp,
        pair_mem_pairSep.mpr ⟨hG.subset hp, hYZ hx, hYZ hx, h⟩⟩
  have hpM := trans hC hp
  have hpN := hsub hpM
  have hX : ZFSet.sep (fun x ↦ ZFSet.pair p x ∈ W) Z ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) hZ
  have hpG : p ∈ G := by
    by_contra hpG
    have hX := sep_mem_of_definable (P := fun x ↦ p ∈ genericSet P G ∧ ZFSet.pair p x ∈ W)
      (by zfdef) hY
    refine hu (isCountableIn_of_isFiniteIn hX (isFiniteIn_of_finite hX
      (Set.finite_empty.subset fun x hx ↦ ?_)))
    exact hpG ((mem_genericSet hG.subset).mp (ZFSet.mem_sep.mp hx).2.1)
  refine ⟨_, hX, fun x hx ↦ ?_, fun hc ↦ hu (isCountableIn_of_subset
    (sep_mem_of_definable (by zfdef) hY) (hsub hX) (fun x hx ↦ ?_)
    (hc.in_larger_model hsub))⟩
  · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    exact (htruth hx).mpr ⟨p, hpG, (pair_mem_pairSep.mp h).2.2.2⟩
  · obtain ⟨hx, -, h⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hYZ hx, h⟩

end TopologyByExample.Forcing
