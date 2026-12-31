/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrMonos.Induction
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Bohr embeddings of bounded abelian groups

The conclusion holds for every continuous injection between the
Bohr spaces. An embedding is in particular such an injection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrMonos

open BohrLayers

open Opit2Ch38To55 BohrRank Additive

/-- Return an additive homomorphism to multiplicative notation. -/
def multiplicative {G H : Type} [CommGroup G] [CommGroup H]
    {L : AddSubgroup (Additive G)} (f : L →+ Additive H) : L.toSubgroup' →* H where
  toFun := f
  map_one' := f.map_zero
  map_mul' := f.map_add

/-- TBE-OP-1964. If one bounded abelian group embeds into another
in the Bohr topology, some finite-index subgroup embeds algebraically. -/
theorem op1964 : DikranjanShakhmatovBohrEmbedBoundedImpliesFiniteIndexAlgEmbed := by
  intro G H _ _ hG hH he
  obtain ⟨m, hm, hD⟩ := hG
  obtain ⟨n, hn, hE⟩ := hH
  obtain ⟨e, he⟩ := he
  let : TopologicalSpace G := bohrTopology _
  let : TopologicalSpace H := bohrTopology _
  have : NeZero m := ⟨hm.ne'⟩
  have : NeZero n := ⟨hn.ne'⟩
  have hi : Injective (fun x : Additive G ↦ ofMul (e x.toMul)) :=
    fun _ _ h ↦ toMul.injective (he.injective (ofMul.injective h))
  obtain ⟨L, _, f, hf⟩ := subgroup_embedding (N := m * n)
    (fun x ↦ killed_of_dvd (add_bound hD x) (dvd_mul_right _ _))
    (fun x ↦ killed_of_dvd (add_bound hE x) (dvd_mul_left _ _)) (scalar_tests hE he.continuous) hi
  exact ⟨L.toSubgroup', cover L, multiplicative f, hf⟩

end TopologyByExample.OpenProblems.Resolved.BohrMonos
