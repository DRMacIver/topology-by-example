/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Parameter
public import TopologyByExample.Spaces.KanThurston.Data
public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Spaces.HigmanDismantling

/-!
# An acyclic aspherical order with a suitable loop

The fundamental group of the finite Higman model contains the middle
generator of the three-generator subgroup. This generator has infinite
order. A walk representing it supplies the loop for the attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset FinitePoset.HigmanAspherical FinitePoset.EdgePath
  GroupTheory GroupTheory.HigmanGroup

/-- The opposite four-block Higman order supplies the required data. -/
theorem seed_nonempty : Nonempty Seed := by
  let i := Monoid.PushoutI.of (φ := higmanφ) false
  have hi : Function.Injective i := Monoid.PushoutI.of_injective higmanφ_injective false
  have hg : ¬ IsOfFinOrder (i Triple.v) := by
    refine injective_zpow_iff_not_isOfFinOrder.mp fun a b h ↦ ?_
    apply injective_zpow_iff_not_isOfFinOrder.mpr v_not_isOfFinOrder
    apply hi
    rwa [map_zpow, map_zpow]
  let x := Classical.arbitrary hopCode.Space
  obtain ⟨p, hp⟩ := (bijective_hop x).2 (i Triple.v)
  let L := Flat.ofFunctor (holonomy isCocycle_hopLabel)
  have he : (L.hol.map p.asHom : HigmanModel) = i Triple.v := by
    unfold L
    rw [Flat.hol_ofFunctor]
    exact hp
  have w : L.Walk x x (i Triple.v) := he ▸ L.walk_hol p.asHom
  obtain ⟨a⟩ := Parameter.exists_of_walk w
  exact ⟨{
    H := hopCode.Space
    acyclic := hop_acyclic
    J := a.J
    K := HigmanModel
    loop := a.rising hg }⟩

/-- Fix one choice of seed. -/
def seed : Seed := seed_nonempty.some

end TopologyByExample.KanThurston
