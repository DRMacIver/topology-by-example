/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Extension
public import TopologyByExample.Forcing.Names.Graph
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Symmetric names for graphs

A family of hereditarily symmetric names indexed by ground objects
gives a hereditarily symmetric graph whenever one support works for
all its values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {x y : ZFSet.{u}}

namespace PosetAutomorphism

variable (π : PosetAutomorphism P)

theorem autName_upairName (x y : ZFSet.{u}) :
    π.autName (upairName P.one x y) = upairName P.one (π.autName x) (π.autName y) := by
  ext z
  rw [π.mem_autName]
  constructor
  · rintro ⟨t, q, ht, _, rfl⟩
    rcases ZFSet.mem_pair.mp ht with h | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [π.map_one]
      exact ZFSet.mem_pair.mpr (.inl rfl)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [π.map_one]
      exact ZFSet.mem_pair.mpr (.inr rfl)
  · intro hz
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact ⟨x, _, ZFSet.mem_pair.mpr (.inl rfl), P.one_mem_P, by rw [π.map_one]⟩
    · exact ⟨y, _, ZFSet.mem_pair.mpr (.inr rfl), P.one_mem_P, by rw [π.map_one]⟩

theorem autName_opairName (x y : ZFSet.{u}) :
    π.autName (opairName P.one x y) = opairName P.one (π.autName x) (π.autName y) := by
  unfold opairName
  rw [π.autName_upairName, π.autName_upairName, π.autName_upairName]

end PosetAutomorphism

namespace Symmetric.System

variable {S : System P} {I g a : ZFSet.{u}}

theorem HS.opair (hx : S.HS x) (hy : S.HS y) : S.HS (opairName P.one x y) :=
  (hx.upair hx).upair (hx.upair hy)

theorem hs_graphName (hi : I ∈ M) (hg : g ∈ M) (hn : ∀ i ∈ I, S.HS (apply g i))
    (ha : a ∈ S.basis.sets) (hs : ∀ i ∈ I, S.Supports a (apply g i)) :
    S.HS (graphName P.one I (apply g)) := by
  refine hs_family (graphEntries_mem P.one_mem hi hg) (fun x hx ↦ ?_) ha ?_
  · obtain ⟨i, h, rfl⟩ := mem_graphEntries.mp hx
    exact (S.hs_check (trans hi h)).opair (hn i h)
  intro π hp hf t ht
  obtain ⟨i, h, rfl⟩ := mem_graphEntries.mp ht
  rw [π.autName_opairName, π.autName_check, hs i h π hp hf]
  exact mem_graphEntries.mpr ⟨i, h, rfl⟩

end Symmetric.System

end TopologyByExample.Forcing
