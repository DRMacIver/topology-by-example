/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Rule
public import TopologyByExample.Forcing.OrbitTree.Coord
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
import TopologyByExample.Forcing.OrbitReals.Cone
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The moving list of reals

At each coordinate take the label of the successor node on the branch.
A trace prescription for each listed relation on the ordinals suffices for
this uncountable set to be a Q-set. Use the diagonal of the relation to
record the indices in a given subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitReals

open TransitiveModel OrbitTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {D N z : ZFSet.{u}}

private theorem moving_list (hG : IsGeneric (B.poset B.index_top) G)
    (hd : D ∈ M.carrier) (hz : z ∈ M.carrier) (hi : IsInjection N (cantorRealsIn M.carrier) z)
    (hn : ∀ ξ ∈ aleph1In M.carrier,
      node (branch (aleph1In M.carrier) D (B.coord G ∅)) ξ ∈ N) :
    ∃ U ∈ (M.extend _ hG).carrier, IsInjection (aleph1In M.carrier)
      (cantorRealsIn (M.extend _ hG).carrier) U ∧ ∀ ξ ∈ aleph1In M.carrier,
        apply U ξ = apply z (node (branch (aleph1In M.carrier) D (B.coord G ∅)) ξ) := by
  let V := M.extend _ hG
  let b := branch (aleph1In M.carrier) D (B.coord G ∅)
  have hs : M.carrier ⊆ V.carrier := B.subset_ext B.index_top hG
  have hw := hs aleph1In_mem
  have hb : b ∈ V.carrier := by
    unfold b
    rw [← read_eq hG]
    exact read_mem hw (hs hd) (genericSet_mem_genericExtension _ hG.toIsFilter)
  have hz' := hs hz
  have hm (ξ) (hξ : ξ ∈ aleph1In M.carrier) : apply z (node b ξ) ∈ cantorRealsIn V.carrier := by
    obtain ⟨hy, hf⟩ := mem_cantorRealsIn.mp (apply_mem_codomain hi.1 (hn ξ hξ))
    exact mem_cantorRealsIn.mpr ⟨hs hy, hf⟩
  obtain ⟨U, hu, hf, he⟩ := exists_selector_of_definable hw cantorRealsIn_mem
    (P := fun ξ y ↦ y = apply z (node b ξ)) (by unfold node; zfdef) fun ξ hξ ↦ ⟨_, hm ξ hξ, rfl⟩
  refine ⟨U, hu, isInjection_of_apply_inj hf ?_, he⟩
  intro ξ hξ η hη h
  rw [he ξ hξ, he η hη] at h
  exact (ZFSet.pair_inj.mp (hi.apply_inj (hn ξ hξ) (hn η hη) h)).1

/-- The Q-set is precisely the list of labels along the generic branch. -/
@[expose] def MovingQSet (V : Set ZFSet.{u}) [TransitiveModel V] (W b z : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, IsInjection W (cantorRealsIn V) U ∧
    (∀ ξ ∈ W, apply U ξ = apply z (node b ξ)) ∧
    ¬ IsCountableIn V (ran U) ∧ IsQSetIn V (ran U)

theorem MovingQSet.existsQSetIn {V : Set ZFSet.{u}} [TransitiveModel V] {W b : ZFSet.{u}}
    (h : MovingQSet V W b z) : ExistsQSetIn V := by
  obtain ⟨_, hu, -, -, hc, hq⟩ := h
  exact ⟨_, ran_mem hu, hc, hq⟩

/-- A trace on the moving list for each nice name yields an uncountable Q-set. -/
theorem movingQSet (hG : IsGeneric (B.poset B.index_top) G)
    (hd : D ∈ M.carrier) (hz : z ∈ M.carrier) (hi : IsInjection N (cantorRealsIn M.carrier) z)
    (hn : ∀ ξ ∈ aleph1In M.carrier,
      node (branch (aleph1In M.carrier) D (B.coord G ∅)) ξ ∈ N)
    (hsep : ∀ F ∈ fsNicePreorders M.carrier,
      ∃ ℱ ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier ℱ ∧
        ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ B.listed B.index_top F G ↔
          ∃ T ∈ ℱ, InTreeBody (apply z (node (branch (aleph1In M.carrier) D
            (B.coord G ∅)) ξ)) T) :
    MovingQSet (M.extend _ hG).carrier (aleph1In M.carrier)
      (branch (aleph1In M.carrier) D (B.coord G ∅)) z := by
  obtain ⟨U, hu, hi, he⟩ := moving_list hG hd hz hi hn
  have hv := ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hG
  have hw := B.subset_ext B.index_top hG aleph1In_mem
  refine ⟨U, hu, hi, he, fun hc ↦ ?_, ran_subset_of_isFunc hi.1, fun Y hy _ ↦ ?_⟩
  · apply not_isCountableIn_aleph1In (M := (M.extend _ hG).carrier)
    rw [hv]
    exact isCountableIn_of_injective (R := fun y ξ ↦ ZFSet.pair ξ y ∈ U)
      hw (ran_mem hu) hc (by zfdef)
      (fun _ h ↦ ⟨_, apply_mem_ran_of_isFunc hi.1 h, pair_apply_mem_of_isFunc hi.1 h⟩)
      (fun _ _ _ _ _ _ ↦ hi.eq_of_pair_mem)
  let W := aleph1In M.carrier
  let S := ZFSet.pairSep (fun i k ↦ i = k ∧ apply U i ∈ Y) W W
  have hs : S ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) hw hw
  have hsub : S ⊆ ZFSet.prod W W := by
    intro u h
    obtain ⟨i, hi, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩
  obtain ⟨F, hf, -, hF⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func B.index_top
    (B.hasCCC B.index_top) hG hs hsub
  obtain ⟨ℱ, hℱ, hc, hh⟩ := hsep F hf
  change B.listed B.index_top F G = S at hF
  refine ⟨ℱ, hℱ, hc, fun x hx ↦ ?_⟩
  obtain ⟨i, hx⟩ := mem_ran.mp hx
  have hi' := (ZFSet.pair_mem_prod.mp (hi.1.1 hx)).1
  have h := hh i hi'
  rw [hF, ← he i hi'] at h
  unfold S at h
  rw [pair_mem_pairSep, and_iff_right hi', and_iff_right hi',
    and_iff_right rfl, apply_eq_of_mem (isFunction_of_isFunc hi.1) hx] at h
  exact h

end TopologyByExample.Forcing.OrbitReals
