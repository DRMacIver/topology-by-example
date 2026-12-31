/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.GuessClub

/-!
# A diamond sequence in the ladder extension

At height e use the first e strips of the generic matrix and
guess precisely the positions carrying the value one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {M : CTM.{u}} {D : Edges.{u}} {B : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Run.diamond (h : Run M D B) (hG : IsGeneric h.order G) :
    DiamondIn (M.extend _ hG).carrier := by
  let W := aleph1In M.carrier
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension h.order hG.one_mem
  have hw : W ∈ (M.extend _ hG).carrier := hs aleph1In_mem
  have hg : genericSet h.order G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension h.order hG.toIsFilter
  have ho := zfNat_mem (M := (M.extend _ hG).carrier) 1
  let S (e : ZFSet.{u}) := ZFSet.sep
    (fun x ↦ ∃ p ∈ genericSet h.order G, mark x e (zfNat 1) ∈ p) e
  obtain ⟨d, hd, hdf, hread⟩ := exists_selector_of_definable hw (powersetIn_mem hw)
    (P := fun e s ↦ ∀ x ∈ W, x ∈ s ↔ x ∈ e ∧
      ∃ p ∈ genericSet h.order G, mark x e (zfNat 1) ∈ p) (by zfdef) fun e he ↦ by
      have hem := trans hw he
      have hm : S e ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hem
      exact ⟨S e, (mem_powersetIn hw).mpr ⟨hm, fun _ hx ↦ isOrdinal_aleph1In.subset_of_mem he
        (ZFSet.mem_sep.mp hx).1⟩, fun _ _ ↦ ZFSet.mem_sep⟩
  have hsub (e) (he : e ∈ W) : apply d e ⊆ W :=
    ((mem_powersetIn hw).mp (apply_mem_codomain hdf he)).2
  unfold DiamondIn IsStationaryIn
  rw [h.aleph1 hG]
  refine ⟨d, hd, hdf, fun e he x hx ↦ ((hread _ he _ (hsub e he hx)).mp hx).1,
    fun A ha ↦ ⟨ZFSet.sep_subset, fun C hc hC ↦ ?_⟩⟩
  obtain ⟨e, he, heq⟩ := h.guess_club hG ((mem_powersetIn hw).mp ha).1 hc hC
  have heW := hC.1 he
  refine ⟨e, ZFSet.mem_sep.mpr ⟨heW, ZFSet.ext fun x ↦ ?_⟩, he⟩
  constructor
  · intro hx
    obtain ⟨hxe, p, hp, hp'⟩ := (hread e heW x (hsub _ heW hx)).mp hx
    exact ZFSet.mem_inter.mpr ⟨(heq _ hxe).mpr ⟨p, (mem_genericSet hG.subset).mp hp, hp'⟩, hxe⟩
  · intro hx
    obtain ⟨hxa, hxe⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨p, hp, hp'⟩ := (heq _ hxe).mp hxa
    exact (hread _ heW _ (isOrdinal_aleph1In.subset_of_mem heW hxe)).mpr
      ⟨hxe, p, (mem_genericSet hG.subset).mpr hp, hp'⟩

end TopologyByExample.Forcing.VariableLadders
